Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D74D606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:11:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=nadox.se header.i=@nadox.se header.a=rsa-sha256 header.s=google header.b=hGxTPA12
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8BE11128B0;
	Wed, 16 Dec 2026 13:11:48 +0000 (UTC)
Received: from mail-ed1-f45.google.com (mail-ed1-f45.google.com
 [209.85.208.45])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1D1CF10F565
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 10:32:17 +0000 (UTC)
Received: by mail-ed1-f45.google.com with SMTP id
 4fb4d7f45d1cf-6b587538a37so1886724a12.2
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 02:32:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797417135; cv=none;
 d=google.com; s=arc-20260327;
 b=iFjaOpf04qvUiivYytBlQu0d+F/63ImhfE2U5LWgkM4n5wyvLW286BiEXFtpJqQ401
 eC/wbZaipcfhfgLLw39LXk3FtmOmdaMqh0WoO33vZGBWCQO6m8CYa39zIDpHGaMM12vF
 kjoZ15fV2rvbbdIiRE4EbbKJS7pDMZlYR5W//7MHFDczW75M6lfjzg/SNbhV2z9KjPyr
 HbdIwnZd40FVpjXc/QWU+MYTz+BUU4lM2BAj/HodR938FbzOWi5nW3YCEI+RiXV5I6oP
 CWbdBtOTD3BMKq/H3q2LwiTtj/NJhAtxF7wnNWsZp0A/Q0ZlX2oqlEOrnZAdbnFcRbbJ
 p0xA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:dkim-signature;
 bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
 fh=fu7gfFbZI1VY00GquKYnlj77VZjxIIlTb9c4MRbGtoI=;
 b=dD9BKUDDF7d3Pqwao39K5FQk1wD4mOy5RERlGnKR+3P4X/VC/gcGLBWTEySJDSmpMi
 5SmxhpboieVKSbtt7jwPgLA/baz+e268Or2gxvvkJgOszodvL+pgGIjAE8kfTD5GBR7L
 /+iXozuj2/kcP9Y04C/puV1WDgKZJ+V84IihEDJKM4AGTFo02NYWmn8h1UaceZIUbjeZ
 B7avN0WVKhDPA7TnTLAjM2Lzj4dQ4Ry4UqcpUl8uEkhVIp3EzO1mgeXKDFJhhNihKZtk
 WHarzl0XiqxJxMCYGE862ZduRICZZlxgHICUTxGzg//uwET88zgkw7CTi5gIkjARBHVf
 70hQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=nadox.se; s=google; t=1797417135; x=1798021935; darn=lists.freedesktop.org; 
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:from:to:cc:subject
 :date:message-id:reply-to:content-type;
 bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
 b=hGxTPA12hcyALA35/pDLyoS4iHk4F0Qef05BGEdUZVqKMLQ35tlqTavUrJ1hIOhTKr
 eEvpAmyNV3gZ2Rr+PLMZzxELNwDVDfz/I5c3MsfNVAaWLE6lcOdkIKNXPqKEIOYQaj3y
 JjC9WOWUQLBfxWvOoTmdXjy3d4E9Tg4ln7VbB8oO1X2UUR7JECU3T3ClgVYFIq5PULTW
 zADSqfQ+xPbcGqMXCIYwyB/zj2kCvttZDxTmkCTUBIkFE+ZE8rYQfyCApaAFAoorVxNZ
 TBcrp5jNnO9N8apqX2nmTLCveXJ/ElFbzDB9/dHB+wEby39YFUjlsYrYTAD9ul3zSpdy
 4Law==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797417135; x=1798021935;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:in-reply-to:references:mime-version:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Uu8DjbQBYOqfQG6oDXf45LE3MvcIuboOcHg1PhA7fGk=;
 b=ErK7NPV0IWsEF5BEH6+OV71RGei2fimfSjKTUDgHClGLpRAcK3fmeAor4bMVNRwdVk
 f4OdK2RX6TPMGHMr+PdQkinkgbUcNkWsI8DOztJIrMcAKcG8jQ4BYYiVYbEcGoW1AkM5
 dPJupUf0lbDkVu6XQkobumdYJXEt8ELnfLSj8d6Fjq+TGQ+OnNVXOPMbiwiEaG8O9e9E
 m6CwQFDY6EF+vMUHAI6OrprNVGbGPL5vW3IE1C/DpQveXcQombo2+XOhAFj1EPcsqb4d
 T3IslcvHkflle5n36LYKO/zA6xcnEAairoQgWvhTghocKyFbw3LUiKh+A2XUMKSMD3aN
 RPkw==
X-Forwarded-Encrypted: i=1;
 AL+hErFU59QgbcF0s4E3J4NyS3Zterq9EoqKMJr+f5rZS2Vp7KQYx2jbG/D3Bs3VSOiZ7VSGSikaA1Uidw==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFDXqitXP1mYz9EGf3ig40bHJaAIySfqjXTAZMRd7r7VfFkVKms
 OeqWr8HvF2LIWS+ccvWMVLvlz/S95xuPReW3w/Y5TqZa9hnCoxdg6+yTAwF7ehqpkFQYzozmhsS
 +CSlG058xKKkmhCjjQqfFOF7Lcmg8xnEv//gWG0b5
