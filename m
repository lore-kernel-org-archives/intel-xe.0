Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41132606A330
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 09:10:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=evKHZMlk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 049441120B0;
	Wed,  9 Dec 2026 09:10:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E65941120B0
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 09:10:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796807412; x=1828343412;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=Z8tGfS3yGos5M6KngdhEDFMNI5aSxAKLL3PwFyvtHtU=;
 b=evKHZMlkKsmYeLUP8rQB9ULTse8kOEnUOhc//JDxUuJhbzXc6vZPJ674
 RDE0IE8/3ytN2xTGgani59wRpFV7YsdulJjG5JfHe1t+gPNOekcmT5B3O
 AR50IS4cH4mJFtpb1Il2gg7kN73RNY+Jx3/G0S9vl9NQp58vAyOj4Bd1B
 1opK49JDJNmWaEwbFZzV9Ni35FqHVpsz7HqbLgINUK6qzgkJglJ4omcJR
 qEW/9NfaLhLTyD1KHVobhA7XI7AfiV3+OU8Md28lwTzzDmQgp1y3tS0Tg
 s0rlPaxymzUdEzVfUJjr9+nz17+JjgjLj09LC+65oboUJxb9vTy1OHEHN Q==;
X-CSE-ConnectionGUID: nCdh5j6wT0Wt216dEhiSog==
X-CSE-MsgGUID: Bl6xR6ZNT8S1ipCSp76Svw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5638050"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5638050"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:10:07 -0800
X-CSE-ConnectionGUID: 6nunuL4tRf2YTS9P/vrVaQ==
X-CSE-MsgGUID: iqIgT4w9QQ2rpiy5zyUSow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="6713498"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.245.42])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 01:10:03 -0800
From: Jani Nikula <jani.nikula@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: jani.nikula@intel.com,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH] Revert "drm/xe/Kconfig.debug: select DEBUG_FS for KUnit runs"
Date: Wed,  9 Dec 2026 11:09:56 +0200
Message-ID: <20261209090956.1370947-1-jani.nikula@intel.com>
X-Mailer: git-send-email 2.47.3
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit 1598955dfce242113c4ba2cbdb5d4c7c28695a70.

Commit 1598955dfce2 ("drm/xe/Kconfig.debug: select DEBUG_FS for KUnit
runs") claims kunit requires debugfs. That's just not true. The right
answer is to not build intel_display_debugfs.c for DEBUG_FS=n, as
intel_display_debugfs.h has static inline stubs for it.

This was fixed in commit 439987f6f471 ("drm/xe: don't build debugfs
files when CONFIG_DEBUG_FS=n").

Note that there's really no benefit in backporting this to stable.

Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Jani Nikula <jani.nikula@intel.com>
---
 drivers/gpu/drm/xe/.kunitconfig  | 1 -
 drivers/gpu/drm/xe/Kconfig.debug | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/.kunitconfig b/drivers/gpu/drm/xe/.kunitconfig
index ad4b9b4a9f55..dfa272daa7af 100644
--- a/drivers/gpu/drm/xe/.kunitconfig
+++ b/drivers/gpu/drm/xe/.kunitconfig
@@ -2,7 +2,6 @@
 CONFIG_KUNIT=y
 CONFIG_PCI=y
 CONFIG_PCI_IOV=y
-CONFIG_DEBUG_FS=y
 CONFIG_DRM=y
 CONFIG_DRM_FBDEV_EMULATION=y
 CONFIG_DRM_KMS_HELPER=y
diff --git a/drivers/gpu/drm/xe/Kconfig.debug b/drivers/gpu/drm/xe/Kconfig.debug
index 79118d9efd93..c7a877cf6325 100644
--- a/drivers/gpu/drm/xe/Kconfig.debug
+++ b/drivers/gpu/drm/xe/Kconfig.debug
@@ -75,7 +75,7 @@ config DRM_XE_DEBUG_MEM
 
 config DRM_XE_KUNIT_TEST
         tristate "KUnit tests for the drm xe driver" if !KUNIT_ALL_TESTS
-	depends on DRM_XE && KUNIT && DEBUG_FS
+	depends on DRM_XE && KUNIT
 	default KUNIT_ALL_TESTS
 	select DRM_EXPORT_FOR_TESTS if m
 	help
-- 
2.47.3

