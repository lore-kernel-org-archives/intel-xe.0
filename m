Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C9BBD606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 05:37:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K+7GdEsp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 927E010E448;
	Tue,  8 Dec 2026 05:37:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B775710E3CD;
 Tue,  8 Dec 2026 05:37:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796708243; x=1828244243;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=JuGuEVMlHj9zgcRCtoJxKcLqquLEzEho+uC3VNVqXr4=;
 b=K+7GdEspkDmNhPnVShGRSE7FjXqZKB81zRq6lWwHdHOjjuMc6SzD5c2n
 HY8Y6uVKife2kXGmg6wB2rYG+aLSMEy7nEy+EG8Z739hV9RExDR4n2jnD
 Z3EqJLliVX0ccjHIc/jaykXMZDMuwtlkUwhoJ98QWfnhC9fmnKvIAnh2+
 AaS/9YFd0t4l4zYcUyhOJlz/Z9yFOp56qPkq4zyjYNPlIVZ9WG3s3u3Ap
 o2/pk39phn7M6jWpx+bTV4+LHNVN5WFyHE5h8i1LW+WZHpEmM4Gbyo78b
 gZY/+JI6JVK9UPzHl0uyTgggxkK6hIT+HATG8PvR1qBPQ5TmQXkQV/1o2 g==;
X-CSE-ConnectionGUID: 5Qhsh0++QoiHoVcERiS/Cg==
X-CSE-MsgGUID: 6KP7qT5jQ5yAs3TNyXD2pA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="58994"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="58994"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 21:37:22 -0800
X-CSE-ConnectionGUID: gFhqzdQKTgSJmoro6aVdGQ==
X-CSE-MsgGUID: ci2c7L+lQea7IzTN2cfNhg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15101415"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa001.jf.intel.com with ESMTP; 07 Dec 2026 21:37:21 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 0/4] drm/i915/hdcp: Reject unachievable Type 1 at atomic check
Date: Tue,  8 Dec 2026 11:07:11 +0530
Message-Id: <20261208053714.2232045-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

When userspace asks for HDCP Type 1 on a setup that can't support it,
the commit still succeeds and Content Protection just stays DESIRED
with no uevent, so userspace has to time out before falling back to
Type 0.
Cache the sink HDCP capability at detect and use it to reject such
requests at atomic check instead. On MST HDCP2.2 is authenticated once
per port through the branch device, so the branch device and any
HDCP1.x sink in the topology are taken into account as well.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Suraj Kandpal (4):
  drm/i915/hdcp: Cache the sink HDCP capability at detect
  drm/i915/hdcp: Reject unachievable HDCP Type 1 at atomic check
  drm/i915/hdcp: Reject Type 1 on MST with an HDCP1.x sink in the
    topology
  drm/i915/hdcp: Re-check the sink HDCP capability after hotplug

 drivers/gpu/drm/i915/display/intel_atomic.c   |   5 +-
 .../drm/i915/display/intel_display_types.h    |   3 +
 drivers/gpu/drm/i915/display/intel_dp.c       |   2 +
 drivers/gpu/drm/i915/display/intel_dp_mst.c   |  11 +-
 drivers/gpu/drm/i915/display/intel_hdcp.c     | 178 +++++++++++++++++-
 drivers/gpu/drm/i915/display/intel_hdcp.h     |  16 +-
 drivers/gpu/drm/i915/display/intel_hdmi.c     |   2 +
 7 files changed, 204 insertions(+), 13 deletions(-)

-- 
2.34.1

