Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB4EF606A331
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:53:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ODvLQury
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF12A10ECFF;
	Wed,  9 Dec 2026 23:52:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BA84E10E74A
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:52:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796860373; x=1828396373;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=FZlIyxGy03JRG5o5Sud8JzNVLL2ea8H7qVtDGVK4CV8=;
 b=ODvLQuryIlJ8EHz+nyoU+DrPiWhWV/zBWj5D+Ix9y8SF7hy3unbTnBjs
 FxNIxQkfFyVMC+mBm+mxViUECQcZv6DsKs3zytfiqkDljVOpyWHOrxkvp
 Vdq+G5iEtNWIwxjmqkZs2tolBiVK2p5TqzewcT7B65SX7a9NrxHKpVDku
 vR0On2PNhib/DOTuUZGX+kVgUpUUsf//qH9Tbpx7gusUJZp3mzLATH47a
 JcdGHBsgxRxwDabjs3wylwPtQm11TdF9iuih6qxF58p1KuyTjVJthpbDy
 jH6ey4hD1tb6x8qijd1JbfmFWSjcfkfwq4NRug/yNK/mO5rSbYqrw7zmE g==;
X-CSE-ConnectionGUID: 3bPMpNPoR+atTmC0S2ABMg==
X-CSE-MsgGUID: +g0bi03CS9yiMMsgSvsXWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5861374"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5861374"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:52:52 -0800
X-CSE-ConnectionGUID: 44lPa1q0StCVQC82MSP+dQ==
X-CSE-MsgGUID: Sq240hCaSt2WdotABTJ78Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15219242"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:52:52 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Subject: [PATCH 0/5] Handle media engine <-> scmi relationship more clearly
Date: Wed, 09 Dec 2026 15:52:40 -0800
Message-Id: <20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAMjpGWsC/x3MwQpAQBRG4VfRXZsal4RXkTT4cReG5paU5t1Nl
 t/inJcUQaDUZS8F3KJy+oQiz2jend9gZEkmtlwXbCsDv4mHjhfCqPMhBhbTws6V3LSUsitgled
 f9kOMHwXpZlBiAAAA
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>, 
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>, 
 Shekhar Chauhan <shekhar.chauhan@intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2206;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=U62MnOIzyliHnf+PpvvffX9riAYYMwvDUgUfn53KRvU=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrGenSiPMoo+x22okXAXmFCZr+H3ov9MLDG3fV7
 AXoRwMvvN2JAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaxnp0gAKCRBNeSQFyHKQ
 BLKfD/96HYDV1r8dT3lEl2Rnsj3oFr+vCNUpVgigYhEgHJl8iTFkCsSH6k+xIWAbz3wp2uEjseb
 l8tA3/187cvgj0Iuyl51czQSHufWL/FmPp+nfnEPgtcJcrECEoDngaPYRaRThXs9BSD225Y4Pbw
 9x8PahTcDqYCA7kvxHG5jHv/UsgPvUUE4yyqgV2XSX9BDVqFBq9SZs7eqi/gIxfHfrxojzlThLK
 w07Vem5iN5lZWFRfsf5rvJ7s5pMe+DeL8VJpk7kOTd1aG4z84o7DPJMhth9NTxd+xF2auj1rncF
 tQsPNYdwTOUxYUkqWs2H4DG3kX/WhA0i4XCVJnite86Uq0ugHnzc7a2Ef7CX3W/RejA58XwsfjU
 9YCMHJxGOkdODcQ9lMbtb40tGxUClcQTVyZ3URkyquaRa30Bk+LCDjB/5/zdAPwuvWaWQp5OCO4
 gratiSCHyLuQzOclmYK000sfOx1Sjytl7DKGMhsVFliLPm/o1b/RxLJcYv3mtVDyHVDadVzQKcc
 a8FG2HY/lHu6AUiDJyIFcgv8pB3YA+EkV/1tYiwZbBrYZH17SSqW3wQ4w6PTG37kfVrqVfLl5Hz
 cid4X72mnUWRrqsQuLzkvXtYXnpMx2GtXigt7iERLmsjpJIXEBwE/wev4Z2n6UOrLxApYjqPgSj
 rWxvj//WZgBZ1UQ==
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Intel media IP is composed of building blocks called SCMIs ("scalable
media IP"), where each SCMI groups some number of VD & VE engines
together with some other common media facilities (OA, SFC, power
management, etc.).  There are a number of places in the driver where
programming or logic needs to determine which SCMI an engine belongs to,
or which SCMIs are present; currently those places are using if/else
version ladders to try to handle the different engine to SCMI grouping
sizes (and in many places the logic used is incorrect, but happens to
work for the time being due to the specific fusing configurations that
have appeared in production hardware so far).  Overall the code can be
simplified if we update the media IP descriptors to track how engines
are grouped into SCMIs.

Note that the specific term "SCMI" first came into official use in specs
and architecture documents with Xe2, but the grouping of engines into
higher level units existed even on the Xe1 days (sometimes referred to
as "media slices").

Signed-off-by: Matt Roper <matthew.d.roper@intel.com>
---
Matt Roper (5):
      drm/xe: Track # of media engines per SCMI in IP descriptor
      drm/xe/oa: Assign OAM unit according to SCMI
      drm/xe/gt_idle: Don't hardcode SCMI engines
      drm/xe/mcr: Determine OADDRM steering from first engine's SCMI
      drm/xe: Assign media engine logical IDs by SCMI

 drivers/gpu/drm/xe/tests/xe_pci_test.c | 11 +++++++
 drivers/gpu/drm/xe/xe_gt_idle.c        | 60 ++++++++--------------------------
 drivers/gpu/drm/xe/xe_gt_mcr.c         | 24 ++++++++------
 drivers/gpu/drm/xe/xe_gt_types.h       | 10 ++++++
 drivers/gpu/drm/xe/xe_hw_engine.c      | 43 ++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_oa.c             | 58 ++++++++++++++++++++++++--------
 drivers/gpu/drm/xe/xe_pci.c            | 29 +++++++++++++---
 drivers/gpu/drm/xe/xe_pci_types.h      |  7 ++++
 8 files changed, 168 insertions(+), 74 deletions(-)
---
base-commit: 04d06b37890b6a0d5bd6f77c84c9d6b30c1c99d0
change-id: 20261204-engines_per_scmi-e0ebd2aa3289

Best regards,
-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation

