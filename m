Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4B06D606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 21:58:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Er1O79Vs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0F69F10EA81;
	Thu, 17 Dec 2026 21:58:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4F98E10EA81
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 21:58:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797544712; x=1829080712;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ahUAmbqVbDvgOdByS3AWiJALDg6gyzKcDYZJHGUml9g=;
 b=Er1O79Vs7z2Aos5l8g9uX4/JVVdTGd75Lc9zAJFIhENGgaR+KUSwlSQ5
 D+4fRs5Xsz6Y2GjOIF+04OY5l2Jh42jwK0tRx4549sv7jmNhgy2CL/64s
 gRzAmshPjemspFsggjGk/q++lN4erU944wOw2ABvzmTLCvekpT2xVQPHg
 H9HmTqI9i2hQjPYh1lNgCN/nFPLckWtZ9S9/kNlCy3E0dWc9FfdbbSJii
 ftx99nF07eZiBh0EqLfW8LYkBchKdhbLyZ64mD91lN+bzTqZ3EWNxYK/Y
 qHnXWLgZX5RcgRtX1klGrRz4pzXCiwwkcWJT700Ir76bF+pT+qleSEjEj w==;
X-CSE-ConnectionGUID: 6na24iRbTPOF2KNPOWhn+Q==
X-CSE-MsgGUID: +Fpev5UIQqyS9dGUUTILjA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6644138"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6644138"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:58:32 -0800
X-CSE-ConnectionGUID: vEnw/n9STDKqDmpFh/ZQoQ==
X-CSE-MsgGUID: s62tKauUQxuto9uSWJ0M5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18552225"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:58:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 13:58:31 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 13:58:31 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.50) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 13:58:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mictKVYP5PfYlm2sPV4dvsnsDcMA7bQIgLfLQB3Tw+azJWC/eq4X7PteQhqg3eCr1mlsjpyZTNf0YbP7qyIGg+P9pIGrm2vlfDgvrxfZ7BeOUTL6yTNaCTMP8SljnWTXI0e02lYSywJ+1zKKvyZmwqzCguh9VjHBO/jVUfgOCQo99KGRczUn+VpVU0dPdRjiB4046ae6bEFGwp+GKeujzR8IAEccISS8GYMFaxqjQPRBTu/OW7UfNuZ80gSOIqNy0NKXt+ku83noy8hXWDeTk5QyVBae5pDFnk8Iem05enYNVNkhKcG9q0umKWVjP0BMRPz2J3lI2Duy2rdrPUxwVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ahUAmbqVbDvgOdByS3AWiJALDg6gyzKcDYZJHGUml9g=;
 b=qngl/2f5/5q9yCw2MGB1SP/o3Li6XG3tD5bNJ+m7FxBMT0aeYNmmFnLU6PbIm6o2aa9qOonaI3xkA4wXPPAVqx9rpWlRhhXx0fS/ScDelMzQ+pXDknNFaTlXALq75YAdXnqdpKfEM7LyJXc2g1wzAX92lbKwhTZ8rZcjwKl7LHyFQZ/VRc2JNdMRSx3A79WIORgdeZtYsytwsy9Z4zpfFM8n6jT8y10Scj+yCD/eyX11/rU6OnjgqNkSzLUyC5QsgGbvVqrBDjRMaSXmHRPRbE6mraT8XU9V+UheEX8i3SF8Wnrk9+fw4XgAWVDTKfurcLh6FM7xMSoMdysCyM0Mgg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by SJ5PPF01FB7113C.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::804) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 21:58:24 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 21:58:15 +0000
Message-ID: <90fdc82b-dab5-4da2-8790-c616e43cbace@intel.com>
Date: Thu, 17 Dec 2026 13:58:13 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 03/15] drm/xe/guc: Add GuC actions and KLV definitions for
 VF debug logs
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-20-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216133426.526063-20-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0072.namprd03.prod.outlook.com
 (2603:10b6:a03:331::17) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|SJ5PPF01FB7113C:EE_
