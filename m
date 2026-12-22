Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 43CFC606A337
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 17:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RxXMFl8z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 06AE910EA9F;
	Tue, 22 Dec 2026 17:58:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 181D510EA9F
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 17:58:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797962282; x=1829498282;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=MjxrtVAgxqLr/BE0SiTBhOOTtte1KtlC2HQ3W5dl5+w=;
 b=RxXMFl8z0SVykfVz2tFI2iJGLKsOrq4KpGZ5k34ek9HtkGnyQqEjDoMx
 ZUdaqnSauRwqX9CfbeIITsCkyyzX74HTA3CQJGJ8K0bXzA3sQHCzDLQli
 OW8WPil+MzPEYHjovT712l507X1WYDYruA1x47NklMyaxMCOYWaiQwV5U
 1MGhSxDj0wWx9mE/p2MN7eA2nGA5JNdZY5MWlGNNH91LduI4H+sfFB98k
 oWgBg4ZynFXmLFKX46IuDEnUD7sJRdrpFbxpVVg5ionfflG/3gNKrVT9h
 gEjupad74k702o7GDp1ItF0631YVXUVH07m9+Cz/Gkq4rx5022FiXxkaG w==;
X-CSE-ConnectionGUID: hDeRq8yOTMil/AtyV6U/+Q==
X-CSE-MsgGUID: BJVGqyoNSr61M8RAhK46Pg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6991812"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6991812"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:58:02 -0800
X-CSE-ConnectionGUID: 83i8dssoRI26rjnrtZRMsA==
X-CSE-MsgGUID: nzGVCyV7RQSRAFyhmSmd4A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="21052881"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 09:58:01 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 09:58:01 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 09:58:01 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.47) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 09:58:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P606x+o4BQrAQJhCy7bqmVPOrh9I0KW3cSjIa/UNDSe/IQg9vpzhPYkNPjw/g6JYzl5MyNG3TFjOIAjbczTPGF3aEgFzE4rsrNeRb9Hh2DEZqFo5Wmrq5a8MuDHN1o0imO0Ytz6yAQgw3FYchdKGWEA89kF5kTNrLbUOKMXsMhSW++A9dnNAYIN9U6Q2E2/qST/6o8iZ/joNXIf2Rh9iZYumbLmeb/xFDp9XLNBXkBSLuglZ1TyFTPlFlTqxKNbq9QTrL5Ro5JX4achXksYVCFUbQhOCxZdCxoNCDkBFP4YVXa/JzlHEXa+1ZO0Lf9A21sgfUq2DVHGqZXj3Xq0Hgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MjxrtVAgxqLr/BE0SiTBhOOTtte1KtlC2HQ3W5dl5+w=;
 b=LWZj/Ib7QWOnCPjqGz6iqQo5H9hKfh3DMz7LB7bLvFZUNeh2XIWDxgexN6lBrDccloF/PfbKAnGV+Viq7FAUE2PlZQtqN4zjfHbMePZyL0rKE3tqmukoyuswOIr7s2IGcpktNjTfCPiOU3tUZJruYbXkYO+aIrl+yzFxbTKsB+oDnPvubj18BDoMYbucRAv89oxS1ayPTW3U5OlMyRJXDQB62CiHju8LSK+zMrkII2RL/saP2zVEuRK5vjK61B+fnRAwrcyEjAuSINGbRoj/Ae28T1JGSC0dQtAvQx0VYkJpMtHNFDD3DxZb7Jn0B30YIq1YJqDmuHYdBkaXSLdZeQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by PHXPR11MB9685.namprd11.prod.outlook.com (2603:10b6:510:3ca::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 17:57:54 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 17:57:54 +0000
Message-ID: <58250073-c222-4ccd-8503-57e3e1b1217d@intel.com>
Date: Tue, 22 Dec 2026 18:57:50 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 10/13] drm/xe/vf: Add relay service and handle
 PF2VF_OFFLINE_PAGE
