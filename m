Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7915B606A325
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 15:38:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hBw5bh2Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 40F2F1134C4;
	Fri, 11 Dec 2026 15:38:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 72B0F1134C5
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 15:38:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797003488; x=1828539488;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=SEWtlbcH6gGhG+SntIiIp9sF61D821dQuLY0QNQcK/I=;
 b=hBw5bh2YDnXufxq827+eJYGz2uDg9alaZwATS+ahhfZXPkEwYVA2+S68
 r+I3NDLQq68vpL2tDljFNJ9b1RSiQDxiq8SuUJrCZQz+/lRBuPcnXdr8p
 he02bG6+qSjqs2T0Xu9lWwqajEjXbhagZhL+6jQGH5uLSNMqpj8mObM67
 gU15p+5uyFHIKLrZBnFBrgtDfahIXudDxh2GFB1Y5xGgHNxw20aJx5Thp
 46CkFZgN1SAevAmYFXi6uWkO3bKs+7hHmdSqBpVOnhHA1UOxgSNdktYCy
 ftzUhWrC/BB825FOjg79JA0zPSURhNJzvF2CVb+iponKyZC085CpFtpHa w==;
X-CSE-ConnectionGUID: U/VoHXkhR92HVhQ+uRORTA==
X-CSE-MsgGUID: ihHvk1LkS+ea98ZCHV4qWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5953996"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5953996"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 07:38:07 -0800
X-CSE-ConnectionGUID: gO1PJTuETaGc3TH9z/dXlg==
X-CSE-MsgGUID: dN3gqNZHTtGzkN9S/J3gfw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15894011"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 07:38:07 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 07:38:06 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 07:38:06 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 07:38:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=h6Nds+OSVZTmBS7Epd7IdxVipLTVjiDCiQcFnXjGvtx3ugxxIl7CohroqdzcpogyjXmeHVm28hK7SB6XLdP4Na93dVBsfb8Isf5EJKsw8/+RiJhS3XAT+vk02QZaYVWXxWXTcSQM70aTP+xxa/Obt1PgZVF9D5es79087kbV7d0q2YQ2nzt4iBaCxK96Z0FtF/xRW5et677uO8OMJNRjtr7sl51aY30wt7LTJTW5vC9xdo3zhJ/39jEA4MI2Uu82cZ5Ea1B3zmoWvAxj3gv3W6QdbK28jCxBMQ/WcdAzghVnx2/WfC9KIj44ib72593jJ+bu1hQhc3wGAjy5I923lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SEWtlbcH6gGhG+SntIiIp9sF61D821dQuLY0QNQcK/I=;
 b=X799OyNHs7sLbeGhy1k/rLew6BWQmYtQGWEVwr+eR4pJu6P2rRDZse7evFyR/j+0e+uGX36yfogj01p+Xg7pZCns0mBXIf50JsHKBgeSG58mbu+wp83pcc+64WL0v1t7WTBIuZ+WE+vNAPGTEqUZgkgWzqNXQAzgvEuMRhT1Q9XGkLfdj5ruf4wgNqDzI8HvZxjDYOy2ZkmuXxP2S5HMA57kj8Jlx3EpSAnNwX2n3EQZNtcbcimvLkfgC/cuh/JItzdzTl0i+I8bdlQLhGPB+JtCcdxCYF+NpKQNPh/Eariya0WTGRA1PPVadbO6aqRbbCOQA8OwL/qz6oH7iY858Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 CY8PR11MB6841.namprd11.prod.outlook.com (2603:10b6:930:62::11) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.13; Fri, 11 Dec 2026 15:38:00 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 15:38:00 +0000
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Rodrigo Vivi <rodrigo.vivi@intel.com>, kernel test robot <lkp@intel.com>, 
 Karthik Poosa <karthik.poosa@intel.com>
Subject: [PATCH] drm/xe: Fix unused tjmax_fan_control_enable attribute without
 hwmon
