Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90BA2606A329
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 22:39:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BNc9rnqL
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 53B3C10E318;
	Thu, 10 Dec 2026 22:39:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6C1B7112FA1
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 22:38:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796942333; x=1828478333;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=BNc9rnqLRafgFjyivAATBRtvcTmB0bU9/Z7LkjaB8Pvzarlg5O41+v++
 krMl+iEJ9kVHh7IsjdfHENVKucmJx9D7fMt7QWUey4aaLN9s7cw3bmSAY
 OnSAWbOXPUrL04Yt322YXcNl2yyeBrR61MCk5bWzULC7WIJTPqT7HwQIc
 rgBgqURfmtxhz0V6I7UPFIiZkkk14IRrQyiVgs1rAzNM2mtisljjLegys
 xJxDOpqY4EPe0osfxK+FkyXalNYzW5FUtefEuWJr01QUZcEN3az0dvTTv
 iK/B9w3EkhZjQOXjjTc3mlQHEc3JYs37vuPohmArrWK6lZ6f+BHeJgyC+ Q==;
X-CSE-ConnectionGUID: 4PPE5h1FRdCrwBxhy1Os9w==
X-CSE-MsgGUID: 2WCCijb+RySd/F+mIztXgw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5873647"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5873647"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:50 -0800
X-CSE-ConnectionGUID: GvmB1RBzQtq1G+7nQVahUw==
X-CSE-MsgGUID: MBKtpgVHQAe/lhT0DEIM3Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15615926"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 14:38:51 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 14:38:50 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 14:38:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SWwf2jX3zwZrbvaeV6z5dv6DO1PIHdBbMopJemLGYrY9sGG3FzkabBTs6JoSSj7dhe9iowPHt7AQEN9nif4EevR45/yuULtnjOZWWGlx26uanEE2NVswnaDH0HqGsQf1yeVsscmMyDAPK7sdNuUA4ddH5VUq7FoYzAml+y8/XHur7f6u0f2pQ4X20CjXniZOr3Sz+pxYEz3lycKn/Lft5tW0YoaSLyXaD9eQ9nJbZ6+JKC0sKwfsWc5NXCa8yq322kvSZdAynpoKJj5SQPSzeSQrrmndngx+LJhmWiddc7E81TCt6P5g/hBG+tlIO582XXdXjr5nQjJRzRmXkdezQA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=LTmGwmOjbtJqzn8wjPtH4pryCB0J/3mUKlJ2hTbtspxQzOLa98RgyGkpZ+p/sj6BTgQQxRZWN5IzTDWbh3LxM60qQm3kCBtR8Bv8koWWz8uWyAMai9Zp6eAJ7GSaACibMDW9UMYPtECIGV4n7GEyZmNILLoAZJsLzai3Oe61+Rqh989PdiBk+Hir/xXHIeP4Ex1e2pMeEUtADkyhlO9IHzM/ODnlUGYwSVABx1EGoB/rzUp5oxdmEWPu0Q2pIus6Gp6rCW3wXIj8h25VjE4MINxmI+zmc3wcvOs2X5MPjNIEtaxMH1jVhlxgemnaVbCJE0+iH/q/Dgm4pNXTIofXvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ2PR11MB7518.namprd11.prod.outlook.com (2603:10b6:a03:4c5::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 22:38:47 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 22:38:47 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v3 01/13] drm/xe/vsec: Move the PMT record IDs of each
 platform to xe_vsec.h
