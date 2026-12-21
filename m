Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D3657606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 06:57:15 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XYMTmGuU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9A45310E361;
	Mon, 21 Dec 2026 06:57:10 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C42AA10E399
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 06:57:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797836225; x=1829372225;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=RD5kQlUks4ws4JB0x6JhVsJpy6rHiGJFG3nj9j3jEkI=;
 b=XYMTmGuUzX2tFW3i9V72PJUiIKhKRTxgC9eAAZ26T4+WTc1niBTNbik4
 UbHE0JJ3L1j2DCYTNjIVKDM7YPIJVLQ/FmqU2zWbbfPS7osAFBS9pPs8/
 mPdx1Ug01Z79LOOdLt5eyXEJ7MnyD6fg3ECJT3pt8XA1U9dGnk6RXIXHa
 +XS6TIjKRjAkwKdagk3GyIaOCG2Qd2zXtDH68WBCdKsCAIw9ux5LPSoqi
 NDk2B5G+VEaamzNW1diR2YZJaFc2Ki+VkJjx/MJC/I84vfNgJ09vseypU
 0/Nh6kJIOJ/Ka42P9KY92PIUBtiVys5/lnFN+zZZSc08fe7t0EWkNh7JU g==;
X-CSE-ConnectionGUID: U6fuKFvHQPaPTBEy+IlDjw==
X-CSE-MsgGUID: 5eo3+PPTQS2jDMutQtoVwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6917639"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6917639"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 22:57:04 -0800
X-CSE-ConnectionGUID: ES14bXX8QUOAD8ycYKFwqg==
X-CSE-MsgGUID: 1qAMus6rTiKzJl1RA4z6fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18702430"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 22:57:05 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 22:57:04 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 22:57:04 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.42) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 22:57:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FIauxZizkT7sP9MNBEbbcabUPENrrkV3ONxdeUzLOKU3NZyhPJLqU6TdGRa/sed1kaBV1StwPpLqIjhBr6fFSA/LhiN1O9097wGWCbo6S3N/VKC97dupxWTKyLVjSbEmm78/4MsCPriBk1sywnLii2KLbF8f+zMJi7Xx6REJszvUsRqWjV7faa2942JWFDi8QDM/ioXq++KZgTItfz8FU8VW5UEOl/jwK23EsyKcYQ9ds+titYgTqHV9/NXrXOJQVmHdN8MESYPhev8Sr2+HSGB3Ww+4Cn3TGidJK7zSHqsMFT8pjlQSeAaygZhlDWr/8uE/BjWLjYwHDfbdTI/PbA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RD5kQlUks4ws4JB0x6JhVsJpy6rHiGJFG3nj9j3jEkI=;
 b=Y8McWNXriLfsmwKX/EkgXEhWGEprA71KzoClVYobdsn5EZuGjhYunXvHiuavz89RDVRXquCbtyqceWI9aIRhu4dDaV+Y/6Y/i9MKuJ9OvalCbwEPMysvQ59dPQ6TvtEeyI23Sqnl8pj2fslLRMUOwhCpfUHlGIhy4xEkrNW6dn5oKsxW1GIR3DXU7c/VZ9rKBsjBXs4Td+S8YVcsWmK2GetfTNfCQDDoSeFdaFs2qggws+sNClNv9NAj1kwlChZP23miI3pM5nnFD/1D1LadKiOHgoSGjAfGH2RLCH76v8XojPNlUB+FkXFRXTP/AvJwNFd3sdy5NjANOrSrE/Syrw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 IA4PR11MB9249.namprd11.prod.outlook.com (2603:10b6:208:55f::13) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 06:57:02 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 06:57:01 +0000
