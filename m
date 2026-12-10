Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F2429606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 11:19:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iohPmU90
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2C7810E38F;
	Thu, 10 Dec 2026 11:19:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D9ED810E1BD;
 Thu, 10 Dec 2026 11:18:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796901541; x=1828437541;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=S70xAz+XxvR168NhJxAOc1uJaT2CDInXh0qQGWAEG/c=;
 b=iohPmU90efJnUl123JYXzRtJ97dHJmpEjWqFGDAHF5+ENmaPc/D5qr4x
 4OY5YvD0uKPZjsYBWlmE+xyrpfTrE4iDFPuAWXRlZBjPzJECncW7h3I3N
 gsffIpiq+S+pw7R1RjIhAtE3BPAQG6Iqr4sq3OBi8VGYtJjaHUlmwbuSr
 oQxA69FJYF6BTyGD/TTCW/C1XiAc4Cnnj32J7FGQ2lH0GvNU4YFhUEcup
 owvEHmqqzQRTYDZsBNJ9o8BeftGivYIDLITk9QzETLkrP3gsM82QhKDIy
 kCH8cYPW2otNtxGxLaknRYYYH8jyQZ9ZnmvRDEsMyK5cWJwJZfeYIF7mU Q==;
X-CSE-ConnectionGUID: MjMC/IXJTzqYtKrM3Qcpdg==
X-CSE-MsgGUID: UA1zUIuTSk+0mP7e7jP8xQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5910008"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5910008"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:18:46 -0800
X-CSE-ConnectionGUID: +8YbLkBeSEWWf4ZP7mfjQw==
X-CSE-MsgGUID: 4H8sPDMVTL2omvCu5vejEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="17212101"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 03:18:46 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:18:45 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 03:18:45 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.63) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 03:18:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QbC9RUl0m8NNCXqFpm31U9SwFSFQS3wbbESGWGML4+wUInMXRgKwUX8UDzvPMqKzcZR2cR2fQKjtfWobpygi1XZEqJn/zWbew9LY47MPSRaIZbGOZ1lGj/cTmkQVHerWn96fEyC2wsF/lyUjbzl4sW85eeI9EdidIoWazqVdnt7akScYH78WLGaxMvjR/lD6/YkU0cXt7jGsYA2au/6r0WlWBIZxosN5lvzkI+7aTVsf/kv/Vi9J5ZfihvCu+STnLV9IzP7dwZpmXgrUaJ/KjsfEMpN1pJXfLF4Pn0buFm3xz6eBrK53gHtz8PcC1L/xVp63VvdRKUk0v+U/T5kgaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=S70xAz+XxvR168NhJxAOc1uJaT2CDInXh0qQGWAEG/c=;
 b=s5lABnZ75O+xYyKeowKL0c+MIvqT7jINKgNBM/y3j6n/2d0GYg5V/fKVtmXhWWomALgD59W6unPD7WskEg3kG3fM6KkaiGuuJ61tMVi0BfVLDwAqDv5z88mjQEt68pgIp/k0E3OE1juoolCC3d3YAlMttCMbd/Zs+lhUth3mxx+ic6q4r0YalN20VKVvnlzEhUPOKoEDgdWF5ylETa4ezg4Tsix9HCe52Htd9lR9TjDBKqupImxg2aJCLsp5iw6KUJShhkgnEqIhcEMvRhWz+xoTywoDKRZCrtf69MPlYYZOh2di5JJGsK/VZaoEBrdWLauCXxXKxwPDKXw0MeXp/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA3PR11MB9374.namprd11.prod.outlook.com
 (2603:10b6:208:581::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Thu, 10 Dec
 2026 11:18:41 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 11:18:41 +0000
Message-ID: <affb40ff-3e01-472f-b418-666a44ec21cc@intel.com>
Date: Thu, 10 Dec 2026 16:48:34 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 12/17] drm/i915/pipelock: Compute pipelock groups for
 DP tiled displays
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261210064158.3725998-1-suraj.kandpal@intel.com>
 <20261210064158.3725998-13-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261210064158.3725998-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0053.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b8::15) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA3PR11MB9374:EE_
