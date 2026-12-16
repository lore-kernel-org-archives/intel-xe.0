Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD928606A327
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 15:13:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UH30Si8i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A1AC8112A10;
	Wed, 16 Dec 2026 15:13:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9D09C112A0F
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 15:13:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797433991; x=1828969991;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fbOt90q81FWIhFyUMEYaUKDyMLPmQOe/ypT/5eWJmRQ=;
 b=UH30Si8iRxT/SxOq1XAggUAeFR/LGiD+g2GaJpL45l5h/CtzWqJsKyvG
 CP5r+/uROMu9vf5O2kq1Dst9dS1iLqu1tdmnx1UYf8NbHT4WVHCR9PTU1
 xpq5OZBnUbuej7xYSDOF4ceoWV6tW37Hjl3YBXssOMyiQ1sRtPekcQAeS
 RIpNQ+wgRjQfHSols1dPx7Wm/3DlQktxHKoYh0y2BbJAhqlOQceTbz61o
 aMJadNSERUICq8ev0LRInU78QSH2mOiPatrmz0x8tXNKs49MwXIJJdCpD
 D37YR9UFF4YquujIDjSpzPTguR47XoNsjfBKFzmS36oD55pBcZBAreVp0 A==;
X-CSE-ConnectionGUID: THrZdIEtSyOXMy8FDz0TTw==
X-CSE-MsgGUID: 7+RAVm+oSGuRHbnTRoMnLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6441057"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6441057"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:10 -0800
X-CSE-ConnectionGUID: yYSP6pg2Soe3oDrPRsEGlA==
X-CSE-MsgGUID: LT6JMduOSFejK+Z6Gb6YIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17451208"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 07:13:10 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:10 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 07:13:10 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.13) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 07:13:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Nwyu5ks5iAWudXil4dVyG9X3c1339AXkS/a3QEkmOvW7vENG9t+Ptw5BfsNVOT+rlevDpvM0VerryaAkV//big7o3RM73UoxnEgpqb6BaCGE2bZCeFiTSzs7oU5O0okdwQkI/d8K/olhwZQ5TJeJOAPPwu8LAN+5SRanPBGHJFXuMkUl0nRrAEKS1lXHPxBFci4VDeqwB0t05t4cBqSHiLwBE3FjEqgCC2EQPypZud88eQxM9w1/IN68HR0lQw50693SM8JSxw6WkYcDMjcU9epC3rNpyRCWew4TEC8mHQwT6RpEhDpwCdoPutBr2mu6wEJ8tJ7s6EGuQTjmnF2TZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fbOt90q81FWIhFyUMEYaUKDyMLPmQOe/ypT/5eWJmRQ=;
 b=Wpdz/0Gxqz9YWCblY3FfMgDW7RlqKE9aEKhp7ZJG7pPwkOVEptss1nwLi62u01LOrjUCa6tSatiO1kQlZks44kGqNWEh5+dMZHXdcoOERZKivhDz+regCnkg3Xf8/hL6fvx4URGxlRNy9fJ7EhTSmqfhyKSua2uCJUvaHFc4Myf6AYSVQr8JpyulEraF55Y0lbj21Ac1xwpPr/5Qi1CrFP+sSY39CPm3UI2+oXXjOoBEr3lM4v0Rg2Z5qT4A+niOQebQM1hYKFYGDcfa4eEi4V+i/E0M/IMD2Td4BdjxlobIvKzdx1mu9MZfcd97GKdmYMiYpeAzIgUWePg+84NkUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CYYPR11MB8385.namprd11.prod.outlook.com (2603:10b6:930:c1::22) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 16 Dec 2026 15:13:05 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 15:13:05 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v6 11/14] drm/xe/debugfs: Read the residencies as PMT samples