Message-ID: <ed489538-15f9-41df-8d81-a194c9423681@intel.com>
Date: Mon, 21 Dec 2026 12:26:52 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/vram: Use drm_info for VRAM information
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
References: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261221061412.2622343-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0068.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::7) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|IA4PR11MB9249:EE_
X-MS-Office365-Filtering-Correlation-Id: 8af10092-3d6b-4175-c0ea-08df5f2f9c8c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022113327099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|6133799003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: Z1S0fd7MzFPtGwbxajUyyijJR3V0/j7BWHaeOohsls3afa7Hg2y2Hbg6CJE34P6oXM+P3icGDyahkb4CFPU8l/q2X9SHX1ItCl5lL256T6uktxem5NdDdthgkPXmGOrg0iLWptwcqy+hdyfYiN4dlZX/vbOCQQDXYUal50HL1zMVBWCpmmZTcJ9EUicSQkP/twTBGiGi24VDhM1+aEtdsJhE+Uz7GuII8HpZf9vIFMcfUFBuG1TfKxL//0oe+UR+WpdMKhyS97L545vSjx7/P89fsrhjucm66Rq8e8uFwXsiWl1eIcw5ueEIRfOp1kF9Y0XNxEe9A3CMfqeRiMyABmz7GyzgnVBQE4MmMQw3M98GgqWPVSyU484r9ZnJm6wuBIUjgyfTCIJNvlsZ7XPpTtIFcQ+TpCqaFehVvPH8UAq28SsU/r4bBi6996v/5QvIe7aNbuRrEKJU8n6SYnHo8iFkEGQmXqDs1gHFQEXDHriAgYV5G8KUeu8kh7dznSez0L0MNRRpjEkYB7YasNR13OWvGB0QjjX5HdINEGKlIZ6jIykuf1ojHZJBnuicrygkMAXxkcqHPj9TVrusVOSQQZ3kl8Oo1fDH8FSKkJyZwCP4Rj4969w5VVmmObZA70D2O5f2CRxPjeKgipY8BrZtZYo9Q+bU7s/D3rHlZOlEfdg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022113327099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(6133799003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MVNXMkxzTTV1MnNWRjFlaHp4Ri9CVzVTQ0I0SnZFSFU1WHdIZDZEU2duNmc0?=
 =?utf-8?B?QWdpa2ZhZmV4dVRINVVFSGZndzFndk5WRjZHQkg3b0hrb2J0c2hjQWRYZllP?=
 =?utf-8?B?ZEowK1o1MTJJYWU3M0JudEJDSEtXSU5XZ3hidVcyaW1EMWVaUzFabGNHTFZX?=
 =?utf-8?B?WnBxN0pLYVlQaStPUWovcXkxQUJ6bXcwM1FtT2ZEVDlNeU9oNmljdkVLSWxI?=
 =?utf-8?B?Snl5V2NWUDAyN1M2TnlkQ2E3RE92L0d1WE1kd3V6RjVtOUR3U3BrazIwbVpj?=
 =?utf-8?B?cDF1dWFqR3NHWWNnOG1KQ1VwRmk3QkYvQ3ZRbUxJbEhYYi95OVozZkRURE9O?=
 =?utf-8?B?Z09NNVR3cDFPR09hV1hYSFNTRmhKdFNQL2gxYUs0eGwvdCs0QWZaL1U2UXJl?=
 =?utf-8?B?SG03MFRGdklyQStFNmswanNvSmZMdVFyMkF3QkZFYXZuZmsrSW5IWVp1eUZU?=
 =?utf-8?B?UzZicHVyM2VtRkNRQis1OW1nQTNJdzlmS25UUDhyZDJsYnhGVC9Cb1Fodi9z?=
 =?utf-8?B?UFJQSGpyZVVWRzhPdzRkRG53eUtxVmpjZUM0anFmWFJ6TU82cDdFTmorQkhq?=
 =?utf-8?B?bm1pTy9SazV5bFJjQmNaeWdtOFVMcGsrWnhWTmFFL296WDYxcjBYTWdXd2dL?=
 =?utf-8?B?R2R3UzZKRk8vUnY1Q3pLRksyMW1VVTVRL29EVVpOYTY2RHNtejI1a0NwU3VW?=
 =?utf-8?B?Wk9yU2VpNmRlMmpKdmtaazloTmdiN3AxV0tuRm9oWG1YTTdkSHJvZXB0Q1ow?=
 =?utf-8?B?Um5uYVVXQVpVZjd0TUx2alVhS3dNVGh3VjVBOWlscVVyZERqWjQzSFhDU2du?=
 =?utf-8?B?aUl1VVhSTzJMWlZlWlVvYVF0OXRvUGV2TEF2ejRDY1ZaRWt4ZXZhTnJYRTZF?=
 =?utf-8?B?b1dLWlo3d1dKNzdEb0Mva1pMSlNGRzhFOVRNL2pvMnIyN2NlZkp3OVpBTnlN?=
 =?utf-8?B?Q0ljcExiaDArSENhSGNiZUZIRFlxYlR4YUFFeERNdm95QzFHOXI5MGVpRW5u?=
 =?utf-8?B?c3dkRERML3REUWZDWVlTVHJ0ZnZyT09aU0g0NUQwSUM5UmhpQkpQT2lHY2xY?=
 =?utf-8?B?L3VoYzhuNEI1Q0NqRGpQQTNVblZra3diVFF1cDFZWHVIYXduNXlsVDIvbzhV?=
 =?utf-8?B?Q2R1Q2QxL2Ztb0drbndjQ25oalBrTnlGdXUyRnJFNEorVDVib2tTbGdMU1oy?=
 =?utf-8?B?VUVITFNJRGF3MTlTN3FVTlI2MHFEOERzL0R0RGJ4bW5aUDlnT1RyREVMR2sv?=
 =?utf-8?B?QXU3QXpFUitxOXVXVE40K1RkbWJySy9FTC9yUmZvWkg1WHZadFVuQkFLUXVH?=
 =?utf-8?B?U0s2YXBBcjRFdWVGdUtDdC8vRmtTVlhUOGU4SGkxcHB5c3FXcTRhS1lhRG0y?=
 =?utf-8?B?eHczRzc3ZnB5aVMyZVd5ZFdNcnVCWmpndVlJMW9IeVlOeTJWVkxVa3dUNyto?=
 =?utf-8?B?aG1EWHc2bzVrNlNCMGt0M1dmZHFMMFdyaDNjenI5Tk1kSDFDMzYrNTQ2bURp?=
 =?utf-8?B?UUUvRjJsVjM1ZVE5MzhmZ3FDM0RuWnUxTjNSRkQ2ZjdLRjlwM2JKbythVmsz?=
 =?utf-8?B?OFpOaDdQL1NJQUsrK1B6ZThKbG5mYVIzRFI1MUMxdFYvNjA2VXE3YkdRNU8y?=
 =?utf-8?B?ZUk3TmlONHhMaXBkdTUyS2pNRm0yMUE0Q2lCNWRBMUM3bC9OQlQrVFdWeU5m?=
 =?utf-8?B?by9iRlBkL2Q3c2RqUjRpOE5kMm81T0lQUmFObFZrbG1lWDRxNFRzQnZaTlc1?=
 =?utf-8?B?dVR2ZHdMenh0NThSVy94UENUS2Z2Wnh0cU1HWmVqd1JiT3VOQzU1TElQZTcw?=
 =?utf-8?B?R0JWNGp5S3lhdWxHYU9XWHdyWWJzbFBQTnZtSThpN2N0WkMwa1ZJWW04b1dh?=
 =?utf-8?B?YXZoMlRqSVk5aC9kVnR1VUdpSGVmRTZZZ1VhRFdIendROU1vTXB1a1ZnUzQz?=
 =?utf-8?B?L2xmakIxd25Na0tiZkwwWTNhS05ETG56MmhxQktCRUNDTXZSSEJTL3hKZVVz?=
 =?utf-8?B?WlBCL2RvblRDVE1NQjQ3OGFhNVVWS1V6VWsyd3hQQVhRb0xFbGpFL1dyWWtG?=
 =?utf-8?B?bGxDZFdvT2R4dCswUXNNaDFQWC9WQjhFK2RZVGc3Y3RYRFk3U0J5cEdMMjhB?=
 =?utf-8?B?TnBUQUtTNytZYkxmNklTcHl6OUtJd2hBZkc5VnRNM2wrVnlsNm44OHhTVFhh?=
 =?utf-8?B?NHYrMWZhVXpRK01GMGVubWFXNjVacmZjOFByNGxxTCt4YWlYSFNFeldkQmd0?=
 =?utf-8?B?L2tlN2pXV1VEa01ibUhCeW9pMG1CS0VBTjhsOWMvek1yQVh1RDJJZ3NxTUoz?=
 =?utf-8?B?QThGZkxhTmlCbEUrRy9WZkVib1ZSNmo2citCUm9NWXpMckRueDZGUT09?=
