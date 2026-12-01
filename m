Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4A00F606A332
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:23:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MPC5sLNJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0FD0510FA9D;
	Tue,  1 Dec 2026 16:23:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CA12B10FA97
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:22:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796142180; x=1827678180;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=eRPEQcHnRAKqmc9jeE63fPrsQc4V/pVIY1VpT7LwE1U=;
 b=MPC5sLNJUEZuAZ4soR0C66OxqFtobr7MbQCMg6lbmp+R3zqqDulBEj02
 zbMhCapZ9rYO8Xt9Cz/qXtneohZ2pmVC2ATnLsecP1JgpJhR5xzlhd/71
 r3kpAjHsbjx2dF7HbgcHxSdbx7a4NM5CrLvYfbB9noshoS0li2lim/AFO
 2jfjOPcr9CLPWJ6mzXszYx4H33zQIrhwbyOCGFHT1BRSuUTURzzf7pVos
 ulvIdDDfGSiwTjnykdvge2Cnq/c5t3kCEFxnOQelkrTW6QRpvFX0W4klC
 rjEY71d/pQgUS+Yj6VMp6BMOGjGHMevkzpYuNfv84jE4Vrlv3UlZ/+9YE Q==;
X-CSE-ConnectionGUID: I1VeiJqnR7yHDGQ72yhOWw==
X-CSE-MsgGUID: mWsTcKapTri+aTOFprQflQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4912925"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4912925"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:47 -0800
X-CSE-ConnectionGUID: jJLLHmC3TZa4W69CWSdWyA==
X-CSE-MsgGUID: ng47sD6fSiSmxJpRF12tIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13769902"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:46 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:46 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:22:46 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.19)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kUneBQJT8rV5w3kJpSBmg3Dq+3ST1w4l+EZs/nhiugaDRkYngNUPiZRl8UneVnsL3C0KGC6Qs86iRIZIMwh/LGaBtmqo2ikmC2PrZ2X44fPk4mz/iF9gPF8hpyVef+oKBhIWG1W4L6ITXCaUYoQZu01p+qOQvjI4tST1oFovJvFZWCG9Dro7kmfPFJo6hj6fjemrUzzGOLpGoTwkrFDlESNuDB7NAjmh6XJG70vpbBHFb9cYNiU/acdyq5vZzEQgNS4cIVm4QcAYWZt+kA10gPLqJB2Yq+L9AeIeWHHEVQ54NrvtUrewUMvTdyGPFWXxRcTJbu0+56NorqL56Bd38w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eRPEQcHnRAKqmc9jeE63fPrsQc4V/pVIY1VpT7LwE1U=;
 b=vIJ8yGJAYmaL1GaNCaDOFxNh7bXfc+8u5xqf5uartLyXCINBmE3tFNSEbXRr8eVsuluL3Gc34tXqa2lHyHegMAfKTnwUmSvgJS5oIn6T/QJlq17wqqc9HtTjmEW2DDPUxT4bmnynNcmWO5fcjiLsCxOZtdMwWbOtML5w/LcqkR6NlIR+LnLdIlLs8B2bfxoYJk+7w/aZlg4RxV4oXSygI8MSlDrbK5+suWmuXOsxn0wDLDsSgVtq8n8oJ/V/YmmPLuDAoZX4n8GxJBfR96aIvao9ibG7j1KoBtIaigyGyBm/K/JYNscCwVptf9kE3QSWzJnxeRkcPi0IwgC5a2VH7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ5PPF56FDAD370.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::82a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 16:22:42 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:22:42 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v1 4/4] drm/xe/pf: Extract helper to reset VFs provisioning
