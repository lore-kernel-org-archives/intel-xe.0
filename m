Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6F5B4606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:49:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vh+yhxwH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1150A10F8AF;
	Tue,  8 Dec 2026 09:49:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 57B5810E3EE;
 Tue,  8 Dec 2026 09:49:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796723385; x=1828259385;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=3yhYbKaylqw8VIJqcSVz0gZeGAq9h2Nh2VdvvXij5bk=;
 b=Vh+yhxwHjSaUHgEeE4uysnALKU9YdTO16iEyymaue2soHSW9WxFsqFS8
 Y0xUMKep7TBLn3JlC8mgcaRxk421cthZyWVFgh9BQ7uF2AnnK1bSO5AG8
 Gn9/5uv8TQ9/e05KgqxxBeeCqqipaU+JZaOIlAQ0HxxckzXWA0syODDgk
 6ygnJujlbcjQbQs+IrRV0Vc0AX1TojYCxMLzYCZ6GiOMoNi5uM7/Eos54
 bSUpC6Uv9M2pAXd2GV+4Qdh9wiT5ZvoTP3XM/tJmjRwrLxSmv9rSBpiDL
 IBPRN5+txc6RoP5Y33FnHjW5yfzSoYTbmZHPxA/1/sHWa6uXD6nZrNAw/ Q==;
