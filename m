Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C24606A323
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:23:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GjS5n5GW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2735710FCA8;
	Thu, 10 Dec 2026 10:23:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72E9C10FCA8;
 Thu, 10 Dec 2026 10:23:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796898217; x=1828434217;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=LrtsXo8vXDEcMfnbktrZtYjzztb5RsefgADGC3Ld/tE=;
 b=GjS5n5GWj05DNYrcJ1T3twy+PHNpPmrLqhsTvbZ2hYSHB854xtRG999i
 dA7OOBxUQD5dEl5mckuTjXqAQZRCf0MSrhIqsv50RbRmyLSvvGKYNDjcE
 rynx5nyKF8a51VQFJ4gqZK+qyQbdEhoKUMUoOq0a8a8mD17fyJSuAqghJ
 IWoYtQKosA0Yk6Q3nacaXFsUKsmFq+QAtc084Xj7lmXMGbCgT3OyGs0JR
 KuIuWuVUc2tL1IJHGGTkLTKwqEbLdWS6ab2XyUZOFVkkCKZfVzWt/CuEx
 9okX3GavfEhnOCc9+U/Mah8Tpg9x9LZM0jRYZvJoZdQfX2EQsesbh0O1y g==;
X-CSE-ConnectionGUID: tt6zJ3JWTCuP21R+2rfxbg==
X-CSE-MsgGUID: c8L6C78KS6C3NrYn7ddTQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5800153"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5800153"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:23:36 -0800
X-CSE-ConnectionGUID: ly3lfpDiQVKHuNpvpU1B6Q==
X-CSE-MsgGUID: gIQW0zsnT4mj8JI6rnaNRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15573395"
Received: from dev-417.igk.intel.com ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:23:34 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: intel-gfx@lists.freedesktop.org,
	intel-xe@lists.freedesktop.org
Cc: Jani Nikula <jani.nikula@intel.com>,
 Suraj Kandpal <suraj.kandpal@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
Subject: [RESEND v1 0/1] drm/i915: override LT's default Vswing / Pre-emphasis
 when requested
Date: Thu, 10 Dec 2026 11:23:07 +0100
Message-ID: <20261210102308.2556779-1-michal.grzelak@linux.intel.com>
X-Mailer: git-send-email 2.45.2
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Organization: Intel Technology Poland sp. z o.o. - ul. Slowackiego 173,
 80-298 Gdansk - KRS 101882 - NIP 957-07-52-316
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
X-Spam-Status: No, score=-12.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Resend of [1].

BR,
Michał

[1] https://lore.kernel.org/intel-xe/20261103001518.3478578-2-michal.grzelak@linux.intel.com/

Michał Grzelak (1):
  drm/i915: override LT's default vswing/pre-emphasis when requested

 drivers/gpu/drm/i915/display/intel_bios.c     | 46 +++++++++++++++++++
 drivers/gpu/drm/i915/display/intel_bios.h     |  3 ++
 .../drm/i915/display/intel_ddi_buf_trans.c    | 16 +++++++
 3 files changed, 65 insertions(+)

-- 
2.45.2

