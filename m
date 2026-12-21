Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA757606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 14:56:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kWBIv54i
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 70A3010F6F4;
	Mon, 21 Dec 2026 14:56:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 969B710F6F4
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 14:56:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797864991; x=1829400991;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=yI8l6ji3aB1mNnYhjfA55FPbJn6FoQ3DM+GKqsfyXh4=;
 b=kWBIv54ijfG1xUvULcbgMNAmy7T1gWfB1otcKoNaWwUSN5r0KE0Z0/3k
 QwfsGHO4chG94t1NjxvNIRVQ9KWOiXdsrQ+MFnMcgQKkCqltkM/Zdbrji
 raMBFbvfKbfoIH5cIadn1KzbotIPkYoZvrA5FPzJYLL3tV8n7hy/Yx/aU
 HqerMrdjFJXmmUoE42aX0S09svPTz3uiDw51x2PHxdV1x8H4ySdOVU0ww
 o6VF4LNvgjfJcjlMNZcls2XzMAfH1akh5dzWk5RPdkjMjYHlMF1dKLpYt
 7xPohMNkk5TqpCWGh1yHjfhexMjV9w+6bbdbWgj9EzOKgNa4oRs+91ay3 Q==;
X-CSE-ConnectionGUID: 8p5sZQYJQUObPvAM0uJO8g==
X-CSE-MsgGUID: wR5bOce4T7OQkiqCuH/Fgw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6856501"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6856501"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:56:30 -0800
X-CSE-ConnectionGUID: vakWBM3mROK6UtYgKxMQFg==
X-CSE-MsgGUID: ZiIJ5V9MQZGe72hrkEqAPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="20409606"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 06:56:27 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:56:27 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 06:56:27 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.15) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 06:56:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=g3qoVzKDMUgv75H7Vnw/7VyxfNIEf8e/WqVsA1ckzsBgcTbKr6b7h21m+lLKqKwjtfnYO8UyxH44+WC2U1JZMOv4hBugVsRWfxPRhc/EI8k6ElMjOhTacr1pYaZd8uk0WWg30vXXa+Sh/09aVQozPSLlWQV/J2bJFZz+Nw5bYCFJA++iv+29CQXySPs3Zjo6anScyUmpc1oIKpmswg9OPfMV8XEqB4IJJdjLy9g0oTdALwvpWGKyGq8zaHOzR77ylnKgQ/a6jGwE48To7YnYmCp575S73FW0Voqgcmv9PbxVPbwbdLINhUbHXzVZFGFBooYZDR1Td45EDu3jrWQrHg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=yI8l6ji3aB1mNnYhjfA55FPbJn6FoQ3DM+GKqsfyXh4=;
 b=mmuLPfOokQSq0cJqOezbNOO+ZBUg53VgD4KTPQR1IXCfe0mJx13SxxRc5Xn/M3eaF5dNfDAVGRpbZBxzkbP+LBzA/GtnXsqaZkJ700shXsu/EAq0wuemntrrYhWpW+DBqJEfGwsFBBGA7OzS44CjCH4is8j8MK4NIDlM2xfyH2h+lZT+oT2Ue6lKiBFltF0pQDYjYboMLD874CGFg5dFtrbwwG8g5LowbhzEwtW5MgoZHexC9VuN+/89rOaUNp9ER7XFAlFMeM+wTwvCF6Sm9Z9xHXsxYvo5L4aGwTEHhnqHANK5vaG65VH7JM32lcci7eTSJVSyvtRwmJnYdCQIUQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DM3PPFF2E67D388.namprd11.prod.outlook.com (2603:10b6:f:fc00::f60)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Mon, 21 Dec
 2026 14:56:24 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Mon, 21 Dec 2026
 14:56:24 +0000
