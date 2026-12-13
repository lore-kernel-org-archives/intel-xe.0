Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B445606A31D
	for <intel-xe@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=p+Sa4YIK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33F5210F230;
	Sun, 13 Dec 2026 17:33:32 +0000 (UTC)
Received: from mail-dl2-f7.google.com (mail-dl2-f7.google.com [74.125.229.135])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E746710E148
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 15:19:35 +0000 (UTC)
Received: by mail-dl2-f7.google.com with SMTP id
 a92af1059eb24-1b5e3f5d364so470326c88.0
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 07:19:35 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175175; cv=none;
 d=google.com; s=arc-20260327;
 b=b16IiC9N1Tke8drwTqF32yOl9u1W8ilCCaWlmHDQJYNuunM9vMPSD9aG86vnzjwYxj
 U8Aznw/iDnE402R+9XLxV8eT82/6qXTzbPrCjuYpexhTVQ/J5rjBUnVqhx8id8RV7i/A
 6VXGa+/3yBBtIJp4i63uH21CzWsU//+9rS7caxyfpf5xFGVSOYdSo0TwTcOuqX7mnpQh
 5ciF0mkIOQtD02hrIDL0J6J6kNDlPf8Zm+l7IlwcmAfuj62NxJrW8+HRdiSXsHc+PaAN
 Gmn7SqwHO4ETlij7HC/FeZicaJ+jrcbtXoqs+jcO3rJRRI+hkip+pxsRVdvkkJZlnaw2
 L6Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=gp4wJsCSm0tHjJuyIf+xycVS0anvvdLgIOG/2Z7wM1g=;
 fh=vxJBzozID4PCgonSqFH1S5mG5ng3K5GLjexzAw53QRg=;
 b=dAyfgSJ2nUhan55Vs0deQ2b5uhf4zmB7BxtlmFte+wfPepLIbiQ6bBTOQ/3ak4zYUF
 E4QcHD7vkpJihBm3p0U7bpuxQSOQcfEQW2t4B0rS2IuBmGR/goNzTz2yOthefR0+oOXC
 CX7yn3WUdkQevzmhHc1JyEWrCnYJrRZgUQr7gZ6XqcIByTR+h4HqGWNi3hNJb/vdph0z
 D5T3sEsRB+v9fM1urUobFFroy0imELpSiHmdGkT0/kFACfPM/fR/NGq8psaQUkyKCwml
 N9b9cqPxYJN8LHkPOx/jEwPBDEu8DYo/he6cg7xuOXM9i1j3YkFeIEIt3hWSJy9abKF+
 4S9g==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797175175; x=1797779975; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=gp4wJsCSm0tHjJuyIf+xycVS0anvvdLgIOG/2Z7wM1g=;
 b=p+Sa4YIK3YSLmVQOoE1glS1+NqD1TYg8wAUNhqdW/P5Qmm7YQUr2Rdae1nxwMaovlY
 VaRkvi4fTB1s4CdcpiS5YkUOTFNsi4tfVIm6TWjibs1F9WVlobQXkEbgvZtCSngTqT0M
 DHq9EXjG4NcnEuFob5OKOZG6xqXRlduB5qlXE8xe3w889k0orvJNi//w3YH8jxqbURrN
 JQyYABH71LUSTS4wF5HjLkMK8rbhF+9rwiQspm6sDm8+ildTjETsmYayZpmXLv2o0gQZ
 e4VEn32arzeFnB0fpwozZh+LvnJdIif8Oi6Rcm/zwyDT/ivQeBflqNDg7y9P8JJ8TsW1
 D6ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797175175; x=1797779975;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=gp4wJsCSm0tHjJuyIf+xycVS0anvvdLgIOG/2Z7wM1g=;
 b=OD/6opOsSFS0pcSK+KNVjcagFm6wkSdZLy0D0unzim4ot1E0vCpn4urAxa5SkGqQzk
 VTvB+PGf1Bk3Wf9NEeYH7K/wpr+r+dsjXcBhsq91cLWB/b3pxsXJgxey5FyHR1B2q8GH
 4bf6k0gRWxeVCjuLjCH0sUPBpjkDphJYCXZYoIp4uANmuCsLis5xp2nivN0EdUFO3kew
 gPZxFPUzO0DN5bq1V3Ddgz+f1lnXdvf9SR6EMuA43gZmW450bcsVvCLABzukqTbYXIFK
 OnshXOzsGAqmrcSPvxlPqkQdtVZtStU6T0JcrTPAMC6Y75JEXzV0gmBxjeleSevU8EAB
 inOg==
