Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BEEC606A32D
	for <intel-xe@archiver.kernel.org>; Sun, 13 Dec 2026 17:33:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wHeTjxP9
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A95A10F22B;
	Sun, 13 Dec 2026 17:33:26 +0000 (UTC)
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0794110E51B
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 14:52:34 +0000 (UTC)
Received: by mail-dy2-f9.google.com with SMTP id
 5a478bee46e88-38752b8f3c5so573691eec.0
 for <intel-xe@lists.freedesktop.org>; Sun, 13 Dec 2026 06:52:34 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797173554; cv=none;
 d=google.com; s=arc-20260327;
 b=YqFKYRYHQr7M7j0SJMyJL/LCJiMtA6XbPp9hoTk3s6GrbXMAQZUJkCgQRtHZiV9u1F
 ITsGsTBDF11ZQ1mm1kan48bN83+5VkkoGqp2YDRJmHX2pj2rwmnFhSbrKa2HtmnjBoEj
 i0AZwZ/GorDIJ4K+0Q5UgfIEELNPm2Rki5rjkk86blXgehH8Cu+CEFsMupnbGI6OzDiN
 bgjWWQ75U0QpmNoXAfCQyLismlp4THdf5Krf1NOCWLEchCVfu+IX0nUvwxda18ahexZI
 Lx7DaLH4fGNc/V7mKVivB38xVrR5halKR0k4ght5tDx3q17oMg63pWoUCO6MeeW+xPco
 jAdA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=content-transfer-encoding:cc:to:subject:message-id:date:from
 :mime-version:dkim-signature;
 bh=4qb/pHm6ujpNr8kHoZig4ytNnNChUU9CtOgpnVvuhJQ=;
 fh=0xjA4W6aC+BnArh8AA0F49KSgB3LcZMtoo2uzxlYFSk=;
 b=k4/1umsUkzMaCJXv+Ht15meW0m+dLOjULxfquTq8u2NZT6Wv0SY/YOELC7BG+j/d/N
 g3+ro/VuA3TByhEzF7/5M3XzT/PDaYIEXjvuJyfZ6SLlRN9sJ2rvhoFRBjHkv9E3pUu1
 2g9rWGTdZYDvnhiIFQedsuset9XKQpKi5KeaVcUx8TSDYKOWxQCWy5TrrYbuVXbcriYg
 +5juBt60MEAJOD2WO2Mv6rRQdWZ+33vhTw+M9s5LoMQ4PnsxilvuVs51Z2gwuZ0d28dW
 dasrEuKdMl/vcOo4dCqNRNX1lapid1H9rI9H18RIHEugySNE6nXYz3wik6GtXqCbFPQl
 CKmw==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1797173554; x=1797778354; darn=lists.freedesktop.org;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
 :content-type; bh=4qb/pHm6ujpNr8kHoZig4ytNnNChUU9CtOgpnVvuhJQ=;
 b=wHeTjxP9MpGekvFSYysK/nADKZhFDW6RLMIjwjqVh0hmFgAc55f318f6oxKImdOXLC
 9JvSyWOfBmjyv4pQPkDx9KEEUNtnqyyVTEMEp0Wz8HP9TJkP6zJmy7u10h0Gho5bzKUQ
 RT6djnjziHgePKcVh4hj+exK4F8fnOsC8LggKnSJ2BIc9NaYA5Z77FZyZ/bf4YtyDQk9
 DKGLSG22UT1xRyNVg+KOHjZqxckeJ8dQaVQSklDeQYh9AWpHzq3C7Ss+ETPAzfzBsum0
 e360ICJnENnEtcWvBMEboZlq8+WNoeQ0KJhV5Gbv2CXBCThw4mXuAOjK7YERL3ITHp7h
 0R0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797173554; x=1797778354;
 h=content-transfer-encoding:content-type:cc:to:subject:message-id
 :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=4qb/pHm6ujpNr8kHoZig4ytNnNChUU9CtOgpnVvuhJQ=;
 b=m8vZl7Win1l3AduhrizrgwCB5xlz2mekEALxfT8FQr6GKW8G15hRxBVJNXfSKtmZKe
 K9DCrh72X0asW6AQF1lIQDQLlFCBq6ryOWlrrRad+oiERG721CcykQYVJlzCDJMX8EIG
 nL1llvCPh3zVvRd/jrX4zEiiT1cZH7NYMR5kaE4bB1YiE8n2TZK8SvQhxexwJ0sqWc9O
 Sb2sPxV4DdRcQBl/M0huFKD7wUdUrGQDuwFDUJEPZeBT7ePJkrTTrGC5qEtK+dFwboh/
 QpruqjPwqQWEqidu39ya9lCt1O6SHoO+RT6bL+yuzMUMQQXDZVhF/uVaBGrokJgZtkjv
 KJzQ==
