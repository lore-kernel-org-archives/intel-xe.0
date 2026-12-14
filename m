Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A46AE606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 10:40:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WL2iyuAZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5E67F10E6B5;
	Mon, 14 Dec 2026 10:39:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6DF3B10E6B5
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 10:39:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797244792; x=1828780792;
 h=message-id:date:subject:to:references:from:in-reply-to:
 mime-version; bh=srWZtN8CFIN6lVLj+DZS/XmWVfX36d9GD+BrxVmY/DI=;
 b=WL2iyuAZMYbEihRpRuDt4H5/1EBPn7rQABg2TFoPDt1uKWbT/072CdOv
 mX1XlOzAy97zfTRNlO1QsDwxr/I3N1jj8E2C1hr0STIrvfSXkQrC30w0W
 maKITyeQONBQw62Q/vXm4yQIgZTjF4iu+168nEvTWZl/TxCHrtx+EXIny
 DeSaVR/LmPDJZPsf2KPeQ2e2Qh22HiXGlKUf033JXj1whgdj2B2ZcA03P
 N+1IwMMXFZ1Kdr281HGqoCuqQXW6SEP8/9GKUajb4asFd0kIzJurZE0uZ
 WLRRq2szLj4MKr9piJD34lfYYpV4Q2Pd7Vq1Gel9RW0qjOGDahXh0gk7R A==;
X-CSE-ConnectionGUID: h9trNBxhQ+OtZJZsk2CCpA==
X-CSE-MsgGUID: 3MZ6zlkRRnmuQDmzW4eiAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6256016"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; d="scan'208,217";a="6256016"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:39:51 -0800
X-CSE-ConnectionGUID: 5yLCMybITsGcwFOwthbUlA==
X-CSE-MsgGUID: GASI09tpSI2sSUVSAQE/6A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; d="scan'208,217";a="18246766"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 02:39:51 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 02:39:50 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 02:39:50 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.41) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 02:39:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fd4giFTeWNucqddnjecwtJW8H/X0MeK2UlhmECSCUKLw3n5RWw6qIe1ppsRff7kijTWu4coL6MljINak2vfjdefQ3BTs0aQ1RN9FmKUFN+0GlFHk0n6RgVbKbCSCxkFU4lc8rDB6HNISzAegPJAKBTAhd11svzSMvA20uUCGjAXPc+NE386JCQ+lu7097dOODZK2q4716gmcFKucf1A8RArSUGne47CGYyf0L02dsW5y9/hZIA/6rLURsv6eNxpHuxHwhq2duYhsKBJO6zgi3gwpoB8okqGrCvIZirsTqq9lNdbFoZxR8VgYH8RAxoXcv/P+Zpp+z0KKxUGbco+RoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=srWZtN8CFIN6lVLj+DZS/XmWVfX36d9GD+BrxVmY/DI=;
 b=CMKx0awyFWWJfmjxMjE2uhTqTx5HyIKPjgMAAIO8OhKGQeuwv+ZRjQLTM2NsTtClJ1ywqz10Wy8Ja3EfssvHAZhsdw+yUPPviBRVxLR+cWsI8sV8OirPBQECeHCA9PjBO7w/GwG/fOQQrPu268VJKml8sGSLpiDpfwvTvIoxVpNXu+9wrmlqqdN2fHtkfO68J4iJzaMPklWFOjMNVaUY4ZXvg8BuJgqPPTpUSAGvAQPUtTeMgz6Tpz45/m0oIkvdgvjyYxcMtW1MCjcfmzmRmNOxqcraxq6Aw81WdLSGCcY6ZG7oDvZ69WCqBmLWcIJyWP/8+6Xkvx+BSbBFdbgnxQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by SJ5PPF82E3BEA84.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::83b) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 10:39:47 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 10:39:47 +0000
Content-Type: multipart/alternative;
 boundary="------------T9Eq0W7qkFac8V0KRsYlkcgj"
Message-ID: <e0d09f2a-346b-4308-8db3-2c7e7f3a1e7d@intel.com>
Date: Mon, 14 Dec 2026 16:09:38 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 2/2] drm/xe/ras: Skip reports for repeated DB-ECC errors
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261209100259.2440988-4-mallesh.koujalagi@intel.com>
 <20261209100259.2440988-6-mallesh.koujalagi@intel.com>
 <sashiko-outbox-258492@kernel.org>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <sashiko-outbox-258492@kernel.org>
X-ClientProxiedBy: MA5P287CA0205.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::14) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|SJ5PPF82E3BEA84:EE_
X-MS-Office365-Filtering-Correlation-Id: 5bfa020b-61cc-4237-859f-08df59ce92f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|4143699003|5023799004|11063799006|261009223027099003|6133799003|261021121427099003|8096899003|3023799007|13003099007|18002099003|22082099003|56012099006|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: RRUOC1GT+OEIyEjuALw/xI5ctp2qf5fF82O+LSdXutj0qeRUWLdHmcSPxvy2K0srT+gyJ2fzHslz2jtzcD5hLhGorAXCaE5zEBcGBEymYApa/RjjrfI7wUhYKEHXfO3DEkpGjuLOpEyTbkh3hYkJ0xVm4sV3HsGXSI/AVrO3BLGYwcuBHWApGTIXou+JTTWccwWUStlHrseVo93kWQdK+PX3h3VePpwCT1vo0w7qWBw64REqD5qhuFbAVnnTWLhOzd5lzqQqzcIil46cz+Aw/NPfl9+zt1YV1TX9683IqCJ2lbJzt8MsITdA8BTdPJY5W0P2Hi0Oe7R1iInlBoRt+2cl8vJG+eG6GGKert4lVtTWeGxhlyzSOpUYV64Q01aH9H7AY3jCVcTmtTUBrkwAQmtBgkDp6+ww03OvNrdSWc2pXMWwhKebrZN0D+hFjNE4XGZ3Fy+D9XbD9lWzT+G+5c/H72K8oQI3bGI6VMNzUQsuNQm4ovaTN5OI+vPsQL/T2W9Cs3ZWLfVkvRWjOFyzlmnrezANf+mMq41iNRSHr4RH9zgNNuT3iLZa5T0weroFTH0roTa7H3fLPIdS6MZ36gPUWkAgjHYF9oBdpx9l4uG6qqYbyKD8ivLlF3m1d1W7
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(4143699003)(5023799004)(11063799006)(261009223027099003)(6133799003)(261021121427099003)(8096899003)(3023799007)(13003099007)(18002099003)(22082099003)(56012099006)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?d2RGaHltU1FhbmdYeGJxQXZNbEN4Z2tHL043S2kzSzM0MzRVZVlrbUJZVTJq?=
 =?utf-8?B?ZEdENW41ZVFvamVwNWtPaXB5L0w2WWJ0SjV1RW9qUW1Ka3p6T2Z3Q3lKSDRI?=
 =?utf-8?B?TzhjWlFmMklmbUJES2w3MndKRUcvUTdZV1owdlZUVC9xcjZ6TllEN3JHajdX?=
 =?utf-8?B?ZE91VUM0RHI2emh2L1Iyb0xPV1FOd1l0WWg2RUl3eXpWSDRPa0hjTXN1QTRS?=
 =?utf-8?B?Y1RJZkpMcWV5VGxrK3h2S1ljOUk0NXVXNzMxblgwbHdWc0R3S25nMkpIcGtl?=
 =?utf-8?B?aWdhWGplSjVZVSt3WWt3SU8xeE41aFNOQk5qVkpsWHpCY3MrNEZzOHJ3bmg1?=
 =?utf-8?B?QW84aktKOEVTYkFnU0dSNVllSVd1czJtc1JuNzYzMWp1QTE3MTdIOVM3R240?=
 =?utf-8?B?dWIxTlVoUENaaDNrNnR6eDdhRDVJQWNZRkhFOVhwdjhWQVk1QlREcUlGOXU5?=
 =?utf-8?B?cHdpMU1aaTgwNUc5SUNRMktINU4wZ1pHOElCcEtOZnp5Y2hwZ1FtMlYya0hY?=
 =?utf-8?B?cVYxYWJkdGE3MkxNWHhOcUpYbHJhZWI1Wm5naVFtZi9xSERzRlZIc0V3Zm01?=
 =?utf-8?B?cFRCL3ExelRyNkg5NE5iRmpQVFZZUW04Wjl4NzEzbDNUTnBHdjY4NmtZWnZm?=
 =?utf-8?B?QWZLakZ4d1BmdW8zaWF1bU05bWMzSVJBNWRkREMydGtxRWhOaHNhRDVVRUNC?=
 =?utf-8?B?ZXNvZ3R6YnlaZCt0Qk5obkp2SldQMTR0bTR2T2pySU1BOURNMThqSkZBNXF4?=
 =?utf-8?B?RklUSS9MY01uTzB3NXZOZFdneTQxUk4zS2FsdVQrQklTeGNHMUdIYmxLYThX?=
 =?utf-8?B?VDF5cCtNUTJUc2JQTEhoZnkyUzJ5UGlxZGtWblZNY1JDdFFHcmpWUlNuQWZl?=
 =?utf-8?B?Z3JIMm9BZWo1czN2WHpHTndHbjR0WElZSXZvNEh2bmVlSkNqK3krclFncXVE?=
 =?utf-8?B?YmZSMTlVYi9wSnpWS3ZxdEJVQk5Mbmhlb3VhRWhjUXZxbWhXeng2a084dGtK?=
 =?utf-8?B?RW55ZE8wdGlwcG1JUDZlbUcwc2lDU2Q2QlhtRGRCT1EzQnpjUDdWT214WUsx?=
 =?utf-8?B?TFcxOEUycUZaZFBDTkpFVHl0NW43TUYxb0RlVHM1Ky91V1o2N1FVb0lQZVlE?=
 =?utf-8?B?Nm9Ub24yUEJhRWpMTWhnMFZqYkpyWnhZM0JlOHVOUkpmU3lSZnZreFZQTi9S?=
 =?utf-8?B?WUx6bzRMUzBtbkUwNHNJRlEwMEx0akN5eFUyeE00NmRsUnNFU0NpcUhISXNQ?=
 =?utf-8?B?cHlyaEdZTmhaSTdNQ1o5S0l4dm5HZWdsRkpmcmdhM2R1ckQzTHNpTDh4bnQ1?=
 =?utf-8?B?SDVhVmNZdTdqN3dzYUxteVJPcFV2Sm9rc05CTDlnVmJYREhFZGpxa1JiUmpV?=
 =?utf-8?B?Qk5wUXRPQWNyR2o1dmdoeUtGenpoN2pDc2FINGhHMDAybnJNZ2JXNWQ2YmV6?=
 =?utf-8?B?TkJBZWE5NnhmQXBrSXlGUnl6OXZTZCt0OWdlanFlQ3J6a0ZyRWgyVlN1WHNv?=
 =?utf-8?B?bDAxc3FDeXYwT0pVcm1ka0liMTRZUVJGdnNaRjlFaFArS0NGQTVHQUVJRGhp?=
 =?utf-8?B?L05DU2wxd0IvNkhEZHZKcVRFalJhRExRMit3OExtWENGVHVERFdoRkVWeVMv?=
 =?utf-8?B?YysrbzkzQjBBakdYNFhMODZuUzhOSk5kYmlBWnpuTUJWVVFPUDlrK0R2dUNL?=
 =?utf-8?B?QWZVbTBabWdLSVFnNVUzS3V1K1VscVVwb2F5SGU3a1QraWJsZklsL0FLZW5n?=
 =?utf-8?B?cmNXTElYclcwcE5WK09KWVFDU3dqbEdkdWIzZC8yMDJWc050VGNuNkk4WTVC?=
 =?utf-8?B?QUZGM0ZaU3NURGhzSi9aeEJNWTVGZzJzRHp1RDNWOFRwOFVsZEtzVDNXRGQz?=
 =?utf-8?B?cmhuTGs4UTlTMEFLRVlFQklEVkFCNk5OSlJFeXdJb3ZoVjM1RGRYT0x6YkhW?=
 =?utf-8?B?YW12WWpLNkNSQTFXQ2VVbUVUYUo0WlFSb1ZlaXlld3BYZm9DMXgzV1Y2dzJJ?=
 =?utf-8?B?c2Q5RUt5cXhnbk5xc3Z6UXFwK3Q4UGxFeGQvb2FFdDZwVUFmU2RqbVd1Q0RC?=
 =?utf-8?B?Tm1QVGg3YkNZMERKV0ptOVo5dWpOeGxGVGd3cE1xTy8xczlLSjRhVUZsRXBw?=
 =?utf-8?B?STNhY01GT2czSExPNzZ1WnI2UlBETGJ3NWJQRVRJZXFFQjMrSy92aW9Zci9i?=
 =?utf-8?B?Sm0rVi9KUjh0L2lOT001ZGlPRHRZNHVqWFJmaHBnMUhBY2lZWURSdXBIOFVq?=
 =?utf-8?B?dGl4WmJ5UHkwSk9RR3pLNmFwVFRvNVpSczMrSC9YL0x3cld2S0pkR3NxNUpW?=
 =?utf-8?B?WEZiMVhaUGZXMnE5dGgxRG5LcmRQaERvUGpFeXozb3Y2cWRtOHF5czk0bUw4?=
 =?utf-8?Q?e++NG0h4a50EySTs=3D?=
