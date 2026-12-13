Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE70E606A327
	for <intel-xe@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Gb1f740+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B44610EAC0;
	Sun, 13 Dec 2026 17:33:31 +0000 (UTC)
Received: from mail-dl2-f8.google.com (mail-dl2-f8.google.com [74.125.229.136])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4710510E0B1
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 15:32:36 +0000 (UTC)
Received: by mail-dl2-f8.google.com with SMTP id
 a92af1059eb24-1379d236149so1037185c88.1
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 07:32:36 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797175955; cv=none;
 d=google.com; s=arc-20260327;
 b=ixVvUPK6vcFPQJpQp7fvqcJju9bMS+YYmQ1iSIHDWAUs3CNv9EHIq37RLxSmfuUufD
 c2M7SoTBPbvmYjK3t9U8JNZUHbZ4SlJbxUqjHYAnU1o4+noDdbOBAzJDsXmXDuc7lnkH
 rJF6Q96hJaeQ9+eUlHSbpF6RcK/IYaOD/5Mq2xIwT53wNocHPVMPoD2U0BwIcogmXoLL
 K9sUUiYL5N8vZw1QGF+uphb5xOUhN2X7olfck6I4PMrDjFFSB38wHoh8AYFWlAe3Pxy6
 SfFA9TSngjRWx7eGAoXDPWxaTtOKctuEOUrrWKN0aIFgz+2CbcnWnFSdGu+jRXBLjzik
 YMHA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=JGdQBbEfLeDemrV3LaC8BGBOOmvlUrw0PBh7ydcQCY8=;
 fh=GJVYlk8Fg9MAMlJXqM9LCUhz7mwaNiSeqNPLe8rchak=;
 b=npA5eOtFbtao8saT9I8YOJCuxC5LMqVm/ZgBnhJJG7/T9h893b+rdnWdgPnv6j4197
 efj4popo/wttJEJwEjlTybwCC6SqQepnUYtiNYgLEDP6/Ors6mRQ79QjP5yMbsdoyJvm
 l74BJOj2pYu8aOATRlkreoGniVgFlQ5xevFhOYOuKrIXO46/eHlTdJ11e0GP2SeOT1Es
 pNVRjarJXW6xEcy+ZEj+Ikm0ofrJzlv6CoNWNqOBFQcGSLU+ogmn1sYSiSrxlzK/MULe
 aMPAa5IN1Lo/eVL/OSEUdZ+tYGI8QOHkIj8zXy0iC6eLPWSxqD5+6/B2LCACS91ECnRY
 fPHA==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797175955; x=1797780755; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=JGdQBbEfLeDemrV3LaC8BGBOOmvlUrw0PBh7ydcQCY8=;
 b=Gb1f740+GnvapirMSq8i7v+S/N0svD0DyjQp3ySotwZXuFZRJs4ZlrB8b9O4AeprQN
 ZOQ4SMJv64TjXpE8rPpccD3c4iI2LqB7eJjpvKdEKqsOR8X853CoGeorvODknnq1ft+d
 uzJDV31TBSUbGA/b+f1n3Fplr2grlVC7pXvwymTlz7coTav2exwYlZRyxEp9qMblHU+W
 di3L9W6AGHwDi47+t+Q2o8dxxG+LpQZ+09Cr8PTYgbxw5mQoCYqkCs9pMf7JygyfJTEm
 eZcPOhJf19/V40JWWOWRXFaPK+aDBv8d5ABZk9LQvcWNHMPawUiWI4z/F6E6ktzHAJiI
 Q5uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797175955; x=1797780755;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=JGdQBbEfLeDemrV3LaC8BGBOOmvlUrw0PBh7ydcQCY8=;
 b=2iybMaX8SSeMse+xqi3wexgM8fK7k5Iz6O5PswJRKYExC2Lx7d1EfJBJ1ssAtRWUsm
 Jd4KBwOGkdo32jkaQgJecohhrPGdbweUbpbn4b3DNe9S8jCAEZ03/Mm2bTr7ZHZRq4HD
 Vl3KQjInxyRtoHL+dQ/owrL1kY12IWpOUrihrJIjqy76ZmIdNjtirwUIqTnlglwQDxUw
 w8Jyi8QyAPddpTfGtReCVkyVy1zsk+cXtJupu6TetW1temxipgIQRQMqaXAbvCihtlov
 MuGwvRkdXjnr7FxYbtQ1NGECinAs6QiuCjoORk1Q48upBxhOmbxgq/VR/YJ+qTDOVxNi
 bGHA==
X-Forwarded-Encrypted: i=1;
 AL+hErEzL8aH2FUuc8PPF0CAlDU6oLgsDOiYDgggLKGTDNPsk3i8GfcM1KgHrcZhEGb0UCASzgYozS39iA==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uGvfB+HT9dscYJ3XozdlnI9oybxXNOoBhxHk4u72UX+PhHXG8FK
 KMls9WqjOzFuZPHcXzuCuKbMAA9cYgIRHIhAkqEVxmENoAs5atjtlKeyqI7pdhr23Yml99xIw6g
 upw7Xm3QNb44SIOOTXm8HH3CxYTAotoY=