X-MS-Office365-Filtering-Correlation-Id: ac759781-b6c3-4e1c-3d67-08df56af5870
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261009221227099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261022113327099003|261028144727099003|4143699003|11063799006|56012099006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: uRLK+CStqyl/I5c0wQFwvIM/CwducFjhDsCuubMBo0Tc/zXRIriA88tcwGFZhOcynhK/lxUBfkG7eQBUYzX2in50baXaYpAFSiwUastguX9GQWEi8st/OjRqnpq/MqN2PphAzSUj7WWLq8RS7EScLpeM0vuNJ/YDqLTwJdBxw5iwUE1WOwdQI7SaWhxCGgxxxvsxuUIBxKE76z//MMttRGqpyP2gTfbNAIoOWaS0Phj90QDGqh+iRf50aKTaO6TsAjGrNOm3i/b2RxfIyVi/QkKULQbhhPvkl7YrkeSbTK7pEZPzy05BMTAAVj/Wi6iV5i6zKT73Opnz9RUJbV0AeESuaqcrKshMzXIKI89Jsdrn42v8fbRFaPzG418+VV+sf3pd7cNOn2p1U4qKI/1qWbp9YdIOkG2wLaZ1kpm/Q0a35qrqi21g3Rhny9pkgLx07gbfm4x1rLe48bSt02+a3t2k0PgRHovreZy9K9eId53cqLIlp/sgcvJDEjcQhqS+Spk0TMaVBALYFCGWbpHzWfT5xD+vzVDwjN2yWkSaOLP6CdejYZNxjApVLSdWQqpAHs0Z0U7IfH9NfNwV3polHh+CkgQ+NRpaTr3t0xnKet5vWYIdXbE2kowiuMPE8AzjPqKHEGO8s052fM3DnlubJFSaUnloptAL8WjyGi7hP3U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261009221227099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261022113327099003)(261028144727099003)(4143699003)(11063799006)(56012099006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NXZsUVdSV0l1MktKYTZrbjVOYzB1aVJwTnZ4b28xcVhpTmFoVHNFWnBzRHdn?=
 =?utf-8?B?MmdCWm9CSkNySmxzalIxN1orcU5GYjlxczVXVGVLc01oZnR0K2ZuanRwMFZG?=
 =?utf-8?B?NG1JRWxORUFxanZ0QTQvc3VGa2tiYkxBTnE2UjhMbVdEZWlxb0NFK05wb1NB?=
 =?utf-8?B?MWRsYnU0U3JOdVorcUFIVTZsMGNBbTBSTm5aVURPeXU1QVcwMFM4c3JzQXUy?=
 =?utf-8?B?bFBnYXBXdVQ4VGlPQnl2SmUwMHpKYWRvZDl1RVdiVVBaUE1iaDNScUJIb0Iy?=
 =?utf-8?B?UDAzRDVCaFdFSDZENUVndlRTNlMrcXZHU0xyd0JEb0MyM2FGSEtBZmh0dklC?=
 =?utf-8?B?ZVdjZHU0VUJiUGgvTklIcUNvNUFmaFI0N3JVS1o5bGk2cll6QVU3VDV1U3l4?=
 =?utf-8?B?cW9FODdmbENya1Vhd1BYdDZjZEZLdW5EcGVPWi9kRzlGNll5cjFjOU5IZUc2?=
 =?utf-8?B?OTFrRXFwbWVDTWtMZE11aUIwMHBPM0E1emF2WGZCNU94dmVQWXNXRThVY2ZX?=
 =?utf-8?B?NmFOaUJ5SjB4WU9TaVpmK0dpcVczVjFkM1JacDN3aGYwN3phWGd4bjZYZUZJ?=
 =?utf-8?B?ajdTN2NpS0wrYXVyRHlVcnBRRkJpelZqdlcyZlFOSTd3Qlg1RU1Sa0tmQ3gr?=
 =?utf-8?B?aE1HWVFhVDNnUHFWVGU2clVMbmsrdWhTYzBPUU45Tml2Q04vb09VcUtDMDJa?=
 =?utf-8?B?N3VCbzZ4bnhZd0dnNXM0NDY3VFpnKzJkeDJ0YXp1eGZtYVpjSFRoM29jZmRX?=
 =?utf-8?B?cmJxa3QzSWo3blU4Qmd2WE1UdEYzKzFaK1A0dU85UGxLcGVXR0JCL202Rmdx?=
 =?utf-8?B?ckU4c0Ira0FMcjA0SmFlN3VranFxd1BVdFZJS0haaUl3bFRMTWxvOXFKcFlG?=
 =?utf-8?B?VEJ4MHN6b0VLT2pFV2FIaUVuSlhQazVuS3NvdXF0WUhveW1PNE9hNS95a1F6?=
 =?utf-8?B?RWMzeHVZOThrQ1c5djYzbzluUzdFNHpJQTM4OWNTTUxLaVNXSmV3bVpaVFFB?=
 =?utf-8?B?a2ZLMUdPcThXei9yVUdCNGg4SFJZcmxDK25qdWxZSllsM29GM3orREFjYUtv?=
 =?utf-8?B?emF0MFZ6cWRNZkxjbDNvREJoS1FLNXI1SkpPaHVpL2phWEd4QnFMaWdVc0la?=
 =?utf-8?B?L093eWJ6NDQrdTd0R3Q1SGhKaDNJNHVnR054YmxRUG93K1EwWEY0TG0wc2JM?=
 =?utf-8?B?VmFESVpvYTdvdnpDV2dFZktvMUlQbXc5cHVSaDhqNFFGQWRrMGFTb3J1bElE?=
 =?utf-8?B?Ym1oaXo4OVMxeEUzcUM3SVBRdmhZYWFiVElUZlNESDNIbHFGai9pR2Q5UWU4?=
 =?utf-8?B?YWx6ZksybCtueW1QOC93K1d0QnZDcXl6azRYMDRIZkRDemVNRGpFZjU5T3cr?=
 =?utf-8?B?OTcrWU90SE1MemVoM1JWdHE5UDlZZi9hQkZMY2lSSWRDM2N6VWhrQW1zSDhU?=
 =?utf-8?B?MkhNQmQ0a0xFQXMwbW5mQU54ckJCVFZOcWkwVngrcVRJMXh4UW9ZdmpDR3hm?=
 =?utf-8?B?MXF1L0JsZjlwR2JWQkJ5TXdaZnErVFFsUGp3YmlvTlJPVVdmNWgrSVpTYW0v?=
 =?utf-8?B?bHJ1dWpoVnhMZ3NJcW5wN011NWNHekZ1VzZHNVoveUprWW12KytXYXd6emQ0?=
 =?utf-8?B?Q0RIbGs3cDVJc2JBYzVSSTBGZTdtRmZ1aVZYcUF5UEw5ME1VSExBTytnSGtK?=
 =?utf-8?B?aWkxSnBOQ2xUT3o5QXBteDFDQlVqUzB2aUx0bTNoSHJhbVNGZFBsemZEZkNp?=
 =?utf-8?B?RzFUdWJFTnp1Yzc3RWFPN2RTYWp3TjkyQ2VsSjJvN1lFZWt0a083NjlQdFYr?=
 =?utf-8?B?WE8zUEYwSG9aU042N3RFekVOLzROTDhheXlKTCtXelBtV2J1S3kzNUU3cXky?=
 =?utf-8?B?cExXS2FneTlHK0d1UU1jYzRJbEJMZC9jdjdTekZreE9aM0Y3Y1BLM2ZRVUZl?=
 =?utf-8?B?VkVHeFVnZVVGTTBzc2Y2bzgzQzJXOXN2MVBpNXhqbDN2VlpuYjhHY2dRN1NL?=
 =?utf-8?B?cTZoRE1zVFZ5Zk9LQUI0V3RpVExBY2hnZHEyMTkyWFQxZzRQclI1aWRGSFRF?=
 =?utf-8?B?SzBkc3c0RUxacTlENU1qd21rc3JZUjhCL0o3am9QekZ1RjVUeG9sTCszSUx1?=
 =?utf-8?B?eHRmdEVYQysrbVFDcVBZYVkrRWNKKzd3dVU5Nnh6MmJoVllDcGhBczF1QjZD?=
 =?utf-8?B?cVJJRkZmK1AxZGNwVCs2Nmw0OU83MGFRWFBrYTJhSm9tYnZIWXcrVTVKa1hI?=
 =?utf-8?B?bzhLRTh1U1FiSnVPalduaThPN3Y4RnpGaGQweEY4S1FQN0hySzRkTjZza3RO?=
 =?utf-8?B?MUhqK1FpdndFc0o3eGxZVTRQNGUzakw0T2FKTTJjdEl3ZmZCN2JPWDU3ZVlk?=
 =?utf-8?Q?phRwAM4pjZSL2d5M=3D?=