X-Exchange-RoutingPolicyChecked: JrDj5iAtt7rqk1uPRlFVqksN4fBMnR1YimSylRG6SFRn6JuJ6DGpHFWNhEzLbgVtxWKznUi8YPp5CZoBNc/E52nEAx8/qEJnVqKLMoAPj0Vf71o8Oq0gwRRLrmLsVoQ7W1HSYfRZkatsJGVeo5sdURcEE1T4NoQxNK1NUC5ynrR9wCxIzLsCsE+jMl6M4BsliECE507Ctb/CfK3LHGmq8ggJ1m9kRJrHUWkGlwqGsWMlImmBzwaL3Z8H8HTtjBRqTTBEK5FccIee32BKXf4hnsiQ1h55GToL+p0L2upX535Qr2OcmOEAWmd3RvfOZonHFcYl3I2Fzp+DfMzh9OI7+g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5bfa020b-61cc-4237-859f-08df59ce92f6
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 10:39:47.5216 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VnTlnJV6SgZXD0yaUIEbMRx2UtQ2PKuRZNIQinXqVUgcdp8IsO/gO+CZlTpGRBcbQnb4DqOP9PcAyvAPtnYPuEp0FNm8m9op9IA/4SiUg5s=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF82E3BEA84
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	HTML_MESSAGE,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--------------T9Eq0W7qkFac8V0KRsYlkcgj
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit


