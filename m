Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9B64E606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 00:24:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UsEGpBrR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61C0710FE65;
	Wed,  2 Dec 2026 00:24:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5D13110FE52
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 00:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796171061; x=1827707061;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=gBgzgzvm8DdbxR+lwyOey0+HJq6pA61plEAGsww4fdA=;
 b=UsEGpBrRsNGoQ3ITx0Bf+uyUSo5e3w5dZCpy631YqCs9zXQaB+YoBxXf
 tKbLNq4yp0NVzt+rAkVMQYK5/Ib78c3goagmcr4zqJOXJki7QvwTd1z9S
 m6X57Z7bf3UlfzVaOwimGoz+ilqclhG/hbUgfqdI+HN+s2SEZ2aR5WXHl
 dHg1gKMMia40TKo1W3ra9GsROJJi3s6gtjtxdpUxZmTu7P094P0xItEHe
 Hw1PbtR2v+lbaMKrcUXelRocOWbtar7pTqb7iUu1+nllYsws9ptVC9BkD
 ejoXPYKG7BAZ7+j6qIVdKWLsCvakBRlDNjd+qh7N42RyPWeXdpNxcAcSb g==;
X-CSE-ConnectionGUID: okvh7yPgSSyWVbDc296kKg==
X-CSE-MsgGUID: bRvdpYD3TxiKM0Oev2R7cg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5013880"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5013880"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 16:24:21 -0800
X-CSE-ConnectionGUID: 7ej4lSFnReCAomN3/ON05A==
X-CSE-MsgGUID: McWRqvGuTvWqN2/zM/G5zA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="15349781"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 16:24:21 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Subject: [PATCH 0/2] Reduce duplicate code for simple configfs attributes
Date: Tue, 01 Dec 2026 16:23:47 -0800
Message-Id: <20261201-configfs_simplify-v1-0-c90660854833@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIABNlD2sC/x3MTQqAIBBA4avIrBN0ohZdJSL6GWugVByIIrx70
 vJbvPeCUGIS6NQLiS4WDr7AVgqWffIbaV6LAQ22Fo3VS/CONyej8BkPdo9eDSFiM1M711C6mMj
 x/T/7IecPOoh6sWMAAAA=
To: intel-xe@lists.freedesktop.org
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>, 
 Stuart Summers <stuart.summers@intel.com>, 
 Matt Roper <matthew.d.roper@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=1472;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=oHzRsqFj93rlIiNT2fmYGlg8NvQhyRwMbJPSD/+C+Ro=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrD2Us7n/tVWg6tjTpLbv3NhEUkIfPOgd9J+HUi
 iW+i1wIVpyJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaw9lLAAKCRBNeSQFyHKQ
 BFSUD/0eIuj7Ez0BPq8W0j/I5DebSZIWypaFIr/Gu/vTKh6bBVni1lUgfbwfVmsrlqiMNzmhM9F
 DGoODZ1Fzy1agaTTfoE4cQ6iiQxgg20Jrv5kpmyBPG7L9VbfEpptkoggQ2E4p9MkdM3/ILe717s
 1vfCMfX2nLJ7qoQ3v5McI5iKHtHdU8wTumw5keKY/hWR4U0YEyA/QZFghIb1LxDYbzsimVknids
 kGOB/+CAqe+MikcSIcByXmdcZ7mqMBKFWNMQW8sR9iqAq+yeS+KbrYrOw63CfNKt6Of2Vm3E2Bk
 wXlAO9AFgKORXe9x3na337r1+EQAzP5HKM2zmPkacgFczBdBdQz+CRGGcTrLVajtbzJuufWBDek
 1MZpa1GD3Uu4PxrJ05doxTNCI0h/xeELOmimm1RefoXAUjZmm4Hw24cf44+WPvmgIwxGaM1XtVW
 ECcrnoOdUlmwT3oJtQVknqcnwXTL4olgXxXmtjPVN70wHyirKc3lGW3tH3BTp+z200fY34jVuDt
 nd60R5pqFHOxj4Lqm6T1+/1a7yXWD1Smdx0T/MVaQe7rsJtSxAlSOt5KWquF2SQks29/m08rqh6
 yKT3zUHWi4QakTnZrnGMf9hZMeLUT5nJpt9pdr2JF1H8RYx02eZMAFobpelwAQRMlm1K2S0AyEG
 K2UZUyd+Kx1QW2g==
X-Developer-Key: i=matthew.d.roper@intel.com; a=openpgp;
 fpr=C267C309447FEB4F3F216DAC4D792405C8729004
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Many of our configfs attributes representing simple integer or boolean
values have nearly duplicate implementations, both for the getter/setter
filesystem callbacks, and for the general lookup functions which expose
the underlying values to the rest of the Xe driver.  We expect many more
"simple" configfs attributes to show up in the future, so let's move
some of the common boilerplate into macros that can generate the common
code in a consistent manner.  This will avoid minor behavioral
inconsistencies or copy/paste errors like we've had in the past that are
easy to overlook.

These patches are mostly just refactoring, but there is one slight
functional change introduced here --- the enable_vram_page_offline
attribute now prints out as 0/1 in the same manner as our other boolean
attributes, rather than breaking the pattern by printing yes/no strings.

Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
Matt Roper (2):
      drm/xe/configfs: Reduce attribute getters/setters duplication via macros
      drm/xe/configfs: Consolidate duplicated configfs lookup boilerplate

 drivers/gpu/drm/xe/xe_configfs.c | 318 +++++++++++----------------------------
 1 file changed, 85 insertions(+), 233 deletions(-)
---
base-commit: f41e77417fa4877273fbd673b967e0571e1421c6
change-id: 20261201-configfs_simplify-d0e2225be6b3

Best regards,
-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation

