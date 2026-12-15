Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0376E606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 04:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aRzstbgl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BF15E10E323;
	Tue, 15 Dec 2026 04:21:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44E4C10E341
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 04:21:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797308488; x=1828844488;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=GtTx7EkWDIYwuVbNMfj4qgs9nkO5n1+qAdKxMP0ejpk=;
 b=aRzstbglBVJN0kVXmApHHn4FHBfafVMDM2OIWO35SJSMdkgjNlrwP8lx
 T0dbtkBg9Q7CJ6XOcakm8BBlgJ4pJp69IXqFMyktT8WeXxCMGfFi/0g55
 FbnfqN+AmKB09TzijtwMvvLDXcb0EBjBCCcyEfmP3xMj8YNv8JKP0aaKQ
 9SJ6bhEKRWd94YVGUJhIeASOEodaHoSKvensr1BldnM6wt56ioL4I6c+W
 abHoVALGQXOTsCWaGOJdh1zDjaydTiAxEWMlcPeWAvnLV2KolnbPyZ/wy
 Nbiset+s5649P7lXIeIt+xl3wb1Bq2XJOx8sopZMrWAWHAGYIm9dua+i6 w==;
X-CSE-ConnectionGUID: /hx94rmRSN6ZmZ9FvqEIGg==
X-CSE-MsgGUID: F7+ZDcoTS1+e3WVrvSF1ww==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6425430"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6425430"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:21:27 -0800
X-CSE-ConnectionGUID: /h2m+TkNQ/eZSP7RZAN3aw==
X-CSE-MsgGUID: dXlJ28UDTOGvMbtan7oWPA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16771257"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 20:21:26 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 20:21:23 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 20:21:23 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.60) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 20:20:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=P268E8louuDFN4UiK1kk9ogdIz79wK/77Wh00k0eeSxIzvwTQ7KZDGcjPFXETFpdJFgsiaUA81xYftt26dkkZsNkPjv2DgSXRBdnQP8eXRS4mWRyFisZyCaaT2rvQL2AFYCMK3MFITkU7IhjtgoPwafWoNtN/9JL5k369J2EUnpikSwBvR0C1SgqWSLTQkH27k+FcYDZxz5PoJ5z2oiEQPZlIcH888udsyepOwR+EUVjE1Kpg76zJVMTmKCIY/faUP0BaqKrZZ+OdX3n2B/IWj3aGulpPisqLXrm0YZRwR47sspOXfJUQYGe+GfqqlqfigfLbpGj6K0eWrohBDSdzA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GtTx7EkWDIYwuVbNMfj4qgs9nkO5n1+qAdKxMP0ejpk=;
 b=V4WpOb/lk6UeuQ42b9uIqS1ibXsR0eU4dPTC+8pFPfqhKJujysytBq8ideaK0D78YIhGBf4PUrkEiIw7RGBvXdXaPRVHWgJ+n/mARET5FE1oGUL5NUMozazgK1MgEiV+3URnXJShlUlXdzjcBa93Y4D3Wkd8S+qojYSo2q234n49vxEgHtJQOgkyhj+Gder348I4UPWN7+6aPXHIX9wrDAcyVpNegMV0TpUv5WP6JGojVFGkhwQ7cyqcd6ezINPYRpBU1ZO9U4zdsWE+FBz3CN/I61Fmm0n4asMufFoBFuGKRIIikBeiU4EVJLrIa9XX/CtdBDLNXql14/dh8AzVXg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by CY8PR11MB7134.namprd11.prod.outlook.com
 (2603:10b6:930:62::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.18; Tue, 15 Dec
 2026 04:20:48 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 04:20:48 +0000
Message-ID: <4d54d467-55d0-4aca-81db-3908cee9dced@intel.com>
Date: Tue, 15 Dec 2026 09:50:42 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 03/14] drm/xe/vsec: Cache the telemetry GUID of each
 PMT record
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>
References: <20261215033532.2970763-16-rodrigo.vivi@intel.com>
 <20261215033532.2970763-19-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261215033532.2970763-19-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0018.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:179::17) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|CY8PR11MB7134:EE_
