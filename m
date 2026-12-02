Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E867606A32A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 14:33:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jUuOGVMM
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 66642112197;
	Wed,  2 Dec 2026 14:33:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C4466112197
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 14:33:15 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796221996; x=1827757996;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=l+jGfo6X7Yfg+fywJCPuLjLG3v2TlA4fHSMGcgSKPV4=;
 b=jUuOGVMMd8iIlSx40DIUKVHjIzHLvzbxr6dSUMZ9sesQKbSUV0FBSnaa
 PbyNP92rwoKuHXBhcxvjhTSf38a5Q4gVKt8Ecfh2zxJOUFsogk+JOnkoQ
 S4HtgKc5Pf1iUJIv1ey9ZD0G9GYhVuFGvD40QxtDvJIXzFx2atEMxtq7g
 hVOjafCAW47CzICrpslKUzFMLxZ6xvb+psoy+0y+Wn9wMzXw/RpdbZCbQ
 lCuhlkCFMNVuOSw//Gc1FXZFrvyO8cX6cKAe/mlkZY7yx0GvAVuNdPLmz
 TjbIArXfzzcpplnviHjeCi2PuNNKXUcwqJX8m728e/Kgx0napL5jPRQ6V g==;
X-CSE-ConnectionGUID: wv7zTYEFS0qqRbrRnADepA==
X-CSE-MsgGUID: HZyRwzgYQGCxgUXI/OCVDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5006716"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5006716"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:33:16 -0800
X-CSE-ConnectionGUID: 6r0azCX/SM+JcZvWNJVq4g==
X-CSE-MsgGUID: Rful/nVsR4+Gn4/vcPEwnQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5005189"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 06:33:15 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:33:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 06:33:15 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.1) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 06:33:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gqpId+Q2jRzB74tq/jNktSccvO8igTCOMipHYdKrDBuPyHVw8s41F6bNFqz2jC+2nZXudA6EYI2FVqUw5AYqXEMfFrBg/ID9kwdfcC4pYQNBGKYob1Yg9PHxIs8vckmUwggReWWZs53qLFXQJiu5tufe0uTAspR5pes7ktcqUcfkqEtio0YxGp5BS+HYNKF8LCADXfw+XekkVBDjdtVLbUBpsJOUbEQclDPV7AcMiN3oa7ZYoo1t3Y4YsAmspbbASUYOmLL1KwHKtWTS402BNWC6rP6VspfD8sCe+pghV3ROGsjaaJ+N0+PfQvTOy8B3reeSz2tIng1GeLruTArw3A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=l+jGfo6X7Yfg+fywJCPuLjLG3v2TlA4fHSMGcgSKPV4=;
 b=hZaGGszMhK44Ux6ctIURWoxrKswz4xtV68sN9Dw1+nfDndRMpYnS1ado9Q5lPgiS73IGiWiphs2V89YnGX/1qAbsg6B38XAhKE1jDavT9k1fPQ5FBH4j5sRAKxdi9L5VRB0S34Bqb213VgmRGuQqRgNj75sM/YauK0flt6DoK72zQFMjz7HGy3NVGh0Oeek6uMeJl0IJtdvqvWzghZI3xnZyr03SWF9BIuRyvJMnKkYMxtr8CiRjNmHRzQPFYqBu8K5zhkR8bWBIYJefVuH3TFU04zSExEb/I4ib58gCtlYDYDBuv+wWYDsG2849pug0u96JI59UDH04KszTkbg9DQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by CY5PR11MB6536.namprd11.prod.outlook.com
 (2603:10b6:930:40::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 14:33:11 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 14:33:11 +0000
Message-ID: <08a64e38-6b4a-42b0-bdbd-eab9c26a3903@intel.com>
Date: Wed, 2 Dec 2026 20:03:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v7 08/10] drm/xe/hwmon: Restore fan user tables after
 resume
To: <sashiko-reviews@lists.linux.dev>, <intel-xe@lists.freedesktop.org>
References: <20261202125637.1581881-1-karthik.poosa@intel.com>
 <20261202125637.1581881-9-karthik.poosa@intel.com>
 <sashiko-outbox-245851@kernel.org>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <sashiko-outbox-245851@kernel.org>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0010.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:80::19) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|CY5PR11MB6536:EE_
