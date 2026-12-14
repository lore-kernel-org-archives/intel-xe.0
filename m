Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD29B606A6B3
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 11:10:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LJawDV89
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 861EE10E5AF;
	Mon, 14 Dec 2026 11:10:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D693810E671
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 11:10:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797246616; x=1828782616;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=62zdp68CyvEZXRoOiuoqzTg7w7myCRJY+t5H7/581gQ=;
 b=LJawDV89JxpjjiWGdolwNGucixa0gYq/nx0nIlVs7cnpXJM9EXjwdL97
 c+1AsJ7cybnJGBCe2jBI2rFabUmXuS6gywUyWlti94M5Mp4UDGzgib6IM
 EjVS8RcXE9DTlhcDFrpmkJeNN7pQX7/ytjhL4pJokHmLgEcSJin9buVdj
 1sfjdzxWBclWkiqt0T+zR9K2lDIo+Q+0xyAcQ+DOhufGXhXFgaajODJuz
 J2tVcwhn/WNvcR9gQ5XFkuVb3WCY9gAczSwHJQ28hSbJ5f6Ipfgcn7hQt
 hUddC2FE2WB4QQ+Rc1RyFV9Mz26eB/OzGAW4HnBrPSCbdk80Wf2n5kAUp Q==;
X-CSE-ConnectionGUID: fSz02CspSwS2Dji6zDXNhg==
X-CSE-MsgGUID: Vt56ItyQTyOrnn7wI9LkYA==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6198101"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6198101"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:10:16 -0800
X-CSE-ConnectionGUID: VemDkxsJRRats0hd2zatyQ==
X-CSE-MsgGUID: RBHazfM0T8SL81sm4hgwdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16511065"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 03:10:15 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:10:14 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 03:10:14 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.55) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 03:10:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J3lAcmNzv2cl0amJFKP3amzWK+MojxZa/0v77g0Kw+V2cs04aS0+vdNrrhzYtk1yb8aZXoP2YP5q8rXLn9e73y51x4oYTWUCMLLEVHEh3TzUJkzW7yiubuiO8JPiTVDLySp36bgfdRpPAdyiofxihmSyL7Rgz5yhRL1vmoYu9Yrz7rTylBJpRcSlG6EaKWrcT7BYd196TUIXMthPUMpEMZeS1WUuDNLM66V5JgB9VKK1kb3yV2bSw10F8w4Almy7CL8ZBO8zkUmBDPQOM0/GWYCd85j+gR4Sh3j2yrQxfR0k1gPqF9jA+iGs1QuzN1potenHTMikTgEFAtqqxjpVtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=62zdp68CyvEZXRoOiuoqzTg7w7myCRJY+t5H7/581gQ=;
 b=Avo++tvl42WFPj5sGVeu0znrgjMmL9kgHqISdvbLwBtqVphYOMm2knaHmzloGW/V4PaIcnroxp3VOqaxv8+VY64kGSgiuWJ8xQSqLT478wanBYHrGS4OWxpPGWZ2Dw+pD/tzI7erLGMgunTvZUWECadVXzo5hzJTUhk1N2i93s6CYv322qtm8cszksJXYrQRc5aUOL6ew3xaQyTLFqs0JWu6Xne/sbz1F+s6V9BjNaSYdqPRP62iVQQS+VDh2J2Qu65v+26XClhqhIK/v7PG8i5K9mtbBDUDbl7JH79szjKVVqt4P4V2qHRW0y/4jFMMm4kFOwJwcOAHsd5RBwj/WA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV0PR11MB945601.namprd11.prod.outlook.com (2603:10b6:408:606::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 11:10:07 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.018; Mon, 14 Dec 2026
 11:10:07 +0000
Date: Mon, 14 Dec 2026 12:10:03 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
Subject: Re: [PATCH 1/7] drm/xe/abi: Add VF2PF_QUERY_BAD_PAGES relay action
 definitions
Message-ID: <20261214111003.y75h4qbodykowgnk@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-2-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211101318.3556727-2-lukasz.laguna@intel.com>
X-ClientProxiedBy: WA2P291CA0011.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d0:1e::23) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV0PR11MB945601:EE_
X-MS-Office365-Filtering-Correlation-Id: a7f78b73-87ef-4841-0678-08df59d2cfd3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|260925021311599003|260925022911599003|260925021911599003|56012099006|261028144727099003|261102123227099003|261009223027099003|261021121427099003|261026140227099003|261026121527099003|261022105027099003|6133799003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: /UjY0rKpDkl7FqiOQ87yJPRWYKk3lZPdmFKndCVFKX25XliweQq0KcUjuwSWW8+YBZZjVztUaK4vda5gfS8m9+L0+6IZGp3mnFiujy8lq4HlhbNiCM3O6+FpL6Lbzcxvv5TIU2rBt07G6R14JOROv2XWznwjBfhzcxctpE8dPNkowVseVYEIhIuzhuMavWj7Lq5nXkqSyND7YNxUHI5Y6rlmYzb7TXckyYW1GUvLco/fVy4/9SI8ppVFYyV3hJb6w/a9h+Y8Fe4eenwsxWQkZyqhpvs3h2LB+6GbM4+IQATUG1iWuOJyvX+d5/3PFyKi3bYhu6LvKII/UglZ7a99t1rbWGSU0KD6MsTuCednf7R4uk2dR1gimB/vrBr6EGQmPIAbMsV4SVJPFo9S6QxZkRKd0TnL1heGWs1YxyV8gRmd2Qqagi/y/4JUcZIFCgMH0mrxFzCv3KDkCIn41WaGNv0OQ1b0+MnopPEhT4Z5QtoLFN4m5PikAzChDbrGg81TyAJgXHNxd+jF45iSIQrO7TKu7lHHn4jdMAn0NehMhOc7PhgTjcwIE26YWYSgDcovvq55oa3XHJ6tAM2KYUR8ZPmy4wUKJbz9b8xGSxuE6dhxUELP3BIDrK93rmLXHN5XtVl/LCoF4BtEDQGV5NtglnGy9HqOb1DOMJSSPr4DPpc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261022105027099003)(6133799003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b3hRR1VoaG9GL3BIS2FrNmdubUdUU3N2ek15NmNCaVZRRi9BV0VpRGx5cFk1?=
 =?utf-8?B?OVFtS2hJa09YK0JKUmg4VWZjdzJHWUVic1BZM0RkOGlGcmppR2p3UFBIK1lI?=
 =?utf-8?B?a05nODBFQzYyckJ0a0JCR1NacktqaXV1cEw3Umo5MEdldHJKRXZ6SEJzVG9T?=
 =?utf-8?B?d0FHcG9yQzRSaWZyOHp3b0VIN3ducjhCakhlbFlVUnVrQ2h0ejZaMzhNWU1a?=
 =?utf-8?B?VFlQbWlsWi9xVS9ncEhjaG1nYm82YmxBbkxIN2gxZ0lFRkFReVBNQWJ1cTFP?=
 =?utf-8?B?VnhrOUJsTlBmeVA0NmVxY3JDcVFLWmVrZjE1dGd6VkR3YWk2elNLUVNDdXFE?=
 =?utf-8?B?U1FQb3UxVkRBdkhYTC9FWmd3WlJYekNMWWhpdXUvWmw5MEFRcTBvWkVFR3c4?=
 =?utf-8?B?em1mVStrM0M5SUVibVJsZkp4T0FoSmNQQ3dITlhrd3dobTJLQnBQMFdPVnNR?=
 =?utf-8?B?Qk9pNVhTSXNPS212TlU4Rm1iYlJVOFlUQzJKTjJjSkxLKzl3STJzeXBFWE05?=
 =?utf-8?B?UXlwaWlDOVJWRm1CTDJsQ2NVT0xnRmtuRWF4SVhqeW4zRUtWWm02ZWozMmhk?=
 =?utf-8?B?Z3FTK3Q4d1pTL1ZSQ2xnQmgvaU5tRnpLMUxoWkFGamlOZlNYV2pBeVB0Y0cr?=
 =?utf-8?B?N3kwVFk1NTVZNFNFZlA4L3o0UU51MzdSOGY1RHFRTGpZYWE5THUrMGQrVjlS?=
 =?utf-8?B?MW9tYkczNlNqWXVsejRPYjY0RWNnU0ZpaklocHc3enVFd3ZuUFNybEFJZ1h2?=
 =?utf-8?B?SXNRUjFveEJLZWJETG02QUxXL0FjTlUwVGNzOVpyYUk1ckxFeFcvZzBaZWVC?=
 =?utf-8?B?NVM1YitseUtYak83V2s1a0k2c0ZiNDNIT3NFVkFyVXdFcThNTGdta2JqYzRI?=
 =?utf-8?B?b2RFbEZEUXAxOFUxRTFUQUFyb1RJclZoREdtcUlSMWFuK2ZtUDJSODRIU2JW?=
 =?utf-8?B?bE55cU82eGNLd2p0MVBCTE1TTWt1SEVFMXBZZm5xRG83dEt5VXFHSlV4NFN2?=
 =?utf-8?B?WE5PVk5acjZwUm96MkdmYzJ6OFhHZ2tGWERDWE44STVxSVpmdXZxUUZENnZP?=
 =?utf-8?B?bm4xeTBEbVBydXk4RXFXdnBSUk5wWUpmYy8yVEdScmlESVdSbHdzeER5dDRZ?=
 =?utf-8?B?QVFBemQ1VStUaDh6TjA3MEJvcGx1QXdXb0xOR0pWVUhHekEwbWZYSVhhOU93?=
 =?utf-8?B?ZUZkWDA2VmNQSEZFdFptWC9PNFFORUQrOXdySkViVkxDNnNvd0h2aG5JMDZp?=
 =?utf-8?B?K2p0dTlseDlTa2M1RGdjd2pCL2g3VlFqSEFnYmhFMXpUckg0ZStZeE5Zcngv?=
 =?utf-8?B?dE5aOThtNVhodTVMOWQrRHZOWkpMbWE3UHpPT2JXY3NtbnJ1U2IvVG1XSFdm?=
 =?utf-8?B?MlBhcnkrSVV5dEdVSGpDVmdMS0RLY0FwTyt4NytiSGNZUSt3YUR0Nkc3WFdM?=
 =?utf-8?B?cVJhVjFDNU1xaFhtbEJabEhIbTZ5eVNTbG1ESVlvM1Jmd3pPSHdhUTZ4WXNS?=
 =?utf-8?B?RG1idURsUW5hNlVhb01iS2tBRVpCYjJNK1FWcWFxRUhtMXFCQ2ViZW5MZzJu?=
 =?utf-8?B?ZWloOGN2UFVSa3F4c2d4V2RjSXhzRFZLaVMyaW8rU3hWWXdZYjEwVy84ZFZ2?=
 =?utf-8?B?Q0UySnI4WWFuNjRyMnhWdHhrdkEwVHVneTZ5UEVxWEhBMFF1MS8xNHh2YnND?=
 =?utf-8?B?WkNtYnludlFrekhsam4rUzQ4U205UHRJYzhtckxOU0tqTnFrVG5ybGxYTzFZ?=
 =?utf-8?B?NytYNForVVJSRGJ2R2JxU2xEa3VSS2ROY0VpMUl2MXlSM1JSWU1LQXhJbDhv?=
 =?utf-8?B?VEEydVdTeGhyT3ZReDc0U2VJdXROMjFxUXk3UGt0K3RMS0VrZ3NVTnU2NDlG?=
 =?utf-8?B?SUhPVndVSDY0OVlEVVJxZWY3bTFNOWdrMGxURkJQY0tEMWdJQVhERExaS1pY?=
 =?utf-8?B?SCtmbE1semlMbjlQUHNDeTlYK1dWelFROSs0ZVJjd3h3NnFPL3NnU0R1dTVS?=
 =?utf-8?B?dVpiRG9YZHBtYm9wS1RFM3pCTlVmcXdUUDFSWEl1anlqajJ2Z0pwWmhvUXky?=
 =?utf-8?B?YzRkNmRoSGw0bkMxY3JPeDJ4dndUSWprY3lKZ3lnakNvN08zOUZQc1Fjd0RI?=
 =?utf-8?B?cXJIMG45RCtkZ1pXbEU5Q0VMTCt5SDNVdWhBRlVlS09rUHBjRU9YVnExUVZP?=
 =?utf-8?B?RTI3WG9LYTY4NUYyamxEOGZGTXNuM1FWdTFmWG51a2pQT0ZvZW1vc0pKS2lz?=
 =?utf-8?B?RHFhcElBVS9YVFFWU1lYNHNpd0xtWjNyQ1p2cFlERjRDckdaZkJvK3dmTVpw?=
 =?utf-8?B?cG42ekI2YVZmTmF5M0k0dnNvQy9hSmpnYXNkWldFZSthWVVtVGNNSnQyOGd3?=
 =?utf-8?Q?J2X2SjuAVA32QrPM=3D?=
X-Exchange-RoutingPolicyChecked: FGXfQ6BVAjhWO0U6jeRKb4ddda8j0ikRMGsI7jsEk28n1jYBkjR5HDAVlDJidcFvIcs2/0Jkb9cUvKnSH7NruSUsAcf6yQpyj5QnV24o55H91BgyzlY1ZGKU13sWmpYUiL5RAy/rNXiSNrqSkRFKSSwN/b72pOsxD3pesSz2q5RSSggd1sFcBoyehG6J88qWgdDucodBiFshSvBc17JxOs9lAyGlzlucjnJCxJSFCSt5qsnmzhkJJiq+wcTfhN8Oc0lEjlis6b9NJiYVvlRE3eTa9ivXgc7AQ6HTQun74AhyDUjr7pLcugr4nK08K6vf8uQBuBiqpoek/Hd8hZrs8A==
X-MS-Exchange-CrossTenant-Network-Message-Id: a7f78b73-87ef-4841-0678-08df59d2cfd3
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 11:10:07.6266 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jAoL1ptJag6SIqyRfa4IfnJpVRc9x6U07W1ISCka98RRVZj9WGWgGLdWxteQ5enicL37mLjKxz4gxzYXPHwVSl4fXoMaRgoZbPim10Mqvs4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB945601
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on pią [2026-gru-11 11:12:32 +0100]:

I wouldn't use the tag drm/xe/abi—I'd use drm/xe/guc instead.

NIT: I would change the order of the patches to make:
drm/xe/vf: Make VF/PF ABI version check public
first


> Add the VF2PF_QUERY_BAD_PAGES relay request, available from VF/PF ABI
> version 1.1, which allows the VF to query the PF for bad pages within
> its provisioned LMEM range on a given tile.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
>  .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 86 +++++++++++++++++++
>  1 file changed, 86 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> index 6c2834613081..52a5357ff2fe 100644
> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
> @@ -34,6 +34,10 @@
>   *
>   *  * `VF2PF_HANDSHAKE`_
>   *  * `VF2PF_QUERY_RUNTIME`_
> + *
> + * The following actions are supported from VF/PF ABI version 1.1:
> + *
> + *  * `VF2PF_QUERY_BAD_PAGES`_
>   */
>  
>  /**
> @@ -174,6 +178,88 @@
>  #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_OFFSETx	GUC_HXG_RESPONSE_MSG_n_DATAn
>  #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_VALUEx	GUC_HXG_RESPONSE_MSG_n_DATAn
>  
> +/**
> + * DOC: VF2PF_QUERY_BAD_PAGES
> + *
> + * This `Relay Message`_ is used by the VF to query bad pages within its
> + * assigned LMEM range for a given tile.
> + *
> + * Bad pages are LMEM pages that were found to be faulty and shall not be used.
> + * The PF driver owns the information about all bad pages and, for the LMEM
> + * range provisioned to the VF, reports them as 0-based page offsets @VF_PFN
> + * within that range, so the VF driver can avoid allocating those pages.
> + * The @VF_PFN is always in 4K page units.
> + *
> + * The VF driver shall use @TILE field to indicate which tile it asks about,
> + * as each tile has its own LMEM range and its own list of bad pages.
> + * The VF driver may only initiate the query sequence and indicate in the @START
> + * field the starting index of the next requested bad page from the list
> + * maintained by the PF driver.
> + *
> + * In the response, the PF driver will return @COUNT bad page PFNs, one per
> + * dword, along with the number of entries that were not included (@REMAINING).
> + * If @REMAINING is non-zero, the VF driver shall send another request with
> + * @START advanced by the number of already received entries.
> + *
> + * The VF driver can use @LIMIT field to limit number of returned entries.
> + * If @LIMIT is unset then PF decides about number of returned entries.
> + *
> + * This message definition is supported from ABI version 1.1.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = **LIMIT** - limit number of returned entries         |
> + *  |   |       | (use zero to not enforce any limits on the response)         |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES` = 0x0200  |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 | 31:28 | DATA1 = **TILE** - index of the tile to query                |

I don't think this tile ID is necessary, because it's the GuC that sends the message that
defines which tile the bad pages affect. In later definitions of ABI, this would have
saved us 1 DWORD

> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA1 = **START** - index of the first requested entry       |
> + *  +---+-------+--------------------------------------------------------------+

If we removed the tileID, we could allocate 32 bits for START


Thanks,
Piotr
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = **COUNT** - number of entries included in response   |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 1 |  31:0 | DATA1 = **REMAINING** - number of remaining entries          |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of bad page [START] (0-based offset |
> + *  |   |       | within the LMEM range assigned to the VF)                    |
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   |       |                                                              |
> + *  +---+-------+--------------------------------------------------------------+
> + *  | n |  31:0 | DATAn = **VF_PFN** - PFN of bad page [START + x]             |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES		0x0200u
> +
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN		2u
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT	GUC_HXG_REQUEST_MSG_0_DATA0
> +#define   VF2PF_QUERY_BAD_PAGES_NO_LIMIT		0u
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_TILE	(0xfu << 28)
> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START	(0xfffffffu << 0)
> +
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN	(GUC_HXG_MSG_MIN_LEN + 1u)
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MAX_LEN	\
> +		(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + VF2PF_QUERY_BAD_PAGES_MAX_COUNT)
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT	GUC_HXG_RESPONSE_MSG_0_DATA0
> +#define   VF2PF_QUERY_BAD_PAGES_MIN_COUNT		0
> +#define   VF2PF_QUERY_BAD_PAGES_MAX_COUNT		\
> +		(GUC_RELAY_MSG_MAX_LEN - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN)
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING	GUC_HXG_RESPONSE_MSG_n_DATAn
> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx	GUC_HXG_RESPONSE_MSG_n_DATAn
> +
>  /**
>   * DOC: GuC Relay Debug Actions
>   *
> -- 
> 2.43.0
> 

-- 
