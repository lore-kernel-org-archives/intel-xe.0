Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D611606A332
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 10:04:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=K7DYIPWD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 360B910E0DD;
	Mon, 21 Dec 2026 10:04:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA15910E0DD
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 10:04:26 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 474AF61CDA;
 Mon, 21 Dec 2026 10:04:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DC6E01F000DB;
 Mon, 21 Dec 2026 10:04:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797847466;
 bh=MZ5od6FNy099Z19Pkimm5LD+iN4ZzQ/Xx5LVYGSZ9yI=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=K7DYIPWDbkfz5ZPxkxfXVF+UD3gq0fKvrXUfNJxzpEhKoAv1LwWEmQki0L/ps4SpW
 MOlyOG0AKDakMezr29VxivKXWUj2XbQVWm1IgXUEpcORmzcPY0XAUqGZOu0V7HsFZ9
 x2uupNl1R8sjcEA9vOrwbHvQ7wzH22BF00mzE3oOLFAgCLbAJFWoR2hKFsRkyltmtM
 5HvVAVQ2LhXRPqmSE/WnFSCIJGIgII56oQBSJXetB7SVUxKjVtIEa02TxNgSvt4SXl
 FJ1R5uDh1pp4BHwwqfp4NVwQvN875VcJiOpGZkROvPmRmSdmS1obmpPcPDz6qu2ZfC
 RJ4alYmw5D5aA==
Message-ID: <sashiko-outbox-281409@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v4 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
To: "Karthik Poosa" <karthik.poosa@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261221095252.2775507-2-karthik.poosa@intel.com>
References: <20261221095252.2775507-1-karthik.poosa@intel.com>
 <20261221095252.2775507-2-karthik.poosa@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 10:04:25 +0000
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
X-Spam-Status: No, score=-12.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/xe/hwmon: synchronous PMT probe stalls boot and hides
  VR/composite temps
--

commit cce4e37ca1e95db25dac086c8c1c264587636f79
Author: Karthik Poosa <karthik.poosa@intel.com>

drm/xe/hwmon: Expose platform VR and composite temperature

This commit exposes platform voltage regulator (VR 0-3) and composite
temperatures on Crescent Island through hwmon (temp86 to temp90) by
reading PMT telemetry samples.

> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 30b2cbe9ec7a8..cba1e4e22b3ab 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c

[ ... ]

> @@ -2024,6 +2083,8 @@ static bool xe_hwmon_temp_probe(struct xe_hwmon *hw=
mon, int channel)
>  		return hwmon->temp.count && !get_mc_temp(hwmon, NULL);
>  	case CHANNEL_PCIE:
>  		return hwmon->temp.count && !get_pcie_temp(hwmon, NULL);
> +	case CHANNEL_VR_0...CHANNEL_COMPOSITE:
> +		return !get_pmt_temp(hwmon, channel, NULL);
>  	default:
>  		return false;
>  	}

[Severity: High]
Can probing the PMT temperature channels here stall PCI probe for up to
100 seconds and permanently hide temp86 through temp90 when OOBMSM
firmware is not ready yet?

In xe_device_probe(), xe_vsec_init() defers setup to a delayed workqueue
when !xe_sysctrl_is_oobmsm_fw_ready(xe) so CRI probe does not block on
OOBMSM late-binding.  Immediately afterward, xe_hwmon_register() probes
all five channels via xe_hwmon_init_temp_info() -> xe_pmt_read_sample().

Because local_pci_probe() keeps the device runtime-active,
xe_pmt_get_telem_guid() enters wait_for_fw() and sleeps up to 20 seconds
per channel.  Since the loop does not short-circuit on failure, all five
channels wait sequentially (up to 100s) under cpu_hotplug_disable().

If the sibling mei_lb device probes after xe, stalling PCI probe past the
20-second LB_INIT_TIMEOUT_MS also causes xe_late_bind_work() to time out
and free lbfw->payload, permanently aborting oCode firmware loading.

In addition, hwmon->temp.available[] is only populated once during
xe_hwmon_register() with no post-late-bind refresh, so if OOBMSM firmware
finishes loading after probe, temp86 through temp90 stay hidden for the
lifetime of the device.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261221095252.2775=
507-1-karthik.poosa@intel.com?part=3D1
