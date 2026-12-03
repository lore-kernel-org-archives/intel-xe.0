Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B70C606A682
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 10:04:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N1FMs4ZY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFAC010E41A;
	Thu,  3 Dec 2026 10:04:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2AC510E3AC
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 10:04:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796292245; x=1827828245;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=jbM7BJ1n5fK04wpw9AWl0AwD1hk4j8DOkBhA13bOwb4=;
 b=N1FMs4ZYk6bg/mag8aCOTkmQG7l8wQZwncm487SZsGKAWLaBnOIE25tU
 pr+FAM9sQxnR2j9q7KFfCN19AhooQs3V1iZrdbR52udfzsTvHKLm+Bz7c
 Y/tAAse/Sw9a6Fb1X4yiJ7c9q5EJkCeDd47hukFkL9zTfzbCoFxtirWoD
 5uuce9eRBenvoflIIMiEoIMtCoq2yNbvpiFiw86lGdDJTh9f5vLI9XK3M
 hOtKrec7NYqV8ZvW1w2RqAiIPns5flB8NPTx9kAwPAH05jfUcQxxZxGwk
 9aNtScAmJSYpmyeRziYpEAqdtXOkJ41OdQmWQgo/DwC3N6xb2YhErhAsK Q==;
X-CSE-ConnectionGUID: UEaSpzOgTYGJPDwuAOAflQ==
X-CSE-MsgGUID: 4uLA6U9WQxGdSrB1BPihSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5252075"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5252075"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:04:04 -0800
X-CSE-ConnectionGUID: 4kONaaRQTwuTAQqsw6S3nA==
X-CSE-MsgGUID: G4Mkc+U7SK+zZoztZ3dsQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="14038060"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 02:04:04 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 02:04:03 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 02:04:03 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 02:04:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Jjb8JtExLQDsgCDkqZT0UpVPDMLB2iHK/+1M3Q9HBNuvPjg0rPCY4qhORm4qM9/WXrXCemrpQnB0J7TD5Dy8vttV7rknI5Vj8jtlHdP5ef85isCREl16ZYzLSCq4Xm7TJcu8xs054/SLTBfZwc+HZiYySH9cBvtzFOfl7xMIgJILOq9Q1omegmS6EV6Z7BEacQHS7kxNxRJWlT3SSuOeIpEALL5qwFnUSlWK/3WVPDWqMypOZr0QGcRN7oKP/S9Umii2GqSMWtq8xfCF+sYEUvZrvHQyIi6OF19DR4NyLBPORktlkhSfdrGj6nHfJy+3mMlscqV4bdnJuXqhbQNHlQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jbM7BJ1n5fK04wpw9AWl0AwD1hk4j8DOkBhA13bOwb4=;
 b=EVbhFBGF7+WTVBLiJXT23gmUTUWtB5/i1P+g0UivNll66FNkSaZyiop0pdKRnDiyMf0ZqiV3iFRmlMjy17pc5i5Gamjx2IMSK6HzX6QeSltWAKTYnZb6c15E2cLtLzdgciEMHxfscJYuk2RgiWIqoIE1G23vXLR5dd1FQb5/q1Iw1+PtMwUQJUO7YooTDvuzze/BBAm5msfrpz9Nd/UQWJLVbornagfHcYNB4le+4ZTf6MXfkEABB0InNdhp3nGnHOqJpaK1OuHIZsfrx8or+Bx3ocZDiGGZhuk8OE5R4VmQMsD5QPJ+a2Rl2yBulIkjyrHW2N8tgZDSoCvz35qwsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB7844.namprd11.prod.outlook.com (2603:10b6:610:12a::17)
 by DS4PPF2EEA5C68E.namprd11.prod.outlook.com (2603:10b6:f:fc02::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.639.12; Thu, 3 Dec
 2026 10:03:55 +0000
Received: from CH3PR11MB7844.namprd11.prod.outlook.com
 ([fe80::1b09:28f3:5090:3380]) by CH3PR11MB7844.namprd11.prod.outlook.com
 ([fe80::1b09:28f3:5090:3380%3]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 10:03:55 +0000
Message-ID: <57c5b28d-0019-44b2-872a-6954427f496f@intel.com>
Date: Thu, 3 Dec 2026 15:33:45 +0530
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
 <4fe55e09-bd85-4a95-a1c3-0bd94d4434c7@intel.com>
 <37f0bf3a-8d7e-47f9-8fb2-ea02601ecdcc@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <37f0bf3a-8d7e-47f9-8fb2-ea02601ecdcc@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0048.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:81::19) To CH3PR11MB7844.namprd11.prod.outlook.com
 (2603:10b6:610:12a::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB7844:EE_|DS4PPF2EEA5C68E:EE_
X-MS-Office365-Filtering-Correlation-Id: c9d03c83-84b0-4a2a-6511-08df5124bd64
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|10070799003|23010399003|366016|1800799024|376014|261028144727099003|261102123227099003|261026121527099003|261021123027099003|11063799006|10067099003|261022105027099003|261022075727099003|261021121427099003|4143699003|56012099006|261026140227099003|18002099003|261009223027099003|22082099003;
X-Microsoft-Antispam-Message-Info: 6LTxGLQ5M+Zy5EizKF23+O1pI/0o569xXO+DGMeRYHGxYULuJxUFwuXrG5ylDhw40YaY9zQVwC+9F29k1LDp8g9HKQcXUlCUnalgX546WWqqTM2V+cEXKqkuJr5Onpl/k9I0iYV5x4hAQ/CYivd7qg7/6xZO2hWziNoeoXxR/JhoR2XYYmrayYmVheHeBA/SdSSotzKysGsS/xyungLxereq2YS6X8C3ytU3NGUp10i+Rm21UNl12GlAVe+RcVfrxcdq6Xr8U37urHoKUxiqXwAlFhTUP8D/NtquVO4ChwISbtsJAuxStVg04VRRq3CK4DHgSDJMgfnFvRHreKosu2UBPD9G/zcdodUSsIzDTlLucb0f4PMd2VRZ35KP5WbMldl/8vPK67Ddmet+HhMs9krkzfQqQafO+B8dIVdstFB/CtMd2ht7A702cEchFEnoxC7/xzzubjxghAHFdhFyc6z4t0NjRPew4HAOt2EBg1D5tC3OpaHDraIIHxTdPjbxDiIPBS934avRklPN4Sp0c34HBzFwX15Oo2KGzDMWBK666mQofTF6USyRohNRcEON6YGZ4Z6zF7rCN7u1YCmYjGqsCxOpFEyLP+ySO3vdQkDyP1fqxBpFN4mg7luIrawD
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB7844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(10070799003)(23010399003)(366016)(1800799024)(376014)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(11063799006)(10067099003)(261022105027099003)(261022075727099003)(261021121427099003)(4143699003)(56012099006)(261026140227099003)(18002099003)(261009223027099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 2
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OURFM2d0QlBRTDNmeURJYmJPM1BHWCtEZktsZ2JqZ1RtY1FxL3VSNlpFTWNk?=
 =?utf-8?B?NkFqVlE2eEhJeHJyczJMMXZtSUI0anhodkVxZjhNcnV1a1JkcTFQRDNYanB2?=
 =?utf-8?B?V1FFT2E5RXJoTkxUcGdWdVNmem11V0R4QkhJaWxERDBhVEVnQjdMczV4dlAy?=
 =?utf-8?B?R1Noc3VqNlRLbGQ4WmxpRmdEejRaeDcyN3YrdzB3eHR2VUVWd3NFenJNMVFX?=
 =?utf-8?B?M1NGR1R2T2I4RXcrY3ZTR3ZXc3BLQ2I3b3NOdEUyTGhMZWdqRWxrQnNUeVNE?=
 =?utf-8?B?MUVqMmRoUGZvb3E0N3lwNUxwbk5CbldOMTlJdE5mVzhkSlgrdEsrZ2w3TnZu?=
 =?utf-8?B?ZndtaEhkM0orclBKSHBQMklxdWdPcStXMXN2YklMdXJwM0QrcVNyczNCczBS?=
 =?utf-8?B?QUZscWVjZkFpYVRKZzFUakVDd3FET0RxZjFRTjVNbTFqTzVHVWVHUlpKdHBJ?=
 =?utf-8?B?TEtHTEovbXRBRVFRZzBiaXpYRENuV1ZrbUJ4c3hqVTdGNElEWXJ0T1JTNWFS?=
 =?utf-8?B?VUVUZ28xTEs1ZHJVemJoYndYVlc3Um5YMmdqTHl2MHNGQ2R1RHRCS3VCUHps?=
 =?utf-8?B?RDNTUUE1ODhGV0FhN1Z0N0ZMb25rRGtRTW9PSEdDMWJrbzdLaFVpUk1Uc3Nw?=
 =?utf-8?B?dWppbGwxbjRoZUtEQ1JzakVIRlN0OEpZbmhZSStSRjlmZzk0cnlOWmJKc1lX?=
 =?utf-8?B?OTl4VFdJd0ZJcE01U2Z5clRpNTBnZHVuR0pkWFhyUGwwc2Q2dldoZUs3b0hn?=
 =?utf-8?B?UjRDZmkyMXpCamVRWUFEVUQ4TlAyKy82aGo3SVljcWNOa3hSNnR0WmozQmxW?=
 =?utf-8?B?N2czQmozM1h6RW0vWDlaN0dDREw1N1hHSzN5dUhOVWdaQjg3WmZNRXBDWjJh?=
 =?utf-8?B?bm55dVRBZ0JKdjR2cFk0MmZhSzNyeElyL0E5Y0ptSUZJMWpRbmRydFZiUnR0?=
 =?utf-8?B?R0I5RHpoZVRCYW5pNlVHWVJvVWE5NjhvbmEyeGZxWHdvNC9YOG1Sdk9qSnp5?=
 =?utf-8?B?aFdpQ3ZsMDhCUzNMWVlLbDZPU25TcUEvbXFOT1U2NDUrWUVIcDJaUFR0Zzdi?=
 =?utf-8?B?Y3FuUGJ3dEVwSGtpcnAzREYzR1cwT0NzK3pWbzlnM1V1UUg2U1NuMXo5d3dx?=
 =?utf-8?B?elpqcG9mbEhtcXdvNVJtUEdWN0w5ZitieWJVS0ZaZUVUMThObzFpTDNPVjNZ?=
 =?utf-8?B?V1JpNy84YlFTdmcrZFFJSkZGVm1ZRk1kb1o5bzBtUDFzUEt2WG1oVjhhVTlh?=
 =?utf-8?B?eEFySDROcmE3aGE5VmZHRlh2bllGRkZ2ZlM0OS9rVzducmxnQnY5OGRncmZB?=
 =?utf-8?B?Znh6Yi9wT2o3d0lUd1p3WWdRRXRmeGdzTUt5cGR1bXRXNVFZNng0a3d0YUpY?=
 =?utf-8?B?TW5oeTB1NW9LU2t3WlR4U2JuREZUcHZZOU5ZUjVEZTlFYnZ3VU5yWTh5Wmo1?=
 =?utf-8?B?TVNzRDJyMU1SZ3VZN3hpQ3A2QW1EQW9LdTJFWmxPNUJnaEswWllZZFdkUTc1?=
 =?utf-8?B?RXFOa2FEeXFKZml2MXE4SU5pZWJGaksvUjhlZEJjL0xNTm5UQld5RzVFOThh?=
 =?utf-8?B?eSt4SmZSaGhGYm11NXljcUZ2dkRYUzlDdU1kelUvcGFCNUJSNGxuVHp4cktY?=
 =?utf-8?B?S2t1SDIyOW5uS2RWazV2NXdDUlVRNVZXb2haN1A4UjFPUFh0cnh6dTh6VXRy?=
 =?utf-8?B?WnJkbWpjWGd6dGY0UVZxZ0pIdEl6cmNvZEY1YzVVNDBKNDlja3dsaHdvd2JL?=
 =?utf-8?B?REZKbjc5b2hXNjB2QmhsMFkyTWNrWFFtMTh6SVF4OGEwcTBWbjNDSU9VUlJP?=
 =?utf-8?B?R0xlSzJQVDJBT2JEQXhLR3JRSGx5MjJhbEJ2U2NWOGJRRHFiTWwzR2JFa2RS?=
 =?utf-8?B?Y1M4SWVoTTc4Y09ISVlmZENmYkRySk9rRGk0TU9laFRkQ2dJRzZ1SzRTdnZD?=
 =?utf-8?B?Mno0WTZXdWVRSG1LWUo5MkY0Ri92dHo2UXZHV3VLQW1YOWY1ZjZHM2VKRnBL?=
 =?utf-8?B?cmRjcGorRnpValZGaEN6MmVLZXFnejdrTTFWZHF4N1FHSjNTNXNhRkQ5RFRB?=
 =?utf-8?B?TUZhUlQ1SEJJZlBObzdVaVM1VTdORmx5KzFyY2tqWFo4ZUVmRG5CNVhUb3l0?=
 =?utf-8?B?VzhnNG8zdzA0OXdtTmhFczVJZC9Ea0wyZ0diZzdPSktTRGJ4YUtYRS9Bbm94?=
 =?utf-8?B?TmNhY1Nab3V2R0FPL2ZNNk16VlI0ellQOStxZ3RvUUg5bSs0b3ZJM0J5K2ln?=
 =?utf-8?B?Z0tndFdLV3V1RHVFVnNiYTZLd2ppNTBKaGxUbEVKZXFnOUJtVlpHUVovZExN?=
 =?utf-8?B?RFIzSm1TeXJSWmFHSEd3MXQ4eTRaS2R5WTNIQXNCQXpEV2ZYRVFMdURtSVlQ?=
 =?utf-8?Q?4YIE0w+IZIFzToExlRW+mzmgzbSczrRDZOvmWvEOO4O2G?=
X-MS-Exchange-AntiSpam-MessageData-1: QxNv6He+4NIMTvLtxiBEYhO9BfR9kuc8OXk=
X-Exchange-RoutingPolicyChecked: YIDYIzBxxh2gXT3dcMlA5JI+bjrdnO7KDJT+cDdUMo0sidgWemmDDBFuz2RbeNlZeGisEm54xwZXGpUbuurxuyu87JjzpYlxFCl5TIlewo1m7HnvAvmQyy/WPpZipAxszltn6dSktC/zPdE2YkkYabizq9wb10KXPpJvuMETIGfTUJdDAv6BG5PpO/Wx0mUg5TSN01wGqls8VTE8ALENzdN4A6VLW11jVdqMXfQqR/9ePn3odlsDiLuN4gqHam5lQ6vUAp+HPJqlc8ioVcLN4LVjJDcSw8hS5UR89tDbaK9QOt561VMUI3Ej9pYK029Gj+POSU96AngV7JCnQstp2Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: c9d03c83-84b0-4a2a-6511-08df5124bd64
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB7844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 10:03:55.0030 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 36GeiLa3Zl9p/5Sk/OhEL5m2vMc26Us3SRVa2oEhduUm7ZWjke/Q+J0saFM7ChuWtZUbYpeWvV46jIq6wvKfhulNdMvftpBoV/KJFCSMzLQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF2EEA5C68E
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


On 03-12-2026 01:08 pm, Tauro, Riana wrote:
>
> On 03-12-2026 12:34, Mallesh, Koujalagi wrote:
>>
>> On 03-12-2026 10:58 am, Tauro, Riana wrote:
>>>
>>> On 02-12-2026 17:27, Mallesh Koujalagi wrote:
>>>> DB-ECC errors may be reported repeatedly for pages that firmware has
>>>> already hard-offlined. These repeated reports are not actionable but
>>>> still generate log messages and error events.
>>>>
>>>> Suppress reporting for such pages to reduce noise. Keep reporting when
>>>> VRAM page offlining is disabled, as the page remains in use.
>>>>
>>>> Cc: Raag Jadav <raag.jadav@intel.com>
>>>> Cc: Riana Tauro <riana.tauro@intel.com>
>>>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>>>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>>>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>>>> ---
>>>>   drivers/gpu/drm/xe/xe_ras.c | 30 ++++++++++++++++++++++++------
>>>>   1 file changed, 24 insertions(+), 6 deletions(-)
>>>>
>>>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>>>> index fa23325fb691..b92295539499 100644
>>>> --- a/drivers/gpu/drm/xe/xe_ras.c
>>>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>>>> @@ -398,6 +398,22 @@ static bool ras_counter_is_valid(struct 
>>>> xe_device *xe, struct xe_ras_error_class
>>>>       return true;
>>>>   }
>>>>   +/* Check for a repeated DB-ECC error on an already hard-offlined 
>>>> page */
>>>> +static bool is_recurrent_db_ecc(struct xe_device *xe, struct 
>>>> xe_ras_error_array *arr)
>>>> +{
>>>> +    struct xe_ras_memory_error *info = (void *)arr->details;
>>>> +
>>>> +    if (arr->counter.common.component != XE_RAS_COMP_DEVICE_MEMORY ||
>>>> +        info->category != XE_RAS_MEMORY_DB_ECC)
>>>> +        return false;
>>>> +
>>>> +    /* Report all errors when page offlining is disabled */
>>>> +    if (!xe_ras_get_enable_vram_page_offline(xe))
>>>> +        return false;
>>>> +
>>>> +    return page_is_hard_offlined(xe, info->sw_address);
>>>> +}
>>>> +
>>>>   /*
>>>>    * Fetch and process offline list and queue from firmware via 
>>>> mailbox. @notify_fw controls
>>>>    * whether firmware is notified of the offline/remove action.
>>>> @@ -880,13 +896,15 @@ enum xe_ras_recovery_action 
>>>> xe_ras_process_errors(struct xe_device *xe)
>>>>               if (!ras_counter_is_valid(xe, &arr->counter))
>>>>                   continue;
>>>>   -            xe_info(xe, "[RAS]: %s %s detected\n", 
>>>> comp_to_str(component),
>>>> -                sev_to_str(severity));
>>>> +            if (!is_recurrent_db_ecc(xe, arr)) {
>>>> +                xe_info(xe, "[RAS]: %s %s detected\n", 
>>>> comp_to_str(component),
>>>> +                    sev_to_str(severity));
>>>
>>> All error components have their own logging. Downgrade the log to 
>>> xe_dbg instead of another check
>>
>> In next revision, I'll make hard-offline scenario to xe_dbg with 
>> check. As you mentioned in 
>> https://patchwork.freedesktop.org/patch/775458/?series=180294&rev=1 , 
>> we need log info to debug issue so I would not change that part.
>
>
> Sorry i don't understand. In next revision will you be downgrading 
> this to dbg?
>
As you pointed, I'll  remove xe_info(xe, "[RAS]: %s %s detected\n", 
comp_to_str(component)...

Thanks,

-/Mallesh

> Riana
>
>>
>>
>> Thanks,
>>
>> -/Mallesh
>>
>>>
>>> Thanks
>>> Riana
>>>
>>>>   -            /* Send event once per component */
>>>> -            if (!(sent & BIT(component))) {
>>>> -                sent |= BIT(component);
>>>> -                ras_send_error_event(xe, severity, component);
>>>> +                /* Send event once per component */
>>>> +                if (!(sent & BIT(component))) {
>>>> +                    sent |= BIT(component);
>>>> +                    ras_send_error_event(xe, severity, component);
>>>> +                }
>>>>               }
>>>>                 switch (component) {
