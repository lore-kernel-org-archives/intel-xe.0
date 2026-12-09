Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0C74606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bCVQodxl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 74B7210E255;
	Wed,  9 Dec 2026 22:43:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4A5BF10E86F
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:42:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856177; x=1828392177;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=bCVQodxlSAo7Vl4Dg4NU7t5q9tXwvUn18zoePKBdGD5ZKpEYcrZ4Xr1u
 cwaNTwJcwemvsMISlnkw4MWjvy1JxfxrVRUVZdz6fZu4XgI0v8F0DP4Mm
 U7qZ9IGtJvGGujf06Nf0Bh5TKpiribgMm3XbC8ZCTNwZS+RRa9FJAHh8i
 6Wy5GLaXyY5fcyzw01OTadWsDjYiEUDR2lEnSRXgJLD40j/p+Ds8XVjWG
 qPQ6dPJeiDFnrjsQMqlrwGLOP24bhUe0g3oyVY5mey8CGH3hKKvpv4Nno
 MS+eHXG2JNb7FxUc++aIgblopqpnsXwX7tgDakIsZVRlp1mZ8H112cJAk Q==;
X-CSE-ConnectionGUID: +uZti1zzRpqH+pijjlw/9g==
X-CSE-MsgGUID: OYncLXXhS+2PbKevtMkGSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5714719"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5714719"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:42:57 -0800
X-CSE-ConnectionGUID: N+pIQwv/SjWmayCeX0zaRQ==
X-CSE-MsgGUID: GDwck+lvToyH+G0TLW8mPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15198705"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:42:56 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:42:55 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:42:55 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.9) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:42:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XJIYl6DZme2Jd9Wzgc+bTp6dGqSWainSRwXsKtGHEv+TYIeIt5tqr2tMI3hZAz5gw+bemJAJYVVAVwrcncYKol/fA1cC6dIHUYGWAUDrpiokCF36vOx+/my2Wjd7I3CmifFNIuxFxgHRnxjbiUkDD+10dwS3BaKTSA6Ap5hFyo9NKQIf2FuzTpQSNN0/PwiYov6wUrLRfikOHNUvkk39vUTDZcIF1ZBdurGkxcc4R6j+dk50TZpFds0z5oEapQ9B/Gaxpa7boqpVArWhC0J+iEV6kdPWjb5Lvh0roCDGwdQUpxC/41xBqNocgTolFZYDzLw1ZNLReit+zvo4pcht+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7xWPfNxW8j2Otuq3cO/hz06GwaxERj2pH5VMBtweDFs=;
 b=tiStudD1cuzSKGJOJlpDjCUKcM3PRZYpivkuDPMY7Qv5h6B4J1rDfZGhCtF5XeBhndphsiYOw9LwlpvUQlBUwvKkHWl9OgKd5SYZOAkqdroi1tFlFW1quWWjX3q/t+fGXgnemaehjrAQpk3wzAVxcivYp+Yjk37xbHWXfX4JznbobpA0t6/cGwNyNT69N2Nj832alFd/iNsAwva0J3LsMgCRjuPod+ex36Ob4ISGLXLtqmWHqHrLzwvzrLBqEjVhm8tB4VW1hIlTA/3ij6M+lCe51H1rhjn8eOZ/fXmlD6jL8O3iOnrBsPylv65VjWN4lxKAWkmmHDFzHJDrvUL3Vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 22:42:54 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:42:54 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 01/14] drm/xe/vsec: Move the PMT record IDs of each
 platform to xe_vsec.h
