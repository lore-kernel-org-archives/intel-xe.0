Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4003A606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 14:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gbYB3rsV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 05FBB10FF5D;
	Tue, 15 Dec 2026 14:04:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E659C10EBBE;
 Tue, 15 Dec 2026 14:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797343454; x=1828879454;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=CNJ9IOhBS2uEBT+hSOvwRnAHL7ZMJPn86fi6Ox3XQt8=;
 b=gbYB3rsVwUneERbg8v8t8q0G5X8fWG1RLLcGX9lCZJPxTBmaFEFmkmE6
 pFSN07lmr3SJbE/7AfYGP6WaaZqmg3KUPiMiERCoYTUo4xdRlmAW7ilFn
 tQQKfkMncUZIIXFi7B8kagDShyXzBq7TRx6gCl0bCQrupNaYOmN5DZPWC
 oEhlYnvvw+MZUTiaHFnFdFyv8fb56dnPrROv3MK/iOR0ldY3apjew0G5s
 5LOKmtkiaM8Z4eONUN+tuPnju4z1OzXG/2zYWVf0djGzofJbuSaj/BUpZ
 8ApTMRUQLnWEkIdffl3NH33Z3R9OlJAj5yNENHwBR9FhKSnw68F0oNVvq Q==;
X-CSE-ConnectionGUID: 5wF/zYjIT9+nXAy1bxQBNw==
X-CSE-MsgGUID: ALggsSH5ToigTmIPotN56w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="657021"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="657021"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:04:14 -0800
X-CSE-ConnectionGUID: 9GmkNfnhQRiy6vxaYoazug==
X-CSE-MsgGUID: up6WBSI0Tz+gwW4jv5cT8w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18755127"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 06:04:14 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:04:13 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 06:04:13 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.28) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 06:04:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BLinYAAb4Rjc3LNuNwYxb+Tut5NE3C/9BiNQBakrY2+p2jUk6z6AsYKI2+bHozUQnND+vlIw9dw3Qb5e8fnIDApARKjpU8ER/TAc+/3UUUYIntBo21CKmsAAU1MtV/CbyA6u13OTOByk4g1hknsDLPMRtMFvIol8/bBq5Q+uPl97msrpbJgvfQZHS3SrFBp/mbghVg/15KyTco9wOCSm/Ir79/iFMpi1oI0MtiOCCV1znbArl2rSJMneq2RzfBIGrEFSrOAMklmCCjRy1T/+3z3KxbNRLsmU+foPYWzo3duZGnwCUaoqNKwFJkFF4fUe8Oa1v3LACTLwfQfeLdu0Cg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/DaS4n/N29VBMs5Z38bSMTjeluT87CiSAo5qkqtqR9A=;
 b=PoTfdss5L8gn+G3zF8mtC1uE7zaDD8sHg1lEjdGGgFt6rBIW97mY7pGzdAfwGyEk6HhvjCCF0Z/tJd6+DnLvLukGTCYKm8DVHLOhvBygdKzM1acIzAKKaHpn76DkJkNUG4DT2kTXWocAUm+ZMuF5iASQviD7sVvtYpTD4NwW3LKmu+g8k+q7Mua/IyoBMhKH6FC3lrm+bwO9jPXh6HnRwY6DeVROhK2g68/FRh8Rd5F8V3Wt0ojvmmLDGDq/qf16ACtTIasaRcwiST4JSvcobfNEyF9SJW5Sl8BztfBBFXWJ6aSq7mtuWcZf1P8p5G1O9NLW/0N2LTfgt9CTvGIjFg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by DM3PPFE9989E69E.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f5a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 14:04:09 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 14:04:09 +0000