On 09-12-2026 03:49 pm, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 5 potential
> issues to consider:
> - [Medium] drm/xe/ras: handle_page_offline() escalates DB-ECC CPER and
>    dmesg severity
> - [Medium] drm/xe/ras: premature suppression drops reports on DB-ECC
>    failure paths
> - [Medium] drm/xe/ras: handle_page_offline() ignores disabled
>    page-offline policy
> - [Medium] drm/xe/ras: removing xe_info() leaves default RAS components
>    unlogged
> - [Low] drm/xe/ras: TOCTOU race on offlined_pages in
>    xe_ras_process_errors()
> --
>
> commit 3173fcc98ee2dc231cc9792d3268a9282c5e1438
> Author: Mallesh Koujalagi<mallesh.koujalagi@intel.com>
>
> drm/xe/ras: Skip reports for repeated DB-ECC errors
>
> This commit moves DB-ECC SIGID/CPER logging into handle_page_offline() to
> skip logging for pages already tracked in state->offlined_pages, adds
> is_page_hard_offlined() to suppress DRM-RAS events for those pages, and
> removes the generic component xe_info() log from xe_ras_process_errors().
>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index 2b95446c2e9b7..be718d68df537 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
> [ ... ]
>
>> @@ -325,6 +326,12 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>>   		return -EINVAL;
>>   	}
>>   
>> +	/* Suppress reports for already hard-offlined pages */
>> +	if (counter && !xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
>> +		xe_log_comp(xe, ras_sev_to_cper_sev(counter->common.severity), DEVICE_MEMORY,
>> +			    counter, sizeof(*counter),
>> +			    "Double-bit ECC error detected at sw address 0x%llx\n", page_address);
>> +
> [Severity: Medium]
> Does calling xe_log_comp() here escalate the severity of successfully handled
> DB-ECC errors?
>
> Previously, handle_device_memory_errors() ran handle_page_offline() first and
> passed (ret ? cper_sev : CPER_SEV_INFORMATIONAL) to xe_log_comp().  Now
> xe_log_comp() runs before page offlining and unconditionally passes
> ras_sev_to_cper_sev(counter->common.severity), which evaluates to
> CPER_SEV_RECOVERABLE for uncorrectable DB-ECC errors.  Every cleanly handled
> DB-ECC error on a non-hard-offlined page is therefore escalated from
> CPER_SEV_INFORMATIONAL to error severity in CPER records and switched from
> pci_info() to pci_err() with *ERROR* and HW_ERR prefixes in dmesg.

Yes, it's intentional. Now CPER uses the severity reported by hardware, 
while error handling scenario

not required.

>>   	/* User policy set to disable page offlining */
>>   	if (!xe_ras_get_enable_vram_page_offline(xe)) {
>>   		action = XE_RAS_PAGE_ACTION_REMOVE;
> [Severity: Medium]
> Should the xe_log_comp() suppression check above also respect
> xe_ras_get_enable_vram_page_offline(xe), as is_page_hard_offlined() does?
>
> During probe, process_offline_pages() stores firmware's permanent offline
> list into state->offlined_pages even when enable_vram_page_offline is
> disabled and TTM never offlined those pages.  When a DB-ECC error later hits
> one of those still-active VRAM pages in logging-only mode, DRM-RAS events are
> still emitted, but handle_page_offline() suppresses the SIGID dmesg log and
> CPER record.
>
> [ ... ]
Already to addressed in the patch 
https://patchwork.freedesktop.org/patch/778956/?series=181047&rev=3
>> @@ -565,6 +572,17 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
>>   	xe_drm_ras_event(xe, drm_component, drm_severity, value);
>>   }
>>   
>> +static bool is_page_hard_offlined(struct xe_device *xe, const struct xe_ras_error_array *arr)
>> +{
>> +	const struct xe_ras_memory_error *info = (const void *)arr->details;
>> +
>> +	return arr->counter.common.component == XE_RAS_COMP_DEVICE_MEMORY &&
>> +	       info->category == XE_RAS_MEMORY_DB_ECC &&
>> +	       IS_ALIGNED(info->sw_address, XE_PAGE_SIZE) &&
>> +	       xe_ras_get_enable_vram_page_offline(xe) &&
>> +	       xa_load(&xe->ras.state.offlined_pages, info->sw_address >> XE_PTE_SHIFT);
>> +}
> [Severity: Low]
> Can concurrent xe_ras_process_errors() calls race on state->offlined_pages
> between is_page_hard_offlined(), handle_page_offline(), and
> send_page_offline_cmd()?
>
> For non-internal non-fatal PCIe AER errors, xe_pci_error_detected() does not
> disable hw_error_work, so hw_error_work() and xe_pci_error_mmio_enabled() can
> run xe_ras_process_errors() concurrently without a shared lock across the
> check-and-store sequence:
>
> CPU0 (hw_error_work)               CPU1 (xe_pci_error_mmio_enabled)
> xe_ras_process_errors()            xe_ras_process_errors()
>    is_page_hard_offlined() -> false   is_page_hard_offlined() -> false
>    ras_send_error_event()             ras_send_error_event()
>    handle_page_offline()
>      xa_load() -> NULL
>      xe_log_comp()
>      send_page_offline_cmd()
>        xa_store(..., OFFLINED)
>                                       handle_page_offline()
>                                         xa_load() -> OFFLINED
>                                           <-- SIGID/CPER log skipped
>
> This can emit an orphan DRM-RAS event without the matching SIGID/CPER log, or
> let both CPUs pass handle_page_offline() before xa_store() and send duplicate
> reports and XE_RAS_PAGE_ACTION_OFFLINE mailbox commands for the same page.
>
> [ ... ]

This race cannot occur through the xe_pci_error_mmio_enabled path, as 
DB-ECC processing is skipped in xe_rac.c

if (xe_ras_is_aer_internal_error(xe)) {

skip blala..

}

>> @@ -895,11 +909,8 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>>   			if (!ras_counter_is_valid(xe, &arr->counter))
>>   				continue;
>>   
>> -			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
>> -				sev_to_str(severity));
>> -
> [Severity: Medium]
> Does removing this xe_info() leave valid RAS components that fall into the
> default switch branch without any kernel log?
>
> ras_counter_is_valid() accepts XE_RAS_COMP_PCIE and XE_RAS_COMP_RESERVED,
> both of which enter the default branch and return
> XE_RAS_RECOVERY_ACTION_RESET with no dmesg or CPER output (and for
> XE_RAS_COMP_RESERVED, xe_to_drm_ras_component() returns
> DRM_XE_RAS_ERR_COMP_MAX so the DRM-RAS event is dropped as well).  Removing
> this log is also not mentioned in the commit message body.

