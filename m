Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A124606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 11:35:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nCtIE8St
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F14FA1135FE;
	Fri, 18 Dec 2026 11:35:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6910D1135E8
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 11:35:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797593723; x=1829129723;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=2sq+tQpXXz7wDFsTDMDDMHwbJ43sWGlG0eypCIGuHrY=;
 b=nCtIE8St9X5JqFb5GWFZZZmbfyYMI0/QSGfbyq4H91uEztJ1eZQxkGY1
 QTPH1b4I1ezBloQE9YKPTYBbuHDmUxbM7o3ilrtwjqH+s0P+hAdnPtwAE
 j6PBS1oeEZL7RssODJdmlKsgGFQJ+HlOoAm02AzxA5xT2tNJ8WL5ajao1
 UwEu17dZUUbib+nYuTUNCfB9cSlTQasy6NGJXEmftKeUDhqwrTUNW9KHd
 zS+cf/4iUzzXzLvEfFlWuTsj2NnHeWuuKAQRKA+TWfHuRC12nk41wVUAz
 8n3S9ZSbY1CW+I4mlb2+tWQS9iD52Fl1eC8kCpXyxAlE9LfNpyhn8JHqZ Q==;
X-CSE-ConnectionGUID: 1xRNPJUcQ8uhGQf3X0BaMg==
X-CSE-MsgGUID: /5wCS0R0TJGAnXr/AedUBw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6767425"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6767425"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:35:22 -0800
X-CSE-ConnectionGUID: 1d9DBatxT+Stjoksci+H8g==
X-CSE-MsgGUID: PNc4CHbYSoWNDQmQQFVcOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17996992"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:35:22 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:35:21 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 03:35:21 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.8) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:35:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LQJbUU4tUYfZ1JZa0fP0cUb0/mAe2Ih1EKNuPwOephDX1m3rFyNEeCJw7zZZo+Mas1j7I9aXLH1ecBwyiNsf/NgdcAHXksAdjoGep+SqB8DOETjC9sPIoj7tqUKLNapyV6KOcuhUobz0PJG0pGROnoMMvYhxgeqkHmgIN1/X0bN8OlYJ6HynW0E6+KOFzaLjowqgWfdDIkwX/hv/3GOBCrh286aVKfsvzE+iIS/Z73LWYpe1fssEM853rdxO6sAK3B+AFU9PWukpgsGlXZACJUwwnDRoSrUxtLckp3+NPum3FyW6CNWGg/wK5GuIWbSRrfJebfAMtogis+BE5LAAmg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2sq+tQpXXz7wDFsTDMDDMHwbJ43sWGlG0eypCIGuHrY=;
 b=Y4Wy4zDFPAOwQoDrno7sxZCb1E7/KpyCGTOom+XYcEARUFfjVWtzoyi3RLMJB1B1KLlNYNmiuFNRJ8Xa3pY7Jh9g8B1Q+800kd/JQbPG8h/ik1lVTLWvxHVvOlaaeYRbtOkc0FrnzIZjb2LH6OwfeqKFbusB6OOuUI70wKYgebOE5qn5lwQ+/ra6DGeev2tTvIC4Clzfxbl7aY5Iq4p8VYzRGSNlcK5pcIJJhHKXQDAStrw5ZYVrEWS75iqBfAAWlauH/lrorl/xohiXdE3I5eTdPU6q5v7DIzzrZdcdqPcGncAoCmHHw52/kN0w//5UuT6k9ApcGb8hnlVombBf/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB400772.namprd11.prod.outlook.com (2603:10b6:8:528::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 11:35:17 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 11:35:17 +0000
Date: Fri, 18 Dec 2026 12:35:13 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v2 2/9] drm/xe/vf: Make VF/PF ABI version check public
Message-ID: <20261218113513.o47g23hvmr65axgj@intel.com>
References: <20261217164428.4126895-1-lukasz.laguna@intel.com>
 <20261217164428.4126895-3-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217164428.4126895-3-lukasz.laguna@intel.com>