To: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-11-lukasz.laguna@intel.com>
 <DM3PPF4C596432847EFA253880DF7C855B08158A@DM3PPF4C5964328.namprd11.prod.outlook.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <DM3PPF4C596432847EFA253880DF7C855B08158A@DM3PPF4C5964328.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0105.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:351::8) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|PHXPR11MB9685:EE_
X-MS-Office365-Filtering-Correlation-Id: f49484d0-374f-402b-d9c9-08df60551a3e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|261028144727099003|10067099003|261021121427099003|261021123027099003|261026140227099003|261009221227099003|261009223027099003|261022105027099003|261022113327099003|261022075727099003|261102123227099003|261026121527099003|6133799003|11063799006|4143699003|56012099006|5023799004|3023799007;
X-Microsoft-Antispam-Message-Info: i35R9ld4K00x7BHxz25tkKByejUEq15/4Ctmsu49EdzxRqbcMVslMiOCX54ijELEGFGsFPIN5TphYgKg7DeNQasM9B+WObpf09HUSlhbNY1qhX0N7qleWLrOsM+bxJtfmGuhQnsOQ61q4hlnZbmgNzSBW6hISROh77BRAKTPmm+t9N03LxEdDx3BWCWUjre3+3edsUBXjtcQ9a7IXUkWtg2ZwzpYETRj+1+Iqi2Wvt58rKroe/eAou5mnejG0GFhiGDfPPvMZS7hTDEUv3o8/zzukmC+aN0vvD6pirrRa0GMfkTF4Lspg8asNVJOAwX+sO5LR9y7Tpm7PBT2LgD0saDXMRyT68Q9OJQ3EMkuJAbxRWaHtlD4z5E7Bi35AtyXQtDfSdSsioTIkeQlfdr8W7zXa9GOOnWx0YM3FqOCcw8ptuFXZwN2T7OYY8aAzbb3+/ShDbe+c1X+DkEFZf/4NAUaiMrn7XIal4bUxPkgpBdKCbIc+a6mu24qV5lKxube9GA0e3eaSCRd1OaMqOw2P6iy13MTwF32AKugO0t/8BEa3rxmQ1WPCvP4QpX+1p9NlAt5zh9WwTm/p/qoakha0eK390lCjwwb+RGdzcMfDl3NP0mJnLY2MgC/V2/NBocvlgxsO83Ib2lKpg7E642XVgooUKVPvqo2+jK5sGSSzGA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(261028144727099003)(10067099003)(261021121427099003)(261021123027099003)(261026140227099003)(261009221227099003)(261009223027099003)(261022105027099003)(261022113327099003)(261022075727099003)(261102123227099003)(261026121527099003)(6133799003)(11063799006)(4143699003)(56012099006)(5023799004)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dk9uT3RsWE5WbmlQYWo4Q3RrcjEwMGx0QXpyMk9pb1V6Zkt0VGVmSEVqWEVK?=
 =?utf-8?B?Uy8vS0JrMDBHWVJGRjBjYTBzNmF6aHhhZjZ3eGxoVmdjczl2MTN2NkZJSS9q?=
 =?utf-8?B?LzlqdGJQQ2I5UFYzUHpaMW9PUWkwUjZtaHVEN1oxL1d0a3RqMGlWK0QyMzFX?=
 =?utf-8?B?WktRRTMvSHZ1VW4xNFJXblpTY3lUdVQrWHZ4bG85TnpEdzNFTzlaVkZ1M3dD?=
 =?utf-8?B?KzAwd2dpL1VBTUFWWDlhdTdxeWNCemZpcDVoVVUwL3ZiK2dYUWxOSFliODND?=
 =?utf-8?B?Y2ppQ2ZvSm51dG1VN2wyV2JzRHdscXg3QlJlbG1XeDNpMVcxT2MzQzBiZXBo?=
 =?utf-8?B?RStaYUwrdlQzUkV1dDR5cFJWNE45VXBvOUEzQ1dYUlk4Qy9OQ29QeUFQR1Jo?=
 =?utf-8?B?N2hBdlhaL01SRWlhMk82djN0UjZ2NlhOZmZMdnk0R1d2MTZkU0EwaHduWU5n?=
 =?utf-8?B?VFZ0NWU2dGtyUmVSY1c4ZHJjTmtPQ3pkWkVlRHdnZWJPK0JwcFNMVjNodTRa?=
 =?utf-8?B?Nmw2RXJBUXVFZGp0V1JzcldXUTRlcnVVR0hwU1UzQVZxRHJEN3Y3VllXRVJz?=
 =?utf-8?B?bjlwYkQxSlZOUXhUNUJoSHhyekZmMitmOUFKN1lVWGQ3THNxamV4ZXhYYURD?=
 =?utf-8?B?K1dYdVNieUVYelNFejFaR2luT0pQOXFucUZwa2drL2xMZTVhYlV5Y3VJMzRR?=
 =?utf-8?B?TEwrV3FCWXNuNGZKOGhxM29SSUhYZzVNRUQxQ3ZQRDFDeHV5eXdHa0RVQjRT?=
 =?utf-8?B?elhmTFdwQ3JkVTVjN1FncWJpbVlOd0lnSHA5eTdpdW1aeisrVzFudlRWSk1P?=
 =?utf-8?B?REM2ZjFWNTgvb3l1Tm5BWFlqK3hZc1BEcDFwUERpRHZVTFNKeUtLM2dRZUtS?=
 =?utf-8?B?cmZoZWdQVXZiUGtrUWxIdmhveUN6Uk55T0lOZjViUDdYWGY4WjhpS0tpYWVK?=
 =?utf-8?B?SE4wZGk0VFZiTVlZRlJFU014NmdrMjRETHNiNmlMR2NoV1R3dXZWclIyMTZo?=
 =?utf-8?B?bEt0S0kxa3NLMnVpTHkyVmVuOGQ3N1IwakZvbERwUlJ4ZDdkVGxCeHZNTW5Y?=
 =?utf-8?B?eVZLR0N1MjBqcnowYXVudWxiK1FVdEIyYlViUmdjc0svZUd3ZzN0NWxtU0JY?=
 =?utf-8?B?MkYreUlVUjhiQ2J2QUdRSWFzQ2VOWnNVZXdvc0hKRHFnUVJUWEtJUTRTaVFz?=
 =?utf-8?B?OFAyUzIxR1dKdVN2SW9ZYTA0M29vSWZtaUtRekdBUnlYVjB0UHY4cStRbHJ4?=
 =?utf-8?B?OXZaWUx1UytucEt0SE8rQ05QeUNqZXpoeFZ1TFdVRVJRTTBCbTJlb3BFczBQ?=
 =?utf-8?B?MkhHTXRHU0xIOUVUcGJYeTdUcXNEV3lKUXN0Nmpmd204T29YS3BXcEZjUHcz?=
 =?utf-8?B?SFJ2cW1QaWhjUXQ2MzFET3kvMU5HaGFLTjhLcmdpRVhvRjFPL2Eva2RsMUpa?=
 =?utf-8?B?dng3V3VTNGt5alN5ZkdlOERqNGlTR092V3VCeUs4L29vWUFMMEYzUmlldjJh?=
 =?utf-8?B?WUNLcmdKY25qQUR2N01rVkFZT2lvckMrTHUvQVA1VEZUMGxlNm4zem1LVTJi?=
 =?utf-8?B?NlFZVW5xRWZ1cTFTTTdvRkhnTkJxNHR3TG03V2FMaktTcUdSUDRZNHEzNFB0?=
 =?utf-8?B?bTE4NlNVVTVkZ3hURGZRNk1OS3A3OUJwRTlic25DbDJwbytFYnA4UHRzcTFm?=
 =?utf-8?B?eXVXQm9VSjNuL0I0b1J6UDczVFBoSEo0aDByTjlsV0lqNVFHRjVRVDl6Y1h0?=
 =?utf-8?B?YkVCUDlCd0pjVjI1ak02bXRra0NibjdVUXY5ZmRTVVdnMFN6bkt5aEN0WTlz?=
 =?utf-8?B?bTduS2cyUTFkcnFMdkxLRGoreFVzZE5ORVE3TVVHNjVJN3RISVB2dEU4c3RX?=
 =?utf-8?B?YTNhU0JNRDF4SDI3bEhkUTJnY1pmU1NFdFpuY1JEOWwvS05VMWpzc0NEdTNQ?=
 =?utf-8?B?dnpuKzg2VHcwNkt2UEVWaXBhZXllTlFNb1lqWGk5TTNxQUFGN0JOK0NuNEdv?=
 =?utf-8?B?bXorTWlBQTRzNFRZdCtaQ0pzbU1lRmM4K253YTg5VVNvektFMzZnak5DblFp?=
 =?utf-8?B?Y3NGRE9vajRjdkVXSXFUUGI0NkdyQ2JMaG1KMm5EVmdFUTVNTDBoWmxZZlRV?=
 =?utf-8?B?WEt1cEFIUU16SDE1Uk9BRmw2VHNudW5iWlhyNDRHK1lOTWhNaS93a0c3ckNO?=
 =?utf-8?B?ZE1GT1VDeTk1a0VpUk5sd3MzblVOMUZ1LzRiTGRRUEpjTXZDN3JDZHEyWkwz?=
 =?utf-8?B?MEhISFdqVW4wYXdsbVVHU0tnM3VDcFRqQS95bEJGQ3g4REIzSzVCNllFSEo1?=
 =?utf-8?B?Q0J3dC96c3FTZFMrUjhRbmdKdGRZdDBrSTBVbm1IWjVEVEFiWGRhdz09?=
