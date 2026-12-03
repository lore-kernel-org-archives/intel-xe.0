Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D91AD606A333
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:45:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DRQ21iTB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C1C410E717;
	Thu,  3 Dec 2026 13:45:47 +0000 (UTC)
X-Greylist: delayed 432 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 13:45:40 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B67A110E712
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 13:45:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796305540; x=1827841540;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=bSzthOMaoNQRMSiT7uiTevwERx3MfIwTH4zYAUrxoJI=;
 b=DRQ21iTBZAHQWNSrDl1gjJfjwf1vid2x5vS9V5FjWeHvClhJUhgdjR/k
 9ptopJ08yZwYmq1WtpFT/XQthc5aBCjl01sXu/AYlcyK85SESLTDOjFfn
 JQQFmojvTiaU+ljeHbDHAcxjMREqN7LJSLSInfjbpboz+sB/16siICQvA
 GW5FVQLhWRrcivwC1MWkgcMOz8RR/5S6HrABY00Rv7ZGA0ULNrN8lVfW+
 u7C6S2ioEl23bBelP+oEsIiBQ1T9qyHVl6meEZD24ShtNSxyRT15E/oNz
 ZJokNCGiHx3cOz3cEQMdYU9LOzDFBFLYuRok8Z+9xAvURWlrWr5HnwrlR A==;
X-CSE-ConnectionGUID: /m4JFbpqRmyVMFTZlsBzUg==
X-CSE-MsgGUID: GrWZ7WHeR9aGydXzq58I7Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="10704"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="10704"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:38:27 -0800
X-CSE-ConnectionGUID: U4LUsW32TTWApf/+lYG8QQ==
X-CSE-MsgGUID: XUsmntN2Sc+CDfv78FUQlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; d="scan'208";a="13675811"
Received: from dev-417.igk.intel.com ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 05:38:25 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@intel.com>,
 =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>,
 Matt Atwood <matthew.s.atwood@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v1 0/3] drm/xe: build related cleanups
Date: Thu,  3 Dec 2026 14:38:16 +0100
Message-ID: <20261203133819.1425896-1-michal.grzelak@linux.intel.com>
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Michał Grzelak (3):
  drm/xe/Makefile: remove unused variable
  drm/xe/Makefile: align build log output
  drm/xe/wa: s/<whitespace>/<tab>/

 drivers/gpu/drm/xe/Makefile               | 3 +--
 drivers/gpu/drm/xe/xe_device_wa_oob.rules | 2 +-
 2 files changed, 2 insertions(+), 3 deletions(-)

-- 
2.45.2

