Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3B4606A690
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 13:41:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JkQ6GXFF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9075810F35E;
	Mon,  7 Dec 2026 13:41:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 248A510F35E;
 Mon,  7 Dec 2026 13:41:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796650870; x=1828186870;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=8DgDipbhlmNbkE94NgssKj5YONa1dKTYM3Xv4VJGuC0=;
 b=JkQ6GXFFcE4lSBW/9eczkDCGdDYTG3Aju1qj4gIr74WuwVP4/6d7sRff
 qyEzxrCifwV+Yo8oytuwK1/Nqc3uScSMOW/I9jJ99KO1d2su49A+rOHc1
 9psZcva8wUg3Fh63v/IMznpEv6KMY7uW38wLqLM/1PgNliyMJLG8Ru2pl
 WvLwmO/Vqi58TylAZiMtE6au7TzX5e3S7m4yzWqspKAiu7Bd60O2n2y1s
 NFLL8fFwgOmJly3e+R9Nd5KyyR6iDV/IYr6w7omWnyYgcSwtkcFpr+mGt
 IglxifQxF7VOaACbaw9szDDZZZyYbKZLVyq0ZANNcjqrfPOD0TErIQLgr A==;
X-CSE-ConnectionGUID: wgV56lp5S7SiQ8KOAYbBQQ==
X-CSE-MsgGUID: 2dcw3TuDQiWcgmPxZtBxng==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5664562"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5664562"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 05:41:09 -0800
X-CSE-ConnectionGUID: ZH5YFDHmSyiCJeUbmlo1PA==
X-CSE-MsgGUID: Z8hzf/YlROa3smAULPNdwg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15231496"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 05:41:09 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 05:41:09 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 05:41:09 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.24) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 05:41:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tljPG9oISwuboeNTANDN429SmAdAby+DzD2Aq4CWmM/agmcEIJJolJzjS9IEbggCjQ1/8bYpwuIK540LbIpVuBzRm1i2oHHq4Hr3uFr5u0pT0aEqeHAxOtZ3FOJgA7JWw61o4J/7UtT2NuT9HqHjqp13CZG17hUsvdD6e4DBqF8BtWptNtGhJIOyBJOvLcbfVWypXoIhNBovQtdREedu5Cox3lIg77F4AW2jeY55VevjpwbGY0X9ivlg4RtpXS5wXnCVdXIwr8jTEGC4OJgoa5fe/mKsAW1v4xU11k92YoG18d9kh4rWZJF6bo5S95o+3VroA3XzpXeiqSv78QPYvQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8DgDipbhlmNbkE94NgssKj5YONa1dKTYM3Xv4VJGuC0=;
 b=raxZfl/wIdKlV4H6SBXQDEVvyppO/nZFFvr/84THoItFBbnIO7DW5lMXywDapc/0t5pAttawZv475wFt2CdyvRtLMTLFgS6wK9dtZwo+MQH+V/oUM1uK+vEyXBPrfS1hVfCwOKJCIp3g3bgELnkBs++XIFe2SVMQliIEhhk277O7d5hlL8Pz3nri82lhTsCT8GPMx7cVj0920E6bZHMGdB5c69kff/vqg0AQYZe88yxFc9aN81ZYZKSRjwBsSuVz5v9t/Uq7Jbe+nX5HhptUvPGomaNRe5GwqGKCLsq3MXeBYJ32snRfGYKu5KjKuzyyfLaYOAQkVAMaaILpCvSghQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by DS7PR11MB8781.namprd11.prod.outlook.com
 (2603:10b6:8:256::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 13:40:48 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 13:40:43 +0000
Message-ID: <6bc01afe-9196-442f-bece-78377df1221b@intel.com>
Date: Mon, 7 Dec 2026 19:10:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 5/5] drm/i915/color: Disable 3D LUT when its plane is
 disabled
