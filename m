Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78E8E606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 13:17:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MQ/tWyux
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3168710E2BC;
	Thu, 17 Dec 2026 13:17:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20DD310E2BC;
 Thu, 17 Dec 2026 13:17:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797513463; x=1829049463;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=UPXD1zCI6QctHXo0y1ikHeKkcCAc0jHMsYFum7vhM1Q=;
 b=MQ/tWyuxuXqg8C6XEbFd2uCXMLVU3tXpd+lRcu1dd+/MW+wRHV1EPx1l
 nZroLmJ0fYPdaqiM5n/tTcH7kOMQ1p7+aZDbst/edMgDs+5CI8UZXxcTW
 2mGAkU0v9m9cRmZ4u4PM77aC20iF32kT5x5uTYozTTjXcFE8+tBn9TpQ7
 SyOX+0xcIlh5Kj805Ly9RsjnfEmn2OrHLJM7sf6HT81mnG+xp9lmXTGY0
 iWHvENMGUNEM/QIGzLXaqlYHFhTeQPb7I381E9x45uu2f9K7wG7pCy3Q0
 wqf9L93wJuzPgs0gvrge2y/Nya9YQZ9YMVW0qa0l1CLCqfq0rPpnCGaKM Q==;
X-CSE-ConnectionGUID: usLlP0FOT1qswRaAVKo6iQ==
X-CSE-MsgGUID: wsSnqV+kRyaxx7O7veBWuw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="1395639"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="1395639"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:17:43 -0800
X-CSE-ConnectionGUID: Gqv9ndh6RO2Xtkq00SuodA==
X-CSE-MsgGUID: PrtqvRo8R/2H4oXSQeGX5g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17524350"
Received: from slindbla-desk.ger.corp.intel.com (HELO localhost)
 ([10.245.245.235])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:17:41 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: [PATCH] drm/xe: Enable unclaimed register detection on xe for LNL+
Date: Thu, 17 Dec 2026 15:17:37 +0200
Message-ID: <20261217131737.11292-1-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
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
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Enable unclaimed register detection on LNL+ on xe. Let's
see if all the problems have been fixed.

Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/display/intel_de.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_de.c b/drivers/gpu/drm/i915/display/intel_de.c
index 7b03ba4f6892..57fcba64e9b7 100644
--- a/drivers/gpu/drm/i915/display/intel_de.c
+++ b/drivers/gpu/drm/i915/display/intel_de.c
@@ -547,7 +547,7 @@ static const struct intel_mmio_funcs tgl_mmio_funcs = {
 	.check_for_unclaimed_mmio = hsw_check_for_unclaimed_mmio,
 };
 
-#define LNL_MMIO_FLAGS (__MMIO_WAKELOCK | __MMIO_READ_AFTER_WRITE_WA)
+#define LNL_MMIO_FLAGS (__MMIO_WAKELOCK | __MMIO_UNCLAIMED | __MMIO_READ_AFTER_WRITE_WA)
 
 static u32 lnl_mmio_read_fw(struct intel_display *display, intel_reg_t reg)
 {
@@ -572,9 +572,10 @@ static const struct intel_mmio_funcs lnl_mmio_funcs = {
 	.read_fw = lnl_mmio_read_fw,
 	.read = lnl_mmio_read,
 	.write = lnl_mmio_write,
+	.check_for_unclaimed_mmio = hsw_check_for_unclaimed_mmio,
 };
 
-#define PTL_MMIO_FLAGS __MMIO_WAKELOCK
+#define PTL_MMIO_FLAGS (__MMIO_WAKELOCK | __MMIO_UNCLAIMED)
 
 static u32 ptl_mmio_read(struct intel_display *display, intel_reg_t reg)
 {
@@ -592,6 +593,7 @@ static const struct intel_mmio_funcs ptl_mmio_funcs = {
 	.read_fw = i9xx_mmio_read_fw,
 	.read = ptl_mmio_read,
 	.write = ptl_mmio_write,
+	.check_for_unclaimed_mmio = hsw_check_for_unclaimed_mmio,
 };
 
 void intel_de_init(struct intel_display *display)
-- 
2.56.1