Yes, we remove xe_info logs, to reduce noise in dmesg. Already we are 
emitting dmesg + hw CPER with severity, component etc. using xe_log_*() 
helper

function.

>>   			/* Send event once per component */
>> -			if (!(sent & BIT(component))) {
>> +			if (!is_page_hard_offlined(xe, arr) && !(sent & BIT(component))) {
>>   				sent |= BIT(component);
>>   				ras_send_error_event(xe, severity, component);
>>   			}
> [Severity: Medium]
> As reported by Rodrigo Vivi on v1 [1], can suppressing reports before
> handle_page_offline() runs drop both DRM-RAS events and SIGID/CPER logs when
> error handling fails?
>
> Both is_page_hard_offlined() here and the xa_load() check in
> handle_page_offline() run before xe_ttm_vram_handle_addr_fault() and
> send_page_offline_cmd() execute.  If handling a page in state->offlined_pages
> fails (for example, send_page_offline_cmd() returns a mailbox error),
> handle_device_memory_errors() declares DRM_WEDGE_RECOVERY_BUS_RESET and
> requests a reset even though both the DRM-RAS event and the SIGID/CPER log
> were already suppressed.
>
> Moving xe_log_comp() after the IS_ALIGNED() check in handle_page_offline()
> similarly drops the SIGID/CPER log when firmware reports an unaligned
> sw_address, even though handle_device_memory_errors() still wedges the
> device.
>
> Because drm_ras_counter_get() rejects events once xe_wedged(xe) is set,
> deciding suppression and emitting xe_log_comp() and ras_send_error_event()
> needs to happen after handle_page_offline() returns and before
> xe_wedge_declare() runs.

Now we would not see such scenario, since xe_log_comp and 
ras_send_error_event() called before switch (component).


Thanks,

-/Mallesh

>
> [1]https://lore.kernel.org/r/axBhw3UHcIu4IdFb@intel.com
>
--------------T9Eq0W7qkFac8V0KRsYlkcgj
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: 8bit

<!DOCTYPE html><html><head>
<meta http-equiv="Content-Type" content="text/html; charset=utf-8">
  </head>
  <body>
    <p><br>
    </p>
    <div class="moz-cite-prefix">On 09-12-2026 03:49 pm,
      <a class="moz-txt-link-abbreviated" href="mailto:sashiko-bot@kernel.org">sashiko-bot@kernel.org</a> wrote:<br>
    </div>
    <blockquote type="cite" cite="mid:sashiko-outbox-258492@kernel.org">
      <pre wrap="" class="moz-quote-pre">Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [Medium] drm/xe/ras: handle_page_offline() escalates DB-ECC CPER and
  dmesg severity
- [Medium] drm/xe/ras: premature suppression drops reports on DB-ECC
  failure paths
- [Medium] drm/xe/ras: handle_page_offline() ignores disabled
  page-offline policy
- [Medium] drm/xe/ras: removing xe_info() leaves default RAS components
  unlogged
- [Low] drm/xe/ras: TOCTOU race on offlined_pages in
  xe_ras_process_errors()
--

commit 3173fcc98ee2dc231cc9792d3268a9282c5e1438
Author: Mallesh Koujalagi <a class="moz-txt-link-rfc2396E" href="mailto:mallesh.koujalagi@intel.com">&lt;mallesh.koujalagi@intel.com&gt;</a>

drm/xe/ras: Skip reports for repeated DB-ECC errors

This commit moves DB-ECC SIGID/CPER logging into handle_page_offline() to
skip logging for pages already tracked in state-&gt;offlined_pages, adds
is_page_hard_offlined() to suppress DRM-RAS events for those pages, and
removes the generic component xe_info() log from xe_ras_process_errors().

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
index 2b95446c2e9b7..be718d68df537 100644
--- a/drivers/gpu/drm/xe/xe_ras.c
+++ b/drivers/gpu/drm/xe/xe_ras.c
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[ ... ]

</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">@@ -325,6 +326,12 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
 		return -EINVAL;
 	}
 
