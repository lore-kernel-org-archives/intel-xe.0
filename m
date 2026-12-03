Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECD92606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:04:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lDHflmzy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B171C10E0CB;
	Thu,  3 Dec 2026 07:04:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8003310E0CB
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 07:04:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796281473; x=1827817473;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=849WalOoVzpZ5JLnywBndfjL86SbvuS/AiAxE7AGbvQ=;
 b=lDHflmzyVWMKcAqVm8tYVB6SCFBLvdurAjFnDlyO9nx72a+aiRs0R4eE
 3e05U6eU5zCtfejjwmTyF84iOFSJHMRpdehsfOAP4OU2o1QQhuYM0yBEU
 KGfYZvxqzWG6WS/3ItssBE9fEeFhdmzckMmoxZYPwPQ6Y1W1GDByRt7Vv
 N/2gP9+ZdIkgT+sAc/bpMb4cWT6nNr0071bmuzpqLb6u31/zZ6Kz6WCLL
 1JFChAi/DMWL3n3iqnjmfjEWl5muA6kkK9m6QctJGoFXQY5BCOenFfu7w
 avKuCtu6EIIB82uPAI4b4V8f4a9nBKTabeocqRFt/orVXQZgAWZoNb63/ g==;
X-CSE-ConnectionGUID: dEGdtscXTlONEQkY7U7DOg==
X-CSE-MsgGUID: h1rh78h+Q1KN0X1cAA+Miw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5075604"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5075604"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:04:32 -0800
X-CSE-ConnectionGUID: tD5JEeWtSeuhRwMPduzazQ==
X-CSE-MsgGUID: xWV4SGFNT+y74kfz5wB1sQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13669931"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:04:32 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:04:31 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:04:31 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.71) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:04:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jd0cfvMuF7h+Ze70I9SHQeLR89/rPBLZ2nzg3iE+fE7G8gTein8MS80BN8Txlsd2kc71B4ZOOyTAlfXBVmutJAYXTtS+4vKEUKDMavBGbENJYb/Tot3ZDKcD+d7Q08/sC1Xp+Bzj9htQ51xe7+gxRVqHH3/yvKrKDJb3Mrsbxep65u0ZTvs7lK6Wf0+IEQlhRKKV/OtU8+1OoZJRivlsl19MFzFtmUU2NiJoX+BaPf0zjdT7c901k00ls4/ISuMh0/nwPyuMSGevdEKn+ZVS+JIJgvZyDo1LqDlvEZ3x5Z3cAyeV+ECgqnOXt/Cl9dAPqCExyxlTlLE3LXJ/Wi4eDw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=849WalOoVzpZ5JLnywBndfjL86SbvuS/AiAxE7AGbvQ=;
 b=wJbRmfWkjEqrUHTBye2KxCPajTwDSBeernAC3PCEQFWdY0DiHGgaOzP7PQkvWkgnFxXescv+/mPAAo2hZy1thV92l0025qRWB4MWHeHAlw6i9p4N0RTa4JEEK9xj04bxpAlaYBbbFaipaJrooUHTpZ5V3ZXH0rmnaSl9hf5JfCbJsLsO2MX4kXzwrKqvypLiqIZCwTQMZewp7CBmyMFYObW31tHwT/tRGChhe9D8bVD3XdEB4ZrSua2tUQ/DPPYvPx1S0ZV8MLlJuUpmP0OBRdeh/inex8dcXY+mVZTQwlZAWMRF/He5NwwrsPVFVxelozHYvxcxXls6WRgo303fUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by SA2PR11MB5193.namprd11.prod.outlook.com (2603:10b6:806:fa::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:04:24 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:04:24 +0000
Message-ID: <4fe55e09-bd85-4a95-a1c3-0bd94d4434c7@intel.com>
Date: Thu, 3 Dec 2026 12:34:14 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 3/4] drm/xe/ras: Skip reports for repeated DB-ECC errors
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-9-mallesh.koujalagi@intel.com>
 <dd8c3ac9-bcde-44cb-9888-3d5a44e4de75@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <dd8c3ac9-bcde-44cb-9888-3d5a44e4de75@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0241.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1f4::15) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|SA2PR11MB5193:EE_
