Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A295E606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 12:40:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iewPoGnM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 647C410E510;
	Tue, 22 Dec 2026 12:40:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 59C5D10E510
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 12:40:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797943202; x=1829479202;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=7b4sqUjdfGpL9nIzeMqg3Xd1GvBZsz8Mq8DumWesO6A=;
 b=iewPoGnMJoYNLAfAhGeGohH2o/TAM1sYhlajZevDi3hgJ9x7av8NMcGi
 ZPA5e2afVXeWO1uBtoY4RQ5TDuAdiY1Vcy2Tf7rxOXSC9fREv8nOOiOU6
 eYO6TLtZPDbORfjuP9kIxfGd8Du+YNfgkPaWzTFX8vvHuo9XbPs1E3Lsb
 HjHhx/6IaGFOTYVppun4MZmATv0DTpSGGoZwPPj+Omnss34cBtuhCpjeo
 n64+8TwFbkK6nFh17W7vl3soXND2ieQl+RVTL9TiQi+w1NImcWtnqQZYu
 fWe+Hag5kGh75fAO7rZiYpLhHotim8k122bMRoijK7+uE/2dkipFYt8mc Q==;
X-CSE-ConnectionGUID: XgTr5tUxQqa64AUJJOimRA==
X-CSE-MsgGUID: KjlWep9ZS7W3fGfK8Of/dg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6935432"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6935432"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 04:40:01 -0800
X-CSE-ConnectionGUID: fHG/8SnJTPCQpc47HklOFw==
X-CSE-MsgGUID: pF9Oc3jaQX2qKc63FIqLuw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19287421"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 04:40:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:40:00 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 04:40:00 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.43) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:39:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j09fEC9sxNw8iiHhM6we9ZAuz2QDkf80eaTPmYNiX8hzjhcRU/G9+f/SQlnfiaMTAdvPEv0ZQgPGv0QrOUXHicxa8oFVfkDBzlnYq3/7sw2QqMbk/DzBrXqS2LFU+SGNNG9eYYtZLSOG+nKsxGxnStCpCQIhmatk7o8Knzz85+Ek4X/SFAeuvJ/t8gNRyVn4IabrmRu/rcar4LI6ZCKx2yZtyb3+ZA+7cePQuUOifTOv8FMNmgorV29F6WIksgtoEJVn6AhGg63kVBwOAzdXIN6Ij5nkUshvUk6qC1UIyKtz/nmgM2h8qH7N+fhGOnbonZLf1gDnDEWfMfD0N9a2NA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7b4sqUjdfGpL9nIzeMqg3Xd1GvBZsz8Mq8DumWesO6A=;
 b=f3FD2ih+mlm+nYv3qmDg8VKfRSo4MFc0PMz3lgrZE+ovRURHRcfhqvPPBNmBkTtZyfSWCWUOzd2WXjbVUGqXQxDYnzGHpTSYlBH+o/llHvPy89sAn7K5eU3GW0d1BnrAZIqHQDz4KKKZm+32cdoeAJYM3VSOJ5WYSm7OZvG5pLwZm+KxtvopRsCCJ1naX5JtG58niCTKCWb61hbQKPTGw8XTW9s4auMjbUWQTeIjujsrvWD2dhYZLV661aQyz7iVULioGKBsGOoCRImHyJOFjrXf3fNFnSbyrLy3aoBDIOQj+2J8roDCpaqpSViT3ObWfu6IqIzBR+gIEkThua8mNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB8502.namprd11.prod.outlook.com (2603:10b6:510:30c::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:39:57 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 12:39:57 +0000
Date: Tue, 22 Dec 2026 13:39:51 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <himal.prasad.ghimiray@intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, Matthew Brost
 <matthew.brost@intel.com>
Subject: Re: [PATCH 3/6] drm/xe/pf: Notify VFs about new bad pages in their
 LMEM
Message-ID: <20261222123951.irj2wnmwjh4bvzmg@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
 <20261221100005.980988-11-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221100005.980988-11-tejas.upadhyay@intel.com>
X-ClientProxiedBy: TL2P290CA0008.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::11) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB8502:EE_
X-MS-Office365-Filtering-Correlation-Id: 42b28fc4-faec-4c3f-1a61-08df6028af61
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|261026140227099003|10067099003|261028144727099003|261026121527099003|261102123227099003|4143699003|5023799004|11063799006|261009223027099003|56012099006|261022075727099003|261022113327099003|261022105027099003|261021121427099003|261021123027099003|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: lCEceAZS2cNYaGlhX10WbkqOsS3Wc/vt2V4lbFPsbp+95NTwHQ/js3PGmPzNqI7MkT+qUJmVxWY6Dubd11mrASVp7CZTj2UnfdnBmCDsngiZtubSezu/b2bxp1gkQRCTjelhqmGt5Vb7cuswvUIll/zDzzSSbi4MHTqcZu8JRUOILILNRUbX425ZGOWNzP1BzS5PbwzbDU2lDujEM+0SLxP8onrP8fCTwM/K2ovlVRByy+3eb26ZoK/lPuQJ/udnuRLqYh1IbyhUpcANJ6zEgr32H4yCldohlvBydrYUFG+fxbX/v5KDijj6C7aO22qpLaLeyqhSnkRGzDfAQhF28oOCo86iEfzqCWYZato5wmqy4+9xdCGyNA4rV8eZ2xpe6PxfBRg/yjzFFqNUjDD3lQ1luC37QKPMF10owGoiEf4zNw9c8OboTgI4QPzZZoIHaZPB6ZV5XxaYSgW/g06I3+TzdOnTIKxuodIp6sy3oSFVlAXz90+2Fbm1N8UqPD/uWt/4qLsICmnqPC7tDxwzTWnjd52Tb9IDfMUy/TvLkPmFmC4c882DJLndtGeI0PVkmMGAiZpTqNJsqswK/zHGcggKyZsAOcwWfztOXM4c/69OMMlr33FgPxiqrI9uocfgYF+J7DtGlUDfK5kiRWtOYwkS9iJdjQXnWtXcq1ZTosk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261026140227099003)(10067099003)(261028144727099003)(261026121527099003)(261102123227099003)(4143699003)(5023799004)(11063799006)(261009223027099003)(56012099006)(261022075727099003)(261022113327099003)(261022105027099003)(261021121427099003)(261021123027099003)(6133799003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Z1VuWUovQ2NVWTdXaFlya2FocENxdEJsMjBLN3IrY0RucVlURTRieExyancz?=
 =?utf-8?B?cHhkZlR1bDNpOFc4VFd4VUZlcWMwbTI5Y3YrUzJoOG1wMkxOaVlTSnZZYjha?=
 =?utf-8?B?dlEzb2hDKzVFdXFwS1JtbjZGT3hEU3JDKzhEWHh5MDU3SUpWQTlYL3p2TVU4?=
 =?utf-8?B?NnlvWE5CdU5KSWphOVhib1VhV01QYWtZY0piSmNQcFZTaGJkMEVDcEVycTVm?=
 =?utf-8?B?SGI5RGZJQ2pTNXV4V05qeVdyWU52M2FzcHoyc0JkRzRUQ3BTS0hJeStBb0x4?=
 =?utf-8?B?NnUxUG4rc1dxZUhNUU83ZEZOWk1ESUttTmhDUzduM0xPd1JkbHJsL1RNQ1ZX?=
 =?utf-8?B?bFlUMVdhT1lSenpRQVJrMEpRZ1ZNVExUZmJsMXdsUVhZcDl6eEZnMGNGZG14?=
 =?utf-8?B?NU1VN1FvemQ1TU5YQklhM1BiV0F6Q2NhZjRxSzVHYzkrQkpvWVhhR0g5Q1Qw?=
 =?utf-8?B?U1VTdXQ4MzhndU5uL3dYb2Q3dFFVSUxmQmdFbE42VEtPbjl0TFdyOUZyV1dE?=
 =?utf-8?B?Yjc4d1UrSVBpa3FqMkJVdE0rZEtlUnNja0dBM3JuZDd0WUJwMVlNT3dCbmhH?=
 =?utf-8?B?cVFEZkdZcmdyQnZEZmFIZ1hVZWp6RmxKeU1laUNqQTF4WThiVXpRbVVoYngw?=
 =?utf-8?B?N2VrdTlOV2V0SUxTbVc4V2ZRU2VGby9pYnp4ZUZzZTgzUjBrT2UzcEtoYmJD?=
 =?utf-8?B?dUFMSTJOL2xqRWltOWhVYk5WcTNMbnZuVTY0V2Q1dmhxK2wvZ08wQTlCMWI1?=
 =?utf-8?B?VEhSajN0eWhNcEJJMHVROUh6dE9qdXE3Yk9sTVZnUXdBQmd0NHRIbndDNk9u?=
 =?utf-8?B?bGdWSW11aGwvcUQ0UWE0dG1vVTNXQ3ZFd25NcVdKaGZnbVdBOEVjTTV1T2VC?=
 =?utf-8?B?WmF5NXc0djYzNlh0VEl3czNZaEwwdDRsMkI5WWtkK2ZvZHY4ZW5BQWtpZ0I1?=
 =?utf-8?B?TjBPY1kraEhLeG9wTEs3eTBzTzNXSXZSQzZlS2dKSTh0R0dPRWk0MFFaNWIv?=
 =?utf-8?B?WHJuL3V1Z3dkMU9WU0RIZEdQWEhySU1hL2tRaWRubUNObXV3aGg2MmhOTGpY?=
 =?utf-8?B?OXQwMjRia1VoWEVBd2FNbXZyazBOeTEweHdsUjVLeDByNHFPc0drdCtlOEtC?=
 =?utf-8?B?Ymh4OE1iQk9Gakx6M1h3QWVUK1lYaG91cWdGNTJOalJNelNjZHVtQlF2dHFs?=
 =?utf-8?B?OFFRcGgxbWN1aGxHL0VTaW5JYkZHTjZLak4xcUNpQXNXeGpmdVBTN1lrNXNO?=
 =?utf-8?B?cVdaUzVJRmVCK1daV2FEWUdySXc1azdYOGYvRHIzTG9Yd2RobEtpYTdHOE5k?=
 =?utf-8?B?NWJDZ01SNkhQWUx2dU8zMXBkWTR5ZVB2czJOOFZsZWdjRkRCREdMcVNuYmpk?=
 =?utf-8?B?b2xCQWlpNWd4TklVeDhKVGE1UFRsMDZlYU5TWGMyYzdQNUIyajJOZzNNYmZj?=
 =?utf-8?B?L0g3cUtLRWJqYXIreE5DbEpMWWozTXF4NHVwSGZJVG0zWEpGMjlqTnBtU3B6?=
 =?utf-8?B?MnFNNkFJWHZUL042eFpVZ2xsNUlpRTMxNjgrakVoclBVa0RxamxzSUpodEp5?=
 =?utf-8?B?b1dCUUJxLzdTaGVqeExrYlV2d2F0cHRLMktiOHdRR1pGR3MzTGVWOUVrRmI1?=
 =?utf-8?B?RUNkYXR3eU9QK0gwckY2eHFMSzlJcnFWc2g0eW94cko5SXMwK20zV0FVak8v?=
 =?utf-8?B?VDZqV0RqRTh4amdSVDltNmV5dHg5L1Riek4zSmN0dEY1T2Z1dEJPYU5lektZ?=
 =?utf-8?B?Z2o2K1RNSnhxN1FFZHVJZmRpZjZORVVoNGp2VGxBSkJzL1VFbWVDK2JEd3lx?=
 =?utf-8?B?eFQ4TjNZbzRtRHM5b3JoRmozN0I5cG9jWHI3c0p0ek4yT2FmQVJCTGNRdjBs?=
 =?utf-8?B?V0lOSTJLLzNDK3Nrdmg1VXRNVXdvcVZXVHJVVjJVWFlhemgyNUxWUmF5TXRx?=
 =?utf-8?B?Y0lBNzl5YWlIZ3psT3JvWjRtcDNESnEwenFuMnl2NHRVTWxlbWk0dDY0VWh6?=
 =?utf-8?B?b1Q2MEtpb0IvMExWZVpBaUowdnBrS3BQYVFvQ3VnQmFKRWRQUFhzd1pvUU9I?=
 =?utf-8?B?MENqSGg2TzNKamdRcGVxUHhUbElXYmVuZWNZV2IzOTQ2d0pQTlhQMjNLK1ox?=
 =?utf-8?B?OEJtdGcveXgvMEJMV1RZZHYvdGVrTGpUbnBUelo2WFhwTDQwNS9wUUhTMzV4?=
 =?utf-8?B?azJCeHl6VnJoYTZlRXF5dXN6Znl0aTI4ZG1WU1FQNElyRWpzNU1hTUxHM0Y2?=
 =?utf-8?B?bFRiSUNkaklVRThyNzlWd0JiWGJUVjlRYWdOQWtXL3AwNytNZkQya3YwMC9p?=
 =?utf-8?B?Ulk4blIxT0Jpa3JkbTVVelJNUkFqSlNUU2VNR0dsOTdjbFBjV0dqRFVicFRu?=
 =?utf-8?Q?RWbifJuUAITAdAvg=3D?=
X-Exchange-RoutingPolicyChecked: hisYmf6hmXBv79NALDPOff6vUp2s9CH+85cCNU5OgX28ZSwK5GgIrHhm4TAugov2NkdL1zjGkQQbMemXFYSusuHVhyrLpiIrvq2oJlVnq8q7qj93YJG0SRN2jXGKrvpV2nExr4xh3E7Vdh+KtG8BpJ/gJXicIH55Na3pFYXVoIrk5Ry9mXTxRHXYBCD6m1ftPFbJPF1JYTg9j5zgEsFeuupCDhNJ2UssMcRBUfx/ldR1Rl2DAqoAyhiiQhE9hIDDh6DFc7p91H8WwZzD6h4WJaqVvr9SH/VciQZG37NndPbh8Wbdjolq18zHab8MDY2y0mPyEFavrIKOJocgmsXaog==
X-MS-Exchange-CrossTenant-Network-Message-Id: 42b28fc4-faec-4c3f-1a61-08df6028af61
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:39:56.9706 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xhi96OUVtGlrw6CgeFy5Kw+xy2IH4AcGLXvsNDbLlbALbKBMclk6bjKQGWz0lLSlGwnYJg1xopuv2MATbF2EbD/K+0UaeUKC1+evFonz+zU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8502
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tejas Upadhyay <tejas.upadhyay@intel.com> wrote on pon [2026-gru-21 15:30:08 +0530]:
> VF2PF_QUERY_BAD_PAGES only lets a VF learn about bad pages when it
> initializes. A page that goes bad while the VF is running stays in use
> by the VF until its next probe, reset or FLR.
> 
> Push newly recorded bad pages to the owning VF with PF2VF_OFFLINE_PAGE
> and the RESERVE flag, from a worker outside of the RAS path, and record
> the immediate status the VF replies with. Only VFs that negotiated ABI
> 1.1 are notified; others pick the page up from VF2PF_QUERY_BAD_PAGES on
> their next init. If the notification fails, it is retried on the next
> new bad page.
> 
> Also handle VF2PF_PAGE_OFFLINE_DONE, which requires the PF to dispatch
> relay events coming from VFs. The VF sends it when a pending page is
> finally retired or failed, and at init when a page obtained with
> VF2PF_QUERY_BAD_PAGES can't be retired. The event shall be relayed by the
> primary GuC of the tile, and a page is matched by the VF, that tile and
> the VF PFN. Only a pending page can become retired, while any page can
> fail; pages are considered retired unless the VF reports otherwise.
> 
> The status reported by the VF is RAS telemetry only; the PF takes no
> policy decision based on it, as the VF is not trusted.
> 
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   2 +
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 200 +++++++++++++++++-
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |   3 +
>  .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |   4 +
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c   |  36 ++++
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h   |   9 +
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   2 +
>  drivers/gpu/drm/xe/xe_guc_relay.c             |   2 +
>  8 files changed, 256 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> index 4652cb51d8df..ba5b00cb2176 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> @@ -63,6 +63,8 @@ static void pf_fini_workers(struct xe_gt *gt)
>  		/* release an rpm reference taken on the worker's behalf */
>  		xe_pm_runtime_put(gt_to_xe(gt));
>  	}
> +
> +	xe_gt_sriov_pf_bad_pages_stop(gt);
>  }
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> index 1fc0212ab803..3ba129532be2 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> @@ -3,10 +3,13 @@
>   * Copyright © 2026 Intel Corporation
>   */
>  
> +#include <linux/bitfield.h>
>  #include <linux/slab.h>
>  
>  #include <drm/drm_managed.h>
>  
> +#include "abi/guc_relay_actions_abi.h"
> +
>  #include "xe_bo.h"
>  #include "xe_device.h"
>  #include "xe_gt.h"
> @@ -14,7 +17,24 @@
>  #include "xe_gt_sriov_pf_config.h"
>  #include "xe_gt_sriov_pf_helpers.h"
>  #include "xe_gt_sriov_printk.h"
> +#include "xe_guc_relay.h"
> +#include "xe_pm.h"
>  #include "xe_res_cursor.h"
> +#include "xe_sriov_pf_service.h"
> +
> +static const char *status_to_string(u32 status)
> +{
> +	switch (status) {
> +	case GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED:
> +		return "retired";
> +	case GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING:
> +		return "pending";
> +	case GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED:
> +		return "failed";
> +	default:
> +		return "<invalid>";
> +	}
> +}
>  
>  static struct list_head *pf_bad_pages_list(struct xe_gt *gt, unsigned int vfid)
>  {
> @@ -82,6 +102,7 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
>  	}
>  
>  	list_add_tail(&new->link, pf_bad_pages_list(gt, vfid));
> +	new->status = GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
>  	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);