X-MS-Office365-Filtering-Correlation-Id: d9f773fd-db2c-40ec-2b17-08df5081311c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261022105027099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: 57j5GR/bKFQNP1PcEB0p4Fp1cXPr3I9IVIgvRlRiW0xE6clEbD7ApKjb3Sc1g2urpMSwsvSyljmvtols/X5D+68jfNUKJbHrDuHI0tqNNNJKB9D6PN1OfNWSz95EaOGIt6JlLu488FKkWct8FGf8qlQP94jzbyZCJD7B0SFz+j6nKcI+ralKlHKhaUMEGIfRFdKjxL7eD6YJ9Im1Hz6uZtzMikFAGmDaqIeukD54EYKCeEe8EdUbgB2K4a3flYAVxY73A3WpPRzrwd4U7FUcWmxMM3gnU3hx7OCNbo2VAHWherdqfOoYidam7EK1nizojsjAcvHn7LtQO/S6UhdzqH3i2I2PBkds6DXsgyvy2WWqCRvDzNL9hFNcLIFKGpjJniQ8FdLo0y3SvNY+temTmFPKi4Pd0FUEJC0mRX4VJ7dCBPQEFPEACNihPbSxjig/MhyPzVgqa2pkGC/HWSuHc/JPIKaaG7SB1V42zcx4m6bRA40c4fjXTYPmRFb6WJdS9aZXhR9U6EHQeSFnOjeB4st/pauIEA04g1210rp7dn71RkEx+eJDcqfXufWM5DZLptgOZRwzkAS3jve39naUNs4zPcVk8VDFeqH9a2PaSoBtkpBYMYPeQD5AfKbU+Y+kWTl73BfKRCe8GWiadkJTovBVE6y3oKUtLyfOtz6Fh4Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261022105027099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?STA5V1BQNGh5Q3Q2eVp3ZTlVZXFhZkdvN3c2RUlnQUhsRDhFWXNiUFNGNVRB?=
 =?utf-8?B?SVVQeHdVRGRiVTFYdjNvZkJJazJFaFZWSm50a3VHRFNQRFlqVFZueGkxN0ta?=
 =?utf-8?B?OE9oWlpIQWgvdSt6aVpzTVdTeGlmM05Zb3ZnYnVsYjdqcW51WjRIUEFQZ0Ns?=
 =?utf-8?B?anBuMjVnUy9UUy9kVC8vMm9leDhnTEtEdytQZFE1Y2ZzaVlxbkYvTXNUNEhI?=
 =?utf-8?B?K0dzOUgxN09POFpKaGc5Q1ZtL3VGVWh0N0hKWEsrVmhUQlBTNzBWSTlIcXI2?=
 =?utf-8?B?V08zZGx3TWd2WXM5cWJzSG9UMUNGN0o2KzNPM0JpeXAydmxVUWVLU3daYVpF?=
 =?utf-8?B?S3JJbFA4bVp3dEhCU2NRLzBtVzNkU2VuU2tCMWR5c0Z2N0hNVFNEUGxzNGdi?=
 =?utf-8?B?NE9RRFB3UHIvSmFNb0llcy9tQzMrSmJyWlhUTmNVd3F0R2RwYU1IRHJFYkx3?=
 =?utf-8?B?Yy9wSk9lWFpaSWZCaytaakw0RkxJRFJWaXYwcWNkWWxWT1N1cnE0RVY2MUpr?=
 =?utf-8?B?UlVkTVdBanF2MDg3RDV1OVRINUFzZHJFL25ZRUZOM3VFUE5FRVprd2l5SENh?=
 =?utf-8?B?ekZOOUNXYzBiNGpBRHNoRGZQOU9rWm1KUHlmVzhVNmh4U3NKTmRldTdYMGR2?=
 =?utf-8?B?d0huMGFiUjAwREdHM1ppdnhVblhsbnlxUUF2dWc2VmQvUzlWR1JyR2wwZzBV?=
 =?utf-8?B?Z1kwWjg2Mnd5MVJUdVBaQWtBN2dwV2xSUmVCbml5VTdTelpCeG1wYWovYWVy?=
 =?utf-8?B?dGxlR2M5cHE2elJlTUI4OHdRd0ZWcHpQYjB4UG5sNW5NbUZhekxEWGkwS3Ar?=
 =?utf-8?B?Sk1aZzdkSjZwSy9GSTFsbHRsVEZPenFKZGhONUJxRUZyWUhsY1ZPVjZaNDVB?=
 =?utf-8?B?ejN4NTlucXBRNlMxV01tM2xlYUord3UyQkU4T2tWVjFBVVQyTTBnRS9SMGJU?=
 =?utf-8?B?eWFTem5kV1IrV2JYekNQaVczY0NJMy9HVGEyb0w4WVc1d0ZFTnkvbWpyKzVC?=
 =?utf-8?B?VFpNdndvWXBoNFc0djNya29nMVIzWk1uYnVwV3BnM0kzd3k5d0dVSGZ3dERP?=
 =?utf-8?B?T3RyaDlxRWxGS1U5M3RaUmJ1VkplUU1BZlduTm4vN2kwbkdJM3g2RjNiN1pC?=
 =?utf-8?B?dW1xZjY0bnYwVUNMSjAyVi9ybEYrZkhMOFJnaWZHeW5zaEE4MmQvWW9VbTBt?=
 =?utf-8?B?VFAxbnJ1M1lseHFTNWVPcDR4SDBQbXM3TGhIYkdPRGdPNlMyakkxVGtDZGsw?=
 =?utf-8?B?YTVMaitOdWR6YjJuQisrOUZVMEwxaEVQZCtlYisvRkZCVHBZS3lrNjBRdjYv?=
 =?utf-8?B?TUhaSkJTdkxmQ2dyeE5RZStOSWVSUWJLekJkVE50QkR6YTVVWjJVNXdBd3lV?=
 =?utf-8?B?WUlOUDFiU1dKRzhESXh0dy9kL25NZ0hVUWZ1TjRCbTZvc3dCV1pOY1p4cEVI?=
 =?utf-8?B?cDRtUmpoNWVvMUhoV1VER0NkbEpTbFFMVlpab3FHOENMNXBSaDdaMVBKN0N4?=
 =?utf-8?B?TjVGME9wMXEyWnlKWHA1akIvU0JYRjhlZm9zb0pqS2pnZVVSS0Q3ZFJJZzdy?=
 =?utf-8?B?NEoxdCtYV0pWbGZ1ejU2Y1hGTDFxYVJUY3Q3NVhIRjlZSFpnaXJVWmZsQk10?=
 =?utf-8?B?NENwYmthNUl3SklFOVRiTVJmWGJ0QzhDQnMwK3d1K2lzYzlvanhMOHlkUEdW?=
 =?utf-8?B?TjFDaVRkNnlwbnk4eThLVHl5UFBmcHdHL0RpRXFJdmtiYmxJN3lNSkI1aU54?=
 =?utf-8?B?Z1hPeUorakVsRE5Rd1NoMFZjWStHZVNicHd5dnZHSDI5VzJNcXBGd0JiYS91?=
 =?utf-8?B?NWNyb25MbHNscFUzRSt5cWZFWWRnYmFEV3JWd3gya2ZyOTc2dlVwKzFNUkRO?=
 =?utf-8?B?UXMveFg4VktoYTdlSWtkUE9aMjZ1alBQTDBpZWZRRUFsNjh1WkVDSi9MMkdM?=
 =?utf-8?B?d1MrdHFhUjAwdjJDbGFIUUVlalNYZ3h4dWlmRDVuN1prT1k3RmdhZTRwU1dw?=
 =?utf-8?B?NzRPU21STDMxSlBvaUN5UXR6QnNwUFViZDdXRXJPenZ3aW1tN2YvWXdTODhT?=
 =?utf-8?B?Vkt5d3dNRkExYzJYbW9HTVpOT21Gd1BPUHRoSUxDd3FzSTZlSWk5TG1aalJq?=
 =?utf-8?B?R2Jrc2ZtZXlWU0xmVlYxRjBCeEV1SE9rMzk4bEx3eFQwNzg2QkhXYjIyMk9k?=
 =?utf-8?B?dUVCMm91MmVOL3pjbkVBZEVHUGhDZ0JKQmFFQXN0ZlliUzZFNnVIUHdmeGVt?=
 =?utf-8?B?UDFMbXNnbnBlNGxad2dOakYwL1J0aStXZWYvSTdGSVFwNUJsdTRQaU51UlRj?=
 =?utf-8?B?UTRPQy84bk1pMTd5MnZabDhnNXZhd0lpYmxHdE1aNWxDTERBdWZ6Zz09?=