X-Exchange-RoutingPolicyChecked: eGs6Mjg3PKpZgjkaNTYScWUYt8mYAD/XXuFz6JHS7ovt5ipS0+IkHQinTo5cTPqXuaJLR7sTWP3/gm4279OWZ1vkQCwaNJSaX+JuroJLRi+AabmHNKoQfj0EZFzt7AnMf/gZ0qXBIvmAC5B8jdCiXjW0eRwNr1KAdvnsV4Knng0LellXzdH6xLUSsO4ieazHUqHfWpjbRm9VMQqc/66j58dzXljVZ4L82YnzsRAOjQV1L4T5S5TI9GNyGx3zlOSSUiWdrHsW6cx4Pwx9kN3vt6HCJhC9AWTcme9xoIj7EBLZZoC/gEk4PgVa705cRCbKkxtKBQTiPDF0NJzf1astjQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f49484d0-374f-402b-d9c9-08df60551a3e
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 17:57:54.0178 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mHWYe7YsGCrfQU/NczY54DDJW67VMt5zoaz8DK9u/sTms8Hxy1I6f1XoP3ULl5cHnPGhMvui/JnOYDbvldBelg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PHXPR11MB9685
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


On 12/22/2026 07:15, Upadhyay, Tejas wrote:
>
>> -----Original Message-----
>> From: Laguna, Lukasz <lukasz.laguna@intel.com>
>> Sent: 22 December 2026 01:45
>> To: intel-xe@lists.freedesktop.org
>> Cc: Piorkowski, Piotr <piotr.piorkowski@intel.com>; Upadhyay, Tejas
>> <tejas.upadhyay@intel.com>; Laguna, Lukasz <lukasz.laguna@intel.com>
>> Subject: [PATCH v4 10/13] drm/xe/vf: Add relay service and handle
>> PF2VF_OFFLINE_PAGE
>>
>> So far the VF rejected all relay requests sent by the PF. Add a VF service that
>> processes them, and use it to handle PF2VF_OFFLINE_PAGE.
>>
>> On PF2VF_OFFLINE_PAGE with the RESERVE flag, reserve the reported page
>> and reply with the retirement status: RETIRED if the page was reserved, FAILED
>> otherwise.
>>
>> Reporting PENDING is not supported. The page reservation helper returns
>> success both when the page is reserved immediately and when its reservation
>> is deferred, so the caller has no way to identify the deferred case and the
>> existing flow treats both as retired. Follow the same approach on the VF.
>>
>> On PF2VF_OFFLINE_PAGE with the RESTORE flag, release the page reserved in
>> the VRAM manager, or cancel its reservation if it's still pending.
>> Reply with RESTORED, also if the page was not reserved, FAILED otherwise.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> The protocol handling and validation in `xe_gt_sriov_vf_bad_pages_process_request()` and `xe_gt_sriov_vf_service.c` look clean and well-structured.
>
> Below Sashiko comments worth to check :
> . [Medium] drm/xe/vf: relay worker not quiesced on suspend, FLR, shutdown, remove
> . [Medium] drm/xe/vf: relay worker races with device remove, suspend, and shutdown
>
> Otherwise:
> Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