+	/* Suppress reports for already hard-offlined pages */
+	if (counter &amp;&amp; !xa_load(&amp;state-&gt;offlined_pages, page_address &gt;&gt; XE_PTE_SHIFT))
+		xe_log_comp(xe, ras_sev_to_cper_sev(counter-&gt;common.severity), DEVICE_MEMORY,
+			    counter, sizeof(*counter),
+			    &quot;Double-bit ECC error detected at sw address 0x%llx\n&quot;, page_address);
+
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[Severity: Medium]
Does calling xe_log_comp() here escalate the severity of successfully handled
DB-ECC errors?

Previously, handle_device_memory_errors() ran handle_page_offline() first and
passed (ret ? cper_sev : CPER_SEV_INFORMATIONAL) to xe_log_comp().  Now
xe_log_comp() runs before page offlining and unconditionally passes
ras_sev_to_cper_sev(counter-&gt;common.severity), which evaluates to
CPER_SEV_RECOVERABLE for uncorrectable DB-ECC errors.  Every cleanly handled
DB-ECC error on a non-hard-offlined page is therefore escalated from
CPER_SEV_INFORMATIONAL to error severity in CPER records and switched from
pci_info() to pci_err() with *ERROR* and HW_ERR prefixes in dmesg.</pre>
    </blockquote>
    <p>Yes, it's intentional. Now CPER uses the severity reported by
      hardware, while error handling scenario</p>
    <p>not required.</p>
    <blockquote type="cite" cite="mid:sashiko-outbox-258492@kernel.org">
      <pre wrap="" class="moz-quote-pre">
