Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3727C606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 00:40:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OQpDALuR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E7AEF10E2F5;
	Thu, 17 Dec 2026 00:40:33 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 714EF10E2F5
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 00:40:27 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 9A6BA60A9C;
 Thu, 17 Dec 2026 00:40:26 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4031D1F00936;
 Thu, 17 Dec 2026 00:40:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797468026;
 bh=7EvTDDa1++/VUeK0QmPbmhZ2n47/7h1zRxq2gvJyoz4=;
 h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
 b=OQpDALuRunVX4ANdKakMOXRtbij6C8nd1xPcxI+IJhKU/xNZIqEJejbpTBSLnXTay
 GyIfPMKy6Bj3b5YVz5iBMDXPdj3NdtyFhLoxXmH2EJYvJ+QN9ZfcnvfY8EX8ZyFPX2
 eY+gJis/XfgJX+i6fBvxeJHpzM8+Bkg1z19m5RCNdHew3Npnc2EYgXBMK0D1mjmNbV
 zJ+3J6hS0lIS8VhHjyVXK97tkW8AcHYo57LAq6q3+wP7QvaznJkKlAO5KG2QXEIBjo
 mlljLdX2lMnd6chssC2si3qgNDbBopqq64OnSxy+BJIbp9vN1LBHVlfp/BlEjW/aE1
 ipwzA8bXJ3KLA==
Message-ID: <sashiko-outbox-274276@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 7/7] drm/xe: Taint kernel when debug configfs parameters
 are set
To: "Stuart Summers" <stuart.summers@intel.com>
Cc: intel-xe@lists.freedesktop.org
In-Reply-To: <20261217002505.916684-16-stuart.summers@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
 <20261217002505.916684-16-stuart.summers@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 17 Dec 2026 00:40:25 +0000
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
X-Spam-Status: No, score=-12.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] drm/xe: double-free and invalid kfree() in
  xe_configfs_debug_release_config()
- [Medium] drm/xe: missing add_taint() in three debug configfs store
  handlers
--

commit 1ad18e497c0428f4ab74dcabf048244f1d532683
Author: Stuart Summers <stuart.summers@intel.com>

drm/xe: Taint kernel when debug configfs parameters are set

This commit adds TAINT_TEST tainting when writing to debug configfs
attributes and documents this behavior.

> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug.c b/drivers/gpu/drm/xe/=
xe_configfs_debug.c
> index 45e7d4c7f616d..8193679da3270 100644
> --- a/drivers/gpu/drm/xe/xe_configfs_debug.c
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug.c
[ ... ]
> @@ -34,6 +35,10 @@
>   * and driver debugging and are not stable ABI. Using them is "at your o=
wn
>   * risk".
>   *
> + * Writing any debug attribute taints the kernel with ``TAINT_TEST``. Th=
is
> + * makes it visible in bug reports when a non-standard or unsafe configu=
ration
> + * was active.
> + *

[Severity: Medium]
Should gt_types_allowed_store(), enable_vram_page_offline_store(), and
wa_bb_store() also call add_taint(TAINT_TEST, LOCKDEP_STILL_OK)?

Writing debug/gt_types_allowed or debug/enable_vram_page_offline currently
leaves the kernel untainted because neither the store handlers nor their
consumers call add_taint().

Writing debug/ctx_restore_mid_bb or debug/ctx_restore_post_bb also does not
taint on write (nor when cleared); tainting only happens later in xe_lrc.c
if a non-empty batch is consumed during LRC setup.

[Severity: High]
Does xe_configfs_debug_release_config() (added earlier in this series by
commit "drm/xe: Move debug configfs entries to xe_configfs_debug.c") double
free and pass invalid pointers to kfree()?

drivers/gpu/drm/xe/xe_configfs_debug.c:xe_configfs_debug_release_config() {
	for (i =3D 0; i < XE_ENGINE_CLASS_MAX; i++) {
		kfree(config->debug.ctx_restore_mid_bb[i].cs);
		kfree(config->debug.ctx_restore_post_bb[i].cs);
	}
}

wa_bb_store() allocates a single contiguous buffer via
krealloc(wa_bb[0].cs, ...) and points each engine class slice at offsets
into that buffer.

On configfs device removal, xe_config_device_release() ->
xe_configfs_debug_release_config() frees the base pointer on iteration 0
and passes duplicate or interior pointers to kfree() on later iterations,
causing slab corruption on teardown after any non-empty write.

Only index 0 should be freed.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261217002505.9166=
84-9-stuart.summers@intel.com?part=3D7
