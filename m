Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9FEDE606A32D
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 10:31:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iKpOM9nj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5C64A112920;
	Thu, 10 Dec 2026 10:31:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2071112920
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 10:31:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796898680; x=1828434680;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=72A11ZQfEmcuMBsBapHCG6asAMlwxFSh1AyHowkOR/A=;
 b=iKpOM9njUGasTQPLheopLzvFz6fL9CwHRf6sEF6LA+oSNW5OluwpdxR/
 gocqtSKjO8oIelb/dnz2f064W++gplHBHpZpbbxXSSvZsVgYbl78Tre9a
 hA3ZgUSBFmu8GOJZutVjr8Rv5Cs/poDacKhk8C9myN5HXMHC4KOXrYGkM
 vAtwv4QC182wzW46Ei+5Ko/xAwjjq8ZwUkBtq4AXgJSVKj56BYZqeWwRR
 LaxLNL5vhG2bnNnbWvg1WbLQwR9luOt79uma+2Ox75hQgUUOQuHTa5u8w
 RU7trFfiuCKSA6E0nq+iEGpF8Y5e3/1jyKiQD0s3UMJSPDX1Jh94OTItH Q==;
X-CSE-ConnectionGUID: d50WZs2SQuq4be91Mia5JA==
X-CSE-MsgGUID: QMVhpFq0Ruai+ZIlaWUaBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5785435"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5785435"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:31:20 -0800
X-CSE-ConnectionGUID: cZLZrvFUThOzJJnlTDDnRA==
X-CSE-MsgGUID: wLwwIN8NQ/qWYZiXTdJfsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15501328"
Received: from dev-417.igk.intel.com ([10.91.214.181])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 02:31:20 -0800
From: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?UTF-8?q?Micha=C5=82=20Grzelak?= <michal.grzelak@linux.intel.com>
Subject: [PATCH v1 0/1] drm/i915/buf_trans: fix NVL's vswing tables
Date: Thu, 10 Dec 2026 11:31:13 +0100
Message-ID: <20261210103114.2557047-1-michal.grzelak@linux.intel.com>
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

Michał Grzelak (1):
  drm/i915/buf_trans: fix NVL's default buf trans table for edp

 drivers/gpu/drm/i915/display/intel_ddi_buf_trans.c | 3 ++-
 1 file changed, 2 insertions(+), 1 deletion(-)

-- 
2.45.2

