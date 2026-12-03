Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 506CA606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 05:29:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CNhU+e+A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1513810E454;
	Thu,  3 Dec 2026 05:29:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02F4910E454
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 05:29:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796275788; x=1827811788;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=SeCLO5HolEEsGD2pMwiqkcW1TJWEayNyy9FRj93sCc8=;
 b=CNhU+e+A9oTCr8WkCez9usXoGMby8l/dtaXyenGPKaXRxwdTkL9dNouW
 fk2rneye8QQwE8U+wtZPzXUGmaNoACef3Ra+MplCfAA2REo3x9p6s9lFv
 wRScCq7FCP2rQXX1eCjPRV6RFQUrj5OrcOxc2QIDaGdKIJQXjbol94s6C
 5KIeb9wdoGmxNQcPQmOD+WD27gFDIS7KqE9rMUi+jroNv7jRAaaFBzOho
 18yhKqyzAfTMI/ei6KYaYso9yrAmfRy8D+548Psh/x4iFdUnsGjHr6FAR
 +F6GAO97rJPAqCqeDbnHStLCtY8yGmM4Vzg/hrJxBcciZous4ETIulpY8 A==;
X-CSE-ConnectionGUID: V4mGwWwGQj2EDta0z7yCAQ==
X-CSE-MsgGUID: KXLj9XUdTfK7kViuPQ+dfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5265896"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5265896"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 21:29:47 -0800
X-CSE-ConnectionGUID: 2hxZGrdjQnucdgOH+XT26A==
X-CSE-MsgGUID: Tp35KCYOTKmIX4XFgHJRcA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13753930"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 21:29:47 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 21:29:46 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 21:29:46 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.62) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 21:29:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KlG7wn8PB104o5He9ZXuqFlcCR63+1hjCCFiUeGlfiaP1AKVHDHLkw9e6/7Q8AE7ma0jWuhgDZ5VICrROVNiL5QKHQb7zTNOVsThO64BY7ZUseqxqB08b7GWo7TTKsO6NkRrXme4U3se4d86Tmp39bvKhgjbybWfM7egEGYAVovJfugv+9AdoOW7o0AvjMbSwkiuZmcaNUaNleG0c04EH7nHT4KtIQG2CGJ3uCrmIBViNzwHKLKeisZoxhNay39K01VLDCrcFzNpWXV5VIU93lLpos4aTRyPHzWgOaL7MTP9Ei9E8UwZ2+vzVEicgOf5gCdIhuw0mJ2DVYA02XycJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SeCLO5HolEEsGD2pMwiqkcW1TJWEayNyy9FRj93sCc8=;
 b=q2jZkq405emdt2a48V43LDif8t6ktjbJZNNYc9GWntMtRV1WZ1o2Z7RP4pEMd79RlUy3GLTGECxQurWKxuQtUUkbryIgZctdxpQE0lddNB3WPDoyksBYZO/MacmUBFLMJp1vckEy54UZg/kcUAOfbLiN9qd0ce9QZSSBa2XzC2Q29ZUgowEWDQ4qgDG6p4q7kaANw1e0E4sLFCBudUzy4byrmzRQ3PUTWWLeQYboTcZtVG9Ntu7Wx5xGi8jJWkZNkra+1vhPV0xzIoZOf1048y3TeP0luLAG1s3NNKb6Ir82koJeTgD4d4MWT/lU+wTIvwkuA6PY4+BJkCgq7rbhtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 PH3PPF681F257FD.namprd11.prod.outlook.com (2603:10b6:518:1::d29) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 05:29:43 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 05:29:43 +0000
