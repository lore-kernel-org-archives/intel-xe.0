Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8349606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:58:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=P6+A5qN0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C21010E0DD;
	Mon, 21 Dec 2026 14:58:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 845EE10E0DD
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:58:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797865086; x=1829401086;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=GkCYaDynZkLtECRJcCsfdIoeDcZIriSeD4Q94W3/pqw=;
 b=P6+A5qN0tXVWR8J8qNX4xmWh9D/q4/PpMPBDq376JeTmYXBroCnR/1my
 yXWS4L4b+NhhvvtgO9Mj5qKRxoO2yMbMBzSNada897iZz/jxqLjJzMUyM
 q+FRxJ542F0iYz4emCofk2v5WxpkX3YNEWgOlqEvQjBhu9g8rT5IpsaoX
 1NIrNjbtilLSpqwP8ecGYcGgfnCNXJ/1wFKLh2EDrNlS7Pr7ZiNfmQlT6
 3l3/YslHnB4mB1Mvd45hFV+qj7OjMVA3+DrTcWk/FYeFyuIEZUTtQm2b9
 MaovQFrqx/dbvk6ztLz0mlnTMo/z5dUCQ+rxaXLK8MH5mkQlV2RAFaYh9 Q==;
X-CSE-ConnectionGUID: 9QAP3hCdSICC5ZDUOmSdHg==
X-CSE-MsgGUID: XXL/wXF7RVOBSBGgI9mpSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6980265"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6980265"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:58:06 -0800
X-CSE-ConnectionGUID: BK8+rS8uQLmryM8ktocFtQ==
X-CSE-MsgGUID: 6TIsiBNyRSCwuX5Z6BZ/2g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18846376"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:58:06 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:58:05 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:58:05 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.42) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:58:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JLK5vIBGHTc2Orjogk0YPixuJMG89iq/cs2V6l1DkueyXdAELRXKW9+nQuaY6zmMFlNp5GWZjmcn+f0lCUHPPJBqvaTlVmbAgHe33XoV2wp5pyOy3x6s8wjVp63Wyy8p1vcmgGyZDJylEOA2Bj64Iz8tnCiAigvGCaLLVuTq8Y5U6Jw/+FPIROBW7TNux9vRk0RJuL9gAUpkGwq+/95vEu/uVUAbhNT/Y/mZn0CkNXK6pFUEcsMA7gRlDuJpvYsHsnk/x+Kaoz8MCoJpNCAuaEjoe9ioOPYsjqJG2JklxVdZQXd14YV1wYzwlcqkja72TttvhA5qdD1vvGSuXr6tRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GkCYaDynZkLtECRJcCsfdIoeDcZIriSeD4Q94W3/pqw=;
 b=lgvFIgWe/4xSxIeFS931ECh19wy6t9ncHNnubvaQc0ZzBLXh0ZU1F8WbcpUbFZSZ7fmd7rDv6E1asEPkHO1K9pnW7xnVU57j3XedXxLvEvHbB8I2rLdT0HWjYoiln0v+0vdWm7AVRY0bUEOOeBwFgjKOVEi18x6ZBLsu1hYZvhxaLmhTIYzCwS/qfTrIWhlK6/GcgRCpHaKs3VE4gnzF8rJ9G0V5Y6pagM7/xIWnAtetrrA9EGZO9eCR6FTkx08vnxibM0mPsQ4/EfintghO8jICMCXjJgKheSell2SQ5fDka14Pm0lGzh8ywFPeSeDWH7xVbv38PDuJmsCpLbBusw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS7PR11MB6295.namprd11.prod.outlook.com (2603:10b6:8:95::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 14:58:00 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 14:58:00 +0000
Date: Mon, 21 Dec 2026 15:57:55 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v3 13/13] drm/xe/vf: Report page retirement status to the
 PF
