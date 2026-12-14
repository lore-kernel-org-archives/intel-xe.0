Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D812606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:12:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DrN58Tuz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5845710F48A;
	Mon, 14 Dec 2026 10:12:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9A09010F48A
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 10:12:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797243136; x=1828779136;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=EAQBk7mVsem+XMu2VHnvvNLhCaYKg1yIV8pgaMZoTU4=;
 b=DrN58TuzhEXpeyjizXOGyidyBcpB/YTIa3HCj8ZKbtcsVBLWL+3wk+RP
 8hSoPCkGwMWHtUDUWgB7lfvCveTxhZvsGKrj89HQ8SyW1MvqaokygvQp/
 0ZBfHz/ZmPf2nlyagkIWFkp2qIjhY36Ow8yb9TjFfxt7QneUhy5HEfTSS
 kpb0lSP4/RURZWo1Z5hqqCVsdpjf3/MYRlcKO2x+vzH5D4xoP3BmXg3pq
 VwpOJmmFghZ7O42w9zDJRhNap8tZ3Mu7+cZG56nBGOfBFxQt9K+0S3RcL
 tI+/sQ3Jt3FyEC93AvQT/oPNMWED9eEQp8pQ7OfOReT5RCiMHciUTXrc5 g==;
X-CSE-ConnectionGUID: GTh39m6RROWn3EsswOxptA==
X-CSE-MsgGUID: GaF5v3QLQxmWqdrOY19PGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6149159"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6149159"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:11:07 -0800
X-CSE-ConnectionGUID: DVSXFs5CTM6vtxZYQGrklw==
X-CSE-MsgGUID: qMrY38x6Q0+irr2SKDv6rA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16496969"
Received: from dev-417.igk.intel.com ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:11:05 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: arun.r.murthy@intel.com, suraj.kandpal@intel.com, michal.grzelak@intel.com,
 stable@vger.kernel.org,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
Subject: [PATCH v2 1/1] drm/i915/buf_trans: fix NVL's default buf trans table
 for edp
Date: Mon, 14 Dec 2026 11:10:52 +0100
Message-ID: <20261214101052.2162659-1-michal.grzelak@linux.intel.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261210103114.2557047-2-michal.grzelak@linux.intel.com>
References: <20261210103114.2557047-2-michal.grzelak@linux.intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

It is reported that register values implemented in the default edp's low
vswing buf trans table for NVL result in reduced eye's height. This in
turn breaks compliance testing and causes screen flickering under some
conditions.

Use DP1.4's buf trans table for NVL when edp is in HBR3 mode or higher.
Also use DP1.4's buf trans table when panel requests high vswing.
Otherwise use edp's buf trans table.

Reuse edp's vswing selector from VBT#27 to check if panel requested high
vswing.

This commit does not make any changes to vswing/pre-emphasis override.

v1->v2
- invert low vswing check (Sashiko)

Bspec: 20142, 74493
Cc: Suraj Kandpal <suraj.kandpal@intel.com>
Cc: Arun R Murthy <arun.r.murthy@intel.com>
Cc: <stable@vger.kernel.org> # v6.19+
Fixes: c4b2da6dc110 ("drm/i915/ddi: Define LT Phy Swing tables")
Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
index cc5912178d9c..d44fceb72e1a 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c
@@ -1778,7 +1778,8 @@ xe3plpd_get_lt_buf_trans(struct intel_encoder *encoder,
 {
 	if (intel_crtc_has_dp_encoder(crtc_state) && intel_dp_is_uhbr(crtc_state))
 		return intel_get_buf_trans(&xe3plpd_lt_trans_uhbr, n_entries);
-	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP))
+	else if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_EDP) &&
+		 use_edp_low_vswing(encoder) && crtc_state->port_clock < 810000)
 		return intel_get_buf_trans(&xe3plpd_lt_trans_edp, n_entries);
 	else
 		return intel_get_buf_trans(&xe3plpd_lt_trans_dp14, n_entries);
-- 
2.45.2

