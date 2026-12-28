Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87FA8606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 16:06:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=adUa+Bfe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 47AC310EF84;
	Mon, 28 Dec 2026 16:06:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7BEB010EF86
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 16:06:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798474006; x=1830010006;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=xbSNoqQ6rPejCZhDXL/gBQfh9IXh5u18p2BnKYURJtI=;
 b=adUa+Bfe00uW2S4p2EbX8D/qZqG45t/GBeo8ARRw5yMD5GWgmdV3w8yC
 HXjTgDjh7vfrU6OHhNPhuMXddvTNki2QYivP0+j172nRSwrsouNdjxcEU
 5ZDPRCW3Qi6tC81fWORDAu6E9JhrK0kHakFOdKzS4D9go/mKn64cZD0ct
 Rd31AyOlcgKxA2qATVGY9Dxavu0B7n8wQmW+U5ChSZkND35SDtfSDo0Uc
 uRlttuhqZWDjawrpgGr1+Dh8p8epK2AvDl+xQ9wNqfjI0ITzyNQPRSssx
 h7QxNia6ORoJp4axsVe3dQk+qExD5ZJ5vMGP/UhhUgaX5hEpnPpkhySbR w==;
X-CSE-ConnectionGUID: qn1yqT5WQNyCvXhMCjvn4A==
X-CSE-MsgGUID: DKR5k9i8Rcaotmvby5K6/A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7372231"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7372231"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:06:45 -0800
X-CSE-ConnectionGUID: fvQaMlDLS+CY2LcErKyRmA==
X-CSE-MsgGUID: kjKLTMNtSdyStwzCSee/GA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="20132346"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:06:46 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:06:44 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 08:06:44 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.66) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:06:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gh/V4zZP4GaQ68qkx2IGV6nd/ZH9qpjv8OZbKp1M4zrNRBmOuIr/upQFV65tAlQXRIzLqBtKrE3x7FKeuBjXT6Ue5wxqO6tD2Q4WGKkjVyYN5PE8OTtzscQ8Ar+qb1z2k1XDw3XM0IosbbInuRny2g71Q1+EtZAV+lnFknbiIL2HFBhh58EtDK7R7oRiSyrIxR2i9Ww5e+YuHytp+tTgIHjf8qZfiDX3Hreliz7hxwsY/u2AI63bZ5uEdtCK4ZHs7UefSuFog03HA1/nMc+mAEmjP33ld3FA0wVigE+9VHlv2GhldiTDfPSMIO1nGcD2tZuKXsY4aYjHV9c7ju+iXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xbSNoqQ6rPejCZhDXL/gBQfh9IXh5u18p2BnKYURJtI=;
 b=NJM09OoC3VLbp5mCHEcY0N61qvlcBAyRVZ17X0uAYNhe3D7iPXVDjBZnmMlb/bJ57gsJvpCY2kz//ubGRfKJzJuJDRsWHO5GgnCIIWfeH+ZcWKSocbskoTmXtLmToPzTOB6L4b7jpdac4Hj8LsTmhF5Z6adT2R8dLfIke7yVQZW02xBxJyTeyTCdzUmiu4WK4XKSD8DDjU8w8box+hn5htR5xOEQaNFkR0pS4fwUtRCnQ2HghxBu4kn+qpKM/Gv7Iuhe7aQxvL//fEnn1ugYCmPLJHE2DwKQpO2dsQfXgNE1vUvlxu5jPJwwmtquhMXWEPGh2tDG2bCvZ8pV6OqFwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by MW4PR11MB7161.namprd11.prod.outlook.com (2603:10b6:303:212::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 16:06:22 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 16:06:22 +0000
Date: Mon, 28 Dec 2026 17:06:18 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v5 07/13] drm/xe/guc: Stop the relay worker on device
 teardown
