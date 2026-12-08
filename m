Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6FAE1606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 04:31:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MXBBq3hu
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 365FB10E6E9;
	Tue,  8 Dec 2026 04:31:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C219610E259
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 04:31:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796704307; x=1828240307;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=QJ3MwP8utROUxR/aSl1rz6yUJFpmF3GEbjjmvfYn1iQ=;
 b=MXBBq3huS8BGhfXJC2O5XYVi36Pc6tCO644W7Z91GAavr+7gW96fInY/
 csCQdRn2iGCD8Rc60Bm9m/D/syADSwzIMa3n2JyqUH1C0qxOYq5/kTC+F
 4ID//JMQvo0lX5nVzY3d/aK4AgQd3DNaOQQWaRfsNjERV4XvGbuwQiKg8
 v3M4K4cQCbe1yS7xgalek52hcduDP13NM9gmdnLp+vDNUHfdL7THjwIOY
 LmDtf5QKbHCPAyijxeMaE6BN5KLm8ywbzZigOIUvtdblgOOTP0ITKEMqB
 OTV1GiAnAuI5BGUxljBXOMYkhEW05R4mH/CapW8CdmwCOzfO4PCReBVfo Q==;
X-CSE-ConnectionGUID: 1iBsMArsRHS6SdwUK2dSeQ==
X-CSE-MsgGUID: q607dSI8TAWv2EZYKgt4FQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5657268"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5657268"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 20:31:47 -0800
X-CSE-ConnectionGUID: mQF1RZCUQjS7dnrQsbhzjQ==
X-CSE-MsgGUID: tfj5UT/oS9+3NLU26yhJeg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15469465"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 20:31:47 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 20:31:47 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 20:31:47 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.34) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 20:31:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GjdzJdAtF94bYEsUBFF6BvytsMUTcDQYL5RntT7g2jhP0GZezr2nh2wAXwhPL3n7s8nzZyfERd0QkjmsLgw5VHkYXyVTfh3g9c9wBly2MuQJA0i08Yz5j4IG7DNZwqezWRfdoApdWHfYuk/Q6MHW2K32NDnzFBROAOkNXc8+Ufi49MpPbKqwIAv1BZulzqg4/E/qpx2pOIFCnQ/LhLWgKEvRstOWDUpHtfM/kdner5YRyYKU6hiRDrVOpXgIfk/g4z4CcsuQpH1ZUE4CTKvJ9FOygSe5WdASbqckstUkARXGYH+UfJlfRv+eeA+UsmGgVj1+dCnaU2FFUX+D/iG/tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QJ3MwP8utROUxR/aSl1rz6yUJFpmF3GEbjjmvfYn1iQ=;
 b=KLfaDCXHWyAvtP0+Yug4RfXRB45voQZ3mVcLXKiygGQl0YVx7AItIpqg1OFo47rx8pQUH811B7FTL1Sfej9T9PdxnIbl4dcRQHWJ1ANVAS+d3lHHB/wLG1yTpTz4hJ8j9m9dkZ10zMkZDtccrL3poDh1cdb8K4f1MVq8rdQReQ8cf6+CvibiLYiVAz7KNRykLjhDLvBrxwcCjIu/j9o3vi7bicw4BPtUan9AUgRAK5a9v/MqlqknexfIMbrDho+vy6pRY59Gz3g8tRy3JVCBceWXKgDShGP78On0vUPcWVev/NvERWsWe/mUdnE8eKgb6VOCg9FJj3sOuTr4AXxNKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 SA1PR11MB8811.namprd11.prod.outlook.com (2603:10b6:806:467::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 04:31:38 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 04:31:38 +0000
Message-ID: <1403d3ca-d39b-4d3b-8af9-b0c53f35a97d@intel.com>
Date: Tue, 8 Dec 2026 10:01:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 2/2] drm/xe/ras: Report page offline list is full at
 probe
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261207121550.2274185-4-soham.purkait@intel.com>
 <20261207121550.2274185-6-soham.purkait@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261207121550.2274185-6-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0105.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::7) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|SA1PR11MB8811:EE_
