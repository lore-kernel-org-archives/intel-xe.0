Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBE20606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 10:04:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MJm5aqtZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B0F6810EAF4;
	Tue, 22 Dec 2026 10:04:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA97710EAF4
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 10:04:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797933870; x=1829469870;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=safEdpYcF9qUcabeh8kP7GmOMvQIuToqMcMXqQ1YIH4=;
 b=MJm5aqtZR5Ur6kBMwnzP6nhtt7DbzWWIKEEFa1WBR11Ilpi66IJaDt7V
 AAQuMf0XPulo0yqDkVDd65t5XgCDBHNKwYGBWQuovI6uOLCd+YfP/3EMp
 A/I37qml7XxK9ys9aF+5EzVZOb7O8F4K7/XFIClrxUQPUIv50p6mID6b2
 qDR1v63svF5uzWTbvSK414NnWhytpU3k8KOWI+4ho2JvbIWwHRMDj0Jg5
 yfwObe8cpTyXl9OcJjEbB/e7PUsAG57FTA4+3VEdZmEYpsnc8wI8161TV
 w00344YMmGReNYihTZzvoQt3wysvw0e2504jUuz6JlF7WYZI+GY7hWDWO g==;
X-CSE-ConnectionGUID: uHYhGfwqQraW35NJ+ZrUWw==
X-CSE-MsgGUID: ZzeAzl/yTi6DJWOJlMLB2A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1793223"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="1793223"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:04:29 -0800
X-CSE-ConnectionGUID: aY3MDgv9QqGnoQuVxPXZ0w==
X-CSE-MsgGUID: khdl2wlWSO+jVnWBCPj7Jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20665308"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:04:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:04:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:04:29 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.28)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:04:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HcKO6pNzXC509Urf3JXmYjnqAAa7mTBj4KJae6dciLgxBYJalSsERW/X7ujUtxJ1pHri6aeg4oxo9beReCcOu5QgP3nwIKcBdEnDpIpjvib7tV7hYtOKJw36UHgcHCU4fqdDYYANm0ZbNx7P0qvUoVqUBgSJ9ohzfEt/ncPCirOwuUr/9rR2e83EIX04N2hDw0ZqbkCXDKLKw8i3x7SywubIsK3d4SocFTwrQibf38s94D9z0k2ek0pQXcNEibtDqzo4LO1tz9T6QzadcywCay8l2K4h4e7vIBZ9zVkxOMHRXHEXL0shjJOgptTfkluKZ7S73U08nyL2BbOTSTG1Ag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TPkeYSic5nve49n6trVZIAbiFBwIgYK2ax4+gjoaxiU=;
 b=deMvQQ74IxvjSFJ2Gl+3D4qlMmtZbm8llY4lSbk0GFCkwAmzELHmrG1Nyn7JO2G8a2S91/yPShgtROyQGLkup5v7YE8UWMmaqnTBc17Whu7inLJ/m37hj1JMjmyHCvKWY2kJLit3pz9fBCLBeGR0pP/+f0OR81VSN/CMw596EDOxrzVIDOjOFI7viJa27bQ2vhvYaQrZytbnWZ2CHqHlMaU8jdzmVhVzjuVbNezLfgQbm7lvgGCe2Vt2BWlM3ZFVzHFEbtt2PGnESWFbiCKVoLlF12uTQ6ylGv+7VdnEj5iHUAbixOUDaJ0qEmWm83XXOKuySI8IZJe5R7Zyd0Ty/w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by CH3PR11MB7769.namprd11.prod.outlook.com (2603:10b6:610:123::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 10:04:21 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 10:04:21 +0000
Message-ID: <4114481c-e255-4b32-9dfb-18614f0a6fa7@intel.com>
Date: Tue, 22 Dec 2026 15:34:11 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/xe/ras: Ignore errors in reserved stolen memory
To: Riana Tauro <riana.tauro@intel.com>
CC: <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <raag.jadav@intel.com>, <badal.nilawar@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>, Himal Prasad Ghimiray
 <himal.prasad.ghimiray@intel.com>, Tejas Upadhyay <tejas.upadhyay@intel.com>, 
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261219073053.3005934-4-riana.tauro@intel.com>
 <20261219073053.3005934-6-riana.tauro@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <20261219073053.3005934-6-riana.tauro@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0282.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:221::15) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|CH3PR11MB7769:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e4d493e-f284-4d24-c986-08df6012f2ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|261028144727099003|261026140227099003|261009223027099003|261021121427099003|261021123027099003|261102123227099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: EG46LGi9QGlRBHw8fLGbOGEoUdictg69iRqUkX5/PVgmR5AN8WGAGBejTxRvKWRTE+f2BbLeJwn5BTfVjNlMq9v1ksq/DE0tQY7aIPCunINIRzARPXho6kiJD3gaHqHpSKgkucMOCYst3YHHxfwsAqQJgpF6Bjp/ccCH1BVKJAOTlJ82YA6IcC18eWxCBPwo1Y78fTKTYZ9SYO36UgdRSdjU5JJEYK9InUqTtyhOj6k/cuO/XB2mAf/MEpajOHvwCUi2N0k6JmeN8PmYS0kf6jayfSksoOcr/gj/PDPNfijF3sbdHOXFp3gOjWd1l+0Vx769nTnnlHSBFbr/pBJNVen7EgyyzbzVkWFuudyTJGx1bqimHu8WExEZY1JHiVdRu1RSEmIJABa4yDqAIx0YTs1xayL8e9lFb9b1bYKMFqiuxLOJTGkdfCiuwS1c0PoFTVKjofJ3Bo+DlMlBxxBykBzM0eoYYQItgAnLkOrZFME0zQgvBn7Byvvjw3avhcGnqlwQrGVJ9fgy8tSbPD9sMm1k/FWFfCPjX0DJfjhghlwUFJTvdkTtVR1OteVwKZE9B3o/YpHQ3CNzd9mjMklQMeDKyy27Tewl5L1+W30lDBI7dM5IDDF8A3ds9MEJ8ZOGgFoSCAqz38bVBKS5ZlnyGXB8/ReqhD47uVwKFS5naew=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261009223027099003)(261021121427099003)(261021123027099003)(261102123227099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?K1lGOUs5REZCMFhRSmtpYy9pYU1YOFJ6TS9SUUE4cFRWM2xUYTQrMkJKbStK?=
 =?utf-8?B?SFRBWnFFeC80b0c1NnBVc3JaMDd0TURlTHVXV0hVelg3MXJYOXkwdHRURVcw?=
 =?utf-8?B?YTgrd3pqWWRKcyswc2pzZ09naTFyUFhsRTBzRU9GVEFzSE1KdVpGT3pTUk4w?=
 =?utf-8?B?V3pTSURhdExLTW01T3VaRG9NMFN0MkJ1bm95dlc5VHZvU21jdTU5cmdQK0N2?=
 =?utf-8?B?Q0ltM0NabTlEOW9YWGJjd0VTSjg4NkpXZDZtbXZXb1U3eFc2YVdKZzdNS3JU?=
 =?utf-8?B?ODR6ZXBsUG82dmlJWTZWdGR1WEhvZzA5ejRVK0toeEo5dkh2SFJSUGVFcFBN?=
 =?utf-8?B?akErUkZ6Q1FPbktGVTYzNFVwcksvNmxEeEo1bE1OS3Z3U0RzYjVWYi9TTlRE?=
 =?utf-8?B?a0xuSHQrdFVCTVNpYjVtMVFZSVNZTTlCWW1sakRSUUNxYU0rbWhtc3hxWjAy?=
 =?utf-8?B?U1FWeDBDeFBtV0FlRDJJbjRjbC9VYXBSTjJoUnJ6MlRKMGFzMDFoSE0yTmxs?=
 =?utf-8?B?bnA4RjdROFkvak1WTTljNmZNVEVUQXg4QVlBVERoZURIbzhKV204KytBMzkz?=
 =?utf-8?B?K0ZVNm5Gb1pSRTBIbXlrSDk1b09ZKzZxUEIrM080T0FKTGhQY1llcTRtbmdE?=
 =?utf-8?B?WjFFT0lWUVg4Nm82UGJmcHVQZjV5UXVIMkUyd3B2Sy80NHJkRzFzY3NzUVdO?=
 =?utf-8?B?MUhFT2pCZzBUR3lETnB5bEthMk9zTW9JTGpON1M2UHg5U25RUFFVa3puQldu?=
 =?utf-8?B?L2hFdUtuZEdCVVJHaFZidXRmNGcyWnJjY3dXVURYSHdQKzdoTmFiYmFIdHZE?=
 =?utf-8?B?WHJJRmh1OVF2b3k1YzJFbDZRWkV6eHdHekpjNGtGZjc4dFlGRGZua2o4aDVz?=
 =?utf-8?B?Nm8yRHVvUG5TWG4yQkQyYVY5dElRYmNOREoxWGNMS3lUTC9VcTFuMVdzSE9R?=
 =?utf-8?B?cWcxbTNLRHhDa3BVeSt1NXdQQmxWTzU4KzR6R2tuSDZNdlFsUDAzWVRhV1dq?=
 =?utf-8?B?azBBZUY3VWNBeW1zcXBRcWpVak9aZDFSU2JCbldoYWdNdGJqajNyOTZneEE5?=
 =?utf-8?B?L00wTGYyWE8zTndxdU5Vb25zMHBRK3ZHRFp2UHZLbWVySTV2QjlpVjFhOTRI?=
 =?utf-8?B?c3gyS3E2by9XYVRvYmMxR0xPc0dnM0RhVG5jK2krbFQxOHliQWY1SmZxYUs0?=
 =?utf-8?B?UHZudlBuYVR0MVVFcGg1YUphblNSeHFzdEJVNTFOckpqOTF0akJWcndxNURp?=
 =?utf-8?B?WEg0VGVvMjAxWGJJditWVVRpZTVVNC9VdENWRldBbFJGS25MR05KSDYrWkhk?=
 =?utf-8?B?UDliK3JOUG1zbWxubGFHd3VEVzFlazBCaHlrTHJ6L1NGWDFHeWlmMzBLSVFI?=
 =?utf-8?B?RjE5c25zYkVDY0RIVEpLbk9Wdk0xenRrTkU4ZXhFWWc2RHh3RFVpS2pFd2t6?=
 =?utf-8?B?STVXZnlBZk1KKzd6TkFzdC9VUURmeFdpdGJKMkNtRWZxczlmS1Q2ZitJakJC?=
 =?utf-8?B?WU4xekFPbmhFdFFwZm1pSWppM2VsQTNyZ0NmVU9rZEFBTERtYm1kd2lycVJm?=
 =?utf-8?B?MmZYeTExRksxTDdMekxMVkpOYjlKVDh3bHY1YWxjd2J3Qm9YTk5zOFhjTU0v?=
 =?utf-8?B?anQ5a0lsTERERitlOVRWN1RZelcyajNMRmVYS1pIeEQ4cXVzamhPejRCQmdL?=
 =?utf-8?B?WTdacmFSSnJ1cnVaOGlWZVZVejk4Q2hqU2NaZlBIRmZVS3lHaEZ3QVhpTXFq?=
 =?utf-8?B?aVBYRFk1dmYzTzlXa1VDQVNtT1dweVZjYytxck9CclhaRmF1aFQyZEo4UHlB?=
 =?utf-8?B?akdJMkhqWkFkbmJCWDBLMXA3T3owY2x0L1pQZ0I2MnZORWhxOHRLU3JaaXYx?=
 =?utf-8?B?WGZ6YUpGdjZBRGd3SmpkZFZ3UTNRZDJEbkUwb1FaaHF0ZEl6MkIwb25FamRt?=
 =?utf-8?B?anhPdUpZS2F6NXd6c1VsTStzSGdaVThDazkwN1FCUm9JYnVacDlzbWhKSy90?=
 =?utf-8?B?dkwvVzU5b0tpOEpUQ0dTZGtIOXdFR0tzYWt0TTF4ZFBud000em9lMVhWTFdV?=
 =?utf-8?B?dmYzZ0JRc2NRRWlYTjdzYXVoR0phNVIrUUF1clhuRGVNSWNzZlQydHdkRngv?=
 =?utf-8?B?bzZTVXJmemhVbUxrcXZCQWZ6ZU5CSjQxVEtpTkl6endqMDdYb3dSem12YVJq?=
 =?utf-8?B?ZGFXNWxxNDdMREFhcjBYNWlEalA0emJyR2lMWVdpY3MvZDJUTWVQNDBEWlph?=
 =?utf-8?B?N1V2ZWovR1Y4SW5WQ3BET01zdThRNUVnSjBSL3R2TzFqSERSSXM5UmFhM212?=
 =?utf-8?B?dXRkYzM4TDMyMkNEU1RQWTlYeFhjRWhpTzNsUFpxY25na285SnYyL0M0SnRS?=
 =?utf-8?Q?JmLzIMKEhYfE0Kow=3D?=
X-Exchange-RoutingPolicyChecked: SIAhZsmxnVuPZOxlru6bHbfSMF0GeY5G52VZKSZKFpQMK+iVsUWqETTmLXcgjfius2cpqr68EY/SePlaTDKPlVUXYakQhg+CeDhBA7mUoz6vXgGV1wiyWyZgsKspYl6PODC4v/cxEMvZCGcaIQ1jVIfOadQ6vB4td9bZ/wg+oEgxfUCNSpMZyg+gTkiNwsqD09T/TGe2Ts/NO1CnKSHWRepbjE4P/K6Av7lpcZKducNH2T3d7pKLr6/hGLQy6sOJB0lOsfSZRKSmvPlNFaCgAaylMQmXKsFRWVoG0HJEYyenFiPNPUTaqFl5BWbC8rfZIn5ilVzAleEDIlbmAjfyOQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e4d493e-f284-4d24-c986-08df6012f2ec
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 10:04:21.2564 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iDXIdK50Ys/CFkMRujii9uAJcjtMaD/6WA8uOuiBUX+VSv6EVbW3R5fwmnLdlNIwPyEnvbUpLW5mW3707ze9KmfT7BNuEGAGQKvEf4RSPmg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7769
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 19-12-2026 01:00 pm, Riana Tauro wrote:
> An uncorrectable error in active stolen memory causes the driver to
> request a reset. Firmware then handles the faulty page for the stolen
> address, adding it to the permanent offline list and removing it from
> the queue.
>
> After the reset, this faulty page lies within reserved stolen memory and
> is no longer in use. When reading the permanent list or handling a later
> report for the same page, the VRAM fault handler returns -EEXIST. Ignore
> the error in this case, since the page is already in firmware's
> permanent offline list and is not in active stolen memory.
>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Riana Tauro <riana.tauro@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 13 ++++++++++---
>   1 file changed, 10 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index b759fb11de6d..606d45f0a0af 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -351,10 +351,10 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>   	/*
>   	 * Handle return code from address fault handling function:
>   	 *  0: Page softofflined, remove from firmware queue
> -	 * -EIO: Address belongs to a critical BO/stolen area that cannot be offlined
> +	 * -EIO: Address belongs to a critical BO/active stolen memory that cannot be offlined
>   	 * -ENOMEM: Failed to allocate BO for soft-offlining the page
> -	 * -EEXIST: Address is soft offlined but yet to be offlined by firmware for second
> -	 * occurrence
> +	 * -EEXIST: Address is already soft offlined and pending firmware offlining on a second
> +	 * occurrence, or lies in reserved stolen memory and is ignored
>   	 */
>   
>   	switch (ret) {
> @@ -365,6 +365,13 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>   		xe_err(xe, "[RAS]: Page address 0x%llx belongs to critical BO\n", page_address);
>   		return ret;
>   	case -EEXIST:
> +		/* Reserved stolen memory is no longer in use, no action is needed */

In case fault page of stolen address, if Firmware is handling to add 
permanent offline list and removing it from queue

then we would not see CPER emit and ras event for multiple of page fault 
on same stolen address right?


Thanks,

-/Mallesh

> +		if (xe_ttm_vram_stolen_reserved(xe, addr)) {
> +			xe_dbg(xe, "[RAS]: Page address 0x%llx in reserved stolen memory\n",
> +			       page_address);
> +			return 0;
> +		}
> +
>   		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
>   		       page_address);
>   		if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