X-MS-Office365-Filtering-Correlation-Id: 85014541-71cd-47cf-1562-08df5c88d9b9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: yheOWvwKZEGVFBB8oIfmVsh2vhXSFEqHhSx58ePvDdy53679KilAybhRtJfy38nam65OhMgucG1HgekYJIvZ8tpmei+lz5GB2wD2/PaPiPUyx+F51os+oS/CNaPWP5Pz8dUiIzt7wRPxaJ7fx1n37XupWJ+rFGjQCFpP8vIwcIslG2E0MnlaoRt8kYQDWfSNRHX02cugijEcZcW7nPLn5wJ7Ak003FzcAQ0wsxfjjIPEntAdcffJ2kJFbMKlEgd3EUvhHbVLE8OyWmeobd7t9gaWDsPkmUALZxLXy7tPn2NL65zO/C9/YSiFir9bwKzPTanUQ2+Ll3JgRtYbl78v/StOZs1VooL3RVpVazI8pXjDdFrcOAtsI4wXe43hDGgxdiCHx/XC0OEBJ76X2aMJlc7wxqo6Hs2+h+kUi8qp1w1swIFc7y9ZoxNS4em+Q895bNShY+hC8D8Cnfb880RCa1LXx+7cGgnSle8aK4JUq8gaRmtx5k0qqwZ4vi882l71gj8VJUKdRCxAKplbeGF3abB2NpN+Q9rs0qPUADXv9Y22qWX6ZmuEMu45lWefoR0nz15eaTIpY2i03pm2hNFFNQ6R8ZpeebVxZQZyZ2PD9y3jGg0/XZDDRPGm583IIWMCqLSEAKmNfklC7UTCm0ir+LHGOgygBo471j7vf5pF6gQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RTY2OW1qcXpzbTF0aWFiR0pPaUZNTlhqTjJnWVJqVEVFWUV0VkdsUCt3VXgv?=
 =?utf-8?B?Y0Q2SUNuTjFYNzROUTB2bG81WUlLbHVnTjA3dUlBNXdTRTJXdyttajJWWTdW?=
 =?utf-8?B?UzY1blFUY290TUJlZjdlVy94SzRISEUwOFhqeU53d1lZL2d0Y2ZPeGE5K0tP?=
 =?utf-8?B?bWRETnhOM3ZzQjBnK3p3akgvK1NkM3FsYnl4VTZjdmF0ZjZIVklsR2x1Q2Jz?=
 =?utf-8?B?OTBmblZGQkVpSnF2RHZVR1M1UG96cDFCRitwMURDWENPaTIxbTdYN2tHRG9k?=
 =?utf-8?B?dWpuZWtvV2g2c2p3VXM5R04yakc3R1pRaGVJQUtKeVQ5ZW9ub25kNGxLYysv?=
 =?utf-8?B?UVN0UlBveGt6cUNqMzlrTmR5ZEtzb0I5K2dDSWdBeWlQdW1QN1lLMkczNlRy?=
 =?utf-8?B?TmEyZkVDOGRCR2tuTHgrMlNEcHpIMlZFdEZyeklwa0tXQ05GdEgya2F2QTlB?=
 =?utf-8?B?NXdhVllaaE5FV00vd24zN2V0S09OeTZxY29pQjBFWnZXaU5WTFkvclpQeHc4?=
 =?utf-8?B?RjhmT0NZY1piWTNxTk52bzJ6OXpuNXg3aTljL1VKZlF6YmRmRGxwYWR1KzlR?=
 =?utf-8?B?UVEyNzNHYmhLZWp4TFdVYTJPTWV1RGZZNG94dGhzTTZkQ3hiVXpuTmVMWjlK?=
 =?utf-8?B?alBRdmJjWTJ3b0huazQzV2xVdUlPZEdJN3NQM2JnSzVtakRTVXoyVGZwNUN1?=
 =?utf-8?B?ajlWWjlvNGt0MWhweThlR2ltd0NaU3FjTm9yOEIrT2FySFJ5OTJCYTduUnRt?=
 =?utf-8?B?VGZaTVk2RWd6T3A0U1hLcG5NWEpUbUNKYnFhcFZlU0QxYXBJVy9qUU9rUS82?=
 =?utf-8?B?ZlFPQVV5V0ExajBjYk4vUTV3Ymh3UHNtWDVKeXVzYXJGN1o4ZFByRm9QVUFn?=
 =?utf-8?B?clJpWGFPRE5EV3djbmx5YUlaL1U5azI4OGpYQ0gyOFJlck5RaTFOK2srVk9B?=
 =?utf-8?B?cTVkQlNTbVVoM0RTVi80by8vZU04ZnlDck5nS3VsL2lTeCtTbjJ6d1YwVzFh?=
 =?utf-8?B?NDJNYWZGa1JGbkEzbWY4ekE2eHBlZ2Q4c0trWW5GNEVpT0NYR0JRWGQvNllw?=
 =?utf-8?B?cU9jbC9vZ3ptY0tLQVlNZW0valRFM25pVlQrb2c1Mk1PZzVLYk1KSW1uR2lE?=
 =?utf-8?B?ZnFWREhHd0NQS3RYbGJXLzd1bjhpdFJZWU10WGtuQndyalJpeVdDZHBUWWl2?=
 =?utf-8?B?YVJtTHZyQTR3bUlPN2VXNVF5RTRWQWVSZmtQMXhwVGhlcFUwODRFM0dBRHFm?=
 =?utf-8?B?bmZaREpyQWttQ3RyNENYZnhBaHFRbThGTjNybzdhcjJUYmJ1aVhVZFM0QUJU?=
 =?utf-8?B?cWlFeVRxQWZmelBMaFVtaHp5dEZXbmxVRkpPcVc1QlNvUWtNWDVxdFhwQlk1?=
 =?utf-8?B?bGs0QnZreHQrU2pmUCtrK0tHeWhRcjBHdVA4MmxpSXBJQ3paNjQyVXF3dTVJ?=
 =?utf-8?B?RjFxRmN6bWg0MmVZd1VWb2hLY2czWnRaaXdHV3huVWFKeU4vM3NsUkJLYk5w?=
 =?utf-8?B?Sng1enh2SzZ5WEcybWJDdlZkY0NCbVg0RzhnUGZnUDRQRnFXcHFHV0NTMjYw?=
 =?utf-8?B?NlpoakRrTldqb09Edml4SzVuZTBhNGI3TmdGbGt0Mno5WWdGcFdoUVhHb1VI?=
 =?utf-8?B?a0dPMDlCMXNKc0h2UVlOWksycXZkMUFYL3NiNUFxMUo5VFkvU2F6S2ZZMSsr?=
 =?utf-8?B?blRtbVVXZnB3UU1wd0pxb05qU1JNcVBsekd1TDJDMWpzVFpXTFdFR0xJZksz?=
 =?utf-8?B?cERLazZIVVlaMk4xdkM5WmVlOHpNMDVRL2VHbzhsUTBMTzZIdUtSVlVWdFZB?=
 =?utf-8?B?Tktma3praC9mQ3V2SU1CWDMrOXNZMHJZWGFNQi9SQWt4d1N3UGx0dGkrM29j?=
 =?utf-8?B?VEJSbi9Wa3ErUUhFZEV1MUppSXJ0cm00NXBzSVhmaDJaUTFlM25KYUx0UjN1?=
 =?utf-8?B?VEppNGVUMWpyMmNOdUx2d3piQ0p0YXRWeXM3UUwveFYzb1J1UGpSZ0s0R0pH?=
 =?utf-8?B?ejROUVNsZG1USEtBckt0aHAxRnZKdW5xZ1hOekp6RUUvZ21kTzNsbXViWlJh?=
 =?utf-8?B?ZXRqbjY2b2E0M241aVdTUy9mS0JxZ2tqQndpZTJZSlJBQ1U2bEJUbEMzTTEz?=
 =?utf-8?B?UFJEbVNOYXQrODFzYnZleUtFSCs5RkF0TS84SGRLRCs3TFErOXRxa0RNcDVM?=
 =?utf-8?B?TlVKL1NNNUV2QnhNNWJ1QkpFMjRlMFVKem1SZzBnZnlYaVdXOWpPbWVEczk5?=
 =?utf-8?B?VGtlRklEeUhXS3FjejJnWHN6REYwdnFhNzlXUXJ2ZFE3WUIwMTF2cFlrNU9u?=
 =?utf-8?B?akpMUWk1dFhDVVh2TmlhWmRGb3ZIL2dVNlFmSFQ1dzNBWkpuOEdMb1g3bENY?=
 =?utf-8?Q?G1AbVP0y7OABXR9g=3D?=
