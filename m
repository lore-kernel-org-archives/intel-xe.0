Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C80E8606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:39:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hfI48AX8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C5C510FCA8;
	Thu, 10 Dec 2026 10:39:50 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B5E9F10FCA8
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:39:44 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 6A8E741B06;
 Thu, 10 Dec 2026 10:39:44 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 3B9F81F00A10;
 Thu, 10 Dec 2026 10:39:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1796899184;
 bh=62alDudRwLqiW8EpL37+F8qYHyIiMckd4GOhgKMDCPM=;
 h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
 b=hfI48AX8uKGecEOpfSEpKY+xS58IPzNH9PnoQk2dYxRBFdArYj196bhuBxFT6knEl
 3mKjg/z/qrXdiXMPT2snbgqGbsul84Tg7lNKINY7IK5qOYD3HdlHLBdB3hetfipRo/
 oYD5uyCd9mfBqAc3bJCXlMwyaw5gWsT8uwbGAHwZd7249uly88cBTvaZZdOlyLlawh
 f1Y/2gQIFJDI5yw3H9MhPmQycnebvgxQF6vJWCdd8mHjaYwVR3r/IV/XoC3NeIi5aU
 fiU0XNPxTfynwqMPg5UvHUuA4pDeZ8lFUmsZ52N1o1vjrDMzDzzWfMHdFrIDxLln5Y
 Q6rPI1O3EfjEQ==
Message-ID: <sashiko-outbox-260824@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 1/1] drm/i915/buf_trans: fix NVL's default buf trans
 table for edp
To: =?utf-8?b?TWljaGHFgiBHcnplbGFr?= <michal.grzelak@linux.intel.com>,
 intel-xe@lists.freedesktop.org
In-Reply-To: <20261210103114.2557047-2-michal.grzelak@linux.intel.com>
References: <20261210103114.2557047-1-michal.grzelak@linux.intel.com>
 <20261210103114.2557047-2-michal.grzelak@linux.intel.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Date: Thu, 10 Dec 2026 10:39:43 +0000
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] drm/i915/display: inverted use_edp_low_vswing() in
  xe3plpd_get_lt_buf_trans()
--

commit 581b767871abe87e5711630fe370118a2cc842aa
Author: Micha=C5=82 Grzelak <michal.grzelak@linux.intel.com>

drm/i915/buf_trans: fix NVL's default buf trans table for edp

This commit updates xe3plpd_get_lt_buf_trans() to restrict the eDP buffer
translation table to link rates below HBR3 and based on the panel's VBT
vswing setting, falling back to the DP1.4 table otherwise.

> diff --git a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c b/drivers=
/gpu/drm/i915/display/intel_ddi_buf_trans.c
> index cc5912178d9cd..3cba97fdc50b6 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
> @@ -1778,7 +1778,8 @@ xe3plpd_get_lt_buf_trans(struct intel_encoder *enco=
der,
>  {
>  	if (intel_crtc_has_dp_encoder(crtc_state) && intel_dp_is_uhbr(crtc_stat=
e))
>  		return intel_get_buf_trans(&xe3plpd_lt_trans_uhbr, n_entries);
> -	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP))
> +	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP) &&
> +		 !use_edp_low_vswing(encoder) && crtc_state->port_clock < 810000)
>  		return intel_get_buf_trans(&xe3plpd_lt_trans_edp, n_entries);
>  	else
>  		return intel_get_buf_trans(&xe3plpd_lt_trans_dp14, n_entries);

[Severity: High]
Is the !use_edp_low_vswing(encoder) check inverted?

use_edp_low_vswing() returns connector->panel.vbt.edp.low_vswing, which is
true when low vswing is requested and false for high/default vswing,
matching the other platform helpers in this file.

With the negation, eDP panels below HBR3 that request high vswing still
select the low-vswing xe3plpd_lt_trans_edp table, while panels requesting
low vswing get the higher-vswing xe3plpd_lt_trans_dp14 table.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210103114.2557=
047-1-michal.grzelak@linux.intel.com?part=3D1