Date: Wed, 16 Dec 2026 10:12:32 -0500
Message-ID: <20261216151220.843098-27-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216151220.843098-16-rodrigo.vivi@intel.com>
References: <20261216151220.843098-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY3PR05CA0050.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CYYPR11MB8385:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f02ead4-c8a7-4a11-9fd3-08df5b8714f9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|56012099006|261009223027099003|18002099003|22082099003|261021123027099003|261026140227099003|261021121427099003|261102123227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: UlXO+gM68zoG8ciHmvb+f2HoYhWWu+/UMKDwz8HvKH6Ap6y3NQV0t39fJhnoAvGbl2Z4fCw5ofEPWohPLmt5CfB9e96vYi9Jd/YtO+63DCBUTIdslNNhCf2s2MDtK3P50gsWzFA2k9GQ1MRrA/hlEvisR7TYbSt8UZ697EhPim13LEU11lZFdr2hm+c64zml1dm4JGNNRc7uxzDQuN/HMnpMSr9zCaFj3SxS1wWPjE0jw/ziU18JvF2IKzfdTVHUCSqeR1IoWemk4eg0GNDO1VsA/WMy/xar9iDnzxnH2XqvuC7wupPEzhYWEtWm86I08NC21+z/J/agCMAptBfyWtD9wuOEIyfp5NnMlqPvO/Rr+k6HHKArxwaWNYAmfsdWbdvMyWmo+xRhvJg/KSsyfGJVnKvSuy7v9FHTTnBX/oFW5fxn4RXlAVVZOE+ym7GNb/DEg51Y4apk7UYb1u8m4joFb3UM+BGwXztmcN20FbOoG+flvcC/UY+KYrwbE0HdeAsvP3AUeOqlq03/XqABQirWa2vT37W0Fbb33GRAYGjbZVVcKnvrP1/nXFYS6Iu7bMH6f+5ZBRiy0eijAMPuW4WqiooqxehyZd74gmBDXR79HbhT9bRZhLvCwlQWL6n1R9hljPpIuN1owkLzQG0L02xp2C7oARZGYVkbJTVKdpw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(56012099006)(261009223027099003)(18002099003)(22082099003)(261021123027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?0DWzbYM4cZcG3FxNN5HfA370lnAdMZXHtNOVTpYypJIwj9qdmjqYzDO/ssXl?=
 =?us-ascii?Q?QyBjsjHaTE83mShSM6NsTq+vmGw7dvlViJoX1gmzTLPPHNKn7nanQjfyFCpa?=
 =?us-ascii?Q?DbeZLlwRLkohjAce5IbKoCn3c+lQaLzy8PK8aLoaFtk2PJms0ngd9M8h8UzU?=
 =?us-ascii?Q?z67ZD5IXx8Av+/PfxCmMenxxJBiH+IgFTgEzlXOSdhuSxjxm2/TXI2NY9JmS?=
 =?us-ascii?Q?Rw1iQ9lGsPMG4LQm94EcsU2hEwdPMYm94YxFJiaVpmrRdymDrC91+g9/malk?=
 =?us-ascii?Q?gdPyYxLSQ5cL7NeJnjgEBPkjb0CWbVX8q1Ex3s4NprerxrUqojIvliJj4sVp?=
 =?us-ascii?Q?3keP3CiBGmA+tWl+WrwXRJtDVpKfBaYjFjLJZ1iXBGxnbqI2Yivguo46bc63?=
 =?us-ascii?Q?uYLzcKiOtKoK+MVB/LVeeCsIOCTpHLPX69Wzy7YXJ8ksLfNwb5/XJ1Wn5+xg?=
 =?us-ascii?Q?ITNMuY4sgCIAPjwB/Waj0PenSQndUO+FsEQhoeTkwbWVITMNvFeQ2mW6eA9D?=
 =?us-ascii?Q?mAMqatnd1xN7+hEw/SR5iB6tpkf4f27bPqKYIuFexRPGn8ib7E1UgL/LyvZT?=
 =?us-ascii?Q?GVRajMDbU9jVV8ZRT60K3PitJKyBDt15fbzAWLHMWiTa145fBAXIO2JEc3aD?=
 =?us-ascii?Q?vDAJ9MrgtzbXy4ak7YQo1SLFpgL9Wxu3ub5NyzPPQyzY6Gt1gZ4BN7N2QTua?=
 =?us-ascii?Q?0f1derb4eLx+OHVBGwyJglLVW2hZU8Lst8SNUEdu2A7dDsLoM5HpPwyjV/Dr?=
 =?us-ascii?Q?NyQ0jsBZrx7vzbqkLc87YhP+dp2W20OPZBKMwZVGw5r/o4C9wGuC77MXh9qL?=
 =?us-ascii?Q?zbWBD8AyYzLXJjpRG125iuUuWVVdZg0Zsw9TgKRiJFBGVeHdG0szM2vYMx+H?=
 =?us-ascii?Q?mneceuG6YKelK4ODAcDNhIA5r9Kb1p98mHLfWoUGEfIQyYZqfViHkbDXejZA?=
 =?us-ascii?Q?elAJB4bCyb5H878rSyIcs438AxKsVvFknegT72ybKd6tBcF1CdV0sKnMUeEP?=
 =?us-ascii?Q?GRuRbIfINSfZvErSey7GESCu44F2tFEANxLqTpkJO67mdqfryXgkey/Fo7Ut?=
 =?us-ascii?Q?L6X6Hl9KN/fI090PsOf4p0+kM8BG0/YayUV3K9F8/l+d4xkoTVVhmINhZmb1?=
 =?us-ascii?Q?3g6qpfh05f9GF65bfyExqLiOeCEhf5pPqcDRrX7Yel/0ZjEQO9kE4hptsWJq?=
 =?us-ascii?Q?/CcPgW3pbd7PfcQK0i2soZgrxgbMs9X3gqzxrHBsa5gcKOU3k/uZ/PUCmxOd?=
 =?us-ascii?Q?xIhvUREDoUfInkC6gvI2yUCw79EO8ocwBxqDnyANVi2SdVhCkKgEF9AiKFqN?=
 =?us-ascii?Q?ChhGu+PsHeRYn5iDKqx+LarkVRpeTGK8YBDH17HfKwdNDYTMyfunLNlYeC4Y?=
 =?us-ascii?Q?lAeViRM6Y80Ox2yJl1nc6T6jLlTt2ddWSGDiQ5ebomr5bklfx6iFFAcjKR1G?=
 =?us-ascii?Q?niojKyiifgsjpvvhQpw+tYmIZalyqEUbjkzJ+dbVl9OqlZnLnwnOpuQ+9AX4?=
 =?us-ascii?Q?VvJGV3dNCL1faWnDFZ1Z1hU9q4CL7Ys7jVUKpxndYRD0fUTlEzav8wQqKUMq?=
 =?us-ascii?Q?bpODiXqkhAmj2LkgG9YIQW+NswRoNobiTk0XfnxRpAS6xfuFyujG5LDqkiJb?=
 =?us-ascii?Q?Sf0qHZp6I4jvsDQuEBKHVl5OZAzYEodvgh2hDVgfWYb0y6kZ40vH76lHcdQp?=
 =?us-ascii?Q?OSt7KT+NLvkoaxhUWThigc++wiqZe470OdNxA1NvH2bTZsuB10AYXo9pfT5S?=
 =?us-ascii?Q?QdhJ/Y9D/A=3D=3D?=
X-Exchange-RoutingPolicyChecked: M06eJ1eu/UiT7pXFSm37PDz5zh0BqiMRxcYaRxOsB0hCWerlQzDRt9M5hKZG/1wlGQrrEgAPDp4qAVuFKgIWKSKJZKOsDIBRdMeevXFmZQI7rmCST7MEvxhHhCY0m7hg8Qq+TVU/Wqeu/cpTnQPzyRuBcZ0+/zNYb+1u7eMhwcwx+EJiFHNFAT8rrsZMk9JmTLVoNv9N0zLcjt/+z4fQ8e6+I0RTxzF0IEAwbKLqG/KhwdMm4m4Ayj3u/G2fYlZ9Dyk0bsS9DTot5olazzeuLF5mv91bQzKC0U6GnafIfMKT0EuCaHBkp4I86wQ/CXbsThQ0yLW4BQEWW9jqjaHqwQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f02ead4-c8a7-4a11-9fd3-08df5b8714f9
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 15:13:04.3405 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: rY/5d3XnuPB0GWhDrtQ7vkBLsJtpNPKL2053jTkJZaM+3oMTytaYtPuzqiwoSlXJn/dD01ZnjKnyZjvZ+kYj/g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8385
X-OriginatorOrg: intel.com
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

Read the package and PCIe link residencies with xe_pmt_read_sample()
instead of reading them at fixed offsets. Add their definitions to the
PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.

No functional change.

v3 (Rodrigo+LLM):
 - Drop the include of regs/xe_pmt.h, not used anymore.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h | 12 ----------
 drivers/gpu/drm/xe/xe_debugfs.c  | 41 +++++++++++++-------------------
 drivers/gpu/drm/xe/xe_vsec.c     | 39 ++++++++++++++++++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     | 18 ++++++++++++++
 4 files changed, 74 insertions(+), 36 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index b9e2edb38a50..a736146edf90 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -17,16 +17,4 @@
 /* for CRI discovery and telemetry are in an indexed window */
 #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
 
-/* PMT telemetry sample offsets, see xe_pmt_read() */
-#define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
-#define BMG_G2_RESIDENCY_OFFSET		(0x530)
-#define BMG_G6_RESIDENCY_OFFSET		(0x538)
-#define BMG_G7_RESIDENCY_OFFSET		(0x4B0)
-#define BMG_G8_RESIDENCY_OFFSET		(0x540)
-#define BMG_G10_RESIDENCY_OFFSET		(0x548)
-
-#define BMG_PCIE_LINK_L0_RESIDENCY_OFFSET	(0x570)
-#define BMG_PCIE_LINK_L1_RESIDENCY_OFFSET	(0x578)
-#define BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET	(0x580)
-
 #endif
diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 25c3f6dcb666..c51b21a0d599 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -15,7 +15,6 @@
 #include <drm/drm_file.h>
 #include <drm/drm_print.h>
 
-#include "regs/xe_pmt.h"
 #include "xe_bo.h"
 #include "xe_device.h"
 #include "xe_force_wake.h"
@@ -149,20 +148,14 @@ static void xe_fault_inject_debugfs_register(struct xe_device *xe,
 	}
 }
 