Message-ID: <20261228160618.jucz6itgvxfstskh@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-8-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222175933.888879-8-lukasz.laguna@intel.com>
X-ClientProxiedBy: LO2P123CA0078.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:138::11) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|MW4PR11MB7161:EE_
X-MS-Office365-Filtering-Correlation-Id: 8e4fa7fd-92a9-4162-28c2-08df64fc8436
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|261223233116899003|23010399003|376014|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261009223027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261021123027099003|6133799003|56012099006|11063799006|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info: AObrX4+M7QM0nMJR9z08PsSnHVsIEDopzqUtB27c+i8ZNQmXvlwzgmYYnYrBV5MYGDAapTQKVRvo+4bhbT/SSWsMgglzVO7kNSFH30e02Q70scuPLsoc+ZvykPBaUaYFRkUhYHKVjHs9h0vUyXkrU0ox0Y4uVJeRYoEg39vXJ3XvPeUwYWvjYHcecbe0LtEWXA97QsmtnJEisfgCVvfr7f3fZU9QDRhjn08q0TVWKNV4b3yy/B0KYoWqzw/jnuY4ZQfbAn7rnw6m/LGsaJJbkB0+0y7QHEEkdYcUdnj4bYkGMvr66OAOiSfPp0hxKgXlyR6I5EvF+XZdypUpqqkbNMemNwPp9F+08wlOCBqJ2c3cV+LexDSsucEHwF0gyM34w6zUGOVZduxr8eDk/zvqociJPozI3b7eAmBa4ie2SVIAjmewZ5Nq7G7/lDgSDRNp3hxdgTSCrliV1ICszNELGPDkMi7K6t/UeKh/gJBe7WLZlgVqjMHKs2d7ppMQrQs/tLJD0UR+rKP+xOVEdfmfdAz+qmCTqiFOcXaiIOE+h31GROxCXZMJJf/IrSVVfvRoRRl+u23lN2q5cy4ftsZ1s/6/SP3v9bha1M0t0o+cD8PtlqSu0iujdb/P1j0x/ZJWu90nAiQ89KUPv8ACkoMaq73MGYgZYhrSIM+8kELe5H0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(261223233116899003)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261009223027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261021123027099003)(6133799003)(56012099006)(11063799006)(4143699003)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UW12QVd3L3hTUTl5RksrWjZPaW1oV3l5VUNTR2NISk85enBLZndUQUhiTUZt?=
 =?utf-8?B?d000VXVzVUFicUxvM1gvQUovYmUrR0dnQS9JS0tjbURES3orZmJjSy9SdkJX?=
 =?utf-8?B?R1pOOXFKaEhuK292NVBtdnlaaFRMNmVxcE1oZmtNUVc0d3l5UytyYm0xVXZp?=
 =?utf-8?B?Q0FwRFRMNlgwQWNpYzRIRjRjZ3pBcE1GOFdSeU8xczBVSUs1NS9zVTdPVmlH?=
 =?utf-8?B?RjRFVUJROHlpT2NHZitpM2RlbzNJMm5BRUEzV0dLMnFFRm1XNWtvdkVJTWxF?=
 =?utf-8?B?UVNYSlFGL0EzQWV5d2N4R3NnbWxGZUpUcXZ5QUJZdjl6S0dBamNUUitLL3dI?=
 =?utf-8?B?cnAyeWdxLzRIZnN1cUtjaENlTWJEYnVuQVh0L0pMSUVIdjFnWWEyOTdLVDJT?=
 =?utf-8?B?QVdJYTVMSWF1M2p3VmcwVFg3YmpyMnNtR2pQWVN1T1cvYzJocWcrYkk1VU0w?=
 =?utf-8?B?dE4zTzFYZ0lYQXJPcGxhRVlxRmRXbG9mNWtRRDNkQ3hjVTdENU1XdDI4bk9O?=
 =?utf-8?B?OFJTYmlsVkRZcU9GVmRZRnMyaE8zSkhZUW12b1dMdkZLei9TQ1JlektSWXhn?=
 =?utf-8?B?SGpvMjRSeEtXNHpzRjhhNzQyRjgzSm1YZGxhd09UeEZvbVJnRENYRlV5QVRJ?=
 =?utf-8?B?N2p4cHcvOXMyR0ZKT2R0dnJGOVRmblhUbE90eWQxSGl2WjQ2Q3ltc2wyK3pG?=
 =?utf-8?B?cDVZT0pmWVRBU2pIRFhYUzBLem10c1pUV3FPK2hKNW51eFFkM04rMkdzZ0Fu?=
 =?utf-8?B?dTFBeGJzUUp5ZnRNNWpILzdBbG5YRGhIZytURGdLSmg5Vm5GVXFob2hLZWd6?=
 =?utf-8?B?ZWdlUjJTVGZBZElrRVUzRFBVTDVpd1h2c0xiNXd3WksvZVdGU0piU1pSK3Mx?=
 =?utf-8?B?Uk1ISlppNUFTeTFIRXlxODVqanVMSGpkbzBZcWNxYXFZVGd3Y3JkNGtlOFV2?=
 =?utf-8?B?eTYyT05qSFl6MEpzc3czT2MvaGl4YWNnM1UvYkZMWEM5bWgzczhrdlRwVVdq?=
 =?utf-8?B?emxaanNRQi9hRzVTNWdyNytQS0tUK05EL2VlWDFmQnQ5RmVDL1hISXdYZ2ZI?=
 =?utf-8?B?dWtmemljSFpHR0wvZit4UFRMRWRvYVU2ZGxVaHlUeER5cEh6QXFGKzFrZU5x?=
 =?utf-8?B?VjJ6SG5YTmxzSmVYTkdwdzlXVEE0WEdncGxHbHRnRzlTSVNBVEVlbWpzd0li?=
 =?utf-8?B?OVd5K2FuMFpVKzVVRG52NXdDTkhaaTJWdkFCWHFrT2FYelYvUmN5YlNSdkx2?=
 =?utf-8?B?QXY2MjMxZTJaeXZWS2M2SUxCb3RETjZQODBKSDA4VGI5QkxUOFNyeDhwQ3F1?=
 =?utf-8?B?TGZiM2d1eTNQY3J5NWZIdmRNYWtpdXAzQmpqZjRkMmpmRiswNTBaNjQ4L1kv?=
 =?utf-8?B?cmlYR3hLQU8vSHJSancrRlpJZVpQK1BDaXpMNG9WQ05FdjAzbGxPZUdPMWJB?=
 =?utf-8?B?amxMNVAyMlFFZmtpb00veHdNM1BSRWxNeUR1VUNZZ0JsZk5IU1hsWHRzVkFz?=
 =?utf-8?B?MW1pRVQ3QmJaWWMxM0gvNWEvV0Rpc3J2TWJ5dzFaM1FRdkplUnNGaUo3dmx4?=
 =?utf-8?B?TlNEOEcwTG5aY0RWUGNPNm9OeXlkUnhvdXVSZkdZZTFmcFlnOVVraktrdmhG?=
 =?utf-8?B?YlRuUmprMytMNWhDZml6V2QwODZURnBsUDlQYkM2NDR3RnorRC8xR1NRNnky?=
 =?utf-8?B?RkV2ZUdlRVRjc0NhNWY1Z0VWV0xHVEIwOUNrbGt6VGs3NHZWbmlDdUoyZWVp?=
 =?utf-8?B?RU5xNk1jVGtURmFtYVlabmlueExxb3Z2cTFIN3ZXcVUzNm5FT2xIVFExWEpi?=
 =?utf-8?B?UjJlWk1iY0pIMGE1bGFPVDlTV3hIajFCdDNMQTBpTE4rZ2FNSU1WR3l6Smpk?=
 =?utf-8?B?SFJUWmxkOCtYRHNPMEwyaG1EWjlUbnVIMGIvckhQR09VQ3ZhTzUvenF3Y0FT?=
 =?utf-8?B?UnlzWmNpNGxWL09kRlQ4cld3Y25HR1pQdHd4TlEzNWcyRExPSGFSQ2lxWE9j?=
 =?utf-8?B?T2lYc2N5YUlvMDR1RTdoc0VlaGpHQ05LZzNQQnQ4K0F2U3JZRnE0NlpNbWM3?=
 =?utf-8?B?T0JDM3h6STZpb0pOellRejAxRWlIcmtVd3BMdUNEUEJzamlzVGplYVpObnN4?=
 =?utf-8?B?ZEpXQVNNWGMwWWFGYlNsamI1OHM4TTFxd0pFNHpBdGV1YmVFMVpiTXpUNmZt?=
 =?utf-8?B?RC9PdEhOYVdSTEY5VVI5R3k4a3U5cVcyOHdmN0xMaFBCYXlEcFNNZVkvSVNh?=
 =?utf-8?B?K3RsOVF5Q2cwbTNBTFpzc1ViTFZlZUFpV3RJc2QxVnBucW9PVXFOZ212N0VU?=
 =?utf-8?B?VEVLaE1GaDlpTDg3R29KVFFuYXBTL0RhZlNlNGJ1Mk1rVEJzOXBBOThWRExC?=
 =?utf-8?Q?2jBL3f518AnGr3eA=3D?=
