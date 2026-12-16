Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F035B606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 18:59:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L7+hEFXH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AEC38112BB9;
	Wed, 16 Dec 2026 18:59:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 587D2112BB8
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 18:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797447580; x=1828983580;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fbOt90q81FWIhFyUMEYaUKDyMLPmQOe/ypT/5eWJmRQ=;
 b=L7+hEFXHK28oa7SyrREq+axUEhx6ef93WwN3cQiQa7S+Lje8GW9kMeHV
 LlVhBNULPbH0/hk2YuKYBIutt+C9FJkqglrF2ysVGNdr+h2uEIjmXl6uT
 GfyBv0BV6S4AUKzoFTAD7iaKdYYmcSCZpzW0bkmsBJhTCMyxaEd4suRMx
 OKa4l/NbCRqrs4piHR/cnlvj/tSzhUSHxtmuUY85JwVJeQvvKJgxBwWSH
 Dcr2YlPLz0EmB6pior+1JpvdIvQurdyjGt4AaF8ixzuW69P9TgkENhSVM
 5xOBYKIxu9aGJyYQi8vEli0n59f9RUaMuv+RwkEcIquqOjdMIe+FUpy0o Q==;
X-CSE-ConnectionGUID: +H3txnjkQJuokODPVky0ZA==
X-CSE-MsgGUID: /v0vpLMqT5aQ4rpZjn/Izw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6552781"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6552781"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:39 -0800
X-CSE-ConnectionGUID: px7PVu6eSfiNRxxSzTU7Cw==
X-CSE-MsgGUID: foYkftA6QnSY5cxkcULWjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17216505"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 10:59:39 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:38 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 10:59:38 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 10:59:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uPsjdW1G4yZ3WxHENeEdT4D8wY3/fLrCAqkxcCKmW+qmL9coH8OFVn7yY8wy3C+YVNagIqUSXWBJrfrR2Lihf3voRiZRqkyk57gW4J6pWsLMMzSIZCKhgQmRBh8UM8jXvxsnUYbDL+qTrt0Ks848XXiNVUyKmCbmgBly/2t3b5CwGZpkIA7xUsAA9OPqeFMzf5K2v6WG2INL4Nz7YEtDBgDkGQfCLHlRcf8YcRjf6mkPbQCnDMlaGrS3/5Z79Y3Akpnlq0bErMwqKEw2+wYGc0QCsGVpvzNI1ccGhxB8oC1nCuCQMaQJMQtEVcvDuO88L+z1BkqW8JotDy/K/O24nQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fbOt90q81FWIhFyUMEYaUKDyMLPmQOe/ypT/5eWJmRQ=;
 b=oGZ/xfkDWbFZcD1yIoTddXTHNcKuprPD+KpRrMLkrRFyV1SRFBJf7C8sNNbwZvzbYZyxib64g4/Ms2BJPI9zsz0ixTcIOlMYeRm+m9JwhItmkGXbQgqG8p/GR92617QkC5KGQgpTH6N42PigOjXIQMj1xrxuNNrL9nkseix05UxM3dYY0PIFAwA4WRPjWKcfYULy0S+u6Eoq1GhBnGa8bdmaw4asCAt92hp5us1y8UXq6l75Uf+36hpvmt7N3P+RzMCepCxXiD2G2Fxfxluyy3DVyVNJgyIaO5b151huhG6S5ezMEDE5Pw1dQa+AwWHqOOxKQazDi2gJn63f8NGLrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 BL1PR11MB5239.namprd11.prod.outlook.com (2603:10b6:208:31a::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 18:59:29 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 18:59:29 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v7 11/15] drm/xe/debugfs: Read the residencies as PMT samples
