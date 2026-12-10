Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C25F9606A69C
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 18:09:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bE+/m+XW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8761410E2C6;
	Thu, 10 Dec 2026 18:09:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F0DE010E2C6
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 18:09:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796926156; x=1828462156;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=/AtOgWgLYYuErXqmAJ68zeRqa0OOpN8HnyUQZ1OYdFM=;
 b=bE+/m+XWTgkxBtYGwWvfMNUvXmJo6LVZj19TedWZ8i6wMW+xaWK8n1Ko
 36jsNBWQxYudAGtP5hf/yM6BWFoSZT1I/DHFLkqU6yhvxO2OYbtll9NFD
 lG0P1qUMOYb7Qgp38RBqBh8Ojhz3YfSujv/3kuWyI5fs3KMRnlFjlc6AD
 H4SbYxSQwsVviV3rZsRUi7SsoFDZBmX0w7k+BgnuQ6eS/E8bq+Fmq/1b7
 aUBxDgNwVKg5rFrDVshUVJr3hFkeOKyPCgaDRTVxN71Ba/mcDhzq17hUw
 wW7sVjh/n3Kq6CmQiudIvIJUf/rYPChCCIg88scZ/Ib8PTK7kdNfiSxdE w==;
X-CSE-ConnectionGUID: G7NAhs99SoGyeOA1X7pILQ==
X-CSE-MsgGUID: WRnca+wYSeaiBAItmqKdnw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="96447"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="96447"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:09:15 -0800
X-CSE-ConnectionGUID: r9R0BbtbRyOGhPlcnSEfKg==
X-CSE-MsgGUID: A/ZcTbJXRYaHhK/+4ujTfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="15694253"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 10:09:15 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 10:09:14 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 10:09:14 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.4) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 10:09:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J7b8d+AuZMJ1bScTefx9QTYKx/jXNjr64hUXlhio5YgGd5mj3NyS1B7x9+MAgO7TMOhfyJSizZFN2r+t/H5A4P7EsoYfY7SJAyevVAg8iaSThzDu8t7OzeVrp37baPRfj6W0zYa482INtT/jPsLzsx1CBqVq5qNbvep52qLkxipUVyB5glnPK+2pF/i0g16hrfRtxNz8wUDcMrRXXO6wwfR23D9NQKC/rp/dBQDDWFiVQimWiurpwJ+SlfRmEAA0NcD9dVWNoK9R8HX4A4TXGV7SpAjUPzKzZeZ7vu92GKtoZpdXiFKCNAFAbTiUVEPFD+d+79OhXcwGv5ZhbT56og==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h4DYqsMxSvCNPafn+CkshnbmidMwQlmFC9TXMNodDmQ=;
 b=Tb51K9m6MZCFNDAoPFX76YVColZQB5iBLwua4cwS3okGRqnRDCzz6k3eC9rjrNoIguVJOG0rZ3w/qlIhZmr1LbKPXPvPsfva++QhuNTM9lN7SQSalTssWGnWuTdzBn31Wk1vxAE//0GmGeERToEwG30RTNaxqBSykOzglUPrL0vw4VBpQxaDnT7MsBvJoObKM91xIobj9DUfHs7Ko1YYCfpZgcy2qs6ZoXv4v91RmeKms/LH4MbpyixESYAs1QHDX1AAuppFhkXwDlzIqrFK/upIY7gNs4bsEWIBnsWvQbGN2NeXWUa3hua82u5QoFamfWnDREaiGw++5ymdtLKvIA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by PH0PR11MB5175.namprd11.prod.outlook.com
 (2603:10b6:510:3d::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.11; Thu, 10 Dec
 2026 18:09:07 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 18:09:07 +0000
Message-ID: <6df00185-9ca3-4991-9ce2-56f365671ff3@intel.com>
Date: Thu, 10 Dec 2026 23:38:59 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/14] drm/xe/debugfs: Read the residencies as PMT
 samples
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>,
 Soham Purkait <soham.purkait@intel.com>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-26-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261209224247.164784-26-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0248.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ae::11) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|PH0PR11MB5175:EE_
X-MS-Office365-Filtering-Correlation-Id: 1826c935-7c8c-49b4-da16-08df56e8ae90
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|10067099003|261028144727099003|261026140227099003|261022105027099003|261026121527099003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: 92VoHMDTrC18c8rDoXfn+z0/8ElS/nbnO4TPkPUnHrN9ZIvoEIKSlYvNEZuk1mRgzxavfcFoZbXGTT3mycInjJpNw31UjeIaHXGyTHy8vKlXliqVLzEASBZz+PsO4Pm0TTx4hLXOgnkh2ykDwUuRi7OgNx9F1PTJL+pINtAQbBIi4rnbV0IqF2xkX7E/bYJL/67qjbEMmga2aHdzyh/46yx26o6SEPxiQ7l9I0h+tBmVpgtfHAXW/MMls8SLgdxRc2MkdbMA1lmEgWxuCHEDGUl4egNV+UWAxT1c1EskD1UnFJG9zfXX4steZx8hFvEXIdnLz0lHk2aXF2kN3Klj4bKWJfzMESwKTl4ubPwTWuycZ7HDp/gJff3rEe6JamKNBjzaD4BG8Hu9HZc+eHFbugCLOUm5H7DJxHHpxyTTcMZFwxQFE4289JcO7DFpcPemWFjCLsLWBzTIsdI+iqErFsziPBRiWKR/jpYQ0hreA7i6l/Klp9MnmJ6W6CvuFSva4EUtqK2d98A2BlUZopQg5XyrzFQ4xFxypuFuSnWksbcRBugFJaJ7Ri25Ir7odGpHLyAD3E2U55+F4Jp9EEC8Wgt3OUAp6VCQtks5P5jBLQU5wA84Uo8aRs2Q1CGUg229IOl/VulFx3oMvaG7Zrmtp+KDK//4d0Qx/GZUvYhQSho=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:vi; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261026121527099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SmxPalNSTEYrdWVBL0pmWk85WW9FM3h1cWFtVTdEUzVhdWpLSVpFRW9tVXpN?=
 =?utf-8?B?SzhKakdoM3kvZHBGT1JObStVaTBIV1dQQXUzc3I3S2xucEtTdCthMThLam9a?=
 =?utf-8?B?MWRSRzlScjgrUjIxWTdXWmoraWREZGRDWXp6NXQ5SHB0UnRQQlhuazE1THB6?=
 =?utf-8?B?WTRmNHdCUDBlczhzdDVYdnRxRXkyNDdrWUJRem5qS2dpbDh0ZTlqWnJuM1NR?=
 =?utf-8?B?UjFFMFphTnU0dFN3WDhSMXBNMENaV2pkRzRCZ1BaTTB6MnhscVJUMGU2SFNa?=
 =?utf-8?B?L3Y0NVZGRlkzL1hLLzVIRmxDdFJZK0s5U1ZLZVVzbExpa2xiRFk0T2NDZTZs?=
 =?utf-8?B?NFlqYTZsSFA3VERjazlwdDN0WFZuZlpKNVBRUmtsTmJQSlc1Z1pSem5kdjBM?=
 =?utf-8?B?VVJSLytUSTBHNzUvazBsVDFlczZUVkVhNWJGaTM5aFoyWlBoOFlrSGZiWjhR?=
 =?utf-8?B?WGpGNFM4MGlUSDZUNFN6QmExV3NRbEtCSnJ3eFVSZjRqdDAwSWxqaDRabG01?=
 =?utf-8?B?QTREWEhaMnFQVkdwQjVIR0xhdHltN1dtdUwxd3RQbFhkMDgwMWtXb0FtWmdD?=
 =?utf-8?B?cHEvWXhacW42V0Z5am5pdHR4dWNsWnNmNXExRTE4bHV0TWxIVGpCcEtybXVH?=
 =?utf-8?B?RTZrQVd2WTBrRjFQMXl3KzAwL3RCYnA2b1lySUhRaGNkNGJUY1BXbjBpaEw3?=
 =?utf-8?B?eGFxZXk0aVFxS3pkd3h1LzFZNWV0eWtNRVBwRFY0Y2c2dTcwYWtvbUlmY1R2?=
 =?utf-8?B?WnZUR245dUN2clNSWmpDdGIrL2d2c3VETEhISU9Qckd0Q3hSRWRZVUlyaTlD?=
 =?utf-8?B?SHRQNGVNVTQ2VWhIMTBUQXZqNm9JK04rR3d2cE45elJTU2hlbUprWDhzcjdp?=
 =?utf-8?B?dlJxYlFpemRjK1VxMThTUUI4Nm94aEtnU3g1a05HSVRiWmtlempXTzYyZ0sz?=
 =?utf-8?B?UVJ6VzlDV25GRThyT0ZTaGdoVmdJRmU0WUhZU2gzcjRBTVRQRFZSd2pQajlm?=
 =?utf-8?B?SHJqQlkrRFIrMDVtcWFDZ1lmc1lqbXNhMzJJOWV3bFFRbUJCdFVqZXFEaEhl?=
 =?utf-8?B?V2VkTHZObkV6cG4zM1V6M2lXZ2lUa0w0OG54VmtFazk3YlEwb2NwWXJnMjRS?=
 =?utf-8?B?bVM5bVBkR2lMQlVPU0lyUTFWd2d5eEdudWdmTmo4TnRxNFNmZUhUQTdSbEs4?=
 =?utf-8?B?cUtaZUZBMzY5cGpQNUpUU080UmtPd1FLMitEeGxCRit5T2ZFbGtOTytvYVFv?=
 =?utf-8?B?MGtiem5NVW55bWo1VWc0OTVMOWZOZXFSaVg0QWVwTi9wVjkvMEhyUFVuMm0y?=
 =?utf-8?B?S3NMT2tVRmprV21FcmFmUlJWZHhuaVh6Y3hBYXJKamovUkVCYlBuSldPRzJw?=
 =?utf-8?B?eVI1Z0F0ellsVk9ZZzV6TUVPMk4zckx5U2pOUXB5WGJVRm9GT3Yvcnc2TXNT?=
 =?utf-8?B?LzVBTlJ3Vno4UVRnem5OT1JDUUV4cWxDb0dSVmpBUStLUTJnbkFHQkNvYmRE?=
 =?utf-8?B?Mk85Y0ZRaGcxQUJ6aXQ3V2ZFblByVXBybGNjcXVZZzVMak42aXVwY0gzSDE5?=
 =?utf-8?B?K05oRjd1Nm16SFI3R2RXSnJOOUduVEdJWTlzUHBoZytHU0pEc1JMRjNqRGlo?=
 =?utf-8?B?dVJmaW5CdXk4b3M5b0RvVHl0a3Nkb0Q4cFpSOVFKT1BVbzhHR1c3ZWFyUGYy?=
 =?utf-8?B?Z1NlWitERU5LTTBIaFpYMi9hRTUwNjZCTitFZGljaTZMbS9WTjd0T1czN0Rr?=
 =?utf-8?B?djNoSXRIT2ZIWFAxUlEwTXBnZ1NvUktPQ3dVelFvUytEQlZtaTVrNHBKZkxo?=
 =?utf-8?B?MHpmYXl1TVhrSVJvMENSTUdpSTU3N0V1MTJPTmFsSUh5TzRuai9QaGJTai9s?=
 =?utf-8?B?L3liRHV4WW9YMmVRQXVvOEY1NlcrV3g4U0xLV09oTVR5SENLd2JGa1cwSEt2?=
 =?utf-8?B?QmxGd0lmVkw2djZzbG0zN0FlTGVhYzUzVE9iRm5EcDE5UjZ1bUpPNFZRTjZS?=
 =?utf-8?B?OXJLRG14NU1sR0MvUGM1UFFJQXVBdDJRNkl1Yll0Q0JjNVlaaFdxUCtzWG1H?=
 =?utf-8?B?ZHhna3NvUTBmRDdaUzNZeWpZdGRaWXNsRkpoVk8wZ2dMWFBwZFllaHk4K2Y1?=
 =?utf-8?B?NmU3NVhxWnA4UndySTdpS003WmN3RUlEM1ZtRVQvaHlHSWVVUC9PWW1MUklR?=
 =?utf-8?B?SmpBY1A1UEVuS0hDaExudEplUjJSVFEzdnFGU0h0VFBPaU1NVGhBM2U4R2ZR?=
 =?utf-8?B?TEFQdVVnbGZzWlFMU2hHenhxbEdsM29wcXg3Ui9mRlFxRHVlKzlpZktJa3J5?=
 =?utf-8?B?RnE1dXU1bnl1ZWxkRHBVQUZCenlMYWlMaFFPN29tS2RsZjBGVml3UT09?=
