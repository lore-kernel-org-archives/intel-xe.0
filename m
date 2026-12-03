Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1BE6606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 06:07:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BaSDnCJQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 96E5110E36F;
	Thu,  3 Dec 2026 06:07:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F1DC310E36F;
 Thu,  3 Dec 2026 06:07:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796278057; x=1827814057;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=AasnyHIh7uAo/iH3imsFAtVrYY0wT7ApEJHP3NK3K44=;
 b=BaSDnCJQe7znquieOFOVCaNoHwLW4jNX8E3JLEmU4RCyU6dl942yra/e
 QsCqBevhtE4kAq1IO7E4P6nmJDp+Qoz7HVffDaPKJ6Gtcn2EN68xd8eqe
 WwkViLzLGJGRp2B3FeMn1gODyxEZCXMcvP79IH9zwsuy3cjMw4q1002lI
 FkcoILguLp0swVyZ+zX9nuqCQVMMU3dX4nrkMBKf7NkNsHpLaIBWKOIMH
 evukKFWbPTwrRLVZ6ro2q9XogjW4c10BvlfPDhYBqkpxu2Z/R7++z6Xt6
 xHBZXH3LeiqEvgXabMCDJZuk1/CwG9MFA5isoLNk3QdOlHxPhzQLOffqu w==;
