Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A1AF8606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 16:14:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=I9eWlmjO
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 667F310EF55;
	Mon, 28 Dec 2026 16:14:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 217C210E730
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 16:14:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798474444; x=1830010444;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=kXy4U1E6vL2V3aJCpS++ATrZWKtf+0FRtyBB5ftKoRg=;
 b=I9eWlmjOcZbfsK/q9QgoFgQyW7LBN/AUhCXoEPJ894UOZWuQtZauJyPY
 UXhXCKqmnbcbyGRjPyNSroIcCEfTXc/BR/NTr1A0/zadkbzAZWHi9bpcZ
 Vdi/ZJGl9QBsyMG/gTO+e4XF6FykBAulXw8bryMc/9QbeR343Sr6qesgi
 XIhGULhGHKilWcocOA4SW6/epMxCgieZskGy/sYt/NmFwlzSGLd5dajjt
 17vh5L1xNWUu2ZMJigXzXdD2idm5nSYjF3iFielZyBJ8HVh2i9c24quUb
 p5owCzWa6dPjdc6vMlhy0ZPtP9vMWF4cu77MzgbpZHBKtnBYhUPPT7fyy Q==;
X-CSE-ConnectionGUID: V8O4Si+xSNOKKZrTeh0dPg==
X-CSE-MsgGUID: i5BirBrwSRGdATFTUaht0A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7349435"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7349435"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:14:04 -0800
X-CSE-ConnectionGUID: JmLi7uR2Rq2s1OkD5lNM7Q==
X-CSE-MsgGUID: CPUHlj9RS6ul1DLHxByx2A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="20135559"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:14:04 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:14:03 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 08:14:03 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.57) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:14:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IZzKQv2OVmeTEgFi3vBT3gvZqG6pjU1dRMsjwd2JOXN1oF7fG3fTBN8DCNCnCef3KbZC4uzbLW4/Y3til5G0P2C1G/WW+qxGLfH1EfaPvmqoIjNKRF0A9JCSnvVFT2CzgRsuWZkoWMXSqOXbfUb4DFul8SnDjKJfPJDgT0aPP1UZb6HaPM7E4LijNUmdvsZFMCVItDiCw7sh5B61hjBittJiYPsAFk5DoHfVu2YUQvc3KwecOpftBXjx6X2ZDbZq/2G3LyeDcGXKpaOzkEh4OO63l+A/Huoxk+ySz4D0847IUj9V5OKO3IglNWV9clgeC4Vo/h3kV48QO9l0Z3EKFw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kXy4U1E6vL2V3aJCpS++ATrZWKtf+0FRtyBB5ftKoRg=;
 b=lcplxsoay3DjbOFEw3TZ7dWQl+L5bwzKLuOXMaEdJn+C1GLn2vt2X+3w4ppg8nvTRI/yjpjmg/7ibQtJkmKSwDICWauBVYpfgqXgjWyNT3nrMoPFJNLbAADCMaloZFGt9GXi+E8YbIz0CMc6fkWezsX+ear1JAbcFzI7ac0ets5wFKFvnWbvDMCuHIG+ZIuPhLxqeex77+WcEkGviGdSof24bxem+DboexXR3NVrnKzowRxrECoUnNzcO/l7t+mYBIswCEU3T5nWWGfvzItTYKusSj6pnc2Pn0MRzcL47aljHLKMuEcncxPisggWQ4+brnOPc3WwS5+hzhu/agwr9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by EA8PPF8DD15FF6B.namprd11.prod.outlook.com
 (2603:10b6:30f:fff5::795) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 16:13:54 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 16:13:54 +0000