X-MS-Office365-Filtering-Correlation-Id: dd337852-004c-491e-dbf3-08df510ba94f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|261021123027099003|261021121427099003|261022105027099003|261022075727099003|261026121527099003|261026140227099003|261009223027099003|261028144727099003|261102123227099003|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: 2pbmXTRYg4OOUbCJf1CuFQqr9jexuuD11LepxuUHhwuKBFKcm6XV69YLxKZllYtBPs1DtgunfOcsCK+gVoKUHB/pNc1nr6XZilCBHjwN1dLJhzS6aj9fJD4dsnUWzW/5oVgH4QEWGYkUzwz7SqCgbVz4wHFF8gJw8CMLgTpIpTmLPHpdKVPnirHgyl0PwFoBBsR2NE50mbrW9pargaaYkPfmR31p32HaX0oCzLhVVc6ipiuauZvl14cOgzW3EOVOsim0Gmv8huYomDLXrF4Qd91B4R/coMmcXEbbSethxz1n5RTKl6Q6NrWng4u0AxXfYQ+/dk0PfFp1jyjvxl2z0GpE6XZ5M7oZO4KsbJzRAhVadQTbRZqxAUiLKqJhiTZ/5KK1Y+IacbDTsm9mtCK9R+Pvdb2l0hEjrLnIGu7on+30kRshwAoFl33IickG/ebUtg0mtrnFaYYfNoug3n0B9SXI/s9nPKuLQpEN/8OW7dvFDtSuzBNI1ixoUSiiwri6PNv/6OIn7rLUM//rQeLuZiCtE5TJOIwNgZi6JdqK22YwV43b9EcyIQUc5BiRwOxYhaNUyhz0p/0kn7r0pr+mKz5uKc1rpZt394s5je/YYixbgCQey2WJBK5KFI3QRjnU
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(261021123027099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026121527099003)(261026140227099003)(261009223027099003)(261028144727099003)(261102123227099003)(22082099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QWhjQ2ZRYzVvOEg0S0poY25wODkxR2ZoK29xVzJLS3plZUFuejcrTVgwOFdr?=
 =?utf-8?B?UXBwSGFqRDhRWUxpa1haY1NrVHphZFA1cm8xOGJRMjQ4blVHTHBpYktwUEVm?=
 =?utf-8?B?d1l2Y2FuVW84TEt6RXJMR0o3VnhMazdqKzRIWjhsYnB3UmRiZWpuU051a0E5?=
 =?utf-8?B?TTYrVHVwOTF5TDdiTStMSWNTZGNKNk00Wk5ieHFSYVlHVDU3M1R1TzRRdkIy?=
 =?utf-8?B?OG9tOU5IT2FSYVFZRHlLcWNvNlBrcW1RSTVJTWRiZWVXb29iakRqRWs3S29L?=
 =?utf-8?B?K2FsOW83aitTazRuVmU5K0Rudk5nakJsT0RzN3IzcU9yNmtSaEs2TDJ2bkFT?=
 =?utf-8?B?REpJOEVGZGVQNndrVjNLYW9rakx2RGR0c0U2bEhKNFZNS2lhUEZhRVEralU2?=
 =?utf-8?B?cDZIeW1BWkp6ZUVIeTV6UlMveVRSb2FXdXBuQktGcjgwWWhuMFFHRy9rTTlF?=
 =?utf-8?B?NHpRRUZPb1dSVUNQb0p6WiszMThzYlVBUm5PWDVGVVBLaklPbFFRb0JxemNv?=
 =?utf-8?B?NVlXYU1yb2ExckxBM2hMV3E0NzVwcmd4M0NIZExWTUgrNVc5UnFSNENyUzUw?=
 =?utf-8?B?Q2p4MEhxeTArZUpydW93bWxoSHQ4Ym0wOFpFMG1hV2ZFUEpzSlJGdVNkRXdX?=
 =?utf-8?B?ZnhFVCtLcVRoYW13SE1WQU9Ub2VUeEhIbzZqTDQ5SFNoeXRBd24yZFJ4dXpS?=
 =?utf-8?B?QVdlWVVyUFlpVHhqaWtOUU4wKzloM1ZaMm1MWUZYZGxSMDVwUUZZblpnSVFs?=
 =?utf-8?B?OVBmTEtuQ0dSZ0JPdVV3c0VUNWhZWTE3ZDg1WENycHZPTmYwU0c0VkUrb2ZQ?=
 =?utf-8?B?TzdPekw5c1R5cDl5SmozOUhkL1UzRFQxYXlCNkQ3blQveUNzUkl2WmxnU2Mw?=
 =?utf-8?B?M2hVbzNpakZ1L1hoUHM4NG94elBjWUxIME5yRU1DOWhPcFpNK2lnL3k4S2FU?=
 =?utf-8?B?YzZEUERkbHhMdE9ZODBBOXN3MzIySWhzNjhMaURqNFU0dzlQcGpQUHZ6QWhs?=
 =?utf-8?B?d1ArYld1RjFzTzkxOG1VL1FyWUlsaVhYNTRQa0Z6T1NqOEFlVjdaTXZYT2Yy?=
 =?utf-8?B?NHhuWVVndlNqZitiVk14Q2tSWUswZGg0MVRIdnF6UWwzdldqL3RsR01GcCtY?=
 =?utf-8?B?bjd4VWZBNS9HTmNzQWgrR1hpMW5MS052WVI5OTFMVVdaSlBXQXNMZDk5bU8v?=
 =?utf-8?B?eHkvNHoxTlBZNmd1bWs1S1N1dVVoVVpTdzgxeHBubzBaeHE2ZjhZVkpmT1FH?=
 =?utf-8?B?MFoyMS8wVEx3UlZ1MnRBV01UL1l2NkZWOXlVU3J3OElZT25YaDg3SEI5Q0Z4?=
 =?utf-8?B?UEZyRldqbFRjSGhqc2FOSytBY09QUWp6b3c4OVlMSGdtdnN6MnZSQ2ljTWVY?=
 =?utf-8?B?U0dNKzVZelI1aDl2NEd5Mk9yaWlqejljRE9zQ210OVhrUEFtL0Z4K3VQbFE1?=
 =?utf-8?B?WS95ak5WWmJkMmRYc1pqVStCNEV5cnNzQzBmYjgzbkJtQkZRZmxZc0tIazFp?=
 =?utf-8?B?NStFYWMzd2lra2cwUk4va01EWmtObUE2RFNRZFB1WEhJeTJYVWd4T0UraHhq?=
 =?utf-8?B?RzZZbTAvMG5BQUJNbFNVdWZpNUo2Q05RS3FscjNGOThMUXRDcnR4ay9OTFdh?=
 =?utf-8?B?MzR4VTQ5QmZiZzBoZmljeHRyZ2txZ0ZGYnM3UnBXWTVwQ3VvWkppZk5LNDla?=
 =?utf-8?B?cjZiU1l4L1IrUCt3c3h4dFRJZzVYZmkxTlp4ZEh5MDc4dURWbmxPdFVERllL?=
 =?utf-8?B?SEE4a0k2ekxQdlNCMWR3MXc1TDFEaXVCengzekl2QXNUOXJyMW9nbzhuUmox?=
 =?utf-8?B?eFEwUVI4VUE1Smgwb2Nhb05uQWt1TEhqNDFjRFVXNGxtL21BeVBxd1E5WW02?=
 =?utf-8?B?ZnpWU2pZT1NVZHpJWlkwZVlmNUtKWERFdzh6am9kemlYNEZjdjQxSzFqR0Zz?=
 =?utf-8?B?eWthYnpTOTNTcEVlWStqTTdQMjdVUitwZlZYNnNIUUhpYlNTMDVsWjJpZW1V?=
 =?utf-8?B?d25PY3NVSEF5TXl1Y0dGNFVGR2RpVFgzUjUvY0lTc2hGVkNlZW5JQ28xcUd1?=
 =?utf-8?B?d0pXY0dEMEdrSjFBc1I1Mll0QzRocE5GQWxWTno2ajYwc1daaHRqeHhWT2ND?=
 =?utf-8?B?REo3bkdpaXNhdHR2Vk1kUVdwUDlpL1JaM21aR2VHMXoyQlYzOU5OUmpuUjYw?=
 =?utf-8?B?RU1OaEZHM0U0RE9rRWhYU2ZCajIxQi9hUXJUWjF3OWJQYkpwNldtQjVyanlw?=
 =?utf-8?B?ay9CQUhxbGh3WC9hQ3Z5VWxRMVptemhwWkdCWGZCdmo2N3FOMFdORWdvZVA4?=
 =?utf-8?B?TmhRUGYxM3NhSi85RHp1WnRqQ1gvbVNBVndlb1pwZTVVY09ibUZjdjFXY3ha?=
 =?utf-8?Q?wwiTiTN3cxNHxxmU=3D?=
X-Exchange-RoutingPolicyChecked: ffTY/nO6ZTR/+uOKCsrr2F4TIpVgKNG+XZUZ0BaqkTfU4qnjXo46+JFwP421yrWsx9EC2b3zPAzqlyB1/kRTF0pKh8p4LdyCzrqy3pJCnXPZSnLRdD6l0rq+V6J9G2Y050tnG7TSvMe25roqKbLybgMtnyJZ6xVHxVly5MDp7oipLi6qW2ugQUly/P/DUCvLJNRNF0m1tYS7Qxq0aHXCfZMpi6gYJPjY1A67nLL5AgW8PIsahQHMqzgWRZ3b8dDsSeJd9wc9Xu9MgjeWLmkqyyKtIzS7L+0d7tAZOYym+vJtSNVqL2QVafi4HDfAIgk/UtH5Jl7VckezcnXyXP3rQA==
X-MS-Exchange-CrossTenant-Network-Message-Id: dd337852-004c-491e-dbf3-08df510ba94f
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 07:04:23.8784 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VCWxHrF6wCDPhcUr6RQx90tcjWPIA2b80FeNqZEqdAj3y81dag6OT7zoQnaHhmovJNDaAJqWwPeKa1gZ7V7Mqw7ToT4urs1DKCDKE/70lRY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5193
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


On 03-12-2026 10:58 am, Tauro, Riana wrote:
>
> On 02-12-2026 17:27, Mallesh Koujalagi wrote:
>> DB-ECC errors may be reported repeatedly for pages that firmware has
>> already hard-offlined. These repeated reports are not actionable but
>> still generate log messages and error events.
>>
>> Suppress reporting for such pages to reduce noise. Keep reporting when
>> VRAM page offlining is disabled, as the page remains in use.
>>
>> Cc: Raag Jadav <raag.jadav@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 30 ++++++++++++++++++++++++------
>>   1 file changed, 24 insertions(+), 6 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index fa23325fb691..b92295539499 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -398,6 +398,22 @@ static bool ras_counter_is_valid(struct 
>> xe_device *xe, struct xe_ras_error_class
>>       return true;
>>   }
>>   +/* Check for a repeated DB-ECC error on an already hard-offlined 
>> page */
>> +static bool is_recurrent_db_ecc(struct xe_device *xe, struct 
>> xe_ras_error_array *arr)
>> +{
>> +    struct xe_ras_memory_error *info = (void *)arr->details;
>> +
>> +    if (arr->counter.common.component != XE_RAS_COMP_DEVICE_MEMORY ||
>> +        info->category != XE_RAS_MEMORY_DB_ECC)
>> +        return false;
>> +
>> +    /* Report all errors when page offlining is disabled */
>> +    if (!xe_ras_get_enable_vram_page_offline(xe))
>> +        return false;
>> +
>> +    return page_is_hard_offlined(xe, info->sw_address);
>> +}
>> +
>>   /*
>>    * Fetch and process offline list and queue from firmware via 
>> mailbox. @notify_fw controls
>>    * whether firmware is notified of the offline/remove action.
>> @@ -880,13 +896,15 @@ enum xe_ras_recovery_action 
>> xe_ras_process_errors(struct xe_device *xe)
>>               if (!ras_counter_is_valid(xe, &arr->counter))
>>                   continue;
>>   -            xe_info(xe, "[RAS]: %s %s detected\n", 
>> comp_to_str(component),
>> -                sev_to_str(severity));
>> +            if (!is_recurrent_db_ecc(xe, arr)) {
>> +                xe_info(xe, "[RAS]: %s %s detected\n", 
>> comp_to_str(component),
>> +                    sev_to_str(severity));
>
> All error components have their own logging. Downgrade the log to 
> xe_dbg instead of another check

In next revision, I'll make hard-offline scenario to xe_dbg with check. 
As you mentioned in 
https://patchwork.freedesktop.org/patch/775458/?series=180294&rev=1 , we 
need log info to debug issue so I would not change that part.


Thanks,

-/Mallesh

>
> Thanks
> Riana
>
>>   -            /* Send event once per component */
>> -            if (!(sent & BIT(component))) {
>> -                sent |= BIT(component);
>> -                ras_send_error_event(xe, severity, component);
>> +                /* Send event once per component */
>> +                if (!(sent & BIT(component))) {
>> +                    sent |= BIT(component);
>> +                    ras_send_error_event(xe, severity, component);
>> +                }
>>               }
>>                 switch (component) {
