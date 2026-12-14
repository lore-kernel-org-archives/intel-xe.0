Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F66F606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 16:16:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WrROjav/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 541D810E86C;
	Mon, 14 Dec 2026 16:15:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6E07010F798
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 16:15:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797264951; x=1828800951;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=kbUKuoiuMhvGSQKI5fKoKpqHZq0uHXdjFN2yxIo5ZsQ=;
 b=WrROjav/yLBPXsqVfP05oiu0B+B6ansyh/HWCk6LYLcdOuyZcJ9LgGHC
 IC3Pz9kCBYDi3gxEvkJWGVTlLFCqnW/d9j/MUHZNfpd77ATk9MKJvXDMP
 FKGi1qaeEPnntEiLzT/8JvOVbLzTStqss+alLnwsfMg3xtfPR0U7T8UX0
 T42TrnkTMXg/h8np8v+D3sL3Vex6122GU8KJpdlTcZlIVEzS3jJlAAAIp
 xf78dusiAkVbV0Majwti2bWkTjZj8DwiSSKmxf6SxG6rc8wXYrnsHRii4
 jNi0y/sRalAdofajWGrGtjSmKduObJf+1i6o/9f5iI6kr4BHShJ2fauS5 A==;
X-CSE-ConnectionGUID: 7OfOShmnQZK/9WbD4CAn2A==
X-CSE-MsgGUID: yI19QS0QTea9jEkpjJKYzw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6219856"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6219856"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 08:15:20 -0800
X-CSE-ConnectionGUID: y1FQFi/VTW2mUJZRgz5iww==
X-CSE-MsgGUID: w4HvpvgCT9WzOq9nWqaVIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="18408622"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 08:15:16 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 08:15:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 08:15:15 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.17) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 08:15:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=siPfalPeBUbDZb+EnPWENHPLuBiDzA+lwdbFYZFTltxphqrBfUramLrSuibUpWqO+ABj9OyVTTU9Ip3qXNpTtvneI2IVINcIG2v0OGh+eQ5f5qDrEPAOTgLbncB2E2ByY3YBsqdqPDgzsXVxxi/zMAQLAXxwva7Z18kBMFwqMKNxC8j68Jm72y6H2eGIL27p0Y+FG52NfpACSZ3wOhdC7MoWKSbZZDA3/DvSwAHA6ICqkwSPHgTO7DwScxGl8Cq/5sDyBOFECDiHaTZMHH6MFkrtIbUXzjMqFDHja2kKsJCh/s8a8j5syD7j3WFhkwLteJhGcUTdLENa1iDa65ZHzQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kbUKuoiuMhvGSQKI5fKoKpqHZq0uHXdjFN2yxIo5ZsQ=;
 b=zL2srTRoo+ACX8+IR2+flFuDC66x9lmPd3KFj2wtSod3/i3oqh+Y+x8xUjbXQCVOSaaZIiWGVvPrVwcFQdNI2OLRSn6uZFHA9O1JIUjJ4/JJifRa1I5uyjDN4/eZPsvbSMuOj8y0SLWcBem/1ONGsLw/u/pxsrezKphP0B5CaTwgoSCfZKn5QM0iRldsQwFmQNXGgKy/kqzDaD6XCGqMkXD7WvBqClQ5/e2cZJ3tUEpcbY//u81T+56mYYOZ44c2YfRaIjeJkh+WUSW/bjd+Ro1Ly99V22EFe9S409w2V0ozi2KaeC9306J1N0nEtZMcm5eYbh14xFS4s5XE7zkhvA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by IA4PR11MB9201.namprd11.prod.outlook.com
 (2603:10b6:208:561::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Mon, 14 Dec
 2026 16:15:11 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 16:15:11 +0000
Message-ID: <ae2bf602-357d-44ac-8905-d66183fb1cb2@intel.com>
Date: Mon, 14 Dec 2026 21:45:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 07/13] drm/xe/vsec: Add the PMT telemetry samples per
 GUID
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>
References: <20261210223733.1780862-15-rodrigo.vivi@intel.com>
 <20261210223733.1780862-22-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261210223733.1780862-22-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0317.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21a::8) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|IA4PR11MB9201:EE_