-static void read_residency_counter(struct xe_device *xe, u32 offset, const char *name,
-				   struct drm_printer *p)
+static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample sample,
+				   const char *name, struct drm_printer *p)
 {
 	u64 residency = 0;
-	u32 record;
 	int ret;
 
-	if (xe->info.platform == XE_CRESCENTISLAND)
-		record = XE_PMT_CRI_PUNIT;
-	else
-		record = XE_PMT_BMG_PUNIT;
-
-	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
-	if (ret != sizeof(residency)) {
+	ret = xe_pmt_read_sample(xe, sample, &residency);
+	if (ret) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
 	}
@@ -307,19 +300,19 @@ static int dgfx_pkg_residencies_show(struct seq_file *m, void *data)
 	guard(xe_pm_runtime)(xe);
 
 	static const struct {
-		u32 offset;
+		enum xe_pmt_sample sample;
 		const char *name;
 	} residencies[] = {
-		{BMG_G2_RESIDENCY_OFFSET, "Package G2"},
-		{BMG_G6_RESIDENCY_OFFSET, "Package G6"},
-		{BMG_G7_RESIDENCY_OFFSET, "Package G7"},
-		{BMG_G8_RESIDENCY_OFFSET, "Package G8"},
-		{BMG_G10_RESIDENCY_OFFSET, "Package G10"},
-		{BMG_MODS_RESIDENCY_OFFSET, "Package ModS"}
+		{XE_PMT_G2_RESIDENCY, "Package G2"},
+		{XE_PMT_G6_RESIDENCY, "Package G6"},
+		{XE_PMT_G7_RESIDENCY, "Package G7"},
+		{XE_PMT_G8_RESIDENCY, "Package G8"},
+		{XE_PMT_G10_RESIDENCY, "Package G10"},
+		{XE_PMT_MODS_RESIDENCY, "Package ModS"}
 	};
 
 	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
-		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
+		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
 
 	return 0;
 }
