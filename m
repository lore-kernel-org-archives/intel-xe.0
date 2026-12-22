Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84D7F606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 10:25:42 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WBsApVrN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48BF510EAD1;
	Tue, 22 Dec 2026 10:25:37 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6420510EAD1
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 10:25:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797935132; x=1829471132;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Z0aLfux6yF9wpmZylhDe47gU30Yn9Ri63F7ogjyIULA=;
 b=WBsApVrN6bDGF9rWUDUjrnEgLhwYEV5xkqrLeDlZahGex5QNw8j/kLH6
 b1F6ZHpbZ9yjAO1Vo2cL2DATEyW07u1dwM8sDoxOLdrWEeouXcZnHTDpJ
 MSFfr2WI1L2eR77oDo3E1kNqSiFIJwGzoraKAaKPTPWZISqwwKKzpzsce
 AecVNRRwCHO0CwV0kPMxI/h+kOEIWXgMsGRAwFhi548Ag7svYw1k8read
 9Nr6D1nUF9JyzZXPkdqX1XfGkGNPkLFsd4smPNweucaEeEZnWoI7JvLWw
 sxtfM25IIgfilP7PsF7YXxHgFoU99bKXzvWXZlLkL5ibYXdLD6PhcaV/w A==;
X-CSE-ConnectionGUID: ezTfb4A1TvmdpChSLPaG2g==
X-CSE-MsgGUID: MwqkVjw0RwOtiEmPonOGUA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6921743"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6921743"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:25:32 -0800
X-CSE-ConnectionGUID: OZ0ccAAhRpmwtZJ/dcqv+A==
X-CSE-MsgGUID: m5hpdgOySEGEEXj8J4HzIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19558060"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:25:03 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:25:02 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:25:02 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.35) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:25:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=y97EXP4PvWJrkvM8dkhLfNzOw96wrcwWS1GwgtaHLqMyGeYMfZvFCHqaC7DNfVGrcR8DJNOpnsP0e+PPYVtxntAOWDjHvUxZa8GFgp8US6DqMFXg4iYE/85DVT7BagkQR2GWD+YdKS3OYZ1WNTOqr72sbI+xNrCmX8fTVdPCFrfmh+J+LeokvJ1HUdsZS4E54hGUaaTkS/XLKm2yK5RgedwA9do5Xn89PYwTQSsKiEK4smCeme+TfqWB7EcFygWki0vHoxzTrMxhbxsSj/3Xxj+9Z0TRS0nCF9CepUKOPT3C9lWQJCBVK5VzqWrQJ0xcCWCVRR9cNydxFNTXCNxTxA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z0aLfux6yF9wpmZylhDe47gU30Yn9Ri63F7ogjyIULA=;
 b=VZxEVbx078aI6O67oEAgvRcNMOYvFQ1mhaFgARffO+ijDLB9Oy2KxydaefClNMEpFm7/1Tm15kgRJ2iR40MMHqx6PA3gGLeOkjyzLAh6zQYg0mXPlhs+K2uDnyQZc6ciYOTZQHZDSqlD5LC/mYARHvG+5w1TZsWDUPhoKMmf0fGPmuKVnwiXeDrqFymjZHOWCMWdt0PQu0xMMBlfO4JTSezUR7le3l/asnEpuays5grJKOcjczkLPH8SU1ERM7hYZIrL41XuqwigRo+2hChhs6m+QtE4yQZ6XlbksGLaIRz4Oh5mQK/Q/JaunY+DmngvqaPvloule3ZNusGo23j3YA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by DS0PR11MB8163.namprd11.prod.outlook.com (2603:10b6:8:165::22) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 10:24:58 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 10:24:57 +0000
Message-ID: <aa1bfced-b365-47bd-b310-8bb17593d59d@intel.com>
Date: Tue, 22 Dec 2026 11:24:53 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 03/13] drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay
 action definitions
