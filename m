Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6507606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 21:48:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QL6aI8JR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 900C810E0E1;
	Fri, 11 Dec 2026 21:48:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E846810E0E1
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 21:48:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797025725; x=1828561725;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=WqMhjLCE41N5vYIbcVeKC6+EgiGD+b0BQ3YRqb7uQA4=;
 b=QL6aI8JR3LDqBqKSeFPLRnYXzlW8rhQASAvB9FwjoFHwnU5gBhmbNPqT
 VRNRQuE+z5HExv0Q6Desl4x14SlUtM+B/IPdsPWYwmwrpZF45ceJhI2oK
 hfCrPk4uBlqkUwjsKEbMLf1un72D7WR6fMP0u1g+He9PJioavY3O/+8nI
 ERWjwqxL4hNCiHQ5pHnlR5p5zi3O+GATsoRXicbJn5vpNBDKmHhIyPZvK
 uHig0VoTyi/McVc50nRD/cMCbLQtxwKX7N+R6gRkPcpTpeOHHMZnn449o
 7ZKz6hCU7gcQpx4XHgG0q+hSuUhmObA5fz006XVKKHgVUCBvGVtX1FwxA A==;
X-CSE-ConnectionGUID: 6tmw0QeGSTW/StxSoyHF/Q==
X-CSE-MsgGUID: d7f3z/doQdKp0JbBkAlMGg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5907645"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5907645"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:48:44 -0800
X-CSE-ConnectionGUID: fmMtH0e2TbeAf0TRWA5wiw==
X-CSE-MsgGUID: 4YSx1S1JQgqLMNjp6Eaegw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16554906"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 13:48:45 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:48:44 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 13:48:44 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.30)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 13:48:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r9tfJ0u93VAg0AcjUiSBjjvwUoqM2Ch7vb5Rd8Q9LLybuIUvIHkbzBeRHUzpoFISO5jwa4C1IKO9cozCcSMjK3EJ7jD4VW7dT9H2xRUwP9TIqAFvym/rt4LX7Wrb+BF8tT/JdAPp92uKFmFGBtwKzFQGEZsA9bsJw59G8fvM2aPGUxcQXDF5kJUG8T3za9MworlxInq9KLVHi7UOPumBImX0rsApVagQj6Yzjt9Y5xH1BuzBNcpufiElHVvRDpaS1HxDenMp0ni+4b/PaelOldOSZB+SDs8ZHxHN5EP0+ubXInE/mt1h2yIzizJQ9OOrUxveUQ50iE2RBtOmVs+iZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WqMhjLCE41N5vYIbcVeKC6+EgiGD+b0BQ3YRqb7uQA4=;
 b=iriAfJ6USzvycuLMrWGow1VdC94VXkJCiTCAgJdrEeWyHV//icZEOmdxrcr6VIm3Nj3BSxWUmqXBpv2zMjS/kFbXOYYMlRJ8l0Vn9CDKQKLoSBWocXJF4dZ/0NP0S/AAfS104IJDRRBhI1cMkmAcUE69dhc77Uu8h55kBzJevzqEGJzoudd7KJtcTIMshCR8q2OGUmxoYTHDOG6ApT02Xl/rxr2YFHE4ZAdbV8XPfEqTdbcE4nqA3qI4QQuB1JQcqL1BcLcWQ5mctjMtHST/3Aj0/d8h6OHPzZi1CkUlcXeMToTXwLu2xV40HVUQdLVRTk6nKKbsxG41L6syFQGKzQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN9PR11MB5417.namprd11.prod.outlook.com (2603:10b6:408:11e::7)
 by IA0PR11MB8354.namprd11.prod.outlook.com (2603:10b6:208:48c::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 11 Dec
 2026 21:48:29 +0000
Received: from BN9PR11MB5417.namprd11.prod.outlook.com
 ([fe80::4b2c:138e:eabb:7fd8]) by BN9PR11MB5417.namprd11.prod.outlook.com
 ([fe80::4b2c:138e:eabb:7fd8%5]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 21:48:29 +0000
Message-ID: <6e60aa12-abbe-45e5-ac4e-9f03713fa00b@intel.com>
Date: Fri, 11 Dec 2026 13:48:27 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 6/6] drm/xe: Allow VMs to be created with their own TLB
 invalidations
To: Matthew Brost <matthew.brost@intel.com>
CC: <intel-xe@lists.freedesktop.org>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <20261211001041.2772922-14-brian3.nguyen@intel.com>
 <axxgOiiUGiqLEaO6@gsse-cloud1.jf.intel.com>
Content-Language: en-US
From: "Nguyen, Brian" <brian3.nguyen@intel.com>
In-Reply-To: <axxgOiiUGiqLEaO6@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR13CA0018.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::23) To BN9PR11MB5417.namprd11.prod.outlook.com
 (2603:10b6:408:11e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR11MB5417:EE_|IA0PR11MB8354:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c6e9031-2497-424e-ee19-08df57d07e37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|11063799006|4143699003|22082099003|261009223027099003|18002099003|261102123227099003|10067099003|261021121427099003|56012099006|261026121527099003|261021123027099003|261026140227099003|261028144727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: SsfGNv5wSVQ04jjIQ+18wIxHpecr5NXXDNr+2vmS8rh8IMw/jp2AuZWja5FzyBxm1RVUOo+tjNHZrTWVL0mxBp0bik9KsOAzIHCb2FBsZu4Dq6klWJg72PQvC4+6BUMDpzwM44WIMDOrKSfdqcHnJtuycS2gG+8uOA/VRJNfEgXkrciFYr8dhbZ0kTSbRCP2mftP4VEYbr4O5VyYWr+PwZ+TVNHPJ99Du0bXC1138FmQhdWvYG/cdugLiP4wrFnm3cmBFVEjcZdI4eCWSg0iVxYE4/9xfMILEBIGmeqkVDUnm95TZOFVrgKCVBAZpGEEbT17Y6J8pbG25s7R5zI363Tj/XG/ppdoUcVMbCHqkLJQsHigVUgkarhxqd4/Yt1TS6LVbOoWK/WgoRvxoiibnWATsDyAZtxOxKdL9LngTs4bU0tdqZx5wiOTdor5Zu+iwDhvT4+c/QD8+pQ4JarF+8tHySfqMoLoyg5oqZhjgaAslxBvNTYq5DINq691E2wJvHF1zSMrCV/h3tG+d5ohjAoiRJOVqRQWI0Wsmu/uyioC5czBg5NVitP3lCSEU/EbFSpgkejMGD76ds/mUL/Kqm3wVaDP1weU1fLNEu/12xzbOQTqMM32LLjiB8+RmTo7rdxbkswaCej2HFKr+Y1ceQla3E9gOtR00espdrT1j4M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9PR11MB5417.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(11063799006)(4143699003)(22082099003)(261009223027099003)(18002099003)(261102123227099003)(10067099003)(261021121427099003)(56012099006)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y055VFV2Tkhod0FSWXoyNitFcHJnbDlEWXRDU0pNZTlIM2syMGJhNGFnbGZy?=
 =?utf-8?B?UjZRV29uSE5kWTNORnc2TFo5MXBwWUdLWlpYN3ltdmlDUmJVektpVzdQWm10?=
 =?utf-8?B?UW50UDJ3QVlHWCtkMTM5RjUwanNMMEJJaUh0bTZxanJGcFRPZHdkOU1mdnUy?=
 =?utf-8?B?Wk13VXhVclMvc0Nra2Y2d2haNWp4L3BNMWo5RVhWdi9SSE5yd2lIejR0S1RC?=
 =?utf-8?B?dDRFZUR5aXdPNlE3QWU2RnEzZ2dyL1VyVVBPL0tDNzN0OHk4c3FWczA2R25B?=
 =?utf-8?B?WFdpeTQ5K0JsZmxNRFhab3FJL2dtTjdqc1pqdVMrN004RU4ycjVhMjhuMEFT?=
 =?utf-8?B?SDc0SUhFR1JmRlU2dXNabVNqNC9lOHNlay84QjBEL0VZd0pjSFZCSEZVSGtk?=
 =?utf-8?B?dVR3NFY1bTV4d2xNN3FMTzVWRW00TlJQYWsyUGN4MmR0bnJSS1hraUZiV1hr?=
 =?utf-8?B?UExSSzlsbHdTLzJZZ3NNVkVNdmdvazBkTUFzckFrS2FOT0ViU3VKVUdiWFVS?=
 =?utf-8?B?L2EwM0I3VzBLeEFsa2EzeUhtNm10M1h4V1hyTmFOd0xmN2tnY3MwVnVzZ21h?=
 =?utf-8?B?QVpDOURzczQyNDNBWVhyWkZQSy9XSzRJRVFWeGdqVmFiTzVJb0JTajVOb0J6?=
 =?utf-8?B?a0tqTlBlWTdiVi81RnFFK1NJb2ZSYTJ4TWhTMVUyNmFtV0FOMnZaQWJBSFdv?=
 =?utf-8?B?NUxlYzBXRzFkSzJwY251Sk40empYM2srWTlCaTNMNjcwcUJYVHVTY3N4blc1?=
 =?utf-8?B?MTFKL09IdFJTUnhWQm9kOGJjbExCWFhJTXpQTTRlUEtpMDJLZE5EV09ROW54?=
 =?utf-8?B?aExmTERMendxM2JzelRJa3BmUFVrZFJ0TjBYeGxZYXZjTFN5SWgwSjFhcVlO?=
 =?utf-8?B?dUxndXJ5MGVsZ0ZGbGVXMXRLeEIwN2RCSkhKRVpqNGZhRUlBQXhqaEp3K09h?=
 =?utf-8?B?L3FnWjB4TUJWclpZbSsvRGNGOWZEbW5QcFdTTWc2dnNpc0xHaytiSWk3eC9N?=
 =?utf-8?B?bmNUNjhxKzVteXpmQmNqMFJDMEY3Zy9ka0FIbU9qemh0WE1uQWkzektCWWxI?=
 =?utf-8?B?elQwN0RQZGhTM04xbEFzWWd1VFZnK3g3RGMxZVJEYi9tejk1d2duVWVhcDB4?=
 =?utf-8?B?MGR5aVladEY3UzFPdGxiakM4Z2VFSnJERk8yNFF6dEVvcWY0bXFKdE52Qlky?=
 =?utf-8?B?ZmRhVjNZNXBKV0IwVUdBQUcwbEswZjFxaHkydWlxaGszUkkvaDFhSDZ0NTB3?=
 =?utf-8?B?TDNXdVllWkI5ZTBhKzdWaDExSENuZml6bkZJWmV4UUxKRmp3Tk13QVlhZTJo?=
 =?utf-8?B?TnRwU2pQSm1Dek9paGtscUk0YWNHN0labzN2UnF4d1pzVXAwam5TbmxMdDha?=
 =?utf-8?B?Szc2dFdGWWJvQ09IVURwZjRkeXVKWXNxMW5jMTlTS1VpMXBNTGhmN2x1bjJD?=
 =?utf-8?B?bzZuM1RuTFF0NkFyenFJbXZGQmtiQmd1MGxJMGxoOWtQSnd1ZTNaWlo3d1k1?=
 =?utf-8?B?YnNMWGdxRC9yOWp4M2I2MldSN2Yvc0I0S2RSQXhneWNqcGJzWXJYeFlmUlFa?=
 =?utf-8?B?elhUb2tCT0VpZ2xDZDdUd29sdlhNcmxqdjJFRTJPSFA3NDlrdWk0YXNuRXg0?=
 =?utf-8?B?c3Y2UnMwQzk2Nld2R1V5eFJYWTRWUHFHRVpyQytPbW5TYXEwem9MOEthcE9h?=
 =?utf-8?B?eGpjNTRZc3Q1bFlCTXBXb2NUQ3JsdG1XakxFd0I2SWNBT0FBNTV1RzQxZVF1?=
 =?utf-8?B?K3Q5ZmNuaDJMWkZLRVh3QUFyNGVwWEllbXI5UGltb1UxaExRaTFiN3ViN3F2?=
 =?utf-8?B?dUpoK09sNHlrQWpqZ0h5QnlFODdLL0ZGSmQ3cXdaa08rdjN0Ykl3SXVQMFVJ?=
 =?utf-8?B?ZERnV3ZRdGp2eUNrSUdCampmUmxwYk53OVJVVUI3Vmw4Zklza1lacWxvcEZs?=
 =?utf-8?B?eGxXVGZFMkdFY2NoQW01TmxJbStrazBZLysrRDdCN29BOWFyRVIzUzN5bW8x?=
 =?utf-8?B?NTlPZjdSZ09MZ1lFUFFqQyt0M2dadE5IRXBYN3ZsdnJxRTFVclFPOU1sUTJG?=
 =?utf-8?B?NHdVYXZham41MzBtTmNkVXZLSFdiU2RyRVE4bTE4bkYvL0ZBN0ttblM1SThC?=
 =?utf-8?B?OTY1K1lWQzNDNkRkWmVVYS9KWk1nNXVuTFVlbDhSVEdhTXBnd25qWG1Ybzc0?=
 =?utf-8?B?UVRMZVJhVzdQY0JnQ0UyaE1oOXVUZDlwNjc3OXRBZlZaRjhoUUQrYU9xRitK?=
 =?utf-8?B?aDYzbkNEL2lzdUlOMGJvZnNHdGg2TGx1dFRCOTk1ODIrdEZaWmxtbDZ0TklQ?=
 =?utf-8?B?cG40UlRrYXdTN3p6VHRvSkFpZ2QrWDhZUUpHeWYyM25LazZ1bFhaZz09?=
X-Exchange-RoutingPolicyChecked: CCijA7UbuY+dOz6Kl3I1IAqBxPROhDydEtdfTDzFVi/wApHUWueSGV2R4ULYOvgN4U30fqrelDr1pjCU9tbLSQK98Ss3fMllN0C6INi1yExrEBfRHqPnhveShbHYty9jsQJNotMxZUJJjfMy+h6h/n4v14jFYoBdm2t5gnJd9MstuAnzFUhmrD38qyi5ZGRHvihtYSoo+HA5+m2OLoX9EVBEVkt9MDTPIGjgis2ADsajCQoe0cnah7YZ6OxhtR6uIqOlqYPuAFyqOe6uCAW0cbCa9XTOUdyoZ5v2lY3aRsAAcLTlN+CwrGg4Fj44UILzz5OTD7gVYgc46T3vswfLrw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c6e9031-2497-424e-ee19-08df57d07e37
X-MS-Exchange-CrossTenant-AuthSource: BN9PR11MB5417.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 21:48:29.3706 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GD1bU+epkd7k2cb36B9/kD5dYKo6DFDGZZsZSTYImbXiuy3Iwz7+QjWj8fP6OeSQ74tbhANfLpb2XAgvRbYPpQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB8354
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



On 12/11/2026 12:42 PM, Matthew Brost wrote:
> On Thu, Dec 10, 2026 at 04:10:48PM -0800, Brian Nguyen wrote:
>> Add xe_vm_create_tlb_inval() to create a kernel VM with a given mask of
>> TLB invalidations, rather than the mask of all the GTs' TLB
>> invalidations used by xe_vm_create(). The TLB invalidations in the mask
>> must already be registered with xe_tlb_inval_init_common().
>>
>> This is in preparation for a future use case; there is no in-tree user
>> yet.
>>
> 
> Maybe let's hold on this one for now, if this merges someone might try
> submit patches to remove this, etc...
> 
> Since it is really quite small I don't see a huge cost of maintaining
> this out of tree until an upstream user lands.
> 

Sounds good, I was also debating the same before sending the first revision.
I'll gladly drop this patch until first user lands.

Thanks!

Brian

> Matt 
> 
>> Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
>> ---
>>  drivers/gpu/drm/xe/xe_vm.c | 29 +++++++++++++++++++++++++++--
>>  drivers/gpu/drm/xe/xe_vm.h |  2 ++
>>  2 files changed, 29 insertions(+), 2 deletions(-)
>>

