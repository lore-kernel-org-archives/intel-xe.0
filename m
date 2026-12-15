Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9CDC6606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 23:35:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZOLitBaJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5F7B710E12D;
	Tue, 15 Dec 2026 23:35:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A65010E12D
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 23:35:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797377710; x=1828913710;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=DsRbp33LMbq60ynxc6/W1z2su5kbzWSTClv0xNpIjAM=;
 b=ZOLitBaJMCSDK3mp+tYaH+KQ3zZHFTv1msxm3xl64yosuxYOhSQ0U8DY
 467ZRMfpXXxSgguR6MsnhQLUrB+hYOEZipJpfsgXhbauOj0QzLfpgjpGu
 hfljn4da9LFLOXL0btcWTYiHzNwTjzBOyfc7XYkewBtQdSvnsYMNLwoYZ
 yUTvf3qQ+hVUwBbiQJmGiMGJlZyv3N5/9F9faza7iukS0JB/ysK7jp/Pj
 ox/DnwB5KJFcA0Ctc3ltFs+PzeIvl3fXLB7kCXHTTj+eh3a5sDk+mk1LN
 HsRqZdmtXF8Vy5PmXtaFRuHKY6SpvOiXML45qqBkhzSwgm8p0+5b8L/u3 Q==;
X-CSE-ConnectionGUID: fT9+UBvKSyqwJwdaHCr3zQ==
X-CSE-MsgGUID: qtCeLXu8TaGoIT08QvxfKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6341352"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6341352"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:35:10 -0800
X-CSE-ConnectionGUID: Dq8MT8OMQ42z1iuzvnfrCg==
X-CSE-MsgGUID: A8DwTy02S1ayls9A4O2z+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17370940"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:35:10 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:35:09 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 15:35:09 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.38) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:35:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GF9QJmdwtsGH5y+ZONLL/P+CmiANzcKm1Cg0X0rdPNcLyQFcz0v8Foj3Gr0hkDm4xksYnhgOclnC/zVjflgzJsogQz5zu/nHydl9ClmsqMXC3OV3I/H4owcf4dQQYb0RhJ77M5TOwjVidmF+LL/rCpCRxYv6esuUMb1bxlVOngaNR7RqmF5XPh3leV7e8Grg+r/YIF7LrlZtWWFEPWuwQ5ZeLDE2CH8REzHsw+89+V5dF9eZQhlHHHUtHogwcVI/AtVEoMLN2mM5ch42k/R8fe0Ov1xbe61PW6PK7GNX2iVRI/ZYRXY/4SgHbt1WX9uyNHBfX+5fyjrxxnf8VGOdvg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DsRbp33LMbq60ynxc6/W1z2su5kbzWSTClv0xNpIjAM=;
 b=CmRbW8+wkZE5bBlPNBgt+U09+C+Q7wva8FA8NfA6eNNm5G0KGcO1XNJU1OHQCvClEK8R/EG23UfjsHIH5TO7unCrK5YsoP5nAaKK/1vVT2MKOaEzIzJl/ZcNK2KYMnEVmVwRFqBDv+jJsr+YXd3+PHyNVTOAZ+gTH9Avdt8S6Uzpu9JyI02O1miFtmwEYsCPvEKdYL+EAYh4rjMcn3x2H8qVKPlvbbC5dMxQL5nahVkby8322NAWEV8rXK1I2frrHEHpkryTFVJMQ4OIRsxrAqfgnvI0XSpeGO5ryEbFFxBJtbRpWLJK4lNcNN8jw5VyXKPiipUl6m7Ogqej7GtHSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by IA1PR11MB9496.namprd11.prod.outlook.com
 (2603:10b6:208:5b3::12) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Tue, 15 Dec
 2026 23:35:07 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 23:35:07 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "Roper, Matthew D" <matthew.d.roper@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Vivi, 
 Rodrigo" <rodrigo.vivi@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>, 
 "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>, "Yang,
 Fei" <fei.yang@intel.com>, "thomas.hellstrom@linux.intel.com"
 <thomas.hellstrom@linux.intel.com>, "Vijay, Anoop C"
 <anoop.c.vijay@intel.com>
Subject: Re: [PATCH 1/2] drm/xe: Only set up media interrupts on the primary
 GT when media exists
