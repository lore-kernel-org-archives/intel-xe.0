Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFA9E606A68F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:28:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nLzmotCM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 954DD10E44F;
	Wed, 30 Dec 2026 09:27:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3119710E0F2;
 Wed, 30 Dec 2026 09:27:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798622871; x=1830158871;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=z4qiqf3voEqbMf5d988ZgRMqA3Zm/p4X9Pwmk17cIgQ=;
 b=nLzmotCMsZP2zY6+ESEEwBsAWd9Ayc/S3ql6E14bejZbog8bf2+dA3b8
 9kWBgLy2aVSas3602HlKcauxQONQPK+0/xqB2Lw2+hSbdpSDYm0tW8VQr
 CWFQmWk84dLjXSXnAdqC29RMlU8no7YIkGup/IffRj8eM2XkziF7MEFXn
 uGHT71h15jUPQGm+00tF6je1sO/x32fQpGSjuX1VwKkx36vWOlaCV8cKY
 3iyuYUMen3613NHfO//hbiIoWKqaQ5uTy5ZOSPzLWRux6jL7FMX7S98PP
 ss2tDE0xUhMTXRAHZXmUScLirelA4tBPBkqQ9xX6JDzDdtoLN7aa2tC5R Q==;
X-CSE-ConnectionGUID: 1pl6vdHLQDWgKA6RDim1zQ==
X-CSE-MsgGUID: Iy6ns71NSgikwl2dWSRRBw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7422328"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7422328"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:27:50 -0800
X-CSE-ConnectionGUID: e/DSiGyBRhqh+TAdErG5pw==
X-CSE-MsgGUID: hYilbmHoTIWOwz1lEmTCmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20637015"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa004.fm.intel.com with ESMTP; 30 Dec 2026 01:27:48 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH 0/2] drm/i915/display: Allow odd ypan/ysize on semiplanar
 when safe
Date: Wed, 30 Dec 2026 14:51:23 +0530
Message-Id: <20261230-nv12-odd-ysize-v1-0-7614626309f4@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABPNNGsC/x3MTQqAIBBA4avErBvQUSq6SrSQHGs2GgrRD909a
 fkt3nugcBYuMDYPZD6kSIoVum1g2VxcGcVXAynqNBmF8dCEyXu8ityMll03WGIVTA812jMHOf/
 hNL/vB7JhD69gAAAA
X-Change-ID: 20261230-nv12-odd-ysize-4ea6842e0f37
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Juha-pekka Heikkila <juha-pekka.heikkila@intel.com>, 
 Gustavo Sousa <gustavo.sousa@intel.com>, uma.shankar@intel.com, 
 20261230065553.650283-1-arun.r.murthy@intel.com, 
 Arun R Murthy <arun.r.murthy@intel.com>
X-Mailer: b4 0.15-dev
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
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Commit c128c31393ba ("drm/i915/xe3p_lpd: Don't allow odd ypan or ysize with
semiplanar format") unconditionally rejects an odd vertical source size or
pan for semiplanar YUV420 formats (NV12/P0xx) on display version 35.

Per Bspec 68903 the restriction only exists for the chroma upsampler: with
an odd src y/height it needs a 1 line window between the end of V. Active
and the start of the delayed V. Blank. That window cannot be guaranteed
only when all of the following hold:
  - there is no delayed vblank,
  - neither pipe scaling (pfit) nor plane scaling is used, and
  - the plane touches the bottom of the pipe source.

Patch 1 prepares the helper: intel_plane_is_scaled() is exported for use
outside intel_plane.c and fixed for 90/270 rotation, where the source
rectangle (framebuffer orientation) was compared against the destination
rectangle (pipe orientation), so an unscaled rotated plane was reported as
scaled.

Patch 2 drops the unconditional vsub = 2 for display version 35 and adds
xe3p_plane_check_semiplanar_odd_ysize() to skl_plane_check(), which only
rejects the odd src y/height in the case described above.

The corresponding IGT changes for this KMD change are floated.
Test-with: 20261230065553.650283-1-arun.r.murthy@intel.com

Bspec: 68903
Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
Arun R Murthy (2):
      drm/i915/display: Export intel_plane_is_scaled() and handle rotation
      drm/i915/display: Conditionally allow odd ypan/ysize on semiplanar

 drivers/gpu/drm/i915/display/intel_plane.c         |  9 +++--
 drivers/gpu/drm/i915/display/intel_plane.h         |  1 +
 drivers/gpu/drm/i915/display/skl_universal_plane.c | 47 ++++++++++++++++++++++
 3 files changed, 53 insertions(+), 4 deletions(-)
---
base-commit: 78c966a2e7f0bd843a462099370be13a308bee17
change-id: 20261230-nv12-odd-ysize-4ea6842e0f37

Best regards,
-- 
Arun R Murthy <arun.r.murthy@intel.com>

