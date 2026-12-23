Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC182606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 11:39:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bJfVhkoO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7FB9110E2E5;
	Wed, 23 Dec 2026 11:39:37 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7488110E2E5
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 11:39:31 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id B079D60239;
 Wed, 23 Dec 2026 11:39:30 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 552251F000D9;
 Wed, 23 Dec 2026 11:39:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1798025970;
 bh=GGEQdQDE1Dt0L1mFxutiOwSpBnmDhSUVWE67ge9JK9Y=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=bJfVhkoO8jR1QR39rX078FhLCSFj81dvxAFRRalSlRR8Jpx5j8uynqNOjZD0LoADN
 uaCoPAUzatRIEpCx7wHWMUR5cewYfMmM57EDxAyLCCE1O8ciPkHbvCd4PA2MHaZ1Qo
 WtvJ0OLq0bgyoRlP7Z2UqRX52V2R+uy5Yixgsdsb0jxdETcvdWiDuy9+eTWOixl49B
 BxKGXs8N6OElF4wkriNMwE5dKB2m1jYq6AKbaX3rOwTRTpPs3SHQJ4jtuyP/vGrJkV
 Gpsw5MkyT2MgqG0Cc+dqWCO3CVZuF6i352YaVfmWzCOjkmsm1ZRFkhfI1/UZVorJRf
 15oeFwTckemIA==
Message-ID: <sashiko-outbox-286006@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 07/19] [DO_NOT_MERGE] drm/xe/guc: Stop the relay
 worker on device teardown
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>, intel-xe@lists.freedesktop.org
In-Reply-To: <20261223111900.1055181-28-tejas.upadhyay@intel.com>
References: <20261223111900.1055181-21-tejas.upadhyay@intel.com>
 <20261223111900.1055181-28-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Wed, 23 Dec 2026 11:39:29 +0000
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
X-Spam-Status: No, score=-12.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] drm/xe/guc: relay worker outlives devm teardowns on probe
  failure
--

commit 3d7e8b2b0b94f868d855852ff307598071f669fb
Author: Lukasz Laguna <lukasz.laguna@intel.com>

drm/xe/guc: Stop the relay worker on device teardown

This commit registers a devm action in xe_guc_relay_init() to disable
the relay worker and release pending incoming relay transactions during
device teardown.

> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_gu=
c_relay.c
> index e528d95ba7fee..18165f5ce26c4 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c

[ ... ]

> @@ -366,7 +367,11 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
> =20
>  	relay_debug(relay, "using mempool with %d elements\n", relay->pool.min_=
nr);
> =20
> -	return drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
> +	err =3D drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
> +	if (err)
> +		return err;
> +
> +	return devm_add_action_or_reset(xe->drm.dev, __fini_relay_worker, relay=
);
>  }
>  ALLOW_ERROR_INJECTION(xe_guc_relay_init, ERRNO); /* See xe_pci_probe() */

[Severity: Medium]
Can relays_worker_fn() still run after intermediate devm teardowns when
probe fails before drm_dev_register()?

xe_guc_relay_init() runs early in xe_gt_init_early(), so devm teardown
runs __fini_relay_worker() only after later devm actions (including
guc_action_disable_ct(), xe_gt_fini(), irq_uninstall(), and vram_fini())
have already torn down device resources.

Inside xe_gt_init(), vf_guc_min_load_for_hwconfig() enables GuC CT and
connects to the PF, allowing relay actions to be queued before
drm_dev_register().  If xe_device_probe() then fails before
drm_dev_register() succeeds, drm_dev_unplug() is never called:

CPU0 (probe unwind)                 kworker
xe_device_probe()
  xe_gt_init()
    xe_guc_enable_communication()
    xe_gt_sriov_vf_connect()
  ... (fails before drm_dev_register())
  return err;
devres_release_all()
  guc_action_disable_ct()
  ...
  vram_fini()
                                    relays_worker_fn()
                                      drm_dev_enter() -> true
                                      <-- accesses torn-down device
  __fini_relay_worker()
    disable_work_sync(&relay->worker)

Because xe->drm.unplugged stays false, drm_dev_enter() keeps returning
true throughout devres_release_all(), letting action handlers such as
the upcoming PF2VF_OFFLINE_PAGE handler access torn-down device state.

Repositioning __fini_relay_worker() next to guc_action_disable_ct() via
devm_remove_action() and devm_add_action_or_reset() (as
xe_guc_ct_init_post_hwconfig() does), or stopping the worker directly
from guc_action_disable_ct(), would close this teardown window.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261223111900.1055=
181-21-tejas.upadhyay@intel.com?part=3D7
