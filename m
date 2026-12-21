Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A83DA606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 03:15:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F6OSQDiE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B4FC10E38E;
	Mon, 21 Dec 2026 03:15:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 552B510E38E
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 03:15:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797822905; x=1829358905;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Olv4uFjqZciIX00FkrybFBAfGkP60BfLIlLWF71Tkjg=;
 b=F6OSQDiEKIl+aAkWKF5nrilbvs5Vi2TO8/wK30Qy6d/I3JJ07oNKFvXh
 30Smh8EkUWo2V8+d0fguspCkl+7bW2wW1j+GjmzOh7fNQKixOHgJa0G4O
 A0ofzkLwjW5zSWpkdSa7b6oS04AmXEmxjoWPIZ+nqkfhFI4lx/s3Jsf7f
 +HVG6O05Hr4bqyLl5/IKTF9d3ZnKadA+FR9WykKIJ0t3YbtHyro91P2aZ
 Hg29vJjc93RY6RusjwLfzJldq85yXYR0zra9zZc+yxQcBFSRAtGMz8zHo
 Ra1de4HdBf9IqOutO2EXPmEGhFy3qhbBQViCdPziLariiTAktsGwAFz4X A==;
X-CSE-ConnectionGUID: ie8i+0pGRo2/BZi61HVHWA==
X-CSE-MsgGUID: aagxcYJ1Shy1rqiD85NCrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6840106"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6840106"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 19:15:04 -0800
X-CSE-ConnectionGUID: L7oa0UOkSrGqc7o+uuawNQ==
X-CSE-MsgGUID: t7311TFlT3qS8HHQKxdhNg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; d="scan'208";a="18630813"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 20 Dec 2026 19:15:04 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 19:15:04 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Sun, 20 Dec 2026 19:15:04 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.56)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Sun, 20 Dec 2026 19:15:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IR1sRlga1LSSmRfB96k5mA4oiymSS+iYNb1bFFdq8QJM9ByrSqGLBHhvFGaDgOAnNU3ILaUwBVWSWA7L1izsEwk5aEs7arDg+XUlhO2aOIALorUQJabPQ4/+o7hBpSO7xEOayV8p6bycrlTQTy/CS/ZzZI2uS2j8KU62XoBH4NVzEnjBZzav94+u5pia41ZatoJHReBh7HzTrHkzcmOEyqNjRsE9hyPpGPv+kNsOEjkL1QHdCX9NTYMokPhgPvxMlvpBB/TpIOK86OgVE61bWBaEau/w04lkBA4NvCVCKTbWnpq7jlaVOxwsGfGysDIZHXftJ0QQc3OLNjoljW2mXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Olv4uFjqZciIX00FkrybFBAfGkP60BfLIlLWF71Tkjg=;
 b=cFio+8DclfOT8HLCSYayBonP+atGFVFBAqnjWx1VJ2M9b7HNDwWsl4Wd0kd8Sdhg0xEm9YeQ3/a40jTG5jLjB7dsUrCAsEBs6QiaZNoOuCq7H99Gnxm1F5QPNGLYSf8Jl8mtxEDrn/2YWSpfdpmwXscuj/b0hZdXeURhPDvX8s1KeMewyltKmghZWd83GOn2dn6eSPiglVkVpCNz9ELBaAejEva0ikhhyOWABXb14ZA4VotaCknko+k/LJUnMnFlFQODXe7eSLKf6rfr4pojdvxiNwoGKJgMSxiC9o1wF67DIacCbBH91y9Wddbi+YkoQGZVKr7ZZE8/u+5+S65+nw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB7821.namprd11.prod.outlook.com (2603:10b6:208:3f0::22)
 by IA1PR11MB6220.namprd11.prod.outlook.com (2603:10b6:208:3e8::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 03:15:00 +0000
Received: from IA1PR11MB7821.namprd11.prod.outlook.com
 ([fe80::6518:db96:947d:6203]) by IA1PR11MB7821.namprd11.prod.outlook.com
 ([fe80::6518:db96:947d:6203%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 03:15:00 +0000
Message-ID: <acea4776-e447-483e-9e31-f84595d5ec7b@intel.com>
Date: Sun, 20 Dec 2026 19:14:57 -0800
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?Re=3A_=E2=9C=97_Xe=2ECI=2EFULL=3A_failure_for_drm/xe/guc?=
 =?UTF-8?Q?=3A_Test_GuC_v70=2E86=2E0_for_BMG=2C_NVL-P=2C_CRI_=28rev2=29?=
To: <intel-xe@lists.freedesktop.org>
References: <20261217033026.3889931-2-julia.filipchuk@intel.com>
 <179776513497.37690.4443776617623818029@4e37c511c3a2>
Content-Language: en-US
From: Julia Filipchuk <julia.filipchuk@intel.com>
Organization: Intel
In-Reply-To: <179776513497.37690.4443776617623818029@4e37c511c3a2>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR05CA0047.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::22) To IA1PR11MB7821.namprd11.prod.outlook.com
 (2603:10b6:208:3f0::22)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB7821:EE_|IA1PR11MB6220:EE_
X-MS-Office365-Filtering-Correlation-Id: 4171b7b3-788e-4c9a-7619-08df5f1098ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261022105027099003|261028144727099003|261026140227099003|261009223027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: eRZshSTSJtQSWjwKzzpE6OUy7Wucf0cch5plbruVo60EC4oMe3gej2LsKYkxmN8bynUGMAsWNuvC+5XeseFUGrIC2rMaiBMKZqM130AFVOA4+bFqNqVb+0gM8QryEKXQZDBbhseKF8NSaFaYq3+S56U0QqMbcmr0mVnRAYjSERKbDViwrHiZKbtOsCmRwXi0RLjDeOLksCEEOACXOhtKYyreIREsYKzAti54ADY/QNA0EkjGQ+4Nry9IixNqaEizP5Yrub/t3cxBaVpscI31kk/GgJ78lLqqlWsgHaDWEr2Qoh7aU1Ik9P6xmDmS6y/MVprABEEQz5nOIBS0eLu5UIYHh3BlxAGyispr0zMSOYAwAV+J65l6ZaM2eKHXlTFsXPp8IdN02OjRpMScSMrIdjrHt8kuX6xaa/6g2nje7Q5Sgogf8syvZkFdUk9r65SlOHf9iHv3dI+S84TguuBs1bvFu5y5rJ6vBHCIUtxE4OaOeZ4yXcI8scy7qQV7oCaDsIAb/NHzYe477oi/fYC6Wc+9BjckZY7gS8ypud0sAvwwMIxQUz2nDY1sfi36nOMdxVXebjqx/xx71Ma2adMhoaQv++s4jou9FvuM93wey23Hkwf/01lvikDhw52UJ0gq
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB7821.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261028144727099003)(261026140227099003)(261009223027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZDFWNjZrU29MUG5KMDlFTDVlUmtKakc0alE3bm9JVE5OeGVvNWJiSVAxMXNy?=
 =?utf-8?B?K21NUTJyZDlTbk5yL2xmM1NYOU0wN01lSzk3NGI0cEs4VzFWdVlEUzl4akZ3?=
 =?utf-8?B?S1lEdm50RStIa25WVXNUb2M4Nks1WHBzMmx4bFpYZHkwWmo5TkVKVlcvVnJW?=
 =?utf-8?B?ck4zOGRXSUdnckVYOFhMVmxveDBkbENOckYyTUN5SWttcERHcGRSUnBFc0ZL?=
 =?utf-8?B?cUsycmRsYzhJM3RsbW1SN29TYTZBaENPd2tCRXdSdjFRb1hZNHB1alVKTGxK?=
 =?utf-8?B?Y2xXN0FOWEU3WXI5ZlIvVjZpQXgyT3BER1cySVo3OWx1ZGpmNS9zeDIzd3Z1?=
 =?utf-8?B?QTBwNjU1Skk1ekRZaFZ4VlNnT2U5aTM2RUhIWDl3RGhSbkNjUG1vUDgzcEl1?=
 =?utf-8?B?UjJFTGdmMHVzTjFCZ3FYV1ZYRHgxTVhlbThjd1piUmJ1eUg0Zkk1TUFyYlQ0?=
 =?utf-8?B?c3NZbkpyUHhFVlpXbCtGT21uMDRnV1MxaU9QcnBnc0ZJbU16T25TNFBkQm1D?=
 =?utf-8?B?ZnVnejRMeXBCazNSOEMwampldDRPSXA3NHhBdXI1dFJRWUgxSGZjNHZSWUx3?=
 =?utf-8?B?bng3MG1iaGZNS0dZUDV4WGtkMnpKcGlWQjU3SXNweitwaTZub1JiL0dZdmY5?=
 =?utf-8?B?V2lmOXl1RStENkRzRXNvVlR6ZnJzbmJsbm5ocVh1ZjhLQjFxSDEveVFHNFRo?=
 =?utf-8?B?SVpVeVRxbEpKd2wxSndRS2FFWlcrYmI1OGIyU0hWZTd2ZFE1Q1lQdmFGaXI5?=
 =?utf-8?B?QUxGRkNieEU1ZGkzL2dRYkRFTU1ockJIRkFWaHNDVWI5WHl1QnpmZFFFWHpO?=
 =?utf-8?B?QndNTDNGQnVBUGxXdEhjRU1TcytQS0FnZFZvOWJmNDgzcWFNcFhXekM3c2tV?=
 =?utf-8?B?ZDJUK25oZGhOdjFJdmpnOGdWd0xqS1l3VTlOZDAwaEhobGxrbm9DaGRJamJu?=
 =?utf-8?B?b1pVbkw1NjQrWWNtdllwNEpYZUJ5bXlnZHdIT1hCRFJ1SjhJZjJNZ2tXZ3Y3?=
 =?utf-8?B?K3ErU1ZIL0VNWXpIcXdSQ0JMeS9ZTjVkaEp2UjhvZXZGMmZIMUxoZG90ckJO?=
 =?utf-8?B?eVdRdlVVQkt4NlRZWmhjL3JUNEhtYmRhYnNSOE1EcmJKOW5jaFd3UGVuZFdU?=
 =?utf-8?B?aVZwWitEa0hONmdIR1NhNlR0MHVxczBYSTV5cVFOenVLVWdmcVVjUEpjL0ZL?=
 =?utf-8?B?ZGtaWEdkUGhVMnpNUlFXS3BmSDJmOGNodnBFam8rNnc1QUh3Q25kNXJTdzZi?=
 =?utf-8?B?K0YwdjYzWVJjL0lXUGZscU9oQ09rWGtLYVpCOEs0c1hXKzVGVkhPVGFJdmxh?=
 =?utf-8?B?QS9MUnpqaTREdEVmclhvOVJUUVdzT2pBYVRldkYzekF0ZWwzakhmNUJEbHhm?=
 =?utf-8?B?WXRBVUNSQlJyRTZ1TVZYYnVFMWZ2RXF3bm96aUF3aGxIbWgzenFWaHBscHRP?=
 =?utf-8?B?cUMwdWhORHBEUXNhdWEyQkpycHRHNTZ0MFdTaXIyQUZMM3pVaTRaN0VXNHM4?=
 =?utf-8?B?QmYybUwydUxSbmJaaGhNU3dBNzlaQ3VoaGEvQ0dGdmY1RGdHSEJsMFpWeGlp?=
 =?utf-8?B?WnZiWkpLb25vUmFjT2VZV1RwMnFlQWdxMlEvclFQc2psRmNkdWNPVnEybUJF?=
 =?utf-8?B?YmFieGZkcTdkcVRmamQyWEo4bE1KTUZJTmYrWEcxZlJTUE1uVXhxa05IL3Bm?=
 =?utf-8?B?M2pOY1MwS2tXYnBjUmVMU1ZSa2paMlJ1bUROU1RtRk1CQ04vN3VMazlrTkhO?=
 =?utf-8?B?blNBTVRNWFY5SHM0ckoralV0Z0dwVGJ0dVZLbWIrL0dxRTYxbnVLT0VrTkt2?=
 =?utf-8?B?OGVGbzYyelovTS9EMFYzdDZ4SFlBSUFocGU4MmhuZlkrNVZLc2kxdGpLZTlX?=
 =?utf-8?B?Qm1QOCtKUVdFRSs0WURKbGMzT243OUJSakorNlVXS0lkWWRqQ0tDbGtCaUVL?=
 =?utf-8?B?OUhUbXVYVnBGN2JhUm1lRHBBK1lsWDZMRTVQM3N6YWxJUjN0bTA5ZGE5Q2J3?=
 =?utf-8?B?eWVrWllrQTlTU2x4NHdGSjdNcHdjNnBXYStuV29va0p6VC93VzRoWjIxK0w0?=
 =?utf-8?B?d0RzRmlsVm9CT2Jta2JVRm0zelpIWTNsazRkWW5BNnRmODU4TlpVbWRZNjJ1?=
 =?utf-8?B?N2NqSjR0bFVRQThUcWpFN1dRdVhuM3VoaTUvMzIzaXhWVWlaRXpNZnRoSHNM?=
 =?utf-8?B?NGZoWWlPcWZmUjJ2WW91KytZMWtFWm9uY0sxdzhRUXdFampVblljc05BMThj?=
 =?utf-8?B?VnNVaXdXUHlVcmE0M0JWUXRvRHhkcHhvUXo5YkVLZHdrd09LU2R6Ukw3c2R4?=
 =?utf-8?B?cHpYNHU3aEIwYlEwNU5wS3pqb3Q1QTU3VUFmYXFpVUo0Z3NWU1hEZz09?=
X-Exchange-RoutingPolicyChecked: mFnb5fdQaZo5XyNR1f2yA9EJ2V6Ne7esylbc+eloywpSPdLYlw2W3IRxGzqnVCY6ZxdLhZAucpQfBMzgK02KPiIfg80kZgwLt2+A+O+dOFPQkFitUR4C2va3MwaABvhPLcwd2ZXNJrg+N/UvJqMFRsq1M3+BMcc+QyzEDvNb9ABnbLuG46Lg+zpLZXPTC2J/46s/m96dX9DLqH+ezPXk4vwp5u4ZI68n4XUO8vplpAc47kxp5xD8oKqCtSx0952Repiv/5qXgojm2UQoaDr0kt1uyzGLVhoF74uZNlSjtTXLe2PQIyO5duKC+e5cfmyG3H3rDuMefLo984CEAr3/LA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4171b7b3-788e-4c9a-7619-08df5f1098ed
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB7821.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 03:15:00.1866 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /h23NLl8rap5oBTPbLbJweJfbnbHXIk30jvjDjG1wnpQmbU2ioFINgAzNaOQDgElZbR/GyzVAd8leynIGUmMaaxMNG/F26NkFKMMIuyFHwU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6220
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
X-Spam-Status: No, score=-8.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


Both failures unrelated to run and occurring in runs with previous firmware.

On 12/20/2026 3:12 AM, Patchwork wrote:
> #### Possible regressions ####
> 
>   * igt@xe_exec_system_allocator@threads-many-stride-new-prefetch:
>     - shard-bmg:          NOTRUN -> [DMESG-FAIL][1]
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181917v2/shard-bmg-1/igt@xe_exec_system_allocator@threads-many-stride-new-prefetch.html
> 
>   * igt@xe_pat@pat-index-auto@dw:
>     - shard-bmg:          NOTRUN -> [INCOMPLETE][2] +1 other test incomplete
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181917v2/shard-bmg-9/igt@xe_pat@pat-index-auto@dw.html