X-MS-Office365-Filtering-Correlation-Id: bce40ecf-0d98-4339-82c6-08df5a62cbe6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|4143699003|261009223027099003|18002099003|22082099003|260925021911599003|260925022911599003|260925021311599003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022115727099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: 0bR8CqDiJ0lqeN0+dSwVypdPar5Yo1POVlAoMG3jobGMZdUAgO+UkebTTnBAv8ejDqgI63B8XEU4A/neDyc8SiVynW/b5/fYZrZpucXRG9TB+s/uXmnZtPNOwnwkRq+p5f3hRfHjNBdT5S3lpcxsAxmfEL6FAhqsklMPrbG72pVnzw+FWpqHcNXvZEPXwlP1/ebH4V4URNS0ef+q34Wtw02lFd717cxFLKrZfFfFHkvIH6cmgtgT76AJOxOnGM9FFm9jlzT4VvxRgPYjbP8uMYhBGov8JBJtStZwoZxhNgO+LG8/Rh6aiTyP2OwCf10I8ps65P9eJpPpKa9QYF67VPhoXaFrJIUQKlU6bU9YsTKje1NuBr73H/oVLbPuGR+eZaubv8jCaSjCC4JXIrnZssoduawZUdtN39Bp+8LoUKGszK4ZO3f6md410YoIPK5smqFloTpV57qP9KRuaMI3NMfJ8x+EpdAsYcIpLcQ+PEQ2XqDluBelV9MerZKVs1MObbYdJ8sCVFEJ0PwAfpF6PjGAlAdEqvhQlpI8nMPa0aAcEXx8bZzGOX4p7x4PNKBKh/X3JYfNhNDUsp6RwROdBd4w/Z4BMMf3fnKp9NoqXDbpb2CQiapGdMiUSL+v+nO0gXyLBNc/W8BwyaEaqEK61QUK9IUEVzzZmTOOmZw16Ng=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(4143699003)(261009223027099003)(18002099003)(22082099003)(260925021911599003)(260925022911599003)(260925021311599003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022115727099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MTNDS1NiSVQxdUo0cFVhL1RURTBJS0VRRW8yMkl2MzFITDZYREwxWHZmSGhJ?=
 =?utf-8?B?N2pMQldpRHhGYWROZXp2S0tITnJQek5sYlRmODdEVTY5UXdlcHp4WEZxSGMz?=
 =?utf-8?B?aHVIcnBwb0s1cWplbVAwcCsvbmpKb2EweTBGa1dxektVdEptR3EzS1QzT2FL?=
 =?utf-8?B?a2ZvWGdSUEN6QkF1WWVndjkyZDVoMFVnSmUyWlNRc3piODJsT1VDUGloakZj?=
 =?utf-8?B?RFlZcnRZTTkrYWZGV3RNQm5tRG0zZmlBRW0vOUJBenBxZjdrUW9qL0k1M0Vx?=
 =?utf-8?B?ay9qbEpuS0svSmRnQjRGQlF3TERld3ZVNVRIK3N1VENUcWJrMmhTZWhFTXRR?=
 =?utf-8?B?SkhBY1hac2FCdGt4TVUwbWNaRTRGUG5lSWJHaGZ5U2VDbzFUTVZLaE4wU2Vh?=
 =?utf-8?B?d2JBNFgzSGRNNEc3cVF1U3hTY294NU05WWhuNTlscGJaaFNTUjBnRFh2eitX?=
 =?utf-8?B?c1VWa1pibWVsdTZTWUVVUGhmRm5kR05WVlhEY1R6QmtZZWxOVUVZamZnQllz?=
 =?utf-8?B?R1c4TWlMRlZUR3NaTVl4SGpzcjV1dGJHVmFGOUJuVUEyMWQwM0pHb3NkWFFR?=
 =?utf-8?B?b21RWGk0MkRQUWpVVE42ZGthZ3piZ05uUXRGZHVWWmN1dFdtcnZ3enVQMy8y?=
 =?utf-8?B?MHNnZjg2Wk9WNUV1aVRTTUZaKzBWeDBOUTVoemJJMDF5d0lBWkZjT3ArYmYz?=
 =?utf-8?B?WlA0eFlLakkwejV0anFPRVdBWXlMZ1lKVFMyS0ptRlZaZWoyaGYyQWx4Y1p3?=
 =?utf-8?B?YWRHOUJ5TnhqL0pneUIrcXJvVnpZdzd6V1dod3hlTzV6V2tscFltM2hyRzR0?=
 =?utf-8?B?T1lpOFBpazN6UUp4N0N4NUhpNmRmWmZWY3FPV3RUc2grK0tNUkNsQzlmMWQw?=
 =?utf-8?B?Rm1za1p1Q24zbXFQeVlEQWVUUXJVZEdNcmJodFNQRkZRUXpNM3ljTGZjQjdS?=
 =?utf-8?B?Um9HWGxjeHkwcTlick1mdm5weHZkQjhBSDZlVU12UjRlZGIxd3dCSUVaWFV3?=
 =?utf-8?B?cis3aWtvbGZxSVVtSUlCdWRyb1ErSjFzcUZFUTNHdFRWTWMwR1p1V3k5Rktj?=
 =?utf-8?B?ZzFva0Q1RDZteUNva2FlL0RvamZUYW4wdWFjM0V6dllTczFGUGRqbGhqRkFO?=
 =?utf-8?B?S016VUltQ3owb1doNE1EdHZXdHk0V016MGlCR1VMNGxOUk8reVVvNFFCaWZH?=
 =?utf-8?B?cG41TlRWYk9DczNJTHAvMFJvVE5RV2tWNloweUN6R0ZmMzhrZTYzN1ZrMGIr?=
 =?utf-8?B?MGR2VmZwVzhYbkIvNTMyblFidUpDL3JsSzNyWTlKV1dvY01qNitvR1Zieksr?=
 =?utf-8?B?N05xaWpKcThFZXJ5KzV1Z01TdlpTd2dxZDFHMFBYNFJsREtoZ3pEV2hVNFZv?=
 =?utf-8?B?NDY4M1FzSjRXZlVPdTN5UHEvTDdUMEg1cnh5WTlEMDBZM3VQdEwzYTFXdHpF?=
 =?utf-8?B?WHVvUEtQb0RKbGQwZWc1OTgvSWtNUDFKem9manVOZmQ0bG8wTW53dkNvY3A5?=
 =?utf-8?B?TDRWWEhTc3VWOVlsZ1ZnWTFtOHpnK0pmRTlXdGpiUTRndVk0RXd4SlE5M2dJ?=
 =?utf-8?B?SUcrcUdhSHFZdk5zNDJYU1o1ZzVZalhTWGZxbHJ0K1ZmT3dZb2I0K01aZVov?=
 =?utf-8?B?ZjFNWEdFWHkzWW5VQVh5aHpKS3RzRmNodXg2U3hhdnVqNzhtWGlrMHdQeksy?=
 =?utf-8?B?cHB4MDNiNExNTjlud2NJdFJEOWRETytya25tdDYvbHVROEU5TmdwYUVPci9L?=
 =?utf-8?B?SFdIMzcyNHpBWkIwMG1oZ0tPU2RtM3BzTHZPN0h3ZmdGMWNSNlRPbkhYRU9q?=
 =?utf-8?B?cHFrTXZRK29ndlMxNmFJbDJNNlBnNjB2OWg2VkRMaTB5QzBXQ1hlSFQvUDcr?=
 =?utf-8?B?ZGN3TUpNVlQraWJkQXRkTjJPY2lmdGdUbXNjMEtVNFNLM2p1SEMyN0NleWh4?=
 =?utf-8?B?QjVncEg4SEpSWlNXc1Yzdk0wOGYvOE5HTEhxNTRQejhCLzJBZFhYUks1cUJL?=
 =?utf-8?B?K0V2cHZaT0JqVlBCMDlac3FaVW1NMkxUNG1qa2RnbVRGbjJRNHFJYUtKVkY5?=
 =?utf-8?B?OGJheXdIc1lzb0F0T05qazB5bWdsUXpwMVFic1hqQjdsWERkbWp3QWJLWFJv?=
 =?utf-8?B?cmJCUEdVSTR1cGNOKzY4dWhuQmlva1FVRkdzQmJPWTJKaFpmRVp3YmRzREMz?=
 =?utf-8?B?bHZHSS9WWVNaamYxRWZsQndYT0I3SjFQck5zZ0VIZnUyZzhyTUNxeDMvdWxV?=
 =?utf-8?B?S2p0ZENhdytJZVFxNmI5ZE91SEp5OVd5c05td2RWcWxBYjRkZ1l0QnlFeE9V?=
 =?utf-8?B?OXR3VUw4Z3B0aElsVEIvbUhTMy9Ya1J5dDFRT2FWRXFWRnVYbTVRdz09?=
X-Exchange-RoutingPolicyChecked: Yq0tU3QF0Jy8QJwMYLMARf/QQiOP/SKI3ZwZOxcLa/IJCKzMa78NH/sWZs6X/w886jpMUFIpaxIHJU+MXUq8S6Di9vpqhFns6x9/CU/Cc0iorzKF3C3fM/qHBpm2eaSXoaeoHZco1BTLty8PUjHY26K3o82y07/YlMnuGoIQ7TEL2xVbY2hDPvkwl9wMfkF//ZSWYKmxsUp6Lwertr+vnF46UArm8Ue7q0SesIXLypcltPSuOcF/rUlM6OjJA/tDA5l3D6Er9B4BqS7ZJpJETNz0CduVv7FmLGG2coc7/Xe3w2PoZT4mYmlUPxaM8fuEpiVaIheTenvhkaC91Ruosw==
X-MS-Exchange-CrossTenant-Network-Message-Id: bce40ecf-0d98-4339-82c6-08df5a62cbe6
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 04:20:48.7155 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 30HTVvRC3Wz9hxN7VvKv9U0jZ32NsOHMAOFD7M2nXj19BHqXlAgEzANMV1e/bWLsQEHT4Td8HSPZAOyid7VfgA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7134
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 15-12-2026 09:05, Rodrigo Vivi wrote:
> xe_pmt_read() looks up the GUID of the region in the PMT discovery
> entries on every read, waiting for the firmware each time, while
> xe_vsec_get_guid() cached the PUNIT GUID.
>
> The GUIDs do not change, so keep the GUID of each record once it is
> found, and return it before waking the device or waiting for the
> firmware. xe_vsec_get_guid() and its PUNIT GUID cache go away later in
> the series, once its users move to xe_pmt_read().
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_device_types.h |  2 ++
>   drivers/gpu/drm/xe/xe_vsec.c         | 12 ++++++++++++
>   2 files changed, 14 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index 62ca5c645179..487099ce27e7 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -511,6 +511,8 @@ struct xe_device {
>   		u32 punit_guid_cache;
>   		/** @pmt.survivability_mode: cache of survivability mode state */
>   		bool survivability_mode;
> +		/** @pmt.telem_guid: cache of the telemetry GUID of each PMT record */
> +		u32 telem_guid[3];
Can this magic number be replaced with a macro ex: XE_PMT_RECORD_MAX ?
>   	} pmt;
>   
>   	/** @soc_remapper: SoC remapper object */
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 48b76b7cf053..6c0304419071 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -767,6 +767,17 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
>   		return -EINVAL;
>   	}
>   
> +	static_assert(ARRAY_SIZE(xe->pmt.telem_guid) > XE_PMT_BMG_OOBMSM_1);
> +	static_assert(ARRAY_SIZE(xe->pmt.telem_guid) > XE_PMT_CRI_GFSP);
we can use that above macro here then.
> +
> +	/* The GUIDs do not change, so look them up only once */
> +	scoped_guard(mutex, &xe->pmt.lock) {
> +		if (xe->pmt.telem_guid[record]) {
> +			*guid = xe->pmt.telem_guid[record];
> +			return 0;
> +		}
> +	}
> +
>   	if (!xe_pm_runtime_get_if_active(xe))
>   		return -ENODATA;
>   
> @@ -787,6 +798,7 @@ static int xe_pmt_get_telem_guid(struct xe_device *xe, u32 record, u32 *guid)
>   			if (FIELD_GET(GUID_CAP_TYPE, val) == TELEMETRY &&
>   			    FIELD_GET(GUID_RECORD_ID, val) == record_id &&
>   			    xe_guid_instance(xe, val) == instance) {
> +				xe->pmt.telem_guid[record] = val;
>   				*guid = val;
>   				ret = 0;
>   				break;
