Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64C2D606A331
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 05:49:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kojqulMD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2BB4910E033;
	Fri, 18 Dec 2026 05:49:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD7A010E033
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 05:49:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797572969; x=1829108969;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=tict4AaT8BlPf6fR6S4tenwvLLerZ8ELkkn4k6sGIpo=;
 b=kojqulMDRnNz3UxPrgjjC58DsUJ5PtyvMcJD+XoNymfilI/9EGkbXSi8
 0pnJCD+pmdCqBiwhKE/MoV9pLbFR2QNXgf6uFuPZxJu8BwMeiC2PZkMwr
 aON1ZCfOLwOB/cnmobw6on701mx3+zPn6DUM62b1yj8/DE8Fcn4LE5zAM
 QesFBOo2vOVYVrZ/FJSHZOqdvVSykBS/AMCIKGFHttjMTAole+lvS/mOO
 O4Ic5iRmkS3BrVcTNoOd3xdmtzJZfMKNsiwsg2wW1qC8yBZymcoOMUt7G
 LrdiFq/HHTS+GqYL+G8mHXefTFQqXbCiar3PQA0hvx6j+rSYi4v8LT5yv g==;
X-CSE-ConnectionGUID: X5uvKyoxRrCbkMh+dUVpYg==
X-CSE-MsgGUID: JndytVhQROm0YcgmJRs/BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6737591"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6737591"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:49:29 -0800
X-CSE-ConnectionGUID: t8aCgEcOTOG7sXkJVqfvzQ==
X-CSE-MsgGUID: HcxwVokAT22r6vcah9EUFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18422820"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 21:49:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 21:49:28 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 21:49:28 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.26) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 21:49:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oc2CYUgED8NQCZxLX3fZi6tteiJFg/AbfuRKRDMLyt4LkhpCNVRmzMPPmlRFRI/Ci849TY47hxvzEOgYlBHoj8rkI4/kUhSga704zRxIplk0npAV4CFKPqEfW1Un1G1Xv/jvKvP+YLhSZya+v7H2QZ3YhCT6q18NjglUQyGM/t85L2VdRdIFeqNnF8x3ABuQ+1yV5I7KeEBp5nLbTwfIPnaCBATLyngKgmx+Sa7R8WKsUhqDwiPJo6ESlAwUQridC9/EiJCp5HwfbkgRP94zUNhYQgbuKRPtvAFnrHscJ9AN2XqpVuDCgr8znMzP8yIET1DpZ7IMTgg4U7ZEs3i9qg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tict4AaT8BlPf6fR6S4tenwvLLerZ8ELkkn4k6sGIpo=;
 b=mIqZEHkLgyof3dfOxsk7SaKZl/99uXtamcHQsaA6gzURQzwwcqzLO1rGVlwXqNa3Z+Ucux8bQSsRqKBxNJeJlzG7qDp+ZlPxAPpn62ETHmHFhZ8fv1MOwgT2BfICmfz0dMAS6BnQ3kuiwJ3jhF/wyJqWYFsyp+GIJh7MHxb5C3hLhte0RDP7mSQbKCxaovog9guNgqAnHutbUZbR8TMXZ4/3sFTCv2PVVTP84kzp7CZn9akpPpJU5zTklpEyze4XAPt4mm7cca7wn+Y8HQasJ0G7OCd+tKEMJl9K8lh6O9Q25roK/76+HZW3ETkCGRIBQHP8MuyuulTt5+TwF9//Uw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DM3PPF2DEFDE2DF.namprd11.prod.outlook.com (2603:10b6:f:fc00::f17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Fri, 18 Dec
 2026 05:49:20 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 05:49:20 +0000