Wouldn't setting status to RETIRED right away be a bit misleading before
the VF actually knows about the page? For example, if no VF driver is
running yet, or it only negotiated ABI 1.0, or notifying the VF fails
with a timeout, nobody has retired that page, yet PF telemetry (in patch
6/6) would already report it as RETIRED. Maybe starting with PENDING
until a VF with ABI 1.1 replies or queries the list would reflect the
actual state better?


>  
>  	return 0;
> @@ -117,10 +138,14 @@ int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
>  	scoped_guard(mutex, xe_gt_sriov_pf_master_mutex(gt))
>  		err = pf_add_bad_page(gt, bo, addr, new);
>  
> -	if (err)
> +	if (err) {
>  		kfree(new);
> +		return err;
> +	}
>  
> -	return err;
> +	queue_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_pages);
> +
> +	return 0;
>  }
>  
>  /**
> @@ -181,6 +206,164 @@ int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
>  	return count;
>  }
>  
> +/* Return: page status reported by the VF or a negative error code on failure. */
> +static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn)
> +{
> +	u32 request[PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN];
> +	u32 response[PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN];
> +	u32 status;
> +	int ret;
> +
> +	/* VF is not running or doesn't support it, it will query us at init */
> +	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), vfid, 1, 1))
> +		return -ENODEV;
> +
> +	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
> +		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +				GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE) |
> +		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS,
> +				PF2VF_OFFLINE_PAGE_FLAG_RESERVE);
> +	request[1] = FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, vf_pfn);
> +
> +	ret = xe_guc_relay_send_to_vf(&gt->uc.guc.relay, vfid,
> +				      request, ARRAY_SIZE(request),
> +				      response, ARRAY_SIZE(response));
> +	if (ret < 0)
> +		return ret;
> +	if (ret != PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN)
> +		return -EPROTO;
> +
> +	status = FIELD_GET(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, response[0]);
> +	if (status > GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED)
> +		return -EPROTO;
> +
> +	return status;
> +}
> +
> +static bool pf_next_to_notify(struct xe_gt *gt, unsigned int vfid, u32 *vf_pfn)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
> +		if (!page->notified) {
> +			*vf_pfn = page->vf_pfn;
> +			return true;
> +		}
> +	}
> +
> +	return false;
> +}
> +
> +static void pf_mark_notified(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn, int status)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	/* the VF LMEM might have been released in the meantime */
> +	page = pf_find_bad_page(gt, vfid, vf_pfn);
> +	if (!page)
> +		return;
> +
> +	page->notified = true;
> +	if (status >= 0)
> +		page->status = status;
> +}
> +
> +static void pf_notify_vf(struct xe_gt *gt, unsigned int vfid)
> +{
> +	u32 vf_pfn;
> +	int ret;
> +
> +	while (pf_next_to_notify(gt, vfid, &vf_pfn)) {
> +		ret = pf_send_offline_page(gt, vfid, vf_pfn);
> +		if (ret < 0 && ret != -ENODEV) {
> +			/* retried on the next bad page, or queried by the VF at its next init */
> +			xe_gt_sriov_dbg(gt, "Failed to notify VF%u about bad page %#x (%pe)\n",
> +					vfid, vf_pfn, ERR_PTR(ret));
> +			return;
> +		}
> +
> +		pf_mark_notified(gt, vfid, vf_pfn, ret);
> +		if (ret >= 0)
> +			xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
> +					 vfid, vf_pfn, status_to_string(ret));
> +	}
> +}

