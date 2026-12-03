Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 733FC606A33E
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:10:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T2nUi2TW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3CB8C10E78B;
	Thu,  3 Dec 2026 20:10:26 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22C3F112B8F
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:10:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796328620; x=1827864620;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=wpOQ77qsoaaJ/IZ8qti/jB7ZqMBPBCbZtD2UV4D8Hhk=;
 b=T2nUi2TWvZw+Lg6/CkO7AjM5xfpR1VonbW7qv6ukSokyLsYI2qMh/Ll0
 qTmyRRqNb8Lv1Xobor34z4kVHTW1BkAyY4E7jfLGXE4XbunY8l8HQ+aUG
 XvYYeoYDug/aaLtzQoCY6lQEBNInrTx9ZiOT6ClAtwd1TY4ObzU1VH+yy
 UTCSaeNlpaekPe5iNgM0Mni8DRa1N3en74qUB0xCiRLtdIOI43y8m1h2n
 rMTjlcs6kaEX0JAlmh+r2eIhcve2bvuChHcRwe86BqHMJoAEeYbmQ1By4
 9Nmf//WpHP8WiWWwXcFbIrWU7ZyuBnN3gAvdUIwNGwzLoLDuoCSignhzs A==;
X-CSE-ConnectionGUID: 4bnb/rliRIuolrmUO4IgEA==
X-CSE-MsgGUID: EQ1N98ilSLi60i66dH8x/A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5407254"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5407254"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:20 -0800
X-CSE-ConnectionGUID: FOvqtiFNSGOwncyodQDFAQ==
X-CSE-MsgGUID: H+lpcQ5OSoKtiIlRbU+4TA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13724312"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:10:19 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:19 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:10:19 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.17) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:10:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Q9qhFuF1AQqj5Z2c20QJPE/Dw40nmGluxG/YpMGIK8L3pa6e53ofCAaEBu1O3t2P0DpQkJdyL7j8FJ5BrsIygPj2QHDhhFcQGbBQoTZvfTg4pPCUVOHKfkZfA+tCdvaW+wBupDThvjqtrr4uNd1wuEOWCrWqzsM2FDG01GxSMWfCphCUs4zDxHDFT3QO/jHa2DmqEsqBHCV4rBuybMHk5/g0KNuS8yBhJDEABOtDmJNwA0HVRI5iycIbk6ay9iV4VPeBJlSEfMXLBr1yxRAbTS+4Jncm/RKbdLnodltPsgBWPmewRwmikbHs5JGSNxaeMouwHMRtZBuEYjubkdIR8A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wpOQ77qsoaaJ/IZ8qti/jB7ZqMBPBCbZtD2UV4D8Hhk=;
 b=xIPDzcoGXtT87LECi9DL8RAJFofULovVoCwMJJjU+mRcJfkeGACTPanOnMRQKAFqfgTTh3OVrhGmxy0RS/p/7UMndTWAc5REmTNwryTiBf8DW4YR6mbfdtDiqCZOZ6VNQnu0GfhMnICzOb4Rvn9w1RYlg3y02daBzd6hIL7m1rd7XPS5yRCJVneED9/CwapbnGXDbXQWNynxylvt1+33hZGSG3iP1+pD7VnIzIveg21lEhUCVYXpILK0oDCDLfrzW4zmeE+wK0wckaTW0OumUPUlOnlL/YAVYEMCbrscHtKDmYc1tg+Omb3zpM8uOetyuNtbHkmOv0u6qH9WI/IkFA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH8PR11MB6975.namprd11.prod.outlook.com (2603:10b6:510:224::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 20:10:13 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:10:13 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <karthik.poosa@intel.com>,
 <michael.j.ruhl@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH 01/15] drm/xe/vsec: Move the PMT record IDs to xe_vsec.h
