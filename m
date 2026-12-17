Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E402606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 23:46:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BB+SbnuS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 26A9F10EFB7;
	Thu, 17 Dec 2026 23:46:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 078D110EFB7
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 23:46:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797551198; x=1829087198;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ujRMB9W6MXkbqfrIqaj5bvY3xI6ZLjs8ZRcW21NAUAU=;
 b=BB+SbnuSILd2dHTMYYjCeA+Vh/9jxadmWtKW0CJI/nP/smtreEL+wenG
 9ZWXKdifkgV81fTs3pfvGkSeSyQyue827LGecjJ8CKR5O0AEcQKhBOL9d
 6aVREgfoDLYvWBe/LJ2y4djSv2JEppSQCXn3kkAW/PIgPppLRRKbQtlz2
 AjkNDsfniS39uD9kQqURiPzIMxZQey8Ih8SIkglcCnvZDVF48De7TC/IY
 bEhiO9KpYbowF2qEhuNqpenfzm2u5ZdBoo80gh/2wtM/ob9BhVYa5Q7X3
 5GoUFMyrmphFKjaueYA0+h1/5pfF856zs2kPKP1f4yQpmKMGwDFHjqfpV Q==;
X-CSE-ConnectionGUID: 4li+lqVWQve8Efdy8UZ+Sw==
X-CSE-MsgGUID: NQKABBAyTf+iqqZMezpBUg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6701334"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6701334"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:46:31 -0800
X-CSE-ConnectionGUID: zuLh8VRQR4GHrs0GIj+K1w==
X-CSE-MsgGUID: Y6Jx1iHoQ4emQJA+NMyxCw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17585399"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:46:30 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:46:29 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 15:46:29 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.64) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:46:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TonBRkRq7KVPSVETwoWft3oIOkUrBD2e3HC7G4NaL7XRhlPqRMDWVsofN+KhWPS4I77ykEioBHlSI8JfjSGlDsHtUZ0ARKTdPVXeYLhqgm7VNfczWVKPGpINq/pgr5JjxIP0MRd1HYj2YG8qu2/wkNlNarYEEUxj0RTVi6pe7x+qaeGY6nGolrWr9OrcUyrNKrgsGUegqH49hZ+q6QZUKvFy1Qszo1McmdbNFVt5S0FE/ldc0xTs8MVVSabadSItUdvLTZsSssb68iM/PcUyl+wcaxMhDkkBvFuAN66hgDYK4fYQHMP+kHsingZFLE+MHE1Igkw+H0t7m+zFeQsLrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ujRMB9W6MXkbqfrIqaj5bvY3xI6ZLjs8ZRcW21NAUAU=;
 b=yI8MVU4H486nsS+a1FjAHlTXf7wqDXYQgW6DoiuXeg8yn96viJbl/S6s3U4TUBMsua00VUXRD6ye3SpnZDio/6fjpxRHhSmomQe8/ZwJqONsbaolBdH7EaUaTfc5Dr6AsJaOvAYblNOG2LZnttkkuaE9xl2GhbyRtiBZtB1bWtZB/avOvQNyfSQ2mN8ui4KY149fw5NDr+F18lpByzL82TJInnT8Q8OZTGkRhQ83mNIUEV40ecfy4cWnedCOJKjg72dXnPNcvEJpFhOBlzdfBPh9qKxCIhQQlDSHKifrSZw/7kJNMndU6wNtEQqgK1Dpj2eGXMGlV1vVJ/qmp4iv3Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by IA1PR11MB6515.namprd11.prod.outlook.com (2603:10b6:208:3a1::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Thu, 17 Dec
 2026 23:46:26 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 23:46:26 +0000
Message-ID: <d6071240-09e8-4c06-bce0-c8f08efe55ca@intel.com>
Date: Thu, 17 Dec 2026 15:46:24 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 08/15] drm/xe/guc: Request GuC log snapshots from VFs
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-25-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216133426.526063-25-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0138.namprd13.prod.outlook.com
 (2603:10b6:a03:2c6::23) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|IA1PR11MB6515:EE_
