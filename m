Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D347606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:20:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BKKTHm0S
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5158010E04F;
	Tue, 29 Dec 2026 06:20:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7631910E04F;
 Tue, 29 Dec 2026 06:20:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798525243; x=1830061243;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=A08kHROwAwWI1zpI6Py3cAxLqZy9WpC5eD4OcY0wdtg=;
 b=BKKTHm0S2zqcbfdmKmMl7NYJgkvRFSf3YyOemt7FSdW6BCWDLVSTZtbo
 /vfeNewwqjLo2hJdx+unI2RGZL5mIP6TXJ9ZrK2CgPoS8F0N+TIcymQQA
 qLgbJXVul/N7fmEKlBAribvnOumaxO9OilY3k5icJK3QAtH+YXdvlwBnt
 pt3mE2iV5NShcXJIvbe/7mI7EyZslVhrW0c1x1MayVeYCU5hZ3f6wdX/3
 eZCdWTICzkPET94SRZumzIScYPjQQNg9tuFCMpe5/V312moxAWmmUTOYH
 DdQR/uo1bBxEgZ6Nb3zoHCBYVuqdZznaqtLt1u/38sNLuf2VvUo2JTCQJ g==;
X-CSE-ConnectionGUID: 1MvGUs7URoWBiFgLUslIjg==
X-CSE-MsgGUID: iaL7dhW4TKC7gLzPT6Bq8A==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7517144"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7517144"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:20:43 -0800
X-CSE-ConnectionGUID: U5qX23eTRqS9UyS7tSdk2w==
X-CSE-MsgGUID: 2MDYWsDBQTSDEi9T9jPMVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="17049426"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:20:42 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:20:41 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:20:41 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.48) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:20:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ugS8wjvj0DcCWydo89yA/O/ufS+a50YaVkfTHOlqYjCallH1r35I83+2ikOF1bjf6bDty9fKsEHy/3FaJs8QYP8jCPs7QGOhbcXzgvNbKUjV51t0vOHRDUsGnqOsqDpy4du6puNzEuaAdS3etor15D/DEfyW7V4s+ujT9zbt9LXOGIw2g0aQ+8+NTe+8nYHAGnCR5hyrFODBCW8rsy7ju1EZynciTcYlyisMJbvd8J3l2c/prEBrQzLYiYZx/1GQ1FlpsbjfGCsTzv6w9Lx2BaVjKYNWxv6cL1G6MkpVYgY01p8/IaG0c+gCQJuDLWNtPMfci5q9Egi8Ja2W1rsbsg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=A08kHROwAwWI1zpI6Py3cAxLqZy9WpC5eD4OcY0wdtg=;
 b=eMJmFWga3GdRDgitlRGrcuX8B0gP5LHqmRHAWuFbS/sEW60UkxqHbMAWglfAVBEBzUeIcLEEChsyjIkh+D5uq1GtenaJvNJdDB94EPoVGrDRtpwzFJCoUbH41ONetDzYvtN8khYHgdMZCwxQbpVbeg9gNxbzzlE1vpAN+l/+d/3DwU9foG4DOr6rVTTqlaNunmCe2fmVs9ZsSryaEeOfyF1DPA0kpksbZgZHx2uxGlbxmCULdnn4C/JgAwpWdb69LP3znEQSqVrkupAWGN29hYvQe6dBcfKSfQ28eGMVC05YErf07F58rksK5NU7OyNlOBDCCg7z1bgSAi1nvB9nPg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by SN7PR11MB8065.namprd11.prod.outlook.com
 (2603:10b6:806:2de::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 29 Dec
 2026 06:20:37 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:20:37 +0000
Message-ID: <59d07d39-3ddb-4663-9b79-afbfb6da66ab@intel.com>
Date: Tue, 29 Dec 2026 11:50:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/16] drm/i915/audio: Program Hblank Early for the MSA
 WA shift left
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-8-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-8-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0059.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ac::19) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|SN7PR11MB8065:EE_
X-MS-Office365-Filtering-Correlation-Id: 165cf480-56fe-45e9-bf17-08df6573dad2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|261223233116899003|376014|1800799024|23010399003|18002099003|22082099003|261021121427099003|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261102123227099003|261028144727099003|261009223027099003|11063799006|4143699003|10067099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: lhW+C89Xhe+ztQVPOYKoh56W/c3aJiXxVbiTbRJdcWRRpts1r81whQGR3TrNBsDu6ls+62npL81fLnMCE9SfvkdoIIBG0xZuftse8+v4bZHjOwVFeczDo2xCwrQaTyC9vO5NULrEqDy6rqTISh59TBXyGi49KukXV/XoPUhcSx01SI5+1bHktf1onz2rR9Jh5DCYl0k692/cMCSYLuiMKhZhVGUOMQ46FgyE78XI0xuy2yZ+VnC/h/ExnBTIreAfa63P++21eda39fLJUqKsBm7cO/OTD/D/kEWyOgoe1IiAqc6YtvtZRbHIkj5oVMiLr2+EGDDTPmkzZa6axtt2Ytn2KdGiav0DjY1NfoupxwG1GBvorW6GgMLAx6zN8l4cxDkRvsAlb1+siTUmPbGgmNngOE5Dn37Q68wKepdxWzm0t3i4hjOwhDErF6QLYcMcp8YqjLikuTPHkuGBK/LTPpl+TlfNMwMnvEd8gN8KhXo4P9n+1ExP1n4M3MFZZ8jUOIyKuDSCrfrVaN+kDRsMbBswvwrWIVfiv9HbVS0ejQh69LvNPJRpUIu4fMGOQ/8Bshd2nSE2AvdOGNivwNTRD0ehKeQoewpPs46TjaOCBZerktRSE0JHUrjXReb5jnFQQxiOKT4qsQveQpMKN8yIDPT827inDaR28TrtJCFb5Xs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(261223233116899003)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(261021121427099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261102123227099003)(261028144727099003)(261009223027099003)(11063799006)(4143699003)(10067099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?c3hMOS84ZkxranZ4MVE3T1lobnM3OUVDdHBWbWowRlNqMXVYcitkRGhNaGF4?=
 =?utf-8?B?RzFseW1hZjM2NXZEaitSbHdNVk10QkhLSWJ0UWtiZ2JFcER2amMxdWJMWkN1?=
 =?utf-8?B?UklFUmw4Ly9ScHVxRlpQektrZmdrdlNhMHM2eFRvOERjNHJIZG5FRE14R1ZO?=
 =?utf-8?B?eGZNZTFaeWNLRVdDWFRnN1BvKzFuSkZQMVA5cnJFR2ZIN3VHSXl2R1dPMi9N?=
 =?utf-8?B?M09wTEtkVjVkMGNZMXZIbDV6RGJHbldaS1VOSWFObTJqenJkK1E3QjNuT1BT?=
 =?utf-8?B?ZjVNdC93VERlenZuR1NSdUpPeEJXcVJFK0hWWHFWZ0syT3NIcytGekt1T3hN?=
 =?utf-8?B?QmdyOVhHMERoOGJwMlV2SU1hZC93WXRHYU9RVXlDWkEySkgxbnVFM1VNYVM4?=
 =?utf-8?B?TUZyK1FWTFNVU3dNTXpuSzRIaTg0SjJYWUl0S2VTaU5wOXVJblpQVHk4MVhX?=
 =?utf-8?B?T3hVcEljZ2NQQXl1U0ZwcmxwUUNuOFBYNlRNWXljcGxRaHkrUmNxZUZ3eXlX?=
 =?utf-8?B?azFxTWpMa2lsUWxsNEg5TWpNeXhYY3BWRnpQZjQwQ0JIOU1ZK0U4QzV0S210?=
 =?utf-8?B?T2cwMk0zZ1VMckxncjVqdTVrZ3Fyajkyei9Jb1dzWjVacmliVU50SFJJc0VL?=
 =?utf-8?B?RUtmb2RCQm5CdlRXM3ZtZWFmQkJFdm9ndXZBb1hrOXBmWkU2TDVqV1VxRVNv?=
 =?utf-8?B?WjBSd04zZjAvL0RkWUwwTnhwVzJnQU9uelBWcW9reEZOK00yVlQ3VnNORHpM?=
 =?utf-8?B?bVBHbnl0bkhITEkrUjJSaU1zQzNLVDNnT3RkajA5Mk9RelVJOWFNekZib3FR?=
 =?utf-8?B?RVFISlBIREZxZU83ZjdHZms2KzQzdWlaQ1dqVTNrVlMxeGM2eXZlcTlCL2t3?=
 =?utf-8?B?VWlnUURIUHBOTHlvcExuTmdNamVWeGFpOGdjQ1pQMFEraHBSSzEwaVd1ejFZ?=
 =?utf-8?B?ekxDdzFYVG4xTEdscVBrdFJsYlRyUTF6aXE4QVFlNHRncWRYdFhONGhtZlFD?=
 =?utf-8?B?Z3Y0VVBaanhsbzI0UXI2VFArVk9iN0x0cU9TdlFnSi9BRmtSRnpkS3JQQnZm?=
 =?utf-8?B?SExYazhxeXJML2N6WDMzSGdHYXczSkxSUjZQMExOd05FeVEyQ0xXYnFIZ01l?=
 =?utf-8?B?T05hQ1pEK0VjNnUwcHc3ODZoR3F0ZGNOSGxNM3VvMUtHbmNCVEFqd2VHTXZs?=
 =?utf-8?B?M0VROC9YQjl2ZVRRUmk0TDFWV0lZU3djVWhyRW9ZZ29YYnhXT09VVklaRk9a?=
 =?utf-8?B?NmZIKzJrY2FwNkFOcXA2V3RVTHAwZkNvTGI4Mm5LL2VteEYvUkl2Z3d6SU1u?=
 =?utf-8?B?UjMwWlJGUm9wWEg5TEN1ek1jSldTUEJCa0IyZnZzUyswajZ6NGNRVTJqWXJB?=
 =?utf-8?B?TkRGaE5FYkpaZWJ6ZHBYWEphYUVBRWF4NW5OSmRaWjFhU29vTnZ3SExqSmNl?=
 =?utf-8?B?Z25KYWFham1ienhjT3Zwc3l5SGs5QVVEMEhPL3NwV0E2dVEwbU9uYXJQQ29O?=
 =?utf-8?B?VlpJZGVnclZXYjJneHFmRTM2ZHo0YkpCbEtKRXRWT1VQQmlsTlluajYxZDRB?=
 =?utf-8?B?YWgxQXBxYWZzRjlRSUM4UEZiS2lUaDBXSWxKV3g4VVozT2dCSE1TNnRDZUhy?=
 =?utf-8?B?RkRxcmRxekFMRWxRVUYwM3dscUs1alZ1WHhFWUxyeHdIN0ZMS1pobkhWVFV0?=
 =?utf-8?B?R29XZFN3ZE5jV1BJZGN0QVZDbnpzRjcwVzMvOFZhbkJENVkvYjR5bDZQbjRm?=
 =?utf-8?B?c2NoQm44RVJvREc0QlU3dTdWcjRZWGxSeHpaL2NNbkVEL0ZheHlMVERSTTVG?=
 =?utf-8?B?bHhMb2phWFNlQ3NsQllCK2N3MDJCcUl5UG04T2hqRDBLSTAvNjRkczJQUWwr?=
 =?utf-8?B?and3K1ltZnRGTXhVMzdGelIyRUF0QUIvTlk0dmk1R3lpTG42a0M2dVB0czV2?=
 =?utf-8?B?dXpyS3JCTmhMRG5zQVRvakVJUGN3QTlnSStNMCt4dU5HRlEwRlpoa2xhNFVZ?=
 =?utf-8?B?dXpvc2RhOTZJU1liSWwyRCtXbGh2NURxWm95aHRpUFl3M0kxM0w0OC9mdE5v?=
 =?utf-8?B?SjBDdHVTOU5YWGRsanZTeGxLTWdDT3A1SGZTWnhxYnpOM1kwalFNNWJva2s0?=
 =?utf-8?B?MC9oNGNlbnlJVFlFbjlpbVFSOUt5MVkxZGcrQ2E2V3d5MFAzSnFpYVJVTlVL?=
 =?utf-8?B?cGpMZTREVHh5ZGxubjF1UDFPMTN5QU0vOTJ4TkdmQ21EcUlmS1RBZFFuZkhU?=
 =?utf-8?B?NHRrYU0vWjZGampOTzhPTzN0cU9nSFRKa1hQc0g3T0lQS3pWbDhtUDJHQWVV?=
 =?utf-8?B?Q25CYmhiL1hHbnBvTWtvZXRqMnFoam5mS044cmRrb2gxTGc5aWZzSXRCcVov?=
 =?utf-8?Q?g2leP5Fy40JSNCEY=3D?=
X-Exchange-RoutingPolicyChecked: j1XfhDprxAV0uJoHlfqx1pGiaflKhZXoOBkXRu9y+nfRtS5MtVjdt6LVC2w49gkeCVrnOhDpERKUspjh6Q0PDvmDFkU7jM0RsZnTVTaiWWEF9/dvTtHKTTN0XTpRZnMygQKWBs8U/Rs3D1OZj4cwlXkPtZiAVgahnqo4kdPe7rM9yDxXbyCd7vQbv4DSrqr8ONbykjP6Mz33Hf5mmIK4qUnBSRff0okMLozyI0NeI1UY5k8IROo31d8T/Odn5zVUY3BydwItNgR0q9LCr7N0/ERNUlLkNdUBMDPCP2odJXUk+0M5SYIZubPrVDOF/3kvZAMbmKTVe3YV/1wSO/3NDQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 165cf480-56fe-45e9-bf17-08df6573dad2
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:20:37.7326 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: DkvibtYhdG/njqNMiVxklSHMCi6t+FsvE18ZU4rkasqc1KVZrENfKaKLT+IDyTPnRYbNsNrkZRIN5PEI5RLm0o1mRxCpGwKu1BWx3/y5cfU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8065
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> When the MSA placement WA shifts the data end of line left, the Bspec
> requires the Audio Hblank Early to be adjusted for a total of 512
> pixels.
>
> Add a helper to determine the need for the TRANS_CONF scaling, used
> both by the enable and disable sequence, covering also the existing
> Wa_1409098942 DSC case.
>
> No functional change, since the MSA placement WA isn't enabled yet.
>
> Bspec: 68922, 68943
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

As mentioned in patch#1 the check for hactive <= 128 * 4 should be part 
of this patch.

Otherwise patch LGTM.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_audio.c   | 11 +++++++++++
>   drivers/gpu/drm/i915/display/intel_display.c | 20 ++++++++++++++------
>   2 files changed, 25 insertions(+), 6 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_audio.c b/drivers/gpu/drm/i915/display/intel_audio.c
> index 152198977463..ad672c1b6b83 100644
> --- a/drivers/gpu/drm/i915/display/intel_audio.c
> +++ b/drivers/gpu/drm/i915/display/intel_audio.c
> @@ -550,6 +550,17 @@ static void enable_audio_hblank_early(struct intel_encoder *encoder,
>   			val |= NUMBER_SAMPLES_PER_LINE(cpu_transcoder, 0x0);
>   	}
>   
> +	/*
> +	 * Wa_14027342164: With the MSA placement WA shifting the data end of
> +	 * line left, the Hblank Early must be 128 pixels, scaled by 4 via
> +	 * TRANS_CONF for a total of 512 pixels. With DSC this overrides only
> +	 * the Hblank Early start count computed above.
> +	 */
> +	if (crtc_state->dp_m_n.msa_wa_shift_left) {
> +		val &= ~HBLANK_START_COUNT_MASK(cpu_transcoder);
> +		val |= HBLANK_START_COUNT(cpu_transcoder, HBLANK_START_COUNT_128);
> +	}
> +
>   	intel_de_write(display, AUD_CONFIG_BE, val);
>   }
>   
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index 19caae633d29..9889fc869543 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -465,6 +465,18 @@ static void assert_planes_disabled(struct intel_crtc *crtc)
>   		assert_plane_disabled(plane);
>   }
>   
> +static bool needs_audio_hblank_early_scaling(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +
> +	/* Wa_1409098942:adlp+ */
> +	if (DISPLAY_VER(display) >= 13 && crtc_state->dsc.compression_enable)
> +		return true;
> +
> +	/* Wa_14027342164: x4 scaled Audio Hblank Early for the MSA WA shift left */
> +	return crtc_state->dp_m_n.msa_wa_shift_left;
> +}
> +
>   void intel_enable_transcoder(const struct intel_crtc_state *new_crtc_state)
>   {
>   	struct intel_display *display = to_intel_display(new_crtc_state);
> @@ -521,9 +533,7 @@ void intel_enable_transcoder(const struct intel_crtc_state *new_crtc_state)
>   		return;
>   	}
>   
> -	/* Wa_1409098942:adlp+ */
> -	if (DISPLAY_VER(display) >= 13 &&
> -	    new_crtc_state->dsc.compression_enable) {
> +	if (needs_audio_hblank_early_scaling(new_crtc_state)) {
>   		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
>   		val |= REG_FIELD_PREP(TRANSCONF_PIXEL_COUNT_SCALING_MASK,
>   				      TRANSCONF_PIXEL_COUNT_SCALING_X4);
> @@ -575,9 +585,7 @@ void intel_disable_transcoder(const struct intel_crtc_state *old_crtc_state)
>   	if (!display->platform.i830)
>   		val &= ~TRANSCONF_ENABLE;
>   
> -	/* Wa_1409098942:adlp+ */
> -	if (DISPLAY_VER(display) >= 13 &&
> -	    old_crtc_state->dsc.compression_enable)
> +	if (needs_audio_hblank_early_scaling(old_crtc_state))
>   		val &= ~TRANSCONF_PIXEL_COUNT_SCALING_MASK;
>   
>   	intel_de_write(display, TRANSCONF(display, cpu_transcoder), val);