Date: Wed, 16 Dec 2026 13:58:14 -0500
Message-ID: <20261216185802.1920764-28-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
References: <20261216185802.1920764-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR03CA0028.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::38) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|BL1PR11MB5239:EE_
X-MS-Office365-Filtering-Correlation-Id: 402ca408-c98a-4b9b-cfd8-08df5ba6b631
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|261009223027099003|22082099003|18002099003|261022105027099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|261026140227099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: wsSFOogwZZFJFO8YoQzxI6zu0GWJWjyxG2KP5eMUCL4fRaROMuX7vVCkpyVYOTH/aEQl5soYyqh1mu2pSAVkJGOtNOznnOJHlbhHyEz8tsxIezbJvPVjux8xPnL5bZ3WIhXUFLOxgbjhl/8utQ2aXLvl4U5lEYhfKXrN0+Gs8kwFsh4u0Xa0P8K3MKwR/0jMByOYJjzMZkuEa3k21LIINZ0k4njfsViODmP+iCv5vTTegLSDfJFPz+4NL53TnDqhHjC74JeeDOLUhdmDwBsLPj8x6NLcM6Mdf48ZbGbeaHqpYY9ljMUEC45jyoQYUuxn35ETOZTqq2ljubdwD1g0CGdeEJkc32XhNC+w+54BWrdjGvxzWs3NLR3+dbTUe910kTWclzklnFEkon+l6REmRAFlj+ZVmarbW2upqO8mrveP635xeWFySp8uhWMD0+1dnHx4IV0G4VQ3Phw591azFwbC0rzZaoY06yegC/BZPY2zq9cyVqQU6EB9arNzfCNk2dZZ2RKuwBpQAtiA6vLgvqnLUszulMhHOxtYNLyF9J5LI4xrCVSbjyCyvi2ik0RP+IH9uBIna92ScPHEOvcWMNYioGRCv6A29Nx/HTYBeMjuhewXCsVM5HaCzzCUCo85Eewc5Q+VLH7yiHpL9uJPvponbPQa7X6J3A8Te5s6JiE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(261009223027099003)(22082099003)(18002099003)(261022105027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(261026140227099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?P36CKQDAZ01KQXo06bTQJUQzIqVKslsJQ0NOOdYU+5AeOtuN/rHBKhr+MUiV?=
 =?us-ascii?Q?gk6FKbWjIJeNYhmv53FrdBVJukO85CPZcaTXlpE+nH75T1tcH4Pje7krIZg3?=
 =?us-ascii?Q?p/H1dxOrcPuo7TkX2b+7tuZO2A09QPZEEuycM468X//fH3NCW+z1PUAEdh5y?=
 =?us-ascii?Q?+xC3xmHJmnwaDGc/DOyBJ4dcRytXTqJymGjca+gBhfE1yzJd+FzV38Jt66Dm?=
 =?us-ascii?Q?jHW1fQ43bqROrPD0L8LdamePrYdkFpO8YPIrk37d281keHXnA3Hd74w+pUQc?=
 =?us-ascii?Q?0sS4wFLccr3l199r0RT1KspX4oQYp4lc6WWVwDyuLd0/RUbxECS1HZOO0FqC?=
 =?us-ascii?Q?wSlyWLiJY7P+tlQUwJ7Isn81EVVf1smlwF3vHo5ElSbUe1VrRw34/fTK8loL?=
 =?us-ascii?Q?6EYM8X0CgxBiav4XrE+cYSah8GN7zpibKu9DlSKYtR2oAdl5Xiwe4hcJFujC?=
 =?us-ascii?Q?2pGjUryLnkTGN3X+eGJpOvK8OWOjgxVf7g+AGFTlNe8MG+MNRZbnwntEIVVK?=
 =?us-ascii?Q?GG79caeKKWCj9HWjNDgA8FShFAf2Jc0MVMoFe+9gfbtAQSzMrdS7Op2FpnG3?=
 =?us-ascii?Q?apUsR6sGPZTC0aDQ5OaNXVUvCHNxJ6LglANfrso0RMVk9384UalOKc2IUv3D?=
 =?us-ascii?Q?/Uy1+VqWY+NTy1jPkZG2Z9v0Qw8yrVATwQnCZEpNJZKAOc3cJE9N+whIQpiW?=
 =?us-ascii?Q?SnvWNtAxR/kBwx6Oudio9DHhSyrIvvweEfDd8iOGlZBGJvmpPyS0d5TreK4x?=
 =?us-ascii?Q?svfMRJOpz1YgkafXfIkdoE2+WFf38c/mXUFZIiVDSK0J/LkrHwjHlkUYNKz7?=
 =?us-ascii?Q?iXFI1blN8v/0gIctcfCuCibWxKNsYFo8nv5/IgsXZ4H96rKIRvkNXl/U9eBx?=
 =?us-ascii?Q?e06yOYc1ZSf+yX0iLZy/c9NVZDMwVlet/7HuYvSaV1UIs/w3fLEmaD+1pVDy?=
 =?us-ascii?Q?rXwbUHtztTRHWl6y7chDQcufRFBLfrGCPX53pK78nJAbTlRYc/vEwNh5AevN?=
 =?us-ascii?Q?+6MjDgoDEYaepPb7SXJRAmiVPCLS0+aCOpt3VLNOuTPAiQ5Gh4bBp3R6JE4X?=
 =?us-ascii?Q?dJ9h61xoGWCSgxqmx0uUaVzXF9aKvKFtMm3WKqDEstpfazm5pyPMr/IRG5DP?=
 =?us-ascii?Q?QMHEn3Vjozd6aGFpXNiyf/Zc+UIXSDazkJMeoGOiIDelCCzNOyjuqY/3MIL3?=
 =?us-ascii?Q?E17Awq1MzZy4A3EbxSmD5ye8hWV2hjgfUzwzLcKjuSaCMb9rPe5UEiLa0gE9?=
 =?us-ascii?Q?HEGKUSjeRbMl4ocKzzSw3Q+e7GliInNMQNliIZ1FB5zrrCbMgfReYIDVUsKz?=
 =?us-ascii?Q?eQ57NWHC9oSBzTuFm+FXUwP1qhOJY9whKcWXqkmCqf8DadncQFNvXTpJeKP7?=
 =?us-ascii?Q?SxQFcORgDi9OZtbhXsP2O10arnAbWuNI+vrH5hP4XaMl271EXsViPAfb9sSe?=
 =?us-ascii?Q?Vqlz8OxH+KrRIQIwhxyf7guGQRVgFBGfHUllOO09DDcPIQ4WbNAALIg9oCWP?=
 =?us-ascii?Q?5d1jdTfrl/tYMIJQ7PueJPCtVQeyvJcAeVeEXKbT7ErYfVVP2Xo7NxJo36XL?=
 =?us-ascii?Q?t5YN+pO8fTjxDUW/2iNDGvHs3Gew1jDmcFORuGfh+qaSUP5iMM2kXyiUSkGx?=
 =?us-ascii?Q?pb8aeaAlUVFmnhrZE4yw8eSm4tWcVsbzxhiTQttN6tGrOF1HBpHK863dNLXk?=
 =?us-ascii?Q?M6tOwPIEoyuX/MK/q+H1u0SdDbc58AdiWlVV2R2+5eunQmUsEeBP6SYvbhth?=
 =?us-ascii?Q?dAp7y2Q6nQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: dwQxhV2//DQUo/NpS6jLiXJIWhRJPRN76RIwyzxP10RuKPhmR254bI8YqPVnJp7uxr6eXI8im50Lt8I3K1BZPTivgfChkykCIWBYv8rzhaFhw2ucGnNcDnpkU0f5CLI0ne0sUA5H5U77Ak2z2on1nbximo3aeu53f5ldhqO0T07X0IxepU0un32+nhXu9NDa/vxxxGIZsGfK0pdJZq+b5HD3i/LDLLDx8LQRupxguC/G4Hb12W99PB6N+K2lJcNDEBhVFIdZuIM8n37t5umNqThAv1lEGIHE5qaNuSjbDd1pbFRUuQlwZTy0tu5nIlWxQ+pRpsKgbsnyrhmgDKF+rw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 402ca408-c98a-4b9b-cfd8-08df5ba6b631
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 18:59:29.1506 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tDbYla2KlckNQMxz7YhhwAuXNcbip3aLwtnonwRRvUWmjx5SnsumL/qvfpEiKLziCxWA3C7jNiPX6ThGIVMhoA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5239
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