Thread-Topic: [PATCH 1/2] drm/xe: Only set up media interrupts on the primary
 GT when media exists
Thread-Index: AQHdjM7AFCettkmhCUyKzfG/86pKcLdepXkAgAAauwA=
Date: Tue, 15 Dec 2026 23:35:07 +0000
Message-ID: <2cd0e52a50e4f8357f3e2394b7f8fce312c2531e.camel@intel.com>
References: <20261215195855.43321-4-stuart.summers@intel.com>
 <20261215195855.43321-5-stuart.summers@intel.com>
 <20261215215924.GA6134@mdroper-desk1>
In-Reply-To: <20261215215924.GA6134@mdroper-desk1>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|IA1PR11MB9496:EE_
x-ms-office365-filtering-correlation-id: dcfd1209-06a0-4625-a46e-08df5b040d97
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|38070700021|10067099003|261009223027099003|261021123027099003|261102123227099003|261026140227099003|261022105027099003|261021121427099003|261028144727099003|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: 5iRwdEulyI/zeylYjAYYTzsPKvfypedD/2E0kE79GpsjhhafmbcTuTt0EkyZKuGJ80GbqmMdt+npv0gMtVttq8X3BTLo3wVEzFvliAkRNyp5qO5u9dHn5ezMXeOAUVhsL/fgpcigSLxFphivlQCXb96A8LI69A9L5oi+b5kp2PvFlaZ2BvK1gtTqo+qh3T4YKcTLm5gx04+ddDncpHrtCk/VfMRtrwVVmGJgf1h0TDn8OlCAsNEAheSNjWO19E2yySv6KALhAKs4Z9+SAim9dVtARXuVsQSz99MHAtszKVy0Htz8fd4Ct9FohcjgXwl5IDTdh/W/izqic0GltCvus3FAuYC+KwivIn8qIVDbIBCXOk2x2hEPrDhvtYlS09sQO3qyCqsrFx/H9SBBer2IP5r10W18rTho1RcLQodHbTs8etN6wehrqd5gy1119HEVMGpKota//OlA0fxqQbHxinl18CmqyYjLnSSVqRncImrb3src/Xahzc9BrIFZW5LpBBKYmYHEuHZB+BjpllGy0X+Z/e66UmcIR2CANMKdxRgKdr6IIc6TG4U+oscOhFsWQir/Atx4D1s92uDDNgU0Dwieuj4D9oPQJMaJgjkctZAd83vcDsLGbCjh869GVpNQQOFZBA3fVyCH/MXO4VUaxY7onQzBrAAUCeQsC6KFbAVSZdAddxtJvi+rmjUioz4jt/6vdphf1VjWqH/Z2IrT1w==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261009223027099003)(261021123027099003)(261102123227099003)(261026140227099003)(261022105027099003)(261021121427099003)(261028144727099003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WWN1N284NGlzQ2xEa1d2ZjZzL1UrODhCcHVZaEZnZGMyYnVNTjNkR2xQd2tR?=
 =?utf-8?B?SGxOelo1b0RLVUlsSWR1SGNWVGdTVVFKbENVSHlpNW5mRlpXaGw2M0JTMEh0?=
 =?utf-8?B?K1Y4aHFIY1dsR0ExVzZGUTJVZ3ovVEJSbHZ6MW1wcjZrb2c0SGRCekQ1Zmkv?=
 =?utf-8?B?dzZESlRxMGxjQXJiR1dvdlBWUDNFQ0xqb3ZrWk1hODRPRlozYTEvbnZuQWVY?=
 =?utf-8?B?SWJxbGxQejcwN01VV1loaWJZc0lFckU0ckx0ZVFENDJVYlNZYVZjL1NjSndN?=
 =?utf-8?B?ZHVvaldFSnZlVjFQUTVLYWNBdkJ0cEZuRTQ3RjFhazlvdU1YcVljak9KRW9O?=
 =?utf-8?B?eUl4SzNuS2RIOTZBYTJ2YXY5L2dqNWtNTGdZa2tpNGZLZ0VrZXVFQXlHbEtu?=
 =?utf-8?B?NU12VEl4aHJRNGtkNW9lWklmMzNYcFJZWWFFK1lya3pLNUlxTkhHSUw1WG1m?=
 =?utf-8?B?b0cyejJUNlFQWGpZTFJJLzZVQyt2ZmFBLzJoSndHL25wMTA2elI3RmRCemRP?=
 =?utf-8?B?VXM2M052N3ZaYjZTdnU3MXY4bnAvbm5QVTBPNXJBZlJUdGJBOFJHVG5CVStN?=
 =?utf-8?B?VGFoTTRoT3BNS3FUc3dBRERGaHV0UzM4NDBQdGkzZG1SS1JQN1dJaWNFODdT?=
 =?utf-8?B?VURmTHExZU5iZHFrUlZueFBTa3pRZllBK3lOWVpJRmtMZnlBVFdvS2ZWNmhj?=
 =?utf-8?B?cVZwSmk3S3E0ak9ha2tRTTEzajRyUW55UEJuWEJFVUxlZ281UmpYVnp4N0JQ?=
 =?utf-8?B?Qmw2UlNJenJBbHJFVk9DOUNsSEx5M2cvSEprVHE4MWUzcjhVRFk4aWJJV1Vy?=
 =?utf-8?B?MlBleUlmcDJoUkRKWld5enR3cTJCbE1JTW9zdG5Xa054bU5aN29KeWRaWVZm?=
 =?utf-8?B?YWx2Zm5IQVZ0bXBZVGdROC9vNzVTaE0zUzhUM0R6MUdqSGNidHVmNzdkNXBY?=
 =?utf-8?B?VnhpWEo5bTJwQzNGMFRKaGhzN3M5SzlYNVVnR3YxaGtzaHV1NGZsTklVdVFj?=
 =?utf-8?B?YlJ1ckp3UnJIbDlNRHpFa3hyOHQwdTBLZHVCWDJVN0kzN2ZJUVlBa2VCNnNq?=
 =?utf-8?B?aFlUK2V5bTRFaXM2NmpwMXZFaW1jZGJzMlRxaUUyYUFhekNTL3JlNkUweWRG?=
 =?utf-8?B?WXZtdW5BNGdjaEl4ekIwM01YT1pGZ3lnaWM1YnpMS1R1TjBzb0t6eVRzYWNx?=
 =?utf-8?B?ampsZmxneWUwcS8rUVVZeDEyNFJ4VlZ6UUJrRk13MUZEaHFRRzNBVFdYU0J4?=
 =?utf-8?B?My9YTUZ3WFpPUjVDREpBYXpVK1hQUUFLMjVyM2J2QVV3WEg4VGZNV3JPZStS?=
 =?utf-8?B?TlczTWVlQTVab1U1RzVBZXE2VUFVaG15ZnErNVpxcDFrZHRKT0U5VGwwZE1q?=
 =?utf-8?B?UHNGMkJ0SzZVRml3RmhtYjE3SWFzQjZ3Y1VFdlZodnMzSFdGemdDM0diVVFt?=
 =?utf-8?B?ekpWbEhMcXd2QXZ6YlFuN0tOTHg2WktqbEYxRWZGNjZrbGc1cEZaVzV5Z2di?=
 =?utf-8?B?UzRiaTlKa3VmbGdHOHU3dmcrOEZxMG95WHo0dTFnVVdRbjQ0MUMzcHM0dUho?=
 =?utf-8?B?SnNuQk1XS1kwLzNIdjFrdGN3TVZFSXYrdXR3RjlpQ1hsNkhwdFNHRTJKUTRW?=
 =?utf-8?B?aFNLbkhpSWczc3NIbDdrRTRhSVBYVEZTb3B4TVZURDgzZnY0SU83YkRtUkw5?=
 =?utf-8?B?WGRrY1BwYjluV3dCTkJRK0RBV0dsRnpqVzZmV1Y1c1VXRUZPb0RCMlhCR2dS?=
 =?utf-8?B?WVF6bmhVMXA4eEhBbG5BVmUwVDlrVHFNZDlXTjN5YVVxdXVheUh3T0tzakpR?=
 =?utf-8?B?L3JBWFU2S3JOWlc4d1BpTnRJQTF3VkpMNXJTbWRxZk4yQWNpVXBNekp0QlFL?=
 =?utf-8?B?QSthNnR5WGphcUdFZ0VGVUZYbUdpS0FIcktRYUR2N3ljTnBONis2bUVVUUMv?=
 =?utf-8?B?aFpBelNFUHZOQVJjSERoUTJndlNQWUk1VlIyRndXem9QdTBNalEzZHdSdVVY?=
 =?utf-8?B?cy9MbU5lVmFqUHpSVkQ5UHhRODhvVGtBUm5PUC8yVmRac3JTQkxiMmlLajBM?=
 =?utf-8?B?ZFhQUEJDSGNjZ09VUCt1czJxaGxVNGFoU1YvNzJ0ZkJGdWlQUEUxTksvT3R2?=
 =?utf-8?B?UHVsY3A5N29oSGVYYVU3WXhTTWdWRlRZK3I0ZmJuZWVZamJ2Q1NEeUlkbXhY?=
 =?utf-8?B?TlJib1NTbnQwRkFXOE8ybjNsUVZlWGtLRW9LWDRiL1U3TTdLbnZTdTJFeUVV?=
 =?utf-8?B?T0R5aVlyaVRRV0x0QmZITkFhYnVidGplMnN4QVljQTdSUVZSZG0zQ3VFNVFU?=
 =?utf-8?B?anIxRFBDS0VmUjdsVVMxSzhLVEVJM3BpTFlUUzFvbjFwV252NmJvYThiWm84?=
 =?utf-8?Q?SZRIosEeGaSBSFq0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <11D9A7E0F6FD9E41A039F8929168AC9B@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Pwq1Z7quFyQsrfKeTaLNlwOuG3+uYjFcqCSzIHNK91z+FzYyJGovWcH+LXJcBQ6+Y9oJq0gS56KVPH4itCbc+CA3zgbXy/b1if8N4a0m4we4743Vi2dRWdwAb6u5DzZIlS7JPMrhXxr2tYr2vyGgcWRFGMNytIGJU2Efo2VMU6lFeXVOix+Pzcjywd7t13BVT8sWVCzkLKcJojZlfCEkPzTFUETLQI1eccPy501DLSolSX1kC97JXIiUO5TtH/SBRcoZacPOmHE9Fb/5Ty5+DyeSDGKPUY3ssM0g8Zje7LLfnl5EGEgWM9GBnCst1+tmlboFaQX+pKGFf9dV+cfyhg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dcfd1209-06a0-4625-a46e-08df5b040d97
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 23:35:07.5595 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NNzaX2pF4qsG6I9fKm9eXtDNzxTL+BJ1zURIYh8smKbTrIBWDvriY9POKo0CmmLMZK+LBpZx/SPyNYlYSRFe6lLGa9o0XWNIrZdLj4JWyzA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9496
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVHVlLCAyMDI2LTEyLTE1IGF0IDEzOjU5IC0wODAwLCBNYXR0IFJvcGVyIHdyb3RlOgo+IE9u
IFR1ZSwgRGVjIDE1LCAyMDI2IGF0IDA3OjU4OjU2UE0gKzAwMDAsIFN0dWFydCBTdW1tZXJzIHdy
b3RlOgo+ID4gTWVkaWEgY2FuIGJlIGRpc2FibGVkIHdpdGggY29uZmlnZnMgd2hpY2ggY2F1c2Vz
IHRoZSBtZWRpYSB2ZXJzaW9uCj4gPiB0byBzaG93IDAuIFRoaXMgbWVkaWEgdmVyc2lvbiBpcyBj
aGVja2VkIHdoZW4gc2V0dGluZyB1cCB0aGUKPiA+IGludGVycnVwdHMKPiA+IGZvciBwbGF0Zm9y
bXMgdGhhdCBpbnRlZ3JhdGUgdGhlIG1lZGlhIGludG8gdGhlIHByaW1hcnkgR1QuCj4gPiAKPiA+
IFNwbGl0IHRoZSBIRUNJL0dTQ0ZJICh3aGljaCBzaXQgb24gdGhlIHByaW1hcnkgR1QpIG91dCBh
bmQgYWRkIGFuCj4gPiBleHBsaWNpdCBub24temVybyBtZWRpYSBHTURJRCBjaGVjayBoZXJlLgo+
ID4gCj4gPiBTaWduZWQtb2ZmLWJ5OiBTdHVhcnQgU3VtbWVycyA8c3R1YXJ0LnN1bW1lcnNAaW50
ZWwuY29tPgo+IAo+IFJldmlld2VkLWJ5OiBNYXR0IFJvcGVyIDxtYXR0aGV3LmQucm9wZXJAaW50
ZWwuY29tPgoKVGhhbmtzIGZvciB0aGUgcmV2aWV3IE1hdHQhCgo+IAo+ID4gLS0tCj4gPiDCoGRy
aXZlcnMvZ3B1L2RybS94ZS94ZV9pcnEuYyB8IDI2ICsrKysrKysrKysrKysrKystLS0tLS0tLS0t
Cj4gPiDCoDEgZmlsZSBjaGFuZ2VkLCAxNiBpbnNlcnRpb25zKCspLCAxMCBkZWxldGlvbnMoLSkK
PiA+IAo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9pcnEuYwo+ID4gYi9k
cml2ZXJzL2dwdS9kcm0veGUveGVfaXJxLmMKPiA+IGluZGV4IDE4NzE0MDk2NWU5My4uNWQ3Yzk4
ZTJjZjdhIDEwMDY0NAo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2lycS5jCj4gPiAr
KysgYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfaXJxLmMKPiA+IEBAIC0yMTEsNyArMjExLDExIEBA
IHZvaWQgeGVfaXJxX2VuYWJsZV9od2Uoc3RydWN0IHhlX2d0ICpndCkKPiA+IMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlX21taW9fd3JpdGUzMihtbWlv
LCBDQ1MyX0NDUzNfSU5UUl9NQVNLLAo+ID4gdmFsKTsKPiA+IMKgwqDCoMKgwqDCoMKgwqB9Cj4g
PiDCoAo+ID4gLcKgwqDCoMKgwqDCoMKgaWYgKHhlX2d0X2lzX21lZGlhX3R5cGUoZ3QpIHx8IE1F
RElBX1ZFUih4ZSkgPCAxMykgewo+ID4gK8KgwqDCoMKgwqDCoMKgLyoKPiA+ICvCoMKgwqDCoMKg
wqDCoCAqIE1lZGlhIGVuZ2luZXMgYXJlIG9uIHRoZSBwcmltYXJ5IEdUIGJlZm9yZSBYZV9MUE0r
LsKgCj4gPiBNRURJQV9WRVIgaXMgMAo+ID4gK8KgwqDCoMKgwqDCoMKgICogd2hlbiB0aGVyZSBp
cyBubyBtZWRpYSBhdCBhbGwsIGluY2x1ZGluZyB3aGVuIGl0IGlzCj4gPiBkaXNhYmxlZC4KPiA+
ICvCoMKgwqDCoMKgwqDCoCAqLwo+ID4gK8KgwqDCoMKgwqDCoMKgaWYgKHhlX2d0X2lzX21lZGlh
X3R5cGUoZ3QpIHx8IChNRURJQV9WRVIoeGUpICYmCj4gPiBNRURJQV9WRVIoeGUpIDwgMTMpKSB7
Cj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHUzMiB2Y3NfZnVzZV9tYXNrID0g
eGVfaHdfZW5naW5lX21hc2tfcGVyX2NsYXNzKGd0LAo+ID4gWEVfRU5HSU5FX0NMQVNTX1ZJREVP
X0RFQ09ERSk7Cj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHUzMiB2ZWNzX2Z1
c2VfbWFzayA9Cj4gPiB4ZV9od19lbmdpbmVfbWFza19wZXJfY2xhc3MoZ3QsIFhFX0VOR0lORV9D
TEFTU19WSURFT19FTkhBTkNFKTsKPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
dTMyIG90aGVyX2Z1c2VfbWFzayA9Cj4gPiB4ZV9od19lbmdpbmVfbWFza19wZXJfY2xhc3MoZ3Qs
IFhFX0VOR0lORV9DTEFTU19PVEhFUik7Cj4gPiBAQCAtMjQ3LDE2ICsyNTEsNyBAQCB2b2lkIHhl
X2lycV9lbmFibGVfaHdlKHN0cnVjdCB4ZV9ndCAqZ3QpCj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoGlmIChvdGhlcl9mdXNlX21hc2spIHsKPiA+IMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGdzY19tYXNrID0gY29tbW9uX21hc2sgfCBH
U0NfRVJfQ09NUExFVEU7Cj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqBoZWNpX21hc2sgPSBHU0NfSVJRX0lOVEYoMSk7Cj4gPiAtwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgfSBlbHNlIGlmICh4ZS0+aW5mby5oYXNfaGVjaV9nc2NmaSkgewo+
ID4gLcKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBnc2NfbWFz
ayA9IEdTQ19JUlFfSU5URigxKTsKPiA+IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqB9
Cj4gPiAtCj4gPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgaWYgKGdzY19tYXNrKSB7
Cj4gPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlX21t
aW9fd3JpdGUzMihtbWlvLAo+ID4gR1VOSVRfR1NDX0lOVFJfRU5BQkxFLCBnc2NfbWFzayB8IGhl
Y2lfbWFzayk7Cj4gPiAtwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoHhlX21taW9fd3JpdGUzMihtbWlvLCBHVU5JVF9HU0NfSU5UUl9NQVNLLAo+ID4gfmdzY19t
YXNrKTsKPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgfQo+ID4gLcKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoGlmIChoZWNpX21hc2spCj4gPiAtwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlX21taW9fd3JpdGUzMihtbWlvLCBIRUNJ
Ml9SU1ZEX0lOVFJfTUFTSywKPiA+IH4oaGVjaV9tYXNrIDw8IDE2KSk7Cj4gPiDCoAo+ID4gwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqBpZiAoeGVfcHhwX2lzX3N1cHBvcnRlZCh4ZSkp
IHsKPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHUz
MiBrY3JfbWFzayA9Cj4gPiBLQ1JfUFhQX1NUQVRFX1RFUk1JTkFURURfSU5URVJSVVBUIHwKPiA+
IEBAIC0yNjcsNiArMjYyLDE3IEBAIHZvaWQgeGVfaXJxX2VuYWJsZV9od2Uoc3RydWN0IHhlX2d0
ICpndCkKPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oHhlX21taW9fd3JpdGUzMihtbWlvLAo+ID4gQ1JZUFRPX1JTVkRfSU5UUl9NQVNLLCB+KGtjcl9t
YXNrIDw8IDE2KSk7Cj4gPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoH0KPiA+IMKg
wqDCoMKgwqDCoMKgwqB9Cj4gPiArCj4gPiArwqDCoMKgwqDCoMKgwqAvKiBIRUNJIEdTQ0ZJIGlz
IG9uIHRoZSBwcmltYXJ5IEdULCBldmVuIG9uIHBsYXRmb3Jtcwo+ID4gd2l0aG91dCBtZWRpYSAq
Lwo+ID4gK8KgwqDCoMKgwqDCoMKgaWYgKCFnc2NfbWFzayAmJiB4ZV9ndF9pc19tYWluX3R5cGUo
Z3QpICYmIHhlLQo+ID4gPmluZm8uaGFzX2hlY2lfZ3NjZmkpCj4gPiArwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgZ3NjX21hc2sgPSBHU0NfSVJRX0lOVEYoMSk7Cj4gPiArCj4gPiArwqDC
oMKgwqDCoMKgwqBpZiAoZ3NjX21hc2spIHsKPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqB4ZV9tbWlvX3dyaXRlMzIobW1pbywgR1VOSVRfR1NDX0lOVFJfRU5BQkxFLAo+ID4gZ3Nj
X21hc2sgfCBoZWNpX21hc2spOwo+ID4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhl
X21taW9fd3JpdGUzMihtbWlvLCBHVU5JVF9HU0NfSU5UUl9NQVNLLAo+ID4gfmdzY19tYXNrKTsK
PiA+ICvCoMKgwqDCoMKgwqDCoH0KPiA+ICvCoMKgwqDCoMKgwqDCoGlmIChoZWNpX21hc2spCj4g
PiArwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgeGVfbW1pb193cml0ZTMyKG1taW8sIEhF
Q0kyX1JTVkRfSU5UUl9NQVNLLAo+ID4gfihoZWNpX21hc2sgPDwgMTYpKTsKPiA+IMKgfQo+ID4g
wqAKPiA+IMKgc3RhdGljIHUzMgo+ID4gLS0gCj4gPiAyLjQzLjAKPiA+IAo+IAoK