X-Exchange-RoutingPolicyChecked: nLK8vx653aPmB+taTXcMWZ00sqJz6eOCVur/9rQznyUVE8V5YuRLbDdi7Mkch7RbvkeTrKGRMWmLCwfut1AHj/4wbOJoDfx16dRSnMeeYI4wVKhjPhJbEiJRQ4bmmmgIWxifD4gn1t4bG+yXG9B4/MNY0q7QKVT/UUSx9FyWS5tILAXKPohYCxRXmV9PpaaerwkWFQkf8oL7BxL9LOex5dueIxyVF9BGoeIWK71a6Pgpcqg19U+1jvs6fKQU1KM5uAKznp/LZuz5U634SN86tbWRkFdfQSvMO4sT6Z6RL36D8oqjstINp6He4AX9pOCrbljdm6CrqVTZDQvA3zTjvA==
X-MS-Exchange-CrossTenant-Network-Message-Id: ac759781-b6c3-4e1c-3d67-08df56af5870
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 11:18:41.4545 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Q3st8vY1xQe4RNv31PgL4ulQwpScaiuaKN56GWqYK0BPlzaawp2UD+YbC6u4Xn8bYQ38zkO7pFtplqNona9DvuRsDsh/YEK32JI7ZXozA/0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9374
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


