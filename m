Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0D8D606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:26:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SyVlU+Hb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 974B610F882;
	Tue,  8 Dec 2026 09:26:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D6D9A10F882;
 Tue,  8 Dec 2026 09:26:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796721978; x=1828257978;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=iEo0I024IanRQHILOzqVOrvrg2HdQjBJi5cQNnC/840=;
 b=SyVlU+Hbid4S3eazJUZsNOwVDYo8DHnBz1roVYzh/30gTmgEr8/68Tj3
 bwa+2jh7M3AdBXR0YjTmkmaYqdqpVyO3QhrfBEYjEjcyi444lnbWVnvQW
 YWInfUAiHvtU55zAjJgVYD9j1nWP0PuE9oVrV18etVyx4oUEtso/2qXAp
 HMVm9MMYsLiAwUMuQD2u3ZrRYPLiWBeoiPz6q8mp7Hag3mFtGdKS3TRag
 W2SBko1R4JTxv4VUr9Y+DJZUQ+F3BVPJaGzR40X9sMso3pDa5c6hoLv48
 YAdoeCHl4cPLM4SeW/KXT06S8Z2GpmU+QWVecR9gOsrgzNJraOD+hJbju w==;
X-CSE-ConnectionGUID: WfdFHV6pTxu3ImeIa5F96g==
X-CSE-MsgGUID: 3QCrVGopST2HuQhohPim6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5546274"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5546274"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:26:18 -0800
X-CSE-ConnectionGUID: GxVYZnZfSO2bhB2zqYAKgg==
X-CSE-MsgGUID: r8R7i/XlRG+mI8ABq6QONQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16666362"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:26:18 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:26:16 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:26:16 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:26:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Syn2VE+u5XlokHStEy8kcD0hLjyKS3/B5eJlFuo/tOeoxKUrgkqUJ0AN30PED5C8I98KoGqyAC1B/KiTIexlDqjWcINvXNkpaeNJBqubXdeKG5OFxUjaig3lKaUfMgy7G8TDOxz+IxVRTbfGnDdcNXpBhKfLZjtsTewragrma6J+aoiM74IpTemRhovouOy1Mx9OTcdH8lSjRZc9FOu+CaURGNYk+P5BohkUxbttRq5hR7UUoyeuCDXonDJOkEgFiMtlBj4hhQwCfEgxwsGarR1bNWwqf8SHvlvLUTrpREEgHMEHrWAzc/M+4onJec9N2AuNXEo/cHlRBn2FmUMsjA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iEo0I024IanRQHILOzqVOrvrg2HdQjBJi5cQNnC/840=;
 b=gNOJy7OpxdR99+p9Ib/wfLEWt90z5xeG+gujNl0i79JNjYGWuaViPTrRRoFSyozu1Xyr5SBC2uEqPCU493juvlHtcTKsQbXRVDUQp5uV1AwTuuf7oIhELRWm93Xxmuu3Aof6AGpkQeY+DwZ4ArKBElz1hZ8FX1d5HGeCaz25cZwg+0tToUCknDSnxhSB7cwjlG3Jvtz/6h9SxMlUtS3nYgeFYmP9RhK7tXmFWKVem8kzXukFtxQQ8I7MtdSQR/d4NGs7ZT+pnDVpZ4CQUuzpqEFitamoMg/q0tBv/e4JEUvc7vZwlBEe+ps0oQS50khuV+I/V0UJzLJmNFm2b7s0Sg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by DS4PPF708A6BB3E.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:26:09 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 09:26:09 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Shankar, Uma" <uma.shankar@intel.com>, "Borah, Chaitanya Kumar"
 <chaitanya.kumar.borah@intel.com>, "Nikula, Jani" <jani.nikula@intel.com>
Subject: RE: [PATCH v2 07/18] drm/i915/display: Read out and verify pipelock
 state
Thread-Topic: [PATCH v2 07/18] drm/i915/display: Read out and verify pipelock
 state
Thread-Index: AQHdfjXv/npletpwAUSuf5Xt64iIR7dS4waAgAAMvdA=
Date: Tue, 8 Dec 2026 09:26:09 +0000
Message-ID: <DS4PPFE901A304F3023A17DBE685A703C9BE3562@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-8-suraj.kandpal@intel.com>
 <d621b94e-5e20-468e-b839-610f30d6a03b@intel.com>
