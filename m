Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 127A2606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 06:50:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jmxZflNS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C8B2210E719;
	Wed, 16 Dec 2026 06:50:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02BA910E719;
 Wed, 16 Dec 2026 06:50:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797403816; x=1828939816;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=El997867dddQ4IADZZMP7ppEkfiyI54U5ZxT10WfiWI=;
 b=jmxZflNSAT7aR5nmVRDpeR1nQfuCszUgNVdbTpjNQJxfF2dIfQmjkUfm
 pFbxWP515lBMOG6qOzzcAUZgbeNFLWWUVdnMy87aOSGrEA4tOqX0ORPVu
 vy7cbzYMPs3bgdVFLJwrf1GZGS0o4HvRb9F/dv8ThZE2YmrH/ouxiaTkq
 VAAjB0xwn+1HII+0O7wUvqcPZQwcv98YBcAJ+pio1yl0OWyxYq8+SK1y4
 DFByvrhkuEEQlPaZ09yuAYJUPBmMSGAF0WHfHF/oNxBrBqV3RTo6BeXmR
 0aTEEY4oK/+CvE+x/6kfEBlsgeKtP2GeZ6VakQkvp8l0hgWZZYgt9LrGt g==;
X-CSE-ConnectionGUID: qbm4ZIQDSKeZVS1xzuYI7A==
X-CSE-MsgGUID: FccxkOU5T5yShcLSwScPzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6552725"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6552725"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 22:50:15 -0800
X-CSE-ConnectionGUID: I0bL4PhhSYqsILmfK5GfDQ==
X-CSE-MsgGUID: 78LbQkOYSRW+iGxNuQ6L+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17491066"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by fmviesa009.fm.intel.com with ESMTP; 15 Dec 2026 22:50:14 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com, uma.shankar@intel.com,
 chaitanya.kumar.borah@intel.com, jani.nikula@intel.com,
 Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH] drm/i915/display: Join MBUS before writing the new DDB
 allocation
Date: Wed, 16 Dec 2026 12:19:55 +0530
Message-Id: <20261216064954.2147507-1-suraj.kandpal@intel.com>
X-Mailer: git-send-email 2.34.1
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
X-Spam-Status: No, score=-20.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Bspec says MBUS joining must be configured first and the DBUF
reallocated afterwards when going down to a single pipe. On the MMIO
commit path intel_pre_update_crtc() already writes PLANE_BUF_CFG via
the plane noarm hooks, and that currently happens before
intel_dbuf_mbus_pre_ddb_update() sets MBUS_JOIN. So for a split ->
joined transition with pipe A/B staying active pipe A gets its >2048 block
allocation written while MBUS_CTL still says split.

Do the MBUS join update before the noarm plane programming.

Bspec: 68868, 68907
Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
---
 drivers/gpu/drm/i915/display/intel_display.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
index 19caae633d29..e25e0d539c68 100644
--- a/drivers/gpu/drm/i915/display/intel_display.c
+++ b/drivers/gpu/drm/i915/display/intel_display.c
@@ -7260,6 +7260,8 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
 		}
 	}
 
+	intel_dbuf_mbus_pre_ddb_update(state);
+
 	/*
 	 * Whenever the number of active pipes changes, we need to make sure we
 	 * update the pipes in the right order so that their ddb allocations
@@ -7278,8 +7280,6 @@ static void skl_commit_modeset_enables(struct intel_atomic_state *state)
 		intel_pre_update_crtc(state, crtc);
 	}
 
-	intel_dbuf_mbus_pre_ddb_update(state);
-
 	while (update_pipes) {
 		/*
 		 * Commit in reverse order to make joiner primary
-- 
2.34.1

