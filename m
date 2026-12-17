Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20923606A323
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TGVHZ+4/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E082411341E;
	Thu, 17 Dec 2026 22:01:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CDBA11341E
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 22:01:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797544886; x=1829080886;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=bLruCy55qEx3PXewpcR8L8NnP665cyHf9dZd1tRLTu8=;
 b=TGVHZ+4/9gye/njIwc16tMWQoh2jZXZ6AV64AWHdAo3gPmpNElqkLR/Q
 kRRCNuN290X2RL4is+0yDFFY2KcMq1/ldyPTiJ7HKtvXyB/D3QDtR0UCs
 UoWw2LxmKpSzFmtcmEs/n6VjqxtQYmvdJgNPfRKhOcjzH0KdjUd6FiU2t
 ePjEkjdRgXCyk+D+H6FBARtfYGnrAKDiiuzgjUg8N/hIx5XdVLrKdLDZ4
 n9hVxKFYityL/BijMLqtWhsv/RSNEtySRuCqtrTWwbiaFACc6Lq+nltsG
 fj8SBfqal/PXXsyNY7hm2e4B5lkZr2MrSW8X5P0sPaB++hc74hZVPzKWg w==;
X-CSE-ConnectionGUID: DgDNigOSTWmSGdxxCo9Mow==
X-CSE-MsgGUID: 28svATOAR7GygyayluS14Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6582118"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6582118"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:01:26 -0800
X-CSE-ConnectionGUID: xUu45PehRm+zmq8eVLjstg==
X-CSE-MsgGUID: 5X3r2t3JR3GkpJW+RGxQYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18098980"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:01:27 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:01:25 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:01:25 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.60) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:01:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HL7q7u2roMhHVufW2lUpjKoU7ewcPv9qPCHyX4VVsAcmF/TPH5WgrspmdFCCbBorH1AgHBkh6HdugqdNxM4YsFYbWOx5TDRLP/cuAxmVeN3vkPoR8dy0N48QXT7FGoEWB0frqmS0YzIwLPdvSRE+RyIapOd+XDgh7Y6Xb8zF/RgKhnWOefUsBje2nN/puCr4cKTMnw9oOTYGqPtK2g5sgZhPri5lliVD0w1DdZDPV+xamOiUP0CBPj9P0XhaDrJ7jptwp+qWx4ixVUrPs+rIHfNVRApfPntvP2Qytup7Xqlmvzy6HusYfWJBj/LO5B2fYEg/9ivc7MbmTajB0z21sQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bLruCy55qEx3PXewpcR8L8NnP665cyHf9dZd1tRLTu8=;
 b=VYeD9cmLr5cDcwqRBA3wWsCh+0CfRNRP99v6oZWgdNupqa9+hQ/7gL/blgwddZ/HIKly0oxU0gIaGvD+H2YrrWc4oN+x4ioiKcMxAEoLCwgigkP4sp4RimZj4rusL1KXBrOFHhJYirhU0yqb946zk8vmPqxVnSUzxlQsOgDuIb3SaqqvNHlHn6yPtTS7fvKEMHkBXMvTxIvvptu1Lt40G2mh3C2IDIpNecM74WxIao0ePXjddi3zgh0auKIsT4d/BAasJvStyrI9VFwIq2mbfaQStSDVwSQ21Ct5yrIbyNvmwvRE+U+9nwwd26ImsLH1YCLNQRIEXPIbvrBeLWC2Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by SJ5PPF01FB7113C.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::804) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 22:01:22 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 22:01:22 +0000