In-Reply-To: <d621b94e-5e20-468e-b839-610f30d6a03b@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|DS4PPF708A6BB3E:EE_
x-ms-office365-filtering-correlation-id: 21eee042-a3cd-44ce-594a-08df550d4b5d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|4143699003|6133799003|22082099003|18002099003|10067099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: 5IFkMzUYJcGHj8reqM/I4wYtuNSK5gPeRlLZkYNpxmLvqCw3kUcB1oenlEWcY0CaN7BqiVEstBPIMIOuxgrHz/MYmjKv3RGhI1zcOoS9WHmnWIpuNVkVXDLRbjiz4i72GKo+g/nHtPEbubJa0u1184cVBWyx1WQ2Z1we78m1edvYaEyqNF+f+lutmorC1VXf7wlOywsFExQU8cGWoL0E/PXx3kwl0rmQEIo9v+xftrQFiz8OjDjgj6PsLdLgqu+YVnaP/kZhf3+cYqMHAjaVOgA4tLuV0sKd4pSTIK0fm7QR8XcxVFso3vt/oD2Djq5JA9r2yoApE9PUbwwXjJs3aF05VKRnOHHnUDqVa70lodQ4tSlKzX9fmepwzYq2eTcCWOREMToW+kDtQVrM7CWo6qNGySmfqMXmI5IijJZ+UJNLNW8xDRyTpq40qELqP/Ythppf/X/jhQFWyiNeDKs/ALS2fWIwSsEMAnCTPxBDt/Qqy+rJ9BqtbC98QPT2cMCDIws6G15XF2vn1XSQWT9Wn4j5mSYiAz5v/Mqa3sdNX3vCGlpNqXs7CcPXJpv5nf8eoPRSp7yA5UKV6kdsURffJ5pI0r8USV+d+O6T48tRn0mYlzHMriPEZAZsnhi9GJNpKaORNXF2ACLenSnneAfmbl242unbIt7zUX/ofd3eOBQoA+dj/ei9ogIQAa0C1p+/7lZU9aMp9FLlEEaSe+90M7v6HmUVQg92+Op9Tjp6M1Q=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(4143699003)(6133799003)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cFpzQlFtVEVsSmtZZHlOdmNocEpmL2dTbHFWdFpCQ1NudEcwa0ZmYWlVVmJL?=
 =?utf-8?B?dllHYWFJUHIxV2FhYjZVY242a1Q0YmU4R0xwYVBvVWp5R1dPQzNnTGxMK3gy?=
 =?utf-8?B?RkxuSEVtY3hxOUlJdDRJL3pXSzlMV1g4UTJYUlFxS3NSekpVYTB5c0RRdFlR?=
 =?utf-8?B?d3dxRDNJb0JTWThmZnZxVTlObDZ5SjEya2t5bE9VL25VUjdhWFRSNGt3NVg5?=
 =?utf-8?B?V2x1ajVKUW42dHhzdWZpZ0tRbTFVWG05a2kwYlJpdFQrSGxGQjBtVmRaQ01D?=
 =?utf-8?B?cCt3bGhkRXNySHpONXJyVEVxKzIyZFV1d0dwRlUyaXRKRjN1a2h4UTM0b2Fr?=
 =?utf-8?B?alBVK0plQmg3VUEyYWhIMlpJYkNpRENTcU5kRTQ5ZEdQTEdUeTROSXNRRTVX?=
 =?utf-8?B?c3hZRFpBWnRJWnRJNHNKSFp1S0lBT3hZaHVlL2k1LzJ1MnhtYmpTdDhGb3o1?=
 =?utf-8?B?TDRjKzgzeWZVMWhiR1E4am9SMWdaSHpyMVp3QXFHeUZybWVHcExsZkJvamps?=
 =?utf-8?B?R045ZDR5VmRyTlJTeHlNYUM4R3BaWSs5cVJ0VEhwL1luSmZBeS9Yakk0V3Jq?=
 =?utf-8?B?TGZDc1oxdW10bGlOVmF3enZEY3NBa0lWVHNIOEZBLy9oY1RjNjgvVlM0UVRH?=
 =?utf-8?B?S29lQXpBMFdrclVIRGtYdFlDdmlXTnBoY3RrSGFwZHBNWXl3OEZhZnlmdkdF?=
 =?utf-8?B?aW5tdXZNNENSNGZOY2Nkd0ZDWWlaQ0tnSFVQTncwTDE5NWdUQm85TTdkelVD?=
 =?utf-8?B?NmthTGRwRWVVUk9jbWRFNzlRR2owNkZnQ0duVS96bUtsVE4rV1VHTjBTTW5Z?=
 =?utf-8?B?cWlYV0Z1YWVGYkR5cU1TaGJ0UG1SdHl4TzRjQjl3SGZQaFN2V1FyVXUvWE9J?=
 =?utf-8?B?aTNrOS9qbVRDU3BuZTFjaUQwei9vMFlOQ0NQME10ajN0N0JVQlV2OTk2VXBo?=
 =?utf-8?B?dUl3TGdIOEdtOW1Nbm9DaGo0TDgweTgzOTdCZGRDM09rbzBaQzhmL3ppWEkr?=
 =?utf-8?B?N3lNTTRJWkZMMlBBR0hCS1I0OVhERlFzcXlmbHJQa0xmd3ZtK0hnc04vcWdh?=
 =?utf-8?B?bnVndS9vVGtjWHFha0U4ZDF1R1JSWlBDZTBoUEQzRjY0V1poZzdqZzdmZ2FW?=
 =?utf-8?B?K0xKbGxQMUpZczYxN3N1aEV5b2VTa0NkREYwK1pNTkhLUm8wOFN0Mk8rZEZy?=
 =?utf-8?B?V0VNdUF1bE9DREY2T0IyRTVYZmpacmpOS2pmL1NtbG9nUTdMZm1LS3Z3SEpm?=
 =?utf-8?B?OXhMd21YeVp4c3dXamFRR3AydFFhODRMTmllVURVM3dYdUpKcmw0UncxbEEz?=
 =?utf-8?B?YTRoRVpuNllPTFFTc09xOStqMkhSaUx3VCtFYnlCaExQeTM5cGFGNVhudzVO?=
 =?utf-8?B?Z01tM1NwdFhnWVphR2Iva0hoMHIrQXZHUEg5cWg2NHdGSEhXV2NVY1IyZThr?=
 =?utf-8?B?ajBwYmVtbXY3YmNPMHV2b0x0b0krcUl2bGhxdUd5bmJFWHkxYU9HWGZ6WkhZ?=
 =?utf-8?B?ZHFNNWVsMHRHSERPOVRVekNpMFRGSjQvVnl2b1dVQklJcGFkUFIvUFFUQ1N2?=
 =?utf-8?B?SW51UHJPdTJGSmVTVlFpTjBnbzVoeG1JYm1tUU9oTnR6eTNpQktvdE5mK1VK?=
 =?utf-8?B?MTIxdVlPSTBKT280RXAvV0hzMGJLVVVrcEpGamxrUVljelYra2RqUDROZ0g4?=
 =?utf-8?B?SGxNVGNWbDh2K2R0RVV6YXVFdmtHaDFqNGhha3VsektGcmNpdXNNc20yRGUy?=
 =?utf-8?B?VWc2V2xmN0FMSGk1OEJxTE9vbVBIckdlaUljTVdFbWV6UGwvTzhScHR3a0w3?=
 =?utf-8?B?bm11R1BZaEpLYWk3REpaWVpVbzZ4SnN3Sm8yclhMTmtpNVNReEtERnA3YTJa?=
 =?utf-8?B?ejJWU2ZJUDY1NnVwUWswaWNYUGlqQy9JK0Z5blZZT0ZIclFLQ2dHbjRmcnNH?=
 =?utf-8?B?QmVKUVM1L1RxOVRoQkprQ2lPM2NBc1o2ZTdtWWZLQ0cvVFF6ZmMvTTNGM0FW?=
 =?utf-8?B?RnFFUjhsd2FYc2J2TkZpdkxQMFBKRXRWTGI3TjJRTDFIYmp5aW04NnYrcjFy?=
 =?utf-8?B?Zko5Z0wyRitzZ0tGZVJNb0FFK3VXRlh5ZWc4T2Iza3ZXa3ZqTDhSUkt2Tlc5?=
 =?utf-8?B?UXMyWEt0ZDdCUEJTeGg4WVFCUk5zNU5jaVF6REgzNmtpWW9LbGFkU2h4cGdn?=
 =?utf-8?B?Vk1kQmlGak5jQUxYN2RMdzdabW9DdHVjQWg1UTFzYlRxdnVnTVpzblUzRzRS?=
 =?utf-8?B?Tk9mS2tqWVpkb1RpRHE0Wk5Uam0wWWhuR29NN1g1M282WHUvNHRuZnlCbEo2?=
 =?utf-8?B?T29xZnlCMGVOMXJKdlY2eDFxL044ekI0cFI1amZQcFB2eHRTVFI1Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ltSaHB3Q6Qv8pF/tlZWxpQLExh8F6C9a17gSVgXLpTxQh/YogC0WWYzPdSkiqNxIiueYj2xp0odoRo0qNxF2GBc/nvvQsuw82DEqGKhQTcCIxScgTXFu/xfs1js3CkiHnN7KvU3SsdCNM8wOCfQMsA2nuUveQNSlXk5r/ZVl7SMi3CXAnGozxkV+QFZrzPM2JRRI7+SGnn4EXaWfeH00bFadqfu3KLm30Z6MfyDDFYgA/nLOdylC6py7FUsHqGyL8MCSX0a8BCeHJyeR7aHUmVWvLG/3r6rtui+Tqyz56GI8pbP/BhCakZJp3+uQds4fLlc46I5812btfGiybEUcuA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 21eee042-a3cd-44ce-594a-08df550d4b5d
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 09:26:09.7063 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: zLGzJlrF35aGGJRQlhbCGOzNC83S5N2SD3Li/7hhw6EnK/nch7KJaIdh3Yod2bol332FCrsHWrk2pXxjg8Op/w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF708A6BB3E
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTmF1dGl5YWwsIEFua2l0
IEsgPGFua2l0LmsubmF1dGl5YWxAaW50ZWwuY29tPg0KPiBTZW50OiAwOCBEZWNlbWJlciAyMDI2
IDE0OjEwDQo+IFRvOiBLYW5kcGFsLCBTdXJhaiA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+OyBp
bnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOw0KPiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVz
a3RvcC5vcmcNCj4gQ2M6IFNoYW5rYXIsIFVtYSA8dW1hLnNoYW5rYXJAaW50ZWwuY29tPjsgQm9y
YWgsIENoYWl0YW55YSBLdW1hcg0KPiA8Y2hhaXRhbnlhLmt1bWFyLmJvcmFoQGludGVsLmNvbT47
IE5pa3VsYSwgSmFuaSA8amFuaS5uaWt1bGFAaW50ZWwuY29tPg0KPiBTdWJqZWN0OiBSZTogW1BB
VENIIHYyIDA3LzE4XSBkcm0vaTkxNS9kaXNwbGF5OiBSZWFkIG91dCBhbmQgdmVyaWZ5IHBpcGVs
b2NrDQo+IHN0YXRlDQo+IA0KPiANCj4gT24gMTEvMjcvMjAyNiAxMTozOSBBTSwgU3VyYWogS2Fu
ZHBhbCB3cm90ZToNCj4gPiBSZWFkIGJhY2sgdGhlIHBpcGVsb2NrIHNlY29uZGFyeSBjb25maWcg
ZnJvbSBUUkFOU19ERElfRlVOQ19DVEwyIGFuZA0KPiA+IGFkZCBpdCB0byB0aGUgc3RhdGUgY2hl
Y2tlciBhbmQgdGhlIGNydGMgc3RhdGUgZHVtcC4NCj4gPg0KPiA+IFNpZ25lZC1vZmYtYnk6IFN1
cmFqIEthbmRwYWwgPHN1cmFqLmthbmRwYWxAaW50ZWwuY29tPg0KPiA+IC0tLQ0KPiA+ICAgLi4u
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfY3J0Y19zdGF0ZV9kdW1wLmMgIHwgIDUgKysrKysNCj4g
PiAgIGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGRpLmMgICAgICB8IDIwICsr
KysrKysrKysrKysrKysrKy0NCj4gPiAgIGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50
ZWxfZGlzcGxheS5jICB8ICAyICsrDQo+ID4gICAzIGZpbGVzIGNoYW5nZWQsIDI2IGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkNCj4gPg0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2NydGNfc3RhdGVfZHVtcC5jDQo+ID4gYi9kcml2ZXJzL2dw
dS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2NydGNfc3RhdGVfZHVtcC5jDQo+ID4gaW5kZXggODkx
MDNhMjk4YmFlLi5lNTJmYzMxN2FkMjUgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJt
L2k5MTUvZGlzcGxheS9pbnRlbF9jcnRjX3N0YXRlX2R1bXAuYw0KPiA+ICsrKyBiL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfY3J0Y19zdGF0ZV9kdW1wLmMNCj4gPiBAQCAtMjE3
LDYgKzIxNywxMSBAQCB2b2lkIGludGVsX2NydGNfc3RhdGVfZHVtcChjb25zdCBzdHJ1Y3QNCj4g
aW50ZWxfY3J0Y19zdGF0ZSAqcGlwZV9jb25maWcsDQo+ID4gICAJCSAgIHRyYW5zY29kZXJfbmFt
ZShwaXBlX2NvbmZpZy0+c3luY19wcmltYXJ5X3RyYW5zY29kZXIpLA0KPiA+ICAgCQkgICBwaXBl
X2NvbmZpZy0+c3luY19zZWNvbmRhcmllc19tYXNrKTsNCj4gPg0KPiA+ICsJaWYgKEhBU19QSVBF
TE9DSyhkaXNwbGF5KSkNCj4gPiArCQlkcm1fcHJpbnRmKCZwLCAicGlwZWxvY2s6IHRnIHN0YXJ0
IGRlbGF5OiAldSwgcGVyIGZyYW1lIHN5bmM6DQo+ICVzXG4iLA0KPiA+ICsJCQkgICBwaXBlX2Nv
bmZpZy0+cGlwZWxvY2sudGdfc3RhcnRfZGVsYXksDQo+ID4gKwkJCSAgIHN0cl95ZXNfbm8ocGlw
ZV9jb25maWctPnBpcGVsb2NrLnBlcl9mcmFtZV9zeW5jKSk7DQo+ID4gKw0KPiA+ICAgCWRybV9w
cmludGYoJnAsICJqb2luZXI6ICVzLCBwaXBlczogMHgleFxuIiwNCj4gPiAgIAkJICAgaW50ZWxf
Y3J0Y19pc19qb2luZXJfc2Vjb25kYXJ5KHBpcGVfY29uZmlnKSA/ICJzZWNvbmRhcnkiIDoNCj4g
PiAgIAkJICAgaW50ZWxfY3J0Y19pc19qb2luZXJfcHJpbWFyeShwaXBlX2NvbmZpZykgPyAicHJp
bWFyeSIgOiAibm8iLA0KPiA+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNw
bGF5L2ludGVsX2RkaS5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVs
X2RkaS5jDQo+ID4gaW5kZXggZmUxOGQ5NzM3ZjkxLi41NGM0ZjkwY2RmZWEgMTAwNjQ0DQo+ID4g
LS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kZGkuYw0KPiA+ICsrKyBi
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGRpLmMNCj4gPiBAQCAtMzk4MSw3
ICszOTgxLDE2IEBAIHN0YXRpYyBlbnVtIHRyYW5zY29kZXINCj4gYmR3X3RyYW5zY29kZXJfbWFz
dGVyX3JlYWRvdXQoc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3BsDQo+ID4gICB7DQo+ID4gICAJ
dTMyIG1hc3Rlcl9zZWxlY3Q7DQo+ID4NCj4gPiAtCWlmIChESVNQTEFZX1ZFUihkaXNwbGF5KSA+
PSAxMSkgew0KPiA+ICsJaWYgKEhBU19QSVBFTE9DSyhkaXNwbGF5KSkgew0KPiA+ICsJCXUzMiBj
dGwyID0gaW50ZWxfZGVfcmVhZChkaXNwbGF5LA0KPiA+ICsJCQkJCSBUUkFOU19ERElfRlVOQ19D
VEwyKGRpc3BsYXksDQo+IGNwdV90cmFuc2NvZGVyKSk7DQo+ID4gKw0KPiA+ICsJCWlmICgoY3Rs
MiAmIEdFTkxPQ0tfRU5BQkxFKSA9PSAwIHx8DQo+ID4gKwkJICAgIChjdGwyICYgR0VOTE9DS19N
T0RFX01BU0spICE9DQo+IEdFTkxPQ0tfTU9ERV9MT0NBTF9TRUNPTkRBUlkpDQo+ID4gKwkJCXJl
dHVybiBJTlZBTElEX1RSQU5TQ09ERVI7DQo+ID4gKw0KPiA+ICsJCW1hc3Rlcl9zZWxlY3QgPQ0K
PiBSRUdfRklFTERfR0VUKFBPUlRfU1lOQ19NT0RFX01BU1RFUl9TRUxFQ1RfTUFTSywgY3RsMik7
DQo+ID4gKwl9IGVsc2UgaWYgKERJU1BMQVlfVkVSKGRpc3BsYXkpID49IDExKSB7DQo+ID4gICAJ
CXUzMiBjdGwyID0gaW50ZWxfZGVfcmVhZChkaXNwbGF5LA0KPiA+ICAgCQkJCQkgVFJBTlNfRERJ
X0ZVTkNfQ1RMMihkaXNwbGF5LA0KPiBjcHVfdHJhbnNjb2RlcikpOw0KPiA+DQo+ID4gQEAgLTQw
MTUsNiArNDAyNCwxNSBAQCBzdGF0aWMgdm9pZA0KPiBiZHdfZ2V0X3RyYW5zX3BvcnRfc3luY19j
b25maWcoc3RydWN0IGludGVsX2NydGNfc3RhdGUgKmNydGNfc3RhdGUpDQo+ID4gICAJY3J0Y19z
dGF0ZS0+c3luY19wcmltYXJ5X3RyYW5zY29kZXIgPQ0KPiA+ICAgCQliZHdfdHJhbnNjb2Rlcl9t
YXN0ZXJfcmVhZG91dChkaXNwbGF5LA0KPiA+IGNydGNfc3RhdGUtPmNwdV90cmFuc2NvZGVyKTsN
Cj4gPg0KPiA+ICsJaWYgKEhBU19QSVBFTE9DSyhkaXNwbGF5KSAmJg0KPiA+ICsJICAgIGNydGNf
c3RhdGUtPnN5bmNfcHJpbWFyeV90cmFuc2NvZGVyICE9IElOVkFMSURfVFJBTlNDT0RFUikgew0K
PiA+ICsJCXUzMiBjdGwyID0gaW50ZWxfZGVfcmVhZChkaXNwbGF5LA0KPiA+ICsJCQkJCSBUUkFO
U19ERElfRlVOQ19DVEwyKGRpc3BsYXksDQo+IGNydGNfc3RhdGUtPmNwdV90cmFuc2NvZGVyKSk7
DQo+ID4gKw0KPiA+ICsJCWNydGNfc3RhdGUtPnBpcGVsb2NrLnRnX3N0YXJ0X2RlbGF5ID0NCj4g
UkVHX0ZJRUxEX0dFVChUR19TVEFSVF9ERUxBWV9NQVNLLCBjdGwyKTsNCj4gPiArCQljcnRjX3N0
YXRlLT5waXBlbG9jay5wZXJfZnJhbWVfc3luYyA9IGN0bDIgJg0KPiBQSVBFTE9DS19QRVJfRlJB
TUVfU1lOQzsNCj4gPiArCX0NCj4gPiArDQo+ID4gICAJZm9yX2VhY2hfY3B1X3RyYW5zY29kZXJf
bWFza2VkKGRpc3BsYXksIGNwdV90cmFuc2NvZGVyLCB0cmFuc2NvZGVycykNCj4gew0KPiA+ICAg
CQllbnVtIGludGVsX2Rpc3BsYXlfcG93ZXJfZG9tYWluIHBvd2VyX2RvbWFpbjsNCj4gPiAgIAkJ
c3RydWN0IHJlZl90cmFja2VyICp0cmFuc193YWtlcmVmOyBkaWZmIC0tZ2l0DQo+ID4gYS9kcml2
ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXkuYw0KPiA+IGIvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5LmMNCj4gPiBpbmRleCBjNWQ4ZDExNzhk
ZDYuLjNjZTRkNmMzZDc2NCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX2Rpc3BsYXkuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfZGlzcGxheS5jDQo+ID4gQEAgLTU2MjcsNiArNTYyNyw4IEBAIGludGVsX3Bp
cGVfY29uZmlnX2NvbXBhcmUoY29uc3Qgc3RydWN0DQo+ID4gaW50ZWxfY3J0Y19zdGF0ZSAqY3Vy
cmVudF9jb25maWcsDQo+ID4NCj4gPiAgIAlQSVBFX0NPTkZfQ0hFQ0tfWChzeW5jX3NlY29uZGFy
aWVzX21hc2spOw0KPiA+ICAgCVBJUEVfQ09ORl9DSEVDS19JKHN5bmNfcHJpbWFyeV90cmFuc2Nv
ZGVyKTsNCj4gPiArCVBJUEVfQ09ORl9DSEVDS19JKHBpcGVsb2NrLnRnX3N0YXJ0X2RlbGF5KTsN
Cj4gPiArCVBJUEVfQ09ORl9DSEVDS19CT09MKHBpcGVsb2NrLnBlcl9mcmFtZV9zeW5jKTsNCj4g
DQo+IENhbiB3ZSBhZGQgcGlwZWxvY2suZW5hYmxlIHRvIHRyYWNrIEdlbmxvY2sgRW5hYmxlLCBh
bmQgcmVhZCBpdCBiYWNrIGRpcmVjdGx5DQo+IGZyb20gVFJBTlNfRERJX0ZVTkNfQ1RMMiBiaXQg
MzE/DQo+IA0KPiANCj4gV2Ugb25seSBlbmFibGUgaXQgZm9yIHBpcGVsb2NrIHNlY29uZGFyaWVz
LCB3aXRoIEdlbmxvY2sgTW9kZSA9IExvY2FsDQo+IFNlY29uZGFyeS4NCj4gDQo+IA0KPiBSZWFk
aW5nIHRoZSBlbmFibGUgYml0IGJhY2sgaW5kZXBlbmRlbnRseSBvZiB0aGUgbW9kZSBtZWFucyB0
aGF0IGFueQ0KPiBvdGhlciBHZW5sb2NrIHVzZSwgbGlrZSBhIHRyYW5zY29kZXIgbGVmdCBpbiBQ
cmltYXJ5IG9yIFJlbW90ZSBTZWNvbmRhcnkNCj4gbW9kZSwgZ2V0cyBmbGFnZ2VkIGJ5IHRoZSBz
dGF0ZSBjaGVja2VyIGluc3RlYWQgb2YgcmVhZGluZyBiYWNrIGFzIG5vdA0KPiBzeW5jZWQuDQo+
IA0KPiANCj4gSWYgbXVsdGljaGlwIGdlbmxvY2sgaXMgZXZlciBzdXBwb3J0ZWQsIHRoZSBzYW1l
IGZpZWxkIGNhbiBiZSByZXVzZWQgZm9yIGl0Lg0KPiANCg0KV2lsbCBpbnRyb2R1Y2UgdGhlIGVu
YWJsZSBiaXQgYW5kIGFkZCB0aGUgc3RhdGUgY2hlY2tpbmcgZm9yIGl0DQoNClJlZ2FyZHMsDQpT
dXJhaiBLYW5kcGFsDQoNCj4gDQo+IFJlZ2FyZHMsDQo+IA0KPiBBbmtpdA0KPiANCj4gDQo+ID4g
ICAJUElQRV9DT05GX0NIRUNLX1goam9pbmVyX3BpcGVzKTsNCj4gPg0KPiA+ICAgCVBJUEVfQ09O
Rl9DSEVDS19CT09MKGRzYy5jb25maWcuYmxvY2tfcHJlZF9lbmFibGUpOw0K