X-Exchange-RoutingPolicyChecked: GMq/WBIUIA1p2SNDEd9ElRXr13PWhF14TNlRPUWZOXdRspe79JVZp/ogIOLvhg9gS+Sx9an/pS4eWj8GgO7bzVny4HSbnqVUVOALoX73D1Rsb/PPrUJhAFAJ39rzJgKEshpx3FZpKpJPc7TozZcUxn4yYUF8C2WhwjGVZm9Bp/wYdfKzVRYHFSNBUl0SCDfIKXiOPtuew9k7hNW5A2n+VXjrJ8j/Ai02mgBGv6TbRleBeHSEA0BBY+GQFmsy1VjhiHXXMSx1ER7Jliu5s2pdfYEnNMbWRCjs5eVE53jlBEhf0zAUoO7Q7gXgvD/jJecoYIj9i0o6bhcDw+WJmnCpQw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8af10092-3d6b-4175-c0ea-08df5f2f9c8c
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 06:57:00.8488 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dIKOa1vuNEmwTBvNV3YqjiSfBsXHshjvJ7QQD5nJQMPm0OqDiBAy9BPFqwwqxsumW8+aPfSAy1y4JWHnXDfk4A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9249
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
X-Spam-Status: No, score=-18.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 21-12-2026 11:44, Mallesh Koujalagi wrote:
> VRAM size and range messages describe the device configuration,
> not errors. Use drm_info() to avoid reporting them with a SIGID.
>
> Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Badal Nilawar <badal.nilawar@intel.com>
> Cc: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>

