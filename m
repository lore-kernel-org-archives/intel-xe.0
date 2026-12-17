Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05211606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 14:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=huLe/7Ld
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 967A4113125;
	Thu, 17 Dec 2026 14:47:08 +0000 (UTC)
Received: from tor.source.kernel.org (tor.source.kernel.org [172.105.4.254])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33C1410E976;
 Thu, 17 Dec 2026 07:45:01 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by tor.source.kernel.org (Postfix) with ESMTP id 15A61609D3;
 Thu, 17 Dec 2026 07:45:00 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797493499;
 b=K7fC0AA0U/8RalC7cEQmC9wL/TO8Seic18SQQIbG9rgmQIOnpqBtPMRsw8U/NIcLqG6L
 FRQoAZAIbg6mZnVOPGc6AuW3hscCUdEE2IkFLSz8EmsBPHsOYoxOeogPDGFE95OTRjxhx
 DXNf5u3jkXFB/jEn23VLL+WN1EWWYGU7g4KqDDQ8v5T4NqgmJEF5GKFHyYaYPu9cdiJfX
 jkPxbxyC8Mk1kIRdzJDmS2m3OZP1lNc0Ud0pSit9ycadf3I36BG7IKQYTpfFNDY5vt2O6
 ykkb3LMM/z4f8N9Nx/w186/2oHSYELOcKfynKMpOHjYJCHK5NvdNd2p7HJ5Ps43nwIA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797493499;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
 Content-Type:MIME-Version:X-Mailer:X-Developer-Signature:
 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=HNIEqm6hG4qosF6qmCTfq/lt/TyssQLMEWYjg7xbT3g=;
 b=AmlFbY5TVz0pgw0WRR8wfEwq8fGJjnjMmScRFQF5nUstXgFSes7AY5H+g7gmjP8Xbp/a
 YjYALWmK3veK+daWxb2Ux1sjmDxdmndBKmeB/IhzTLXqMUNNJzktYtbQ+hdAOLwb9d4kY
 Oq8F3cAPXyIW7KKK/o1ytlR4qZeqQezdHemjahndwbE48Nhvk/kiSNL3MjgSTNnPucHyU
 5R140ptLumZXYk/ZmlERleH2BhBeLHLwajRsWg2zmbCgWF70O0+5d/LLcdnpqvQ2YKuo3
 2qMteLAt5rWRU7uOcgokYHUft/d2KuGKRLb22zWmGUE33JN6FO48wL75Lh84llB+oIg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 0B8D11F01564;
 Thu, 17 Dec 2026 07:44:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493499;
 bh=HNIEqm6hG4qosF6qmCTfq/lt/TyssQLMEWYjg7xbT3g=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=huLe/7Ld/sudfN3cjzInv1LoD1JszYjaoF1rRRLMCK7xXvNufYjtZoy6jQ2Yc/NPj
 FQfH0yiJImOYeTecLnUi7vrHvlc5bUTO3tpxF0zx78SSPVRWDRvjeRhvVLuj0Rbu22
 yxN1/o55+wH7AS0eijWBJ2yr8LZ5X6eYcMcQwav9DrvjEYt5BFtBSFfFWgLL5jSmwz
 HZaDJ/IHZQhzDkBeQUirWLWwHE7+TxKR7ebRWEMBbrCcBRdMzXTlnf8GZv9bJeUS4n
 j2+ChPjhoK22/jdb+Hcne+MqOclUNGS27bjdZj/AVB1XY8cZ5m0LZjKnmnJF+g1ozg
 uwHo67nItztog==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 83C1254ACD;
 Thu, 17 Dec 2026 07:44:58 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: =?utf-8?q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Mika Kahola <mika.kahola@intel.com>, 
 Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH RESEND] drm/i915/psr: Quirk SU Y granularity to 8 on Xiaomi
 Book Pro 14 2026
Date: Thu, 17 Dec 2026 15:44:57 +0800
Message-Id: <20261217-xiaomi-psr2-su-gran-resend-1-1797493497@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493497; l=7179;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=tYJGUQOx+K2ZCmBALslegEqKctnn7LvbzpKFy9xm3HY=;
 b=drLZXx/m4lFDUXIv3G5nBztG6VoNqiNiy7oP9FJz51EYO7ckuC+GWTxKvcoYbO52iRijOcZsp
 BY7CgmFl1wKAJ3dSn0pAiMbkUn3ylG6cibXe1ekXkJ6iXX8IRfeu9U7
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 14:47:05 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: qianywu@gmail.com
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Qianyou Wu <qianywu@gmail.com>