X-Exchange-RoutingPolicyChecked: RADr82hvdkOtqNkKcIyMuvWhXmCb5uCwdUn+Hx3If7WdPLav5/0AVR2i/zh8aIhMzF7fHiewj7Y7zcZCGMOrtdhu/xD+G6+soZu0/OEa5fKwVESkCmObJ892658fBPExaTHpE1rR66Ib3i72X+VBzTrufxiiN5/ADNPg9UgL5RV0X+7SW7AXPZnCZzA/EteXMaF8ei7+qyokdKUHuQm+W+Xf5d9TEeGcg2btMRzkI8MoyoHjL5v07O5jjP9oCMmvlkgTwqv/xUTcYojRW9b+7DNJK6NOJaEp9JRy/VD+fIsObZoOPrvwFSjp1CuBpPbC+UVdLbsIhy53hKskOpRR5A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 85014541-71cd-47cf-1562-08df5c88d9b9
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:58:14.9830 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hooKIstPV2Gjc8mz5GmFxZupp5oRwPd4vTQcK/b56zB7ZHk1tTjTxxkGE2hkVn5PMtQTRCTWiX3G8qDirswIumFRhPY8qGZuXRUMDxj3Y3c=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF01FB7113C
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
> Starting with GuC 70.85.0 (VF compatibility version 1.48.0), a VF can
> be given access to its own GuC log and debug state capture buffers.
> Add the GuC ABI definitions required to support this.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
>
> ---
> V1 -> V2:
> - Moved new guc action to guc_actions_sriov_abi.h file (Sashiko).
> - Added new case entries in xe_guc_klv_key_to_string() (Sashiko).
> ---
>   .../gpu/drm/xe/abi/guc_actions_sriov_abi.h    | 128 ++++++++++++++++++
>   drivers/gpu/drm/xe/abi/guc_klvs_abi.h         |  59 ++++++++
>   drivers/gpu/drm/xe/xe_guc_klv_helpers.c       |   8 ++
>   3 files changed, 195 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h b/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
> index d9f21202e1a9..c8569e25f98d 100644
> --- a/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_actions_sriov_abi.h
> @@ -703,4 +703,132 @@
>   #define VF2GUC_RESFIX_START_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
>   #define VF2GUC_RESFIX_START_RESPONSE_MSG_0_MBZ		GUC_HXG_RESPONSE_MSG_0_DATA0
>   
> +/**
> + * GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS - Request GuC logs from the GuC firmware
> + *
> + * This message must be sent as `CTB HXG Message`_.
> + *
> + * Available since GuC VF compatibility 1.48.0.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = MBZ                                                  |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 15:0  | ACTION = `GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS` = 0x5511       |
> + *  +---+-------+--------------------------------------------------------------+
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = MBZ                                                  |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS			0x5511u
> +
> +#define VF2GUC_REQUEST_GUC_LOGS_REQUEST_MSG_LEN		GUC_HXG_REQUEST_MSG_MIN_LEN
> +#define VF2GUC_REQUEST_GUC_LOGS_REQUEST_MSG_0_MBZ		GUC_HXG_REQUEST_MSG_0_DATA0
> +
> +#define VF2GUC_REQUEST_GUC_LOGS_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
> +#define VF2GUC_REQUEST_GUC_LOGS_RESPONSE_MSG_0_MBZ		GUC_HXG_RESPONSE_MSG_0_DATA0

This is just the generic protocol response, not a custom response for 
this H2G. Do we really need to define it?

> +
> +/**
> + * GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO - Request GuC logs from the GuC firmware via MMIO
> + *
> + * This message must be sent as `MMIO HXG Message`_.
> + *
> + * Available since GuC VF compatibility 1.48.0.
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = MBZ                                                  |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 15:0  | ACTION = `GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO` = 0x5512  |
> + *  +---+-------+--------------------------------------------------------------+
> + *
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  27:0 | DATA0 = MBZ                                                  |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +#define GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO		0x5512u
> +
> +#define VF2GUC_REQUEST_GUC_LOGS_MMIO_REQUEST_MSG_LEN		GUC_HXG_REQUEST_MSG_MIN_LEN
> +#define VF2GUC_REQUEST_GUC_LOGS_MMIO_REQUEST_MSG_0_MBZ		GUC_HXG_REQUEST_MSG_0_DATA0
> +
> +#define VF2GUC_REQUEST_GUC_LOGS_MMIO_RESPONSE_MSG_LEN		GUC_HXG_RESPONSE_MSG_MIN_LEN
> +#define VF2GUC_REQUEST_GUC_LOGS_MMIO_RESPONSE_MSG_0_MBZ	GUC_HXG_RESPONSE_MSG_0_DATA0
> +
> +/**
> + * GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY - Notify the VF that GuC logs are ready
> + *
> + * This G2H message must be sent as `CTB HXG Message`_.
> + *
> + * Available since GuC VF compatibility 1.48.0.
> + *
> + * Response message format:
> + *  +---+-------+--------------------------------------------------------------+
> + *  |   | Bits  | Description                                                  |
> + *  +===+=======+==============================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                 |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                   |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = MBZ                                                  |
> + *  |   +-------+--------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY` = 0x5513  |
> + *  +---+-------+--------------------------------------------------------------+
> + */
> +
> +#define GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY			0x5513u
> +
> +#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_LEN			GUC_HXG_REQUEST_MSG_MIN_LEN
> +#define GUC2VF_NOTIFY_GUC_LOG_READY_MSG_0_MBZ			GUC_HXG_REQUEST_MSG_0_DATA0
> +
> +#define GUC2PF_RELAY_FROM_VF_EVENT_MSG_0_MBZ			GUC_HXG_EVENT_MSG_0_DATA0

