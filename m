Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CD76606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 14:27:57 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UQAZCLfi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D5A6610EBF9;
	Mon, 14 Dec 2026 14:27:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1DBDE10E783;
 Mon, 14 Dec 2026 14:27:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797258466; x=1828794466;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=MZ+Foo0ZYH58VtoRMhJGiEUy3TxZ4VsOrzjvU9qyqSY=;
 b=UQAZCLfiNJ9F4/l/vkT1YYDse4p/+VexhEvsDDxJn17YgmODcz1hIxju
 Ojjnov7mVK5gDcN/j2dUzHIG3ALR4jTtk8KE1kbWfzo1bg968GU3cBckQ
 SDmN6oeBSM5qnryEqUbgDTOQTrkHOxNhrahx6RStyuxU1QvhXP3RNCpKG
 RLOSIhbhrp8SZ/F+qeW+uXrx43TbaZf3QCgqECqtz+wyRLEAoMmXawPO6
 Au0H3BnpdS9zJZC6yjp1iT86267e+LSXtW60W9nYDJ0pwremRH3JXEgml
 lWamozu1EtgQO5rbIFFgBIKhSA0HDsQtfRvaCLE1t06hZ8BE2x5FNbIWG w==;
X-CSE-ConnectionGUID: nTZ8c750Toqgzpbrq8q+/g==
X-CSE-MsgGUID: eZCxXbvRThq6lxGCSP7PIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6208008"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6208008"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:27:46 -0800
X-CSE-ConnectionGUID: gVBjfmktT0+FwAM2GJR6pg==
X-CSE-MsgGUID: sfTwkM80QICsmKwfRGkXvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="8173697"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:27:45 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:27:45 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:27:45 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.28) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:27:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cZNdg5Gn88Duw2GInmzDNODKypvuUop8LkssMpiC5Hv3u1P1l8XH67vSdbnmWOQ9I3lx6Q1f2/L2v5i4g0+4f6EXuyLcvGkVjJLbI6YFQ9uQ91HvIcB5wMf+kfnxOD5Ejg5L/fLT8skSIbL1ZJlIAzRST84IKda2fORTBg8rqNLFoQVae/Om9tkCdnr7tiW+spsFcd35oTCG0z68wnpYzK/sq2QhWwEFv/CAkA9tkg6QxqXlS/spaLpzXnAHbXlCvrLvdFHYneT5NPfB4qGsTGWN4zVmvJLzGrTCPgKYQaJOp1XG9+dlW9nF2dg/IwogqG+mdEzVFctnMGkLLuk1Zw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MZ+Foo0ZYH58VtoRMhJGiEUy3TxZ4VsOrzjvU9qyqSY=;
 b=VIcWj4EUfiKzNHTHlwCW10sddTQlhkblYl1I7Z92BH10PPsB53CoTUTMtAZ4v7mLbYhQrfmHDZi28p6i/ljWkUBRK3RV7JiTtXW2IAs0B7eRbbrXFmB3egkv0NxTm52fDi6jbl2nCPd2aMOCuMK+yJyo6TFxxHXNe1nqzZ7vhi4YxszyDATzur9muL4HMd5xBtySp+uoerUyZ2/rVTmnmIILWORDA9d0hH0huS0PWdRpOueMcy9ilpeBEhGFqh7oqdjcXw2O2YnAMkVomuEaUCT/YVKYM/GPrH59iBbbOgbaL8Rj0xi+85Uyb3vVBI0/GEVlBAnHqGf4W5bBaOuz5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11) by CH4PR11MB508343.namprd11.prod.outlook.com
 (2603:10b6:610:523::9) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 14:27:43 +0000
Received: from LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c]) by LY0PR11MB357627.namprd11.prod.outlook.com
 ([fe80::71fd:d139:945b:a71c%5]) with mapi id 15.21.0688.013; Mon, 14 Dec 2026
 14:27:42 +0000
Message-ID: <43d0dc5b-b93a-4a33-9859-209538932c1c@intel.com>
Date: Mon, 14 Dec 2026 19:57:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 5/8] drm/i915/color: Copy plane color_mgmt_changed to
 joiner secondary planes
