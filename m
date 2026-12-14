Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD095606A329
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:21:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZwSLst8z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 86BE310E43C;
	Mon, 14 Dec 2026 08:20:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 25BD710E9C7
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:20:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797236454; x=1828772454;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=Wc2KxznwU5Mi6yguMvGZPa+DFWAzfLHdKVd31YqegmQ=;
 b=ZwSLst8zMrlMXxqMT8LSmV59NPYV/IbEe3CAAU1jwf3gJoRxzxwqV6MU
 92AncpVpjCG5QNqy5Ujmnze17pTYuFaveX3U287lWByaEfiq+tQVwD9QA
 9BQOvLN0k7PjHv0zyjfYiIZrKMtuq3lxuY+rW0XEyajMFKchL2XEpMsNV
 IL63dP2XQ3ggKHrhJnDVi5Wpfw9nrnqdYGF6wUvA5euESsSMgcj8wwa1b
 dHYai97cPnL1aCwnFDztDyj8+UTK8iuiM4WqZ4YURWHgXf8rmQGK4+0qF
 bEuH75ro3FrZ9Zj0+df5PWPL+geOq5OjfLUjlcDiUnJ3mSu+Z13qU/DPu w==;
X-CSE-ConnectionGUID: jaZPVLa1QKG/4hbiPGii8g==
X-CSE-MsgGUID: pVa0xlY6RUyBHBcUFfCA7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6363802"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6363802"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:20:52 -0800
X-CSE-ConnectionGUID: zlILaN2RQIqfiVWxwtrQHA==
X-CSE-MsgGUID: LOc7ihV3TO+/XrEyyNa2HA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16758425"
Received: from bvivekan-desk.iind.intel.com ([10.190.238.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:20:50 -0800
From: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: vinay.belgaumkar@intel.com,
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Subject: [PATCH v2 1/3] drm/xe/guc_pc: Make pc_get_max_freq return u32
Date: Mon, 14 Dec 2026 14:01:48 +0530
Message-ID: <20261214083146.2454582-6-balasubramani.vivekanandan@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261214083146.2454582-5-balasubramani.vivekanandan@intel.com>
References: <20261214083146.2454582-5-balasubramani.vivekanandan@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pc_get_max_freq is actually returning u32 but the function definition
has return type set to int.
Fix the function signature to match the return type.

Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
---
 drivers/gpu/drm/xe/xe_guc_pc.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
index 9558d7196a51a..f6c77fa8395a2 100644
--- a/drivers/gpu/drm/xe/xe_guc_pc.c
+++ b/drivers/gpu/drm/xe/xe_guc_pc.c
@@ -365,7 +365,7 @@ static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq)
 				   freq);
 }
 
-static int pc_get_max_freq(struct xe_guc_pc *pc)
+static u32 pc_get_max_freq(struct xe_guc_pc *pc)
 {
 	u32 freq;
 
-- 
2.53.0

