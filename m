Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87AC4606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 07:16:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S3zYCzQ0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 49CA010E319;
	Fri, 18 Dec 2026 07:15:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE12610E104
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 07:15:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797578152; x=1829114152;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=6eXn0Ew8hxhdU9BbjEhr4xMdSn/MupKJo0SItWra3Go=;
 b=S3zYCzQ0RWxHiiHLGNAO95ywcTXHWgDxvtfv36ly9K0oH/cWhh75zFy2
 VBgbSxLCxRGa3oBuOouzD/nU/LVKeEESYs/xeXXVKW+2jUOcK24hsk3do
 MTHEpq7qmoQDe0qqjPW1E2QBmuFEQg8r70vnL32/NjGu86jeWDneiPvKH
 HYXOztyhadfW3A+FdLMwTn1f9wn2/RYOtHDcr2UuKf9OK3fYjetlMEXOc
 KOZjpuCaU9kyO1S4AWRTmV3ua2L0zzNKVb3zqQ+7ZTOk1aquMr7T0VEzG
 CoStcc4/3Qfb4UhJnRSC47giStDw8nJIjvEhCFX8zURntswBkALY45kPZ A==;
X-CSE-ConnectionGUID: +7fXEcRMTcGzFgywhztvlQ==
X-CSE-MsgGUID: nkXrD1LPQpGDc2eHiWrEUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6796910"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6796910"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 23:15:51 -0800
X-CSE-ConnectionGUID: jKAKBmmTSUeyVCgleFmlxQ==
X-CSE-MsgGUID: GVrTUN++ScuE0NdiR9Lj7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19619866"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 23:15:52 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:15:50 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 23:15:50 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.30) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 23:15:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RsMM47Cxr0qAphaElE5L/2Uclcj1buCJVb+dnA6QTAjRrW3JwaJivIuZEZNZBvH2KGAQm/em+w9BT4timADeIhj4CtojyqB57vKbA3m4YWrjSf07Up0MhgoGinb6Dr1QYDnVj4oyCDWR2pIRaXCRcUdAts+EqlNi0Hu+0kANgtOcvFdeNQh6ckijuh9iHYJ78+jYLsXuje8UoK0hWndBYiKVxFDFU0KGR63/OvYUkeYalALSVgDW0r+qAYL6d4S6nXnUMK/ITRnT16F6OT32n7B5YxEzKZTrd6waR6nYHquOSeDRjOtQVjR04DufQfZ7SM4S92a6gZDUIoHvaEjqmw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6eXn0Ew8hxhdU9BbjEhr4xMdSn/MupKJo0SItWra3Go=;
 b=A8+DNwSjt7/KUMj2oQ/R9kAO+R+Sx7gQkQvrxFsXvd9J5Iqg7ed5VTIFjDkaZMLb3wcXxqgMme09xKfSL8NfZtOk9Czw3Ue+CiU02gdV+gZBLOLZFD3GjQUCKAwbCHjzrfLzP7A9BfCSgNGnVxWBr9M079GGGcRgXCsfVy4ycYOC5/hXP7joxNBNYcc1MxlM3uaLUKarh0LMHE3R70XD0eaO2fmVdca4Z8YKdWosZC9+bXdym5iHmRM/iB4T+N8vgPvElJwbO7SoaedNXktZxegbVYwIaoxqdQf5+VqNYXqb8QVe6xNsH8tF2PKbQMmkazdWHP5D2PRL+VbAmB9a5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by SA2PR11MB4844.namprd11.prod.outlook.com
 (2603:10b6:806:f9::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 07:15:42 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 07:15:42 +0000
Message-ID: <e03d2235-6fbe-43fa-9b80-e958d7210b39@intel.com>
Date: Fri, 18 Dec 2026 12:45:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] drm/xe/hwmon: Expose memory voltage
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <soham.purkait@intel.com>, <ravi.kishore.koppuravuri@intel.com>
References: <20261217154020.1292492-1-karthik.poosa@intel.com>
 <20261217154020.1292492-3-karthik.poosa@intel.com>
 <ayRNwIv_OM9uUX0x@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <ayRNwIv_OM9uUX0x@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0035.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:178::11) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|SA2PR11MB4844:EE_
