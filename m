Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B6355606A32D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 15:38:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YvZ1NMhC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7679F10ECA0;
	Tue, 15 Dec 2026 15:38:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9FCB10ECD7;
 Tue, 15 Dec 2026 15:37:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349076; x=1828885076;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=8W+rWl2q6oYOhvY8wQEP6KYhJScJNfkcBE9Al1UT2kM=;
 b=YvZ1NMhCZ2lJe8rbuIW2JyiKc9+l7cMqI5nMPywYFkZ1csC2Ng/fpeIh
 Q7RtA6pUUiiSgrQ/sRe2SbrdFiFN1kQeciGhxDu/q2kQp1Om1eMjokR2/
 GI1GCTFKK25l6qAwotn4lV8rl5PYzjxZbUBUJHDFwTOhB8VohA7KS42hd
 MX0A0Lk/gVxwQKt8JpIdaI2VBbWJPXI5+AYKTSVoCb90S4ou4V3bfYg6Y
 z6lCOegJ5FVWxUe0iiukNhlnTfzH8ZKFWQYHm0DsKepAFD0aCG892lamV
 7epHzSHvkk4bK+aqPV/3lTaViRlKPz8zxHCHmdS/Rx7mobjmZm8McObOQ A==;
X-CSE-ConnectionGUID: 8GG+k8ulR4uRtU+X5SEwyQ==
X-CSE-MsgGUID: Bs3WoS71RTmkW6P+S6w/rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6430111"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6430111"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:37:55 -0800
X-CSE-ConnectionGUID: VICmpKr3TD2GLJ6teXmTzA==
X-CSE-MsgGUID: GEb4y0W6SrCdljC/tWLwcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18684692"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.164])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:37:55 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: [PATCH v2 2/4] drm/xe: Call intel_display_driver_mmio_{suspend_late,
 resume_early}()
Date: Tue, 15 Dec 2026 17:37:43 +0200
Message-ID: <20261215153745.13501-2-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
References: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Add the intel_display_driver_mmio_{suspend_late,resume_early}()
calls to xe as well. These just check/clear the unclaimed
register detection. On xe let's simply call these back to back
with the intel_display_driver_*pm*() functions.

TODO: see if we can reorganize the i915 code to do things in
a similar fashion and then hoover these into the existing
intel_display_driver_*pm*() functions.

Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/xe/display/xe_display.c | 4 ++++
 1 file changed, 4 insertions(+)

diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
index 9f452a1317f8..9469173bc8da 100644
--- a/drivers/gpu/drm/xe/display/xe_display.c
+++ b/drivers/gpu/drm/xe/display/xe_display.c
@@ -271,6 +271,7 @@ void xe_display_pm_suspend_late(struct xe_device *xe)
 		return;
 
 	intel_display_driver_pm_suspend_late(display, s2idle);
+	intel_display_driver_mmio_suspend_late(display);
 }
 
 void xe_display_pm_resume_early(struct xe_device *xe)
@@ -280,6 +281,7 @@ void xe_display_pm_resume_early(struct xe_device *xe)
 	if (!xe->info.probe_display)
 		return;
 
+	intel_display_driver_mmio_resume_early(display);
 	intel_display_driver_pm_resume_early(display);
 }
 
@@ -379,6 +381,7 @@ void xe_display_pm_runtime_suspend_late(struct xe_device *xe)
 	}
 
 	intel_display_driver_pm_runtime_suspend_late(display);
+	intel_display_driver_mmio_suspend_late(display);
 }
 
 /* before irq resume */
@@ -392,6 +395,7 @@ void xe_display_pm_runtime_resume_early(struct xe_device *xe)
 	if (xe->d3cold.allowed)
 		return;
 
+	intel_display_driver_mmio_resume_early(display);
 	intel_display_driver_pm_runtime_resume_early(display);
 }
 
-- 
2.56.1

