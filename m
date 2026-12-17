Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A657606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 07:17:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=G9dfnW4b
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D2F8910E813;
	Thu, 17 Dec 2026 07:17:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE8D410E813
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 07:17:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797491865; x=1829027865;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=oGM5u1y5Jk33/JbsxoK1jTgjNu2b3VrS9HnEQ5NNtfs=;
 b=G9dfnW4bQM1qWdV2lZaIrNSTnVJRq2ZkkmQ+j5gbfeclXub3u2um2Oqq
 HTV5s4Mby3WFYwPhKcJaONQsJPPafG5FLkjnWzN7VYXz5AqLIWBGIyweY
 GWk8MIvgsVBll6smdwkp9xXbg/C798P7tcQSPU3OZcPM1dnYVuogaOgmh
 8Qho+MRcwuMTnsSOdSm2YJFk0hdMNh1ewHrEkynzGxtJ+CXmXngxcWuII
 D5iYePinAXOoDnri0vKCXZHRK5utBKrTXOFhK6EZA+BOxZTD1coUEG0bA
 zFrRsmGBk4hT5zj5ienNr9RWJ6xfQNF5ImwTds7qiPHu2ZeWowa+G6gNS w==;
X-CSE-ConnectionGUID: W72Fl+W/SG6ZLUDCqKmSWw==
X-CSE-MsgGUID: astByl6XRfq+deu2/fxOYQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6627001"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6627001"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 23:17:45 -0800
X-CSE-ConnectionGUID: ETfwpTOwSdGhpcV8SGuDxA==
X-CSE-MsgGUID: njhTp2vtQtmiAj1CSxPiow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9097889"
Received: from gfx-coremm-kmd15.iind.intel.com ([10.223.55.8])
 by orviesa010.jf.intel.com with ESMTP; 16 Dec 2026 23:17:44 -0800
From: Nareshkumar Gollakoti <naresh.kumar.g@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: himal.prasad.ghimiray@intel.com, badal.nilawar@intel.com,
 Nareshkumar Gollakoti <naresh.kumar.g@intel.com>
Subject: [PATCH v1] Docs/ABI: drm/xe: correct Xe GPU max memory bandwidth unit
Date: Thu, 17 Dec 2026 12:43:39 +0530
Message-ID: <20261217071339.2585346-1-naresh.kumar.g@intel.com>
X-Mailer: git-send-email 2.56.1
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

The firmware-reported maximum memory bandwidth is expressed in
megabytes per second, not megabits per second. Correct the documented
unit to MBps.

Signed-off-by: Nareshkumar Gollakoti <naresh.kumar.g@intel.com>
---
 Documentation/ABI/testing/sysfs-driver-intel-xe-gpu | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
index 2ff5939af249..c5fa0d76038a 100644
--- a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
+++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
@@ -15,7 +15,7 @@ KernelVersion:	7.5
 Contact:	intel-xe@lists.freedesktop.org
 Description:
 		RO. Maximum achievable memory bandwidth reported by firmware, in
-		megabits per second (Mbps), as a decimal integer.
+		megabytes per second (MBps), as a decimal integer.
 		This is not a measurement of current memory bandwidth usage.
 
 		This sysfs file is present only on Crescent Island devices.
-- 
2.56.1