To: Gil Dekel <gildekel@google.com>, <intel-gfx@lists.freedesktop.org>,
 <intel-xe@lists.freedesktop.org>
CC: Sean Paul <seanpaul@google.com>, Uma Shankar <uma.shankar@intel.com>,
 Pranay Samala <pranay.samala@intel.com>, Swati Sharma
 <swati2.sharma@intel.com>, Vidya Srinivas <vidya.srinivas@intel.com>, "Khaled
 Almahallawy" <khaled.almahallawy@intel.com>, Sasha McIntosh
 <sashamcintosh@google.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-6-chaitanya.kumar.borah@intel.com>
 <20261210204948.1271539-1-gildekel@google.com>
Content-Language: en-GB
From: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210204948.1271539-1-gildekel@google.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0065.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::9) To LY0PR11MB357627.namprd11.prod.outlook.com
 (2603:10b6:404:21a::11)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LY0PR11MB357627:EE_|CH4PR11MB508343:EE_
X-MS-Office365-Filtering-Correlation-Id: a7cd411b-34ba-48aa-8cc7-08df59ee69f7
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: nqBln9OnzbZQ0XGdE452JnUlKQLTSbx6TjuniBSxJbTBsuZYFyPEtEuc1zSC+nx2ceDFP9gnC4NSrijymBYhSRpt/hDYD8zvGzia7YwdlU8OJ3pfln1RNrWGxlxOlA61q5bmnU5OL0UhhQozJkxwTawVHedgDNOf3xAkJvWKYHpbOFqGSHcV1d1RiRugGXFxTOLSxoOEFQzIDQwXlmMuYysWjyy/CEqqRhBXP6NurEjXF7uqRM0G1lN5OkG6nmHgGXIgL/vu5/5lJvyLZf7sQJQUv4qhNJj4hIRMuvrQLVq8Q28kd55cd8bviZlnElgQu+HiDx06VQWaOHENL9g81E5+FIuOC9QBBmrJJfj1LR78FFWndYI1JN6o5XjPKS2bNlpuPMGtWB2v9AgVpl+ImVAIjbSJ7bwsfT2MDHR1dnYb3e8owjFbBgC6ROiM7vU26pHMX3A+Gxn+4n6f9ViMQVsFmRGncd2HyrBRzET7Kd82Pptwkfb48jsrYCiHnXUPkVNuV/xpqAAifWEghfGmNWr5GIK0pYNmUB8GzVFXrXqNEfsMQKAXuDVmtNWfVut4cV0wnGYLhzJyV3UAx+vwO2PoqyNnCF0Z+vTWTFqGDdyUdOnfe1WUhlJOiB4Zw7IQ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LY0PR11MB357627.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?R0JCRXh2THltdkl2RXVOcU10dWxSdjBwelZOOERBcDFFMVZnK2VJd2pqK1ph?=
 =?utf-8?B?T2Rqa0QrNWxNVFZPdi93R2Q1ZnZiSFhZQ0twT0l3c3FDWUNObnNFSnNUU3c5?=
 =?utf-8?B?Mlo2WGpNNmdTZXcyc3VKTlhkTTZEY25oZnd5RUJuZTI5TGpraC9XLzlhYnhW?=
 =?utf-8?B?VWp5bGpsU3RsU2JTeHYvMDNOMHBEQ2NWU1BzQTEvREY4Z2NVM1lURjBIS0Zm?=
 =?utf-8?B?UlFnV3F6THBMU3BqczFLOFhhM1laaHdOUjRjSmd0aWVaRWQwcitJZjkvQ3Zx?=
 =?utf-8?B?VU1kVTB0WmNaU290SFpkV0tYRGVWbG9MaFIzRkJFREcxaWxzaWhwaUZJR01B?=
 =?utf-8?B?ejJ0SDU1K0Q2anBHMGtMZmlQSVB5U05FZzgzc29qQ3VCSStZalNBaWJibi9l?=
 =?utf-8?B?bnpIbThwbWlNT1RCNExFMzIvTy94YjlwV0xVb3hzTFFnSWVRcUdrQ01CTytn?=
 =?utf-8?B?NGtXTzRDQVZmbmRURlBxbmdDT1ZTYWlKOENGV091ejVzNHB6Y0h6NEY4ajBM?=
 =?utf-8?B?VHlUWVlKcUd3N3dJaWVkbGJzTGRoVk9oanFZTmluTG9WVXhDQkFhcmNoeTV1?=
 =?utf-8?B?dVNxYll4UHRvL3J4V3BpVEkyVUZNMW9tYm45L3dEU0pGaGR0SWlBOW9ZODJZ?=
 =?utf-8?B?cTVWNVRXcTlmL2pyTkp6NGU1V1NqYm9lQklRemh0OC81bDRrRzc4QlpuQU0y?=
 =?utf-8?B?ZmVoM3czTGRhUkpoRklnRXBvbTh5QW5oOTRpaTc5Tm9LOVV3Z1oyN2NXNzFV?=
 =?utf-8?B?cEc5Y3pyRmNJYnBBdUlodGpmWUpQbi93K3U5aUttZHlvRXg1bmhaVnUxanpt?=
 =?utf-8?B?VUxXa2FOcGdzdktuWFp2T2NhdmZXR0lrUmw0ODV0SWVFYnlVeDlwaTNlL1lY?=
 =?utf-8?B?a1luZjU3Ym5PMlA1ajRSWWlpQlJacE53VXhlMHVnanpJOG1semYrWXN1UE92?=
 =?utf-8?B?V21wcXFKaTVuazRLRUE2ckllQ1NoK3J2REh5bmNuOU8wUnpIUHpBMjBtdWRt?=
 =?utf-8?B?bVltK1BtU0RhMTRCUnRTQWRKWXVEL2dzeWtTdXBNd29ROExXS08vc2R0ZXRs?=
 =?utf-8?B?ckw4V2g1WE96TENjaGNMb2VnT1RNdis0aGxHL2FRUlExUzZiaVVyaFFKVE9D?=
 =?utf-8?B?WlR2MXJLRmtEMWtBL0F1TU5TUk1zWjUzaHhKQjEzSmJRVTNtUTBOUFAzK1VZ?=
 =?utf-8?B?NEJ0cWh3K0xxRDJ0T1B0a3R5M1Z0a2M4anR2L1dLaXhkbWdMcGwyVjBENXc4?=
 =?utf-8?B?a3dSR3Z0L3Qrc3JhMmc0SHdUbnFhdEhuSkFvT3dJU2ZwZFRhNWpFZHFTSExp?=
 =?utf-8?B?ZE13UWl4am9LcVB2bGg0eDZwSmpSRFI4M2h2RnpMcktLNjhYZVk1NnRrQ1dU?=
 =?utf-8?B?OEV1REVLd29EeHNXYm45dHdWTG5EQjRjdk80aW5vaEJUdzFTbjduZWhKZ05x?=
 =?utf-8?B?NERDTWRUY3VicEZGbENQMXFKQkE2WU5ONEJiL1VTNTYyVGhUQVlPUlM5Nk1h?=
 =?utf-8?B?SnRLQ290eHg3ekxGTzdzZ3VCN2FFbEhKWHJEU21RU3VaK0QzMGhzSkx3NzRv?=
 =?utf-8?B?endqVWNVTmxvOUFKY0p2Z3ZmRW5uenZORlkrQkgrQkhCTmNRczlNZ3kzV1dS?=
 =?utf-8?B?Y1p5clhzZ2FLU2tWUTRQRytGalNSM2hQcHdnT1NVKytzaEh6ZkhnL3pTR09K?=
 =?utf-8?B?QktERFBXeXA5Rkl2K2hmV214RURKTzlFd0QzTG0rR3pxSUl3QmRQR2h3Mnpq?=
 =?utf-8?B?RVlLOGpmdE53L3JvN2dML2JOUTkxaDB5UFk2aElVZlp3TVJkNHNwQzFFWUsr?=
 =?utf-8?B?U3dBMEFCTU5zZFRsKzBIVnBzdGVCUUhHbWN2OHRhTUtnaU4wNm02TmpjbFdT?=
 =?utf-8?B?MWlCT2ZuSThBd1lvZlpPV3hLNXkwYm0ySUJ0aUZMUUJvZEFNNy9MTHVvSXd4?=
 =?utf-8?B?U3BFcjRJWitCSnkwc29xZFQwTnBHY3FJYktDcmxWclVhRU5tTFFoVngvMzVX?=
 =?utf-8?B?Y2plSXB1VkkyR0dXVWNET09tVlFqS00wUFVwczFyUUs2cG9SdExWYmJWVW50?=
 =?utf-8?B?VllwNWx3NU0rMEtFKzBtREdmZ0lCYjhpVEI2Wmk4WTJzd29SU0d2NHlHWkYx?=
 =?utf-8?B?amozVFlLK3l6MjBZR1VGdGtCZVJVd1dHZWIwVlJGaUNEMDh6dHNHQXZZVEk1?=
 =?utf-8?B?b2k5dGp0dldQWGhTYkQ0MmIrNDBOU2xuV3c1MjZleDlNYWlBcVVFa3k3OVRz?=
 =?utf-8?B?WVFIMlRGcEh3Qkd3MmV2QnMza0NjT1ZGVGdOSUlaZkpKc3FHaFpQK3NISkNM?=
 =?utf-8?B?SFNabXRTL3BFYWJoZGJWZjl1czJ1UkRFWWNpWFU1RzlGeEdNSVpncmZtU0JN?=
 =?utf-8?Q?qkNwnI8tJlZeqt2w=3D?=