Message-ID: <317df489-3678-42b0-a8e8-b98f1502f217@intel.com>
Date: Tue, 15 Dec 2026 19:34:02 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 00/18] drm/i915/display: Sync tiled displays with
 pipelock
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261215032321.1614255-1-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0212.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1ab::9) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|DM3PPFE9989E69E:EE_
X-MS-Office365-Filtering-Correlation-Id: b631a2f3-dfbe-4988-4261-08df5ab44a1c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|261021123027099003|261021121427099003|261009223027099003|261009221227099003|261102123227099003|261022105027099003|261022075727099003|261026140227099003|261026121527099003|261028144727099003|6133799003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: pZ5m1zKUsLaPhTC1BD9QymurFQPr3+qDxI3MEdZtCKkLyBZRhVx7nVpz03xL9JBgaiRg0QoEsnk8PNCOMyGHlBuYO1TGcSeKfX5CRqCL5vDgsja1J1ZAYNS9SZAiT/F5OEbzxEl5pEktcKkrCkWS127hcIXavxojJkmaRuBLMYX+1aYLXZ59QEwpAAzSmNJfPHLRzY/NPckFbcWNGt/IiXyHGf75QuV5oNCrlRulJQwMWBYF105QdvIz/tLzUMaoooozHzB/QjbOw5gHiVlRPw9EQ8KgpNIfllJ72CUn/oZ/8lHtyrKlhI+iRrVAxVAy+I9N9f4SvCwojQYaRR0unxyQDfBHlHPeLGlgM7PozS2dgZsyh+aA0Cgbd6TrHmkkHOlnpJcorSJcXGgSmAs60yf+Ax1KIdoYwG31P068h9hfjamzP6LtHxveBHwXMe5hq54J7jX/S6reVaQBmz852udAxpghpvISVaCV38RpMAPXqNLyYgAcDd1ecp9vcjXc3H/pE4JKp5ZnOcuAlLMzzN78Xpuafwxasi/zylwtwRvQPTsPhcJ7sD7tMzZlKbDvohun/raOdVkdxTASnTzkmWnusp4RsomSiV7peu4I9N8NOBPpBkHHAtBpvfrxZI93h8zUPcvLcEJ8d5OyLBdsPm7W6cZVYXq8C3jxDT4x38Y=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261021123027099003)(261021121427099003)(261009223027099003)(261009221227099003)(261102123227099003)(261022105027099003)(261022075727099003)(261026140227099003)(261026121527099003)(261028144727099003)(6133799003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZFI4ZGI4WE9KeHRBQW5yUTNvYUNCL21qOVA1c3JMVE5scUtOQVlINGczZVU5?=
 =?utf-8?B?SllqWDVKLzlHenNaVkRSeVNqZlhEY0RVSkZzRW1oNmkzY0l0bngxYVhpRmhM?=
 =?utf-8?B?bnFEU3RjdjBxL3dhd3VFMXBlM3BTV08waTlwT1NmZisvWS9Kb0pUTVhYWVpu?=
 =?utf-8?B?Tk8rdzlDM0FRZTdjaHk1U2hMWmpseHNyVGJOODAvMmxYVlY0b1lLMzR6M2Fi?=
 =?utf-8?B?UmlMNmQ5eDZSRE56WUFHOWlxSGVEOCtvc0dhZ0FucjlRRU1MSlZNNDQ4cjBl?=
 =?utf-8?B?NkVaM25pbE9sZW1sVDVPeTdkRzlhVUxlUy9CZ1FlR2tHeDVqSHFOQ3g0OWZ5?=
 =?utf-8?B?d2p4QjQ4M1Y0Q3g1dTBzYldGRWh6cjZzak1UZ3plWFd5WTlPZkNsc0hWbWE5?=
 =?utf-8?B?VDZnTWJMcEUvN0E5eXRqUXoyT01lVjlZeTl0Uld2OVUrbTBqeThWK3VKNVg5?=
 =?utf-8?B?eXJuZTR4Q2pVRTZtaE9xaFVZcmhTMkVoZy9hTkNLcnRxc29ScGRZMy9jVjZH?=
 =?utf-8?B?dTcvQWxxazJWTC9XcXlJZkQ3RFpEYzgxdjRvc2Y4QWFJNE9oQmxzdkRsQXM5?=
 =?utf-8?B?ekdkQjJxOFBvcWljTXdJYzRNbjFrUUpFblB0THJNZ2ZJb1J1V1o1endOT0tm?=
 =?utf-8?B?Yzd4RjRiZFdGZzdqMkN2OUp4TFNmbzVGUUNOUWprblZ5eFRTbVR4czhYMlZI?=
 =?utf-8?B?Z05MYnNHUVpXSHkxblc4UE9LWGF1M2x4T29ONGZsOGhFdk94VjRlWHNQRWlw?=
 =?utf-8?B?dW91ajR0VXJLTFlnclJ4c0dOY05DOG5wbnRnOGNWTnpyT0hDSkJNaDhadmdP?=
 =?utf-8?B?T0VKTHZrTVoranpSODI4bHRRNm5kTHhWb1hSU01mVWlIZStNNHhkSHQxMHVK?=
 =?utf-8?B?ellNNlpmQ2dhaEQ4MVBrWUxMY0pMN0RCaW03RjZlUTNRSEhrQzg1QmM1QWw2?=
 =?utf-8?B?UGpjc0toREVXOGphcTU1UzZDOGRBY0x2bjVPZllaK1VXRUh5MW8zaXhORjdJ?=
 =?utf-8?B?YjVDUEZlemZUSDgyUGpUU0k5QjlSWVk1Q251K1lzU1UvU0crckpZTGI4VEhD?=
 =?utf-8?B?Vlg5YnljcVdJbzhYeDFGbWRONjZDb1c3RG80eDFZOXNld1B4QTZhTXEySkdE?=
 =?utf-8?B?a0hFNFZTeDlxdGwydDF1SWlyQXFVKzJMNXRvRDJDUVZ3L3BCNkdPc2pJUFl3?=
 =?utf-8?B?bnRGTGxJek15TVRhdkFFYkdvYmczbS9CaHhNQTBYVjdrVjg1RVdpSnB3dkdU?=
 =?utf-8?B?VTU3Tk9uY0xuSGMyS0orcWFRUDJTTnJKekdEWE1nWGhVR2RqVm9YMTN3Q1Iz?=
 =?utf-8?B?MGltQUNqbDdYQWk3WHV2cDhRSFp1RWREbm12WUVNMlcrQVgzNS90ckdhK0JM?=
 =?utf-8?B?QitYbTVDelhnaUw1VHMvSVNXb0RjNDhhTTVwTlA5MWFuUGpQM1MrUWRmSzNp?=
 =?utf-8?B?eWhJVFVmSkxPTy95MDlPTzAvVDhTSmhFcVB1eVp5SktTa0lzck96bzZTV3Fw?=
 =?utf-8?B?NFB0bDArb0RTOUdTVEhpbTRKMEZxSnEwL2JzU1g2M0kwWm1ldmdYTWxZcjk5?=
 =?utf-8?B?UnR0dVpPbGE1YkZIaXJlTFhsOEFOeElkWXV1ZGtPeXJGQUZtTy9aTnE2d05q?=
 =?utf-8?B?eEJZSGwwaHNVT2xLdWdMM2RXNSsxWk5pcG5zVGtyOWNjWEN3bWFDVE1hdExW?=
 =?utf-8?B?VEtMdkZYWG96RkhaOEpSSzZmUVZOQ0lLUFVlYVZBWS9oSnR0dG55WG1qVUZV?=
 =?utf-8?B?V2VFTityUkd0OTY3WCt6ZGI3TGt1b2p4cTdJbzhYODEzYUVrdUxaYXBHVk84?=
 =?utf-8?B?V0hqV1RWNHdFamswRDVweC9ydmhidmJSQitJMjc1ZXVCb01QTlkvOGxyODNm?=
 =?utf-8?B?aThKaFFwL1lnSFphZHlGNU15TkRqUy9FWDA4bE9WYkVQK2FEMGtoRnBxMldi?=
 =?utf-8?B?S3VHbEtzZEZERzhKUUEyRFAyWTRwWnorbVNaUHN6YkgveCtGamNIQmVYamRj?=
 =?utf-8?B?d0RMelJPaGxaVUZFNzBTOC8rOXpXMktDNlk3QWtmaEU1YjJrRWZtWW4vc3V1?=
 =?utf-8?B?NktIRU1ORnlyUG1mcUkwSWFQaGtQY2swUDgwUEVvMW12RW5sZzBDNENrQUdz?=
 =?utf-8?B?OXZ2cHFRZjFQRnUvMWh2TWx5VHVKTkVHbnRSMk93VUc5VDEvdHJCdURVYTQ3?=
 =?utf-8?B?SjVrK25jNjV6NDB6VVZNRWRHYlNRcnQ0Yk5leEVKVGRCOXBUbm9ZOThTUUYz?=
 =?utf-8?B?Wk1YdGhUcm10cmdrQmhyL1VHNEd6WDVSN3VlMnpiSFl5TEFMdGdDYW5MMWRZ?=
 =?utf-8?B?MFRxNWk0UThkN2wvazM3T09FT2VGOTBOSFVWT00zUkJIdHVLU3pFUjJDSlRZ?=
 =?utf-8?Q?A2a0MEgzNOZwSIwU=3D?=
X-Exchange-RoutingPolicyChecked: fYya/HW/3v3EsUdvwHdKgPDUxuVoyBaKiCjjVW5rxSJa+bDJ86K3DhiekSG8QsNXxPwl/Okw1SmA7HHBUmKK4UQhqg0S3LswiNUuwwdx79fxGsAqANHWWnZxQtUazWaTRXQn/rmYDVRfOrm1Jrz4H4VKIAXKD7tO4gN3xycoa0d6bo/vZhCpOm/mBXmlPrRkOMHz9fqjIMjEVvVSURRUbQ+Pz0GA3WvIKM6Sf+ASf92C0atYcPe1SFqOm64bNE3VGwiFnthZhHPlr1AJ+iCqLaO1vqzs1xO+WnhkFtCdrzUHRnLvyPEbnFXgC5tTo7YgTApNe+ZMPFoSw8H4hkQN8g==
X-MS-Exchange-CrossTenant-Network-Message-Id: b631a2f3-dfbe-4988-4261-08df5ab44a1c
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 14:04:09.4725 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: clbPbKWtA7l7oXDU5a1jve6liFZzjG6cIV/dWikAKiMRhTLrb4PuZu/bgvTYB1kN7nlYBZd9FSVUBIVAIiaQ4UkCC4rbfi6/LcJzdQs3gw8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPFE9989E69E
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/15/2026 8:53 AM, Suraj Kandpal wrote:
> Port sync is deprecated from Xe3p onwards and replaced by pipelock, so
> the tiles of a DP tiled display currently run unsynchronized on NVL.
> This series syncs them with pipelock instead.
>
> The port sync topology is reused, renamed to primary/secondary. With
> pipelock the secondary is set up as a local genlock secondary of the
> primary in TRANS_DDI_FUNC_CTL2, the primary is enabled before its
> secondaries, and the DP link is no longer held in idle. The tiles need
> the same PLL, timings and SDPs, SSC, PSR and CMRR are kept off on them,
> and the guardband is raised to the largest one in the group. A link
> training fallback on one tile is applied to all of them, so they stay
> in sync.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Hi Suraj,

The series looks good to me. Just a couple of last things:

- Patch 09: fix Xe3 -> Xe3p in the DOC, which I think got missed from the
   last version.

- Patch 10: the comment above the HAS_PORT_SYNC() check is stale since
   7b308d9d496d ("drm/i915/display: Allow port sync on PTL"), perhaps update
   it to say port sync is defeatured from Xe3p onwards.

- Patch 13: a minor modification of the branch device check, as suggested
   by Sashiko, to use the downstream port type instead of the HDMI sink 
check.


Otherwise LGTM.

For the series:
Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


>
> Suraj Kandpal (18):
>    drm/i915/display: Rename port sync master/slave to primary/secondary
>    drm/i915/display: Add HAS_PIPELOCK()
>    drm/i915/display: Add pipelock bits to TRANS_DDI_FUNC_CTL2
>    drm/i915/ddi: Program pipelock in TRANS_DDI_FUNC_CTL2
>    drm/i915/ddi: Don't hold the DP link in idle with pipelock
>    drm/i915/display: Enable the pipelock primary before its secondaries
>    drm/i915/display: Read out and verify pipelock state
>    drm/i915/pipelock: Keep SSC and CMRR off on pipelock tiles
>    drm/i915/pipelock: Document pipelock
>    drm/i915/display: Add HAS_PORT_SYNC()
>    drm/i915/ddi: Rename the port sync transcoders to transcoder_mask
>    drm/i915/pipelock: Turn PSR, panel replay and LOBF off on pipelocked
>      CRTCs
>    drm/i915/pipelock: Compute pipelock groups for DP tiled displays
>    drm/i915/pipelock: Allow pipelock on Type-C ports
>    drm/i915/vrr: Split out setting the guardband
>    drm/i915/pipelock: Equalize the guardband across a pipelock group
>    drm/i915/dp: Apply link training fallback to the whole tile group
>    drm/i915/display: Show transcoder sync state in i915_display_info
>
>   Documentation/gpu/intel-display/index.rst     |   1 +
>   Documentation/gpu/intel-display/pipelock.rst  |   8 +
>   drivers/gpu/drm/i915/Makefile                 |   1 +
>   drivers/gpu/drm/i915/display/intel_alpm.c     |   2 +
>   drivers/gpu/drm/i915/display/intel_crtc.c     |   2 +-
>   .../drm/i915/display/intel_crtc_state_dump.c  |  12 +-
>   drivers/gpu/drm/i915/display/intel_ddi.c      | 168 +++++++++----
>   drivers/gpu/drm/i915/display/intel_display.c  |  60 +++--
>   drivers/gpu/drm/i915/display/intel_display.h  |   5 +-
>   .../drm/i915/display/intel_display_debugfs.c  |  22 ++
>   .../drm/i915/display/intel_display_device.h   |   2 +
>   .../gpu/drm/i915/display/intel_display_regs.h |   6 +
>   .../drm/i915/display/intel_display_types.h    |  18 +-
>   drivers/gpu/drm/i915/display/intel_dp.c       |   6 +-
>   .../drm/i915/display/intel_dp_link_training.c | 112 ++++++++-
>   .../drm/i915/display/intel_dp_link_training.h |   1 +
>   drivers/gpu/drm/i915/display/intel_lt_phy.c   |   5 +
>   .../drm/i915/display/intel_modeset_setup.c    |  57 ++---
>   drivers/gpu/drm/i915/display/intel_pipelock.c | 224 ++++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_pipelock.h |  25 ++
>   drivers/gpu/drm/i915/display/intel_psr.c      |  11 +
>   drivers/gpu/drm/i915/display/intel_tc.c       |  23 ++
>   drivers/gpu/drm/i915/display/intel_tc.h       |   1 +
>   drivers/gpu/drm/i915/display/intel_vrr.c      |  42 +++-
>   drivers/gpu/drm/i915/display/intel_vrr.h      |   1 +
>   drivers/gpu/drm/xe/Makefile                   |   1 +
>   26 files changed, 686 insertions(+), 130 deletions(-)
>   create mode 100644 Documentation/gpu/intel-display/pipelock.rst
>   create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.c
>   create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.h
>
