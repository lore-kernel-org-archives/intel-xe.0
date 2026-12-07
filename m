Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 740AB606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VsOqyuxm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3A67310E43D;
	Mon,  7 Dec 2026 19:25:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0968210F60D;
 Mon,  7 Dec 2026 19:24:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671495; x=1828207495;
 h=from:to:subject:date:message-id:in-reply-to:references:
 content-transfer-encoding:mime-version;
 bh=JH36ZQAYcAWASTlMwLnnZMti7iKmf2w3z21Zr28UtGc=;
 b=VsOqyuxmQq76ELPU3JitCOVbhxzRBDqlKPUZPHxY9x/s+ZaAKIs6BWDT
 /RRSiZpd3iivY6CSbx465MrOMSPW0ukQUt1eoV+2SDcOMTZ/I40wn366U
 9zDJzG2zyNT66CL1HYwbPtgyxYymuhSU/MnVCBUf1gM//ii9ND8ato3BW
 CjbkO81furhNHK6lQhcak7H+eU9DVy6Kcf1LomI4tJozubnaEK+P9bCMP
 kLcafYHDrn5WXOWYVJk0ut5qUbhXamEUae06MsfNCDao2HD/2qlzBFsab
 eYLXCVD9VtSCu/zjnWtd3LuoK379pPGeUespRdQel/MsuMdfLj29q7s7G Q==;
X-CSE-ConnectionGUID: 14TU4HDETLOry5C18eZ3lQ==
X-CSE-MsgGUID: QESuTChiRf6XmptTtvTLNg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5514132"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5514132"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:49 -0800
X-CSE-ConnectionGUID: khkZ8pSCS2O5ln7D2fX4tQ==
X-CSE-MsgGUID: 0SkrZlAfQkGdiQx3n4Dygw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14571061"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:49 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:48 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:48 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=a0fLioPTNhCofrIIgzbpcLVlRw63BjsBXRQyluYj/CeF1+W1Qsl/uzyZSaXFQMU2QKsraVCSpTnMG9FUX/l4fW6UBpAy2d/fpiCmYmWz0IdDvNC8l0AcLVGHTTWdIl6cvbFtQxu3b4aBm1Hz0Q9zS8QXNyMDp/LBf9Bln667wgn9GmUXvse+8HC2pRLYkb81f1BshsuBsNMqsAj+ASsjbQ1jq6MgUH0oI0kekWvguAdu85a4VQWRsu626A8+oIRq3rdFeCsqbiOzbi/XscLJaQxfZVQh+JfRULzm2hk+ba7zdClwYqpAQrnplZ9o1ROV0o+K0n5usyjwW9FQi5K6Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JH36ZQAYcAWASTlMwLnnZMti7iKmf2w3z21Zr28UtGc=;
 b=j605GJ42mvH53rgJabY4VOOL+hX74FxQ5NYy1JRZaElQm+sELdiBfUX7M/QaqEJxLbKCir8hiTDb37FQp2N7dP6bcOVg4TuTeG2c5J32Qh+8URYoh8OGdGOb6SF7H4e0yXpNMbLYx7q8lpHHMGcEg298e6ITh3Zzcn+FvZMzUq9koyZ8jATZyX2TmlnJ1LNNcTKb5k6g7lKiZh4pGuKM+jZrmgXCcuLnxAVnde1QwPWh1FtCvpZdLjdpwIPcPeuDQO0wybgGq+RRQodrtK+h057M/XpPmvk2lem5g4Ap2F5lZc92TfibpNBGUx8TJFdjob2lkhv4VrlBkwEBCI8C1A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:39 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:38 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: [PATCH v2 03/13] drm/i915/nvl+: Add support for remapping logical HPD
 pins to HW pins