X-Gm-Gg: AZFdTZc7Ol6NzBCS8o44yw31QpnSuwGk/1bqIIZATDnPKyZC9imTg4NXEnxE9Elgcff
 2yTpmdfHlZK2Knd2XOzwPHqwlTUYvRYO0N3tVWC87nqwnGszNP/2QSqNKnO/qAmJ3woFSxnRjZF
 Lu0Wx0KGi0oSfGCDYGkm7i9M3Kny4uHXZBQyDQzj0Mvix/kujVygRjSAvwvn8NuhgMbQ9Q2wdic
 cv/bdC4K2tzHE32SKgXTkXDqo3YSNWMhMTnc9gbRRKS990SEP+suaiBEx3FHSlEAB9Nr3DWELFQ
 fZ1NdWRkaCvUVSUhxwFKGOecDlkNdzUTgCs38C/DYs7ksCTmxqPOuc4v1VW4B7eUySnWW6fT7IQ
 q2c5sXrbH6Jt+Sp+MQndt+Cx83FBR1hif2djt9VjaGEG32sUqE3dNFc72gJC+hcqr05oldbaCcv
 AK0ZY3rxmSeHXPUyFog4vUlElY/xrguLAClTCYeVrQ47JmtqXsotBQrRb5qvPrrnVotLlCmsERI
 W70
X-Received: by 2002:a05:6402:c881:b0:6bc:2073:15d5 with SMTP id
 4fb4d7f45d1cf-6c92ed30908mr1216722a12.3.1797417134998; Wed, 16 Dec 2026
 02:32:14 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <20261215-i915-edp-ssc-v1-1-24763ef7a783@nadox.se>
 <ayFkUqImPsDgcfkU@intel.com>
 <CAMN5Sjb38h-JtvOT_2j2mwqaXPDoGDNZSx=pUs75y4N0qoY+wQ@mail.gmail.com>
 <ayG9arV1OfGdru4j@intel.com>
In-Reply-To: <ayG9arV1OfGdru4j@intel.com>
From: =?UTF-8?Q?Andr=C3=A9_Jerleke_=2D_NaDox?= <andre@nadox.se>
Date: Wed, 16 Dec 2026 11:31:55 +0100
X-Gm-Features: Aa3M54q4cl7ets85TnNjfIDUmsRqisaQVt_SHwIN1YJER_JxlAbQsDKP5vE2vhA
Message-ID: <CAMN5Sja0OYb6oA1SPcEYUxVFQpZDx1TfgacKE6gn==w20J8aHQ@mail.gmail.com>
Subject: Re: [PATCH] drm/i915: Avoid a modeset at boot if only the SSC of the
 eDP PLL differs
To: ville.syrjala@linux.intel.com
Cc: rodrigo.vivi@intel.com, uma.shankar@intel.com, 
 joonas.lahtinen@linux.intel.com, tursulin@ursulin.net, airlied@gmail.com, 
 simona@ffwll.ch, intel-gfx@lists.freedesktop.org, 
 intel-xe@lists.freedesktop.org, dri-devel@lists.freedesktop.org, 
 linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Wed, 16 Dec 2026 13:11:43 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-6.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 12:21:30AM +0200, Ville Syrj=C3=A4l=C3=A4 wrote:
> For eDP is should be based on the combination of VBT block 40
> ssc_bits (we should rename that to ssc_enable) and the DPCD
> caps. The VBT block 2 ssc stuff is apparently only meant for
> external DP, which I think we can ignore for now.

Thanks, and thanks for the crtc_state->ssc patch. On this laptop the
block 40 bit is set for the panel type (panel_type 2, ssc_bits
0x0004), and the panel has DP_MAX_DOWNSPREAD_0_5.

I have a small series on top of your patch for SKL/KBL:

1. rename ssc_bits to ssc_enable and parse it per panel
2. for eDP, set crtc_state->ssc from that bit and the DPCD caps,
put such a port on DPLL1-3 (DPLL0 drives CDCLK and can't do
SSC), set DPLL_CTRL1_SSC, read it back in skl_ddi_get_config(),
and set DP_SPREAD_AMP_0_5 in DP_DOWNSPREAD_CTRL

I tested it on the X1 Carbon Gen 6 (KBL) with 7.3.8. At boot the
readout now matches the computed state (ssc yes, DPLL1, ctrl1 0x13,
same M/N), so the initial commit is a fastset and the panel stays on.
A later full modeset also works: link training passes at the first
try on DPLL1 with SSC.

One question before I send it. The GOP scales M up by about 0.25%
when SSC is on:

GOP: data_m 5734864, link_m 477905
i915: data_m 5720564, link_m 476713 (no SSC, same mode and link)

Plain M * 1.0025, rounded, gives data_m 5734865, one off, so the
initial commit would still be a full modeset. Computing M from a link
clock 0.25% lower doesn't match either (5734902). The only formula I
found that gives exactly the GOP values is M * 4204789 / 2^22 (1.0025
in .22 fixed point, rounded), and that is what I tested. But it's
from one machine only. Do you know how the GOP computes it? Or is
there a better way to handle this than copying the GOP's rounding?

The pixel clock readout also has to undo the 0.25%, otherwise it
comes out at 246114 instead of 245500.


Andr=C3=A9