X-MS-Office365-Filtering-Correlation-Id: faf3594a-9ff6-4ab0-e790-08df54e4262f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|261009223027099003|261021121427099003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: dFj1psYxcv9ow8CF6k7GoOAr41ejAPCgzwsFYjmGdQh7h3guNA/uEISxoWP4slIdf0SZEpHYua3TYem82h5DxRDdFB0qL7SnCATTs+daM90We/6EYfKFFPRyYE3WR/j4odEPxrlDYuWCTQxKFBEtS9z7sVrD57jIpurV3ZPZeyXsS8anXO3zOaqvpPOCo56YzeMWcCUQPc0GWd9hrdk+h3f2EVFlEnb68/kEZiFUrldx71I5kGi5fGsuyWClAmsI/7WeIoX4yvPMgHnChPm5Wd/uXNTq4D3xnyInj/gVwpgFfZpSJjmD4gTBFijhBD0GsPfLBLYrbrk1Y25HNY6fnxUVzK6RJgZx+GVjxlvqAgAh5AMgsOJlxruTZXuKctAzyd60vn93LYB2vP29n6aTtJiJ9DzdaZENBjdcHcb+g7vAZd5/L4CBGx1LbfJHeTCAFoknkk3cdcMpnXZck9Zg7qtRCFzHK5bqyYlFpwpJeBaLLVFr/3kO/3UWLgx8kucr3KY9MGaTPWM7J/JGlITo/l8kOVBR6Tcs0ZAjKXwyejXbPzk4qPPHqF7AgiD2XyyE9jc4FWxc5sveAYq+jCwb+TWpg9NUa6GA2z+G6EDTRayRw5p9Si45IozBv0B6wMDPfxiFAGwg0v5GOmt3exkcylSY4Tl/1851YCBVH1tEJwM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021121427099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2I1RW1EcEM2ZFZFS1g1dFdyaVVQRVRYd0NXMFBGYjBTYTdCK2dkZXZ1T3ll?=
 =?utf-8?B?WmU3bCtUeVlFZXNZb1J2aWorcTF5dXVJUFZhM1lrSDU0WGxVS2lIQTBaMmQy?=
 =?utf-8?B?a0xJTDl2Z0gwenhrRkZiNVlaWGgwTWFoM0I0VkRuQ2pnT2d0U2lMcUY5QnJ2?=
 =?utf-8?B?SlBEc3FSbVVRZnd6cXBGejE5SFNtaGcxQzlVNmlKcUxVZ0VpbGtMRU9nMEdO?=
 =?utf-8?B?UlZYOFJHcTJZS3Mva2FJMFNUQ1hickZleEcxSkZNdXpyZzh5dUdxRGdDMlR2?=
 =?utf-8?B?TUwrVGZib1pEbU9ST0dyL2piQUo1QzlQMEZXTGNPQlBaZ3k5YVJVaVFKSjlZ?=
 =?utf-8?B?ZFpqam82eXB6bkhoMUpXMjBlSTVmZ1RVZ3l2U25RTkJWTDc3NituY09iRmtq?=
 =?utf-8?B?VVduNGlKUkJtMWxpM2s2WElyWmhSYnBHL0c0U3NrYjIwOWMrbXJyaXA1OXQx?=
 =?utf-8?B?RkNUckZTamx2UTNrcU5IMzdlbUVNWFkyZENmSnRyaDhMaVk1eXU1OUpQVDJ4?=
 =?utf-8?B?QlFKaVVOWG12cSt2WVNCcTBDQnlENnErQ3FqYnA3Z0h1dVR5RmFCN1ZzRjA4?=
 =?utf-8?B?Y2VqR2ZXdjYyajRkTm81WnBDM0hqaDJGZkN5UTBlZ0xaNTQ3b01CNExJZ2lz?=
 =?utf-8?B?ODI5cDlvcE5QUE1nTzBtMmV1Zk1JMWwyN0lTTWJMQ2luWTVnRjVpMnkvdVBV?=
 =?utf-8?B?QTE5SFFrS29ZZVFCR2QxVU9VUEgxVUZsMENxdjdQY2VTd3VrbnlzY1JpMkU3?=
 =?utf-8?B?YzRoY1Q5K2VNbWV6aTZjSVlydkliK1c0YkZIMzdvRm1xYnkzUEZLaTlsdklo?=
 =?utf-8?B?aEhpdldJOHFQSm5KUUNWeG9VeGlUd0lKb1YydmlySUI4Z0dLVjE0QWFaS3hi?=
 =?utf-8?B?bnNCM3RZWlArdTlDSDJJd2lpdWdaT0VUUDUwQkNQYWpHREJyNXNrYitocStO?=
 =?utf-8?B?MFkzbEVoL1g1YzFqRnBHRG1DeEZZZStSRjM1dE9oTm1FQmhOazlveVRHb3Qv?=
 =?utf-8?B?Z05VazBJcFZzZ1VVd0l6UnVDTTZHQ0tNejUzYk9qd1VqMzZnTWhqTzVzT3Qy?=
 =?utf-8?B?cWl0TGlhS0JuZXc5RmwyU0p1VkVJdnd0N3dNclFTWFIzKzhUS3d6OEI5RFFG?=
 =?utf-8?B?MG5nclE5cWRNY05NSlQ3L1N0WnBzT215NE1zWmxRck5JMFQ2Z3JTK1cwOFJB?=
 =?utf-8?B?TEdvaXpiM0pteVRLZlRNa2RjVDJrMnlBS0xkQ29hdHRraHZBeVZpUlB3Q3d4?=
 =?utf-8?B?THVNdlkxYnVSeVg4eWpub0Fsd29uQU5RMkhoajRxVlhYTS92RXNHSlZ4dnkw?=
 =?utf-8?B?Slp3ci8wN3V1b24zVGVHdm5UUmk4OGhFSHduZUlFTytMM2lMNFZnMWtndnp2?=
 =?utf-8?B?enBoVHJxT0QyaEYvYlZZK3RXbVZCNlA4eW5DZ0V6bElwMGhKTkp3RG0zOTZL?=
 =?utf-8?B?RVNDVXpoSXdLRFVDVkNBWnZBenRwemZvWC9uSWxPUkE2R2cyOW9tQ0crMU4z?=
 =?utf-8?B?ZjY3ai9WN29Bd3gveEpEakhEcS92TzR2dURmc21KaFZ1RU1CbDVnbDFkdFdy?=
 =?utf-8?B?QkVRRzVuMDM3SStPdkE2b0dKcjNxcFZMcnlaRFo4cldvemFpUytkZHdwT1lX?=
 =?utf-8?B?TXZSMHRGZDlqNTRXYnllZ2Ivd3BMQXBwWHZQdDB5bUdKUjZFK2xjeWtQMmxi?=
 =?utf-8?B?dGhtWGJ4SWdXWldYNUhaMDZSWEg1S1Z0anN0RmhBaWRwb1Z5TXRmSWZnQktC?=
 =?utf-8?B?REJoK29naFRxTzZ1czlRS0IyMXBRQXN0VUt5WWRIVVo5OEd5NW91ZzBIS1Vy?=
 =?utf-8?B?VU9jVi92bld6My9VQ3d4UGZoc0hycTY5Q1JHTU45Tm5rbE1jSGJ2SEdUL1Rw?=
 =?utf-8?B?WU1lLzIrU3FzV3FUN0Z0S1BkTmFRYTNseVdtc25YaldDTGJ0YUs3YXVBNmY2?=
 =?utf-8?B?Vm9sRzhiMFROSXA4bUpZSldqTEs1RUUrS2dhWUhYVTZSUjhPTVEvMWpqVHdk?=
 =?utf-8?B?N0pFTTZ6dTlzVUlleFNLYmdDSzB6WHBRQktSVFNsV2w3c05aSVZGL3RGSjdo?=
 =?utf-8?B?WCtGQWFrU3lzVGRKOG5XVkVrQTQrZlMyMk9WUWUwbjBudWE4SlVOV1NOWW1t?=
 =?utf-8?B?bERPUXo5VVhpUFZGOS95RXVzOUt4RjM5Y3JDOTFRNGYyaWZKc1E1MkhtMWtm?=
 =?utf-8?B?SEljNitvOUpuVjBKK1ltTzJjMEVTT0NaRVJETGRkTE5oK0lsK05OSmRnUS9H?=
 =?utf-8?B?MERqajFqQjRmL3J6eTVVNStYd1B5OFdwNStkTWI4c3pRd2xXVUxsb21UM25i?=
 =?utf-8?B?M013SmIxcElqTU43b1ZIUnlCeThyRk5IY1BuWVhVbnpZZjYxb2o0Zz09?=
