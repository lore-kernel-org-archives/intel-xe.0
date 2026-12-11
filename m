Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11DA1606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 21:42:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kkMKKJ8D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C9F7510E3DD;
	Fri, 11 Dec 2026 21:42:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A228A10EF46
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 21:42:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797025343; x=1828561343;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=8JnwgYGK0w1e8/95i0BtBnVM/JKiPKzhAIibSpMSOas=;
 b=kkMKKJ8Dtv+66pKwBcWGWhwBCCTxqLjMj5vQKMaQNgzkazDdPrMSonCI
 3KAPOKh9WXwOJx5yPvVg7BGdNBQiN/vnsWJYQDlfcU8VaTrgeu1/qhZDr
 aBJtPlXU+YiHSlumDE0v3RjfFt+SbrkgBSORBsd74ni2JDqEKEZXnnecU
 /ZgfOvAUyHFzLOkFLZikJ0QC2xDkP05ctcs23pLWav3AEri6i+wnxVuPy
 bAp8scMNissiIzCUViNHvMqXSdd1AFjG4QLE5slDdTrf/0h6/EpB5lSCi
 fhd4FTMBab2B7fJJJOgTiEzFtCrywti5wZcCTRuj/MAkdRwQOR+Zkwa46 A==;
X-CSE-ConnectionGUID: YVofpnVeTW2kHwVN66V1aw==
X-CSE-MsgGUID: m0KK1kh9Tzq5k3jzDETZiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5979154"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5979154"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:42:22 -0800
X-CSE-ConnectionGUID: GqJnb6LpTcmgfEKDqDPavw==
X-CSE-MsgGUID: r6S3Q6O7Tr6OVaNQzfyRWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15774187"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:42:22 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:42:21 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:42:21 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.5) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:42:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dUG8DJdgm4IdbxMa+Jh3WN/6xbPlto2j1g31gcDMt+ZoGRhTAmd5NJ2v30QRftkhvoLlRmKbfSNiYsNW1oQAwxLx7A7t2VsvppAfg+Nl8mEiYW19rCC8DwWyYmvD0wwhPt8FzCOVMP55quH69lbC19DsZDJ87HPAmVkhl3dVbD7/o4qUrQtdgsdicvd4Vv9DSgdzH9KA4eXMp4bl/0wZFU/aPDu5OEUtKoLWbbEjvaYEPxJivOHfssaoC/Qm8Pb4BVRFgtJm7E/94x3/L+Ss5RTwI4k0t5LeqC06KwrBaCa84fUYjwBebSpEK+1mNEabHwbGJkrCuqohSiy1qGYoyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8JnwgYGK0w1e8/95i0BtBnVM/JKiPKzhAIibSpMSOas=;
 b=AONCMbD0PCt92iT5ywY0/uzzaFI2QKWUf9ekwGTxp7zkw5HTKqmyUwSS5Cb3ymorKErOhj5Z6Nda2TKFHqBtWdZ1Wzywv6O8KxalKFs3W/aSeXQzSR5P8Lx96t53pFTCsemr0maqtnDY7Yz3b+ayNQB+TDmVdGezq9jfC0AbEUBovqzHa8sayNpacWNXGd/QW8TeYwtg/sNuZrU5xDLMCqaqBLtiQBWTlDnUa/hVMQgL6mUZWubWMw0HQgTMQeqO/I4SW/sRsRCGvtw/r3NtBvbzN+9vPDD+zH486qUfCmULIY/MFs0tHD6l7jgiNRjTBFSHpTUqKIW/+V7Vtl4Z5A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN9PR11MB5417.namprd11.prod.outlook.com (2603:10b6:408:11e::7)
 by DM6PR11MB4689.namprd11.prod.outlook.com (2603:10b6:5:2a0::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 21:42:19 +0000
Received: from BN9PR11MB5417.namprd11.prod.outlook.com
 ([fe80::4b2c:138e:eabb:7fd8]) by BN9PR11MB5417.namprd11.prod.outlook.com
 ([fe80::4b2c:138e:eabb:7fd8%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 21:42:19 +0000
Message-ID: <1ecf211c-8a0d-484a-9a2c-04f6fa612b5a@intel.com>
Date: Fri, 11 Dec 2026 13:42:16 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 3/6] drm/xe: Add a device-wide TLB invalidation list
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <20261211001041.2772922-11-brian3.nguyen@intel.com>
 <axxb9/zhjYXykFZa@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: "Nguyen, Brian" <brian3.nguyen@intel.com>
In-Reply-To: <axxb9/zhjYXykFZa@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0030.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::35) To BN9PR11MB5417.namprd11.prod.outlook.com
 (2603:10b6:408:11e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR11MB5417:EE_|DM6PR11MB4689:EE_
X-MS-Office365-Filtering-Correlation-Id: dbcea805-5a98-4d81-03d7-08df57cfa180
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|56012099006|261026121527099003|261021121427099003|261009223027099003|261021123027099003|261022075727099003|261022105027099003|10067099003|261028144727099003|261102123227099003|261026140227099003|18002099003|22082099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: VXGW87/yO8A/PfyjqY12zkO0pgA9oVXP8I1jNqDawNhKeu7Mo5nI0KMSFsJ37mSBHncSqZ+4q0/WwSlCsLjXx/Sc1V1aF7EPUlmTqzdbSITYOOZaMflbVhdAVgzijTDldl8PFT9j6a8E2Qaywd1h9hKHf82GZSiaAFubjkEIFyNUWY4vxE9b2kJYJCJjJo9RKBvboLUGKdYbSkhEPeYWxW6xz95Ueuo6zOn9AhdhGhhQNCo2qgPtgRJtTVFN10j3h+V/3LFGje5LUyfO/2aFGrSW3UMMeTkduUAX2gVLSRtGRoiESPvPxvcB4cVg8wPajmLCy/AuNKc8U395kSqQ/An+s/NcMMmhAHQg2sWiv1RY0+a12m3N/Joi6iAw6CklnumKuNH8sZZ0mR4VQ6+WBNYVNE7DaPYvi9srGawPEADPI6baH7S4Pd0MLKC2FpaK77qtLr7CgvdgjT9C9FV7UUBXhm9f3XU1Cj1P8EF+Y+2vLBqQmpkRwgG5/J/E8TiW4DGIC1E0KmYHzmic4Sxo8xN0ccR79O8jzZq3M0tGDECBXyxQzDubgwp9EtC3GvmnW5uspfkToFE3WqP4crJmdDrulfOHvh3X6AETGHB6hirMVnIeLRDDzFXzYPOkYQe4sBrjgVoZQ447yXcC/DIujyc0o6LG6G5aS2R5P2JKCmU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9PR11MB5417.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(56012099006)(261026121527099003)(261021121427099003)(261009223027099003)(261021123027099003)(261022075727099003)(261022105027099003)(10067099003)(261028144727099003)(261102123227099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WFozSC9qaHZmelg3K2F2NEw0SU5sKzR4emZka0lnaUNYRFdoaUlGeU5RRHdu?=
 =?utf-8?B?UGc3ZTg5SEJxeW5kUEdVK3RIdHJ4b0hqOXlyZWFabHd5bGl6VC9DODNFb1pZ?=
 =?utf-8?B?TDlGUlZCYmNTVnI0YSt0R1VpUC9wL1dKcS83RVE4K0F3azlkOVlMQW1zejhv?=
 =?utf-8?B?NWNLOVhMVlZmQ2R3VElBWmhOQVowdDJLM1Z2UGZLK05mNzlwd20xdmpvajg5?=
 =?utf-8?B?ZWFISldJeWlmMkxIZ2tvaHEwclorL2o1YW43TVRXdVhYZTRvNjJYOW5iMnd2?=
 =?utf-8?B?cStDaVFFOWVEdHVBNHZ6bjZKa0hiYkd5akVZTmd1QkNsM1BudmE3dXJlM1Ri?=
 =?utf-8?B?TjVqdzNuSklxcm5XbEJRL25MUnZrc2U1cktQUjNzQUVFMStWalNMbHkxd0hz?=
 =?utf-8?B?Nk13aTN5dGptRll4Q3ZHanFCd3hYY3pwVUdMbGRjN1I5aWwyNTF2K1dPYmxT?=
 =?utf-8?B?eWVvQTJjdGhGdlZ1N01MQURiclZWazcyQ1Z1TUZiOG9rUStxcEtwRjJMcXJP?=
 =?utf-8?B?WFFPdmgwSHQxTVYwSzh4aWhOaFFHV0dKTGlCVEtmaCs5QU9BelpLUjAwMDc0?=
 =?utf-8?B?dlZYMUk3SlVmTzZGL0FkZE9NbGJTYmVQSUc2QXcxT3dvVDAxekFkZ1UyaGtm?=
 =?utf-8?B?blhpcmVEZ0xRcElrdlExTExCZ3RZNjNiV1JiQnNWeGRDVUs3ZjlRTjh1bzN6?=
 =?utf-8?B?ZTZRelRMcU9DVGxOdytidmttVVlNMHhwNHc4TW5SYmNqenBMTUdrSnh4S2dX?=
 =?utf-8?B?VlFXK0pNdG5iVFBHTE1oWTk3N2tEd1A5d1gvdS9xQW82ekNtYUFUdUV6Wk1k?=
 =?utf-8?B?OUtuWWJNVlJaSC9JOTM4b1A2NHN2Yi9STzhtUlYrT29wTE5MN1R0ejNZYmdu?=
 =?utf-8?B?R05UWU5rZDZpNEpYc3hhMkRSbTVKaENBR1MvWkM4eDAvdGRXdCtHUFBZeUdw?=
 =?utf-8?B?b0lNUURYS3NDZnZmMVk4eEZVaVF3ZDhQd3NISEJtZmNUYm5uWTBVQWxTcGFR?=
 =?utf-8?B?eEN5R2VqSENsQ1V3THQwVmR2OEVkRXVRNmVzK0NRRjR3elZIVGhqTzlYQS9L?=
 =?utf-8?B?N2gwa0taeWlIN1ZZQVRsQ0M3MFp0aEJOOGdGZHVFc0JVWFRGeGxtWEovaWRu?=
 =?utf-8?B?Z0JOR09NZ0F2eWppUlRPMWN0Wjk3RER1aERkUnNlS2ZPM0NzVURiTzdJVzBZ?=
 =?utf-8?B?OUxkRzFOMkgwMmNWZWY2elFCUlFiMktTcDg1N2JNUTNBcVplbHhEa0NXd0JG?=
 =?utf-8?B?WmgxOStHS0ZxSkVVNmczWXJjTDh3NmdCS2lPN1c4VHRsN0RyK0kxWHRqOUxL?=
 =?utf-8?B?VldwRm4wN2JSUVBPaXRsWkZYc1VYYWdEemkxWGJROWQvN0ovemcvY2NTQWFR?=
 =?utf-8?B?c0hqKzNsUXBLc3FtN3d1eEpVSW1HcERNd2pNYm9GbUNvOXg2VmNuMzVuUTdl?=
 =?utf-8?B?ZkVUU3hISEJXUEpCVnhRZkhOdmc5dWMzREJ1NWdGS1dqWWhpa2tmUFIva2dl?=
 =?utf-8?B?Um5weUNQZzQ0OFlvOW5jUUNhY21FWHY2TDNwVTErN2FWRmMvRXplNktZR0Vs?=
 =?utf-8?B?Y2lnQXl4UEkycTBhTXBuSzM4dENIelFXSktVZTgwalFCMHIvcS90SE9saXB1?=
 =?utf-8?B?Zkoza2hDLzNUajFyQlpYWVA2S2VjUnFWMVBiejkzN0Q3N29vT3V0dFg0S3Bp?=
 =?utf-8?B?OXgzMjRRRmVCMld3ZjdxdGovU01KdzJscU5lcWg5SkhFTUhCcWdJdmxQaVVJ?=
 =?utf-8?B?VVdhR0NCNUVMYm5aWmZvNVN0bVRqU1A5TkdsQUs2ZTV1TFYwZjkzR0hwV044?=
 =?utf-8?B?ZGt0V3k1QnpTL09FWnliemdQQzZ5WVVKR0EveVBRR3hMZlJnSmNnd3hPMkQy?=
 =?utf-8?B?bVNhbFR2NGJ2NUQrZ3JCOUcxTnlzWVk1TXBYMytPT3J6VWZQQTUxYlE4bks2?=
 =?utf-8?B?Wk5SaE05MGx6ZlpxL1FnZ2NpL1BkKzhQMjFpT1E4bHVmZlkxazBjTVYzREVT?=
 =?utf-8?B?d0ZXNStQSGIrZTB2RGdibzVpQ21aN3dQWFVqYmFmbzI2TXZGUzdKLzdua1RJ?=
 =?utf-8?B?YjR0NzVTZ2FldTljdVY0Y1F1OUJwUllVazk0RkZ6MnJ5MHRWQ3VtUDExNVNr?=
 =?utf-8?B?eDhEWFZLMDVKSjBRRnQ5RzNlQXpBcTR2dEFzQVgydmExVjl1dmFGdm9PeWtm?=
 =?utf-8?B?RjBGb1JwbDNnYWVXaVhtU3o0eFJUNE5ZVmtiUGtIVXFYSGZWUG9aRS9yTG5W?=
 =?utf-8?B?ejJwZWNXNzNod2pwL0tnRnlRNEFTU3hMK0NML2kwQXFiU1NRTi96NHlsdlA5?=
 =?utf-8?B?T0RjZERoenlDYnlWeG5xMGxYMVBCeHhodjVWRFd0dWxXQ0lOaXczQT09?=
X-Exchange-RoutingPolicyChecked: D6oQ4ZZerXij4pk0AafbjU5y8HXH9fSCxUQsPpE+XOR04nWN0FLKcjIgZM3QPU6hVjjFxOYETmYMexAdBXaGebcATXkVixqfSA7MLuMtXGFoBu4Y8S1SfwIRmgvkcJyzudNNPX45X5dlj2FEiHv9mAtJy3t12i28+4vQR4nivc8a4XvHy5t57e7bPSkp8k8MyneNnbVVz2U33RL3TBsqOiGcR6LGHCP4XHgoY/cJTTG/79HUjL1SotPO+O4uGw8dLqylcChuXYK8rowpWtTLeehTXBjjiwjGE+3U2+dyCZX4lLUkGLJwZHUDv4ts4ObKr1pk9PnafiAjvxGAQLIOjg==
X-MS-Exchange-CrossTenant-Network-Message-Id: dbcea805-5a98-4d81-03d7-08df57cfa180
X-MS-Exchange-CrossTenant-AuthSource: BN9PR11MB5417.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:42:19.0409 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NxELOU9dp2kCEs5TtAWg+xj/bv+A0UBex8xJWPsfpGZ28SIACNwUaqh+BgxuacOmg0i24PzaCWWpJcuiTr3XXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM6PR11MB4689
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/11/2026 12:24 PM, Matthew Brost wrote:
> On Thu, Dec 10, 2026 at 04:10:45PM -0800, Brian Nguyen wrote:
>> Keep every TLB invalidation of a device in an array as it is initialized,
>> using its index as an id for the client to track. Exec queues index their
>> TLB invalidation state by that id from an id mask, rather than the
>> expected tile and GT type, and binds look up TLB invalidation by id in
>> the array.
>>
>> Page reclamation needs special handling due to PPC requirements, so a
>> tile's page reclaim list will only go to the job of its primary GT's id.
>> As that lookup relies on a primary GT, disable page reclaim when the
>> primary GT is disabled via configfs, the same way SR-IOV is.
>>
>> GTs are still added in the same for_each_gt order, so TLB invalidations
>> will retain the same ordering.
>>
>> Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
>> ---
>>  drivers/gpu/drm/xe/xe_cpu_bind.h         |  4 ++-
>>  drivers/gpu/drm/xe/xe_device_types.h     | 12 +++++++
>>  drivers/gpu/drm/xe/xe_exec_queue.c       | 44 +++++++++---------------
>>  drivers/gpu/drm/xe/xe_exec_queue_types.h |  6 ++--
>>  drivers/gpu/drm/xe/xe_pci.c              |  4 ++-
>>  drivers/gpu/drm/xe/xe_pt.c               | 35 +++++++++++--------
>>  drivers/gpu/drm/xe/xe_tlb_inval.c        | 23 +++++++++++++
>>  drivers/gpu/drm/xe/xe_tlb_inval.h        |  1 +
>>  drivers/gpu/drm/xe/xe_tlb_inval_types.h  |  2 ++
>>  9 files changed, 83 insertions(+), 48 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_cpu_bind.h b/drivers/gpu/drm/xe/xe_cpu_bind.h
>> index 4652935d213d..826b1f17903c 100644
>> --- a/drivers/gpu/drm/xe/xe_cpu_bind.h
>> +++ b/drivers/gpu/drm/xe/xe_cpu_bind.h
>> @@ -8,6 +8,8 @@
>>  
>>  #include <linux/types.h>
>>  
>> +#include "xe_device_types.h"
>> +
>>  struct dma_fence;
>>  struct iosys_map;
>>  struct xe_cpu_bind;
>> @@ -76,7 +78,7 @@ struct xe_cpu_bind_pt_update {
>>  	/**
>>  	 * @ijobs: The TLB invalidation jobs, individual instances can be NULL
>>  	 */
>> -#define XE_CPU_BIND_INVAL_JOB_COUNT	4
>> +#define XE_CPU_BIND_INVAL_JOB_COUNT	XE_MAX_TLB_INVAL
>>  	struct xe_tlb_inval_job *ijobs[XE_CPU_BIND_INVAL_JOB_COUNT];
>>  };
>>  
>> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
>> index b1674a9e6c8c..385ae873c4b2 100644
>> --- a/drivers/gpu/drm/xe/xe_device_types.h
>> +++ b/drivers/gpu/drm/xe/xe_device_types.h
>> @@ -48,6 +48,7 @@ struct xe_i2c;
>>  struct xe_mmio_gem;
>>  struct xe_pat_ops;
>>  struct xe_pxp;
>> +struct xe_tlb_inval;
>>  struct xe_ttm_stolen_mgr;
>>  struct xe_vram_region;
>>  
>> @@ -87,6 +88,9 @@ enum xe_page_size_alloc_ctrl_mode {
>>   */
>>  #define XE_MAX_GT_PER_TILE 2
>>  
>> +/* Most TLB invalidations of a device: one per GT */
>> +#define XE_MAX_TLB_INVAL	(XE_MAX_TILES_PER_DEVICE * XE_MAX_GT_PER_TILE)
>> +
>>  #define XE_MAX_ASID	(BIT(20))
>>  
>>  /**
>> @@ -612,6 +616,14 @@ struct xe_device {
>>  	/** @cpu_bind: CPU bind object */
>>  	struct xe_cpu_bind *cpu_bind;
>>  
>> +	/** @tlb_inval: TLB invalidations of the device */
>> +	struct {
>> +		/** @tlb_inval.list: The TLB invalidations, indexed by their id */
>> +		struct xe_tlb_inval *list[XE_MAX_TLB_INVAL];
>> +		/** @tlb_inval.count: Number of TLB invalidations */
>> +		u8 count;
>> +	} tlb_inval;
>> +
>>  	/** @atomic_svm_timeslice_ms: Atomic SVM fault timeslice MS */
>>  	u32 atomic_svm_timeslice_ms;
>>  
>> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
>> index b1a8ef66ea47..a3906d4ba8e2 100644
>> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
>> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
>> @@ -28,6 +28,7 @@
>>  #include "xe_macros.h"
>>  #include "xe_migrate.h"
>>  #include "xe_pm.h"
>> +#include "xe_tlb_inval.h"
>>  #include "xe_trace.h"
>>  #include "xe_uc_fw.h"
>>  #include "xe_vm.h"
>> @@ -166,38 +167,27 @@ static void __xe_exec_queue_free(struct xe_exec_queue *q)
>>  	kfree(q);
>>  }
>>  
>> -static int alloc_dep_schedulers(struct xe_device *xe, struct xe_exec_queue *q)
>> +static int alloc_dep_schedulers(struct xe_device *xe, struct xe_exec_queue *q,
>> +				u32 tlb_inval_mask)
>>  {
>> -	struct xe_tile *tile;
>> -	int i = 0, j;
>> -	u8 id;
>> +	unsigned int i;
>>  
>> -	for_each_tile(tile, xe, id) {
>> -		for (j = 0; j < (XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT + 1); ++j, ++i) {
>> -			struct xe_dep_scheduler *dep_scheduler;
>> -			struct xe_gt *gt;
>> -			struct workqueue_struct *wq;
>> +	for (i = 0; i < XE_EXEC_QUEUE_TLB_INVAL_COUNT; i++) {
>> +		struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
>> +		struct xe_dep_scheduler *dep_scheduler;
>>  
>> -			if (j == XE_EXEC_QUEUE_TLB_INVAL_PRIMARY_GT)
>> -				gt = tile->primary_gt;
>> -			else
>> -				gt = tile->media_gt;
>> -
>> -			if (!gt)
>> -				continue;
>> -
>> -			wq = gt->tlb_inval.job_wq;
>> +		if (!(tlb_inval_mask & BIT(i)))
>> +			continue;
>>  
>>  #define MAX_TLB_INVAL_JOBS	16	/* Picking a reasonable value */
>> -			dep_scheduler = xe_dep_scheduler_create(xe, wq, q->name,
>> -								MAX_TLB_INVAL_JOBS);
>> -			if (IS_ERR(dep_scheduler))
>> -				return PTR_ERR(dep_scheduler);
>> -
>> -			q->tlb_inval[i].dep_scheduler = dep_scheduler;
>> -		}
>> -	}
>> +		dep_scheduler = xe_dep_scheduler_create(xe, tlb_inval->job_wq,
>> +							q->name, MAX_TLB_INVAL_JOBS);
>>  #undef MAX_TLB_INVAL_JOBS
>> +		if (IS_ERR(dep_scheduler))
>> +			return PTR_ERR(dep_scheduler);
>> +
>> +		q->tlb_inval[i].dep_scheduler = dep_scheduler;
>> +	}
>>  
>>  	return 0;
>>  }
>> @@ -247,7 +237,7 @@ static struct xe_exec_queue *__xe_exec_queue_alloc(struct xe_device *xe,
>>  		q->sched_props.priority = XE_EXEC_QUEUE_PRIORITY_NORMAL;
>>  
>>  	if (q->flags & (EXEC_QUEUE_FLAG_MIGRATE | EXEC_QUEUE_FLAG_VM)) {
>> -		err = alloc_dep_schedulers(xe, q);
>> +		err = alloc_dep_schedulers(xe, q, xe_tlb_inval_gt_mask(xe));
>>  		if (err) {
>>  			__xe_exec_queue_free(q);
>>  			return ERR_PTR(err);
>> diff --git a/drivers/gpu/drm/xe/xe_exec_queue_types.h b/drivers/gpu/drm/xe/xe_exec_queue_types.h
>> index 44a41ddc7a05..e99f34c03a12 100644
>> --- a/drivers/gpu/drm/xe/xe_exec_queue_types.h
>> +++ b/drivers/gpu/drm/xe/xe_exec_queue_types.h
>> @@ -10,6 +10,7 @@
>>  
>>  #include <drm/gpu_scheduler.h>
>>  
>> +#include "xe_device_types.h"
>>  #include "xe_gpu_scheduler_types.h"
>>  #include "xe_hw_engine_types.h"
>>  #include "xe_hw_fence_types.h"
>> @@ -219,10 +220,7 @@ struct xe_exec_queue {
>>  		bool suspended;
>>  	} lr;
>>  
>> -#define XE_EXEC_QUEUE_TLB_INVAL_PRIMARY_GT	0
>> -#define XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT	1
>> -#define XE_EXEC_QUEUE_TLB_INVAL_COUNT	\
>> -	((XE_EXEC_QUEUE_TLB_INVAL_MEDIA_GT + 1) * 2)
>> +#define XE_EXEC_QUEUE_TLB_INVAL_COUNT	XE_MAX_TLB_INVAL
>>  
>>  	/** @tlb_inval: TLB invalidations exec queue state */
>>  	struct {
>> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
>> index 2af9258f74b1..bd14f883ccc1 100644
>> --- a/drivers/gpu/drm/xe/xe_pci.c
>> +++ b/drivers/gpu/drm/xe/xe_pci.c
>> @@ -840,7 +840,9 @@ static int xe_info_init_early(struct xe_device *xe,
>>  	xe->info.has_i2c = desc->has_i2c;
>>  	xe->info.has_llc = desc->has_llc;
>>  	xe->info.has_mert = desc->has_mert;
>> -	xe->info.has_page_reclaim_hw_assist = desc->has_page_reclaim_hw_assist;
>> +	xe->info.has_page_reclaim_hw_assist =
>> +		xe_configfs_primary_gt_allowed(to_pci_dev(xe->drm.dev)) &&
>> +		desc->has_page_reclaim_hw_assist;
>>  	xe->info.has_pm_pme = desc->has_pm_pme;
>>  	xe->info.has_pre_prod_wa = desc->has_pre_prod_wa;
>>  	xe->info.has_pt_mirror = desc->has_pt_mirror;
>> diff --git a/drivers/gpu/drm/xe/xe_pt.c b/drivers/gpu/drm/xe/xe_pt.c
>> index 0e0bf428df0f..4fce2ae0b4a4 100644
>> --- a/drivers/gpu/drm/xe/xe_pt.c
>> +++ b/drivers/gpu/drm/xe/xe_pt.c
>> @@ -2805,16 +2805,10 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
>>  		for_each_tlb_inval(q, i) {
>>  			struct xe_dep_scheduler *dep_scheduler =
>>  				q->tlb_inval[i].dep_scheduler;
>> -			struct xe_tile *tile =
>> -				&xe->tiles[i / XE_MAX_GT_PER_TILE];
>> -			struct xe_vm_pgtable_update_ops *pt_update_ops =
>> -				&vops->pt_update_ops[tile->id];
>> -			struct xe_page_reclaim_list *prl = &pt_update_ops->prl;
>> +			struct xe_tlb_inval *tlb_inval = xe->tlb_inval.list[i];
>>  			struct xe_tlb_inval_job *ijob;
>> -			struct xe_gt *gt = i % XE_MAX_GT_PER_TILE ?
>> -				tile->media_gt : tile->primary_gt;
>>  
>> -			ijob = xe_tlb_inval_job_create(q, &gt->tlb_inval,
>> +			ijob = xe_tlb_inval_job_create(q, tlb_inval,
>>  						       dep_scheduler,
>>  						       vm, vops->start,
>>  						       vops->last, i);
>> @@ -2824,14 +2818,25 @@ xe_pt_update_ops_run(struct xe_device *xe, struct xe_vma_ops *vops)
>>  			}
>>  
>>  			update.ijobs[i] = ijob;
>> +		}
>>  
>> -			/*
>> -			 * Only add page reclaim for the primary GT. Media GT
>> -			 * does not have any PPC to flush, so enabling the PPC
>> -			 * flush bit for media is effectively a NOP and provides
>> -			 * no performance benefit nor interfere with primary GT.
>> -			 */
>> -			if (xe_page_reclaim_list_valid(prl)) {
>> +		/*
>> +		 * Only add page reclaim for the primary GT. Media GT
>> +		 * does not have any PPC to flush, so enabling the PPC
>> +		 * flush bit for media is effectively a NOP and provides
>> +		 * no performance benefit nor interfere with primary GT.
>> +		 */
>> +		for_each_tile(tile, xe, j) {
>> +			struct xe_page_reclaim_list *prl =
>> +				&vops->pt_update_ops[j].prl;
>> +			struct xe_tlb_inval_job *ijob;
>> +
>> +			if (!xe_page_reclaim_list_valid(prl))
>> +				continue;
>> +
>> +			/* Skip if no job was created for the primary GT */
>> +			ijob = update.ijobs[tile->primary_gt->tlb_inval.id];

[1] Find the tlb_inval of primary GT to corresponding tiles.

>> +			if (ijob) {
>>  				xe_tlb_inval_job_add_page_reclaim(ijob, prl);
>>  				/* Release ref from alloc, job will now handle it */
>>  				xe_page_reclaim_list_invalidate(prl);
>> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.c b/drivers/gpu/drm/xe/xe_tlb_inval.c
>> index 50380b1e15e1..6b6a368fd4c4 100644
>> --- a/drivers/gpu/drm/xe/xe_tlb_inval.c
>> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.c
>> @@ -5,6 +5,7 @@
>>  
>>  #include <drm/drm_managed.h>
>>  
>> +#include "xe_device.h"
>>  #include "xe_device_types.h"
>>  #include "xe_force_wake.h"
>>  #include "xe_gt_stats.h"
>> @@ -195,6 +196,10 @@ int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *x
>>  	if (IS_ERR(tlb_inval->timeout_wq))
>>  		return PTR_ERR(tlb_inval->timeout_wq);
>>  
>> +	xe_assert(xe, xe->tlb_inval.count < ARRAY_SIZE(xe->tlb_inval.list));
>> +	tlb_inval->id = xe->tlb_inval.count;
> 
> I'm seeing where 'tlb_inval->id' is used in this series...
> 
> Everything else LGTM.
> 

tlb_inval.id

I use it to directly find the corresponding tlb_inval in the xe_device pointer list
without having to loop over it.

So it was used in:
[1] xe_pt_update_ops_run(), to find the primary GT's invalidation job
    for page reclaim (update.ijobs[tile->primary_gt->tlb_inval.id]).
[2] xe_tlb_inval_gt_mask() to get the corresponding BIT of tlb_inval in list.

> Matt
> 
>> +	xe->tlb_inval.list[xe->tlb_inval.count++] = tlb_inval;
>> +
>>  	return drmm_add_action_or_reset(&xe->drm, tlb_inval_fini, tlb_inval);
>>  }
>>  
>> @@ -218,6 +223,24 @@ int xe_gt_tlb_inval_init_early(struct xe_gt *gt)
>>  					 "gt-tlb-inval-job-wq");
>>  }
>>  
>> +/**
>> + * xe_tlb_inval_gt_mask() - Mask of the GTs' TLB invalidations
>> + * @xe: The xe device
>> + *
>> + * Return: Mask of the ids of every GT's TLB invalidation.
>> + */
>> +u32 xe_tlb_inval_gt_mask(struct xe_device *xe)
>> +{
>> +	u32 tlb_inval_mask = 0;
>> +	struct xe_gt *gt;
>> +	u8 id;
>> +
>> +	for_each_gt(gt, xe, id)
>> +		tlb_inval_mask |= BIT(gt->tlb_inval.id);

[2] Here with the mask for all gt.

Brian

>> +
>> +	return tlb_inval_mask;
>> +}
>> +
>>  /**
>>   * xe_tlb_inval_reset() - TLB invalidation reset
>>   * @tlb_inval: TLB invalidation client
>> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval.h b/drivers/gpu/drm/xe/xe_tlb_inval.h
>> index a8bb8fdf0646..d8f2bf85bf83 100644
>> --- a/drivers/gpu/drm/xe/xe_tlb_inval.h
>> +++ b/drivers/gpu/drm/xe/xe_tlb_inval.h
>> @@ -16,6 +16,7 @@ struct xe_guc;
>>  struct xe_vm;
>>  
>>  int xe_gt_tlb_inval_init_early(struct xe_gt *gt);
>> +u32 xe_tlb_inval_gt_mask(struct xe_device *xe);
>>  
>>  int xe_tlb_inval_init_common(struct xe_tlb_inval *tlb_inval, struct xe_device *xe,
>>  			     struct workqueue_struct *timeout_wq,
>> diff --git a/drivers/gpu/drm/xe/xe_tlb_inval_types.h b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
>> index be0f8e99172e..eec95f1a8f29 100644
>> --- a/drivers/gpu/drm/xe/xe_tlb_inval_types.h
>> +++ b/drivers/gpu/drm/xe/xe_tlb_inval_types.h
>> @@ -100,6 +100,8 @@ struct xe_tlb_inval {
>>  	struct xe_device *xe;
>>  	/** @ops: TLB invalidation ops */
>>  	const struct xe_tlb_inval_ops *ops;
>> +	/** @id: Index in the device's TLB invalidations */
>> +	u8 id;
>>  	/** @tlb_inval.seqno: TLB invalidation seqno, protected by CT lock */
>>  #define TLB_INVALIDATION_SEQNO_MAX	0x100000
>>  #define TLB_INVALIDATION_SEQNO_INVALID	TLB_INVALIDATION_SEQNO_MAX
>> -- 
>> 2.43.0
>>