Message-ID: <7b0f25ff-9fd5-4fd7-9462-5c26de28ad00@intel.com>
Date: Thu, 17 Dec 2026 14:01:21 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 04/15] drm/xe/pf: Helper to get the VF debug log support
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-21-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216133426.526063-21-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR13CA0200.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::25) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|SJ5PPF01FB7113C:EE_
X-MS-Office365-Filtering-Correlation-Id: 56a95cc9-461c-4477-8ba5-08df5c894987
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021121427099003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: i8Qz7n04ulO1rQCrqpu45qB6o8FAw/7jMPUfVkv8MlBL/TQ5dISgg+LvKgSTrK1pF3R6suSm8hoy764Q4eE7LCFrClrHHK5ylM0Fod4pFodVbMG4cT6I55gbLxb8spY8Z/JF8Mu3IoypNKbHX/UpdL9RaZ+zpnAzic57FIAvKQaKmjzlbYUpiTGUpuafbJp9pzw/rgHZ9CsWtUndcbzrHlTmlRKGEzILx6YOYVrryAf2ga/rDd73KiA3YY7Sbn/zv1KLiQA6OKnR2kp7oMmqA/360vE5m5zcBNvzR/LL05TQI+c7Nt4A4yPnWIvxyk8UHmr3dwXw96h35s4E2e6RtY7QX+whgDVHrE+MmvRQ1CpCLelF4/PpQepXIoJznHL0TEyuAAh++5/OxM6/SMp8Df97gwk7afTZXDnD5dCqPtp6EJaCSBhn2cHQWSIqvRYl8wBBCoWE9Vy8MN/BrZTNcSOLG3rnM7DNTHHm5REBPh1l0KYNI9BTjhUvw1/00rfaxXpSspj1FvoNNQbcnxCvC4JYeSjA5oKpH6cULtLP1UhFb81JAEn9l+E7Uyl1kVEWFJSjQt96VGp53Rbwy5b8uFcqiND7Bw6H4i5+XWm3sX16qtoWtPfR0j5Jz1L+i37lKFsXnXGCLDkOkXqFue4tvAd9d9ZcGS1VyA7BIDHn5pk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021121427099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OW9aL1BzU2VXTnBqRFRBOEw5am56K1AvcXdSNlhYTDFEVUVzdEtITytSY0Zu?=
 =?utf-8?B?TDQrRlZLbU1Jc01PSDVoZGxUTllXKzEwQnNRUDUyZ1NSbllNc3V3bTgxTEFn?=
 =?utf-8?B?d1lZc0lYRnhMTm84MTNLVk5Eayt6L25KNlhCOXZmSXpHeDV2RytmTzQ4MnB5?=
 =?utf-8?B?Y0hYMXJLK2IxdlFVbDQ2UWlQV1dGd2VYd0tScVZYOXdDcy9XemlrU3kxb3ZM?=
 =?utf-8?B?bDJxbThkbk9vSnNZMjArYXdWZGk0YngrYzErb0F0Y1o1R203RXZNZUFLd0FE?=
 =?utf-8?B?NDhpZ1hqamFkL3BrT0dmTnJ5T3dxaG1aZTBmOHM5cXM2UlJQV29SdkJmUXl2?=
 =?utf-8?B?QUFTV3NXamN0alExakpnQWEvdnNuMXB5YnZGa2lRUXBHb3hKeWEzd2dSZkJL?=
 =?utf-8?B?Y1pYN1E2ZVU4Vno4WitwS0hXWjdKNWhqNi9uZVNVb25nSzNKY0xFUGRubHJp?=
 =?utf-8?B?Z1RZOVkvQzQwNTBEMlBmaytNM1dSVkpOenMyUjNmbHJoNVNETnhhSUQ1bjdC?=
 =?utf-8?B?VjJGSUpWcmRFeW1xZ3ArSC9paUl2UU11UEFqS0tkUloyRHorNHF2TG1mUE4w?=
 =?utf-8?B?L1NTUERXK2NweUcrRFpxd3BXMk1TdVM0SkQzQURqR2ZPNU4xMy9tNEZQQklB?=
 =?utf-8?B?dVZkZ0lkdEtZemNXaElCQ05wS1ZTL1ZJYU9qL3JHYnJINTh1MGt1RVBxSDE0?=
 =?utf-8?B?TXhxUHJxSG1lUWVKRk9zNkFIWmVCRS9hSyszNGdlV3pJN0VmM05tampVOFJH?=
 =?utf-8?B?RFVOWDBRR0t6cDIrQlUzbklkVUZvMFdJbUpqTEllL3YyOXFpUVMyT0RpaEw4?=
 =?utf-8?B?d0JxQy9QdlRlSTdzNlQzTXBKbkF4SnZOMEM5QjVGZlRqOHpkb0p2a29YZ2oy?=
 =?utf-8?B?UE1vNXpNRW04ZXNWKzlCdmRFUWt0WnNLV1lsdGwxVlhHRUFXR0d5aE5reWtv?=
 =?utf-8?B?VUtyeHVhQkxqaUZYc2xSRmZMYk5ZNXo3WFF4bDk1WGxaU3c1dVhmc3VNdXp5?=
 =?utf-8?B?NFluMXFhMWJLTnBiYmVOc2xaSWg5aFYvOStYM1BPTmdnaHBpTmpiV3BtSmhF?=
 =?utf-8?B?QURnUWdkbEQ3bVdIRjBOTS9TWXFvQ2g3L3RMN29DMXRxWUh4REtLV2tNSFcx?=
 =?utf-8?B?enpONS9GUnJ4S0pTclh0bnFLY2oxakxPdVlvTWpkSmhCQnQxQXN4SmpTY1B3?=
 =?utf-8?B?OXM2clR1dkRJUzQ3ZHNsZFF4NENoakRvMmdNYkY2VWRiTElRZXdNMzVycldx?=
 =?utf-8?B?MXRxLzFpMC9KTVRaWE9GaGhsRDQyRlFCWmJiZmVuazYvenNXeWZNKzh0K01z?=
 =?utf-8?B?OWo3MDYySkd4eUR5Y01TYlllYS9DbXliK2UyK09IemJhS29ibWllY2syMFRC?=
 =?utf-8?B?ZUNPaGxEOWRRK3QwbTZ0OVVXc1lNRUNwSVNqTHZRd25XWUYyTzlDTkx1dDJl?=
 =?utf-8?B?ajlnTnp1WXRvYjk3NHBsVGlCZmJqbUVBQzFoTUkycFRjbVczL0RNSEpTT3I1?=
 =?utf-8?B?dyswTHFvaEhCeXBxalpPbjgrNGRISnJPVm5zVjZ0bW9LVkZLeDlqQlp6UnBq?=
 =?utf-8?B?TVlPV0ppK1dybFliNFMrbHVmYzNWaG9ZSW9tWlFQTHRWMW5FMG5XVDdwRm4y?=
 =?utf-8?B?T2lPaEVPQmdFSGJRN3ZWSHYvdloyLy8wTk9HVVRiNHFvSHBZOHF6cDVVLzFU?=
 =?utf-8?B?QWFWYnIxQlRBQ2tpbSsyWW9jVlNvQ2ZtbExORGVNRFVDT1dBQnV3bXVTNzhR?=
 =?utf-8?B?a01YZjl1T2c1RG5leVJjUFJEWXI2d1k5bXB0QXg2endidWJPMURoeENJOTB1?=
 =?utf-8?B?VGtZME5PRDB3UUYvY01vOW16eFUzWWt4MHByektjMXB6K3VEWjU1WmRFcjF3?=
 =?utf-8?B?bHF3d1FEelk1dm9wZWFWdTVuWnlFUTZjdUcrSytVVjl4WlBsKzdFN0NqR3lt?=
 =?utf-8?B?RmpScGJxVDAvQ2VFdDZ3SjQ3YXBYc3p1eUJMUThKMXkzNFhTVndtUTBEYW5V?=
 =?utf-8?B?N3NydTkyZ0JSSi9uakg4T2NSSUVrQnpQMXdhMWJydXo5SnUxcUZ0L24vNVBX?=
 =?utf-8?B?b0NMSDdPTElpVFJXR3BKVmZHc3dYU2swSko4ak14OGpOM1VKcEpURWkrdEU4?=
 =?utf-8?B?SGxDK2VzZjJRc3l2VS9xL21QYnJEMmlieTFiZHBDYkFFZkEzSEI1SUxIYXo0?=
 =?utf-8?B?dUhyQXlPVzhTUUFoZUJPOHFZRmlrRExQa3FQN0lOekU1ajZKTEpSSzRxTE4x?=
 =?utf-8?B?dEFqYlJpWXp5U0pyLzgyS1JvdDhOY0kvVTQ1enhjdUcwZW01T1JWSzV0U2Fw?=
 =?utf-8?B?bDdVaVhMSXR6dloyeU9NUEZDL1BLdlRtTnhERWJGbEdnbHR3eVBCelV5d1Fm?=
 =?utf-8?Q?5iRXf6BF1+M6Ty+o=3D?=
