Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8560E606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 16:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PFN55HrK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49BA110FB86;
	Tue, 22 Dec 2026 16:50:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2C99810FB7E
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 16:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797958220; x=1829494220;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=RUVu0bpoWlppalKzawYUMeaIPyjU8IzACMOyYfTn9i8=;
 b=PFN55HrKRyftShU8Zv94w8fvvXrwLEeYIh8eAyIzj/b2drVVmpAfQAwk
 PkiY2aCh6bmAdq1ZEVfyHzsA0HzCLiqemCNPZUIbHDSUX+OkJ9GNkuQ9k
 JG2hOnEvR9CYqBLIJpJZcOnmHzgej8s2nESwmoPtkqSbChJv/p2/TDRqP
 Qw8urYZj/8ZEgpw3JF4Ed2yj0E+CoJQzXVbminZRJSfptthUhNREtBqsC
 tkq8iF4Dyi8NOFz9b8/pKqZTooPJIIcqVhgQOrvaRyZbpqBqbZNPJO9eV
 oMA80M71mEOGF6mRooBJej6eqDtJlTQPMyNaDR8csohxNNmQHHjlGlGog A==;
X-CSE-ConnectionGUID: sx9S4DkITC+lTO8B4Sh+KQ==
X-CSE-MsgGUID: cFmnnhw/QjuRdocenXhXVQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7007309"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7007309"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 08:50:20 -0800
X-CSE-ConnectionGUID: NLXyhPaXQ3mudR0OSwe1ow==
X-CSE-MsgGUID: xb4qi1i5T4GhUKGtWl02oA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20810297"
Received: from hghimira.iind.intel.com ([10.190.239.34])
 by fmviesa011.fm.intel.com with ESMTP; 22 Dec 2026 08:50:18 -0800
From: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Subject: [PATCH v6 6/8] Revert "drm/xe/cri: Increase default CCS preempt
 timeout to 7.5s"
Date: Tue, 22 Dec 2026 22:25:25 +0530
Message-ID: <20261222165518.2200388-16-himal.prasad.ghimiray@intel.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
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
X-Spam-Status: No, score=-19.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

This reverts commit 2868e2fa60eb.

Thread-group preemption is selected by userspace per context and is not
specific to CRI, so instead of  CRI-only override replaces it with a
Kconfig default for the compute engine class on all platforms.

Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
Reviewed-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_hw_engine.c | 7 -------
 1 file changed, 7 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
index 959661ecb1a2..7f304b9fe0e1 100644
--- a/drivers/gpu/drm/xe/xe_hw_engine.c
+++ b/drivers/gpu/drm/xe/xe_hw_engine.c
@@ -581,13 +581,6 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
 			}
 		}
 
-		/* CRI compute uses thread-group preemption, which needs a longer timeout */
-		if (gt_to_xe(gt)->info.platform == XE_CRESCENTISLAND &&
-		    hwe->class == XE_ENGINE_CLASS_COMPUTE)
-			hwe->eclass->sched_props.preempt_timeout_us =
-				min_t(u32, 7500 * 1000,
-				      hwe->eclass->sched_props.preempt_timeout_max);
-
 		/* Record default props */
 		hwe->eclass->defaults = hwe->eclass->sched_props;
 	}
-- 
2.43.0

