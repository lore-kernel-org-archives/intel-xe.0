Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA8C1606A335
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 18:40:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YgCOayUH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A216310EE88;
	Fri, 11 Dec 2026 18:40:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02ECC10EE82
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 18:40:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797014406; x=1828550406;
 h=from:subject:date:message-id:mime-version:
 content-transfer-encoding:to:cc;
 bh=Flm13Ctdshrd0CR4UibcJoiFfqlkGSAFru0vEBolvdQ=;
 b=YgCOayUHESXYt/i77CsflckOy9mGRR7b+4nV2Htqodg3IOnhTUCV/1Oo
 nGo+5WaKYoaWtwh87Tr2cqfdHhddVxbbaIl9iEl6Ocj46FaJSP4zHjHSq
 MyRFp8LMAn7vJT6J8ETob1yvrwwd/4JB/oJwXaXBB1G5KL8UcdDJaZ7Kg
 dapJr8KOtFX5wDi4/sLKMiIiUZSuA/QFu8+L4wccpQbGUjItPE6DLtC4e
 yaPzirSvg8/jzr/vWgi9uDFC0I8qrIoQdjk4rrhP8vLew9FJlu3SBLh35
 10/s6WBL824brWkIawlUioN4cU7jN8f85NXlC6DeE15unkImHavTW5QLz g==;
X-CSE-ConnectionGUID: wtEe73hoRayni8G7m2Egpw==
X-CSE-MsgGUID: ILNbVY2HSAWEVZycnX2mew==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="105837"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="105837"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
X-CSE-ConnectionGUID: Qvo2VCUfSnuFaf+mwpitdA==
X-CSE-MsgGUID: rAGbE1jtQ5iyHILp0rl05A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15831180"
Received: from mdroper-desk1.fm.intel.com (HELO [127.0.1.1]) ([10.121.64.167])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:40:06 -0800
From: Matt Roper <matthew.d.roper@intel.com>
Subject: [PATCH v2 0/5] Handle media engine <-> scmi relationship more clearly
Date: Fri, 11 Dec 2026 10:39:56 -0800
Message-Id: <20261211-engines_per_scmi-v2-0-ded0c1b7b363@intel.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAHxDHGsC/2WNwQrCMBBEf6Xs2Ui6irGe/A8pJUm37YJNSlKCU
 vLvxoInj2+GebNBpMAU4VZtEChxZO8K4KECO2k3kuC+MKDES43yLMiN7Ch2C4Uu2pkFSTI9an3
 CawNltgQa+LUrH23hiePqw3t/SPU3/cmaf1mqhRQK1VB6o4yVd3YrPY/Wz9DmnD8IcRZhsAAAA
 A==
To: intel-xe@lists.freedesktop.org
Cc: Matt Roper <matthew.d.roper@intel.com>, 
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>, 
 Shekhar Chauhan <shekhar.chauhan@intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
X-Mailer: b4 0.13.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2380;
 i=matthew.d.roper@intel.com; h=from:subject:message-id;
 bh=Flm13Ctdshrd0CR4UibcJoiFfqlkGSAFru0vEBolvdQ=;
 b=owEBbQKS/ZANAwAKAU15JAXIcpAEAcsmYgBrHEOEjvr+lRB3F8ovA0vbzNuVfSXpQZP6XFFVx
 UC20qLK8fuJAjMEAAEKAB0WIQTCZ8MJRH/rTz8hbaxNeSQFyHKQBAUCaxxDhAAKCRBNeSQFyHKQ
 BOZSEACZ4OZnPAw7cavTphLSENmxlFLp6abqjLTN3YgwKjOQXTAFK7/p9yktMJN1Rne1YzKp6FW
 XoI3hBKc5U1hjML8c7UQsCZF+RGWDGwEgKXEJWWLVM9tSUJJ6MEgWMZtVOUKPEPkRYXatkLUwz3
 tQ2t6C3/rjNBZo9zla1Vrm0dWxcwVxpxd23fpRH/PPiO6B15APSi+9+iEMoXd3OX8ltYY4DzQMF
 8ii96B9MXnYHGT765R+g3QMKuhITwl6hflGIT/Jgaj5KNgKSdYn3aBtFT2LR5TQLyIKnfxmEUVx
 JCgUHyOdueILRYheqr1UbP7ZL1ExhcIemYcoM6PwZaqHBhxu4F6O8jqupQ+v7JswUJwx5EeEgwd
 rk3x3yPNT4kBv+dT36Vmiov5qyVAvIjfibMczw2ibJKHo1P6BXP2iDUBVJJt5YyqBRE+POgwzYT
 2o4fVQR1apjhdngowluSaqAHx4/j4wQ5WA0u2nurXcDFZSKIEpxZEIddOQNiTH7WH/nRNRNzNGk
 xkkS03A0mQF3/S4sq4NPMTpM8/naj8WMgp/lQk9lhp9wC3NrotCfr6ZaUTuAAOjn0sawq3Tv5ey
 gxuArkUNPs7QWd/o7201v8Gp4emK0wSQD8DAI6AvtRz5WECmgX7qRLugVw99hWfNxy8aATfGKAr
 ZkD0BS2ObKav+2w==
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
Changes in v2:
- Add missing GSC engine on new Xe3 media descriptor.
- Link to v1: https://lore.kernel.org/r/20261209-engines_per_scmi-v1-0-727f612b7bc0@intel.com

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
 drivers/gpu/drm/xe/xe_pci.c            | 30 ++++++++++++++---
 drivers/gpu/drm/xe/xe_pci_types.h      |  7 ++++
 8 files changed, 169 insertions(+), 74 deletions(-)
---
base-commit: a92999c3401b1eac39242642f4112ca3169824b7
change-id: 20261204-engines_per_scmi-e0ebd2aa3289

Best regards,
-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation

