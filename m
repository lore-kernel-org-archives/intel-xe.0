Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 226F8606A334
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:22:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fglCx5LZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D873110F6EB;
	Mon,  7 Dec 2026 22:22:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 722BE10F6EB
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 22:22:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796682147; x=1828218147;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=5Cth0dliYtrwukC7dKDbsig+tlNClBAxkLSI/QUvZZ8=;
 b=fglCx5LZdpJHgzLUgVlpf4oQwFEnElQgqr1xC2l129llp87fqAPyKLQF
 jbUx4b424kMO8eTbiBIbMJ6T7+tL7/JHpOWToSFinSajPKZoVDEG5TeTJ
 /Bk6QVucrvZpAW6A9YuFDnOpFcD0hGMjuK4IzhgLqn4/qZ9ueivafu57t
 RFatiSb5Q7gzNlsmNUP5S0HXNPJh1aa1BktDQaoWDfwDDBJPkE39Gbh5k
 0eyOY97XlAzdHSiIPqemcIvnnb/9vXwX+IZXwSKx9bjDIpo8eYSwJCRMU
 iOQE0figsGEEWubwhiRjy74qmn+SE/M2L7KrLDEnl2CBA7ZvFKjaZb40/ A==;
X-CSE-ConnectionGUID: WniLJdq8Sya8yVAANCeYJg==
X-CSE-MsgGUID: 4FFw0MY5Sk+9+POa3QozOA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5620955"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5620955"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:22:26 -0800
X-CSE-ConnectionGUID: D8SuJV8tTumg4Ms4hP2ChA==
X-CSE-MsgGUID: Bdc7u/qrRkOgblZgzW3SKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14691773"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:22:26 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:22:25 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:22:25 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.46) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:22:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uttzdBQl19Uq6BqaYtBjoEBsLOc7MRaHeMEn6XXqL25NuKrP9f6gI2qqOWiEYILbVSYeiU24PwJZENV9sJQb5N3WXL6vmWkqbCGoS+op6Z52MGQwJL/Fr9YMTucJ35fBWHbf8fVqJVUrTAgMMETB2ky9AxRdAi6YhBREy8BiGvoJ36topu6TmHBCKQFRknAikRG2/ClNqMco/UeCAQQyqyED7gD2U4RuzqzC67PxsGBL2Im6U8PU24qVcdzjrN4CV83qhcJdMb5c/W1OOpJGgNBUtTiTCP6w4m/oAY/lYKUA74wSSALUnhWa6rYawQ2ejm3xgZ+mrpQ2gE4n7nYI5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5Cth0dliYtrwukC7dKDbsig+tlNClBAxkLSI/QUvZZ8=;
 b=enaUmG4KJy9qEdvI9/EClIdCGh1o3MmqVBxiQ5WhIq+P5wehQXGa5aGnO9rh2Yczq/0Bd3w4bIXb6EvsT0tSD93YvyVH2YEAgTym72YXkEH1idgvo6D0nVLmT3DTQNn6WYTg1r87VTusqDfnXIFNnDGzogxTXEZWu1WQndTaPpjTxPt8I5shCdUHYr0GVJEhvnS0rrj+I2rrfNv6uOfeSb4BpJU7ug+1lvT8qNe4GX1DDmGnIiXc0XzPUGX8JpQHdS17SS2Y5MPwWDtIehkubvEJn9vbkolZpnwHj+vaPDHWYNG5y5P0eDve5OiY+be/E8GHlLvJueD0eJTfMKNs6g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA1PR11MB6195.namprd11.prod.outlook.com (2603:10b6:208:3e9::8)
 by SJ5PPF16CC3A048.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::814) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:22:22 +0000