X-MS-Office365-Filtering-Correlation-Id: aca0a740-db55-4c13-bb35-08df59fd6d5e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|4143699003|11063799006|56012099006|22082099003|18002099003|261028144727099003|261102123227099003|261026140227099003|261009223027099003|261022105027099003|261021121427099003|261026121527099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info: KFSxKbvaTlYUgg4j8RAMY9bEOGWEOlMu8bF6SEHa+0VNh7a0vIqgLNb9Q2wZ//vnS76EVoIDi3iQ3DshqH/e13LP1Ms1b6lnIgo5An5F/wIS3OW7U/rB5c9lkolQD3xBuN9EdvbUE718881aXa2vhyPaNXfyxaS05MAgwhWmKJK3TsWzB7NJyxOYLBHpmuDIaeorjkH+rq2uHsUZ9WomaVqdCBSPb10u5s3lWZPQN4sFXyzGsut9q1y8QQkUK4n+QNPn8BrMujXHC+wbjBraa1F70aZzYwUY+8uJBO6qm1u57LqC2BwvO5ekGothsOA0Qjeg/wb97NW69jOWO6uZAlIvM4X1z2sE/feiu4xxAJmlop1cxN50tm4T4UNXxSgbuIStkd3FpwmtzAq0PGGiU1I82D6U3/540iYWclQOg9AWPBmIrNYjSA8t/s4F7iC8ivtZaG5eOjUu9VKESZs4NTPIHRkoCybgeRI7Ln4EGcjlgkKDtMWke4eKf3lVi1yvsxuOeYyi4rpokF+RPehI+4m8ipwn3DXdpANNEwhqZp7p5zgHYLN7cvQqat841Hjx906KbjAVDiDhU9HYnEnmch+agcBCCXFaluUpKQoqvZthEz6wzIzSYEYQeqhaSNyB
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(4143699003)(11063799006)(56012099006)(22082099003)(18002099003)(261028144727099003)(261102123227099003)(261026140227099003)(261009223027099003)(261022105027099003)(261021121427099003)(261026121527099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bjlSWjVaR3loVWdtM3ZNSDhzdHA5aHBjVDVKNzdmQzFkaWpwc0dPK041UUF5?=
 =?utf-8?B?dldPUzVZT0g1eU92aTMwenk5b3lPaGpsNGZnaDdEK1hvNUV1dUpZd1Z6Ym5k?=
 =?utf-8?B?bmEyUWUxTWxmNXN5Z21HcDNDL0R2NjhKd3BOLzlDTlNVeThPL1JOYlhrbFV2?=
 =?utf-8?B?WkUrMVQ3dG11b1JXWWQyUWVieDlGdUZxNk95OGlSeXBLWUpZaEw2S1ZvM2dw?=
 =?utf-8?B?a2Uwd3JubTB3S1ZISnNMeFZSSFloaVJqODkwb0VhSmx0cERxVHJWSFgzcmxO?=
 =?utf-8?B?Z2svcUJjWlkrY3U5RlRseE5nakNkTjZKZFFWMTBPKzlMcXNtS2N4UEY4OU1W?=
 =?utf-8?B?VzJSbFNudW5uMVVGRGdDTktQZmEvQmR3M2RtS0EzblExUCtiSWFDMzhpdkRm?=
 =?utf-8?B?WEoxUDRiRSs1V2tTTmRscmxHSXVOY1lXb0lOTFlqM3RTNUE0ZmZ1dDRyY0JB?=
 =?utf-8?B?QXJZNG1KelhOeEZJWDM2bWZ0TDA1QUJrWFBMb0ROTDVPNnBvV1dwT2FsOVdK?=
 =?utf-8?B?SE5lczhiWnljdS8rVG8xR1FFaVlaZjBaM1hFZ3JkWEpET202STdmVXUwTC80?=
 =?utf-8?B?NTE3WGkwb3VZZENtS2l0VVNxL2daZHVQT2tvVmRiMlpPR25KbG1qMWEyZ0pV?=
 =?utf-8?B?Y0F5WU4wd3Q0VmVIajRFQTVSTGdCUmkxZ1J3c1NlUmpCQnowZG0rT09KT1Rt?=
 =?utf-8?B?R1NyRXpyb1p3eDBjdkYrakpJb3M1SUNxME9NMmFLRUlhcmhVMFNnR2FRNlR5?=
 =?utf-8?B?ZnNMNkZTMnV5Y0hlTkE2ZVZ0d2VEa1lTT3M2ZEJZbXQ2OGh0N1k2R2RTR21C?=
 =?utf-8?B?dUt1NGpNMnNiT2xCRFluMnBhWE81TnpLd0VrNzVXK1FMNWdRMHUrN2VPTzBR?=
 =?utf-8?B?S1FwbTlGelRja1RwWS9sL0ZKdjlBQlBIVFRlMjZPcnB4bWNuNUlrcnZVd2xv?=
 =?utf-8?B?QjFTZEl0MzdrU05lRW1FUzhGWmNBdGhNQWtCUEg3WkxtOGpSQk5zbGV0VDM4?=
 =?utf-8?B?bkdTNmJ2dkxRUHRpK254TVVoZVBhQ2lubUt5MlFXdXZGSTBIakZUYnMwWGZW?=
 =?utf-8?B?NnBvdU92U0M5b1J2UjN5TXM4MVgxYnV1Yk9jR1pzUGlRbHNMbkNiN2lUNGxH?=
 =?utf-8?B?RHRTTWR6eFZVdHlHYVRsU3dYOVdVV1lvRElmKzZCTE8xN1d2R0JJVzhGL0xJ?=
 =?utf-8?B?SHRZRWtyNUk3a0hFd2NacXFkd052eFpVNUozczZtMS9aNU9BR0JHMzFCa1U3?=
 =?utf-8?B?U29jbUtLekZ3Zmtkc2FFb2hUcjM1aWlSbXc2NEVvNU50TUsxQ3lESUlJYlgz?=
 =?utf-8?B?djZTNGx0MEtuakZ5QWhWY1J3Q25ZYWxncitycTRtT1lSYzM2MlhzWHl1d21C?=
 =?utf-8?B?VmV1NzA1S1dycnAvdmFjM0NPdll4MGhvOHhwbU16aHRtT3VFZzI5ODRla3ZZ?=
 =?utf-8?B?ekc0Uys4UEVFN3hRQzhyMU5aYUlZZ0J2UEVLZXl5SEtlWGZOY1NhSDZLZm1S?=
 =?utf-8?B?aDR6QnM2MlVGKzlodzBXL0RLZXhkblEySFpCc1B4Q0R3SkVTZlNTTk05WGNC?=
 =?utf-8?B?alBjYjM3bjZQYWVwWG8zVlYvOWJ1RkRHUkNzbzRkVzE0RDcyQXBMTzdTc1Vm?=
 =?utf-8?B?a2c0Z3V0TDlBMXZxbE14NW1zMW00d0F4R1lsQkl3eVNIZk1VMmRtTEpFUUpn?=
 =?utf-8?B?V2Z1UnljTzl6dVA3WVVEZHFiWm1La3V4c29vTXd3UTBrdEJEVFpmbDVmcUhu?=
 =?utf-8?B?Y0s1MS9XMFVURHcwR0lWN1hCRC9YVVd6QW85YXFYN1cyNlk2SDdiclNhVi92?=
 =?utf-8?B?Z0pyWFNXSFA4KzFBNXE3TTFncCtWaWExMVF1aDZqRGJyeG5JWWlLd3ZmMkMy?=
 =?utf-8?B?eHF2YjlySXhyT2phSXBrNXRpMktFRTloeHE5eS9wT05makE5dHdMeE5pMmpR?=
 =?utf-8?B?UERpRTFWVjhzMko2bWN0OEgzZytMQ0lKcjc2bzE3VjIzZk1DWFBjV1JwUXpT?=
 =?utf-8?B?ZnJQUHhOckxNK08vbWlPSU5MQ1o0VUJ4VFhlQ0xpalpsMFZ2STVZeFIrRVRl?=
 =?utf-8?B?NU40R3paT2xGNDJxSE1udUhZOWQzazJEd1Z6QTNCa0U1QVVsMlc3U0NpSGh6?=
 =?utf-8?B?ajlXNndUdFo0Tjh1NXFJdEU1VGlqWmRib2JLMndPNlZXd0VuU1IraXpTWjlV?=
 =?utf-8?B?cWVwMGZlZU9hNWpka08za2ZMeDQ5WlkyNUQ3RkRZcUdJMFBHVDZlcDNFanRH?=
 =?utf-8?B?N2N5WnZKbDRIVzBFZ2lQd012MWpZejU2VEJzUk9YdlBtZ21jM243dU4xV1RM?=
 =?utf-8?B?YzhNVmZLODM2cEpER0lmMldLQmxHL09EZWpHNjBrWmlIVTUvdVV4dz09?=
X-Exchange-RoutingPolicyChecked: PtaLiuA8y7J0hq1ftMeZl5ihBButnA28xlUryP8GM8D+qtPiNu1YbLiutulmThDxy3AkveM2CbAbTxBhXo6u3e5JmxFajMv7o26U3FBfY1ydKz2dxPVNCl9JY8Hk/hCEhBScRzap75+3WhOpSfvRPHtmA1P3h8XoFuQrymPFvUxQbT2I4Nt20MbbDLWoMFiPT+xwe7OGDCylDzhWpVWV+zY65/NN8XLVChdGlJf5R1gUlzJSE3ojo1pG0hcDAEvqsw+ezgNmejWSThYSmyXIy/aff6Xq9Vyaw5rAC9WF6Xztb7MyMGWVLYlOvavZeEjT1mHeOo0toJa9PGTxn+uNlw==
X-MS-Exchange-CrossTenant-Network-Message-Id: aca0a740-db55-4c13-bb35-08df59fd6d5e
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 16:15:11.0278 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: aWous5xzL+Mqd7a0WqaR2w/EEKaMvEA/u1s3u3+qQlM2KvowAJyvaCnyZm7wwiqk6bXulZbXZ24NJbJaBRcuXA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9201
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
X-Spam-Status: No, score=-23.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11-12-2026 04:07, Rodrigo Vivi wrote:
> The offset of a PMT telemetry sample, its bits, and whether it is there
> at all depend on the GUID of the telemetry, like the Level Zero sysman
> keeps it, but xe reads its samples at fixed offsets on any GUID.
>
> Add a table of the PUNIT GUIDs, grouped by the revision of their PMT
> definition, each with the samples xe reads from it, written as in the PMT
> definition: the sampleID of the SampleGroup, and the size, lsb and msb of
> the sample in it. For instance, the definition of the BMG PUNIT telemetry,
> GUID 0x1e2f8200, is in:
> https://github.com/intel/Intel-PMT/blob/main/xml/BMG/PUNIT/bmg_punit_aggregator.xml
>
> A sample like FAN1_PWM, defined there as:
>
> 	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
> 		<TELC:sample name="FAN1_PWM" ...>
> 			<TELC:size>16</TELC:size>
> 			<TELC:lsb>0</TELC:lsb>
> 			<TELC:msb>15</TELC:msb>
>
> is added as XE_PMT_FAN1_PWM in enum xe_pmt_sample, and to the table of
> each GUID that has it as:
>
> 	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
>
> The size must match the lsb and msb, or the build fails.
>
> Add xe_pmt_read_sample() to read a sample as defined for the GUID of the
> device. A GUID that is not listed uses the latest table of its platform.
> The samples are added with their users, at the offsets xe reads them
> today, and with a note where the PMT definition of a GUID has another
> sample there, so this does not change what is read.
>
> v2 (Rodrigo+LLM):
>   - Say that the offset, the bits and the presence of a sample depend on
>     the GUID (Karthik).
>   - Check that the msb fits in the sample, check the sample, and warn when
>     a GUID is not listed (Karthik).
>   - Fix the BMG G21 and G31 paths, and document -EINVAL and -ENOENT
>     (Karthik).
>   - Say that the sampleID comes from the aggregator XML, not from the
>     interface one (Karthik).
>
> v3 (Rodrigo+LLM):
>   - Read the sample from the GUID already found, instead of looking it
>     up again in xe_pmt_read() (Sashiko).
>   - Use if/else instead of a ternary of two enum types (Sashiko).
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_vsec.c | 151 +++++++++++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_vsec.h |  13 +++
>   2 files changed, 164 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index e558f635bbf5..131fbbe7b572 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -774,6 +774,157 @@ int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 cou
>   	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
>   }
>   
> +/*
> + * PMT telemetry samples, as in the aggregator XML of the PMT definition of
> + * each GUID: the sampleID of the SampleGroup, and the size, lsb and msb of the
> + * sample in it. The sampleID of a sample in the aggregator interface XML is
> + * another number, not used here. For instance, FAN1_PWM in the definition of
> + * the BMG PUNIT telemetry:
> + *
> + *	<TELEM:SampleGroup name="Container_11" sampleID="11" ...>
> + *		...
> + *		<TELC:sample name="FAN1_PWM" ...>
> + *			...
> + *			<TELC:size>16</TELC:size>
> + *			<TELC:lsb>0</TELC:lsb>
> + *			<TELC:msb>15</TELC:msb>
> + *
> + * is XE_PMT_FAN1_PWM in enum xe_pmt_sample, and in the table of each GUID
> + * that has it:
> + *
> + *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
> + *
> + * A sample that a GUID does not have is left out, with size 0. A sample that
> + * is read where the definition of a GUID has another one notes it.
> + */
> +struct xe_pmt_sample_def {
> +	u16 sample_id;
> +	u8 size;
> +	u8 lsb;
> +};
> +
> +#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {					\
> +	.sample_id = (_id),							\
> +	.size = (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 != (_size)) +	\
> +		BUILD_BUG_ON_ZERO((_msb) >= 64),				\
> +	.lsb = (_lsb),								\
> +}
> +
> +/* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
> +static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
> +};
> +
> +/* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
> +static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
> +};
> +
> +/* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
> +static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
> +};
> +
> +/* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
> +static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
> +};
> +
> +static const struct {
> +	u32 guid;
> +	const struct xe_pmt_sample_def *samples;
> +} xe_pmt_guids[] = {
> +	{ 0x1e2f8200, bmg_punit_rev1 },	/* BMG G21 PUNIT rev1 */
> +	{ 0x1e2f8201, bmg_punit_rev2 },	/* BMG G21 PUNIT rev2 */
> +	{ 0x1e2f8202, bmg_punit_rev3 },	/* BMG G21 PUNIT rev3 */
> +	{ 0x1e2f8300, bmg_punit_rev1 },	/* BMG G31 PUNIT rev1 */
> +	{ 0x1e2f8301, bmg_punit_rev2 },	/* BMG G31 PUNIT rev2 */
> +	{ 0x1e2f8302, bmg_punit_rev3 },	/* BMG G31 PUNIT rev3 */
> +	{ 0x1e2fa030, cri_punit },	/* CRI PUNIT rev0 */
> +	{ 0x1e2fa031, cri_punit },	/* CRI PUNIT rev1 */
> +};
> +
> +static const struct xe_pmt_sample_def *
> +xe_pmt_sample_def(struct xe_device *xe, u32 guid, enum xe_pmt_sample sample)
> +{
> +	const struct xe_pmt_sample_def *samples = NULL;
> +	int i;
> +
> +	for (i = 0; i < ARRAY_SIZE(xe_pmt_guids); i++) {
> +		if (xe_pmt_guids[i].guid == guid) {
> +			samples = xe_pmt_guids[i].samples;
> +			break;
> +		}
> +	}
> +
> +	/* A GUID that is not listed uses the latest table of its platform */
> +	if (!samples) {
> +		switch (xe->info.platform) {
> +		case XE_BATTLEMAGE:
> +			samples = bmg_punit_rev3;
> +			break;
> +		case XE_CRESCENTISLAND:
> +			samples = cri_punit;
> +			break;
> +		default:
> +			return NULL;
> +		}
> +
> +		drm_warn_once(&xe->drm,
> +			      "PMT telemetry GUID 0x%08x is not listed, using the latest definition\n",
> +			      guid);
> +	}
> +
> +	return samples[sample].size ? &samples[sample] : NULL;
> +}
> +
> +/**
> + * xe_pmt_read_sample - Read a PMT telemetry sample
> + * @xe: valid xe device
> + * @sample: sample to read
> + * @val: returned value of the sample
> + *
> + * Read @sample from the PUNIT telemetry, as defined for the GUID of the
> + * device.
> + *
> + * Return:
> + * * -ENODATA device is not active
> + * * -EINVAL unsupported platform, or invalid @sample
> + * * -ENOENT the device has no PUNIT telemetry, or its telemetry does not
> + *   have @sample
> + * * 0 success
> + * * or any error from xe_pmt_telem_read()
> + */
> +int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val)
> +{
> +	const struct xe_pmt_sample_def *def;
> +	u32 record;
> +	u64 data;
> +	u32 guid;
> +	int ret;
> +
> +	if (sample >= XE_PMT_SAMPLE_COUNT)
> +		return -EINVAL;
> +
> +	if (xe->info.platform == XE_CRESCENTISLAND)
> +		record = XE_PMT_CRI_PUNIT;
> +	else
> +		record = XE_PMT_BMG_PUNIT;
> +
> +	ret = xe_pmt_get_telem_guid(xe, record, &guid);
> +	if (ret)
> +		return ret;
> +
> +	def = xe_pmt_sample_def(xe, guid, sample);
> +	if (!def)
> +		return -ENOENT;
> +
> +	ret = xe_pmt_telem_read(xe->drm.dev, guid, &data, def->sample_id * sizeof(u64),
> +				sizeof(data));
> +	if (ret != sizeof(data))
> +		return ret < 0 ? ret : -EIO;
> +
> +	*val = (data >> def->lsb) & GENMASK_ULL(def->size - 1, 0);
> +
> +	return 0;
> +}
> +
>   /**
>    * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
>    * interface
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index 534adfb99c8a..8a1fd9bc48b2 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -9,6 +9,18 @@
>   struct device;
>   struct xe_device;
>   
> +/**
> + * enum xe_pmt_sample - PMT telemetry samples read by xe
> + * @XE_PMT_SAMPLE_COUNT: number of samples
> + *
> + * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> + * telemetry, in upper case, like XE_PMT_FAN1_PWM for FAN1_PWM. The samples are
> + * read with xe_pmt_read_sample().
> + */
> +enum xe_pmt_sample {
> +	XE_PMT_SAMPLE_COUNT,
> +};
> +
>   /**
>    * enum xe_pmt_bmg_record - PMT records of BMG
>    * @XE_PMT_BMG_PUNIT: PUNIT
> @@ -43,5 +55,6 @@ void xe_vsec_init(struct xe_device *xe);
>   void xe_vsec_remove(struct xe_device *xe);
>   int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t user_offset, u32 count);
>   int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, u32 count);
> +int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample, u64 *val);
>   
>   #endif
LGTM.
Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
