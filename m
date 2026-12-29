Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A956606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 14:37:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EXyxB7KY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3233010F268;
	Tue, 29 Dec 2026 14:37:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B53BB10F30C
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 14:37:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798555022; x=1830091022;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=RUbmpSLo5+Cbhq6FmH9dbmGDsZ4g0Lq1fVrL+kBJoQ8=;
 b=EXyxB7KYByKDFcqC/ras4Y5nk09KmsoBqScBxi+GbUidwHuA3qbbeqBb
 8w2zE387DFoyRknqVgsnIbBrLk/QeUeKJQkSapCFXs9Bl5b8QroxjsK/s
 5YYfvei8Ni4x7RXHE9i8e5tdzlPyuz8HaKWLCUj7C7+uQHsu5t7QTnWEa
 FXH/p4ggPYIvJI8bFm8ltfz9D1yy0zwSGuaExpD0xzf/rmqpNzxrlQ9+i
 E8jupAQD3ULruNAqo+RlQlq/3BfU1orjG9pNdV2MRKj+daKszrKR+sJcp
 unb5IRCgLeo45zv87+WIqjCpKOOgaI7dTGuOZ9kRxMuSgKCZIzndnc9/b g==;
X-CSE-ConnectionGUID: XR7W8wlhSXeg3ebCsxONIA==
X-CSE-MsgGUID: ynKZc8SgTp6xywUBvikeRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7524889"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="7524889"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:37:02 -0800
X-CSE-ConnectionGUID: 7mlMhfmsScu22UfiCmCmTg==
X-CSE-MsgGUID: aZY3MH8uQ/yzM6uUR5uqHA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="20998199"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:37:02 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:37:01 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 06:37:01 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.24) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:37:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wIx+i9Bc0SF6z8NDjAKffiSdKKxI1tRj/nlBeRLOeiKj9ERtDRcCS9YqxALcw0AV1EklpxcsswGpINjTJAx3VhfWEeVasSEJVGcByoOCQTk4CkbUZUdhJ/PkvymaUybnRRuJqUTCBYt5+/rMzWsZHnfgOu1B4QwbPoGSLWYe8IwlIIsmBU5P5eu9kptCnFrYnCKJ6kNJ9y0eMQ8k8RWW7TnqXl5f9ioZi1nWH+TTZW3Vw8D5WCfdvg89iq4hfd87uGtRRyQTVtNd0K/N/xiJ/OpTgKVMU0TDbyC7q57TvmezsNNXmnc4N6p6R42jLIbpaMAcoPNBU7VVo1enPmsTLg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RUbmpSLo5+Cbhq6FmH9dbmGDsZ4g0Lq1fVrL+kBJoQ8=;
 b=clz8LE1OSSPfpFiBGaNSdbMepobJNQnTfGyyl2fmfcT9dXpkxueEdeJ9b3t9zQ2OZLzi7CG3cz4CM5+tay4XU5DTmCcpZLSDgUxpMtxC/dU3xDBHccrT+II4IUNTPcK6KiIH/LyHvvmjEuEvVfIctBC3/XwqDsU9puTXhK0tWJhB0ALSQEQT48lmI80FPNT6TKph1ru6CSndFylwOd4IKQVyntubCy8bU/3H6LEy6EJhSq3j6/Be0uea+6Wj3EoidStBxBJ8/X4fKnNyBVQFBpGh/Evin2i7avih0hes6WxhD/sa9eCbz5AacJQfqiGVfl4gXzNT+hsVe2PmauUe2Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV2PR11MB659823.namprd11.prod.outlook.com (2603:10b6:408:422::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 14:36:57 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 14:36:57 +0000
Date: Tue, 29 Dec 2026 15:36:53 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>
Subject: Re: [RFC v3 01/11] drm/xe/guc: Skip GuC timestamp reads on VFs for
 unsupported GFX families
Message-ID: <20261229143653.h6srr5rzjfd7zmhj@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-14-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-14-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: DUZP191CA0030.EURP191.PROD.OUTLOOK.COM
 (2603:10a6:10:4f8::19) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV2PR11MB659823:EE_
X-MS-Office365-Filtering-Correlation-Id: 5c45b9ef-5d63-4202-c94a-08df65b930af
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|1800799024|23010399003|366016|11063799006|56012099006|4143699003|22082099003|18002099003|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261102123227099003|261009223027099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: j4D1wx7SBaFg7izSDLxEuu+DlKvfBEnx7HPbdHauKLJBa1mGZAJFQsC3rd95yXSGPfCCt3Ndo3iuFuqQkKkh+NX0nFVxE2AkuPp3tuO5sBwj4cAcQf23Np6t1NektzpLcCwz6AmazA4yK5uEF9qHvyebKsdtLMKrbMPBIzYq2fzQkAY4XL12vQ4nsKFe0nObylqweeLHmy9si1Dsom4mQElYCfmEOvL2xMCoRFZqYdT1YsBUXGqTwKcrFtMiYB9x6DE8EJK9NZFLtB/PPIFHJZiIB3C9HEsY/2QxnkjZ4lghtSYk4C5n4nn4OHS8UIHu5pncc30TrKNAYDsRpkg21bzuU/hoLeXx9nER8CZRjY72j0xy1FQP/MmFhNK8Aq5wBngT583EdVn+GW1UJMmT8JlswODfO8hrm1LQYp7dCdcC92/6FVPQknq2+fnRCiDYj4oZgVyhsEjVcqw2o0ptY54gKaiYH1PxJy3XvprcL3oHlSLBL5qCdw5TuSrltAcY82doet6mp2pyC4nI8dmUBEave4nVCkMn5FXBV0+l0H3WVxN8b1iKpjfi8YEYsy8r2678EHDAxm6wmHe/NWjIOAVr+AlkZTRWXQD/PZ42rVW+N0jPjq2VLVImjy0C6UYNnO0uEtMF57QMCoWNyY3I/16L9qC0cS+PJrtY8qwQvZg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(1800799024)(23010399003)(366016)(11063799006)(56012099006)(4143699003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261102123227099003)(261009223027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aWNOcVc5Nnc2WjdJMjNoN0l5SlFOK2M3TlNUWlRweEg5STIrRkMvSmZJYTVG?=
 =?utf-8?B?UlhIUTlDRlB0RUYxb0YzT1BIOHJOb3Y1K3pSb1lXbFdXZGxHZjl5bERjb1pw?=
 =?utf-8?B?emlGanF4cldQWG84d0wwYnZ0VFYxbTFxdW9melJFbURwQXpzNEVDUmdkWkg1?=
 =?utf-8?B?Q25ZdUoydlFtKy9uK29UMGZBdnVySnBVNzIrZW5RanJ0K21EWW43eGhMWk93?=
 =?utf-8?B?dU9ORnUrTm1YN0JwRTNQWlVZZXc1YXB6NHdINUV3dlFselB4Q0w0dTdOa1Y2?=
 =?utf-8?B?K0pSdkZub2ZJejRTRlBTTVV6SlZVMzlDWGN4MTI5UkdMczZDMG85dUc0dmFH?=
 =?utf-8?B?NFQraHhtWGFhbW9LNlk1K2dGMzdUdDhuYmM0WjdtU05rZS9Ta3YxMTdvY2pj?=
 =?utf-8?B?K3ZhMDRMQUgwdk8xRkN4WXBseWJPdWVmQUg2MDJxM0NIV1IvNlZTT2k2a2hI?=
 =?utf-8?B?aFJPMFVyazl6Y0xnYXQ5eGovblhtb0ZJaXNDRG9BZmt0ajhsemxackpJaFRz?=
 =?utf-8?B?aUVYMnhLS0RtTjNpaEIxalRZUHRDN2V2Ri92L0FPNGN3NUc4YmpYWDZKYmFS?=
 =?utf-8?B?Z0NYbzAvY29uYWhpcXUxS0p2Z2ZHbWZjYWFHWm1MeUhLVHlqQWVFbGJiekxF?=
 =?utf-8?B?UmJYcGxmait2S1dPbHphNjMvNnAwdnpuN2loakxvRjROeHl4NTFrVXhLTGFy?=
 =?utf-8?B?ZzNSQ2hSaGhmd0hETldrczBaR3BlZ3FwcldCQnE1WWJFQXlyNDJyRFVWSnVV?=
 =?utf-8?B?ZFBQV2MwK1ZwREo5U0hXYUlXTXVQZHlnQjM3R2NoZ2k1M1B4WFpxL1pxK0tj?=
 =?utf-8?B?M0FxMk9pTnJPWWpGalJDSmNYczBKcWMvdWpUTzUvVU5jOWE0VVN6OVNRUEdO?=
 =?utf-8?B?ODI1dXU2VktFdVNWdU55dnE5aTVVdGkrWENWaGtxVVo5NmhTT0kwVVFhMVJR?=
 =?utf-8?B?V3NsUWo5c1BqdG40UEE2bTMxZnNJOERXT2VJOGJKeGlmMjlZMWgwaHE1WlJn?=
 =?utf-8?B?YUxRNmM2SlRXVXJVSFI0cEpTWTdqZWRnV20zdElQczIzL3owNFlQazYwSDY2?=
 =?utf-8?B?bk1NQVRaTDJnQ0Y0NHBlemVSTlNqNFQrWGROR1FPYUl4VHFSYnJINStkNVd3?=
 =?utf-8?B?UHZ1Z3pYcldpSmhqQVJrQzkydW5HOHFmQlNqZDRJSC9nQ0srOEhFQkhUcFZz?=
 =?utf-8?B?NnAxOEh0eEdpZ1o0bUs5R1h2T2dpeVlXV2x0aStJUm9sRzFxM2VMZlZoL2hm?=
 =?utf-8?B?bGxrbzlTUVlQMHd0dGJ1WGFITkJWRlFJUkpXc1YxNDZZZEVYLzdGZng4Qnoy?=
 =?utf-8?B?WkYrTFc2OGtReU94UEpBYzRnVnBLNWM4TkNvSjNlUS9VbkpGNndRU3JONGdW?=
 =?utf-8?B?SXRPUWJTSEVSREZMbDlXMXZCckNKTU5Fb1NOK1d6cVh2QnplV21KSzdYU0dm?=
 =?utf-8?B?Tm5PbWNwbkVCK0srbUtTYzBiYzYrcVpoNXhsWmdKNDhJdFNTdGdjUjVWZUZv?=
 =?utf-8?B?cEJVS2lUUy83TjVwaVQ2T0lHMmxTbEFDdkJrRUxMTC9jRU9xNGxSS2ZPaDgw?=
 =?utf-8?B?MnM1MzdVVkNpdFcvdGVaTGk5cjJ4SFRjdVl4eGtrK0VSam52bndmTkx1NEFY?=
 =?utf-8?B?Ym51MGdrVXVoVXlkVERKbTgwVWVuT2o2U2hLZHlTc2pxSDlzY0FzTjBCOS9K?=
 =?utf-8?B?U0V2RHhJSHhiN09zbFBLOUljc1lIRnhyZlFqRlFWMWhlQVczcVBiekhMdEx3?=
 =?utf-8?B?VFZUV09OanZrTUU0M2dUdVRaYlhzNWtxYWVEbm5iblBlM0E0YXQ1MHpnaXZ5?=
 =?utf-8?B?a0NGeW9qTzNXckZnampOelg2dGRaR21NRXNSZU9RcklzaGJ1VllaTDlFdHhB?=
 =?utf-8?B?TWdsUUFXUk9VNlNWejRMVWtRVGZmbnZYSG1hWWE5bUZ0Z21vd0I3c2d0QW50?=
 =?utf-8?B?K2FsWGxtUVYvZE5aMVFqNFdjUmcra3N3MUpmZkVNNjVZenl4eU5OTGFXY3BU?=
 =?utf-8?B?WC8rWCtlSHdwSWE3WndnZW02WUVKZFh4d1hBMUg0eHRxSStzTlFiOHVoTTZn?=
 =?utf-8?B?MW14bDlDZU1xRS8zOTFJU0JBNWo4VjRXVEVUL0U1NmxPQjV5SjlZOE81dGty?=
 =?utf-8?B?dU94MzIySmRhZkF0eUl3SjRWQjFQRWhIb2tVRlV4eUhTNmNDeDRaY3VZWFdJ?=
 =?utf-8?B?QjFSeFhMYU5vekRGWDJCL0RMQ1BDU3hRTDA3KzNnRXFZeUxKY1lEZWkzZVFT?=
 =?utf-8?B?S3E4TC92b2JTeldoTHdoRTkybVBGY1Vaa3dFRmMxM0lnTXQvbWYxdWlJMUpF?=
 =?utf-8?B?eE5FZUpDRWxVbEhaakpwaDMwUG1FWjlaVlhBOWNkUDVvaHd0R2NOMEtCRGl4?=
 =?utf-8?Q?urbZVhxR0sIvFy9Y=3D?=
X-Exchange-RoutingPolicyChecked: D3v0Pze3mBGczV8IERsGibEfa6tUflSChRbcQYupKR7kV60SN6XtPiJUfIS2GUri8OPZnUISylFpkPRFQvBUS5Ub4mH3s6Bdv1nzzn4GGy5Xa862e69vc2Glrrb7WPORyk5kY6xF196/rvsrInpBF/s3QCZUP1YPFQAIGf82ufh0cs4yhpD/TRGgh9AK0j3t57qKd5M2/B6T9HMzFEOcTEqNqPGXhBbKH7QqYyHaQWpB+MsLNwhbZqBV/lbKAjuaI2Gi+p0bAfrY9qXZ02CXzulB8CfDitqgPy+mRo3FPtrLqCeA6bCFIL5Oym1dVEdVRXR5OXGzN78oZhRW+KlOXg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c45b9ef-5d63-4202-c94a-08df65b930af
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:36:57.1080 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: e+CYHblqRYBmrzOpFDFnHAwVXUxNcGxH+ull871ge394uO5iAhn39MmcM303/r/cPdTIZZ523rp2znvSBL4FgOsRPWXTAp8jDSV1ZLHyU3Q=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB659823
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:47 +0530]:
> The GuC timestamp registers are not accessible to VFs on current GFX
> families. Skip reading these registers when capturing GuC log snapshots on
> current GFX families. Use ~0ULL to indicate an unavailable timestamp, as is
> already done when forcewake acquisition fails.
> 
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
> V2->V3:
> - New commit.
> ---
>  drivers/gpu/drm/xe/xe_guc_log.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 550b16f7cfa2..2e384befcc62 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -224,7 +224,8 @@ struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log,
>  	}
>  
>  	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_GT);
> -	if (!fw_ref.domains)
> +	if (!fw_ref.domains ||
> +	    (IS_SRIOV_VF(xe) && GRAPHICS_VER(xe) < 40))
>  		snapshot->stamp = ~0ULL;
>  	else
>  		snapshot->stamp = xe_mmio_read64_2x32(&gt->mmio, GUC_PMTIMESTAMP_LO);

LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>


> -- 
> 2.53.0
> 

-- 