Two things I was wondering about here:

1. If pf_send_offline_page() hits a transient failure (like -ETIME or
-ECANCELED during a GT reset), returning right away skips any other
unnotified pages for this VF, and nothing will re-trigger the worker
until another error happens - which might not happen at all while
the VF keeps running and using that bad page. Would it make sense to use
a delayed work to retry on transient send errors?

2. Since the master mutex is dropped between pf_next_to_notify() and
pf_send_offline_page(), could the VF LMEM be reprovisioned in that
window so we end up sending an old vf_pfn from the previous LMEM BO to
the newly provisioned VF?


> +
> +static void pf_bad_pages_notify_func(struct work_struct *w)
> +{
> +	struct xe_gt *gt = container_of(w, typeof(*gt), sriov.pf.workers.bad_pages);
> +	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
> +
> +	guard(xe_pm_runtime)(gt_to_xe(gt));
> +
> +	for (n = 1; n <= totalvfs; n++)
> +		pf_notify_vf(gt, n);
> +}
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_process_done() - Handle VF2PF_PAGE_OFFLINE_DONE.
> + * @gt: the &xe_gt that received the event
> + * @origin: VF number that sent the event
> + * @msg: event message
> + * @msg_len: length of the event message (in dwords)
> + *
> + * The event shall be relayed by the primary GuC of the tile. Only a pending
> + * page can become retired, while any page can fail. The reported status is
> + * used for telemetry only, as the VF is not trusted.
> + *
> + * This function can only be called on PF.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
> +					  const u32 *msg, u32 msg_len)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +	u32 status, vf_pfn;
> +
> +	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), origin, 1, 1))
> +		return -EACCES;
> +
> +	if (unlikely(!xe_gt_is_main_type(gt)))
> +		return -EPROTO;


