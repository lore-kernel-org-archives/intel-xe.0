Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE85B606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aJBrMkUh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA45A10ECB0;
	Wed,  9 Dec 2026 22:43:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5317410E217
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856189; x=1828392189;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=LL0j3CdPecbcheUYvweKI6O4PGl4NX5pcCgcsiDt7JY=;
 b=aJBrMkUh0sRMpdxxbEXX5KEEyEnLlJJokWnEJ1xMTsx40Fz0um3NjwDZ
 edgPEvWj2U06VfwqVRtSFwhMzPHhIHCJGpiQMm/EsCzOhZeir1NdVrOya
 84fPB8LtNAPWnqRF3N6erXxijhBc3YhmJjjsMPC0VFLU7zLFMkDG2ISuD
 MIL7aFbaN4RnBf8bqeBtlL9cb7zPOUgHjYiGoHHsZfhr4txUpMmzy2v1w
 sN6rq5iG+wlwq67b3AKh1bHLSHlA2S/8hOqSSHYjReXKjImYILEw3S/OL
 LOZF2VnzuFQqudNI06Dl0MnM+LPdlrrVf/aLaGKea/8+2e9YFbMolPf0f w==;
X-CSE-ConnectionGUID: dpEkvxj+Q3CZwjY7hRSMZw==
X-CSE-MsgGUID: HcjUHH8YQR+IQowvt0JGMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5714733"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5714733"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:09 -0800
X-CSE-ConnectionGUID: xnoRHW1GR3mS6xBOwjswHQ==
X-CSE-MsgGUID: FrhHozruTuSnCYw4dacCIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15198785"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:08 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:07 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:07 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.61)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eeTJngfLCUpnFNWeSsdWLf0OolKM9oJaUuLQfD27sZj4GcU7/WomsZTUe0pb/2xAr/0fX3/3MEG1/WskPOrCl/qlPT1GFZlFEsol7k/D40xpk3M4p9y9D4PjiXeItP5jyPfVq1dGqMtjfpPeO0LDHa/NFdDA/VxxDVPQWEinwT2pgVBOQ5QgTrsjm8aYy2l3nLzvMJbihqyIw/ld+X6V2rFFNwMDfbucgiZEcfQQ6YXY3J6AjzyBdXlJQZhd/Anhh9LTCZSJfUUJ4qFNQRikBS/uuw4d6nOQShF4vMkDrMHz5cpqWS0mMNo+jEApwf1B+jAeCvtrpNJ27myMfDDzhg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LL0j3CdPecbcheUYvweKI6O4PGl4NX5pcCgcsiDt7JY=;
 b=pwC/OSzJ4+J8HRDTMorY7ED/HEZ45rjOk/1EaoBCCW15K6GU4xWtQPu9SiUzMyDHDfs/TaFhqqAR8Zsi1g1qxZ4hK2sDNFI9qoepZUVbvgax6PEq47kf28eSGCHYU32DHJ+1MucDya3kDCa4+TZ57yr+ih9WOCu/iYUS7yxziQ95LZq3RAeW6awJ7hv0dTh6miC4wUFdnt8PpbcBSvr9MlJ+m2HuL529/apWmwvua8ewHJo5gMyVCCTyDA9xHgcVQPgvbMwpaN1WrIztvQTWAg93gFYvNgnWvTkOmXASSpCJSKn3oT74k+DpJ3smGupeoYt8ibNTq/GcThZXKHAmPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CHAPR11MB9629.namprd11.prod.outlook.com (2603:10b6:610:301::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 22:43:05 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:43:05 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 05/14] drm/xe/debugfs: Use xe_pmt_read() for the residencies
Date: Wed,  9 Dec 2026 17:42:53 -0500
Message-ID: <20261209224247.164784-21-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: SJ0PR03CA0117.namprd03.prod.outlook.com
 (2603:10b6:a03:333::32) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CHAPR11MB9629:EE_
