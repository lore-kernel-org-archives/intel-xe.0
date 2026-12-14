Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FD41606A695
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:21:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fciMQE4o
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E67F810F517;
	Mon, 14 Dec 2026 11:21:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3BB0510F52B
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:21:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797247297; x=1828783297;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=PD3QMHRKdjh/q79VM/HddCmWG45B1/8aVFbTx2cf6MQ=;
 b=fciMQE4ohY4wQZnm/3Vhqkf6gJUiRtlHzWkm6v5qQH6boG9htxtnA4TK
 Fv9KtiEZUdXY2eN/0xHTTs69WZHoZuUAYdTDBwQIUwmXT3Y7WMfc9czt8
 xM7uAaV2wq/iw7NZiizJyB5FMcVENlWEgdoVrJcyCu9OqHKK23ppm9UQq
 0dhGTrplUCJJJwUiyYwa4LZ5ASY20bWRRXcxfocIO0TXVTT0bG4oJDBhT
 o3bBTf66THF403udW/f9/7NbEc8l+U2BS2/uJSagqD7u7mf4kyiwEWyK7
 SSUr+icXit8xokSONEdyUtJBCHK3oRSCbLlRFkdVFaRvrmxZUCquGhg/o g==;
X-CSE-ConnectionGUID: ZDuMDAlTThGNgZxZ2kYcKg==
X-CSE-MsgGUID: s9Fm0CbSSYaJ9U9bfoLyIw==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6156009"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6156009"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:21:36 -0800
X-CSE-ConnectionGUID: EKcL6dnKTGelpRzrla/urg==
X-CSE-MsgGUID: exk/MSxDSWC5Hz97Wm7zCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16701708"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:21:35 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:21:35 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 03:21:35 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.64) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:21:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MXM07ZxtuQgPqyonDww8VH6YwrW0t3cMG6pFUs7CfiaR9Y21ueumOQ1n2zKzDVcxKYgBm+PcHRQJr/XpBahqaRqRN/t6a4oWYHhwWfF5v1UiVOcS6/buq4lJpN0c6bYn9iOOF+T9VLAWCGWkVy071iZ82xoGfCrJaWqEKpJMMfF320S31RLrt8Fue/tVcB1gftRtk2Xuc3wF2Z6/knhPzJabA5PMUha6bO/hhBgMd/ruh0Yfua7zHTeBVxWA6tgx0HhAosylFP2zJZRRt6Yo1hYVfNt+ZJpSTfQGoH08piL+tYtFucPRoTRZK0J5iQPDDJ3VtZCCSOIMW4kqxWrOiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PD3QMHRKdjh/q79VM/HddCmWG45B1/8aVFbTx2cf6MQ=;
 b=H+aa8MBOAGXv5MP7X+0AMDqbb9PoNz2NDOyLqfzKknFLH7MMyK4AGpwZaXjGjWw+Fo1QrGoOCDC5OYZgErBpDz1RG3TrVnIlw8yyPMFiCn4CAR7ZIBEIlriG95vf9mcfBB3+hdm7EYfb/sOFSgHNbt31pl3jc0H7AoBMj1V54TqYnGCrdrbodUoycxR5o4IPf49tZL1AuTnub0K13rXoFPda+kD5eegUiIn69eKZx+Q5chYvKYvTMgsJNmAPKQL5RgSoVlEdzB9ZWbY8FiitUiomV4pUfTXoaJadd9MWYYpS1A8IvkkRR/kYxHd317YrLrQwYEloK9yqaQwABVcRKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS6PR11MB704522.namprd11.prod.outlook.com (2603:10b6:8:412::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 14 Dec
 2026 11:21:33 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 11:21:33 +0000
Date: Mon, 14 Dec 2026 12:21:29 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH 2/7] drm/xe/vf: Make VF/PF ABI version check public
Message-ID: <20261214112129.j7bdpkxsttxflnkj@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-3-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211101318.3556727-3-lukasz.laguna@intel.com>
X-ClientProxiedBy: WA2PEPF00000FBD.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::6d1) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS6PR11MB704522:EE_
X-MS-Office365-Filtering-Correlation-Id: 22409d0c-383d-47c6-34ff-08df59d46878
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|10067099003|261102123227099003|261021121427099003|261021123027099003|261009223027099003|4143699003|11063799006|56012099006|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: t6wk9uYls19s+lMFaivCpPi5lY27VQi71rDLtLNhm9TrcIoCyxkzQPWBTw9HqEw/opi+i7uUMI3dnwCx7K+cfR+Ls9O9B+0hDvIh6ZVT50RVdbns70GmPIMpTj0v0349bG5ve3rMYuOFnGFYDs+8uMSGN7JFJpwxkMza+rcifpwsAF3bB03f2mGg69mq5JqXn22ousDDd+e9QeGaAMgkL21DKq3O668ABcEB0rBgMJrEOk2nUCqtkW7VWkNIfXDoafKRYeS6eigIDv1rMLToNc46HfRcAPC/piw0TfmR91iiT55ZjrhQgwFputbUroMTxt+fSQUUvliwTddn2IzZMG+59/ZUNWOco7sK6w4b83WUfAzI5UudZsbF52W7f/mfgZ9qnJVaE5KudaShmLID7uW/UU8Bd+WCAE3pZZNx21oBf6JrEgvJfdN0+YJ/e4Cx/Iryy9XTPq5iD0+VUcRiQ4zqAcI06C02VxNxmTLPKUPOLVEAQPPwRevDhdkr0eJrHAf2H5RG5Q0U7S13Lh6DzBDw0/FsX1a6Kyiayyu53OS0/G+UkUDTO0xQCKC3RNmMf0D/AKZqXbneB3e66o9oCoA/PcPwI+QCC5InbhIxELzi43NDBr0lbEO7sxU9IKEJhu5k81acWdwEXMkvlIwYDornCQTSIdk17OD92vnIVTc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(10067099003)(261102123227099003)(261021121427099003)(261021123027099003)(261009223027099003)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N0hiYmYwcWlWbTdXdWpwM0xBK2ZRZEQrTDRjRThLcHhSYzlaQTVTd0FScWMz?=
 =?utf-8?B?WU5QekZFc0pNYkFhT3hHYU53NnNWWFBOaVlwdS9ZQnRyZkZkQVZWYVN3Zkp1?=
 =?utf-8?B?L0h5RFladzhvQTQzeGpvTkFUcnBSZDhOM2V6dEtsUWpOaFJJK0hDSUlWRmU0?=
 =?utf-8?B?QktBTGptdFRGZWhoT2swSk1GQzlJSkk2aG1WWFN1Q0kwRTlFeHVrVXFPVnln?=
 =?utf-8?B?RlNhNXc5VDdSNWdTWlVQSHJXeGQxN0JZVy9JK2RVMy91NkVtMWVDak9jcEdk?=
 =?utf-8?B?Z1h1dUhxMVVyNmtnWW9hU1BYTi95c1dINU1RT0Q0alQrQjJnMnVBdjMwdUE3?=
 =?utf-8?B?YURmZXRsZGY2aytPL0xPSjFGMEZxaUFEUE9ydjNYdk9sSEJ2NzNjVXlPdC9p?=
 =?utf-8?B?c04yaDh2V2Q0bWNVOHZuVEVwWEVDUkRYSkJ4YlhnNU51bEhFTHlaN0Q2QndV?=
 =?utf-8?B?dkRZYXIvbWw1V0pDa1IyUnJJMXNLWUFVY2JENnZOS3lOakoxVXIyT2wvQVZO?=
 =?utf-8?B?eW9zRTBwNFhoNC9SZDJ3RDZHRElxSU84UHRaUXNodWdwUjdBUk03T3ZQc0Vl?=
 =?utf-8?B?NUpud01lTmMyK0F4OVdybEtrUUpyVXlnYXFNaWdXWkFMaUpybTM4eEZPM0po?=
 =?utf-8?B?T2NVbElWQ01mU1VzNGRJU0Q5OFRUQksvVTdFV2hHMkhyWkVuZ0RSZHgvT2Rk?=
 =?utf-8?B?VU9WSVYvNVpBKzFTMkdnbmk0aXhvc2VvMnFyYVAvZjFqRFFBRjNUZE9TdHVh?=
 =?utf-8?B?Wi9UTnZ2dFZvVHdzM1gvL21qbGVheFBZajNwTHN5eWFNcXZOS1hRQUdNbDQx?=
 =?utf-8?B?SStja2JIL1A4bld3UEdZa2xQWmlPMnhTZThGWG4yK1pOZTcrT2pjUGRGL0RB?=
 =?utf-8?B?TFU5L2dmWW1SYkcxLzJmSkhJSkxNWWJqa3RuN3Bkbk9wUEZZWXFCcStybDli?=
 =?utf-8?B?ZkRjQ3FHanFZay9BenBjU05URXIvb2Q2YndUaGcvSmN3R0J3b0x0WDVZcEJZ?=
 =?utf-8?B?UFN1WlpPYURiUFNaK09PMGUvVkxWcVBOWWowL3ZubGs0VURPei9IZnd2bGZX?=
 =?utf-8?B?MFFtakFqanRsS3NFQXl2ais4dHZCdXlWYkQ3SmVJV0ZTWEUvN01QRGhvUWJH?=
 =?utf-8?B?czVZWnVWNG5WZVoraUFkYU85NXZZQm1CbTdHd2RNNXJnNVhhQWZNOVU4SkFI?=
 =?utf-8?B?WkZFN1JidGZPV3RpN3NTWE94a2JtWjVwS1NSc0pqTWRONWRsaExtQW9ua0Rm?=
 =?utf-8?B?Wnl1bmhpd29CS1pGY1I1aE5Ta25FaHErc2hORHI1cFRNWWNZNkxpc1VuUTVG?=
 =?utf-8?B?aGdmTm0vQXRZRndaM3BtOTBQK1pFSXVuVElFbG15WmZxZUtyTWdKL0dZWURt?=
 =?utf-8?B?RllpZzhzbVJyaTVpa0FNWCtXbVNSS0NqMUVGVktOWVZKR0FtOSswS2RzNVg1?=
 =?utf-8?B?R2JoZDM5WG92bzlIZ1pnQW9wRDF0N2tXWXFJTDhwYzE1S1lMWDdZTVRUOEhq?=
 =?utf-8?B?Y1NyUXpGZWR5dDVnWW5JKzNwdVpyUHhDb2g5eklGelp1NnNLdi9uWkRjdVAv?=
 =?utf-8?B?MEh5eGUrcEJ5eDBkalpTalVpKzJKbWdtbUw1NENQRTE1U1kwZFduZElzNHJi?=
 =?utf-8?B?eTZwTERDdTdOYVhQaE53amNWNHFMM1M0elZnRjJkZG5WSUgreSs5aE43OWY3?=
 =?utf-8?B?dHRaQXhwWlU2MlRBYUs3bnAxZEd6aENpUDRaK0kveVVFWFY4c0M3MUloa2dP?=
 =?utf-8?B?WWQramRlbUsySG9HQlpKcit5NDRjTG1qVVBWdk5Ea2pmWU52dElCM0l0amxF?=
 =?utf-8?B?ZmFZVmtqWUlPL29Sdy9DdDZ6TVRnMGpUeWhnWkNwWnMzb3VtaWRLd0w3OEJs?=
 =?utf-8?B?eVVhVmd2aklhd25oRFNWRWEzeWlaVllRT25SNzdNK3kyRXJpU2IzRndHZVVx?=
 =?utf-8?B?K1hRUlh3TVhHU3RtQzV5akxvMmZmM2YxcXBqVjN6VWZHT2xSQ0NpalNvTVJC?=
 =?utf-8?B?NjlpZ3YrNGxpTURTRmNtRUVmOUlIc0ZVVFdUbW5QRmtZZXRoVzMwaTAxTDRR?=
 =?utf-8?B?SFVybnp6RllsYTF1bGtobEVRQUJPT0cvLy9vbzJ0VzQrcERXT2pPU013TUNn?=
 =?utf-8?B?UDhUUVh1MUkyTDROL1RUcWMxdXl3OEduNTNlRVp1anFuYXFzOE9Fc1BuQ0s0?=
 =?utf-8?B?TzY2ejdUd1piQVpIL3NKN3RXQlhrb1krcDZzZjd5K1lrMEVCL0lyY0ZWbFdr?=
 =?utf-8?B?K1RNWDJkaWJxYmxGRDVPbEMwWndZamU2eGlObDh2RFU2NXJCdHlBQjJ2M0dY?=
 =?utf-8?B?YXEvNHNBaEY3VGNWVWlWN1gxY3piR2pMdzNLZWs5ZmhzSFFXeFVpV01lMFgv?=
 =?utf-8?Q?gbBBZLZgUBegDDZU=3D?=
