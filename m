Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4133606A326
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 06:13:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V/7YYeiT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F7A210E1E7;
	Mon,  7 Dec 2026 06:13:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C9A610E1E7
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 06:13:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796623986; x=1828159986;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=c9czA4sY6v5OXbbBTmN8Ujn/zP2DZRFOlF3r/N/v/cc=;
 b=V/7YYeiTU7+G/dh/9gxW/mucsUAcSvCxH7HujmtrqqCSb4xcP9hWZ7a2
 9wMKZNG5CVVY3c1v4Tt4WymSnEIl8tpULX98FGQ4DgDOkrBz9EULTrbyp
 itTbHbdiQUu1hCdhHRs0okY+1JGn1dSWKmxCS2BiXxmJitshzeoXL3Q5f
 V6Q+Ok/G1XLXkKswyAmi7OWHZCdNRte3SD9acozcvMQL+fr3bNs7/Sgob
 lEH4fBnHBym8ZsGHvi2wVn8Dm71rV2i1M2TyvtbMwsJb7UkTuw8w6oYKZ
 oISmkZvKvoEk0pyzcnThJauK/nWgVYB613pdh6MvBTkFUDN/V4L6/Hlm0 A==;
X-CSE-ConnectionGUID: bHSnJv3SRmmfShmUGPwB4g==
X-CSE-MsgGUID: 1hSqLnOwRHysMKhlX+18Gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5528219"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5528219"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 22:13:06 -0800
X-CSE-ConnectionGUID: SW+gotxbQRiYQEG4VXrpTg==
X-CSE-MsgGUID: kThJcoHDS4iSX9fswldBQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14823128"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 22:13:05 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 22:13:04 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 22:13:04 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.65) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 22:13:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kJkWU/j0l58a1x6Bp7gd+VNtcFs2fQGJj87lSIh//jNYE4y1GUpuNK/G8ZiZ21whNkQS6CZ8wxbDVxg20a7BAxQNf6aVfy6vXEh/eJ8ldq9Ah97eZzwX0F/g+3mPdq81l7QIqItJyAc4pOlO2rqzC7fA52JspqlnRpq2PRxRvQV/uxwVgtXI7nXr4C7EUMv9mpmCzXG1DqsQ8X0Yw9rlP4DG7ol8lR3JM3Q/Bw+nP2Mlbd5cvONL6xf11hp7d3mhoVxM2p4hjYN6WsN9G2IcQ0hvB2TYGGxFsDxh43vGpf+3O/KXWp7/Nnaxa5mhPNiMiz7IynP5WFfnogUEYlt5Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c9czA4sY6v5OXbbBTmN8Ujn/zP2DZRFOlF3r/N/v/cc=;
 b=xwAz3XojqTl52pKm69oZzOBj250Tr1V4x747jgiyoWAsgMcIwK73aBnb5Vo4WRYjWxbtmeAS5OdbvBSB22XoTkX+iXDHfdfWp9kdST7rNcWi/CShA6Cnuz8gScxYJi5QkYF4yop6lLhuYygYCHDk/rNJD947vwAil2gOZiDmU6JfLV2YhCyJRFTON9DbVhBuYVoK/KmK1OvOvFfXzkiV1axJcNk5DyEV7JJ4TzxXTwu2lcnxoPQdOIZzLKDWTr1BFn/mtoO257qtq/01NEf0ONkAoSstA/tszszRKsXuockxVu8CYFnQWCn8F1Jw1KVmHs5YTteN8akj0rXPnTYoeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 CHXPR11MB9626.namprd11.prod.outlook.com (2603:10b6:610:2fa::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 06:13:03 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:13:02 +0000
Message-ID: <f38dda68-49e7-475a-a68b-405ceaa4410f@intel.com>
Date: Mon, 7 Dec 2026 11:42:54 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 2/2] drm/xe/ras: Wedge device if page offline list is
 full at probe
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, Soham Purkait
 <soham.purkait@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <badal.nilawar@intel.com>,
 <raag.jadav@intel.com>
References: <20261203131610.1375755-4-soham.purkait@intel.com>
 <20261203131610.1375755-6-soham.purkait@intel.com>
 <axGGRY3qxNzwtLmz@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <axGGRY3qxNzwtLmz@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0102.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:af::18) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|CHXPR11MB9626:EE_