X-Exchange-RoutingPolicyChecked: EVLgSuFiKytOzRi1U9AO5qP5KWLNnspIYRlCYH2Kn2XtDgHkpT8I37vtS5BbySw8CJWL3o8htovuFRMy6j6uWSDFC/XSGSMJ3C433e2stvcxZdoykUoQb2CvhmEKB5WbticWrdrLDoF8r5E187JPYMp21sT/rgpw7oBJ7Q89VS71D0ZHCPl3pF0Y5hCMfheOvVhpQF82M5Vj6YSdr+s69uZgb0G9HjLNEPi1xnE0zgL3HoQrPgXvWnk37UkNf9KF4bEs8c8HbifZQXhS6DlzEIbC0dznBLyHIMndsxfh7oo2Na4JqUrqk3zqlK1GQ91dw81dSopfFxZFEJePiS6D+A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1826c935-7c8c-49b4-da16-08df56e8ae90
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 18:09:07.4236 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5w1xshfKUfFjLOc73TktkGrjwKcOpcQSLC+upyU75qch1KkO2jECVMHJ21iJlanGKSVXZI01iGhg2kZV2v1hww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5175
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


On 10-12-2026 04:12, Rodrigo Vivi wrote:
> Read the package and PCIe link residencies with xe_pmt_read_sample()
> instead of reading them at fixed offsets. Add their definitions to the
> PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.
>
> No functional change.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/regs/xe_pmt.h | 12 ----------
>   drivers/gpu/drm/xe/xe_debugfs.c  | 36 ++++++++++++++---------------
>   drivers/gpu/drm/xe/xe_vsec.c     | 39 ++++++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_vsec.h     | 18 +++++++++++++++
>   4 files changed, 74 insertions(+), 31 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
> index b9e2edb38a50..a736146edf90 100644
> --- a/drivers/gpu/drm/xe/regs/xe_pmt.h
> +++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
> @@ -17,16 +17,4 @@
>   /* for CRI discovery and telemetry are in an indexed window */
>   #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
>   
> -/* PMT telemetry sample offsets, see xe_pmt_read() */
> -#define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
> -#define BMG_G2_RESIDENCY_OFFSET		(0x530)
> -#define BMG_G6_RESIDENCY_OFFSET		(0x538)
> -#define BMG_G7_RESIDENCY_OFFSET		(0x4B0)
> -#define BMG_G8_RESIDENCY_OFFSET		(0x540)
> -#define BMG_G10_RESIDENCY_OFFSET		(0x548)
> -
> -#define BMG_PCIE_LINK_L0_RESIDENCY_OFFSET	(0x570)
> -#define BMG_PCIE_LINK_L1_RESIDENCY_OFFSET	(0x578)
> -#define BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET	(0x580)
> -
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
> index 4ca53b0b5e80..174e2893b038 100644
> --- a/drivers/gpu/drm/xe/xe_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> @@ -149,16 +149,14 @@ static void xe_fault_inject_debugfs_register(struct xe_device *xe,
>   	}
>   }
>   
> -static void read_residency_counter(struct xe_device *xe, u32 offset, const char *name,
> -				   struct drm_printer *p)
> +static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample sample,
> +				   const char *name, struct drm_printer *p)
>   {
> -	u32 record = xe->info.platform == XE_CRESCENTISLAND ? XE_PMT_CRI_PUNIT :
> -							       XE_PMT_BMG_PUNIT;
>   	u64 residency = 0;
>   	int ret;
>   
> -	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
> -	if (ret != sizeof(residency)) {
> +	ret = xe_pmt_read_sample(xe, sample, &residency);
> +	if (ret) {
>   		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
>   		return;
>   	}
> @@ -303,19 +301,19 @@ static int dgfx_pkg_residencies_show(struct seq_file *m, void *data)
>   	guard(xe_pm_runtime)(xe);
>   
>   	static const struct {
> -		u32 offset;
> +		enum xe_pmt_sample sample;
>   		const char *name;
>   	} residencies[] = {
> -		{BMG_G2_RESIDENCY_OFFSET, "Package G2"},
> -		{BMG_G6_RESIDENCY_OFFSET, "Package G6"},
> -		{BMG_G7_RESIDENCY_OFFSET, "Package G7"},
> -		{BMG_G8_RESIDENCY_OFFSET, "Package G8"},
> -		{BMG_G10_RESIDENCY_OFFSET, "Package G10"},
> -		{BMG_MODS_RESIDENCY_OFFSET, "Package ModS"}
> +		{XE_PMT_G2_RESIDENCY, "Package G2"},
> +		{XE_PMT_G6_RESIDENCY, "Package G6"},
> +		{XE_PMT_G7_RESIDENCY, "Package G7"},
> +		{XE_PMT_G8_RESIDENCY, "Package G8"},
> +		{XE_PMT_G10_RESIDENCY, "Package G10"},
> +		{XE_PMT_MODS_RESIDENCY, "Package ModS"}
>   	};
>   
>   	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
> -		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
> +		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
>   
>   	return 0;
>   }
> @@ -330,16 +328,16 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
>   	guard(xe_pm_runtime)(xe);
>   
>   	static const struct {
> -		u32 offset;
> +		enum xe_pmt_sample sample;
>   		const char *name;
>   	} residencies[] = {
> -		{BMG_PCIE_LINK_L0_RESIDENCY_OFFSET, "PCIE LINK L0 RESIDENCY"},
> -		{BMG_PCIE_LINK_L1_RESIDENCY_OFFSET, "PCIE LINK L1 RESIDENCY"},
> -		{BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET, "PCIE LINK L1.2 RESIDENCY"}
> +		{XE_PMT_PCIE_LINK_L0_RESIDENCY, "PCIE LINK L0 RESIDENCY"},
> +		{XE_PMT_PCIE_LINK_L1_RESIDENCY, "PCIE LINK L1 RESIDENCY"},
> +		{XE_PMT_PCIE_LINK_L1_2_RESIDENCY, "PCIE LINK L1.2 RESIDENCY"}
>   	};
>   
>   	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
> -		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
> +		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
>   
>   	return 0;
>   }
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index b2d62699643c..5d29dad28efd 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -820,6 +820,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
>   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> +	/* ADM_C6_RESIDENCY in this revision */
> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),