Thanks for the review! For remove, I'll add a fix in v5: the
PF2VF_OFFLINE_PAGE handling will be guarded with drm_dev_enter(), so
nothing is touched after the unplug, and the unplug waits for an
in-flight request.

Re-querying the bad pages after a GT reset, VF FLR or migration is
already left as a follow-up (see known limitations in the cover letter).
Quiescing the relay worker on suspend, FLR and shutdown fits naturally
into that work, as requests arriving during the transition need to be
recovered by the re-query anyway, so I'll handle it there. Btw, it seems 
that
the native page offlining (hw_error_work) isn't quiesced in these flows
either.

> Tejas
>
>> ---
>> v2: Clarify in the commit message why PENDING is not reported (Piotr)
>>      Add explicit IS_SRIOV_VF() check in relay_action_handler (Piotr)
>> v3: Handle restoring pages
>>      Reject requests sent to the non-primary GT (Piotr)
>>      Treat wrong PFN as a malformed requests (Piotr)
>> v4: Check for DGFX the GT type earlier (Piotr)
>> ---
>>   drivers/gpu/drm/xe/Makefile                   |  1 +
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 89
>> +++++++++++++++++++  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |
>> 4 +
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c   | 56 ++++++++++++
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h   | 16 ++++
>>   drivers/gpu/drm/xe/xe_guc_relay.c             |  7 +-
>>   6 files changed, 171 insertions(+), 2 deletions(-)  create mode 100644
>> drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>>
>> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile index
>> 01dcdb087609..8bac6f2a14a3 100644
>> --- a/drivers/gpu/drm/xe/Makefile
>> +++ b/drivers/gpu/drm/xe/Makefile
>> @@ -176,6 +176,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \  xe-y += \
>>   	xe_gt_sriov_vf.o \
>>   	xe_gt_sriov_vf_bad_pages.o \
>> +	xe_gt_sriov_vf_service.o \
>>   	xe_guc_relay.o \
>>   	xe_memirq.o \
>>   	xe_sriov.o \
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> index fadde0fa1eca..87e41977580d 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> @@ -50,6 +50,24 @@ static int vf_reserve_bad_page(struct xe_tile *tile, u32
>> pfn)
>>   	return err;
>>   }
>>
>> +/* Return: 0 on success, also if the page was not reserved, or a
>> +negative error code. */ static int vf_restore_bad_page(struct xe_tile
>> +*tile, u32 pfn) {
>> +	struct xe_vram_region *vram = tile->mem.vram;
>> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
>> +	int err;
>> +
>> +	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
>> +	xe_tile_sriov_dbg_verbose(tile, "Restoring bad page %#x\n", pfn);
>> +
>> +	err = xe_ttm_vram_restore_page(tile_to_xe(tile),
>> +				       vram->dpa_base + ALIGN_DOWN(offset,
>> PAGE_SIZE));
>> +	if (unlikely(err))
>> +		xe_tile_sriov_notice(tile, "Failed to restore bad page %#x
>> (%pe)\n",
>> +				     pfn, ERR_PTR(err));
>> +	return err;
>> +}
>> +
>>   /* Return: 0 on success or a negative error code on failure. */  static int
>> vf_query_and_reserve_bad_pages(struct xe_gt *gt)  { @@ -143,3 +161,74
>> @@ void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>>   		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe),
>> continuing without it\n",
>>   				ERR_PTR(err));
>>   }
>> +
>> +/**
>> + * xe_gt_sriov_vf_bad_pages_process_request() - Handle
>> PF2VF_OFFLINE_PAGE.
>> + * @gt: the &xe_gt that received the request
>> + * @msg: the PF2VF_OFFLINE_PAGE request message
>> + * @msg_len: length of the request message (in dwords)
>> + * @response: placeholder for the response message
>> + * @resp_size: length of the response message buffer (in dwords)
>> + *
>> + * Depending on the request flags, either reserve the bad page reported
>> +by the
>> + * PF and reply with the page retirement status, or release the page
>> +and reply
>> + * with the page restore status.
>> + *
>> + * This function is for VF use only.
>> + *
>> + * Return: length of the response message or a negative error code on failure.
>> + */
>> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32
>> *msg, u32 msg_len,
>> +					     u32 *response, u32 resp_size) {
>> +	struct xe_device *xe = gt_to_xe(gt);
>> +	u32 status;
>> +	u32 flags;
>> +	u32 pfn;
>> +	int err;
>> +
>> +	/* this action is available from ABI 1.1 */
>> +	if (!xe_sriov_vf_is_negotiated(xe, 1, 1))
>> +		return -EACCES;
>> +
>> +	if (unlikely(!IS_DGFX(xe)))
>> +		return -EOPNOTSUPP;
>> +
>> +	if (unlikely(!xe_gt_is_main_type(gt)))
>> +		return -EPROTO;
>> +
>> +	if (unlikely(msg_len > PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
>> +		return -EMSGSIZE;
>> +	if (unlikely(msg_len < PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN))
>> +		return -EPROTO;
>> +	if (unlikely(resp_size < PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN))
>> +		return -EINVAL;
>> +
>> +	flags = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS,
>> msg[0]);
>> +	if (unlikely(flags & ~(PF2VF_OFFLINE_PAGE_FLAG_RESERVE |
>> +			       PF2VF_OFFLINE_PAGE_FLAG_RESTORE)))
>> +		return -EPFNOSUPPORT;
>> +	if (unlikely(flags != PF2VF_OFFLINE_PAGE_FLAG_RESERVE &&
>> +		     flags != PF2VF_OFFLINE_PAGE_FLAG_RESTORE))
>> +		return -EPROTO;
>> +
>> +	pfn = FIELD_GET(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN,
>> msg[1]);
>> +	if (unlikely(!vf_is_valid_pfn(gt_to_tile(gt), pfn)))
>> +		return -ERANGE;
>> +
>> +	if (flags == PF2VF_OFFLINE_PAGE_FLAG_RESERVE) {
>> +		err = vf_reserve_bad_page(gt_to_tile(gt), pfn);
>> +		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
>> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
>> +	} else {
>> +		err = vf_restore_bad_page(gt_to_tile(gt), pfn);
>> +		status = err ? GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED :
>> +			       GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED;
>> +	}
>> +
>> +	response[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN,
>> GUC_HXG_ORIGIN_HOST) |
>> +		      FIELD_PREP(GUC_HXG_MSG_0_TYPE,
>> GUC_HXG_TYPE_RESPONSE_SUCCESS) |
>> +
>> FIELD_PREP(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, status);
>> +
>> +	return PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN;
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> index c62ab3e880ad..b854970a1e54 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> @@ -6,8 +6,12 @@
>>   #ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>>   #define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>>
>> +#include <linux/types.h>
>> +
>>   struct xe_gt;
>>
>>   void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
>> +int xe_gt_sriov_vf_bad_pages_process_request(struct xe_gt *gt, const u32
>> *msg, u32 msg_len,
>> +					     u32 *response, u32 resp_size);
>>
>>   #endif
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>> new file mode 100644
>> index 000000000000..3a10bf4e061f
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.c
>> @@ -0,0 +1,56 @@
>> +// SPDX-License-Identifier: MIT
>> +/*
>> + * Copyright Â© 2026 Intel Corporation
>> + */
>> +
>> +#include <linux/bitfield.h>
>> +
>> +#include "abi/guc_relay_actions_abi.h"
>> +
>> +#include "xe_assert.h"
>> +#include "xe_device.h"
>> +#include "xe_gt_sriov_printk.h"
>> +#include "xe_gt_sriov_vf_bad_pages.h"
>> +#include "xe_gt_sriov_vf_service.h"
>> +#include "xe_sriov.h"
>> +
>> +/**
>> + * xe_gt_sriov_vf_service_process_request() - Process GT level SR-IOV
>> request message from the PF.
>> + * @gt: the &xe_gt that received the request
>> + * @msg: request message
>> + * @msg_len: length of the request message (in dwords)
>> + * @response: placeholder for the response message
>> + * @resp_size: length of the response message buffer (in dwords)
>> + *
>> + * This function processes `Relay Message`_ request from the PF.
>> + *
>> + * This function is for VF use only.
>> + *
>> + * Return: length of the response message or a negative error code on failure.
>> + */
>> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg,
>> u32 msg_len,
>> +					   u32 *response, u32 resp_size)
>> +{
>> +	u32 action, data __maybe_unused;
>> +	int ret;
>> +
>> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>> +	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
>> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) ==
>> +GUC_HXG_TYPE_REQUEST);
>> +
>> +	action = FIELD_GET(GUC_HXG_REQUEST_MSG_0_ACTION, msg[0]);
>> +	data = FIELD_GET(GUC_HXG_REQUEST_MSG_0_DATA0, msg[0]);
>> +	xe_gt_sriov_dbg_verbose(gt, "service action %#x:%u from PF\n",
>> action,
>> +data);
>> +
>> +	switch (action) {
>> +	case GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE:
>> +		ret = xe_gt_sriov_vf_bad_pages_process_request(gt, msg,
>> msg_len,
>> +							       response,
>> resp_size);
>> +		break;
>> +	default:
>> +		ret = -EOPNOTSUPP;
>> +		break;
>> +	}
>> +
>> +	return ret;
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>> new file mode 100644
>> index 000000000000..d2a0864c234e
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_service.h
>> @@ -0,0 +1,16 @@
>> +/* SPDX-License-Identifier: MIT */
>> +/*
>> + * Copyright Â© 2026 Intel Corporation
>> + */
>> +
>> +#ifndef _XE_GT_SRIOV_VF_SERVICE_H_
>> +#define _XE_GT_SRIOV_VF_SERVICE_H_
>> +
>> +#include <linux/types.h>
>> +
>> +struct xe_gt;
>> +
>> +int xe_gt_sriov_vf_service_process_request(struct xe_gt *gt, const u32 *msg,
>> u32 msg_len,
>> +					   u32 *response, u32 resp_size);
>> +
>> +#endif
>> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c
>> b/drivers/gpu/drm/xe/xe_guc_relay.c
>> index 742db99c7dc5..145bbb30b41b 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
>> @@ -20,6 +20,7 @@
>>   #include "xe_device_types.h"
>>   #include "xe_gt_sriov_printk.h"
>>   #include "xe_gt_sriov_pf_service.h"
>> +#include "xe_gt_sriov_vf_service.h"
>>   #include "xe_guc.h"
>>   #include "xe_guc_ct.h"
>>   #include "xe_guc_hxg_helpers.h"
>> @@ -691,10 +692,12 @@ static int relay_action_handler(struct xe_guc_relay
>> *relay, u32 origin,
>>   	type = FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]);
>>   	relay_assert(relay, guc_hxg_type_is_action(type));
>>
>> -	if (IS_SRIOV_PF(relay_to_xe(relay))) {
>> -		if (type == GUC_HXG_TYPE_REQUEST)
>> +	if (type == GUC_HXG_TYPE_REQUEST) {
>> +		if (IS_SRIOV_PF(relay_to_xe(relay)))
>>   			ret = xe_gt_sriov_pf_service_process_request(gt,
>> origin, msg, len,
>>   								     response,
>> size);
>> +		else if (IS_SRIOV_VF(relay_to_xe(relay)))
>> +			ret = xe_gt_sriov_vf_service_process_request(gt, msg,
>> len, response,
>> +size);
>>   		else
>>   			ret = -EOPNOTSUPP;
>>   	} else {
>> --
>> 2.43.0
