Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DCB50606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 17:02:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FCHMd9xA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A8BE710E9FA;
	Fri, 11 Dec 2026 17:02:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6BBE10EE3C
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 17:02:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797008538; x=1828544538;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=6LR53jmc30UFvx7mnePZ/dwc9UZvfvEmkl+b/w5JaVI=;
 b=FCHMd9xABAYpYNpFy64IfhKEaomjprNKlMPWOG1TktBa2HvbPZu8wzhH
 0qDDB5QHgPTwQoxRDj1vq3xRfhU94qJ7WOpaN5gt69JdqNVcbJoh5KLnA
 c70ICCuaBgPFD9e9Yn4JrGxY0Ld9DRDnVleOSUof3iWZbEfZKyJdaZvhr
 LNCF8XukgICKBHBClJoJBjecanK2hmgi6EpbO4DFOdV/q5ReHzQdKQrwo
 anKP9o73vYodIwIsaW4AjKAuW8bHPj185XhFh3byjt/a42VdQiR/6+Op0
 D0ExuF0frZwbMGik3BSFP7LHe+Cogq2yRy5CjTTHCB9NTsywkzqiGQKzF w==;
X-CSE-ConnectionGUID: KLfn1FtfS9S7Vyqcgow2BA==
X-CSE-MsgGUID: bzs3MtoBT8K+1OKa/fle2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5910135"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5910135"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:02:18 -0800
X-CSE-ConnectionGUID: VIxTAhkoTHGTXWF+miPzLQ==
X-CSE-MsgGUID: UcXUQtl7RWea5p6iWrw1Tg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16085856"
Received: from bvivekan-desk.iind.intel.com ([10.190.238.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 09:02:17 -0800
From: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: vinay.belgaumkar@intel.com,
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Subject: [PATCH 2/2] drm/xe/guc_pc: Fix the minimum frequency within rp0
Date: Fri, 11 Dec 2026 22:43:10 +0530
Message-ID: <20261211171307.2354707-6-balasubramani.vivekanandan@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
References: <20261211171307.2354707-4-balasubramani.vivekanandan@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

CRI and BMG platforms set the mininum frequency to BMG_MIN_FREQ. It is
possible that rp0 can be set to a value less than BMG_MIN_FREQ.
In that case, pc_set_min_freq fails to set to frequency to
BMG_MIN_FREQ leading to driver load failure.

Clamp the minimum frequency to rp0.

While fixing the minimum frequency ensure the max frequency is also
adjusted.

Fixes: 0305271b007d3 ("drm/xe/cri: Drop force_probe requirement")
Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_pc.c | 8 ++++++--
 1 file changed, 6 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
index 7765b96264f5f..753c0475b7e80 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.c
+++ b/drivers/gpu/drm/xe/xe_guc_pc.c
@@ -944,8 +944,12 @@ static int pc_adjust_freq_bounds(struct xe_guc_pc *pc)
 	 * we aren't expecting high power output across board
 	 *
 	 */
-	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ)
-		min_freq = BMG_MIN_FREQ;
+	if (pc_needs_min_freq_change(pc) && min_freq < BMG_MIN_FREQ) {
+		min_freq = min(BMG_MIN_FREQ, pc->rp0_freq);
+
+		if (max_freq < BMG_MIN_FREQ)
+			max_freq = min(BMG_MIN_FREQ, pc->rp0_freq);
+	}
 
 	if (max_freq != pc_get_max_freq(pc)) {
 		ret = pc_set_max_freq(pc, max_freq);
-- 
2.53.0