X-Forwarded-Encrypted: i=1;
 AL+hErFUE0qv+3vhhV7/z1AUsJkuPoBlfUNV8+QKgt1Y8mykKRGIkZy8E3X3tj9L6q5i/VNvfCWp1fQ2lg==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z89sLTOc+NgMAPVUBcU5W4pdw/ZhXObYXkC6Y5a/IGXAN2sW3g5
 fz6rBfXp87aEdkAKjIRdivcyqBhV2K3Hc/Te9eShU8aWlb+yGlJ+PRy708MlcdKS8DRjV+ehfEQ
 6ZroZ8wldYi4z95dauP5gsF/Pg/bg+QE=
X-Gm-Gg: AZFdTZfkmDuV/C1qdcpEgEpPxeGGDgRXFIQsrYiPS3k3a7AOMI5Q0oiXRq0U1fHTdkf
 0bCHemxQTaWWvg2wW+NTiVR3GMEEuwrOmQ3X8/X+ixximykzJD511Btztf8FCPvdi3yBRoWdWOU
 TXTwceDn5EO1iZkQ7LyRsUScf2Vzj5J3Lat3IFSU+rRMnti9G+lYWBerrz5pQ7OnhM1JPw+Aop3
 VA2a3VFBRC5rYYZJYn6jXN9+DzuHox0xCI68Vt8C5smvfMpM/IfqcX+bvTxD3B4lSYiXoc/w/sr
 /eNvJ2MoS4fHOYs4VSv/nGeb2ulgcnJnCzPLG3ldlEitWcHFS7BM7FAAEssRM9andzroDSrawRn
 c6B2unGe9n1xDzq1oDueldVscTH+SUlHYI84nJQ==
X-Received: by 2002:a05:7022:b193:10b0:191:444:425 with SMTP id
 a92af1059eb24-1b6250e1e39mr2516735c88.2.1797175174921; Sun, 13 Dec 2026
 07:19:34 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 07:19:34 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 07:19:13 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Sun, 13 Dec 2026 07:19:34 -0800
X-Gm-Features: Aa3M54q5b4vyE2JoFpMAnlquTWbmegakQmPkl1F2-tPUCoZcuSxvwjn8FQCc9zE
Message-ID: <CAFJmquDxDvGjjvcFbq=pqECqqYcGD-GyPchmXETBVwL5MAoCLg@mail.gmail.com>
Subject: [PATCH] drm/i915/wa: Fix logical operator for Wa_16025596647
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: luciano.coelho@intel.com, jouni.hogander@intel.com, 
 jani.nikula@linux.intel.com, rodrigo.vivi@intel.com
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Mailman-Approved-At: Sun, 13 Dec 2026 17:33:25 +0000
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
X-Spam-Status: No, score=-13.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=unavailable
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Qianyou Wu <qianywu@gmail.com>

Commit bbcf7efbd1b6 ("drm/i915/display: convert W/As in intel_psr.c to
new framework") inverted the negative guard:

  if (DISPLAY_VER(display) !=3D 20 &&
      !IS_DISPLAY_VERx100_STEP(display, 3000, STEP_A0, STEP_B0))
      return;

into:

  return DISPLAY_VER(display) =3D=3D 20 &&
         IS_DISPLAY_VERx100_STEP(display, 3000, STEP_A0, STEP_B0);

Because DISPLAY_VER(display) cannot simultaneously be 20 and 30,
INTEL_DISPLAY_WA_16025596647 always evaluates to false, leaving the
workaround half-applied on Lunar Lake and Panther Lake A0 (e.g.,
intel_psr_dc5_dc6_wa_init() skips INIT_WORK() while inline checks in
intel_psr.c still use ||).

Fix the operator to ||.

Fixes: bbcf7efbd1b6 ("drm/i915/display: convert W/As in intel_psr.c to
new framework")
Cc: Luca Coelho <luciano.coelho@intel.com>
Cc: Jouni H=C3=B6gander <jouni.hogander@intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: <stable@vger.kernel.org> # v7.1+
Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/gpu/drm/i915/display/intel_display_wa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_wa.c
b/drivers/gpu/drm/i915/display/intel_display_wa.c
index cc0b28d..2b85dc1 100644
--- a/drivers/gpu/drm/i915/display/intel_display_wa.c
+++ b/drivers/gpu/drm/i915/display/intel_display_wa.c
@@ -137,7 +137,7 @@ bool __intel_display_wa(struct intel_display
*display, enum intel_display_wa wa,
 		/* This is a GT workaround. */
 		return display->parent->wa &&
display->parent->wa->wa_16023588340(display->drm);
 	case INTEL_DISPLAY_WA_16025596647:
-		return DISPLAY_VER(display) =3D=3D 20 &&
+		return DISPLAY_VER(display) =3D=3D 20 ||
 			IS_DISPLAY_VERx100_STEP(display, 3000,
 						STEP_A0, STEP_B0);
 	case INTEL_DISPLAY_WA_16029024088:
--=20
2.56.1