</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre"> 	/* User policy set to disable page offlining */
 	if (!xe_ras_get_enable_vram_page_offline(xe)) {
 		action = XE_RAS_PAGE_ACTION_REMOVE;
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[Severity: Medium]
Should the xe_log_comp() suppression check above also respect
xe_ras_get_enable_vram_page_offline(xe), as is_page_hard_offlined() does?

During probe, process_offline_pages() stores firmware's permanent offline
list into state-&gt;offlined_pages even when enable_vram_page_offline is
disabled and TTM never offlined those pages.  When a DB-ECC error later hits
one of those still-active VRAM pages in logging-only mode, DRM-RAS events are
still emitted, but handle_page_offline() suppresses the SIGID dmesg log and
CPER record.

[ ... ]
</pre>
    </blockquote>
    Already to addressed in the patch
    <a class="moz-txt-link-freetext" href="https://patchwork.freedesktop.org/patch/778956/?series=181047&amp;rev=3">https://patchwork.freedesktop.org/patch/778956/?series=181047&amp;rev=3</a>
    <blockquote type="cite" cite="mid:sashiko-outbox-258492@kernel.org">
      <pre wrap="" class="moz-quote-pre">
</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">@@ -565,6 +572,17 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
 	xe_drm_ras_event(xe, drm_component, drm_severity, value);
 }
 
+static bool is_page_hard_offlined(struct xe_device *xe, const struct xe_ras_error_array *arr)
+{
+	const struct xe_ras_memory_error *info = (const void *)arr-&gt;details;
+
+	return arr-&gt;counter.common.component == XE_RAS_COMP_DEVICE_MEMORY &amp;&amp;
+	       info-&gt;category == XE_RAS_MEMORY_DB_ECC &amp;&amp;
+	       IS_ALIGNED(info-&gt;sw_address, XE_PAGE_SIZE) &amp;&amp;
+	       xe_ras_get_enable_vram_page_offline(xe) &amp;&amp;
+	       xa_load(&amp;xe-&gt;ras.state.offlined_pages, info-&gt;sw_address &gt;&gt; XE_PTE_SHIFT);
+}
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[Severity: Low]
Can concurrent xe_ras_process_errors() calls race on state-&gt;offlined_pages
between is_page_hard_offlined(), handle_page_offline(), and
send_page_offline_cmd()?

For non-internal non-fatal PCIe AER errors, xe_pci_error_detected() does not
disable hw_error_work, so hw_error_work() and xe_pci_error_mmio_enabled() can
run xe_ras_process_errors() concurrently without a shared lock across the
check-and-store sequence:

CPU0 (hw_error_work)               CPU1 (xe_pci_error_mmio_enabled)
xe_ras_process_errors()            xe_ras_process_errors()
  is_page_hard_offlined() -&gt; false   is_page_hard_offlined() -&gt; false
  ras_send_error_event()             ras_send_error_event()
  handle_page_offline()
    xa_load() -&gt; NULL
    xe_log_comp()
    send_page_offline_cmd()
      xa_store(..., OFFLINED)
                                     handle_page_offline()
                                       xa_load() -&gt; OFFLINED
                                         &lt;-- SIGID/CPER log skipped

This can emit an orphan DRM-RAS event without the matching SIGID/CPER log, or
let both CPUs pass handle_page_offline() before xa_store() and send duplicate
reports and XE_RAS_PAGE_ACTION_OFFLINE mailbox commands for the same page.

