Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A60C606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 16:22:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kX0elz5s
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE8AF10E1CD;
	Tue,  8 Dec 2026 16:22:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78BF310FCE0
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 16:22:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796746928; x=1828282928;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=9KJKhFpHRl6eXNmPiPatcAib+adFscRRJyWSz+kXkS8=;
 b=kX0elz5s4mRhOCPUCEMvI0UuF1CsjFFYJyw/hKbDda/C83cyOK2Cing6
 qPqtvH2msCy85twqarIN93R6FlCgMoKmc2oG1YxbDO1KD6iZf9Myo1KWH
 RDHwgGzOZrVe3moAKO9S3PTlWiygr6tJ2SH9/sdjp9O9MKBPhD34oK37u
 3ysZxTST6dqfTxp5qBGhAkIopQ9wOnaZ2QG7wiA+Ayrflu4fMGvrMPxzZ
 wiKqmlTWNb2rO+PcKiINFg5Wf7U09tR7Tk+MOEucyYW2vMkwKkd57KKol
 urCQ8hE1N/upSuoVJPbpk0b8E2Qqq4luMhgg6VKPQA08848fDZk7/KDQf g==;
X-CSE-ConnectionGUID: LJbDfNehRrG+WDSg0tl1ew==
X-CSE-MsgGUID: 7/ksRYeHR8y70E+gDvuZ7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5701428"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5701428"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:22:08 -0800
X-CSE-ConnectionGUID: sHO1+S0+TTeb5o5LH9flew==
X-CSE-MsgGUID: Yso9YUllQWKzNvFh5Fb0MQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15627755"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 08:22:07 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:22:06 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 08:22:06 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.61) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 08:22:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PTKcNTqBxnSVZ6uFZHiXScU4zToSd2T4S+FqpwtVb2x7j02996ugYApCn0yCweIKhDKeel59YGVWDAi6dVNRAlgmYYytgjEIqik5G5tUSmMDuPa2DctgDPH6QYbM42b6qNcgXwKexSaE8J3anURdV5gBvtSJAzY4a2cpP9wrlQbQ5U+avrVMdNpOKXnrfiQMR34JPGu7WF9VgmadJg5y7izh2kU2EChenCHe5p6czRWJ0Dirdwod5JOp2+k68HpbOjuwhdszGmW+9Oc/AjxbgaGI+En/fcCFrfjOUVG+2h24gKM2SWfhJOA9TMyNVqjMgjppkWw3P7hM1sGEeOLaxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9KJKhFpHRl6eXNmPiPatcAib+adFscRRJyWSz+kXkS8=;
 b=c0lwXEeO3HpYsI3La55M5c6DVWQS4V/S6az22dvrMrLRp2uWKUj+5gxbi2PkxaFlTZxmVaQ/WlgREh38fjGDi01fDZcRnB7dXF6xHjbq8ZTMaP/r62hs/OHiMPe4NEdVQ1euBW8jydaKNFjOQPgB5h6nCiWjMkmrs9kAkn8VOEwGwnH0yaGtWAocr1sXNntU2mC0Ty2y1KQ9KOXlfhY6mch/1d/PGh+SEUlu2sUVRMvemMkf+sSx4MSM/KeQ/GkwxGtgdB11jQfVMITKKMhcBKjCa+UxJCUmZONxE43R/RLgLwioq/LjaxJ4mx0lMdOjfXby4my8Pe6yb3LttLEV2g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by PH8PR11MB6831.namprd11.prod.outlook.com
 (2603:10b6:510:22d::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 16:22:02 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 16:22:02 +0000
Message-ID: <5c96aed6-9932-4580-a8ac-5433ce3440e1@intel.com>
Date: Tue, 8 Dec 2026 21:51:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 13/15] drm/xe/debugfs: Only show the BMG G7 residency
 where the PMT telemetry has it
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <anshuman.gupta@intel.com>, <michael.j.ruhl@intel.com>, Soham Purkait
 <soham.purkait@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-30-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261203201003.2301159-30-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0355.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:219::15) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|PH8PR11MB6831:EE_
