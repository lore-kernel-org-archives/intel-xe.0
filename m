Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2E23606A32C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 13:30:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fjRc75BM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 75E8D10EFC0;
	Mon, 30 Nov 2026 13:30:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2CC3610EFDB
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 13:29:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796045397; x=1827581397;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=M+hPNRmbIbqwC/JXm4NyK4YrKT7dBTMvG2NlWpvnq6s=;
 b=fjRc75BMCtT03qXPcXVHJEbFjL1msufEKRB7K7F5XvFN1qmZGfvRxYoc
 pkgNPZK2y5ngkD11eRqdE13qvai7MvYoBx73ApeCeREHMppIIg1ms71MP
 axK/ABaQTinj7WroR0YSqoqTy8WX+6c55D4WA9SWdSKdBsg3N8Kfvq2qt
 4Dt4qPW9D/d0eC3bpN6qKsLxnaWGdgnDfrE977RZ5E0lcRw8q1xiDk/me
 wwcsDoTDnsw3nJrUtcV5Kq0bUdVBQJwrOXB3Dus0blJI4Zn/S44wIJot6
 34yQWW+oQyO4V91WFo8gX9qdevel6BRHm5OiF7cxc2PpLkIxRY3KbIgzt w==;
X-CSE-ConnectionGUID: TrmI9CKDRLiD12I4tR/DMQ==
X-CSE-MsgGUID: M9GEiL31SwmmW9xbIe64Jg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4881823"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4881823"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:29:57 -0800
X-CSE-ConnectionGUID: 2f7Z+FNlTQ+0vaf59XI51w==
X-CSE-MsgGUID: BfjaQoHNS2KH+4yFMDySTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13168548"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 05:29:57 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:29:56 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 05:29:56 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.59) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 05:29:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PbHJdVV1vImnsaNGmmaIOAkYmuXsxX5rAwB3c7LLbBQ58v0yKk8rCLEjwxPZw8xl9NF9EN8sP0usbp5qaOf7CUPDdoQtXS7V/xuAkLJOnLQDcoC88I+QZmc+5B0A6RhHtE44V2EjC8NS7Ag+U/b9GUGm3BVVHK7B1UrhrnJy9oHojF/KNlzwPAEXISeYut5lyTHDVHKMOAolnws0utuC2fSeWR+U+7P0oZ/xVFVFih7x6Dizy1jNkH1Gj3Y9xRduobEZ1/Lv5AjXfJgh8EfJ7skZgKe8CdJJ2ymhn5oiXm23kD8XLDRIKq6dwkmXb9GKzQvlWoIAX4gEIha0uiOtWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M+hPNRmbIbqwC/JXm4NyK4YrKT7dBTMvG2NlWpvnq6s=;
 b=rumFMkn7uwZaYRaC4SnEx5FO0ivZDCLVzJj0GDZylRoDgmzOQBW/R/yLoxNqAu7IUTxyJLIsMaM4Exv9/0/FwlFu2NmvzuHUrETe20Mznt34GGZf86lfG+il6Plsy3xtrnr6fLRwAHJAJrdFFVBd63LS78W9jxXsUNi/IjEwFaNXMunGZOZ8lwvBHlwa33xDZj5zBiOJrRBNGlb9OUnTRuj0pk788IbBkOfOQUG6jDaQOQEzgk86lpdrgvc+8nqexxNnFbjm0j2cmRlYBy6BWDLrh0L0JuxBgqafmvG0c6Q4MHATfEO+CC+JtDoYdcpw1XVk34Wdg1jLUiBobq2ZKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 DM4PR11MB6017.namprd11.prod.outlook.com (2603:10b6:8:5c::18) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.11; Mon, 30 Nov 2026 13:28:38 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 13:28:38 +0000
Message-ID: <25b60847-422d-4916-bf5a-ea5e1eed4c0b@intel.com>
Date: Mon, 30 Nov 2026 18:58:29 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/xe/xe_ras: Downgrade software-caused core compute
 errors to info
To: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <raag.jadav@intel.com>, <anshuman.gupta@intel.com>,
 <mallesh.koujalagi@intel.com>
References: <20261123091356.1877750-1-ravi.kishore.koppuravuri@intel.com>
 <20261130084522.2247884-1-ravi.kishore.koppuravuri@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261130084522.2247884-1-ravi.kishore.koppuravuri@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0216.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::12) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|DM4PR11MB6017:EE_