X-Forwarded-Encrypted: i=1;
 AL+hErHMXEMl48JqpZD00giyB7FpxVYgRJgvHgV5HTuhJNEhVHyhXVjekHLTxWG+AUC5PYdIHerDNFilkg==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uFhFYd/uKADwP8sKz3axnJig8kIt3n1siZ8t/FaMSyC6rs+XO7B
 CQVdhTGoDKg3r/S0DIszqLO7VwJhJJVLExTEdQkfuGDajpBb69EOdsl2ElXIGL2jytlTyG1odwc
 0vRAo3qco/LrxAzvHCtb+tpvURKy74KU=
X-Gm-Gg: AZFdTZcIIud+HsfcF3zPej0rn7BI8pyrgttq78XGxq54d6Q8yVxkaVPLiuytlRNKtJP
 Ij1xA3LtKOZoUPlhviYc/KNFndoK5ahZ4CpcUujv2GYi5S8uYkd72P7rfTt7KzpP3o2zQtKiBU6
 yXFGLjmqh32VY4X4OJuB48nUYuispBimnp5+4mZvyuV+NLcaZrJ2QLDkaSVDuv0AI0tZKNzi6ag
 px7+lEO3FlkZkbCQ7qtLV7BceEuK+AFMGFv6hRnfqGdNqQwTog+WQQxyh9xVREFO0RuRup+n4fR
 VcuqveAVwL6l2snwuCLvLOSPZ4xFvIxXx2XlA/jc8Sw6erNM0Iebx0plstWzquVTQ09QRVnAJPx
 in0StlcBhBuAZ+0Q7rRlm5H3mjPt9x6kavAcv8A==
X-Received: by 2002:a05:7301:9c81:b0:378:314:4042 with SMTP id
 5a478bee46e88-389fc937113mr4563349eec.14.1797173554101; Sun, 13 Dec 2026
 06:52:34 -0800 (PST)
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 06:52:32 -0800
Received: from 1087654160852 named unknown by gmailapi.google.com with
 HTTPREST; Sun, 13 Dec 2026 06:52:10 -0800
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: wu qianyou <qianywu@gmail.com>
Date: Sun, 13 Dec 2026 06:52:32 -0800
X-Gm-Features: Aa3M54pVQqqhHsBULBMcQjJ9nvY2KiPKKBfu6oGCQNKQkESz3jogVR2Nai-MgQY
Message-ID: <CAFJmquDis6PxdOj7oYJ36ixuGvuq5JnKaz4ZsXSxfH4JePHUKA@mail.gmail.com>
Subject: [PATCH] drm/i915/psr: Quirk SU Y granularity to 8 on Xiaomi Book Pro
 14 2026
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: jouni.hogander@intel.com, jani.nikula@linux.intel.com, 
 rodrigo.vivi@intel.com, mika.kahola@intel.com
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

The eDP OLED panel on Xiaomi Book Pro 14 2026 (EDID EDO/0x4503,
"EDO14.55", 3120x2080@120Hz/60Hz, Himax TCON DPCD OUI 94-0b-d5)
advertises DP_PSR2_SU_Y_GRANULARITY =3D 4 (DPCD 0x0074 =3D 0x04), but the
sink hardware actually requires 8-line vertical alignment for PSR2
selective updates.

