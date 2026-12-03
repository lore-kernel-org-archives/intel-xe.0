Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 21F69606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=a7AJCesh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD71B112B8D;
	Thu,  3 Dec 2026 20:10:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4373D112B8D
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328648; x=1827864648;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=mYoKVbrlqpKM8BtnuIGchPglW5PPEJ+UDUPY3jAbTLU=;
 b=a7AJCesh4Xg3j4nz5w3HRG0bKe18D0a8wdl6rpYZviPB4hc0jUP9dqdp
 Z/kTfx1FRIFHpSmcRA1RzT/iq3YBvIPY1S0+cHckhFYJboWL4wHfR97fW
 ZuHdNlOk7NzpFt21mEBkJf4UQrgeGOflvuLT46E4ASlq59HzzdKl7F9tw
 2Y8JcSqfcdtvfgPfrTr7UaiGl4rjwaeNgBDi10hZwn6MPGjP4a0BynVnJ
 hpWUCWJ8w8jxlD1bvvktvgIWOYiJBLJaMSdjDWrpY6VUB1fXMjZgpppGO
 AuyLUSfUSxXYukY4FM6v6fiFZRJoRuhnfz9Zm/UT+1EEWxEKHzvlgpjGa Q==;
X-CSE-ConnectionGUID: +Vnf9YQqQdacffijF8s1cw==
X-CSE-MsgGUID: vxDCZwywReme+II9ggk1BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5158871"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5158871"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:48 -0800
X-CSE-ConnectionGUID: bbtM8/AkSl6hQ07m33z82w==
X-CSE-MsgGUID: fSxg8BdwSWaFQTUgMGA6Aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15551613"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:48 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:47 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:47 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.50) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yxBkZqwCRzLYxsKP5LrJky2J8GKnmyCjkbrZyRteMdLEumTchGV4E652KRklWgQd+M2wYvpm2uT6FnuFXXSIW2ocUbS7ZjvmnvQcGsi7CoT8QnVsDb/7m+qGqwJ0KO+hswPzbdVvWufL95USHfMiCQOkxkkluLB9h5iXWe3o2g2wEm3a5e1E4yAEc+j5fhrS9qO2J740awebVHB3k+LhyidhP4tiVdxvVC6QiKKliCaxru1EolBrYfymeTqSVQZbYNHwuSPTyjD2JhLPn9+UGTAwtgbadCQt5LnIF/P7ddfwgVD05lY0CfNbshKsE7TWu4f/9xzVK5N2pJxN8MnqwQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mYoKVbrlqpKM8BtnuIGchPglW5PPEJ+UDUPY3jAbTLU=;
 b=WyIPvK1V4+Wz+8QdF0XuKhNr6X7jqY1jq2mN5bkl4qHCgHgUTpUqMyjgDeChJ2C97JfJ2SOJdSPZ9FXtPMMfu2TYzSADbpx+nr0EnfL98J3RkCOvicc5dS/kPJRWdWlqdSgk4dEjlhE3GNkzSKjB3EDn66JLTsvXkcpBF4rHPCRkp8OL4oUYlykNP0lZx65a80jESEXLXoTNC8GPkLJ4szTYwlD51An78mTNbQuIurEkAZ+biKYZjB0FTljXvIJhf4Wis2H3hvg+SUuYfrvg/CjxOVuiXDOF8YIWCbbn3UmJpJYdqo87JhEGPMvcjDCTJPLf0IbBmRZYdseeJWAXwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA4PR11MB9231.namprd11.prod.outlook.com (2603:10b6:208:560::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:32 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:32 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 08/15] drm/xe/hwmon: Read the BMG energy and fan PWM as PMT
 samples