X-MS-Office365-Filtering-Correlation-Id: 38c2a8a9-f187-46af-81db-08df4ee5d776
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10067099003|56012099006|11063799006|261022113327099003|261022105027099003|261021123027099003|261021121427099003|261022075727099003|261009223027099003|261009221227099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: 7n481JXqkpv8X9nruAXvwo8uIq8qxgSKUPM8U48kDxuUWkHXxRdZZcj/yKfj7L7ztznZ4dnTYT2LSAj/VOZDdvE9ybhB76bHAzuH12NXiVdKUwG/SLSkgR4/iZMv0m7U0imOniQwUFQAu8ru+sr4imR8WUvnvKu+Ipg/Te6unaL50vQ79oAQ86p7FdwdvuFRk5+LRn7ws9lSHxsB1BGGHITmTWJ5A71JYuJlZ1x5G2tRYNembCusNueKyglDYRia1kELBrHrPFRv8YJZ6RIop6vWWiSrN4DV7ySrFBEh1GO2va27HwHPS0KiGQEyC+iUtfUYyISQ0tT8cQgjP4GUWBlSnnS3HDJvWccnLiJdWR2cfRULAEc160RQWQ5cG/gUqgGjUKKy7AXhUh7sij5fpax10kmXJGEeegghBV6dM5Z150LIHo3WWGgX51xHmNKIkRrVDNZx6q3gsFeAtUsCKeoD0+rYukWOv379ombICYOjaboteyhH9ltPMGP0YwfDhabqWGzEWeTnWZV0OnEQABcaUXVRM8NzkiRsxJTH1XfFRY0T7fL9CyviAkc1BPuJvN7iO1Kbom88s882X5S/omQWQlXbMkLO1vJrnuXGuWTNZhZENri0vIUk2aPaek7JzOa62ekytYW6fTRr7oxHrxDB5SB9KeiEQxjyfpZJx0I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261022113327099003)(261022105027099003)(261021123027099003)(261021121427099003)(261022075727099003)(261009223027099003)(261009221227099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bWVyVE92VWJmQmtzZGZKV2Q4TStJWmo4clFFNUNwYWxtTGtwSTdWdWZwajJj?=
 =?utf-8?B?UER0aU9hMnV3d1VEVE1ZWSthL3dFbTMzMTlOWkQxM1NOUWYyOVB4M3lWMUJk?=
 =?utf-8?B?N3dPcUNoQWNCdVh0dXkxMFJ2N3Q2MWlqcTN1TG1rWnVlbEhtOGQ5d2FrWW5z?=
 =?utf-8?B?WjVKcnF6a0dnT2ZqanNOQmNjRVpQTFRYVGQxWFM0aHZYWnJPdmQvdnhDUmQy?=
 =?utf-8?B?eEFEWlJieW1JL2ZFaUFzaFYzU0NMbWwvSjBhV3ByTnFYZFp5TXFHei8zaHV2?=
 =?utf-8?B?bWd2cjF5OXRvbFFoamJxNUZOWE8wbndab1VpU3RYekwwYXFaczV3TzQyNE52?=
 =?utf-8?B?Q1ozYThVOHp6SS9LaTk3UTBDeHB0Q3ZSVTlMaGFldTFodStiVllEZ0Q1dU1w?=
 =?utf-8?B?bW1Oc0FLWkE2SXdScFRTYUE4dno2QlQ0czFHMktRUUhPVXlOd0VDRmxLOEJk?=
 =?utf-8?B?QXFTUDlJWmF6cUgxbTh5akdDTWRmQm1YaDRhUTAvd0ZPaklNUjVzbEY0bENY?=
 =?utf-8?B?TGphZ29sRHFLUldMQ3RoMDFmdzh0d1RibDNZZVBLR25velE4WklsbXM1VGp1?=
 =?utf-8?B?QS9LcENvdVBUaXZwNm0wQUUrRk9lRnZLMVpjaFcxWlE3ZEtOYTNvTWVWSGV2?=
 =?utf-8?B?ZjRwVW15NmNUZktVQ3dJZzRrZVlzZkZ5cDlaY0xQaEltOGY4aUJ0TVI5R1BC?=
 =?utf-8?B?L2VjUWZYNDVjUncrcWsycDdQSFhhSmtRY1JEZmNhMUxQT0ZSODZJbUJWMkFH?=
 =?utf-8?B?Y3dWc0JZQ0pUUWF6MExqODBXczBBeVArT3FIS3J6RDYrS0lxQlMzTSthSGJJ?=
 =?utf-8?B?U0RDTjZJaFkvZEc5dWY3RzVFR0NCQVYwTkROVlk2VHluUkdnNm81aFdtSmcx?=
 =?utf-8?B?ZkUraUNzci91QWN5cWZZK0NLNzFFT1dhK3NmSzE3VGU0MnJEb0t0cktteDJN?=
 =?utf-8?B?MTlmdFVkM1N3M05lRW5MYTE5SnVaVG04SFBHS2RNNi82YWZwdDJ2V1NJRGh2?=
 =?utf-8?B?MVJ5WGVSWWkwY3Exc3lHTjRYZXJwcUJJUTQ5SlZsMFowOW9NRExBUG1Ickd0?=
 =?utf-8?B?dVBXYjlvWmxnbTljdnB1RmEyRVcwRllnZGJva2RHYk5CYW5uTnJJQnRaY3hU?=
 =?utf-8?B?V2wybVBtWWprME5relJITXBwMGRiMG1FVmRodnpxdDUrTDh0K1J6RGpJQmsv?=
 =?utf-8?B?RkhTaTdQUFMrVjAzeHp5MUVoSWMzRjN2R3EzUUFGam96QVYzVTNJMXplcGFQ?=
 =?utf-8?B?ejBGSWFlYndlUFNISkh4VmsxcTR6RkpOQVZWblBDMEpXTXBtTGVDU2dKNWRY?=
 =?utf-8?B?a2poOFhqcGtxVTFOY1pNcGIxYnZkejByUWxtNDhnOGhsbU5EK3htYnV1TzVp?=
 =?utf-8?B?akowMXB6a1VYcnh6aGUzVklCV1lpZkpydVhFZCtCU2MybDhUbFFJeVZMaDdE?=
 =?utf-8?B?dWdhOXlDcWVyL0ptNTV3NmdmVi9iL0VOV1JZOFdWYUV2Q3J4SVlkVkw1MElo?=
 =?utf-8?B?RTBFMVNQc3VkOUxTNTFGdDBjQ05IWmxBU3BRcnZ6cHM5TTY5SzYvNDlha2hp?=
 =?utf-8?B?RWRVeDlOV2JFalNqU1dOS1Z0ZG5jN0FMVUlRVTN5QW1wbmIyWDZPQ1ZZSHRl?=
 =?utf-8?B?aXZKMElRMWFpanBkemNwV0FCd2FsZlc4eGV3WUIrY1h0ck9hN3FINkpCa2g2?=
 =?utf-8?B?TlNGUHZjVG1XeHpNK1JqTlhzN0ZhK0orOW5zN0FEbkFiWkxVSGpwYmVUaldz?=
 =?utf-8?B?N3A5UGcxd0RkRExHMDBsVWtVOHR0UC9Ubmp2L1BBeUx2WEhLQmxYc0ZiVllR?=
 =?utf-8?B?bFBjUkVKTmxqL3paU1BIR1RJbk1xcDZJakhYRi85QWRBZG4vN2RNUkVseTNG?=
 =?utf-8?B?OTBCZlFSMEU4VlFIaFVpeTl1OWFHYy9zeHdtYkg5SGc3eGxJYkZETWJHb1hG?=
 =?utf-8?B?M3BWS294TTZlVzA3TFJSbVBhU3hxa01ZQnY3d3RQZXRGdTNZR2txUkdIbHZI?=
 =?utf-8?B?MTNDZm5rcUhGNFVKRUFDK3JxRmxKQUV5TDJIZTR1YXM2SnNid0tsQ0RmbGlp?=
 =?utf-8?B?b04ydmFkcFkvaUhLNS9UQUcwZkwyS2w1b0UyVVM3NzR2ejU3UFlDbHByWEZS?=
 =?utf-8?B?dUExUU5yekxGRUhzTFo5WGtiT0gxTTNFL3lOUUJMNDFOK2ZKQ0xwUHpkaklT?=
 =?utf-8?B?N2V1Sy90cUZGY04rL3dhK2o5TFJmQkYyNWwycGVPenRuK0JxT2lHY0t5NU9P?=
 =?utf-8?B?Y2Q0UEl6RDBmN2doZlE4dy9vNlU1elNvdTVTZjVteU15NzRyVFFldm1JZHFk?=
 =?utf-8?B?a1FBUVI4bzdHMmxOM2hFOGlOYWY4ZCtyUlNMYis0bDJJN3YvTzAwQT09?=
X-Exchange-RoutingPolicyChecked: DeA6+atXco4YxTA7Y+XQxWAFzX+4vjLTI3ePTzKFIPk2noPWlwMvWIAEhhEJlg6TJQaT3iNYP2CqURXIjTAZLLfVpJw6lOmg6L4q75FazVafqhaxVIFwxR7yYhrImL/jtrflBiOaFu5SwmZc0O+C1qr/EbfbA5fVAvaeF3yfLP9dje5C2DKMz5spzDRNKmqmrB2iUplUZYcQlyyUk7zurJNUH2lNC9PxoQOxOU/CWDqGIxc5KahfTud/m0kXANb8/tPNH74VByaCk+TlPQFX/AZA60O1oa5IpCY/iArEhGgzpf5cNbnKadcyNKAEGWORBB69n78wXpJ3cxejzgcj0Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 38c2a8a9-f187-46af-81db-08df4ee5d776
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 13:28:38.3109 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UQPqkefYGDsrpFXjOG+W5EHe2/k6mcBdtTV0NIe43eIH/44Jg2t/pSIXqqh7xxC6Ar0mPSXK0t6AsC1AFIGmMw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6017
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30-11-2026 14:15, Ravi Kishore Koppuravuri wrote:
> Unhandled application page faults are reported by the hardware as local
> core compute uncorrectable errors. Users reading the resulting SIGID 203
> log treat it as a hardware failure, although it is a software error.
>
> For CORE_COMPUTE errors with cause address range error or page walker
> error, which are usually caused by application programming, log them
> with CPER_SEV_INFORMATIONAL
>
> Signed-off-by: Ravi Kishore Koppuravuri <ravi.kishore.koppuravuri@intel.com>
> ---
> v2: Downgraded software-caused core compute errors to info severity
> ---
>   drivers/gpu/drm/xe/xe_hw_error.c |  2 +-
>   drivers/gpu/drm/xe/xe_ras.c      | 19 ++++++++++++++++---
>   2 files changed, 17 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hw_error.c b/drivers/gpu/drm/xe/xe_hw_error.c
> index 86b29f282837..713a7c7435e3 100644
> --- a/drivers/gpu/drm/xe/xe_hw_error.c
> +++ b/drivers/gpu/drm/xe/xe_hw_error.c
> @@ -460,7 +460,7 @@ static void hw_error_source_handler(struct xe_tile *tile, const enum hardware_er
>   	 * system controller.
>   	 */
>   	if (xe->info.has_sysctrl) {
> -		drm_err_ratelimited(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
> +		drm_dbg(&xe->drm, HW_ERR "Non-fatal %s reported\n", severity_str);
>   		schedule_work(&tile->hw_error_work);
>   		return;
>   	}
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index d14ee40d0440..ddcdc2394e03 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -41,6 +41,11 @@
>    */
>   #define  GLOBAL_UNCORR_ERROR		2
>   
> +/* Cause of core compute errors */
> +#define CORE_COMPUTE_CAUSE_TYPE		GENMASK(11, 9)

cause is already part of structure and is the entire 32 bit value.
These bits should be specific to a type. Please use that and move this 
to _types.h

> +#define  CAUSE_ADDRESS_RANGE_ERROR	2
> +#define  CAUSE_PAGE_WALKER_ERROR	3

Redundant use of the word cause .
%s/walker/fault?

> +
>   /* Severity of detected errors  */
>   enum xe_ras_severity {
>   	XE_RAS_SEV_NOT_SUPPORTED = 0,
> @@ -560,12 +565,20 @@ static u8 handle_core_compute_errors(struct xe_device *xe, struct xe_ras_error_a
>   {
>   	struct xe_ras_compute_error *error_info = (void *)arr->details;
>   	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
> -	u8 uncorr_type;
> +	u32 cause = arr->counter.product.cause.cause;
> +	u8 uncorr_type, cause_type;
>   
>   	uncorr_type = FIELD_GET(CORE_COMPUTE_UNCORR_TYPE, error_info->log_header);
> +	cause_type = FIELD_GET(CORE_COMPUTE_CAUSE_TYPE, cause);

Same as above

>   
> -	xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
> -		    "Uncorrectable error detected, type %u\n", uncorr_type);
> +	if (cause_type == CAUSE_ADDRESS_RANGE_ERROR || cause_type == CAUSE_PAGE_WALKER_ERROR) {
> +		xe_log_comp_info(xe, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
> +				 "Uncorrectable error detected: considered a software error,"
> +				 " usually caused by application programming\n");

Are we sure all these types are as a result of application programming?
Why not just use software error.

Also do we need cper for this if its software error?

> +	} else {

Unnecessary {}

Thanks
Riana

> +		xe_log_comp(xe, cper_sev, CORE_COMPUTE, &arr->counter, sizeof(arr->counter),
> +			    "Uncorrectable error detected, type %u\n", uncorr_type);
> +	}
>   
>   	/* Request a reset if error is global */
>   	if (uncorr_type == GLOBAL_UNCORR_ERROR)