On a Xiaomi Book Pro 14 2026 (8086:b080, subsystem 1d72:2424), any
partial selective update with y1 or y2 congruent to 4 (mod 8) -- e.g.
PSR2_MAN_TRK_CTL =3D 0x8064080f (y =3D 100..2064) -- immediately produces
horizontal display corruption and triggers DPCD 0x2006 =3D 0x01 (PSR link
CRC error). Enforcing a minimum SU Y granularity of 8 eliminates all
corruption at both 120 Hz and 60 Hz, including strictly 8-aligned
(non-16-aligned) updates such as y =3D 456..1096 and y =3D 96..1992, while
keeping Sink PSR error status at 0x0 and entering PSR2 sleep/standby
normally (2080 is divisible by 8).

Replace the earlier QUIRK_DISABLE_PSR2 workaround for Xiaomi Book Pro 14
2026 with a DPCD quirk (QUIRK_PSR2_MIN_SU_Y_GRANULARITY_8) scoped to
subsystem 1d72:2424 and sink OUI 94-0b-d5 with DEVICE_ID_ANY (covering
both 0xb080 and 0xb081 SKUs), restoring PSR2 selective fetch support.
Since Xiaomi Book Pro 14 2026 was the sole user of QUIRK_DISABLE_PSR2,
remove the unused quirk as well.