can you avoid adding it here, as it is not there ?

offsets are fine though.

> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
>   };
>   
>   /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
> @@ -831,6 +841,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
>   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> +	/* ADM_C6_RESIDENCY in this revision */
same as above.

> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
>   };
>   
>   /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
> @@ -842,12 +862,31 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
>   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
>   };
>   
>   /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
>   static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> +	/* The BMG offsets, not the ones of this revision */
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
>   };

as all the platforms to date, have same offsets for residencies, can we 
have single macro for the residency samples ?

#define XE_PMT_COMMON_RESIDENCY_SAMPLES                \
     [XE_PMT_G2_RESIDENCY] = XE_PMT_SAMPLE(166, 64, 0, 63),    \
     [XE_PMT_G6_RESIDENCY] = XE_PMT_SAMPLE(167, 64, 0, 63),    \
     [XE_PMT_G7_RESIDENCY] = XE_PMT_SAMPLE(150, 64, 0, 63),    \
     [XE_PMT_G8_RESIDENCY] = XE_PMT_SAMPLE(168, 64, 0, 63),    \
     [XE_PMT_G10_RESIDENCY] = XE_PMT_SAMPLE(169, 64, 0, 63),    \
     [XE_PMT_MODS_RESIDENCY] = XE_PMT_SAMPLE(154, 64, 0, 63),    \
     [XE_PMT_PCIE_LINK_L0_RESIDENCY] = XE_PMT_SAMPLE(174, 64, 0, 63), \
     [XE_PMT_PCIE_LINK_L1_RESIDENCY] = XE_PMT_SAMPLE(175, 64, 0, 63), \
     [XE_PMT_PCIE_LINK_L1_2_RESIDENCY] = XE_PMT_SAMPLE(176, 64, 0, 63),