X-Exchange-RoutingPolicyChecked: E0GrBfO3Sjc20d51NvMPplAKJBNGOgVw0IubcyEanOSXNXhRUG8dnHgwrGTKA34Z4VucLUdDIbyr7LCfWyKlsliPdlrGvLq9xqzEaAoRECUz8uDSarByxUMV3wabzFTsNrGZb9n/UhDSUwrUkOtJjwcgkvHaX6dpYzbMKLC+LQDeFK0acgE67cdOuHLi17LhpIsCgLjlPXMix0pUkc23umRBqkTwVSlsQ6m92q/2UbuPqQngu6MRUwKSU1gCDeE9f5pEjO1c86SWkkghM3JxEA8nwcllMOxg18y4QIWwjwFTihxCLTRMCKpIJKEx1OYK7jiP8V0K6LJcNHsQTGgmEQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 56a95cc9-461c-4477-8ba5-08df5c894987
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:01:22.5030 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BNdKduDCWVsJgwDkiqMrfx9JThM+JAkcvYNETkrdW9n+qrMOiV/okzvotr7eRH+KuaVjsAbmLugqpO7JzjQ/bIO4FX4AITSsLAbk/ZE5xDs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF01FB7113C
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Same as with the other checker, just squash this one with the first 
user. The code itself looks ok to me.

Daniele

On 12/16/2026 5:34 AM, Satyanarayana K V P wrote:
> VF debug logging is supported starting with GuC 70.85.0. Gate the
> feature on the GuC firmware version and keep it disabled on older
> or unsupported versions.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>
> ---
> V1 -> V2:
> - Simplied helper function.
> ---
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h | 6 ++++++
>   1 file changed, 6 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> index 6af219d93c3b..5e181c8475ee 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> @@ -7,6 +7,7 @@
>   #define _XE_GT_SRIOV_PF_HELPERS_H_
>   
>   #include "xe_gt_types.h"
> +#include "xe_guc.h"
>   #include "xe_sriov_pf_helpers.h"
>   
>   /**
> @@ -32,4 +33,9 @@ static inline struct mutex *xe_gt_sriov_pf_master_mutex(struct xe_gt *gt)
>   	return xe_sriov_pf_master_mutex(gt_to_xe(gt));
>   }
>   
> +static inline bool xe_gt_sriov_pf_debug_log_supported(struct xe_gt *gt)
> +{
> +	return GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 85, 0);
> +}
> +
>   #endif