On 12/10/2026 12:11 PM, Suraj Kandpal wrote:
> Port sync has been off on NVL since it was defeatured, so the tiles of
> a tiled DP display run unsynchronized there. Use pipelock to sync them
> instead.
>
> On top of the port sync checks, pipelock needs the tiles to have the
> same PLL, bpp, set context latency, VRR timings and guardband, and the
> same SDPs. DSC is enabled per tile based on its own link bandwidth, so
> also require the same DSC state, leaving a TODO to enable DSC on all the
> tiles instead. DP to HDMI protocol converters can't be locked, as they
> retime the signal. The timing generator start delay is computed from the
> link M/N ratio, plus the MTP slots left unused for 128b/132b. If the
> delay doesn't fit in a line, fall back to syncing just once, which is
> only allowed without VRR.
>
> The tiles also have to be in the same TBT alt mode, as a TBT alt tile
> runs off the TBT PLL. The mode is read with the Type-C port locked:
> an idle PHY gets connected for the tile's lane count, the same way as
> when enabling the link, and with a link held the target mode is used,
> as the link only switches to it when re-enabled. The mode is stored
> for each tile, so the group check doesn't depend on when it runs.
>
> The PLL state is compared using the port PLL the tile will run off.
> The active one is only provisional at this point, and a Type-C port
> that used the TBT PLL before still has the TBT PLL state there, which
> would match any other PLL state.
>
> Also make sure a CRTC only computes a sync group it's part of, so that
> a tile that can't be locked doesn't end up as a secondary.
>
> PSR, panel replay and LOBF can't be used with pipelock either. Compute
> the group before the DP late config, and turn them off in their late
> config when the CRTC is in a pipelock group. Recompute the VSC SDP
> after that, so it doesn't carry the panel replay revision, and leave
> it out of the group SDP check, as it's only final then. Panel replay
> is enabled in the sink regardless of the CRTC state, so write it as
> disabled there for a pipelocked tile.


Lets split this patch into 3 parts:

- Turn PSR, panel replay and LOBF off for pipelocked CRTCs.

  - Compute the pipelock groups, rejecting TC ports for now.

  - Allow TC ports, with the TBT-alt mode and PLL handling.