X-MS-Office365-Filtering-Correlation-Id: 4dfd6933-ae70-4e67-bbeb-08df5429260e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|10067099003|261028144727099003|56012099006|261021121427099003|261022075727099003|261009223027099003|261022105027099003|261026140227099003|261026121527099003|261102123227099003|22082099003|18002099003|4143699003|5023799004|11063799006;
X-Microsoft-Antispam-Message-Info: Uzsrh9gVBoVgO0KITd9VLQ4MUHN8iX+nUt1zAF41d5o+VWRSSj9x3vbVFgKsGT/3Qbn9sx3Ko3QaTTZcYeFZ1Vn/PeJx8OwPzlM3+ocvOciI/SRkd5E/s999yWKviQRreqXyfoLqsyCPpI0EO15LuAzsBS5UX2nRAm3aGKkjk393URJBP0RBJDxx7/LIcZTYtmy+adCw6VYxy3/2n8wpWRearRH04DBv/DoOnZkukiYlKHAPH3udyw+pWmFhzyutVVZzSXZ9X9aciuf8wChnp3TTNUe2AUp5Ql3WGwUPoKCx6/QDmoIUoIVSjtnRByrIA5eEP/DLvcOHWdWKEnSnM4351HdnR1JpTTA5alwBndJAT/us53KfsrK1AXmWRnGOgpsMUNsZ0KLOz4I3pQXu7NR5MVv+m8J9OvoNX2WAO93e4zjuuLKr1vNsQkEhKPYgzx5zVEcgdQ+1lyBRCOiH+YGHD6xn55GnMsQoqA68xTlqILdFQeQyWXp2b/GYELY2L4P0eDBwOle9KJ9i0UoVUlMMuwdy1knDGqMG2xmHjsCgpWzEpc6OXtH6Qv2fJLbIIkzLngkLePn/R5oHT/pFdOGLTVKFMguSLUcowEPooqm/6hhzimCiDmz6bLyLzbHet7OtcCEe4q8+lxl78ydbZlHmeijabWyFc0fYO6XaPU0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(10067099003)(261028144727099003)(56012099006)(261021121427099003)(261022075727099003)(261009223027099003)(261022105027099003)(261026140227099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(4143699003)(5023799004)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eld0UU42dHdXVXdOTjF0cmJmbWpIdlB3NnFZMi9rWW1ONjhsNlFqRnljQ0tS?=
 =?utf-8?B?WHkxenVpNzRaT2psTGllUWxscG1lYVdLQWM2OENPZkJlZEFoYkhwR3VJb0lx?=
 =?utf-8?B?ZjlXcUVBY0xqbG5XM0J6VEFrcnpmdWlEdmQwbnFjRm9XTHB6NFgralptdVFM?=
 =?utf-8?B?bTVaM2VERkdiL1Exdkd0YTBrOUFDOTlyTkJaaEZCaTg1ZFpJbDUxcHcyTzhM?=
 =?utf-8?B?cDRqVUUraC80RDBpSHlDZ3UxL1VIUlFoQ1A4YlgzR2lLT0xCZTFpeHgrcExo?=
 =?utf-8?B?OXJlbXN5VTJTUkxycnNaK1M1RFhscUp3L1VzZFJRU2hsNVlFa0pyaW95ZWxZ?=
 =?utf-8?B?MHVxK085ZHp5aWorSGNicWExWVVDSytEVEx2MzFxYk1YRmlaYnRXc3NuMzIy?=
 =?utf-8?B?eTFIektnVjJlVWJCUkRNYWIwNHkvRnloWmlKZXJySWE0T3dBVldHdEp0bEhF?=
 =?utf-8?B?Zlh1b05zU3lROWJ0SHZoSndxNnN3eklJSzRwM1ArNzlrZGxEMzUxUHhCWGhy?=
 =?utf-8?B?UjBpZW5JOWZiUU9wK2laK1ZRc2ZGbjF2TUhlTHZ4MUlZYzV4UjRpazVvTWRz?=
 =?utf-8?B?TlAva2cvaXBtU2JhNCtMbVQrdVAwY1F5dTBPV2lCa29nQTErS0w1SHJzOEkz?=
 =?utf-8?B?RzlvRExkMWFUZ0ZVQ1JnNDBCNVNwclVpd0NBNkQ2a2ZqeTZrVG1vQThCSi9G?=
 =?utf-8?B?RE5VcXQrL2wzQVlPV3pEOW9tKytxS2l4bzFRSEp0Q0lad2p6N3Rib2lZVndE?=
 =?utf-8?B?THordnVLUWJpY0FKd2JMTmg1SzI1WTJ5d3VJU2doVVh0V2N3SFhxcnZXVCs0?=
 =?utf-8?B?M2d3cEVBSUZ5aVBiNFAyeE1uK2ZROHRrNWMvWDhZZitlWWhBZTVmQ1h6Z2tP?=
 =?utf-8?B?SXlDbFZBNE1McjcrTGNQUXpDbkthZTkzd2JHWWMvaVdtTjlFNEM4ZGNqcEUz?=
 =?utf-8?B?dHBwaS9hbmk0VFl3L1o2aXFQM2dKRlpnZExaYXkwMzU3U0N0cWZJU0laV3dM?=
 =?utf-8?B?bkpTYWlZMzAvTkZjQTdoVHQvUTJpU0ZZdU05Yk5IcTZOUWtPMGFiN1dIeSt2?=
 =?utf-8?B?c3d2QXQyQ21qcUdwckV4cnRnSU11cnNGZ1NUYXhVUUNoNkJmZmhyelVzUTZH?=
 =?utf-8?B?c3FxaXRBMWxUQmx3Q2JhR0JmVmk2TnpIQmdtc0hMU1J3TDBEZTNVWmxteUNR?=
 =?utf-8?B?NjRpSFZLbGNzUGZvYzkydml3SktuOHFEd2FkUnFXS0FkZFIybW9SUkhQbWRL?=
 =?utf-8?B?OTdRS1BRUmFoemc3T3N5TEVzYk5FWUZZUE95WkZUbmliVG1CdkZ4Ri9MaGhZ?=
 =?utf-8?B?MDdBR0JjTWhLS1pFckZxREpCUDEzeVl0b3hOLy9jQW1VUkVSM1ZvSHpNN3BW?=
 =?utf-8?B?bGszeTFxT3Azekp1REowK1F6U010TVd4RDk1c0Jzc3NCK3c1dm9IU0lRSVZK?=
 =?utf-8?B?NU1nQUV2SlNoSnRuTlZzZGNsK0FuYWRBWFJyT2JsWjQvOUFJNkR0anJucWxB?=
 =?utf-8?B?MDNpbS8xdWJIR2hWRG9YSGU3NnNoaTMxbnMyVFhzdXFGVWNJWDVlNkFTbm55?=
 =?utf-8?B?QmZzV3huaVhHcEt0QVlxOU45MnJLYlk2VTFDU3ZsL2F1MXJZSmc2ZmRzekFX?=
 =?utf-8?B?QlhYT1FwL09LRW13UEFmWWF4S21YWjNSNGowbnYzNVFIb1o1RWlma2ZEVS9k?=
 =?utf-8?B?Mm0wZkxtc3FxUHAwRUxaSzdyZ080T2wya0RaanBlVWNHelVhM3dNaUpWRDhX?=
 =?utf-8?B?Uld0Y3FuckZpUFBpTFI5R2NHVVR1M1gvcm5lek5TOEJkMjRiUCs1RzJTNlRL?=
 =?utf-8?B?SlpuYmlpYXFHWmFGY1dzNmtkTC9iUktIQ2RxVlJHQmRsUVAwZ2gyNDM3UFVh?=
 =?utf-8?B?a1ozc05HV0JPMXBlcGl5TWUzaWRMTUdSOHFXYXY4dEkvS0VBTXZyRHR5K2VK?=
 =?utf-8?B?OUpJUXA1ZnBEVElXRUxBVkMxaXVlK2RDRTJnckNCWldCbmlSR0Rwb2tzelkx?=
 =?utf-8?B?YktxOGFxeHhFL2t3NHQyaUw3eS9EWkRHQ3MraGhqdldPU1htSGdCYVV2ekNz?=
 =?utf-8?B?eEZhSjh6Zjl4cjZFY1YwSWNlbDU0bWlWUlNvNG91ZVE0MExZVmU4SXRIblFK?=
 =?utf-8?B?SWxJZkFvRk5ZQ2J5aFcxcC81dGp0WXZ4TzNPNTFueVppQXZXa0JMWXBNT3Nr?=
 =?utf-8?B?cklhNm9yMTQrWUpYL1RTNHoxMitiTE5FM2Mwbm5YbWhuS2d4TWMxYUJQQmd6?=
 =?utf-8?B?ZmZNQ0VKUUhuQmZVTno3NStBUU9DMTJMNFZBeGRWNTl5K0Z2VDBLSHNvL2Zh?=
 =?utf-8?B?T0V1TGRyRHJPdFE5YWJ0SUY3QzIwRVRGL1gvclhTaGI5OS9pMHBIZz09?=
X-Exchange-RoutingPolicyChecked: jVaGdxIts5Bld5Ip10tA0fe23gpx2cYJCUOm/JnqP6paj0s23Dth/7JAHmN45gxcnnPJBhV6NXh0NuPMYMZTEUsMb8lJtXEFoLsLXdk6gAD/DqvoFwlH5xaIeq5iA2W7qf1mszyn9GjE7J5HX9tnbYZcJVjppfW4PGSHEt+j07DFNScBp1/Im2XkfJid52BDqDUCNR5GQQbgBOgWa3VqhXrJfyQVOXZEyEP47awTwIWaM1vb5ih4MySrcvDKR5Y2U3YAzKY2qasTbCPhhftR1h8DM1N/NVWLk7vPqqHvRWhg2SdjBECdBaJoCyli/y2IZzKvpx9/GZq3zA68P+Jv2A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4dfd6933-ae70-4e67-bbeb-08df5429260e
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:13:02.3760 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kASbDdY6mNQmbz6KuDNGSQ6RTTyWSYBQpMMomANlur22+ZNgbiSnvRb4zjksHV+eTQM5Gf3Yik5hmKW+Eos5tw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHXPR11MB9626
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


On 03-12-2026 20:39, Rodrigo Vivi wrote:
> On Thu, Dec 03, 2026 at 06:46:13PM +0530, Soham Purkait wrote:
>> During probe, the driver reads the permanently offlined pages from the
>> firmware's offline list. If the list has reached its maximum number of
>> entries, the firmware cannot offline any more pages, so further memory
>> errors cannot be contained by page offlining.
>>
>> Wedge the device with an unknown recovery method and fail probe in
>> this case, as manual intervention is required.
>>
>> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
>> ---
>> v1:
>>   - Add consistent dmesg. (Riana)
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
>>   1 file changed, 8 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index a934ba7f66d8..8b1c2777adb5 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -467,6 +467,11 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>>   			return;
>>   		}
>>   	} while (common->additional_data);
>> +
>> +	if (!xe_wedged(xe) && list_req && state->max_pages && total_pages >= state->max_pages) {
>> +		xe_err(xe, "[RAS]: page offline list is full\n");
>> +		xe_wedge_declare(xe, 0);
>> +	}

Why are we processing the errors if total pages >= max pages.
Please add this check inside loop.


>>   }
>>   
>>   /*
>> @@ -1538,5 +1543,8 @@ int xe_ras_init(struct xe_device *xe)
>>   	if (ret)
>>   		return ret;
>>   
>> +	if (xe_wedged(xe))
>> +		return -ECANCELED;
> Wedging and then failing the probe don't go together. A wedged device
> is supposed to stay bound, so userspace gets the uevent. Here we unbind
> right away, and the uevent is sent before the device is even
> registered.

We do want to notify userspace for this error. If the firmware flash is 
full, the page offline queue and the error
processing that follow can report faulty pages.  We would not be able to 
offline those pages in firmware,
so the KMD and firmware page lists would go out of sync.

Riana

>
> But do we need to wedge at probe at all? The device works fine; a full
> list only means that a future error can't be offlined. I'd just report
> it at probe, and let 1/2 wedge when an error actually comes and we
> can't offline the page.
>
> Also, nothing to do here if page offlining is disabled via configfs.
>
>> +
>>   	return xe_cper_sysfs_init(xe);
>>   }
>> -- 
>> 2.43.0
>>
