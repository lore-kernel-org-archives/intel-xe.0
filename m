Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67280606A329
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 21:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BKswIohC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 28E4110EA4B;
	Wed, 16 Dec 2026 21:46:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3461810E9F8
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 21:46:43 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797457603; x=1828993603;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=5vrziTPF1NNIXboGiSCUO1zkk3r9o4e8FQoojv5rRbA=;
 b=BKswIohCOSvHsd0wz+arVM/iejeVgXZo8QT8QH38DtKiDmM1/Ef0ImFo
 gnvHsbnAIYllrvOm7Y68ggytq7qHdTswVdjdMEaIhm/VB8/zyc4Fr9ACa
 UkgI7D7QS7JaMN2/bI+dVXQESYmn2WOUeq+03RMt33zgVNya0FaJtriT5
 D9eEV9YcXJO3BY9tSi8mV9Cb9wY/uur6hckLCUZ6NY/w97M7VpQIgB9Qc
 gDfHpYjW6xnBa+m67LTQ2Hf8pNb/2iHdWSHn6X4XixCuWFASM3W8hm3Dc
 xXsEUGQJyDNKkpxeoKOUPhOzB424dqi5JLgGgQmkLQkqIi0XPnYrL6uij w==;
X-CSE-ConnectionGUID: 0467sSj3QlWUYQnj76OuZg==
X-CSE-MsgGUID: h8VTehg9QbOKatBeHF/zEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6489147"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6489147"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:41 -0800
X-CSE-ConnectionGUID: GvivLqMhQeGFfmGkxidojA==
X-CSE-MsgGUID: QG9IGtNoQKq2do+vN22O8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17343854"
Received: from slindbla-desk.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.146])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 13:46:41 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Wed, 16 Dec 2026 21:44:17 +0000
Subject: [PATCH 4/6] drm/xe/dma-buf: propagate xe_bo_pin_external() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261216-drm-tip-v1-4-0c580467a11d@intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
In-Reply-To: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, 
 Matthew Auld <matthew.auld@intel.com>
X-Mailer: b4 0.14.3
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

When all attachments are P2P (allow_vram is true), xe_dma_buf_pin()
calls xe_bo_pin_external() with in_place=false, which invokes
xe_bo_validate() on the first pin. That validation is interruptible and
allocates memory, so it can fail with -EINTR, -ERESTARTSYS, or -ENOMEM
and return without pinning the BO.

xe_dma_buf_pin() currently only asserts !ret and unconditionally returns
0, triggering the assertion on debug builds or reporting success on an
unpinned BO on release builds. Return the error from
xe_bo_pin_external() directly.

Fixes: df636bf28366 ("drm/xe/dma-buf: Allow pinning of p2p dma-buf")
Cc: <stable@vger.kernel.org> # v6.19+
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_dma_buf.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index b23fcfebae5b..5ca06b769ed1 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -114,10 +114,7 @@ static int xe_dma_buf_pin(struct dma_buf_attachment *attach)
 		}
 	}
 
-	ret = xe_bo_pin_external(bo, !allow_vram, exec);
-	xe_assert(xe, !ret);
-
-	return 0;
+	return xe_bo_pin_external(bo, !allow_vram, exec);
 }
 
 static void xe_dma_buf_unpin(struct dma_buf_attachment *attach)

-- 
2.56.1

