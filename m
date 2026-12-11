Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F0172606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 09:24:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mLN9eB7F
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ADCC110E124;
	Fri, 11 Dec 2026 09:24:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 51C0B11327F
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 09:24:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796981044; x=1828517044;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Ioh7wtUeupqbaDvaqgi4TyLsra/gQC8co1lzkAp4TY8=;
 b=mLN9eB7FRdTAIFB4m82r66/6xnlnt6iFCuc2toR3YeeI/WZ9NdeJkYmP
 2r1ZZl7SILo4qXCorEigeLm6f056EeTIalxRAGZaUmFdm5k0HSF+ol6mx
 40haaZwzNHBlvg8qmpMscP/k5EUpfhpiFLiw3PFOKQeBC6SKXFVWchSZe
 5nF5gakERNDUCzRhI9jztMMpra0XPB8qTfejv0ub3MVCg8BhmwM+tGpqy
 2dcnlKx7hyNEWTCOtPagQ5WxAhGdiz5nzRCrR537CYay1428ndBZbqIgx
 paEl2bhbtkU5Rhhs96As1LrYKd8h8qLKtuitRUw/0WkewZigpMdKnqDSn Q==;
X-CSE-ConnectionGUID: L5Bk4AHmQl+EbABwIWC5Ug==
X-CSE-MsgGUID: dKe7/eLrSFG4xl/CWwfUEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="754457"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="754457"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:24:04 -0800
X-CSE-ConnectionGUID: IUtenEFJQSmkie1Uuwm/EQ==
X-CSE-MsgGUID: p1iJsUq3QXis1JYhsK7+fg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15716163"
Received: from jraag-z790m-itx-wifi.iind.intel.com ([10.190.239.23])
 by orviesa003.jf.intel.com with ESMTP; 11 Dec 2026 01:24:01 -0800
From: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: rodrigo.vivi@intel.com, anshuman.gupta@intel.com, badal.nilawar@intel.com,
 riana.tauro@intel.com, karthik.poosa@intel.com, sk.anirban@intel.com,
 raag.jadav@intel.com, matthew.d.roper@intel.com,
 daniele.ceraolospurio@intel.com,
 Mallesh Koujalagi <mallesh.koujalagi@intel.com>
Subject: [PATCH v3 0/1] Add KUnit tests for CPER GUID mappings
Date: Fri, 11 Dec 2026 14:53:39 +0530
Message-ID: <20261211092339.2558368-3-mallesh.koujalagi@intel.com>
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The patch series adds KUnit coverage for the Xe CPER platform GUID table.
Tests check PCI ID and GUID sync, uniqueness, UUIDv5 format etc.

v2:
- Rebase.
- Select UEFI_CPER properly. (Sashiko)
- Update GUIDs for device IDs 6753-6756.

v3:
- Rebase.
- Use IS_BUILTIN. (Sashiko)

Cc: Badal Nilawar <badal.nilawar@intel.com>
Cc: Matt Roper <matthew.d.roper@intel.com>
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>

Mallesh Koujalagi (1):
  drm/xe/cper: Add KUnit tests for CPER GUID mappings

 drivers/gpu/drm/xe/Kconfig.debug         |  1 +
 drivers/gpu/drm/xe/tests/xe_cper_kunit.c | 76 ++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_cper.c             |  4 ++
 3 files changed, 81 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_cper_kunit.c

-- 
2.48.1

