Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 314EC606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 22:43:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QDFjLLmo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E60FA10E56D;
	Fri, 18 Dec 2026 22:43:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 79B9C10E56D
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 22:43:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797633800; x=1829169800;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=jVjt3+FE/CwxYWTooQU7XFv3khXM+Nsg3vex7bttvL4=;
 b=QDFjLLmo7oBUqdH6KZNgXn7r6b1BSo/tr2be6LzhjIwkm3KQPJZG6EjG
 CxPGXz1D2orlApR4b5teHJFSKvXIlJoQJ+ho/8VzU2wODJsWdyYvB7ny/
 CoiGDP+EZF4+oFu7L2purnfcBecbbpOd/MS8CsFrIqtRNDO8c1TU3UW3t
 mzaoBrS5DKCtW16LJjYf6lCejZGyrxJhxWrPES5H9yW4zqEBPRwujMn7A
 JRAhLPAnyxBqmEMtp9sGcE064jsp1olJhmANxeiiwcOMl4xWW308EvMgo
 a1ZkkVxTsil/4w1I4azPqDZKEpzuArVC/JMUK9hZhtHbgZeyhd+XQoTao w==;
X-CSE-ConnectionGUID: q8XlJHmoRnKbZATRHK2y9A==
X-CSE-MsgGUID: L2ZPa8GqQ/KVssv+65AlGg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6848608"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6848608"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:43:19 -0800
X-CSE-ConnectionGUID: mZFOmieWTgm1bDdPkO91DA==
X-CSE-MsgGUID: EhpGCrTMQSaHLk5HvuLExQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="9668973"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:43:19 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:43:18 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 14:43:18 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.64) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:43:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wePbyNYfHKIgiqKiJ/0C15996MxiH7DsJJAlbpIyYlAXjTOq2k4l5KosvvD/iOpj8Ki0PH+P4KIS3jLG01n+aAOJLJEjzdZV/d2s0gfbpmdEW8MZB9saucreQCisi7DLdEkYc1dnHI3fvQeLU7Xq2Hc6GWFlCjlHe9faUaPEe5UY7ICDLA1woIkBe0fwvWffsudLVYpKaD+gwukQM2MYUTay5Fxt3FP/Kj3+BLhrpS/1DNnMYb4D/Dy2aiO77sln4PlcW9ksa3/9XQgApLYL8pDYOOQzPe+PDqoImWkFM+1TB7KR83IOArsUKqZbR7S2iP5n9xDCTYPlDb2UBZYQyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jVjt3+FE/CwxYWTooQU7XFv3khXM+Nsg3vex7bttvL4=;
 b=AjCl8fNhNnxjPxLUMXO2m3UhLfXl6qJuoRiGZOkmPxUSrlHb8AvJcQMSkqifKG5xypN8BRlCysAbG2VG2I8t+VbYwUB/KU67nNnGQt53IA8W7Mtrf0BpThyYDYJ2Oj22A9YTkqF2HJQgfN4EuAS3iFqv/ckRHGFJNDVFLYoRoyaNSWUXcvt/hZKMMBv6NzyNTxUqHKUHr8v81a6VOmh2UnLL1x/7jo2cRMs2Si4intqMQAvGkIwCKJov+qYzmjk8ZAlR6km6fKSzIV8DdV8PKfVpxqXJ2bu5j5gjsN6PAhsrsfG1vzbsvZjWc7kTeRacT1E1qBC8aKKyJyg95ZCajw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by SA7PR11MB9593.namprd11.prod.outlook.com (2603:10b6:806:4cf::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:43:09 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 22:43:09 +0000
Date: Fri, 18 Dec 2026 14:43:06 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <matthew.d.roper@intel.com>,
 <sujaritha.sundaresan@intel.com>
Subject: Re: [PATCH 3/5] drm/xe/eu_stall: Apply and revert EU stall
 workarounds in open and close
Message-ID: <ayW2+qaTxU9/ji4/@soc-5CG1426VCC.clients.intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
 <ca300994ff0dda6555247a261b5ab3d8824f39d2.1797621892.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <ca300994ff0dda6555247a261b5ab3d8824f39d2.1797621892.git.harish.chegondi@intel.com>
X-ClientProxiedBy: MW4PR03CA0198.namprd03.prod.outlook.com
 (2603:10b6:303:b8::23) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|SA7PR11MB9593:EE_
X-MS-Office365-Filtering-Correlation-Id: ff6bfc65-2fb4-42f7-6763-08df5d5849dc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|56012099006|4143699003|11063799006|6133799003|18002099003|22082099003|260925021911599003|261009221727099003|260925021311599003|261021123027099003|260925022911599003|261021121427099003|261021135927099003|261102123227099003|261022105027099003|261009223027099003|261009220027099003|261026121527099003|261026140227099003|261009221227099003|261009223327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: mHYQhxdXh8iJBkbRGecttjMjfcWbLpjSxDyCao+tdC5AZyIedw04Wfy6qM9myYCAgm9uZkdihS9T8Y+vPQvhS8AkFwVsgExJ3Tl9XWaFX7Wfxk/33H7eENM1yeEGFGS67GLMFKgbus05IT7D3PkYMKXSQKVF3IfIMTO3cW69VqQT3w6PwENtFszzqnLvOozakF65iMW3uG5W0y7AZVFUAJfAB7+bb8boBsBWJhnzaoRI4ITlaqSJ+VvsO1k308/4SarM2SFENNpp2e1yeZMI95ZO8Fgegk+Yj6PEacF91AJRgVKxFB9f6SUDgu1sP7siiSHOwq3x0wU7QpzB41P48X434Gxpw8aMIdu6c0exC3tcKkBPeETlBKr3OS6l2613XUldTCN+F2eaMZI5IMCaad8L9p12ONiyPDRljggTMy5xlQstpx43eY/gEgith9/YDJIX++RU7BRWC2LmGM6jpsOEQn58wXaeMvwgZvXvjxm60VsKOS9SAMKqxgeEGCNz4VdUz+iGAph6derUTp5v/L0eh3k5iFtHKWVfFQcGzSMqWwJ28QhLI+CL/lPyxFg4g4Ko+KLiKLVAs5aAvTJVEBUjk5smdLImu2sdBNfnBMTd6kvgmNEktz4VAC90Omut22iin7jvs/SXkbcJ1IOWQay0ymblYIdPVgBOX2Fq34M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(56012099006)(4143699003)(11063799006)(6133799003)(18002099003)(22082099003)(260925021911599003)(261009221727099003)(260925021311599003)(261021123027099003)(260925022911599003)(261021121427099003)(261021135927099003)(261102123227099003)(261022105027099003)(261009223027099003)(261009220027099003)(261026121527099003)(261026140227099003)(261009221227099003)(261009223327099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?b29yUWVmVnFvVUdIUGY2b3N1OHQvb1dhUGRVZ09SQTBQeDAxMGQ4ZG81d09w?=
 =?utf-8?B?SnQ4ejZzcE9wMGtmNUJsSDRlU1dwdUFCQ0NDUUpoY3QyZlUvYWZ3U2J0eFZW?=
 =?utf-8?B?RCtUdFBPWUVzaFV2aUdJZzlvSkEwOWtKbndTSGtEYzZEdkhqUmV5dEplWndK?=
 =?utf-8?B?RkpBdGZDeGdUaDYzaWNjMVRUV28zVWxHUGRmb0F5bmZ5T3NqbEcyOEV3U01v?=
 =?utf-8?B?OTJydXlRZFRBaUp2b3lpakxtcXFEZ3ZLOWlmcE5veWZoTjFMUTUwL3FtaTUz?=
 =?utf-8?B?b2NGYVBudUZKOENhbVQxNExhdllDUGNSTkJ4aDhieG1WK3dlOFozS2tDL1Jv?=
 =?utf-8?B?bG9MQUpGUHRTVlBlRGtQV3g1Y1B5RjNtdHlkdDVwTDQxTGRxVnYrUmMvazNE?=
 =?utf-8?B?SEtLREhTV245WWhUQTQyV2UrRkRZdXozYlpVaFVETmV2ajNXVTk4dllRVlJ1?=
 =?utf-8?B?WWRDbzdJNmdjSUFPWU5qR0FoSldGU01lWmNaR0ZyU2o2eHc2Q3drQUcwVEtY?=
 =?utf-8?B?QVg5QlFTdzhEd2k4RFIzZTJnejlzTVNCd3JhU2p2Z1dPaS84Q2ozbmdKM29V?=
 =?utf-8?B?ODZXaUkxS1VZc2o5SE41bnFQamoyd3FpN29aL1Nha1J4YVpPR1AzYTdNaUdj?=
 =?utf-8?B?Y1p1SFhhVE9kb2ROcW9oRUs0b28vcml0Znk3N0ZBYmxRQy8rRDNKeHBBdkZr?=
 =?utf-8?B?NTRtdWwxbmRhOURYTG13M0Zza0h5bDNqZklkWUFMSXFrZElzcWsxYmhJaXZw?=
 =?utf-8?B?K2VNMVpVZUNIOFBjLzRWMjNRVmdhN3FrVWZpakdCVEhUR285YVBQU1dSUXpN?=
 =?utf-8?B?eUZzU0ZGOXpybG5LYnAxN3MvVTVaKzNGTjFRSHpSUXpOdlNwcGo2TUNNRU1x?=
 =?utf-8?B?SENybWxFUktSZ3FNNk80NHhLbzUwWjYveVFva1FKcTN0RTYreENVUmllV1lM?=
 =?utf-8?B?WlJzM1BnNTRObHhIdTAxK3R3d0I4MFBIeW9CbFpqVUtVL0NLVmxaOThuaHg0?=
 =?utf-8?B?YXpnOVp1Q2k5QXQrMkEwbmk1eWw0aGZKNm9vQ29MbGVnZGoraGJOWDc0WVAv?=
 =?utf-8?B?WjF3Umh3MXpKNU1BTXJLM1c2dzNLY3pTRkVZNzl5bTE2bjZMVUoyRW5ydUVa?=
 =?utf-8?B?Y0thNjQ5VHRjTHdqTitSQUVVcyt6dVRLNkxYNGkwUXJlU2Z1UU11RlRzTmtu?=
 =?utf-8?B?dHBxVCtxQlVSdk9tMkh1dXpuQVlydkRIbjU4Qm1kUy9VNmdkejRkN3VlZXM3?=
 =?utf-8?B?OHg5U1prcnFjYUROR0MzZnpwOTVFdnVkQjJqajYyMU1ZWU1CUVVQWE1sQUlt?=
 =?utf-8?B?VkF6bS9RUEJabnJqVnM2UlBUOEsrNlFLYmc3bTNlNEMwaVlDbUEzaXZqaTVY?=
 =?utf-8?B?Si9HckpWb1ZsUW10dExBZ0Q2OFBFU1ZRQ3llRVVCVjFZL1FEM1NiYlBLM3dQ?=
 =?utf-8?B?YmhyVE5MVUw2WUJCWVNScXo2OU1UNzRlT2UzbS9FUDNVd29rQVM3dGZOS0xz?=
 =?utf-8?B?S2lGbkx4NGNoUTNQVmF0K1Z1cnVMY2lmRDd3R3p2bUwzdWdjbkRDeGxvazlN?=
 =?utf-8?B?NTdrb2tWT0lGa01FYUE0bzgwakJJVWFzeWM4Q2VJdGZVTGpnMUVqSW1HaHVS?=
 =?utf-8?B?VlRvMjFPYURFNXh5RGdzZWVuMXUxd0ZyVEVDeUFCdGVXNFQ2T1lZT3VGVmlR?=
 =?utf-8?B?dWJlMkhCY0w1L2YzalQwUWUwS0pXLzhNbDE4bDAzRmxCMmxRcUFuOW5uNVcr?=
 =?utf-8?B?aFdtNzNHWkhrU2ZmVVdRYnAySkd6aC9zSDZUZ3R1ZXloWktrMFVFcW1MRGYw?=
 =?utf-8?B?U05ISUc1b2VmUlB2T1Z5YVQwM0JzMmk1aEVvaTZJaGpLSHlaQlJGc0p4WnBi?=
 =?utf-8?B?Yy9yMEdDTjVqY1R4Z0NGQnlVSktjVG5LTEFlbHpsSWYySW1mSWtUSS9GbUxq?=
 =?utf-8?B?YWRTNHhMT1NJa28veVE4REI5dGZIWExSaHhVZGllUGRyb0wweUZlR0tpMnow?=
 =?utf-8?B?MWhNLzVPVmlPODR4d2tUNkJ1QWQwSXBORERQYnhRLzNvbkJ2VnBMTmwrNXVB?=
 =?utf-8?B?bFBIdVdyNzVHSkc2YTdzdENBZXJFcXc1cGorM0poaWRYVXU1UVJySktscE84?=
 =?utf-8?B?UnlOT2tTeEwyWnJ0Zy9SNFBtc3hLNzJrdTdRRWZXM1VaQWlVbHkyV3poeEZv?=
 =?utf-8?B?eXJrZm0wSEhQUjJrdGozVXhzZlRRSmxYWk9zOUpCSmc4Q2tiSUdxMEwrN0JN?=
 =?utf-8?B?UFNob1V2NXR1SlRnVUMxZThUSGpWTHo3Qm95eEswN2FiM1NmYU1BajRQLzc4?=
 =?utf-8?B?KzV2VVJyb1VYa1BnZXpHb0l5QUV0M2dseGxBaThQbHdQZ0xWb1ExazFRMHln?=
 =?utf-8?Q?d0K1AtgwJOyPVXXHq93HvFmWn56g9PcuPf5FY?=
X-Exchange-RoutingPolicyChecked: Dxev5wC3V09BMIRSu/ZgbLdp8M29TVEVtxjCjgoNsMtIJKYqe0yvU807kKkwCwFpgLXi7++QuaOdr6aJueKhLXEmP0FVz9GXDY6xp0dF6tFo9Vyt3Z1p6uDWmKmnI5c8zHMTjveo53/6GPWBLg5t8RGQln/ow27yLe3+ys6ruKBSJC0sBrf65NWmOyKwdns99v8SpM6x5TyXCIfePxZi0bgHMk1JS09ie1wi4aL1YqBnvNe0uiB0w5VxGj90Je1T5UmSDV7RSl2YsxRgn7d2tuInQKB30r1pZEQZjsWQCG6zDFQE9narxe04oD/EcZgmRBocFRY9ApZePfEqePq/9w==
X-MS-Exchange-CrossTenant-Network-Message-Id: ff6bfc65-2fb4-42f7-6763-08df5d5849dc
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:43:08.9688 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /tJq12BQuRzL4R75vAdBS4jhD6XYBGJLIdbk85b4HJKszpVf6VldwTBfT6KmPld0xnfXoUvkAljoSOaVONnozomEe5Q/Hv07A121OLrjZ8E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA7PR11MB9593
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

On Fri, Dec 18, 2026 at 11:29:26AM -0800, Harish Chegondi wrote:
>Apply the workarounds in open() instead of enable(). Revert the
>workarounds in close() instead of disable(). WA 14027054324 should
>be reverted only after all the EU stall data has been written to the
>memory buffer. Since EU stall data can be written to the memory buffer
>even after EU stall has been disabled, revert WA 14027054324 in close()
>Similarly, move WA 22016596838 to keep the workarounds together.
>
>Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>---
> drivers/gpu/drm/xe/xe_eu_stall.c | 56 +++++++++++++++++++++-----------
> 1 file changed, 37 insertions(+), 19 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
>index 7cb5ed51c95f..b6ef43b75623 100644
>--- a/drivers/gpu/drm/xe/xe_eu_stall.c
>+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
>@@ -694,22 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
> 	u16 group, instance;
> 	int xecore, ret = 0;
>
>-	if (XE_GT_WA(gt, 14027054324)) {
>-		/* Request the firmware to apply the workaround and wait for an ACK */
>-		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
>-		ret = xe_mmio_wait32(&gt->mmio, SWF_SCRATCHPAD(0), SWF_EUSTALL_MASK,
>-				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
>-		if (ret) {
>-			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
>-			xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>-			xe_pm_runtime_put(gt_to_xe(gt));
>-			return ret;
>-		}
>-	}
>-	if (XE_GT_WA(gt, 22016596838))
>-		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>-					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
>-
> 	for_each_dss_steering(xecore, gt, group, instance) {
> 		write_ptr_reg = xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, group, instance);
> 		/* Clear any drop bits set and not cleared in the previous session. */
>@@ -761,6 +745,26 @@ static void eu_stall_data_buf_poll_work_fn(struct work_struct *work)
> 				   msecs_to_jiffies(POLL_PERIOD_MS));
> }
>
>+static int xe_eu_stall_apply_was(struct xe_gt *gt)
>+{
>+	int ret = 0;
>+
>+	if (XE_GT_WA(gt, 14027054324)) {
>+		/* Request the firmware to apply the workaround and wait for an ACK */
>+		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
>+		ret = xe_mmio_wait32(&gt->mmio, SWF_SCRATCHPAD(0), SWF_EUSTALL_MASK,
>+				     ACK_EUSTALL_ENABLE, FW_WA_WAIT_TIMEOUT_US, NULL, false);
>+		if (ret) {
>+			xe_gt_err(gt, "Timeout polling for EU stall enable ACK from firmware\n");
>+			return ret;
>+		}
>+	}
>+	if (XE_GT_WA(gt, 22016596838))
>+		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
>+					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
>+	return ret;
>+}
>+
> static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
> 				   struct eu_stall_open_properties *props)
> {
>@@ -770,7 +774,7 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
> 	xe_dss_mask_t all_xecores;
> 	u16 group, instance;
> 	u32 vaddr_offset;
>-	int ret;
>+	int ret = 0;

assignment not required

>
> 	bitmap_or(all_xecores, gt->fuse_topo.g_dss_mask, gt->fuse_topo.c_dss_mask,
> 		  XE_MAX_DSS_FUSE_BITS);
>@@ -813,7 +817,13 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
> 		xe_eu_stall_data_buf_destroy(stream);
> 		return -ETIMEDOUT;
> 	}
>-	return 0;
>+	ret = xe_eu_stall_apply_was(gt);
>+	if (ret) {
>+		xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>+		xe_pm_runtime_put(gt_to_xe(gt));
>+		xe_eu_stall_data_buf_destroy(stream);
>+	}