X-Exchange-RoutingPolicyChecked: HWqJvJcoQ4SQ6j1g/6Gydg+RL7sUOlEtsU1bQPRljCCslJ4vtVrYfMbIYE+bT2mzB+/Fb4kdJzbYpLulQyqTr5EjtpTCIIcdIZugZLGGoc4KPnHQwZfrYJ0q2zeLtYZ62V4gU+sBGAWa5DN8BveSkBhNimUcN3yYBXUaCOxT3i11T16iYgUENupRtGjKU8Dd5IypjCGzRhSU5LLO+UmBPYkXQ8riRcNtloQEUgG4Fn9RXPw4H0V0++0YAecz62fjbAbgbrqFN81vhqgH1hCwgbCXdCf14o+e/SfiqD8Tw2EUV4G3mkQHZm5CKlsZaa/diUQkA02ombaYzUiLFWqQiQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 22409d0c-383d-47c6-34ff-08df59d46878
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:21:33.3586 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TOFyCB/u6TlP7upK/i4SvVZ9XdN1uEXIpzTN+l7hw+BzxpF5JWZV6TkAzt9cj1qn6IVzVKEl3NmaUw+6kK10drSBjiiQdbXlDY8GR3LsLas=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB704522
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pią [2026-gru-11 11:12:33 +0100]:
> The VF/PF ABI version check will also be needed outside of
> xe_gt_sriov_vf.c. Rename it to xe_gt_sriov_vf_is_negotiated()
> and make it public.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 14 ++++++++++++--
>  drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  1 +
>  2 files changed, 13 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> index f28af714e784..8e929e459d88 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -1013,7 +1013,17 @@ void xe_gt_sriov_vf_migrated_event_handler(struct xe_gt *gt)
>  	vf_start_migration_recovery(gt);
>  }
>  
> -static bool vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
> +/**
> + * xe_gt_sriov_vf_is_negotiated() - Check if the VF/PF ABI version is supported.
> + * @gt: the &xe_gt
> + * @major: the major version of the VF/PF ABI
> + * @minor: the minor version of the VF/PF ABI
> + *
> + * This function is for VF use only.
> + *
> + * Return: true if the negotiated VF/PF ABI version supports @major.@minor.
> + */
> +bool xe_gt_sriov_vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor)
>  {
>  	struct xe_device *xe = gt_to_xe(gt);
>  
> @@ -1067,7 +1077,7 @@ static int vf_query_runtime_info(struct xe_gt *gt)
>  	xe_gt_assert(gt, limit);
>  
>  	/* this is part of the 1.0 PF/VF ABI */
> -	if (!vf_is_negotiated(gt, 1, 0))
> +	if (!xe_gt_sriov_vf_is_negotiated(gt, 1, 0))
>  		return -ENOPKG;
>  
>  	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> index 89226420884a..5ce119553eee 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> @@ -21,6 +21,7 @@ void xe_gt_sriov_vf_guc_versions(struct xe_gt *gt,
>  int xe_gt_sriov_vf_query_config(struct xe_gt *gt);
>  void xe_gt_sriov_vf_check_multi_queue(struct xe_gt *gt);
>  int xe_gt_sriov_vf_connect(struct xe_gt *gt);
> +bool xe_gt_sriov_vf_is_negotiated(struct xe_gt *gt, u16 major, u16 minor);
>  int xe_gt_sriov_vf_query_runtime(struct xe_gt *gt);
>  void xe_gt_sriov_vf_migrated_event_handler(struct xe_gt *gt);

LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

>  
> -- 
> 2.43.0
> 

-- 
