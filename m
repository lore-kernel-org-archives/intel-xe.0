Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 485FA606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 12:48:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Cx5oO+Xq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0270310EF94;
	Mon, 30 Nov 2026 12:48:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2ED1A10EF94
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 12:48:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796042888; x=1827578888;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=hL9i504+agd/CVqkxLrRic923UCZcHlYgeUsm7SlqhM=;
 b=Cx5oO+XqNkAxOfDNK9IEsFmZbwgjXoeuBp2+2CRM5960z/Z6qrnuZlNl
 iRa714xNzOpGeSXSCpifVDEm/CpQ9D4eXHmyFh1+7kbyx3NYvkQJsfbNA
 z+UPO5vnMDQIJiuzaSySOSjxkO/VkRzV9vFA9FbnJ+r4Gf3ylnN+Ny1iG
 XdREjz6AXWJGAQc/NUXtWpsOTJ4FOj6DCd8LQ4Y3HQHtjP8s0g0aCvFpu
 0PICETj3bCL5wHoqybXOT13hCBZUxhOrCmkqFYbNIuyNIpz28DKwED9CL
 YCdRrCMf8TNL2M8YmdNxbQ6TKyuqgPDioAvzCqSX3yhSOzX5N8Hs3cwjU w==;
X-CSE-ConnectionGUID: RZfMl1DDTMGe1Pm9OImdLQ==
X-CSE-MsgGUID: mqrDhNAPTIufC+ceLN8xrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4932484"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4932484"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 04:48:07 -0800
X-CSE-ConnectionGUID: a71AxvN6T22gbAgDAxABOA==
X-CSE-MsgGUID: cxJq/NsdTzC9rdj9ihduFA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13447544"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 04:48:07 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:48:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 04:48:06 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.52)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:48:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mJJehNxOE714yF4+OEmwj4XTcEzbIeBHaMY57orgBPnrXxSLnyNFQK3kxYkWeGA8lCXigPs1D8n5oo3mYJqxpz25PkzGX1mTribV68LUd9Hw5OBt+MkSYxt9BpYrBcciYVTvYAsK2STD7IViCjHpPUjAOjvOU1i/hqq/n71ZZLC6UjGIqJbzviJ8R9BMaY4Mn+Xdn6YsKGERHlAzLY5Y1d6MePzsju27IAd6hdlRo4YgDBriD1EN7TgLbPnPuwIYYz56ofkcBXnXYj/02UEJNuRGxU98Q27u7xs52sJCYJBwIEcxAJflVoePM2BM/ih0XClnsAXWURGuGsEjTC88sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hL9i504+agd/CVqkxLrRic923UCZcHlYgeUsm7SlqhM=;
 b=WDfKG8d9jTdnJcNnH/3pHJ5YbbwsJ91coSDHS2O2zmGc4rzAALZiitb0q6xvfM7xjaAeDe75ECNGnLgRie4uLePQL0zwMxENAD1klWJ9ulzEHHbK42FTPvvfn+kDkxFKv2ZYS6XIrwNaSABEjM+qr8Q2I1iT11xrtJtKnDs6jB25pRpVP7T+KP4+FggezrbcpNhsy0rGhT6ILXI+OhhqzdRVzm9u0p1hED7kl9Zq5cjXir3TvklXH1jVe4kPxJqyua8Ge/+rJQiJ91wWa6hDF0GY6Ud+3PpdEMnxX00OnIOjS9M2UDT1RKLmACXLHuuoWs4l9jIla5QVO8R5+avdXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by PH7PR11MB7073.namprd11.prod.outlook.com
 (2603:10b6:510:20c::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Mon, 30 Nov
 2026 12:48:03 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 12:48:03 +0000
Message-ID: <01e70e84-42b1-470e-b851-9ee4839cd0c6@intel.com>
Date: Mon, 30 Nov 2026 18:17:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 04/10] drm/xe/hwmon: Expose pwm[1-3]
To: "Purkait, Soham" <soham.purkait@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261128055923.3316956-1-karthik.poosa@intel.com>
 <20261128055923.3316956-5-karthik.poosa@intel.com>
 <df7d4341-0793-4065-a5c1-b912726fd76e@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <df7d4341-0793-4065-a5c1-b912726fd76e@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0276.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::6) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|PH7PR11MB7073:EE_
