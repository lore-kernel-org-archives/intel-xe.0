Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD968606A32F
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 13:05:53 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=PNLtKb4A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 81A2010FA0F;
	Tue,  8 Dec 2026 13:05:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AD8F010E6DA;
 Tue,  8 Dec 2026 13:05:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796735143; x=1828271143;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=LNe1G3++cCf/Op+5aqTiyDNiMHiZSjZq1E8StCO+Zdw=;
 b=PNLtKb4AM2B2OPFtYiE57TJx2v69Ny2jXCxXwvLsW7pf3vQzzQGYcYJB
 KmPbtCGPkBNtirtfjB6E/o8BT1L/C4j3I2ltP2fQ8qG1NiBdZI2b9ITJp
 aCu12Qe30VujcKe0B8lavE1i3SSW30F1BRJOVAGjwcsH2+/Ep14IUh8vt
 y+mbfyW9in7dxjsiW40p5xOMj4PK0OhnlCHn8uzKy61by8zaS3bJpSVJp
 0VPKqtNUg58al3QfrukF0mI/C4PgVUNaWnYYtknhu2VXg3VifTiG9SVCY
 pS4x5GTH7B6Ax9/9IpHNBZZwfDNY3uNielk5k3x0byi58zH/Jlpug2D/U A==;
X-CSE-ConnectionGUID: se167GWkQQ2i2s6heKWYcg==
X-CSE-MsgGUID: ifbrKJmfQ+Go+BppsJbcOQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5602277"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5602277"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:05:41 -0800
X-CSE-ConnectionGUID: ic+n27bCTo+M+HxrDQGwnA==
X-CSE-MsgGUID: bwEtR5DlTgGVRgDAM9V/mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14857424"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 05:05:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:05:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 05:05:18 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.41) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 05:05:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KYqWys8hZjAJG7apE7nQ/3voLTycE9rRv2+0RO1cgF8Pb8qppDTTj2Blh4EeOBFLmR4dKwrhBVT0yQt8enrQCpLM8pZ7qQ0yvDDQrMqERCxJnOC85ygMWB4B/nEfbBPwjtQPP1GQE/Y92skGZUSE8LjNc+t6EQi0/WbcBNlAU0YA+XpnvxB7VSukoHz4sremWiuVDGnd034AqqB/1O9NDNb4FWfoa34tWcN46vIsYLpRqwaVkAePJQXITVkMHb2+N/5ikWHstk5WVGdeQ8YgwXQBOGvvUwHsrsXTfldxiDP0evO5kl421j2xNiSpWjRytp6SPPpQtwT3crP86beZMA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=LNe1G3++cCf/Op+5aqTiyDNiMHiZSjZq1E8StCO+Zdw=;
 b=D+SVhpu5avXsJ/O4oJulGWuDj2M6cHRCaPk8dy19dMeVuuypnnASmJjMAZqxTKCsSV3IOktlMb4mI0n9Z3Si8JGXTDyR5mzLuC8/CihUjwJBqOd1TWe3G7brq5ybY0rOuNPhSSs+4/5lon1tZgUFd4pyf/VvTQczzVVps4HPkqeWDcbmVyeUUEX8jTD/E7Oah/VqRIb7efmc+QoGsiIeUC9N8RXejqGfZFvQE5qlffBuSz7wS4jHp3xHj5677aZdDrQfZwvDrA7xTizCiXXWcFSoNRiOBrKcAZqGGquArvD18b3xUomzOkrs/NTVI560NglhSOL11OP1LNtRygd93Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by LV3PR11MB8674.namprd11.prod.outlook.com
 (2603:10b6:408:217::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 13:05:06 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 13:05:06 +0000
Message-ID: <46545513-ae0b-42e9-9fd5-07eff45f19ae@intel.com>
Date: Tue, 8 Dec 2026 18:34:58 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 15/18] drm/i915/dp: Apply link training fallback to the
 whole tile group
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-16-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-16-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0007.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:176::17) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|LV3PR11MB8674:EE_
X-MS-Office365-Filtering-Correlation-Id: b446becc-e449-4d4e-d32c-08df552be0f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|261021121427099003|261009223027099003|22082099003|18002099003|261102123227099003|56012099006|261022075727099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: ujxVtVL30EZ9mCswuqfC/puc1GK3o+SmkqhsegIUoAcCsGgvOa+51adEQ0hEeaOYnbcqk+9pNMCWV6esm2JCYXQBo6hWXXfs+uJ2LDKDjtnClODC88dXKFVvbjUITsic0Vr6vI2qtsAReMRFLEwxrRUnaaLTglziw3LuqkdVov5k1xIK4vRFaOhx72YV2jfz9TVblUo908SQcf+1eIwFzy1pWsmKdfm3z922Ze+z6xchKstmd7pEpZfabrcxDNsPx+eG8HZOnzNjA8k9ww4W0rWjMXgyEc5Vzf1KESY5EsBl4NAAgHiuOYuoBh7q/2Puvk9HcLlP+3DCeNZ/Kehu6PlbJrRe/moa8ye7n/37LffvQsOIyF0nVezk6fJqA5xiYO0tvveX+FO+mDVHualjzuY1pJQIgjSX+Mu3X/6i1Ds8mFU7AJi9yFQ0ilmVmrceZOyiPRlHyIQlihXhWxQXVuxoKzkDwT6L/Fe34PuDZ7Npww1GolwygKHxoGh6L5wj4zh0WpOvL+/n99srzf8TqQwXuUvSMq+XXT3F89nQbv2UuaHOHf+QM/ZcanFRNnJrhM0rXMQC3j4wOXRvLM5y2DF6BmKTnOcgyCeGWCWXjuX0GGM3ouDrZO/cG5y2Sx09G71t0MqXDR3fmzKkDYneC8x4aKCNEzzsbVOBV+g5Dw8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(261102123227099003)(56012099006)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZERWWjNsTE5OWDU1WWt2UEd6bHZadjBIZUoyRmhKdjlOZi9qQmN0VnM4T2d3?=
 =?utf-8?B?b3lJQ0xBckhObDBiKzRkWWQyNHRHY1JqNVF0QjdnSzBXVFlSeWJBQlJzWjVw?=
 =?utf-8?B?MW5udUZmSS9XeW0vMU9taWRveEtOK3htaFlsdjNFVHFNbG5GOW0wWXJsZGRD?=
 =?utf-8?B?eXd0MHptZFFUdWJaM05kaGpCMjNoSVNNUFpMR1kyUlNuRXRXOGVvTjVyd0JZ?=
 =?utf-8?B?eHN0Z1ZIc2cyU0ZadWZMN1JVVWJiUndXWXZ1UVFxSENtaUVLR0JTQ2tUWTBi?=
 =?utf-8?B?ek01V3h5aUdwRWNzT3p4Y0tDbkRQM2xuVjR6WWNXcGplcHpiSDByVDN5b21F?=
 =?utf-8?B?c3ZqbXhNV040d0c2TUJ2TFhvVTRVbTZFR3NhZTdqY29vWHVFK1NkWGNXdmpm?=
 =?utf-8?B?QmhOOFRWQ09vUlNVNkZkQXUyaEJtR21EZnlWbGRYQzc0UEh2SWNsWDhUQjZZ?=
 =?utf-8?B?OEY0N0E2M0tva1kyUmQ2NGtnWEtTUkMvWUNNUS8xcUpUbWRvTFVKMldYV1Qr?=
 =?utf-8?B?aGFyMlBBYWhqay9KVHVZZDNQRXZCek9IYlZDd08rSFBuQjlNT29kRXBTMmZQ?=
 =?utf-8?B?eW8xSDNGUnZ3MTcyWFlLWXd1ZDMxS3FPaW5DeXY0dTk5NGJQMngwT3ZEMUVC?=
 =?utf-8?B?WGpId1VSUGpxUm1qTjlUTDh6NzFScXV0TU1CM0gwSlVSc0tvOXkxV1hkY2Rz?=
 =?utf-8?B?WGdjUjNySlkzR0dISXdFZGdrZXRyQzFGWHIybCs2MUdmRjZ4VGRJWUNva2kz?=
 =?utf-8?B?Nm9WaURGZzR3SzljT2pLYVI1R0tYVnNSUjFzdmFTaTA5RlZpby9MTHVoeVdO?=
 =?utf-8?B?SU1sUE9kRWtmSStsYUVqWXBueG9xUXlTOU5leHZaeFBwRk1hM3pUUlJTMzEv?=
 =?utf-8?B?RTFqUTB6alduTklqUFpxTEFoTU5mbm44YjBJSEpZeVRRN2JEYTk4TXgwTjh3?=
 =?utf-8?B?QytEdVdMNzJXRDNYUTBqaUs5TlJLZjd4dDBXbDdkTDM2SWhKNkNURXIyMGFx?=
 =?utf-8?B?YVVJci8vM0JrMDB1UkxEdC9YWEJOR0ZqaEQrNkl4a3UwYU92djBlUCsxZDVR?=
 =?utf-8?B?KzNOallWTXpWLytEQjNDbmR3dzdwdlVUaEZuNW1Cdkt6Wk9nbm90elhYTWFz?=
 =?utf-8?B?NXBmTTRTZGp5TTN1MmRDdHVnTnNjblRPVC9MUDVmWGVQV1VUMDA5YVVHU0Y3?=
 =?utf-8?B?UUZIY2dxeitZQmc1YXhPT0JpL2c3Y2FXVGdQWVhJaHV5bG11OVo3Ry9jSXA4?=
 =?utf-8?B?SGU2UFRDeHJ4MFRiT3cyQ29hRUUwaW53QjNnL2hOZ2djSHZBeE1ZTlBsemxO?=
 =?utf-8?B?V05mNFRVc2psUXdIWjdWeDZLbUF2aFQ5Z05WNjdyUHRSc3BjVFRzdE5VanZz?=
 =?utf-8?B?Z3FJZk5SWk9HNVM5aWU2dzBXNUVQRk9XTXFqRy9IYVJzbVpNMUF0N2VlTHFR?=
 =?utf-8?B?Ukg4N08yTmxwUDVIZk9neXVLcTh1aVYrWGsvTXphdC9CVUxTaWN6bUNnUkM4?=
 =?utf-8?B?aFdTMGdJWmhLN09lUUQwVFNXWFJXOUM4NVBMWmFLZXVnWkY1TXQ5bXRiYitp?=
 =?utf-8?B?Nm4wcTFKYzFhT29nRm4xN0IwUE9YQVQ4ZmRQUmRyU3dtNmJtdW0rWTU3Smh0?=
 =?utf-8?B?QTRXK016bDdCZWtaK1o3UnB0QXgrQitQQnJ4MUErTzh0ekwwc0ZIeGVHV0Nt?=
 =?utf-8?B?UVUyVGtpR0VJWSs0YjIzVGJ1NVo4T1U5dzNReFNPcXhPWllWMXVWYVRwYm9Y?=
 =?utf-8?B?TGY4ZkpFamIyMzgrcDNiQWpVMHRlS0c1dzFZSm5OalJ3RXpQaUMwY3V6RlIy?=
 =?utf-8?B?UXcxKzJhZnhYNFNTR3pCczVlaVpTQUZWMU4wRzc1MDhXeEdTRDNQSFRUV2Fp?=
 =?utf-8?B?WURVWGl1a21YSGdBUTVvRHl5aW1sOFR5TlZ4cnkwcXlCYlh0TTdMczBJL05N?=
 =?utf-8?B?TDBtR0pxMkt0Y2VsS3FLODBWeTZkbk1DZE5KbW5JOUNyNnhPWjJrZURHTGMv?=
 =?utf-8?B?d2F4VGRiL3lsVUYzWHpWSVNOam9leSs5Nm8wbWZFUXBJOHdPMlBiaThrUmR4?=
 =?utf-8?B?dUJVb1FUdFhTL2pTdFJUNnN0My9MUE5RdjNKc1NjY1F0QWlRTVJLcGNTV2Z5?=
 =?utf-8?B?V2lNb0RFTXNlbmt0RVlVQjVyNXdrSWNXTTR3UmNOcDBqZmtYV0trUVNRbUR5?=
 =?utf-8?B?QTltTG1uZWNzYmdZUlR5d1F2aU1ab3hickJBQXhpNHRMVVpxUUhhNFc5c2pP?=
 =?utf-8?B?SE5qQlZycC9rYVU2Qm9SOE1nWktIalZkQ0FLSmYyN0RvcWxpWWpiRnRYWUhp?=
 =?utf-8?B?V2NzNEg5T283MHB3eUV0OTUwMmUzeks3OVVEcStVaDlUYzFpMDdjcFZNUmF0?=
 =?utf-8?Q?gkq+yMCaNqOhvDyE=3D?=
