Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2B9FC606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 14:47:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AFDItDDu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE65D11312F;
	Thu, 17 Dec 2026 14:47:13 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18DE710E976;
 Thu, 17 Dec 2026 07:45:08 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id F049C40AB5;
 Thu, 17 Dec 2026 07:45:07 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797493507;
 b=eEoakEwUCL2NuW4ivMufiPq0kRIgoYZNib6jcOy/F+tAbYe8Orx6JbdeRw8aeDJXZbEc
 nOLrsWu2H2vhzqztESz4gkWso+eH5njRuWlPaURkOIaj8B1CT3OtcqWKC8RZDcno6tnfx
 ncE8eH4RRoJtEV5+Fkrxy4oaD03Kub0RQbwGU0lpSOQU+cWLqs6TJgwD6+kAIlmDBM8kc
 TL+l8ASgAXQo80gbyXvDDeUnYgcThYT71q3WWEL/Cr/opJcxP6VlwrNmuU+IVLHl5NMyS
 wuntjRgvpX5RJsyX80goo7F/oxjgGqDPRfozM3IstCWWpb+Fpd9pHNPI6/pbECvHgyQ==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797493507;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
 Content-Type:MIME-Version:X-Mailer:X-Developer-Signature:
 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=3BbGw44ScB/8v0BIESX8sT4nRT+hQZ99PADUGpzKrw0=;
 b=hZ0h3yR9hbT2C4DxpawbjywNamqnQQoOa9OIGTHyJQY2+NGgm+gHqB1Qk++b+FTGrvoQ
 Hpe7+iNW8Zx6hjfTxD91K8Zz3ByT/6LaV/NqyzDEthxJcQJh2Jl5k8Txk/HucBkXo2yA3
 3JE1hfC3BmMtUc9fRqHtc5gQIO4/WSVBAmRCc4ZSdP0PSQUUjIwhfE5JWnCqGDYdjTLDv
 WyoDvUs0aPbp7rvurrfHK7Um8R6dTFnbgFy+BRe+3NO1Zv019H3Dg1ZBU0jUlhw6cp91w
 f6+tkB3WKTCs0VjHmDVL+1SjS1W3E8Z7RI42LutxnY8zg6xesejqYg7UIpS9sq0YGHw==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id 405391F01564;
 Thu, 17 Dec 2026 07:45:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493507;
 bh=3BbGw44ScB/8v0BIESX8sT4nRT+hQZ99PADUGpzKrw0=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=AFDItDDuVICXFz+uBQD71fcDwktC4qhhV+e46YGZsxUHqkPf8//LFZBqCFl6bJ8tQ
 uj2gr0LP8kuEUqV5xo0VnU32TRq/EdQLipxYFN1yieZnWtMjJF5SnGT7rN9PkY4LOF
 kofLN6Qmv63STejyhPxoyktvU+68ftgdK07u6bYkIk1XONzzegouxTCzpR4ONob8dz
 Ib57C0PaJJ6kaJF+pRpvP0xNuikopTdiL3rie5VQgEaDMzAiTZ1GFr0ASy6HCSIiKM
 eAQuaJE3RBZkvMUVfp+uk5EDduu38ke2dy7uf22icQp68C0zXz/0Ermwwv7LN726cd
 IBLbwOmP8cXVA==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id C63F854ADE;
 Thu, 17 Dec 2026 07:45:06 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: =?utf-8?q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Ankit Nautiyal <ankit.k.nautiyal@intel.com>, Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH RESEND] drm/i915/dp: Align DSC slice height with SU Y
 granularity
Date: Thu, 17 Dec 2026 15:44:59 +0800
Message-Id: <20261217-i915-dp-dsc-slice-resend-1-1797493497@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493506; l=3836;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=5zzEsYczo0yHKP5gBysaHje1cD5jJC6M5/c4ZPjiEFg=;
 b=xy+HT9MMNFOO+THh7Im16aKAMhN2nwoFLrXVw+5mLZG4tqQ5WiBLKCPFiN3+WjGSoVf52LBDQ
 B/sEs7lQ9H/ARvL+E+45HTcfeaNt4CKdno59uwgkFohj/6pUOiu+Ov0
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

Since commit b9a2b0944cf7 ("drm/i915/psr: Ensure panel granularity aligns
with DSC slice height"), psr2_granularity_check() rejects PSR2 selective
update under DSC whenever vdsc_cfg->slice_height % y_granularity != 0.
However, intel_dp_get_slice_height(), updated by commit f1dc979b6088
("drm/i915/dp: Increase slice_height for DP"), starts at 108 and steps
by 2 without considering the sink's SU Y granularity.

On panels such as 3120x2080 (for example, Xiaomi Book Pro 14 2026),
this selects slice_height = 130 (130 % 4 == 2, and 130 % 8 == 2 with a
Y granularity of 8), causing psr2_granularity_check() to fail and
forcing fallback to PSR1 whenever DSC is active (such as in HDR mode).

When the sink supports PSR2 or Panel Replay selective update and vactive
is divisible by su_y_granularity, first search from roundup(108, step)
in steps of lcm(2, su_y_granularity) for a divisor below vactive, before
falling back to the existing search. On 3120x2080 this selects 160
(13 slices, >= 108, divisible by both 4 and 8), while standard modes
such as 1080p, 1440p, and 2160p remain unchanged (108, 120, and 108).

Cc: Jouni Högander <jouni.hogander@intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---

Resending cleanly via b4 web submission (the previous copy sent via Gmail API
had lines >78 chars hard-wrapped, causing git am to fail). No code changes.

 drivers/gpu/drm/i915/display/intel_dp.c | 23 +++++++++++++++++++++--
 1 file changed, 21 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
index bc7d86d..7357969 100644
--- a/drivers/gpu/drm/i915/display/intel_dp.c
+++ b/drivers/gpu/drm/i915/display/intel_dp.c
@@ -1982,8 +1982,13 @@ static int intel_dp_sink_dsc_version_minor(const u8 dsc_dpcd[DP_DSC_RECEIVER_CAP
 		DP_DSC_MINOR_SHIFT;
 }
 
-static int intel_dp_get_slice_height(int vactive)
+static int intel_dp_get_slice_height(const struct intel_connector *connector,
+				     int vactive)
 {
+	int su_y_granularity = connector->dp.panel_replay_caps.su_support ?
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
+	if (su_y_granularity > 1 && vactive % su_y_granularity == 0) {
+		int step = (su_y_granularity & 1) ?
+			su_y_granularity * 2 : su_y_granularity;
+
+		for (slice_height = roundup(108, step); slice_height < vactive;
+		     slice_height += step)
+			if (vactive % slice_height == 0)
+				return slice_height;
+	}
+
 	for (slice_height = 108; slice_height <= vactive; slice_height += 2)
 		if (vactive % slice_height == 0)
 			return slice_height;
@@ -2020,7 +2039,7 @@ static int intel_dp_dsc_compute_params(const struct intel_connector *connector,
 	vdsc_cfg->rc_model_size = DSC_RC_MODEL_SIZE_CONST;
 	vdsc_cfg->pic_height = crtc_state->hw.adjusted_mode.crtc_vdisplay;
 
-	vdsc_cfg->slice_height = intel_dp_get_slice_height(vdsc_cfg->pic_height);
+	vdsc_cfg->slice_height = intel_dp_get_slice_height(connector, vdsc_cfg->pic_height);
 
 	ret = intel_dsc_compute_params(crtc_state);
 	if (ret)
-- 
2.56.1