Date: Tue,  1 Dec 2026 17:22:19 +0100
Message-Id: <20261201162219.22723-5-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201162219.22723-1-piotr.piorkowski@intel.com>
References: <20261201162219.22723-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1P191CA0001.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:800:1ba::11) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ5PPF56FDAD370:EE_
X-MS-Office365-Filtering-Correlation-Id: d748c685-c9c1-4f76-a47b-08df4fc7536f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261102123227099003|261021123027099003|261022105027099003|261021121427099003|261022075727099003|261009223027099003|18002099003|22082099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 2OGA07Bw5aOcsnScNt1q+BxliGFrelVqa5mKO5RDQBrI2hCncMQvqqPWZR0JUNHLY/cRbfMfjCpyPnb079IcTyen4sBEnVGhORPAP3ekOog3c7A8K7aquj9H6PA12XDZGSOE50rzwcYJ4qW98sK6W/eYh9mK0kpsxQWvWx8/biC+yaD5U+2l28+u6PDi1U68IJxkBH8RmRiPupnMUM0s5mq6qj+8jBVs8YxIt3WC/XLlX1BIFW3/+EVigvbsTWfW1RUqrB223qSHlomAcllXLYeeFXnR2wxw3ZMfRg6OTJ07nSpEOMpUNAsJtCg9GDsPxcuf+gYdKJE58UYeKckmEvto9eVuui8JknbeAO6rVllzxwZhiLfXVjChBmbgLh9KzzzKorUONB4SfiU3KMT+XI8ec0AW/h7Y574nKj2U77KLYOeNZ9laXAmSXS7sZMw5nZTSewsFg5RoaHa8EslH+3vXU/jcXognqTHvR5R4zrIdReAsfLav8Zq2hlFjSACZaTWr/ynCCny0vKJzwdNKxbH3yjc+cWTitXn/JOJ9GIEMNqBNJpJ+XFsKlg9NP1O3oolW9nf3yffS0Py5XeqrabJnDvIQumcc2G6hYrynK/NiZOLICJ4C1P42xpQtpl2b/IkcVDAghmw5JiLNfjC4xx0+kWEBuihBAmyRjDbSspw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261102123227099003)(261021123027099003)(261022105027099003)(261021121427099003)(261022075727099003)(261009223027099003)(18002099003)(22082099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SWxhY0lGMjR5cUxJREFZQVMydDlrTGF5RmZsQStxV3pFamhaOVUxaHNUQlJ6?=
 =?utf-8?B?akwrOVdSK2hqMnpqY1laZU1WZE9ab3ZHVDRSSmZmUGVZdVVXU2JueG1ENEFk?=
 =?utf-8?B?NlpUNUltM2haTnpUUE1mYm82NHkzSzAwMCtKSUhiQVJSWkNYS0poZXd1dG1Q?=
 =?utf-8?B?YWl4c3J4d215Z0VHcW80ZzBuYmJKYVorNTRVREJSOUpvN3lvamdBa09VVkNo?=
 =?utf-8?B?VS83V3RrT3dlTGRVZVZ2VUxOV0tqNmxTQnFlSnYyNzVXa0JDRDRjM1hnVUYx?=
 =?utf-8?B?Wk0wR1hZL2ZBM25zQ1NFUVhKMFMzYkU5d250aWFKN0xjbk51aUtaa0tLSzVP?=
 =?utf-8?B?azhPOUpldUZ0Tm9FN29rZG00eklQMFNDelRESEovOFB2emdZM1FBV2ZnZ2NQ?=
 =?utf-8?B?bUlNSWo5N2E1K01zQ0t2Q1dMbktxMkg5YkhaQTZaTVZRVlFJRGRIN3JmQTNS?=
 =?utf-8?B?T3A2YVNLV3c5ZjVoTE1DQ0Y2QTVGSERpODFQUCs2KzU5RkJrcjA5WmRiSS9v?=
 =?utf-8?B?NFlXblQwVXBVTDBWT3FGaXpKdmpicVhJNG5JeXM5UnNRMTNiMDIxdGFGb0Y2?=
 =?utf-8?B?OGk2czBLRWJqdHUvaE1iek5YT0xvc0FodGZQekg4d2dCd3M4QU1mZ3NZYmR2?=
 =?utf-8?B?NDZ6YndPNnFrUGVuNFNYZ24rdjhsaHAzQ2xRUnVURXZTRDhlbkpuSmx1M2x3?=
 =?utf-8?B?b1o3Nzd2QzVWRDYzcGtTZ01zYzlMaTJUWGFCVldONGNYaDRBb3UvekttTy9q?=
 =?utf-8?B?a2lnR3VxWjJGYlNSUkJyaTFYQ2gxak9Hc2IxNVE3TFBrRW5Jb0tNN2V0WHQ1?=
 =?utf-8?B?d2hOeForTE5mV1E4Mm43NFNiQnY1MjlpdWt6SCtxeG9vNjRkcnRCWGgzOWVh?=
 =?utf-8?B?bStuMUE5dWJWYUR3azBWNmZqZ29ZQkxHQmg0aWdVYWdRTU83OGk0dzJ4Rnhw?=
 =?utf-8?B?RHBKYXRsenM2MHErVXZMbEdIdlBSaEg0NjVpc0hUL0g2eXRoVHVncFZyNksx?=
 =?utf-8?B?clQ2UEFDY1ZzRUVqU3lmV2Y2K0liMkdaaFBZSUZqRk5yZWppOVp6eWUxMUt5?=
 =?utf-8?B?Y0JoeURpMUQ3UTNORnVPVFprdzc3cC9WNlE3QVlIN2U5K3FhUnRiMmxEa1JF?=
 =?utf-8?B?US9Gb1U2TG4zV1hMVTQyNFd6QmxqbjBuVkNMcDRlSGFabU9NelQ0dHFneGlk?=
 =?utf-8?B?TXc5c0x6RExyQzJmUFdBZmZpUzNEb0lIRWp6TUlvYVdlQ1FhZXdTbVBGSUE2?=
 =?utf-8?B?cE16YUQ2MU5qK0NsUGRMK3kzdUVXTG5aVjhTRm5wMkpoMWFKUVQxMkVvRkla?=
 =?utf-8?B?ckYvWTU5TEo3bUlNWk84TW5zT3pmNTlUbHVoUDFUZ09QTCsxangvSFhjVHdx?=
 =?utf-8?B?RmcyaXFEY1RXSEpEQ2w5OEtnNGRneTNpUHluSklGbUc0Q3g2ZU1laUtFcTlK?=
 =?utf-8?B?SUtvSldLZEhzd2diWTNjSGswdDFXYmNoTHNkNnAxOEE1ZEJkMWlLOWlXNjA3?=
 =?utf-8?B?ZUErek5UYnVFay9ZV3pOYkZ4WGs1Y2tkQVMwU0VaTS93cmtrVG5YQXhrb0dN?=
 =?utf-8?B?dkZqUzdKSXVxMXcwWHNFcm5UeERmMFFZTnl4SityRHdEKyt5SGpKOStZMFRx?=
 =?utf-8?B?bGlyZWpqcTZVcUdVKzJjajh4TC85clZnS0NoUnZXa3ZGU1VOUksvV1FmN2F5?=
 =?utf-8?B?TXRLa040UkFtOGRZUW51Zk9IaDRmbm40bjlKcS93cUZTalVNWFdybk5IL25F?=
 =?utf-8?B?WWhsaFR0VDdtT09UZERnS1NHWGxlcTZRVlg0UHlHVjBCK1VEaVZQOEp2NE15?=
 =?utf-8?B?ZW0zb1dqNEwyL3RpUU5LcTUwZ2FWdmJQQ05aQnJ3ZVBSTGZBYld4ejNKS3Vw?=
 =?utf-8?B?VURZTnI4ZkxRVVltOWJLWExJeWVjVmhzQVdIcUVEM2xUVmo2MVRYMGlSVmg2?=
 =?utf-8?B?VXE3RmszUFB1MDgvVDQyY1BaZWhQNG52dzRiN1RFNnNPaEE3Q0lEWnUzU0p1?=
 =?utf-8?B?cXd4SnRsZExwTzMwMGY2MVRWTTdqTkwvelEybU1CTlU4SU1UMjNKMW5leE12?=
 =?utf-8?B?ZkZSbXNQSm5TTC9zeGRib1RJdjhraHhUbDdSZisvTHdCM3lvSms1WStlMlZW?=
 =?utf-8?B?dm1rZFVCOGgydVliUzNFY1J0WExrT1BDa2w2UkFsZzlrY1orYmVyK2FES2Fj?=
 =?utf-8?B?eFdadGRQZmRPbUkzQWZrMm53dngvT1hGV1IreGhqT2pHTnBqYXhCVFNyWHdp?=
 =?utf-8?B?SlJ3aTYyWDNjVzFOWWljeWhNeTB6ZmdYKzFCQmhudWVZMzMrcG14QkJwNUVo?=
 =?utf-8?B?MUtUMWxjVk9CWjg1U3k2cWxIelpmODUzZ2tkWk1LV0hJaUpGQnU4eDhKc2FQ?=
 =?utf-8?Q?4tdiZQRkstUCIfuI=3D?=
X-Exchange-RoutingPolicyChecked: MlouF4QK0cnRaqB5jK/KE8331vm8n0Lk3oAd8Miu6KbSUqULmlXT0aXsNjyPVrtaU269A+ptMbqEdo9pGP8spWdtAsNsgGewBsKcrMKAjJOchKiQy8XVtTXuntVdz/3risz9Ol6bvfpwBKCu4xOgTKqUteSDhBanYQWjHOM5uQRZK+tNDjmwKxULe5TgEh6KND2qFgUPY3yBVBuqIgnOWEtR8Goc+k3Q8V+65541VwVuLrmgoNitIoeIQjMvJ6xmO807rHQpbI1AbUvL8hG82bUgBoioE26syPIzYxF6jE9LkiAgnTsfM6eDUUUr6SkiCKI2laIC9kM0D4JE9vrtlA==
X-MS-Exchange-CrossTenant-Network-Message-Id: d748c685-c9c1-4f76-a47b-08df4fc7536f
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:22:42.7734 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vrMT5kOUtXUgIJF+crEHtJHzK4Hp6O+IHFNH7oSvSJpz87XBnlrVSUUUSYaibC262Z2hQaQ91xclpzhAokjd2hdMwB4CuARIOXeng5P2gaQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF56FDAD370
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Move the code that releases the VFs provisioning and restores the PF
default configuration, done when changing to the auto mode, into a
separate helper, as we will need it also to start VFs provisioning
using the VGPU profile from the same clean state.

Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c | 24 ++++++++++++++--------
 1 file changed, 15 insertions(+), 9 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 598fd77c230f6..0ad1b51142f6b 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -154,6 +154,20 @@ int xe_sriov_pf_reprovision_default(struct xe_device *xe)
 	return pf_reprovision_default(xe);
 }
 
+static int pf_reset_provisioning(struct xe_device *xe)
+{
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	if (xe_sriov_pf_num_vfs(xe)) {
+		xe_sriov_dbg(xe, "can't reset provisioning: VFs must be disabled!\n");
+		return -EBUSY;
+	}
+	pf_unprovision_all_vfs(xe);
+
+	/* custom PF EQ/PT/sched_if_idle would block fair VF scheduling */
+	return pf_reprovision_default(xe);
+}
+
 static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode, void *who)
 {
 	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
@@ -164,15 +178,7 @@ static int pf_change_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode
 	if (mode == XE_SRIOV_PROVISIONING_MODE_AUTO) {
 		int err;
 
-		if (xe_sriov_pf_num_vfs(xe)) {
-			xe_sriov_dbg(xe, "can't restore %s: VFs must be disabled!\n",
-				     mode_to_string(mode));
-			return -EBUSY;
-		}
-		pf_unprovision_all_vfs(xe);
-
-		/* custom PF EQ/PT/sched_if_idle would block fair VF scheduling */
-		err = pf_reprovision_default(xe);
+		err = pf_reset_provisioning(xe);
 		if (err)
 			return err;
 	}
-- 
2.34.1