Received: from IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391]) by IA1PR11MB6195.namprd11.prod.outlook.com
 ([fe80::9ca6:19ac:7036:d391%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:22:21 +0000
Message-ID: <9c426679-3960-4a2d-a9e0-bf2c8d42ec91@intel.com>
Date: Mon, 7 Dec 2026 23:22:16 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 6/6] drm/xe/pf: Notify VFs about new bad pages in their LMEM
To: Tejas Upadhyay <tejas.upadhyay@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <himal.prasad.ghimiray@intel.com>, <matthew.brost@intel.com>
References: <20261206102648.274371-8-tejas.upadhyay@intel.com>
 <20261206102648.274371-14-tejas.upadhyay@intel.com>
Content-Language: en-US
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
In-Reply-To: <20261206102648.274371-14-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: VI5PEPF0000090A.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::93c) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA1PR11MB6195:EE_|SJ5PPF16CC3A048:EE_
X-MS-Office365-Filtering-Correlation-Id: 1d1d0558-7ff7-448d-33d5-08df54b08fe9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261021121427099003|261009223027099003|261102123227099003|261021123027099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|18002099003|22082099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: JKsG7kk/pz4DJcGpVxkxbrJn10W4HSPq7kym8YDQ1A/q+NIAYGRafZEDayE3YJV98UvBcEYCWPy83B6AZH190wZ6X6bH/hVG87ZQbEH93JZfQqJ3fjnE1RgGiCb4lBg9rxNT4PAzeJCa+ZXClXxs9HAaHzK3Ptv7oBmCyKRe1F0hz6dgfaTQTMVj9i7ASWOLdBfJ9jwy6xEW4TFCxOclQ/NUMAjQscFH9XVJ0dikApkumwV/wMxKf/tk1C8sHrQhPlfKs7cL910CHPkuuzWkTvoZWyeuRpEtwkdxRCwC9rilqpwHT2QaStOvfiSOCHlXMlPQLT4pymebfV6NsTLy9k0ZFzB3XT9stNrT0h8tQwoppcGSI1JK26hk6GZ1InmIW+wElmLbaHHae2XBhqTZxKAytvOv74iRcT15pNTHbs9XWGp7r4LtH8p7cQ5Z2uVH3iyea38V/dIj0vHaGDw/GVBOK+M2nJKxFAe3IRQ+LaNxOxVwjEfcqSqa9i+grb0EF4iYKsmAH84NyTAbqSCajkrhapgb3aEJzq+h3BPjNTTVLN3yXY5jSKDKMzWMQrfFbZ0llPeBTi+QVp3L9b5XF7Qe991Zv/iLc9vuaYUGOZLBTonUFCMJE6l/AiDFYInGWChG1/7D2antTJ0riRm1uNsGO49yYlS/3E+IV7dauAQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA1PR11MB6195.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261021121427099003)(261009223027099003)(261102123227099003)(261021123027099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(18002099003)(22082099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SXBraStzVE1vRkJhTVdGSkp2ODlzTUhDbll3Q1NvTUs5WWtMSG5POUtMdEJZ?=
 =?utf-8?B?N0xJZ0dDUnBoQnRVQ1NqcExpQm1WRlRMOGduSjdTTDJ6N2hVMFg0RUlRUWN5?=
 =?utf-8?B?VGhJQ2dvNkV5Y0pZdC9qeUk0VkZCSENXUml4RXFpVndCOXF2cUwzQjgweUg4?=
 =?utf-8?B?T25NV2RsLzJxSzNzTWFUNnZPRXdpWGtoMjQ5OTZnalpuOVAyUThNandlT01i?=
 =?utf-8?B?QkQvTkIvTkVaanp3U2RNMGQ2ekRiN1EvbENzamNKRHVKeEZLNXJrRk5BVjBw?=
 =?utf-8?B?ckY2WnRFUVJINGVYNHVyQnh6UVNxM3d2by9QSXQrNkhKdllrVWNSdTBOekl5?=
 =?utf-8?B?QlVzT1BSanhxa3dBaDU4YVhWWGhyaGRnNFQwVlpDVjhLeW9JYnpDbmh5U1pt?=
 =?utf-8?B?cGhPeVBZenVOTUVEWHpSUzNTb2xmdjhjU3pGL29GazVIdk1GWGxOYU80bUF3?=
 =?utf-8?B?WS9pajQ0QlpnN2M0TXZ5cEdHaW8rTVdOc1hqNCs1TXJiOU5hdzByTTlvdzJ0?=
 =?utf-8?B?TkNITUlKMVl0ckxWbzlYclA0KzNya2ZVMEUrMktlSkJpZ2h6T2FCYmhuVFls?=
 =?utf-8?B?U3JBbEU5TGNMZVdvQ3RDYmVsaUVsL1RoUEdiempYcUE1TVFwL0NFN0M0S0FO?=
 =?utf-8?B?V0lTYTBNelF4Q3plMkxNMVFnRWhlV09nbFhhUTZZL3RYUkVnYjRleUF4VDhq?=
 =?utf-8?B?SlV2Zkp1QU4rU1YzSm5TZ3VYTnRVYnZqM2VaU1lLQmdJS0h1a3gxVVd6Mmps?=
 =?utf-8?B?ZnRCRm04aXh4VGU4ekwxaXJKL1htMTlJVXVENEx6ZXNrRmtOK2VBWlBob1Bw?=
 =?utf-8?B?L0lnMG9UMjJUVTlORDVBVEl6RURsREIwUEhMbE1ydzBreTFpcVBFWnFwVWhi?=
 =?utf-8?B?QXpxcXRXT09iRGEzWlpYdWs3Y3hPcStLSURkWnk3eENQY05TNmk0YnlNYnlj?=
 =?utf-8?B?MVp3YTg4cXpvQVBhd2h5cysyeFdOUksyMVV4RkYzWEcrY09rV3lNUnhJS3Z4?=
 =?utf-8?B?ZzAzWktKRWp3OHl0VVFOQjBVVVh3a3Q0UzhCRWtTcEtHejdvK3orNUVVdld0?=
 =?utf-8?B?VzFwTDNqK1FySTBJUjBjVFpLb0tnMlBUUjJPbnpYM0Y0cTB6d2J2bXBQZnpk?=
 =?utf-8?B?UmsrQW9FSFd5cWVvYXI2ak5rOExtQjVuSmFjMlBkZENCa1VpbVVKNlVzZW9J?=
 =?utf-8?B?QzRmQ21pUjRtQ3NlSEd6WW00M0ZTTGtqZHJ0SytZWHgxZnFXcGIrUjBLalU0?=
 =?utf-8?B?eGliWkU0UFRCd1oxQTdDOUFGTldENnJPclREdVFGamJLZzVDU0pyUmdjOGRW?=
 =?utf-8?B?NTFBQlhLbnI0eWJRUUUrbnc4bEMxalVJN2FOZEwxK0RzWmNuTlFEenRTREVG?=
 =?utf-8?B?Q3A4Y2p2bnFBaEJUZjltYkVYNkVwTmp6ZWUvcjZVOXJIRUw2MmFGZ1F6cGxt?=
 =?utf-8?B?R2NwRGIvVmJEaW9JTnNLOEJpMm5qemRqVVMxdElJMFYydnpIMUdIVENlNlFP?=
 =?utf-8?B?OFZYQ21TOThDOElPRTNlUzdaZE9xNkIzY3c5ZGx5SFQ2Z2RvaVF0bUh5YjlB?=
 =?utf-8?B?YTZod0trU2ZhV1orc0dhZFZPdUZRbFN0YlNiMGYxTVpSRHc0SGdHdWtscGF2?=
 =?utf-8?B?QUd6VHhaK0NUeHdKVTJScVlQYXJNeWUwWkpFWjNRMDJ4WnBETE13VWhHUGVN?=
 =?utf-8?B?dml1NlZrTXk5L1RZK0dpMXhQOXB6cjRtVE9KbUIrOWFjdEZMYjFIdmZKU1pp?=
 =?utf-8?B?Vkd5M3grTlRNYkM1RmU0OHloWTllU3puVmNaMm9vekxCR2xjSW5rQnZNWm13?=
 =?utf-8?B?ay8vamRCSDFac3JJMEtmVzdVRHNYazh0M25wTml2VkhNNVZtMEZrTFRURzZi?=
 =?utf-8?B?OG1tOERsRmNzK0JoempmOUMrdTNzbHQ3RlBGRVhoUkRrdkhaR3I4UGl3RHND?=
 =?utf-8?B?c3JETEJHb3U4bXFYSDFZRWN0U0oycWVyUU5kTGI5aURWNlhMYzNidFR3KzJ2?=
 =?utf-8?B?UmxxUVRiNkw2ZERMT0RlK0pMSUswMkdlL2xZU3JwNWkrZVFnZDhaWElGSzQw?=
 =?utf-8?B?ZFd3cktMUTc2MDdiemxya3paRjJLODN0cVo2TFo3M2txQ0NDcUFMVktMUS9x?=
 =?utf-8?B?WDRraXVzWXZJbkV2aU5YWmkxTnRmQTJVdFBCOVRZQXFvTWxtaWpVcllRNFhu?=
 =?utf-8?B?eVA2WFcwRndCRm56QjFzMEp5UDY4WFJYMjRLWXlob29pVEZ1ZmFrSkh2WHRt?=
 =?utf-8?B?b0I0emg0MngxMWRnVWswMnlYWVNWcnM2cGhVT015bEIwOUtHR3Zad0ZqTXVH?=
 =?utf-8?B?NVp4bEhQb3Q3Z2YraWloeGhiQzFDQkh3cVp3dmJxZTJyU1U2T2hVUT09?=
X-Exchange-RoutingPolicyChecked: ZgYV129P51LklxhhJbpd2kO6EEcfC5H4ly8v4Fh0mS9f5+xLXGyK2L1st1Y+NLul3kcMKitTI3BrZxnJrOLg7jUuexqiMGZpZmRtFz4my4PsVL3Kl/L52j87MWLJwLmO5D9qD72Q31rLlr7G4djeWjQfKhPt0OwGyO9WQ2QbV93iAtCJvLuxFUWEF/TnDMxCF36z2wOsuPibfsNLlkpcmQ6tlmKzydhYWzQSzTcCZoY+TyBenIDY6Mx6cS6C9wGVaMseJWHZGZ+VQIohd+CyL0OQIyfYmt2ZOBX0uAMCvSfs6Ua/9W/cSuB5XxrB1WTxsa2x7WOmBriHiacvcm85Lg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1d1d0558-7ff7-448d-33d5-08df54b08fe9
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:22:21.8475 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W2jlaLfHG8cpwgcPeryf3iga/GG61Wt3WBJv03i1U6ucD1O2A4VxTlu9pw0ubKg4dZSVOaWrbuRVOetfAlK4LA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF16CC3A048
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


On 12/6/2026 11:26, Tejas Upadhyay wrote:
> VF2PF_QUERY_BAD_PAGES only lets a VF learn about bad pages when it
> initializes. A page that goes bad while the VF is running stays in use
> by the VF until its next probe, reset or FLR.
>
> Push newly recorded bad pages to the owning VF with PF2VF_OFFLINE_PAGE
> from a worker, outside of the RAS path, and record the immediate status
> the VF replies with. Only VFs that negotiated ABI 1.1 are notified;
> others pick the page up from VF2PF_QUERY_BAD_PAGES on their next init.
>
> Also handle VF2PF_PAGE_OFFLINE_DONE, sent by the VF once a page it had
> reported as pending is finally retired or failed, which requires the PF
> to dispatch relay events coming from VFs.
>
> The status reported by the VF is used for telemetry only; the PF takes
> no policy decision based on it, as the VF is not trusted.
>
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   2 +
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 183 +++++++++++++++++-
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |   3 +
>   .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |   5 +
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c   |  36 ++++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h   |   9 +
>   drivers/gpu/drm/xe/xe_guc_relay.c             |   2 +
>   7 files changed, 239 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> index 4652cb51d8df..ba5b00cb2176 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> @@ -63,6 +63,8 @@ static void pf_fini_workers(struct xe_gt *gt)
>   		/* release an rpm reference taken on the worker's behalf */
>   		xe_pm_runtime_put(gt_to_xe(gt));
>   	}
> +
> +	xe_gt_sriov_pf_bad_pages_stop(gt);
>   }
>   
>   /**
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> index df915fbb6d83..c0d225e54e20 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> @@ -14,8 +14,25 @@
>   #include "xe_device.h"
>   #include "xe_gt_sriov_pf_bad_pages.h"
>   #include "xe_gt_sriov_printk.h"
> +#include "xe_guc_relay.h"
> +#include "xe_pm.h"
>   #include "xe_res_cursor.h"
>   #include "xe_sriov_pf_helpers.h"
> +#include "xe_sriov_pf_service.h"
> +
> +static const char *status_to_string(u32 status)
> +{
> +	switch (status) {
> +	case VFPF_PAGE_STATUS_RETIRED:
> +		return "retired";
> +	case VFPF_PAGE_STATUS_PENDING:
> +		return "pending";
> +	case VFPF_PAGE_STATUS_FAILED:
> +		return "failed";
> +	default:
> +		return "<invalid>";
> +	}
> +}
>   
>   /* Lockless: @bo is a referenced BO, only its identity is compared. */
>   static struct xe_gt *pf_lmem_owner(struct xe_device *xe, struct xe_bo *bo,
> @@ -89,7 +106,7 @@ bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo)
>    * @addr: bad page address, relative to the tile's VRAM region
>    *
>    * The PF never purges or reserves VF LMEM, it only records the page and
> - * reports it to the owning VF, which retires the page on its own.
> + * relays it to the owning VF, which retires the page on its own.
>    *
>    * Return: 0 if the page was recorded for the first time, -EEXIST if the page
>    * was already recorded (it's now permanently bad), or a negative error code.
> @@ -136,10 +153,162 @@ int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo, u64 a
>   	}
>   
>   	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);
> +	queue_work(xe->sriov.wq, &bp->notify_worker);
>   
>   	return 0;
>   }
>   
> +/* Return: page status reported by the VF or a negative error code on failure. */
> +static int pf_send_offline_page(struct xe_gt *gt, u32 vfid, u32 vf_pfn)
> +{
> +	u32 request[PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN];
> +	u32 response[PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN];
> +	struct xe_device *xe = gt_to_xe(gt);
> +	u32 status;
> +	int ret;
> +
> +	/* VF is not running or doesn't support it, it will query us at init */

Just "VF is not running or doesn't support it".
If it doesn't support it, it won't query.


> +	if (!xe_sriov_pf_service_is_negotiated(xe, vfid, 1, 1))
> +		return -ENODEV;
> +
> +	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
> +		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +				GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE) |
> +		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, 0);
> +	request[1] = FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_TILE, gt_to_tile(gt)->id);
> +	request[2] = FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_2_VF_PFN, vf_pfn);
> +
> +	ret = xe_guc_relay_send_to_vf(&gt->uc.guc.relay, vfid,
> +				      request, ARRAY_SIZE(request),
> +				      response, ARRAY_SIZE(response));
> +	if (ret < 0)
> +		return ret;
> +	if (ret != PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN)
> +		return -EPROTO;
> +
> +	status = FIELD_GET(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, response[0]);
> +	if (status > VFPF_PAGE_STATUS_FAILED)
> +		return -EPROTO;
> +
> +	return status;
> +}
> +
> +static struct xe_gt_sriov_pf_bad_page *pf_next_to_notify(struct xe_gt_sriov_pf_bad_pages *bp)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +
> +	guard(mutex)(&bp->lock);
> +	list_for_each_entry(page, &bp->list, link) {
> +		if (page->notified)
> +			continue;
> +		page->notified = true;

We mark it true even when notification fails. Is it expected?

> +		return page;
> +	}
> +
> +	return NULL;
> +}
> +
> +static void pf_bad_pages_notify_func(struct work_struct *w)
> +{
> +	struct xe_gt *gt = container_of(w, typeof(*gt), sriov.pf.bad_pages.notify_worker);
> +	struct xe_gt_sriov_pf_bad_pages *bp = &gt->sriov.pf.bad_pages;
> +	struct xe_gt_sriov_pf_bad_page *page;
> +	int ret;
> +
> +	guard(xe_pm_runtime)(gt_to_xe(gt));
> +
> +	/* entries are never removed before the worker is disabled */
> +	while ((page = pf_next_to_notify(bp))) {
> +		ret = pf_send_offline_page(gt, page->vfid, page->vf_pfn);
> +		if (ret < 0) {
> +			xe_gt_sriov_dbg(gt, "VF%u not notified about bad page %#x (%pe)\n",

Maybe: "Failed to notify ... "?

> +					page->vfid, page->vf_pfn, ERR_PTR(ret));
> +			continue;
> +		}
> +
> +		scoped_guard(mutex, &bp->lock) {
> +			if (page->status == VFPF_PAGE_STATUS_PENDING)
> +				page->status = ret;
> +		}
> +
> +		xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
> +				 page->vfid, page->vf_pfn, status_to_string(ret));
> +	}
> +}
> +
> +static struct xe_gt_sriov_pf_bad_pages *pf_pick_tile_bad_pages(struct xe_gt *gt, u32 tile_id)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	struct xe_tile *tile;
> +
> +	if (tile_id >= xe->info.tile_count)
> +		return NULL;
> +
> +	tile = &xe->tiles[tile_id];
> +	if (!tile->primary_gt)
> +		return NULL;
> +
> +	return &tile->primary_gt->sriov.pf.bad_pages;
> +}
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_process_done() - Handle VF2PF_PAGE_OFFLINE_DONE.
> + * @gt: the &xe_gt that received the event
> + * @origin: VF number that sent the event
> + * @msg: event message
> + * @msg_len: length of the event message (in dwords)
> + *
> + * The reported status is used for telemetry only, as the VF is not trusted.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
> +					  const u32 *msg, u32 msg_len)
> +{
> +	struct xe_gt_sriov_pf_bad_pages *bp;
> +	struct xe_gt_sriov_pf_bad_page *page;
> +	u32 status, tile_id, vf_pfn;
> +
> +	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), origin, 1, 1))
> +		return -EACCES;
> +
> +	if (unlikely(msg_len != VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_LEN))
> +		return -EPROTO;
> +	if (unlikely(FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_MBZ, msg[1])))
> +		return -EPFNOSUPPORT;
> +
> +	status = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_0_STATUS, msg[0]);
> +	tile_id = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_1_TILE, msg[1]);
> +	vf_pfn = FIELD_GET(VF2PF_PAGE_OFFLINE_DONE_EVENT_MSG_2_VF_PFN, msg[2]);
> +
> +	if (status != VFPF_PAGE_STATUS_RETIRED && status != VFPF_PAGE_STATUS_FAILED)
> +		return -EINVAL;
> +
> +	bp = pf_pick_tile_bad_pages(gt, tile_id);
> +	if (!bp)
> +		return -EINVAL;
> +
> +	guard(mutex)(&bp->lock);
> +	list_for_each_entry(page, &bp->list, link) {
> +		if (page->vfid != origin || page->vf_pfn != vf_pfn)
> +			continue;
> +
> +		/* only a pending page can become retired, any page can fail */
> +		if (status == VFPF_PAGE_STATUS_RETIRED &&
> +		    page->status != VFPF_PAGE_STATUS_PENDING)

xe_ttm_vram_handle_addr_fault() returns 0 both when the page is reserved 
and when it is only queued.
VF will follow the same flow, so with current implementation VF can't 
reply PENDING.

> +			return 0;
> +
> +		page->status = status;
> +		xe_gt_sriov_info(gt, "VF%u bad page %#x %s\n",
> +				 origin, vf_pfn, status_to_string(status));
> +		return 0;
> +	}
> +
> +	xe_gt_sriov_dbg(gt, "VF%u reported unknown bad page %#x\n", origin, vf_pfn);
> +	return 0;
> +}
> +
>   /**
>    * xe_gt_sriov_pf_bad_pages_query() - Get bad pages in the VF's LMEM.
>    * @gt: the primary &xe_gt of the tile
> @@ -210,6 +379,18 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
>   		return err;
>   
>   	INIT_LIST_HEAD(&bp->list);
> +	INIT_WORK(&bp->notify_worker, pf_bad_pages_notify_func);
>   
>   	return drmm_add_action_or_reset(&xe->drm, pf_bad_pages_fini, bp);
>   }
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_stop() - Stop pushing bad pages to VFs.
> + * @gt: the &xe_gt
> + *
> + * This function can only be called on PF.
> + */
> +void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt)
> +{
> +	disable_work_sync(&gt->sriov.pf.bad_pages.notify_worker);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> index 28166553e981..4ceb913ed197 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> @@ -15,8 +15,11 @@ struct xe_gt;
>   
>   #ifdef CONFIG_PCI_IOV
>   int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
> +void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt);
>   int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
>   				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
> +int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
> +					  const u32 *msg, u32 msg_len);
>   
>   bool xe_sriov_pf_bo_is_vf_lmem(struct xe_device *xe, struct xe_bo *bo);
>   int xe_sriov_pf_handle_vf_bad_page(struct xe_device *xe, struct xe_bo *bo, u64 addr);
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> index 466c46205ee9..788ecddd73df 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> @@ -9,6 +9,7 @@
>   #include <linux/list.h>
>   #include <linux/mutex.h>
>   #include <linux/types.h>
> +#include <linux/workqueue.h>
>   
>   /**
>    * struct xe_gt_sriov_pf_bad_page - VF-owned bad page tracked by the PF.
> @@ -29,6 +30,8 @@ struct xe_gt_sriov_pf_bad_page {
>   	u32 status;
>   	/** @permanent: page was reported again and is permanently offlined */
>   	bool permanent;
> +	/** @notified: runtime notification to the VF was already attempted */
> +	bool notified;
>   };
>   
>   /**
> @@ -39,6 +42,8 @@ struct xe_gt_sriov_pf_bad_pages {
>   	struct mutex lock;
>   	/** @list: list of &xe_gt_sriov_pf_bad_page */
>   	struct list_head list;
> +	/** @notify_worker: pushes new bad pages to the owning VFs */
> +	struct work_struct notify_worker;
>   };
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> index 8df1aade44a4..595c6b7f4357 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.c
> @@ -12,6 +12,7 @@
>   
>   #include "xe_assert.h"
>   #include "xe_mmio.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
>   #include "xe_gt_sriov_printk.h"
>   #include "xe_gt_sriov_pf_config.h"
>   #include "xe_gt_sriov_pf_service.h"
> @@ -452,6 +453,41 @@ int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
>   	return ret;
>   }
>   
> +/**
> + * xe_gt_sriov_pf_service_process_event - Service GT level SR-IOV event message from the VF.
> + * @gt: the &xe_gt that provides the service
> + * @origin: VF number that sent the event
> + * @msg: event message
> + * @msg_len: length of the event message (in dwords)
> + *
> + * This function processes `Relay Message`_ event from the VF.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_service_process_event(struct xe_gt *gt, u32 origin,
> +					 const u32 *msg, u32 msg_len)
> +{
> +	u32 action;
> +	int ret;
> +
> +	xe_gt_assert(gt, msg_len >= GUC_HXG_MSG_MIN_LEN);
> +	xe_gt_assert(gt, FIELD_GET(GUC_HXG_MSG_0_TYPE, msg[0]) == GUC_HXG_TYPE_EVENT);
> +
> +	action = FIELD_GET(GUC_HXG_EVENT_MSG_0_ACTION, msg[0]);
> +	xe_gt_sriov_dbg_verbose(gt, "service event %#x from VF%u\n", action, origin);
> +
> +	switch (action) {
> +	case GUC_RELAY_ACTION_VF2PF_PAGE_OFFLINE_DONE:
> +		ret = xe_gt_sriov_pf_bad_pages_process_done(gt, origin, msg, msg_len);
> +		break;
> +	default:
> +		ret = -EOPNOTSUPP;
> +		break;
> +	}
> +
> +	return ret;
> +}
> +
>   /**
>    * xe_gt_sriov_pf_service_print_runtime - Print PF runtime data shared with VFs.
>    * @gt: the &xe_gt
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h
> index 10b02c9b651c..394dc42075b6 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_service.h
> @@ -21,6 +21,8 @@ int xe_gt_sriov_pf_service_print_runtime(struct xe_gt *gt, struct drm_printer *p
>   int xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
>   					   const u32 *msg, u32 msg_len,
>   					   u32 *response, u32 resp_size);
> +int xe_gt_sriov_pf_service_process_event(struct xe_gt *gt, u32 origin,
> +					 const u32 *msg, u32 msg_len);
>   #else
>   static inline int
>   xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
> @@ -29,6 +31,13 @@ xe_gt_sriov_pf_service_process_request(struct xe_gt *gt, u32 origin,
>   {
>   	return -EPROTO;
>   }
> +
> +static inline int
> +xe_gt_sriov_pf_service_process_event(struct xe_gt *gt, u32 origin,
> +				     const u32 *msg, u32 msg_len)
> +{
> +	return -EPROTO;
> +}
>   #endif
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_relay.c b/drivers/gpu/drm/xe/xe_guc_relay.c
> index e528d95ba7fe..41ea9dc630ac 100644
> --- a/drivers/gpu/drm/xe/xe_guc_relay.c
> +++ b/drivers/gpu/drm/xe/xe_guc_relay.c
> @@ -695,6 +695,8 @@ static int relay_action_handler(struct xe_guc_relay *relay, u32 origin,
>   		if (type == GUC_HXG_TYPE_REQUEST)
>   			ret = xe_gt_sriov_pf_service_process_request(gt, origin, msg, len,
>   								     response, size);
> +		else if (type == GUC_HXG_TYPE_EVENT)
> +			ret = xe_gt_sriov_pf_service_process_event(gt, origin, msg, len);
>   		else
>   			ret = -EOPNOTSUPP;
>   	} else {
