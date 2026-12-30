Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 039D2606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 05:55:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dUkK1mWp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5363010E008;
	Wed, 30 Dec 2026 05:55:48 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0726A10E008
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 05:55:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798610142; x=1830146142;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=YY3jxA5OKU/D9j5217NNnQiT+xF7z+Tw4slF4PMS6/k=;
 b=dUkK1mWpal8sVEs2m6B/YqKAFgWfRldJugaOGPQHMAy43iXhLsOAhEVk
 Wbz+4Voe4Y2t+ml4kR9VPQltLEh4MElnSxA+gpP2dh4Q0j0fYv9UKyErw
 cJ63VPsUfbwfkG7K4jIDsPpcja+2Zec7bN7pV3Kc6V+Z2PeAYzelFMVOe
 drlQE3tlBZaygweo8fKzyRhqH5HXueu4C3SGeiH964+if9Q7b6frAFtY3
 r2l9sCRi1vgaX2TVay+dEkg59KuaP2Og7qrWOIvim8TzQamcVydvGKfH9
 9rGq7sFl3rn2gxV65Pexlbr5IeiaUxaYeO8hd+Huv8cJ4cu9JxzYkm+rK Q==;
X-CSE-ConnectionGUID: 0EtpVF1FTZi1TMk+ufGwpg==
X-CSE-MsgGUID: zE80D5gnRPS1NFLLASPlyQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7599966"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7599966"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 21:55:42 -0800
X-CSE-ConnectionGUID: lQOYt0AJQf2ltxYrvQ+oDQ==
X-CSE-MsgGUID: +VoG038vRPCMreVrsq6vIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="20467371"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 21:55:41 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 21:55:40 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 21:55:40 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.59) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 21:55:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N2yJgRXPApVOqKvXRmsuEyJrFbu8NMB8pH30jDQZVFhGk2Z90MwwtUYYlMyJuzg/DP8EO31WsiUPExVpb2exQNO6sqHlI4mkrmm56oTAE/utH+nVEJSXpl7rzD/EH3XqRxKm/GHaOZ3bmA95ExwLWhdBG8ioWPc17Niczze0Yyd0aSPf5A+tcWBLh7swjWH+GSVRzf39A69p6f7J0hAe0LDbeNvqafsGoT2Og3tQVZGTLO8sDuO23O3VejRd+bN0sPoUDnrKO84Q9nOp3SgYbF4j1g6m79pUsM/yl04agj+53eQof1yQU5AzXdHmoUBEiQweLZa5vgDbulo+xkrreg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YY3jxA5OKU/D9j5217NNnQiT+xF7z+Tw4slF4PMS6/k=;
 b=lVLIqoAU0JQGM9RFbjllxHZcENl89QZbuTokEiG2SDKQakMRPvOS+u9dstJJAw08hu1DhrYQ393k3mnE5kP3c1Oh6fkxxx50l4E5OsH2JbMMa6TkH9pi4QXjerKWBTpJS+99OVm37tK44V2hGSGu3MpmEkfH4i8kHSg3IvbRsoQm9p38WqCluqmlzyE1DHAj2rGDT/zvlQvKn2GsgJYYssvh3Pp43QeuPsQB1u6ZUJcGacWk1ajcigPx46/SSsw2zR46l+CH98nBBz7trGqmTlT0cqocrJgb+7Hx5WiY9BxqzhOPqO8Fbt3iUzzpd0SSkxOcXUDJ5xeAXjcCV2gBrA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CY5PR11MB6463.namprd11.prod.outlook.com (2603:10b6:930:31::7)
 by CY8PR11MB7898.namprd11.prod.outlook.com (2603:10b6:930:7b::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 05:55:35 +0000
Received: from CY5PR11MB6463.namprd11.prod.outlook.com
 ([fe80::a436:8f7d:41f2:329]) by CY5PR11MB6463.namprd11.prod.outlook.com
 ([fe80::a436:8f7d:41f2:329%4]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 05:55:35 +0000
Message-ID: <c855ff30-7083-4b61-93d3-de8de44ea4bc@intel.com>
Date: Wed, 30 Dec 2026 11:25:28 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3 04/11] drm/xe/vf: Query and register VF GuC log buffer
To: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-17-satyanarayana.k.v.p@intel.com>
 <c02a5dfb-c5ee-4c1f-935d-b84d641e733b@intel.com>
Content-Language: en-US
From: "K V P, Satyanarayana" <satyanarayana.k.v.p@intel.com>
In-Reply-To: <c02a5dfb-c5ee-4c1f-935d-b84d641e733b@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0296.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21b::7) To CY5PR11MB6463.namprd11.prod.outlook.com
 (2603:10b6:930:31::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CY5PR11MB6463:EE_|CY8PR11MB7898:EE_
X-MS-Office365-Filtering-Correlation-Id: c70acbbc-3eb0-44f4-122f-08df66398574
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|23010399003|1800799024|4143699003|56012099006|11063799006|261009223027099003|6133799003|22082099003|18002099003|261022105027099003|261022115727099003|261022075727099003|261102123227099003|261028144727099003|261026140227099003|261026121527099003|261021121427099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: 9xYtPJtiShBfN7tU/L/BA1XyvAJCb7oJ5o1+hqEtEQno/VM/5VQ7r8hkKnFagnEKq6bS4BHuZeuk9z3dQCm/kNnjy5qS21F7pXWyeGPV81F6p5OjBEvV7Qf0jbzQ/uyUiIIg22cDGvmLKTg1GlD7pRFhRDmpmz4d6LbDZPJFessHatUkWmTLwqR8ygX1cHjSYlqjD7vqxrB5x8KxkOCwqCwGocqSDzIS4H/mxaQo216Jvz+18d0RoqjJp6KoCAMFi52SxRS5fevof5rOEnhgeJ4pD49Vl93p1FSuy/eRgY4fRmRjOkUNuqDn5zHlFv+DYUxE6e5xZjKUp7yDgkBI13MCuIdhb17ocS5pcBvEXZ1Qg/hwcYZ6VNDE/x6YOPJXmhnB9WafTwvEtgmZvKfbWZ+1GHfx9n4EKanloMZiZ4P7dsJIDuwBQpfvTCx6ublm5I9Mn2ZDrxtkEOrNmVTiaretQ3CrLpQk5F7VExBV+fXzq4A03WOBJV/l0hiTgw1qEzb6jAvAd+nJphuaVPWtNuY4TQgS4zG4du8m86SnkSE9mXhynfzpYAGcda0ahm6YpyNRTZaAalie88BgfOZAvzU8633b7brYrBB0mnyEZ9n8bL3RWoR70vzRxw/bVM7oBIRDofK1J+id5ww3mX9w6uzsmwkMSZ1dwu9BMNqYCyY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY5PR11MB6463.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(23010399003)(1800799024)(4143699003)(56012099006)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261022115727099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021121427099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bW5ORlp5cFpDcldVcDJZNnJtR0YwOXh6dUt5WTNoS1RwNk1pRGpyRGVqNHJt?=
 =?utf-8?B?c3Zpc3E2Ky8vWVlWWE1SSVdPZ1F2N1dKZldQWm01czZFSWJ1TmVRUkhUUHVK?=
 =?utf-8?B?c055enRoZU5kcXBTY1VrYUJSc1hrWjBWUUxqcXlNRVI3QUc5ZnU1ZFE0enB4?=
 =?utf-8?B?a3ZVV216VVVWeEVVVFdiSFNpMHNCK2gvRWZRaENUY1ZSYUQvblRTMXJsTTU1?=
 =?utf-8?B?dHV5Nnp4MFYzUG5NdkV1WEZ3QzEyM2NtUDE5Y0t2SWlKSHBzK3RuNW9xV283?=
 =?utf-8?B?czJBYlZTVU5QRjNIMW9nTW9NdWZ3cXExRUZoOGwvc0lJYXl0cUtlTWdTL2da?=
 =?utf-8?B?QllJa2RZSkNyUUVYbld3aFNOalZWV2dHbDBNSFNkdmJFY1J3d0IyY1NReTBT?=
 =?utf-8?B?MFRPc0NxZnN0Q1hCeTgvcHNMcmkrb2lWdkFWM1BUdTJMb1g3aDhJbnNkR3J6?=
 =?utf-8?B?Y3pkNG1TMXhONlBBVkZYNHo2VnFLQUZtWXhYTjRLUnZxTElvMXFRZ3F2dC9q?=
 =?utf-8?B?M0NGb3dUeGJvSHRDMm83cTVaRVl1VFBoYTkzanUrK1FhTlNxOVBsbW15OXNw?=
 =?utf-8?B?OEdNbGlVMDJkNmNFZldsVE9odkpsTDNyamp2YXJjUTBBOGJtV1dpdXFyM2ND?=
 =?utf-8?B?a2xXc3BpRXkvL0dsQkJTRFJXSmd4Vi9CWDNpOWl6dGgrSDN1ZGhVS1pLUnMv?=
 =?utf-8?B?WDkzSVdKWnNobnRlNlcwZjh5RmdsenlvRjR4ZFNwOENQcnI3Y24vakE3eDgv?=
 =?utf-8?B?bGIvM3V5QWpsZFZPenFVM3hQWUpTKzkxdVlXQzBCL08zWlc4ZHhUVHp0T1RY?=
 =?utf-8?B?TURjSjdUbUwyQnRBTFdBbkJyYUJnT05yQnBLMDhaY1pVV255Z0lQZi91amhl?=
 =?utf-8?B?Qy9RUEdVMTk1N2dOU3JhMnA5blhmOEtFdzhnY3FUNGsxTVhYekNSNVNwYm5V?=
 =?utf-8?B?dHNVc0dBSStWYTdwb2lsd1dXRHkvUVhFcVZkMlh0QjdhaElDeUVjNHNWb2Vs?=
 =?utf-8?B?eHhkNU5hVDlGUnhLVlNEbGp5U0x3NkJTbE5EdVpjc3BaOGRkZDFEdEFwdVpv?=
 =?utf-8?B?ckdKSjZidlhhaC8zVVV0anRmSkZHcnVCWEJzODFDc25MWlF4MXkxbHhId0dh?=
 =?utf-8?B?a3N5K1VtR2lML2tXMTltek9zZnAxY25sZG1CM3lvdFYxVHlhWm5MdkVnK3RO?=
 =?utf-8?B?RVJzMkxialQ1azNseWIzSzBIeFVWSmVyVmhuTTd1T25GUU5HeTNvdHNnTWl6?=
 =?utf-8?B?YVdUQWVONHUrazJ5azdHb1BtUnp0NGx4VnByRjVNZG44QlJKdkN1N0d3cEhZ?=
 =?utf-8?B?d0dhb1RjRFdyeVlJV0N3Q2NwSmhDWlFJMDFxSjV2UG9JalYydzZXQUs0Vmln?=
 =?utf-8?B?QTVRaUtQb2lka3ZmR3diTEFEOTN1dmRacWtNOEFVOTlGTmlsZVArR1c3aGJp?=
 =?utf-8?B?L1BKQm9TUTBnNW5WZE9PT3AvNk53amVrNlNMblhydnltOXY1UVRkZnlBUnhS?=
 =?utf-8?B?dWJtck1SNUxxV0tHOUd1Vit6T21mb2s0MlFHT0FDaWZaY2w1R202UWxtTFZr?=
 =?utf-8?B?bnF3SXdYeUd3a3BGYlJudk5nUmdSc1NxYWY5SitBK3hQNTFCWHJVMzc4TkNm?=
 =?utf-8?B?dzhVK1Aza2FBa1FrZUtPVzNGR05BQjk1RUh0TlUwVEV2Sk4yU05NWVlyZGsz?=
 =?utf-8?B?QlhYbGt2SnVUMkNRNjFLTWNLY1dGeWhMaGkwbjVrR29lSWtOVi9xZUc1MFRo?=
 =?utf-8?B?MUxYcVZIZ05RYng0ZDNFWlB2MVJHTHU4NFhQRnJaaVdMOWxyc2lsMGovSGY1?=
 =?utf-8?B?TTMzZG5pblNEUm80UnlDV0Zvcmg4UFIvSGdGbnBTOGRLVFBMN1laQUJMNWc0?=
 =?utf-8?B?ak1pcDdPaHUrT011MktDS1Rkcy9xbzJrWWVLTlBObWpQOXV1REprN0Zjeit0?=
 =?utf-8?B?Z0RYbDVjak1iV3AzMlJ6SnBaSDFVK24yUGM4QzlETzRXYlVUYUhKSzRuelRS?=
 =?utf-8?B?NTVFNHpTMTBxRmE4MDJUMDlPczR3cEFhSVpqSTdiR1RzNHNVckVlSTJQTHlI?=
 =?utf-8?B?TEcraUJVdTFXRW91SGpzNElmVkxjQTFzTUFiREFraVpEd2xRa2ZZbVVxMUtv?=
 =?utf-8?B?cE9DenJnSThyM2tsTFV0enBlNmlrYVNXSkFlOGx5a1NUK2I2T293M05lS1BW?=
 =?utf-8?B?VGR6Z3krd2FlT2FiZmtITVUzdG15WUIxYXJ5cUZYSzcrU3RjbThZcmlQREt0?=
 =?utf-8?B?MUJxRHRSOERvUjZhV3d0Yk9nSGI3bXlJY3ZuUDJ2Snh0NEZrMFRrT3JlVitw?=
 =?utf-8?B?UWwyUklIZ0dUaHNiWWRobUlqV2FNcXJnZE5nY0xadVlHb1RMMkYxVGNGL1kw?=
 =?utf-8?Q?iwFd+yJpWmzhYdLE=3D?=
X-Exchange-RoutingPolicyChecked: bDSej+dMjfUQNCDQbniUULhxahaajrjH6uHRLV3FvoWwqmBaBCcFrIfVpKTp+kreTr6teVSaI4jA1d6E2WVuQ+GyNCK6/E/dJC7D3Gwvxa1qUWeaVWBwSPrwrv828l3/nVSh7IHAQ3NoMIYgIcEVnhlOG6RHRJ9Q1mNdX4nkMJ57v0rayeGpaFqqmpSRhS5kzAEK/7cwS690DsjxO2lPY17KrIy862YRlfyxJAz4gqTOOdrFyU/Fo+eY4pF1LTapydLzcyKSLtbnjoBvM8T1EcdatTl622uWJogY4jjNqVY9WKodkIhCCN06cGxtk1YP/JEgmqKwaP2MpNH+M3ilRQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: c70acbbc-3eb0-44f4-122f-08df66398574
X-MS-Exchange-CrossTenant-AuthSource: CY5PR11MB6463.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 05:55:35.2849 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FkPcS9PqDgQ3UijeK1bfkLeNtqMEoP8HTCy/PkpRp0fkJHGhw8N95sccTNA8fTC9/bHXxZcI39Txk4+iMkpnLS4sNmK+b5w4Bplt1qkjqw4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7898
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 30-Dec-26 6:21 AM, Ceraolo Spurio, Daniele wrote:
>
>
> On 12/29/2026 3:27 AM, Satyanarayana K V P wrote:
>> Query size of VF Guc log buffer to be allocated from GuC during VF
>> initialization and allocate buffer for the same. A zero size
>> indicates that the PF did not enable the feature and so skip
>> allocation. Register the BO with GuC if allocated.
>>
>> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
>> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
>> Cc: Michał Winiarski <michal.winiarski@intel.com>
>> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>> ---
>> V2 -> V3:
>> - Made the debug print as xe_gt_dbg (Daniele).
>> - Squash "Enable VF debug logging only on supported GUC versions" into
>> this commit (Daniele).
>> - Updated xe_guc_log_vf_enabled() function (Sashiko).
>> - Registered guc log buffer after VF migration (Sashiko).
>>
>> V1 -> V2:
>> - Merge Query and register of VF GuC log into one commit, separating
>> debug capture log registration.
>> ---
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf.c | 79 +++++++++++++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf.h |  4 ++
>>   drivers/gpu/drm/xe/xe_guc.c         | 25 +++++++--
>>   drivers/gpu/drm/xe/xe_guc_log.c     | 67 +++++++++++++++++++++++-
>>   drivers/gpu/drm/xe/xe_guc_log.h     |  4 ++
>>   drivers/gpu/drm/xe/xe_uc.c          |  5 ++
>>   6 files changed, 179 insertions(+), 5 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c 
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
>> index f28af714e784..8a202845441e 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
>> @@ -19,6 +19,7 @@
>>   #include "regs/xe_gt_regs.h"
>>     #include "xe_assert.h"
>> +#include "xe_bo.h"
>>   #include "xe_device.h"
>>   #include "xe_ggtt.h"
>>   #include "xe_gt.h"
>> @@ -27,6 +28,7 @@
>>   #include "xe_gt_sriov_vf_types.h"
>>   #include "xe_guc.h"
>>   #include "xe_guc_ct.h"
>> +#include "xe_guc_log.h"
>>   #include "xe_guc_hxg_helpers.h"
>>   #include "xe_guc_relay.h"
>>   #include "xe_guc_submit.h"
>> @@ -1412,6 +1414,29 @@ static int vf_post_migration_fixups(struct 
>> xe_gt *gt)
>>       return 0;
>>   }
>>   +static int vf_post_migration_debug_logs(struct xe_gt *gt)
>> +{
>> +    struct xe_guc_log *log = &gt->uc.guc.log;
>> +    int err;
>> +
>> +    if (!log->bo)
>> +        return 0;
>> +
>> +    /*
>> +     * We do not need to worry about xe_guc_log_size(log) == 0 or
>> +     * xe_guc_log_size(log) != xe_bo_size(log->bo), as this is a 
>> mismatch
>> +     * of GuC configuration and GuC fails with 
>> INCOMPATIBLE_VF_IMAGE_CONFIG
>> +     * error during migration.
>> +     * So, we can just proceed with BO registration at this step.
>> +     */
>> +
>> +    err = xe_guc_log_vf_register(log);
>> +    if (err)
>> +        xe_gt_err(gt, "Failed to register VF GuC log buffer\n");
>> +
>> +    return err;
>> +}
>> +
>>   static void vf_post_migration_rearm(struct xe_gt *gt)
>>   {
>>       VF_MIGRATION_INJECT_WAIT(gt, RESTART_JOBS);
>> @@ -1527,6 +1552,7 @@ static void vf_post_migration_recovery(struct 
>> xe_gt *gt)
>>       }
>>         vf_post_migration_kickstart(gt);
>> +    vf_post_migration_debug_logs(gt);
>>         xe_gt_sriov_notice(gt, "migration recovery ended\n");
>>       return;
>> @@ -1694,3 +1720,56 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct 
>> xe_gt *gt)
>>         return 
>> atomic_read(&gt->sriov.vf.migration.fixups_complete_count);
>>   }
>> +
>> +/**
>> + * xe_gt_sriov_vf_debug_log_supported - Check if debug logging is 
>> supported for VF
>> + * @gt: the &xe_gt instance to check
>> + *
>> + * VF debug log support is available starting from GuC compatible 
>> version 1.48.0.
>> + *
>> + * Return: true if debug logging is supported, false otherwise.
>> + */
>> +bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt)
>> +{
>> +    struct xe_uc_fw_version guc_version;
>> +
>> +    xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>> +
>> +    xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
>> +    return MAKE_GUC_VER_STRUCT(guc_version) >= MAKE_GUC_VER(1, 48, 0);
>> +}
>> +
>> +/**
>> + * xe_gt_sriov_vf_guc_log_buff_size() - Get the size of the GuC log 
>> buffer.
>> + * @gt: the &xe_gt
>> + * @size: the &size of the GuC log buffer
>
> @size is actually a return variable, so maybe reword this to "pointer 
> to a variable to store the size of the GuC log buffer" or something 
> like that. Sorry for missing this in the previous rev.
Will do in the next revision.
>
>> + *
>> + * With size is zero means either it is not supported or not enabled 
>> by PF.
>> + *
>> + * Return: 0 on success, or a negative error code on failure.
>> + */
>> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size)
>> +{
>> +    int key = GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY;
>> +
>> +    if (!xe_gt_sriov_vf_debug_log_supported(gt)) {
>> +        *size = 0;
>> +        return 0;
>> +    }
>> +
>> +    return guc_action_query_single_klv32(&gt->uc.guc, key, size);
>> +}
>> +
>> +/**
>> + * xe_gt_sriov_vf_register_guc_log_buff() - Register GuC log buffer 
>> for VF
>> + * @gt: the &xe_gt
>> + * @addr: the address of the GuC log buffer
>> + *
>> + * Return: 0 on success, or a negative error code on failure.
>> + */
>> +int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr)
>> +{
>> +    return xe_guc_self_cfg64(&gt->uc.guc,
>> +                 GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY,
>> +                 addr);
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h 
>> b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
>> index 89226420884a..f055f6d3d953 100644
>> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
>> @@ -44,4 +44,8 @@ int xe_gt_sriov_vf_print_version(struct xe_gt *gt, 
>> struct drm_printer *p);
>>   int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
>>   int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
>>   +bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
>> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
>> +int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
>> +
>>   #endif
>> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
>> index 0c90b5b8a985..83a3c761eaff 100644
>> --- a/drivers/gpu/drm/xe/xe_guc.c
>> +++ b/drivers/gpu/drm/xe/xe_guc.c
>> @@ -797,6 +797,26 @@ int xe_guc_init_noalloc(struct xe_guc *guc)
>>       return ret;
>>   }
>>   +static int xe_guc_init_vf(struct xe_guc *guc)
>> +{
>> +    struct xe_device *xe = guc_to_xe(guc);
>> +    int ret;
>> +
>> +    xe_gt_assert(guc_to_gt(guc), IS_SRIOV_VF(xe));
>> +
>> +    ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, guc);
>> +    if (ret)
>> +        goto out;
>> +
>> +    ret = xe_guc_ct_init(&guc->ct);
>> +    if (ret)
>> +        goto out;
>> +
>> +    ret = xe_guc_log_init(&guc->log);
>
> You haven't replied to my comment in the previous rev about having the 
> call to xe_guc_log_init be in the common section of xe_guc_init() 
> (because guc_action_query_single_klv32 goes through mmio and therefore 
> shouldn't require the CT to be enabled), right before the IS_SRIOV_VF 
> check. Any issue with going that way?
>
> Daniele

We are creating BOs for guc log and error capture. While freeing these 
BOs, GGTT invalidate happens. So, we need to make sure that session with 
GuC is alive for invalidation to happen.

The vf_guc_fini_hw() function sends soft reset to Guc and I want to make 
sure that this happens at the end while releasing driver.

I need to add two if conditions to do this (one 
for devm_add_action_or_reset() and another one for  
xe_guc_ct_init(&guc->ct) and return from there. So, I have moved 
necessary items to a helper function which is a clean solution.

>> +out:
>> +    return ret;
>> +}
>> +
>>   int xe_guc_init(struct xe_guc *guc)
>>   {
>>       struct xe_device *xe = guc_to_xe(guc);
>> @@ -828,13 +848,10 @@ int xe_guc_init(struct xe_guc *guc)
>>       }
>>         if (IS_SRIOV_VF(xe)) {
>> -        ret = devm_add_action_or_reset(xe->drm.dev, vf_guc_fini_hw, 
>> guc);
>> +        ret = xe_guc_init_vf(guc);
>>           if (ret)
>>               goto out;
>>   -        ret = xe_guc_ct_init(&guc->ct);
>> -        if (ret)
>> -            goto out;
>>           return 0;
>>       }
>>   diff --git a/drivers/gpu/drm/xe/xe_guc_log.c 
>> b/drivers/gpu/drm/xe/xe_guc_log.c
>> index 2e384befcc62..8bff2db9380e 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_log.c
>> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
>> @@ -21,6 +21,7 @@
>>   #include "xe_devcoredump.h"
>>   #include "xe_force_wake.h"
>>   #include "xe_gt_printk.h"
>> +#include "xe_gt_sriov_printk.h"
>>   #include "xe_gt_types.h"
>>   #include "xe_guc.h"
>>   #include "xe_map.h"
>> @@ -828,14 +829,59 @@ void xe_guc_log_print_lfd(struct xe_guc_log 
>> *log, struct drm_printer *p)
>>       xe_guc_log_snapshot_free(snapshot);
>>   }
>>   +/**
>> + * xe_guc_log_vf_enabled() - Check if VF GuC log is enabled
>> + * @log: &log
>> + *
>> + * Returns: true if VF GuC log is enabled, false otherwise.
>> + */
>> +bool xe_guc_log_vf_enabled(struct xe_guc_log *log)
>> +{
>> +    struct xe_gt *gt = log_to_gt(log);
>> +
>> +    return IS_SRIOV_VF(gt_to_xe(gt)) && log->bo;
>
> Do we expect this function to be called for non-VF? because otherwise 
> we could make the IS_SRIOV_VF check into an assert.

Will make changes in the next revision.

-Satya.

>
>> +}
>> +
>> +size_t xe_guc_log_size(struct xe_guc_log *log)
>> +{
>> +    struct xe_gt *gt = log_to_gt(log);
>> +    u32 size = GUC_LOG_SIZE;
>> +    char size_str[10];
>> +    int err;
>> +
>> +    if (!IS_SRIOV_VF(gt_to_xe(gt)))
>> +        return size;
>> +
>> +    err = xe_gt_sriov_vf_guc_log_buff_size(gt, &size);
>> +    if (err) {
>> +        xe_gt_err(gt, "Failed to query Guc log size!\n");
>> +        size = 0;
>> +        goto out;
>> +    }
>> +
>> +    if (!size) {
>> +        xe_gt_dbg(gt, "VF GuC log not enabled by PF\n");
>> +        goto out;
>> +    }
>> +
>> +    string_get_size(size, 1, STRING_UNITS_2, size_str, 
>> sizeof(size_str));
>> +    xe_gt_sriov_info(gt, "VF Guc log size is %s\n", size_str);
>> +out:
>> +    return PAGE_ALIGN(size);
>> +}
>> +
>>   int xe_guc_log_init(struct xe_guc_log *log)
>>   {
>>       struct xe_device *xe = log_to_xe(log);
>>       struct xe_gt *gt = log_to_gt(log);
>>       struct xe_tile *tile = gt_to_tile(gt);
>> +    size_t size = xe_guc_log_size(log);
>>       struct xe_bo *bo;
>>   -    bo = xe_managed_bo_create_pin_map(xe, tile, GUC_LOG_SIZE,
>> +    if (!size)
>> +        return 0;
>> +
>> +    bo = xe_managed_bo_create_pin_map(xe, tile, size,
>>                         XE_BO_FLAG_SYSTEM |
>>                         XE_BO_FLAG_GGTT |
>>                         XE_BO_FLAG_GGTT_INVALIDATE |
>> @@ -888,6 +934,25 @@ bool xe_guc_check_log_buf_overflow(struct 
>> xe_guc_log *log, enum guc_log_type typ
>>       return overflow;
>>   }
>>   +/**
>> + * xe_guc_log_vf_register() - Register GuC log buffer of the VF.
>> + * @log: The log object.
>> + *
>> + * Return: 0 on success, or a negative error code on failure.
>> + */
>> +int xe_guc_log_vf_register(struct xe_guc_log *log)
>> +{
>> +    struct xe_gt *gt = log_to_gt(log);
>> +    struct xe_bo *bo = log->bo;
>> +
>> +    xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>> +
>> +    if (!xe_guc_log_vf_enabled(log))
>> +        return 0;
>> +
>> +    return xe_gt_sriov_vf_register_guc_log_buff(gt, 
>> xe_bo_ggtt_addr(bo));
>> +}
>> +
>>   #if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
>>   #include "tests/xe_guc_log_kunit.c"
>>   #endif
>> diff --git a/drivers/gpu/drm/xe/xe_guc_log.h 
>> b/drivers/gpu/drm/xe/xe_guc_log.h
>> index bb6415271e5f..8d3d924b3429 100644
>> --- a/drivers/gpu/drm/xe/xe_guc_log.h
>> +++ b/drivers/gpu/drm/xe/xe_guc_log.h
>> @@ -81,4 +81,8 @@ bool xe_guc_check_log_buf_overflow(struct 
>> xe_guc_log *log,
>>                      enum guc_log_type type,
>>                      unsigned int full_cnt);
>>   +bool xe_guc_log_vf_enabled(struct xe_guc_log *log);
>> +int xe_guc_log_vf_register(struct xe_guc_log *log);
>> +size_t xe_guc_log_size(struct xe_guc_log *log);
>> +
>>   #endif
>> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
>> index ff13f6e6ccb6..9c2c5e5b5252 100644
>> --- a/drivers/gpu/drm/xe/xe_uc.c
>> +++ b/drivers/gpu/drm/xe/xe_uc.c
>> @@ -15,6 +15,7 @@
>>   #include "xe_gt_sriov_vf.h"
>>   #include "xe_guc.h"
>>   #include "xe_guc_ct.h"
>> +#include "xe_guc_log.h"
>>   #include "xe_guc_pc.h"
>>   #include "xe_guc_rc.h"
>>   #include "xe_guc_engine_activity.h"
>> @@ -298,6 +299,10 @@ static int vf_uc_load_hw(struct xe_uc *uc)
>>       if (err)
>>           return err;
>>   +    err = xe_guc_log_vf_register(&uc->guc.log);
>> +    if (err)
>> +        return err;
>> +
>>       return 0;
>>   }
>