To: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-4-lukasz.laguna@intel.com>
 <SJ5PPF33E90C8BE21037EEDB15F2AB5BF508158A@SJ5PPF33E90C8BE.namprd11.prod.outlook.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <SJ5PPF33E90C8BE21037EEDB15F2AB5BF508158A@SJ5PPF33E90C8BE.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2PEPF000008AE.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::656) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|DS0PR11MB8163:EE_
X-MS-Office365-Filtering-Correlation-Id: 257b4b2e-0485-45dd-1f3a-08df6015d3dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|6133799003|10067099003|22082099003|261009223027099003|18002099003|261028144727099003|261022105027099003|261021123027099003|261022075727099003|261026140227099003|261021121427099003|261026121527099003|4143699003|11063799006|56012099006|261102123227099003|260925022911599003|260925021911599003|260925021311599003;
X-Microsoft-Antispam-Message-Info: /j72TD/nwEKDM1DJNixOYwHhjAu2UAf5HkKEOI8FP+OzjBi+OHiCkNE52gTSdQKjnuj0rOMR4LVJHV17X2227QHtVZHJaFFP9Vgam8hJepEaQ2EDYN+XVmHHuGyZQNmAQNlTQHYIBPUP3xXS5ZvlKfl8fyldLW/k5vf7trSUzM7fhCC8JE2nB0G8YgLAMSHPgo1HJkKna1F9gy2yeqxIQjrNOex5gokIlGtWwURb4B14zTbPy+AUPJJ9/9sqhMEBFXb/FgjMuGVnqahrkHOST0KSTiws1UvxYNQqS//Dg64DNMvW1e+a1uuXIU/64culSfvNpXlw6tT9F6NOWEXpkyURlHRakzIE/7eME/4ulgf3qT+yVnUr21bhnncCQ4BQUmve4YnDC7z7vF7H5Up4OufKzxRFxpLwE737QBqQi/EM9OQTG4y/j7xecih9d8yi62Obn2D0aVxehRkVubPu/kTsBJFh/HSfFPRNqqstiaPQxwrQyGVqkfN24WnkK4oowuD2uHwJazQmufvicMycdeTW7jYUnukS3DYVOQ3fpVoFb6KfEJ+bzEAFYq+Qeg6OmcBw64rfTpeJ4cdxuTmn4WZaRP7xFdqlOi/3mfd0miptCHR99nCNMcBKrWvdWgJkFgDdQi/ONV/I9ARGI+9iwEvqiDVmGoDbA8ffGftkddI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(6133799003)(10067099003)(22082099003)(261009223027099003)(18002099003)(261028144727099003)(261022105027099003)(261021123027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261026121527099003)(4143699003)(11063799006)(56012099006)(261102123227099003)(260925022911599003)(260925021911599003)(260925021311599003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Tmg5ajhRb2F1eXlrWHYweWcvMGpMbzlFbkxNVGIxbC83ajdOQ1pVbGhtdUJ2?=
 =?utf-8?B?cjUxU2d5V0xhWGxpWDg0WHFvUENnRnMzWmdHbnRTK25Eek5aVXVQUlVwZ1BF?=
 =?utf-8?B?eklKSHR2Y3lZby9SVEJLOStVUU9ZemRRcSsvb2REU3NOZnNObjdiNHJVS1BC?=
 =?utf-8?B?bkNDd21hSERiZVRKMEVVNmhHWnprVGNNNE9pbTNQZ0FrS3k2RWJ4b0t2NmNt?=
 =?utf-8?B?cEtlb3R0U0ttUVZWanJ2ejk3VTdjUFRKODI2dkQ2ekNCaXl5b1FqQmdDNFhR?=
 =?utf-8?B?YnZqVFR4cTI0eU1FL05ZVHJRRGg0WW0va0F5bE90cjFkWjNDNUo5QmtWeStu?=
 =?utf-8?B?SEN0dHd5c3VTeVZRWFpDWFJxbUJMcnpSeHduWE5JZjBqU3R2MVFFc204UllI?=
 =?utf-8?B?SG5uN2dFVUllc3RSMjIydytZSnRWcE4yQUZnYjF6VGo5NjZnbnhzZ1gwbmk5?=
 =?utf-8?B?bmtzbDg1K2FWUHU3dXVYYXNNRklSQk5lY040T2hmTFh2VkozQUlaeHFJdmhn?=
 =?utf-8?B?MXlheUl2UkNteDZTU0N5MUxsOFVNSUw1WFB2YmgxYkwrelBvOXFIR2M2TnpX?=
 =?utf-8?B?cU13OW80dFl5bUUzajErMDd0VFZHVzJneDF2Skx1bXNYWDdXN3BUR3lXVFpa?=
 =?utf-8?B?SzhNRW45MjdNaUZ5SjArTzRKSVlMdXdiK0hXRHF6dXF2WjlLcWhha0RtTmNG?=
 =?utf-8?B?RjhYZFdZZ3EwVlU3Q1BKbmQwR29FYmN0Z01qYUJZWTdKOWVXSU03RkFNZ1lQ?=
 =?utf-8?B?dk1tcjhtbXNUYzNUanE4enFzSDQzVGtEb04zbXdLNElwc1VZNzdpRGErMnNM?=
 =?utf-8?B?SEJTOXp3NzJCR2k2ZmNRbDd5dU9DMW04YTdpMU00bGxwcldYbVJqSVk1LzZz?=
 =?utf-8?B?TU1lay9hQ1dQM3ZUbEtYbnpTcElFSkpOUXY4Uy8xZVc1WWpQbEpYM2RwVGNq?=
 =?utf-8?B?RHQxcnNGTERSYWdVbXNsVC9mV0JLVVBpZWxsRGI2UDVxS1laUXRUSEFyNldN?=
 =?utf-8?B?NWFtd09PVFZsNnJkTk5ZMlVsc295cTRuVVd0WkREOEJGT2tGZE04Qit3eWFa?=
 =?utf-8?B?ZnBNMk1RbG83VGN6NXBVMUMvSUE5NWxwRDhLNENDaHZVa3F6ajU3dVVHQktZ?=
 =?utf-8?B?RE1FTmZJSTlWVWxMMzY5dHVmaHY2dkplZVMzUHRVVUV1VEZnV1J2MHJRazV6?=
 =?utf-8?B?aXpvRnJmNmo3dnNrYWFJaDR2ZUpjOEI1ODAvMkVsYm84ZzZRNTRKdFR4aEJP?=
 =?utf-8?B?WGdWcGt4bHMwSjZXSW40QzgzdVpVSHpIS2NpcDBLR01PQUFuZ3BjN09mclVj?=
 =?utf-8?B?eWl0MVFNaExOS01qeEtxcnRUNVIxQjQ1RG1jcjJ1N2pnWXZ1TCtXd2NXOXpB?=
 =?utf-8?B?VjEzeUljd0Q2L1VHR3loaDNrOFowRnQrNVFmeGMyMHJINmpsalFQWmJCYXdy?=
 =?utf-8?B?Z3lRNzY5UkFEZ0d4bzNFMGtVOXpPNVQzU2h4MzVKVDhGcHFRc2NTVXFkMlZ3?=
 =?utf-8?B?OGUyRXVENU5pKzgzbkNqOGR4MFoweGxFNEFVcnFJSFp4bXhMcElXZ3htTzdy?=
 =?utf-8?B?dkp4ZXFYQnZKTlAvby9zSHpBcmVBUDVIK09PN0tnTngvTG9wb04yWnVwRDUv?=
 =?utf-8?B?R1JFWWloTEpNWElodFNEdFlBaHAvMk1VOTNaVFB2eGYwcVJaMzc0TU8ySXpm?=
 =?utf-8?B?MFBIcnY2aDZrQmhsNzdaR2FBejc4QStMZS81TWhnZzBVOStsdFg2UllwVUxU?=
 =?utf-8?B?QzY3bllDQ25XMiswN2ZHR1E5WTAvMDZ2cmpMN2hJSVoyYmJnZlltbStXT3Br?=
 =?utf-8?B?a1Z4L3o5OFptbGVZSk44UGUvZE9vWVZFeFAvZHBmYjZQZWtzRjdRUEdBRS9k?=
 =?utf-8?B?RFJxUWxRYUExRERQbmx1dTlmYklGN0FGRmtOQVBNVS83di96cGpNSkxtSzI0?=
 =?utf-8?B?R0V2b1k5bzIxUkc1dUtJRmNoelZzQnBpMWVZN3pIR3lHaUdIMWhjck1HV1pO?=
 =?utf-8?B?NXZtOUI2TGo2TXVlT25vNThKU1VaQ2UzWnZ2dnIrdjM5Y1kvT2dXd0ZTaUsx?=
 =?utf-8?B?NENXYXRsQkpOZlovc201dHZhZFlCM3BYaWxVSURqQVhXc2JZazlGTU9lZ0Nm?=
 =?utf-8?B?TTRWcTRNbzBwM0toREc0bThQUzZmdE51eDI3OUdQWG1BVEFLb3RYU3M2Skdz?=
 =?utf-8?B?ZHZEcUU5d1hhemt2WkZOV0dPbnFsSk9HTUJJYlFkeTNHL1NJNUdLQzU0QVdG?=
 =?utf-8?B?YVVHR1dURVVoSHlvMkFMWGI4ZVZZb0oxUllRcHRtdGtYdGFkMXVqTzUyYzN2?=
 =?utf-8?B?SFNtRjVzQm0vNGl4WERLWUJzRkMxMEFrUzdCelJhVDRQVDI1M3J6UT09?=