X-CSE-ConnectionGUID: H/yAw0nqRzSnixGW1Qf+eA==
X-CSE-MsgGUID: qXtW6jgSTleAHisXV0gGcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5127469"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5127469"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:07:37 -0800
X-CSE-ConnectionGUID: XGr2zHKhQ9SRXmeWG+64fg==
X-CSE-MsgGUID: 2RCvY1AZSQmS6YV4ctI5aQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13706513"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:07:36 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:07:36 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:07:36 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.48) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:07:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bKBcO/Szhx2P8eRPzksCTI1A4k+pvyqM0WN8YsNktKna7zLQ8f6g4EO2F+Z9AOvb3R9LlLG6yf7ErZ11TW6AkSDvFwF7j9Tror2Tb0nGoYWTZP4kuF85jkb11pKpnS5wno+vvlszz00Mwt9UhU8yovTarH54eoDSh+R3y0hmuWgJB0OKdw4mzwk3cZE0yG+bLUUVijVlopS+rbBP8BQP+8E7ocTneq3ceOjtfYrqLEWIUOZmsfPi/Ts1sjfqgosQyCviKS9J9skM23jRJTnx3Vnqc6AAebb0hQq3YyDsFqfC3foMioCreqtKXT5Pm7c7OinysYMQtKL8AAyyDuWkRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AasnyHIh7uAo/iH3imsFAtVrYY0wT7ApEJHP3NK3K44=;
 b=HqJWV7NNwj0eEOV60zOnUxItHujpd/1uMxefoqudEd5qo+b/bZbHecfZ/v+uuQouAbcEXHmcdO6yUdMwL/t3Gv1S8VPcvPXzDOuuP0G7XvnaZEbW4+WDPJ+mqw0/pAZNpMwTXi8S5qQnXQJhVz/RwmIF6LdnkQEybMjISBoNLfoslt7RY08/hLFl/TPA9Batphf8YTG7fmeUPVp9S7yrNUHJ6XCZ0ZLBzv8tWMzd4QRWSkvFaZNpMgxiQ8gbUSih/+ImevCtIg8O4RMDTIcmvbSJndnyekYZwFiYsB7lyFXd+d6MS0cpkXiImNj+H2hHKkP66T54av4UbJLuDSnNqA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 DS0PR11MB7286.namprd11.prod.outlook.com (2603:10b6:8:13c::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Thu, 3 Dec 2026 06:07:24 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:07:24 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Lee,
 Shawn C" <shawn.c.lee@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: Re: [PATCH v2] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
 time
Thread-Topic: [PATCH v2] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
 time
Thread-Index: AQHdgtzA+PH6xiJe0kyZGHluVlt0r7dK014A
Date: Thu, 3 Dec 2026 06:07:23 +0000
Message-ID: <081499f6cd9d2c0281f82d286426adae9e11ca46.camel@intel.com>
References: <20261203034645.582597-1-shawn.c.lee@intel.com>
 <20261203041208.583013-1-shawn.c.lee@intel.com>
In-Reply-To: <20261203041208.583013-1-shawn.c.lee@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|DS0PR11MB7286:EE_
x-ms-office365-filtering-correlation-id: 0b4ab1d0-5e18-4ed5-d091-08df5103b311
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|6133799003|261009223027099003|22082099003|56012099006|10067099003|261021123027099003|261102123227099003|261021121427099003|261022075727099003|38070700021;
x-microsoft-antispam-message-info: 3hMlS/+ZKdFyFFspMQpwFWM3SatEc+LIPpvNuTrLNSkLAkbTjDAqczmRRvnBxfymLYuFnsM7bsKhPVYUasvZ3by0MzFPQR7jcxCI8TyHScqFnH51nfJf9/9o99thrFZxv0LKYEqJbgXOB8/9DWdXKcTwo8WCiZlUlurkl45bNxSaOU/2+0Ss+FsjXCVwF7JEKd12cW6z9HU5EjdswtsD8i+ziXQIO0X1BG4frEQrhgeRHkajcAjDKf/oUCTqKEqwYKjeSOKRf0bWQ4CAuiBGbIBx34YgSH7cVQsJJCgK2pXIIt71F1IE6q5FGuE789OoqMatacbVWc6j4t088VfqzkdIJPoNaR2mVBdYLYgczGqmanTiuhMszK4v/uq4fGY3tDcymWE2tARdSmhl3DKiIktHyC/NiDERxhxobh5XjQksu1exliVFdaqMxhSEM6XoJoCya/PnGf/H52ET3zJdEwykIq42zsxtfQB6wigWkHF1+4jxyHiPmj3+n/Q+MOfNJYXJhKHMxnaw6fUtMT5wh+JLSeEtpdQmvbqJYHh2lZZ6Yfpof+u7lX8U9g4yqYSBXxoq46JmbDoA2Xc/UHe+WrSCf+N0SSyqxLc8ro68Jg6lN6xVJScxcaHyUGPqeBr/Pa9p+pdk1D12ceIeOJziMN71lWrjsQaPvqlTOHSIlyw4YQk2a17UUgsHix1CohcBA0i/5GpmoGnwrEv05WBvv/9ZWvCpJKjQyNXDmA/CpnU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(6133799003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261021123027099003)(261102123227099003)(261021121427099003)(261022075727099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?L3FLWXdGdUxibVU3dXFjWXhac0JRQlM5VldXR0tLQitDQVhkdmc5Z2l4bHI2?=
 =?utf-8?B?RUFqNnZLcGRybmlYeU9MQTRQMXFVNkZWZ2FlRFNqMFkvRWFVNGpZMW9XZ3d0?=
 =?utf-8?B?ZkdqMkUzZkpkdzV1N0QrV2ZOUWNTekNvR2tWVDdhV1RxNUlhRGRHUUNGL1ln?=
 =?utf-8?B?ZmtyT2pVSkIrT1prQ0VnU21JNjQzVkp5c0RDMlNnR1U4eTRydE1Wdjk3ZlFy?=
 =?utf-8?B?VDZFSWE0SUgwSDRwUFBqc1ZtY2g4ZlVsSUU5ZzAzV1J4a0xXMGRwbnU0R0ts?=
 =?utf-8?B?YnI2SHZTdzlLQWsrd2doRzVMZWJuT1VhL0FYT2NrSVB1Q3JuV2kxdkdQM3lB?=
 =?utf-8?B?OVQ0bzJFZjZBKyt6Qm5YQ2ZpbHlJeWZZL1FJb1lteWFERzVLTElwRjlyYVN0?=
 =?utf-8?B?MUVjbDNZSGVQMEN5YktkbGtCVFpubUtvdytac3RrWHJvRjIxeEJGVURUWStM?=
 =?utf-8?B?WjlWbEluei82eHlUaGhYVXVBNkdLcFpxNzRmL0RkZHhhKzdZbk9OcS8yakhB?=
 =?utf-8?B?bk9YUjJUeUt1NlNXV0cyUEZNOTlUQTRST3JCZ3FrN004UktEbWx3YWNZRFBh?=
 =?utf-8?B?aWIxK0NWa1dHYlFLZmtIbktYampBTHhaaWNITWZ0SHRIWjBoRU0xNVlPek52?=
 =?utf-8?B?TkZLUkx0b1lVcURhVVkvdnp1SzdnOENIWHRYcExSOVV1VXdidjFnZ0syb1dL?=
 =?utf-8?B?bnZaeE1ydEhVQS9naWQ0Z05KUDJSSmRIRklWNmJETDN6ekk1U1gvM0VhRWx1?=
 =?utf-8?B?SEhFSXBTYkliZ25SaFZmeTdXalVyNXJMWERKVlhHTjNTeVYyUFZKRGpuQzBQ?=
 =?utf-8?B?cUo4cTZIdC9IT2tsaGlXYnpQaGpZRnZpcmNENXJQcVhBSE4vek0vVCswSGdF?=
 =?utf-8?B?blY3ellUdUlEMUxkRlk2dWk1YzBzcWNjR3lGbTlzZzExTFN1MGlIZ1VteG9Z?=
 =?utf-8?B?dE1XczJTREloK2dIN0NxcDdYZTRSZkNSL1dMQ0UrU0pHUSsyam41Z1ROSFlj?=
 =?utf-8?B?Sk5HOW9VNG1YQ281UzF3WlE3VHNMWm9EcXdWS2M3aWM4NnJRcUtsWU1FMm13?=
 =?utf-8?B?MElXdjN4NllIWDhOeFMrckd1V3RVakVsYUU0V3E5c1gxZFVhM2ZkbXVpVjNN?=
 =?utf-8?B?VnhiOFdPYWpMZTdLWlFuZGljUGpNMTYrdW8yandlL3ZGQmNHVW1VcXMzTm9T?=
 =?utf-8?B?YWpPMGRyeVBCWDdJL1ZFckVESWRtSHJMQXdlSFU2bmpXTzhyMVNUT3JDYlNj?=
 =?utf-8?B?S0ZheFNkaklzTld3RjRwaU9sQ0pUWjBFdUdINkkzM29OUVZhV0VnaHNFUXFx?=
 =?utf-8?B?bzJkZnRTbXFPRldCMFpVSnFVZVBJNWVURDJZYWJQdTFLN0dUYlNVZmtpWThJ?=
 =?utf-8?B?T0dCUEVKaEkvd0V0TUZZVjFWNjE2VEhSWnZnaDdEQ1p3czNGaDhSTHV1QXlV?=
 =?utf-8?B?cUJjamx2d3FiS3FwR0Flem5xYkpBM2xaMi80SmY4eFBpenlQb1RiY3ByYmJi?=
 =?utf-8?B?a0RXYkJUMGRWbUM0TTdtTXh1THBuQnJqamFJdDFoWFIzbTJRWTNhaFlOV0Er?=
 =?utf-8?B?a1JWRHlZTkV2czFocVpFR2c3STBVMU9BZDNCZ3hZM1R1cE11bC9LL0FSb1R2?=
 =?utf-8?B?YVM5MStYRXc0ZndMZW5RWTlwOXFXNDFIaTBYVW5ZcGttRTJReDd1U3VaSnl4?=
 =?utf-8?B?RWRTY0dTNlRJYXEya0FFeUgwK2VZYy8wUFZGL0hYZlkzWktXdEYvOHZRcDJR?=
 =?utf-8?B?UmtvdGI5UndYbkRtdTA2a0JMWlFFc2QyQ0U3aWhGQ0tCZXBmNmphTlNoQ2tY?=
 =?utf-8?B?dTBJN0N6Rk8zdFlFUjlRazdkbkgxSDdPL0tjYUVsTTN2eERMY1ZPaFlKZmd6?=
 =?utf-8?B?ZnNsMEJ1RU5UQU5lRENJbUw0dkZLUlNjYW5EejliRko4OHNrS0FkTFpHUjdP?=
 =?utf-8?B?WE9SV2NQODRMUDRKR2ZhOE9zT1kyV3VkMU5HN3AwZlRRSTNnTCtaQlBkN0VR?=
 =?utf-8?B?T0xTMjJFZUh2cnQ1ZEM1NkZjcW1PbUZxaVl3TXRuT20wazlyS0w4QzBlNEVk?=
 =?utf-8?B?dnFmWXJrTyt0ODliWUdHa0UvMmtrenFCQ2dEWGZvQmgrdTZxU01VemZZWG1S?=
 =?utf-8?B?MFdlZHF5bkRwT29SQWRFZnoycnNFazZDa0dyVEEyNUFOeVhSSVY4ay90aHla?=
 =?utf-8?B?QVRwOFhsMURTVm9URU9lOHBVS2tOMEhtN1dIRmJpSGRBQm4xUmpMUURHS0Fw?=
 =?utf-8?B?dEEwTTVMbDU4N1NXUkQrcmRBMk1RWktHbjh2ZGJ1MkNVdzU1RWN3WUM5Nkpq?=
 =?utf-8?B?L3YxcFhnSnZLZkZFQ0xvUjloaXhDOVBrQnFaU3pzNlByQ0lPVDlHZ3dVTzBW?=
 =?utf-8?Q?DS1PzIVEBgvxTiNY=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <C28B8F6EB40B1941AA31CDA899A811A3@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CY3eK3cjDyWTiLZwLlDTMLBp/d9PsSDNjvO6Xge5+XKv43rN4pk30dZMQa8vhcv8ehcy/Kc2aStRKxT+6BN2PWQ4s3+9NYQrlCAXTgMMwE4X/GqGiI4QaDiwbDr3TVnY7CDXLdnLXwUmn1vthma5jKxhURi/1m4MA+8MfVgQVjcrk4/ejYw4MFRPhuml1Yzdkt2CR9t4cq2DtrKfZye29oqTHp6JZ8aYT1UnomukSlXWa1OPkwQlg64KhAbQQmmcEQxKFLPUDIC0nhWjENSym5/KOS+81LyhWG4F6tHXm4nIADn3hrJJsJ7LX7Q+djPN1D4xqPH635iSuwaBc33nmA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0b4ab1d0-5e18-4ed5-d091-08df5103b311
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:07:24.0295 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: jNLeKULqUieYprAuauEm+MsG+U81+t+xe91ks5PW4GDfyeMZ/aG2lPmB2Mtszhoz/PwXxAiRxERcXq9L7X3tjGJWibWt8m+BJF9btV52Sa0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7286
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTAzIGF0IDA0OjEyICswMDAwLCBMZWUgU2hhd24gQyB3cm90ZToNCj4g
ZURQIDEuNSBGaWd1cmUgNS04IHNob3dzIHRoZSBDRFMgcGVyaW9kIGFzIDIgeCB0Mi4NCj4gVXNl
IGl0IGluIHRoZSB3YWtlIHRpbWUgY2FsY3VsYXRpb24gaW5zdGVhZCBvZiAxIHggdDIuDQo+IA0K
PiB2MjogQWRkIEZpeGVzIHRhZw0KDQpUaGlzIGlzIGEgZ29vZCBjYXRjaC4gVGhlcmUgaXMgYSAi
UGVyaW9kIG9mIENEUyBQaGFzZSIgaW4gc2luayBBTFBNDQpjb25maWd1cmF0aW9uIHJlZ2lzdGVy
LiBIYXZlIHlvdSB0ZXN0ZWQgaWYgaXQgaGVscHMgdG8gc2V0IHRoYXQgYXMgMQ0KKDF4dDIpIGlu
c3RlYWQgb2Ygc3dpdGNoaW5nIHRvIDIqdDI/IEkgYXNzdW1lIHRoaXMgaXMgZml4aW5nIHRoZSBp
c3N1ZQ0Kd2hlcmUgaW5jcmVhc2luZyBBVVggTGVzcyB3YWtldGltZSBieSAxIGxpbmVzIGhlbHBz
Lg0KDQpCUiwNCkpvdW5pIEjDtmdhbmRlcg0KDQo+IA0KPiBGaXhlczogZGE2YTk4MzZhYzA5ICgi
ZHJtL2k5MTUvcHNyOiBDYWxjdWxhdGUgYXV4IGxlc3Mgd2FrZSB0aW1lIikNCj4gQ2M6IEFua2l0
IE5hdXRpeWFsIDxhbmtpdC5rLm5hdXRpeWFsQGludGVsLmNvbT4NCj4gQ2M6IEpvdW5pIEjDtmdh
bmRlciA8am91bmkuaG9nYW5kZXJAaW50ZWwuY29tPg0KPiBTaWduZWQtb2ZmLWJ5OiBMZWUgU2hh
d24gQyA8c2hhd24uYy5sZWVAaW50ZWwuY29tPg0KPiAtLS0NCj4gwqBkcml2ZXJzL2dwdS9kcm0v
aTkxNS9kaXNwbGF5L2ludGVsX2FscG0uYyB8IDQgKystLQ0KPiDCoDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9hbHBtLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0v
aTkxNS9kaXNwbGF5L2ludGVsX2FscG0uYw0KPiBpbmRleCAxMDUwMDZjYTZiZTcuLjg5N2IyNGM3
ZmFmZCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9h
bHBtLmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9hbHBtLmMN
Cj4gQEAgLTkyLDcgKzkyLDcgQEAgc3RhdGljIGludCBnZXRfbGZwc19oYWxmX2N5Y2xlX2Nsb2Nr
cyhjb25zdCBzdHJ1Y3QNCj4gaW50ZWxfY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSkNCj4gwqAgKiBU
aGUgdExGUFNfUGVyaW9kLCBNYXggdGVybSBpcyA4MDBucw0KPiDCoCAqIFRoZSB0U2lsZW5jZSwg
TWF4IHRlcm0gaXMgMTgwbnMNCj4gwqAgKiBUaGUgdFBIWSBFc3RhYmxpc2htZW50IChhLmsuYS4g
dDEpIHRlcm0gaXMgNTB1cw0KPiAtICogVGhlIHRDRFMgdGVybSBpcyAxIG9yIDIgdGltZXMgdDIN
Cj4gKyAqIFRoZSB0Q0RTIHRlcm0gaXMgMiB0aW1lcyB0MiwgaXQgY2FuIGJlIGNvbmZpZ3VyYWJs
ZQ0KPiDCoCAqIHQyID0gTnVtYmVyIE1MX1BIWV9MT0NLICogdE1MX1BIWV9MT0NLDQo+IMKgICog
TnVtYmVyIE1MX1BIWV9MT0NLID0gKCA3ICsgQ0VJTElORyggNi41dXMgLyB0TUxfUEhZX0xPQ0sg
KSArIDEpDQo+IMKgICogUm91bmRpbmcgdXAgdGhlIDYuNXVzIHBhZGRpbmcgdG8gdGhlIG5leHQg
TUxfUEhZX0xPQ0sgYm91bmRhcnkNCj4gYW5kDQo+IEBAIC0xMTEsNyArMTExLDcgQEAgc3RhdGlj
IGludCBfbG5sX2NvbXB1dGVfYXV4X2xlc3Nfd2FrZV90aW1lKGNvbnN0DQo+IHN0cnVjdCBpbnRl
bF9jcnRjX3N0YXRlICpjcnRjX3MNCj4gwqAJaW50IHRtbF9waHlfbG9jayA9IDEwMDAgKiAxMDAw
ICogdHBzNCAvIGNydGNfc3RhdGUtDQo+ID5wb3J0X2Nsb2NrOw0KPiDCoAlpbnQgbnVtX21sX3Bo
eV9sb2NrID0gNyArIERJVl9ST1VORF9VUCg2NTAwLCB0bWxfcGh5X2xvY2spICsNCj4gMTsNCj4g
wqAJaW50IHQyID0gbnVtX21sX3BoeV9sb2NrICogdG1sX3BoeV9sb2NrOw0KPiAtCWludCB0Y2Rz
ID0gMSAqIHQyOw0KPiArCWludCB0Y2RzID0gMiAqIHQyOw0KPiDCoA0KPiDCoAlyZXR1cm4gRElW
X1JPVU5EX1VQKHRwaHkyX3AyX3RvX3AwICsNCj4gZ2V0X2xmcHNfY3ljbGVfdGltZShjcnRjX3N0
YXRlKSArDQo+IMKgCQkJwqDCoMKgIFNJTEVOQ0VfUEVSSU9EX1RJTUUgKyB0MSArIHRjZHMsIDEw
MDApOw0K