Fixes: 5e79af5db00b ("drm/i915/psr: Disable PSR2 on Xiaomi Book Pro 14
2026 as a quirk")
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/7677
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9575
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9789
Cc: Jouni H=C3=B6gander <jouni.hogander@intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Mika Kahola <mika.kahola@intel.com>
Cc: <stable@vger.kernel.org> # v7.2+
Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---

Hardware capture notes (Xiaomi Book Pro 14 2026, TM2424, 8086:b080, 1d72:24=
24):
  EDID: EDO/0x4503 ("EDO14.55"), 3120x2080@120Hz (vtotal=3D2232) & 60Hz
(vtotal=3D4464)
  DPCD 0x0070..0x0074: 03 30 30 0c 04 (PSR2+Y, SU gran req, X=3D3120, Y=3D4=
)
  DPCD 0x0400..0x0408: 94 0b d5 00 00 00 00 00 00 (Himax TCON OUI 94-0b-d5)
  Tested A-B-A on drm-tip-equivalent 7.3.8: y_gran=3D4 corrupts immediately
  (PSR2_MAN_TRK_CTL=3D0x8064080f, y=3D100..2064, DPCD 0x2006=3D0x01); y_gra=
n=3D8/16/32
  clean at both 120Hz (y=3D456..1096) and 60Hz (y=3D96..1992), DPCD 0x2006=
=3D0x00.
  Base: drm-tip 28a267bdafae (2026-12-12).

 drivers/gpu/drm/i915/display/intel_psr.c    |  6 ++---
 drivers/gpu/drm/i915/display/intel_quirks.c | 26 +++++++++++++--------
 drivers/gpu/drm/i915/display/intel_quirks.h |  2 +-
 3 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c
b/drivers/gpu/drm/i915/display/intel_psr.c
index 6c68d63..14e2fdc 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -526,6 +526,9 @@ static void _psr_compute_su_granularity(struct
intel_dp *intel_dp,
 		y =3D 1;

 exit:
+	if (intel_has_dpcd_quirk(intel_dp, QUIRK_PSR2_MIN_SU_Y_GRANULARITY_8))
+		y =3D max_t(u8, y, 8);
+
 	connector->dp.psr_caps.su_w_granularity =3D le16_to_cpu(w);
 	connector->dp.psr_caps.su_y_granularity =3D y;
 }
@@ -685,9 +688,6 @@ static void _psr_init_dpcd(struct intel_dp
*intel_dp, struct intel_connector *co

 	connector->dp.psr_caps.sync_latency =3D
intel_dp_get_sink_sync_latency(intel_dp);

-	if (intel_has_quirk(display, QUIRK_DISABLE_PSR2))
-		return;
-
 	if (DISPLAY_VER(display) >=3D 9 &&
 	    connector->dp.psr_caps.dpcd[0] >=3D DP_PSR2_WITH_Y_COORD_IS_SUPPORTED=
) {
 		bool y_req =3D connector->dp.psr_caps.dpcd[1] &
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c
b/drivers/gpu/drm/i915/display/intel_quirks.c
index ec3a79c..f5690a7 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -94,12 +94,6 @@ static void quirk_disable_edp_panel_replay(struct
intel_dp *intel_dp)
 	drm_info(display->drm, "Applying disable Panel Replay quirk\n");
 }

-static void quirk_disable_psr2(struct intel_display *display)
-{
-	intel_set_quirk(display, QUIRK_DISABLE_PSR2);
-	drm_info(display->drm, "PSR2 support not currently available for
this setup, applying disable PSR2 quirk\n");
-}
-
 static void quirk_enable_dpcd_backlight(struct intel_dp *intel_dp)
 {
 	struct intel_display *display =3D to_intel_display(intel_dp);
@@ -118,6 +112,14 @@ static void quirk_allow_edp_joiner(struct
intel_display *display)
 	drm_info(display->drm, "Applying allow eDP joiner quirk\n");
 }

+static void quirk_psr2_min_su_y_granularity_8(struct intel_dp *intel_dp)
+{
+	struct intel_display *display =3D to_intel_display(intel_dp);
+
+	intel_set_dpcd_quirk(intel_dp, QUIRK_PSR2_MIN_SU_Y_GRANULARITY_8);
+	drm_info(display->drm, "Applying PSR2 minimum SU Y granularity of 8 quirk=
\n");
+}
+
 struct intel_quirk {
 	int device;
 	int subsystem_vendor;
@@ -278,10 +280,6 @@ static struct intel_quirk intel_quirks[] =3D {
 	/* HP Pavilion Plus Laptop 14-ew1xxx */
 	{ 0x7d55, 0x103c, 0x8c31, quirk_edp_limit_rate_hbr2 },

-	/* Xiaomi Book Pro 14 2026 */
-	{ 0xb081, 0x1d72, 0x2424, quirk_disable_psr2 },
-	{ 0xb080, 0x1d72, 0x2424, quirk_disable_psr2 },
-
 	/* ASUS ROG Strix SCAR 18 G835LXG */
 	{ 0x7d67, 0x1043, 0x3b29, quirk_allow_edp_joiner },
 };
@@ -327,6 +325,14 @@ static const struct intel_dpcd_quirk
intel_dpcd_quirks[] =3D {
 		.sink_oui =3D SINK_OUI(0x38, 0xec, 0x11),
 		.hook =3D quirk_enable_dpcd_backlight,
 	},
+	/* Xiaomi Book Pro 14 2026 */
+	{
+		.device =3D DEVICE_ID_ANY,
+		.subsystem_vendor =3D 0x1d72,
+		.subsystem_device =3D 0x2424,
+		.sink_oui =3D SINK_OUI(0x94, 0x0b, 0xd5),
+		.hook =3D quirk_psr2_min_su_y_granularity_8,
+	},
 };

 void intel_init_quirks(struct intel_display *display)
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h
b/drivers/gpu/drm/i915/display/intel_quirks.h
index c64d0fc..1bd25a5 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.h
+++ b/drivers/gpu/drm/i915/display/intel_quirks.h
@@ -22,9 +22,9 @@ enum intel_quirk_id {
 	QUIRK_FW_SYNC_LEN,
 	QUIRK_EDP_LIMIT_RATE_HBR2,
 	QUIRK_DISABLE_EDP_PANEL_REPLAY,
-	QUIRK_DISABLE_PSR2,
 	QUIRK_ENABLE_DPCD_BACKLIGHT,
 	QUIRK_ALLOW_EDP_JOINER,
+	QUIRK_PSR2_MIN_SU_Y_GRANULARITY_8,
 };

 void intel_init_quirks(struct intel_display *display);
--=20
2.56.1
