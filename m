Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E7E7606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 08:03:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VvLcto9f
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 33D4D112807;
	Thu, 10 Dec 2026 08:03:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1A89112807;
 Thu, 10 Dec 2026 08:02:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796889780; x=1828425780;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=IUTy+AgfkefFnuSP0V9iob84+LyncXzF4xaMjte4aY8=;
 b=VvLcto9fALj3jJ9e80ZXJAJxEk/08tjRdhtLI7jsOswT2hzdKQ8Gw2Rf
 emuyKaA2ngcj2AMw+jsAOimUw1Xd9WlbwcX48DBi9FVy2fo35QghYyW6E
 hd8KizwgC9W8g/KH7Qx+uJasd9PZ/dcwW6x8cD6fQosFsDdqT1SeIjo4u
 EEnZwKh9CDeZHUaKVNDi5bQ922v6Y0aqqkMPfAqsFWG6juGng3OwYIWG5
 227zCksIwuZqGXB5w0aCHsMSjEKmgUERPWb2iL17+69pInmAmV1LQ8ku5
 CzpiP7LS0oE21pDl6vsQQj/8aUYQNKZj8jjCmErQcu5XQ6j/YOhWE0vFn A==;
X-CSE-ConnectionGUID: ypSPTJtaQLCwyP8AefDhwQ==
X-CSE-MsgGUID: i3i4nearRUi7fg/dTJdixA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5889552"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5889552"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:02:59 -0800
X-CSE-ConnectionGUID: jsflVBfdTWWqKp/eZ90+Kw==
X-CSE-MsgGUID: LXZ6H7zgRgivyIHeeqcVzA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17264048"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:03:00 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:02:58 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 00:02:58 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.49) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 00:02:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Byas5KbZValjT+4zsWIMlIPTebNiVfbVdSgpNkMgqfxbegSBXPgnOOlOtfudQ7206IwvzbUZDIrc+Ok6J/beimfcjdN8vmgPNuljnRziRKgLf0epYS/1gUOiRA9b+GKnMAzhX9ABjDJabtWDktZ2CSe0/5pJ1cRd7eoGiRBVtwwSnAgoGaiPsxRuPecRXLV9tz9JLdoDlQ0jorqtkxSlgFfGVzXCnqHqi9nRPgwXt8LdhVgGvm23d+JL1GT0MMuLtqd2ijbnxlsu+yAdVX7HtSVHOO/Q8D8VV7aND4YbHp+LXpS+sa2yYpikdC0uSAZbUrSqbTDUYL4dW7dlqFCXHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=IUTy+AgfkefFnuSP0V9iob84+LyncXzF4xaMjte4aY8=;
 b=CaIbFM2Jw+O7IcjZHT3VRf8VnB00ZLP9yHxQhF2KV/vNf4e6d80KyAk1C1L3AvmXaB0TEOXrspasl9BlPV9OCCAS2KftJhBQukIQWxASmwSkrZCiX2OiK4Hc/vXOvnSTyO3+WZ6mYK+qZhWfYQytXlUr78PVmEgYNUPF6o0IWoIzjAPY+oZwSqkGWnFiPYo2ys+eZ4ObN9VQI0CkL0btC/MdwG6iYLtkSvkgMTByePWQ4h50XOQCBj08QOCf8gOkEokau55/9WpKH9UHBKXX3/F7yiQ9tHJfxvsyk2KEyUBeM4GmRsfypS98JI/F5P1gSRIx7/aJObiGKl/MYQr+Hg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DS6PR11MB898008.namprd11.prod.outlook.com
 (2603:10b6:8:468::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 08:02:56 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 08:02:56 +0000
Message-ID: <12ba40e7-97b6-42d6-8310-53bc92566577@intel.com>
Date: Thu, 10 Dec 2026 13:32:49 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 08/17] drm/i915/pipelock: Keep SSC and CMRR off on
 pipelock tiles
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
 <20261210064158.3725998-9-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261210064158.3725998-9-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0360.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:219::11) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DS6PR11MB898008:EE_
