Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0067606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 04:27:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Or63H5Oa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8474D10E5F8;
	Fri, 18 Dec 2026 04:27:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 80F0010E257;
 Fri, 18 Dec 2026 04:27:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797568063; x=1829104063;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=PasBfvaMKvrK4pQO8PjbM2uNPJenHLua1VI8q99QCd8=;
 b=Or63H5OaJVRtQJTS5HCphTV4RRF1zLCLkdrvvyP3tFvdv17X0lkf9SDA
 ZVOdI830onFjh/VuCq2YIDvWMNAlvBdru2l6wkrZS3WBxb1F5ybewOxGu
 nCeJx4ehdNu/1y1YhfeT+hbwmb1m8Nqi1+gWpLeLYQ9x3f4xvWsuDPi3b
 XUP2rwtaAh8PgdvlGmRTwO5UzPcgAfAmqJDRK15KTj4ZphHT8JVB+JLpZ
 KiPlF9VIqJTVBpb5EqIdmjq7oL3ahpi3ezKRw/2kT3LxkKhSUJDa3DYQK
 1a4bG7vn65wOBlrwmD0yDua7tb7inU7HpkWhOUdctNiAwuWa7XlH6iTxX A==;
X-CSE-ConnectionGUID: m3NJbsXhRXGP3irJklLUrQ==
X-CSE-MsgGUID: UMGzkdVFSuqt2bdpqcif6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6658220"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6658220"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 20:27:42 -0800
X-CSE-ConnectionGUID: ypWgeAB8QousexIsrVeVmw==
X-CSE-MsgGUID: VaJpsczsSMCvA71YoiGo7A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18037934"
Received: from nemesa.iind.intel.com ([10.190.239.22])
 by orviesa001.jf.intel.com with ESMTP; 17 Dec 2026 20:27:40 -0800
From: Nemesa Garg <nemesa.garg@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ville.syrjala@linux.intel.com, ankit.k.nautiyal@intel.com,
 Nemesa Garg <nemesa.garg@intel.com>
Subject: [PATCH 0/5]  Consider joiner calculation for panel fitting
Date: Fri, 18 Dec 2026 09:55:58 +0530
Message-Id: <20261218042603.1087470-1-nemesa.garg@intel.com>
X-Mailer: git-send-email 2.25.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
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
X-Spam-Status: No, score=-15.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

With joiner, each joined pipe drives only its own slice of the output,
but the pfit dst window and pipe_src are computed for the full output.
When the panel fitter scales, the joined pipes end up scaling the wrong
part of the source into the wrong window.

Compute pipe_src and the pfit dst per pipe after the joiner state is set
up, and clip them to each pipe's slice.

Nemesa Garg (5):
  drm/i915/pfit: Reject pfit scaling with joiner
  drm/i915/display: Compute pipe_src and pixel rate after joiner
  drm/i915/display: Read out joiner pipe_src widths
  drm/i915/display: Clip joiner pipe_src and pfit dst
  drm/i915/pfit: Allow pfit scaling with joiner again

 drivers/gpu/drm/i915/display/intel_display.c | 155 ++++++++++++++-----
 1 file changed, 120 insertions(+), 35 deletions(-)

-- 
2.25.1

