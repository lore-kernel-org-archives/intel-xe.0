Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8FE3606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 17:43:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hETJE1Ur
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DBEE10EE0C;
	Wed, 16 Dec 2026 17:43:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D51E710EE41
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 17:43:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797442984; x=1828978984;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=fctph8BjkWcEHimNUYev091URUo3AoFOe1zFW0lfWg0=;
 b=hETJE1UrX32HvvKD50drvM4DNb4SgKsRNvEpOagmumXsHEccP77ETIXI
 s6+XNIdDR0rxy1vbRgDX2boCUHj+sPJypqDarJBDRNSUg/a3MhRNNcmhm
 J9KyZ5ZfDcavdIVFhcBU0XE4r1zhG9+B3JdCou4deRMY5455hZE2pf8Gy
 33ykngus5afRBR/4WC2H7vcSwD84FBwvWKLhFJ7pJZhi65Y6YYQ/Q4xhW
 Yhzt7uprDpBkdWdwlFjnYEJ9erI71thDb945QqURjgHK1KG5l8Rv3I/8q
 EmJ6z5o1C90taI4be1P2+Q2hbvpvHqBtbhvgqWFdEYVyEn8Z0+dHxWVPe g==;
X-CSE-ConnectionGUID: g0FyUrj9QQi+/ZbTprPswQ==
X-CSE-MsgGUID: s3yUy7IJRBOtS1rLtp+2Xg==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6488521"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6488521"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 09:43:03 -0800
X-CSE-ConnectionGUID: sLvlXD7cQUqqo7WuCuRn1w==
X-CSE-MsgGUID: 8MMEHYQnRg+zGKOqWAFIlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17498095"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 09:43:03 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:43:02 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 09:43:02 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.52) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 09:43:02 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tM2xyvUWNL54ZQtCO3xi/Rz+ph4EuOVhuwseEZrsye+BX3PVx7b4m4ZejXqFkY7DoYDBWdEUQGs7pfAwevXFrkQxUUkFP9Kds3yhKpCa3MqPXfnye3S4305qe6g2Ivc2zSzzkWtDsBDhYT+k+2njtdBLnuEsoJqdY2ZKpmIT+KAccgFHFKkU54icTLhXHoX1BCj3259eq3+1Tk88fZ5avCib5A7OZAmXDFtYnmuvgNTbPdDIMWhuzM87+VraOEGsCcrR/gIH9PXKCd/rPqR57BEkeHJgNPhWUi3XkeUE2nABBK9pywNMZQ/k1xvREO8JLZbxSzZs/2XijsUMAUT45A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fctph8BjkWcEHimNUYev091URUo3AoFOe1zFW0lfWg0=;
 b=cwSFFDENzaRmXafiLxJ9nKVstavYtxfiQ3DAzt1PpghQRqlDsoo7UyQ3uKF2xh8CjGURoh7e5JABLCNmjTynFmDxm2MJtks5Y0gsDof/PpcmgQWnrvpcATyCz9Zo9IoPMk2NjpaqgIWuxNH9Lk8c50sUxZXwBeDd3jrRM3MrXHXEPjo9Vbl4u9VcTv6fy2iObvjjFdSv4ZDAHYtNb5iifVf0RJ/S6pA/ZRpw0qOHHaVY6UKSvsOxTdYa2os4CMuvGUDyjchGRutwAGMh4lYZ8elQwVuyJEahxMCp5c3vRwHFgRzg+48mdYOtItX+H2OQR4O54XZlg8PW6+wfESFlCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by IA0PR11MB7956.namprd11.prod.outlook.com
 (2603:10b6:208:40b::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Wed, 16 Dec
 2026 17:42:59 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.015; Wed, 16 Dec 2026
 17:42:59 +0000
Message-ID: <94bd8788-8d9a-40df-85e8-19365255c92c@intel.com>
Date: Wed, 16 Dec 2026 23:12:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 14/14] drm/xe/debugfs: Read the CRI residencies at
 their offsets
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-30-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261209224247.164784-30-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0274.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1f2::14) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|IA0PR11MB7956:EE_
X-MS-Office365-Filtering-Correlation-Id: e50f2d7e-3028-4a93-7332-08df5b9c063f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|261102123227099003|10067099003|56012099006|261026121527099003|261021121427099003|11063799006|5023799004|4143699003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: Qs6P+LmlXnM9bImcIn9qi5synbeKIMAufCzuk6z07gE/3LHR7zxulBMj+acwwZhCqqEl9kkSosjlqxRz7amArBrnugFyRi07FWxcgoScB5PjrB+cwCMZzmifQkZi294GC0ggRDi2/jjZK7958JGuHf7z1taPBpR38Cz9hSpE8Kcqrq+h8iLI2kpYMac0hgYDrSvagDmBvjGS/oUfyZIZKsiUrn+hP1m5RMIbT4+zsJhNJiQULUgyE9f4QhLmdt/gI9R+9UHEFHsNlX5s9fHYYe/h+GjMFZsXU7MgyBllLj9dnINlRaWashfs/H5x6nBOzDVPjsybKpa4bD+kuqz9+wNTF3RwWjCAGyRg+GJi3xK+38zpJIOG3Ua9vH9kugNwxZQSRDyumvDcdyhKynmEP+X0cClUZ92UOhDoe0vY0DwIMehbBWfKtFc+kz0Jg/Noyduea2lTX+4LEjDtDt76tU0nKuDsHKkukUJLbCcLBxTLAsA+llWRLUfu0rHnYwRtcybF68O44Kj7P740NeKPynWRpifc1e3/98GrotKpolNvAM58QWL44akErdhMsKzjKXNFVJkRHOy/ay+7NFWPLGAw5FVlgevak2SZa8DxZH5kvybvQ9eUso8qrbhHdYXBzu7uepixM9wRydFFGSh/rqw7Azi/GDbwe9x7+EOEEss=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261021121427099003)(11063799006)(5023799004)(4143699003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cCtBQ2YxUE5DTloxNENLZEJ2UGI5d3QwSzhSUHBFNVhNczdLYS96amZoRUVG?=
 =?utf-8?B?YzZWcnp5cGRCZytBOU1aNy8zWkx1Lzk5REZpNVJ3QTFSMkY3TmxpbUd0SHhT?=
 =?utf-8?B?S2xGbmpwejA4Q1lyM1dMc0VHbTNNNnBwUEpKbVUyMGwxQVd3UU9XYkNlc083?=
 =?utf-8?B?cG4va3ZHNzk2K09WbDJlVno0WWZGMitQcEtpS09yNFFGN052UTE0UjNtMXlP?=
 =?utf-8?B?Y0VnODF0dDVNVlNkdHJ0M2Zpa1p3ajVaS09ocm1ZdGd1QXg2Y21YZ1JpdG9S?=
 =?utf-8?B?eDlobklycXl0SGwxekk5TDBYNERFSURNb0phZVVOaDNiU3ZtUU10R0hhd05x?=
 =?utf-8?B?N2h3c2oxdnNmVnVFb1ZTVHAzL1EzVTJYa0hTTUNndDdVL3dWalhLYjk0c1BB?=
 =?utf-8?B?R0FoNWN5TUdYSFhoZFdNMXRRcVdNcFBQVVo1TEVVTGZoV0RTT3A1RkJCNkFo?=
 =?utf-8?B?YkUvMnhxK09pZGIrem50OFZEWkNoM01uMFZadVhhZ29ncXFCcmZYUnBWRWdz?=
 =?utf-8?B?bGMrZmVlaVBJYkRKalFLVjl4Y3RBN1F6VVFhYWxDdFozS1FZdVNVVThhYjZO?=
 =?utf-8?B?ekNXQlYvUlhqNVhWT3UrRTljbTRxQUYwVG1pampHQkVpc1N3NUdLTkd1b2dZ?=
 =?utf-8?B?aEFTTkFFVWpvdWpkeFkwQTVSN2FMejFTU0ZmQTFFNndveTNpbGdGN0Fjd00y?=
 =?utf-8?B?RVJzd01mU2FiY1F3MEFTdng3UzdLemI1R3pWL25qVmpmWDNyeTIxZzNNc1o2?=
 =?utf-8?B?SEczNjNsQXc2ZHpodTltbmp0R05zY1ltZmdPVHFkVU9HbFRPVTM4Z21lck1j?=
 =?utf-8?B?YXl4dlZCSjBBTUdQd3VFcXdRQzQxNTBPMXZjWlZ2ay9LSGFZTWt5RlFKSkpX?=
 =?utf-8?B?ZEZuS2RoOTVHNUtTMForaWpRUDZ4YU5NM3l4MktMbGIvWWtCNzkveThnKzBG?=
 =?utf-8?B?REl4U3hMcGd6UEwrdkpZRFNkVmlpQXI4d0NnYU4zZ3VtMU81Y3ZmVG1oNkdE?=
 =?utf-8?B?aDM3TmdjWEdUeTE1cU9JSUgxUldDVHRSc2RPK3lUYjZORktkKysveHZUYVdw?=
 =?utf-8?B?dnYxQjZ4YkFPWjNHUmRPeDV4eUtHVDRzZWJMem44cGhqRlAwektxSlVrNmF5?=
 =?utf-8?B?bWtnLzZqdFp1bE5Nb0dUdUhLS2tLMWZqRnFPWjBGeG0rYTk2OGNJbnZ0S3VM?=
 =?utf-8?B?ODdCaEdKTjdFbE54ald1YjQxT1FneGpJbUNRUmxpMnhOQWVHelB5dGdDSUg1?=
 =?utf-8?B?QUZ1cDBHUHpLVWVyTHp6VGhOalh5QUgwTmNLcGplcko1Mjh1dmRzNzhoVU42?=
 =?utf-8?B?RkZrMGZBbkhxRlBWOW9yRVNZejBPSkJPWXh6L1RyWTZLNVZtOVp2SEJGZEJU?=
 =?utf-8?B?MmNYRXNtM0pVbTRGbVI5OWIrcUlxNTBxV1hCbTkwdFNjcndaVjZRVTA5Zkhp?=
 =?utf-8?B?Qm8wQUp1dWRqSWsxaGpJUWRvQ1dyMENwSkJqNVhQNVlCQ2VsTjYxMUJlSWNH?=
 =?utf-8?B?SjV2aGJ2Vzh2QnFVVlVkM1lLRkVTTW5ROUVGdUdtOHV1UisyMDRyN3dNQTFm?=
 =?utf-8?B?NWRRSGVRdTdXSmRyRUV1eHpMOFBMcE1CYmtBbElhYW9GK1kyTklQMGRoYk9o?=
 =?utf-8?B?ZXFGZUROZlF4OFhTQTAvbGttT0dFSHFCRFIyZGNaelJZeC9TaWxMYm9UNDJ2?=
 =?utf-8?B?TXFXZEI5L1plQjFqZzJWbklBajBacjFPNU1HR00rWEJYQ3ZNdnNNd0dLemh6?=
 =?utf-8?B?L3ZGeC81aW1RTHFnd1JVK1hSR2FERm16eHBEeEFUNlp3UXZYWmhOUnJKYXBG?=
 =?utf-8?B?cURjTTl0TmV6bWhmcjJKYThiK3NCT3JDRVdrVjBZR0RGUlUvTkQ5dHMvalpR?=
 =?utf-8?B?NTl4NGRiT0RYbVlXOW5xTk1rNkhDOGNxRkQzODg4M05sMlhXTVFhYkRxaUs2?=
 =?utf-8?B?TElOa3JHcFNXcStDaXB4eEZGakZQelI4blJRQ1ZTYVk3VS9vQ3VqenFkZ1U1?=
 =?utf-8?B?YVZMejM4ZVVKdFJjLzk3L29mcmJsbDBiTG0va1ZqRmxwZEQ4OGR3K0tJcUI4?=
 =?utf-8?B?NVFKM3RaRlZaaXd0d1RLQmsyS3BKaGFnQ2ExT29McEh1emxySUxHVWFWYU01?=
 =?utf-8?B?SVlsYXhRYW91SytERi9Zc0FVa0xjSHlHczJqRjNCZzduU1FFSDJNVVZTWEVH?=
 =?utf-8?B?N3BpMDhRNzVOY2Fiajk2RXlXbG05Wk1keDJCQ2lpdXNjVlFiclRVNUk1R2NI?=
 =?utf-8?B?RC84TTRFTVFmNXhyTWZRUFhPaVhpTTBrSVZSZFNIRmZ5UWpyQ080Mnd2M2NW?=
 =?utf-8?B?anUxd04yZTFEVktSK2t6SldsSHRjQlZlVGt0aXZoRVBRaVNRS05WZz09?=
X-Exchange-RoutingPolicyChecked: bRNaBmiQOAQJlTEj81mCCHQZFgqnfKD24RlTSIaKtthkbJmue56wQ784KHcZI94tsRMe1P2L18NQ8TrzEzXduoVDyq9fASQitIsw0F7Q2j1JYDatHgbC3G2KlqOOuatxohFmKBIoMrdUpqUAR1iyVPcahiiZ927OW5OIGc0mR4CDz2Ko/h3tjY5cyEU0CANa6lf5URI/D6K1kAOYLRZ8IyUTMGuDgXCHqFp9KJih0bnW/po7vBqXcmQQZ4pDrlZk09gbji8kDFH5BsuPpSjTaaiC8PhslPS8wflMDOlhxL/FXlaSX/iWRjHufQ0b9TLKT3UryuSWSko8DUc2ym6bhA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e50f2d7e-3028-4a93-7332-08df5b9c063f
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 17:42:59.2943 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cOUieVCbfmmx5GPdHI2ZQ/HGYB6tLdnn/eZqFyhfttK3BqP0n7+ApeHTonYbwEaxGsc+O1ymukEM4b6+rYauHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7956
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 10-12-2026 04:13, Rodrigo Vivi wrote:
> The package and PCIe link residencies are read at the BMG offsets on CRI
> too. In the CRI PUNIT telemetry, GUIDs 0x1e2fa030 and 0x1e2fa031, they are
> at other offsets, and most of the BMG ones are past its end.
>
> Define the CRI residencies at their offsets in the CRI PUNIT telemetry.
>
> Behavior change: on CRI, dgfx_pkg_residencies and
> dgfx_pcie_link_residencies show the residencies, instead of what was read
> at the BMG offsets. Nothing changes on BMG.
>
> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_vsec.c | 22 ++++++++++------------
>   1 file changed, 10 insertions(+), 12 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index d96707b98a5b..eb4860db2e19 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -794,8 +794,7 @@ static int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data,
>    *
>    *	[XE_PMT_FAN1_PWM] = XE_PMT_SAMPLE(11, 16, 0, 15),
>    *
> - * A sample that a GUID does not have is left out, with size 0. A sample that
> - * is read where the definition of a GUID has another one notes it.
> + * A sample that a GUID does not have is left out, with size 0.
>    */
>   struct xe_pmt_sample_def {
>   	u16 sample_id;
> @@ -870,16 +869,15 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
>   static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
>   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> -	/* The BMG offsets, not the ones of this revision */
> -	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> -	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> -	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> -	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> -	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> -	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> -	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> -	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> -	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
> +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(102, 64, 0, 63),
> +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(103, 64, 0, 63),
> +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(86, 64, 0, 63),
> +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(104, 64, 0, 63),
> +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(105, 64, 0, 63),
> +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(90, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(110, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(111, 64, 0, 63),
> +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(112, 64, 0, 63),
>   };
>   
>   static const struct {

LGTM.

Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>