You should use the goto style for the error handling since the error 
handling before this is also releasing force_wake and runtime_pm. Make 
the change in patch 2 first and then this patch should be simply a goto 
on error.

Please take a look at Sashiko comments as well as I am responding to 
that one.

Thanks,
Umesh

>+	return ret;
> }
>
> static __poll_t xe_eu_stall_stream_poll_locked(struct xe_eu_stall_data_stream *stream,
>@@ -876,6 +886,13 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
>
> 	cancel_delayed_work_sync(&stream->buf_poll_work);
>
>+	return ret;
>+}
>+
>+static int xe_eu_stall_revert_was(struct xe_gt *gt)
>+{
>+	int ret = 0;
>+
> 	if (XE_GT_WA(gt, 22016596838))
> 		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
> 					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
>@@ -887,7 +904,6 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
> 		if (ret)
> 			xe_gt_err(gt, "Timeout polling for EU stall disable ACK from firmware\n");
> 	}
>-
> 	return ret;
> }
>
>@@ -898,6 +914,7 @@ static int xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)
>
> 	xe_eu_stall_disable_locked(stream);
> 	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
>+	ret = xe_eu_stall_revert_was(gt);
>
> 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
> 	xe_pm_runtime_put(gt_to_xe(gt));
>@@ -1003,6 +1020,7 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
>
> err_destroy:
> 	xe_eu_stall_data_buf_destroy(stream);
>+	xe_eu_stall_revert_was(gt);
> 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
> 	xe_pm_runtime_put(gt_to_xe(gt));
> err_free:
>-- 
>2.43.0
>