Message-ID: <6f84ddcd-ea07-4abc-a629-92a94a4cde22@intel.com>
Date: Fri, 18 Dec 2026 11:19:12 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1] drm/xe/ras: Drop duplicate retired pages registration
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>
References: <20261217103158.2591360-2-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261217103158.2591360-2-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0104.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::12) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DM3PPF2DEFDE2DF:EE_
X-MS-Office365-Filtering-Correlation-Id: a7409cb7-ef0d-4884-20e9-08df5ccaa8f6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|56012099006|11063799006|261009223027099003|13003099007|22082099003|18002099003|261022075727099003|261028144727099003|261022105027099003|261021123027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: 2O4BXR5VIBDMjlRdnS7ny0KqSF6Ka1Re2IacqySYSdWQx3IZXJTL+uiq/jihWUheqVgm0Dmawsm1lH6IKRBGo+X21w4RonGB6aY4PIg6Sh3+oN4jYMH1Ng/ciwx5LmyWME5MJig0/DSKsvbMfEHAtCUvgHH+VGsdx6ao+d+VZai4FehumrqGVMVhfPLLKZhq6PEfLcMarq0ub4JrkPpvY7zPP4D2LAZvlx1st9K0IQ7A8s3Ju1fatoJEwTw/oFMgLKlYcrtHICik4L0SEENa2IB9P9gbpvBhdpAnhWNwAFy7yn+XPLq9Ub/daQZQVphyrkANMCl84pvuL4rM569HktnXSzV+O8FVhWXfGymRkT5/FOr3Gv68h9J2WkwuQRmV5+TBuOI7UAySxKAvrFeOa7uo3QzZ5xIPBvZiD039/ZNcNM0dzwb9k/+30t4tn26RT4st6TvsOfFiextq8WAjh3eI3pcEp3Ja3urDQdIUVSFwabx4jH17/TDAsk9zU2A+iQzJYbBIt/PXXlzCSOhDe1JOhPKdaq6N8ZWkZsm6TwLQoo882oWSo4NeXO5Vw1HVyYUTpNt5vdsJAm1+x0cP/xW7HYNjd+0hCZ+qRu64cbjTsZZwETrODQv3Xt9E07mq
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(11063799006)(261009223027099003)(13003099007)(22082099003)(18002099003)(261022075727099003)(261028144727099003)(261022105027099003)(261021123027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YzJROWFHcC9HQ0llcCs2K1orYlFPdGVxRGR1dlBzVzAzRFovc2dTMHd3OFd1?=
 =?utf-8?B?VDU5Mml5c2JveTdYb0tqNkZuUzA2a3kySXFhd05uSldsWXlXK3JXMEgzQzdm?=
 =?utf-8?B?T05mbmMrM093UFdoNzc2YTQvODFaMzFSOUN4S2kvSU1Hd2JPcVhKRDljTzZx?=
 =?utf-8?B?eTBHMW15T1RSKzZXMUVqRjRvRWl6TFQrUWp6WVREQjlOWHBEdFIybkd2STZa?=
 =?utf-8?B?akJ0WGxFalZyb2FQKzRBZTgySzkyWm96b0JPSlBSZS9zQmw5dmFoU25ycmtj?=
 =?utf-8?B?VE1FdGQzakEyTjVyYTJFMzJpWm1aZ3VLS1R6MWJZamdNRE8zd1RGcCtNL09N?=
 =?utf-8?B?SHJTRERqRmx6MWhTVUh6M2dGb2JqSno1NGJjUXJJcTJ2c3ZoQ1NMVm9ZOEt4?=
 =?utf-8?B?MC9WODFPK3E3Wlpuci9VS1FKL3VrdjdPcFhXeFRuU0pLdFhUNVdvSFNIZGtj?=
 =?utf-8?B?UUFwUFVHTmJLSHRZYlh1Y09GWkdYK2dlNytSSzFtYzRDVk1iY3MxRWhOSVd5?=
 =?utf-8?B?ZGdFcmZ1RVVXaWtZd2l2aVRBdENxQkNIZXR3YWVodXpoc1V2RGpxeTR0MUZS?=
 =?utf-8?B?YUFsR3RaNWU1alpWWFFpN3Y5Zm8xR2JaQWlUdXZzamVQY1hTQnhaUFk1VUVo?=
 =?utf-8?B?cDRZVzB5eWZmNUFGTytmR1I1Q0pxUElDYS9hL2hSZ3QycjRyR2Ira3MzZFJr?=
 =?utf-8?B?OVdRa1dZZ2tDS3NsdXFLMEZkdSttcGM0aFhnVUs4c3VkU2pkcnJDQmMxREtG?=
 =?utf-8?B?VjlHL0JRa1dUdlR1cWdyWTZJNlY3UkZxSDluTTlHa0hDOGh4cG9EZDR0RVAy?=
 =?utf-8?B?V28rdktXUjY1M3dqelZCTmF1Q0tsUC9EWHVWOFBIRzkrVk12KytsajNPdUN5?=
 =?utf-8?B?WUt4YU9QNDIrRnY1SzVKRnhudGhZVHA3SDZiRzdoMldmMm1JKzBIOVZLUXFC?=
 =?utf-8?B?ZmtkM1A0ZFFrNXdRVy80eDI3V0FZWHhmY0tjdDB5ZVJxaCtVNkdpMXlLSDFv?=
 =?utf-8?B?OWFZcWJ5OG9FU0xlRWNPSkgvQnpXQ0FhQmVxejdiRTVMK252UUZmaU8weE1j?=
 =?utf-8?B?T2lCWlZkL2pTZU5JTEhseFBwbDNYSmxtaDhOQkhORWlEd1htdkdxbVR3S0dX?=
 =?utf-8?B?SUcvSCtmSzFnRDBjN0tHZmR5RGllR2QyOE5QQ3pzT0FtVXMySHRyM0ZSQUFI?=
 =?utf-8?B?ZzM1OEJzQnZxd1ZYalp1TmVORHRhSFZvN3BDaklIUS9MWGs5S3pRa1V3VHZx?=
 =?utf-8?B?TzdjRmozM3k3cmNzaU50VWlONEx2OFhNWFNPVEVpRmR3cml0bGs0TGRvR1Er?=
 =?utf-8?B?L1JNYjVpVTJySEkzWVpTU0FCY1V2UEN0b3ZlK0JiV2xPNGJ3eEFzeGdNZm5j?=
 =?utf-8?B?bHdiRjY0S2pXZ3R0aEpCb1BScFVYSDVWT0xpV1R4eWZyNzZnU0x6RC9hWlB4?=
 =?utf-8?B?YWlMdmV5WktET1UzTldjNE1lWUJ2N3p0Ulh3NDdyY2Q1RnhxT1owNUdjclpK?=
 =?utf-8?B?cnZzRDMweFdGa0x1STBEQUplYVRhdUNLY0tDdnltbzh5Sm5TK3doZ0dMaURP?=
 =?utf-8?B?dFVJL09rQWREWlBNM2QzZ2Z1WFgyYjlEcXZUSzgvN0dzVWhRTFJXSzVldG1N?=
 =?utf-8?B?QlhyVDRGSmVxYkV6aDQ1bUdDK1p0Q2VqMHhKN2FZKzBpN05CcGQ1T3BtRFor?=
 =?utf-8?B?NEFxRUF6VlRkU3NLSEJ5bFQ0bUp3cTA5bW8xd0FkaFI0M2sxWDZRbHU1bmQv?=
 =?utf-8?B?cFp4QnZaNFdQczZadVVaektLTU5NNFROalRpTS9qUVVQWlorVGtnT2FLaytF?=
 =?utf-8?B?RnNrcW9icU9YcE1VNk1ibE5keHVXNUoxOXBldjM3RXR2ck4yemFrdWY4MjV4?=
 =?utf-8?B?cFBNV1JFbS9WNndQZ1FsdXNHSnk1U1d2TEhiMzUzVHpuVEFBUnpsTVFwV3BP?=
 =?utf-8?B?SlBzeSs1bmJNc0RMdUFzOCtoZTNxV3BFc0lBOUlodklTYzZaMi81YkxPdkpV?=
 =?utf-8?B?cjZnTVJUdVlUaDZZeFpZU1pwakRBZkxJek9oRjdOYTRyQS8yRTZqam5iRHZQ?=
 =?utf-8?B?bHdvTGRRSElGQ2pOM2pmRnZSOGExL2lFUUpsNmZqVmxyaGZsOThEQUJwVStk?=
 =?utf-8?B?R3A0d3p6dXE5WTUzb2Mvb2U0bHZ1QzZLZmZHaTZrL2xXRUNlN1VzTmdVZmoz?=
 =?utf-8?B?RVJ1eE8rMGlaU3RzYzVvcTNjTHBna0pTQVd5KzNKeU5tNFo0T1UrQnpkTlpk?=
 =?utf-8?B?cWhGYkpMdmFPSEJPM0NxU0tJS0lOaiszbnl4ZExqeUlzVlJwdk44N2ZPL0xY?=
 =?utf-8?B?VHhXY0wycjJ0eGc3dWJ6R1gwT1NQeG5XQ3AvNDB0UjlYcWdjanJnUT09?=
X-Exchange-RoutingPolicyChecked: LoLltRqRwFt7tZNU3j7Qm6N6/RwqZ2hxkesC7WTv8/+TJW4ZCtaAlWEa2Sc1W3nMt/WzTabl5wPWS1p7Ydyu7xcHjPPVoFJBSg390MnrPKVRqtQ+R4XcJClbF9DFkjDBw+3FHO2N/u1PtuEJzLo/fGJep06PBWE2MG0NBBy4DaFl0yL5Y4QXVSF2Mo2r7sBajqcE52fYdU3QcLzfDgjwOkEr2RSUTpWPIj8oME/ja0OoyNoHcc6qP89i5bNExDkVCNpqgYGGEFYR7IPvKFkP9kESKemgoQ0n91MdHnlc1OoBooNRXp4ThjOdVbVRLvSK+sdnYbitAA16mreUyyZgeQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a7409cb7-ef0d-4884-20e9-08df5ccaa8f6
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 05:49:20.1614 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zLCbrX1r6x+s6amnNkSuwJgTJ4qzia2UxwLp9+XlUB4O+/gTmhFoD/WkNn/cchO9sWFp28dxSTh6zDPbrnwO8g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF2DEFDE2DF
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
X-Spam-Status: No, score=-18.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 17-12-2026 16:01, Mallesh Koujalagi wrote:
> xe_ras_init() calls xe_drm_ras_register_retired_pages() twice in a row.
> The second call is redundant, so remove it.
>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 2 --
>   1 file changed, 2 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index bfbe351bd8dc..b759fb11de6d 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -1604,8 +1604,6 @@ int xe_ras_init(struct xe_device *xe)
>   
>   	xe_drm_ras_register_retired_pages(xe);
>   
> -	xe_drm_ras_register_retired_pages(xe);

Hmm, I see it only once
drivers/gpu/drm/xe/xe_ras.c · drm-xe-next · drm / xe / xe kernel driver 
· GitLab
<https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c>drivers/gpu/drm/xe/xe_ras.c 
· drm-tip · drm / tip · GitLab
<https://gitlab.freedesktop.org/drm/tip/-/blob/drm-tip/drivers/gpu/drm/xe/xe_ras.c>
Riana


<https://gitlab.freedesktop.org/drm/xe/kernel/-/blob/drm-xe-next/drivers/gpu/drm/xe/xe_ras.c> 

> -
>   	/*
>   	 * During probe, process and log any errors detected by firmware while the driver was not
>   	 * loaded. Critical errors such as Punit and CSC are reported through Pcode init failure,