Date: Thu,  3 Dec 2026 15:10:05 -0500
Message-ID: <20261203201003.2301159-18-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR03CA0015.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::25) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH8PR11MB6975:EE_
X-MS-Office365-Filtering-Correlation-Id: 63864902-d738-4a02-81da-08df5179706a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|10067099003|56012099006|11063799006|261102123227099003|261021123027099003|261009223027099003|261021121427099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: h1GBuuKzSUjU66/006V1Nn+/Bhufenl/UkvJrGsDt508DPWrf+ZGSrM0NsVeZmxWxjGfvBXRQ+XgDGjxOFlDh7m2QCcDOAHBK2sHyOd4nwo1Ht2HpjHlrrVEPhemQkU1YYlSwN5QZvD7YS8pvlwmpOxznXosaIxJmVJaqDp1jYQ6+0Q/CvCVSXL/BV1n7pslcKV242FROoXzwYl2SscSAxgV1YiLjberKD9+qbZfzZXP53sseNTjJ0kXRN1Oc/VSWBFlLu4XPpvRvUvkr02oHDYbCHbEaxJtSt/w6dfH1dsuxOaKo4weAXzAPMJAOCZ5+O/vwe3YG2Rp6lO0NBkPii5KpPHGELpVkEmI1gZy4iX27ksKPWkHC4++dkvLrY56UPZ4Jk6QzbVo7Hf7Hk5RK0MOiyGxBU4GlKDtJdvsA1KQtdr4EabOWgC7e6PmxOBMYS9zQD18ItrwujLXFyBfC89ZuX3pmsjiWJUaWnhBhHTV+YaP29D5aFBSqyJpTMz07eUEkzeRkjWcGN5KgCAbqRXDbtEQ+x2cwWpOtgpoZD3Fx4ch0q8w/n3grH3K5dkVw231AzhX6eeuVhfz4jSqdhHHR0t+hAglBYInLcfH7qdvNzVKEoTfDvpD8Gbo47VKjcfIDmbvY0Bq9ed+P79HGmgtZ2jaNvu07OWaP3U1BWc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(10067099003)(56012099006)(11063799006)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?xVS53jd3AdiH59I5QAwI6O5MuBg6T92WNhC5TMlzxX3NIpKtBRbIPnvwUfMf?=
 =?us-ascii?Q?dyVuFisSMxcznmXapnFmlFVNsfFfUyRe46xDACKalPw+3PvXIW+VZujZtEwH?=
 =?us-ascii?Q?WbPVdIB4+nj+XV+pQsPtU6vi9b6+//EcQ0TnLCDGShpHj8/5MuJcnDa/HXf+?=
 =?us-ascii?Q?BZ0ECw0pLP5fpWr7JV5E7564A7/Vx/Xnq/CTda+wuW7wFYkYyPMXo2BAXrxF?=
 =?us-ascii?Q?LmQAm+0nrK0YHczaUKmAeH5V83YhkjHx2PmncI9mN62k47bFCfQDCSZ5aKsU?=
 =?us-ascii?Q?E2qfWJlz51mFUN1HSH5B0+BZsU/R8fDjGRYzSYFH1y/OgmnLYefYOcXWms0l?=
 =?us-ascii?Q?j9HoVniN/ma6LglXcBdc+DT0BoVBSdebINVtYeZ8fkfn1q1EnNfF1Cg3VV2b?=
 =?us-ascii?Q?RjrAFygyRI4+UtJjGAG7cY7yCE6zK3NFCUxxGrows3oZf4ElRu18G1cEeouq?=
 =?us-ascii?Q?c2OX4D/0zk83KPKWM7nnGhp4BuUQrX0GEon36zxA9hlATLPYB4caahj6LMGp?=
 =?us-ascii?Q?jzT/MCXWGWQDTGIrVT9EJ5Th/BvR7l7sn8VxPGC8AjWpAngFMcmQPga0CoMW?=
 =?us-ascii?Q?CRlBy7Ly7Ig0MCUo8Qlog9NO8BFWN+5l4ZF9dGnvL0Q11w2eXmfvGzlsDHz0?=
 =?us-ascii?Q?bNxe0yy/2Rcj86EUjt27TQ1vTAB9W3z61JdQP8Fk98sV51wdR+k+vkDZdiEX?=
 =?us-ascii?Q?6eY1Rq0fjg19NLV2poRSLLywubmJTMjgpy7A67wt1l5YwQ0ESF0FzwNwTTMG?=
 =?us-ascii?Q?TJTeAS6QVUjuTt18R31sY6c5QExgEsKJD7gPtepX2S1VhVXYoKwHqlVh3cJH?=
 =?us-ascii?Q?TxikojoE5RCrWd8t1ovMyA2PKEfJfKIZF0yCAKj/8bw6gxOJFi02dFbBP4xT?=
 =?us-ascii?Q?V+8tyjX/2QyDuEdGZVc2XEmSSe/+sW4yI0ZwgGGHMQxn7UHFovoGvSJwJpEC?=
 =?us-ascii?Q?QLnq0VNkeWDWNL4n5ZYW/+kofEXOcMkayihlTOVU1M6hCgyinLMXyiAf4nDW?=
 =?us-ascii?Q?WdY1xlEAxDETAoKWkQtDwycRr1bDHmr23gbGpOxtdFNK9VIZajMGXVtE7X1b?=
 =?us-ascii?Q?ZfGh5838VPz1Vm4JnnUAH95hElDuUsJ+r+aVZFhAmfbnVnPXykrG6rJa4044?=
 =?us-ascii?Q?Ja6guXMpfT9W6OR3X2lhUCv4KCleXMtBVcRl0kLtIWgfwDZoHktqASOoQDK/?=
 =?us-ascii?Q?+mjfuCtMJq25S/nVH1S+bm/MeKfv0By06Sp1aVyD4gMu9XUxh5jen63B36JW?=
 =?us-ascii?Q?ziTmhJB9vEGeYQUbv3FBbI6vxRQvou5C7+iFCuQiW/vmeSheKB3Tq4K4dnwq?=
 =?us-ascii?Q?ru/+rtxh0VkTK+OhQ6LgUAMRf7jRenwbadVAPMnDGqhu4gYv7yBfw5eo2Ss5?=
 =?us-ascii?Q?rR+Hr/hnyYZ42u6HDDdZchTTEjD0jEuS9k4rUIgpbo255NWQDkYKtkGaH840?=
 =?us-ascii?Q?42+eXwiNMUXXmUkgOIMe2v/hTemsz9pu6cXUv49NoL0viRBXwwFE6bZYsQZc?=
 =?us-ascii?Q?ciPGV4o27gu1Dt8dhk67RdBUeGSUQYExQ6wM3LkFSzUCHYARWzbemquseNam?=
 =?us-ascii?Q?FTjXK4LkEKRs7L32at5xsuUCX+vYr8sJXDUZ0O8SyGYzPZNRo7qGUtDNFqYi?=
 =?us-ascii?Q?scC9cVXkNj7vFYGYWGXBFm9rvCph3eK8AXI95eWHqH1zyTcixATYqToyfTIa?=
 =?us-ascii?Q?1DTmmILtREPV2Z3THZKGlSQ06jnK48IIaIuJ6Ufi6u0XLckapcyEbPr6Bf4P?=
 =?us-ascii?Q?Ecb3QOWeHg=3D=3D?=