Should we also check IS_DGFX() / xe_device_has_vram_page_offline() here
and return -EOPNOTSUPP, similar to the VF handler?


> +
> +	if (unlikely(msg_len > VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN))
> +		return -EMSGSIZE;
> +	if (unlikely(msg_len < VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN))
> +		return -EPROTO;
> +
> +	status = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS, msg[0]);
> +	vf_pfn = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_VF_PFN, msg[1]);
> +
> +	if (status != GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED &&
> +	    status != GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED)
> +		return -EINVAL;


Wouldn't -EPROTO be more consistent with the other relay handlers here
when the message carries an invalid field value?



> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	page = pf_find_bad_page(gt, origin, vf_pfn);
> +	if (!page) {
> +		xe_gt_sriov_dbg(gt, "VF%u reported unknown bad page %#x\n",
> +				origin, vf_pfn);
> +		return 0;
> +	}
> +
> +	if (status == GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED &&
> +	    page->status != GUC_RELAY_OFFLINE_PAGE_STATUS_PENDING)
> +		return 0;
> +
> +	page->status = status;
> +	xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
> +			 origin, vf_pfn, status_to_string(status));
> +
> +	return 0;
> +}
> +
>  static void pf_bad_pages_fini(struct drm_device *drm, void *arg)
>  {
>  	struct xe_gt *gt = arg;
> @@ -207,5 +390,18 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
>  	for (n = 1; n <= totalvfs; n++)
>  		INIT_LIST_HEAD(pf_bad_pages_list(gt, n));
>  
> +	INIT_WORK(&gt->sriov.pf.workers.bad_pages, pf_bad_pages_notify_func);
> +
>  	return drmm_add_action_or_reset(&gt_to_xe(gt)->drm, pf_bad_pages_fini, gt);
>  }
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_stop() - Stop notifying VFs about new bad pages.
> + * @gt: the &xe_gt
> + *
> + * This function can only be called on PF.
> + */
> +void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt)
> +{
> +	disable_work_sync(&gt->sriov.pf.workers.bad_pages);
> +}


