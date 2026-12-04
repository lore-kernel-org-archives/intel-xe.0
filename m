Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49D27606A32F
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 17:30:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ni7klsOI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 176B010E89B;
	Fri,  4 Dec 2026 17:30:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F043D10E962
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 17:30:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796405401; x=1827941401;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=igEOEPqYCIkVYNt1VsFORWLJtw03ISsFJ4YBEOuyDIk=;
 b=Ni7klsOI5B4eYZaa8G1v8eM1PwD5iNfZkUVlLi4mwhekjWX3b8xwsUNa
 Sy2XZn9J9XWEvkYkh9E0Xp+XEhfWKZ+3A271w8tL6v9CkVKk8eT22oo0N
 5LfmtZJipaqq2p5xVlzDFormt2xBuOMkgzuQxpPzDNlnujkTw41g3t9dm
 gYVdG9Py1G4fnsGpmfNKyWwyzG8zu/3r+DKUO+B8U6VznjM1iYjoFyRKe
 BAzG7HL5wRM9pV6DI+TJo9h9u8IREAx5fFJMDG27P1ZfS4ZfC69/cWtpH
 IhCLh7N1N4aV4fCgpHYqeC8fDpwXaUfgPQQF2AiKCpNr+nJYmrsEI5ih5 g==;
X-CSE-ConnectionGUID: Rux7ROB3SJO8qt+z5rTUZA==
X-CSE-MsgGUID: EBdif812TQmv4dhYJ9jADg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5401054"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5401054"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:30:01 -0800
X-CSE-ConnectionGUID: JW+/i/q1S36Xa0lmH39wng==
X-CSE-MsgGUID: +xCgmG1dT+SyhnGYicbzcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14335484"
Received: from unknown (HELO msatwood-mobl.jf.intel.com) ([10.241.243.206])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 09:30:00 -0800
From: Matt Atwood <matthew.s.atwood@intel.com>
To: intel-xe@lists.freedesktop.org,
	rodrigo.vivi@intel.com
Cc: Matt Atwood <matthew.s.atwood@intel.com>
Subject: [PATCH] drm/xe/nvlp: add new PCI ID
Date: Fri,  4 Dec 2026 09:29:56 -0800
Message-ID: <20261204172956.107200-1-matthew.s.atwood@intel.com>
X-Mailer: git-send-email 2.43.0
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
X-Spam-Status: No, score=-19.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Enable new NVLP PCI ID.

Signed-off-by: Matt Atwood <matthew.s.atwood@intel.com>
---
 include/drm/intel/pciids.h | 1 +
 1 file changed, 1 insertion(+)

diff --git a/include/drm/intel/pciids.h b/include/drm/intel/pciids.h
index ab02bef262f1..7d6bcba05f9c 100644
--- a/include/drm/intel/pciids.h
+++ b/include/drm/intel/pciids.h
@@ -914,6 +914,7 @@
 
 /* NVL-P */
 #define INTEL_NVLP_IDS(MACRO__, ...) \
+	MACRO__(0xD74F, ## __VA_ARGS__), \
 	MACRO__(0xD750, ## __VA_ARGS__), \
 	MACRO__(0xD751, ## __VA_ARGS__), \
 	MACRO__(0xD752, ## __VA_ARGS__), \
-- 
2.43.0