Date: Wed,  9 Dec 2026 17:42:49 -0500
Message-ID: <20261209224247.164784-17-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR21CA0022.namprd21.prod.outlook.com
 (2603:10b6:a03:114::32) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: cebc1f86-c4ae-46de-9bf9-08df5645c346
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|261102123227099003|18002099003|22082099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: sg1+z54NM7dCg++7mC8pfq8+Ir83cxMWJQ0LsC06Rd8kwE6QDrn6mxoFFKLC3kKp+dOPsvI7bgureav1ECEa6jWygAkaZhVgXjbkCh+jwuxAJ8to4/DXnWFxbxj17zqICUL8EIZ7douOptTSphnFqXQZMVPkg3DMHzxwwRNVNAlBVvrG3HksvmhG3APs+wCkkou7QRhFc5mHXpqXOJIeV/HKzwoAZF9NEedYYp88umor4LikmpqIpKHrovaKKpuH+n4uWQ9znYMkfY3ZIVnCU18KbJlJX8UEhOQJQ0efdIAAql10hl2GVJJdSrVtZKTT8kdgnHiM41ZOyloDhdep05L4ER0gusZnUHZA1cpqSuYVdjQZL3+8FNK8wXTxFEbMxdTi6wvWN3a/GiQcpBMpwAEUzmStu3zZGOmKO8HOheN4iD67M3VyCrnT7mKDva/6yzVHrElULwJ/ePDeW3hnURJ2sG5aQ4es1lg8arl4agaGkaKVIIwqysQdrapjgtJ6stdxBo9N5TTb4/HNdl/Sr1FS5RmclAVoVtRaGk9bh0RPZPhb2CLU+ho1yKS/AZE8/0VhI56oekRqcCmoodGbVP6RniRKp1I5AOAhPYdY5JtmkmiqgxC0xeuT8uysFZNXVm7Pkt6fTLfjGkaz7FkU1P/Lmcb1N9fqF2m1cUkSbis=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(56012099006)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3QzTAM9o+2cY7dU+Cnvo1+ZtsTI6V+0oSOriiUXtXoY69XGkfcJ7+jwLm23W?=
 =?us-ascii?Q?m61tfRuFHsFXUizBhmWQvkcfp8NJfVohp6P0J7cDI0NdcLITBrHYrm3LXCVy?=
 =?us-ascii?Q?DMA4al9Ba0ifXthGOfT2mFG5qwozh8qvK+o0NfH7YMW85SI/XUvNxtCQb/Z/?=
 =?us-ascii?Q?y9S/LQ5RbmvC/yjILA6wH6R20GQG0eRLH7bWv1tqMWzcX266a++pi9yGy1px?=
 =?us-ascii?Q?MEvCmXl7twWmSHvwYFC8hVIgXaoJ1nhYjH+5VZQtR5b8yMfcNZUtO0bPSjfx?=
 =?us-ascii?Q?C6N9Kg17ggW8FyPF0PD0fSbJibtKCcNOR36oOE7hn+dDhJsMwZYXKfsD8cQQ?=
 =?us-ascii?Q?K96kY7cr6tKPW5SAVeA6r/ggfqnYN/Q8n0U4+M7dsieavx9WP6RqAk+ra5nI?=
 =?us-ascii?Q?0V960ly0Ru9HNDut5W//+MQ22YS43dyogrhjkbfl/5N0I/CbTg7BxdYGPwPA?=
 =?us-ascii?Q?v0sPSAPdIJtPet/tfNcB/RMgGgydQUR45WcG6CaSuC8YSKPk5pCkyIh8c6ay?=
 =?us-ascii?Q?JL5BBfeR5m/KVsvjoLX/5z3G1rJDQ4EYFIdXIfdGKDMXrSWNH4X4viDIG3KM?=
 =?us-ascii?Q?8htzJo+0LFGyIYj1pU/MhPSn3zyOe2477tnNUAxgpRuJfzt+gnMZjMPiXEa0?=
 =?us-ascii?Q?ZQxf8BRFqrLPvtVGSJE4fX4Ssvcc0Fvk1OO5Db7HVZHCRyCuEjKCVGph/bi8?=
 =?us-ascii?Q?XPPH/JJyAIHp6IWIrxv5mwnGtzgD/gjd42TKFARaU+eWref6tzXW0Pa3EAk8?=
 =?us-ascii?Q?oBMI8QA1PUy8NST4YsMkW7WPngbMB8SDpYMBPkeixJeAymVkNptdWtbDWaDx?=
 =?us-ascii?Q?t90IGhLC0Ps0wwdNnnzbg+YZHKvjeZJYh8TufZcVMpGiJ1FwoC3/dqkKEJeo?=
 =?us-ascii?Q?FFwZHkymTOO0qevrlzI3ZrqcZ8WXw5zFct3LT0B+ipQoj0RNWWfb//dUwrgz?=
 =?us-ascii?Q?jnAKZUR9jvVW409szF4XMAf7KDqbQv6PCudwz3ckuWsvweb/dl9xb48rOPPC?=
 =?us-ascii?Q?rMo61Zfc5deVTmQkjaLG/Q659K8yCM00xRAeKVfW5g9DGdkbBx/ffRefvvdg?=
 =?us-ascii?Q?Q0Q6gByamaDTDoX/EgbQaxnYU3D1IIjYvpuQ5w0b8be72Eph0w8+9uLQZii2?=
 =?us-ascii?Q?1vCKYQUEQ7TKo99UyWrxd5nEOR5QGNbL8Ks1Zm21z8aToMZsllRNPepCI379?=
 =?us-ascii?Q?LrJFs/wcx/g7Auhc+A7zgF+7POnjJNnO2UigPBJkvM1OWarw8FbBafjtBvHW?=
 =?us-ascii?Q?T3d2s/mvOWX0plAgwrzeMOFBDJS051Vjlv3brYdt3BgWGWc/CRXyReyQwVti?=
 =?us-ascii?Q?z8bOq2/PmCaSO+XH0yQY0RAeZMpmMk/rYGKS7FG4wMPMimXRGc/TD1CCVV+r?=
 =?us-ascii?Q?yiqoHQYzhJ5qIBJUIW1nEf1bpaEVXAw4PBFRFcPQFvL+jwsoHyvGWZYVHJkV?=
 =?us-ascii?Q?6Z8QdkE1W9mk67euUSXuAjeyE8oVw9qsqz7wBci79whmfkW76fkCnQquSlzy?=
 =?us-ascii?Q?tGNpCAHsIENo8D6OEodtATbC2bXRTo0V1atVtzMmPprLJg4/G6D2ULrxJGWU?=
 =?us-ascii?Q?5w96QiLL5GLVjh52WCDd+yMlnXHndNviLk8Y23j/cDEqPCeEYGHAgnVAWlw0?=
 =?us-ascii?Q?C80iaDsD/vNYY0EqEVS9ahg/jBzJeTcco+bfZ0JmhRquLedqkmgV97M9xFmi?=
 =?us-ascii?Q?mszldpY/1B/H73FKUgJIJEnzaX5qz+sHi4RrT7BWl1EvZYo5c0gYRs1zSZw2?=
 =?us-ascii?Q?r8sEwoJtSQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: YWRB3lSUyFTEMlDFzStGtDbsKJovu6VS1F3qlNGFOOXPzE1UZ5PU23MI8kx3aUmabiLcX8X5uARuyqXOIjdLUcr/vrKM7FJeraKU5SJ7Hv3udwxksxXw3muH55kEH0LFtu463O4IBfYMb+w7WliczwSv73Jncy/W81y9ClhauhN18dP/6Mx+I5b5eTofjkZn1rbQZn/7i/Nl1FH0LPwKKb7rfGJ467Gv73iRivttHccBhFoQsbQz7IytWGMMG46m7FmZr9u7fVyPUlWJp9R4kQ12urCoQQT2tAqZ6WKU7cJU6l4HFPEEK0BDjVWQTDi/lYsoQq3xMI/4xEUen0eykQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: cebc1f86-c4ae-46de-9bf9-08df5645c346
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:42:54.1324 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: uHnO8uDpsYrkBr/6O/KgZGfoNdR7d6Bc2dGRWS2IJW0yRMD8RHjOvEGMVmB32iCFOsmLON6bvp7SXy+9fxbF8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB9895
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