X-Exchange-RoutingPolicyChecked: j6+ZoH+yFiJ5nRQdHEfOdXPYw3cQY0redNgjfG9Q0sGp6vLEGec1I252A5uNunrFz/KkkFawpsFJkV5/ktY446DqyZz+NFwyXxCimLO4y2mNp671wWPdsMz5IeaQ/zLEVBxRkv7OiCNfZdkPSMJvs72A7BdYeqMVv5gNVkDg8yYbLxO9sfHpZCuPEnqJrPrdxLegx5a1Gww1Jq0YpblasFaBtEREvkv92H+JIyeh7VjxsmAftVuVyFpupb7qFFTeRI/7iQjiLOzTPhMF+nPrqYu4Ps767qFNDev+L97nnRYRVGidxvkt3FlN2A9inoRpwvSuv+F88HO/fXrKdc8fuQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d9f773fd-db2c-40ec-2b17-08df5081311c
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 14:33:11.6445 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 635iX6n7h88Ar1Ij/EmjdhIjZSFg3nOJ+Jz63A5JVFTrPFNxR8UR8lFOe/Nlfi5ndkilH79/cDatPW30pZcB9Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6536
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
X-Spam-Status: No, score=-12.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 02-12-2026 18:49, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 2 potential
> issues to consider:
> - [Medium] drm/xe/hwmon: unsupported TjMax PCODE read in
>    xe_hwmon_suspend()
> - [Low] drm/xe/hwmon: tjmax_fan_control_enable lost when !CONFIG_HWMON
> --
>
> commit 240231fa4007880cdb7d39faae47263adccfe2fa
> Author: Karthik Poosa <karthik.poosa@intel.com>
>
> drm/xe/hwmon: Restore fan user tables after resume
>
> This commit saves and restores active manual and full-speed fan user tables
> and the TjMax fan control state across system suspend, runtime D3cold, and
> FLR.
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 7cb7fefae1b8f..2fd6c2c50f2c1 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> [ ... ]
>
>> @@ -2931,4 +2949,131 @@ void xe_hwmon_unregister(struct xe_device *xe)
>>   	hwmon_device_unregister(xe->hwmon->hwmon_dev);
>>   	xe->hwmon = NULL;
>>   }
>> +
>> +/**
>> + * xe_hwmon_suspend - Save hwmon state before suspend
>> + * @xe: xe device instance
>> + * @runtime: true for runtime suspend, false for system suspend or FLR prepare
>> + *
>> + * Save any hwmon runtime state that must survive PM suspend transitions.
>> + */
>> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
>> +{
>> +	struct xe_hwmon *hwmon = READ_ONCE(xe->hwmon);
>> +	int fan;
>> +
>> +	if (!hwmon || !xe->info.has_fan_control)
>> +		return;
>> +
>> +	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
>> +	if (runtime && !xe->d3cold.allowed) {
>> +		xe_dbg(xe, "d3cold not allowed, skipping fan state snapshot\n");
>> +		return;
>> +	}
>> +
>> +	guard(mutex)(&hwmon->hwmon_lock);
>> +
>> +	if (!runtime || xe->d3cold.allowed) {
>> +		u32 val = 0;
>> +		int ret;
>> +
>> +		hwmon->tjmax_fan_control_state = XE_TJMAX_FAN_CONTROL_UNKNOWN;
>> +
>> +		ret = xe_pcode_read(xe_device_get_root_tile(xe),
>> +				    PCODE_MBOX(FAN_SPEED_CONTROL,
>> +					       FSC_READ_TJMAX_FAN_CONTROL_MODE, 0),
>> +				    &val, NULL);
>> +		if (ret) {
>> +			xe_warn(xe, "failed to save fan tjmax control, ret=%d\n", ret);
> [Severity: Medium]
> Does xe_hwmon_suspend() issue an unsupported FSC_READ_TJMAX_FAN_CONTROL_MODE
> PCODE read on XE_DG2 and on devices without late-bound TjMax fan-control
> firmware?

Yes, it will be reported as Illegal command on that.
We could add check for this.

FSC_READ_TJMAX_FAN_CONTROL_MODE is not supported in late binding firmware.

>
> dg2_desc sets has_fan_control = true for MMIO fan speed reads, while the
> other FAN_SPEED_CONTROL PCODE helpers in xe_hwmon.c
> (xe_hwmon_get_fan_enable_mask() and xe_hwmon_read_fan_control_info())
> explicitly skip XE_DG2.  In addition, fan_control_attr_group in
> drivers/gpu/drm/xe/xe_device_sysfs.c notes that
> FSC_READ_TJMAX_FAN_CONTROL_MODE may only be supported after fan-control
> late binding.  Issuing this command unconditionally on every system
> suspend, runtime D3cold suspend, and FLR logs a PCODE mailbox error and an
> xe_warn() whenever the platform or firmware does not support it.
>
> [ ... ]
>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
>> index e67e0134f02a5..50874b6b6527a 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.h
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
>> @@ -13,9 +13,13 @@ struct xe_device;
>>   #if IS_REACHABLE(CONFIG_HWMON)
>>   int xe_hwmon_register(struct xe_device *xe);
>>   void xe_hwmon_unregister(struct xe_device *xe);
>> +void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
>> +void xe_hwmon_resume(struct xe_device *xe, bool runtime);
>>   #else
>>   static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
>>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
>> +static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
>> +static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
>>   #endif
> [Severity: Low]
> Will tjmax_fan_control_enable lose its state across suspend, runtime
> D3cold, and FLR when !IS_REACHABLE(CONFIG_HWMON)?
>
> xe_device_sysfs_init() registers fan_control_attr_group on the PCI device
> regardless of CONFIG_HWMON, but the save and restore logic for
> tjmax_fan_control_enable lives in xe_hwmon_suspend() and
> xe_hwmon_resume(), which compile to no-ops when CONFIG_HWMON is not
> reachable.
We can enable the attribute it only if IS_REACHABLE(CONFIG_HWMON)
>
