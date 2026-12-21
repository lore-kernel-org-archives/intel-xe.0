Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04588606A33E
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 08:33:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ANUDgkJU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BB1BF10E7C3;
	Mon, 21 Dec 2026 08:33:12 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 942D810E7C3
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 08:33:06 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 5535740D5A;
 Mon, 21 Dec 2026 08:33:06 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 24E211F000D9;
 Mon, 21 Dec 2026 08:33:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797841986;
 bh=8zpvnZ6gb3gevq3yrHRgiGVPNp/1jPxjlcCDwm9Z2+k=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=ANUDgkJUaHbA12npffPCocPN/0lZ4f51y1aiNoH5ZvLAEgkjOV5OhGpU4roO3wAUN
 oZjZCiRMCo+tHcKql/F0UpPZkGXZPok0jvJCNx622YwI8LmeAUCt8g42fgq0Dxm1Wa
 Alb4tHZ+FADUr2ItMVkn6Vgugv54uaTIS7JwcDHSE5AYKf0hxEsw1StLeONc37/oDz
 u8M7Akm6AAa6/nB8+8L1eMU8csGR6ArOF2MRjrTC9ktQqv3+QeqzPRJjlIqV1GGO+1
 WLhcTtCohS5MDOk71a3mx9oWRwKlBFIa4pPfJmTx8ibpxuG/eWo0/+zzPzjmRgTYaJ
 O0m/Y6AAoWJ+A==
Message-ID: <sashiko-outbox-281216@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 3/4] drm/xe/eustall: Apply and revert WA 22016596838
 in open and close
To: "Harish Chegondi" <harish.chegondi@intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <c173c6bd04b02af02d613d7b6554dac4fc13ae53.1797839857.git.harish.chegondi@intel.com>
References: <cover.1797839857.git.harish.chegondi@intel.com>
 <c173c6bd04b02af02d613d7b6554dac4fc13ae53.1797839857.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Mon, 21 Dec 2026 08:33:05 +0000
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

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] drm/xe/eustall: WA 22016596838 not reapplied on enable after
  reset or suspend
- [Low] drm/xe/eustall: WA 22016596838 not reverted on err_destroy in
  open
--

commit ddb63cae19e3d72869829df5ee49e6424b4cb0d2
Author: Harish Chegondi <harish.chegondi@intel.com>

drm/xe/eustall: Apply and revert WA 22016596838 in open and close

This commit moves applying workaround 22016596838 from
xe_eu_stall_stream_enable() to xe_eu_stall_stream_init(), and moves
reverting it from xe_eu_stall_disable_locked() to
xe_eu_stall_stream_cleanup().

> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_=
stall.c
> index b687d0168e968..59040a3655686 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
> @@ -704,10 +704,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_st=
all_data_stream *stream)
>  			return ret;
>  		}
>  	}
> -	if (XE_GT_WA(gt, 22016596838))
> -		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
> -					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
> -
>  	for_each_dss_steering(xecore, gt, group, instance) {
>  		write_ptr_reg =3D xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, gro=
up, instance);
>  		/* Clear any drop bits set and not cleared in the previous session. */

[Severity: Medium]
Does removing WA 22016596838 from xe_eu_stall_stream_enable() leave
DISABLE_DOP_GATING unset after a GT reset on an open stream?

A GT reset wipes ROW_CHICKEN2 back to hardware defaults, and
do_gt_restart() does not restore WA 22016596838.

When eu_stall_data_buf_poll() detects the reset and userspace recovers on
the same fd via disable and enable ioctls, xe_eu_stall_stream_enable()
reprograms the EU stall registers without re-enabling DISABLE_DOP_GATING.
PVC EU stall sampling then runs without the required workaround.

> @@ -810,6 +806,9 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall=
_data_stream *stream,
>  		ret =3D -ETIMEDOUT;
>  		goto err_fw;
>  	}
> +	if (XE_GT_WA(gt, 22016596838))
> +		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
> +					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
>  	return 0;
>  err_fw:
>  	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);

[Severity: Low]
Does the err_destroy path in xe_eu_stall_stream_open_locked() fail to
revert WA 22016596838 if anon_inode_getfd() fails?

After xe_eu_stall_stream_init() sets DISABLE_DOP_GATING in ROW_CHICKEN2,
an anon_inode_getfd() failure jumps to err_destroy and releases forcewake
and runtime PM without clearing it.  On PVC, this leaves EU DOP clock
gating disabled with no open stream until a later open/close or GT reset.

Commit "drm/xe/eu_stall: Apply and revert WA 14027054324 in open and
close" later in this series fixes err_destroy, but reverting WA
22016596838 here (or reusing xe_eu_stall_stream_cleanup()) would keep
this commit self-contained for bisection and backporting.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797839857.gi=
t.harish.chegondi@intel.com?part=3D3