X-Exchange-RoutingPolicyChecked: HFJf4lhHQsdp2TWkcMBeutiHw6t+WKKh6tjIyrg+mAZr322jyVCUb37UXGNhGjcjKrMBhlHcG5S9CCemw4DfX3H4F6EdnZqzzHzxxuCNwXMfl8hNlwJjwBYhNeKDbBZ/1s/JmQ9uKJnOfRUDpuJnxM4qp5bLqbV1kAayC31SD8Dng/r3zwQqnVHpG1ytMKLOuvmLpsWHTTQHyQphsD9mQqfdTxUefuOxFybI/En6US576pjcG8YWqt7HS4IZ1KtB4E/E2J1rAHXXGCwAh12e8L3Jg3p1N+h5YYB9ty1g48JNsOHDVh92uYPSAbL2JmrLicr2IenfrtEaiPO2lPX6Ew==
X-MS-Exchange-CrossTenant-Network-Message-Id: a7cd411b-34ba-48aa-8cc7-08df59ee69f7
X-MS-Exchange-CrossTenant-AuthSource: LY0PR11MB357627.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:27:42.8076 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UlBo3zmxOCHtYqDL2PvuH+eCshCZukBAtFEzthYb/kJHueKince5aJL9yCDopD88qETTQNjVbpl3ouIPBx3iLGIWdjawzi0sxsMzsdACAec=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH4PR11MB508343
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 2:19 AM, Gil Dekel wrote:
> Hi Chaitanya,
> 
>> @@ -1007,6 +1007,9 @@ static int plane_atomic_check(struct intel_atomic_state *state,
>>   					  new_primary_crtc_plane_state,
>>   					  crtc);
>>   
>> +	new_plane_state->uapi.color_mgmt_changed =
>> +		new_primary_crtc_plane_state->uapi.color_mgmt_changed;
> 
> Separate follow-up note for joiner secondary planes:
> intel_color_load_3dlut() and intel_color_plane_commit_arm() read
> plane_state->uapi.crtc (NULL on joiner secondary planes instead of
> hw.crtc), 
These should be taken care by [1], reviews are welcome there too :)

> and glk_plane_color_ctl_input_csc() checks the secondary
> plane's own uapi.color_pipeline (also NULL).
> 

Ouch :( I will take it up. For now I think the fb->format->is_yuv check 
keeps us safe in most cases.

[1] 
https://lore.kernel.org/intel-gfx/20261209080642.370926-1-chaitanya.kumar.borah@intel.com/

Regards
Chaitanya

> Reviewed-by: Gil Dekel <gildekel@google.com>
> 
> Assisted-by: Gemini, Claude