The eDP OLED panel on Xiaomi Book Pro 14 2026 (EDID EDO/0x4503,
"EDO14.55", 3120x2080@120Hz/60Hz, Himax TCON DPCD OUI 94-0b-d5)
advertises DP_PSR2_SU_Y_GRANULARITY = 4 (DPCD 0x0074 = 0x04), but the
sink hardware actually requires 8-line vertical alignment for PSR2
selective updates.

On a Xiaomi Book Pro 14 2026 (8086:b080, subsystem 1d72:2424), any
partial selective update with y1 or y2 congruent to 4 (mod 8) -- e.g.
PSR2_MAN_TRK_CTL = 0x8064080f (y = 100..2064) -- immediately produces
horizontal display corruption and triggers DPCD 0x2006 = 0x01 (PSR link
CRC error). Enforcing a minimum SU Y granularity of 8 eliminates all
corruption at both 120 Hz and 60 Hz, including strictly 8-aligned
(non-16-aligned) updates such as y = 456..1096 and y = 96..1992, while
keeping Sink PSR error status at 0x0 and entering PSR2 sleep/standby
normally (2080 is divisible by 8).

Replace the earlier QUIRK_DISABLE_PSR2 workaround for Xiaomi Book Pro 14
2026 with a DPCD quirk (QUIRK_PSR2_MIN_SU_Y_GRANULARITY_8) scoped to
subsystem 1d72:2424 and sink OUI 94-0b-d5 with DEVICE_ID_ANY (covering
both 0xb080 and 0xb081 SKUs), restoring PSR2 selective fetch support.
Since Xiaomi Book Pro 14 2026 was the sole user of QUIRK_DISABLE_PSR2,
remove the unused quirk as well.

Fixes: 5e79af5db00b ("drm/i915/psr: Disable PSR2 on Xiaomi Book Pro 14 2026 as a quirk")
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/7677
Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9575
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9789
Cc: Jouni Högander <jouni.hogander@intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Mika Kahola <mika.kahola@intel.com>
Cc: <stable@vger.kernel.org> # v7.2+
Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---

Resending cleanly via b4 web submission (the previous copy sent via Gmail API
had lines >78 chars hard-wrapped, causing git am / CI to fail). No code changes.

Re: Jouni's question on how this was figured out -- after narrowing the display
corruption to PSR2 selective updates (DPCD 0x2006 = 0x01) on 7.3.8, I added a
small debug module parameter on xe to live-override SU Y granularity (4/8/16/32)
and other PSR2 knobs, cycled PSR via i915_edp_psr_debug, and correlated
intel_reg PSR2_MAN_TRK_CTL (0x60910) with DPCD 0x2006 W1C reads over
/dev/drm_dp_aux0 while moving the cursor. Every partial SU with y1 or y2 == 4
(mod 8) immediately triggered DPCD 0x2006 = 0x01 and horizontal corruption,
whereas >= 8 alignment (including non-16 multiples like y=456..1096 and
y=96..1992) stayed completely clean.

Hardware capture notes (Xiaomi Book Pro 14 2026, TM2424, 8086:b080, 1d72:2424):
  EDID: EDO/0x4503 ("EDO14.55"), 3120x2080@120Hz (vtotal=2232) & 60Hz (vtotal=4464)
  DPCD 0x0070..0x0074: 03 30 30 0c 04 (PSR2+Y, SU gran req, X=3120, Y=4)
  DPCD 0x0400..0x0408: 94 0b d5 00 00 00 00 00 00 (Himax TCON OUI 94-0b-d5)
  Tested A-B-A on drm-tip-equivalent 7.3.8: y_gran=4 corrupts immediately
  (PSR2_MAN_TRK_CTL=0x8064080f, y=100..2064, DPCD 0x2006=0x01); y_gran=8/16/32
  clean at both 120Hz (y=456..1096) and 60Hz (y=96..1992), DPCD 0x2006=0x00.

 drivers/gpu/drm/i915/display/intel_psr.c    |  6 ++---
 drivers/gpu/drm/i915/display/intel_quirks.c | 26 +++++++++++++--------
 drivers/gpu/drm/i915/display/intel_quirks.h |  2 +-
 3 files changed, 20 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