To: Jani Nikula <jani.nikula@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>, <intel-gfx@lists.freedesktop.org>
CC: Swati Sharma <swati2.sharma@intel.com>
References: <20261202143225.3049308-1-chaitanya.kumar.borah@intel.com>
 <20261202143225.3049308-6-chaitanya.kumar.borah@intel.com>
 <cde61d0daa6181e98c57f393d50ef85e1daa721e@intel.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <cde61d0daa6181e98c57f393d50ef85e1daa721e@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0077.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::18) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|DS7PR11MB8781:EE_
X-MS-Office365-Filtering-Correlation-Id: 2bbbe3b8-f193-4e1f-7850-08df5467b0a6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|11063799006|4143699003|261009223027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: PpX0fyZuWRTFmHM+KFbVIsKA8t6SIAbwLsqrfWRmJPN1uamTfD7hU/29QX5yHfeYiSgItExjo8StcWbm7YelfYdRrvwp/z2lUW0avibxKv7v81XMVWyhuKn5EKg6qzRmAcZ6VLhTELhiEu+SXQFEfK3RCNuIV4CWOH9Q/gYJye/ysAGcbY0fCIO3TlV6u0QmZOk0mtb4taShorVuN0swHt3aOjgE5vtw+mJ2A1Qib1xbY+SIMqu8ombrNwQxIKivPmckzjZpkKUSC3/dO5ClplEFTWiyqfBw4t6ju+HNfP39SpbriZNXqoSdFktXwkH0kEnEXtGkuWidqwzZV0CwMDTcETS2D/HFBr2nwM3mBrT//+thBouRuzoXyDB25T5n3BRHcUj2Scdl/P0pGn8ltvoQvDDSbH6Tm2FBbGzOoBWseu/13IuOUEyAMn7GROGnH300TaQ5076fee7j+2jvJECarrhQ7RWcimQc1cCQ7AWpjdVuJRnqWRWXbtDNgbl9kXPnkTmdDb1BIUdT5xaAHdUrMVRmlmKm9OYK741DiujciLvC8m72Qn2J1M6ETI7Lxhjp1Qs8dUJp48JoSuTt24gzCgx4iweWYNGTSMcpS5A6QIDT9tRsQhDzQhp6Tc/ZREgJ4V8+QJbzp2wyv0KrL2W6tJkvwPp7tZGsR7Vknio=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bkN6QzN6RExkb0hYT083WkU3Q3hOSlRqMUlXZm5LTWYxbk1reGltbnlqamps?=
 =?utf-8?B?SUlMcTEzeFUwb2lpMHFXK0g4NDc0dXV1NWswZmJXb0J1dU5TWGw4WkU3UVpz?=
 =?utf-8?B?d05qOW5oWXlTTVhDVDdMcE9WTWJKQ0RvTzlmcHc0UVRVVmY4RjlTMWw3Z0Zv?=
 =?utf-8?B?bDhQY21STGNIVTlkclhnQzZvUjM1cWV5WDZGL2VxQmpCM0pGK0RRUWJRSnAy?=
 =?utf-8?B?eGNlZkZmeWxsMkJqRTdzd0paVWk0aS9lOWNVL09hVGZ2QmJTMW9NdXBiQXVm?=
 =?utf-8?B?bFlrUDg1Uk04ajh1R2wvdGZkQlY3Sm8yNUh0bi8wVkNUM2srdWpvYTJ2aXls?=
 =?utf-8?B?MGxPKzExREU4U0c3OTllL3ZFeXQ4UThWUlRFaCtNN0FCbXp0dXQ3QjFvbXpN?=
 =?utf-8?B?alNJbzZwbnU0OG9WMjV1cE9VSFhlWGNRQTJCM1YrNUVzV3hyWEM3MTJlL0pl?=
 =?utf-8?B?RmhzcDJST2FlME5hMzlnOElBeDJpbXpJN3J3aWNJbUtqTGc0Z3pOZkdSdEx4?=
 =?utf-8?B?bWxMVklqVmpZT2VYcS9weFJaelZ1bzd4YzNYM3NHVGNVTmJieG5jRzhrL21p?=
 =?utf-8?B?UGY4VE9qQjF0c3hMUHJkb2VSNVZIT3NuMnRIOTZDbCtlSXdRVEVKUlFKbDU4?=
 =?utf-8?B?Y1p5Vkp3ODZsQlA4ZmJEUU1pV2w0OU8zUmlDa0FJamduR0YzUXQyWFpCamI0?=
 =?utf-8?B?SXhOaGhVVkRiVXlEWGdJbk5HNVRDUG4yWDc0MFh4Sy9zS1hGUzU5dEF2NjMy?=
 =?utf-8?B?eVlNVDA4VXhNdzRjNURzNU16UXZ4RkkvWldINHlCSzk2RUlpYUR5cUhKL0xo?=
 =?utf-8?B?MHVZL0g3QWpwQW5oSUY3Ly9rV1IwY0pzWWZZMDQ3c1hnK0pOYVdqNUtXRlNG?=
 =?utf-8?B?RnVCZk9XY2gzRXVSTmptenFsazBFVXp0d2lvU1dpMFdKMGZNcHoxbDFjZFdu?=
 =?utf-8?B?L3RiemVaOHBWcGhSMEVtcVFodkJDMEtuQkRvYnNVUHJ3QmJORUtLRGtmc0dr?=
 =?utf-8?B?Q29CLzUxaitKYmVMT0FDa1h2ZU5CdExZNW1wVFd2U0xuNys2a1Y2VGwxVmFN?=
 =?utf-8?B?RExBRm5WbXZaYzZuOVNDdk5KZVhaTWhqVW84QnVOOTF0K3htZHNxL3JUYkF6?=
 =?utf-8?B?ZkF6R2lOT1BZQVlIOHJsOHozaGVySUg3QWpVUndNaVRRQXpZSzVFZklTS2tj?=
 =?utf-8?B?VlI4bUNDdzEvV250YmtNcVduTnF2KzAyTkQrTFhrREZUdktsVVdQL0RCQ1Zp?=
 =?utf-8?B?UjloQmRKNEF5WkVoZmVreHJjQXZuM2x2VitVVVY5WWJmdzRpWm5ZTzNIL0NS?=
 =?utf-8?B?V1E2ajk4NHZud1l4dmtXV0hobWtyKzRlMHA2RFhtMVY2U1o1ZERyMjU2ZHln?=
 =?utf-8?B?RkdEczdiMTlwQ2JTRnovREJBOGM4MG9FMzF3WHZlZEQrTUpINWY5SnpPc3Ba?=
 =?utf-8?B?ZCt4QTc5SXVINVZzSFpjN1BkYmVhWVFnVlFHY1dxYm90N2d1WGJKZEpOLzd1?=
 =?utf-8?B?TXhDTjNFb0ZNdUZ4T202R1k0RDhuVENSWlZwa2FGaVNMU2VDWjNzblhZajBN?=
 =?utf-8?B?cnVhY0RyWlIzMWJFVXdhZUI5OFpxenp1WnlHd0wzTWpyNnR3SjdlaXhNU1p4?=
 =?utf-8?B?STBvRDlsUTN0SndJMUc5dkF3cjhteFJyWXl4OFp1cFhiVElwQ2NpdjhsUDlS?=
 =?utf-8?B?QVFTRHplOTcvK2Fic3dzelF6eUZ3SmsrbVd1ODdyYVN0OFhUYVMvQ2N6cVJV?=
 =?utf-8?B?NUtGK1lmbnFXVW9tdU9CdWY2Y3AvakpXNkNvU2dRaFdTdWFZait4Q2F5QVFT?=
 =?utf-8?B?eHB3eUkzNU04aE9ZckFoNWVuZXV5dmczMUkzbm54dXZJV2dROVpSYXVaK3pN?=
 =?utf-8?B?Z3ZKRUtJZ1FyTzZBc0wrcTYwNG1FR1FWTG9QZ1R1MHkzVm5DRlVVWWlCSVgr?=
 =?utf-8?B?UWk1RVI4S0Q0WHBtMmFDdnlTY1JPS1NCL0JQelZkZXRIaGVaMERUSDdNem9R?=
 =?utf-8?B?M211RXNhWC9aODlKd3ZCellmZkF2dVJYNGw4eS9kNXhKSHFXdGM4M2cvTWFZ?=
 =?utf-8?B?cGdnNXAyUkp0TGdISGhNTFZRYS9iUzBrN01rV3Q1SHdGVElTczhzOFFRWEJq?=
 =?utf-8?B?T3NCQzRaek1HMXM2cUJsUGsyR016VVVub3pnV1ovNmxIeFJrL2gyME1jSzNZ?=
 =?utf-8?B?azN4V3hZNXU0SFhXb0Zpdit6R0Y5Y2UvUTFObzcyUVNKUVZtM2RJSnFqd0ZQ?=
 =?utf-8?B?ZlJMaEtKbVI4eENlT3cxUXc4NjBEVVNtRHk4d0ZKV2NsZHpmVzNPZnM3Zlln?=
 =?utf-8?B?Zm0zb3Z1TytXNHlIS3FFYlN6NWFPTnM3dU5TUlViVmIzY2VRS2VuYWpJQ1VX?=
 =?utf-8?Q?GEnJjwc6yRgVI+Ig=3D?=