Date: Mon, 28 Dec 2026 17:13:49 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v5 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
Message-ID: <20261228161349.wk3pqnygtruv3olt@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-11-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222175933.888879-11-lukasz.laguna@intel.com>
X-ClientProxiedBy: LO6P265CA0004.GBRP265.PROD.OUTLOOK.COM
 (2603:10a6:600:339::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|EA8PPF8DD15FF6B:EE_
X-MS-Office365-Filtering-Correlation-Id: ed39782d-894c-473c-ba52-08df64fd9197
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261009223027099003|261009221227099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261021123027099003|261028144727099003|261026140227099003|261022113327099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: YIUCe5kOMiZ4bLKvVD54i65T8gRdat2f6K1+p+gP3HRqMGSxGqPz4Ye/kSvGRY3yrguCbKKcfhuPDNH5A/3Koy8KKcW09JJLSy0PGpIsEfp3oe8jOMLt/6bfgdftZEe1bVEmkYZYZBj5tApXpt9bfZvslMepWF9GXxoyA5lVpGjIgssqPzwfoUlwi3Ia/dsfnFonFF4X3CwFAgrAsuY5zFUzWGPP4k3xypME7RsPLPGFzdsaEh/4IYnZmKLmUmpcjDnkbV5SOk1RThJvCEwnTkwu9bypj0XKxQRdwbKZxwgcuQKM7VVrkPeyLjTi0P8jChT0wr1Ndl/wICSYFPi+Er/ZPu0ok7iPFqmEOsJdzdrRGbZzfHBOeI9C0tnTuenPRTaJiks3uwfK0TxvX1kH5GToMAhuyvQyjifCaPyy7tnGPVHGBSqZ/743Cx6WL/ih5LBZinQhzsilU8c6tgfe9l1bQDL8RXsX+69Jc9LAPBQnHPWnhRiGKND5n/v/tSW5TGIazlojVo6K8kSrE2osFcMobF/Moe1J1EyQ51mJSA9sVGyp/ttxK0fb8h6Zvs290Yhd5u1434LJCZlIUvn7YInTOulNjD0Tf/3HcNj6VIlMmhLPfW2fFu/5UzPc8dNkSoakasJR3f3Aq9Gux90sXKQJ+KVCEwHuCqRAX1IOjoc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261009221227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261021123027099003)(261028144727099003)(261026140227099003)(261022113327099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YjhGSjQ0azNndjFKdmhVcktxWElPZU93UXNTcjhJVkFVbGNmQ2F3Vm9RTURP?=
 =?utf-8?B?cFgzL3dKUzZzTEdHbDJTRCtOZUFZdHdhcWtNZUM4K3ZTL0JRNVNPa2hCZi9G?=
 =?utf-8?B?SDJtRFV0VWUyL2VaZjI3OXB6YVh6NzZyRlhiTTFtei81Q1NrN0p2YmlOUHZ1?=
 =?utf-8?B?U3ZNcEt2amd4akI5bHp0WHFyYXBBMHdQY2dVNTV5Z2RWaHNXU0x1NEVtbVI0?=
 =?utf-8?B?SkdCeWpqZEFyWmx1MnJ3YmphZHpoemRxM24xUHlhcGFGTS9Nd2FmaTFodU0v?=
 =?utf-8?B?V3BvLy94K1NGS1RqRHFYcFp3SUMzT2ttZTBScFA3dDE2MzIvWnRmWEVENW5t?=
 =?utf-8?B?SElWYzhXeFNUS3l0a2M5TkwrV2REaHl2N3N1aHhvWTh2eE1RTTViand6dU5w?=
 =?utf-8?B?cFdETmkvS1p5VGlVR2ppRWNaeWpGYlBkRWJOcjl0WlJCVDZVMjByeE1mbitw?=
 =?utf-8?B?SlhKS3FuV3lITFBYQUtUUmNoQ2Yyd1NoQURreVZFSitqTXJ1aDN6emZvSnVj?=
 =?utf-8?B?di90cGFrVjJ3Z0w5VXA0eVYzdEg0MExNV3dZdzlSSitaU09oSFZ1TW5BV09Q?=
 =?utf-8?B?Rm5tVzNQU1dTR25URndqRU1KaU9ZZVd5QnVxNDgxQ0FPZFVDNURMcUNDU0JT?=
 =?utf-8?B?QWwzYWxrN3c4Q3RheFR4MlJ0ZUFzZi92TjQzSmgzbFE2TkpMMDJwR2svU2Za?=
 =?utf-8?B?WmFpRUQvcXRUYzVBZUdITEFXSE9QUlRSTGFoZmNiMUlxNU5idmNLVlUzeWtN?=
 =?utf-8?B?RTFUeURUd3RTK2QxQ2g3b3kwSkRPbEFiNU9KMERUYVdPbWZPcXBIL3kvKzds?=
 =?utf-8?B?cGR1N01LaTJvczBuVDVsRy9JSjdJQWgvNEZrNXVWOWhLVnl2WTRQQkNicmd5?=
 =?utf-8?B?NE1jYnovWElxNnNWcHdCbTBxUjlEeVpPWDE2cEM4TGUyNGFRdTlCWHdvdHZ4?=
 =?utf-8?B?dkFjQUh3Uit4ZDQxa2tPQVpna0tzMXJIcWpuYVBqZ1liUk5jM2VRTUV4Vmwz?=
 =?utf-8?B?OTNOVURQUk1oOXl6NEk1YllXeCtDMEFlSVZQNG1Ia2w2TWw1SWNWanQwbnBr?=
 =?utf-8?B?eVMzWFFsaDRIbVFFRVhYWEt5UHFZR1hjdWJWRnhmd01MZURTRlVnbkZMRzAy?=
 =?utf-8?B?VDZ5a1R3SGs2QmQwdE1ldmppRzRRUWh6emJwMzRHdWR0dXQwMlh0cTI1OGRH?=
 =?utf-8?B?NFA5TWt3UGNXdHVkQS81dnNzSmQwc3Q2RFJkUklUSyt0SHRBS2lWQmVwWkJE?=
 =?utf-8?B?OEdNcnRSdWJST3hvSzdqcFRVY2RhcWM5Wm05S0lVaFVOUGxrME5XdmJuWlZ0?=
 =?utf-8?B?NzRaMEt0cmVscEoxSWQ3eHc5b2UvZjUvZklDNHE0VlpHa29XVWZPaEw1TGg1?=
 =?utf-8?B?MGFrUEJuVnF2MUZNdUdzYUlkSFA4clJsRkRGL2hLc29kcXJXcGFNODE3Y1BY?=
 =?utf-8?B?Zm42TnVhaFlBQ3k4OWRpMWs4OGNRSThpQWNRTVJRZi95Zm9UYUFXTFFJVEdY?=
 =?utf-8?B?NTlJZlo4WmJLU1pvZ1Z6Z0t3RGdDczN4dkhlOXJTUEtKWE1GOXBqUlRhK3JZ?=
 =?utf-8?B?M3FaOWx5SUNSUUJQdEN2dUY5VVFRd3dNQ2VFYTBPa0NDRStLRjhZdzd1RjVR?=
 =?utf-8?B?bGtlb3Y3SkRhUnlDUGMzMThCWTVUd1VpeGxaM0NwTjhOVjJEelNHUVR2N0dx?=
 =?utf-8?B?bEVnME9hbzRJNEJQMUFWTEllME4wWTZvQUp1Y1pNOHcwbEtxZmRLbWVsRTli?=
 =?utf-8?B?dm5ISlFmVGQ0aXVtVGxXOUhIYWpRdTFSUlpmYTlWeDA0Y1F1MzNvNGRuQnZ5?=
 =?utf-8?B?ZGQrNW92UGJXcU95UUsrZ3pmYmRBMk9EdlpBemk4SlZ2ZW04ZTNQSG9LeEM4?=
 =?utf-8?B?ZW05Z3Irc2IwWENmNU5tKy8wQzJoY0RwbTFWYjJjbnZTbkt1N0piWWtOb1VM?=
 =?utf-8?B?Qi9oUURoTU5ZdzVyMEtVNm5vaTlmdzNrN0RkeStTa1F2empKQ3BJN2prSGkv?=
 =?utf-8?B?dGJySXVjR3hFbTJQU2hmVUxUdWk5bU9IbURZNGk0dnM3MlA0UVJOdy9maTVx?=
 =?utf-8?B?Q0hOaldtbGlwMXhBOGdMbEwvcTV2VHhIalRvZlFQTC81VGR0cWhEUXl3d2Y2?=
 =?utf-8?B?Z2tMSU5aYU5XMCtnRzNobURYcTlwUEFGc2NMcDJ4QUdYeWdtQnlEazRKVDlk?=
 =?utf-8?B?STBRb0kvOUJVOFFwOWNkYXF5YTFLd084ZFByZ1h1SGRvOGZpZkU1S2FMYU9l?=
 =?utf-8?B?NHV2UHdUcC9qUTRJdzdPNEhXREczSll6aHltRGhLSGhvYlVjNnp6bFhpeDJK?=
 =?utf-8?B?ZHlLS1l0QkR0VURFbzczTW0vdW51Vkpqa3RBV0s1RUJlV29VUzE4ZHdBWjky?=
 =?utf-8?Q?JDX2VdnF0khkHxac=3D?=
X-Exchange-RoutingPolicyChecked: JAK4sgrf5iBuHd4JizvQNohnZMUDyJ1nd0ASbc8POZs0JdSu5NlNXKRmDxpZx2csAI2RkW6jXCwpOM2l6oL8a1vnEQJSIi5WqSmg1Q+QoyIFG2iN+VK61u9axL240kj9E3yrhH35p8eDdtWbap0/M05MFziuLQRRC/hZccqk+o3ut8ZNjhYtq50UOqHtUIvLsROv+VgQRJpLJ1TUkwCPmjMQkIxG1AccfBSiP4ByCT12PU2CPXOognOLbRZhoivY0LYeHATxMgKx3RWt3O2VNRlvCRNCXGCXHEVIaYGxyeTYWEmRD6JVvfgGmnBH40zD9hxSBiP1AUyvJiKVMB2VQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ed39782d-894c-473c-ba52-08df64fd9197
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 16:13:54.3170 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dMm6rCedutW1124LLKDWOBz1d03S5twgjkJHQZW24wdauqJGlWjbL1l10wcwDWpJHyPq4shnYpoe3HHV/niTJrUJkURwm58YGLn4WNybD30=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA8PPF8DD15FF6B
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on wto [2026-gru-22 18:59:27 +0100]:
> So far the VF rejected all relay requests sent by the PF. Add a VF
> service that processes them, and use it to handle PF2VF_OFFLINE_PAGE.
> 
> On PF2VF_OFFLINE_PAGE with the RESERVE flag, reserve the reported page
> and reply with the retirement status: RETIRED if the page was reserved,
> FAILED otherwise.
> 
> Reporting PENDING is not supported. The page reservation helper returns
> success both when the page is reserved immediately and when its
> reservation is deferred, so the caller has no way to identify the
> deferred case and the existing flow treats both as retired. Follow the
> same approach on the VF.
> 
> On PF2VF_OFFLINE_PAGE with the RESTORE flag, release the page reserved
> in the VRAM manager, or cancel its reservation if it's still pending.
> Reply with RESTORED, also if the page was not reserved, FAILED
> otherwise.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
> v2: Clarify in the commit message why PENDING is not reported (Piotr)
>     Add explicit IS_SRIOV_VF() check in relay_action_handler (Piotr)
> v3: Handle restoring pages
>     Reject requests sent to the non-primary GT (Piotr)
>     Treat wrong PFN as a malformed requests (Piotr)
> v4: Check for DGFX the GT type earlier (Piotr)
> v5: Use xe_device_has_vram_page_offline() instead of IS_DGFX()
>     Guard the VRAM manager access with drm_dev_enter()
> ---
>  drivers/gpu/drm/xe/Makefile                   |  1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 97 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  4 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 +++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 +++
>  drivers/gpu/drm/xe/xe_guc_relay.c             |  7 +-
>  6 files changed, 179 insertions(+), 2 deletions(-)
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 01dcdb087609..8bac6f2a14a3 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>  xe-y += \
>  	xe_gt_sriov_vf.o \
>  	xe_gt_sriov_vf_bad_pages.o \
> +	xe_gt_sriov_vf_service.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> index 048ad71ed010..d7bd2b2a4145 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -5,6 +5,8 @@
>  
>  #include <linux/bitfield.h>
>  
> +#include <drm/drm_drv.h>
> +
>  #include "abi/guc_relay_actions_abi.h"
>  
>  #include "xe_assert.h"
> @@ -50,6 +52,24 @@ static int vf_reserve_bad_page(struct xe_tile *tile, u32 pfn)
>  	return err;
>  }
>  
> +/* Return: 0 on success, also if the page was not reserved, or a negative error code. */
> +static int vf_restore_bad_page(struct xe_tile *tile, u32 pfn)
> +{
> +	struct xe_vram_region *vram = tile->mem.vram;
> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
> +	int err;
> +
> +	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
> +	xe_tile_sriov_dbg_verbose(tile, "Restoring bad page %#x\n", pfn);
> +
> +	err = xe_ttm_vram_restore_page(tile_to_xe(tile),
> +				       vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE));
> +	if (unlikely(err))
> +		xe_tile_sriov_notice(tile, "Failed to restore bad page %#x (%pe)\n",
> +				     pfn, ERR_PTR(err));
> +	return err;
> +}
> +
>  /* Return: 0 on success or a negative error code on failure. */
>  static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>  {
> @@ -149,3 +169,80 @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>  		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
>  				ERR_PTR(err));
>  }
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_process_request() - Handle PF2VF_OFFLINE_PAGE.
> + * @gt: the &xe_gt that received the request
> + * @msg: the PF2VF_OFFLINE_PAGE request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * Depending on the request flags, either reserve the bad page reported by the
> + * PF and reply with the page retirement status, or release the page and reply
> + * with the page restore status.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	u32 status;
> +	u32 flags;
> +	u32 pfn;
> +	int err;
> +	int idx;
> +
> +	/* this action is available from ABI 1.1 */
> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
> +		return -EACCES;
> +
> +	if (unlikely(!xe_device_has_vram_page_offline(xe)))
> +		return -EOPNOTSUPP;
> +
> +	if (unlikely(!xe_gt_is_main_type(gt)))
> +		return -EPROTO;
> +
> +	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EMSGSIZE;
> +	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
> +		return -EPROTO;
> +	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
> +		return -EINVAL;
> +
> +	flags = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, msg[0]);
> +	if (unlikely(flags & ~(PF2VF_OFFLINE_PAGE_FLAG_RESERVE |
> +			       PF2VF_OFFLINE_PAGE_FLAG_RESTORE)))
> +		return -EPFNOSUPPORT;
> +	if (unlikely(flags != PF2VF_OFFLINE_PAGE_FLAG_RESERVE &&
> +		     flags != PF2VF_OFFLINE_PAGE_FLAG_RESTORE))
> +		return -EPROTO;
> +
> +	pfn = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, msg[1]);
> +	if (unlikely(!vf_is_valid_pfn(gt_to_tile(gt), pfn)))
> +		return -ERANGE;
> +
> +	if (!drm_dev_enter(&xe->drm, &idx))
> +		return -ENODEV;
> +
> +	if (flags == PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
> +		err = vf_reserve_bad_page(gt_to_tile(gt), pfn);
> +		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;


The status we send to the PF is not always correct:

- If xe_ttm_vram_purge_page() returns -EIO (someone pinned the BO),
  xe_ttm_vram_reserve_page_at_addr() returns -EIO, but the page stays
  on queued_pages. The VF replies FAILED, but the page is still
  retired later, when the BO is freed. If the PF then sends RESERVE
  again for the same page, we get -EEXIST, vf_reserve_bad_page()
  treats it as success, and the VF replies RETIRED. But the page is
  still in use.

- For other purge errors, the helper only prints a warning and
  returns 0, so the VF replies RETIRED.

The first case is in the existing helper, but with this series the PF
now gets the wrong page state. Should we remove the page from
queued_pages on -EIO, so that FAILED is final? And should a purge error
be reported as FAILED, not RETIRED?

Thanks,
Piotr

> +	} else {
> +		err = vf_restore_bad_page(gt_to_tile(gt), pfn);
> +		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
> +	}
> +
> +	drm_dev_exit(idx);
> +
> +	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_RESPONSE_SUCCESS) |
> +		      FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
> +
> +	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> index c62ab3e880ad..b854970a1e54 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -6,8 +6,12 @@
>  #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>  
> +#include <linux/types.h>
> +
>  struct xe_gt;
>  
>  void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					     u32 *response, u32 resp_size);
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> new file mode 100644
> index 000000000000..3a10bf4e061f
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
> @@ -0,0 +1,56 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_assert.h"
> +#include "xe_device.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
> +#include "xe_gt_sriov_vf_service.h"
> +#include "xe_sriov.h"
> +
> +/**
> + * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV request message from the PF.
> + * @gt: the &xe_gt that received the request
> + * @msg: request message
> + * @msg_len: length of the request message (in dwords)
> + * @response: placeholder for the response message
> + * @resp_size: length of the response message buffer (in dwords)
> + *
> + * This function processes `Relay Message`_ request from the PF.
> + *
> + * This function is for VF use only.
> + *
> + * Return: length of the response message or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					   u32 *response, u32 resp_size)
> +{
> +	u32 action, data __maybe_unused;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) == GUC_HXG_TYPE_REQUEST);
> +
> +	action = FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
> +	data = FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
> +	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n", action, data);
> +
> +	switch (action) {
> +	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
> +		ret = xe_gt_sriov_vf_bad_pages_process_request(gt, msg, msg_len,
> +							       response, resp_size);
> +		break;
> +	default:
> +		ret = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return ret;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> new file mode 100644
> index 000000000000..d2a0864c234e
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
> @@ -0,0 +1,16 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
> +#define _XE_GT_SRIOV_VF_SERVICE_H_
> +
> +#include <linux/types.h>
> +
> +struct xe_gt;
> +
> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg, u32 msg_len,
> +					   u32 *response, u32 resp_size);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index 774e43c5b5f9..e5d8619ce364 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -20,6 +20,7 @@
>  #include "xe_device_types.h"
>  #include "xe_gt_sriov_printk.h"
>  #include "xe_gt_sriov_pf_service.h"
> +#include "xe_gt_sriov_vf_service.h"
>  #include "xe_guc.h"
>  #include "xe_guc_ct.h"
>  #include "xe_guc_hxg_helpers.h"
> @@ -696,10 +697,12 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
>  	type = FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>  	relay_assert(relay, guc_hxg_type_is_action(type));
>  
> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
> -		if (type == GUC_HXG_TYPE_REQUEST)
> +	if (type == GUC_HXG_TYPE_REQUEST) {
> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>  			ret = xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
>  								     response, size);
> +		else if (IS_SRIOV_VF(relay_to_xe(relay)))
> +			ret = xe_gt_sriov_vf_service_process_request(gt, msg, len, response, size);
>  		else
>  			ret = -EOPNOTSUPP;
>  	} else {
> -- 
> 2.43.0
> 

-- 