index 6c68d63..14e2fdc 100644
--- a/drivers/gpu/drm/i915/display/intel_psr.c
+++ b/drivers/gpu/drm/i915/display/intel_psr.c
@@ -526,6 +526,9 @@ static void _psr_compute_su_granularity(struct intel_dp *intel_dp,
 		y = 1;
 
 exit:
+	if (intel_has_dpcd_quirk(intel_dp, QUIRK_PSR2_MIN_SU_Y_GRANULARITY_8))
+		y = max_t(u8, y, 8);
+
 	connector->dp.psr_caps.su_w_granularity = le16_to_cpu(w);
 	connector->dp.psr_caps.su_y_granularity = y;
 }
@@ -685,9 +688,6 @@ static void _psr_init_dpcd(struct intel_dp *intel_dp, struct intel_connector *co
 
 	connector->dp.psr_caps.sync_latency = intel_dp_get_sink_sync_latency(intel_dp);
 
-	if (intel_has_quirk(display, QUIRK_DISABLE_PSR2))
-		return;
-
 	if (DISPLAY_VER(display) >= 9 &&
 	    connector->dp.psr_caps.dpcd[0] >= DP_PSR2_WITH_Y_COORD_IS_SUPPORTED) {
 		bool y_req = connector->dp.psr_caps.dpcd[1] &
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.c b/drivers/gpu/drm/i915/display/intel_quirks.c
index ec3a79c..f5690a7 100644
--- a/drivers/gpu/drm/i915/display/intel_quirks.c
+++ b/drivers/gpu/drm/i915/display/intel_quirks.c
@@ -94,12 +94,6 @@ static void quirk_disable_edp_panel_replay(struct intel_dp *intel_dp)
 	drm_info(display->drm, "Applying disable Panel Replay quirk\n");
 }
 
-static void quirk_disable_psr2(struct intel_display *display)
-{
-	intel_set_quirk(display, QUIRK_DISABLE_PSR2);
-	drm_info(display->drm, "PSR2 support not currently available for this setup, applying disable PSR2 quirk\n");
-}
-
 static void quirk_enable_dpcd_backlight(struct intel_dp *intel_dp)
 {
 	struct intel_display *display = to_intel_display(intel_dp);
@@ -118,6 +112,14 @@ static void quirk_allow_edp_joiner(struct intel_display *display)
 	drm_info(display->drm, "Applying allow eDP joiner quirk\n");
 }
 
+static void quirk_psr2_min_su_y_granularity_8(struct intel_dp *intel_dp)
+{
+	struct intel_display *display = to_intel_display(intel_dp);
+
+	intel_set_dpcd_quirk(intel_dp, QUIRK_PSR2_MIN_SU_Y_GRANULARITY_8);
+	drm_info(display->drm, "Applying PSR2 minimum SU Y granularity of 8 quirk\n");
+}
+
 struct intel_quirk {
 	int device;
 	int subsystem_vendor;
@@ -278,10 +280,6 @@ static struct intel_quirk intel_quirks[] = {
 	/* HP Pavilion Plus Laptop 14-ew1xxx */
 	{ 0x7d55, 0x103c, 0x8c31, quirk_edp_limit_rate_hbr2 },
 
-	/* Xiaomi Book Pro 14 2026 */
-	{ 0xb081, 0x1d72, 0x2424, quirk_disable_psr2 },
-	{ 0xb080, 0x1d72, 0x2424, quirk_disable_psr2 },
-
 	/* ASUS ROG Strix SCAR 18 G835LXG */
 	{ 0x7d67, 0x1043, 0x3b29, quirk_allow_edp_joiner },
 };
@@ -327,6 +325,14 @@ static const struct intel_dpcd_quirk intel_dpcd_quirks[] = {
 		.sink_oui = SINK_OUI(0x38, 0xec, 0x11),
 		.hook = quirk_enable_dpcd_backlight,
 	},
+	/* Xiaomi Book Pro 14 2026 */
+	{
+		.device = DEVICE_ID_ANY,
+		.subsystem_vendor = 0x1d72,
+		.subsystem_device = 0x2424,
+		.sink_oui = SINK_OUI(0x94, 0x0b, 0xd5),
+		.hook = quirk_psr2_min_su_y_granularity_8,
+	},
 };
 
 void intel_init_quirks(struct intel_display *display)
diff --git a/drivers/gpu/drm/i915/display/intel_quirks.h b/drivers/gpu/drm/i915/display/intel_quirks.h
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
-- 
2.56.1



