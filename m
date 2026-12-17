Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAD00606A323
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 13:36:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d17UsLhI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C99E11306E;
	Thu, 17 Dec 2026 13:35:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 20DCA10E54E
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 13:35:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797514540; x=1829050540;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:references:in-reply-to:to:cc;
 bh=fOBifiQii5fkI/0NMT8thosyAIQFhKgKu39/zioKYN4=;
 b=d17UsLhIXbJfjAG+atalajAO0RIOwOPwxP1LhFWYVccxY/ag+vL+yt+x
 prBW2rCQajB0HsR0UoBz2xGl9Ya6UF/yO063IGWt0UV8swS9oHZdoYTdD
 4lQyxHtbIxswIvxapsL+TLVlHISZXv+NXrUUuiavdPxnGztFAwYQfwfdu
 U/0SSlPnxZ4hRWMCZvXdVIZHJ0MPoe8DSo9vfq8xlNFIrhRK19fogYXmF
 oYCo0+5cM05tP0iH3I3i7nkJwzfirt+MkY6Kf/4IfQVpORlekVvDDVl8p
 XMErx9bzo93MRNJgxdLn60AZrp+Q2EhnDK/oWgX5d4bGC3vufqQa9qo5c g==;
X-CSE-ConnectionGUID: SCzWFmQvT8WdWpFEg+W6iA==
X-CSE-MsgGUID: JT/6YDXGSgaZiP5dvlAYPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="170300"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="170300"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:35:38 -0800
X-CSE-ConnectionGUID: SuVkayLRR9ukpDViyjmmUA==
X-CSE-MsgGUID: vceZVt0vSHW/l/M41lHh9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19330293"
Received: from conormcd-mobl2.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.245.233])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 05:35:38 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Thu, 17 Dec 2026 13:35:00 +0000
Subject: [PATCH v2 4/6] drm/xe/dma-buf: propagate xe_bo_pin_external() errors
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261217-drm-tip-v2-4-4a3602c36d82@intel.com>
References: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
In-Reply-To: <20261217-drm-tip-v2-0-4a3602c36d82@intel.com>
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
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
Cc: stable@vger.kernel.org # v6.19+
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Reviewed-by: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_dma_buf.c | 5 +----
 1 file changed, 1 insertion(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
index 49c6d7979e7b..16cc73572f75 100644
--- a/drivers/gpu/drm/xe/xe_dma_buf.c
+++ b/drivers/gpu/drm/xe/xe_dma_buf.c
@@ -115,10 +115,7 @@ static int xe_dma_buf_pin(struct dma_buf_attachment *attach)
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

