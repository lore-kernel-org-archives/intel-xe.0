Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A02C606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 22:33:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SjgPa1NT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DF30D10FAAB;
	Tue,  1 Dec 2026 22:32:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3DF8D10E179
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 22:32:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796164372; x=1827700372;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=wITYHIReXuVjog2awFT4O3GgFvCSkGutVr09CxBBfPo=;
 b=SjgPa1NTTD6nhWZHyToGrfBFfh8MVpxR+ZYUV9iKiGXy6RnBJZYic8q+
 qcnMCUzGJeOwBt8UtIkxJZni8OFg0Z2c/+RRWHBilgtd1xPg0koj8zgu/
 WHwtAJS9SsSCaqkydpNwOIkEUYN3VNQ720876CUJ0vN+6b7NU31o+63zU
 wC/k5Nrkcp7aNHYK1Hufo0z5oWhUEl3OHRDTpjaLh2BLlCSLjAD1v67El
 fJDQmJ+FvrA3QIRgGHe1dl+alk5Nrice/LCRAXuhXRsNMvmkLIBoKMvkx
 OvapEXXhmu9rxJIC+K014AkKnlyMl2pWviBLVudIYZ2DKigT/TN90v15z A==;
X-CSE-ConnectionGUID: +aBGs9fuTNqGH5NNkLTC5A==
X-CSE-MsgGUID: qz8AvtOLSBCQGk8mhGs1zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4970801"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4970801"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 14:32:52 -0800
X-CSE-ConnectionGUID: nEd09SWfSxeXeo98uVh3dw==
X-CSE-MsgGUID: RS4M45sTQmC+xmtQJzzfQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13602680"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 14:32:52 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 14:32:51 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 14:32:51 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.1) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 14:32:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lVwE1EdR9oj/MmFePo8t6Lz//y7Z9N5ti6hkJhE9+wYAJVbtf0X2CvZiBS8A1kBf1yq+doQE2Frlu9dbTjvLEcPpRt6MrAdpAAL2KAGFO0ZsilqeNcVu3wNNWa/VIBoOLVbldtnIgjwfsgDbWCwnfkVre3jf66KhIpXhrhhpbc6vVTKt0edndFcBGymPcDRwiNSlIuTnT8Z/VlJXzRlIVpU0PkGzcpRW+PgI5I8hGNZjhSqPROu/dpSpHW7t6x/y2uAOAKuknA7FPO5oEQ81kXRGNNcN3zoIxQJZ/FnJru5yUqhdN45gUKj9t445EMaGnTQSfdzv/gbUJsOwqpluVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wITYHIReXuVjog2awFT4O3GgFvCSkGutVr09CxBBfPo=;
 b=YPvoqFpKjJjzTye6pRVxLeHQ0/VM3ZcVX90YtMwyVLz/z+J5My6UP71CQEgGdEelhMCR54OmkWrhvETluq3r6jJ65whBl2rL5YYPTm6ii46nq2kBrvvDvWtCLi0J/ubKRK6AWw8SVBHRfgYC6s6W/p38dDfyceWR2IK5KsyhiuoP3t7jIJFbPrD00mmt7jDw+Sx434DZvFcNUaFtqBg28xH2UQl3s4+qBG6aUZMbJhG3mvGO1T/2ePfdC930fED2W6ixMDd9vGFK1BMLzwj/Ef0nF3/3PsIlTFbscFisLzFEwXWxYHjm+qKOmzOFfdZaAtGBU2QQGp8SUDYUZ83x1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB196721.namprd11.prod.outlook.com
 (2603:10b6:610:364::12) by PH7PR11MB6723.namprd11.prod.outlook.com
 (2603:10b6:510:1af::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Tue, 1 Dec
 2026 22:32:46 +0000
Received: from CH3PR11MB196721.namprd11.prod.outlook.com
 ([fe80::f7bf:2d6d:f439:fd9]) by CH3PR11MB196721.namprd11.prod.outlook.com
 ([fe80::f7bf:2d6d:f439:fd9%6]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 22:32:46 +0000
Message-ID: <3a6408f3-23c7-488c-a005-29c6c2cad937@intel.com>
Date: Tue, 1 Dec 2026 14:32:43 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] drm/xe/pm: update pme flag on GT C6 state poll failure on
 runtime suspend
To: Vinod Govindapillai <vinod.govindapillai@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <jouni.hoganded@intel.com>
References: <20261130180232.205404-1-vinod.govindapillai@intel.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <20261130180232.205404-1-vinod.govindapillai@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: BY3PR05CA0030.namprd05.prod.outlook.com
 (2603:10b6:a03:254::35) To CH3PR11MB196721.namprd11.prod.outlook.com
 (2603:10b6:610:364::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB196721:EE_|PH7PR11MB6723:EE_
X-MS-Office365-Filtering-Correlation-Id: f631960b-b38e-43c8-eda5-08df4ffb058b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|261009221227099003|261009223027099003|18002099003|22082099003|56012099006|261022075727099003|261028144727099003|261021121427099003|10067099003|261026140227099003|261102123227099003|261022105027099003|261021123027099003;
X-Microsoft-Antispam-Message-Info: oSH3TLVK1bXg+YPHhi3GanUa3t+PmGHNHEWafcT88sKV4CRBq5l1h+OgTwMJ+zCRWXitwFhwfcuDZa9sz2SXFoV9GhTXJUxPCH/+vGdg736tSH545sAi47pGbyKFdmpRuOsD9/JFmQ6SuYkMI9wY+MvS7fwBT7RbQ0+1FqTCJj/JDFRijLDc21iEC6Z70KRLKDbmoQtNkLyjVkfxykg1ZJWRnnW6edGFtQ9nWf6EysXlG7K6GenDr0Y/j4o10KuPZ60RFjWHTdLmJ6sdt+YdSXLh5J9T2I+jYA5e2Vd0JIQ4Y0MVmwObSI0IBs+KzgT6xHdM29CCha8Krg9Uo89ELrK4khtcZNNKzy1pFXNhhoX9O2ZvBVIrDIZZMdwiS86YYNEfpK3mZ7us5PfHAIzalYx8/sm+JwFzDx+XwETSBzLx0dB6zM+92KQvblx/ghRPxlVB32DdT85n6E3o3cPFsVWXlZo9LHcmRThOoZ9N4Xwl3tioGKlag0QFHD3VnohbCREjlhQvTe+DvsdylqIg+ONzLPrVLJOJ2BhTrXxXJFLp2uqmpoyuss2hcQ0CgXhUn33gaH7aGH7jbOFaum5XIH+zXDOHpIMWW8j4HkyEyY6/b2BggdcLkKcegq1QSmBREqugUp+mbih+Afn/KEdXnl0iEYSJ2W/mzly8M6Ukxc0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB196721.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(261009221227099003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022075727099003)(261028144727099003)(261021121427099003)(10067099003)(261026140227099003)(261102123227099003)(261022105027099003)(261021123027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MkF5VVVLTENod0Z2N1NjWUJxNFpPcEl1anBoL0VPWnF4c2ZYN1Npa3AxcG1r?=
 =?utf-8?B?RnhGeWxNNnJKalNjWTdCbWNmM2JFRnQxbVRkRFhkSTFEL253QWN2VzJrV08v?=
 =?utf-8?B?WXJJem96c3E4QmZLUzFLSHZCTWs4VFNRbnZPMUJta2NuMk5NUmVRamxDajNh?=
 =?utf-8?B?OElONDhIQnRPNSthWVZBdnpaNEZ3MS9OaFdBbmo3cFBaak9SR21yL1hCZ0dT?=
 =?utf-8?B?NHJtNDJCUStxekQ5RGRnTGovQ3JJaStrQUpuanNleEx6TU1iRVZnQ2VwdTQy?=
 =?utf-8?B?dkRmS09mbVF6WU53Nk4wZFFGWkFlYk9lK3VCTVhIRWsvYytNWGYwRW5sRXp5?=
 =?utf-8?B?MmFOUVhTdnJzWDY4OXB3Q1ZHTlpTSno3MXI4VmlhMm96ZW5ZYVVLSTlySkM1?=
 =?utf-8?B?K2thYncvRzl0anZ3c3hOMmswN3lyZEswQzJXdVM2cXNUeGNpMGhZYjJIeVpB?=
 =?utf-8?B?aDlhTXMrYmhicFNGenl5aXpEcHZiN0lwWmROMmc3YWN2VGFueit6b2hEdWJF?=
 =?utf-8?B?MUo5TUJaTjFobVk0QXpXMmNOdDBjL3RhZmlwM1ZITDg3SWJmUUFEdFZJWWdK?=
 =?utf-8?B?aVdPbDQ5cVdWUGRRR0dwMHZjeXlHdGR5YzlMS09ITHp5OXRHZ3RYTklEZDJ4?=
 =?utf-8?B?WmFvdUhXSGYwTkMxSitBQ2xieHZEWEx5WE9wZkxWQWpqYk9ieXVZdElmOHZk?=
 =?utf-8?B?bk45dVhXeHgwM0FadndtSlBnVTV6WGZBckpyOGR5bXh2bitDcG93bUJmL1hz?=
 =?utf-8?B?MW9uRWlUdGlIODBZZUlLMyt3VVlYendBM0c2THZNdk00anlpUDY3TjIxRE40?=
 =?utf-8?B?ZS92dlNTWWFvZFFVdUVseERJdHI0QklBT0xVYnBqNFZFME5ZWDRRR2FwRXl0?=
 =?utf-8?B?MndnUDFMMm81WjFPYy9YMHhWMmxrL044MDRUQkp6bmZMb2tvaHNFb3BBQjFF?=
 =?utf-8?B?Z3ExNlhIeHo4aTIyUUdKcnhwblVaUkxyTmljQlpWMzBkTWtjMHI2a0srSk9J?=
 =?utf-8?B?Z1JrdVM3VlNaS0dOYkJrVGFVM0d4UFF6aDNWbExaVVNtaDBrckk0QmQrWHVK?=
 =?utf-8?B?Z3F4TS9ONjMzUjlsdEl2TjBWRDd1SWRrWEV6WktZQ1Q4WUNCME5LeGMrK0FI?=
 =?utf-8?B?NGVOVjJjMndNRWRHaTBBQ3dTQmJudE5qRWpkRndGOGVpSzVneTBlREpkR0hY?=
 =?utf-8?B?cnRBMHpHYTR1bWpyWlp2K2xlZUo0TUovdEZ1Sno3b2JiTHpseEpYakZVaXgr?=
 =?utf-8?B?M042SHpQL1R5RWhidmJBR3NJemp5ek8ya3ljODRHL2w1OTlyQ2ZjNHU0RDkz?=
 =?utf-8?B?RTFLNFBRWE0zK3hJR1dhUUd2UTB4dlJqbkpVUE1EZTRiWDRSVWovQlVpQ2xh?=
 =?utf-8?B?NzUvSVY0UDhNZS9QdTdQVHRnaEhzcTJyYnU2UThyQ085M0wvaGVIZGVzQWtn?=
 =?utf-8?B?QmNXS1ZsN0pWYjQrUnlsWDZYTDV4amFvYm8yemFvWDdaY1NKTDJHNlYzVlBI?=
 =?utf-8?B?V2F3UkxjeTdMbStFOUF2YlBKSkVUYW8vbEx5RTFRMnZvWTBVcGlibXJBRm95?=
 =?utf-8?B?Z3pudno5UjF4QVFGTkJlRFNKVklpWkNKYmQyQ0FQVHROK3g1M0xONHoycHRB?=
 =?utf-8?B?Ymk1cUxjbHBLQ0w0TmJITmpNZHZ1TGhuRE8zaHVuTHgyM1d1Smozb3NPMFFh?=
 =?utf-8?B?Q21nNU1iQzZNcnpON09vM1VBRTQ2VkNpSUhQQXlkR1pGS29RODdKQnFaa0FN?=
 =?utf-8?B?UjV6bjBUOTYvU2t3YzVDZVJwL09uWWlFL0JDM2xGTEpTd3V0T1FUVlJ2QnJO?=
 =?utf-8?B?TzdkWXBTenhIanF3OWNmVmtya1hXRGZkdHBWWS92bGlFUlpOc2JsWlJjb3Nw?=
 =?utf-8?B?RzV0aGhaRG1nZGJZam03WDlhUW9yb2JWL1loWjY0MGdjQ2RhTFhxNWphOVF4?=
 =?utf-8?B?M0U4Vzd5WkFoaXFhQjBDUWlUSlJDSmlkczR2U1VwRFlVRTJjKzJ3MmFxckVO?=
 =?utf-8?B?b0RkVDZIZW85YkdCMnJkUE1wcVJsbFFoeUFvc2xnbU5DMHNiaFA2U01Ja2tP?=
 =?utf-8?B?SmlpYjFjcldBczkzaFpna0VXMmdzUVJOa0hZNm4zeUh3bHNLTS94S25yMVhw?=
 =?utf-8?B?QVFSZHV0VjFpWEFKOVFyM2dzVG9ndmRmdmxWM0pSU21HdGhMVExjVEtEUHBj?=
 =?utf-8?B?RXp3cXNKTXJXSzNzekV3Wk9CcXVqNlZGL25hZU5lVHp3QUlLZEZ1NUNaUzR0?=
 =?utf-8?B?QjhiMjhndE5FNlNSZ2xmT25taXZpNUZuM2FBM1BZUm9IbjBKTlArQXVYN0lk?=
 =?utf-8?B?YjV3N210NWpVV3pBWkoyc3IxQlBmWlRERGRIUkJtZzZaSHdCNHRtbDZGWlhB?=
 =?utf-8?Q?ed/8RdPj3OZ6/7io=3D?=
X-Exchange-RoutingPolicyChecked: OhswnZeu2dHyts2/MpJhut/XGiVD36tPkEjpLVMHRIHCeUxnV2iRfqNRvlQdQ1Gsp1gsyxW/bV9R7iANQVCQjH3Juqm5R7JPC9ln1LYTWVHFVTiJU0BYXCJ0pfO32eItSCiJT6a98L8w8+R+8ArKKySg1vNZQ1bEiY/Fb8bXdMvye3LPm2enKQcRk47xGasH8zJoFIDoWR9KfmWCa2hn6SG1zJRfsnDid+AaTnzb55bbLdmPvgjBube9pBGgTYGno9/AvHudAAefqVkvYoQIi21+N11nZL25iTI9QnY9jfXnJ/w2th0fOHsUYT6cSfAT85odk/LgozyFF8Litn6/kA==
X-MS-Exchange-CrossTenant-Network-Message-Id: f631960b-b38e-43c8-eda5-08df4ffb058b
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB196721.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 22:32:45.9805 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: daRa1V3JYqZiw9tHVTZODs1j2BmNmnYEgaG7ygy7xhn0AS2zgr7TDhbkSbAox/SybzDIqsCQGe5ezgw0f7Zl6hjUqi9x1ouPYD7++u2hbFc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6723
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


On 11/30/2026 10:02 AM, Vinod Govindapillai wrote:
> During the runtime suspend, if the GT C6 state is not reached before D3
> transition, the device is resumed without suspending. But the PME flag
> is not updated in such a failure case. Fix it.
>
> Fixes: 320662381ca2 ("drm/xe: Poll GT for C6 before D3")
> Signed-off-by: Vinod Govindapillai <vinod.govindapillai@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_pci.c | 25 +++++++++++++++++--------
>   1 file changed, 17 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index ac04a45ab13e..a741eed070f3 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -1427,6 +1427,21 @@ static int xe_pci_resume(struct device *dev)
>   	return 0;
>   }
>   
> +static void xe_pci_runtime_disable_pme(struct device *dev, bool pme_enabled)
The name of this function and the arg should be distinct to avoid 
confusion. Maybe the arg name should be bool pme_supported?
> +{
> +	struct pci_dev *pdev = to_pci_dev(dev);
> +	struct xe_device *xe = pdev_to_xe_device(pdev);
> +	unsigned int flags;
> +
> +	if (pme_enabled) {
> +		flags = memalloc_noreclaim_save();
> +		pci_enable_wake(pdev, PCI_D3hot, false);
> +		memalloc_noreclaim_restore(flags);
> +	}
> +
> +	xe_pm_update_pme_enabled(xe, false);
> +}
> +
>   static int xe_pci_runtime_suspend(struct device *dev)
>   {
>   	struct pci_dev *pdev = to_pci_dev(dev);
> @@ -1454,20 +1469,14 @@ static int xe_pci_runtime_suspend(struct device *dev)
>   
>   	err = xe_pm_runtime_suspend(xe);
>   	if (err) {
> -		if (pme_enabled) {
> -			flags = memalloc_noreclaim_save();
> -			pci_enable_wake(pdev, PCI_D3hot, false);
> -			memalloc_noreclaim_restore(flags);
> -
> -			xe_pm_update_pme_enabled(xe, false);
> -		}
> -
> +		xe_pci_runtime_disable_pme(dev, pme_enabled);

same here, pme_supported will be better here to avoid confusion. Other 
than that, LGTM.

Reviewed-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>


>   		return err;
>   	}
>   
>   	err = xe_pm_wait_all_c6(xe);
>   	if (err) {
>   		drm_dbg(&xe->drm, "Resuming - GT C6 check failed!");
> +		xe_pci_runtime_disable_pme(dev, pme_enabled);
>   		ret = xe_pm_runtime_resume(xe);
>   		if (ret) {
>   			drm_err(&xe->drm, "Resume failed after suspend was canceled");
