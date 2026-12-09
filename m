Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 56E2C606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 02:48:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KhXP+Vw8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BFC610E112;
	Wed,  9 Dec 2026 02:48:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78BF810E0A1;
 Wed,  9 Dec 2026 02:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796784519; x=1828320519;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=7viIV2QJU+mnsVKmxb62AmyCuw8uXWXolVojzo8+1wQ=;
 b=KhXP+Vw8ecF40BeMZqCcjgP149ZK4ivt1VwyIzBCZEfV+Gz2a5R5x5/D
 L9w06gK7/xGY0pFo64xBoh/6VWIBTFxL8N5faNTIvyfCIg005LsdOtbfJ
 CqjsnvpqHLc/KWZ7SRK+fhDhubl+Y+cOLX5DlI2i+KIU/5JAUkS06suLI
 8pZpLaKviGkkI2Zpg3HltoB2abuRYSLrbjIR/jXgkro4I9h0pBLCfNnyf
 PX9rfx6xgVMhZXj/kZU8zfdwqBRw9njeClSiAoowOWMLxajWACdBAj5Bc
 wxflUigO7oDmVccnLGPaDfOZIiITid5t9BnoEd6wtAPzRA7TchAClSR3l g==;
X-CSE-ConnectionGUID: ZhnSUdECS+yGqAAXqUD0cA==
X-CSE-MsgGUID: L4UmX/UhSIOuCeCFObi8nw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5753448"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5753448"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 18:48:39 -0800
X-CSE-ConnectionGUID: jj8QP5NFQaaPgV89KWBMCA==
X-CSE-MsgGUID: CyKF4gSdRNazTc/3YvJM8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15649689"
Received: from kandpal-x299-ud4-pro.iind.intel.com ([10.190.239.10])
 by orviesa009.jf.intel.com with ESMTP; 08 Dec 2026 18:48:36 -0800
From: Suraj Kandpal <suraj.kandpal@intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: ankit.k.nautiyal@intel.com,
	Suraj Kandpal <suraj.kandpal@intel.com>
Subject: [PATCH 0/2] drm/i915/hdcp: Clear stale encrypted flags on MST stream
 disable
Date: Wed,  9 Dec 2026 08:17:50 +0530
Message-Id: <20261209024751.2995308-1-suraj.kandpal@intel.com>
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On MST, when HDCP is disabled on one stream while other streams still
use the port, the disable path only turns off that stream's encryption
and returns early. The early return skips clearing the connector's
hdcp2_encrypted/hdcp_encrypted flag, so the connector still looks
encrypted afterwards.
For HDCP 2.2 this breaks the next port authentication from that
connector. The repeater's first ReceiverID_List has seq_num_v = 0,
which then gets treated as a repeat and authentication fails. Type 0
quietly falls back to HDCP 1.4, but Type 1 has no fallback.
Patch 1 fixes the HDCP 2.2 path and patch 2 does the same for HDCP 1.4.

Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Suraj Kandpal (2):
  drm/i915/hdcp: Clear hdcp2_encrypted when disabling an MST stream
  drm/i915/hdcp: Clear hdcp_encrypted when disabling an MST stream

 drivers/gpu/drm/i915/display/intel_hdcp.c | 22 ++++++++++++++++++++--
 1 file changed, 20 insertions(+), 2 deletions(-)

-- 
2.34.1

