Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4BA1606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 04:50:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O72hzoIk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DD2B10E6C1;
	Tue,  8 Dec 2026 04:50:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D728D10E083
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 04:50:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796705431; x=1828241431;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=l9m5YsWZSEbQ39BJJXEoTgrXwT91JWuwpWRThKY6SYY=;
 b=O72hzoIk+dmX7nWsKIMDSa0fISXD/gnZfal9q46jqz/FzgXlqmQUZj/u
 1XdchhhcW/ae4LK/1/45TcEiG6vgn65+rkSgGPzGTiHRsLKyg7XwnUj6Y
 f7Kv+7gcR54L/fKXQkN1R2aZCg5q50ELafC1ffYRz+HrTjCDHC8klxchk
 333pqhLGhClG1rixGJYJrzsTV1S8Hl5dvUL4MQEHy0Cqdxxo72mOKOkk/
 lUsXbDc4ZnJuFIygF09jk2XrzuYTT77M7QIXvnYpw1MzjBfKYcVbYNNkl
 vf/wEnxJxU335vlJHYamDhGJtffUmahI7LkeLD9TFOCXF4Bqq6y71yUt1 A==;
X-CSE-ConnectionGUID: jQmmYLo9RyKdoJ9AroaCDw==
X-CSE-MsgGUID: 7Nov+Xe/Rgem5AujQ+jpaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5646316"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5646316"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 20:50:30 -0800
X-CSE-ConnectionGUID: A5t2pLpFReGslooGAY73Nw==
X-CSE-MsgGUID: bcl/CPc7TyuCaxSJ+TxXxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15090532"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 20:50:29 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 20:50:29 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 20:50:29 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.13) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 20:50:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CXpr5a4AqkKyo6oO+/MpiuntBXcnqFn4Ze9ySngo7l6MYDkpmPZYbXQXJHGqw51PdnmcPcJsH5eJaP7RfW64KUavJqjc+gzOpa5ssI6C1OXu7MMxTS7QWn1yffjKrbTRIIVbHOc83YTyTyoORvTVcbDpJFPrZEvF5ejZ1SasvpAZCVRtazJ0+GnJgNapFLoHzXvM+zCJQERwpQ0vqUGNf48UicdbyCAZru82HobEP1Dyk+5wuYXMZi2HAXkuTT/pGZvkIc3e7CIznFHVFnzIIX2I9VyaOoqVcfQpzMS7n405U7yYGeNBG2YckHzF9UJ+PAilOFTlEK/G8TfqLCdM/A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l9m5YsWZSEbQ39BJJXEoTgrXwT91JWuwpWRThKY6SYY=;
 b=X+65Nc6n+dVIZdPzloFI2Ne5qg5QEtaYOZJE4K/68VQCFVMVKUFlYFxW1mAbbaBD+eX1li/oDqPdh2ko9xirjuFkONnCGoMZjinW2/uAsyZqREEJ05yM8IebU2jAsP3RR1foxxQMHL4nKy+o0KZRGuYUhIcfOIvwIh9WEa8zGI+rQZI7J0o0UCdtBrsJP6rlDUcXleL99+YyxiZ/PlgEfL4BYdlGxBsJ/gejw+5WLomPicCokEkKNM1f+bMl6Yt7L5+xgWlv4OjmQUGjoIy1L5DlNFQB6FUDaznuYpvW/iqQBEEh0LNi9r5AM5IwahXaPkDJX5ONNXZepTeQ93rToQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 CY5PR11MB6318.namprd11.prod.outlook.com (2603:10b6:930:3e::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Tue, 8 Dec 2026 04:50:25 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:50:25 +0000
Message-ID: <0c220e2c-b744-4d65-8bc9-b7790fea7e9b@intel.com>
Date: Tue, 8 Dec 2026 10:20:17 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] drm/xe/ras: Skip reports for repeated DB-ECC errors
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>
References: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
 <20261207091620.2425242-10-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261207091620.2425242-10-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0302.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:220::19) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|CY5PR11MB6318:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b83bc10-eca7-417d-e0ad-08df54e6c5fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|4143699003|11063799006|6133799003|261009223027099003|261021123027099003|261021121427099003|18002099003|22082099003|261102123227099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: NcHLZJ7lpRAyTtfHeJC0egC17YGb0r8XNQR9eHfyMcSFmekzUTrkEOZEXGnCg8KkeAguDm33HfAn/KRWBe25PwANzzGZvCnc5psBPtB2DoxMtTmHUUOr/mvv8ee2jGDnPJKS9mP33DgrFIHV0c2Z68quOvg5umwqlLFUybIPqLOPqGfLyr18okLOwwifNj/1f2Z/6tnF98azo87cg8NHcKQXsSIjKZeUQFwnaD7UVLSbDLwOnWmgzNnBK3Aso0p6NOMvHA/BdJ6BQlaoC1u6qaQsAgSJljblVF577wscQouZKl3MSFI6KRX5VJJTRFaKWSIMkC9AXJpe3kzUHfwEZ54JqovC3q3h3ojqS31wDUZHHVkXUOuzkLqmwH/eJQ5SZ8pFJy8nrNYrGzOG+JmN958Kk1LXxRM21rEWUOt9drs5vaXshLEIfmbkxqzyJKFFpLHayGa013szhFfSyPj7U3+zUhedxOvxVVRr7N/yetOCQeWJoTn02GxOdNMTBPq9P4FmsRYiUSj/xODqGc8XIg2pMgqAw2Fnt5Q84sUny/85OHeuR65TTvDCi1pqZTecTaRNLDZTLFuhgzuAPlWYd/k4O9gwMvogHGkCRmOSvkm/L3pXHv3MC4ZeYdrVHWEf3SmyvuQMETzVgHROLrgu5d4K1XH4/LmU5DcoRk2af4k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(4143699003)(11063799006)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(18002099003)(22082099003)(261102123227099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VFI0VVcrdFdCcTVIWmNGaWhwVElwZmhhMERmUFdTWlJURmlyTGkzR2d2RDRu?=
 =?utf-8?B?MlJ6NEFFRmt4RWc0QWRLQmxUbDlyNEl0NGdKUmtFZjIvNFcyZTltTExoc0lK?=
 =?utf-8?B?NHppM1dMUDFvOHFEOWp2SDdjT0RoOUhDbEExRjlYYTZtbHZjeHBBc05wTTRJ?=
 =?utf-8?B?SFR0eEllaGtWZGhXejN5SEErN3EwbDk4TVFRRS9KUG0wMEp5a0xkSWkzSWw2?=
 =?utf-8?B?SFNkcU1wQlNDUG5FMjhENHlGU3ZIbTlNam9MTHl1N2FiUlljS2JpR2NIMHcy?=
 =?utf-8?B?S3RQWHdETmFDNWlRSnQ4NFk0R3VQRXV1UnpzZkxpd05tUG5Xbm9HWmp5VU1Q?=
 =?utf-8?B?L2xDT0pLS1hBZHF3T2ZIVDF0Y3J6MzBBWDVFei94ZGQxa2xFODBGUjRQMC9G?=
 =?utf-8?B?WVhXSGljaDg1dlNiUTNLRDZDT1VuaDB0c0x0TS9UWlNNeHMzRXRqN1ZSanpT?=
 =?utf-8?B?RU1mOVo0NkxlZUZvdVFPUnZHcWZYcU53OVU1VjlYeTJ5Z1ByVkxRZmNjT2xU?=
 =?utf-8?B?eDUxNVFLV2kxdEhvNS9NaHA0MURCUDlia1dNTDlmNnRTRXJGQlZ3NFZWYXp5?=
 =?utf-8?B?TmdPVHk3TkhldFpuOGxxZlRDN1VGY3pmMFRsbW1FNmlEalhqSG1icGs0emRO?=
 =?utf-8?B?dUZaTUxoeTNQRlRMSExSUnJ2NFd4bmhPbHl2UXRRN1RxK09UMW1kb1dyemJW?=
 =?utf-8?B?aVFIWWFmYS9iTDF4Q0Q0SkxSWlRCL2R6MDljKzVEaFRmd3ZZTzFUZldsd09P?=
 =?utf-8?B?dFVHaDJXZGJVcUNBVUJSRHRaMyt5ekZaUzFpV2dGdkVUSFZQNW56QTR0cGNY?=
 =?utf-8?B?K0ZITlVzNE1PVFR1NjFVL2tJRmdtM0llMzc2REZsUHF2dk9Ec0Y1ek9meWZM?=
 =?utf-8?B?RXNmV01KOHBBZWdtdUQwb29CUkxJaytOT2tIckNmZHVnQnhHdTBTeG04NG1I?=
 =?utf-8?B?bHhFVzFEdFB1WFMrUjZFM2YxZmY1RnRQL1h2dmxsOHJCVmdQcHFKa2hZeDU2?=
 =?utf-8?B?Z3E3SjM5NmpWKzkzRG51TEsyYStNTG1mRFhoVE1yTXFhYWRtV2F0VlFiRW1z?=
 =?utf-8?B?ZkVHUXAvL0hMOHBHRno3ckY2S0hwcnlTZ08rYXFnT2NOWFBIbHZZQncrTWIv?=
 =?utf-8?B?WmtCZzlTWGNaeXFiaENkRkpUdjZJUFpodkQ0ZTFpYjVkamdQbmkzWWdRT2JO?=
 =?utf-8?B?QUVjMlNwOGVsQTFFTmpmNG90RG4vSmVkbmJkTERnTG5ZOG11VmRGaUdYS2x1?=
 =?utf-8?B?eHZwQit1dUw5RUcwMXVWbU1RVVBxa3NYSlZtbU1VSGtzNFJwY3BFVStWVlZQ?=
 =?utf-8?B?RThFTy8vTVRuUlZ0OGZManBtUmh4ZC9zOHBxZG9DVy9jYUpzWlc2cDZuS3pU?=
 =?utf-8?B?SS9ZU2hDZEV4Z0M4ZU0zdUNFMGlXZzdONVMvbEtFQm84eW5scVR5NTh1UUpF?=
 =?utf-8?B?VUQxcUY2RGR6b29vcVRtZllyNUtWd0Vkb0JoRitWWG1Pa09KaVNOWU42LzlX?=
 =?utf-8?B?UjdDMkxtZGIvV281OXVXR1BBVlZNdzN1Q1U0ckw2bjV2S3ZPRVhBM0wyaGMx?=
 =?utf-8?B?bURpSmRoOGZybHJySHFvanFSdG1OdmRFZTBjWWQxM01Jd3BCMWZjdmt5Nk5j?=
 =?utf-8?B?MEk5bU04YlFsTVZxNC9Wa2pjSno0Z09xeGI4RDBvaVNJbGlyc2IydDVEVm9h?=
 =?utf-8?B?ZFlEeXBaQU0zazZvWlBINEFPYlF4NTVBMnR4Vk80aWNDVXhCbU5tZEJOYXJ4?=
 =?utf-8?B?RVd2cEFJVGQrRTF3L0srSEpQS09xZnNPeEk5MzViZytnRUJsZCtmamNKcEl3?=
 =?utf-8?B?Mkhzd09GQS9keU5ySzJRTERDZ2xwZXRaUDN5Y256WkVnZUlpMDdxaXBQVEVF?=
 =?utf-8?B?YXRCazV5YnRQUmxFL1BSdFU0VVY0LzdEL2xHNDdlby8rZCtsN1lzd0d4TUpk?=
 =?utf-8?B?cVVDZ1ZNTDAyT3NQV1VMSEJSdFh2M1NDRGxLZDRweGplK2MyQytnbGZVc2ZR?=
 =?utf-8?B?bmEyUWR6ZG01MnBPMFQyS0VCenZ1cGdGQzFDYVlSOWNvZnpaSXFocG5RTHRk?=
 =?utf-8?B?UnZxS1prSFkrTTlXV044eGdhUHhISEc4djBLNEdlSEVCbzRzTGMyK1V5R3Va?=
 =?utf-8?B?WlN2NlhZMVg0TW1McUFHNThMMWhlNjFxUk80UlROWllQZUk2R0lFeUtFYVc4?=
 =?utf-8?B?ODRLUmhUQ2FkUEZVTFo0N09SMFpibFpYMVFPWG4rS09wTWViV0s4ZTBaTG5Z?=
 =?utf-8?B?UktGRHd1Wm9NRWlWelRqSGhIZVpKdUlSVWxJNXhDZDJUVHZtZDk1TVZJd3dP?=
 =?utf-8?B?VUNwYzRNbVIzQThoZUVrOVBNbHdyWENFSmRWMnYwamdRdEVlcEVKdz09?=
X-Exchange-RoutingPolicyChecked: ldve/KquhYxD36YKPbWOlWIuGff+SP/kWidbHHoO+pLpO/+zos7jqNIcUufBiD2YZwSW8AOBQX7IkiGHAfchiqpojabjdWM5gPFXNReq82bcbNuX65mlusq/joHok3KxvCgzurK0Zlkv4klVGafDZdZ0weHL32UN5MAZI4ETTvtkGDuEX8of6pfOSfIRqCr8gvEkHI+YF9sShpM/pFrv3Cp77Tm7+PbBU9PM7cL7NcItokuV0vtpSUTD3RGU8q3UfY6/JR/Y/eU37ROLd4kna+jFOmeiQLYHeXdEnQcE8dzHkV9XAEeKzfQvR4RWKcOZFdKalzMfgxnWqowBSh3IwQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b83bc10-eca7-417d-e0ad-08df54e6c5fa
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:50:25.4367 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: oI1WAa1WZHlESzaC55qk8dR6EqnOa8sFdFPdOR7C9Vst4+26LHsiUNbBhC0SqYACg6BQH4Ubo8G0xnxYC9OH4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6318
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 07-12-2026 14:46, Mallesh Koujalagi wrote:
> Repeated DB-ECC errors can be reported for pages that have already been
> hard-offlined. These reports are not actionable but still generate
> logs, CPER records, and DRM-RAS events.
>
> Suppress reporting when the repeated error is handled successfully.
> Continue to report failures so they remain visible.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Suggested-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
> v2:
> - Let the memory handler decide whether to skip the reports and send the
>    event after the handler. (Rodrigo)
> - Remove info log from xe_ras_process_errors(). (Riana)
>
> v3:
> - Set quiet flag in handle_page_offline(). (Riana)
> - Handle DRM-RAS event properly. (Sashiko)
>
> v4:
> - Use is_page_hard_offline() in xe_ras_process_errors(). (Riana)
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 44 +++++++++++++++++++++++++------------
>   1 file changed, 30 insertions(+), 14 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index fb78bc1f7743..fcb7f001641c 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -318,7 +318,8 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>   	return 0;
>   }
>   
> -static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw)
> +static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw,
> +			       bool *quiet)
>   {
>   	enum xe_ras_page_action action;
>   	u64 addr;
> @@ -364,10 +365,12 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>   	case -EEXIST:
>   		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
>   		       page_address);
> -		if (page_is_hard_offlined(xe, page_address))
> +		if (page_is_hard_offlined(xe, page_address)) {
>   			action = XE_RAS_PAGE_ACTION_REMOVE;
> -		else
> +			*quiet = true;

  Why can't we just add the DBE log in this function instead of the 
extra variable?

> +		} else {
>   			action = XE_RAS_PAGE_ACTION_OFFLINE;
> +		}
>   		break;
>   	case -ENOMEM:
>   	default:
> @@ -379,8 +382,10 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>    notify:
>   	if (notify_fw) {
>   		ret = send_page_offline_cmd(xe, page_address, action);
> -		if (ret)
> +		if (ret) {
> +			*quiet = false;
>   			return ret;
> +		}
>   	}
>   
>   	return 0;
> @@ -451,7 +456,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   				((struct xe_ras_offline_list_response *)resp)->max_entries;
>   
>   		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
> -			handle_page_offline(xe, common->page_addresses[i], notify_fw);
> +			bool quiet = false;
> +
> +			handle_page_offline(xe, common->page_addresses[i], notify_fw, &quiet);
>   			/* The pages are already offlined by firmware */
>   			if (!notify_fw) {
>   				index = common->page_addresses[i] >> XE_PTE_SHIFT;
> @@ -569,6 +576,16 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
>   	xe_drm_ras_event(xe, drm_component, drm_severity, value);
>   }
>   
> +static bool is_page_hard_offline(struct xe_device *xe, const struct xe_ras_error_array *arr)
> +{
> +	const struct xe_ras_memory_error *info = (const void *)arr->details;
> +
> +	return arr->counter.common.component == XE_RAS_COMP_DEVICE_MEMORY &&
> +	       info->category == XE_RAS_MEMORY_DB_ECC &&
> +	       IS_ALIGNED(info->sw_address, XE_PAGE_SIZE) &&
> +	       page_is_hard_offlined(xe, info->sw_address);
> +}