[ ... ]
</pre>
    </blockquote>
    <p><span style="white-space: pre-wrap">This race cannot occur through the </span><span style="white-space: pre-wrap">xe_pci_error_mmio_enabled path, as DB-ECC processing is skipped in xe_rac.c</span></p>
    <p><span style="white-space: pre-wrap">if (xe_ras_is_aer_internal_error(xe)) { </span></p>
    <p><span style="white-space: pre-wrap">skip blala..</span></p>
    <p>}</p>
    <blockquote type="cite" cite="mid:sashiko-outbox-258492@kernel.org">
      <pre wrap="" class="moz-quote-pre">
</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre">@@ -895,11 +909,8 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
 			if (!ras_counter_is_valid(xe, &amp;arr-&gt;counter))
 				continue;
 
-			xe_info(xe, &quot;[RAS]: %s %s detected\n&quot;, comp_to_str(component),
-				sev_to_str(severity));
-
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[Severity: Medium]
Does removing this xe_info() leave valid RAS components that fall into the
default switch branch without any kernel log?

ras_counter_is_valid() accepts XE_RAS_COMP_PCIE and XE_RAS_COMP_RESERVED,
both of which enter the default branch and return
XE_RAS_RECOVERY_ACTION_RESET with no dmesg or CPER output (and for
XE_RAS_COMP_RESERVED, xe_to_drm_ras_component() returns
DRM_XE_RAS_ERR_COMP_MAX so the DRM-RAS event is dropped as well).  Removing
this log is also not mentioned in the commit message body.
</pre>
    </blockquote>
    <p>Yes, we remove xe_info logs, to reduce noise in dmesg. Already we
      are emitting dmesg + hw CPER with severity, component etc. using
      xe_log_*() helper</p>
    <p>function.</p>
    <blockquote type="cite" cite="mid:sashiko-outbox-258492@kernel.org">
      <pre wrap="" class="moz-quote-pre">
</pre>
      <blockquote type="cite">
        <pre wrap="" class="moz-quote-pre"> 			/* Send event once per component */
-			if (!(sent &amp; BIT(component))) {
+			if (!is_page_hard_offlined(xe, arr) &amp;&amp; !(sent &amp; BIT(component))) {
 				sent |= BIT(component);
 				ras_send_error_event(xe, severity, component);
 			}
</pre>
      </blockquote>
      <pre wrap="" class="moz-quote-pre">
[Severity: Medium]
As reported by Rodrigo Vivi on v1 [1], can suppressing reports before
handle_page_offline() runs drop both DRM-RAS events and SIGID/CPER logs when
error handling fails?

Both is_page_hard_offlined() here and the xa_load() check in
handle_page_offline() run before xe_ttm_vram_handle_addr_fault() and
send_page_offline_cmd() execute.  If handling a page in state-&gt;offlined_pages
fails (for example, send_page_offline_cmd() returns a mailbox error),
handle_device_memory_errors() declares DRM_WEDGE_RECOVERY_BUS_RESET and
requests a reset even though both the DRM-RAS event and the SIGID/CPER log
were already suppressed.

Moving xe_log_comp() after the IS_ALIGNED() check in handle_page_offline()
similarly drops the SIGID/CPER log when firmware reports an unaligned
sw_address, even though handle_device_memory_errors() still wedges the
device.

Because drm_ras_counter_get() rejects events once xe_wedged(xe) is set,
deciding suppression and emitting xe_log_comp() and ras_send_error_event()
needs to happen after handle_page_offline() returns and before
xe_wedge_declare() runs.</pre>
    </blockquote>
    <p>Now we would not see such scenario, since xe_log_comp and&nbsp;<span style="white-space: pre-wrap;">ras_send_error_event() </span>called
      before switch (component).</p>
    <p><br>
    </p>
    <p>Thanks,</p>
    <p>-/Mallesh</p>
    <blockquote type="cite" cite="mid:sashiko-outbox-258492@kernel.org">
      <pre wrap="" class="moz-quote-pre">

[1] <a class="moz-txt-link-freetext" href="https://lore.kernel.org/r/axBhw3UHcIu4IdFb@intel.com">https://lore.kernel.org/r/axBhw3UHcIu4IdFb@intel.com</a>

</pre>
    </blockquote>
  </body>
</html>

--------------T9Eq0W7qkFac8V0KRsYlkcgj--