X-Exchange-RoutingPolicyChecked: OCU4x41nMLoAmJ4FlAmMZt4Lighxnjci0OW+M0IAxUSXUG3G+FWUnUs2LbRk+HLHeSrrBwfcCa0rqj/KmQKjOD7pVp4yI1nBFo8cNW1kzsww8J2gRxkBPQtDRiMviKvSyr0oeWxjAHT0Kbw6M3VBLjGkZVTnkEgmXEM+XQvFJfOCC6jZFr7K9zHci6yp5CwmBwM2HELZX+WI+fDhhPL/+zXRCu9C56fE7JmOZY6pFXTbWvQoBRcOLhMfl3x/lYmWFwluCuAozFPQFfmG17DiAdwKF68PHt5NzXi+TG+fwya1BTsEHGinFpIgo/ypXzdrEG9jqmbvFQYF3osnjHAGHg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 257b4b2e-0485-45dd-1f3a-08df6015d3dd
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 10:24:57.6857 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yLFF6FlV4QEbNz1rkmdEBkwAD4swjgH0XzJ3TY+xWvibssu/hlh1w8WCSH42BmCLMJMn6PQJdLDFeL68813ejw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8163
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/22/2026 05:26, Upadhyay, Tejas wrote:
>
>> -----Original Message-----
>> From: Laguna, Lukasz <lukasz.laguna@intel.com>
>> Sent: 22 December 2026 01:45
>> To: intel-xe@lists.freedesktop.org
>> Cc: Piorkowski, Piotr <piotr.piorkowski@intel.com>; Upadhyay, Tejas
>> <tejas.upadhyay@intel.com>; Laguna, Lukasz <lukasz.laguna@intel.com>
>> Subject: [PATCH v4 03/13] drm/xe/guc: Add VF2PF_QUERY_BAD_PAGES relay
>> action definitions
>>
>> Add the VF2PF_QUERY_BAD_PAGES relay request, available from VF/PF ABI
>> version 1.1, which allows the VF to query the PF for bad pages within its
>> provisioned LMEM range.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
>> Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
>> ---
>> v2: Change subject prefix from drm/xe/abi to drm/xe/guc (Piotr)
>>      Drop TILE field (Piotr)
>> v3: Clarify that the message shall be relayed by the primary GuC (Piotr)
>>      Document the reply when PF doesn't track bad pages
>> ---
>>   .../gpu/drm/xe/abi/guc_relay_actions_abi.h    | 87 +++++++++++++++++++
>>   1 file changed, 87 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
>> b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
>> index 6c2834613081..add68a281ca5 100644
>> --- a/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
>> +++ b/drivers/gpu/drm/xe/abi/guc_relay_actions_abi.h
>> @@ -34,6 +34,10 @@
>>    *
>>    *  * `VF2PF_HANDSHAKE`_
>>    *  * `VF2PF_QUERY_RUNTIME`_
>> + *
>> + * The following actions are supported from VF/PF ABI version 1.1:
>> + *
>> + *  * `VF2PF_QUERY_BAD_PAGES`_
>>    */
>>
>>   /**
>> @@ -174,6 +178,89 @@
>>   #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_OFFSETx
>> 	GUC_HXG_RESPONSE_MSG_n_DATAn
>>   #define VF2PF_QUERY_RUNTIME_RESPONSE_DATAn_REG_VALUEx
>> 	GUC_HXG_RESPONSE_MSG_n_DATAn
>>
>> +/**
>> + * DOC: VF2PF_QUERY_BAD_PAGES
>> + *
>> + * This `Relay Message`_ is used by the VF to query bad pages within
>> +its
>> + * assigned LMEM range.
>> + *
>> + * Bad pages are LMEM pages that were found to be faulty and shall not be
>> used.
>> + * The PF driver owns the information about all bad pages and, for the
>> +LMEM
>> + * range provisioned to the VF, reports them as 0-based page offsets
>> +@VF_PFN
>> + * within that range, so the VF driver can avoid allocating those pages.
>> + * The @VF_PFN is always in 4K page units.
>> + *
>> + * The bad pages are reported for the LMEM of the tile associated with
>> +the GuC
>> + * that relays this message, which shall be the primary GuC of that tile.
>> + *
>> + * The VF driver may only initiate the query sequence and indicate in
>> +the @START
>> + * field the starting index of the next requested bad page from the
>> +list
>> + * maintained by the PF driver.
>> + *
>> + * In the response, the PF driver will return @COUNT bad page PFNs, one
>> +per
>> + * dword, along with the number of entries that were not included
>> (@REMAINING).
>> + * If @REMAINING is non-zero, the VF driver shall send another request
>> +with
>> + * @START advanced by the number of already received entries.
>> + *
>> + * If the PF driver doesn't track bad pages, it shall reply with @COUNT
>> +and
>> + * @REMAINING set to 0.
>> + *
>> + * The VF driver can use @LIMIT field to limit number of returned entries.
>> + * If @LIMIT is unset then PF decides about number of returned entries.
>> + *
>> + * This message definition is supported from ABI version 1.1.
>> + *
>> + *  +---+-------+--------------------------------------------------------------+
>> + *  |   | Bits  | Description                                                  |
>> + *
>> +===+=======+======================================================
>> ========+
>> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
>> + *  |   +-------+--------------------------------------------------------------+
>> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_REQUEST_                                 |
>> + *  |   +-------+--------------------------------------------------------------+
>> + *  |   | 27:16 | DATA0 = **LIMIT** - limit number of returned entries         |
>> + *  |   |       | (use zero to not enforce any limits on the response)         |
>> + *  |   +-------+--------------------------------------------------------------+
>> + *  |   |  15:0 | ACTION = _`GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES`
>> = 0x0200  |
>> + *  +---+-------+--------------------------------------------------------------+
>> + *  | 1 |  31:0 | DATA1 = **START** - index of the first requested entry       |
>> + *
>> ++---+-------+----------------------------------------------------------
>> +----+
>> + *
>> + *  +---+-------+--------------------------------------------------------------+
>> + *  |   | Bits  | Description                                                  |
>> + *
>> +===+=======+======================================================
>> ========+
>> + *  | 0 |    31 | ORIGIN = GUC_HXG_ORIGIN_HOST_                                |
>> + *  |   +-------+--------------------------------------------------------------+
>> + *  |   | 30:28 | TYPE = GUC_HXG_TYPE_RESPONSE_SUCCESS_                        |
>> + *  |   +-------+--------------------------------------------------------------+
>> + *  |   |  27:0 | DATA0 = **COUNT** - number of entries included in response
>> |
>> + *  +---+-------+--------------------------------------------------------------+
>> + *  | 1 |  31:0 | DATA1 = **REMAINING** - number of remaining entries
>> |
>> + *
>> ++---+-------+----------------------------------------------------------
>> +----+
>> + *  | 2 |  31:0 | DATA2 = **VF_PFN** - PFN of bad page [START] (0-based
>> offset |
>> + *  |   |       | within the LMEM range assigned to the VF)                    |
>> + *  +---+-------+--------------------------------------------------------------+
>> + *  |   |       |                                                              |
>> + *  +---+-------+--------------------------------------------------------------+
>> + *  | n |  31:0 | DATAn = **VF_PFN** - PFN of bad page [START + x]             |
>> + *
>> ++---+-------+----------------------------------------------------------
>> +----+
>> + */
>> +#define GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES
>> 	0x0200u
>> +
>> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN		2u
>> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT
>> 	GUC_HXG_REQUEST_MSG_0_DATA0
>> +#define   VF2PF_QUERY_BAD_PAGES_NO_LIMIT		0u
>> +#define VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START
>> 	GUC_HXG_REQUEST_MSG_n_DATAn
>> +
>> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN
>> 	(GUC_HXG_MSG_MIN_LEN + 1u)
>> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MAX_LEN	\
>> +		(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN +
>> VF2PF_QUERY_BAD_PAGES_MAX_COUNT)
>> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT
>> 	GUC_HXG_RESPONSE_MSG_0_DATA0
>> +#define   VF2PF_QUERY_BAD_PAGES_MIN_COUNT		0
>> +#define   VF2PF_QUERY_BAD_PAGES_MAX_COUNT		\
>> +		(GUC_RELAY_MSG_MAX_LEN -
>> VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN)
>> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING
>> 	GUC_HXG_RESPONSE_MSG_n_DATAn
>> +#define VF2PF_QUERY_BAD_PAGES_RESPONSE_DATAn_VF_PFNx
>> 	GUC_HXG_RESPONSE_MSG_n_DATAn
>> +
> Sashiko has raised same pagination concern I commented on V3, can you please take a look at that perspective ?