Date: Mon,  7 Dec 2026 21:24:05 +0200
Message-ID: <20261207192418.1584765-4-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: GV3PEPF0001DBC7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6b3) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 5404bad9-eb74-41c7-6cdd-08df5497bb2f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021130227099003|261021135927099003|261022115727099003|261021133027099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026130827099003|261026140227099003|261022075727099003|261026135527099003|261022113327099003|261021123027099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: ozr0MoTadt5IJtGlzTox4GBlkxs/YQJuouphXX7M56WIB31xFm7m3YMB24aH9vTjAoQfAio8uqFUiWDwYvuczNRHFUv6DWRhT4r5fvo+itCOIJXDUkgx7l26TrcPlHPHa2k5ppF8r6oCpi2ypoBLbUaYVQBvXTKnqQh93spHvixT80pdAzR14USP5KCAkNUvOYf2f49iETtOkbzWbKwDjDN29igFoIu0mdaWaXCnK6vpd6yf0opwzIwoQX2I23MqEOT9PbSnbZLIJyniu0S3X8dpa3v/yr0oJFNwLd3J4d99mBXY/YgJXn3WxYgD8B2OqB1cWT6ufqeAI4xk9XocEDZtNzDAt9dTj3rQhquBZYzveT16ENEK2cBBynuOzhMHNx4+ut+HdY4QHITexh7Owr1dSEex9EbJLNKO+DZGS9PJbAW9qkKBjtYJJ2g2GjT4Jt/FuZEf9/yPLKYp/BFbQ7LxzLseaJ+7aFK/hi5lVUXw8zTsX+d0XuNIr7yMuziWYKGzg1LpvhUEkyvEfXrs9ZvdpiaodySW4g6TkJEjqX/oSvMkxUX41M8fEznR5GUe1vWEcp11wQNz3zVQCJSMaYWVWxDq6siknW+xCRopyRV8SvTR5U2H7QG8s4MlEn0frfkFgY5Ay3e6eNSNkZseNSQchNGUrMFShej4NuSQ1MM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021130227099003)(261021135927099003)(261022115727099003)(261021133027099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026130827099003)(261026140227099003)(261022075727099003)(261026135527099003)(261022113327099003)(261021123027099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?MEz4qOF6zvv/d83k1C45vJnakkNK3InPQFDj24gHCUIh2VU+q1av89MDCfMp?=
 =?us-ascii?Q?ZSEMjzG865OfBrNW9BEkAx7XAbDRnTS1XBAKUD2wJQsU/0jTTTDdNc6yjXWg?=
 =?us-ascii?Q?dcbx2c+x2+/CDI0PdxXuntADIW5ep5WZfpRK8O78t8NNaSweiN6xI6236SeW?=
 =?us-ascii?Q?FrFTV+S5iKLXlBQKvpUyykADqQE2ehlH1zQQ0Ky7ptnaqEQyFhtARGgBe6xp?=
 =?us-ascii?Q?EBaB9E44ohHuUaCtHmQaH3FumPydh3/9SaVfrFn5n6FMsUgxGyhMAv87pReG?=
 =?us-ascii?Q?d7W40A8tptwMzfT54VG8tqScGqS+kbj6Umm1YRWDBC2Wk8EijTwp9XmG3cJe?=
 =?us-ascii?Q?L9T9S4wMrQ2Huf82uCftCMrseERZMpT8/Bl8TATauQHZJyXZa8HcHqf3/TB2?=
 =?us-ascii?Q?OlNGD6ImYjEeYEyShcXohma/AAZM9O/fJe6aayCMPSLW/RtNc9crzjEssAxs?=
 =?us-ascii?Q?koROAyRPqcqzaeETGurF53pf7IUJ8DYrE/qWQ1CJIQwYx8ic4a6EP8jP+yzV?=
 =?us-ascii?Q?3j6Doma05Q6f/rhcGzfvk3OlANa7gKZk2A+AUtj+SyWLxJiu6uH3Xyx6YuPX?=
 =?us-ascii?Q?BQwoUeNTM8Ybpmsv3ioJwHR/Gti0i66Q84e36TTfa8jGjy7DwXmm2L1TwpDT?=
 =?us-ascii?Q?9fSqFzlc45xBfj3kTXFBacwGKux+DW3c4VsDy886z+96f/J2fAsICibSpJyb?=
 =?us-ascii?Q?96Hee74kcWv2Wwg+nGDekvhyvsp3Vm3pGq4GdsUljYBeOh1OaCdgq5SWKrC2?=
 =?us-ascii?Q?xwxc90zw2esPBYQkyt+qdcoW8WcoyBv8W2OJUSFr6/LBAKdSBJfqdhjzQnMb?=
 =?us-ascii?Q?a8nvNmZzS5fEZFcqEpfFjW8KlF23SD0Me+IRyOeIJF4SPrjenb4mPi0nhTmQ?=
 =?us-ascii?Q?sUPP1NjpO3S9wZr5j9VRPZKrGbeKmEmmDwR366vH0t1EukC25HeCEju9oQta?=
 =?us-ascii?Q?Ih8k0sP7Xsg/08t20EbajJL6U0oheHQM+B91qHyrrxQqV4ThEMfQ45DTnjWU?=
 =?us-ascii?Q?ISGk/A6WKr+XqgCWK731SD+grvRhA3H0kEJgcduFRjkJxoFJk8hYgYmSSDbO?=
 =?us-ascii?Q?Q0gAoCCi9HmT76OwVZ6v0wpQbusg4EXUsZ6Q+j2iIHRiY8ll81UD+j4Z+8/O?=
 =?us-ascii?Q?mzgt3QlzqkdKHoD9ZVxA8Ba6bwqGjzQWm99b9P50fOPXjRucoJA3yTamZLwS?=
 =?us-ascii?Q?Xd/3E5Ah+oQj3+A8Vxtf1xv8m6gOE4hx0yBZuwqCcxzmm62fxH98B7skdA4J?=
 =?us-ascii?Q?W5vW3h1MeOUbX8y/99wD+xBvNpVdRS4JBbZecjJJO/M0y5f34cr4gUwlwq8m?=
 =?us-ascii?Q?zJbJZNSOr7HRbCdZKNOr/lYDddejH8m2PH10qnauobCWc2vLBu8fA/vOzIbw?=
 =?us-ascii?Q?zxvmhC5fbK2yq3qCV1q0LRPlQePMUmXSUYZx4Vn4RkstOn8tZFR/unkO4vlq?=
 =?us-ascii?Q?fTjPN00F6/9p8r5ObSEdlziCYi5dnzG7/6wuqJtu+pz2dQvmFaOG9GbG5ay2?=
 =?us-ascii?Q?XwzDODiAk/XgDW6gXbg+Tyrx4BAMwA76i4VFNSdoE3rYov7hyai6Z3dP5H8S?=
 =?us-ascii?Q?uSOtVzkUv1LZ1VgqhjtbbHWuPD8dXmD4gDZeHXkDFOgEBBJv4yJWCyQ7QNyL?=
 =?us-ascii?Q?VZcIumg3hMUzfX6YoyCAceoYPpqeLQy7WFC7yj1EiHk/DVjECSytfa8rNKHk?=
 =?us-ascii?Q?n14G0GcSTcJT1m1feZeQ4o3veP2HZYm1/dCBrRboyQGrlhAeNZxWhw3xYBJp?=
 =?us-ascii?Q?/1Df+nCUtg=3D=3D?=
X-Exchange-RoutingPolicyChecked: QxODvtfCjl8/+ni8UA9+8v8v1tyMPIWTfkeznxoucUQU870GXXZS2C3zA5OS+4wp66LWgir5DOc/rFdOt0Q1FKlrY25OpKzrO2Xwh/OtzWY0Cs4f4XzPlV3fQnfOnsN7/a2oxqnnPln3+z4PvPivWst3u2HBI24HOF35T0zOdi1QTEInttDUfghD2uWWDSHqqUiNV5qDbOclPaMcN+c7Mto2lyicBvL+1xZ2yx0fIEpX8ItEFwkhqgGbJUAoEuIkoqJZUKMdF6Vp/zLGHRHApzwltKPaY+LfK587TWngYsldMBKQenXL5Hlbjg8Lh1z++0d+gzSMBqmCYLQda0gb1A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5404bad9-eb74-41c7-6cdd-08df5497bb2f
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:37.2063 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JqTrEFyNQCVKRwjoHK+OewXa5xkuFn3NDA6Gs2mZyg4Vnas8A5Fq8iws8s2bUVF9xuoR1c6X1+OhRgnpyQucZg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add support for remapping an encoder's logical HPD pin to north and PCH
HW pins. This prepares for moving a legacy port's handling to another
encoder, changing a TC encoder's legacy/alt mode role and its
legacy/DP-alt/TBT-alt HPD sources.

Only the legacy PCH mapping needs to select a different HW pin. North
pins retain their identity mapping or have their source disabled.

Limit support to NVL+ for now, leaving a unified approach for later.

v2:
- Reuse is_xelpdp_pica_hpd_pin() to check the logical and PCH HPD pins.

Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 .../gpu/drm/i915/display/intel_display_core.h |   5 +
 .../gpu/drm/i915/display/intel_hotplug_irq.c  | 117 ++++++++++++++++--
 .../gpu/drm/i915/display/intel_hotplug_irq.h  |   4 +
 3 files changed, 116 insertions(+), 10 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_core.h b/drivers/gpu/drm/i915/display/intel_display_core.h
index 99fda50b0d1f3..f654349b18c37 100644
--- a/drivers/gpu/drm/i915/display/intel_display_core.h
+++ b/drivers/gpu/drm/i915/display/intel_display_core.h
@@ -167,6 +167,11 @@ struct intel_hotplug {
 	struct delayed_work hotplug_work;
 
 	const u32 *hpd, *pch_hpd;
+	/* Mutable hardware sources for stable logical pins on NVL+. */
+	u32 hpd_map[HPD_NUM_PINS];
+	u32 pch_hpd_map[HPD_NUM_PINS];
+	/* Logical to physical PCH pin; HPD_NONE means no south source. */
+	enum hpd_pin pch_pin_map[HPD_NUM_PINS];
 
 	struct {
 		unsigned long last_jiffies;
diff --git a/drivers/gpu/drm/i915/display/intel_hotplug_irq.c b/drivers/gpu/drm/i915/display/intel_hotplug_irq.c
index 81aaf38f1b130..9f24d1cdb687b 100644
--- a/drivers/gpu/drm/i915/display/intel_hotplug_irq.c
+++ b/drivers/gpu/drm/i915/display/intel_hotplug_irq.c
@@ -136,6 +136,14 @@ static const u32 hpd_mtp[HPD_NUM_PINS] = {
 static void intel_hpd_init_pins(struct intel_display *display)
 {
 	struct intel_hotplug *hpd = &display->hotplug;
+	enum hpd_pin pin;
+
+	/*
+	 * NOTE: the pin map is only used by MTL+, but for simplicity init it
+	 * for all platforms.
+	 */
+	for (pin = HPD_NONE; pin < HPD_NUM_PINS; pin++)
+		hpd->pch_pin_map[pin] = pin;
 
 	if (HAS_GMCH(display)) {
 		if (display->platform.g4x || display->platform.valleyview ||
@@ -146,7 +154,14 @@ static void intel_hpd_init_pins(struct intel_display *display)
 		return;
 	}
 
-	if (DISPLAY_VER(display) >= 14)
+	if (DISPLAY_VER(display) >= 35) {
+		/*
+		 * The (north) HPD map is only used by NVL+.
+		 * TODO: Make the mapping logic platform independent.
+		 */
+		memcpy(hpd->hpd_map, hpd_xelpdp, sizeof(hpd->hpd_map));
+		hpd->hpd = hpd->hpd_map;
+	} else if (DISPLAY_VER(display) >= 14)
 		hpd->hpd = hpd_xelpdp;
 	else if (DISPLAY_VER(display) >= 11)
 		hpd->hpd = hpd_gen11;
@@ -165,7 +180,14 @@ static void intel_hpd_init_pins(struct intel_display *display)
 	    (!HAS_PCH_SPLIT(display) || HAS_PCH_NOP(display)))
 		return;
 
-	if (INTEL_PCH_TYPE(display) >= PCH_MTL)
+	if (DISPLAY_VER(display) >= 35) {
+		/*
+		 * The PCH HPD map is only used by NVL+.
+		 * TODO: Make the mapping logic platform independent.
+		 */
+		memcpy(hpd->pch_hpd_map, hpd_mtp, sizeof(hpd->pch_hpd_map));
+		hpd->pch_hpd = hpd->pch_hpd_map;
+	} else if (INTEL_PCH_TYPE(display) >= PCH_MTL)
 		hpd->pch_hpd = hpd_mtp;
 	else if (INTEL_PCH_TYPE(display) >= PCH_DG1)
 		hpd->pch_hpd = hpd_sde_dg1;
@@ -181,6 +203,40 @@ static void intel_hpd_init_pins(struct intel_display *display)
 		MISSING_CASE(INTEL_PCH_TYPE(display));
 }
 
+static bool is_xelpdp_pica_hpd_pin(enum hpd_pin hpd_pin);
+
+/*
+ * Remap an encoder's logical TC HPD pin to separate north and PCH HW HPD
+ * pins. The north mapping must be an identity mapping or disable the
+ * source. The PCH mapping may select any TC HW pin or disable the source.
+ * Either source is disabled by mapping it to HPD_NONE.
+ *
+ * TODO: Make the remapping generic and independent of the platform.
+ */
+void intel_hpd_set_pin_sources(struct intel_display *display, enum
+			       hpd_pin logical_pin, enum hpd_pin hw_pin,
+			       enum hpd_pin pch_hw_pin)
+{
+	struct intel_hotplug *hpd = &display->hotplug;
+
+	if (drm_WARN_ON(display->drm, DISPLAY_VER(display) < 35))
+		return;
+
+	if (drm_WARN_ON(display->drm, !is_xelpdp_pica_hpd_pin(logical_pin)))
+		return;
+
+	if (drm_WARN_ON(display->drm, hw_pin != HPD_NONE && logical_pin != hw_pin))
+		return;
+
+	if (drm_WARN_ON(display->drm, pch_hw_pin != HPD_NONE &&
+				      !is_xelpdp_pica_hpd_pin(pch_hw_pin)))
+		return;
+
+	hpd->hpd_map[logical_pin] = hpd_xelpdp[hw_pin];
+	hpd->pch_pin_map[logical_pin] = pch_hw_pin;
+	hpd->pch_hpd_map[logical_pin] = hpd_mtp[pch_hw_pin];
+}
+
 /* For display hotplug interrupt */
 void i915_hotplug_interrupt_update_locked(struct intel_display *display,
 					  u32 mask, u32 bits)
@@ -552,6 +608,28 @@ void xelpdp_pica_irq_handler(struct intel_display *display, u32 iir)
 			"Unexpected DE HPD/AUX interrupt 0x%08x\n", iir);
 }
 
+static void xe3plpd_tc_hpd_pins(struct intel_display *display,
+			      u32 *pin_mask, u32 *long_mask,
+			      u32 trigger, u32 hotplug_reg)
+{
+	enum hpd_pin pin;
+
+	for (pin = HPD_PORT_TC1; pin <= HPD_PORT_TC4; pin++) {
+		enum hpd_pin hw_pin = display->hotplug.pch_pin_map[pin];
+
+		if (!(display->hotplug.pch_hpd[pin] & trigger))
+			continue;
+
+		*pin_mask |= BIT(pin);
+		if (icp_tc_port_hotplug_long_detect(hw_pin, hotplug_reg))
+			*long_mask |= BIT(pin);
+	}
+
+	drm_dbg_kms(display->drm,
+		    "hotplug event received, stat 0x%08x, dig 0x%08x, pins 0x%08x, long 0x%08x\n",
+		    trigger, hotplug_reg, *pin_mask, *long_mask);
+}
+
 void icp_irq_handler(struct intel_display *display, u32 pch_iir)
 {
 	u32 ddi_hotplug_trigger = pch_iir & SDE_DDI_HOTPLUG_MASK_ICP;
@@ -577,10 +655,14 @@ void icp_irq_handler(struct intel_display *display, u32 pch_iir)
 
 		dig_hotplug_reg = intel_de_rmw_fw(display, SHOTPLUG_CTL_TC, 0, 0);
 
-		intel_get_hpd_pins(display, &pin_mask, &long_mask,
-				   tc_hotplug_trigger, dig_hotplug_reg,
-				   display->hotplug.pch_hpd,
-				   icp_tc_port_hotplug_long_detect);
+		if (DISPLAY_VER(display) >= 35)
+			xe3plpd_tc_hpd_pins(display, &pin_mask, &long_mask,
+					   tc_hotplug_trigger, dig_hotplug_reg);
+		else
+			intel_get_hpd_pins(display, &pin_mask, &long_mask,
+					   tc_hotplug_trigger, dig_hotplug_reg,
+					   display->hotplug.pch_hpd,
+					   icp_tc_port_hotplug_long_detect);
 	}
 
 	if (pin_mask)
@@ -994,7 +1076,10 @@ static u32 mtp_tc_hotplug_mask(enum hpd_pin hpd_pin)
 
 static u32 mtp_tc_hotplug_enables(struct intel_encoder *encoder)
 {
-	return mtp_tc_hotplug_mask(encoder->hpd_pin);
+	struct intel_display *display = to_intel_display(encoder);
+	enum hpd_pin hw_pin = display->hotplug.pch_pin_map[encoder->hpd_pin];
+
+	return mtp_tc_hotplug_mask(hw_pin);
 }
 
 static void mtp_ddi_hpd_detection_setup(struct intel_display *display)
@@ -1096,6 +1181,12 @@ static void _xelpdp_pica_hpd_detection_setup(struct intel_display *display,
 	u32 mask = XELPDP_TBT_HOTPLUG_ENABLE |
 		XELPDP_DP_ALT_HOTPLUG_ENABLE;
 
+	/*
+	 * North HPD mappings are either identity mappings or disabled, so the
+	 * logical pin passed here can also be used as the HW pin.
+	 *
+	 * TODO: Unify north and PCH HPD mapping handling.
+	 */
 	if (!is_xelpdp_pica_hpd_pin(hpd_pin))
 		return;
 
@@ -1119,7 +1210,8 @@ static void xelpdp_pica_hpd_detection_setup(struct intel_display *display)
 	BUILD_BUG_ON(BITS_PER_TYPE(available_pins) < HPD_NUM_PINS);
 
 	for_each_intel_encoder(display->drm, encoder)
-		available_pins |= BIT(encoder->hpd_pin);
+		if (display->hotplug.hpd[encoder->hpd_pin])
+			available_pins |= BIT(encoder->hpd_pin);
 
 	for_each_hpd_pin(pin)
 		_xelpdp_pica_hpd_detection_setup(display, pin, available_pins & BIT(pin));
@@ -1127,8 +1219,13 @@ static void xelpdp_pica_hpd_detection_setup(struct intel_display *display)
 
 static void xelpdp_hpd_enable_detection(struct intel_encoder *encoder)
 {
-	xelpdp_pica_hpd_enable_detection(encoder);
-	mtp_hpd_enable_detection(encoder);
+	struct intel_display *display = to_intel_display(encoder);
+
+	if (display->hotplug.hpd[encoder->hpd_pin])
+		xelpdp_pica_hpd_enable_detection(encoder);
+
+	if (display->hotplug.pch_hpd[encoder->hpd_pin])
+		mtp_hpd_enable_detection(encoder);
 }
 
 static void xelpdp_hpd_irq_setup(struct intel_display *display)
diff --git a/drivers/gpu/drm/i915/display/intel_hotplug_irq.h b/drivers/gpu/drm/i915/display/intel_hotplug_irq.h
index 9063bb02a2e9a..9bfa446202b69 100644
--- a/drivers/gpu/drm/i915/display/intel_hotplug_irq.h
+++ b/drivers/gpu/drm/i915/display/intel_hotplug_irq.h
@@ -8,6 +8,7 @@
 
 #include <linux/types.h>
 
+enum hpd_pin;
 struct intel_display;
 struct intel_encoder;
 
@@ -27,6 +28,9 @@ void i915_hotplug_interrupt_update_locked(struct intel_display *display,
 void i915_hotplug_interrupt_update(struct intel_display *display,
 				   u32 mask, u32 bits);
 
+void intel_hpd_set_pin_sources(struct intel_display *display, enum hpd_pin logical_pin,
+			       enum hpd_pin hw_pin, enum hpd_pin pch_hw_pin);
+
 void intel_hpd_enable_detection(struct intel_encoder *encoder);
 void intel_hpd_irq_setup(struct intel_display *display);
 
-- 
2.49.1

