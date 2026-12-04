Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFAE3606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 00:21:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OTCjgm9G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 991AB10E1A8;
	Fri,  4 Dec 2026 00:21:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DFBD8112CA3
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 00:21:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796343683; x=1827879683;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=T3sTLtnoz7na6r/4p5ddFL1qErPhbirDlCZ9WDJ2D9A=;
 b=OTCjgm9GEHJcYDiawSk1i/FKyDjG8nHZO+/8qDqDR2W3zixYTREBlFO/
 lN3ba4d/DFV/8oyF/ehDZz3fxHgozUSal1/so1gfhkOP+CvY5+uMrfnyL
 zLlK6TOLOUVdCgInS4zGc70oQXdJoBZFgK9JSlw5K3SFeS/3QK9zEyWPq
 izrx1tsEzSugQh7oo+8lkgwdQyUUjS3UEUUWiG75nbVi84rlTyIRnKxG8
 HduEpqFKEdzXRNwzR56A4FTAbF6AWx6lC+v8diKTapD9o23gkSXnM9dHW
 zMkdFdRtoQ1ijjnn31mljhS6ca4LU44HWvn8BC6zY6EHEXFfh6ZCp+kAe w==;
X-CSE-ConnectionGUID: pK/nQvMrRHCsj0XuoAi96Q==
X-CSE-MsgGUID: flbplvitQ0Cb0wVwHLA4BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5241624"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5241624"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 16:21:22 -0800
X-CSE-ConnectionGUID: Je+nIcZzQNmekOMKNSWmCA==
X-CSE-MsgGUID: i2gYh7AhSHiVvMWzFySeCg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14250910"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 16:21:22 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 16:21:21 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 16:21:21 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.69) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 16:21:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=zLoaXg9y1Z/5Oxay7GKACdXlxprWOHbsT6k+d7M7oHPI5rc87tGkezHnPDtz1NrX+r1yifPQvjeJo545VotujGnCQ6+l51pObuTSz1XmBR1MOTnn5cRwszde68VxK6C8Q+XTDrLZibKdprgx/qOkeVesUHzx21pem16s3IfjOk1fVRpgJXNxWIJg1315uNnwS8fFx4If0tdGY5Mac1O7IHuH02JxAqPTa1snYFIrUrYgipY960BW8l989/gw7O9sgQxnDJZYOwYQ7ibZOXVJvp9OG3wYweHKxr7hRAgd9iVVQKIyup57OnUO4bCSjPS8dvWYC/VIVNMC4X0EPRGlCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T3sTLtnoz7na6r/4p5ddFL1qErPhbirDlCZ9WDJ2D9A=;
 b=gN9f7KslODpw/jksIopqIT2hTVCudW2lvZ844mxNh7Z8sBNN9OxPmXjyyOp/XuaGNpZaaxavhEl66RRuMk62jfHgSJfAYxie3Y+j2/rjtgacJSBU/w3nLCbs/krs4dNHfWQJHRRGdq02X6iKCdozjMYncbtX8TCE3uryYA1fUO+1Xo8aSARbciT2HJ/fromH7M0VouleW/HH31Z30fvuBapaW0c4YU1jkoHUVI1wkhqoehVNg6+gJss76UeDGC4w6PnOrJauilXxczpE5b0aXUfP7MkByYXMadklWFYEqTS7NLEd9KrTNjNMKHDj70awe/Ir4nwbrIYQElXPaKP+UQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by CH3PR11MB8519.namprd11.prod.outlook.com (2603:10b6:610:1ba::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Fri, 4 Dec
 2026 00:21:17 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 00:21:17 +0000
Date: Thu, 3 Dec 2026 16:21:14 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <balasubramani.vivekanandan@intel.com>, 
 <gustavo.sousa@intel.com>, <matthew.d.roper@intel.com>,
 <matthew.brost@intel.com>
Subject: Re: [PATCH v2 1/1] drm/xe/eu_stall: Disable TDL clk gating during EU
 stall sampling
Message-ID: <axIHekfmLFB5lvl3@soc-5CG1426VCC.clients.intel.com>
References: <65d5cce4fb7fa8f2ed2b0b3982cf76114050cb1b.1796277820.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <65d5cce4fb7fa8f2ed2b0b3982cf76114050cb1b.1796277820.git.harish.chegondi@intel.com>
X-ClientProxiedBy: BY5PR03CA0002.namprd03.prod.outlook.com
 (2603:10b6:a03:1e0::12) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|CH3PR11MB8519:EE_
X-MS-Office365-Filtering-Correlation-Id: ba765f91-abf5-47a0-5af3-08df519c8349
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|18002099003|22082099003|261009221727099003|10067099003|5023799004|11063799006|56012099006|261102123227099003|261022075727099003|261021135927099003|261021123027099003|261009223027099003|261009220027099003|261009221227099003|261026121527099003|261009223327099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Oalco/9Ugz3C2MOfKHeP2Wu2z4E5o3/mGdBmN6hQJPeibv/8QzwMgBN7OA5PAt4mxhJ5iqidKCng4q3H3tkG+68MMn9g3G9dlajV9SVgYV5fwgEBjqkFn/z/o4USyrbQhM+oXd4KiNjJxLq4hmQRaHJN+saeJ0MZ2TkGcjcJGF0TZM7ywbQbvQAJJldP0witn65vDXSSEgBXHF/2HOp5UBWkbhLprBTplWMEcQ1EL2I5GgbtZ05Y109TPmB2tVLmO07sm30Ynvd+jkxuNuZPjkjPySJTMsO3ZAVg1o43aCyMcnv0x51bJU71LF4vkSihr0Lf4i4ZuRVeqIFH1E8vmKcpllKJQuB/EhAnG7J5CQ/v6LlRtPaIPSTH22BU/bwu5RvxTAXx7aNT2BAntIpH7YHesvL0fDzIrfRc7hUDgHhvfIbsMeXY7BpYYNal/GdOZJjXdEFzulVgKRXLAnjNBYJRGg3mV+4MRgMJGVybDVzGKImK2UoNmSJ5AjY8+baMd7Jd1fWHIPsyqplCckQl1ojr6BMs3X2wshYAUzKL+tqCWauvGb87m/t95q90ziUuO/M3c948nlEpJmA8FgDbzDGDG1KkIv+1eEAJX8DXx4dMTnj90mp10bFgKQ96BNXgbm40oDla4NnH8dxQD+STfQnmfczo0E9Uiu9Xk1oDaBA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(18002099003)(22082099003)(261009221727099003)(10067099003)(5023799004)(11063799006)(56012099006)(261102123227099003)(261022075727099003)(261021135927099003)(261021123027099003)(261009223027099003)(261009220027099003)(261009221227099003)(261026121527099003)(261009223327099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WmhRbnFkeUJTOXB4MGdQeDYwTVlwMm9mR0RZY2VBUklGRGpWcnVIV1BIV0Z4?=
 =?utf-8?B?TXM0OVhXODY2WHRjb0NaQktPYllaNGREVytSSXZGZk0rUXBtVlNWTGVOS3Uz?=
 =?utf-8?B?V0d4ZHpzWVVsRTB2djlQNytITWRoR0FITnRHVnNDTkVvM29vUXh2Nk83VGor?=
 =?utf-8?B?RElLNEN6ZTNmZWtJY20zTW1zS3VXbmIxeUdnMXdqby9odytwbkNULzBBZTkv?=
 =?utf-8?B?UGZhbmxMRFRsL1l6NjBVTEYwT3pNTlNvTGVHalZGL1h5SUloS1FNMUVjNXJy?=
 =?utf-8?B?eUZJYytBU3hIbjlOZFdRMEl3enFVN1k1cjZoSS94N1ZBT1hwbUlIaGtNejdS?=
 =?utf-8?B?cThKSm9sZEp1dkNjVFREcjR2YXJ5M1FFYkFZNUxucHN6TEIxZHhtSGJmNmlv?=
 =?utf-8?B?dTUrUmJKQmdudnJlNFBpM3lIYkMzeGlBYkZaMmtSUUpOUTBRcjE2NG9uUXRQ?=
 =?utf-8?B?Vng0c3M5WXZ3azVKVXFhV3lLRGtIZzFVOUw4SnNnUnNFWmI5OVJjQ1E2S1Bl?=
 =?utf-8?B?ejROai9ramVKZUVqajhnZjF6ZVc3SFNqZmRzcG9COEwwcE94VmdDRU5pT3hU?=
 =?utf-8?B?cENMdmU4NkNvanJ1cGw4QVVTSk1jaHlXTGh5eTBwS0ZJbDZNTzdDcGRuYzl3?=
 =?utf-8?B?Zm9adkUxQmppQnY4M292cmZ3ZENkOXlaSHdyOEZ0OEJaRldvR1hjcGhtVTVG?=
 =?utf-8?B?QTY4ZXE1amV2cElYUWdzRm52K1VMaFBqOEpWMWk3NU0zSlVadWR2RjZnZEpz?=
 =?utf-8?B?WlRJWjV6NlNTV0ZnYWVsb2d2UU5TWVE1T3ozeGh2WFBiZ0piOHVjZHpNOWJJ?=
 =?utf-8?B?UnFSMjRCWWExUjllREtGcUhmaHN2VStOSURqMkhaYmpMWDZNS1Ird1Fqc2Rv?=
 =?utf-8?B?NnJycUxYUkJBNWRKaFlHSUd1WDZWNUs1UTQ4MWxPUTE4aFJNUjd1T3dIdElw?=
 =?utf-8?B?MWZrakRZcGl4b0EyNWM0bU5vWWprTTlJRi93UGdzM2U4WnRlS0hrM3orc2lq?=
 =?utf-8?B?ZktzYUhJYjJLLzhaaXBaUzNTWjZ0VmxUalhjdGVrOFdpOXE3SHp6QnpGQjZ1?=
 =?utf-8?B?empVdk1qOUg5WTZ1QlByWUdINk1mYmkzUmcvODg4SmxrUUhLUGVNQVpRQThq?=
 =?utf-8?B?dDErMTZsM3lrMytDdlRkZ3czU1IwTms2S2lVVlFSMXpsaS9wY0t6Q1hITFIz?=
 =?utf-8?B?aVNicVB3ck9HcElaZFhyQzFzZUhmWHV5dUZhNjJjNitMR3dpV2EzWVFpdm0r?=
 =?utf-8?B?WkNYcHJGaGY2a09IMmUya3FUTXRtTVZqQUM2MUtwcDdhRE5hTkZQWmoreHVt?=
 =?utf-8?B?cWM2bTFab3FBVklWYVpGYnNwSjd1R0JVZGthQktOZ1RyZ2tHNElwVUxMeGtU?=
 =?utf-8?B?SnEvTDUveXZFZFU4TXh1aVJGanBUREVJUFNjZjVtL2VTV1F3WUs3K2dOR2Ri?=
 =?utf-8?B?ZDhiRzFET25lcUhPNkIrWjU4UVU0di96bVNtVkpXQWhLSWRhS2c0RThjdG5G?=
 =?utf-8?B?c09XYnBmMlh3ZFBQWTlwTi8xdTRvQTZUQnVMdWFqR044dng5NHVPSVU1SVMz?=
 =?utf-8?B?Nk9saEJDaHdLQi9zQlVNZjFiSjU2bkZtaFNmZVJjSWs3S1JVVTlmNTdRWi9i?=
 =?utf-8?B?MXVScHdSTXE4TWpsR0FQRzd0UDFCWDN6SVVjVXdIT3FWaTB3UUQ2V3paUTk5?=
 =?utf-8?B?N2RwUWpSTlBLbFZVaUNqNUhhU3pNNnlvYk9RSzgwWGJMcnBaQzZiRmZ6VWdG?=
 =?utf-8?B?WTNRT2NOM00yZXU1THlIU25CdFNHa0d5UGNDaUR6Z3YwR01UWUNzVXZGdXIw?=
 =?utf-8?B?dDJ3MTgycmxRR0M2VWFjNmpNTnVLRU45Q2FCOG9mN3pLWTNqSkJyamV3a0xR?=
 =?utf-8?B?bCtDazVza09uQm1LVlhuc1p2TzdpdWk2YlQxQXdpSWRUWE90dUZFQmxSMjlp?=
 =?utf-8?B?dEhTd0ozQ2h0cnMwemIraVFEMCtrV3pINVZQYWwyditYZVhhUDVWTGJRQmRr?=
 =?utf-8?B?cVhwVHdzdk4wdzZnS0VCNjNCWEltVVV0THRBQ0tPaDk1WHRuc29pN3BVTTZt?=
 =?utf-8?B?K3JFdUdTdG9YSGxUVXVlTTVFZUtiK2ZNUityQXRUSTJEWkl2Vm9rZ2NDeUVW?=
 =?utf-8?B?YytZck8xRXlZeHdMWkhocmlKbWpJWWZnNjFlM2lDRUlTdFVMbS9FZFdybSsx?=
 =?utf-8?B?dXlOcVdSYm5PVHBXRkJJNmxnTElkVU1zZmRHWDhJeXIrMG02MkhvbGhTY0VV?=
 =?utf-8?B?V0Z0ZzJWNGFzeTlYQXBjV0IxQW12OXZZNnNQaVl2NjNObGRsT254Mm9xN2py?=
 =?utf-8?B?WjFITWlsZGJKOWJ5aTR4aW96Qzd0eUtSV0JEbVl4dWlsejcvU2xyeTR6cEhm?=
 =?utf-8?Q?gEEusWyDnwVgXYvE=3D?=
X-Exchange-RoutingPolicyChecked: LPN+dhI6I1whjX4Z5AcaYvut4ZgqCNllUmLI4lJrZjIEstLQeMAIHC25Vs19/4qtIgFXN4qZyN8Bjyg7HyX/rtwRwsTpjrbwOnK17q46cWGoOBplcgOxswbwtf7TD1RF6kQHgA1dsvz7uEYPo2CCC2ICIWF5qb0+OTyB4ptWHMm8IBSfGEJJv2o3dRSf0TGAE1ceb3LdB/o9Os8aOO5tPj199pcFJIC9J4OBCJt20398Ada08kcbAlfFL73SsIpYPM1F+ibf2ZY+nT33vwSRsB6M0OT22TeLC2PsplinNkKavVmWMgEmrDGEy1L54PbqtO+IJCQGMWA91WT+JLExlQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ba765f91-abf5-47a0-5af3-08df519c8349
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 00:21:17.2222 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fKLGnUgBfYvf3FpCExt1I6KhQpcXDDRn0ojbPO9uVP6KUCFfxmYmB24oGOrrZoxM03lzPir4A3i6bDEyoSQaB99yC1wancRHx5PLCkcKqks=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8519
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 02, 2026 at 10:06:17PM -0800, Harish Chegondi wrote:
>As per the recent BSpec update, disable TDL clock gating during
>EU stall sampling.

nit: I would reword it as below

BSpec recently included a missing programming note for EU stall.
As per the update, disable TDL clock gating during EU stall sampling.

>
>Bspec: 60997
>Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>---
>v2: Disable clock gating for all GPUs, not just CRI

You also need a fixes tag to the commit that introduced EU stall, since 
this is applicable to all platforms.

>
> drivers/gpu/drm/xe/regs/xe_gt_regs.h |  1 +
> drivers/gpu/drm/xe/xe_eu_stall.c     | 11 +++++++++++
> 2 files changed, 12 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/regs/xe_gt_regs.h b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
>index 06d45b1f2218..973901feb09c 100644
>--- a/drivers/gpu/drm/xe/regs/xe_gt_regs.h
>+++ b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
>@@ -378,6 +378,7 @@
>
> #define SUBSLICE_UNIT_LEVEL_CLKGATE2		XE_REG_MCR(0x9528)
> #define   CPSSUNIT_CLKGATE_DIS			REG_BIT(9)
>+#define   TDLUNIT_CLKGATE_DIS			REG_BIT(0)
>
> #define SSMCGCTL9530				XE_REG_MCR(0x9530)
> #define   RTFUNIT_CLKGATE_DIS			REG_BIT(18)
>diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
>index c918fe3851c4..c384a95f4c88 100644
>--- a/drivers/gpu/drm/xe/xe_eu_stall.c
>+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
>@@ -719,6 +719,11 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
> 		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
> 					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
>
>+	/* Disable TDL clock gating */
>+	reg_value = xe_gt_mcr_unicast_read_any(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2);
>+	reg_value |= TDLUNIT_CLKGATE_DIS;
>+	xe_gt_mcr_multicast_write(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, reg_value);

I think you should introduce a new helper in xe_gt_mcr.c that will do
this read-modify-write (RMW) and wrap that in mcr_lock/mcr_unlock
otherwise you could run into races with anyone else touching this 
register.

The helper should be along the lines of other helpers in that file that 
utilize underlying primitives.

Adding Matt Roper/Matt Brost to confirm if it's okay to add a new helper 
in xe_gt_mcr.c.

Thanks,
Umesh
>+
> 	for_each_dss_steering(xecore, gt, group, instance) {
> 		write_ptr_reg = xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, group, instance);
> 		/* Clear any drop bits set and not cleared in the previous session. */
>@@ -864,6 +869,7 @@ static int xe_eu_stall_enable_locked(struct xe_eu_stall_data_stream *stream)
> static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
> {
> 	struct xe_gt *gt = stream->gt;
>+	u32 reg_value;
> 	int ret = 0;
>
> 	if (!stream->enabled)
>@@ -875,6 +881,11 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
>
> 	cancel_delayed_work_sync(&stream->buf_poll_work);
>
>+	/* Enable TDL clock gating */
>+	reg_value = xe_gt_mcr_unicast_read_any(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2);
>+	reg_value &= ~TDLUNIT_CLKGATE_DIS;
>+	xe_gt_mcr_multicast_write(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, reg_value);
>+
> 	if (XE_GT_WA(gt, 22016596838))
> 		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
> 					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
>-- 
>2.43.0
>
