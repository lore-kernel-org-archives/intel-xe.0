Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A43E606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 23:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rv1YMng7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60A2F10E89F;
	Mon, 14 Dec 2026 23:18:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 60E7410E89F
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 23:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797290290; x=1828826290;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=BdZXlK3/eNxHQI5fYSGqlpicmYPkk78dwO20KVz71KQ=;
 b=Rv1YMng7Lvz9/rw6Y9D8oMZe/tk+uQAU7m0FpTymYwz2xfKCg7Lyg+qW
 6X+sdhkSrsDkyV3PSbH+16wmaq3s4qeeT/6j0ikInORHsN09xh7n9oHz9
 +dmZA0HnDdE7XEqgGbdHD+Vuu2OPvWzuXbr+wmPx5ZKh3FmfcSNKGKSTM
 MkobyT0gfPjijFCLP4ipRxMF3MkwgGov8KJpRnfboIKGwxX3hJdQaViaC
 YIsor87mQKQxAO01SvH1eEi2CluIW4CLQz15aHeTTf/kJMyOk0VzzwFJU
 8QDKy/VUqvGHP+U2rTik4cNRmQ4+nIZ14p3F7QYyBB8hCmZSYSsmwJMes Q==;
X-CSE-ConnectionGUID: fRqNtu0ARV+PMYBrQdokHQ==
X-CSE-MsgGUID: 8ppZwVKrTY+7eaxeSHK/bw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6365141"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6365141"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 15:18:09 -0800
X-CSE-ConnectionGUID: IdCnVog8RTazgXOXnvhweA==
X-CSE-MsgGUID: fwHTz2MRQ2SWG4Ls4gmojg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16719162"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 15:18:08 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:18:08 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 15:18:08 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.63) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:18:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=dpbgkNTA+gP/L72eKXRtOpkeHPVeAjjAuu0/OJCIhmagfdsqhbtXQtqdcASAf2JCSIn+PxuN/mtBAHyumz5zc805fjeoQFx3E4BSlqMG1G7h5HTdhCKY+Y4fAEr10gOnmgXEEyx4iZH7y4FwOnvU5QUT96N9cvQHsskamgV3P9ejPw+7fONYd1e8YOQwushn00o6HCNcyRRRLRzjRO2fkERfbQ100Q+SGLthLZ1XfuAa0oJeBf0C3v1IjoVy1LFlcbec6oxcJzTFKtZvQYiOc0JZRNT5giBFm5HEPMH9cwlX3YjZaZ7ehDDwzJ3RJed/EaAy4iI2xUlOzntU2pQFoQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BdZXlK3/eNxHQI5fYSGqlpicmYPkk78dwO20KVz71KQ=;
 b=DQrMW9mCNcm6eKmTcXpYS4Ch9aUxc4aIliRt+gTo1yCVFgF0/h0w3OPX2wbfWhCYHmIMT6ozk+XGBnPtveFi3wWrCzlBi+oBzUoSiGB9HJCs4i3ITPWMpoz31x7Cp93xay8sHCTvGyDLmEDo8h3w5ohsVftVcbpR8/3chVwAOlEPsVCWnTO/v5sgC2xO26hRRtlIS2jeg8012sE7kbo9ks6JT7UcIh2bNGWIuraenm3R3Np4GqNR9Zir5T/Y6PJW+VTk575SSaV44H8p8OG4DJEHXLkj7GdyGYeQNkWM0EjEVCdw2eeQCV6dGE3vqNYg4aBaE0PyF5r2+xhkRcuhLQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN9PR11MB5417.namprd11.prod.outlook.com (2603:10b6:408:11e::7)
 by SA3PR11MB8003.namprd11.prod.outlook.com (2603:10b6:806:2f7::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 23:18:05 +0000
Received: from BN9PR11MB5417.namprd11.prod.outlook.com
 ([fe80::4b2c:138e:eabb:7fd8]) by BN9PR11MB5417.namprd11.prod.outlook.com
 ([fe80::4b2c:138e:eabb:7fd8%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 23:18:05 +0000
Message-ID: <5e80168d-319b-458b-9fab-4a1436d75a34@intel.com>
Date: Mon, 14 Dec 2026 15:18:02 -0800
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?B?UmU6IOKclyBYZS5DSS5CQVQ6IGZhaWx1cmUgZm9yIGRybS94ZTogRGVj?=
 =?UTF-8?Q?ouple_TLB_invalidations_from_GT_topology_=28rev2=29?=
To: <intel-xe@lists.freedesktop.org>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <179695056486.4608.8129185636400515356@d490b13fa482>
Content-Language: en-US
From: "Nguyen, Brian" <brian3.nguyen@intel.com>
In-Reply-To: <179695056486.4608.8129185636400515356@d490b13fa482>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0194.namprd05.prod.outlook.com
 (2603:10b6:a03:330::19) To BN9PR11MB5417.namprd11.prod.outlook.com
 (2603:10b6:408:11e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR11MB5417:EE_|SA3PR11MB8003:EE_
X-MS-Office365-Filtering-Correlation-Id: b05d848c-0f76-420b-efb2-08df5a388186
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261026130827099003|261026121527099003|261021121427099003|261026135527099003|261102123227099003|261028144727099003|261026140227099003|261022113327099003|261021130227099003|261022075727099003|261022105027099003|261021133027099003|261021135927099003|261021123027099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info: pEo4fM5sMl3bjG85SSH1hZzeUt5yf1kZja7gDpcIVqA2XeXrh1ISdw39iGNnqQJaGw31eU1zoZuyoF6Mz72m54M9nUgb4YHQXw+g/mvABslo4thW8lV/Io8zVvGVKa4Rd5QhEUHS11wGBikEaDZpbeBZq0RnuQcFToYqsbJhn3PNC/MJWEtiksd4YkxI3oVztcUhy2NCSrCiX5E8p+LLVmrIyiW2BrJ4z5X2BVrGe3jJ45VZvmydm9JvvcYQW17bp6+P5IlRgbPzRrpG60u3QaGuZZVXbh4OXVyonu3+BZjeBwHv7iRoJE4LPQLpvX0VQuyBOLc5JObhiFjQWyuo+Kceea8k/zt07U7uwZA+C3xiHzeF1iD6Tq3JwIcpOUoxu5W6YSlYkBDmsXkCnmEo1nLcYTII4eFb8KfPP7ttj7x9uFYV3UuJkdWIhl4vMP525Jl3Xyg4+fbhA2lFgftznDJ5ybb+nHfrpuexuuJ3OtaFRWrhsR79XqYJATk+pkolDLb+IbuSijRzBpDFnEgWXVDUW3908WhT9nwZCGiuq29FXL0arK9AMIIzIYg62bFt779cbfYVUgW6kZBKQcyQ2g0OcR5gai0TdOmFhlWTR2Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9PR11MB5417.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261026130827099003)(261026121527099003)(261021121427099003)(261026135527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022113327099003)(261021130227099003)(261022075727099003)(261022105027099003)(261021133027099003)(261021135927099003)(261021123027099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VnJ0cFY1ZG1aZXcvR0M4aVNuU3JxQ1MyVUgrSitHMjFqVzc5ZHVwYUZhZjlD?=
 =?utf-8?B?WndiUVlVZkZiL05wMHVqOFNFcEN6SjBPWm5QZCsrN1pUcWpkMm1LVUUwQWhj?=
 =?utf-8?B?eUNMbjR0ZnBRSVRDK2pld3JSWVUvZXdCYzN6dC94U0ZBcnJuMGhDNHVZRGdO?=
 =?utf-8?B?Y2dRT0o3M2plNlk3eVk0ZVNiYU01Y3VzckpzcllhS3hQbFA1eEhNMXh1K0JK?=
 =?utf-8?B?aWpMc0NyMkxEY3RFaHRPMVhSZ1J1TTlYcFppQzU0R0MyN2o4SVhvYXhvWnJt?=
 =?utf-8?B?K3Z5RWpheDlvZFA5YWg5TkRoZ0ZVQlBaL1lIcEJ1YlRFMnFrejk0Yko4ZThm?=
 =?utf-8?B?c0g5aEh2c0tMc2haVWhzNlRPamhuTS8yL2lHS1NxNFE0S3hBcFdFaFR6cHdi?=
 =?utf-8?B?YkNSMER1dG1oc0dVQ0RPOFZSWXUzdHNhK2lEWFI3UDhMbXlKTFI5V25RdW0y?=
 =?utf-8?B?N00vRWlqNkVJT1NxZ1Z3bVViSjBrR2JFNzFndk52c0xUNEk0Mlo1NkxxL1BY?=
 =?utf-8?B?ZHVoUS9ld01heVFwZEo4cTZUYTcyZml1SCtjaVJaMkhFUmV2RW9PVzVDSHdv?=
 =?utf-8?B?b1oySmNTcElxWGFLNFMxUUpOLzNMWktyY2hiZWNOOGRoTDFlUnVtQTFxeG1Q?=
 =?utf-8?B?Wkd1RmFoRkJwUkhqbFRIckZuNDhYQ0dZSEFVeldhL3M3M2pSNmg0d0NoRFRz?=
 =?utf-8?B?dTRqRmZkNEY0dVJaazBlejhTY2RwRU9hZHJ5N09vUjZqMkxXNEJEcGVmRytE?=
 =?utf-8?B?dDFvYU1UdFlVTlZXcTVkUytDbjhRZEY4byt0Vlh2dHl6RktDZURHQjhqeGJn?=
 =?utf-8?B?SnViSE9kRC9wSDJqNm5sTnlRVE8vdlRxbzZrYjFZWEVXTjloSlgvSEdHZG5J?=
 =?utf-8?B?c2N0OHlMT3UxSk9YMXRDWHM1Q3FyQnJERTlEam5XRG42aTlzM1NYMGR1WFFq?=
 =?utf-8?B?c1RXY1JxUGZlVVJmU3RDQStYL1V3NUR5SmdoOUZiVTI2ZFdwMTYyaUVhbGJ0?=
 =?utf-8?B?YnFLOVBCNGFES1ZlNUljQ3NLOXhiNGZOeVYyRmR0TTlGK056ZjJGbnhyaEJj?=
 =?utf-8?B?ZjVuR2pWWVNmc1g5VTBMTEtZWXpPMlFHRDMwNWpMMEdZZTBUVEw5TXdUMzA3?=
 =?utf-8?B?Y0hUU01QVFNrWEtTamU0RWRlWnhqMzJoaWpZZU1KbjJxemphNkxqcmhpSTVT?=
 =?utf-8?B?M25LSDhzMDRlMGIyWGxpSkwvbUdqYjExSU1kMmNXMEFZZHV6MEszM0FQTlE5?=
 =?utf-8?B?MnRNcGdLZnRUZFJkSTVhdTdSNlNmRVhuM3NSRTRwOXB1ZWVCaWR5bzhxaGEz?=
 =?utf-8?B?ZzN2RC8xdHlicm9xK3dGcS9ESHV6OWU3N3JPbytYWXNTODRhU1RYc0xGRnBl?=
 =?utf-8?B?UXlSZWkrTWgrQTdwMEZZbWNZQ0dmY0dscDZqZFErSVQ4ZFlJajZReXFMeXN0?=
 =?utf-8?B?OXUrR0dhQ285azJOZUh4dUV2NVBJR0hiZi9SK011UG5kRk96cjVWNEpaS1F3?=
 =?utf-8?B?UGtKNnUrZ0ZOWkMwUTJJbGdxak5sKzJVNUN1M1BaNXBRbUhyeVIwcVZ4UXZ3?=
 =?utf-8?B?TkV3MXVoV2I5REF5U0YrU3dSV3dEWHNsUDhCWEFySWJhS3dQenZmK0VCRXVk?=
 =?utf-8?B?NXdSQ0xJV0kzV1QyN2ZuM3hQeHZHRXVnOFhrWFh1aDZNTXV2RVNSd2o5VjBR?=
 =?utf-8?B?ZitKSjVRMWhZUklSWnRVOVRobnNYRGJQN1RSdEpTVHdlQmJuekx4ZmpRS3RO?=
 =?utf-8?B?Y0Q1OVNNWXF3QmVtaFFPTEs2d2EvOGdQSUdLd1ZXMElqNXdhampyU0FNVXYz?=
 =?utf-8?B?bGgwRnZOaVNSMlZDTk5FQWk5MVltbGh5NU1vVi84QjExWGVCUDNGUjc0bWVR?=
 =?utf-8?B?akk4Z3J4Z1Blejg0Y0tEY285REE2TW1sWkpEdzdIWitBNGhjWGpPcDY2ZlpM?=
 =?utf-8?B?c3cyOWcwcER2Tjg3SWRaVFdpckJ2NEQvTHJNVHZvb2Q3eEJxUTYwVnlKRVFR?=
 =?utf-8?B?MVM1dEJyN2thWXl1eldyQU1rVmxMclhIS0E4bVd0R0RSZ1FJYzVJR3JkRklT?=
 =?utf-8?B?YStmNXJVbkRjeDAwZVNkNUVxMDFzSlV0ckFyTXVkUlVJbkJyNTdjZUN0eU80?=
 =?utf-8?B?MHhKSHdlUU9Jbm9RMk8vWTBJZ05idGRtZ0NndHJFalFiNlFVRXRPMG01eFEv?=
 =?utf-8?B?NEtNYWhjck1qbWF0T2pWOHR0SEQwUDhjNERkWHhZMkdvZmFidHdWd0txUGov?=
 =?utf-8?B?NVJCeEFZVlU5dVhkNE9IeER4Z1RMWDNYVnl6eTJZT0JaTlc5ZmNlZi9iNCsv?=
 =?utf-8?B?SkxWRXpYRnBQcmRrRXIxNy9pdjBmb0pIZGRyUEJIV1BtWXhWcE9tZz09?=
X-Exchange-RoutingPolicyChecked: JL6wu6nrkkjil0lhOtMacQIwAKIxUOII5sclyXWigNelQ3zj2E7lR0d4nTusWkZpq4uzeyG4/bdozD+ERuM1u2JDQyp+Ygm0zxBJIoeaOXRZ7o8PgP+6TFOTQ0OExeOpZjkQelJ5tUONklA1fuQPZTGwQw90OQpk/ZkRc8Dgac7MmR1bR1ka8LLeiimevZAE2ZZjFLfY6Y6huiKPP3IhD7tY2qYK2FiAZVHw1gOUIJJETcKj2zaJ1laryna9r1bzNnmzg5JYBvSuo05y62S6e+TQqWiPgsdi1YNzB3/pKzFQ/LucoTfSQxyef8zwiyMrzzAnEH25bDMGK7KnvRpsDw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b05d848c-0f76-420b-efb2-08df5a388186
X-MS-Exchange-CrossTenant-AuthSource: BN9PR11MB5417.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:18:05.0526 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jaj7ndOUvh/W7SO54DdQ8P1joVJ8sSMi5hTCM3oXmiL58T4sBg19lN3jO3kx0rrGhw+jqHFYH/bNHTh1Jhookg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB8003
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/10/2026 4:56 PM, Patchwork wrote:
> == Series Details ==
> 
> Series: drm/xe: Decouple TLB invalidations from GT topology (rev2)
> URL   : https://patchwork.freedesktop.org/series/181189/
> State : failure
> 
> == Summary ==
> 
> CI Bug Log - changes from xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac_BAT -> xe-pw-181189v2_BAT
> ====================================================
> 
> Summary
> -------
> 
>   **FAILURE**
> 
>   Serious unknown changes coming with xe-pw-181189v2_BAT absolutely need to be
>   verified manually.
>   
>   If you think the reported changes have nothing to do with the changes
>   introduced in xe-pw-181189v2_BAT, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in CI.
> 
>   
> 
> Participating hosts (15 -> 15)
> ------------------------------
> 
>   No changes in participating hosts
> 
> Possible new issues
> -------------------
> 
>   Here are the unknown changes that may have been introduced in xe-pw-181189v2_BAT:
> 
> ### IGT changes ###
> 
> #### Possible regressions ####
> 
>   * igt@core_hotunplug@unbind-rebind:
>     - bat-bmg-2:          [PASS][1] -> [ABORT][2]
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181189v2/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
> 
>   
> 

As mentioned in the Xe.CI.Full report, this lockdep is a known issue, and should fixed with recent drm-tip:
9d9f429ed638 drm/xe/hwmon: Remove registration_lock

Unrelated to the patch series.

Brian

> 
> Build changes
> -------------
> 
>   * Linux: xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac -> xe-pw-181189v2
> 
>   IGT_9234: 9234
>   xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac: 0147b8c90a9488056aa54a6db9f693bb82012cac
>   xe-pw-181189v2: 181189v2
> 
> == Logs ==
> 
> For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181189v2/index.html