X-Exchange-RoutingPolicyChecked: CV0zCltIlkefWj2qciyzwaSMRMJVLyTmyDEb263ToiwXbDNrOpqWcEnA2PITLElfaosRWnjsFeC8AKR2D7z14MmeOX8+cyP/mcf35SBCVkYYVlHq5ujx4lkfshfAv0+jSdHjTiqekmrjxTohBSn3qTZZtnauO3P31JbeoYJ565o5AYtlo9Y9G7mVoUjXhZ7cDqUno7A+blCMJBc39eQIcCULG+RFDBEmPLqQqOanzyv8KM8v54S+l3x4dWRkCza3KE0uorBqoPOq5VbRbt6iZgCicvUBbFECQ5LqjqU48fGAAN/LgzvgUYSfJ+7VBdBs351HQcVWo1rp5dsTYacASQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: b446becc-e449-4d4e-d32c-08df552be0f8
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 13:05:05.9610 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g7FAn1kbluw5YjUjL1MFMtNaDPXgeixhQjOZZaseuS4Hun/HctP8njZ89UtgeTZ+XaaBTW6KL2yOvy8c43LO5ZdByj/FU1e04ycb2/KtFVY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8674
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


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> Link training fallback only limits the link of the connector that
> failed. The next modeset then trains that tile at a lower rate than
> the others, and the tiles can no longer be pipelocked together.
>
> When a tile that can be pipelocked falls back, apply the same max link
> limits to the other tiles in its group, so they all retrain with the
> same link config and stay locked. Only update the tiles that are part
> of the commit, as their link caps are serialized against detect by
> waiting for this commit.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v1 -> v2:
> - Only update the tiles in the atomic state (Sashiko)
>
>   .../drm/i915/display/intel_dp_link_training.c | 34 +++++++++++++++++++
>   1 file changed, 34 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp_link_training.c b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> index 1efc78b329a6..b1154bc94148 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp_link_training.c
> @@ -43,6 +43,7 @@
>   #include "intel_hotplug.h"
>   #include "intel_modeset_lock.h"
>   #include "intel_panel.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   
>   /**
> @@ -1984,6 +1985,37 @@ int intel_dp_get_link_train_fallback_values(struct intel_dp *intel_dp,
>   	return err;
>   }
>   
> +static void intel_dp_tile_group_fallback(struct intel_atomic_state *state,
> +					 struct intel_dp *intel_dp)
> +{
> +	struct intel_display *display = to_intel_display(intel_dp);
> +	struct intel_connector *connector = intel_dp->attached_connector;
> +	struct intel_digital_connector_state __maybe_unused *conn_state;
> +	struct intel_dp_link_config max_link_limits;
> +	struct intel_connector *iter;
> +	int i;
> +
> +	if (!intel_pipelock_connector_possible(connector))
> +		return;

Port sync has the same requirement, so this shouldn't depend on 
pipelock. Can we use intel_crtc_in_sync_group() instead? That covers 
both port sync and pipelock, and
only applies when the tile is actually synced.

Other thing is that the copying of limits from failing tile works for 
tile display where the link configs of multiple tiles are same.

But for pipelock in general synchronizing two DPs for example, we might 
need to have same common_rates for all synced connectors.


Regards,

Ankit


> +
> +	intel_dp_link_caps_get_max_limits(intel_dp->link.caps, &max_link_limits);
> +
> +	for_each_new_intel_connector_in_state(state, iter, conn_state, i) {
> +		struct intel_dp *iter_dp;
> +
> +		if (iter == connector || !intel_pipelock_connector_possible(iter) ||
> +		    iter->base.tile_group != connector->base.tile_group)
> +			continue;
> +
> +		iter_dp = intel_attached_dp(iter);
> +
> +		if (!intel_dp_link_caps_set_max_limits(iter_dp->link.caps, &max_link_limits))
> +			drm_dbg_kms(display->drm,
> +				    "[CONNECTOR:%d:%s] Can't limit link to match tile group\n",
> +				    iter->base.base.id, iter->base.name);
> +	}
> +}
> +
>   static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *state,
>   						     struct intel_dp *intel_dp,
>   						     const struct intel_crtc_state *crtc_state)
> @@ -2003,6 +2035,8 @@ static bool intel_dp_schedule_fallback_link_training(struct intel_atomic_state *
>   		return false;
>   	}
>   
> +	intel_dp_tile_group_fallback(state, intel_dp);
> +
>   	/* Schedule a Hotplug Uevent to userspace to start modeset */
>   	intel_dp_queue_modeset_retry_for_link(state, encoder, crtc_state);
>   
