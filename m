Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 046B6606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 09:19:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TXNMmivF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C3ED810E265;
	Fri, 11 Dec 2026 09:19:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E087710E265
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 09:18:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796980736; x=1828516736;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=7GB82Gh218hLpk9fbcbSMk+32TMqSqrKjpCDFITTkFc=;
 b=TXNMmivFB70SbRjTvmU4g2U9kv4bvnEmnV6qe44X1CrsRT3JTOwXp3q1
 1GkbaC2MoydWFEI2BfvGOa0lnHg3/8IyKShkandiffZ8YnFPvT/1qX3TD
 gN7/ZQjc/kTuTBwBiJuxnIZ1mrwPrv2awskEBO3KGlK263JrHbd9iLWDY
 fan8s0po9mOBhabwxWsP2RuW1V2FCkkdzzzWqzwhIyyOiQ6sNyL90cwzD
 Lyq7nj5hFUN+L75nsLYnIm1X4/1WueVPAndZ3BWFZ5RBupYvbg38jD4VJ
 ygddkR4wkeyZuwkcxDV2qQrqyXuUdjieubcxBwfEzmExiDJy6fw2GAJ5I Q==;
X-CSE-ConnectionGUID: /BPexo7UTcuFmejM41k0NQ==
X-CSE-MsgGUID: 3Ylk7gl3RiKEaGoRXxpj/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5887536"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5887536"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:18:56 -0800
X-CSE-ConnectionGUID: 726GFDlYSMOEVdiBxWT5rA==
X-CSE-MsgGUID: eg+xYdryRzeqj2Xs9pzTRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="17462009"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 01:18:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 01:18:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 01:18:55 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.34) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 01:18:54 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bx0UuZfEfhM9fE44lsFVg0p2EQLprSLTs4mZPa7JIH45H+oHBUakmMYkk63/EYfZglaN3MdSd6/IVP+m1xiqidpdq2Cgt0DX3Bo1B1weJo7MYrToNIxvBe9gtJUYUUv6bGAniOaxTXEpcfXjq8mbFian/nX0V6nCKj0vaVLl4KXBj/FHcEOwe2SXyPJxtWKVh+9tFQyJIj1G6XTjAoYQ3ZDoLOjo5jbMadC4vaWKojTNUGQ/XvIrG/3VEje4AktJWhHPNFjpvc6s+G5HPQJ0HOY9IislS9Nd2/INNRsNtBFn0gEAWi4x+Wuf5wsH6YV9IpK+KFqpz1NoCGxGCJPxJA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7GB82Gh218hLpk9fbcbSMk+32TMqSqrKjpCDFITTkFc=;
 b=bP3QIAcExs+zyAm42eiedgsxuw+DWTKGVNOSGv3M3rv+Cx3cWmfcsaToj7jw1vyBa5JZq3JA0lVchH9WzzN1xANrSDWS7TjDbyIffEnDXf0QJE/6i0aXExKUPLRrKN75/Irm8BNff1nUSqC1Fpz+kNO2wPk8r9Q8dTOuBdcbOTaUDTDne3iuy0520pZXEabFvtLogSBpXwMIYt1BK2sxmTlE0I1UOv5a0+GoZQ2NDgSk9+YsaTbF7BJKc4DpbwuR5FZGBsmCbUuIAq6nF+MJSXVlSgGD/XojR9dnooAvod1N9GaIREp/jx6sOrEYmOEe7CW0hCr44mcn/DCyl3v+sw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by PH3PPF6D09CA9CB.namprd11.prod.outlook.com (2603:10b6:518:1::d2c)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 11 Dec
 2026 09:18:52 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 09:18:52 +0000
Message-ID: <0553cba4-e8b5-46b4-bbad-2b953dad2ec8@intel.com>
Date: Fri, 11 Dec 2026 14:48:42 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <riana.tauro@intel.com>, <anshuman.gupta@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <badal.nilawar@intel.com>,
 <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261211085131.2869788-4-soham.purkait@intel.com>
 <20261211085131.2869788-5-soham.purkait@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <20261211085131.2869788-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0244.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ae::10) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|PH3PPF6D09CA9CB:EE_