X-MS-Office365-Filtering-Correlation-Id: 065cc01b-791a-499c-2ea4-08df5c97f6ca
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|4143699003|11063799006|6133799003|3023799007|18002099003|22082099003|261026140227099003|261022075727099003|261021123027099003|261026121527099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: zRf6nKpfsL6esKETYfgxdnBzJuGtk0ZEWl4AD0YpXYhFlt+8IW42MTt16gc0qwaKJhSfYaWKOYk8CR4Go4lgvZCbWmUTAAYwFoc7YT7z+hViOazxyzPOGUBcv/GgpVose1BY51V8vA51LjzoWhK4nmDonfOQtkhqlxEPtXtQGpimEjdnzAsMKqBEFN4EEGhNSSF9bisqCeF9S27mX5bXtzWXeGi/AR25k0awzn5F35eSJjQlyM2RQl1CfOcN+yoAp1hwqrP/65QH677Ca0M3wpEL5kdaTURzJQQk+CRFcvq1jYUmTdW64/on3RcX2364VKvValvUT/RdAfpD2ZoXpnDWUUGE70YrqiT/CWcRVQ40dTPayVraSN1wDIGsbP8D23uhCT6ap6WEuBuNRmntMSb1MQjiphnJyb5yGzUjekLTqBFQGTlvYvqMsFs4AO361YN1e+WB2/9tzwbD6F2O0lZlRkWil+EElJoWAt60jvtcdt4544Hw0xoSSfkO83GLEUECtMNZCe4X/ymN408wHYbfXSfWi90PAI4zjcFZ9y5h8Ncf8aj1Mn5phRePBbJvj7ObfPPgHnSgOUiCft2jLxwZv5tp6b1hwoU/DlfOwzx5lVrmwFnbhQ68UKtnpxawNcDWbsiyfYC0dpAIZP/KVd3nbGzlPtc9ioTv0yW5g+w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(4143699003)(11063799006)(6133799003)(3023799007)(18002099003)(22082099003)(261026140227099003)(261022075727099003)(261021123027099003)(261026121527099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z25iY2htZGg3ZjhqUlh5T0dhM2VsMjVVSS93V1poR3JsbFlKQkZ0UWFQTWd2?=
 =?utf-8?B?VllhWGN1SUM2ckpaeDhyYW8vK2tnYWNBclYzZXRId0F1Rm9hdjFWcmxvT1Ny?=
 =?utf-8?B?WkZHYjdtd2ZkcTVhTEpqOG81emw3WHdTTWh6Qys0cUEydkhQVWRHaktlYUJ1?=
 =?utf-8?B?Wnh4RUswMk1zNlZXVlB0N2o1T2l0VC8rZlVXV3d3QmljM3VXYVJ6Z2J4M3N3?=
 =?utf-8?B?T0tjaml1QWUwcmRMY0xOK3BqQ0lieWJHR2Z1UFBsMXZvM3pjMk5UeXNHT0Q2?=
 =?utf-8?B?T3J3V0czKzlwNjRSS242U0M2YXplUVE5ZXlJSlNFc1hTVzAvOGVLcVRjNG9w?=
 =?utf-8?B?blJ5U3dHL0Z4WVgwbTRuRzZPMlV5VTlVcHZTcU5IdVN4eHUrUkdVMDhrQVFE?=
 =?utf-8?B?TXkvaUx3UXFocElLZU9TTGp4b0VsV2d2YXZUZEpJc3dSdkRYZS9oQ09DcVVB?=
 =?utf-8?B?M3dLakpXREpxVUMvWE1pM0VkKy94OGgyeDhQM0tUSnhqZVYxTTJGYytILy9B?=
 =?utf-8?B?bmszMzBFeDhtcmpKYkxYQVNSSU9FMVpGZjFFT0NTdnJReUFyTUtqT0FtWkhl?=
 =?utf-8?B?d0VpQzIrTk1seDZ3OHo3Z051VUQ0ZjM5bkp2WVVNRUQ1U1BKN1hvVzJDSTF6?=
 =?utf-8?B?eEJ6NFdxTjNmdEgrdGJPNFZQaEo5eDNSQ0hOS1pCMDgyZWQ3UGpPcEhjMFY1?=
 =?utf-8?B?Q0R0Ukx6SkhmeFN2VUtxVkMxd2o4UGpoWlJONVVMaG9JMXlJYjUyUWZicnYz?=
 =?utf-8?B?c3pXT1htNjZpK0Ric2VPRDB0b2VjS0o2NUJPd1VaYnc0Y0JjR3pCOEQ3c1Uv?=
 =?utf-8?B?cWx6TllvOXQ1cm9BQ085dHFRNzlMb3JTS0hyYm93ODBSdHFxREF5UkNNUE1k?=
 =?utf-8?B?NUk5Vm1KbVg4Mkd4S1RTY1YwRm9MOUYxdjI3NHFnb3lwTUNBTlFCL2ZtQ0Uy?=
 =?utf-8?B?cER5RlZvNUpoazg5d3lDT2Q2QnFxRzNPS3Z6cGk1Z1ByNjJkc2JDK2xuR2Q1?=
 =?utf-8?B?dHh0di9WRDBqV2dnU0JqbzgwUkdaRWMrRHNOY0JmQ1Z1bEpWSE9XZXM0QTJk?=
 =?utf-8?B?djVLbmtld3ZlSlNtV0xJT1FBMCtOOGp3YTZMdHR4ODdkTHRPUmszS2VDd2JF?=
 =?utf-8?B?ZEw2MjZVQnJJUUg2Z1dwZytXLy9MTTVaS0pEQnltL28zbzhvQnd4Wm1vMUtX?=
 =?utf-8?B?bUNiUk1qNjBjSnEwYml1T0pvMDl6eG4wUEJkTzlqb1hWWXAyUHdlNmx5d2dB?=
 =?utf-8?B?SWw3SkZSSEVvK0lid0gxMllRNVhGN1VudzBLZnJCYkxaNlB1MzdDODBpclJm?=
 =?utf-8?B?VDBiNkNhQU51NFRpYXBpOU1LNXhmU3BuUDFxelJoV3JmWkZ5b2E2cmdWYTla?=
 =?utf-8?B?ODlGSW5zYmEyNHRhNTJJdjVxam9JUUJvYkREUlV3a0lSYUoxcm9JcVFtakNW?=
 =?utf-8?B?NUFYQnZ4Q0lXU0JhQno1S1k5VHRCRHB0S1ZqYW1YdWhxK2I3Rmp5VzZta2pF?=
 =?utf-8?B?RUp4MVdlaDRibllSeWF3VmIyT290TWpSMUQxSTRtTFRUeEJzSkcwVHFObjYz?=
 =?utf-8?B?N0pzdUtRNk5OZjd0QU9HSERDNldUalY4UCtkbmsrb3MzbnRPaU5rYlFnSEtt?=
 =?utf-8?B?QWVZWWlPUUxTdG9UVTFxT0tuQmJXaHF6RE9PaU1STGVIeXVNRXh2a2lnUGMy?=
 =?utf-8?B?Z2ZldmZZaFkvRzFTWERNYXQ5VlFIdDEvQXlpMGpWT2JRbVlqMTJGdS9MUG4w?=
 =?utf-8?B?NDdRM0tRZy9nN0tndEIwOHRadlNnK1d5eTdyTEp6S3Uzcm10d0RFU0pyMjFO?=
 =?utf-8?B?UmlhTjhNSmlBN3VQVFNZS3JJaFVjZ0xmY2YrOXhnS0RDc2JUTHNWWFNyT1pZ?=
 =?utf-8?B?NWRmQVhtVW9pZ3RxWUpxY0ZOMVlxbWV2SGJ3SW9nVFQ1ejBCejV2eEwweHEw?=
 =?utf-8?B?TW9TL3NBVVE5TkVvRjdoUHB2T0hkVlRURmcxejR5T241YkZ1dEZONWZSbkRq?=
 =?utf-8?B?USsxNjZ0Zkh0WUNtUmh2bHpuQzhkdkRTSE9JZUZwcU1XdzlDWmhlVjV5T1RG?=
 =?utf-8?B?eWs0RC95TnVtYUw0V3ZuajZKYUdja2dVSEx3NFM1bEdQbnBuLzBrbVZnd3Zn?=
 =?utf-8?B?ZWJLYUdaek5nQ0VjZFBUbUcwcjBFNUFZRU81cHZkNG5ybHljakxvdnY2Z2ZV?=
 =?utf-8?B?ZHp2dTlUK3JGSW5jWk9Bd0tpS1JtbUtEWUF4MlRTdkUvUmRYMlEzWklzbjVH?=
 =?utf-8?B?ZkRYaFlIa1BmNWRvd1JRNWh3MzZtYlFUeTJyZHc1UnVDY2FIanJYV0tVVGpG?=
 =?utf-8?B?eFRVQ28xNmJBc0g0K0JPTkkzcWVzbDBFVGhkV244dzR2YTFXYStPKzIwVVNZ?=
 =?utf-8?Q?2/vmrSIhagGxb+EA=3D?=
X-Exchange-RoutingPolicyChecked: k3glMb33tF5B05rygPdmJlyu11pvjWcQKozm9ES+Sbs2mUdcvnsojfhKk0f9qTyR/lWz+EkK+QsrWDSq3BkLO3McWCIdP317S6xlXmV2zzX0+4CENz0HRLXfESK18ShTHZ+jSPHDyAJhGBOXeKgtLhYtkE4qjYpYzkpmQUTos4pN9oR1I1hln0R/6qaKlkoTJsdJRZbUOyyTTFEhKzXm0EqUDZ+PNDFOWprGWu4sK8wGSBD+WX/C0RKBGNVcT2U2o5zt9Av6BwFefzUWcye0XP0YbLpNRqrBvCqUhDCsD/dTJ8QB0fL3/6j0B7GGeT1m8CeFWUZ/rAyGBfzrkzhk6A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 065cc01b-791a-499c-2ea4-08df5c97f6ca
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:46:26.1345 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: VsNdjfKU+KlHj6jQRhRd7pcNEa2Ti6PZ0LeQ1VHv3+SmTKtbFigzHloX/voaIczRaoe2ML5AquU1QWGKXeOPNmo5VEdy9/IZW33k1T1KWqY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB6515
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 5:34 AM, Satyanarayana K V P wrote:
> Expose guc_log debugfs option for VF as well as GuC log can be captured
> from VF now. Guc log can be captured either by using CTB or by using MMIO
> when CTB is unavailable. Since we need to wait for GuC's response, there
> is a timeout of 2 seconds both in case of CTB and MMIO.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>
> ---
> V1 -> V2:
> - Use the same guc_log option for both PF and VF (Daniele)
> ---
>   drivers/gpu/drm/xe/xe_guc_ct.c        |   3 +
>   drivers/gpu/drm/xe/xe_guc_debugfs.c   |   5 +-
>   drivers/gpu/drm/xe/xe_guc_log.c       | 176 +++++++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_guc_log.h       |   5 +-
>   drivers/gpu/drm/xe/xe_guc_log_types.h |   6 +
>   5 files changed, 188 insertions(+), 7 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
> index 121955ac4abf..7b0f49cc4229 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ct.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ct.c
> @@ -1891,6 +1891,9 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
>   	case GUC_ACTION_GUC2PF_ADVERSE_EVENT:
>   		ret = xe_gt_sriov_pf_monitor_process_guc2pf(gt, hxg, hxg_len);
>   		break;
> +	case GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY:
> +		ret = xe_guc_log_vf_handler(&guc->log, payload, adj_len);
> +		break;
>   	case XE_GUC_ACTION_NOTIFY_CRASH_DUMP_POSTED:
>   		guc_handle_crash_dump_msg(ct);
>   		break;
> diff --git a/drivers/gpu/drm/xe/xe_guc_debugfs.c b/drivers/gpu/drm/xe/xe_guc_debugfs.c
> index 2f23119686d4..cf87ef6af748 100644
> --- a/drivers/gpu/drm/xe/xe_guc_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_guc_debugfs.c
> @@ -76,8 +76,7 @@ static int guc_debugfs_show(struct seq_file *m, void *data)
>   
>   static int guc_log(struct xe_guc *guc, struct drm_printer *p)
>   {
> -	xe_guc_log_print(&guc->log, p);
> -	return 0;
> +	return xe_guc_log_print(&guc->log, p);
>   }
>   
>   static int guc_log_lfd(struct xe_guc *guc, struct drm_printer *p)
> @@ -112,6 +111,7 @@ static int guc_pc(struct xe_guc *guc, struct drm_printer *p)
>   static const struct drm_info_list vf_safe_debugfs_list[] = {
>   	{ "guc_info", .show = guc_debugfs_show, .data = xe_guc_print_info },
>   	{ "guc_ctb", .show = guc_debugfs_show, .data = guc_ctb },
> +	{ "guc_log", .show = guc_debugfs_show, .data = guc_log },
>   };
>   
>   /* For GuC debugfs files that require the SLPC support */
> @@ -121,7 +121,6 @@ static const struct drm_info_list slpc_debugfs_list[] = {
>   
>   /* everything else should be added here */
>   static const struct drm_info_list pf_only_debugfs_list[] = {
> -	{ "guc_log", .show = guc_debugfs_show, .data = guc_log },
>   	{ "guc_log_lfd", .show = guc_debugfs_show, .data = guc_log_lfd },
>   	{ "guc_log_dmesg", .show = guc_debugfs_show, .data = guc_log_dmesg },
>   };
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 44898ad139a4..a3155978b251 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -13,6 +13,7 @@
>   #include <linux/utsname.h>
>   #include <drm/drm_managed.h>
>   
> +#include "abi/guc_actions_sriov_abi.h"
>   #include "abi/guc_lfd_abi.h"
>   #include "regs/xe_guc_regs.h"
>   #include "xe_bo.h"
> @@ -22,6 +23,7 @@
>   #include "xe_gt_sriov_printk.h"
>   #include "xe_gt_types.h"
>   #include "xe_guc.h"
> +#include "xe_guc_ct.h"
>   #include "xe_map.h"
>   #include "xe_mmio.h"
>   #include "xe_module.h"
> @@ -224,8 +226,15 @@ struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log,
>   
>   	snapshot->ktime = ktime_get_boottime_ns();
>   	snapshot->level = log->level;
> -	snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
> -	snapshot->ver_want = guc->fw.versions.wanted;
> +
> +	if (!IS_SRIOV_VF(xe)) {
> +		snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
> +		snapshot->ver_want = guc->fw.versions.wanted;
> +	} else {
> +		snapshot->ver_found = gt->sriov.vf.guc_version;
> +		snapshot->ver_want = gt->sriov.vf.wanted_guc_version;
> +	}
> +
>   	snapshot->path = guc->fw.path;
>   
>   	return snapshot;

For the VF guc log snapshot to have valid data we also need to send the 
request to GuC to copy the log.

> @@ -781,15 +790,67 @@ void xe_guc_log_print_dmesg(struct xe_guc_log *log)
>   	drm_printf(&lp, "Done.\n");
>   }
>   
> +static size_t guc_log_vf_size(struct xe_guc_log *log)
> +{
> +	return xe_guc_log_vf_supported(log) ? xe_bo_size(log->bo) : 0;
> +}
> +
> +static int guc_log_vf_capture(struct xe_guc_log *log, struct drm_printer *p)
> +{
> +	size_t size = guc_log_vf_size(log);
> +	struct seq_file *m = p->arg;
> +	char *buf;
> +
> +	if (!IS_SRIOV_VF(log_to_xe(log)))
> +		return 0;
> +
> +	size = guc_log_vf_size(log);
> +	if (!size) {
> +		drm_printf(p, "GuC log capture from VF is not supported!!!\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +#if IS_ENABLED(CONFIG_DRM_XE_COMPRESS_DUMP)
> +	size = max(size, zstd_compress_bound(size));
> +#endif
> +
> +	/*
> +	 * Check the remaining space before asking the GuC to copy the log.
> +	 * seq_file treats an exactly full buffer as overflow. Mark it as
> +	 * overflowed and return -EFBIG to skip capture on this pass rather
> +	 * than request a new snapshot each time seq_file grows the buffer.
> +	 */
> +	if (seq_get_buf(m, &buf) <= size) {
> +		seq_commit(m, -1);
> +		return -EFBIG;
> +	}

This seems like a generic check that we might want to have for the PF 
log dumping as well. Any reason to avoid that?
Unrelated to this series, but in i915 we had code to tell the debugfs 
subsystem the expected size in advance, so it wouldn't have to spend 
time retrying with bigger sizes. I wonder why that didn't make the jump 
to Xe.

> +
> +	return xe_guc_log_vf_request_snapshot(log);
> +}
>   /**
>    * xe_guc_log_print - dump a copy of the GuC log to some useful location
>    * @log: GuC log structure
>    * @p: the printer object to output to
>    */
> -void xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p)
> +int xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p)
>   {
>   	struct xe_guc_log_snapshot *snapshot;
>   	struct xe_gt *gt = log_to_gt(log);
> +	int err;
> +
> +	err = guc_log_vf_capture(log, p);
> +	if (err == -EOPNOTSUPP || err == -EFBIG) {
> +		/*
> +		 * Unsupported capture has already printed a message. On -EFBIG,
> +		 * return success so seq_file retries the overflowed buffer
> +		 * instead of passing the error to the reader.
> +		 */
> +		return 0;
> +	} else if (err) {
> +		/* Error during Guc Log capture. So, just return from here */
> +		drm_printf(p, "Capturing Guc log failed with error: %d\n", err);
> +		return 0;

should this return err?

> +	}
>   
>   	drm_printf(p, "**** GuC Log ****\n");
>   
> @@ -797,6 +858,8 @@ void xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p)
>   	drm_printf(p, "CS reference clock: %u\n", gt->info.reference_clock);
>   	xe_guc_log_snapshot_print(snapshot, p, gt);
>   	xe_guc_log_snapshot_free(snapshot);
> +
> +	return 0;
>   }
>   
>   /**
> @@ -863,10 +926,20 @@ int xe_guc_log_init(struct xe_guc_log *log)
>   	struct xe_tile *tile = gt_to_tile(gt);
>   	size_t size = guc_log_size(gt);
>   	struct xe_bo *bo;
> +	int err;
>   
>   	if (!size)
>   		return 0;
>   
> +	if (IS_SRIOV_VF(xe)) {
> +		err = drmm_mutex_init(&xe->drm, &log->vf_log_capture_lock);
> +		if (err) {
> +			gt->sriov.vf.debug_log.guc_log_enabled = false;
> +			return err;
> +		}
> +		init_completion(&log->vf_log_ready);
> +	}
> +
>   	bo = xe_managed_bo_create_pin_map(xe, tile, size,
>   					  XE_BO_FLAG_SYSTEM |
>   					  XE_BO_FLAG_GGTT |
> @@ -938,3 +1011,100 @@ int xe_guc_log_init_vf(struct xe_guc_log *log)
>   
>   	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
>   }
> +
> +/**
> + * xe_guc_log_vf_handler - Handle GuC notifications for VF log messages
> + * @log: The log object.
> + * @msg: The message received from the GuC.
> + * @len: The length of the message.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len)
> +{
> +	xe_gt_assert(log_to_gt(log), IS_SRIOV_VF(log_to_xe(log)));
> +
> +	if (READ_ONCE(log->vf_log_ready.done))
> +		complete(&log->vf_log_ready);
> +
> +	return 0;
> +}
> +
> +static int guc_log_vf_request_snapshot_mmio_locked(struct xe_guc_log *log)
> +{
> +	struct xe_guc *guc = log_to_guc(log);
> +	struct xe_gt *gt = log_to_gt(log);
> +	int ret;
> +	u32 request[GUC_HXG_REQUEST_MSG_MIN_LEN] = {
> +		FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +			FIELD_PREP(GUC_HXG_MSG_0_TYPE,  GUC_HXG_TYPE_REQUEST) |
> +			FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +				   GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO),
> +	};
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_info(gt, "Requesting Guc log using MMIO mode\n");
> +
> +	ret = xe_guc_mmio_send(guc, request, ARRAY_SIZE(request));
> +
> +	return ret > 0 ? -EPROTO : ret;
> +}
> +
> +#define GUC_LOG_VF_READY_TIMEOUT	(2 * HZ)
> +static int guc_log_vf_request_snapshot_ct_locked(struct xe_guc_log *log)
> +{
> +	struct xe_guc *guc = log_to_guc(log);
> +	struct xe_gt *gt = log_to_gt(log);
> +	int ret;
> +	u32 action[] = {
> +		GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS,
> +	};
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_info(gt, "Requesting Guc log using CTB mode\n");
> +
> +	reinit_completion(&log->vf_log_ready);
> +	ret = xe_guc_ct_send(&guc->ct, action, ARRAY_SIZE(action), 0, 0);

This message has an expected G2H response, so the G2H related fields 
should not be set to 0.

> +	if (ret < 0) {
> +		xe_gt_err(gt, "Failed to request GuC log snapshot from GuC: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = wait_for_completion_interruptible_timeout(&log->vf_log_ready,
> +							GUC_LOG_VF_READY_TIMEOUT);
> +	if (ret == -ERESTARTSYS) {
> +		xe_gt_err(gt, "Guc log capture is interrupted!\n");

This is not necessarily an error.

Daniele

> +		return -ERESTART;
> +	} else if (ret) {
> +		xe_gt_err(gt, "Timedout waiting for Guc log capture!\n");
> +		return -ETIMEDOUT;
> +	}
> +	return 0;
> +}
> +
> +/**
> + * xe_guc_log_vf_request_snapshot - Request GuC log from the VF.
> + * @log: The log object.
> + *
> + * If CTB mode is enabled, it will use the CTB method; otherwise,
> + * it will use MMIO.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log)
> +{
> +	struct xe_guc *guc = log_to_guc(log);
> +
> +	xe_gt_assert(guc_to_gt(guc), IS_SRIOV_VF(guc_to_xe(guc)));
> +
> +	if (!xe_guc_log_vf_supported(log))
> +		return 0;
> +
> +	guard(mutex)(&log->vf_log_capture_lock);
> +
> +	if (xe_guc_ct_enabled(&guc->ct))
> +		return guc_log_vf_request_snapshot_ct_locked(log);
> +	else
> +		return guc_log_vf_request_snapshot_mmio_locked(log);
> +}
> +
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
> index 48114580c18f..05665b7574ab 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log.h
> @@ -56,7 +56,7 @@ struct xe_gt;
>   #define GUC_LOG_LEVEL_MAX GUC_VERBOSITY_TO_LOG_LEVEL(GUC_LOG_VERBOSITY_MAX)
>   
>   int xe_guc_log_init(struct xe_guc_log *log);
> -void xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p);
> +int xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p);
>   void xe_guc_log_print_lfd(struct xe_guc_log *log, struct drm_printer *p);
>   void xe_guc_log_print_dmesg(struct xe_guc_log *log);
>   struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log, bool atomic);
> @@ -83,4 +83,7 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
>   
>   bool xe_guc_log_vf_supported(struct xe_guc_log *log);
>   int xe_guc_log_init_vf(struct xe_guc_log *log);
> +int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len);
> +int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log);
> +
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_log_types.h b/drivers/gpu/drm/xe/xe_guc_log_types.h
> index a38e9619c95d..cce96b35a7e0 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log_types.h
> @@ -6,6 +6,8 @@
>   #ifndef _XE_GUC_LOG_TYPES_H_
>   #define _XE_GUC_LOG_TYPES_H_
>   
> +#include <linux/completion.h>
> +#include <linux/mutex.h>
>   #include <linux/types.h>
>   #include "abi/guc_log_abi.h"
>   
> @@ -72,6 +74,10 @@ struct xe_guc_log {
>   		u32 overflow;
>   		u32 flush;
>   	} stats[GUC_LOG_BUFFER_TYPE_MAX];
> +	/** @vf_log_capture_lock: serializes VF log requests. */
> +	struct mutex vf_log_capture_lock;
> +	/** @vf_log_ready: signalled when GuC notifies the VF that log is ready */
> +	struct completion vf_log_ready;
>   };
>   
>   #endif

