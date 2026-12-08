Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3D11606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:03:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=isU9FSqY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 672FA10EA79;
	Tue,  8 Dec 2026 06:03:35 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9C54410E3F1;
 Tue,  8 Dec 2026 06:03:29 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id DD61960098;
 Tue,  8 Dec 2026 06:03:28 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 79D881F00936;
 Tue,  8 Dec 2026 06:03:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796709808;
 bh=EkcT9jpyYpclxKO7XjbMapT+9h2vwQFP25etPxrOqt8=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=isU9FSqYjTEIYwFunQTSVKAUay1CSU+VkTGQsuL0uQSHidefc858zvQgq0elENtI6
 279ACFsHTgEDK3P5IJ4bU5eXEosm64z4QQg7Di7SwhvrVsEjm+JYNUeycl3KwoqRU2
 bKcNoQMF0MWtrkKtfJq1lFTfRF9+iCQ2TteVycwLq+VxN1SZOt+80OWR4RVKPd/Cg4
 aIkTxQWbIxDP/tXgpsdV0xcjd/ulQplfayZfQ3mDIVyDnkqnpM41gIiaLhTfrSbfdF
 AxBV1GhhidrjL0bqE31c9ttgVvW/EfzVQ27fzIctBi9RT07DtqQCas2qVTOOeFN9cV
 Q+/CH2CAqyDhg==
Message-ID: <sashiko-outbox-255838@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/4] drm/i915/hdcp: Re-check the sink HDCP capability
 after hotplug
To: "Suraj Kandpal" <suraj.kandpal@intel.com>, intel-gfx@lists.freedesktop.org,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261208053714.2232045-5-suraj.kandpal@intel.com>
References: <20261208053714.2232045-1-suraj.kandpal@intel.com>
 <20261208053714.2232045-5-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Tue, 08 Dec 2026 06:03:28 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: sashiko-reviews@lists.linux.dev
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-11.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 4 potential
issues to consider:
- [High] drm/i915/hdcp: sink_capability_work not cancelled on suspend or
  shutdown
- [High] drm/i915/hdcp: unconditional detect recheck causes runtime PM
  wakeup loop
- [Medium] drm/i915/hdcp: lockless intel_display_driver_check_access()
  data race
- [Medium] drm/i915/hdcp: cancel_delayed_work_sync() in detect stalls
  global KMS locks
--

commit fcd1c3ed3d5520b14efc32e94e58045c96328205
Author: Suraj Kandpal <suraj.kandpal@intel.com>

drm/i915/hdcp: Re-check the sink HDCP capability after hotplug

This commit schedules a delayed work item when connector detect reads a
sink HDCP capability below HDCP 2.2 so the capability can be re-checked
after 2000 ms, and switches sink_capability accesses to READ_ONCE() and
WRITE_ONCE().

> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/=
i915/display/intel_hdcp.c
> index 63d53ed9af07f..33e7e4d6cd245 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c

[ ... ]

