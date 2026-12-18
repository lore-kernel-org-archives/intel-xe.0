Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72739606A323
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 00:26:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eE4HKnPe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 332F710F12B;
	Fri, 18 Dec 2026 00:26:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FEF910EA9E
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 00:26:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797553584; x=1829089584;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2vbS7iuKTg5Yad9aymOj4TAYmKY9JCMN5CgJOgRoEJA=;
 b=eE4HKnPewYJ7qP01z0zfM3+y4rN/36WAGEufA+7l/HhKQQN7Btym5hpK
 cTu+pRZvTqKQ6szjMe+CbGB2TwsLmowj5ahspdqSBQzq8izEeh1vR1nM6
 OiQ+bD1IjsaGfV/pPgNBQ+vcccwnxNS2feGDGN4pfCx3fKaD8NA3BeA+c
 167OEyMVaA9/MNWKwkZzE5KIIBcNXEyZqyL2Z+V5rWOTjtl2elRocL88k
 SzcLFawIhLId0KTeZQFz2NqqynMygi/fENFtV7JTPTdAZZys5J2zRqSyz
 j/SXROyNGpg0hmpcU+y4zzDpLOYP1xKQZhgNyR4ItulptpLZRc70rk90B A==;
X-CSE-ConnectionGUID: NmEGTCw1TOua2aRnGl4+Hg==
X-CSE-MsgGUID: SxfEv7eOSO67B3KoYWHSkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6578246"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6578246"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:26:24 -0800
X-CSE-ConnectionGUID: AApqxBZXTe6QXSI8UMa9lg==
X-CSE-MsgGUID: h/gb0WXLTGSdcE7+GtNuaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17742415"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:26:23 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:26:22 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 16:26:22 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.45) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:26:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wp8t5OxnhPKFaBvpbvjoKxNnpK3nyyP+A6U0tPTw9FWn0S/Z2RbfgldeXzJlvae25NvXuTl4VQHZyshd5NZH6VJ1GOP62QGjeUHZeufCv8ddqZMkNzE+VuBf3CkAt8QKyUWK+3dJ7hKcHYTMD55wRI6Gs733Zd0f8aWKWecqI7oWmJYzk73VMYc3xuA+34JOk1/LSvVTMFhVFb7dfRKn0j4u1QI3f9WNDggUDlJoj++u5n4VeWdazckIO2vKeF5kz8fJI2sXrRqLMZ955Oy1g3+QmM7evflxdVN4xBJzhhnt9RAxvrjhWWWV86RpYYX6zjI4Fy9vf+CsMaVXPQ5ItA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2vbS7iuKTg5Yad9aymOj4TAYmKY9JCMN5CgJOgRoEJA=;
 b=lZSL1ugFwA9/hv5DzN3KfcqM3gaXJHdlkeEQaSpzwevG2Tr3oU1d2N/6UghG8C1npTIBOmyRDGVPd/nIofShmSFYIGXaub/Q8trsFqycJbXo+j1m5qC9xB+6nrdDHTLuYCgwRT9iBfS4vp6I7S0RiKdjRD2i+CVc1jIbuADqRG+ik0RwbKFgSkFmLMcNNrBR07K7GLr7oFJ/Ekbcm7yOaDbiTNWBkJywWmre1sGzEmSDVY4ZG0fk+eCVAvhYGsY7RuCh0we8OVjIDtuJdLVmhl3bhGDojEGjkmrov8V7gPGKege9FH8lPmk00TFrkt3qGmv8v+JP1eenHQiUq6+3vw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by IA3PR11MB9423.namprd11.prod.outlook.com (2603:10b6:208:582::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 00:26:19 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 00:26:18 +0000
Message-ID: <add0b754-5e91-45b2-a9d6-bd02ae21d6fb@intel.com>
Date: Thu, 17 Dec 2026 16:26:17 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 12/15] drm/xe/vf: Query and register debug state capture
 buffer
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-29-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216133426.526063-29-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY3PR10CA0013.namprd10.prod.outlook.com
 (2603:10b6:a03:255::18) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|IA3PR11MB9423:EE_