Why are you defining RELAY_FROM_VF_EVENT here?

Daniele

> +
> +/**
> + * GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE - Notify the VF that debug state capture is ready
> + *
> + * This G2H message must be sent as `CTB HXG Message`_.
> + *
> + * Available since GuC VF compatibility 1.48.0.
> + *
> + * Response message format:
> + *  +---+-------+-----------------------------------------------------------------------+
> + *  |   | Bits  | Description                                                           |
> + *  +===+=======+=======================================================================+
> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_GUC_                                          |
> + *  |   +-------+-----------------------------------------------------------------------+
> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_EVENT_                                            |
> + *  |   +-------+-----------------------------------------------------------------------+
> + *  |   | 27:16 | DATA0 = MBZ                                                           |
> + *  |   +-------+-----------------------------------------------------------------------+
> + *  |   |  15:0 | ACTION = _`GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE` = 0x5514     |
> + *  +---+-------+-----------------------------------------------------------------------+
> + */
> +
> +#define GUC_ACTION_GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE		0x5514u
> +
> +#define GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_LEN		GUC_HXG_REQUEST_MSG_MIN_LEN
> +#define GUC2VF_NOTIFY_DEBUG_STATE_CAPTURE_MSG_0_MBZ		GUC_HXG_REQUEST_MSG_0_DATA0
> +
>   #endif
> diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> index d6fa69f154b3..16209d46739e 100644
> --- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> +++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
> @@ -59,6 +59,22 @@
>    *      Paging engine logical instances are guaranteed to be dense starting at
>    *      index 0.
>    *      Requires GuC ABI 1.36+
> + *
> + * _`GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE` : 0x3004
> + *	Reports the required GuC log buffer size in bytes that a VF must allocate
> + *	for its GuC log buffer. VF should query this KLV before registering the
> + *	log buffer address to determine the correct allocation size. A returned
> + *	value of 0 indicates that GuC log access has not been enabled for the VF.
> + *	Requires GuC ABI 1.48+
> + *
> + * _`GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE` : 0x3005
> + *	Reports the required debug state capture buffer size in bytes that a VF
> + *	must allocate for its debug state capture buffer. VF should query this
> + *	KLV before registering the debug state capture buffer address to determine
> + *	the correct allocation size.
> + *	A returned value of 0 indicates that access to debug state capture is not
> + *	available because debug state capture has not been enabled for the VF.
> + *	Requires GuC ABI 1.48+
>    */
>   
>   #define GUC_KLV_GLOBAL_CFG_GMD_ID_KEY			0x3000u
> @@ -70,6 +86,35 @@
>   #define GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_KEY	0x3003u
>   #define GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_LEN	1u
>   
> +#define GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY		0x3004u
> +#define GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_LEN		1u
> +
> +#define GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY	0x3005u
> +#define GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_LEN	1u
> +
> +/**
> + * DOC: GuC VF Configuration KLVs
> + *
> + * `GUC_KLV_VF_CFG_`_ keys available for use with HOST2GUC_VF_CFG_.
> + *
> + * _`GUC_KLV_VF_CFG_GUC_LOG_ENABLE` : 0x0600
> + *	This KLV is configured only by PF to enable GuC log access for a specific
> + *	VF during provisioning. When set, GuC log access is enabled for this VF
> + *	and when cleared, GuC log access is disabled by default.
> + *
> + * _`GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE` : 0x0601
> + *	This KLV is configured only by PF to enable debug state capture for a
> + *	specific VF during provisioning. When set, debug state capture is enabled
> + *	for this VF and when cleared, debug state capture is disabled by default.
> + *	This KLV is independent of GUC_KLV_VF_CFG_GUC_LOG_ENABLE and does not
> + *	enable or disable GuC log access.
> + */
> +#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY		0x0600u
> +#define GUC_KLV_VF_CFG_GUC_LOG_ENABLE_LEN		1u
> +
> +#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY	0x0601u
> +#define GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_LEN	1u
> +
>   /**
>    * DOC: GuC Self Config KLVs
>    *
> @@ -106,6 +151,14 @@
>    * _GUC_KLV_SELF_CFG_G2H_CTB_SIZE : 0x0907
>    *      Refers to size of G2H `CT Buffer`_ in bytes.
>    *      Should be a multiple of 4K.
> + *
> + * _`GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR` : 0x090B
> + *	Refers to the 64-bit Global Gfx address of the VF's GuC log buffer. Must
> + *	be 64-byte aligned and registered by VF.
> + *
> + * _`GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR` : 0x090C
> + *	Refers to the 64-bit Global Gfx address of the VF's debug state capture
> + *	buffer. Must be 64-byte aligned.
>    */
>   
>   #define GUC_KLV_SELF_CFG_MEMIRQ_STATUS_ADDR_KEY		0x0900
> @@ -132,6 +185,12 @@
>   #define GUC_KLV_SELF_CFG_G2H_CTB_SIZE_KEY		0x0907
>   #define GUC_KLV_SELF_CFG_G2H_CTB_SIZE_LEN		1u
>   
> +#define GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY     0x090B
> +#define GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_LEN     2u
> +
> +#define GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_KEY    0x090C
> +#define GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_LEN    2u
> +
>   /*
>    * Per context scheduling policy update keys.
>    */
> diff --git a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
> index dafb5b74e450..fd05215bcb53 100644
> --- a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
> +++ b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
> @@ -39,6 +39,10 @@ const char *xe_guc_klv_key_to_string(u16 key)
>   		return "group_scheduling_available";
>   	case GUC_KLV_GLOBAL_CFG_NUM_PAGING_ENGINE_INSTANCES_KEY:
>   		return "num_paging_engine_instances";
> +	case GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY:
> +		return "guc_log_buff_size";
> +	case GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY:
> +		return "guc_debug_capture_buff_size";
>   	/* VGT POLICY keys */
>   	case GUC_KLV_VGT_POLICY_SCHED_IF_IDLE_KEY:
>   		return "sched_if_idle";
> @@ -75,6 +79,10 @@ const char *xe_guc_klv_key_to_string(u16 key)
>   		return "sched_groups_exec_quantum";
>   	case GUC_KLV_VF_CFG_ENGINE_GROUP_PREEMPT_TIMEOUT_KEY:
>   		return "sched_groups_preempt_timeout";
> +	case GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY:
> +		return "guc_log_enable";
> +	case GUC_KLV_VF_CFG_DEBUG_STATE_CAPTURE_ENABLE_KEY:
> +		return "debug_state_capture_enable";
>   
>   	/* VF CFG threshold keys */
>   #define define_threshold_key_to_string_case(TAG, NAME, ...)	\

