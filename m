Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7E14606A333
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:45:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ROU3627L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 90C2110E73A;
	Thu,  3 Dec 2026 13:45:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 46DCD10E73A
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 13:45:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796305543; x=1827841543;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=xxd06wPpNSpK70tveMhiAm/MPqBoVQAgSK9S3YJ7d3U=;
 b=ROU3627L9E5t5ORIxNUmju/qAkRB7wCABvXsUUN0CAi8S9tm2NPxl2nM
 9iAdSQODCsER0Snzmv7ekgy0vbV5tXB8HNZhPWRbQEgYOKBEa3bwfw7SB
 Qih7Ib8i34CgXr7QJtZ+3N/Jp613qSiBTMxR42CNgq/IOTUNI1c5ed6Ox
 D0YklHUfVgXNM4pv2aQJxRtykeCO4eSIMy2HbCf/B421hXWU6SJxtx/Gd
 jhk0a4abmosbaLVZp1+bG0LhdTO1IH+/weKAVPh3CpOArRk8F4ztIc9QL
 zpSDMRQSX1PG0plvZmbfQeFS0zS2PsK5agsMPnwutgUaMMheC6Yfs0Pth A==;
X-CSE-ConnectionGUID: 6kRKsEVVSKKdEd6jl5BylA==
X-CSE-MsgGUID: MU6KVz5XTA+4dhkpX39QVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="10722"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="10722"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:38:32 -0800
X-CSE-ConnectionGUID: 9dauAX8RRCS4dl2ZABxwpA==
X-CSE-MsgGUID: WXfw3mLaQ3uNxdQy67PLRA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13675820"
Received: from dev-417.igk.intel.com ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:38:31 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>,
 Matt Atwood <matthew.s.atwood@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v1 3/3] drm/xe/wa: s/<whitespace>/<tab>/
Date: Thu,  3 Dec 2026 14:38:19 +0100
Message-ID: <20261203133819.1425896-4-michal.grzelak@linux.intel.com>
X-Mailer: git-send-email 2.45.2
In-Reply-To: <20261203133819.1425896-1-michal.grzelak@linux.intel.com>
References: <20261203133819.1425896-1-michal.grzelak@linux.intel.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Workaround 15015404425 is indented with whitespaces leading to
producing generated/xe_device_wa_oob.c file with:

XE_RTP_RULES(    PLATFORM(LUNARLAKE), OR,
      PLATFORM(PANTHERLAKE)) },

Indent rule for the workaround with tabulation instead of whitespace.

Signed-off-by: Michał Grzelak <michal.grzelak@linux.intel.com>
---
 drivers/gpu/drm/xe/xe_device_wa_oob.rules | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/xe_device_wa_oob.rules b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
index 300207596893b..46874d45d9152 100644
--- a/drivers/gpu/drm/xe/xe_device_wa_oob.rules
+++ b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
@@ -1,5 +1,5 @@
 22010954014	PLATFORM(DG2)
-15015404425     PLATFORM(LUNARLAKE)
+15015404425	PLATFORM(LUNARLAKE)
 		PLATFORM(PANTHERLAKE)
 22019338487_display	PLATFORM(LUNARLAKE)
 14022085890	SUBPLATFORM(BATTLEMAGE, G21)
-- 
2.45.2