Date: Thu,  3 Dec 2026 15:10:12 -0500
Message-ID: <20261203201003.2301159-25-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR13CA0016.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::21) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA4PR11MB9231:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a11a57f-3f2e-431c-668b-08df51797bf2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261021123027099003|261022105027099003|10067099003|56012099006|11063799006|261021121427099003|261009223027099003|261026140227099003|261028144727099003|261022115727099003|261102123227099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: a3T9qGJzJYGuM6FA6T2DBVFazHffsmpwME9CGSzOeS9qI97c+Qbm+gL707TrDZogCkoX4X8rDjRIKe7koTT+4QZ6MDSnUeKkzoQ+rWVUHMt1uohK4o8H/+0JEyLL0x+QnowV++6vQR9UFjFZzUDvotKhJq/FHqmmRL2avHVP+UT52KGbqMqdbLGahFAu3TePGIjEXt3UeC9/6qNAXWWfqi2PcA/lDewsVpdh7vqQRbogr6LRtOdD3QNvs5t4HoTWdVZ1xuPMXz1fqUARHGTzi/54kLp5vZfefqGA6NiyS/qcsmc1XJYmhIdOUn/rkRusaWCfUUbd0oKowhOJYkuSuLjieXiDEHs6ORms8u2b8AyXh734olw8WWh7ilqKjwCmpadmk/0uRRYKdaPLZnW8xHQK/ZUEuEx13gCzguzC4CI5xwqyO33VVqMWHw32b7VRxMGBdX+kVUyPINebza/+SR3G4Y6RpxICrw0bfDunfzPdCYA/jsHm0y31Nco1dFArwEuWZixaPUYZ1OBmFCOgXFThN5JBJfHTFOZVoETTDrg5Uz9lvx5QxwKYc4XBdIomhwd2D5nYp7q64SXMSq1gKDfh2Jg3rl5GZqtDQwUNhOTKldG1DP4mtipNSFW5XEepkJd7QAoy0Bg/EvzKlYE/3O5FMJNpqQTs42wvhmBKtPc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261021123027099003)(261022105027099003)(10067099003)(56012099006)(11063799006)(261021121427099003)(261009223027099003)(261026140227099003)(261028144727099003)(261022115727099003)(261102123227099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?AWz6Dek2jJA6Ho6rH6Q4xLN0xqtPhmOPrqbBNQL+U+qKjVIz0NBy+mrrcv6Q?=
 =?us-ascii?Q?QCLDLqRdzG7IjlWM5NLTQx57cFJ+PwtD7eWsa/dxnGSOwgURZrZG0EGUeVX1?=
 =?us-ascii?Q?fur52h+14Q5tP1xieNTemDrSMMqcA8cas7oeYDc7BkU6MxaVF1dO7bA7id5c?=
 =?us-ascii?Q?GM3ra+B/+p3djGnZ6u3VmAAO3jfDZC22pKc199IpvypuXFFXHfqHotqF9hzf?=
 =?us-ascii?Q?B63xztcKstGHzfDOuleOGMJwsTV5VR7vBWmythO8f26SmH1bMoNr5762fIul?=
 =?us-ascii?Q?5LMw21wPECK4I0fn4A/2q5hTQiqjUUcaiub9q6ML2BNHWSeZZsPY97ZTvNKf?=
 =?us-ascii?Q?whO2BN0Xev7T+lKqK/gD/pKsIZHWTx+yvKM6Sf9+80d5c7rj/iudtoenOyOG?=
 =?us-ascii?Q?XBz7wiONVYXvij8KWpyIsaTUNtZ5gTu4AOebTC/M9yexm/89sqWR/iW8HfJ5?=
 =?us-ascii?Q?h7oQcfL07EKsO2HH9CDfdgPTrs0aP4HCnvvuzBb1E+mK+2yMGO9oyVgN51Dd?=
 =?us-ascii?Q?uW3UnL+NucUxEKwTpH4mg7e65LNuR+CmTomnSlvIdKF18RwzOZ0BkxaY+SX5?=
 =?us-ascii?Q?cVjxDc/RwhNg7NSBmBwL7Dw9OtLkbWdEILosYqJKX87W5ONXkhGBZO2OP+cP?=
 =?us-ascii?Q?MNxsijFtNhXMY7FSBAxrvNrXFgm5a7s0DRcZc9uYWYvTsbsKQu1+MjYvefBI?=
 =?us-ascii?Q?nuPflVCZbmD/S8oSTn6WTtLJy4qtbR8TZ+g/TUZYbq+K/0xH2eJgYtAQbqMB?=
 =?us-ascii?Q?HAsb1tNv39bcgl2mahVk3Uuq54jWInuWCvHkigZewSc5NeCt1a0UwO7ITuwC?=
 =?us-ascii?Q?VhuPwFLaYMIeoI+sI1t2NrBAFbbwwPRDZ0/sOtX9yetg4e7Y/5BE2gk6b7Yq?=
 =?us-ascii?Q?0k0nnWE+gHbB3UVBUDkvDSMzGuvbAyRaeBqXoyms6bqxsg2LK6M0dHyWi/O0?=
 =?us-ascii?Q?SNVCBQkhDLxmCeMWGWrH8qgGcTuGg4XmcmqgdhBUTZxZdArAhu8WS+8HdehP?=
 =?us-ascii?Q?TBVeBLstZfvh5TBvtL4Ep0dpi94AN6v5Ql7YvnNR1nezDonQF4v0/2NGfbjw?=
 =?us-ascii?Q?zARcG3J2Tui3E1vNUjreXNeaNjzBTr/SXbdLfLPqpuI2JVg/UZsIZFOTe/kz?=
 =?us-ascii?Q?re0AOo8EfWJWq6rSksgdcKUPOEdqx8AMepQfZXivxhcDY2TitIecmfh3uoBg?=
 =?us-ascii?Q?8n4PHcTBrWua3IURH6HSTK/D81b5Nq68fXa8q6joq8wQOPYJiAJCONmaA0JN?=
 =?us-ascii?Q?RTem9rI//NLOCFVIAMazB9YYT5SiOgm7hYuH/t0649S6KagajtNV9VnQ766P?=
 =?us-ascii?Q?zdHNPzOYEdZ8bvQU8ynSUO+E8uXF1dOHzHfRGzlT7/CF4txdcPaVYxrUt0Lq?=
 =?us-ascii?Q?f6ooTtwDCbGFE8Yr0xzq5JrpfyMF+wEUby1eBhgEMqX87CqvhhsUEOLYrOrf?=
 =?us-ascii?Q?QvzdqmcIGW8nKpqJhlXiC8cHC3y9s3yxkn5/TDb3FDwyR19HLENg8G0/xJBO?=
 =?us-ascii?Q?M4bWJF4XtUiUvsUfUO+0H5DJ9so5r34Jm0coNReXn1usXfkckX8IDwrF41ZU?=
 =?us-ascii?Q?VF86PeifqU1evWrv1dSCUzHyPoRnYBlT8Bzq6xoDpc+oFSGLNGkD340Ml0Uy?=
 =?us-ascii?Q?pVBB/Ax2SeDAeBjIXCP8Xojxnhgj6WNlVduYyiLCIJFpWDin2T64ziiu5LpB?=
 =?us-ascii?Q?Dmw6kXUMbsJWzAhxDxGSCTX1XZ+ESYk6zCJP8O/c3K5JwalSZdqCnqwC4W01?=
 =?us-ascii?Q?Al8xyesA/Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: AxM18xrP0XGAJgCtqMWY+Bhaudvp/nZIGQleLN8qQmsOU8h3xemEF/RkC6//N57emVgfIE20c5u4mkVZj3Uodp3FAJVfp0NWii76MX/2QHkKZc66uEQlBtTiyT4We69MW5CmZdznzqKnMiM7MIp33M3crNUVhffklqbFcywZVOHK5jnFJWBElCnetE054Qz29j0bFVwBC0KqT0I7Ln+VVFcpx1xkHlYR9nbCgce4gS+//NSSlEIY4xDjkcLNm/BMFThlqyssiCcdrCSvKuyYPICP17gcCNyXqVm5lwJy9bUPNGOXiJERI882srnw/7zDOCDxB3acHLAB5/8gq/s+VQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a11a57f-3f2e-431c-668b-08df51797bf2
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:32.4711 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: gxgtWJgVTvNIzhJPRdwEPfSb+l2MFbGAxGvvpxdrJ0SPRvyO4VOg9ANXere1HeIayvXda8IGJJX3lwTQt0hdfw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9231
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Read the energy and fan PWM with xe_pmt_read_sample() instead of reading
the qword at a fixed offset and masking it. Add their definitions to the
BMG PUNIT GUIDs, at the offsets read today, and remove the fixed offsets
and masks.

No functional change.

Cc: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/regs/xe_pmt.h |  9 --------
 drivers/gpu/drm/xe/xe_hwmon.c    | 35 ++++++++++++++++----------------
 drivers/gpu/drm/xe/xe_vsec.c     | 16 +++++++++++++++
 drivers/gpu/drm/xe/xe_vsec.h     | 10 +++++++++
 4 files changed, 43 insertions(+), 27 deletions(-)

diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
index bf4c3959a91f..4e6f659150b1 100644
--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
@@ -11,15 +11,6 @@
 #define BMG_DISCOVERY_OFFSET		(SOC_BASE + BMG_PMT_BASE_OFFSET)
 
 /* PMT telemetry sample offsets, see xe_pmt_read() */
-#define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
-#define	ENERGY_PKG			REG_GENMASK64(31, 0)
-#define	ENERGY_CARD			REG_GENMASK64(63, 32)
-
-#define BMG_FAN_PWM_PMT_OFFSET		(0x58)
-#define BMG_FAN1_PWM			REG_GENMASK64(15, 0)
-#define BMG_FAN2_PWM			REG_GENMASK64(31, 16)
-#define BMG_FAN3_PWM			REG_GENMASK64(47, 32)
-
 #define PUNIT_VERSION_OFFSET		0xA0
 
 #define XE_PMT_BASE_OFFSET		0xE0000
diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index e7406337e39e..620e1c59c55b 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -806,18 +806,16 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
 		u64 pmt_val;
 
-		ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_ENERGY_STATUS_PMT_OFFSET,
-				  &pmt_val, sizeof(pmt_val));
-		if (ret != sizeof(pmt_val)) {
+		ret = xe_pmt_read_sample(hwmon->xe, channel == CHANNEL_PKG ?
+					 XE_PMT_ACCUM_PACKAGE_ENERGY :
+					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
+		if (ret) {
 			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
 			*energy = 0;
-			return ret < 0 ? ret : -EIO;
+			return ret;
 		}
 
-		if (channel == CHANNEL_PKG)
-			reg_val = REG_FIELD_GET64(ENERGY_PKG, pmt_val);
-		else
-			reg_val = REG_FIELD_GET64(ENERGY_CARD, pmt_val);
+		reg_val = pmt_val;
 	} else {
 		reg_val = xe_mmio_read32(mmio, xe_hwmon_get_reg(hwmon, REG_PKG_ENERGY_STATUS,
 								channel));
@@ -2625,6 +2623,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
  */
 static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
 {
+	enum xe_pmt_sample sample;
 	u64 pmt_val;
 	u32 pwm;
 	int ret;
@@ -2634,27 +2633,27 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
 		return -EOPNOTSUPP;
 
-	ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_FAN_PWM_PMT_OFFSET,
-			  &pmt_val, sizeof(pmt_val));
-	if (ret != sizeof(pmt_val)) {
-		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
-		return ret < 0 ? ret : -EIO;
-	}
-
 	switch (channel) {
 	case FAN_1:
-		pwm = REG_FIELD_GET64(BMG_FAN1_PWM, pmt_val);
+		sample = XE_PMT_FAN1_PWM;
 		break;
 	case FAN_2:
-		pwm = REG_FIELD_GET64(BMG_FAN2_PWM, pmt_val);
+		sample = XE_PMT_FAN2_PWM;
 		break;
 	case FAN_3:
-		pwm = REG_FIELD_GET64(BMG_FAN3_PWM, pmt_val);
+		sample = XE_PMT_FAN3_PWM;
 		break;
 	default:
 		return -EOPNOTSUPP;
 	}
 
+	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
+	if (ret) {
+		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
+		return ret;
+	}
+
+	pwm = pmt_val;
 	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel, pwm);
 
 	*val = pwm;
diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 136622c2501d..7ff64fee320d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -788,14 +788,30 @@ struct xe_pmt_sample_def {
 
 /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G2{1,3}/rev1/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
+	/* Not in this revision, which has the ADM_* samples there */
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G2{1,3}/rev2/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G2{1,3}/rev3/bmg_punit_aggregator.xml */
 static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
+	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
+	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
+	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
+	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
 };
 
 /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 82f1ccacc89f..68ceb804096f 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -11,6 +11,11 @@ struct xe_device;
 
 /**
  * enum xe_pmt_sample - PMT telemetry samples read by xe
+ * @XE_PMT_ACCUM_PACKAGE_ENERGY: package energy
+ * @XE_PMT_ACCUM_PSYS_ENERGY: card energy
+ * @XE_PMT_FAN1_PWM: PWM of fan 1
+ * @XE_PMT_FAN2_PWM: PWM of fan 2
+ * @XE_PMT_FAN3_PWM: PWM of fan 3
  * @XE_PMT_SAMPLE_COUNT: number of samples
  *
  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
@@ -18,6 +23,11 @@ struct xe_device;
  * read with xe_pmt_read_sample().
  */
 enum xe_pmt_sample {
+	XE_PMT_ACCUM_PACKAGE_ENERGY,
+	XE_PMT_ACCUM_PSYS_ENERGY,
+	XE_PMT_FAN1_PWM,
+	XE_PMT_FAN2_PWM,
+	XE_PMT_FAN3_PWM,
 	XE_PMT_SAMPLE_COUNT,
 };
 
-- 
2.56.0

