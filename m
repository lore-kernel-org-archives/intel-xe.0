Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DC4D3606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:51:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MLKS7EEc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A416F10F860;
	Tue,  8 Dec 2026 09:50:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 15E0610F860;
 Tue,  8 Dec 2026 09:50:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796723451; x=1828259451;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=KzeacjZu3ErXgZp+OVAnESDnX3DQZlgNM7R7vDD39ww=;
 b=MLKS7EEcURVtCa9hmwyHe25JENhZZFFcQMtTGHTKQZW0X45K1rHCKZOk
 qmUIrBLSVy9GOL5xkHS+FWRIlhQTeB/FJoMe88xos068Sa8H2TTkfYcdH
 dCoGqeZNuV5tO0g0P+DKJ/epcxCYGztembwHj69ZbKnwhvBUNx2TxXvP9
 EowKjWKsVo52RrctZkvVHCEL3lTrDwTXTb2csh5wpt/23vvugDO+NPyIE
 BkS1BK8yDFiXZAE6v0JuLj7FBI7nQ1qncdesm7BdZZg4c+wlA6uPPISk0
 2kqOPFwPRqPHqxUSM6U7HsJOiaeCd+EOnlCkvLG/SnjPkLr43PjtcXHhj w==;
X-CSE-ConnectionGUID: xb+Zn481Q3Kyj9/H6ndOkA==
X-CSE-MsgGUID: mR3i6INpSNy1//muCyRyHg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5705977"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5705977"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:50:51 -0800
X-CSE-ConnectionGUID: G9ncfBy1SLy9vVFm8EkdKQ==
X-CSE-MsgGUID: QkB78/H1RJeiy4n7oSnHiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15149947"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:50:50 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:50:50 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:50:50 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.43) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:50:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gieCY4fWKyk6vOy+MXNxnh/L+mTjTpsAgN5AYeohHyxibWHGCLh38I9qb9GlCpQkxZ+5W3laqYZd7ugd77lLg4gfP/P4g/RE68yNDehgyNv1l4A/n97a2WD0z2Zblz1XOCY3k0uNEhCkqO5azDLgGmkQ/PtnK2xzrgNeYDTefBn486Grm/8mb12AU6W7XKdYtnQp+9Bf+59ciQ7w/qM46em4GtsCeaAOd6cNKX8UkOy37dLC9MAiAgEXF8y51RIHqzn5W2sT+x/Z9zYMjZ/Bay/+71VL9qR2iwgOvYE3CNM0zaHzSp8cr9AWs/PTyAX+T5hp4CCXwR9uwRMCdNynQQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KzeacjZu3ErXgZp+OVAnESDnX3DQZlgNM7R7vDD39ww=;
 b=JKYyvlLERfeGS9wmSFsEOVI4+R2FPpsJQ9Flw/UCD4VjJBbPik1tozO5yjl27pfRdOBL3RdXZrUTK6Lhw4Bckl7PrdpBggF4miYQrSgs/XCzn3xbSff9ReLojgnty+Rw5xa8VuhzKi6WmXjG1jXkPNyysViQ95FvNcJ/3Q6ZGBtCCF+ZpPaqN4b5135D0YaVDeu2q5gfEaig4x1R6UXiHgMpQl3OH9Lf++Ns/hibm8JIYwuzxHg7ybIK97xWmyMqIEu0wshCBytoK+/4tdcbtW3J7SvGBnaW18pQ2wyY8rKsjdWkEgrOFTybNIyjMEcELyI62IKPFHHWpC6bVQAx6w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DS0PR11MB7357.namprd11.prod.outlook.com
 (2603:10b6:8:136::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:50:45 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:50:45 +0000
Message-ID: <75cf9ea4-5bb4-458c-ada7-bf957f86ae7a@intel.com>
Date: Tue, 8 Dec 2026 15:20:36 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 13/18] drm/i915/vrr: Split out setting the guardband
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-14-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-14-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0P287CA0014.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:d9::16) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DS0PR11MB7357:EE_
X-MS-Office365-Filtering-Correlation-Id: 3f6febf5-79ac-4751-bf6a-08df5510ba94
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026140227099003|261022105027099003|261009223027099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: oqjumYtPWc8JNybDU8r6UxE1FWjmuwmQSUWpIeEpicRCX+lt5C5RuIMHdGl75Z08cobsxd/DlT23R5BImKe20E6bWqptJqhnlOjW6Ee7Dt3zAc0pSof5+jAbaLStl+SlXn8JnLCrNwLRRCl0Bp+sy7xFO+ED7GY4gDsBjTKUBr23WctE4P7RBqx/G9/j9Mlk+LIRXfAxUnsRc132fdT0oGd6BAC7tYz8b0O6R6OQ6BmzMvliH0ts4Ef8KHX51lK54sdzMOAL0Lvy3nY5nOS5GDril+NRhV/23l2ZN1PelwAbDWDIb6/xYxR4jjAJvkNohJKu9eKXzxIysQbHcPJItaEAnt7/wQHa1IRbuJhSisrhPaXBhOW92JBII/g2+oQw3ouKhdFMLykWMHvCbu/+Kk2ykL5boqGFJdo1E+XNBqjCCRxJbCI9k9TASX7NxhH2pgUGm+PHnT6PX9bBMWHCDuFHGaTsRMbBa7EeKYZNf+mlJoKZXvRrOdOwkuAw2f/24AiRYVHgmtGq9dXMU5gtOELLfk5sLhuHSXQPC9565gPgGqDmnwP1ugA4OXfZJZQ7YN7rKpjFLP++w36zUEbNCpeFSAhGdofN+y0E8xAzOf4pev4TE6KQPcgIBPnWwmPpFzxOamKHH/PATS5qF/QVXUnWMznthVMhGxavBqT07lY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026140227099003)(261022105027099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dkI4QjBTMTBsVml1eGQ4TFo3M3hLbFpGb3V6RVRQcFo3Z1RDVFFiL1NSYmZU?=
 =?utf-8?B?WmhnbjBBRXNNcWtEVnZhMnlRR0dPMStTR0xGQVFtTmRyWjFtUmxmWWNRaE0z?=
 =?utf-8?B?bEFXMEF4MnVhYVlxZDEveFFqQVZheHlwOW84SGR1bGszZFI4ZGxZRWlhTWt5?=
 =?utf-8?B?TkduWE40ekZxZktMdHNyb0xYYU5BT1ZpQmdLdlNqL1NBeWYzajljc28rTUp3?=
 =?utf-8?B?UisybWZxczJxZGF3R01idW1OL3ZRL3dkZW9IK2I5SEZSQkJnRWxwRm84cXRn?=
 =?utf-8?B?T0tHMC9wbU5tcU4zd3NocmdKREpXTXJCeXdGMXprWCszeG5kUG5EeXQyZnVj?=
 =?utf-8?B?Sjh0Nkx5cEg0SlhvWlo4M3hJczdNUDlSM1ArRWtmcDVQeXlZR3FWREtGdko0?=
 =?utf-8?B?anZ2NXoxNXg1RGF4aEVnazBCd1RyQyt4dFM2MTJ1K2w1TTdaRkI4L2gzK2ov?=
 =?utf-8?B?TlFCR254aUc1S0x6ZnFaTDlZMXFXVUxWbUNla1dNc1lXdjAxcDJUc3FYZlAz?=
 =?utf-8?B?WlRsSWxHMlNEYkIwSEhWd1p0TGFYSTIwOTlUeGEzd0U4SG5WK2d0cktnOU82?=
 =?utf-8?B?R3dURjNWSGpxaHdGMFQ0cktVeDJWVGVmZU51eEpqV0dwTVk2WG5KdGh5MXg5?=
 =?utf-8?B?SzFGa0VqbSthdWZpZzNNWlVpanZHc2pqNHVYVXU5dmJHVldoZHlZNmFEY2p5?=
 =?utf-8?B?dzJpWWk3QzJyRk1mTmF2QnUySnRRWWhqM0RqeEdQVXUrTjU4ZitzQXlIbUlU?=
 =?utf-8?B?MUpoajVHMVhrQTl5THArQlIyZVZmeFoxTkE3TjAwd3psVG0wMDFZcDY3Z0Vp?=
 =?utf-8?B?RWMwUVh1Y0ZYSktLY3d5aVpVZjNzamhaMzRCRnFXeXhTTEpMKzlEd3JvL3Rh?=
 =?utf-8?B?YjIyUU4vV0twUmMyTy9Sa0doa1RVVnVtaHVxYlpocVNFVkRDL09ueDR3WnEv?=
 =?utf-8?B?dVpRVGpDSnpGV3RpMmZVMXVQSGpJbEt5Q0pIRytYSUFUSWx2cEtHcFFjUEdE?=
 =?utf-8?B?L2dpdXRhWjBLcllUMER6QmZjNWJJV1FQM2l0a1BvNndsTjMwaXBRNStabUVC?=
 =?utf-8?B?OHZ2T3Z2YTd4cDhDK3U1dkxVSEFzVUVWNStNWnVveU5ETzFOYUJhdmJjazZl?=
 =?utf-8?B?eHhOWEtnd0gvTU1wTGFyZG0vRzk1ODdzcG96blFVN0JERUJuZW1kck1EQWJL?=
 =?utf-8?B?VjhoOU90L01IWUE5Y2xwY2xCaVdwTE1FbExndHR3V0srN1JxSlVNeUNYVFB5?=
 =?utf-8?B?aS9jUVJGZHR6MlNjSkVjYjBjanhhVVJuT1Rwb3RDNEw5L1A4WmxqSWhGdTJo?=
 =?utf-8?B?SUpZU2JFOGtkSmlGeHlPSzZhWXNoL3o2c0ZqM2YrSWNKNi93Y2hScXI0ODdU?=
 =?utf-8?B?ay9JSXVkNEZ6TVZ2V2FvSERZNVpjaGpmUFNUNVpzTFJTVE96ZGNwQ081c1JK?=
 =?utf-8?B?R2RuRnV6R3JuRGgwMkI3Ym12dCt6bkZXc2p6MWVXdnExVTJrUUpyUzA4eUNT?=
 =?utf-8?B?bThBWHBZUTkzbnFrUjBMU1lmT3pHQm1DSlIwSEJ3Q2NMa3JKVWFMKzVLeGov?=
 =?utf-8?B?K05ud1JoY09rbFhlNkJ5a2FiQk01c0VOc2RFMm03aWpuYzBuRjR6NmdidnFh?=
 =?utf-8?B?cVBYZHZpRUZhaFh5aE5wTks2eUhIMythK2pSNmxxNXN5S2xSbUJBRFBvRi9H?=
 =?utf-8?B?d3BPYkhYaFlHQXlEd0p3SXh1cWs2YlNNK3Y5bzVKdU1EdFNJYnhGaWZJRDNi?=
 =?utf-8?B?S2QycDEvOXpWK2JobWRteENuQ0Via1lsbWR4aUtZcEd5dE9ORTFwQVo3T25U?=
 =?utf-8?B?SU5sdS9wOTZWeG0ra3VveStzSzBsbm90dFpjbkxxOU1zaDdscFhNZkxmSE9K?=
 =?utf-8?B?RzlBaXJuai9DT2FXUVVOUmdIV0MvV2tHRzQyTHF0TFdUWkRGWDRDMWNiOGd2?=
 =?utf-8?B?N1VXQzFNbXFsOUpWZHU2UENpYzZmOTFOTHlScXIzRXBCUUJOaUtYTmo4dUsy?=
 =?utf-8?B?S0ZxdC80cUlwdTBBdWxIYTQxSkRWSW14dk1oN2RQNCtJSnRxVnVCZTlteXp0?=
 =?utf-8?B?OEp6MG82NkZxTnpFYTdJWkVSbXdPVUQwV01LaWhjU2c4d1pJRGpEYy9Kcnl2?=
 =?utf-8?B?NjE4cGVlUVE0V0ErRXFBUG4vYlFDWTRNL3Jzd0xrb0NWalJvWGxmT3ZacXNj?=
 =?utf-8?B?MmZuYkF0a0F6Ri9leTBGLzlGd2ZoTVJSYWFMLzNJdTBRZ1dXWHFsdVJ5bHZt?=
 =?utf-8?B?MWZZMDI4SXEyaWQ4UXh0R1dNZGRXRjBQbEFWSkUvOTJiek5BWkYvN1pZejl6?=
 =?utf-8?B?NUJNMmJ4MVN5V084WWtpT1pLSzNveitDaEVybG4wZURQNEhlMm1DcW5ta1Nr?=
 =?utf-8?Q?BhZjrDPcZ+za4mK4=3D?=
X-Exchange-RoutingPolicyChecked: mix9c94tjtBMu506ESDB/D7xbBEuJdzompYhndIhhZDA4rF1sRl6Y5+IzeCTl71gAY9Dv9sdrN2IWOkR1UZMrN2mGSk3ny2lZcINrtl/7QomHEfhRjiibLpAzFY3DPg0E5Xaae3m2/km3ivSA26KfGMBQmswY88+PQa2KotuV7lIKjsFcG0CHN4ZH/zmSkXJvOfA9FGYKyaDxXTwwLzRkoXxQhOudz5yN/J/XkMlTT2ZElugAveM7QFx02Rlx5yM7uSipVayodfGO6rhxFL/VI0MzKPgQbmZVbgTFN/Kg5rgSMu9OjYyoQANPZytBhF0axYQl5M9WVdWV9EIaUjuyg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3f6febf5-79ac-4751-bf6a-08df5510ba94
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:50:45.1238 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Xrdnc6iLaeh++UdLUpxosVZY7v2v7U2U5liaejpBD8uRwG1uvgl4b38JVPWgCwDrVVlUsRoD+P6vAo2m10hA+BSN+nQhNf4AmzEGwAvfLdw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7357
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
> Move setting the VRR guardband, and the vblank start and pipeline
> full derived from it, out of intel_vrr_compute_guardband() into a
> new intel_vrr_set_guardband(). Pipelock is going to use it to raise
> the guardband of a tile to match the other tiles in its group.
>
> No functional change.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
> v1 -> v2:
> - Rename intel_vrr_guardband_val() to intel_vrr_set_guardband() (Jani)
>
>   drivers/gpu/drm/i915/display/intel_vrr.c | 30 +++++++++++++++---------
>   drivers/gpu/drm/i915/display/intel_vrr.h |  1 +
>   2 files changed, 20 insertions(+), 11 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
> index 47603c141298..3362c62fb107 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -620,22 +620,13 @@ static bool intel_vrr_use_optimized_guardband(const struct intel_crtc_state *crt
>   	return true;
>   }
>   
> -void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state)
> +void intel_vrr_set_guardband(struct intel_crtc_state *crtc_state, int guardband)
>   {
>   	struct intel_display *display = to_intel_display(crtc_state);
>   	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
>   	struct drm_display_mode *pipe_mode = &crtc_state->hw.pipe_mode;
> -	int guardband;
>   
> -	if (!intel_vrr_possible(crtc_state))
> -		return;
> -
> -	if (intel_vrr_use_optimized_guardband(crtc_state))
> -		guardband = intel_vrr_compute_optimized_guardband(crtc_state);
> -	else
> -		guardband = crtc_state->vrr.vmin - adjusted_mode->crtc_vdisplay;
> -
> -	crtc_state->vrr.guardband = min(guardband, intel_vrr_max_guardband(crtc_state));
> +	crtc_state->vrr.guardband = guardband;
>   
>   	if (intel_vrr_always_use_vrr_tg(display)) {
>   		adjusted_mode->crtc_vblank_start  =
> @@ -654,6 +645,23 @@ void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state)
>   							     crtc_state->vrr.guardband);
>   }
>   
> +void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state)
> +{
> +	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
> +	int guardband;
> +
> +	if (!intel_vrr_possible(crtc_state))
> +		return;
> +
> +	if (intel_vrr_use_optimized_guardband(crtc_state))
> +		guardband = intel_vrr_compute_optimized_guardband(crtc_state);
> +	else
> +		guardband = crtc_state->vrr.vmin - adjusted_mode->crtc_vdisplay;
> +
> +	intel_vrr_set_guardband(crtc_state,
> +				min(guardband, intel_vrr_max_guardband(crtc_state)));
> +}
> +
>   static u32 trans_vrr_ctl(const struct intel_crtc_state *crtc_state)
>   {
>   	struct intel_display *display = to_intel_display(crtc_state);
> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.h b/drivers/gpu/drm/i915/display/intel_vrr.h
> index 19c7990be1b2..5fd39969647a 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.h
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.h
> @@ -24,6 +24,7 @@ void intel_vrr_check_modeset(struct intel_atomic_state *state);
>   void intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
>   			      struct drm_connector_state *conn_state);
>   void intel_vrr_compute_guardband(struct intel_crtc_state *crtc_state);
> +void intel_vrr_set_guardband(struct intel_crtc_state *crtc_state, int guardband);
>   void intel_vrr_set_transcoder_timings(const struct intel_crtc_state *crtc_state);
>   void intel_vrr_enable(const struct intel_crtc_state *crtc_state);
>   void intel_vrr_send_push(struct intel_dsb *dsb,
