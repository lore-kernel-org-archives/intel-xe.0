Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A978B606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:20:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xqt0dlpx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 69AAB10EAE3;
	Tue,  8 Dec 2026 06:20:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7003010E1ED;
 Tue,  8 Dec 2026 06:20:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796710810; x=1828246810;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=TBEcobA2cFyoNcDccntK+HkO+xjg5F4sc2G3pYUKyvY=;
 b=Xqt0dlpxsprtY9C3eBU85HXz9OPMd5tGl72cATFK+etD1z785jcyiGg/
 K5zgNK+aF6DQ7rdBgYJLrtd2FvwrYJFAqDKX7Ogm6FrS3j85owvSSzHO3
 GpE/OdKdha5LfetnW+OxQLTcj8ZD66lzo7gRbyngYsaAbjMc+V8jOorER
 LMpBWBi46eRpxFIrs3vqHtUWpDA7B+vO4HohsDhjm7h/l3HlDr+ahEYHr
 wPjL5y51my2xw9ZHun76dV7Nf4gX3MZyhawy3Cv/6MEIFbMXMFB3gQ6LI
 TLLXwLF8oOsLSu0qLTJiBtgfc5jcI54GS8PeKRpCtQfgljhQmNsgBRRbu Q==;
X-CSE-ConnectionGUID: 561KNH7mTA+ur/Im8wMNvA==
X-CSE-MsgGUID: Z/Inrj/9SEmXxiwGCuVIeQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5532063"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5532063"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:20:09 -0800
X-CSE-ConnectionGUID: TYNH9Lp+RG2Apq+RND1akw==
X-CSE-MsgGUID: SFitjdxZR0yqmdtQVVwY5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16518912"
Received: from srr4-3-linux-106-armuthy.iind.intel.com ([10.190.238.56])
 by fmviesa012.fm.intel.com with ESMTP; 07 Dec 2026 22:20:07 -0800
From: Arun R Murthy <arun.r.murthy@intel.com>
Subject: [PATCH 0/3] drm/i915/tc: Ignore a legacy TC port whose PHY never
 becomes ready
Date: Tue, 08 Dec 2026 11:44:49 +0530
Message-Id: <20261208-b4-tc_legacy_phy-v1-0-fc9c413a28ed@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAFmgF2sC/x3M0QpAMBSA4VfRubY6Dmm8iiSbY04JbRIt7265/
 C7+P0JgLxygzSJ4viTIviUUeQZ2GTfHSqZkIKS6INTKVOq0w8putM9wLI8ijbo0ptGECCk7PM9
 y/8uuf98PLHCopmIAAAA=
X-Change-ID: 20261208-b4-tc_legacy_phy-28083bb98200
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Uma Shankar <uma.shankar@intel.com>, imre.deak@intel.com, 
 Arun R Murthy <arun.r.murthy@intel.com>, 
 Victor Carreras <vicajilau@gmail.com>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On some platforms the VBT declares a legacy TC port (e.g. Port G/TC#4)
that is not wired on the board. For a legacy port the IOM is expected to
bring up the PHY during boot and resume, whether or not a sink is
connected, so the driver waits for it and assumes it is ready when
connecting. If the IOM never does, every connect attempt enables the AUX
power well, which times out after 500 ms and hits
drm_WARN_ON(tc->mode == TC_PORT_LEGACY), on every connector probe, boot
and resume.

This series marks such a port as having an unavailable PHY, so it is
reported as disconnected and no further connect attempts are made:

 - Patch 1 detects a legacy port whose PHY never becomes ready and
   ignores it. The state is cleared in intel_tc_port_init_mode(), so the
   port is retried after resume in case the IOM was merely slow.
 - Patch 2 skips the mode sanity checks when locking such a port and
   reports a max lane count of 4, so the connector init does not see a
   zero lane count.
 - Patch 3 follows up on user testing, where the remaining
   "timeout waiting for PHY ready" drm_err() still showed up on the
   console on every resume. The cause is the VBT, which the user cannot
   act on, so for a legacy port the timeout is now reported once per boot
   with drm_info() and a message pointing at the VBT. Later timeouts, from
   the retry after resume, are logged at debug level only. Non-legacy
   ports keep the drm_err().

The retry after resume is kept on purpose, so a slow PHY is still picked
up. For a PHY that is really absent it still costs the 500 ms wait on each
resume.

Signed-off-by: Arun R Murthy <arun.r.murthy@intel.com>
---
Arun R Murthy (3):
      drm/i915/tc: Ignore a legacy port whose PHY never becomes ready
      drm/i915/tc: Handle a TC port with unavailable PHY when locking
      drm/i915/tc: Report an unready legacy PHY once and at a lower level

 drivers/gpu/drm/i915/display/intel_tc.c | 72 ++++++++++++++++++++++++++++++---
 1 file changed, 67 insertions(+), 5 deletions(-)
---
base-commit: 7564712b474768644ae158b3379cfab6ab376e0e
change-id: 20261208-b4-tc_legacy_phy-28083bb98200

Best regards,
-- 
Arun R Murthy <arun.r.murthy@intel.com>

