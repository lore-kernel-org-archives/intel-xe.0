Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85FAC606A321
	for <intel-xe@archiver.kernel.org>; Sun,  6 Dec 2026 10:27:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SCYxHYVm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A82F10E8AB;
	Sun,  6 Dec 2026 10:27:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7C46410E815
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 10:27:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796552822; x=1828088822;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=dVneSRYdgWJe0p9pP4BjlrVV0MLv1+VBld6lVWwEf7E=;
 b=SCYxHYVmXGr3ManFYOCRbkVtSzE0hEn8v0liNzDpkBDMeB6H0OK1U07y
 5fmAGiZx6o+xNuObD0+Dkfo2AjXdE/bGf9VHCoL+fRnVLpoNxUjU58sDk
 DBj5DBXOqBKE+cyZrWgSDk5xTcLwe4QpFjN7aCuRIhEJon8LRoS1dPdng
 PareO1OrngmrXSGAEZnZows5kv7/xnVE5qgiO17Jo96sRscRyR4uWCyCr
 JUdn76GnDRa+BLxLJi0vQ2NKRQ8ikZ5AlHmemFMrP0yaufgF2jOveZFSb
 ijrp2tEJs/uY/sY42tDSUSVZBqRSMFJzNOf4qqoHESjeAGJt8CO1qqZTV Q==;
X-CSE-ConnectionGUID: SgPSL+ttT/qJAnYsXc48FA==
X-CSE-MsgGUID: +2u4zH8pS4Wp6FSi0XsScQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11987"; a="5483114"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5483114"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:02 -0800
X-CSE-ConnectionGUID: z/ew09UtSPuW2OsUjPjngg==
X-CSE-MsgGUID: armGVE4vTjK8cWUxcyyhoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14665615"
Received: from tejasupa-desk.iind.intel.com (HELO tejasupa-desk)
 ([10.190.239.37])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 02:27:01 -0800
From: Tejas Upadhyay <tejas.upadhyay@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, matthew.brost@intel.com,
 lukasz.laguna@intel.com
Subject: [RFC 2/6] drm/xe/abi: Bump GuC Relay VF/PF ABI version to 1.1
Date: Sun,  6 Dec 2026 15:56:48 +0530
Message-ID: <20261206102648.274371-10-tejas.upadhyay@intel.com>
X-Mailer: git-send-email 2.52.0
In-Reply-To: <20261206102648.274371-8-tejas.upadhyay@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-14.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Lukasz Laguna <lukasz.laguna@intel.com>

---
 drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
index b7e9ea588d70..85be0ea3ceb6 100644
--- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
+++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
@@ -15,7 +15,7 @@
  * drivers must support. Currently this is version 1.0.
  *
  * The _`GUC_RELAY_VERSION_LATEST` defines latest VF/PF ABI version that
- * drivers may use. Currently this is version 1.0.
+ * drivers may use. Currently this is version 1.1.
  *
  * Some platforms may require different base VF/PF ABI version.
  * No supported VF/PF ABI version can be 0.0.
@@ -25,7 +25,7 @@
 #define GUC_RELAY_VERSION_BASE_MINOR			0
 
 #define GUC_RELAY_VERSION_LATEST_MAJOR			1
-#define GUC_RELAY_VERSION_LATEST_MINOR			0
+#define GUC_RELAY_VERSION_LATEST_MINOR			1
 
 /**
  * DOC: GuC Relay Actions
-- 
2.52.0