X-CSE-ConnectionGUID: IWD1jqlgSjiBO+iap1bMnA==
X-CSE-MsgGUID: juEWNCZNSQyWYzuqJq0G5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5597361"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5597361"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:49:44 -0800
X-CSE-ConnectionGUID: J7ikE6jaTumgkB3y2Qzdgw==
X-CSE-MsgGUID: gAsJ8aB4RbqaWPM39I/RtQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15231235"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:49:41 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:49:40 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:49:40 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.10) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:49:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ebsP0Lo0ok6TAiBpz5llQ4jCz1xAEjcLA4Fx87fvIhYeIH0aW52u97BNeh7tYH0PbkRJnHRB6qW0sgGZrO5jBoy7AAU3WcmpqPPlL5s2bwQt5XPLNZDtwFG61NsadXWBecNn7BxzSl627PhZHNmOhWMIK2F/jwjBoBM9tbXMSfsZWEuiz1PegkAShA0tmliDtSm8k/8fh/jHxi0nY1ZEJ7rgS6DEnBnr0KL9g1nJXCKNSAmyqJQVpGh/i2hF4/xHJYE60cc1jOlPOod4arCNuIUuO2BRmPYmjRHVqQTEDRXIq3xo7W1adXVDCFeSSs8qUiW8KjMINqSc7lorcCj5Ew==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=3yhYbKaylqw8VIJqcSVz0gZeGAq9h2Nh2VdvvXij5bk=;
 b=dJa5lhpqvN/xS8eKYcqZk5kO8+VTZD8CqpIUR27NDNZNrQScOl/yuEbkvX74q+5kQRZGnnwni8XCwgpWwWj1FTCeuUFstgq1lVm8m1YKxGe40e0yhKhHUTS3Bl46PDtBovzlQ1Rg2IHEVFwHIBQxbxs3WW5JDPbKtG1HXCWJ5lBibnwEQ26oc3Q9Wr5j7/Vbs7CrBrYNA2FZabEJkr+a/wGX918IZCufTLV3nF07IqbrgOXMtobHD35kYHxOKE/Xr80gMWO0/g8i8ziUa7coNxwga/FdXnXSfqPUYUqPbs+uo+odEE/6L7/3Qbn15U1abXXjb3TW+5UtlFrjXl95vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DS0PR11MB7357.namprd11.prod.outlook.com
 (2603:10b6:8:136::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:49:31 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:49:31 +0000
Message-ID: <1bef33a5-d705-46b1-816f-77633bc8b6f6@intel.com>
Date: Tue, 8 Dec 2026 15:19:22 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 16/18] drm/i915/display: Show transcoder sync state in
 i915_display_info
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-17-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-17-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0P287CA0010.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:d9::15) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DS0PR11MB7357:EE_
X-MS-Office365-Filtering-Correlation-Id: fcfe0983-ab0a-4810-08a8-08df55108e7d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|260925022911599003|260925021911599003|260925021311599003|261102123227099003|261022075727099003|261021121427099003|261021123027099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: tMv7x7EjEUODl+hXiEhLBAi7xI3pSTKJ2/FZGFvVtcWDXcxuG0ZeW9edtBo5ToCMps6n5RpxS2qyqGNmZryqcNuJTCRol8PTd6k7GVAL0n6phRBlvi9kYK8EhqeJGHJ+OlAMkzhBnvR8p9/7j8Rzms3dLJKNzVJqOASp5k3MyDUGT9d3D1LAKPmXNHl5Z3P784EBpMylDFK03fKRShwi+i+GEzqD8sJ7HpOi8bs3+WzICS2P2Necg2MGxcjznWQIMEGRy1/UJ4Lf5v8kFjYJpnMJh+APxHdNbKqWosRkf+Mqlfy9FCHNkC0WHSp2y58xc5w9prhbfUFn9Ybm65VG0esnaXhkfHkO7g/eNIenfInrRGtlQbkqW1D7Nhde4n1zPU3tjqshHnaYtrh3BvTJIRl4ESFkH6QrcOhza7YYQqxHIVS4D5kYXX/Yc3mZaJIsp6F+KNcIuNwDInKv25Ha4cWjuf92IpD7BWWD2DM+EGwIhWYeyzejiY3ljmjAhbqAaIlYWcFQupWvhdFzSPxKqUJVaI2OAr0+AZcW4jg3kUCuCGYK3vgi9gybIpECdCr2FkRLS321j7IW5g/yeB/V46IbrRtFu6E5qxep2G3B++Gmugaxiho/u0kTUAuFDtyzV5JPGGWzpFRQsm0z64Vc/1r1CtM4OOjDhdH/dy2ZzLw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(260925022911599003)(260925021911599003)(260925021311599003)(261102123227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cmdhazNsSy8rYnluZFRkMHlLK3Y3YmpIai9FUWxtUnY2KytiZEdlR0ZZaG9h?=
 =?utf-8?B?alBTcUJ2dEE2NXNGN0VkVFd5ZExxT2tpK3hTdWdUVSthQUpzOUVvdkRwSnJV?=
 =?utf-8?B?OUlXbnk2ZlUvWDBGdzJydmZSZmJlRmhLRkFIZVB0U29qdVR1bXM4S2JZSFZV?=
 =?utf-8?B?MStOSkZrUitodXJDNTFaNW43aG54aEprSUYzRWZvRjE2MWFxOHJsUXFWbHNB?=
 =?utf-8?B?NWRNeVdoYmE0TC83dVI4aGgzeS8wSEhtZUxWNnBzbDBvN0R4MzRRak5VdGJv?=
 =?utf-8?B?RWJuenhKMERqUE9oaGdOaFliWE16aTBmcm9ES3E0Zi9rNitrTFIzdjlEbExX?=
 =?utf-8?B?MVllMlFOSWVmZ2xqdFI3VGU2dUQveU80RlRXL05hSEJyYzBneHVDZURhdlR1?=
 =?utf-8?B?Z1dBcVdIWCt2Ri9SS0N0WHpLZGpnZDRnV05TaFZCZWpUazNoejIvMHNtL0RX?=
 =?utf-8?B?d05DQjFGTFVVN0Z1Wm42aEZRM1RkRE5CYUVuTVhnYkFmd3dtQVo3NDVNb09h?=
 =?utf-8?B?VFJ6MTUzSFVVRUt5YXYzSFB4c0tTSUgyaU1jOVUrZnJ2WXdVVDVsMEdnQVhw?=
 =?utf-8?B?ektEMDk4RTNaclJrSHRFWHZBN2xFQ1lsQzg0UGMzTmdLSWliRjFLaEpsQjRk?=
 =?utf-8?B?ajJjNHZYa0Vob0Z5WkRyMHpIVFR0L0I5Zi96YTc3dytmUjJMZWtlTGxnVjl5?=
 =?utf-8?B?SEZSTU5kc0hzZ0FWdUNhMUZFLy8rWG1xd1BJL1VUNUtpaldZMFdIZ2I0Njh6?=
 =?utf-8?B?SWJyWWZhcS9WdnpkampoNFV0L2QxNmRKa3hGdm81QjZIalFmSkZLSVVqd2dV?=
 =?utf-8?B?b1FrdjN2eG5QRytVQTZLYlRsTU1GYzlqbTYzR05mSTRsRlRBWFo4bk5IYnNo?=
 =?utf-8?B?RlhEaDhBaU1VbUJ6eWFmSzhWK1VrTWRYVVFzZmZabTJSdVRpSnhPNml0blVM?=
 =?utf-8?B?RUkrSktOTVFvbkJFNjA3Z1h6dkN0QmZhdVpmV2ZSVXcrR3hxUGMza3pSSzZD?=
 =?utf-8?B?dHMyL1BqRXFZSFFzeDJKRzVNNlNRZzFaMHpZdFJ3aGdUUlhLdllZZElscXRh?=
 =?utf-8?B?b3YzclhhdWJBN1A0anpiak1WSkZwUEMrY0FlZjBPTHJhUDlxaCt0czRvSjM0?=
 =?utf-8?B?aEtEVDN2U3ZzMUFKYjhVWWxpTjl4U3NmWFZ6TUlRRlphSWNybmVqSmZCN0pQ?=
 =?utf-8?B?VlpsWXJiL2tiYlM0UFdGZE4yd0h5VFY4VG9GRVNYNEVFbm1ydFB6T3JxVU1F?=
 =?utf-8?B?eThDWmJFR3JiYkhOd1B3NzNqa21rVXJpSUlIbXVzZmNncU1Gd1V4b3I1ZlND?=
 =?utf-8?B?amt6Y1FhemFrbEliUW81SXNlRVZiV29Xa0tkdHoxNEp4OWx3QjRnclEzL0Fy?=
 =?utf-8?B?U3FtNXBKSjlpTUhhWi9QYW9IUUx6RStTS2Z0OFI5eG9oQ2ZuQkthSkdtUXBm?=
 =?utf-8?B?WTQ4d3pzaHZEMVNDMHRtaGd3NGc2SW80bVhKK2lBa1MvQ3JZNmRJZjB5SGFi?=
 =?utf-8?B?MDlLZXhFZjJ1eHlHd2o1ZGVKdnZ4QnhITnltcktEZ29ZZXN2YlM2MjM0RlA3?=
 =?utf-8?B?NHlJczZNR3h3SytHc1dsYXlZTk1XV0NqVU0va1c1UGJ6TUlFV0VIZk10TEF0?=
 =?utf-8?B?MnlpZFcxTEdDT20zN3NTTTUyT2xOaWI2RkRYWU14dG1tWk5TNjRoRjNnbTJW?=
 =?utf-8?B?T1d5QlU3QWVYUWxvUXVCSVkzckZtMUExNk9KR2pQbE4xY2tEdyt1U0o5ZjNW?=
 =?utf-8?B?L3BDbUtrZEphRTIvY1RRZnRsVEdLUnlhOUYrTGxLNStTbDBkZGpNK1JOVExv?=
 =?utf-8?B?L3dhcU1xOXNNQkd2Z0ZIS0cvV0wzaG1iUWw5TW9qTVRsek1Vdk04WVZWRDVX?=
 =?utf-8?B?VlBGSEc2TXZHUjBPZXdBVjFpTUdObXdFUzhFWUN3NFVXNExMTjdHVHJTUGhE?=
 =?utf-8?B?SkRRZHlQRnM5RlBnd0F5UDVodUVDVXY1cG5YRTBQdlJhdGJGOFFyMlRsRUI2?=
 =?utf-8?B?SmxNQkZza21kL0VZeDB5ZUJKLzFuSXRZM0xNUjBwZHJxYVFXYW1qQjl2TUpU?=
 =?utf-8?B?N0lXM3hZUktZWlhDWThqRVBCUFFqMHk5bDZiT213UXZ5Y0VOelNOYk40Kysz?=
 =?utf-8?B?Zzh2bGhLQmFBRm10VHNod2lIVDA5dzMrRkdwd3hXSkpsYVNYR3AwanBEL3Iv?=
 =?utf-8?B?TUhkY2xHbmdZc2JkYjVldndlR0Z0NCt3dnU1eCtvYjlyM1BLbGJCbElwL0Yx?=
 =?utf-8?B?L3hDelZRM1F5dTNOU3lBM2l0Z2s1MDNheC8rV000amg2MnJVdEh3M3pYUUow?=
 =?utf-8?B?SHRRL1JPa2pTUTdUcVRnWldlTG4vcGpOcjVzbXYyZ29jY3FTTlJpQm9NQ25L?=
 =?utf-8?Q?CMUVhlh0+wtffeBs=3D?=
X-Exchange-RoutingPolicyChecked: H6cqZkXcAbTDgjFL3xKvE9hUnbnUnBP3FWunVM8ay/twKOQJiAJdqAQiJEpOjzJiOrAZcuNE10329oPib3gDH98ynk4i86wDcmOfSBQMvcU4KtN338nZGySfWf01ClhzYTRxna8wfvXFZmQtIOTAOeui7QmfUD8UgCvyT/0msD7oGdOyfYt+8gifA/AJXK3T3PaQRhJsouymyzZ2MdPi1q3gqNG1Ubgtyi4IVdI7xG37qpNZiKEc13pH0SLGNnYfIkjMj6LZPUG77u7Vt7RfrOIsaoBAdsln/K6r2R42lcFF+nG2aG5ZaFXnVkzClJYPxHcJCyesxSj5bCxM2CIusw==
X-MS-Exchange-CrossTenant-Network-Message-Id: fcfe0983-ab0a-4810-08a8-08df55108e7d
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:49:31.1270 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CvSDOrpnaZxgxV8G1rMscA9nKdOwBM8FlrpL3HY3t/8DZpyaIfK94ZNqci2K7kiM/He4Z/o8fsUYwEVL91cQFz2SpYGWbVi+TuZmXXOKURw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7357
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> Print whether a CRTC is a port sync or pipelock primary or secondary,
> and the pipelock config of a secondary. This lets IGT check that the
> tiles of a tiled display are actually synced.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_display.c  |  2 +-
>   drivers/gpu/drm/i915/display/intel_display.h  |  1 +
>   .../drm/i915/display/intel_display_debugfs.c  | 22 +++++++++++++++++++
>   3 files changed, 24 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index 3ce4d6c3d764..adb4e49bfedf 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -173,7 +173,7 @@ icl_wa_cursorclkgating(struct intel_display *display, enum pipe pipe,
>   		     enable ? CURSOR_GATING_DIS : 0);
>   }
>   
> -static bool intel_crtc_is_sync_secondary(const struct intel_crtc_state *crtc_state)
> +bool intel_crtc_is_sync_secondary(const struct intel_crtc_state *crtc_state)
>   {
>   	return crtc_state->sync_primary_transcoder != INVALID_TRANSCODER;
>   }
> diff --git a/drivers/gpu/drm/i915/display/intel_display.h b/drivers/gpu/drm/i915/display/intel_display.h
> index 4b31eef229ce..3db20ef2a910 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.h
> +++ b/drivers/gpu/drm/i915/display/intel_display.h
> @@ -366,6 +366,7 @@ intel_cpu_transcoder_mode_valid(struct intel_display *display,
>   enum phy intel_port_to_phy(struct intel_display *display, enum port port);
>   bool intel_crtc_in_sync_group(const struct intel_crtc_state *state);
>   bool intel_crtc_is_sync_primary(const struct intel_crtc_state *state);
> +bool intel_crtc_is_sync_secondary(const struct intel_crtc_state *state);
>   u8 intel_joiner_valid_primary_pipe_mask(struct intel_display *display, int num_joined_pipes);
>   u8 intel_crtc_joined_pipe_mask(const struct intel_crtc_state *crtc_state);
>   bool intel_crtc_is_joiner_secondary(const struct intel_crtc_state *crtc_state);
> diff --git a/drivers/gpu/drm/i915/display/intel_display_debugfs.c b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> index 3289535650aa..de9291a900d0 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_debugfs.c
> @@ -540,6 +540,26 @@ static void crtc_updates_add(struct intel_crtc *crtc)
>   }
>   #endif
>   
> +static void intel_crtc_sync_info(struct drm_printer *p,
> +				 const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +	const char *name = HAS_PIPELOCK(display) ? "Pipelock" : "Port sync";
> +
> +	if (intel_crtc_is_sync_primary(crtc_state)) {
> +		drm_printf_indent(p, 1, "%s: primary, secondaries: 0x%x\n",
> +				  name, crtc_state->sync_secondaries_mask);
> +	} else if (intel_crtc_is_sync_secondary(crtc_state)) {
> +		drm_printf_indent(p, 1, "%s: secondary of transcoder %s\n",
> +				  name, transcoder_name(crtc_state->sync_primary_transcoder));
> +
> +		if (HAS_PIPELOCK(display))
> +			drm_printf_indent(p, 2, "start delay: %u, per frame sync: %s\n",
> +					  crtc_state->pipelock.tg_start_delay,
> +					  str_yes_no(crtc_state->pipelock.per_frame_sync));
> +	}
> +}
> +
>   static void intel_crtc_info(struct drm_printer *p, struct intel_crtc *crtc)
>   {
>   	struct intel_display *display = to_intel_display(crtc);
> @@ -581,6 +601,8 @@ static void intel_crtc_info(struct drm_printer *p, struct intel_crtc *crtc)
>   				  crtc_state->joiner_pipes,
>   				  intel_crtc_is_joiner_secondary(crtc_state) ? "slave" : "master");
>   
> +	intel_crtc_sync_info(p, crtc_state);
> +
>   	intel_vdsc_state_dump(p, 1, crtc_state);
>   
>   	for_each_intel_encoder_mask(display->drm, encoder,
