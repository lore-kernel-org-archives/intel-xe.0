Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DF0B606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 08:10:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ax0dJjL4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C7A2E10E0B6;
	Tue,  1 Dec 2026 08:10:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 68E4410E0B6
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 08:10:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796112623; x=1827648623;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=7MBdYzuH8FJsHpuB9JU2R5dvWImXrLzw6ytU32gzJHs=;
 b=Ax0dJjL44G1cKr+GGOh5ZJ9kcTq5jcgehMFkIGIaQ2hmvQc3omyiTCxB
 bz/ITxXB2XWV8PsCT5BqpeLDvDZWEXT5s3Cw+4xU2wYmvjvpGd0FEg3eA
 Qw/dBqVNV1j7WqgToYXu69mxfi2SRpxRIdicr0PuvOuiF4yraz4pqhYyT
 NU7rzuUWQmhxnU5P7ylNRukor+PR0ZYYWxZeL/WAspcYI43+aaGksJrwS
 3aQtHsPhz1Fi3U3o44tuHZVn0b8CSwxiLQrjYcSRX8zccH1XJWlY3WP2q
 WhDP9NechwMd3QxjVLRrufXCTSphHGw58F/dukbrXrj+wSm8kQvFlsgVv g==;
X-CSE-ConnectionGUID: 7Qt9bqTlTA2CVMMqNiTawQ==
X-CSE-MsgGUID: R7J+gHeuRE2Ou4p6vQU/Lg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4965803"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4965803"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:10:22 -0800
X-CSE-ConnectionGUID: qZr+mOb5QkOEfOrjbRhYPw==
X-CSE-MsgGUID: rMS6waUKRlSw93VtEG37Eg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13043117"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 00:10:23 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 00:10:21 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 00:10:21 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.23) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 00:10:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SG12qfKeVa6YHnfiyu/GgNYuVyr5eh4o0wR/t10UBc3kmlxReu74regFEEo0I2977fBEMw5gvkmmt+IrVqNofIvteUZQ1z8gb5JMLkAMhRhv71qw5Yh03wdQszfUPishoEN3WhKcGbsehENmTS/TKvBwh3GOQ/kKCcGXYvDnWZ3KKPdKmNAWKU2xi16stIyFHOTYw/TP+roFGbgK4zE+OH8EY5BcoKBLprDO+i595HPai+kG5Fy0J87kd5gTZRl1OGQMPMQ2RymlM1fjUi5LwWoAWEZQaAQ4njRvOGsFcLzJ4SWKwMh1/GzBFiCdG0R2KqsxLSGQynqyd64+GnITgA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7MBdYzuH8FJsHpuB9JU2R5dvWImXrLzw6ytU32gzJHs=;
 b=slkk2qNr1cGmM1wsAhX9hbWaqwsQVCo/4vhWZ6I/KL7/lX78Fl7xOK95EySx5C2w0HY1+yb8rR28DHodTsm3iH3FWX7sS0Sd6eEGL9+PEgGyTvkGOPTqmQYz4Bdrim6+J7aXWCjfs9Yo3WpK6BCc1FWZFMLwTx2UuczLhDL3Mi6yRnffu4cMyKy5hwkL/ycK0BM+QW73RTeBcwnkpt5kbYO6M3fUqN3LvikVcPZ7dXEWe5HCuCjsvd4X8zD9r7kgFXncx/+eF/r1FZEmeb3DnxxWTN59FzOfklbopFA3dwEp8WVnk+OJOmnwR2s5GQJ0YE4ZPqiB5pDzqO+UmDXGTA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by EAYPR11MB9970.namprd11.prod.outlook.com (2603:10b6:303:2d6::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 08:10:14 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0662.007; Tue, 1 Dec 2026
 08:10:14 +0000
Message-ID: <9fd89f15-a3ce-4863-8df2-95ef68ab8d84@intel.com>
Date: Tue, 1 Dec 2026 13:40:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 02/10] drm/xe/hwmon: Expose fanN_max
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-3-karthik.poosa@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <20261130185050.36979-3-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0178.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1af::14) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|EAYPR11MB9970:EE_
X-MS-Office365-Filtering-Correlation-Id: 17e02c28-b026-476c-9034-08df4f828738
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261009223027099003|11063799006|4143699003|18002099003|6133799003;
X-Microsoft-Antispam-Message-Info: OXedsjxvvtz0IbtmytCbB9kGotcFy0FRBhryAETMh76W1kPcMrm5U3Gm+tT/id8CxpKrWOQbegCEeCPwbcxe1WZd/CSpahCcbpB2iy10HmDxah6uFxK9AbbOdg+H/bnPo2Zl7uv6ULFpkpWM6sZ33z1fnQerqpmGbUxxexZdSkprS+4JI5DG6S/kGpowC6Y9UBqCOweGlmRZoOs2fNR1+XMqG8QLZE0F1Kkp8C+6pgkNmi/b2oq+nxokgp0M9Jb3sGdmGZatyRuwKeLShug5G8WZq/FEPeTTuxrdh81Gg1VoI4Gso8HYyeAY6mvWP+6F04Owt8J5qI65gjyEFt58HQebuG920Eymdkg+t/CmW2fg8stGNShgyYp0RtcDldk93xFoRH+SoJjBiUAOYD2kH4sC4YXng7T9Eq2+o7rflY2kJyDDQ7NU2Wy/KTviVDEqQ/XGq0CL2HWdTZK0HOmKIKiNdu8Smk8UYOCg9rzIYFrIZWG12JQmlg0SdEbrLrKbMy8DnvIj2M05WmXJ7PL3GxXKDuNO3jlugaKsb9Zva7IDWcGKFDa6Wz3e/V3Rr+UW8gO4EmXp4vbefyzmtRKFdgANaiUkRL/A+kXKG6my1kQ95+lV4uYfrWZK/GtzlRuNXZMuVYkkWbCSubdXFC+OF8TDJky8MxKsR3K7gq6CsUE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003)(18002099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TDBHM0kyYkRSREZqZ2JVaFI3N3N3UzRSQVRlNXQ1Z0grMHlTbDFuZWl6V0tF?=
 =?utf-8?B?M1N3Tm5WSXFyelNSZXlmZGk4Y01vMklhV0xWZmF6THFERFg4VWxNN01jZHNn?=
 =?utf-8?B?bzkxSUh3NEhFeC92b1lzSUV3b1pjRXhPaFBMa3lFM1lVcGtTTEdLQk9IbWt5?=
 =?utf-8?B?Tnl0aUlVaVlHbmtWYXFqTWhwemlvYm1XOU9IaWZ4QlltcmZ2VUhzdzdqdnc1?=
 =?utf-8?B?dzlKZmlvbGJwU3plc2Z0V0hyc0IzS1BTM2hvSlM5OUVmTTErY216WnJBZGhQ?=
 =?utf-8?B?OGEvMFFrL3J5VGtERGJwdXF2elhHUCtrc2RDRU0vTDhwRkZoczFYeUhETkJJ?=
 =?utf-8?B?b3JNYTl6a1lPSy8vYVdReVJYd3JXNkd1UlhXeDJMRjdCV3J6Qm0yMUFNZkdq?=
 =?utf-8?B?WFNKZ1dnTnBFOUJZKzN5MGNpQmRNNlRxRUtWR3BJWGdqTmd6dHQzSXpOV3Jz?=
 =?utf-8?B?WDRIanNVY09PVTFpMWREaTB1Q0ZBbGcwUFFSMDNnVm14MEZUUVNiSnBCeWVh?=
 =?utf-8?B?RFMvdmdNdXZ2OG5pVVFUdnh1YXgvVTB1Q1kxaEtzS0w2NlllSmllaHdndG50?=
 =?utf-8?B?cWExditEdWRKWUFEdms3V0daWFk0NENreTNJZU5UV0lkUkZXYjVpdGF1Skly?=
 =?utf-8?B?emJ1aTBmdEl1alNoVjROTTRvbEIxMnRuOC82UkprRTRSWG1zMFNqdUUrR2hO?=
 =?utf-8?B?R3E5RVpEUUZRVGc0OTUyVzc3QVo2V3VWVExJMEpyQ0xHOWJRdm8yTS96UkJ3?=
 =?utf-8?B?TmhoY1lGaTY0RmxHSUtkZ1BRelBKTWtIRlp5eXJ0emFuS05uZkJCTjBBcEJT?=
 =?utf-8?B?ZUdOQ2N2QVpwNkhxNzVDSXR4N09zeXRvMXllRkY5Z2hBc2ZobHFVV2QwMEFa?=
 =?utf-8?B?cURhUmpJekZlQllqSDJRL1YyVHpQQk1zZFRic244a0tGanJpVVo1OWlRLzBZ?=
 =?utf-8?B?YlJtY3hXMGpBc0R5MlJaUFQ3Ry90eDhtZ3RWOFdZbmxNY212cGVid1YvVXZk?=
 =?utf-8?B?OWZyRFB6S0ErRHIvT0ROSVZQOFFsVnhFYzNqSVNYWWdpVjQxTGxWQmcrYkJU?=
 =?utf-8?B?RVVVYnNOa3BWcCttdzY2Y21KWUp6KzdZb1hoYUsyLzd2NVJ1eHFaU2F4bDE2?=
 =?utf-8?B?YmhKT1FWM3JUUWRnWXovb2dWcElxcXVXZ3RSOVNiaDkxclVQTnZvM2dxNmJy?=
 =?utf-8?B?OTJLOGFMckpndENZSTYyQjA1UFVOM0p1L1VOTzNYTUFWanhGNnk5RGtKQVpk?=
 =?utf-8?B?WTNiZGlRQndMT21JQ0Z6Q0E3NFRzODBZZTIyQjFVZ1lNTnFveTlUYmttaVcv?=
 =?utf-8?B?VGxmRUR0MXpVdkZ5Z3pPMk9rd1lUUlhDSWxCcjBZV21vR1hIbDhQUXdxa0ZZ?=
 =?utf-8?B?b3ltZXZXQ1NydGRmdUZLS0lUYnRIMDBEM2hNTFBYQWZoOFBnUUtwTzRrK2xv?=
 =?utf-8?B?alllVkZEU0FmR09EWjY4LzFpRW5ZQlhqZEkxeXEwUzVPQlJVckNDSXAzd0Vq?=
 =?utf-8?B?b3BHVEJxbVNZVExDRFFJQWFkRldraTZ3dGxDdExqVkpqVlMwZEV0dUJNQmor?=
 =?utf-8?B?Ym5ZUVVEZXRGYzFMMnpmYm53MXhNMmcwV3hlSzAvMzZyQUxDTkc3OUtoM0Zq?=
 =?utf-8?B?MFpTTWxoNHF2akNtOCtzZVh1elZ6VXNhNG02YWk2ZGZvWnB5dmU3U3hiUWxT?=
 =?utf-8?B?Q3grSUxnWEFUMC94SG1Yai9WeG1yaWU2Z3p5OXNsVjluQjNmcnZPZUJGb1o5?=
 =?utf-8?B?NDVieXhCRllkRDhCVnpQVUZEM2ZVUml5RWNEWU9ySW1vNEV4UWgyRDI1bGNl?=
 =?utf-8?B?ZFNubTNCSVhTVk5MNkRubldnWEVNMU9SZE9vVWFOakR4L0lnYzVSYVVJUEk3?=
 =?utf-8?B?VExqUmJRcmxQbGd2dDI0bHpzRDQ5enRWWmZQckhGMGVCdk1WenpUc3R5T2Nj?=
 =?utf-8?B?MjlVUnVYSXczektZUGRnY3NuY2ZwdTlvUmpKT1JqNE1FWXlmSGRWTTA4VHpL?=
 =?utf-8?B?YkEvMEpxTlUvc2hyS3FGOTZYT0NBUHM5YVdEYjd0SUU5RS8wanN6dVJkVEwz?=
 =?utf-8?B?ZmRQK1lTaEZsNTArc2NqcGp6anBGbE1YeDN2VmtVYy9HNHFlbjUrSUpka2Za?=
 =?utf-8?B?ZW1kWitWakpPQkJLUE8xWHIrTnBLUGJSS1MyNG5IZjhmL2x6ZEQ3b3QvdEND?=
 =?utf-8?B?b1dJbmhGVXVTYW85QWphZ0gvc2Jva3F6UE5iTDJsUm02MmlFRXlxVmI4Qlli?=
 =?utf-8?B?RUNvbzl0U3dVbzZ2Qnl3VlhueTYvOXNMZjFteFRKWFZSSUREeVFIOWRUb3Zj?=
 =?utf-8?B?VVZtMWJWQ09sSXdwQ3V4RG9MOG5mbjFMaytMbjZaM2xiYitFV3Z6UGt1TnEy?=
 =?utf-8?Q?0RAHk+s4L4mTYS+8=3D?=
X-Exchange-RoutingPolicyChecked: GfZugUmVq2BS2nMCAVBgItZeHoO3dokhAKHp7DC0WW4rCLuvlcoc1AjOegksq5Fk0byhh3sSF+Gqbr4y+JoHUvWs362S10uDE3+TvyyNuzB4VQBYm9jRRdeRPskIt5OHrmVG7C4HAnywtYr50eIDTcNZ0TeKf+QYtNQLqGhk94SOblF7g7bjYOUvSrb1DFzEjXUlRHxbUYPGwv4YnTwCixDa6vI5LdJEcPAUIWrCNwdIwWxP9mdGZdb7cV7UxDi8Bcis6UNBwJ7/tcdT2DzV9q7w3xJQohac484tX3HfHwoTrLME8Q+40kusj3lTHvQCkuB68ytv2uRab9s4qrSCxg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 17e02c28-b026-476c-9034-08df4f828738
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 08:10:14.3683 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xn8IlwLGGMnDsEyJsRUjI1tHmzqCrS85nPplirdp5l+5cJjXq3nwcoqm1ilpUgqqIyJ0xnCb2eFBxTbKfkvM+Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB9970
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


On 01-12-2026 00:20, Karthik Poosa wrote:
> Expose fan maximum RPM via fanN_max.
>
> The value is derived from the firmware-reported maximum fan RPS and
> converted to RPM in the fan hwmon read path.
>
> Update Xe hwmon ABI documentation for fanN_max.
>
> Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>   .../ABI/testing/sysfs-driver-intel-xe-hwmon   |  8 ++++++++
>   drivers/gpu/drm/xe/xe_hwmon.c                 | 20 ++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_pcode_api.h             |  1 +
>   3 files changed, 28 insertions(+), 1 deletion(-)
>
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> index 2bb78a503f46..ac9ccfd47eab 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> @@ -266,6 +266,14 @@ Description:	RO. Fan 3 speed in RPM.
>   
>   		Only supported for particular Intel Xe graphics platforms.
>   
> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/fan[1-3]_max
> +Date:		December 2026
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:	RO. Maximum fan speed in RPM for each fan channel.
> +
> +		Only supported for particular Intel Xe graphics platforms.
> +
>   What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/power1_cap
>   Date:		May 2025
>   KernelVersion:	6.15
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 508219b2d604..4822a1c81cd7 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -185,6 +185,8 @@ struct xe_hwmon_fan_info {
>   			u8 speed;
>   		} fcp[MAX_FAN_CONTROL_POINTS];
>   	} fan_table[FAN_TABLE_MAX];
> +	/** @max_rps: maximum fan RPS */
> +	u32 max_rps;
>   };
>   
>   /**
> @@ -919,7 +921,8 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
>   	HWMON_CHANNEL_INFO(curr, HWMON_C_LABEL, HWMON_C_CRIT | HWMON_C_LABEL),
>   	HWMON_CHANNEL_INFO(in, HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL),
>   	HWMON_CHANNEL_INFO(energy, HWMON_E_INPUT | HWMON_E_LABEL, HWMON_E_INPUT | HWMON_E_LABEL),
> -	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT, HWMON_F_INPUT, HWMON_F_INPUT),
> +	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_MAX, HWMON_F_INPUT | HWMON_F_MAX,
> +			   HWMON_F_INPUT | HWMON_F_MAX),
>   	NULL
>   };
>   
> @@ -1169,6 +1172,7 @@ static int xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
>   	int fan;
>   	int ret = 0;
>   
> +	/* Stock table failures leave fan_input and fan_max visible; they don't need it. */
>   	for (fan = 0; fan < FAN_MAX; fan++) {
>   		struct fan_control_point stock_fcp[MAX_FAN_CONTROL_POINTS];
>   		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> @@ -1177,6 +1181,15 @@ static int xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
>   		if (!IS_FAN_ENABLED(hwmon, fan))
>   			continue;
>   
> +		ret = xe_hwmon_pcode_read_fan_control(hwmon, FSC_READ_MAX_FAN_RPS, fan,
> +						      &fi->max_rps);
> +		if (ret) {
> +			fi->max_rps = 0;
> +			xe_warn(hwmon->xe, "failed to read fan %d max RPS, ret=%d\n", fan, ret);
> +		} else {
> +			xe_dbg(hwmon->xe, "fan %d max RPS %u\n", fan, fi->max_rps);
> +		}
> +
>   		ret = xe_hwmon_pcode_read_fan_control(hwmon,
>   						      FSC_READ_STOCK_FAN_CONTROL_POINTS,
>   						      fan, &stock_fcp_count);
> @@ -1767,6 +1780,8 @@ xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>   	switch (attr) {
>   	case hwmon_fan_input:
>   		return IS_FAN_ENABLED(hwmon, channel) ? 0444 : 0;
> +	case hwmon_fan_max:
> +		return IS_FAN_ENABLED(hwmon, channel) && hwmon->fi[channel].max_rps ? 0444 : 0;
>   	default:
>   		return 0;
>   	}
> @@ -1817,6 +1832,9 @@ xe_hwmon_fan_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>   	switch (attr) {
>   	case hwmon_fan_input:
>   		return xe_hwmon_fan_input_read(hwmon, channel, val);
> +	case hwmon_fan_max:
> +		*val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
> +		return 0;
>   	default:
>   		return -EOPNOTSUPP;
>   	}
> diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h b/drivers/gpu/drm/xe/xe_pcode_api.h
> index 387885760205..2308e5464082 100644
> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
> @@ -86,6 +86,7 @@
>   #define     MEMORY_CONFIG_SUBCOMMAND_READ_MAX_FREQUENCY 0x1
>   
>   #define   FAN_SPEED_CONTROL			0x7D
> +#define     FSC_READ_MAX_FAN_RPS		0x3
>   #define     FSC_READ_NUM_FANS			0x4
>   #define     FSC_READ_STOCK_FAN_CONTROL_POINTS	0x5
>   #define     FSC_READ_FAN_TABLE			0x7

LGTM

Reviewed-by: Soham Purkait <soham.purkait@intel.com>