It looks like pf_fini_workers() is only registered via devm in
pf_init_late() at the end of xe_gt_init(), whereas
xe_gt_sriov_pf_bad_pages_init() and xe_ras_init() run earlier during
probe. If probe fails before pf_init_late() is reached, could
pf_bad_pages_fini() end up freeing the list while this worker is still
queued or running?

Maybe calling xe_gt_sriov_pf_bad_pages_stop() at the beginning of
pf_bad_pages_fini() as well (and checking if we also need to pause/flush
the worker around suspend and early device remove before PM/GuC
teardown) would be safer?

Thanks,
Piotr


> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> index 56cfe6c8194a..b811d2feb40b 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> @@ -14,10 +14,13 @@ struct xe_gt;
>  
>  #ifdef CONFIG_PCI_IOV
>  int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
> +void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt);
>  int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr);
>  void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid);
>  int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
>  				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
> +int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
> +					  const u32 *msg, u32 msg_len);
>  #else
>  static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
>  {
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> index e799e0e99ef3..10cb4ce5aa39 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> @@ -20,6 +20,10 @@ struct xe_gt_sriov_pf_bad_page {
>  	struct list_head link;
>  	/** @vf_pfn: 4K page number within the VF's LMEM on this tile */
>  	u32 vf_pfn;
> +	/** @status: last status reported by the VF (see GUC_RELAY_OFFLINE_PAGE_STATUS) */
> +	u32 status;
> +	/** @notified: the VF was notified or will learn about the page at its init */
> +	bool notified;
>  };
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> index f9e9ffd3e7b5..efb25cd0fa4d 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> @@ -13,6 +13,7 @@
>  #include "xe_assert.h"
>  #include "xe_gt.h"
>  #include "xe_mmio.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
>  #include "xe_gt_sriov_printk.h"
>  #include "xe_gt_sriov_pf_config.h"
>  #include "xe_gt_sriov_pf_service.h"
> @@ -450,6 +451,41 @@ int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
>  	return ret;
>  }
>  
> +/**
> + * xe_gt_sriov_pf_service_process_event - Service GT level SR-IOV event message from the VF.
> + * @gt: the &xe_gt that provides the service
> + * @origin: VF number that sent the event
> + * @msg: event message
> + * @msg_len: length of the event message (in dwords)
> + *
> + * This function processes `Relay Message`_ event from the VF.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_service_process_event(struct xe_gt *gt, u32 origin,
> +					 const u32 *msg, u32 msg_len)
> +{
> +	u32 action;
> +	int ret;
> +
> +	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) == GUC_HXG_TYPE_EVENT);
> +
> +	action = FIELD_GET(GUC_HXG_EVENT_MSG_0_ACTION, msg[0]);
> +	xe_gt_sriov_dbg_verbose(gt, "service event %#x from VF%u\n", action, origin);
> +
> +	switch (action) {
> +	case GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE:
> +		ret = xe_gt_sriov_pf_bad_pages_process_done(gt, origin, msg, msg_len);
> +		break;
> +	default:
> +		ret = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return ret;
> +}
> +
>  /**
>   * xe_gt_sriov_pf_service_print_runtime - Print PF runtime data shared with VFs.
>   * @gt: the &xe_gt
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h
> index 10b02c9b651c..394dc42075b6 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h
> @@ -21,6 +21,8 @@ int xe_gt_sriov_pf_service_print_runtime(struct xe_gt *gt, struct drm_printer *p
>  int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
>  					   const u32 *msg, u32 msg_len,
>  					   u32 *response, u32 resp_size);
> +int xe_gt_sriov_pf_service_process_event(struct xe_gt *gt, u32 origin,
> +					 const u32 *msg, u32 msg_len);
>  #else
>  static inline int
>  xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
> @@ -29,6 +31,13 @@ xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
>  {
>  	return -EPROTO;
>  }
> +
> +static inline int
> +xe_gt_sriov_pf_service_process_event(struct xe_gt *gt, u32 origin,
> +				     const u32 *msg, u32 msg_len)
> +{
> +	return -EPROTO;
> +}
>  #endif
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> index a0b0e7f9a6ef..49fcad439ff2 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> @@ -45,6 +45,8 @@ struct xe_gt_sriov_metadata {
>  struct xe_gt_sriov_pf_workers {
>  	/** @restart: worker that executes actions post GT reset */
>  	struct work_struct restart;
> +	/** @bad_pages: worker that notifies VFs about new bad pages in their LMEM */
> +	struct work_struct bad_pages;
>  };
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index d09c110356c4..cf7ea72f7797 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -707,6 +707,8 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
>  			ret = xe_gt_sriov_vf_service_process_request(gt, msg, len, response, size);
>  		else
>  			ret = -EOPNOTSUPP;
> +	} else if (type == GUC_HXG_TYPE_EVENT && IS_SRIOV_PF(relay_to_xe(relay))) {
> +		ret = xe_gt_sriov_pf_service_process_event(gt, origin, msg, len);
>  	} else {
>  		ret = -EOPNOTSUPP;
>  	}
> -- 
> 2.52.0
> 

-- 
