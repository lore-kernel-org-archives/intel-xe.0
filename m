Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3926606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 15:38:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CaA++ns8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68A2D10ED02;
	Tue, 15 Dec 2026 15:37:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D195510ECCD;
 Tue, 15 Dec 2026 15:37:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797349071; x=1828885071;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=gIOryNhyNDUyYj/nlPjERBw0hW5yT4HuWmVSHj6Tj44=;
 b=CaA++ns8ANPYTucz8kmql5muqOI+YXAK9Io2mYHwgstKzO1VuvcX4FvD
 vtveTmTURTJrSOOIbKPj141IkWcSxWjMTTZbIVqSWA2L1jLlgvG9Kiegc
 e+qfZ99UFkm1h7YdZEEVPmKyWOqIQwzpDbiPUBCwOiFfMxC32WbmYHexu
 rrJ5IZIW/1b3pO9Mf/aQEvEFhfCTYD7qSf9EA2wg3xb0qzVPsyJTCr88b
 n2N9Sj9sTceXIK3ouA2HDd9KstPxC3D3zM5anmdOR4OlM1ft1p8Lxa0ZO
 5NoZYKA7cvQvjg/YQ9uEvdhV+1EWzR1VTg8/pM19U7gij7SvlpRXm+wW8 A==;
X-CSE-ConnectionGUID: Fxn6/QP5RQy7EavFcpYotw==
X-CSE-MsgGUID: qptzEEglRIake1Yv9IdFgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6430107"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6430107"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:37:50 -0800
X-CSE-ConnectionGUID: E+IRVFpURw6Luo4hVSMTyA==
X-CSE-MsgGUID: d/YCTC9oQwS7rGbGaeUlSg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18684679"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO localhost)
 ([10.245.244.164])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 07:37:50 -0800
From: Ville Syrjala <ville.syrjala@linux.intel.com>
To: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Subject: [PATCH v2 1/4] drm/i915: Call
 intel_display_driver_mmio_suspend_late() during system suspend
Date: Tue, 15 Dec 2026 17:37:42 +0200
Message-ID: <20261215153745.13501-1-ville.syrjala@linux.intel.com>
X-Mailer: git-send-email 2.56.1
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
X-Spam-Status: No, score=-18.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Ville Syrjälä <ville.syrjala@linux.intel.com>

Currently intel_display_driver_mmio_suspend_late() is only
called during runtime suspend. Also call it during system
suspend to make the suspend paths more symmetric. The
resume counterpart (intel_display_driver_mmio_resume_early())
is already called from both runtime and system resume paths.

Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
---
 drivers/gpu/drm/i915/i915_driver.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/drivers/gpu/drm/i915/i915_driver.c b/drivers/gpu/drm/i915/i915_driver.c
index 017871b9aaa2..0fbde92b5eaf 100644
--- a/drivers/gpu/drm/i915/i915_driver.c
+++ b/drivers/gpu/drm/i915/i915_driver.c
@@ -1137,6 +1137,8 @@ static int i915_drm_suspend_late(struct drm_device *dev, bool hibernation)
 	if (!dev_priv->uncore.user_forcewake_count)
 		intel_runtime_pm_driver_release(rpm);
 
+	intel_display_driver_mmio_suspend_late(display);
+
 	return ret;
 }
 
-- 
2.56.1