Please add the fixes tag. It is reverting the changes done in
95ef64e67a23 ("drm/xe/vram: Report VRAM errors using structured xe_log API")

> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_vram.c | 22 ++++++++++++----------
>   1 file changed, 12 insertions(+), 10 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_vram.c b/drivers/gpu/drm/xe/xe_vram.c
> index 946970236208..dfaec2d15a50 100644
> --- a/drivers/gpu/drm/xe/xe_vram.c
> +++ b/drivers/gpu/drm/xe/xe_vram.c
> @@ -229,15 +229,17 @@ struct xe_vram_region *xe_vram_region_alloc(struct xe_device *xe, u8 id, u32 pla
>   
>   static void print_vram_region_info(struct xe_device *xe, struct xe_vram_region *vram)
>   {
> +	struct drm_device *drm = &xe->drm;
> +
>   	if (vram->io_size < vram->usable_size)
> -		xe_log_info(xe, VRAM, "Small BAR device\n");
> -
> -	xe_log_info(xe, VRAM,
> -		    "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
> -		    vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
> -	xe_log_info(xe, VRAM, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
> -		    vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
> -		    &vram->io_start, vram->io_start + (u64)vram->io_size);
> +		drm_info(drm, "Small BAR device\n");
> +
> +	drm_info(drm,
> +		 "[%u]: Actual physical size %pa, usable size exclude stolen %pa, CPU accessible size %pa\n",
> +		 vram->id, &vram->actual_physical_size, &vram->usable_size, &vram->io_size);
> +	drm_info(drm, "[%u]: DPA range: [%pa-%llx], io range: [%pa-%llx]\n",
> +		 vram->id, &vram->dpa_base, vram->dpa_base + (u64)vram->actual_physical_size,
> +		 &vram->io_start, vram->io_start + (u64)vram->io_size);
>   }
>   
>   static int vram_region_init(struct xe_device *xe, struct xe_vram_region *vram,
> @@ -324,8 +326,8 @@ int xe_vram_probe(struct xe_device *xe)
>   	err = determine_lmem_bar_size(xe, &lmem_bar);
>   	if (err)
>   		return err;
> -	xe_log_info(xe, VRAM, "VISIBLE VRAM: start %pa, size %#llx\n",
> -		    &lmem_bar.io_start, (u64)lmem_bar.io_size);
> +	drm_info(&xe->drm, "VISIBLE VRAM: start %pa, size %#llx\n",
> +		 &lmem_bar.io_start, (u64)lmem_bar.io_size);

How about?

               if (total_size > lmem_bar.io_size) {
                         xe_log_info(xe, VRAM,
                                     "Total size %#llx is larger than 
resource %#llx\n",
                                     total_size, (u64)lmem_bar.io_size);
                 }

Riana

>   
>   	remain_io_size = lmem_bar.io_size;
>   
