Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C5E5606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 14:44:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZJJ2unDe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3087B10E739;
	Tue,  8 Dec 2026 14:44:47 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 84AAA10E739
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 14:44:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796741081; x=1828277081;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=FOBWO/6NgFBLFMBRMfV0ZtgVYm7NyIHIq3cdg9vZ4qQ=;
 b=ZJJ2unDemTQNqm9txNKNDN/RQKPmpnx8qsxWqN7R2OC3mzVfqQhq1hMA
 F1iRmW1gVY8jvrObstrr72ezfx0yUpo8hLOpUp9S/oKz1UuzMOJl+VUFg
 DsfffEWhanNCafCWnr/xS2lzPSDqBXHZeQzy63tAo65e1IPNv4XxUMPvL
 7lXlSeMggqbSRlqNNFY9WEtpzPSJuiWq/cvvTcNCys7q5avtLsiy/AMAC
 njhlyDEIYQL5zPY0BCGSpZ0S7RwucvMIk3EMEQnvVR78k2f6SrjfeJzKH
 4MJoj9b5ae3t0GAY3PLTwZqTCEgow22uNeVtWlTibQEgDrg6OJGcVNndn g==;
X-CSE-ConnectionGUID: TT5xF+U5SfuSqaPOVckGUA==
X-CSE-MsgGUID: /4noTlG3QM+WN+QK5HQQmQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5588380"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5588380"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:44:40 -0800
X-CSE-ConnectionGUID: tMhlW+qKQfyGCACAxvvzaQ==
X-CSE-MsgGUID: 0QVK7jwHTjKTL9ImiPm7WA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6475863"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 06:44:40 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:44:39 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 06:44:39 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.61) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 06:44:39 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DFsojzsoIO66Szacu3sXjOseQ16V9+A12ZUCL0IIxzmBoIJti2lZ2t4Vq62XE28fscXrUjxergpQADQ6BF2YsdS4lKEbXg8z3LpyC9UQT4D4xJ3oY2Olyb7OJ1EgJLc+7teH3UTgjLm0Q3zCPX9pqWwX9mxO4zxxQJ4j1UrI0+68rZicUbjkdkJjt53/DeD6GR0CeHn7eOmZBIA2YtHwrJ0lAeqN12V0XRxTAFCgP7CqNoO0RNpU3lq9eghmPt5upUG1jfQ5IGI+UFjEAOvqSNmKQTHG4C4cxxDcwxap7xvfKK1KAb8dYJaX/7cXoVuLPa6YfWHWT+O48DFXXij3Fw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FOBWO/6NgFBLFMBRMfV0ZtgVYm7NyIHIq3cdg9vZ4qQ=;
 b=VZ9tIRrg0gXfjhOwTUTjL0a5dvNCZ7NgGPn9Med7/CpWs6N9gmQ58GyROapGb3g4dxQbm9qd/bG7ziDeSJ8EXhtg8M2tPj+tSF5Lekg8EbJ8+BbJwvRWplTf9UgvR4UtTOERDr7gQtRrjDfWgnYxRcfCP4BOPLdiJWjWxuhERbZVh5QV5td2SgMLZhcThVMCOkNP1bsJR1lhRjlAtGQu79KuD0BdZrradrqe56XpMT8wd577z48e/mRtItG9qh+DG+XeQhZkY55wDM2Z+O2i53CFRBPgZUZa7XVsqyL4BnhNI+v7AopFZ/OiBuojJspLtThYrQjrq6ODrkjorqxRxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by DS4PR11MB474012.namprd11.prod.outlook.com (2603:10b6:8:50e::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 14:42:40 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 14:42:40 +0000
Message-ID: <6d155152-7302-468a-b94e-c9651434ce08@intel.com>
Date: Tue, 8 Dec 2026 20:12:29 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 4/4] drm/xe/ras: Skip reports for repeated DB-ECC errors
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261207091620.2425242-6-mallesh.koujalagi@intel.com>
 <20261207091620.2425242-10-mallesh.koujalagi@intel.com>
 <0c220e2c-b744-4d65-8bc9-b7790fea7e9b@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <0c220e2c-b744-4d65-8bc9-b7790fea7e9b@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0056.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d3::11) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|DS4PR11MB474012:EE_