X-MS-Office365-Filtering-Correlation-Id: 0d0ddc90-f6b5-46ca-d6e4-08df5645c9c0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|261021121427099003|261021123027099003|261022105027099003|261026140227099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: jQwNJicE8k2VlJKQ2zFdfmVD8B9k2y6C/K+KMlRxu+u1IS6+NWjW5yeh+vKsZDJrRTFBc2yikXL+6EwN259s57gyfjio2HBYVc2mQgs4V6BVLkvJpibZuJw63kUSD3e00u8Nz/jktaTJj6BT4r2XZPOc5m4cIRHOnfMdz2/Ih38FwstLL4gwaP1pEjQei64Qj8zhpRHr/DK64cpvfWMYCJtU2h3Qprk3+DfTxZtrPGz/jnzYL/XRSacU3AniQ69VR/dnlIlVH4XRJOU3ZJe7E1GTr5GvWET9/sxIxPU9RsUSljaT1kW86v+C5NDQIWJI+EdNg6Osku3nhr9jDIA6m9QduY/hoQGOwe9COFuivhnu7P+C3ILclzPuFP8zMEhSTb+6YhI9dpDOtIdVpVhAE0bK9ctDHdPwWNwhYcJlyQPXHuRHxSJe6Qtwwb45TTGPQtzAhZHxgVQ5ypiOytzIfOk/ISY/JtmoXYzFg2LMIpRHJ82IFER4T8eY+vlhOx0TFLNw2hRyQBaUYK95lPL2i2UTkH6SYSKPHaP/BG75D6Epan/O2Kb1Mnzj7JQZ3oY6xFEw8NsvsB1j3PhnPR5T6DxyRnmxNY/ilDSvKkKfcCBX9awBaK0uap862kWa3dpgIoVR0kPddXbFpH4334q/hwFQ8rUWbnoBEnsqvwuaXeM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(261021121427099003)(261021123027099003)(261022105027099003)(261026140227099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?eww6mGrngsMiTrpBb+ZJhCyTHtZZoTKYWIkWb2Ko6mVcc+kuE9xVgzK8bKsy?=
 =?us-ascii?Q?PcZqCXrhPMLaRfexJGl8gIInVhGqPjTqgbHGD13y8kToUhKyCtqXFb/Ml0mR?=
 =?us-ascii?Q?q6C5GXqsN5ehc6g+xahwb2+od77Ql23C4tEKPXY8mQlWo2oj8y9VT6ztnkSw?=
 =?us-ascii?Q?UzXet+S1POijhgkHXPQIO2Sekr+9y8oFAPRIfAMzidZhIXdEiwgc5B2ERGmX?=
 =?us-ascii?Q?1bER0RenOb/eksW6jprye6WMXbcg3tLQ4sKNcLgermyKtFMaSeN1VVQW04a7?=
 =?us-ascii?Q?wlHoR9lAKVrV+iygRJeC4x2gEHD/WD4cCysakNz1fkVvmNqYB1InEL9LiBvh?=
 =?us-ascii?Q?ky4WYSh9Y8qnyxgb0nK28gTbKK+fKMOZYGToaQluq2idAg/I0RpPzP0fgm+c?=
 =?us-ascii?Q?db/qbJmOEKwmITdaLltETQpw5Wj95aF3OhQgxLNIPIJ07HQV19o4k1qPG2FC?=
 =?us-ascii?Q?SKFtHdQ6pz/tZF12Agzqc23zqELRke1V2bmclF9FlpVcsW+O3wwLSrj+jkrX?=
 =?us-ascii?Q?OL408RduB0TArHZ3BJ7FupcmARUnBUYkn3pIZavkSnfxzPDWfUhiI3AT107P?=
 =?us-ascii?Q?/1aQsaIajXYL9IZgThZp8X/X4aIdughP+woOHQZyI7yKfBPdUn72Q0eGkmKb?=
 =?us-ascii?Q?qFMq6Vj8R53CPGQ7TzqPhh37DlG87M8V2+pZXh452E53fq4cx3ABwR5/nTx+?=
 =?us-ascii?Q?e3ip3rj6HwQFb2n/rhU4Lqv5BUzO60BK0Ung9PoIYNG7L8GFqMzAcwuvtRIs?=
 =?us-ascii?Q?4yX5WCk85l5EW8gzmuSEhk5YnE/1ZOuKz1kTnxpfAl9783mKeZKm/jHPHGtX?=
 =?us-ascii?Q?8RvV4OuUbgc5m3Z5YkhV14vmpTnMSx+4GC3klJdJIfK7MmiMuGjnUVZhAMAS?=
 =?us-ascii?Q?a7BuuIisIofsK99QGtiZZzbCKC8LyrMcMlxFMDqNf64UmMtXpmgYFB+ymtWY?=
 =?us-ascii?Q?vl0E++T+DjZKNk4YFYmAq+sB9GhsnnYFhariF5aDMCZPcoipDL++TaRBcdxm?=
 =?us-ascii?Q?3ZwLH3hkx/vaW5axOZ7LLcJsQNoSxFWOQL4vxZGA0Krekh0QJIezp/KJUAcO?=
 =?us-ascii?Q?U01QDaNFC4ZAiqaCqc551ACOIwMhcn5ovGTopf6H6A2yxuUnC7DyHwJN2u+7?=
 =?us-ascii?Q?Nrs4q4RJW7yH+/jW7FF3pCu5Jlv3Tq2nm4Xee6cQU8v/FXWgabyQqFTD3Kzd?=
 =?us-ascii?Q?dXyznwZaMxqlZJm2DWm1FkdON2fiNJMT3lZg0hzx8AlIpMCh7xLER/sMblGZ?=
 =?us-ascii?Q?ZSivmoiOB0e/YL2uH7S0Az0c5XGQAYiDzhiAp/FB5J9W3QP9QeUO5CJ3upej?=
 =?us-ascii?Q?uhtvzLSFQB2w6x85prTaIBX7rJTtNYBI/OwOEOQR7YomyxGWJZWE7RkZPkwO?=
 =?us-ascii?Q?gXElJPiqIZca3h2AmbApjvfetewAjoXGedTnOZDm3/sUG6rXnJWJICNfkTe8?=
 =?us-ascii?Q?aflIrzFy2eRiOb2YaCQ8hAFJaDG+TdsEwIVWTJmm0CulQkOr7yVhwl74T73s?=
 =?us-ascii?Q?lFllSlVAAI19UIsMFIhAnAaRlKTT256l+TRVzZOIiaXtbpRzautoLxZnSgms?=
 =?us-ascii?Q?8rWo2cMPQY5cjsRmQzGfKVUdT6TdO/T8VIOt5/I4y/xb/Jz9DjaqgUGFgqbI?=
 =?us-ascii?Q?JUnwJK4tE7aa5du0pikHS49SaUhS80I3sC1Tc1GnsIkkqXMzpBxOLcGoqOfX?=
 =?us-ascii?Q?jAPuhiovgwDp5LL8yVrnyxZVcNcON9np5kjIEvhf9lrEiut2TnBwDIwdkoO6?=
 =?us-ascii?Q?BOpLFtcv2A=3D=3D?=
X-Exchange-RoutingPolicyChecked: k/2IG5huaP1OTSJxGPU6Vy/0adjm7YeK4NoWXGebmerblDOyQKqS35gZAr0AI6lSV64t+qnEofxiiGI6ZNSVV7yANBeVsrtT9VbnJxOlYlsIvh9blEjiS5/412IVhXKNCkiz7NCIgnd6ZXKlyuknllD2mFvVmt1/katKtu4zyTkwQeBMVhbCwGzHJt8hXlf0DCQnaND6ulYR8mt1o9xlqeVLlmEodyMqrLjy41V6fny2bbgVfYScy30nMT/OLbvBD/aSy08Ra2cg/OiiehQbPoXpfT3HXglNRRVynrb4GQc/yHI8FS3GXFSBCTu2oiiyirKuOGYry0nlTeFYWK4fsA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d0ddc90-f6b5-46ca-d6e4-08df5645c9c0
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:43:05.0535 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TVaultKj1HH4cpMp/pQSRdnqLwcNSZUv0eq+45eYKHhus6tRf+xO2RH/mgBJUP0TfSkdBxgEgDasYTqjefeuOg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHAPR11MB9629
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

Read the package and PCIe link residencies from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with xe_vsec_get_guid()
and then calling xe_pmt_telem_read().

No functional change.

v2 (Rodrigo+LLM):
 - Use the PUNIT record of the platform.

Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_debugfs.c | 11 +++--------
 1 file changed, 3 insertions(+), 8 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
index 52c50496fa35..4ca53b0b5e80 100644
--- a/drivers/gpu/drm/xe/xe_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_debugfs.c
@@ -152,17 +152,12 @@ static void xe_fault_inject_debugfs_register(struct xe_device *xe,
 static void read_residency_counter(struct xe_device *xe, u32 offset, const char *name,
 				   struct drm_printer *p)
 {
+	u32 record = xe->info.platform == XE_CRESCENTISLAND ? XE_PMT_CRI_PUNIT :
+							       XE_PMT_BMG_PUNIT;
 	u64 residency = 0;
-	u32 guid;
 	int ret;
 
-	ret = xe_vsec_get_guid(xe, &guid);
-	if (ret) {
-		drm_warn(&xe->drm, "PMT device is not available: %d\n", ret);
-		return;
-	}
-
-	ret = xe_pmt_telem_read(xe->drm.dev, guid, &residency, offset, sizeof(residency));
+	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
 	if (ret != sizeof(residency)) {
 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
 		return;
-- 
2.56.0