X-ClientProxiedBy: DUZP191CA0024.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f9::21) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB400772:EE_
X-MS-Office365-Filtering-Correlation-Id: 9779b6c9-d143-49ea-12ba-08df5cfafd6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|56012099006|11063799006|4143699003|22082099003|18002099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: B33zDZl8gBq20pyGphwqo6sYYrb5ZhD83S/hOsCNeIiBnhvfV/biG6ozEWigxeN88QQSKvWBYSOIbblGdbbWMQb9DDc8qVxJ2g8DwLYr50Quuye/HnUyq6TirHCe7o+TXRpM2olyoC9GL2YcpKc32NCshFA9myrvb/3mGZ1eeroJ8eQ7TBJE2BgaXEq8vu8Tqw+EXv0IQdrrvphyjv4JWewDD/zeye1GN+lEPgjxBqEB3wOrWRW7lNj2dyP74WSvh+g+74ooMpVnE+t54jEl88gV90oQLq6W5P3xzrwUUiJ4r4lAI/2YmcUOwN6cn+WLalR5abl7+1VqA9dawQaHypjHM62USoxB/1UfBjPZYQpnxss7YJ8uK9XGghTozL7lrMCcyJuobxjQqi4AgPjwRfL4oYwJ6l97tK04DfwZIV44QAJJY0HGot1c92D69lHDDbBYixZnfYS4lgM3Gk608i1n89owJznWzuJOnL4jq9PBbPppOvPFHX9Kdt6nLWvO4nbl65zZuU4bWv06CTOsKLoX1FpJq9PUACdnyV8nR4EjRYndUYIEQM5lCF7VLaWmbQPZgzkjyaU4PKHrgfJ/0b1oDllqqjAQXCjr2aScfrQMRvCiJhu4blDj6MWlUArKKPZzAJ6J5NBy5eCG68wZhJW7v+eBEkLDRBfjpY4zaxE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(22082099003)(18002099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?clpYRVNYUWkwMzRCZ1N5YkpGdjZodEx2aXJnYUk5WkJwN01XMkhDRmFwUS80?=
 =?utf-8?B?R3ZuZ3JsakxnZnVwYTh0SnBqVTVKQ05wdmt1QWR4eTNPbzNNck0wZCtRUGlL?=
 =?utf-8?B?SHZQTm9ETStMODVxT2M4ejQ4K3k1ZVExbUREWVVZN05WM0pLVzJSRmVmbnFt?=
 =?utf-8?B?YUR4UDU4VWNyQnltUUlOUEpTOUdEeVFDeTJRWVVTUkxZQjZzQUFpWHI1UHlu?=
 =?utf-8?B?bWVQdVZRZzd2Rk5sd05kbTNhb21tUVhPQllrNDh5YlpkYVJiZHY3WEUzbEZR?=
 =?utf-8?B?aXJPUlIxTGZoY3hwam9IMTdjK1V2ODJuZCtSVTIzSkE2NVVkZDFnS0ltU3Fu?=
 =?utf-8?B?eitYZTVLWngxaVZOL3ZBcFoyYU1leGtmTUdkYkpWNHVIU2xMMDJLTnpGcSsz?=
 =?utf-8?B?SHJMeU9DTHlLbi9pd3g0SVRJd0N6RTczVXBKQnQxTm54R0ZHYi9qdHROcUlL?=
 =?utf-8?B?ODZXTmNpeXVSNDFZa0diRVh2aVVUd2ZZdytiUVVMVS9pNFF0SWFUcU5zelZ0?=
 =?utf-8?B?MDJveDRUWVBtbzZEc3h0Q09UUGVDS0daYjNnVks5YmVyUUllQTRzM2FSRWFC?=
 =?utf-8?B?Y1J1V2l1NFNaalhWWGxGRVk5K3JhbVJSTnVjTGxoc2hNUlZwd2VKUmVyVk9i?=
 =?utf-8?B?UUpyYmZNSmdvTEliRDI4Wi84RXBWbjRKc1FGaG9XZXgwdGtEelUxeExiS1RM?=
 =?utf-8?B?ZFd3VklpUGhveXNZZWN6c3lEUDdLSGRtNndBWHRJSFhxeVdDd3loWE1hSWMx?=
 =?utf-8?B?dXN6OEVHMExKSmxtWnA0N1FWeXpKRDRnVFgvWld1M0gyVmFmWXZUOEU1bTB2?=
 =?utf-8?B?VUVZT2haZFBmYm90dU1YbDM1SnFMWHhTbDk3QStlQWJCQUVXc214MkN4TzMv?=
 =?utf-8?B?V1B1aFVKdHVlMWJzWVFHWmdpdlJyTFAzbFd3VmVyYkxBendRRzl0TmZpSHF5?=
 =?utf-8?B?NGh2S0E0UE5UZk1Xc0tyVW5ySGs0STlFak1KUGk2Mmc2ajVzQjBXSnVTWWJS?=
 =?utf-8?B?VDZoZTJydkJJZ25hRGtQYk5IcW9hZ0huQmc2bWZsNEhvblAvemFLOWoxcjl3?=
 =?utf-8?B?ZzV1WkZiV1o0K3gvcEVhOHliNG81eVpjblR5YitZQjVnWC82Skx2YkE3VWpV?=
 =?utf-8?B?U1VLQUxscFRXeEpYSWdSbmhDckxWbjNCbVl2V3B6M1VtN2QxT1B6QU1qWGxQ?=
 =?utf-8?B?KzVTL1NCOE1DcldaVDZBWThhMEpuVURhK09XVnQ4OThNLzlOeDI1VW5HSkJz?=
 =?utf-8?B?WUIxTUtibkxyRnhkRTB0UVpaQ2RUNDlaUm9zdWg1VkN0VXBLOXRLTGoyNktl?=
 =?utf-8?B?L1ZmQVcvNjAwbzJCNmR5aHNoOXg2cEQwS2J6Q1FjQVhTRWtGbFZvaHVkTUNT?=
 =?utf-8?B?NEU3L21MMnNuajhtWXZCa0pKL0xIZ0R6V3VyS2d1UlQ0QWI1V3R0cXIzL1pC?=
 =?utf-8?B?ZWVuVmZQTXZJOUVtQ2JHUUFFUUkwZm5tTDVRdjM2U3ZjZ2FmVjROOThiZlZO?=
 =?utf-8?B?SVc3UFZMKzRNUEs0dUdWUmZvNmxrL3ZHdlpOcy9YdGVTZnZNOGREU1pyKzZ0?=
 =?utf-8?B?UGFnclFGQ0E5V1hHdHpWeEVxVkJsN3pIbWxubU0vOVhCb2N2M0N2M040Kzhi?=
 =?utf-8?B?R2dXVDh0SUxzRk1sYlhWQk1IRExXSWE2QVdSNGhDVXVuTDh0bU5HUGRZYWJ3?=
 =?utf-8?B?bGdRVGlncTlzbjZJREs0MTlLditPbitTeGU3WWl1KzU1YzJFVlVjOUhERktp?=
 =?utf-8?B?RUFCWUdxQ0hwUmtDL2lOdjUwOGdiQTBYKzBLRUN0NEYzZWRvMm85YUJmQ2Vr?=
 =?utf-8?B?d0h2R0ViUG5EYmNVc3BWYWRyQXQ5dHV2QWs2dEZTcGMzQ2tDQlk2OU9lUkR6?=
 =?utf-8?B?YzNsTlRSQzRDc2piekg1UTZCWnpSWk4wcDE3SE1YUnFsQXNJWHpRRUJCS2ZU?=
 =?utf-8?B?aHI0SjVFZXBxd1RCVFNqMmVUemlDeXp6cVkzdUhCR3FJZUZoMnhwKzA3Wkkx?=
 =?utf-8?B?SmlEUEljWG9rb2RhZjQrN0JmMjNvNlcvc2ozclhtTEpGL3VQTlA0ck5WYTZ6?=
 =?utf-8?B?anNPNUQxYmxRK0QzYnRjQ0xjMVM5dVhoejBZWEorZmpSa2tzb1ZYTFJ3Z0kr?=
 =?utf-8?B?c2JSaXdNZUFpU3o1MHpZUS9VVGRjWU5nM1ZUKzQ3Q2Y3bVBYTXBuVlF4RGc5?=
 =?utf-8?B?NnBkTmxWeC81cTQ3d1RnS2tuNGFwWEZCVDJpdHV4Uzh1amJKNjNVVVVHMmh4?=
 =?utf-8?B?cEZyZk9JVkUrN0ZiVU9VTEs2QXdjakhCajVzTmdhV3Bld1lUeCs1ODBqdzho?=
 =?utf-8?B?Vy9kQzdXZEFubGpVN001UGlSYjBrK2trajZyZU91eFo4K2M5Vk84VHJ4K3Fz?=
 =?utf-8?Q?ZLiawDlEhPqfVoZw=3D?=
X-Exchange-RoutingPolicyChecked: lpQgK+5AQyQtyFbZ0rhkBfIy9NJiJBATLqV7xdZlDBJsAr+zC0VxGiaRsVQVwd0mXk6AwiHRA2PXRDOIieqD6iXIQK4DlZCwn0TBbYcFx9hmovJgOyQmWYlWJ2yFb14IYNDarGUUwd9VbIinzW0gjwRiZGrKoHuG3bw/CjydsyrIadhZQj4FxlhjHwptmfOyCPZIFfh7WtfhxehlK4HC7jFDxTWmRTVWh2cdXfj902Gg7c6e1IIq+famsxbceEA54aR+XieT6NO/1nhI2ghJdH/k5oFcqULdkfnI7ouYvNrZwCH+hcqDrLQdWsswnl6PimZlJZb1HvN2Ieramay2+Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9779b6c9-d143-49ea-12ba-08df5cfafd6a
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:35:17.3954 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: v5LlkOCsxU8msHWdVRNMVqqI0ZIew0FYADFQSJ1y/32KXb65KtvKbhFECULJU5Ct1rBdBxBvgKjWxqYDXJKGMoqLx+azC+m/uKg8gkB73e0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB400772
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on czw [2026-gru-17 17:44:05 +0100]:
> The VF/PF ABI version check will also be needed outside of
> xe_gt_sriov_vf.c. Since the negotiated VF/PF ABI version is stored at
> the device level, convert the check to take xe_device, rename it to
> xe_sriov_vf_is_negotiated(), move it to xe_sriov_vf.c and make it
> public.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Convert function to device-level (Sashiko)
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 12 +-----------
>  drivers/gpu/drm/xe/xe_sriov_vf.c    | 18 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_sriov_vf.h    |  1 +
>  3 files changed, 20 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> index f28af714e784..8b0b4829f2c7 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -1013,16 +1013,6 @@ void xe_gt_sriov_vf_migrated_event_handler(struct xe_gt *gt)
>  	vf_start_migration_recovery(gt);
>  }
>  
> -static bool vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
> -{
> -	struct xe_device *xe = gt_to_xe(gt);
> -
> -	xe_gt_assert(gt, IS_SRIOV_VF(xe));
> -
> -	return major == xe->sriov.vf.pf_version.major &&
> -	       minor <= xe->sriov.vf.pf_version.minor;
> -}
> -
>  static int vf_prepare_runtime_info(struct xe_gt *gt, unsigned int num_regs)
>  {
>  	struct vf_runtime_reg *regs = gt->sriov.vf.runtime.regs;
> @@ -1067,7 +1057,7 @@ static int vf_query_runtime_info(struct xe_gt *gt)
>  	xe_gt_assert(gt, limit);
>  
>  	/* this is part of the 1.0 PF/VF ABI */
> -	if (!vf_is_negotiated(gt, 1, 0))
> +	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 0))
>  		return -ENOPKG;
>  
>  	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> diff --git a/drivers/gpu/drm/xe/xe_sriov_vf.c b/drivers/gpu/drm/xe/xe_sriov_vf.c
> index 29894bd081c0..732378c35fb9 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_vf.c
> @@ -175,6 +175,24 @@
>   *      |                                               |
>   */
>  
> +/**
> + * xe_sriov_vf_is_negotiated() - Check if the VF/PF ABI version is supported.
> + * @xe: the &xe_device
> + * @major: the major version of the VF/PF ABI
> + * @minor: the minor version of the VF/PF ABI
> + *
> + * This function is for VF use only.
> + *
> + * Return: true if the negotiated VF/PF ABI version supports @major.@minor.
> + */
> +bool xe_sriov_vf_is_negotiated(struct xe_device *xe, u16 major, u16 minor)
> +{
> +	xe_assert(xe, IS_SRIOV_VF(xe));
> +
> +	return major == xe->sriov.vf.pf_version.major &&
> +	       minor <= xe->sriov.vf.pf_version.minor;
> +}
> +
>  /**
>   * xe_sriov_vf_migration_supported - Report whether SR-IOV VF migration is
>   * supported or not.
> diff --git a/drivers/gpu/drm/xe/xe_sriov_vf.h b/drivers/gpu/drm/xe/xe_sriov_vf.h
> index e967d4166a43..94bd0e80c654 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_vf.h
> @@ -13,6 +13,7 @@ struct xe_device;
>  
>  void xe_sriov_vf_init_early(struct xe_device *xe);
>  int xe_sriov_vf_init_late(struct xe_device *xe);
> +bool xe_sriov_vf_is_negotiated(struct xe_device *xe, u16 major, u16 minor);
>  bool xe_sriov_vf_migration_supported(struct xe_device *xe);
>  void xe_sriov_vf_migration_disable(struct xe_device *xe, const char *fmt, ...);
>  void xe_sriov_vf_debugfs_register(struct xe_device *xe, struct dentry *root);

LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>


> -- 
> 2.43.0
> 

-- 