X-Exchange-RoutingPolicyChecked: iCLuLsg/Xa5kuLqr2FPWQAx4K6SwUpFBDaRqWTEKLTOJrrwrHqr6CYijjDZ4aLKerkARPjwRRnW6/tT02DykZ7o2BGdH4IOd+c8gWvbUAuXOWY9iyJkWx+D165bQB8StCrzwgb0WMj/7bqn8xyUTwRboM1O/CWCS04Z3q2eh74FRVldx1jqZ7Y4uJhIQQHw9D5tZVLFExIteEj7HDxoknvKZfYlfaYbcCnItJJo6coMBhEb+FzeeA5XTa6p5sw6Thzvfvc1yBCjxth0juSSwtaUWOfGruiV3WzubWltVzlqT/UQFlYxrvao5bNtx3poLMrTUnmeM2m6K+zL3oBod3g==
X-MS-Exchange-CrossTenant-Network-Message-Id: faf3594a-9ff6-4ab0-e790-08df54e4262f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 04:31:38.1637 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 64a7+E1Z5EL3FwiMKsWqs8Ymq0J8baAC9o+1zdCtWDr7Wj38YAyfWdWq0AsWEBKc14Q9hCS0F1U9XpiWCG53Dw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8811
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 07-12-2026 17:45, Soham Purkait wrote:
> During probe, the driver reads the permanently offlined pages from the
> firmware's offline list. If the list has reached its maximum number of
> entries report that page offline list is full at probe path.
>
> Wedge in runtime when an error actually comes while offlining if the
> list is full.
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Only report if page offline list
>     is full at probe. (Rodrigo)
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 3 +++
>   1 file changed, 3 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 67a59604b845..3f4fa7f240af 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -473,6 +473,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   			return;
>   		}
>   	} while (common->additional_data);
> +
> +	if (list_req && state->max_pages && total_pages >= state->max_pages)
> +		xe_err(xe, "[RAS]: page offline list is full\n");

What is the reason for not using CPER here? Isn't this a critical error.
you can squash both patches.

Riana


>   }
>   
>   /*