X-MS-Office365-Filtering-Correlation-Id: ec89bf77-e36e-4ac0-b64e-08df5c9d8900
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|22082099003|18002099003|261022105027099003|10067099003|261102123227099003|261009220027099003|261009221727099003|261009221227099003|261009223027099003|261009223327099003|261028144727099003|261021123027099003|261021121427099003|261022075727099003|261026140227099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: 8Xt2/mZdK037sy6jb8QsTxUvr9r9YYYp9sPn7NhS/E3V3Snhic9716ABaJbb6WmdKfqyRNlovwCd5CAPX9NJE5S4qBWImnDjjuSIK2ypn/kHGgVAmpdjlcPxMaK9G6VeqGNGG8Hca9JdEwzmqgyI5cKj8b0oiuCdnfi1hB33yxqy96cg0MEq8idWJW99jp+nzf+m+B4qKZ1zbvcZVbR1m64y/BERmM2x9uwDMyxoQlCM1I87cehwL0NHY4podTgxIvAgwEc7AfP9jg8NYvcV/dXDjfVEHMUQRKegv83d/u6zTsd77O62jtJZCPvqdWYzV4f4QxyIyepSRgnlr2eesP0sqB5VWc02sIHpPwTjNqJ0DtH/MgiV/1NdfAGh8xUmy9XQ2QGXydvtwzBg04fI268DKZTMQ0KctEVSkZ/b6FlVxUFi13ddklUxI1YxeerGgPFy+iy0ifdB5pD3sgEirK0MYVjIn31wbayRWQlcSB8Bk9xJJ4yO7K6jIR6GifNIE8GSw0/FTp4h2GfYy1XyjuPQHLRgFcgOlUgF24M5xpSdvAlmWLF/Zxt/4slaYyuZL3Xri2kyH0WEzL1VKuSdAP4sQzVI7DamDbBrBRoOCH7Rh/LU4Xm0tn6Q1C/apZrx6gRA/Qb2qM1UJ7pCLlPG2VYifHe36bOIzg9zROBIO3U=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(22082099003)(18002099003)(261022105027099003)(10067099003)(261102123227099003)(261009220027099003)(261009221727099003)(261009221227099003)(261009223027099003)(261009223327099003)(261028144727099003)(261021123027099003)(261021121427099003)(261022075727099003)(261026140227099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MUhubUtEWldPVFpKMHR3V2p4T3ExMkNTcEVla21XRHhVSFZ1dnF5dElDOUpL?=
 =?utf-8?B?bEt6STVwNGNvL1V6NWdIWTlpaHBnVDUxUGtxS1luZWczS2Q1WnBxcFd2MHVu?=
 =?utf-8?B?M2psUTJVMEhENzR4SGxvWDdjbmpRYVdXOTVYZXNob3lmaHNKeEQxSnNlZk90?=
 =?utf-8?B?cFZ3WUtLa0ZMdDJ6Qk05Y2t5eFU2bkN1QUhBcTl2STA5WEFKU1F3UFNVRXAx?=
 =?utf-8?B?T3dRWW14V3ZKWXFCYlpYZThzbjhvSkkxaFRscVVmOEJxYVg4ejBqZm9JT3RF?=
 =?utf-8?B?bVV6cTVKT2tEY2F5ZFdEa3pxZkN3ZHdvWWc1QWNCN0lPam1OZ3A0bWRvSjZT?=
 =?utf-8?B?UXJhaDJZM3pLTm1FMElGaGliWVFLQUxJZm1NcGtBZzZ5QzdWdHhueXR3K0pN?=
 =?utf-8?B?M2N1NnlCY2NGUi9pdHhjVDVEbElkRi90cEZTODArS0pMVVZaTlpFM2JNdWRR?=
 =?utf-8?B?VFB5VjU1dmh2SVNJRUVhenVXSXh5blZQQXIvMFI1bkZoN05QcmpmaGltWFM2?=
 =?utf-8?B?UlZsWXJWaWhlOW5vNHh1V1ZVY3NJeGZUdzJrMjl3U3N5RXNjaVl3WlB2d1cy?=
 =?utf-8?B?Vm1hdWpsV1ZhOXlMSVdnN1ZlTjQ5R0N1Tk9yR1RiYlFwTFNEck5OcC96Q0JS?=
 =?utf-8?B?VHRPc1pHTnZpeHo1KzY5L0hTMFlTcnZ2TERZbEZqM1hZd0xzSCsvQTR0cEho?=
 =?utf-8?B?TUUzNm1HRFBZbm4vWFNqbnN5YndLN2htVCtnV1owNVNURk5rMzljcGRWTkMv?=
 =?utf-8?B?emEvbnROTm5ZUW5YT1lQc05xbVpicEI0UGl6VDJKZVZ0aW9kRFU1MENiemRE?=
 =?utf-8?B?YUpWYzRqWi9BUG44aVU5akxpZUlmdUFPSzdqWTByZjM5bXJBMlVpbFJQeWda?=
 =?utf-8?B?MjhzbmozcXU0N2lpVWg1TkxzdU1VbGZJaGthMlZWRnBJU3EvYTliZ0pwT2NU?=
 =?utf-8?B?V1dQUzU4Qm9qMWRMZkpJTStaVVpNR2hpa1N1NDV4a2hPSUFZd2hNcU9kZ2xz?=
 =?utf-8?B?M1VsM2JjUkdvaGhVRzZrZTFrTXRENEUwMitoZmV5c3Z0RStqVzZUWk9Vb01E?=
 =?utf-8?B?Q0RMdmN4L0lhcUVxY2FabVRvMEljUFlFK1lWVkJMN1ZOb0Q4ZFVjdnV3aU9h?=
 =?utf-8?B?VFVwVmVPTVRQZUd5b3dMZGlaaGhjbjd3TmdzOVp1alptUHc5dGJ4OUh1Mmh4?=
 =?utf-8?B?c0psUFdna2FLakZmcGYwVnU3eEd4amN2RHNZb1I3cDBWa3gram1HRThqNDV1?=
 =?utf-8?B?bzZEaDNNU3JpQ3pxYUYwZXdGajM1UmprUEdEUWt1SEFJS011bU91V0NBY2VF?=
 =?utf-8?B?RG9BWmpYVlUzLzBpcitqcWphTU5WZTh2dlFRVDUyUkROaG1NZVluMFlIeFhm?=
 =?utf-8?B?OGs2bHZzTlE5blk1R1NOU1J1Yy8ySlFDNHJVc3F3VXQwMGJVMGFod0NlQkNw?=
 =?utf-8?B?MnZEdDVUSnBMdE1JWW1LUmJSZTN3MTREM3RFSGpQbkhBTndkc3Vpc2s3VENR?=
 =?utf-8?B?Rzh1UW9LT3VKSnFZdVRhcmgvUXVya1h1WWNPNVI5eFhhRGxLQzIwQ1M3d3Ry?=
 =?utf-8?B?TTZxRWdsWlJmYUh4RHVHWXMvL2lkd3BicGNPT0dWRmp6MHE0dnB5K1E0NXR3?=
 =?utf-8?B?alVDa05rditHM3dCclNZSyszY1VuVFlPY0d1N3NIQjJJQktQUXhwaU4rREhv?=
 =?utf-8?B?MlNmdWpGeVVESkVTd3Rwb3FneFBtN2IyaHBicnozT25TTnpObkh2NkxWeTlD?=
 =?utf-8?B?MmY1RWxaSmZ4bDdYaWhXRk5uSnVyNHN4ejA0ZS9ySGxSR1ZsbHhqNG1teWxF?=
 =?utf-8?B?blhDcG96dzJjYVZiY2pQOXo5S043ZmFRRGtkcDlMZGtVQlI0elZyNEpwNkdn?=
 =?utf-8?B?RTFmUGF3M1dGaWZRY3pzck4wWDlIb0k5YXF6eHZUSkdMNGtuR1JBRTZzd3JK?=
 =?utf-8?B?U0ZxR2ZtK1VvT0wwVFkxbUV5cFhuSTYweUNkRk1WMUErN1Q2U0gwUHhHSVFi?=
 =?utf-8?B?Z0QvdVdlM1N6K1c3T2xINjMzcHgzTFQxMThxNWg2TW5uaHhMbXVhMUlOSmQw?=
 =?utf-8?B?WTNGSHhGZEtUK2lycHlUMjlDbU5sZStGSVJKYVZZUlo1WURVSFZPbldMQk9p?=
 =?utf-8?B?bjNRQmZrMUQ3R3RQNEs4VmgrbzZEWUp1UWxPNXpwK2R0TStObzd0NHg0NC9x?=
 =?utf-8?B?RVdtZWdENXhJK2R4VzhiS3VmV2ZrdVU1WlhPbi9MbGNBQURSRUJUS0FZeFZ4?=
 =?utf-8?B?aXM0cW1wVnJXODBpUWNXYksrUFB2NXphdlpTNHB3R2svMEVJK0o0V3QydGFj?=
 =?utf-8?B?elp6L3FGbHJwNE94am80RWovdkcyK2wxL0xpNHoxYnR2Z2FjajFDVlgvdFZj?=
 =?utf-8?Q?sKj9yEFxxrz7xd7w=3D?=
X-Exchange-RoutingPolicyChecked: fpRMxbdLF32mCkYOxonOqW/mlEMzfSQmyyYv3wuaICP+wAsf3T95cUwaHQb8510ZHMJhfvQgM8D81luWm2qwnvsS0O2YDR5bSGgdpfOTwSAlwG/S1qHRBNekL9pLxQOfkPTUEoK5mCjpIBp6M0PjgHT/YGHIIBpnZ3hqkfPg0B781UBUzU5Qts+Gw739qh7+zcgiS5XusUrR3y5T1NbiCobFsOKjuxNQMkjNakSdmlWXlFtqYfSPPD0U5mVjOyuis/nqOSqZZmB6hLv9cBfkwcjte/29Ht0sGlyefc4ZLAF3M5lUzKKQ3W54ckdyO2pLah3MbkbOpzBfR/bX5lWRzw==
X-MS-Exchange-CrossTenant-Network-Message-Id: ec89bf77-e36e-4ac0-b64e-08df5c9d8900
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 00:26:18.9053 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: u5DJWEph5LWaGq3w9/ygQqUknCDu/MghWh2QstjwIHDyI4Lvf8/ZSCDk3F3KBfd7OHI0OBsKglCgvy4qOghS3AMRsa/Fq2sGr1HPt3ybI44=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9423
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 5:34 AM, Satyanarayana K V P wrote:
> Query size of VF debug error capture buffer to be allocated from GuC
> during VF initialization and allocate buffer for the same. A zero size
> indicates that the PF did not enable the feature and so skip allocation.
> Register the BO with GuC if allocated.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>
> ---
> V1 -> V2:
> - Merge Query and register of VF debug error capture into one commit,
> separating guc log registration (Daniel).
> ---
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.c       | 37 +++++++++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.h       |  3 ++
>   drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h |  7 +++
>   drivers/gpu/drm/xe/xe_guc_capture.c       | 66 +++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_guc_capture.h       |  1 +
>   drivers/gpu/drm/xe/xe_uc.c                |  5 +-
>   6 files changed, 118 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> index bed947bc8464..bfb5e6d99614 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -1747,3 +1747,40 @@ int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr)
>   				 GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY,
>   				 addr);
>   }
> +
> +/**
> + * xe_gt_sriov_vf_guc_debug_state_capture_buff_size() - Get the size of the
> + * GuC debug state capture buffer.
> + * @gt: the &xe_gt
> + * @size: the &size of the GuC debug state capture buffer
> + *
> + * With size is zero means either it is not supported or not enabled by PF.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt, u32 *size)
> +{
> +	int key = GUC_KLV_GLOBAL_CFG_GUC_DEBUG_CAPTURE_BUFF_SIZE_KEY;
> +
> +	if (!xe_gt_sriov_vf_debug_log_supported(gt)) {
> +		*size = 0;
> +		return 0;
> +	}
> +
> +	return guc_action_query_single_klv32(&gt->uc.guc, key, size);
> +}
> +
> +/**
> + * xe_gt_sriov_vf_register_debug_state_capt_buff() - Register the GuC debug
> + * state capture buffer for VF
> + * @gt: the &xe_gt
> + * @addr: the address of the GuC debug state capture buffer
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_register_debug_state_capt_buff(struct xe_gt *gt, u64 addr)
> +{
> +	return xe_guc_self_cfg64(&gt->uc.guc,
> +				 GUC_KLV_SELF_CFG_H2G_DEBUG_STATE_CAPT_BUFF_ADDR_KEY,
> +				 addr);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> index f055f6d3d953..e77dc0fbad65 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> @@ -48,4 +48,7 @@ bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
>   int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
>   int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
>   
> +int xe_gt_sriov_vf_guc_debug_state_capture_buff_size(struct xe_gt *gt,
> +						     u32 *size);
> +int xe_gt_sriov_vf_register_debug_state_capt_buff(struct xe_gt *gt, u64 addr);
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> index e7d7681669a6..57dd543f8d19 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> @@ -89,6 +89,13 @@ struct xe_gt_sriov_vf_migration {
>   struct xe_gt_sriov_vf_debug_log {
>   	/** @guc_log_enabled: whether GuC log is enabled or not. */
>   	bool guc_log_enabled;
> +	/** @capture: GuC capture configuration. */
> +	struct {
> +		/** @capture.enabled: whether GuC capture is enabled or not. */
> +		bool enabled;
> +		/** @capture.bo: buffer object for GuC capture. */
> +		struct xe_bo *bo;
> +	} capture;
>   };
>   
>   /**
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.c b/drivers/gpu/drm/xe/xe_guc_capture.c
> index 49a15f86eca8..57ebd1129818 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.c
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.c
> @@ -15,11 +15,13 @@
>   #include "regs/xe_gt_regs.h"
>   
>   #include "xe_bo_types.h"
> +#include "xe_bo.h"
>   #include "xe_device.h"
>   #include "xe_exec_queue_types.h"
>   #include "xe_gt.h"
>   #include "xe_gt_mcr.h"
>   #include "xe_gt_printk.h"
> +#include "xe_gt_sriov_printk.h"
>   #include "xe_guc.h"
>   #include "xe_guc_capture.h"
>   #include "xe_guc_capture_types.h"
> @@ -2174,3 +2176,67 @@ int xe_guc_capture_init(struct xe_guc *guc)
>   
>   	return 0;
>   }
> +
> +/**
> + * xe_guc_capture_vf_init - VF-specific initialization for GuC register
> + * capture
> + * @guc: The GuC object
> + *
> + * Query the error state capture buffer size for VF and allocate if
> + * supported.
> + *
> + * Returns: 0 if success and negative number if failed.
> + */
> +int xe_guc_capture_vf_init(struct xe_guc *guc)
> +{
> +	struct xe_device *xe = guc_to_xe(guc);
> +	struct xe_gt *gt = guc_to_gt(guc);
> +	struct xe_tile *tile = gt_to_tile(gt);
> +	struct xe_bo *bo;
> +	u32 size;
> +	int err;
> +
> +	if (!xe_gt_sriov_vf_debug_log_supported(gt))
> +		goto out_unsupported;
> +
> +	err = xe_gt_sriov_vf_guc_debug_state_capture_buff_size(gt, &size);
> +	if (err)
> +		goto out_err;
> +
> +	if (!size)
> +		goto out_unsupported;
> +
> +	err = xe_guc_capture_init(guc);
> +	if (err)
> +		goto out_err;
> +
> +	xe_gt_sriov_info(gt, "Allocating GuC debug capture buffer of size %u\n", size);

IMO this log would be better as debug instead of info

> +	bo = xe_managed_bo_create_pin_map(xe, tile, size,
> +					  XE_BO_FLAG_SYSTEM |
> +					  XE_BO_FLAG_GGTT |
> +					  XE_BO_FLAG_GGTT_INVALIDATE |
> +					  XE_BO_FLAG_PINNED_NORESTORE |
> +					  xe_guc_bo_wa_flags(gt));

The PF-side log is in VRAM, but I'm not sure if that's actually better 
or not

> +	if (IS_ERR(bo)) {
> +		err = PTR_ERR(bo);
> +		goto out_err;
> +	}
> +
> +	err = xe_gt_sriov_vf_register_debug_state_capt_buff(gt, xe_bo_ggtt_addr(bo));
> +	if (err)
> +		goto out_err;
> +
> +	gt->sriov.vf.debug_log.capture.bo = bo;
> +	gt->sriov.vf.debug_log.capture.enabled = true;
> +
> +	guc_capture_create_prealloc_nodes(guc);
> +	return 0;
> +
> +out_unsupported:
> +	xe_gt_notice(gt, "Error state captured not enabled by admin\n");

We get here even if the GuC is too old, in which case not enabling was 
not an admin decision.

Daniele

> +	return 0;
> +
> +out_err:
> +	xe_gt_err(gt, "Failed to initialize guc capture for VF\n");
> +	return err;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_guc_capture.h b/drivers/gpu/drm/xe/xe_guc_capture.h
> index fcd4f1298536..cf33d40ddcfa 100644
> --- a/drivers/gpu/drm/xe/xe_guc_capture.h
> +++ b/drivers/gpu/drm/xe/xe_guc_capture.h
> @@ -59,5 +59,6 @@ void xe_engine_snapshot_capture_for_queue(struct xe_exec_queue *q);
>   void xe_guc_capture_steered_list_init(struct xe_guc *guc);
>   void xe_guc_capture_put_matched_nodes(struct xe_guc *guc);
>   int xe_guc_capture_init(struct xe_guc *guc);
> +int xe_guc_capture_vf_init(struct xe_guc *guc);
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
> index 78500aa7a5f8..7e79cea1ef4e 100644
> --- a/drivers/gpu/drm/xe/xe_uc.c
> +++ b/drivers/gpu/drm/xe/xe_uc.c
> @@ -14,6 +14,7 @@
>   #include "xe_gt_printk.h"
>   #include "xe_gt_sriov_vf.h"
>   #include "xe_guc.h"
> +#include "xe_guc_capture.h"
>   #include "xe_guc_ct.h"
>   #include "xe_guc_log.h"
>   #include "xe_guc_pc.h"
> @@ -303,7 +304,9 @@ static int vf_uc_load_hw(struct xe_uc *uc)
>   	if (err)
>   		return err;
>   
> -	return 0;
> +	err = xe_guc_capture_vf_init(&uc->guc);
> +
> +	return err;
>   }
>   
>   /*