X-MS-Office365-Filtering-Correlation-Id: 95b5f52b-2eeb-4e33-91d2-08df5693ffa5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|4143699003|3023799007|22082099003|18002099003|10067099003|261022113327099003|261022075727099003|261021121427099003|261021123027099003|261009221227099003|261026121527099003|261009223027099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: b8dp2SR7LhVydoFDNs2GiU4nOdppzI8BPFLFnG7BxfKKsAoVq9VdP1QPdgL/pXcgTwpM2iJAWBoeQrVe3FQZRDkpH/em6Qtu9H9uDVcClSjM2BvbTh4KtFrStzLx+j/A3zjJWQJ5fZJEqyPOju6h2+ZZL9xsbUZiTWnBd9UPbNTWZRvVOtfgmAuz9AS4bUPxyWHTk8Sczn+1M4HAg+mTvs8u2lupjhr6RytAFk4/Yu0WJnQBpzTHoPkbhgSKLUkK5vCwsd+/2g75+zwywmCF8WKVBVfVC0Rmny/4PvnJh52QJDRJQS/nmTtPIQAtJ02OFvoQiBl+bT15d2S3HQjvkaQb6MIBLV9C8HbNV+MYz6fDWuST8CVA8H5xcY4mCiT2pHx0KgoJezRqygXX8XyzuMSzhsykKAtkZPZmsninkHW8oMxefRvQcn2DCdf4OT/9NJauogncS6DEVWqVBCLYR5bbW+axpsL1jyCFYY4cXPh6BJcp/fqUQJ1Cf3Eam2IAfPQjuEuNaNvewHl0bnEeZBLnEyUQ9UtiQyZ4oQucPSIFv+Gpggp37x31dqwN2uYZpdnHMXcGS7QiTzP2TlEr7tvpdKI80fP0x5KnIw6Y4dQ8p4KbTaF1yDheZLmwF6omqKdw+Da5EXVPj6dh8RTLdkzV9+7gZVFXPffv7YgUgN4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(4143699003)(3023799007)(22082099003)(18002099003)(10067099003)(261022113327099003)(261022075727099003)(261021121427099003)(261021123027099003)(261009221227099003)(261026121527099003)(261009223027099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bFFsSUxaY2l4MHArU1J4UU5pUWk4RDIvZU5ZbEhZL21YaGRLY2JwQ0Jqcy9T?=
 =?utf-8?B?TTRENi85Vnpyb0hsWStrblByekZPZXhyKzdMTnRGWERiR0JQS0pFYms3ekFo?=
 =?utf-8?B?NXdPNnoyV2VNalN6OFM0dm9yTmZ1STZxVnptTEQ3aXZVNTZlMDlISnNydVZk?=
 =?utf-8?B?UnhvWlBDb3Q4SXBmbnNSNHRuZHpWeXRMaStBZTBNN3lWalVtWnh1NzczajNV?=
 =?utf-8?B?cmVSb0NuQThya1FBVGE2c3lTUmJvbHVkQXhCS21NcE05b3B6dFVjbi9IUEwy?=
 =?utf-8?B?bS9paTJRUEpoaEN4VnEwZ0s1RGxQR0FwTzFFQXRMQU5TK1JET1JITDJrbnpB?=
 =?utf-8?B?TG1mQW45WVQ1WS91SE9kZDZZOXRTWjU3UWxrOFRFaG45QnIzMklHaUI2QXhZ?=
 =?utf-8?B?NlRjV09RSTlHQU9nalZRVDFDMEh6SGt6bERXNWFvSUZRRmFUYThKbTI1aVJ6?=
 =?utf-8?B?WFpxYUJ5bmE3V280dXNwa0xEc2wrUnd6WDg4c0M0MU1NcWw5L0Yxd2wySldB?=
 =?utf-8?B?MWlSU293TnRrNnRFWEtjdmQ5VTFHVWJwYWhqQWdGakVGODFOQStRakl3Znhy?=
 =?utf-8?B?bm16Tlg4ZTQ5R0g2NSttYVgwVko4VGhpdjBDSmxyZlRTMnBsSWE2bUNETGtr?=
 =?utf-8?B?d2RMa2hlNHZPV1BzTzlGRWt6VnV2aytzS1VicW9udjBEMnI3STlwOFhqUU9a?=
 =?utf-8?B?Q2xqUFRpUUpzK2lTbHI0UVE5YzB6WDVOYkk0QVVvODJ1OThCU3NPTFVtZFZz?=
 =?utf-8?B?SWFkSHRReXI3TGwrZVFzV0h1SC9FTGxLeEc0RlI5MXdHR3RGQk9BVDR0YzJy?=
 =?utf-8?B?SFJHZ2xTa1FheVhoK0FvMWJvUllCUWtrTFNiQ0hjK2s3a3pTaStoVWVyWklK?=
 =?utf-8?B?R29BSkZRMUtCVE5MYWI4ZGxQZU5NNXh1bXQ2VC9SbUh4RXBuVFJiWEJzeGZs?=
 =?utf-8?B?cEd0di8xcDZaaFBUM1o1WTgwQWtlc21qMFB4SmREcnRwMUVsbm96V0M1S2p6?=
 =?utf-8?B?ZDJQd09HZ0tXNW55MjZRSi9WSkc1L2ZIdnpnQUFIQzBtL2VRMjNzc0loU0xw?=
 =?utf-8?B?ekYxWXc1em54MWlOOWVFMnB5QjlORE9VQ0xUdXJrTVhyMmhBS0VVcFBMMFZz?=
 =?utf-8?B?d3hrNG9xTzRIcndJQXloUGRQb0JnY2c0M3VPVS9SMWJIRUxDZWZiN0JYVHRN?=
 =?utf-8?B?Q0d5OG85WTB1WVBMQTgrK3U1WUF5RlhKT3J0SndWOFM5SmV5dHNIbDZVeXFk?=
 =?utf-8?B?RHNTelVBSVByL0VROUYwT3NJV3Z0VC9tano5bHFCUkR4d1JpVUhzQ1VyOFVO?=
 =?utf-8?B?QURDRFNzV3FoK0ZMcXcxazcrV01nQVlYckhtMUZCd2dVWlUyU1FtdUVKeUdE?=
 =?utf-8?B?bzFCeDN1Q3V6cXlNTysvZXlZcnk2d2NjWXVsOENpMlI0c2ZmZk1IUnczNm5L?=
 =?utf-8?B?SFlmYXVQeEsrNlBlcnhTVU5rSXd5RDk4b1lHN2dPQzdQbTlteFdBbWJUT2pj?=
 =?utf-8?B?eHo4Wk1UR2hLRkMwUDVrTGE0a0owSlRhN25uRDZ3OStCV01vWEIxVnVWb3h6?=
 =?utf-8?B?c2ZxcUc4SjF5SkJZOG5CY2x3NTN1VVBRYnYxWWxqOXhISC9ld3YxSk1SRlRx?=
 =?utf-8?B?MWNrTG5hMGhQaFFYaTF2NEpDUFpjRk15WnlZSk8vZkdQcXFQa3g2SEk5SkEr?=
 =?utf-8?B?eEQwam54VDRDQTQ4dlRPdmFFSWNNa0JML05IcDZENDgzTDdZdkVXeUl5Yndr?=
 =?utf-8?B?MldWTFhkTm1GUUF0VVBTSlVWMnFrSjdMYVkrYU1ONGFDRlIyaVc2ODBQdkE0?=
 =?utf-8?B?K2JWWHNBcldtUUw2TVBRT0pYZ2F2Qjg1WGcvclVERWdpMWtKNkNZTmxMZEFv?=
 =?utf-8?B?R29kZVMxdDVhUzJ2NEExdTkyaEdOdU9nWEVaNXViWHFwNWg2Syt0MEZMZmU2?=
 =?utf-8?B?YmVtN0hTMXI3WUo1V2NxZGEra0hCamxrQU5KdUNpMEVtU2RudzRLZUNiMSt1?=
 =?utf-8?B?NDFIY0ZsYWQ5aTlBRk1mcDNzMmIxU3ZEdzZsQTZ5NHFkMFVjRUczdm5xbE1O?=
 =?utf-8?B?L0pMK3dKbnpiK2gxOC9mVzNkZzNBSTRaWDVycEFRT0tjTzg2R2djUkwvWnE2?=
 =?utf-8?B?UUNXSlIrOHVLZGdQSEVaODZ5TUJoVDgwcmRVTlJiMDYyaGlqZWpMNVJ6eXFU?=
 =?utf-8?B?VUxwSHFGVm02NG1Wb1VyaEZvdktuK2dBbjJqL3hMeFN0RWt6R210d2hodUg1?=
 =?utf-8?B?OU5rMjV4SVE2ZHVuOXY4TjNUaDlJcTY1NmdEanhPa0w5M3RvQUtQRHVSektP?=
 =?utf-8?B?eW81M1lTMXg2K0RDWi9jZDF1WTAyUGRrSkpqQkJrN1o3Z0tJTVdjVXZLSml0?=
 =?utf-8?Q?KdeiRj5iEVNx2DUA=3D?=
X-Exchange-RoutingPolicyChecked: kz+JJw2YDSqQh+qG6Mfokx2YhaSl57V3HO2fOPgXt+CEpv4cTnZJFXMq2MPomgvrkN154albMDXYoG+gxmup/JaDuChGUQaz77Xi35J83U9sK9RHmi6IEw1EhWvQYASp9eCyZV/j4YswMBz9YvENypFIW84XP5M3IUL/YdioNJj13Zk1m/lA0CBv2FQEBRmNpyz/Xzu6Qxlpoe3b35uZENajiFynLSd77s/7YZ3OZ70R9lgCeHfCu6YHaw46+/r87xCxv6HWdoMxYvNcthOAnhlh3LE1Z/zoTx8wIYw9NIq8KhegkKgrlmq3XuuqKdI1VnoSqjXBH94tpHbOyfd9DQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 95b5f52b-2eeb-4e33-91d2-08df5693ffa5
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 08:02:56.1864 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: n99PMCzUrclauYnpkAMDISggwgOxGAr/LfqahczAw0D4nCqW2xg/w34o3BorUvg3Eu+bpdV9v4ecsVAp5xjp08yEzrJJAG3FVQFOdXsZw3Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB898008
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


On 12/10/2026 12:11 PM, Suraj Kandpal wrote:
> A few features can't be used on a pipelocked transcoder:
>
> - SSC, as every port has its own PLL and the PLLs have to match
> - CMRR and DC balance, which mess with the vtotal before the
>    secondary has locked
>
> The PLL and these features are computed before we know which tiles end
> up in a sync group, so keep them off for any DP SST tile on platforms
> with pipelock. Tiled monitors don't use them in practice anyway.
> Add intel_pipelock.[ch] for the pipelock specific code, starting with
> the check for such connectors.
>
> PSR and panel replay can't be used with pipelock either, but they can
> still be turned off once the group is known, so that is left to the
> commit computing the groups.
>
> Bspec: 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
> v3 -> v4:
> - Only check pipelock for SST outputs (Sashiko)
>
> v2 -> v3:
> - Turn off PSR and panel replay later, in the group commit (Ankit)
> - Add a TODO to only turn off CMRR and DC balance for pipelocked tiles (Ankit)
>
> v1 -> v2:
> - Add the pipelock documentation in a new patch (Jani)
>
>   drivers/gpu/drm/i915/Makefile                 |  1 +
>   drivers/gpu/drm/i915/display/intel_lt_phy.c   |  5 +++++
>   drivers/gpu/drm/i915/display/intel_pipelock.c | 17 +++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_pipelock.h | 15 +++++++++++++++
>   drivers/gpu/drm/i915/display/intel_vrr.c      | 12 ++++++++++--
>   drivers/gpu/drm/xe/Makefile                   |  1 +
>   6 files changed, 49 insertions(+), 2 deletions(-)
>   create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.c
>   create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.h
>
> diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
> index ba7eecfffdca..a61642c3e71b 100644
> --- a/drivers/gpu/drm/i915/Makefile
> +++ b/drivers/gpu/drm/i915/Makefile
> @@ -305,6 +305,7 @@ i915-y += \
>   	display/intel_pch.o \
>   	display/intel_pch_display.o \
>   	display/intel_pch_refclk.o \
> +	display/intel_pipelock.o \
>   	display/intel_plane.o \
>   	display/intel_pmdemand.o \
>   	display/intel_psr.o \
> diff --git a/drivers/gpu/drm/i915/display/intel_lt_phy.c b/drivers/gpu/drm/i915/display/intel_lt_phy.c
> index 86492651b01d..792002098894 100644
> --- a/drivers/gpu/drm/i915/display/intel_lt_phy.c
> +++ b/drivers/gpu/drm/i915/display/intel_lt_phy.c
> @@ -20,6 +20,7 @@
>   #include "intel_lt_phy.h"
>   #include "intel_lt_phy_regs.h"
>   #include "intel_panel.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_tc.h"
>   
> @@ -1338,6 +1339,10 @@ intel_lt_phy_pll_is_ssc_enabled(struct intel_crtc_state *crtc_state,
>   		if (intel_panel_use_ssc(display)) {
>   			struct intel_dp *intel_dp = enc_to_intel_dp(encoder);
>   
> +			if (intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP) &&
> +			    intel_pipelock_connector_possible(intel_dp->attached_connector))
> +				return false;
> +
>   			return (intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5);
>   		}
>   	}
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> new file mode 100644
> index 000000000000..67c643b6626c
> --- /dev/null
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -0,0 +1,17 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include "intel_display_core.h"
> +#include "intel_display_types.h"
> +#include "intel_pipelock.h"
> +
> +bool intel_pipelock_connector_possible(const struct intel_connector *connector)
> +{
> +	struct intel_display *display = to_intel_display(connector);
> +
> +	return HAS_PIPELOCK(display) && connector->base.has_tile &&
> +		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
> +		!connector->mst.dp;
> +}
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
> new file mode 100644
> index 000000000000..b08b10f8da34
> --- /dev/null
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
> @@ -0,0 +1,15 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef __INTEL_PIPELOCK_H__
> +#define __INTEL_PIPELOCK_H__
> +
> +#include <linux/types.h>
> +
> +struct intel_connector;
> +
> +bool intel_pipelock_connector_possible(const struct intel_connector *connector);
> +
> +#endif /* __INTEL_PIPELOCK_H__ */
> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
> index e59345bd1d33..20278c08baa9 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -25,6 +25,7 @@
>   #include "intel_dmc.h"
>   #include "intel_dmc_regs.h"
>   #include "intel_dp.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_vrr.h"
>   #include "intel_vrr_regs.h"
> @@ -483,6 +484,7 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
>   	struct intel_connector *connector =
>   		to_intel_connector(conn_state->connector);
>   	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
> +	bool pipelock = intel_pipelock_connector_possible(connector);
>   	int vmin, vmax;
>   
>   	if (!HAS_VRR(display))
> @@ -522,8 +524,13 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
>   		 * CMRR is a fixed average Vtotal mode and is only computed on
>   		 * the fixed refresh rate path. It is generic across transcoders
>   		 * and gated on platform support and a valid debugfs ratio.
> +		 *
> +		 * TODO: CMRR and DC balance are kept off for every DP tile, even
> +		 * when the tile isn't used as part of a tiled display. Only turn
> +		 * them off once the tile is in a pipelock group.
>   		 */
> -		intel_vrr_cmrr_compute_config(crtc_state);
> +		if (!pipelock)
> +			intel_vrr_cmrr_compute_config(crtc_state);
>   		intel_vrr_compute_fixed_rr_timings(crtc_state);
>   	}
>   
> @@ -536,7 +543,8 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
>   			 crtc_state->hw.adjusted_mode.crtc_vsync_end);
>   	}
>   
> -	intel_vrr_dc_balance_compute_config(crtc_state);
> +	if (!pipelock)
> +		intel_vrr_dc_balance_compute_config(crtc_state);
>   }
>   
>   static int
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index acd32476356c..f9b827ee454b 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -330,6 +330,7 @@ xe-$(CONFIG_DRM_XE_DISPLAY) += \
>   	i915-display/intel_parent.o \
>   	i915-display/intel_pch.o \
>   	i915-display/intel_pfit.o \
> +	i915-display/intel_pipelock.o \
>   	i915-display/intel_plane.o \
>   	i915-display/intel_pmdemand.o \
>   	i915-display/intel_pps.o \
