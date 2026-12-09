Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81495606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 22:43:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J3nlZcEG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 434D010ECB0;
	Wed,  9 Dec 2026 22:43:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A190310E217
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 22:43:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796856181; x=1828392181;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=rltKhGTRgKRWDvLuLGssF1t4DWX32TwDpqZisZIuvuo=;
 b=J3nlZcEGe9Rydx1PTBEkdBCw0z4aeWFWqfkAEou7C2O6zgM3FS9T4h9R
 7Y69VV0eBZtzgDeC6rWXtc7qUwBkW9YZ12DkZAgvWj4vc9TPn4IZSetoS
 FaXtciOF1w8RR7j3GmxNdOHGhNBw1ctr+hivS5LDBy3WjSiItL0HDUXSB
 7eEgE83w0iyGY/Nqw3FaxVC4rih1qb/teS0OeyWgFI8mpU1xy+G7IVi10
 fpJKTybEyxi0khE6r5Hpvk5U7FOD5TiN6qTAiSR3CAt5mpTw+Lx7LNBFR
 v+b67y0f2Mc3ACPSG5ULHrrIHSWrm14VsSItTE064OAnK0NkKdOhzMxWz Q==;
X-CSE-ConnectionGUID: kTANpbOQTGinSiVrRwjx1g==
X-CSE-MsgGUID: E8/T5bFaTUqZKRNUGWhtmg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5753070"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5753070"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:01 -0800
X-CSE-ConnectionGUID: n4f/JAzZSZSxyePa/qNPMQ==
X-CSE-MsgGUID: HyW+tVOHS+ieaMCLt+1opw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15285877"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 14:43:01 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:00 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 14:43:00 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 14:43:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pQv84MTie2NVRvJ3aw7qDHsyMy5xfq3ODgY6WeL9UMr0fGkmUNK20h3WnMiQNVkRJu3jwqRO9hKovBrhA9M+0nBnbn3ACfvILl44cH6Xe2YLZ1R42TF0S/9GABLi8impLzyy9DCirYC3mKUpbopeDMSC2VU0/ys6Ua2IAiKlD9Bn42vaycxiOtHZ7g+UgadknhCJRDEOFhTs4pTuSOkwF5NGMvSwq0tzi78htkv+9mJYawhrMgQcrlthJJem3cbOjmsJ28m+O8yRLisdzBVBHgS1cJmoqegl8WT9K95QhvkaiSB+At5HWKN5zD1EqhvJRT1w2k69KsuxaTfAB/E4+A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rltKhGTRgKRWDvLuLGssF1t4DWX32TwDpqZisZIuvuo=;
 b=SoFhRWzEBxYOuQmw+1Jmdeh19fXMF3QtWRtrgA2eYyldUlxm1CO/Ne0maYrr8BwPgG+6xPjn9gOkBm00qExJRsOuvnzE9iVGZ75vsQDXSVppmO/IDGNDwUtHlOTA+pAoqFFclsDuW5wM0SvSdoj2N/7PxlwYglAvOiqQSmhTf15sK8Yf2OQHbt1eaYZe47jT6wTIKuXhgP2dFP9ub0rGoFDqAjwmMSlNEO+DuOvT4j89k1uOWWt9RR3yzc+F01GOe8tE1kJWSY5gYYV1ofq6gp3bZGDdLhoXuOjIBsH7VluW7slu0BDyeYLuVDcUiyPL1baAsdSGKnd8+Qf+us6ktw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS6PR11MB9895.namprd11.prod.outlook.com (2603:10b6:8:460::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Wed, 9 Dec 2026 22:42:59 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 22:42:59 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>, Karthik Poosa
 <karthik.poosa@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>
Subject: [PATCH v2 03/14] drm/xe/hwmon: Use xe_pmt_read() for the PMT telemetry
Date: Wed,  9 Dec 2026 17:42:51 -0500
Message-ID: <20261209224247.164784-19-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <20261209224247.164784-16-rodrigo.vivi@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BYAPR01CA0043.prod.exchangelabs.com (2603:10b6:a03:94::19)
 To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS6PR11MB9895:EE_
X-MS-Office365-Filtering-Correlation-Id: 6fc70d7f-e0b4-4092-8305-08df5645c692
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|261021123027099003|261021121427099003|261102123227099003|18002099003|22082099003|56012099006|261028144727099003|261022115727099003|261022105027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: AqevZZVbA98fkWtY/x53iwhgWqEZTB4UIugzFZz/lHPmoRibUeKizCqoEfvZcZVZ2ykFPT97s0fQSa/XmetLVh3As23C+p/Dt3TfezzzEp/RR56CP5uqnAXC3+WP1IJToSYfaVSFJGR5WaRRLbnR8IFMZsgPsCirTtjeaEAynh2qsdiiLmZ6ZGkcv1qTB7sYOiN2GWdQ/OuSyCZjgSz7zmPgP+pa0v9LXOH+hYm7tFDi/YEGVhkJBjReJjEYo1DXVe8F0ffjJxlcRMosYwSlkDY0os2MLl/CDktj8RWnCV6Q7DWKjMcQdVy61L+Br6AOub2yKRfONuFY45Wy8oXl/IwzxIKQ3yu+le4Jj+HCPsonfaDQNUXeNoXkP7KZECKeHoqpsIO2qFw6smAihvQ28eZ2y83SYD0m5T3xBv+0pPSCKYcm+VOwq9UfNMBm2RTgRXIfHlL1krvPkej31gxPx6pWw2J0AyPgn0KxIRvffYYwrq2pUdelbI88iAZ3CCKs9tHp6M68u2EAVPRxyK3GDnoN/HSyqUy3Tk/nclF3x0ZzbJUcb6IPObR6judLrvPNkc7Yly4kRhAr5WUJM3uOKk0e1pfrJRiX5oGZSDd+R/93988IbboKZR2V5RMv85im66Jrmrj4ZL/YmwBJfAaOsEMKvfpLMBiqZeO7Q49EAzY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(261021123027099003)(261021121427099003)(261102123227099003)(18002099003)(22082099003)(56012099006)(261028144727099003)(261022115727099003)(261022105027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yvWijV9v/fzHZUivSe68OWhQSCjxPviepJIw01sI+c4bsg8EyD+uAJZtdMkV?=
 =?us-ascii?Q?9bdP5qx/ikXSqxCL5NiJtFNG093zez6L+3D9OKaFlyEJvUuVaseN3ksajwsp?=
 =?us-ascii?Q?taKaFPkOmHWcgE7RUw8bEdxAc7pj5WIAS+ajR6WSyZGfGu+Yk0MF98Gu6ufc?=
 =?us-ascii?Q?pVIqjPxxlI9XMoyUNIASEQe8V9h+PcJ00z9BJ8tsQHx5RvRGcB36Fqq7zUc/?=
 =?us-ascii?Q?x+LUPfnMP4pCqYw7qCHvraxZlWn+CUm9KtURzFhv8Y5Y8O/YZBTjrpUM6rhz?=
 =?us-ascii?Q?RQq62IfrLedWrCqvyBaAD5+9fVISQlfE2TjnOTRgWvGrYG/aMxGi8WebyDa/?=
 =?us-ascii?Q?B646G5vuqdTT3B25GVzs882q6RaWojWSN31pDVJBeEgcytwv+gHI6jucPRuD?=
 =?us-ascii?Q?4Fcz7ceeMAqWKbP9WhD1pciYFlxT/cXMzNnNxtsQ/d3odKxKTS+HcYgtbMHB?=
 =?us-ascii?Q?Y9d1fdZaPjuyifch8afN3tJGR4cPsUxSPtUr6snM84RUL4tvQxAS+yLHHSJi?=
 =?us-ascii?Q?VKUicNI2AJMt5GhgTaZPn6iw+x62Nm1giXJvuwJgUHPDwBMiva0bqRAdIEd3?=
 =?us-ascii?Q?jX6+HUtQu6W/97NdJ3emD/asYf/d1OXTQGF2dkmvXWEwW/xfsLNrKpBFNsbk?=
 =?us-ascii?Q?ks54uRZzoI21pugJDPiIs3T83S3urKWSDBJ6MeIPRTrrrAgS7yyjycsOwa4U?=
 =?us-ascii?Q?TFbsuJ7PeDsysXwnL7Cx2XnR+dHZHlS/UeWChjEHLkbt20WCB23+e01lfwl2?=
 =?us-ascii?Q?DAk+ow3EfxIwCCe+1+VmZTfkxS7UMxfDjT/LRX7xu43meLDfqPIkaomigmOR?=
 =?us-ascii?Q?ZLvlxxdP/mPOC9CS4AcFaHDt/23Pd1yh39yVKxkOT33RZuAjNAXdg29QyToa?=
 =?us-ascii?Q?iHKd7Os+mhmc2B51MMkzKcPT8nTWszaETA4STBz3lDVQxmOJLI0jgh7Wy62p?=
 =?us-ascii?Q?VyWC4nBAWYF0CX5R/92JDuTxJbwgrapPTcrRdiAcZkf/g1FGGEKJO8sdhN0r?=
 =?us-ascii?Q?PmvIJG7Sj+yHMrMi7FNvSxIJoyuIrG6S/bGspJmHgTzPoIGRqxF0JJdqXDHO?=
 =?us-ascii?Q?jPFtXp6l2Bk18Lr5jKxKM3+B5ys+uw+PYnxyDBuzBxjYMiCb08bZvHZaOkt2?=
 =?us-ascii?Q?ZcB/OEuE+PA2CtCU6K5THzUkBvph+8ICg7HP1w7PCmNaWZYD0B488KEiy8Wf?=
 =?us-ascii?Q?u/Iv4IPcXlOffpiCqe9pSdi23DoZhp2n5kfuiIOGZ9yUkShIv+ozDdWFkJKH?=
 =?us-ascii?Q?bYTLzC2w/aBRlcuvvTylyOCNWvgiFsEyc84Xjq7AiiRdFIC9iBpG6J1uhIs5?=
 =?us-ascii?Q?+2CniboOQEmZBlTHocPBMQ7XnC9RLqWqDBhTchkObt2woopsnJkrGo0uL9VF?=
 =?us-ascii?Q?fznEYAx/nU+ZT0O/lQ3/Tep0MgV+4Vjb2WVUDlmySK2HeO1svkxoBGwdqajg?=
 =?us-ascii?Q?NzJL3WgBhmeLPdLe96xoP0GR/0yiiwJQjMTd6sbrQW3OSEDx0OG8lgWy95AW?=
 =?us-ascii?Q?0XFgoHGdg+b3yVBx4lpiKcRtn3gpOVrbgS4J1/2uC+UWALM1d1PUhHA23rTc?=
 =?us-ascii?Q?QFv1BR1rKOGr1z/HJzbGPkj91WRl637qpJrWoz2XwQwDFEzNsgcsVSV9yi5q?=
 =?us-ascii?Q?z/HPzdfPObyD6qVL7j2HvYRhi4EU5mrK4D0uzbeJTawvRwYGi+3id2NJEUIE?=
 =?us-ascii?Q?EigMFThTtxvMUNA9OXnm3r2pJpacyDrafrVjFVh9PSuJORUfDzRc7LfBEMqY?=
 =?us-ascii?Q?akV7cSx8ug=3D=3D?=
X-Exchange-RoutingPolicyChecked: MKideetubXg1ygH9HeTMS4+eoT9uQt38Q8uf1IsbMOgX4OQQvLlPy2kP4NxW2V70/2zDVbohWl/VV3KX4f6xVyGDxHKMkQ8DzTSICSiD1e41Q7kJvnGbc9yvKenO8UX4sxSGgCnJ2JkP0XYsmGjMmLoBR9PpO9hUSjvVDLP+vqx1E6cN+n4rzp2tyDtDG+X9XFMKhRTF2Tt84jVisiY0bqttUOMCe+xe3UBPi4pwqlAy3ZbOCQ/U3qKnC43fyrOybE/M6Y77N07lQfLdduK2Q9YSUuMTmbp0kTqJjiuGzBS3RfKFNivJa+aTiHudneU6WF8peKO553slJCIVeBnv6A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6fc70d7f-e0b4-4092-8305-08df5645c692
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 22:42:59.6301 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +ImRgyItxSu8899TXY/Vj8HVN65rFvYlZ5EbmhUFsbb50Ae84MHDVPAj3nfkzx/UpQKf7GnHxnXk2OF6tSwO6w==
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

Read the BMG energy and fan PWM from the PUNIT telemetry with
xe_pmt_read(), instead of getting the GUID first with
xe_vsec_get_guid() and then calling xe_pmt_telem_read().

No functional change.

Cc: Karthik Poosa <karthik.poosa@intel.com>
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_hwmon.c | 23 +++++------------------
 1 file changed, 5 insertions(+), 18 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
index 152699801e05..194b84cf4015 100644
--- a/drivers/gpu/drm/xe/xe_hwmon.c
+++ b/drivers/gpu/drm/xe/xe_hwmon.c
@@ -805,16 +805,9 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
 
 	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
 		u64 pmt_val;
-		u32 guid;
 
-		ret = xe_vsec_get_guid(hwmon->xe, &guid);
-		if (ret) {
-			drm_warn(&hwmon->xe->drm, "PMT device is not available: %d\n", ret);
-			*energy = 0;
-			return ret;
-		}
-		ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid,
-					&pmt_val, BMG_ENERGY_STATUS_PMT_OFFSET,	sizeof(pmt_val));
+		ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_ENERGY_STATUS_PMT_OFFSET,
+				  &pmt_val, sizeof(pmt_val));
 		if (ret != sizeof(pmt_val)) {
 			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
 			*energy = 0;
@@ -2633,7 +2626,7 @@ static int xe_hwmon_get_active_table_pwm(struct xe_hwmon *hwmon, int channel, lo
 static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *val)
 {
 	u64 pmt_val;
-	u32 guid, pwm;
+	u32 pwm;
 	int ret;
 
 	lockdep_assert_held(&hwmon->hwmon_lock);
@@ -2641,14 +2634,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int channel, long *
 	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
 		return -EOPNOTSUPP;
 
-	ret = xe_vsec_get_guid(hwmon->xe, &guid);
-	if (ret) {
-		xe_warn(hwmon->xe, "failed to read pwm, PMT unavailable: %d\n", ret);
-		return ret;
-	}
-
-	ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
-				BMG_FAN_PWM_PMT_OFFSET, sizeof(pmt_val));
+	ret = xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT, BMG_FAN_PWM_PMT_OFFSET,
+			  &pmt_val, sizeof(pmt_val));
 	if (ret != sizeof(pmt_val)) {
 		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
 		return ret < 0 ? ret : -EIO;
-- 
2.56.0

