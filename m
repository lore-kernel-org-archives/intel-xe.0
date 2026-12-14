Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C694F606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 08:21:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fciYgay2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 927E110E9C7;
	Mon, 14 Dec 2026 08:21:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C1BB10E43C
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 08:20:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797236452; x=1828772452;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=vNUFXeH650a3ABGA8eKeSETzG8pbfsgaI9OaI2imrAs=;
 b=fciYgay249G2mVjVlkJTA0ESq94OuEgWdVtZoTVbjETj3tuft/KuddZG
 TFh8Ch9PCcwG2ohvhWIFq1LDR9SRC3dloVUwOOLLXfRjGT0wGQxRs+4fh
 vRbvH5oKTvaWP7StAZ4yuEV4Od8EPIwyPOx4IeJnkT5OS4u412GXVd9Pm
 Z1EL7XFpYjaWNMYthE1paPnn52w+TCTep/HVNzVOPmWX4t345ipXVc9nU
 1UEMut5UzdMl96ltvuLWfsOtMLGJS8n4lE6HWgeMv3SkFSstPUdNX7HCq
 +Z75Bdou6ZfkjKM/p4pOjoBbN9Q4w6yLJ4tgQJ2v7I1Mxf8/MYc6kq/zZ A==;
X-CSE-ConnectionGUID: kh7dq3L6RXO60crYuCLx3w==
X-CSE-MsgGUID: Y1DwSU/bS3Wz0d6LaCmT4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6363800"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6363800"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:20:50 -0800
X-CSE-ConnectionGUID: gtcaS6z2Ru+/BwPF1V3DXg==
X-CSE-MsgGUID: QA+z5j8cRYuvvzLOOVcMlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16758419"
Received: from bvivekan-desk.iind.intel.com ([10.190.238.63])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 00:20:49 -0800
From: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: vinay.belgaumkar@intel.com,
 Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
Subject: [PATCH v2 0/3] Fix min frequency setting with smaller rp0
Date: Mon, 14 Dec 2026 14:01:47 +0530
Message-ID: <20261214083146.2454582-5-balasubramani.vivekanandan@intel.com>
X-Mailer: git-send-email 2.53.0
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
X-Spam-Status: No, score=-15.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

pc_adjust_freq_bounds() sets the minimum frequency to
BMG_MIN_FREQ(1.2Ghz) for CRI and BMG platforms. But it fails to validate
if BMG_MIN_FREQ is within rp0, the max frequency read from fuse.
In that case, driver probe fails in pc_set_min_freq, when trying to set
minimum frequency to BMG_MIN_FREQ. This is incorrect.

Driver shouldn't disobey the values read from fuse. Driver should set
the max and min frequency within the bounds set by fuse.

Series contains 3 patches. 
The first patch corrects the signature of function pc_get_max_freq.
Without that change, the next patch gets a complaint when using the
function. The second patch does a minor refactoring supporting the fix.
Last patch adds the fix for rp0 < BMG_MIN_FREQ.

v2:
Fix the signature of pc_get_max_freq (sashiko)

Balasubramani Vivekanandan (3):
  drm/xe/guc_pc: Make pc_get_max_freq return u32
  drm/xe/guc_pc: Refactor pc_adjust_freq_bounds
  drm/xe/guc_pc: Clamp the minimum frequency to RP0

 drivers/gpu/drm/xe/xe_guc_pc.c | 38 +++++++++++++++++++---------------
 1 file changed, 21 insertions(+), 17 deletions(-)

-- 
2.53.0