X-MS-Office365-Filtering-Correlation-Id: c73e9018-ff89-4be3-e6c7-08df5767c586
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|261026121527099003|261021121427099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|261022105027099003|6133799003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: ovQK8zaWFEg6QCcL7V25KRiwgqY7RGsMd5wL5zrubziuKuupioowK7aMbhzHLlcpcYUMYBZ8fpWHfYsiLSnwK2MEfzsnO8epaJwfvLhdWL4m1I/x3fVEERNMwu7OgRiKtUV97cZMgEa8z4+z3G7E7XQt5DaH7Zrqz6CiOuT1R5tFgvnkKXPOf4ckCI/a4e5E6CJc458BEL+ZRlEyAxAiLbhvNb8iOeIMYBN+0Xg7fumolbd4XPIoVstoKYIvx/u2e66m9eRKBYyJhxeR6aJOSmxbztjjO1rix0xP89QWzTxOlSozhoEK7LUczlENy3Xhj62D7oqi2hPBp5jW+/GaTTdGUjsh470bA18Mf2LxAW4Mu3uNZdYevv9tphAZgTA3LTmtLZp/k2wVHSajN09PdmZ9UX9TPvo8khYTj2LZa+4VTtMXtZTJ39vXphugiTPUeVTHxaUhbbC01gxdZuA1w+4zMy9uTopbrIVrku64wqe3NR8JFAXOtPKJxCxoihjb1YV6cyIW6ZGxEEG/P/JTxBLBOyY+r7D5n+iiExm0UxaJxUFRda/dzVCaJVMX4dFqYGP3L85OFsMyVIdPC/b8czQL8tkyJE8F7URHRPTGyW12721sNiV3K3QHPd9Cz/ENuczVevFyrs+7xZ8tKnnpXMmZO+Yomh3r54T5+mrho3k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(261026121527099003)(261021121427099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(261022105027099003)(6133799003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YmFVbzVzMk9MUFZ6QkhTNjFJaHorZVJvQjRQT0ZEZHdwQzlONytEK1ZxaG1w?=
 =?utf-8?B?UDRESHJDV2I3Y0JENU5GQ2p3MkF3WkphV2hzWGxKaFoyUTVCVi96bnRaa1RN?=
 =?utf-8?B?Z2hvRStBQlJmZjV5RHVId1VNTDZqU0duc2EvTE5FWTdvQ1pESHFDeXIxdzhI?=
 =?utf-8?B?cHRyQlcxTmpIK2dvY0JITVh3US96NFlSWGZ4WmNEKzdKcjI2QnN2NGtybzk1?=
 =?utf-8?B?c2RyUElMUXE2UWVXdnpKTWVUQkk3TXZ6NjFmdVJ4cjl4WEtZbXZvTlIzdndG?=
 =?utf-8?B?anlsYmdLMTkwb0F6RXBJa1JnVXZ6azhDcDZCREhhOENvRXpyNzdoTVZNQ2FL?=
 =?utf-8?B?UkFpR2N0dzFvQThyYzRuekcxYmdYU3l0WHNpNlpWR2dsQ1IrcGZDRmxibkZz?=
 =?utf-8?B?N2Z5TDRBZjdjalR3Vm1mS3pzdENMWlhjQ3JRR1FUa3N3RHJQd0IyZGczR05W?=
 =?utf-8?B?R1JZT0hDWFI2elB6T2o4MERCdGlZMzErZEsydE9Bc1puK05Xc2RSUCtEcWQ3?=
 =?utf-8?B?SUdNU0NCRWZqbW5oQnpLQmpnTFBIZ3FLN29XcVpFOHRnUS9oUVcxdjlvWDlH?=
 =?utf-8?B?eVlOQ3pYeWs0SnBtc2w0aGcvWmhhN1BFWFhtclZKcEVWOXRJeWxYYlltZ0JM?=
 =?utf-8?B?WDBQeFFid3ZRWHNPaDV2U21scjJLSnpQOWNPRmNIMjBUd25XWStFK3pDVG96?=
 =?utf-8?B?SGhSdllUSEhKNHhlYlc1YzNZaFJhdkJ4RnFibHp1MnNlVVhxaGlpT0V6bnc5?=
 =?utf-8?B?RjNtS1JPYzJ1SFFNSEtZOW91QWF1M1lCUnpGMGlJY0xoREdKelcxaGp2QXE2?=
 =?utf-8?B?RFJvREpLditpL0lQNDh2WTl5UFYrWDI1MGlEbFh2K29XRlY1VERydmNTNEFT?=
 =?utf-8?B?ZitTTXpxclRjOURJOFo5Q0dYdmpVdUltY0ZMMCs2MmJTcWVubmkzYUtpdnNw?=
 =?utf-8?B?SzlyWVovRFBUZHZWd1hwRHJETnQvazU3WllCQU10TFBGS3VyNGFYczBhZnhx?=
 =?utf-8?B?VjVnQ3RVTlBYWHlQdVN2YXhTVjBrbTVIMDdGT0M0OGxZdnBjTWc4YnU1NDZD?=
 =?utf-8?B?R2ZFWEwzZ3BUVFdsOHFPMVUyMEVDc3hwVm05aVZGVXdaTWFCM0JTR0U1VVV4?=
 =?utf-8?B?THNRQ1VzZlhWcXpyenFPV0NuUk1DMHZEajZjaGR0S2h2U3k5dW41aVJUV1ZD?=
 =?utf-8?B?K2ZoZzhJWVMvdHZFb3J5b0t5ZEV0SzA3cFdyTnZDWnNmYVJpVGF6bHV1Uyt0?=
 =?utf-8?B?a1QrTFVKMTIxUXl6YWhSZjFCMis5REtvWlc2eTQycyt1RlFMMWlaNFdnTE5P?=
 =?utf-8?B?WldIa3hqNWlwZ2l0SDdKL3Z1WHZSaktCVEltaEdzQTh1UnJxei9KT3ZpOXda?=
 =?utf-8?B?S1VEOE9sWlhtRWVhdm1UWE1qbWg1eWdwNnZiWXdCdS9VeFV1Vk9kSStUa05P?=
 =?utf-8?B?bHNzd1R4N2E4bTFDYmVDeGkyUFFhTmIzbEpLbU1ZcTFOYUc5eER1QXVRQS9X?=
 =?utf-8?B?SmRkTGJQdGRvdW9BNHdhV2hHcnQwb3ZsSTg2b0ZRVVRONTVVMnBBMWpuQ0FV?=
 =?utf-8?B?SUd1UkYyeVVEVVVRZWV6T00xU3lrWkEzeGkvWEJ3TVZzVVgzSjF1K2owaWgv?=
 =?utf-8?B?c2wyRTVTdldKLy94c3dpRDhGekxpbFdmUXBTbktWRFk3WU5BOWQ4WHBhUFB1?=
 =?utf-8?B?WjA5K2ZmUGowdHU2TkkyR1dNY2o0b08zWnNkbGs4eXpvRnd6STZoZURCemc1?=
 =?utf-8?B?d256OHZOeXdOU1hqMnVDNG1iTWx5aUpvSWNqMUtWeG5MVXhwK0VrUmhybkdS?=
 =?utf-8?B?ZThYTWNIR01WTkpsbEllZms1RFduc3NoWkdBZUF6L3JPZHVRM1Z1L2dtUWhM?=
 =?utf-8?B?SVdTZGRzTU5JQmFKSUJ4dGR4ZjIyLy8ycXppK1B6WW1iN1lUckFya3hPZk1C?=
 =?utf-8?B?aFh0UnEzWmIzOGlObzhlc0dSQnVPMHR1aUlxcDRKTklkUUg1ZWdMNzdOR0hJ?=
 =?utf-8?B?c0JnQjdXR1E1bnNNVW03REhaWFlSMExRYU96eS8reHBHTHo0Sk5wRWV1MlF4?=
 =?utf-8?B?VHMyUDdDbDZ6cGsydzNqMm45SjJvRTgxREV2dFZORkxKUUUvWWJHb3lYQUlY?=
 =?utf-8?B?dTM5U3I0NjJEWFdDY3ZHcHBDeklNd3NTaEpVUVJUVVd4NE1NWnk5M3l6eFQx?=
 =?utf-8?B?YmEyVG5MUTN1SzhOZVRwUisrcndIa0pnOEVvMjM5ZVFLSHlTcGxtVVZ6Qkl0?=
 =?utf-8?B?VkErYzIyMkxCK1c2ZDJoaERia3AwRXN3RXhkZmJtcHZhY2tjWkpDMkNZQXMr?=
 =?utf-8?B?TGpVY2l3ZDZ6Rmp0Q0FOMjNMU01LZU5rUllwanh0a3Z1QXlRcXBIbGIxWDBu?=
 =?utf-8?Q?Vue28bgrmqT1iqR4=3D?=
X-Exchange-RoutingPolicyChecked: a2UG8WgOFUhfjDO8ZgclAA/ud4yvsv70gTV5848AXK5nNyZK7/0K1rfw3AAFkKG9qS64BfHjqQJ2uNHeaAMHba3TpMFtvgiH+vlp2L6Y7qBmjy8GqzioU6BxT+qwqxIUMXPyDDPPGqp4fInAq6xlC+JPLjrA3z+MNFQSt0DE/M7X85bp1i7qGZThU2mjQjFDjadvbLXGNaU/B8aPhxdJcFKAqS8L4thZ6eH3OYXDg34DGr/twAbIWma8Be2Rex7EncbHYG1pB3EjRKcwE76IgRXf9w6b1T244+x0jgyayTQp36eWWAQdJttB9yoHBjQ/jxut0JLYYhl4QTAXPaIn1g==
X-MS-Exchange-CrossTenant-Network-Message-Id: c73e9018-ff89-4be3-e6c7-08df5767c586
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 09:18:52.0822 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yNLKlkyEcV9AGJ3LT4SRW+6KYr0O67w8lYeragRAqERi6yxYegNHdVbDhS2dWfKa++SedPqruzH07vd0Z/3MO4OsjUIu33NE8u5ojYOFeyY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF6D09CA9CB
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11-12-2026 02:21 pm, Soham Purkait wrote:
> When a page offline request is sent to the firmware, it response with
> INSUFFICIENT_RESOURCES if its offline list in flash is full and cannot hold
> any more pages.
>
> Wedge the device with an unknown recovery method in this case, as
> manual intervention is required.
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Rebased.
>   - Use INSUFFICIENT_RESOURCES(0x05) as responce.
> v3:
>   - Handle Wedge in handle_device_memory_errors. (Rodrigo)
> v4:
>   - Use sw sigid (SYSCTRL).
> ---
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 1f41481274f8..372bbc3ec08f 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -692,6 +692,14 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>   			    "Double-bit ECC error detected at sw address 0x%llx\n",
>   			    info->sw_address);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list full.
> +		 */
> +		if (ret == -ENOSPC) {
> +			xe_log_err(xe, SYSCTRL, ret, "page offline list is full\n");

hmm, if Hardware CPER is emitted here why we need to emit software CPER 
as well?

In Hardware CPER, only we need to handle text message like

const char *msg = (ret == -ENOSPC) ? "page offline list is full, sw address failed 0x%llx\n": "Double-bit ECC error detected at sw address 0x%llx\n"

Any better solution welcome!

> +			xe_wedge_declare(xe, 0);
nit: Please pass DRM_WEDGE_RECOVERY_NONE.
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