@@ -334,16 +327,16 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
 	guard(xe_pm_runtime)(xe);
 
 	static const struct {
-		u32 offset;
+		enum xe_pmt_sample sample;
 		const char *name;
 	} residencies[] = {
-		{BMG_PCIE_LINK_L0_RESIDENCY_OFFSET, "PCIE LINK L0 RESIDENCY"},
-		{BMG_PCIE_LINK_L1_RESIDENCY_OFFSET, "PCIE LINK L1 RESIDENCY"},
-		{BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET, "PCIE LINK L1.2 RESIDENCY"}
+		{XE_PMT_PCIE_LINK_L0_RESIDENCY, "PCIE LINK L0 RESIDENCY"},
+		{XE_PMT_PCIE_LINK_L1_RESIDENCY, "PCIE LINK L1 RESIDENCY"},
+		{XE_PMT_PCIE_LINK_L1_2_RESIDENCY, "PCIE LINK L1.2 RESIDENCY"}
 	};
 
 	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
-		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
+		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
 
 	return 0;
 }
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index a876a6a3f9a6..8fece5ec3422 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -831,6 +831,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	/* ADM_C6_RESIDENCY in this revision */
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
@@ -842,6 +852,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	/* ADM_C6_RESIDENCY in this revision */
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
@@ -853,12 +873,31 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
 	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
 static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
 	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
 	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
