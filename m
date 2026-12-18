Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F07D606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 14:11:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndQLKUB7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 63F6510F1AB;
	Fri, 18 Dec 2026 14:11:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 06F9D10F1AB
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 14:11:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797603086; x=1829139086;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=wa16e0zenZHGDOInuhObGlBQ9CLuKYGKRrxRWZt0bEs=;
 b=ndQLKUB7vpC34vXMTaDuQcZZ79h89Nr6xsaOdCIpUpuJbo95vrWcyYDy
 8oYR4rsf+3nsjnk021XM9aczt8mDgCH/WPmpYFhiOS1k0ywkq4x23Gmo2
 ya4QGP6kyPzukOH8ooWsukv6JV9V1c71whKWKodq4m7JmyHlS4hEEaxJ8
 +1drtwkaMR/C9cwRDdUF+VqiWiah6hzcUezVclbPANh23/zBk5ozs0tI+
 RfGZj5rJnbVJedXfoL+zGZnUjAcTGrZ3cfxhTt9KoL/Amwp1Q/oleTutm
 emRL4rsMOEuNSGkWQA6jd/c+0+Ws7+D66hWJVWo6K87sGfPjQukO/SNnW w==;
X-CSE-ConnectionGUID: wSpCZnpURM2bxsDkue/u7A==
X-CSE-MsgGUID: 2cWURdmISDeZrqqB/0rFXg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6804698"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6804698"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:11:25 -0800
X-CSE-ConnectionGUID: nbl8KJPRQmmVBDDHXCF0Rg==
X-CSE-MsgGUID: OHroGoEWSOSklCBsSNGNIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17777056"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 06:11:25 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:11:25 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 06:11:25 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.71) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 06:11:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=JlkOEKInvxDWQ5ymM07igsd4a2paNgcvmDKERr0B71kZFqudSPZMVvi7s7WG22ip3h+vFy79utbc4r2kRBstIlgHG5aJ/tQ33p/VHi5MkxZG7Ijrtg9YFaSUeXAXzuklARV36BsrryA9BBvN9ar6E4b5SJ4p4c9kfujXMCEjh3RneUxy27DKmDjy+uUqSul0weOS4In68aRY5xPR9hu2me4O0GYgASXjKlogYNvxIT+AuoC45HwI7sxPvwVf4hMBFSZs+tgTB0CxB3OW0s3djnqv5Hd/FNfDuzEeHPnxl+nEA6gsBknf1z4FeUBXJfsFVC4Ni8DmlbIAbunMK+2dUg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wa16e0zenZHGDOInuhObGlBQ9CLuKYGKRrxRWZt0bEs=;
 b=WttSJUXxXmgrGohJilNZDbiBv6SHOMTtDUupz8Yiu3LOJGGQa6jpux0TMQLZXCiOcf0rBQRADVpfhO/+iMJn5nYs/68IheXzogMv4d60k8ig7dc7E0yP1SEdE0cD09DXWNAjoMHLpmxnK9OE59I5eQjSL3SomlWEKG0Jx4B77S0W07ktrIz7D8pJkH991POtTEJgDUaXhxfp5ZBLj6O4TbOX/uVpwHeSR/DNYtAeKtUA7BmnpCLUfBNZ3b9P8p2mK4GqPIYMjh50giXqWBLlg4qRP8MdTHcO00QfQXZfPS1IAQC6YbFy2RgFQTcuY2PU9el1pjIdRM1p5Gm2W+CWzw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV3PR11MB8531.namprd11.prod.outlook.com (2603:10b6:408:1b6::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 14:11:19 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 14:11:18 +0000
Date: Fri, 18 Dec 2026 15:11:13 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 9/9] drm/xe/vf: Report page retirement status to the PF
Message-ID: <20261218141113.qbxzamszwczdx2bv@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-10-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261217164428.4126895-10-lukasz.laguna@intel.com>
X-ClientProxiedBy: DU2PR04CA0252.eurprd04.prod.outlook.com
 (2603:10a6:10:28e::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV3PR11MB8531:EE_
X-MS-Office365-Filtering-Correlation-Id: 195d6ee1-96c5-47f8-6790-08df5d10c929
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|4143699003|11063799006|56012099006|6133799003|3023799007|18002099003|22082099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: KniOV1gqyKzNW1KK39yAJIoHxyuv3Aj4eAc0g3U2KgDyVtxafSWQ7zQVfCBcMrNDZvYi3iS+JAx6eya+XoOS4jce2gZIOnkrSinp4v1RbhKKdbxJLUXggpKqa3dEBzba1Ie1wmkbRuND9kGxXg1AmLSy7eLHgcUjpB29dg8bsmHmnnAtw8LttB3N/bvwu97Df9aK9yHnW+NYqJrqAUJXVPTFhnFrur0ygWQQdjPJ8PqvX4BsYTRoZXhxp8gjb+EYysABbcNVMmrrMvkf1Mk9w0OCPJQxT4hzP6AcpL4JTMoe081+jhSPlHG61PGbg48IL8EOp984ObheM8RRf7EHB/QM3WeFa3nckrsOiBRF5n1CDEv1uAe2UT+3FiFpN3Gv6QoHvWJE893DdK10HCc7VLNISydX2pwTfjNu36FWFj02F46hQ8yFwC+BqdU2kwI7ZFQH8lHthWQzo7C1kfT8Tw/ke3xpcO9KyaUiVhGb5Bkizwc8x9pScK1am9PDfQ5Wu4ExjMRbux+p9br/Db2FVumZGI85UlVGLdLFF+G5XkC21ChJuX4Wobu0CwHv+106v9vhfS2Jf2QrTqFRQDgS7KD7wFXfcQ21S8re0+ItLZBMl6N/6vboWt/J7ZdMGMHAzWujN4JnobC2x59GEZFXpGjRJLeBDKOuEfIj2X/lxNU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(11063799006)(56012099006)(6133799003)(3023799007)(18002099003)(22082099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?LzJtRmYwWjRPdEtVVGVmc0hWaGdaWURYNTFQbGFNSDRZbFhHb01NSVJRNmxm?=
 =?utf-8?B?SnNpenE2bVZuZFp5cXh0OHV1YnVqaGI3blNjeDdld3FZazVhNENpQXlkcEhX?=
 =?utf-8?B?bWlubnVnem1BRUE0Rk5tV1pyOFNHWmV4b1RPc3dIa2x2MExscHhDWUR4ZStv?=
 =?utf-8?B?RDdDdkUxYUpzdEtqQ0d5SDJadmZyWnpRTXZSVUs1cGFXajV4NmRPZjR3V0dt?=
 =?utf-8?B?VlAxU2g0alE4VDh4cldOVlBsbVFWYzhDOXhESmpvakFnY0hUN0VicXpoUU9F?=
 =?utf-8?B?TU1ycVJFSXNrbDFUc0llMDBRYzh2bXVIM0Zqa1NtUXBkSXZITEdzTGhFU3Iw?=
 =?utf-8?B?RUJzSnUzWWNoSWNHYmxZSGU2WUF4eGdBMjQ1ZDdXL3B5dkNadWY1ckFkd0Zj?=
 =?utf-8?B?THIyd1E4TFM3WTZ4cmNmUzFTTDAxaE9jWkk1cHJFd244SnNnMVQxYXBLQ1dR?=
 =?utf-8?B?SFlUWXpMa051YityTlVDaXpMK0xUYW53dmVLVkpDSFVTbUpnY3ZabDR2V0Zv?=
 =?utf-8?B?MTRKWnNWYnlQaFdPNTRBc1MyZXVQQmZyVzUrd1JDTnBEWkEwdk5LbjlyOGNM?=
 =?utf-8?B?MWZJcGlmZ256YmMzeWxuMDdNQnNlbGRFZjlPdTdlK2ZBbnNOeTVMVmp2d3Zx?=
 =?utf-8?B?OW5aMkp1em9IS1Z2dVczZitMVmxzQjhxTldPdmRvYy9HTTRseHdnZ3pWeFU5?=
 =?utf-8?B?QXhiWEpwVkduUkpURjNJbGRsVUNZMlQ2RFlkaTFmZElTMFpoekhBaWFmc0hB?=
 =?utf-8?B?cWRNSUdsWDA4VTMxM3lDb1Z2TXVLRC9BMklXaWd6Yld6bDBUQ0hKNzcvN1BB?=
 =?utf-8?B?eGhUVmg3cXByVFdqU0R0R2ZocHNwV2ZNcTV1UWh3dEphMGtENjI5TDZWRlho?=
 =?utf-8?B?WENxRFZnU0x0T1RIaXBaaUUzVkthTVpVR2lQdXlKRlNzV0tzOU1VaHYwcW5T?=
 =?utf-8?B?aFJwdWkvMlk4aGpxUzRLZzIvTnN0Y1VYQVk3Y1pZS2NiR3ovTWNUR1RNWjNi?=
 =?utf-8?B?ZUZLaEpQTmhYUDF1NHl3eGNUWFV0WnpMckFYLy91U0JmaTZ0eGRMSVEwODUx?=
 =?utf-8?B?MHhFaGEvV296dUZzR1JqVno0S1M2SDlQMEdCY01LeFprWVVvSHVMT3loRHNk?=
 =?utf-8?B?M2dnMTFvenBhZkt3aVJKUDBoQUE5N2UzQ2c5eTd6clNxVHp3ZWdXL3pNY1Bq?=
 =?utf-8?B?d2lZVGFZN2I5aEkybFh3aFcxVWFuOHNxSGFWREpZMjZrN0FtZzE2a0hwN2tN?=
 =?utf-8?B?SXJuS1dpM25ITUVEOVNXUVg5Z2h2YjNCZU8zdmZTR3RvaFFicUtvM3lKWWlG?=
 =?utf-8?B?WFQ5ZGpXcG1RZVNUMzdYQlhjVUlYZ0Z6VkFQUnE1QXRUWFdrdGx6clFyWFpQ?=
 =?utf-8?B?WnA0RzgrWnZzdWl4YjNoNmpOMi9Tak9CYmR4RDE1Q2R1TUcxYUVxcUlmU0VI?=
 =?utf-8?B?WGxDd1JLUGxmeGJkZmNvUzYva0JycmxqWjN2ZXlHNXpUWk1zcHQ4dHNaNDBx?=
 =?utf-8?B?RHlLQ2tTdlhPUGJyVnlwbnpFQVJnRGdlL2NXZE9UbTBSck9NOXNXc21pS1By?=
 =?utf-8?B?NEliT2kzbU5oaXlqSHBjMHJqVmR2dEh2MUZYMTQ3K2p3Nm5zQktWKzQvRFM5?=
 =?utf-8?B?UzkwYVpNYzRicTkwQk4wQzhFd2Q2WmNIMHpzM0RMalJTRDhnUjltV3phL2Uy?=
 =?utf-8?B?QnFmQnJlRVFGQWkza1JIc0M3T1Zoa29NRDhBYUpvV3BOS0c5dlNIa3ZIN0t6?=
 =?utf-8?B?QysrbUdTaCs3dUowNlNFN0IvWWJLSE1meG14STdsc1Bqc2NlTk82MHdCVytU?=
 =?utf-8?B?M3NCdnk2cnF0NGRseVNWU3JvY0E0K2RRZHRBSldTakg3djIva0orcUIvS0xD?=
 =?utf-8?B?cG8wTDdhcC8zZGQ1dTVMOU45WE95bjdvdUNTSXFXQ0VCQlg0WStqZllZeVZu?=
 =?utf-8?B?YklPTVVDWFduVTlMVGk5aStoRDd5Ymo5eXFOUkhpYk82eEg5ZE5INS9pZExk?=
 =?utf-8?B?a3lCellXbHNrQjZGaW44cHFValZ3UWptQ1JCT05CYmI3WDJ1RStYNU9YNUN1?=
 =?utf-8?B?TWxISWEvS2NkZFVBV3JFTjZVR0tpK3dNcnI5RE5UenI2QTQ3Z2JiaWdwWDhh?=
 =?utf-8?B?dGh2ZXM2a2pIUTV4c0x2cjRGRnJka3hvTzNXOGJlVzlVMjhQY3lGSlA2M3Rk?=
 =?utf-8?B?cWVud05kckFTYjUyNnBXSGVjQ3JMU1VGbll1ZUZmQWdvWVp2RFNVdG94bUV4?=
 =?utf-8?B?djZqLzZTQURDWW1lRndwSWVXYUFLZkI0cnJwbHJaREpLQmlyQ1BwZ0dxZ2kz?=
 =?utf-8?B?Tkg1cS9DZDRFRmVxcE1sVzY1cWVDSHpBZm1qdjhENDBDM1F6Zml0NTYyQ1Az?=
 =?utf-8?Q?mDQUP7fnB5DlN/CM=3D?=
X-Exchange-RoutingPolicyChecked: hRo4L0nMqpZCjrbmhWMecTS1oazj1Z4jTzFwq8LPVb7BuONf5nolVMbzj1qXS8x8fLcBGXYbH0gOJVyXuYbE4VldAHVtdeOyoZVvENFQyor6E2i0zy6oBbjzVVnN2BGNVYgSsA094WAHYDatgYvwm8blJfkEbr7EShzWukfTg70jsoD8bvCZlmscJnLsFKdO9MRORLUEzJJOjyURpWJgrlK2Ft/6HFqAw8OeMHlQUV2CEFfKaQTsl3Gnl0F4eoDecDcADlYjBMCYE4XxEaHMY/QABHuHRwInTXtq5ZyjgZ9Hys2AkF7wwZkSJNU8P5eRnuWPmWn9OvrwLqQhsLjHdQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 195d6ee1-96c5-47f8-6790-08df5d10c929
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 14:11:18.7609 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zcsHnyve8j6ZTC1t8AVSR1wlOD16OlN6GyyS41Bn3MqeV9SIcGHau94HzuNZmIGeCNEkKeP+VsWK8l//GpKlA2NXiOZuG4598cpNZDfFrRM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8531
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:12 +0100]:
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
> index cf8817e8ca2d..975ae7f246c4 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -49,6 +49,39 @@ static int vf_reserve_bad_page(struct xe_tile *tile, u32 pfn)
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
> @@ -60,7 +93,7 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>  	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>  	u32 count, remaining, num, i;
>  	u32 start = 0;
> -	int ret;
> +	int ret, err;
>  
>  	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>  	xe_gt_assert(gt, limit);
> @@ -99,8 +132,12 @@ static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>  	if (unlikely((u64)start + num + remaining > max_pages))
>  		return -EPROTO;
>  
> -	for (i = 0; i < num; i++)
> -		vf_reserve_bad_page(tile, pfns[i]);
> +	for (i = 0; i < num; i++) {
> +		err = vf_reserve_bad_page(tile, pfns[i]);
> +		if (err)
> +			vf_report_page_offline_done(gt, pfns[i],
> +						    GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED);
> +	}

Nit: if vf_reserve_bad_page() returns -ERANGE (PF sent a PFN outside of the VF's
LMEM range), should we treat it as a protocol error (-EPROTO) or just skip
reporting, rather than sending VF2PF_PAGE_OFFLINE_DONE(FAILED) back for an
out-of-bounds PFN? (Same question for PF2VF_OFFLINE_PAGE in patch 7: should
out-of-range PFN return -ERANGE failure instead of SUCCESS + STATUS_FAILED?)

Also, please consider adding KUnit tests for the multi-chunk query loop and
PF2VF_OFFLINE_PAGE request validation.

Thanks,
Piotr
>  
>  	if (remaining) {
>  		/* PF must make progress, otherwise we would loop forever */
> -- 
> 2.43.0
> 

-- 