Date: Fri, 11 Dec 2026 10:37:57 -0500
Message-ID: <20261211153756.3329006-2-rodrigo.vivi@intel.com>
X-Mailer: git-send-email 2.56.0
Content-Transfer-Encoding: 8bit
Content-Type: text/plain
X-ClientProxiedBy: BY5PR04CA0011.namprd04.prod.outlook.com
 (2603:10b6:a03:1d0::21) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|CY8PR11MB6841:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d74f2b2-044e-48d2-b9ef-08df579cbcbf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|261021121427099003|56012099006|10067099003|261021123027099003|261009223027099003|261102123227099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: au6uNzBwhIHJBSa1R0Na6WcGaT27ec4nshpSfiuKy22pKoeWhfJH4J28mEZUuR2Jo7Ybp0/pSLSevzpxq6V9o/xQeQXiGMdkvwoFLcjQHykk8iW0ogaAEtjhA+mR0hxOBaa8iyUdZEkXVqf+0rVYVbqcSEkMyMMZTHCpansPpPuXAQwedbbVPccrXiK2yqzW4LZmisGvD7z5dIVJHHjwUBjaKeeFGidbFHELnWzNCb+bXCdwgPH+yxtAQi6yE8oXJgxqDFXAAw+itwLVVTeaUpHHSdVOcfi0NK0fkHamNojITVJsX79PPhPkpcbpi7uS/Gmfa9CZeLo2CEtxaZwWVuxTNQQwal5EIP0HG8cr43uNDpSaDHUlFJ0nX3Z2zFG3ZE9s118YXlxluaLW3g9mrbfzXD1ifLsjIT+Ls+9ik7VFvRlYEkn5qN8bpUyHafCeVEuPGyFFklwfGUnwopeByyXFqLC8ZoPaCeHO9xr4pgrX9xF8nFxL8fGVcWmcXgCE45HOj4/gWQZOqg4sg2Ug8SJDD9gGbhYQPxFyo1ZJdqO9Kz9llZrNl/msAAWhcPVzlCZdrmTlefA+we0fWP6kCeFcjeWFTl7+QzsqnlTxopTNPrcNiBQIGwafBlMtNGJj
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(261021121427099003)(56012099006)(10067099003)(261021123027099003)(261009223027099003)(261102123227099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tCeqLXTbzebDy682ZhHL9dlMpN0GCtQpGLj23la9x7oygknpcX9MmGkTy7jL?=
 =?us-ascii?Q?JQvPukYdolyC/hTAP6hFebJ0DDCy6LdXOVEriuGcgMxLj3WYNKT19N5n9Pr8?=
 =?us-ascii?Q?7GQ5TA5i5Nlyu9IlrjYlTytrhAuioe0+lPVGRY5kaZ78zo6adeGC2KlMZqw8?=
 =?us-ascii?Q?5GM86LV+rCdDAZTDy/FNaEAhCGKZacdLmEEd0rf9ZR0vInwC1rM0acNph26Q?=
 =?us-ascii?Q?IfmX/qW9K09TQd7TQ4nqx6969NdryF30eVSA2azXjMZwb9zbolWXbhbSPpXs?=
 =?us-ascii?Q?3JQKe91QKJd56iZwTQpvRj+WLlqFSExC5oKGvqeBM+gzMqSTFW32i5kvcFyp?=
 =?us-ascii?Q?53uyVctEEJTQXCm/Wj9SmyLrZI8ycvHck3jsTKNdfa4A89SlSTOrNKxjrPz4?=
 =?us-ascii?Q?y0y3vUbkVd9ftlL1deHbVKdVcgByXQMYXXDLq2LcUEoHD0pcbSxHE9PKE6Nh?=
 =?us-ascii?Q?D1hGWuAR9h7DTlBjdAJOxxVvJiCdsh2vj7h+XfVLNyvt4OYoBn6tN8JQ6/+9?=
 =?us-ascii?Q?eBJVwT/J3DWDwEV0hZtxgpCq5/qBpwu2D3B8LCWT8S94NTXEHQjtZbwWRBgA?=
 =?us-ascii?Q?T0KHDnP7ywVRoZ510Bz75BcCF6MJabU/Db2E+rZ63Uws8Dgm5W5Ns2OxeoJL?=
 =?us-ascii?Q?9MZPoCGm8WsgbDmexMVQmMVE2H67Z4pks7FXtFSTXeUbr1dve7gP1cPGuaL7?=
 =?us-ascii?Q?o2Vja8h80qrhLpknCrM9lVZkkDvZUAy8UZZ119UAjUW33h2FXelFWlr8CpZN?=
 =?us-ascii?Q?dSCv6dnl/gYq3eQY4MHRw1XG80stKGh9BxCvQ8SpKBu0CNENjffuL03u2mgB?=
 =?us-ascii?Q?JpqSVMlX7XHG6lm2PVrYK/THpzuVpcGa10UeQkyaj5tXLJ34Uygwi7RZyf/Q?=
 =?us-ascii?Q?VGj/r+ciqBLljqBSq/2YSdIH4/lx2TEKXidQPRMLZFFiRWZTObxSOgmqZCQ5?=
 =?us-ascii?Q?DFAjVWcDfOBgYLujhVMtbS9vi+FGOpJA4H5T8IecfauLkcFlaDK7O69nTPxZ?=
 =?us-ascii?Q?NbP/xcQ0/XtZHi2MWM+IIiPCfZBj6lsKpjoIKNwqgTCSb/Nru6P7Q/nH0H90?=
 =?us-ascii?Q?xHR+ebAOIwIj1wJtJj9nA890LD78TRwAhU7rvtFKVssS3DDM1HpU8i8wkpVC?=
 =?us-ascii?Q?RmfFS6dcn4Bv0X8AXb3Ijmqcom3clPgi8+at3ojCxauIm4LaM7Oj1LXh5RM2?=
 =?us-ascii?Q?ZVUJwNfp29mXnwCCsOfz+rK1A35NtttiV6kia2rZCLYXkLW+Pi3hCY58ll4j?=
 =?us-ascii?Q?ik/KMssmm8go+Osn5Ia7XU7ehtnHTlCCpE2Z8t2WXCdXdn3tACc7v63CqY3r?=
 =?us-ascii?Q?EVKNuSbxG5TqjItz5VnNvJc/XO1h2uFQXUTaC5wVCbn+hO+Wb5FHuExxSoBM?=
 =?us-ascii?Q?oaxVLLTW8PT9q0od9+vwZADqbosw7Vl2VYLCySWwk5YxAvsnaWOD6mB8qofK?=
 =?us-ascii?Q?uxvdhm5mbqALwyuYFGtS4IBUC2s2e8VWDVCIJSEvmWPCjQVTigkmE1/XNjvG?=
 =?us-ascii?Q?sAUAWfRPjMHHxi0KOTrkHLalLhU0flB2GcaZb1HHGeD0tBGG2vzCSwgCH9+B?=
 =?us-ascii?Q?Tw8JOd1CZ8vdCdA0ROPsiKSBhOaJKRM1cGkii6KoFepN5h/4YfJ8iVxuKjWn?=
 =?us-ascii?Q?Ao04jSgEAmcKLnQ5MQd9QhBYh9g9vDzQooADxbbvCmaPF9m57LUxsASJY4/J?=
 =?us-ascii?Q?jJ9NfHGAV0xaHMFObnyHIqJIFaBNU1WHo73HUMFBjM+kQyqEd16zEpqC+g/P?=
 =?us-ascii?Q?CPgCZ14hnw=3D=3D?=
X-Exchange-RoutingPolicyChecked: jwMe77/m/XnAFgcg4wrOTnxvDVte5MMWMhDCEpXM/q0SRUOITg2+bkKMgPChPlq7dEWvDxUitRx3EEOEvVtewTEyjYArr3I/Ta0fQGar74iYtCTJDfHk8yqsgcuctmAjIY9HCSIN5ZvqK2+9ZDyjEI9QFb24+QjWR9e0WHX2neY3QfxxLyFBv8WCFiMpaEWPfjFVTiLN1xlcf98/7/zkHExcB5uBtFRlhfbOwMW7LIzjebnnPAIFoZMvlFrLk/lpilbb7HOyXUhE9vIlLavKgrONe1BzL2EiNsHiSCRqkeWIc3QbWq8mfqgAfepX7W6ri/XQcV3+6F/9Swtfe5FBxA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d74f2b2-044e-48d2-b9ef-08df579cbcbf
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 15:38:00.5905 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TtfLKmU2yS2AnRVXy27Q6ZAGfHMgwpzdeYItNV7dmfT5n5F9WqFc+HWfHUO8ZFzFzt6lGjPgpxB6GA9qUwB+GQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6841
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

The tjmax_fan_control_enable attribute is only added to its group when
hwmon is reachable, but it is defined either way, so without hwmon the
build warns that it is defined but not used.

Always add it to the group, and only register the group when hwmon is
reachable instead.

Fixes: 6cd31c727241 ("drm/xe: Expose tjmax_fan_control_enable device sysfs")
Reported-by: kernel test robot <lkp@intel.com>
Closes: https://lore.kernel.org/oe-kbuild-all/20261203210110.0FJlLE9J-lkp@intel.com/
Cc: Karthik Poosa <karthik.poosa@intel.com>
Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_device_sysfs.c | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_device_sysfs.c b/drivers/gpu/drm/xe/xe_device_sysfs.c
index 29bdb6f08ae7..62ecd4009a20 100644
--- a/drivers/gpu/drm/xe/xe_device_sysfs.c
+++ b/drivers/gpu/drm/xe/xe_device_sysfs.c
@@ -256,9 +256,7 @@ tjmax_fan_control_enable_store(struct device *dev, struct device_attribute *attr
 static DEVICE_ATTR_RW(tjmax_fan_control_enable);
 
 static struct attribute *fan_control_attrs[] = {
-#if IS_REACHABLE(CONFIG_HWMON)
 	&dev_attr_tjmax_fan_control_enable.attr,
-#endif
 	NULL
 };
 
@@ -520,7 +518,8 @@ int xe_device_sysfs_init(struct xe_device *xe)
 			return ret;
 	}
 
-	if (xe->info.has_fan_control && !IS_SRIOV_VF(xe)) {
+	if (xe->info.has_fan_control && !IS_SRIOV_VF(xe) &&
+	    IS_REACHABLE(CONFIG_HWMON)) {
 		ret = devm_device_add_group(dev, &fan_control_attr_group);
 		if (ret)
 			return ret;
-- 
2.56.0