X-MS-Office365-Filtering-Correlation-Id: 20e1bcb9-ef11-4fa8-e6a1-08df5cd6b9b0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|11063799006|56012099006|4143699003|6133799003|18002099003|22082099003|261026140227099003|261022105027099003|261028144727099003|261102123227099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: +RPEvlmf9evmpx0/H/NcYk1jnOXgvZtkD8CbwfFwjN5TbRLbSd+Rx+GLK+ZLfoGzhMOEwEBtBu9rO22bWTtklEtfxeNdM7Qmyi9nz+dGF88sC6P3k1R1jC86XWpVq8blk027HTkBOkdLmQQgHmBc6jUp3Yek4ZXzw/P91k2M/ZNfmx+zBWoghxewfZm39wezNTwYG6z7x3L5/E0yxgjg8fd86st3y2/GCwHtWVIqQUI77n193Y8g925DSLuXMj0/4M/uHMeKWMRMgIfhFmmHH8aReyx7KMph8V3A2SP3ReVXJpuECzZY8MY3h7NS0NlceysHMj7Wdvq5ERc1K2E4Xl/3SLSm38srXPSMYF2kU0aiSUjRvMGCnPjgmA+W/dF8HQq1FJDib8twYP9DuWLrdozpuB6JBYKzzAcPXvu58JAfeZJw2qh1p8STemUoEEbKwhkqRWhtCt16BvvtjBkufNaWNLxkvvvodyA+tKW2PexWn8COX+gUm9jBsKuYzMkkEoOZFjBOOTH5he0qFLekwQcP1OU58oBbDOf4FZHVc85eXyN7EaGCwlnuiiEQxGZAjKWE/hLBqEGQcWaylpT0MWlIuL+RnL8Z7vn2pJcBnIAm6Z6Fwx7pjcyGcMcVADpdEDk0hAeCAb+lqmo27yj75himezkHLz9MCOucXueqO6g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(56012099006)(4143699003)(6133799003)(18002099003)(22082099003)(261026140227099003)(261022105027099003)(261028144727099003)(261102123227099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SjR3OHhSUTkwQWdlRTVYc1NBOUh1ZjYySnFzUFU1UEVwRXRqV0VVZW1PUEZD?=
 =?utf-8?B?dXhpS0R6MEt0WXduajRlZ2JpUFRrdmljQy9TZ3pIcHB2YVEySitXam1Tb0U2?=
 =?utf-8?B?eUllL0xJRTF0SGgxK1VpakVWVWlJVXBReGxING5STXhwVE4vV25qRndUd1Vu?=
 =?utf-8?B?cGM1QXFubVpXSTEwYmJWNkUyUVp2Q2dkSWdKNHdoOTBkZXovTzA0R3Fka0ht?=
 =?utf-8?B?LzY0QUxoVXFjZ25aU1lodSs3cTh1bm9jUWk0OGFqWFMrVjFiVzdUNGxzMzBI?=
 =?utf-8?B?ZjRsUFh6ZlNtN2lCSFhxTno4cU9xT1c5MkNZbk5aMmQ0akhMTFFSY0VtOUlh?=
 =?utf-8?B?b0VBa0NIc1FuRW9ja1ZTL2xQTE8vYkVoN0t6SkVpclFrYzgrdXNJbXFWY0s1?=
 =?utf-8?B?d1dha3pTY0dKdi9BcHJMTElXN1NHUS9Wa3lKS3k4QWVGbVVocW9iV3NhNFFL?=
 =?utf-8?B?bk13VEN3UEhoVlBpY0MveEZPL3VyRnRXcTkvdGxVb3Vpc1YzZ3c4bmRZcUho?=
 =?utf-8?B?N2Z6LzBtdTdiem5pMHR1Rk9LcTZxd3FpYmJqV3hnYllXdkFaejRmd1o3SFpk?=
 =?utf-8?B?RU14cE82bldpREozelROTjZraVRlY2dEQzNTNHNBSVZiNGdHdXQwWWpmdlVP?=
 =?utf-8?B?dWl3OTlDQzhNQkFyeXVVQ1J3dEova21waTYyNTFiTmR1VW5SbXBwS0ZXeFdr?=
 =?utf-8?B?dmRITGh5U3VOSXdoWTJ1R2o1ZFlPNkQwdVhCQ2g1SEUzcE9KU3hRdXhlS1Zv?=
 =?utf-8?B?T3BEbXVaSHE4alJNQzFMV2p4UU9COHQreGpxTzVITTNtdWFtdWtLV3RVd3cz?=
 =?utf-8?B?ZUpGWG5uVEV6TldlOE5tQmh5aUtQUVhTQVMxckg2R1RUWUV2bEFXaml3b0E1?=
 =?utf-8?B?M2tQYWlLODJ6YTRrbVJyT0N5SmhBZXl3ZEpBRnIzUjcxaWw3LzNGWERKZ09r?=
 =?utf-8?B?d21tc1BpNWhUdjRBZ0hONjNNRGN2SmdoN2dBb0VlNmNtZTRMQkRTT3RqRGRw?=
 =?utf-8?B?RGRMaTdkbUN4bG9NWS9vNzRTYTVKTE1iT25jamR3M2Y3L0xlZGhuUjVHbUF3?=
 =?utf-8?B?Z3BLWFJ2SlNzS3lhWWZ3OTE2KzUyZGg3TnBkWjkrWVRHMlNGelZTb1k0dm43?=
 =?utf-8?B?b3QzTzB2ZXlTbDNZY0hiZU8vak1SN05KSXZCcDdoaXZLbVloVDZNb0RCSnJa?=
 =?utf-8?B?YjB4MlBYdjQwdzd3ckdySzdZamVCSXBpZ2xrcjd0TFBPWFRkcWhBb1lSLzY0?=
 =?utf-8?B?Y3JTZElNVHhpT3RRdDM0WFF4TDVlU2k0b3Y2Vm0xQ2ZBaSt0NFQzb3YrdlhU?=
 =?utf-8?B?WXhCRTFEOWxTWmVuVGRQOEVGaVhCZDlGdlROOFNYL3JERHY1TU9zRU9Ja2lJ?=
 =?utf-8?B?K1lCQk1QQVEzcFdyRS8zS3FzN3pPSjJOR3F2NUpyUkhIU0Zhb0srNVgxZkFH?=
 =?utf-8?B?QUxEbi9jWmFBbWFyYVlINEQ1eEo3cXZjRVBMWUpHNUttWXpvNWZTUGRCYmts?=
 =?utf-8?B?TDBaQjFJQUl1aE1RSzBhN3VOOGxYTGN0SkJjdHhydmNvSXhoVnplUWpLc1pJ?=
 =?utf-8?B?dkd5WVhMYXFzYXM2OWsreUN3bFBLcWtDODZJbEhrQ2RqcG9xTVhqb1doR3NM?=
 =?utf-8?B?Ym11NmVIcTVXdHJ1U2NXSGk1WEpLOWt4NVJScUJscWo3K1hwcVFHVXdaN3kv?=
 =?utf-8?B?eWgwMkQ2Z25JWEdCZGRFVzNMS21vWGhqb1crcmZPbkFrdTdOM01NTTloKzlO?=
 =?utf-8?B?SDRkV2o5S2R3MzRMSmNFSkFwSndGTVRFcmpraWJUMzc5WHpNRU90SW41VmZY?=
 =?utf-8?B?aVZLdjJYOVVEcXFRRStUUGovdjFFZ1J2aGxnVlp5OUhySjg2dWNiUFh3NE1W?=
 =?utf-8?B?TjA2KzFibHAxRUtvYmliTkduYjdQK2VOMlZFYzlpeXpGVXNrK0gxZEJiSHVG?=
 =?utf-8?B?TkRISjk2WEtRYzR4anFkS2VQdkpIYjE4WnVLYVU4aFlTeEtiYjVtMWovbVpV?=
 =?utf-8?B?Wi9RQ1JpMHM1ZnhiVG1ONXk4bTNMWWNTbmhBcHhYSHdMM0pKcW8wSlczU0I3?=
 =?utf-8?B?bWx3WmdkbzVPZTEwR1Y5djZYRHgyd1pVbTdid0x6K09USVh6MFFhMXV0Lzc1?=
 =?utf-8?B?d013MFpLZXhtNmwzR0o5dHIrNDlpNzhkalJ5dFpLa1IxeE5zZUtoWTV4OG15?=
 =?utf-8?B?RzU3bUFjMjBoQjAxSUt1T3NGK0hoTmVoWEdkNTZXTWIyVFFYL0tZYXB1d3BD?=
 =?utf-8?B?a1NjbzcrU0crL0g3WmN5M2RENnVZUXFDZytad2xyYTlkTktzSmUydXNDd3o2?=
 =?utf-8?B?OGJTL0ZtRHk3dTVYazl3L0Y1UFVYM1M2S1FvTlBkbzhDeUxQTWJ5Zz09?=
X-Exchange-RoutingPolicyChecked: Ao8aGFWRDOStHcE/3Nt3d2wh9twuOhITgMxoD+aXklhQWiJIx9+spv0GMSmX83M7lwMEmRHuPhdrW4/ccl4fBY4XREhRY6K1qGfdSbc1wKdiK2ivUkN7tuc0l5XFenGG/bsbvs8eD8D96KtScKCLuM3/NWFS2Syi9usexe2kYdoPx7fP9EanxVNVelQdfey9CeoGPeG0bZs1DUwOwcWZJGKakxrzY0kfYvsR6TjKTLqbeiZitC6N1gom5PFqx6A43hIgv6zEsrrWXnl50aagliWY9clE822rE4YtIX4SCPOj4XEdcku1rgcqMFebebbtHmPxO8V0iJkjVFSTNisaiQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 20e1bcb9-ef11-4fa8-e6a1-08df5cd6b9b0
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 07:15:42.1076 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EYydtmeqKXhM2B8Wj1FOzDTB8j70SXfGk82+ZNtm2I8HLNsuIpwY2XGjSGZ0YcZZg+rqPJjL8Q6aueSHOTnOXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4844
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 18-12-2026 02:31, Rodrigo Vivi wrote:
> On Thu, Dec 17, 2026 at 09:10:20PM +0530, Karthik Poosa wrote:
>> Expose memory voltages VCCDRQX, VCCDRQ, read from the PMT telemetry,
>> as in2_input to in3_input with labels, mem_vccdrqx and mem_vccdrq.
>>
>> Each voltage is a 9-bit value in U1.8 format, converted to millivolts.
>>
>> Supported on CRI, not on VFs.
>>
>> v2:
>>   - Change a xe_warn to xe_dbg in xe_hwmon_get_mem_voltage(). (Rodrigo)
>>   - Change KernelVersion to 7.6 in hwmon documentation. (Rodrigo)
>>
>> v3:
>>   - Rebase.
>>
>> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
>> ---
>>   .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 18 +++++++++
>>   drivers/gpu/drm/xe/xe_hwmon.c                 | 40 ++++++++++++++++++-
>>   drivers/gpu/drm/xe/xe_vsec.c                  |  2 +
>>   drivers/gpu/drm/xe/xe_vsec.h                  |  4 ++
>>   4 files changed, 63 insertions(+), 1 deletion(-)
>>
>> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
>> index 091d7695f5a4..b452881bde2c 100644
>> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
>> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
>> @@ -109,6 +109,24 @@ Description:	RO. Package current voltage in millivolt.
>>   
>>   		Only supported for particular Intel Xe graphics platforms.
>>   
>> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/in[2-3]_input
>> +Date:		December 2026
>> +KernelVersion:	7.6
>> +Contact:	intel-xe@lists.freedesktop.org
>> +Description:	RO. Memory voltage in millivolt: VCCDRQX and VCCDRQ
>> +		for in2 to in3 respectively.
>> +
>> +		Only supported for particular Intel Xe graphics platforms.
>> +
>> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/in[2-3]_label
>> +Date:		December 2026
>> +KernelVersion:	7.6
>> +Contact:	intel-xe@lists.freedesktop.org
>> +Description:	RO. Label of the memory voltage channel: "mem_vccdrqx",
>> +		or "mem_vccdrq" for in2 to in3 respectively.
>> +
>> +		Only supported for particular Intel Xe graphics platforms.
>> +
>>   What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp2_crit
>>   Date:		January 2026
>>   KernelVersion:	7.0
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 55d2d4f82d78..75d359745c12 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
>> @@ -73,6 +73,12 @@ enum xe_fan_channel {
>>   	FAN_MAX,
>>   };
>>   
>> +/* inN channels following the card and pkg voltages */
>> +enum xe_in_mem_channel {
>> +	IN_MEM_VCCDRQX = CHANNEL_PKG + 1,
>> +	IN_MEM_VCCDRQ,
>> +};
>> +
>>   enum xe_temp_limit {
>>   	TEMP_LIMIT_PKG_SHUTDOWN,
>>   	TEMP_LIMIT_PKG_CRIT,
>> @@ -1076,7 +1082,8 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
>>   			   HWMON_P_MAX | HWMON_P_RATED_MAX | HWMON_P_LABEL | HWMON_P_CAP |
>>   			   HWMON_P_CAP_MAX),
>>   	HWMON_CHANNEL_INFO(curr, HWMON_C_LABEL, HWMON_C_CRIT | HWMON_C_LABEL),
>> -	HWMON_CHANNEL_INFO(in, HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL),
>> +	HWMON_CHANNEL_INFO(in, HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL,
>> +			   HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL),
>>   	HWMON_CHANNEL_INFO(energy, HWMON_E_INPUT | HWMON_E_LABEL, HWMON_E_INPUT | HWMON_E_LABEL),
>>   	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_MAX, HWMON_F_INPUT | HWMON_F_MAX,
>>   			   HWMON_F_INPUT | HWMON_F_MAX),
>> @@ -2051,6 +2058,29 @@ static void xe_hwmon_get_voltage(struct xe_hwmon *hwmon, int channel, long *valu
>>   	*value = DIV_ROUND_CLOSEST(REG_FIELD_GET(VOLTAGE_MASK, reg_val) * 2500, SF_VOLTAGE);
>>   }
>>   
>> +/* Memory voltages from PMT VRAM state in U1.8 format. */
>> +static int xe_hwmon_get_mem_voltage(struct xe_hwmon *hwmon, int channel, long *value)
>> +{
>> +	u64 pmt_val;
>> +	int ret;
>> +
>> +	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform != XE_CRESCENTISLAND)
>> +		return -EOPNOTSUPP;
>> +
>> +	ret = xe_pmt_read_sample(hwmon->xe, channel == IN_MEM_VCCDRQX ? XE_PMT_VOLTAGE_VCCDDRQX :
>> +				 XE_PMT_VOLTAGE_VCCDDRQ, &pmt_val);
>> +	if (ret) {
>> +		xe_dbg(hwmon->xe, "mem voltage read from PMT failed: %d\n", ret);
>> +		return ret;
>> +	}
>> +	xe_dbg(hwmon->xe, "mem voltage read from PMT : 0x%llx\n", pmt_val);
> Same as in 1/2: do we really need this one? It prints on every read.
okay will remove this.
>
> With that:
> Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>
>> +
>> +	if (value)
>> +		*value = DIV_ROUND_CLOSEST(pmt_val * SF_VOLTAGE, 1 << 8);
>> +
>> +	return 0;
>> +}
>> +
>>   static bool xe_hwmon_temp_probe(struct xe_hwmon *hwmon, int channel)
>>   {
>>   	struct xe_mmio *mmio = xe_root_tile_mmio(hwmon->xe);
>> @@ -2480,6 +2510,8 @@ xe_hwmon_in_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>>   	switch (attr) {
>>   	case hwmon_in_input:
>>   	case hwmon_in_label:
>> +		if (channel >= IN_MEM_VCCDRQX && channel <= IN_MEM_VCCDRQ)
>> +			return !xe_hwmon_get_mem_voltage(hwmon, channel, NULL) ? 0444 : 0;
>>   		return xe_reg_is_valid(xe_hwmon_get_reg(hwmon, REG_GT_PERF_STATUS,
>>   				       channel)) ? 0444 : 0;
>>   	default:
>> @@ -2492,6 +2524,8 @@ xe_hwmon_in_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>>   {
>>   	switch (attr) {
>>   	case hwmon_in_input:
>> +		if (channel >= IN_MEM_VCCDRQX && channel <= IN_MEM_VCCDRQ)
>> +			return xe_hwmon_get_mem_voltage(hwmon, channel, val);
>>   		xe_hwmon_get_voltage(hwmon, channel, val);
>>   		return 0;
>>   	default:
>> @@ -2977,6 +3011,10 @@ static int xe_hwmon_read_label(struct device *dev,
>>   			*str = "card";
>>   		else if (channel == CHANNEL_PKG)
>>   			*str = "pkg";
>> +		else if (type == hwmon_in && channel == IN_MEM_VCCDRQX)
>> +			*str = "mem_vccdrqx";
>> +		else if (type == hwmon_in && channel == IN_MEM_VCCDRQ)
>> +			*str = "mem_vccdrq";
>>   		return 0;
>>   	default:
>>   		return -EOPNOTSUPP;
>> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>> index c5c6e336de34..e6a4b1f024cb 100644
>> --- a/drivers/gpu/drm/xe/xe_vsec.c
>> +++ b/drivers/gpu/drm/xe/xe_vsec.c
>> @@ -890,6 +890,8 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>>   	[XE_PMT_VR_TEMP_2]			= XE_PMT_SAMPLE(29, 32, 0, 31),
>>   	[XE_PMT_VR_TEMP_3]			= XE_PMT_SAMPLE(29, 32, 32, 63),
>>   	[XE_PMT_COMPOSITE_TEMP]			= XE_PMT_SAMPLE(34, 32, 0, 31),
>> +	[XE_PMT_VOLTAGE_VCCDDRQX]		= XE_PMT_SAMPLE(7, 9, 32, 40),
>> +	[XE_PMT_VOLTAGE_VCCDDRQ]		= XE_PMT_SAMPLE(7, 9, 50, 58),
>>   };
>>   
>>   static const struct {
>> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>> index 17b72441855e..8343fecaa520 100644
>> --- a/drivers/gpu/drm/xe/xe_vsec.h
>> +++ b/drivers/gpu/drm/xe/xe_vsec.h
>> @@ -32,6 +32,8 @@ struct xe_device;
>>    * @XE_PMT_VR_TEMP_2: VR temperature 2
>>    * @XE_PMT_VR_TEMP_3: VR temperature 3
>>    * @XE_PMT_COMPOSITE_TEMP: composite temperature
>> + * @XE_PMT_VOLTAGE_VCCDDRQX: voltage of VCCDDRQX
>> + * @XE_PMT_VOLTAGE_VCCDDRQ: voltage of VCCDDRQ
>>    * @XE_PMT_SAMPLE_COUNT: number of samples
>>    *
>>    * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
>> @@ -59,6 +61,8 @@ enum xe_pmt_sample {
>>   	XE_PMT_VR_TEMP_2,
>>   	XE_PMT_VR_TEMP_3,
>>   	XE_PMT_COMPOSITE_TEMP,
>> +	XE_PMT_VOLTAGE_VCCDDRQX,
>> +	XE_PMT_VOLTAGE_VCCDDRQ,
>>   	XE_PMT_SAMPLE_COUNT,
>>   };
>>   
>> -- 
>> 2.34.1
>>