X-Exchange-RoutingPolicyChecked: Z7Ud67dYaLvUzosjLDRONIMC9OAs0WcoyDFfoiRIMsI1O5SUIWZdH7MSKSe+sXg/fBzLvMC+Y1pXjLEwiDPG8hoXj4C5U9XJOuBgIjS2TQpTWh4vnWeBRMxnHYwJmilDQLwxdr7c76hgVECtT6hnSB/PmgLWWKfiyfUh8oMZp8wGQ3g0FIFKQ1d2h+nkA7FtpFIhZtisbZ5F7jPegWc0120WvNE9VQtjYMUuClUAWH1WnzIN5wsLxgzbPeSYhlkjgb77zR0pzQVCFdTXwS9CmhoEiXOLE0vTjtmWNyAtPxk1Cay162/c0tu0sqAV8KyBKNi+6mtsN4cmsfz7q6X25A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 63864902-d738-4a02-81da-08df5179706a
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:10:13.0682 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EDTYP+BB0q97zimg2N+acYB3j5c7+TCwVLPzggt8bAJlRCLkMsESO6TchYwEUA4BYHN/RX0GB8q4xasBggNYPg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6975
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

Callers of the PMT telemetry need to name the PMT record of the region
they read. Move the record IDs to xe_vsec.h, as enum xe_pmt_record, so
the callers and xe_vsec use the same names.

No functional change.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_vsec.c | 25 ++++++++++---------------
 drivers/gpu/drm/xe/xe_vsec.h | 14 ++++++++++++++
 2 files changed, 24 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