+	/* The BMG offsets, not the ones of this revision */
+	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
+	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
+	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
+	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
+	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
+	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
 };
 
 static const struct {
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 5c50c1fc1045..eec9b8bb59ab 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -18,6 +18,15 @@ struct xe_device;
  * @XE_PMT_FAN2_PWM: PWM of fan 2
  * @XE_PMT_FAN3_PWM: PWM of fan 3
  * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
+ * @XE_PMT_G2_RESIDENCY: package G2 residency
+ * @XE_PMT_G6_RESIDENCY: package G6 residency
+ * @XE_PMT_G7_RESIDENCY: package G7 residency
+ * @XE_PMT_G8_RESIDENCY: package G8 residency
+ * @XE_PMT_G10_RESIDENCY: package G10 residency
+ * @XE_PMT_MODS_RESIDENCY: package ModS residency, ModS_RESIDENCY
+ * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
+ * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
+ * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -31,6 +40,15 @@ enum xe_pmt_sample {
 	XE_PMT_FAN2_PWM,
 	XE_PMT_FAN3_PWM,
 	XE_PMT_PUNIT_VERSION,
+	XE_PMT_G2_RESIDENCY,
+	XE_PMT_G6_RESIDENCY,
+	XE_PMT_G7_RESIDENCY,
+	XE_PMT_G8_RESIDENCY,
+	XE_PMT_G10_RESIDENCY,
+	XE_PMT_MODS_RESIDENCY,
+	XE_PMT_PCIE_LINK_L0_RESIDENCY,
+	XE_PMT_PCIE_LINK_L1_RESIDENCY,
+	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