X-Gm-Gg: AZFdTZeax3gcyMoDXXImHA3+qk3jFCP6QfckyhjCzDkj1qi0JkNFHoC8FMXZJbyjvG3
 w2mDA/TpjSHPynZffr6HJwNwEa9FEkhWiK8jbdXOzxbolH5ZKurCOarb3xUYS4L5NG51bKQr88m
 2xgvPIW39qNw1TFaWeozRpQRxdmrdLcZsMWtBp4obGG1Kvwxj5sFSGlDfJuDB44W7uzAPkL5rp1
 yg4dydrFK7OqU4fQDyQAhfsudqpSEvSgXGsRa8icpBOuqDJsRDAiYXuugExRW8u2MiT9x7156Sw
 7WNFIj2btkVoTbMX+aBlQn6J9bQ+yTzUs9W7FbznEZBozpsgQywlj7+dpr7VrtLZOPQ4N8EOCLw
 P5EUraKthtvUaMR/t6u6gCMK9fmMzisUJUv0uyw==
X-Received: by 2002:a05:7300:8184:b0:386:a9d3:6ce8 with SMTP id
 5a478bee46e88-389fc92e821mr4774127eec.7.1797175955125; Sun, 13 Dec 2026
 07:32:35 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 07:32:33 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 07:32:21 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Sun, 13 Dec 2026 07:32:33 -0800
X-Gm-Features: Aa3M54rwq1_EeAaX4PoDMJoxzA0nyCOJwllff8yPcbVmh-srVVDvrJ9Har_Fplc
Message-ID: <CAFJmquDJg5hnwSWvBbcxzrV1aozCUB2BsUAkxPjXoo1VvOh0qQ@mail.gmail.com>
Subject: [PATCH] drm/i915/dp: Align DSC slice height with SU Y granularity
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: jouni.hogander@intel.com, jani.nikula@linux.intel.com, 
 rodrigo.vivi@intel.com, ankit.k.nautiyal@intel.com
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

Since commit b9a2b0944cf7 ("drm/i915/psr: Ensure panel granularity aligns
with DSC slice height"), psr2_granularity_check() rejects PSR2 selective
update under DSC whenever vdsc_cfg->slice_height % y_granularity !=3D 0.
However, intel_dp_get_slice_height(), updated by commit f1dc979b6088
("drm/i915/dp: Increase slice_height for DP"), starts at 108 and steps
by 2 without considering the sink's SU Y granularity.

On panels such as 3120x2080 (for example, Xiaomi Book Pro 14 2026),
this selects slice_height =3D 130 (130 % 4 =3D=3D 2, and 130 % 8 =3D=3D 2 w=
ith a
Y granularity of 8), causing psr2_granularity_check() to fail and
forcing fallback to PSR1 whenever DSC is active (such as in HDR mode).

When the sink supports PSR2 or Panel Replay selective update and vactive
is divisible by su_y_granularity, first search from roundup(108, step)
in steps of lcm(2, su_y_granularity) for a divisor below vactive, before
falling back to the existing search. On 3120x2080 this selects 160
(13 slices, >=3D 108, divisible by both 4 and 8), while standard modes
such as 1080p, 1440p, and 2160p remain unchanged (108, 120, and 108).

Cc: Jouni H=C3=B6gander <jouni.hogander@intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---
 drivers/gpu/drm/i915/display/intel_dp.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c
b/drivers/gpu/drm/i915/display/intel_dp.c
index bc7d86d..7357969 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1982,8 +1982,13 @@ static int
intel_dp_sink_dsc_version_minor(const u8 dsc_dpcd[DP_DSC_RECEIVER_CAP
 		DP_DSC_MINOR_SHIFT;
 }

-static int intel_dp_get_slice_height(int vactive)
+static int intel_dp_get_slice_height(const struct intel_connector *connect=
or,
+				     int vactive)
 {
+	int su_y_granularity =3D connector->dp.panel_replay_caps.su_support ?
+		connector->dp.panel_replay_caps.su_y_granularity :
+		(connector->dp.psr_caps.su_support ?
+		 connector->dp.psr_caps.su_y_granularity : 0);
 	int slice_height;

 	/*
@@ -1991,7 +1996,21 @@ static int intel_dp_get_slice_height(int vactive)
 	 * lines is an optimal slice height, but any size can be used as long as
 	 * vertical active integer multiple and maximum vertical slice count
 	 * requirements are met.
+	 *
+	 * When the sink supports PSR2 or Panel Replay selective update, prefer
+	 * a slice height divisible by the sink's SU Y granularity so that
+	 * psr2_granularity_check() does not reject selective update under DSC.
 	 */
+	if (su_y_granularity > 1 && vactive % su_y_granularity =3D=3D 0) {
+		int step =3D (su_y_granularity & 1) ?
+			su_y_granularity * 2 : su_y_granularity;
+
+		for (slice_height =3D roundup(108, step); slice_height < vactive;
+		     slice_height +=3D step)
+			if (vactive % slice_height =3D=3D 0)
+				return slice_height;
+	}
+
 	for (slice_height =3D 108; slice_height <=3D vactive; slice_height +=3D 2=
)
 		if (vactive % slice_height =3D=3D 0)
 			return slice_height;
@@ -2020,7 +2039,7 @@ static int intel_dp_dsc_compute_params(const
struct intel_connector *connector,
 	vdsc_cfg->rc_model_size =3D DSC_RC_MODEL_SIZE_CONST;
 	vdsc_cfg->pic_height =3D crtc_state->hw.adjusted_mode.crtc_vdisplay;

-	vdsc_cfg->slice_height =3D intel_dp_get_slice_height(vdsc_cfg->pic_height=
);
+	vdsc_cfg->slice_height =3D intel_dp_get_slice_height(connector,
vdsc_cfg->pic_height);

 	ret =3D intel_dsc_compute_params(crtc_state);
 	if (ret)
--=20
2.56.1