As you mentioned in previous comment, one possible way is to maintain
a stable snapshot during the query, but it has some downsides:
- PF needs to maintain per-VF snapshot state,
- the VF controls the PF allocation and its lifetime: it can send
   START=0 and never finish, leaving the PF with a list sized by the
   number of bad pages, unless we define some timeout,
- it adds new corner cases, e.g. dropping the snapshot on VF FLR, or
   a new query with START=0 while the previous one is not finished.

And it doesn't make the PF2VF_OFFLINE_PAGE handling any simpler, as
changes made during the query must be pushed anyway.

It seems that better way would be to replace @START with a stateless
ascending PFN cursor: "return bad pages with VF_PFN >= START", in
ascending order, with @REMAINING counted above the last returned one.
The VF continues with START = last VF_PFN + 1. The PF only needs to
keep bad pages ordered by VF_PFN (e.g. xarray), no per-query state.

As long as the PF updates its set before sending PF2VF_OFFLINE_PAGE,
any change during the query is delivered by the push, and a removal
can't shift the list and make the VF skip an unchanged entry. The same
page may then be reported by both, which the VF accepts.

I'll update the ABI doc and the VF query loop accordingly. Are you OK
with the above?

> Tejas
>>   /**
>>    * DOC: GuC Relay Debug Actions
>>    *
>> --
>> 2.43.0