Message-ID: <20261221145755.fqwqxeorcfrynblq@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-14-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219153903.359273-14-lukasz.laguna@intel.com>
X-ClientProxiedBy: TL0P290CA0010.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::14) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS7PR11MB6295:EE_
X-MS-Office365-Filtering-Correlation-Id: b39013cd-69e7-4bb9-959c-08df5f72ce52
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|261026140227099003|261021123027099003|261022105027099003|261028144727099003|261026121527099003|261021121427099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: ys5+HsMG0YMCIMue9WI5IGkWsgECvoW1tiygHVFuhwDqbmK8ovdqD7XY3Iuvx5ul+xSARiD9i+l+LR5sQ0qmRAckxw7V1N/JTUrhellgC5bR/zLsdlgMI7ziMHnxrDH3/t2QoAc55xMjU4ugVPdxkyEVJYP0Depq2yiYfJ55cbC0F0FC/IRYSkDsXoNxGOpT3rHDbJ1oPxJsxTqX8p1+8+D4l3aq8m114yXti1q5lPegVqrgykdnvDycW5ZWoJ9cpBollfnO+WQksya7r9Xf2eqB+lIeH7R1ei8/Xv1x8RCo1ynGjRJM+GqF6Z/dLtTRW/DG9hCtPBfMv6HSjTlwpJ926qepoaRyXlvTUF6NQM7yfRudHnIaw7o0icIauU2hcZPazjDNKIv8Glg8/n1uC0/ZizHx79BJMp97/Y43Md0yiYeBfKuMJ8guwmW51pXT65ln6JTGJ9d+hgpib7C4dT32s2fSf7Empo3wzmMKsrfL+mHjlejDPihvx0nfI2D8kG/UhcjctX3OZ+g5v+h0in5brZk3CBrlyEwg2NXpS1V/Kip/xeS/QJlyicDSBBrBP8yGDO6bWXttxaMYD6eXXaQLMo5kV+jV+0T2o+JGxYzjOdeuhpEMZkKwOPjwoyGb7ymvHKjlYMRp8C1iLW6ZmJtGpB/9z1ZJYkRRCZDDKpw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(261026140227099003)(261021123027099003)(261022105027099003)(261028144727099003)(261026121527099003)(261021121427099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Skg1czVad3R4SkdxRGNReDJleGtSdWlqZCtoMm5pUi9lM3E5ajlyWldrbW1p?=
 =?utf-8?B?UTVWb0Q5b0JKYmd1SXdBRnRTMFFST3dYYW0xb2liUHlEdnFjbnhwNGo3SmtQ?=
 =?utf-8?B?ZzNJQWMwSlI3dWl0ejdIWmh5cVdmSkV6akxHbDRMQVdoM095VUhmVE83WnlT?=
 =?utf-8?B?a2xrbHMxb1M5bHU0N0RHRFJ5RUx6cWRObGMybElEeEtrMVZtaWtsTFN2SHN2?=
 =?utf-8?B?alV2ZmNrZEZ2Tm11MnAwc0RSWm9iZGJDTStLWWpZUDI1NGJBTDFHdEhwT2Yz?=
 =?utf-8?B?QnNzK0toY1BVMDhYdVBNcWcxMEt6R2lFbWp3U2dtWnNhK3Fnem5xZS9kOFVB?=
 =?utf-8?B?MVBTUGlrU0FKZ3RVRGVlNUg3WmFYZndNczBRNHQ0cERMOUtPMWFPSjVDUzhE?=
 =?utf-8?B?MlAzM2FMUWc4aDh6OHcyWHczcTRSRCs4eGdXTkJ0NzNtMStTOVVCNWpjY3pa?=
 =?utf-8?B?dzAxTW00QlByUS9nQm5LRVJBV2VncFp5bmRIVFNuV1lCSHN3dmFJcEhSY2dU?=
 =?utf-8?B?YWxJSWo2ZDRxQ0hDbE1hL1V1Vy9nNG1uQjcwSWdJMGJnVGdIQ1U5SjAya0pJ?=
 =?utf-8?B?ZHZSaGYzRkpURjNBQmQ1NzAwbTJibFVvY3Uwai9YVlZUNUN4d1MwbFJJcFhz?=
 =?utf-8?B?akNxYUZCcHNNb1JvNEJOdWNDVng0WG9DVGVKMUFVamJQK1lpM2crNERpd294?=
 =?utf-8?B?aVNNMzdNMmlKdUo2STVGOUJhRjRnTGtXeWlIVXJrYWRvZFFmMGVOaGRYcGEx?=
 =?utf-8?B?UGhaa2MzaGE2T3RGUjdReHNKYXZsbXdTSUg3N2o3WGVTKzJPeS9nR2VYZW5Q?=
 =?utf-8?B?S1hZbUswdXRGMjNUa3dBeDVtcExLQVprWnpoK3ZvSHBKNXV0U1FhNlVPTlVa?=
 =?utf-8?B?cE1TTUxwdDJuaVJOUVpUSUFOUHQvUWw2eEx6ajZHeWhlTitwdWJWWFRkdHll?=
 =?utf-8?B?NzBWSXFVV3hVaGhBZ1Z4V1RTa0ZpS2dVbWxvZE44TGpINHJWY1NGcmR6TzRm?=
 =?utf-8?B?QTJWWWNuVVIrUXpwU0lUVExxV1RIcG5QME5HOGpxbndXcGQwNmxpQTliQkV0?=
 =?utf-8?B?TkF6b3l4WnNJMnEza29MUGVtWHVSVnNGTlNUQXdoQ01jcjV2YlhvQ1VnV2ZW?=
 =?utf-8?B?TTFOQ04wSnlKbXJNTlBOV0VMZ2VtVkpTTHNPYnlHUmF0QUU4NVlZOTdONVdW?=
 =?utf-8?B?TTIwSGdkQkxLaytybVVEVVJIOVJhYzJMWWt2eGIvU3k5U3NyM2NLYXFNRmpZ?=
 =?utf-8?B?Z2hEalkwb3A0VUN4UVNSYnkwbnNyU2ZmMFE2QlZJOWphaFIwNkk3OW1qSTRX?=
 =?utf-8?B?Z3MrSGFyRGFJOEoySFQ0N2xxSUdYdUZKN2ZCV3BuQW84OWhMeVUzNlFqYkho?=
 =?utf-8?B?RVJqZXd1NzBVRFpKNk1Xb0E4YTBwaDF2Zk5DR3EveWtKQVIrNE56UmhmNm5n?=
 =?utf-8?B?MjlwenhpYmxJbmpRQTZJc0JPWFQ5NFN6bXU1S3B5RUduYlRURHZiWXB3Uitw?=
 =?utf-8?B?QklWRkJZTU9WZXdsanlRYkRDMFZpWVFFMENkK3hlRXkzbGRnYTNDZG83a0lL?=
 =?utf-8?B?L2hFWkcrb1dBNkR1Wk4ydngwaGo1RU5XZ1RZSzZWVFR2OHpnejhuOVY1MFVR?=
 =?utf-8?B?TTZydlRENzZodU1ybGFVZExXdUlnQmo2UmpOVFFNSnJZZ2svNEpYWmo3VkMw?=
 =?utf-8?B?M0loTmZqV0M3OXU3Mkt6WHlkaVlaUmlWMmxhZHFiRHJGWW9YeDQyNVhTTlUx?=
 =?utf-8?B?ZVR0QnExMlk2UDg5encyQ1R4TldLRkNwdDZJb1BZQ2MvVExjVU9ET2ttZU1t?=
 =?utf-8?B?NnVVM0RPOFI0ampPb29sVGdRT1duS2hBZmNKWTdhZ2VLNFZFQVNBUUYwMkg4?=
 =?utf-8?B?L1dHM1NhOWh3MXd1ckNOcEZJTmE0dzh2MEFHLzhXblJsMmwzU1ZiK2JyN0x6?=
 =?utf-8?B?a0xsOENRZEhVVXRwREpFUXRXdEgzUm1aTzRMNUpMMEVQenY0VmJaR3ExS0c2?=
 =?utf-8?B?a2FhTlNmS0wvTU5iUVM2djJ5MDRXRVUxSWkxa2NCWkh6VWJ0OUN6eEp6N2JK?=
 =?utf-8?B?QjNtZ3pUUFBZSGZ4eHBZeE1YOVg0NlNLMlVUNjlXdlB4T3RsdVJKSkEyNnFM?=
 =?utf-8?B?dmIyRjFZbFMrV1F5SW5NTUlCaGg2WVI4dFNML3g3U2hiZ3ZSSXZCZEJ0cGh5?=
 =?utf-8?B?UmVnUlRxM0VneHp0a0JBalFRMWlvRnpMOVdVRzlzODlSUlpVajBvSzhEOGFI?=
 =?utf-8?B?ZEFBOXVJQ2ZTMTVFWWFyUjVPMXZjYW9rekVUZnNDQUpqSlRiS2FJNlUvZHZY?=
 =?utf-8?B?dTFEMGptRzNxVjloUHNRVXhWZU43YkJSUkxjcHdpckhTb25JNUZzLzVybm5v?=
 =?utf-8?Q?0da+pnVqSDseSet4=3D?=
X-Exchange-RoutingPolicyChecked: ndtOszxBqr0qS+AyLyMLZq6kjSYiwXZFaKaBSSy9CN/P8Uz/B8CeO8obyXOoC8iI7U0Eaq95vIQZXjuMmQWLXu8ex37GtKh/uewSRRGo7Wctn4FnmiricHBAKD6qeOWxncb81cC1uCUr1/cuuYxIA+ch8Li3crWd6B8xj7/a7dNHs2AtPCCD5SH1et/5C7CRJM2CzW7JC0k2g8hLW8puHqD0cgYeuhBxAY8hcsqzJ359b2blCW4ayLwad9wuNMlSimWnRREDDQCD0E4XMcPBAKG6TpD0T0A2KzqfkPWDNXlBIXN99qivLRJBh1GmsweSlV1bXXxVeYd0rafKUtiHcg==
X-MS-Exchange-CrossTenant-Network-Message-Id: b39013cd-69e7-4bb9-959c-08df5f72ce52
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:58:00.3666 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xeuc2EeAql6gridsCK53803JgMBpsXjWi825wkFC8mciS3hTInmSLcdtPR+1tvnSzX8ClCtjGok2tn1PFhUX7Fq/lewttFc9I9UJaiWDtdw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6295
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on sob [2026-gru-19 16:39:00 +0100]:
> At init, the VF reserves the bad pages received from the PF, but the PF
> never learns which of them could not be reserved.
> 
> Add a helper to send VF2PF_PAGE_OFFLINE_DONE and use it after the query
> to report each page that failed to be retired. Pages that were reserved
> are not reported, as the PF treats them as retired unless told otherwise.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 43 +++++++++++++++++--
>  1 file changed, 40 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> index f5ea5b4e42d4..2f65905ba17b 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -68,6 +68,39 @@ static int vf_restore_bad_page(struct xe_tile *tile, u32 pfn)
>  	return err;
>  }
>  
> +/* Return: 0 on success or a negative error code on failure. */
> +static int vf_send_page_offline_done(struct xe_gt *gt, u32 pfn, u32 status)
> +{
> +	u32 msg[VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN];
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	/* this is part of the 1.1 PF/VF ABI */
> +	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 1))
> +		return -ENOPKG;
> +
> +	msg[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		 FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_EVENT) |
> +		 FIELD_PREP(GUC_HXG_EVENT_MSG_0_ACTION,
> +			    GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE) |
> +		 FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS, status);
> +	msg[1] = FIELD_PREP(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN, pfn);
> +
> +	return xe_guc_relay_send_to_pf(&gt->uc.guc.relay, msg, ARRAY_SIZE(msg), NULL, 0);
> +}
> +
> +static void vf_report_page_offline_done(struct xe_gt *gt, u32 pfn, u32 status)
> +{
> +	int err;
> +
> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
> +
> +	err = vf_send_page_offline_done(gt, pfn, status);
> +	if (unlikely(err))
> +		xe_gt_sriov_notice(gt, "Failed to report page %#x status %u (%pe)\n",
> +				   pfn, status, ERR_PTR(err));
> +}
> +
>  /* Return: 0 on success or a negative error code on failure. */
>  static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>  {
> @@ -79,7 +112,7 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>  	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>  	u32 count, remaining, num, i;
>  	u32 start = 0;
> -	int ret;
> +	int ret, err;
>  
>  	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>  	xe_gt_assert(gt, limit);
> @@ -122,8 +155,12 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>  		if (unlikely(!vf_is_valid_pfn(tile, pfns[i])))
>  			return -ERANGE;
>  
> -	for (i = 0; i < num; i++)
> -		vf_reserve_bad_page(tile, pfns[i]);
> +	for (i = 0; i < num; i++) {
> +		err = vf_reserve_bad_page(tile, pfns[i]);
> +		if (err)
> +			vf_report_page_offline_done(gt, pfns[i],
> +						    GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED);
> +	}
>  
>  	if (remaining) {
>  		/* PF must make progress, otherwise we would loop forever */


LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> -- 
> 2.43.0
> 

-- 