X-MS-Office365-Filtering-Correlation-Id: de0a78f6-855a-4358-a9a8-08df55398287
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|6133799003|261009223027099003|261021121427099003|261021123027099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 052gLj4mfOcE48QgpmHnZa78BFll75HmESiWHoCm/lA68SX2/AwwyVdzGoR80b9ytDRYyOT+92Rm7BTPVjS1bE6uKOiYPk4jyzFGoONrgqmhC9MiuTqa3BSvwsisL18fpdKtoihd19fwJQaXDjV6IYB1h5ICPkUMRdBM3mOI9DWsZZU/xGYBBVOJ4D8T9x7sGsWkTYXwwdO+bEEDxBGBFULTvckFHzwx7+vJsc/7KGffWvqdTlSbCNaC9lQA2d1W2q/C5dLDgV8Bd5aGDMwO2Rv1hRJEPDQSsSSCxybrXBHky/opq7dVe/N1XVxIawuZxTA+eTRzRJV4f0M1gjvTG1T1AxTU214IN9GXRqbkzOqrwU3pUBKe40m4IVNzgX+E5qx1gFYePaPmjpcYYg86hT17frWo3FD1JvPCcwGMxJPAFVI4+phrgf6JIuNdDouBMbi+oIxnLOQLOwWBYCiQXv2TsdMnqcVYBhnkDldh4ZfxZyroRO94Jet5bwlSLcvw05uz2vn/jYgqkuJWr1PGIw5CovGDabMO0kQkgLG3MpgZ4OTF0vmJJ5E9I3ee6Es8HJuuJpYmw/HrLdephnaIq9dwFbbomoXVS6pUrKOhTJjktSecRJsCPCelMYJITZKUcIgKCTBnMGOdYDKcV2etj3gHxy2quPgHky4tPfBxuzs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009223027099003)(261021121427099003)(261021123027099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SDZoOVJ2MC8wVm1mRndiRUdCRmZIZ1FFejBKcW52SUhLVlROLytweEgxUWNZ?=
 =?utf-8?B?UkFEbWZ6L1ZRS1BBTHJWUnIvb0RTSUI0MkFPcmREQXk1L1I3bk9QMWJCN085?=
 =?utf-8?B?SHljQWZEdVdib1pFM1lpMkJTNTdVNlJKcnIzVUJPWW54dXl0NVNCWjVjbDc2?=
 =?utf-8?B?RHFsTUR1aGNaZXdrMFgzQ2xUL1JHRDV2MEhxQWgyUEpBV3pyQUh1SnQ4SXI5?=
 =?utf-8?B?bTE4YVFTTU5GQ2s2aGpCc2NQMGxTb3hlSnQxeHJSZkJWcUVHZndlWGNzNW1h?=
 =?utf-8?B?TGVGWkV5YVl3U0VSN1YrUU9rZXJPKzZRVmxmRk1FRFZwczc3YzdIMVlqYlhh?=
 =?utf-8?B?eEVVUVJ6c1NvTFRyOEJjelExcmlzYk9LKzFQUm84b3J3TnVsbGJJL3VkNzhq?=
 =?utf-8?B?aHBvcVY3MWpOMUZ0bUxJQktzQkx1czcvNDRnTGRua1dQanpTcUZSNTlxemF6?=
 =?utf-8?B?Wkh2NEw2dGptcjBweDNlakFyZGYzMkZXb1R6dDJMTjk3eU1sMXFwR1FPY0pq?=
 =?utf-8?B?L1FMYWVXUjQxWlZDM095Ty9TMWM5dldyWS9tVk4xY0FadDloUHBDcHVKQU14?=
 =?utf-8?B?aWFsM0MremMwVEwrNlVhT2FjSEQxQlA3TnlsbWNwM0pRVU9ENXd1bkRJcFJp?=
 =?utf-8?B?YUNWRmRMb3dua0JTYm1PTURzRHJuUUpsenRPdmptdWdCVEtQNkg3ei9HVG82?=
 =?utf-8?B?aml6YWRseXM5K0Yvb2lWZmtBS24yRUEyNEF6clI4eUxQbDhOb2VON244SHk3?=
 =?utf-8?B?eFpqU3RSSWVva1VEM2RYa3ZVd0Vlb3BEUlN1Q3dlSTJ4Q3ZWSlNtbkNrSnFt?=
 =?utf-8?B?bHEyMW1GUWdyRmdXbUIwcXdhRUszUDlqZmhCclNWR3lpVDQ0ejNTZVV1QURy?=
 =?utf-8?B?clg0Rzg3anFDMzAwTEthTEswN0pBc3RENml0eDlXVUhmaHVSSGlKN0x6VElU?=
 =?utf-8?B?YU5RVTdlL3VDcTZBQnNVSXE2L0NMWHJMQ2IyY1QzMys0MUp0WW1ncWpBT1Ju?=
 =?utf-8?B?NmxzVEZIL09JbXlyZjFFU0R5V0JQV3hydnFHRXlBTWZwOFZxZWpJc2lyUWU5?=
 =?utf-8?B?cURNZmVYQVNpRVZTQUx6bnBkazZ0Y3JTc1YxT0RYZC85eUl5bmJ5aXJMTTE1?=
 =?utf-8?B?SHE3MGtySVd4U0dXZ2FIWmw1K25HRkhTd2NDZTlSMFVpeFNuT0MydU9IUkFW?=
 =?utf-8?B?Q0JKUEpWSTdsWnAwQ21qRTR1RnIrMTBRQTYzaEMzb3R1c3p5RE1sY1cvbHhM?=
 =?utf-8?B?clRZWkZaaTVDck5jZDFOU1FNUzFCanE2QkpsdmFWTnlneCtTbHR1TkVwTHFS?=
 =?utf-8?B?T2hCZzBBQkhMcVI0dUd3WnZtQ09VcVhiRUFlMnRFREJ4WUsyODFFZ1ZGQk1h?=
 =?utf-8?B?WTB2SlorVDg1aHBRamhJWVppRlFxNWpFREFRMUNPU2t5V1RBdFAvdkxBTVhr?=
 =?utf-8?B?Vkk4dkZadWliZ3d6YVhQdlFKV1dtRUljcHVCWEVMc2tleHh6cklmMzNYdlU4?=
 =?utf-8?B?aHdySm9Gc21OemNGODA2a3dPSmtXVTVGWmVibDZBOUhldzZFNXBkTjFMVVlm?=
 =?utf-8?B?aGFOdmZ2OVpadUJHQmNoZUlqbzBTd25xdmZMcHIrNzViVklxclFFbTUySkty?=
 =?utf-8?B?dmg2OVpnMDU3bWxTeExhd0pXcUFacURSK0J5a1ZGZHhCVkhVM1BLVWlUWjcr?=
 =?utf-8?B?aEc1WlBOSW5KcmR4MzdJQnFKT2lETk5DSFpqTVZEMmxYTlU4UjFvV0h2akVE?=
 =?utf-8?B?cEt1dUU5Tkh5OG9lZWtPSXAwZDRZbWN0V1dJK0JXeTNiZkNrWXhDdVJIeVlQ?=
 =?utf-8?B?UHlic1hJRGtZUFJJalJBZjQ5QURMSUlyajlWR2N4bHJHdStBM2JPc2tXSlpR?=
 =?utf-8?B?MVI3MEJMUkJwNmNSR2lpTDZUcHdsUEt4RnRhbFNFNWtPeGlLT2dKQ1dZeXV3?=
 =?utf-8?B?UVNHb2w0UG42SU1ZY2ZjbCtnZGk0WEJEbmZyZDlXMjVZdDQrSnFQRHN5Y1dG?=
 =?utf-8?B?WHlPZkg2M0ZYNURBdWxhTGt2cHcvZTdXTkhtazhaUVQ2MG5mOWhPTTRqMVVB?=
 =?utf-8?B?Q1ZUZEd3WU9TeW1oYjdoZmoraFR2WVFUeUxJM254cURtcncxVW5QS1lXSklH?=
 =?utf-8?B?b0ZsMmtySURsYUd0VjZsZGVSaUY5N2xpSHhsWVAxejdTOE1WVUdOUlZ1TS9J?=
 =?utf-8?B?RDNsSGk0aTdreUMxazJ2TDJReWpOZFNvaC8rVk55Z2NqRXoybStLSDVud29I?=
 =?utf-8?B?ZXdZSitHR1JwTTczWmJ4SnBlYWI5VnR5T1A2MkVTbHdQZXpYUm9kczZiZTQx?=
 =?utf-8?B?V0gxaHVVcXlOT1ptU1BvalpKa2R5OHZCWkxmV1pIWmJyS1N6WDZxRm9vb2li?=
 =?utf-8?Q?WnV6rguFv645a964=3D?=
X-Exchange-RoutingPolicyChecked: GpXka74HMEI0f6ZtHQsu+v+WjQdzgWPcLsjibZ3iOftgYLqGgVj+chsREH07NYGdvPVUYtqwQulZdp3NTEWmMcoDSUio2luY3cj0HuWSXW4ohlncGmRA9FNOEVPdAX5dFLsVTtLvsgAUZq2HWkT6wksM7WVDV2tQIYQfDZ2ExyuYfHpVrb2IecNPF9FtEJ8u6C2dr+Gt3ty804XkNRJ9+MAFwqikNAHIHi6JeSPmI1uHetMzdMaIVZlyb3SPLqKRmzpTZqm3+lEnYKlZ8945KbkOQMOMuVe/mrUf1lDenheFpCJSz03OkhVTR2udq9c41EFi5Rbvbvi2lbvzC69J5Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: de0a78f6-855a-4358-a9a8-08df55398287
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 14:42:40.5365 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: N7NPBPJn0qMX2raQMEmNInCV/DM376FkQrnglCv85X8orG8Aq8d2yCBWf0muR8ox2xgmc/zk3uqSEdkyWgO1XPC025NCrmrAKpN2wztDMQA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB474012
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


On 08-12-2026 10:20 am, Tauro, Riana wrote:
>
>
> On 07-12-2026 14:46, Mallesh Koujalagi wrote:
>> Repeated DB-ECC errors can be reported for pages that have already been
>> hard-offlined. These reports are not actionable but still generate
>> logs, CPER records, and DRM-RAS events.
>>
>> Suppress reporting when the repeated error is handled successfully.
>> Continue to report failures so they remain visible.
>>
>> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>> Suggested-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>> v2:
>> - Let the memory handler decide whether to skip the reports and send the
>>    event after the handler. (Rodrigo)
>> - Remove info log from xe_ras_process_errors(). (Riana)
>>
>> v3:
>> - Set quiet flag in handle_page_offline(). (Riana)
>> - Handle DRM-RAS event properly. (Sashiko)
>>
>> v4:
>> - Use is_page_hard_offline() in xe_ras_process_errors(). (Riana)
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 44 +++++++++++++++++++++++++------------
>>   1 file changed, 30 insertions(+), 14 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index fb78bc1f7743..fcb7f001641c 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -318,7 +318,8 @@ static int send_page_offline_cmd(struct xe_device 
>> *xe, u64 page_address,
>>       return 0;
>>   }
>>   -static int handle_page_offline(struct xe_device *xe, u64 
>> page_address, bool notify_fw)
>> +static int handle_page_offline(struct xe_device *xe, u64 
>> page_address, bool notify_fw,
>> +                   bool *quiet)
>>   {
>>       enum xe_ras_page_action action;
>>       u64 addr;
>> @@ -364,10 +365,12 @@ static int handle_page_offline(struct xe_device 
>> *xe, u64 page_address, bool noti
>>       case -EEXIST:
>>           xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined 
>> page address 0x%llx\n",
>>                  page_address);
>> -        if (page_is_hard_offlined(xe, page_address))
>> +        if (page_is_hard_offlined(xe, page_address)) {
>>               action = XE_RAS_PAGE_ACTION_REMOVE;
>> -        else
>> +            *quiet = true;
>
>  Why can't we just add the DBE log in this function instead of the 
> extra variable?

Yes, I'll add beginning of handle_page_offline() function with below 
code snippet.

+       /* Suppress reports for already hard-offlined pages */
+        if (arr && !xa_load(&state->offlined_pages, page_address >> 
XE_PTE_SHIFT))
+                xe_log_comp(xe, 
ras_sev_to_cper_sev(arr->counter.common.severity), DEVICE_MEMORY,
+                            &arr->counter, sizeof(arr->counter),
+                            "Double-bit ECC error detected at sw 
address 0x%llx\n", page_address);
+

>
>> +        } else {
>>               action = XE_RAS_PAGE_ACTION_OFFLINE;
>> +        }
>>           break;
>>       case -ENOMEM:
>>       default:
>> @@ -379,8 +382,10 @@ static int handle_page_offline(struct xe_device 
>> *xe, u64 page_address, bool noti
>>    notify:
>>       if (notify_fw) {
>>           ret = send_page_offline_cmd(xe, page_address, action);
>> -        if (ret)
>> +        if (ret) {
>> +            *quiet = false;
>>               return ret;
>> +        }
>>       }
>>         return 0;
>> @@ -451,7 +456,9 @@ static void process_offline_pages(struct 
>> xe_device *xe, u32 cmd, void *req, size
>>                   ((struct xe_ras_offline_list_response 
>> *)resp)->max_entries;
>>             for (i = 0; i < common->pages_returned && i < 
>> XE_RAS_NUM_PAGES; i++) {
>> -            handle_page_offline(xe, common->page_addresses[i], 
>> notify_fw);
>> +            bool quiet = false;
>> +
>> +            handle_page_offline(xe, common->page_addresses[i], 
>> notify_fw, &quiet);
>>               /* The pages are already offlined by firmware */
>>               if (!notify_fw) {
>>                   index = common->page_addresses[i] >> XE_PTE_SHIFT;
>> @@ -569,6 +576,16 @@ static void ras_send_error_event(struct 
>> xe_device *xe, u8 severity, u8 component
>>       xe_drm_ras_event(xe, drm_component, drm_severity, value);
>>   }
>>   +static bool is_page_hard_offline(struct xe_device *xe, const 
>> struct xe_ras_error_array *arr)
>> +{
>> +    const struct xe_ras_memory_error *info = (const void 
>> *)arr->details;
>> +
>> +    return arr->counter.common.component == 
>> XE_RAS_COMP_DEVICE_MEMORY &&
>> +           info->category == XE_RAS_MEMORY_DB_ECC &&
>> +           IS_ALIGNED(info->sw_address, XE_PAGE_SIZE) &&
>> +           page_is_hard_offlined(xe, info->sw_address);
>> +}
>
> Why two functions with similar names? Can't we have xa_load check here 
> and drop the first patch

Sure!, will drop first patch and update that function like below:

+static bool is_page_hard_offlined(struct xe_device *xe, const struct 
xe_ras_error_array *arr)
+{
+       const struct xe_ras_memory_error *info = (const void *)arr->details;
+
+       return arr->counter.common.component == XE_RAS_COMP_DEVICE_MEMORY &&
+              info->category == XE_RAS_MEMORY_DB_ECC &&
+              IS_ALIGNED(info->sw_address, XE_PAGE_SIZE) &&
+              xe_ras_get_enable_vram_page_offline(xe) &&
+              xa_load(&xe->ras.state.offlined_pages, info->sw_address 
 >> XE_PTE_SHIFT);
+}

>
>> +
>>   static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
>>   {
>>       return uncorr_type == LOCAL_UNCORR_ERROR &&
>> @@ -658,6 +675,7 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>   {
>>       struct xe_ras_memory_error *info = (void *)arr->details;
>>       u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
>> +    bool quiet = false;
>>       int ret;
>>         /*
>> @@ -694,11 +712,12 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>               break;
>>           }
>>   -        ret = handle_page_offline(xe, info->sw_address, true);
>> -        xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
>> -                DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>> -                "Double-bit ECC error detected at sw address 0x%llx\n",
>> -                info->sw_address);
>> +        ret = handle_page_offline(xe, info->sw_address, true, &quiet);
>> +        if (!quiet)
>> +            xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
>> +                    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>> +                    "Double-bit ECC error detected at sw address 
>> 0x%llx\n",
>> +                    info->sw_address);
>>           /*
>>            * Wedge the device with a bus reset for errors that 
>> require SBR to recover.
>>            * TODO: Trigger SBR using pci_reset_bus
>> @@ -912,11 +931,8 @@ enum xe_ras_recovery_action 
>> xe_ras_process_errors(struct xe_device *xe)
>>               if (!ras_counter_is_valid(xe, &arr->counter))
>>                   continue;
>>   -            xe_info(xe, "[RAS]: %s %s detected\n", 
>> comp_to_str(component),
>> -                sev_to_str(severity));
>> -
>>               /* Send event once per component */
>> -            if (!(sent & BIT(component))) {
>> +            if (!(sent & BIT(component)) && 
>> !is_page_hard_offline(xe, arr)) {
>
> Move page_is_hard_offlined as the first check? Riana

Ok, will update next revision!

Thanks,

-/Mallesh

>>                   sent |= BIT(component);
>>                   ras_send_error_event(xe, severity, component);
>>               }