static const struct xe_pmt_sample_def 
bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
     /* Existing entries */
     XE_PMT_BMG_RESIDENCY_SAMPLES
};

static const struct xe_pmt_sample_def 
bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
     /* Existing entries */
     XE_PMT_BMG_RESIDENCY_SAMPLES
};

static const struct xe_pmt_sample_def 
bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
     /* Existing entries */
     XE_PMT_BMG_RESIDENCY_SAMPLES
};

static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
     /* Existing entries */
     XE_PMT_BMG_RESIDENCY_SAMPLES
};

Any thoughts on this ?
>   
>   static const struct {
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index f99d6f4a2213..14ebfd0b7bf3 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -17,6 +17,15 @@ struct xe_device;
>    * @XE_PMT_FAN2_PWM: PWM of fan 2
>    * @XE_PMT_FAN3_PWM: PWM of fan 3
>    * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
> + * @XE_PMT_G2_RESIDENCY: package G2 residency
> + * @XE_PMT_G6_RESIDENCY: package G6 residency
> + * @XE_PMT_G7_RESIDENCY: package G7 residency
> + * @XE_PMT_G8_RESIDENCY: package G8 residency
> + * @XE_PMT_G10_RESIDENCY: package G10 residency
> + * @XE_PMT_MODS_RESIDENCY: package ModS residency, ModS_RESIDENCY
> + * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
> + * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
> + * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
>    * @XE_PMT_SAMPLE_COUNT: number of samples
>    *
>    * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> @@ -30,6 +39,15 @@ enum xe_pmt_sample {
>   	XE_PMT_FAN2_PWM,
>   	XE_PMT_FAN3_PWM,
>   	XE_PMT_PUNIT_VERSION,
> +	XE_PMT_G2_RESIDENCY,
> +	XE_PMT_G6_RESIDENCY,
> +	XE_PMT_G7_RESIDENCY,
> +	XE_PMT_G8_RESIDENCY,
> +	XE_PMT_G10_RESIDENCY,
> +	XE_PMT_MODS_RESIDENCY,
> +	XE_PMT_PCIE_LINK_L0_RESIDENCY,
> +	XE_PMT_PCIE_LINK_L1_RESIDENCY,
> +	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
>   	XE_PMT_SAMPLE_COUNT,
>   };
>   