Why two functions with similar names? Can't we have xa_load check here 
and drop the first patch

> +
>   static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
>   {
>   	return uncorr_type == LOCAL_UNCORR_ERROR &&
> @@ -658,6 +675,7 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   {
>   	struct xe_ras_memory_error *info = (void *)arr->details;
>   	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
> +	bool quiet = false;
>   	int ret;
>   
>   	/*
> @@ -694,11 +712,12 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			break;
>   		}
>   
> -		ret = handle_page_offline(xe, info->sw_address, true);
> -		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> -			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> -			    "Double-bit ECC error detected at sw address 0x%llx\n",
> -			    info->sw_address);
> +		ret = handle_page_offline(xe, info->sw_address, true, &quiet);
> +		if (!quiet)
> +			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> +				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> +				    "Double-bit ECC error detected at sw address 0x%llx\n",
> +				    info->sw_address);
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
> @@ -912,11 +931,8 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   			if (!ras_counter_is_valid(xe, &arr->counter))
>   				continue;
>   
> -			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
> -				sev_to_str(severity));
> -
>   			/* Send event once per component */
> -			if (!(sent & BIT(component))) {
> +			if (!(sent & BIT(component)) && !is_page_hard_offline(xe, arr)) {

Move page_is_hard_offlined as the first check? Riana
>   				sent |= BIT(component);
>   				ras_send_error_event(xe, severity, component);
>   			}