index 33a5237cf5b4..f8f10c16b9fd 100644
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
+		*index = record_id == XE_PMT_PUNIT ? BMG_IDX_CRASHLOG_PUNIT :
+						     BMG_IDX_CRASHLOG_OOBMSM;
 		return 0;
 	}
 
 	switch (record_id) {
-	case PUNIT:
+	case XE_PMT_PUNIT:
 		*index = BMG_IDX_TELEM_PUNIT;
 		if (cap_type == TELEMETRY)
 			*offset = BMG_PUNIT_TELEMETRY_OFFSET;
@@ -226,13 +221,13 @@ static int bmg_guid_decode(u32 guid, int *index, u32 *offset)
 			*offset = BMG_PUNIT_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_0:
+	case XE_PMT_OOBMSM_0:
 		*index = BMG_IDX_TELEM_OOBMSM;
 		if (cap_type == WATCHER)
 			*offset = BMG_OOBMSM_0_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_1:
+	case XE_PMT_OOBMSM_1:
 		*index = BMG_IDX_TELEM_OOBMSM;
 		if (cap_type == TELEMETRY)
 			*offset = BMG_OOBMSM_1_TELEMETRY_OFFSET;
@@ -253,7 +248,7 @@ static int cri_guid_decode(u32 guid, int *index, u32 *offset)
 	*offset = 0;
 
 	if (cap_type == CRASHLOG) {
-		if (record_id == PUNIT) {
+		if (record_id == XE_PMT_PUNIT) {
 			*index = CRI_IDX_CRASHLOG_PUNIT;
 			*offset = CRI_PUNIT_CRASHLOG_OFFSET;
 		} else {
@@ -263,13 +258,13 @@ static int cri_guid_decode(u32 guid, int *index, u32 *offset)
 	}
 
 	switch (record_id) {
-	case PUNIT:
+	case XE_PMT_PUNIT:
 		*index = CRI_IDX_TELEM_PUNIT;
 		if (cap_type == WATCHER)
 			*offset = CRI_PUNIT_WATCHER_OFFSET;
 		break;
 
-	case OOBMSM_0:
+	case XE_PMT_OOBMSM_0:
 		*index = CRI_IDX_TELEM_OOBMSM;
 		switch (instance) {
 		case 0:
@@ -553,7 +548,7 @@ static int xe_pmt_read_reg(struct device *dev, u32 guid, u32 *reg, u32 offset)
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
-	inst = FIELD_GET(GUID_RECORD_ID, guid) == PUNIT ?
+	inst = FIELD_GET(GUID_RECORD_ID, guid) == XE_PMT_PUNIT ?
 		CRI_CRASHLOG_PUNIT_DISC_OFFSET : CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
 	disc_addr += inst + offset;
 
@@ -592,7 +587,7 @@ static int xe_pmt_write_reg(struct device *dev, u32 guid, u32 reg, u32 offset)
 	if (!drm_dev_enter(&xe->drm, &idx))
 		return -ENODEV;
 
-	inst = FIELD_GET(GUID_RECORD_ID, guid) == PUNIT ?
+	inst = FIELD_GET(GUID_RECORD_ID, guid) == XE_PMT_PUNIT ?
 		CRI_CRASHLOG_PUNIT_DISC_OFFSET : CRI_CRASHLOG_OOBMSM_DISC_OFFSET;
 	disc_addr += inst + offset;
 
diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
index 88e6f6a9e4dd..3715a597b7dd 100644
--- a/drivers/gpu/drm/xe/xe_vsec.h
+++ b/drivers/gpu/drm/xe/xe_vsec.h
@@ -9,6 +9,20 @@
 struct device;
 struct xe_device;
 
+/**
+ * enum xe_pmt_record - PMT record a region belongs to
+ * @XE_PMT_PUNIT: PUNIT
+ * @XE_PMT_OOBMSM_0: first OOBMSM
+ * @XE_PMT_OOBMSM_1: second OOBMSM
+ *
+ * The values match the Record-ID field of the PMT GUID.
+ */
+enum xe_pmt_record {
+	XE_PMT_PUNIT,
+	XE_PMT_OOBMSM_0,
+	XE_PMT_OOBMSM_1,
+};
+
 void xe_vsec_init(struct xe_device *xe);
 void xe_vsec_remove(struct xe_device *xe);
 int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
-- 
2.56.0