Message-ID: <7d334f9d-8bf1-4a3b-885d-4f2702aa0131@intel.com>
Date: Thu, 3 Dec 2026 10:59:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/4] drm/xe/ras: Add helper to check hard-offlined pages
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-7-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261202115714.2320298-7-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0182.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1a9::8) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|PH3PPF681F257FD:EE_
X-MS-Office365-Filtering-Correlation-Id: dbdee439-29f4-408f-74e3-08df50fe6f6b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|261021123027099003|261021121427099003|261022075727099003|261026121527099003|261009223027099003|261102123227099003|22082099003|18002099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: 9aNX1vJmF6ApAF/eSJXmKJw779xNoV3SV5Yj9UoJtCSJzAvqnzF9KVBw6wlwyJKSHms2WHwwDjLdVUfZYDKqxwZmSRrJLuwqt+EQW8KiCktXoiaK6pVJmuU6YhSviXcEb2Va16PMN+nrV28D1HGVqx0Ie6sYe7yGrLJ2oWa62JaDBPg2Ft4EaqHyoBbssRoTfx8HuJv5cGgVaiPzTbaF7snqM5Ga4VmOZ4joy43q1WRnGaBNRrN9U/llrurXrymk1uIJxOFsxjf1OBHONxJ26Nt/v7dxn2WawIWpTIE6dQec19jvVimGSq7onr797bnlfz5osK/hhbXHl8/8iSnNFpu8932fH1TQAfB4BK1dTIlTjY/IurQFQAmrBmI/6J1V6bBSzNcMyVvj5/we0yBd9dImdgOLntIhzoJvZNAQ+E+G8S9tDtaq6iR2dMZs6FrB34vrXiLCKQiGCvF+7zqr3TJL7PTZAPhUWewGBHZXzBFkmF88maw0vkWB/Azn+CZ7AmMpOd5Aw5WdHN0h0IgcQ5M7CJXVTw6oKVI7HSLsc5xmbnDqGhU5o/40JnggNbm4T3NnhVljkyyT5QXGv3HSm001wOMOYMYNJdwnRlKNt7ZD6g+xcILtjHwMxzWcJCeTU70ooBviBQDTAgjAZlrshDL0k3lc/iaJEXAV/X01pOA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022075727099003)(261026121527099003)(261009223027099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VEUvamovWms5TDJtaEVkQVhtbkZSZVhwcDYwenBVSWtDUGRKVFRIbjhlU0tL?=
 =?utf-8?B?OTlmN0NjaEtKbDc3S0w5dVRjZHVXU0ZqTHo1aFhhU1VsNy9YeVNKRWlIMHVv?=
 =?utf-8?B?YVduUzRnZVlTRGd0WkV2dkk3UlJlMm1XT1Z0R2xKbjJHYkpTVjRVUFNkaS9w?=
 =?utf-8?B?SGx3Um9YNnpQMDNCUFlOZ1EydGNuMWh1QTdZNk5lc1dxcitKQlh2cmtHZXJO?=
 =?utf-8?B?UkI5RC91RXpSczdnUWJVYUZHTmt6RkZERVhaaW0wZ0pzc2U3OC9RbDM3ZUFC?=
 =?utf-8?B?T0tBTGk4TkVSMGMyWTk1TERQMU9GRjhoWGhoS3JZN204eVdSVHBWbEZDTmVM?=
 =?utf-8?B?L2wrOW5RZFZ4RXFJazFvV1Z4bnFpZG1PKzVjTGl0S3ordzZWR0I1aUlkMlI4?=
 =?utf-8?B?WlRJUFZGY1UrZU9WMnNHQU5IZlg3TzZwamlidkdlUXJ4ZXgzaTFlc3R1cjVn?=
 =?utf-8?B?M2Y3b1lIRXpJWkQ0VDdsNWgxM0Nydkh1MHJzOGdQVGhuRFpnelhIaGE1RExi?=
 =?utf-8?B?TjdNRW5GQjlKeG5pSEJaZXQ3cVRTZDg2K2hBSjBmRjEzc1JjWWNkd1dMeVgx?=
 =?utf-8?B?U1k4MFdVbk4vY25WejdtSWpwRDNmUVI5WE5GVmw3VmpFaHVMbkZaUFdEaXpC?=
 =?utf-8?B?akdRaHNLK1lLaTFiTWNXSUNubm1jRnpyTUtGR2hPRitVZThER0dzNkZLd21E?=
 =?utf-8?B?VWY3YnJXc25PeWQ5c3M3dHg0UUhaTCtqUXY0UWFwUTdNdlJwbVNuN215ZjRX?=
 =?utf-8?B?WGpOYzFRb3BKejd2RU9TekJ6dkYrdUNFcjdTTGVVMzVXSXJ2UnpDK0dQWGpD?=
 =?utf-8?B?ekdnQ05DeXV0c01GVExxaDhiN1hZVjAyTmJkbTd6WitqNmZlRktBMnVCQkxa?=
 =?utf-8?B?UWZaQWFMY2VUNzI4UUwrcU1QTmF6RVRINkI4YVQzU3RxNU45cWw4ZU1XblR1?=
 =?utf-8?B?U2oxTnh4TU1qNEJUSnU0NjlIRVM5NVNaNE1IRm1PbFRSQm40MklaQ1M3UnlE?=
 =?utf-8?B?enp1VVJEMmRnbVEzUllvWmNSYUhZdjdlV21kWEVtMGFWSCtIMDVWdHB1SlFD?=
 =?utf-8?B?SmNZV2FxNkhOWFdBRVpYTDdGdC9WM2txYmxYOWZURFI0b3F3RzRaQUNaamF4?=
 =?utf-8?B?c3dVazZuZHBDRGNGS3RtSnA1WjJWcTBmSjhleEEyWTdyL25teE9EWU14ano4?=
 =?utf-8?B?QjFQT3dSMmNLeENOTkxzNjAxbDlabW4yYnh2S3A2Q3ovN0x0dWFaaTdaMHVJ?=
 =?utf-8?B?enBUMVFhY0pGbGdaK2UwbGp3UFNjVGZKRUpaam45T3AvRmM4dDVjMm5RZlkx?=
 =?utf-8?B?VE1lOTJLaFdST2d2Q3NDVGtZUE1QaXZIWTFQdGhlTVdRQjd6Vmd5aVB6YzJa?=
 =?utf-8?B?UCsweTVhb3RXeDVpRlQ4cm0yZHVEVnp1Z05qdUtTY25nZEtmRXZrNWJ5bVJl?=
 =?utf-8?B?VWQyMEpNakdOc3puL3p4VG16R0phSVEzSW1VV0xvTGpxT2NxMVBDY0R1VmhF?=
 =?utf-8?B?bUhxRndwYUUyMzVjQ3BtSDNEZSs1Q3lmck9kMjZxZTZVbng4M0lPZDVrb1NX?=
 =?utf-8?B?OXNnTkxpOXFqM05Pc2Zva2JaMkIzWUxFZjdlUjM4Rnp6d2F2MERVUkR4ZnZJ?=
 =?utf-8?B?dExNWUQ2cVBsZHVWc0F1RHVKNzdVR3N4NllKUTNua3poWkVGd1FMT0N5TUVB?=
 =?utf-8?B?V0lqbm9LaTJzVVkzUTBTZUg4ckYzUlltbWxkZFR0MW5CdnpRczV3ZGVDSjR2?=
 =?utf-8?B?U2FFOGIvYStzc09vYmZuYWJLRU9IajFUazBUQVpDRmR3SURlaXJnNVRaZ3hL?=
 =?utf-8?B?bmNVMTN5dG1WcTU2dHJESkNibURsRit4cm5rQWRPOWE2K2NzSnBwNVJMMTJH?=
 =?utf-8?B?ckJscmxVamNodlBReFJ6Zkh1VkNlc2JrTVFHdjlwakt6MXFLV25pamxOY1Ro?=
 =?utf-8?B?SVlrcThqSWVmMXZDTWkwRm9YUTBtSFhLc2h6SXJCNlc3N0xKakIrQTdwNCtO?=
 =?utf-8?B?NVhVa013SWxPU0N5akxZbk5IQmZ1a2xBTDRVNFhYcFpuLzc2L1FJZ0tTV3hn?=
 =?utf-8?B?aFpqc0RMZGFObWhkOHkyTjJPckloT2dZQnpJai9iKzB3WG1vU043WldPeXlN?=
 =?utf-8?B?Y3R2TWFsbHRVdGpFaHoyQ2RyTmJGMzVpbFMwL3NFQ2o0TW01NjdDTGx1bWpL?=
 =?utf-8?B?T1VCRndycUw4MzFNL1FLcUhaSERCMG9yQi9lSno0NXcyczFtRTRMM01YNmVX?=
 =?utf-8?B?bFJlT1o5bjZIZi9lSmU2ZlVHQi9sYUx5dEpMdlFsRVJvSnZkR01LYlpZYlRp?=
 =?utf-8?B?VytON3NYN1FPbWZXWm5BTko3S0FXSEpGb1hBZUJhTzk5aTRRNmxqUT09?=
X-Exchange-RoutingPolicyChecked: ZxbhzMKF97my9k3QC1hx1AP2K3eh0RzEwvNCeLasidH+bRmFUtok+4jc/LwG0lRO74wNKqTqlh76tiDWWEX7ewpkqG1w9ign5Pn6ecrKOsG5mtpIVbokUmMQYT3HRlYHoOPxImdO2MLQyGTOWev5EZfmAZjGkeyR0cUQsnPSTPiirLpLy8Nabhgasf9ECqhGJHEx2cbBcyfX4YdK4GdM94W+P+pMX1AFWHac325XiAMtRLucosWb+7qlZvOVoYCgjSpKD2yPyGJwk6sa6EoeVKyRrTlKVpfZTKSBgTlfzBJjn9JHr5R0ttctKoZbZgMrmox126/ZBSWA/HKx0cN/dg==
X-MS-Exchange-CrossTenant-Network-Message-Id: dbdee439-29f4-408f-74e3-08df50fe6f6b
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 05:29:43.4682 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ieH+nNRh8SvxoVVEF7sW9Pw0XmF+Z50spUYSEb7TCdgqupjBUQKjrCJ/OnP6v0Og7Okae5p4AhPE8+6+rPH8kw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF681F257FD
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


On 02-12-2026 17:27, Mallesh Koujalagi wrote:
> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>
> Introduce page_is_hard_offlined() to encapsulate the lookup of
> hard-offlined pages in the offlined_pages xarray.
>
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Signed-off-by: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
> Co-developed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 8 ++++++--
>   1 file changed, 6 insertions(+), 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 57d3f4b92fad..6bce682c32d0 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -254,6 +254,11 @@ static inline const char *comp_to_str(u8 component)
>   	return xe_ras_components[component];
>   }
>   
> +static bool page_is_hard_offlined(struct xe_device *xe, u64 page_address)
> +{
> +	return !!xa_load(&xe->ras.state.offlined_pages, page_address >> XE_PTE_SHIFT);
> +}
> +

Why do we need this? Isn't the current condition enough?

Riana

>   static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>   				 enum xe_ras_page_action action)
>   {
> @@ -311,7 +316,6 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>   
>   static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw)
>   {
> -	struct xe_ras_state *state = &xe->ras.state;
>   	enum xe_ras_page_action action;
>   	u64 addr;
>   	int ret;
> @@ -351,7 +355,7 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>   	case -EEXIST:
>   		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
>   		       page_address);
> -		if (xa_load(&state->offlined_pages, page_address >> XE_PTE_SHIFT))
> +		if (page_is_hard_offlined(xe, page_address))
>   			action = XE_RAS_PAGE_ACTION_REMOVE;
>   		else
>   			action = XE_RAS_PAGE_ACTION_OFFLINE;
