Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BA9E606A32D
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 11:14:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KHMNPpRN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 32AD2112EE1;
	Fri,  4 Dec 2026 11:14:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AAA010E744
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 11:14:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796382878; x=1827918878;
 h=date:from:to:subject:message-id:references:in-reply-to:
 mime-version; bh=0bz2RasgEu72z56z1BKvgeM6mcNIVQymp+BXo6shrNw=;
 b=KHMNPpRNucTHD93Sef6DWDlUbC4hGHUP/K03ymckv9sIVXbVRk2eSrvy
 +Ab+fmOFk3GqD/L0sPl0QcxC7Mahvp9dnHf984ienzwJj9RdaW/XTGeR/
 X1IyHqU2kK60CCT91jhejS+KHyv8jh3fD4erEJ5pIjauEwq0Fvdy8HsFV
 j2XzDOSZdHAJo8CAMCC3wt5TccRizgRnpY5BnUBg1yFjdk39blQ2VZqXe
 ZUMJ1E9aX4sRu1To9MVPZuBRj7Pi6R5xzOvHUW4TgIdsnJaDm7Z5hF5Y+
 5xtLGU1OPmpiz6pBK7L5c6eV3CdmatqjXc/KS/14yqVpQ+benpjHzt2/p g==;
X-CSE-ConnectionGUID: lkqoLkWqS96Yswuf9ddm1g==
X-CSE-MsgGUID: 8Byw4h/7SwOvs6qy5vPvnA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5277522"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5277522"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:14:38 -0800
X-CSE-ConnectionGUID: HDCkggSNTUuxKg5OyZLhig==
X-CSE-MsgGUID: rL3Ny/2BTMi4U2BfY8xrQg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14062664"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 03:14:38 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 03:14:37 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 03:14:37 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.41) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 03:14:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jZihAVFxM4VuY3UdW2QK1z9R/54PmXeNT5R/xR0YyD5CgHq6CyNHwoZF/ewuQ5cQLMtWALFKH2zT7/KcSGmappAirVUiHyJ5qRV38xYUIDgVwuU/bZLPolxY2qz+I++5tP1cLo2Tc2zmQ/hgGXYV7AwO1k3ha/NyubUyeauzZq2j6mFxQtyHx8UjTLBOimiGCH+5h4SNSlFUlaECqFrpvd2zY1ra2TNRjWRVg5y+5OuqokVciOXoFp36TZoQdWinVARv1HLYOi/hvQGdV0P0OkopHxs4At2h+FGgRjcbYASCwWHH4rMKwRiD5a+bRgpcFSQQYUZT1lXewoMA0JJURQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0bz2RasgEu72z56z1BKvgeM6mcNIVQymp+BXo6shrNw=;
 b=w1W/KOGZ00H8vSn3vEl7icnla4tKWPw6uEN/3OD8Q5OhqNCaXNuzL4dgBHoNGo6dvaiKPgiND4asOvLcuIVpWh93DUKD6kUGH1gXgAWpsb/sxlGTXp62cYhd7L1dbZSfsqqQoX7k2GCq392Isw+SL/FNFmeb47CDHUabmI0XI8DhG2wCM/b99m6umEs6dC3gSzsDJULgqixm39OhEj7b7AbZDcyPFOeZVTb+E6fZ+FUrZPYhMHykhknbbY0qqVS2vb4wAZVf355JqklBpy38JaifLlIqEUeKa7Ux6ACCGpw2OOh7/CaCAKoB5k1mheJf3i/GsjZQN9I0oqYgDfu/lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA1PR11MB9802.namprd11.prod.outlook.com (2603:10b6:806:4d9::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 11:14:30 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 11:14:30 +0000
Date: Fri, 4 Dec 2026 12:14:25 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
Subject: Re: =?utf-8?B?4pyXIFhlLkNJLkJBVA==?= =?utf-8?Q?=3A?= failure for Add
 helpers for VGPU profiles provisioning
Message-ID: <20261204111425.safnfkb2oee7uhtl@intel.com>
References: <20261201162219.22723-1-piotr.piorkowski@intel.com>
 <179614611780.19635.16707342209809301361@8b00d9f022d5>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <179614611780.19635.16707342209809301361@8b00d9f022d5>
X-ClientProxiedBy: TL2P290CA0003.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA1PR11MB9802:EE_
X-MS-Office365-Filtering-Correlation-Id: 7a5cc449-ecd1-4e25-ac7a-08df51f7c458
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|5023799004|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261021130227099003|261102123227099003|261022115727099003|261021121427099003|261022105027099003|261021123027099003|261021133027099003|261026130827099003|261026140227099003|261021135927099003|261022075727099003|261022113327099003|261026135527099003|261028144727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: cYO6w84vQ+kveq6zNYErsxMznsqXgVcLt5J/j2iff5lkL/fqOrVVYwOJgjYQ894umxCa2K5B3ZjHAFHF4QMNZlriZqaVFKm8XUEbQzk3BW2Hb28n4YSUkQqL7xibSF94Gu0wyY8Xz99itiwAqg0lKRkaooyzDN39XXQBrUaemvXuBsTTxg3543ym4VZgaXkQeYYzMh77foQ28WNBDbZ5pRsGzOcg2cajlus4htUQaHIuC4Z8Mk0iYWNVWh1Pu+YJIqSEVtzI1l6w5Hoe83QvZJWLPEDHfj9pFcS95ecKbNJ9XZKWL7K/5FM7QhY2FWcV6I3nrJI0Qt4fck3RYMy2hL8gvP8KB2y5hL5sUQ0QpBQkci6+CaYEag2XOvPMyBBO/rYbMXU4JkaGkzaKfsoUYLj2KMdWr0jUEyPLbC9UrUrrnhAWXcbMZf+FLt5o+EzTuY8zfjPMcnR7egI9TV9TNH1QOfq+B3nBalbVeNwBFsiYJVc0zxMSgvxv3NZjh0btCvViQ+leQBGPx/uPjaq0DDMzRjokCk2reASCnBFrCfpyCSIgLqT6Cl0jQa5CzIkulVGWX0UA5MFmV938p1I5yTOKOnxadiO4/UJKv4hrCwM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261021130227099003)(261102123227099003)(261022115727099003)(261021121427099003)(261022105027099003)(261021123027099003)(261021133027099003)(261026130827099003)(261026140227099003)(261021135927099003)(261022075727099003)(261022113327099003)(261026135527099003)(261028144727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SjZIY2NwU2VvdWNYMjdlVjNzSjNhNFA5Ym5Cdk9yTC8yKzNYUlB2a1lBdWh6?=
 =?utf-8?B?VEFkVmlCUkx5ckNIZExBSEk4aHRtMDFHMEtsd1ZkblZXN3dTbU9WZGNZdnV5?=
 =?utf-8?B?d1lMMjByS1k1bS9xNkFObTV3L0lsalFzQnp0ZHhtVW1Cd0sySEpkZmUrR0du?=
 =?utf-8?B?T21FR0RBbmlmVXp3ZDVRaCtNRDU1dndHTklzTVZzU1pqVC80TUYwTEprekNu?=
 =?utf-8?B?TW9ab29melM1MkdRZXJLQ09TckFTWGt3Tk94eWxXanNMdDViVFk1Wkp0eUpK?=
 =?utf-8?B?d0VMTnRpdENHdkNGTm9pQmwxSEt0ZHZhWnNPdWlTbkQ4anBnT1lLVndBNVRQ?=
 =?utf-8?B?K0Vud3o4NnZ1M25Ta2hGQWpUaDQzZWE5aU4xdHg3YklDdEY2cnJ0Z3lrWEJk?=
 =?utf-8?B?b1cyVkw1SlhQaWtwUlZBNDFUTzd0QWlFZlhaOEZZSXNHZklxRjdXbzFtQmdY?=
 =?utf-8?B?ZFkxWFAvK1d5SlRETnhVNlI0Tjl0NWZkUU0xZjZjZ2ZwV3Fva1V2M1BjbmhW?=
 =?utf-8?B?MWVjUzlJTGhzMnRCTHRHQkx1SElyM1lDV3FGTXVwMXFJdU5mMkJqY2ZNMFVB?=
 =?utf-8?B?T0hTU3lWMVdhQXI3b0FmNTArcmJrd21NcXZxamw0aHZPWmNBbzZoaFNqR2hC?=
 =?utf-8?B?alRnWWU1bSs3V0NoS3IvYlRpSnNlSytpMDhNWFVBVWtRdHROV1JJS3lkNEVR?=
 =?utf-8?B?Wm9mSHJpTmRJeHlXUEdjN0UwNjJLaXZOV0VXRWU5YUprc2JBQjU1WnVuc2N3?=
 =?utf-8?B?MWpvZTVwVExwSlNMc2pGWHlOdG5zZnNMaHlMVnBXKzh3WUZKdDU0K2xLaVZR?=
 =?utf-8?B?VWJJYk1QV2tQZHNwWTE0WUZLT2RCeW04Q2xHMzFlNUtadFJjdmcrU0ErV2lQ?=
 =?utf-8?B?clV6R1dYaXZqaTdRWkx1RTFiYW9qMGRvaGVjVEZWejEvMXoxbnRKZ21icC83?=
 =?utf-8?B?aU1BVkZNVUw2a3JtV1EwMGt1cWh6czk1UURvUWhYNGNraW1EdnlmRHlCVFBx?=
 =?utf-8?B?MWZmTkMrdnk3NStYbnFJbGErNHlJZUlmL1VQaFlnS0ZIL0VDRm4vM2JVMHZN?=
 =?utf-8?B?YmNzdXFvYXdmYkJNeWxKR1A0NU5ORm1PUVE2S3g0dlFuMDRTUkszakEveGdR?=
 =?utf-8?B?ejVRbXVZS2RZUzJFWkFPcjNQeGNteHltZU8vUUpXKzVMaEVMV2pveElQSW1M?=
 =?utf-8?B?VXdIUVVKc2gvZlJkT3JpYzgvOFNRYVhJSnJEbmw1TlBpY3kwTkREd3JDcm9o?=
 =?utf-8?B?R2dtUWFkSW0raEpHcEg0Q09WTlQxYi84THdpOG9nY3llY240SGVFVkJJTDlW?=
 =?utf-8?B?L3E3S2lsbG9hY3Nka1hGUTFIYS9tejFIVHF0UVlBTW8zRHg2NzdYNGdxdTRu?=
 =?utf-8?B?SUhqTVI0bTdnZzJRVHRXOTAvOHJsVzFlREhQNEpDZmc1NytuUHcxS1VFRkdU?=
 =?utf-8?B?cFljY1gwL2RNYm5IODdLdEV4QlR0U05GdzZrNnRJSmZzdEhjV01RUlEyc0VG?=
 =?utf-8?B?K2FNYXdXZjlVK2ZPbnQ2OW1WRWdLRmV5MU9UU25Sd2lIaWRUazd3dk12MzBj?=
 =?utf-8?B?Tm1IVmdnblZTbHI1ZTV5d01qOXM2akZac0toY0hvRFlZMjhwOEhkUTdqWmp3?=
 =?utf-8?B?NU9NZTAvMHlXRFpMN0R0ai92NEZQZTF4bTYybWNMMlU2RGFBVGV6TGxyRnhI?=
 =?utf-8?B?MXJrUHNHRGhFeld6MkUwbEVodTJ0cE5NVnUzSlZmcStEQUhFTGRKNmxmNFpo?=
 =?utf-8?B?d2xhL0tCZDg4UWNrMVdaWHZYRFZqamhybnVNRHloVlZUUzB3VGVWUE1pQkk1?=
 =?utf-8?B?cGhrYXl2cU9zTGFPZmlSeVptRFJ4dTNNTkJCc0xmc3lWTGpyc05NUWMvOGlr?=
 =?utf-8?B?WVQwMG9jdlI5VTd6YW9mNUFlcWxOc2FtUGs0N25tb1R4OVZpaVB6VFo3c0hj?=
 =?utf-8?B?RWZrUE10VmJyd2dMekhHYzhMcXp1TDJKdkMzaGE3bk9tTGdqODc1QXRnc0g3?=
 =?utf-8?B?WXhNZG5zNVpjNjgwN09ocnV5VHJ4UUlHZ29PNzlMZDZzd3FFZ09od0ZPS0xD?=
 =?utf-8?B?cDV3ZFBwZGxvc3BUeFY1eEd0QnpGc2dQcCt0TXZZNm83MEU1WTB3Vzd5UHVy?=
 =?utf-8?B?elh6YktpbWFhME1tUk9hR0FsU3E3U280WHhDVGpBbmFDMzk2aDlkZm9MbERt?=
 =?utf-8?B?MzBQcjd4VVoxZFVBN1NqOUxRVzVBeUI4eHNpb3BKSFlOQnRtRXRmWjV1VHMx?=
 =?utf-8?B?bjNLVDZhRCtwVjRnNmJWWnozU1dCdkVONDhLZ2ovSzFTdFdXTHh0cnFIenhM?=
 =?utf-8?B?ZE1PNGM3Z2hLTytjaFJWOFZPUkNtSjYzVG5WcnpkQ08vVXhCcnhST1JOWHFk?=
 =?utf-8?Q?g/9A4gE1p2/CZz0I=3D?=
X-Exchange-RoutingPolicyChecked: XkDeBe9L/0leIlM2GIRBCgiVoGzBBAt0iHzmmMX1SLYBC9iw7WGv1edBGvodTUqsECpEYy1m6LbawaIhJ+CSx0bIlmjioou9Mh9R+zAqnr/0/3WdQniKAYRwERNTMpJTy0lgJE+7CGe8Q4zikkkRb6aiOygpUYKhCwlUKGEguZmfIzZ5Vt39LLvcQ4t94kbvxUKMHkeOzjuvUXdb2yuiy6Ah3/je33mKl6MMxvDbLv6Ezc4D/mcxvj13Fh19CFSlL8uVB7ZBrrlcJ9fHZq1iUUn8rbPp/FOzbUf3PGlCfLXt6gPpfrRCpHajCFADmnv8GAjCc1dy/StashGxgPStAQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a5cc449-ecd1-4e25-ac7a-08df51f7c458
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 11:14:30.4218 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7h/+Sh7fBTTs5QJJ/M2QsjAdypgGn8hkKgY1h3NkJo9QKvbeB/gyla1rV8k79TmwI+ImrkGPFZXvzy7vKX5cg1fYcWvIcYgCLzL8A3lODjw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9802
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Patchwork <patchwork@emeril.freedesktop.org> wrote on wto [2026-gru-01 17:28:37 +0000]:
> == Series Details ==
> 
> Series: Add helpers for VGPU profiles provisioning
> URL   : https://patchwork.freedesktop.org/series/180187/
> State : failure
> 
> == Summary ==
> 
> CI Bug Log - changes from xe-6273-84c2801ba68c91f613802f666010676d07847116_BAT -> xe-pw-180187v1_BAT
> ====================================================
> 
> Summary
> -------
> 
>   **FAILURE**
> 
>   Serious unknown changes coming with xe-pw-180187v1_BAT absolutely need to be
>   verified manually.
>   
>   If you think the reported changes have nothing to do with the changes
>   introduced in xe-pw-180187v1_BAT, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in CI.
> 
>   
> 
> Participating hosts (14 -> 14)
> ------------------------------
> 
>   No changes in participating hosts
> 
> Possible new issues
> -------------------
> 
>   Here are the unknown changes that may have been introduced in xe-pw-180187v1_BAT:
> 
> ### IGT changes ###
> 
> #### Possible regressions ####
> 
>   * igt@xe_multigpu_svm@mgpu-xgpu-access-basic:
>     - bat-bmg-3:          [PASS][1] -> [FAIL][2]
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6273-84c2801ba68c91f613802f666010676d07847116/bat-bmg-3/igt@xe_multigpu_svm@mgpu-xgpu-access-basic.html
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180187v1/bat-bmg-3/igt@xe_multigpu_svm@mgpu-xgpu-access-basic.html

Hi,

The reported failure:

  igt@xe_multigpu_svm@mgpu-xgpu-access-basic - fail

is not related to this series. The series only touches PF SR-IOV
provisioning code (xe_gt_sriov_pf_config.c, xe_sriov_pf_provision.c,
xe_sriov_pf_helpers.h), which is executed only when the device runs as
PF and VFs are being provisioned. The xe_multigpu_svm test does not
enable SR-IOV and exercises multi-GPU SVM/migration paths, so none of
the modified code is reached there.

Thanks,
Piotr

> 
>   
> Known issues
> ------------
> 
>   Here are the changes found in xe-pw-180187v1_BAT that come from known issues:
> 
> ### IGT changes ###
> 
> #### Issues hit ####
> 
>   * igt@core_hotunplug@unbind-rebind:
>     - bat-bmg-2:          [PASS][3] -> [ABORT][4] ([Intel XE#9841])
>    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6273-84c2801ba68c91f613802f666010676d07847116/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
>    [4]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180187v1/bat-bmg-2/igt@core_hotunplug@unbind-rebind.html
> 
>   
>   [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841
> 
> 
> Build changes
> -------------
> 
>   * IGT: IGT_9220 -> IGT_9221
>   * Linux: xe-6273-84c2801ba68c91f613802f666010676d07847116 -> xe-pw-180187v1
> 
>   IGT_9220: 9220
>   IGT_9221: 9221
>   xe-6273-84c2801ba68c91f613802f666010676d07847116: 84c2801ba68c91f613802f666010676d07847116
>   xe-pw-180187v1: 180187v1
> 
> == Logs ==
> 
> For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180187v1/index.html

-- 