X-MS-Office365-Filtering-Correlation-Id: 080de867-9d1b-4db9-3fc2-08df4ee02c1a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|11063799006|261022105027099003|261022115727099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: H8pdt1T8r/Wcei3F5PjGYOk9Y38ecM1iryw3aL4C3x7GpF76ZwQzfejTMln4JXo8lpMNpGZ7qlTyna6u+tJM+akOAR2HS8C5dEyul/ptlafkosl+ff/1TpS0caCDfXkecUFs41SlfFTa6ps1yqhqY5YPgYzlmf4XBovVZv6gEH+CA3DKIeBSakydepMNUnSZEhG8BywqK2v3+Cp2iXmYDZp8QrkKxUBzFPYGW6K3WPmT2mej4wRLK0191mv5trF8Cu/1u7PkBEUQBN5GcImkeUnBCe1YlIup2CvkYINxzslGD5zb9xiPZZrI8p8HgNy3HIdzI8Pcm5JrhIGXeAUeJw0XsR2z99E8WK7zk1ksjaxeSlG1XfqfhmCAXA+4D+F34fGVAChfrxH1UDf8p0+fEB/MrsCWd6bCp0leyUlA3LHbA6ka3eWzLRNxlhH1rjAvCcGkbwiVvU6lRpUwfFBYIBfPYw5TSTF2aILZYEGkVQ567Cotg/bgWnqu+WYLtjFwPFqOsm03M3YZeU+2kx6qEDF0LA8zqsb5CbuVoFCVdnABc6Ob7LbUVLqrkxtshhVGwE6wof4hke98Wc+k2ltR3T4PEkxnSHRhW+tIU5svi9iswfU8Bwmse9rOTnXZtAxGB5kRQAs+xWVawzzCB/OF33EjrSyuJreu0r6QvwIoE2c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(11063799006)(261022105027099003)(261022115727099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGVRbDllVXUxbjVRSFhOcXZVWEJzSW4wdm13ZUQ2K1R6eitDMXFiUzVNcUhN?=
 =?utf-8?B?L3llWUs3YXlobkpXSjNQa3d0ZHRGUzF4YlE4c01pRWoxUG1ZbzArWFlPRnpS?=
 =?utf-8?B?c0huZ2hQQ0YrcGoweFo2RGtwYWRQRzdYTTZjQ29DTDlTRzh5dktIdTVUSFo1?=
 =?utf-8?B?NCt4a1JNMTByWWRlMUR0dnlkc3hTMnliYmFQQVd1UDBEYVFGRFpCRUhQSGNy?=
 =?utf-8?B?Tk82S2JSZVVjNklINnlqRzhuUFBscG83OWpyNXNiUmVxaFhJc0ZBT2lRelVK?=
 =?utf-8?B?Z2o3TXp6VmZhN1A1Q1cwS1U4ZlJWbXJicjdVN2RrblpTaVRCMWpiUEthaEl2?=
 =?utf-8?B?eTNhT3o5S1hPU005cjUweDBIN1laRm5OclkyVlZ3Y2dwbkJRNXk4M0JtbkVS?=
 =?utf-8?B?TjBPYmJGcWJJWllETDlOUDJ4NlpWNVNSR0JxaHBzU2pRTnRWMlh0VkwyWFpQ?=
 =?utf-8?B?WEN3bEVXa3JnSCt6ZEluRnBOZXVjaERqd1c5VnhrSm14YTVxb2dac0UrRUw4?=
 =?utf-8?B?ZXY3N3NQUkdTM2d5OWplcm9lSXZ6YlhiaWo2Tjkwa2hsL2x6eUlYelpYWkxp?=
 =?utf-8?B?d2RITEVrVDM0VGo0UXV6NnZMSnR0TmQ4M2RUUGlRWjBibkk5SjhuQ3Nod2hj?=
 =?utf-8?B?cnp1SitDaFZBZ0RDUGhsOTF6WTlwR2pFY1p1SlA0Rm9QK0wzaWtST1I1cEhr?=
 =?utf-8?B?ZlNQM3B4TE9ML3pNTFJsT0ZscUNFbERtclZWZzFJVDNvVWVIbEE2dHNpemIv?=
 =?utf-8?B?VWcyaGluS2llK0p0c3lYeDZpVzFxOVljOHpaN1VjSXZPS1htREtFYk5HaFJJ?=
 =?utf-8?B?RGVEQWdnZDgwVlB6TDBZaFhvMDgwVUxkVXlaWWd4ZGV5c01GVURveVBUcEVL?=
 =?utf-8?B?WlAwNnFMTFFJbnRzM0IzMlQ5RVIzd1J5a3hSdVFXb1pONjU1N08vcjBsclpa?=
 =?utf-8?B?aEhmV2JCV0tOMTN1UjRNK2N0TkpqRmlsQ29SSVovSUdKeVRMalBybG5JSU5N?=
 =?utf-8?B?TVc2VHhrT2JSbytZbGtENVZOSDYyMjE2aFd5Wi9oY2hqemhSOU1sakpGTDVH?=
 =?utf-8?B?QWdzNnFyYzNoZlhBelJZQ0tvc09sVmV6NkxLUTRnRG54cUNVanJkbFdtaXQv?=
 =?utf-8?B?NjZMODZvelYrN2VUNnMybFVqakdwbEFwSnhCcVZ1Vm1ETXljdEJsZWEzT2hk?=
 =?utf-8?B?bmJIL3dnTUVZQjhUd3pJeTBodzQzQ0hrOHN0dERiWHZIdkxuQVZ5d3dTNWRs?=
 =?utf-8?B?aU9kL2NQU2ZHcDVjMjRPeC9oWHRIYUdFODY1VnZJa3lUTDhUdWc0NVpqc3dW?=
 =?utf-8?B?OFlmczhzcE0zWGtIRFpxUHdTYmlRbWNUNFY1dVBuVlcvUHpPNEVreFNwTko3?=
 =?utf-8?B?ZDZtVGZUQjBaL2dBekJnTjlFQnNldHNYKzdoempRY3lOcTNJRS9FdmZYQ0Fj?=
 =?utf-8?B?WjNZbSttemRreU5UcEVTcU9JNDFtQ3dpWVg0enFZbGswOEZhOUJUYUpwRGRz?=
 =?utf-8?B?eCsrNDRVUjFnSzA5UEszcUVuSWRCT0xnN0M1YTdOS0dwN21RVE9YT1NGd3du?=
 =?utf-8?B?Vk9VZkI4R0JHc2JOeVpXck80ZVZGblp5UmwrUGRPSHpib0J5b2lLM2IvVStH?=
 =?utf-8?B?UlowaHRpL0szMU1aWVo1eFJVSmlEOCtUQWdqTFlFWXo2Q0R6SXFXSmNFdit0?=
 =?utf-8?B?ZEZtcFdRaHlneUpmWC91MzdteURwWDYwaTF6QUNwY29JNmtGSVNsWUpBbjNn?=
 =?utf-8?B?MjQvMkNQTmFUNkVTTmRTWklqRk9vdm5XdTlsSXlnN0lPajR0UFJXQ1FpZnQ4?=
 =?utf-8?B?Q0JPQlluUTNKTWhweUVZMXdndkkrWFdOS1gxc1JUZmJTOFdib2dUcUkzcmR5?=
 =?utf-8?B?TE00NkM0WTZrbEFLaUFxeW1SUUZINXVrQWl1YkJjWFhia2JvUFJmNG9Gb3Rr?=
 =?utf-8?B?aGR4bkc3TUpQV0V6OUJyeEwyVWllZ2RodUJSNi9HOVVjYXpPbm5IMWlhdWg3?=
 =?utf-8?B?cVp1VU9SM0R0bnhHNVkyaHdsRklMRWxEUlFuN1kzcVZ6azdQVkJtWGJoVXRz?=
 =?utf-8?B?VTVmMnJCZ1VrR0xYdk1vZGlxNUFXeWZBYXlEWG5yd0FjMlFUMG1TV2xyMHZV?=
 =?utf-8?B?cGRsQnk1aHc5ZVA3dlQvb291bXFsL290dlM4YWJGUDQxemFUMEt1bUkrMElK?=
 =?utf-8?B?SFZ2UFNxUW5iVHhpUjVWMXJGZlFXZGMrSVVwSDVrYXFPT2lvdW9TTWpkTEhY?=
 =?utf-8?B?OXh5Q3BuRjdQUjNzbElSdDZ3ams0Y0prcGZIV24zZE9aNzU5QTV6SDR1Z1BK?=
 =?utf-8?B?ZWR1VlV0S3Y5Uzd4dW43RmZ4ajU4eXBiaE1meTVxRE56L0crVXJyQT09?=
X-Exchange-RoutingPolicyChecked: nHLF0qzEZbuW+65Xl/6hK+Cv46dkLpg6fPhVNBf5/rIaTSIbwp26yFpWA99aswzfvU6VzBsM/9K/4qt5cGU8RQOc+JxHRXR7I3zsCHTWnoFifCXkA74F/arEb/dgx8B7jgWDdxwl8smmpML5a//2L1GOOmFeWXi6WSPoJIs4dz5rXZk2uw8Wjdm1lUxHzXwIkiTBB8D13pGqofHcf4FfbW40zd01KAJXQnAs3MqmPYnfDFlFlPLF1DMnIgSU0D1pK90VoyZUSpatgjHEUqG/JPLTKiwRoXCn9MekMrUr4qJ+AFBuAQQF1urN5k94oHAtRs+f25RiudxLxV6tOsnMmw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 080de867-9d1b-4db9-3fc2-08df4ee02c1a
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 12:48:03.0722 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1j3r+lKkZKXher2JQtrcqVE5p0JzN47sOdvt278e7mCRXuNwokt79ohox+4akjpp3p4TPBarmr9mjnp6pXSsfA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7073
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30-11-2026 17:21, Purkait, Soham wrote:
> Hi Karthik,
>
> On 28-11-2026 11:29, Karthik Poosa wrote:
>> Expose pwm[1-3] hwmon attributes for each available fan. Userspace can
>> read PWM values in the range 0..255 and set a manual fan speed
>> independently of the fan curve. Switching back to the stock curve is
>> added by a later patch.
>>
>> Read active PWM from PMT on BMG. On other platforms, derive PWM from the
>> stock curve when no user table is active.
>>
>> After writing the user table, read back its point count to verify
>> firmware accepted it. If verification fails, restore stock fan control.
>>
>> Document pwm[1-3] in the Xe hwmon ABI.
>>
>> v2:
>>   - Use xe helpers for dmesg logs.
>>   - Avoid using hwmon->num_fans to get fan count in
>>     xe_hwmon_pwm_is_visible().
>>
>> v3:
>>   - Set PWM directly through the user table; avoid initializing it 
>> from the
>>     stock table. (Soham)
>>   - Move the unused xe_hwmon_activate_user_fan_table() to the subsequent
>>     patch.
>>   - Fail pwmN reads when no value has been written, rather than 
>> activating
>>     the user table from the stock table.
> Is this statement still being followed ?
No, this was in v3. Since this is a read operation, I think we don't 
need to set the PWM internally. We simply return the currently active 
PWM value.
>>   - Define MIN_FAN_CONTROL_POINTS as 2.
>>   - Use MIN_FAN_CONTROL_POINTS for PWM configuration. (Soham)
>>   - Use batched writes for configuring fan control points when 
>> setting pwmN.
>>   - Add and rephrase couple debug logs.
>>   - Update the hwmon documentation.
>>
>> v4:
>>   - Use tab indentation in ABI doc and MIN_FAN_CONTROL_POINTS. (Soham)
>>   - Drop unused linux/delay.h include. (Soham)
>>   - Clamp min PWM to 100% since fan table speed is in percent. (Soham)
>>   - Log both the requested pwm and the applied percentage. (Soham)
>>   - Fail the pwm write if pcode reports a user point count other than
>>     MIN_FAN_CONTROL_POINTS after the write. (Soham)
>>   - Drop redundant channel range checks in pwm read/write. (Soham)
>>   - Fix misleading comments and debug log alignment. (Soham)
>>   - Note that the 0..255 to percent round trip is lossy. (Soham)
>>   - Update ABI Date and KernelVersion to November 2026 and 7.5.
>>   - Document that pwm values below the fan minimum are raised to it.
>>   - Return -ENODATA and log at debug level when pwm has not been set.
>>   - Invalidate the cached user table when the pwm write or verify fails.
>>   - Clear point count on pcode read failure.
>>   - Drop unneeded parentheses in MIN_FAN_CONTROL_POINTS and 
>> FIXED_PWM_TEMP.
>>   - Document pcode user table write ordering.
>>
>> v5:
>>   - Expose pwm[1-3] node only if stock table is valid.
>>   - Read current pwm from PMT for BMG and from stock table for other
>>     platforms when user table is not active.
>>   - Read back the user point count after every PWM table write and fall
>>     back to stock table when the count is not accepted.
>>
>> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
>> ---
>>   .../ABI/testing/sysfs-driver-intel-xe-hwmon   |   9 +
>>   drivers/gpu/drm/xe/regs/xe_pmt.h              |   5 +
>>   drivers/gpu/drm/xe/xe_hwmon.c                 | 312 ++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_pcode_api.h             |   3 +
>>   4 files changed, 329 insertions(+)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon 
>> b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
>> index 9aa1cfac4f87..24e9eb595746 100644
>> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
>> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
>> @@ -346,3 +346,12 @@ Description:    RW. Package burst power limit 
>> interval (Tau in PL2/Tau) in
>>           milliseconds over which sustained power is averaged.
>>             Only supported for particular Intel Xe graphics platforms.
>> +
>> +What: /sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/pwm[1-3]
>> +Date:        November 2026
>> +KernelVersion:    7.5
>> +Contact:    intel-xe@lists.freedesktop.org
>> +Description:    RW. Target fan PWM duty value in the range 0..255, 
>> where 255
>> +        is 100% fan speed.
>> +
>> +        Only supported for particular Intel Xe graphics platforms.
>> diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h 
>> b/drivers/gpu/drm/xe/regs/xe_pmt.h
>> index fb5b5a8648ba..4fec057b2dd6 100644
>> --- a/drivers/gpu/drm/xe/regs/xe_pmt.h
>> +++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
>> @@ -15,6 +15,11 @@
>>   #define    ENERGY_PKG            REG_GENMASK64(31, 0)
>>   #define    ENERGY_CARD            REG_GENMASK64(63, 32)
>>   +#define BMG_FAN_PWM_PMT_OFFSET        (0x58)
>> +#define BMG_FAN1_PWM            REG_GENMASK64(15, 0)
>> +#define BMG_FAN2_PWM            REG_GENMASK64(31, 16)
>> +#define BMG_FAN3_PWM            REG_GENMASK64(47, 32)
>> +
>>   #define PUNIT_VERSION_OFFSET        0xA0
>>     #define XE_PMT_BASE_OFFSET        0xE0000
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c 
>> b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 5b7f3d67a70e..1e375613fe18 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
>> @@ -157,6 +157,9 @@ enum fan_table_type {
>>   /* Maximum number of fan control points supported by each fan. */
>>   #define MAX_FAN_CONTROL_POINTS    10
>>   +/* Minimum number of points required for a user fan table. */
>> +#define MIN_FAN_CONTROL_POINTS    2
>> +
>>   /* Fan control point index: bit31 selects fan table type; bits30:0 
>> control point index. */
>>   #define FCP_INDEX(table_type, point_num) (((u32)(table_type) << 31) 
>> | \
>>                           ((u32)(point_num) & GENMASK(30, 0)))
>> @@ -923,6 +926,7 @@ static const struct hwmon_channel_info * const 
>> hwmon_info[] = {
>>       HWMON_CHANNEL_INFO(energy, HWMON_E_INPUT | HWMON_E_LABEL, 
>> HWMON_E_INPUT | HWMON_E_LABEL),
>>       HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_MAX, 
>> HWMON_F_INPUT | HWMON_F_MAX,
>>                  HWMON_F_INPUT | HWMON_F_MAX),
>> +    HWMON_CHANNEL_INFO(pwm, HWMON_PWM_INPUT, HWMON_PWM_INPUT, 
>> HWMON_PWM_INPUT),
>>       NULL
>>   };
>>   @@ -1167,6 +1171,118 @@ static int 
>> xe_hwmon_get_fan_enable_mask(struct xe_hwmon *hwmon)
>>       return 0;
>>   }
>>   +static int xe_hwmon_get_fan_point_count(struct xe_hwmon *hwmon, u8 
>> fan, u32 *point_count,
>> +                    enum fan_table_type table_type)
>> +{
>> +    int ret;
>> +
>> +    ret = xe_hwmon_pcode_read_fan_control(hwmon,
>> +                          (table_type == USER_FAN_TABLE) ?
>> +                          FSC_READ_USER_FAN_CONTROL_POINTS :
>> +                          FSC_READ_STOCK_FAN_CONTROL_POINTS,
>> +                          fan, point_count);
>> +    if (ret) {
>> +        *point_count = 0;
>> +        xe_err(hwmon->xe, "failed to read fan %d %s point count, 
>> ret=%d\n", fan,
>> +               (table_type == USER_FAN_TABLE) ? "user" : "stock", ret);
>> +        return ret;
>> +    }
>> +
>> +    if (*point_count > MAX_FAN_CONTROL_POINTS) {
>> +        xe_err(hwmon->xe, "fan %d %s point count %u exceeds max 
>> %u\n", fan,
>> +               (table_type == USER_FAN_TABLE) ? "user" : "stock", 
>> *point_count,
>> +               MAX_FAN_CONTROL_POINTS);
>> +        return -EINVAL;
>> +    }
>> +
>> +    return 0;
>> +}
>> +
>> +/*
>> + * Set the fan to automatic mode by clearing the user fan table.
>> + * This will make the firmware run the stock fan table.
>> + */
>> +static int xe_hwmon_fan_set_auto(struct xe_hwmon *hwmon, u8 fan)
>> +{
>> +    struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>> +    int ret;
>> +
>> +    ret = xe_pcode_write(xe_device_get_root_tile(hwmon->xe),
>> +                 PCODE_MBOX(FAN_SPEED_CONTROL, 
>> FSC_WRITE_NUM_FAN_CONTROL_POINTS, fan),
>> +                 0);
>> +    if (ret)
>> +        return ret;
>> +
>> +    fi->fan_table[USER_FAN_TABLE].point_count = 0;
>> +
>> +    return 0;
>> +}
>> +
>> +/* Temperature to set when setting the fan PWM with pwm[1-3]. */
>> +#define FIXED_PWM_TEMP    1
>> +
>> +static int xe_hwmon_set_user_fan_pwm(struct xe_hwmon *hwmon, u8 fan, 
>> u8 pwm)
>> +{
>> +    struct xe_pcode_write writes[MIN_FAN_CONTROL_POINTS + 1];
>> +    struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>> +    int ret, write_ret, verify_ret, i;
>> +    u32 point_count = 0;
>> +    u8 speed;
>> +
>> +    /* Fan table speed are in percent. */
>> +    speed = DIV_ROUND_CLOSEST(pwm * 100, U8_MAX);
>> +    speed = min_t(u32, speed, 100);
> Is minimum fan speed not needed, or is it enforced by firmware?
not needed now, the command support is removed, we can set 0 pwm.
earlier min_pwm also was 0.
>> +
>> +    /* Fan control needs at least two points; program them all at 
>> the same speed. */
>> +    for (i = 0; i < MIN_FAN_CONTROL_POINTS; i++) {
>> +        writes[i].mbox = PCODE_MBOX(FAN_SPEED_CONTROL, 
>> FSC_WRITE_FAN_TABLE, fan);
>> +        writes[i].data = FIELD_PREP(FAN_CONTROL_POINT_TEMP_MASK, 
>> FIXED_PWM_TEMP + i) |
>> +                 FIELD_PREP(FAN_CONTROL_POINT_SPEED_MASK, speed);
>> +        xe_dbg(hwmon->xe, "prepared fan control point %d with 
>> temp=%d, speed=%u%%\n", i,
>> +               FIXED_PWM_TEMP + i, speed);
>> +    }
>> +
>> +    /* pcode fills the user table from point 0 in write order; the 
>> count write commits it. */
>> +    writes[i].mbox = PCODE_MBOX(FAN_SPEED_CONTROL, 
>> FSC_WRITE_NUM_FAN_CONTROL_POINTS, fan);
>> +    writes[i].data = MIN_FAN_CONTROL_POINTS;
>> +    write_ret = 
>> xe_pcode_write_batch(xe_device_get_root_tile(hwmon->xe), writes,
>> +                     ARRAY_SIZE(writes));
>> +    if (write_ret)
>> +        xe_err(hwmon->xe, "failed to write pwm %u (%u%%) for fan %d, 
>> ret=%d\n",
>> +               pwm, speed, fan, write_ret);
>> +    else
>> +        xe_dbg(hwmon->xe, "applied pwm %u (%u%%) for fan %d\n", pwm, 
>> speed, fan);
>> +
>> +    verify_ret = xe_hwmon_get_fan_point_count(hwmon, fan, 
>> &point_count, USER_FAN_TABLE);
>> +    if (write_ret || verify_ret || point_count != 
>> MIN_FAN_CONTROL_POINTS) {
>> +        int failure_ret = write_ret ?: verify_ret ?: -EIO;
>> +
>> +        /* Firmware may have accepted only part of the user table. */
>> +        fi->fan_table[USER_FAN_TABLE].point_count = 0;
>> +        if (verify_ret || point_count != MIN_FAN_CONTROL_POINTS)
>> +            xe_err(hwmon->xe,
>> +                   "fan %d PWM table count verification failed: 
>> ret=%d, count=%u\n",
>> +                   fan, verify_ret, point_count);
>> +        ret = xe_hwmon_fan_set_auto(hwmon, fan);
>> +        if (ret)
>> +            xe_err(hwmon->xe, "failed to restore fan %d to auto 
>> mode  ret=%d\n",
>> +                   fan, ret);
>> +        return failure_ret;
>> +    }
>> +
>> +    /* Update the user fan table cache. */
>> +    for (i = 0; i < MIN_FAN_CONTROL_POINTS; i++) {
>> +        fi->fan_table[USER_FAN_TABLE].fcp[i].temp = FIXED_PWM_TEMP + i;
>> +        fi->fan_table[USER_FAN_TABLE].fcp[i].speed = speed;
>> +        xe_dbg(hwmon->xe, "fan %d user table cache point %d with 
>> temp=%d, speed=%u%%\n",
>> +               fan, i, fi->fan_table[USER_FAN_TABLE].fcp[i].temp,
>> +               fi->fan_table[USER_FAN_TABLE].fcp[i].speed);
>> +    }
>> +    fi->fan_table[USER_FAN_TABLE].point_count = MIN_FAN_CONTROL_POINTS;
>> +
>> +    return 0;
>> +}
>> +
>>   static int xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
>>   {
>>       int err = 0;
>> @@ -1788,6 +1904,21 @@ xe_hwmon_fan_is_visible(struct xe_hwmon 
>> *hwmon, u32 attr, int channel)
>>       }
>>   }
>>   +static umode_t
>> +xe_hwmon_pwm_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>> +{
>> +    if (!hwmon->xe->info.has_fan_control || !IS_FAN_ENABLED(hwmon, 
>> channel) ||
>> + !hwmon->fi[channel].fan_table[STOCK_FAN_TABLE].point_count)
>> +        return 0;
>> +
>> +    switch (attr) {
>> +    case hwmon_pwm_input:
>> +        return 0644;
>> +    default:
>> +        return 0;
>> +    }
>> +}
>> +
>>   static int
>>   xe_hwmon_fan_input_read(struct xe_hwmon *hwmon, int channel, long 
>> *val)
>>   {
>> @@ -1841,6 +1972,180 @@ xe_hwmon_fan_read(struct xe_hwmon *hwmon, u32 
>> attr, int channel, long *val)
>>       }
>>   }
>>   +/**
>> + * xe_hwmon_get_stock_table_pwm - Calculate PWM from the stock fan 
>> curve
>> + * @hwmon: hwmon instance, with hwmon_lock held and runtime PM active
>> + * @channel: fan channel
>> + * @val: calculated PWM percentage
>> + *
>> + * Read package temperature and linearly interpolate the stock 
>> table. Temperatures
>> + * outside the table range use the speed at the nearest endpoint.
>> + *
>> + * Return: 0 on success, or a negative error code.
>> + */
>> +static int xe_hwmon_get_stock_table_pwm(struct xe_hwmon *hwmon, int 
>> channel, long *val)
>> +{
>> +    const struct fan_table *table = 
>> &hwmon->fi[channel].fan_table[STOCK_FAN_TABLE];
>> +    long temperature, pwm;
>> +    int point, ret;
>> +
>> +    lockdep_assert_held(&hwmon->hwmon_lock);
>> +
>> +    if (!table->point_count)
>> +        return -ENODATA;
>> +
>> +    ret = xe_hwmon_temp_read(hwmon, hwmon_temp_input, CHANNEL_PKG, 
>> &temperature);
>> +    if (ret)
>> +        return ret;
>> +
>> +    pwm = table->fcp[0].speed;
>> +    for (point = 1; point < table->point_count; point++) {
>> +        const struct fan_control_point *lower = &table->fcp[point - 1];
>> +        const struct fan_control_point *upper = &table->fcp[point];
>> +        long lower_temp = lower->temp * MILLIDEGREE_PER_DEGREE;
>> +        long upper_temp = upper->temp * MILLIDEGREE_PER_DEGREE;
>> +        long pwm_delta = upper->speed - lower->speed;
>> +
>> +        /* Find the bracketing points; temperatures outside the 
>> curve use endpoints. */
>> +        if (temperature <= lower_temp)
>> +            break;
>> +        if (temperature < upper_temp) {
>> +            pwm += DIV_ROUND_CLOSEST(pwm_delta * (temperature - 
>> lower_temp),
>> +                        upper_temp - lower_temp);
>> +            break;
>> +        }
>> +        pwm = upper->speed;
>> +    }
>> +
>> +    *val = pwm;
>> +    xe_dbg(hwmon->xe, "fan %d stock table active PWM value: %ld\n", 
>> channel, pwm);
>> +    return 0;
>> +}
>> +
>> +/**
>> + * xe_hwmon_get_pwm_from_pmt - Read active fan PWM from PMT telemetry
>> + * @hwmon: hwmon instance, with hwmon_lock held and runtime PM active
>> + * @channel: fan channel
>> + * @val: raw PWM percentage returned by PMT
>> + *
>> + * Return: 0 on success, or a negative error code.
>> + */
>> +static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int 
>> channel, long *val)
>> +{
>> +    u64 pmt_val;
>> +    u32 guid, pwm;
>> +    int ret;
>> +
>> +    lockdep_assert_held(&hwmon->hwmon_lock);
>> +
>> +    if (hwmon->xe->info.platform != XE_BATTLEMAGE)
>> +        return -EOPNOTSUPP;
>> +
>> +    ret = xe_vsec_get_guid(hwmon->xe, &guid);
>> +    if (ret)
> Should here be a drm_warn()  as used in xe_hwmon_energy_get()
yeah we can add that.
>> +        return ret;
>> +
>> +    ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
>> +                BMG_FAN_PWM_PMT_OFFSET, sizeof(pmt_val));
>> +    if (ret != sizeof(pmt_val))
> Ditto.
same as above
>
> Regards,
> Soham
>> +        return ret < 0 ? ret : -EIO;
>> +
>> +    switch (channel) {
>> +    case FAN_1:
>> +        pwm = REG_FIELD_GET64(BMG_FAN1_PWM, pmt_val);
>> +        break;
>> +    case FAN_2:
>> +        pwm = REG_FIELD_GET64(BMG_FAN2_PWM, pmt_val);
>> +        break;
>> +    case FAN_3:
>> +        pwm = REG_FIELD_GET64(BMG_FAN3_PWM, pmt_val);
>> +        break;
>> +    default:
>> +        return -EOPNOTSUPP;
>> +    }
>> +
>> +    xe_dbg(hwmon->xe, "fan %d PMT active PWM value: %u\n", channel, 
>> pwm);
>> +
>> +    *val = pwm;
>> +    return 0;
>> +}
>> +
>> +static int
>> +xe_hwmon_pwm_read(struct xe_hwmon *hwmon, u32 attr, int channel, 
>> long *val)
>> +{
>> +    struct xe_hwmon_fan_info *fi;
>> +    long pwm;
>> +    int ret = 0;
>> +
>> +    mutex_lock(&hwmon->hwmon_lock);
>> +
>> +    fi = &hwmon->fi[channel];
>> +
>> +    switch (attr) {
>> +    case hwmon_pwm_input:
>> +        /* If the user fan table is not populated, get active stock 
>> pwm */
>> +        if (!fi->fan_table[USER_FAN_TABLE].point_count) {
>> +            xe_dbg(hwmon->xe, "user fan table not active for fan 
>> %d\n", channel);
>> +            switch (hwmon->xe->info.platform) {
>> +            case XE_BATTLEMAGE:
>> +                ret = xe_hwmon_get_pwm_from_pmt(hwmon, channel, &pwm);
>> +                break;
>> +            default:
>> +                ret = xe_hwmon_get_stock_table_pwm(hwmon, channel, 
>> &pwm);
>> +                break;
>> +            }
>> +            if (ret)
>> +                goto unlock;
>> +        } else {
>> +            /*
>> +             * pwmN writes set every user-table point to the same 
>> speed,
>> +             * so the first point gives the cached manual PWM 
>> percentage.
>> +             */
>> +            pwm = fi->fan_table[USER_FAN_TABLE].fcp[0].speed;
>> +        }
>> +        if (pwm < 0 || pwm > 100) {
>> +            xe_err(hwmon->xe, "invalid PWM value %ld read for fan 
>> %d\n", pwm, channel);
>> +            ret = -ERANGE;
>> +            goto unlock;
>> +        }
>> +        /* Speed is cached in percent, so the 0..255 round trip may 
>> be off by a step. */
>> +        *val = DIV_ROUND_CLOSEST(pwm * U8_MAX, 100);
>> +        xe_dbg(hwmon->xe, "pwm read for fan %d: %ld\n", channel, *val);
>> +        break;
>> +    default:
>> +        ret = -EOPNOTSUPP;
>> +        break;
>> +    }
>> +
>> +unlock:
>> +    mutex_unlock(&hwmon->hwmon_lock);
>> +    return ret;
>> +}
>> +
>> +static int
>> +xe_hwmon_pwm_write(struct xe_hwmon *hwmon, u32 attr, int channel, 
>> long val)
>> +{
>> +    int ret = 0;
>> +
>> +    mutex_lock(&hwmon->hwmon_lock);
>> +
>> +    switch (attr) {
>> +    case hwmon_pwm_input:
>> +        if (val < 0 || val > U8_MAX) {
>> +            ret = -EINVAL;
>> +            break;
>> +        }
>> +        ret = xe_hwmon_set_user_fan_pwm(hwmon, channel, (u8)val);
>> +        break;
>> +    default:
>> +        ret = -EOPNOTSUPP;
>> +        break;
>> +    }
>> +    mutex_unlock(&hwmon->hwmon_lock);
>> +
>> +    return ret;
>> +}
>> +
>>   static umode_t
>>   xe_hwmon_is_visible(const void *drvdata, enum hwmon_sensor_types type,
>>               u32 attr, int channel)
>> @@ -1867,6 +2172,9 @@ xe_hwmon_is_visible(const void *drvdata, enum 
>> hwmon_sensor_types type,
>>       case hwmon_fan:
>>           ret = xe_hwmon_fan_is_visible(hwmon, attr, channel);
>>           break;
>> +    case hwmon_pwm:
>> +        ret = xe_hwmon_pwm_is_visible(hwmon, attr, channel);
>> +        break;
>>       default:
>>           ret = 0;
>>           break;
>> @@ -1896,6 +2204,8 @@ xe_hwmon_read(struct device *dev, enum 
>> hwmon_sensor_types type, u32 attr,
>>           return xe_hwmon_energy_read(hwmon, attr, channel, val);
>>       case hwmon_fan:
>>           return xe_hwmon_fan_read(hwmon, attr, channel, val);
>> +    case hwmon_pwm:
>> +        return xe_hwmon_pwm_read(hwmon, attr, channel, val);
>>       default:
>>           return -EOPNOTSUPP;
>>       }
>> @@ -1914,6 +2224,8 @@ xe_hwmon_write(struct device *dev, enum 
>> hwmon_sensor_types type, u32 attr,
>>           return xe_hwmon_power_write(hwmon, attr, channel, val);
>>       case hwmon_curr:
>>           return xe_hwmon_curr_write(hwmon, attr, channel, val);
>> +    case hwmon_pwm:
>> +        return xe_hwmon_pwm_write(hwmon, attr, channel, val);
>>       default:
>>           return -EOPNOTSUPP;
>>       }
>> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h 
>> b/drivers/gpu/drm/xe/xe_pcode_api.h
>> index 2308e5464082..bf321ed19251 100644
>> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
>> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
>> @@ -86,9 +86,12 @@
>>   #define     MEMORY_CONFIG_SUBCOMMAND_READ_MAX_FREQUENCY 0x1
>>     #define   FAN_SPEED_CONTROL            0x7D
>> +#define     FSC_WRITE_NUM_FAN_CONTROL_POINTS    0x0
>> +#define     FSC_WRITE_FAN_TABLE            0x1
>>   #define     FSC_READ_MAX_FAN_RPS        0x3
>>   #define     FSC_READ_NUM_FANS            0x4
>>   #define     FSC_READ_STOCK_FAN_CONTROL_POINTS    0x5
>> +#define     FSC_READ_USER_FAN_CONTROL_POINTS    0x6
>>   #define     FSC_READ_FAN_TABLE            0x7
>>   #define     FAN_CONTROL_POINT_TEMP_MASK        REG_GENMASK(7, 0)
>>   #define     FAN_CONTROL_POINT_SPEED_MASK    REG_GENMASK(15, 8)
