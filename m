Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5E299606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:23:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GW2odH8t
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2265A10E5EE;
	Tue, 29 Dec 2026 06:23:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 35FE010E4C4;
 Tue, 29 Dec 2026 06:23:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798525405; x=1830061405;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=4mtXXTCdmpyKzqdi/zWX+C7GWQFukNeP//mgJGc8Sd4=;
 b=GW2odH8tFlOuTYqMO7LFWGS1/LC4YxWCWUa3w76UXQoK3L5kYQvskXjA
 v9O7CuwzIAA9jcNlimCvN6LgHfmaXXd2JpgbuysGwFg8aRGE2Hdjlrq6f
 hGlqPdk3ZHudKHX1upa1tm9f+gPPKYmXh1SofD25g6z8PhSTKYVoYlQnn
 7qXk72rIGN0AoEy0IH/Xqsz69Ue6uk6jsc/lI2UQs/eDRzuoiWQU0w04n
 biqK14mvlM423uzEvR1RRt0rKKhTLp3zHIr2NdR7u/zejZoXc4xRUWN1Y
 VV1H4SsRgzJJr9hkP1iRftSJk2NPURez7IZZFT8+PEYhbr+Qyc5Gh6h4t Q==;
X-CSE-ConnectionGUID: qAgxEStYT8aZ28UTNZFx/Q==
X-CSE-MsgGUID: HSLKOe1ZRI223345B9IaLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7352482"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7352482"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:23:23 -0800
X-CSE-ConnectionGUID: MRcSpSjpQ4qdeh9bDD9CPA==
X-CSE-MsgGUID: GAC3n8+qR9+IUuOea+AfGw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="11977796"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:23:23 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:23:21 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:23:21 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:23:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=D3tFAQTc2OXaA6TRa9RkZ0U5oPcPK+q1c+16Kl8QFEJlvF6ms2SxAaCXsc1WBdmA6NgifdV+1TXjRbWUyFXiaN3GQuztqjUGUafIvI8ZybFLn8Qp3ruLBhHgyWU1tRUYpnpu+7FfyzvN+eGnmnEDRPS68JlRgzaYfUg5G+jiJ7dCUYdxL7LjP5fqlWCQtaklokXL1VUv6rSnb4dgq7GFW3BLat2a6kgThcelM6C3uEH0COF0qBJ9h5/e295L2U00+Nkui4nmzGockMgubpTlzyfYgS/CKpIbC0NIEmVYguc6j0Zy33DU/wGTyOUtRNyvKlmb5R3R7rSE5ARwrEMMlg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4mtXXTCdmpyKzqdi/zWX+C7GWQFukNeP//mgJGc8Sd4=;
 b=g+8FfEDHKNzILnW7DtInMxSObC3JsG10udtCOXPrhaHZ8U3AtHTN72Uy8nnTHexQqVBOf+Cy7Bgu34HeyF7KrBV1JfNbVABbIlRYNcIaVqmlhfVzQ59WFOgvWErFpTe42i6vphjvGJ5RU+qjc2kr9T8RMxjUKK5kbp0C1yiutJvmXGlHNVa1yJUxsNsC+hLQou8QfMXijpoUpXSFhd9epESSNcOEOJ052S1GRGk7YFSS0TpVNqNvmrlP0wMscw0m1MZpaJ7wMJlI9m5H1odZCeHNKNc3g2gGdAyZPD32o60MK3RGqDEnwVd4Zw2tcohHRJrCtFEsqx7Errf8N7/TWg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by SN7PR11MB8065.namprd11.prod.outlook.com
 (2603:10b6:806:2de::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 29 Dec
 2026 06:22:31 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:22:31 +0000
Message-ID: <958ccda0-ac88-4fb5-b770-d96119b23467@intel.com>
Date: Tue, 29 Dec 2026 11:52:24 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/16] drm/i915/dp: Compute the DSC slice config before
 the pipe bpp
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-10-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-10-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0058.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b8::12) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|SN7PR11MB8065:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c9e6b61-2484-4106-5433-08df65741e5d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|261223233116899003|376014|1800799024|23010399003|18002099003|22082099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|4143699003|10067099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: T/9MR6UaPYQlJI0YXNxLTOH0EdMp4OZjOs3YlLwXOqnva7a+Wnu3Z2QQOxrAX8syK1jlWeqc665GWZWBl36hcea8ZPNd4KfZXNeKeApcYKdLjsvrIC7aiqLky23hH3aKzkBQGDzuytd7KBpm1eVsbXhrdkKIyrkMEYdiP3lWIyNMNTXc5Ogh5+kKXbq9yIOf/svb9dgWqptmgJirBZEJxdWy84lz2fGFpvoh3kFyROjbSOSvbzVbN6QXuwVUeHF085HDKb0wMfjSTwFzzTp486eX2VV5algjCd71JVqpHx6AAJVywYPePkltLbChySqJ3elSbnRCuLXRXRRd+RMzmm9iz8ejCc4/5XO5zUGYkhvxXiRFiC8d0BPHRetrDXAmX7gu2PRGGxxIrIsniLX3poVOp9OgC0BzUDXcwUvezkYInsRmg95gKa56QVdM1KgRlRgnnUHt5YyR1XGDpko26J3g9SdzESo/BJ+Xatj+WLhQFfPi2+ho0VkTf9jH4nYkf7CvFoApmvY3nzAq6Bdq9dbigB2FS6z2W2t+nhtKNHKIiYE/48i9Thbho4cymShRk8bUeDp9WXrAxTBmBoEF4iLyDKuhNkrkVGbdkw6L3HLxIttRt9IaGgTwEx26tzKTrFShxVkiq6TNoI/VOcVp57eWYS4JfTfMvjERHck7PxM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(261223233116899003)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(10067099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Zi8wSjJGa1dWcHZzTjAyM2I2UkpLUGMraThjcnQrODgwUDl0YnRMWk15dy9x?=
 =?utf-8?B?RGhDanZvT0ttOXo4clB3UWtvSmV3RzllVm5EUS9ZNVVETzRrcVJzaGg0OUty?=
 =?utf-8?B?WDBWbCtaRFJYby9LUzRzQ1R5dWkramxjYUpZQVRlODNGUENFeXlGUDFaS01P?=
 =?utf-8?B?Skh2QTNSbzBtd3JtWTdzbE9qbDVqa0FJK1EvYkVGWjdoYnBybElaMHN5QXFZ?=
 =?utf-8?B?N2wzWlZpY0Y3M2ZkaGZQN01LMmQ0dFYvS1k2WHBPWnFKMVlNWTNwRzI2d0NG?=
 =?utf-8?B?S2dBZ3ZTcG1ZNWhrcVJVRGxiZjdlSzk0NWYwalhCUUNwcVhWbjk2R201N1VH?=
 =?utf-8?B?cjlrczBiZEdIWGdIVXRjRTdTbzhBQXR4TGRuWWQxYnFWQytvQWNta3JLdGkr?=
 =?utf-8?B?OThDOGlxeGlIUzZQYUhDNEdydmNBVzVPeXExalU4UGlIUXpCWDYveUExemk2?=
 =?utf-8?B?b0JuQitTanpmbEZlWWVsUVd5TDFyT253VWlYanFCcWVPc25oRnFsTU1JWGZQ?=
 =?utf-8?B?OVoycitWdWVCV0xCZFk1cFJSdEpNVTVWUG5aTjhpZFBZRG5qTWhnMkQ4aVRR?=
 =?utf-8?B?ZmRRS0gzQTA5WU9WM1phNGxXOUF4eUxJWDQwTlJBRkV2c2NUd0FFQ083SVVu?=
 =?utf-8?B?VzNxQlJocm8rWUY4QVFRSllycHA1bVR6T3VtK0NRSUQ5dS9kYTh1SFVTVWlu?=
 =?utf-8?B?VHVoNGhPNFltOFR3WVFLbFprKzRxSVB4SmZPRTNyMldXbUwwZmhnNUJlVTRJ?=
 =?utf-8?B?alRQT0FqWUpkRUNzMlhPaC8rcllhdytST3NVYllYYlFENTdSeHZqZW0xVGU3?=
 =?utf-8?B?b1FZQm5Fd0NGNlhHcDNYUE5JMDlqUmlJZU5kT0FuSzZsTCtEemRwbFNMa2ZZ?=
 =?utf-8?B?VXd6OXVnaEZaZ1ZCa1U3dERuL3lDQ0VMSmRCZ0FiUnNuMHpUaEkxRjhiN1RX?=
 =?utf-8?B?UHV1c3M3Z3R3QWhCelpVbjBmMG5SRk9FYnZRSzRYb05vd3JaNXU2RHBkajBJ?=
 =?utf-8?B?WEE1Q3NtUno0bDJRNWh3SXVTZklpbzlMQ081VFRHc0JNZmpwdVI4ckRkZzNI?=
 =?utf-8?B?dE1tOUo5TjRnOXlWbHZWTzQzbFJMUVhvaUFLbzk3VHE3N3drZTVhcUJXZStS?=
 =?utf-8?B?d2FtQXlCWlNERTMwalQ2Wjg5aWprVWdGbVpPYm5mcy9VSjBGbmVvUENUVUcv?=
 =?utf-8?B?c2ZRWFZOenNUNGJ5d2dhb0ltNzZWdjQzN0ttZFE3NFZLcytmYjYyVDRYSXBx?=
 =?utf-8?B?V3Q2Rlk4ZVF6UXNYclhocjNURHlPTVhtMUM5bW8rQjZzaHp2LzlvQXNrTUwy?=
 =?utf-8?B?b1daN2ZVOXlleFJDck5RRjAwSUZVMGJHY1RYeFcrSFEwTGxpQTNoY0VUWFkw?=
 =?utf-8?B?dWZRb1JkcUFCNEg4dVluUllpdjlyY3l1WUFHb1R3WDMvMm8rUkNBMGI0eTJR?=
 =?utf-8?B?cWRCbWgwcU9ISitERXVBV1RiaWtCMmZFVjlldE5nWnJEZmhySFd4N2dHNDZZ?=
 =?utf-8?B?M2RHVHZST2U1WFhmYktkN3M2RUEzTGR0VStqN0J1VmZ4YXREV0UrWHFtNmlY?=
 =?utf-8?B?dGpsWithUVJtaHB0UU1Gb2M3NkJFTDd5QVUxQUpjV2xGVnI5NGIxcS9lcmJ1?=
 =?utf-8?B?YjVIQ1dndnlNdWozMHhtdGNXMWxRQktad0pXSFZEWWtRbEVieHdlRXI1bHJh?=
 =?utf-8?B?OUtyMUZaMG1BRWY4am94MUgyMDRHQ1ZoYXhINTFhQWVjZTFHZXZ2cS81QWt4?=
 =?utf-8?B?RVA4SWp6dC9raVVZNEZpcVpUR1lhU2l1cjVRdU9pUGVCaVRKUlpsUnpPeXdL?=
 =?utf-8?B?ZElnaTJEVnA0U1huTE9mNlVyODNyRllBMWh1MnJLL0dXWWZIWGpmQ0xxaVNI?=
 =?utf-8?B?bE8zS01EdHlSWUQ2TWsvdWVDZ2ZhVEQ2RHhHMVVwS0NIZlF1R1dKV051V3h0?=
 =?utf-8?B?TWhmeXlSNERCR21kZGxDVWIzdHk1dzgyTENQMlk2akFEZEhwazFlQkUzVERz?=
 =?utf-8?B?MjBRYXFxV1FJVllWblltU2d2K1JYN0hDWTZnZ0pMNVExRXUvZEtWaUhWTzhx?=
 =?utf-8?B?Y3VYWXpxU0U0Wm9IK0lGSVBEMVBFNndUZUZvdkw3cXZRWmV3RXJVN0NOQUtv?=
 =?utf-8?B?cklsLytrQ0xTcFNiZjYyb0xqUnhYT1d1NkIrYUpNcG5uaTFWcmZ4TmxOeVg1?=
 =?utf-8?B?cUF3TWZrVHhCZkhKMHJON2oxRlEzVUxLVjQza3FMZS8xdU12aklVT3p0djh6?=
 =?utf-8?B?ZzBFRGlybUhTSlViMko4aEtYMEJRT2d4cWtoK01VR3RQZEVBMkZoWjhKM0Iw?=
 =?utf-8?B?SzBqU2lrUFFvam5JQ1FkblpYN21FU1RNNW1pN3NOWjAyZlQ2eGcxOThNNUMr?=
 =?utf-8?Q?xv164qxfTh/vEK54=3D?=
X-Exchange-RoutingPolicyChecked: hTPkbBCeMJiJw7KqMqIbufz8EaO6MSKQcYoDmbh33lVensrRGts/oErdWDX9QFwglix1E8bewrMw23E2aT764w4I0edFTl6b4sDW7hoLsoo/4sQnQrjdnQrTJV7BkeVzcCn9JA6Sx8tI6fthfjhrv1qFmNpRAoA00j3PFWEfp6FTPt6yipSeNSxIeGmKZcmhLKzeGmcL7jm5uZtG/mn1GDt2lE94m5nF8YKeQcHx8aPmYl4dzS57ZULUBybpOSzPIO7y9txTR3Oku8S/CTS1yUiVVIUrj9w3lLUES4IzV+jM8ZK5UUPjgtIB/z+eRPyFWZwBeds2rY3JuUuqYr1Erg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c9e6b61-2484-4106-5433-08df65741e5d
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:22:31.0689 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Kgcd9WwsL0BRn5Rqa0O5moO0b8roGMPlRG1i9/SfqJCDQn7p6tI0oJ3kNcW38O9Lr4ONsKBpbazAadYxfgyAnKePDhyKpmM6/hZzJvgNW0Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8065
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> The DSC slice config depends only on the mode, the joined pipes and the
> sink's DSC capabilities, not on the pipe or compressed bpp. Compute it
> before intel_dp_dsc_compute_pipe_bpp(), instead of after it.
>
> The link configuration selection run by intel_dp_dsc_compute_pipe_bpp()
> currently sees a zeroed slice config. A following change will need the
> slice count there.
>
> No functional change, except that a mode without a valid slice config
> now fails before the compressed bpp search instead of after it.
>
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 15 ++++++++++-----
>   1 file changed, 10 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 9504cf1bca4e..6e6298bd1193 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -3017,11 +3017,21 @@ int intel_dp_dsc_compute_config(struct intel_atomic_state *state,
>   	if (!intel_dp_dsc_supports_format(connector, pipe_config->output_format))
>   		return -EINVAL;
>   
> +	if (!intel_dp_dsc_get_slice_config(connector, adjusted_mode->crtc_clock,
> +					   adjusted_mode->crtc_hdisplay, num_joined_pipes,
> +					   &pipe_config->dsc.slice_config))
> +		return -EINVAL;
> +
>   	/*
>   	 * Link parameters, pipe bpp and compressed bpp have already been
>   	 * figured out for DP MST DSC.
>   	 */


Perhaps comment should be on top of the slice config moved early :

/* Needed by the link configuration selection below */

if (!intel_dp_dsc_get_slice_config(...))

In any case LGTM.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


>   	if (!is_mst) {
> +		/*
> +		 * The link configuration selection in
> +		 * intel_dp_dsc_compute_pipe_bpp() needs the slice config
> +		 * computed by intel_dp_dsc_get_slice_config() above.
> +		 */
>   		ret = intel_dp_dsc_compute_pipe_bpp(state, intel_dp,
>   						    pipe_config, conn_state,
>   						    limits);
> @@ -3032,11 +3042,6 @@ int intel_dp_dsc_compute_config(struct intel_atomic_state *state,
>   		}
>   	}
>   
> -	if (!intel_dp_dsc_get_slice_config(connector, adjusted_mode->crtc_clock,
> -					   adjusted_mode->crtc_hdisplay, num_joined_pipes,
> -					   &pipe_config->dsc.slice_config))
> -		return -EINVAL;
> -
>   	ret = intel_dp_dsc_compute_params(connector, pipe_config);
>   	if (ret < 0) {
>   		drm_dbg_kms(display->drm,