Date: Thu, 10 Dec 2026 17:37:35 -0500
Message-ID: <20261210223733.1780862-16-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0331.namprd03.prod.outlook.com
 (2603:10b6:a03:39c::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SJ2PR11MB7518:EE_
X-MS-Office365-Filtering-Correlation-Id: 7edc6a58-b85d-4bb3-bca6-08df570e5ab4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 5Aod9uwXKZt24hvrFDU/uJ/rgiM3b30ggDtpZ69BWfGTXy/OVoGRy1WQmR4kdBCgqeE3LxJR7KLshvIqTAONlIgjG1Bt6cwMymuhd3fFgHn6KOYQ/xcAdFwsTV2Fv20gLhmEcbnB8qcXCfR+IlJDdMADKlggnE6XeMRMUXbb2KSUdmr9oxmB5LVriLJAmzrrSVoNH/cxy30xK0cnm60fZpIhaKwvbjTD0rV9gzJ+8TTIt/IeUmNnCbWGP6AhLNfSFg7nFoIt3xQdgXI55SeLZmUMdD1DM9srHwoA+7BWaUnhhh9Lvn1u32XL870IG8zxEaZgVmRQRT3XvpbHMQRFnodUng+lLf2jbubqEZO/43Q4oiBG+EPkiOTiAizK0m3P7lyFVEQkO4gIxnzmEEkZxjaLzalF7wI9V9pZDf05i7vOO13mspLE0H02Fnheiqx7IdWcMghTIv9pNzjPIIzq2R3s96nU7cC4onDhjGVORTfGWfEKNTreep/4MN+K1TNltCsDxB7jXA7asZtjPDtUNIEAS37e7Hhz5y/4Pzd8C2UOgr+s1Ep2AVUiMmya0X/gMkkjSK6Jvx8tZzbzCEGKwL/mgtJ5BHGNSBNjvFDTsBhALAvuvdCwp5lJs4uC2cJLhbM6bbhVbyu5DNOTGaNpHofPe+zyA/B4RuyTr13wUrs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?EbE0VbsdZc/2oJUmPm5VvlUCDYJG+Gd51RniQhXvaMBHhvFowkGcWyKhs2Ln?=
 =?us-ascii?Q?4YqRUvTP1kzG2IkKtIzkt/nEQ7qMrVqBWbJjsr+WG9nyuKPEKvysNUjBvK1u?=
 =?us-ascii?Q?VfbyghjiKOI1z/4Y8wQWAJax1hZ5kC05SbBD6v40F0OT1qOf+aISNsYlbNHX?=
 =?us-ascii?Q?GbYXd4XW1vu0zaLGocyPRLwUuI6hpzuxWlaRuhiAiRfMivO4rxgLCqNdjsO9?=
 =?us-ascii?Q?mxNOFkVLhwIMa+O+mq76eENJcVms5o1N15TwpGlzgzq+MxR7flq6r89w8Xwo?=
 =?us-ascii?Q?lGf0RHH0AbGhHInSPCMWerZEXmmbkQBaKha4dQ8HfVGfsQfcRwmdMbf5EKfw?=
 =?us-ascii?Q?/Fp0E6ufLtbWtDbiun5sJAekjSlVqy4HoJjGPQO5Lpl5ulxPzsr0yz3GRGw3?=
 =?us-ascii?Q?jqvXuyh9DzNMePPqGvVAbQx3FuDR+qEcK7Xr2PqRQ1ZOOSv7KFJnMu7nq64p?=
 =?us-ascii?Q?HMcVft79yzAcV1kyWzIH1xh7ciSZDsUxCOTyPdG8IY25v0cJveKLrhUT4HbJ?=
 =?us-ascii?Q?5mIblKz0gMI0zlcgJLyhnqy0wmxI2ta4HM9jnP7mktiXYGoYKBRMTw0qQrQT?=
 =?us-ascii?Q?pOgoUXRUf4lBbJIBNFoPO2BoAhz1jSo1sBsvidLLxGi1f8HAWU3RuVetzuH5?=
 =?us-ascii?Q?CuzHN4FfwG1r3aM+OEqY3PuOre5IqjLnJ6SHJD4X8Vn/QTWGK36gngk5ddrS?=
 =?us-ascii?Q?U8Odd0YAb4APeF6Vdr8XPKJurO9dgmUnIR9CRc8KY4keGnHkXMRUfyBOso8I?=
 =?us-ascii?Q?3VqEBZLH9h+DNX6mTrtsvWratxV0HUErWfTkz9eRd0K88TPcHXq0JaWMKvLe?=
 =?us-ascii?Q?/3D3pqYl4jPcdtraHj516harQiZme0t79qzRCHOyj5J9E7RAO3LFcsjaBa7j?=
 =?us-ascii?Q?wWdkzmI39GTqBpBOWS6F7ne7DjfH00gWPa6tXHFV/sD78PqjKIRlM3fV0jxz?=
 =?us-ascii?Q?WJAGl+Yd7NdYG2qcrl02BMWA7zMYlqVdqW1SMM3mnUHU5KQpOXeCRB9ipUFq?=
 =?us-ascii?Q?cms1L4iu9h9ZWVJrpnUaXifVDyqZI/AHLCnKFiM0DN4pyHDDAbognHZIGqVe?=
 =?us-ascii?Q?jPHjruJUTDpMpuBZWNe4ODOQAM4wW7bnQwuk9fK9oSAYTtMU5BAVcx5eKmHY?=
 =?us-ascii?Q?Gl4tCUPDQ4PbxLtirAEDsMKDHYDTok1UfL0b7zYiq0bvXkTEcAOmJZx7jvLM?=
 =?us-ascii?Q?1x40I2HFX6WJEAO59MeTPGBfx9QeWAV89ubaK03BefCMfQ+FhmB8pXCCe0va?=
 =?us-ascii?Q?h46wKcZSlXn3yfTm+4mFHzJbKUEHMw/rSRk1pIk2e4TlxBXF48g09KeTIaVr?=
 =?us-ascii?Q?KS5dUUs/LBdNaqpI8LhCr58pfIDJOsfNumo2XfKD48zYiiW6SIwoAH0+21PA?=
 =?us-ascii?Q?CBxvv2t2r8Gy42uioOvgmkRX3MjPowRhAAU+o0sfkwrips5oxETFnV3DKt8h?=
 =?us-ascii?Q?nmXWDWdqN1f8/CwLI80OjYlE5myXWW4kVqnXulD0QEPNx/wOey3KvVWU6oi6?=
 =?us-ascii?Q?E8yvqHiHlS0KqxFC9sBgG0D7A1tL2ckf33YLzS68yLKgAc2JcxDeZRvGf2Zz?=
 =?us-ascii?Q?Ipr300NDYpW/49TeIQonlzPHr78CceBotl8qfVsRgdJSNY9Sm1MvYXxdW9uo?=
 =?us-ascii?Q?KwIelt4LvENgR6zh57QcRCnulJtw0q7dnBO0cAXBLa24WvnqOzWhJt4KYh3U?=
 =?us-ascii?Q?AGR3VEPz8IdT/9AoGqRRBvOkNiwNRqgPwpAI8KSBJN6IDkBvxv5mv2SHogrj?=
 =?us-ascii?Q?8wXI2Yd4uw=3D=3D?=
X-Exchange-RoutingPolicyChecked: isTMCq09bvv2OxvYjhQ0CfoA5XyI8JjU0R93WnmeiDzai2RTaJO0ExMJuPirQe+GENeit0xZNIixY+K0bmnOjL319QpkrZqc9kdCeUC/d8jEBgtA4dYYv5f6ZYh9mLuDkv8IcNL+RZQPPuB3BMONd8zH6U6ffmkcpCSlBCwKwucn4XaMvj1vd4bRbqeHgATMISeHetcgvBWAG0eZSUHrQ9wn2la3/htxSAZzV+S70l/zDH08+vyx4dGQWVoxiDSAVwtUAm0IUIBvyzzgXVaaK8t3nzw69quo04mLU4RxERDbPTcCG3hvzD+kgS/NuLPDlr0PlpePhsB1ok/58Kh+Rg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7edc6a58-b85d-4bb3-bca6-08df570e5ab4
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 22:38:47.5132 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: AwF0lefohCpzRWRGKtUtGTdlepcczNZPe1a/8idcHtZFEi6Wv6F4ruAbgzMRJsmitgm9KfmVfCmttHfmMAoWxQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB7518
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

Callers of the PMT telemetry need to name the PMT record of the region
they read, but the record IDs are internal to xe_vsec, and the same for
all platforms, while BMG and CRI have different records.

Replace them with the records of each platform in xe_vsec.h, as
enum xe_pmt_bmg_record and enum xe_pmt_cri_record: BMG has two OOBMSM
records, while CRI has one OOBMSM record and a GFSP region, which has the
Record-ID of the OOBMSM in its GUID, with instance 1.

No functional change.

v2 (Rodrigo+LLM):
 - Split the record IDs per platform, with the CRI GFSP region (Mike).

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 25 ++++++++++---------------
 drivers/gpu/drm/xe/xe_vsec.h | 30 ++++++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 33a5237cf5b4..aa408434c3f2 100644
--- a/drivers/gpu/drm/xe/xe_vsec.c
+++ b/drivers/gpu/drm/xe/xe_vsec.c
@@ -185,12 +185,6 @@ static struct intel_vsec_platform_info xe_vsec_info[] = {
 #define CRI_OOBMSM_GFSP_TELEMETRY_OFFSET	0x1600
 #define CRI_PUNIT_CRASHLOG_OFFSET		0x0E60
 
-enum record_id {
-	PUNIT,
-	OOBMSM_0,
-	OOBMSM_1,
-};
-
 enum capability {
 	CRASHLOG,
 	TELEMETRY,
@@ -213,12 +207,13 @@ static int bmg_guid_decode(u32 guid, int *index, u32 *offset)
 	*offset = 0;
 
 	if (cap_type == CRASHLOG) {
-		*index = record_id == PUNIT ? BMG_IDX_CRASHLOG_PUNIT : BMG_IDX_CRASHLOG_OOBMSM;
+		*index = record_id == XE_PMT_BMG_PUNIT ? BMG_IDX_CRASHLOG_PUNIT :
+							 BMG_IDX_CRASHLOG_OOBMSM;
 		return 0;
 	}
 
 	switch (record_id) {
-	case PUNIT:
+	case XE_PMT_BMG_PUNIT:
 		*index = BMG_IDX_TELEM_PUNIT;
 		if (cap_type == TELEMETRY)
 			*offset = BMG_PUNIT_TELEMETRY_OFFSET;
@@ -226,13 +221,13 @@ static int bmg_guid_decode(u32 guid, int *index, u32 *offset)
 			*offset = BMG_PUNIT_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_0:
+	case XE_PMT_BMG_OOBMSM_0:
 		*index = BMG_IDX_TELEM_OOBMSM;
 		if (cap_type == WATCHER)
 			*offset = BMG_OOBMSM_0_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_1:
+	case XE_PMT_BMG_OOBMSM_1:
 		*index = BMG_IDX_TELEM_OOBMSM;
 		if (cap_type == TELEMETRY)
 			*offset = BMG_OOBMSM_1_TELEMETRY_OFFSET;
@@ -253,7 +248,7 @@ static int cri_guid_decode(u32 guid, int *index, u32 *offset)
 	*offset = 0;
 
 	if (cap_type == CRASHLOG) {
-		if (record_id == PUNIT) {
+		if (record_id == XE_PMT_CRI_PUNIT) {
 			*index = CRI_IDX_CRASHLOG_PUNIT;
 			*offset = CRI_PUNIT_CRASHLOG_OFFSET;
 		} else {
@@ -263,13 +258,13 @@ static int cri_guid_decode(u32 guid, int *index, u32 *offset)
 	}
 
 	switch (record_id) {
-	case PUNIT:
+	case XE_PMT_CRI_PUNIT:
 		*index = CRI_IDX_TELEM_PUNIT;
 		if (cap_type == WATCHER)
 			*offset = CRI_PUNIT_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_0:
+	case XE_PMT_CRI_OOBMSM:
 		*index = CRI_IDX_TELEM_OOBMSM;
 		switch (instance) {
 		case 0:
@@ -553,7 +548,7 @@ static int xe_pmt_read_reg(struct device *dev, u32 guid, u32 *reg, u32 offset)
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
-	inst = FIELD_GET(GUID_RECORD_ID, guid) == PUNIT ?
+	inst = FIELD_GET(GUID_RECORD_ID, guid) == XE_PMT_CRI_PUNIT ?
 		CRI_CRASHLOG_PUNIT_DISC_OFFSET : CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
 	disc_addr += inst + offset;
 
@@ -592,7 +587,7 @@ static int xe_pmt_write_reg(struct device *dev, u32 guid, u32 reg, u32 offset)
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
-	inst = FIELD_GET(GUID_RECORD_ID, guid) == PUNIT ?
+	inst = FIELD_GET(GUID_RECORD_ID, guid) == XE_PMT_CRI_PUNIT ?
 		CRI_CRASHLOG_PUNIT_DISC_OFFSET : CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
 	disc_addr += inst + offset;
 
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 88e6f6a9e4dd..e744eb37a02d 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -9,6 +9,36 @@
 struct device;
 struct xe_device;
 
+/**
+ * enum xe_pmt_bmg_record - PMT records of BMG
+ * @XE_PMT_BMG_PUNIT: PUNIT
+ * @XE_PMT_BMG_OOBMSM_0: first OOBMSM
+ * @XE_PMT_BMG_OOBMSM_1: second OOBMSM
+ *
+ * The values match the Record-ID field of the PMT GUID.
+ */
+enum xe_pmt_bmg_record {
+	XE_PMT_BMG_PUNIT,
+	XE_PMT_BMG_OOBMSM_0,
+	XE_PMT_BMG_OOBMSM_1,
+};
+
+/**
+ * enum xe_pmt_cri_record - PMT records of CRI
+ * @XE_PMT_CRI_PUNIT: PUNIT
+ * @XE_PMT_CRI_OOBMSM: OOBMSM
+ * @XE_PMT_CRI_GFSP: GFSP
+ *
+ * The values of XE_PMT_CRI_PUNIT and XE_PMT_CRI_OOBMSM match the Record-ID
+ * field of the PMT GUID. The GUID of GFSP has the Record-ID of the OOBMSM,
+ * with instance 1.
+ */
+enum xe_pmt_cri_record {
+	XE_PMT_CRI_PUNIT,
+	XE_PMT_CRI_OOBMSM,
+	XE_PMT_CRI_GFSP,
+};
+
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
-- 
2.56.0