X-Exchange-RoutingPolicyChecked: e7RPxdc34NsYk+0IpNsuFTqL0mVPHbk3KX5YSEhMhyQPtMe2I7ceEQK16arThZcggHVo358VOXfv0hZjxuib/+iBT/OlLdBJ7UbnW2klfyYmR+ZHAU33A9k40q3FzNKJMjvBnF3ZA1SzwJSdUQhCFPz0Y4FgdHTrFrPiG79TXe4r8boWRC/Iq5BJXb1n4EOIvY7spDU0ZhRK2hRflkJ0aExZW8qeirActExD9xcEI9y/oR7zhthOt6SqhZPbySbWEIjjhPW3K+vJlEXJILf0JngGfro1lJBBLD2lUNbz1suNIWgJLhcjuVXPbVswaxfGzoeHwFqUvl5X8Ygbkm19Jg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2bbbe3b8-f193-4e1f-7850-08df5467b0a6
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 13:40:43.6743 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fNKc8pidG1hyZJBTGxg3qJKYPDeyMK+FygPMnwiwKvBNKWKXparBFi5/qeZVUmOKtgaloNqno+4SzCb1blfP93oHLA/byUCH39tzrO6hCzU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB8781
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/7/2026 3:33 PM, Jani Nikula wrote:
> On Wed, 02 Dec 2026, Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com> wrote:
>> From: Swati Sharma <swati2.sharma@intel.com>
>>
>> LUT_3D_CTL is only written from the update path of the plane bound to
>> the 3D LUT, so disabling that plane leaves the LUT enabled. That has no
>> visible effect, since the LUT only applies to that plane's pixels and
>> the next update of the plane rewrites LUT_3D_CTL from its new state,
>> but it leaves the LUT enabled with no plane to drive it.
>>
>> Clear the 3D LUT control register when the plane bound to it is
>> disabled.
>>
>> Fixes: 65db7a1f9cf7 ("drm/i915/color: Add 3D LUT to color pipeline")
>> Signed-off-by: Swati Sharma <swati2.sharma@intel.com>
>> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
>> ---
>>   drivers/gpu/drm/i915/display/intel_color.c         | 12 ++++++++++++
>>   drivers/gpu/drm/i915/display/intel_color.h         |  4 ++++
>>   drivers/gpu/drm/i915/display/skl_universal_plane.c |  2 ++
>>   3 files changed, 18 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/i915/display/intel_color.c b/drivers/gpu/drm/i915/display/intel_color.c
>> index c5cb415594ca..cd611593277d 100644
>> --- a/drivers/gpu/drm/i915/display/intel_color.c
>> +++ b/drivers/gpu/drm/i915/display/intel_color.c
>> @@ -27,6 +27,7 @@
>>   #include "i9xx_plane_regs.h"
>>   #include "intel_color.h"
>>   #include "intel_color_regs.h"
>> +#include "intel_crtc.h"
>>   #include "intel_de.h"
>>   #include "intel_display_types.h"
>>   #include "intel_display_utils.h"
>> @@ -4293,6 +4294,17 @@ void intel_color_plane_commit_arm(struct intel_dsb *dsb,
>>   		glk_lut_3d_commit(dsb, crtc, !!plane_state->hw.lut_3d);
>>   }
>>   
>> +void intel_color_plane_disable_arm(struct intel_dsb *dsb,
>> +				   struct intel_plane *plane,
>> +				   const struct intel_crtc_state *crtc_state)
>> +{
>> +	struct intel_display *display = to_intel_display(plane);
>> +	struct intel_crtc *crtc = intel_crtc_for_pipe(display, plane->pipe);
> 
> I really didn't dig into this any deeper, but the "code smell" is that
> adding intel_crtc.h and using intel_crtc_for_pipe() is wrong.
> 

I assumed that for a joiner secondary the crtc state's uapi.crtc would
not point to the right crtc, like some of the other uapi members. I was 
wrong :( I'll go with to_intel_crtc(crtc_state->uapi.crtc) and drop
the include.

Thanks for pointing out.

Regards
Chaitanya

> BR,
> Jani.
> 
>> +
>> +	if (intel_color_plane_has_3dlut(display, plane->pipe, plane->id))
>> +		glk_lut_3d_commit(dsb, crtc, false);
>> +}
>> +
>>   static void
>>   intel_color_load_plane_csc_matrix(struct intel_dsb *dsb,
>>   				  const struct intel_plane_state *plane_state)
>> diff --git a/drivers/gpu/drm/i915/display/intel_color.h b/drivers/gpu/drm/i915/display/intel_color.h
>> index 02ef30390558..9c7da2d2d77b 100644
>> --- a/drivers/gpu/drm/i915/display/intel_color.h
>> +++ b/drivers/gpu/drm/i915/display/intel_color.h
>> @@ -13,6 +13,7 @@ struct intel_crtc_state;
>>   struct intel_crtc;
>>   struct intel_display;
>>   struct intel_dsb;
>> +struct intel_plane;
>>   struct intel_plane_state;
>>   struct drm_property_blob;
>>   enum pipe;
>> @@ -49,6 +50,9 @@ void intel_color_plane_program_pipeline(struct intel_dsb *dsb,
>>   					const struct intel_plane_state *plane_state);
>>   void intel_color_plane_commit_arm(struct intel_dsb *dsb,
>>   				  const struct intel_plane_state *plane_state);
>> +void intel_color_plane_disable_arm(struct intel_dsb *dsb,
>> +				   struct intel_plane *plane,
>> +				   const struct intel_crtc_state *crtc_state);
>>   bool intel_color_crtc_has_3dlut(struct intel_display *display, enum pipe pipe);
>>   bool intel_color_plane_has_3dlut(struct intel_display *display,
>>   				 enum pipe pipe, enum plane_id plane_id);
>> diff --git a/drivers/gpu/drm/i915/display/skl_universal_plane.c b/drivers/gpu/drm/i915/display/skl_universal_plane.c
>> index def4798f8502..e4f720569ca6 100644
>> --- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
>> +++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
>> @@ -925,6 +925,8 @@ icl_plane_disable_arm(struct intel_dsb *dsb,
>>   
>>   	icl_plane_disable_sel_fetch_arm(dsb, plane, crtc_state);
>>   
>> +	intel_color_plane_disable_arm(dsb, plane, crtc_state);
>> +
>>   	if (plane_has_normalizer(plane))
>>   		intel_de_write_dsb(display, dsb,
>>   				   PLANE_PIXEL_NORMALIZE(plane->pipe, plane->id), 0);
> 