> @@ -364,13 +356,59 @@ void intel_hdcp_update_sink_capability(struct intel=
_connector *connector,

[ ... ]

> +static void intel_hdcp_sink_capability_work(struct work_struct *work)
> +{
> +	struct intel_connector *connector =3D
> +		container_of(work, struct intel_connector,
> +			     hdcp.sink_capability_work.work);
> +	struct intel_display *display =3D to_intel_display(connector);
> +	u8 capability;
> +
> +	if (drm_connector_is_unregistered(&connector->base) ||
> +	    !intel_display_driver_check_access(display))
> +		return;
> +
> +	capability =3D intel_hdcp_read_sink_capability(connector);
> +
> +	/* A sink that wasn't ready can under-report, never over-report */
> +	if (capability > READ_ONCE(connector->hdcp.sink_capability))
> +		WRITE_ONCE(connector->hdcp.sink_capability, capability);
> +}

[Severity: Medium]
Is it safe to call intel_display_driver_check_access() here without
holding a modeset lock?

set_display_access() updates display->access.any_task_allowed and
display->access.allowed_task with plain stores under
drm_modeset_lock_all_ctx().  When access is rejected,
intel_display_driver_check_access() reads and dereferences allowed_task
without a lock, READ_ONCE(), or a task reference:

drivers/gpu/drm/i915/display/intel_display_driver.c:intel_display_driver_ch=
eck_access() {
	...
	if (display->access.allowed_task)
		snprintf(allowed_task, sizeof(allowed_task), "%s[%d]",
			 display->access.allowed_task->comm,
			 task_pid_vnr(display->access.allowed_task));
	...
}

If set_display_access() clears allowed_task concurrently during suspend
or driver unbind, this data race can trigger a NULL pointer dereference
or task_struct use-after-free.

> +void intel_hdcp_update_sink_capability(struct intel_connector *connector,
> +				       enum drm_connector_status status)
> +{
> +	struct intel_display *display =3D to_intel_display(connector);
> +	struct intel_hdcp *hdcp =3D &connector->hdcp;
> +	u8 capability;
> +
> +	if (!hdcp->shim)
> +		return;
> +
> +	cancel_delayed_work_sync(&hdcp->sink_capability_work);

[Severity: Medium]
Can cancel_delayed_work_sync() here stall global KMS locks for several
seconds?

All detect callers hold mode_config.mutex and mode_config.connection_mutex
(and mgr->base.lock on MST).  If a detect or unplug overlaps with an
in-flight sink_capability_work on an unresponsive MST sink,
intel_dp_hdcp_get_remote_capability() runs remote DPCD reads with
byte-by-byte fallback in drm_dp_dpcd_read_data() where each
drm_dp_mst_wait_tx_reply() waits 4000 ms (up to 16 s total).

Even a full MST hub unplug does not wake that wait early because
drm_dp_send_dpcd_read() holds mstb->topology_kref across
drm_dp_mst_wait_tx_reply().  Blocking here stalls concurrent hotplug
handling, atomic modesets, and connector probing; using
cancel_delayed_work() with a generation counter so stale workers discard
their result would avoid waiting under KMS locks.

[ ... ]

> +	/* The sink may not be fully up right at hotplug, check it again later =
*/
> +	if (capability !=3D INTEL_HDCP_SINK_HDCP2)
> +		queue_delayed_work(display->wq.unordered,
> +				   &hdcp->sink_capability_work,
> +				   msecs_to_jiffies(HDCP_SINK_CAPABILITY_RECHECK_MS));
>  }

[Severity: High]
Does unconditionally queueing sink_capability_work on every detect cause
a continuous runtime PM wakeup loop on xe?

When a connected sink reports less than INTEL_HDCP_SINK_HDCP2, every
runtime resume runs intel_display_driver_pm_runtime_resume() ->
intel_hpd_poll_disable() -> i915_hpd_poll_detect_connectors(), which
queues sink_capability_work for 2000 ms later and then drops
POWER_DOMAIN_DISPLAY_CORE.

Because xe_pm_init() sets the autosuspend delay to 1000 ms, the GPU
runtime-suspends before the work fires.  At 2000 ms,
sink_capability_work calls intel_dp_aux_xfer() or gmbus_xfer(), which
calls intel_display_power_get() and triggers another runtime resume,
repeating the cycle indefinitely.

Even with a longer autosuspend delay, periodic output polling and
userspace connector probes will keep scheduling redundant AUX or GMBUS
re-checks for already-connected non-HDCP2.2 sinks.

[ ... ]

> @@ -2690,6 +2730,7 @@ void intel_hdcp_cancel_works(struct intel_connector=
 *connector)
> =20
>  	cancel_delayed_work_sync(&connector->hdcp.check_work);
>  	cancel_work_sync(&connector->hdcp.prop_work);
> +	cancel_delayed_work_sync(&connector->hdcp.sink_capability_work);
>  }

[Severity: High]
Should sink_capability_work also be cancelled during system suspend and
shutdown?

intel_hdcp_cancel_works() is only called from intel_hpd_poll_fini() on
driver removal, and intel_hdcp_cleanup() only runs on connector
destruction.  Because sink_capability_work runs on the non-freezable
display->wq.unordered and checks intel_display_driver_check_access()
without a modeset lock, suspend and shutdown do not drain an in-flight
worker before tearing down encoders:

CPU0 (shutdown)                 kworker
intel_display_driver_shutdown()
  __intel_display_driver_pm_suspend()
                                intel_hdcp_sink_capability_work()
                                  intel_display_driver_check_access()
    intel_display_driver_suspend_access()
  intel_encoder_shutdown_all()
    ...
    intel_tc_port_cleanup()
      kfree(dig_port->tc)
      dig_port->tc =3D NULL
                                  intel_hdcp_read_sink_capability()
                                    ...
                                    intel_dp_aux_xfer()
                                      intel_tc_port_lock()
                                        <-- use-after-free / NULL deref

On system suspend, an uncancelled worker can similarly perform AUX, MST,
or GMBUS hardware accesses and re-arm tc->disconnect_phy_work after
intel_dp_mst_suspend(), intel_tc_port_suspend(), and intel_irq_suspend().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208053714.2232=
045-1-suraj.kandpal@intel.com?part=3D4