X-MS-Office365-Filtering-Correlation-Id: 44840193-3558-4cd9-34fe-08df55476419
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|11063799006|4143699003|5023799004|22082099003|18002099003|10067099003|261026140227099003|56012099006|261028144727099003|261102123227099003|261021123027099003|261026121527099003|261021121427099003|261022105027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: uI7L/moswKTBIhLXZ6rgsH5aNvDDc3n2H8H+aYqYf61T+w6lJbHgT+Sk+plnbBn1LeU3wzaXBvMbLS2Mt1Cjd2sgSTAU9AgEz5deMn8JE3F7tHyU6QRBtNsabWIfYoqdu7ImN050ClMeBxWQt8WIv3x0N712aFpy/20oeEiwvCoDSrSPAW7dYVqv5YNlD78f/UdWoIUTShx6R9B8SoYqVDw7yWKp9xpb6oA2lfFS0zWQRxtaItK1/erhGrKc8Dv+zD2JaHVv9eThU2SDsLizq7K+EbAEg6StmBHDhtaz2LIKVOzxJvAe3gUcYw5nW9Zch2N3a/usrCS6lm2ra2dbFF3aTImOPaV2EMjSw0mNbcMawekom/mg9OAFvyPSydbOwLVk/tKSodwxqpqFuK9MrPO1FTsGQ2fv8Br/OTK35sVmEEiiOEQBKvjdQZF+g++XRD/uLtfW1h+0nHtLkfmIbrNEo7CP7nGmcHWWQ/6gMn+H3tcD4Raw3npkvxJhbxwEu1enpMqMuHVeDXMDz26d/OrG8T4S0GOSDl/fRAhkftGv2v5iRLG0YKkohHexta4iaEE0XJ9Pg2D9eARNuAxn9NB8/pRn/NSyPdeAirepjYcVkkiy7Uk6u9kNUEV5PwCMF38gR+03hF/0KV7XaysuutWHU3JvJhWiK7Sh8o181LE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(5023799004)(22082099003)(18002099003)(10067099003)(261026140227099003)(56012099006)(261028144727099003)(261102123227099003)(261021123027099003)(261026121527099003)(261021121427099003)(261022105027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cWM3cGJlNElsNWJ3OWtXSk9wODR2Q25LTDhOM0JQaENTNUUvVTVZUWpDT29o?=
 =?utf-8?B?dm5JMmJBejMzWVdETzk3aHkvaXZzMlE0dGJCTys4dHJZekYzd0g1c0NwRVln?=
 =?utf-8?B?c2YrZ2VlUkg1NzJCWkJJVzhYRVRkTm0rd3VudmUyVlJqZkFuMXlJbHQvUVBl?=
 =?utf-8?B?aDcxNkpENm81TG5aQWxZMzdMNFhjd0JaY0xuc1ZETUZ0cVV6NlQyalpIVU1Z?=
 =?utf-8?B?ZkZHNjh5UXhZUldWanhDSGdIcDVLaC9sRHhVZUFFcG1jRzNLdE5aejY3Z0xk?=
 =?utf-8?B?Rmp3Nmd3SU51TjVYT1JHaWdreWlENDduQWpUOWhKbVlTYlRYWGVITlFvcW1I?=
 =?utf-8?B?cGVsYWI1RGlDZ0cvcmQvU0NGT2FIUC9lRnZlaThQZ2s2WUczS0s5S0Z1ZktG?=
 =?utf-8?B?dCt5WlAzdEhaR2EvNjl0c2pmTE9QTTF0Z0ZjSTZIYm04b0x0Zm56cGZtajVi?=
 =?utf-8?B?VGF4YXNkbThQcFBUS1lXYzFlZGVDbzhKSWNGY0V5UkJaWDJ5VmJYbUd2UVJq?=
 =?utf-8?B?aGI5MFM0UU9adnk3RUcwdE9PWEhLNW5WV1hBaDJGbTBRVDN1bnZTTXRCbU9R?=
 =?utf-8?B?TXFCcEhNeUpHbUd1WnlnaksxTVUraWlhZHFKS3doV1dFZnJMaU1HV3Q4VGJ6?=
 =?utf-8?B?MWRnYjk3aW05a0lqUzNlZDdjWm5mVG5QcDkxMTZOcjlGbFlLNTNFY2pMbFhy?=
 =?utf-8?B?cm54cGt1TTAveXNEWWRLSWpDaTBOTzliQ0RpMi9DK3hiMEY3NXAyb0tuMWpo?=
 =?utf-8?B?dExySjNwMWlVbnBJZlljYjNuZUlzT05FTnVEei9jbUhoNWtVbSt1czQ5dENm?=
 =?utf-8?B?a0FZQUx5MzI3d2xRZERKQVpsQ2ZWbmFOQUVub1lyc3hhdFNtK25rQzZjb0JT?=
 =?utf-8?B?aHNsN3hORWRaTFF2RGFuT3d1dFlSTHo1dVM5VFUvcU1yYWI5NEIzREVaV2I4?=
 =?utf-8?B?NEp4bUtNRnI0Y1hnTVpZRlp5ZlZBT1NjQVJ3Q0V2TUs1MlFVQnVyTW05RXpC?=
 =?utf-8?B?R0ZsQ2hhenlHNjJyNHZHSG9IclBxblU5bU9acGdYS1hQVy9NOXpQaEJjbkRp?=
 =?utf-8?B?c1M4TlpRY3dXMklCR0pjUFR4ZjRIQ3ZiT0RNN1dCOTN4dVVBd1dCWXlaTUVB?=
 =?utf-8?B?dzZwanR3bVozSzYxbHN0NC90bWxMVDFiK0M4T3ZBTW4xSXduRVNxY25uRVl4?=
 =?utf-8?B?OUpxYjZha2JJM3NHNXJqVlFrZkx0TUdjeTJDTithZnVLUUc2MGdTVXBnOGk0?=
 =?utf-8?B?c0g1V1NIZE1FakdBVHVCVmFsSHR3bXRmNVN5WmpwQk9mbit1NHZaSVdFN1U0?=
 =?utf-8?B?VE1jYzk4Sll4czJPcHlsOVdPdG9YTUt4MTI4d044blZiVmFKWmk5ZUF0Nmk4?=
 =?utf-8?B?dlNTb1JIUWFONm1sVnY1UlV1T2xMVURITmxkMU84WHNkM24yWkhPZmFySFJk?=
 =?utf-8?B?aTBoc25ieUV2Um56dlRhMi9vVmh4bFNnYllGSjhmb0NWMTdlVUhheDF3dTM0?=
 =?utf-8?B?RGNETHBwa3VPcytRWmZjQUdEVWQ0dVJLTTVIT2JqK2c5MUJxbjlTdHQvMmx0?=
 =?utf-8?B?N1JZUC81dmxpdjVUV3FXR1JWdmJLZUFmbUZGNFlLaktSem1yWkhxWXpsUjl6?=
 =?utf-8?B?VXNFaWtKdENtcDNUZS8zcDgrNGZFZlUxdHJwNGJvWktCSlBvbWs3NjVNWTJR?=
 =?utf-8?B?ZG5iSFZVT0tabmt6MkJScndQSHJ5T2h4ZGxmYVZzRUxWdE4vL2NuR1FhUU1j?=
 =?utf-8?B?aVNndE9iK092cExTTGpWTkhhUUI1WDVnZ2hJRUpZMU5XSVJDbU1wUHp2NWlM?=
 =?utf-8?B?cnlhL1N4amtqc0RIRlNpZHhuZmJBT2J1UTNkbUQyQjFSTEQ1TkFKS2xHN1pv?=
 =?utf-8?B?WHdVUjRRVnNUa0FJRU9CVUVVZEZVTXdIK0U1dGhKMVFNelc2QWM4TFhjcXQ1?=
 =?utf-8?B?QnphM2JtZytCczRvV2h1ZGlxWUp6OThsS0hGOFhaTmxsVXZFZHFOUE83Z2J1?=
 =?utf-8?B?eVAxT3NFeG9lRVMyR01ySjFoak1zUlpHMWhadDBmMUZZVEJqc1VuZ0lWc1RB?=
 =?utf-8?B?Ympnd2hpK3BEaXBWaFI5ZTM1RGlMaEsyWXdDQUtERjVtZlpBUmViLzZYbFEw?=
 =?utf-8?B?VS9xSHJzVzNRcHNqWnFpMkdGTmZQYWlSRnZzSEJmVVNIY0xXMFlPR0dySUUx?=
 =?utf-8?B?cVNzbFFCWlpzNlZmRmZ0MnpOcTh4dmdSbmpkdWYxUDhBOUhZN0p0K1ZOWWIr?=
 =?utf-8?B?VTdRYzVHUG9EWjlhaWFCbGs1Mjg2blgrcFZ6d0J4N2taZ1Nla1F0WjJJN0Qv?=
 =?utf-8?B?eE1zQm5ISmY2QmNNVzBTclIrdXNqSUVHMUo3SVo4MGNLcHBnL3d6QT09?=
X-Exchange-RoutingPolicyChecked: ACBej+GnfZA6XFYFcG7hs/9lw8rXCvYhiPG4abte1n/rxUAJzjcWmBgYlg7HA4BicNyHdxp5Glh7ENnSCdcAerIAI4bxwQr5TNfLkn8ouqLstIBs7Ay5GrLaQR660aOdxuIWsN49R+SB9kRrtQ2qfAwIsSWXEylz7My3QtoHKcalTNRoj8UlJNhMOHTZ7LKk496NuA4zPkywpq3nCR2m+o08l5ArCtZM5bUlG5NJBCDqfNHRizkNnHR8RhakJ/MElgspJGS3Q4uA6aChFoXAnGAzv1CwDsBhKl6jbMQn0GV564wno+HhM5U4pHTTNMifpfmTbb/MaLNWxR2aXH+f5A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 44840193-3558-4cd9-34fe-08df55476419
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 16:22:02.3654 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YUCoC5zpfwb9/LFDuc5S1GEej4IzPjafgGRje2DRBR5rkv0LmusQIJaNFw6+G35B3PSN5a6eSFunFOAwkRaJYQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6831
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 04-12-2026 01:40, Rodrigo Vivi wrote:
> The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
> 0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
> read, the PMT telemetry has ADM_C6_RESIDENCY instead.
>
> Leave the G7 residency out of the definition of the first two, and leave
> out of the residencies in debugfs the ones the telemetry of the device
> does not have.
>
> Behavior change: on BMG with the first or second PUNIT telemetry,
> dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
> ADM C6 residency. Nothing changes with the third one.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_debugfs.c | 2 ++
>   drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
>   2 files changed, 2 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
> index 174e2893b038..d06b008ec89d 100644
> --- a/drivers/gpu/drm/xe/xe_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> @@ -156,6 +156,8 @@ static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample samp
>   	int ret;
>   
>   	ret = xe_pmt_read_sample(xe, sample, &residency);
> +	if (ret == -ENOENT)	/* not in the PMT telemetry of the device */
Add a debug log for this, instead of silent exit.
> +		return;
>   	if (ret) {
>   		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
>   		return;
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 119a8194548c..6db8733bef83 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -795,8 +795,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
>   	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
>   	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> -	/* ADM_C6_RESIDENCY in this revision */
> -	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
>   	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
>   	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
>   	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> @@ -816,8 +814,6 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
>   	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
>   	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> -	/* ADM_C6_RESIDENCY in this revision */
> -	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
>   	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
>   	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
>   	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