>
> Bspec: 68938, 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v6 -> v7:
> - Read the TC mode for the tile's lane count, and use the target mode if a link is held (Sashiko)
> - Compare the port PLL state the tile runs off, not the provisional active one (Sashiko)
> - Require the same DSC state on all tiles, with a TODO to enable DSC on all of them instead (Sashiko)
>
> v5 -> v6:
> - Require the same TBT alt mode on all tiles again, read under the TC port lock and stored per tile (Sashiko)
>
> v4 -> v5:
> - Drop the TBT alt mode check, add a TODO for the limitation (Sashiko)
> - Keep panel replay disabled in the sink of a pipelocked tile (Sashiko)
> - Recompute the VSC SDP once panel replay is off and leave it out of the SDP check (Sashiko)
>
> v3 -> v4:
> - Require the same TBT alt mode on all tiles (Sashiko)
>
> v2 -> v3:
> - Check vrr.enable instead of vrr.in_range and intel_vrr_is_fixed_rr() (Ankit)
> - Turn off PSR, panel replay and LOBF for CRTCs in a pipelock group (Ankit)
> - Compute the group before the DP late config (Ankit)
> - Set pipelock.enable on secondaries (Ankit)
>
> v1 -> v2:
> - Add HAS_PORT_SYNC() in a new patch and use it here (Jani)
> - Rename transcoders to transcoder_mask in a new patch (Jani)
>
>   drivers/gpu/drm/i915/display/intel_alpm.c     |   2 +
>   drivers/gpu/drm/i915/display/intel_ddi.c      |  32 +++--
>   .../drm/i915/display/intel_display_types.h    |   5 +-
>   drivers/gpu/drm/i915/display/intel_dp.c       |   7 +
>   drivers/gpu/drm/i915/display/intel_pipelock.c | 127 ++++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_pipelock.h |   7 +
>   drivers/gpu/drm/i915/display/intel_psr.c      |  22 ++-
>   drivers/gpu/drm/i915/display/intel_psr.h      |   3 +-
>   drivers/gpu/drm/i915/display/intel_tc.c       |  26 ++++
>   drivers/gpu/drm/i915/display/intel_tc.h       |   2 +
>   10 files changed, 218 insertions(+), 15 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
> index 897b24c7fafd..01a8e52f9bb0 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
> @@ -14,6 +14,7 @@
>   #include "intel_display_utils.h"
>   #include "intel_dp.h"
>   #include "intel_dp_aux.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_psr_regs.h"
>   #include "intel_vrr.h"
> @@ -293,6 +294,7 @@ void intel_alpm_lobf_compute_config_late(struct intel_dp *intel_dp,
>   		return;
>   
>   	if (crtc_state->has_psr ||
> +	    intel_pipelock_enabled(crtc_state) ||
>   	    !intel_vrr_is_fixed_rr(crtc_state) ||
>   	    !intel_alpm_lobf_is_window1_sufficient(crtc_state)) {
>   		crtc_state->has_lobf = false;
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index 393a3ed79160..36aab8ff87df 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -79,6 +79,7 @@
>   #include "intel_modeset_lock.h"
>   #include "intel_panel.h"
>   #include "intel_pfit.h"
> +#include "intel_pipelock.h"
>   #include "intel_pps.h"
>   #include "intel_psr.h"
>   #include "intel_quirks.h"
> @@ -3012,7 +3013,7 @@ static void intel_ddi_pre_enable_dp(struct intel_atomic_state *state,
>   					    crtc_state);
>   
>   	/* Panel replay has to be enabled in sink dpcd before link training. */
> -	intel_psr_panel_replay_enable_sink(enc_to_intel_dp(encoder));
> +	intel_psr_panel_replay_enable_sink(enc_to_intel_dp(encoder), crtc_state);
>   
>   	if (DISPLAY_VER(display) >= 14)
>   		mtl_ddi_pre_enable_dp(state, encoder, crtc_state, conn_state);
> @@ -4607,6 +4608,11 @@ static int intel_ddi_compute_config(struct intel_atomic_state *state,
>   	if (ret)
>   		return ret;
>   
> +	if (intel_pipelock_connector_possible(to_intel_connector(conn_state->connector)))
> +		pipe_config->pipelock.tbt_alt_mode =
> +			intel_tc_port_link_in_tbt_alt_mode(enc_to_dig_port(encoder),
> +							   pipe_config->lane_count);
> +
>   	if (display->platform.haswell && crtc->pipe == PIPE_A &&
>   	    pipe_config->cpu_transcoder == TRANSCODER_EDP)
>   		pipe_config->pfit.force_thru =
> @@ -4677,7 +4683,7 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
>   	 * From, xe3lpd onwards we have defeatured this with reference to
>   	 * Wa_16024710867
>   	 */
> -	if (!HAS_PORT_SYNC(display))
> +	if (!HAS_PORT_SYNC(display) && !HAS_PIPELOCK(display))
>   		return 0;
>   
>   	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
> @@ -4699,9 +4705,18 @@ intel_ddi_port_sync_transcoder_mask(struct intel_atomic_state *state,
>   		if (!crtcs_port_sync_compatible(ref_crtc_state,
>   						crtc_state))
>   			continue;
> +
> +		if (HAS_PIPELOCK(display) &&
> +		    (!intel_pipelock_possible(crtc_state, to_intel_connector(connector)) ||
> +		     !intel_pipelock_compatible(ref_crtc_state, crtc_state)))
> +			continue;
> +
>   		transcoder_mask |= BIT(crtc_state->cpu_transcoder);
>   	}
>   
> +	if (!(transcoder_mask & BIT(ref_crtc_state->cpu_transcoder)))
> +		return 0;
> +
>   	return transcoder_mask;
>   }
>   
> @@ -4713,13 +4728,6 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>   	struct intel_display *display = to_intel_display(encoder);
>   	struct drm_connector *connector = conn_state->connector;
>   	u16 port_sync_transcoder_mask = 0;
> -	int ret = 0;
> -
> -	if (intel_crtc_has_dp_encoder(crtc_state))
> -		ret = intel_dp_compute_config_late(encoder, crtc_state, conn_state);
> -
> -	if (ret)
> -		return ret;
>   
>   	drm_dbg_kms(display->drm, "[ENCODER:%d:%s] [CRTC:%d:%s]\n",
>   		    encoder->base.base.id, encoder->base.name,
> @@ -4745,6 +4753,12 @@ static int intel_ddi_compute_config_late(struct intel_atomic_state *state,
>   			~REG_BIT(crtc_state->cpu_transcoder);
>   	}
>   
> +	if (HAS_PIPELOCK(display))
> +		intel_pipelock_compute_config(crtc_state);
> +
> +	if (intel_crtc_has_dp_encoder(crtc_state))
> +		return intel_dp_compute_config_late(encoder, crtc_state, conn_state);
> +
>   	return 0;
>   }
>   
> diff --git a/drivers/gpu/drm/i915/display/intel_display_types.h b/drivers/gpu/drm/i915/display/intel_display_types.h
> index 5ecd5f1154f4..1700c0d604c3 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_types.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_types.h
> @@ -1395,8 +1395,11 @@ struct intel_crtc_state {
>   	/* Bitmask of secondary transcoders synced to this one */
>   	u16 sync_secondaries_mask;
>   
> -	/* Only valid on a pipelock secondary */
>   	struct {
> +		/* Valid on every tile that can be pipelocked */
> +		bool tbt_alt_mode;
> +
> +		/* Only valid on a pipelock secondary */
>   		bool enable;
>   		u16 tg_start_delay;
>   		bool per_frame_sync;
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 1a144a5ef921..1b5faa29c485 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -94,6 +94,7 @@
>   #include "intel_panel.h"
>   #include "intel_pch_display.h"
>   #include "intel_pfit.h"
> +#include "intel_pipelock.h"
>   #include "intel_pps.h"
>   #include "intel_psr.h"
>   #include "intel_quirks.h"
> @@ -7659,6 +7660,12 @@ int intel_dp_compute_config_late(struct intel_encoder *encoder,
>   
>   	intel_psr_compute_config_late(intel_dp, crtc_state);
>   
> +	if (intel_pipelock_enabled(crtc_state)) {
> +		crtc_state->infoframes.enable &= ~intel_hdmi_infoframe_enable(DP_SDP_VSC);
> +		memset(&crtc_state->infoframes.vsc, 0, sizeof(crtc_state->infoframes.vsc));
> +		intel_dp_compute_vsc_sdp(intel_dp, crtc_state, conn_state);
> +	}
> +
>   	ret = intel_dp_sdp_compute_config_late(crtc_state);
>   	if (ret)
>   		return ret;
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> index 41bbd96ecbe0..8a8ac8177bd0 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -3,8 +3,17 @@
>    * Copyright © 2026 Intel Corporation
>    */
>   
> +#include <linux/math64.h>
> +
> +#include <drm/display/drm_dp_helper.h>
> +#include <drm/drm_print.h>
> +
> +#include "intel_display.h"
>   #include "intel_display_core.h"
>   #include "intel_display_types.h"
> +#include "intel_dp.h"
> +#include "intel_dpll_mgr.h"
> +#include "intel_hdmi.h"
>   #include "intel_pipelock.h"
>   
>   /**
> @@ -59,6 +68,9 @@
>    * configuration.
>    */
>   
> +#define PIPELOCK_CLOCK_CROSSING_DELAY	8
> +#define MTP_TIME_SLOTS			64
> +
>   bool intel_pipelock_connector_possible(const struct intel_connector *connector)
>   {
>   	struct intel_display *display = to_intel_display(connector);
> @@ -67,3 +79,118 @@ bool intel_pipelock_connector_possible(const struct intel_connector *connector)
>   		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
>   		!connector->mst.dp;
>   }
> +
> +static int pipelock_tg_start_delay(const struct intel_crtc_state *crtc_state)
> +{
> +	const struct intel_link_m_n *m_n = &crtc_state->dp_m_n;
> +	int delay = PIPELOCK_CLOCK_CROSSING_DELAY;
> +
> +	delay += DIV_ROUND_UP(m_n->link_n, m_n->link_m);
> +
> +	if (intel_dp_is_uhbr(crtc_state))
> +		delay += MTP_TIME_SLOTS - m_n->tu;
> +
> +	return delay;
> +}
> +
> +static int pipelock_line_time(const struct intel_crtc_state *crtc_state)
> +{
> +	const struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
> +	int symbol_clock = intel_dp_link_symbol_clock(crtc_state->port_clock);
> +
> +	return div_u64(mul_u32_u32(adjusted_mode->crtc_htotal, symbol_clock),
> +		       adjusted_mode->crtc_clock);
> +}
> +
> +static bool pipelock_per_frame_sync(const struct intel_crtc_state *crtc_state)
> +{
> +	return pipelock_tg_start_delay(crtc_state) < pipelock_line_time(crtc_state);
> +}
> +
> +bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
> +			     struct intel_connector *connector)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +	struct intel_dp *intel_dp = intel_attached_dp(connector);
> +
> +	if (!intel_pipelock_connector_possible(connector))
> +		return false;
> +
> +	if (drm_dp_is_branch(intel_dp->dpcd) && intel_dp_has_hdmi_sink(intel_dp)) {
> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock behind an HDMI converter\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}
> +
> +	if (crtc_state->vrr.enable && !pipelock_per_frame_sync(crtc_state)) {
> +		drm_dbg_kms(display->drm,
> +			    "[CONNECTOR:%d:%s] No pipelock, start delay too long for VRR\n",
> +			    connector->base.base.id, connector->base.name);
> +		return false;
> +	}
> +
> +	return true;
> +}
> +
> +/*
> + * The active port PLL state is only provisional at this point: a Type-C port
> + * that used the TBT PLL before still has the TBT PLL state there. Use the
> + * port PLL state the tile will actually run off.
> + */
> +static const struct intel_dpll_hw_state *
> +pipelock_dpll_hw_state(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_atomic_state *state = to_intel_atomic_state(crtc_state->uapi.state);
> +	struct intel_encoder *encoder = intel_get_crtc_new_encoder(state, crtc_state);
> +	enum icl_port_dpll_id port_dpll_id = ICL_PORT_DPLL_DEFAULT;
> +
> +	if (intel_encoder_is_tc(encoder) && !crtc_state->pipelock.tbt_alt_mode)
> +		port_dpll_id = ICL_PORT_DPLL_MG_PHY;
> +
> +	return &crtc_state->icl_port_dplls[port_dpll_id].hw_state;
> +}
> +
> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
> +			       const struct intel_crtc_state *crtc_state2)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state1);
> +	/* The VSC SDP is recomputed after panel replay is turned off. */
> +	u32 infoframes_mask = ~intel_hdmi_infoframe_enable(DP_SDP_VSC);
> +
> +	/*
> +	 * TODO: DSC is enabled per tile, based on the bandwidth of its own
> +	 * link. Enable it on all the tiles if one of them needs it, instead
> +	 * of not locking tiles that differ.
> +	 */
> +	return crtc_state1->pipelock.tbt_alt_mode == crtc_state2->pipelock.tbt_alt_mode &&
> +		crtc_state1->dsc.compression_enable == crtc_state2->dsc.compression_enable &&
> +		crtc_state1->pipe_bpp == crtc_state2->pipe_bpp &&
> +		crtc_state1->set_context_latency == crtc_state2->set_context_latency &&
> +		crtc_state1->vrr.enable == crtc_state2->vrr.enable &&
> +		crtc_state1->vrr.vmin == crtc_state2->vrr.vmin &&
> +		crtc_state1->vrr.vmax == crtc_state2->vrr.vmax &&
> +		crtc_state1->vrr.flipline == crtc_state2->vrr.flipline &&
> +		crtc_state1->vrr.guardband == crtc_state2->vrr.guardband &&
> +		(crtc_state1->infoframes.enable & infoframes_mask) ==
> +		(crtc_state2->infoframes.enable & infoframes_mask) &&
> +		intel_dpll_compare_hw_state(display, pipelock_dpll_hw_state(crtc_state1),
> +					    pipelock_dpll_hw_state(crtc_state2));
> +}
> +
> +bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +
> +	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
> +}
> +
> +void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state)
> +{
> +	if (crtc_state->sync_primary_transcoder == INVALID_TRANSCODER)
> +		return;
> +
> +	crtc_state->pipelock.enable = true;
> +	crtc_state->pipelock.tg_start_delay = pipelock_tg_start_delay(crtc_state);
> +	crtc_state->pipelock.per_frame_sync = pipelock_per_frame_sync(crtc_state);
> +}
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
> index b08b10f8da34..03ab979dc157 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.h
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
> @@ -9,7 +9,14 @@
>   #include <linux/types.h>
>   
>   struct intel_connector;
> +struct intel_crtc_state;
>   
>   bool intel_pipelock_connector_possible(const struct intel_connector *connector);
> +bool intel_pipelock_possible(const struct intel_crtc_state *crtc_state,
> +			     struct intel_connector *connector);
> +bool intel_pipelock_compatible(const struct intel_crtc_state *crtc_state1,
> +			       const struct intel_crtc_state *crtc_state2);
> +bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state);
> +void intel_pipelock_compute_config(struct intel_crtc_state *crtc_state);
>   
>   #endif /* __INTEL_PIPELOCK_H__ */
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
> index 6c68d63a2c55..0eed052e1710 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -51,6 +51,7 @@
>   #include "intel_dsb.h"
>   #include "intel_frontbuffer.h"
>   #include "intel_hdmi.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_psr_regs.h"
>   #include "intel_quirks.h"
> @@ -851,16 +852,19 @@ static void intel_psr_enable_sink(struct intel_dp *intel_dp,
>   		drm_dp_dpcd_write_byte(&intel_dp->aux, DP_SET_POWER, DP_SET_POWER_D0);
>   }
>   
> -void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp)
> +void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp,
> +					const struct intel_crtc_state *crtc_state)
>   {
>   	/*
>   	 * NOTE: We might want to trigger mode set when
>   	 * disabling/enabling Panel Replay via debugfs interface to
>   	 * ensure this bit is cleared/set accordingly.
>   	 */
> -	if (CAN_PANEL_REPLAY(intel_dp) && panel_replay_global_enabled(intel_dp))
> -		drm_dp_dpcd_write_byte(&intel_dp->aux, PANEL_REPLAY_CONFIG,
> -				       DP_PANEL_REPLAY_ENABLE);
> +	if (!CAN_PANEL_REPLAY(intel_dp) || !panel_replay_global_enabled(intel_dp))
> +		return;
> +
> +	drm_dp_dpcd_write_byte(&intel_dp->aux, PANEL_REPLAY_CONFIG,
> +			       intel_pipelock_enabled(crtc_state) ? 0 : DP_PANEL_REPLAY_ENABLE);
>   }
>   
>   static u32 intel_psr1_get_tp_time(struct intel_dp *intel_dp)
> @@ -4727,6 +4731,16 @@ void intel_psr_compute_config_late(struct intel_dp *intel_dp,
>   	int vblank = intel_crtc_vblank_length(crtc_state);
>   	int wake_lines;
>   
> +	if (intel_pipelock_enabled(crtc_state) &&
> +	    (crtc_state->has_psr || crtc_state->has_panel_replay)) {
> +		drm_dbg_kms(display->drm, "PSR condition failed: Tiled display with pipelock\n");
> +		crtc_state->has_psr = false;
> +		crtc_state->has_panel_replay = false;
> +		crtc_state->has_sel_update = false;
> +		crtc_state->enable_psr2_su_region_et = false;
> +		crtc_state->enable_psr2_sel_fetch = false;
> +	}
> +
>   	if (intel_psr_needs_alpm_aux_less(intel_dp, crtc_state))
>   		wake_lines = crtc_state->alpm_state.aux_less_wake_lines;
>   	else if (intel_psr_needs_alpm(intel_dp, crtc_state))
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.h b/drivers/gpu/drm/i915/display/intel_psr.h
> index d545fdaa0de7..3ae8738fd871 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.h
> +++ b/drivers/gpu/drm/i915/display/intel_psr.h
> @@ -29,7 +29,8 @@ bool intel_encoder_can_psr(struct intel_encoder *encoder);
>   bool intel_psr_needs_aux_io_power(struct intel_encoder *encoder,
>   				  const struct intel_crtc_state *crtc_state);
>   void intel_psr_init_dpcd(struct intel_dp *intel_dp, struct intel_connector *connector);
> -void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp);
> +void intel_psr_panel_replay_enable_sink(struct intel_dp *intel_dp,
> +					const struct intel_crtc_state *crtc_state);
>   void intel_psr_pre_plane_update(struct intel_atomic_state *state,
>   				struct intel_crtc *crtc);
>   void intel_psr_post_plane_update(struct intel_atomic_state *state,
> diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
> index f878494bcb38..a374829bf229 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.c
> +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> @@ -1936,6 +1936,32 @@ void intel_tc_port_unlock(struct intel_digital_port *dig_port)
>   	mutex_unlock(&tc->lock);
>   }
>   
> +/**
> + * intel_tc_port_link_in_tbt_alt_mode - check if a link enabled on the port uses TBT-alt mode
> + * @dig_port: digital port
> + * @required_lanes: lanes the link needs
> + *
> + * Unlike intel_tc_port_in_tbt_alt_mode() this returns the mode a link enabled
> + * now would use. An idle PHY gets connected in that mode, the same way as when
> + * enabling the link. With a link held, the PHY only switches to the target mode
> + * when the link gets re-enabled, so return the target mode then.
> + */
> +bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_port,
> +					int required_lanes)
> +{
> +	struct intel_tc_port *tc = to_tc_port(dig_port);
> +	enum tc_port_mode mode;
> +
> +	if (!intel_encoder_is_tc(&dig_port->base))
> +		return false;
> +
> +	__intel_tc_port_lock(tc, required_lanes);
> +	mode = tc->link_refcount ? tc_phy_get_target_mode(tc) : tc->mode;
> +	intel_tc_port_unlock(dig_port);

I think use mutex_lock(&tc->lock) instead of __intel_tc_port_lock() here.

__intel_tc_port_lock() makes sure the PHY is connected and owned, which 
is right for AUX transfers or enabling the link, but here we just want 
to know which mode is reported:

         mutex_lock(&tc->lock);
         mode = tc_phy_get_target_mode(tc);
         mutex_unlock(&tc->lock);

This avoids touching the PHY from atomic check, even for a TEST_ONLY commit.

This will take care of Sashiko's comments about idle TC PHY connected in 
atomic check.


Regards,

Ankit

> +
> +	return mode == TC_PORT_TBT_ALT;
> +}
> +
>   bool intel_tc_port_ref_held(struct intel_digital_port *dig_port)
>   {
>   	struct intel_tc_port *tc = to_tc_port(dig_port);
> diff --git a/drivers/gpu/drm/i915/display/intel_tc.h b/drivers/gpu/drm/i915/display/intel_tc.h
> index 6719aea5bd58..3f9631d9909c 100644
> --- a/drivers/gpu/drm/i915/display/intel_tc.h
> +++ b/drivers/gpu/drm/i915/display/intel_tc.h
> @@ -83,6 +83,8 @@ enum intel_tc_pin_assignment {            /* Lanes (a)   Signal/   Cable   Notes
>   };
>   
>   bool intel_tc_port_in_tbt_alt_mode(struct intel_digital_port *dig_port);
> +bool intel_tc_port_link_in_tbt_alt_mode(struct intel_digital_port *dig_port,
> +					int required_lanes);
>   bool intel_tc_port_in_dp_alt_mode(struct intel_digital_port *dig_port);
>   bool intel_tc_port_in_legacy_mode(struct intel_digital_port *dig_port);
>   bool intel_tc_port_handles_hpd_glitches(struct intel_digital_port *dig_port);