X-Exchange-RoutingPolicyChecked: kaA7LJ56yV+45O0ybW1mP1e8AEnTqPZJqq22dCyaQXwJPqWXBB1rjWAwkeu9T75EI+/+bXzztVR0LLM4E2pY+7IVa0nw3yvNEaFIv5o8X+Rg8ZDn8iLcxFL5+V6wVPz319dzlRFTSuDKVpmmjgyxfZkR5L9pY9OpKc9o1W9+N+NDrUL9+S3sORusURtXyW4yIHr/7yYuEZHusn5srcMQWYEEJoJGx6nQwBGNVG6IX67659/vziqj8pLtLcecNcIrBBUzRGK0mKWDU4mMoFiL3TEDjs3iVlfdK4jjbdsamqee5rVZbkf9M0KMZiEHFx80mX43llAtK62vPspA0/EwKg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8e4fa7fd-92a9-4162-28c2-08df64fc8436
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 16:06:22.4032 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iOy93s/w9CMRyZzpSYS4+kMT0cwd/xCgQwExafLu3AcqTj3/YAWXJUjR+IZBx3nU0hvrJLqjhVfITpA7zMEWplm+F28r0wZ5eSxU8wMduWU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7161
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on wto [2026-gru-22 18:59:24 +0100]:
> Incoming relay actions are handled by the relay worker, but nothing
> stops it during the device teardown. The worker runs on the SR-IOV
> workqueue, which is drained in fini_sriov(), one of the last drmm
> actions. A queued action may therefore be handled after the drmm cleanup
> already released the relay itself or resources used by the action
> handlers.
> 
> So far this was not a problem in practice. On the PF, all VFs are
> disabled before the device teardown, so no new requests can arrive from
> them. On the VF, no requests were sent by the PF. This changes with the
> upcoming support for handling PF2VF_OFFLINE_PAGE on the VF, which
> reserves pages in the VRAM manager.
> 
> Register a devm action in xe_guc_relay_init() that disables the worker
> and releases all pending incoming transactions. It's registered before
> the CT's, so it runs after the CT is stopped, when no new incoming
> actions can be queued, and before any drmm cleanup.
> 
> The devm actions registered in between may still run while an action is
> handled, so handlers touching device resources must use drm_dev_enter().
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v4: Handle also the devm-managed window (Piotr)
>     Explain in the commit message why it wasn't a problem so far
> v5: Go back to the v3 approach and require handlers to use drm_dev_enter()
>     to cover the devm-managed window
> ---
>  drivers/gpu/drm/xe/xe_guc_relay.c | 22 +++++++++++++++++++++-
>  1 file changed, 21 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index e528d95ba7fe..18165f5ce26c 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -34,6 +34,7 @@
>  #define RELAY_TIMEOUT_MSEC	(2500)
>  
>  static void relays_worker_fn(struct work_struct *w);
> +static void __fini_relay_worker(void *arg);
>  
>  static struct xe_guc *relay_to_guc(struct xe_guc_relay *relay)
>  {
> @@ -366,7 +367,11 @@ int xe_guc_relay_init(struct xe_guc_relay *relay)
>  
>  	relay_debug(relay, "using mempool with %d elements\n", relay->pool.min_nr);
>  
> -	return drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
> +	err = drmm_add_action_or_reset(&xe->drm, __fini_relay, relay);
> +	if (err)
> +		return err;
> +
> +	return devm_add_action_or_reset(xe->drm.dev, __fini_relay_worker, relay);
>  }
>  ALLOW_ERROR_INJECTION(xe_guc_relay_init, ERRNO); /* See xe_pci_probe() */
>  
> @@ -806,6 +811,21 @@ static void relays_worker_fn(struct work_struct *w)
>  		relay_kick_worker(relay);
>  }
>  
> +static void __fini_relay_worker(void *arg)
> +{
> +	struct xe_guc_relay *relay = arg;
> +	struct relay_transaction *txn;
> +
> +	/*
> +	 * The CT's devm action is registered later and thus runs earlier, so the
> +	 * CT is already stopped and no new incoming actions can be queued.
> +	 */
> +	disable_work_sync(&relay->worker);
> +
> +	while ((txn = relay_dequeue_transaction(relay)))
> +		relay_release_transaction(relay, txn);
> +}
> +
>  static int relay_queue_action_msg(struct xe_guc_relay *relay, u32 origin, u32 rid,
>  				  const u32 *msg, u32 len)
>  {
> -- 

Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> 2.43.0
> 

-- 