Date: Mon, 21 Dec 2026 15:56:18 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v3 11/13] drm/xe/guc: Don't reply to failed relay events
Message-ID: <20261221145618.howf6qqrrxx4ulif@intel.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-12-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261219153903.359273-12-lukasz.laguna@intel.com>
X-ClientProxiedBy: TL0P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DM3PPFF2E67D388:EE_
X-MS-Office365-Filtering-Correlation-Id: f24e0ef1-b9ac-4369-7573-08df5f729534
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|56012099006|4143699003|11063799006|6133799003|261009223027099003|22082099003|18002099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: 4tjhfl83lYpj3O0TwvNW5y400XMpbgS5yyPhrVbLlQdq9rjDfoV0701JIQeDL8VidDzVXOOKkJ/0DZUjLEmBIlCpS7YXtcGiSR5iqWt7ElXTQ3jATLd2DBTvXZfXf6S/54jKwMRKKFjfzmZipYJW4CPWUwFmudsUa8y3NTbzOC/S0KsFvbom6iELlYSvD8eT5bhgYznowuIpQlNqWiGDPdn7x2yPueVSvlVp6kIIH1m0PlQT9VXNQhA6anEBOXzmcHoeGIKycybRrCRUEVKH05/xxlSHAk8vJVJnWupCJ5qVR5GK+ikvDykwpwbY8amUxwdfJVfNH/KeZPzGkCVY04BMJSxAHMJBIhw0VRZzC/It8UcLgZ5ydOvKDYr+5vF9wAT8/cBYpP71jlUf9jBD0q6LW3PTGmWLT5f1lFBUl/C/L14qYhEdZrd0LjjZ+MXdIabFY3CATE8HIws/6OYcI/rTPV1U2jjScRJ9Ccu/128qW70UTwF+tHr7gQsdYPT2HgBuAxrCmbFHY3NHuF/PITaOqn3UBldtDUt8TUZJXaUgavrRWM7ts6N9lyBXhWaiY4LKNcLMv1cRweEH6toTtC9+8npNT1qsKMasJX9LuTDokS0FPbbFwUtwuu4rpU1CTyL1P6ZCdwu4mjkDmp5qzKvFsXSulo4unF+ye6fdU84=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(56012099006)(4143699003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REFoRjhOY0J3azNhM04xSVVzSHRwMWFTRnBqb09mSldKVWVYdFEzdFhDcjRo?=
 =?utf-8?B?Yk1JSm1RUTd5K2gxbjYyazVUa3Qzc3ByUEc1TE4zYW1YMndITDJTQ3pETWQr?=
 =?utf-8?B?YU44c1Nja291REM4OVQ4SmdnVXRVL0hCTzZRS0RGMWJLK3B4bnRrV3BWRlhj?=
 =?utf-8?B?dEdrT2NJNGJ4TmlpcmFkbTd0bnAzR1JSWVJIaXdFTHBadlhJSkJ2MEZlTEli?=
 =?utf-8?B?UnVsR1pWNml6ZStsU0p3YU1BajJlQmtycVI4YmRTZ05ab25DQ1dSdncxVmNa?=
 =?utf-8?B?YXNRWlNPY3pYSENkUDhiM0J2bzA0bm56eUZFdXVCNGZ3RE9QRkdKVkk3cDJZ?=
 =?utf-8?B?Nk9EbExiMzErVlVSUkxNMVBvU0lUbW4rNFgyU1BKQklDbk5uQ3dROE9tNjFW?=
 =?utf-8?B?UWNteStXTDR4cmVsbjhCN05IdjdRMTVKYi9VRG1uZStPNGQvcmZkVkdVLzBF?=
 =?utf-8?B?MjdxbkFUaHRnZmNZMC9RbGExbStxZ1lQME5ad0VQbkxLK09FTWRBWFNuYjNT?=
 =?utf-8?B?clJadnhDQnp4c0ZHK1E0V0NaSExobzJpOGRiWmpYZnNSZnI1OW5HZVY1QWNX?=
 =?utf-8?B?Z1ZPYk56UlNXbEFFb0dId0pmR2RWTm9ycm5oalB5b25ZQmVZdHV5bFNkbytJ?=
 =?utf-8?B?NVdKTWIyMngrNlNCakIySHRrOWdXcFRPa3F6Wittb280MnRRbUdQRU1KeEg3?=
 =?utf-8?B?akdkUUNpYXFDclJzVmZ2cHhQR3g5N1FualFuRDZIR3lJZldNRlB2dFlOWUR0?=
 =?utf-8?B?cjZzaEs5dDFBVm9PRFpYSjhRU1pYUUNaQ0dwWTI5RUZ2ZHMrTmN4bGdkcGRl?=
 =?utf-8?B?cVJoSE1VUXBIQlE5M3FZZ1h6eXFBelJEQmRscTJLZE1NSzVQeE5mOWtnZ3lO?=
 =?utf-8?B?QTZuWE05NHYxSENDeFByZFR2ckFaRWh6ejVyclBDcW5zQlMzWElNTnhGaDZK?=
 =?utf-8?B?cjVjZ2YzQ1ZycHRHcm1aTGczRGNvdHJrR1pZSzhxYnVhdjh3UTA2MkF5SjUx?=
 =?utf-8?B?dWpJdVpTd1FHL0VnV1UrVVNXMy82ak1ObXY3OUJ4RURQcVVxVFhLU1hvb0tz?=
 =?utf-8?B?aGtwdHN0OWJKRUY0SmtRWUlIbmNvdUlVTG5pUGMybUkrRmpDRFU1WlJlczhj?=
 =?utf-8?B?aU1ERGNCZTFrWllub0kzWU5TdTRWb1I4QlZzbEpGWjVIL2VxQ2VUR3l5Njk0?=
 =?utf-8?B?cW5jQlRsV3drZGdYRXRZN253SEJuM3FLUUU0czhuSzBFMWJpZm8xTldydC9Z?=
 =?utf-8?B?TythVTlNQzZQL2FLSEIvQjc4WFhsVWZVMEozUGhTcndEdktDeE50aUh0NEFs?=
 =?utf-8?B?aS9CQmlEeTdEanM3KzE2MUZtTHBFcDFJZ1RhRVNKODNZVFU3WFZ3MEhhRENO?=
 =?utf-8?B?L2hZblJOUG1kT3BZY085NThZUEhNODVGaDA0eTVCczhldThCaEZWME9CS0lG?=
 =?utf-8?B?WUx3QVNVM0puNmRmOTBMVnYrWVZtRGs5OWxxalN4Wlc1OTU3ZzVkbUlWQTNy?=
 =?utf-8?B?MGRtNUZkRXFKcUNDWmc0RjZ4SE5PM0NJdm45Nm9CdXZoUnZMcGVEQnVIbHow?=
 =?utf-8?B?OERpWjB2U2RyZSszdzFYbVIrc2dnSVZldDFyNTdodWtIdjN0QUpqeksrUmt6?=
 =?utf-8?B?R1FBZ1daWE4wcm90cFNKR1dIRHo5cGdDNXMza1BtZFlWbks1ZWU5UXVOaHNB?=
 =?utf-8?B?c05yZXM4WGtPWmdQTlUwcVdXYzI3RzczdUcyNFNXc2JRWFNoanMwb2xOOUdH?=
 =?utf-8?B?dTdiTERCcVd4Ym1tcnhlMW5RMlpOSVF2eitzVDM3TEhtdWdONjBNZlp6K3JH?=
 =?utf-8?B?RzRlZTlVNDc4WFdjVzZoOFRBVjZvNVZzWWxNMzYxRG9iek1XSlNMZUNJMFlS?=
 =?utf-8?B?c2hnbWJaemQ3c0hqNWxCMTdQaUJRazY0Z1NXcjhJY0NFcHp0dDdaVFQrdkcr?=
 =?utf-8?B?cTZSanZMZXl2dEwzVWY0NmxuditROEZpLy9LVlJIbUFWcDQxTlZoWGkyMnF0?=
 =?utf-8?B?ZDNLZ1B2TkMzbnJFUW4xWjhVVWluYXQ1aEJJSjVjR21MdWM0a2x0S1MwZGRH?=
 =?utf-8?B?T2Y0cG9zekZMNlJZaWw0SE00UHIxc3kzSXR4YmU1b3NxaHRCbWVETHEzcXpm?=
 =?utf-8?B?a0docEhxQzNBN2w4M2cyMHN2VkNTQVVsczF5WnpoZmxKY08wZytMNElwTXBH?=
 =?utf-8?B?UERadXZ1VkhyVlRoS1FmVFRLaFZZRjBqcC8rclpNNnBEMmxEQ2Jua3RuQWN0?=
 =?utf-8?B?RVMwc1JqRUtxUHZyVXlXZDVPak9CZGxnQktST25JSXZUaXNzcC9BdzQ3QWpw?=
 =?utf-8?B?ZnlGbGlncnBQUkZ6cW81ZU8zdDVNV3hnMnk5UTFvMUJTKy9RZlljMjVHU0Jx?=
 =?utf-8?Q?ndKIIeIsT1gXY5Pw=3D?=
X-Exchange-RoutingPolicyChecked: VgRFmJ8w0/14NN+WZcB+3wJmU3eo6Qht1gL8yMSEu1g1VYmgx/WrqcYiOZB1J3qbgTIwugwJN39dWEBwjMvhGR2KlT7CDOjri2lrKIbfjdyahIaaBm0PqXjk5aPXzMem689lYUIotERBIxP1cWZhPBUjnT9lQ1SORAaHOHuuc6nC3oYGmvSoMoNEkdggsfDIKoA0k6cVDDyUscLpgoS24vJLW9YMs53y2IFjUt7csBE5fa4Vq9Pwy7WCkkpEQLlOSMLEr8RD8p/Q0u+Xyg1KH12XnT8NTaCpAXwN45iuDZyqdxNAQjK3xiD+t2lNVk5zFM+lb9oWdcmzekKHwRuGfA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f24e0ef1-b9ac-4369-7573-08df5f729534
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 14:56:24.7216 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ya/nrxwRkDDKhcte30+cLFBW3GuMjUsbUrHA4rJz4OsO15QtEUC3eH9YzI5aLUw6qNUwxN0AdLNKt8ALHGLULix5TBNTzPdhcTP3WS+24eA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFF2E67D388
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on sob [2026-gru-19 16:38:58 +0100]:
> When handling of an incoming relay action fails, an error reply is
> sent back to the sender, regardless of the action type. However, the
> HXG Failure message is only defined as a reply to a request, and an
> event doesn't involve any confirmation. The sender doesn't keep track
> of sent events, so it fails to match the error reply to any pending
> transaction and reports a G2H processing failure.
> 
> Don't send the error reply if the failed action is an event.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_guc_relay.c | 5 +++++
>  1 file changed, 5 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index 3bc051d0d655..d09c110356c4 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -764,6 +764,11 @@ static void relay_process_incoming_action(struct xe_guc_relay *relay)
>  			     guc_hxg_type_to_string(type), txn->rid, txn->remote,
>  			     ERR_PTR(ret), 4 * txn->request_len, txn->request_buf + txn->offset);
>  
> +		if (type == GUC_HXG_TYPE_EVENT) {
> +			relay_release_transaction(relay, txn);
> +			return;
> +		}
> +
>  		txn->response_len = prepare_error_reply(txn->response_buf + txn->offset,
>  							txn->remote ?
>  							sanitize_relay_error(error) : error,


LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> -- 
> 2.43.0
> 

-- 
