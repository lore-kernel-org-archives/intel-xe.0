Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55157606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 09:10:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SQAQleC+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 160BE10F287;
	Mon, 21 Dec 2026 09:10:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0A7C510F15A;
 Mon, 21 Dec 2026 09:10:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797844208; x=1829380208;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=O8BT8SbcdVun83GlBoXKcAoAmQNQ6wiqInqOVVSSK1M=;
 b=SQAQleC+5mZgbfHT7qZxElj82JWLiUlsnBXPu0JSKP+HsAmh3OZDBrHI
 2jZPglqftIq879MSy9hv21ShWywYsKP+yduX3IR0AEFQtNxgkuGZP7l5c
 z2z2j11cJ++r2PbuqsE+eFePE8OYHAIfhK1bmEszehrw+YhpwzaJVlsH8
 4la+uhCS0VHzwBfLS13xmerCfFJqO/y1STu5h6fybTZBvpu2DqtRpm7Br
 u8QiExRqrygGF9ndUO4O4i7fds0AGS2MCCFPCrAEJRELoAA7Xdf4BoFkP
 inAaZJhFs534XiaDETALPrVqRamuNHzh2B4SXqa8J+Cz3ULlFa5YXLlGo g==;
X-CSE-ConnectionGUID: VOPpxvZzQHqXoDaamtpn2g==
X-CSE-MsgGUID: RdbONVkfRUWBRsKxDsyIKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="7057413"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7057413"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:10:07 -0800
X-CSE-ConnectionGUID: RqrOejN/Q4uaOyJwZ8SGBw==
X-CSE-MsgGUID: Cexy8bE4S/aYeQlqpx3cEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19190208"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 01:10:06 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:10:05 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 01:10:05 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.28) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 01:10:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OIbJm8zbcxvL1Ap3lb5QdOr45euIhe7QW/huumZgcLqGcBWQDwZbqBKTQOKJCERD0yBIbI/hHqpGTRj//INqAr6v8GOJUdVEGS6ejDaf2rF2IRU14Wd0tdL2qf1ohSRFwcM6Q62GpnlXS4bTf4Mo/dXWFiDI/YX7wF4W0DCnJzcdptVpm2GyjbrUTv1emfenmujp6HF7H3psEH1Q7Qzc3FC2geXegDJ7iAE3RL72Dm10XG8sb+NTSgstcQLeBHeO311z7JFrVf69vT7wDuhCLSKLz5pV3KKZxZV1IC3+1wFbZ1m1TdVgsOPZZ8jbYYZRisS4OpNGQzTLLQ6FN4RZuw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=O8BT8SbcdVun83GlBoXKcAoAmQNQ6wiqInqOVVSSK1M=;
 b=Pc8LHaxDXKC5MmKwpT3EuVDe+AjGqdrd1S1zWe5uAPeUnYTI1fRuyOzfvjOOx/MmsxYKZjaNcXE/wokgJ7P4D3PSdnmJRUAea0melQVpXZFGSOhUTm+qRVUlYatun1yh6tJHHReiHMkKd47p8RqsYKvoowSgyZ3HzM73xmp1RBbjHj9WQCps13ziP6HmhWcoQzZd6xF/vloNLvYV8PS72I+/1s9yOpfRY4X1WCxn/hjIIXWXv18UYMCA6QZP8otXzm0hSf8YfJAHc0pRXOr+Okc4qse4hpQgSCrmcc+gzH0JEx8SKdF2yBzHbRV1GkLhn4kwMOQSAr/NEGe1DQtAKA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by MN6PR11MB8218.namprd11.prod.outlook.com (2603:10b6:208:47c::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 09:09:56 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 09:09:56 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
CC: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
Subject: RE: [PATCH v5 5/5] drm/i915/psr: Disable PSR with joiner when the
 trans push is used
Thread-Topic: [PATCH v5 5/5] drm/i915/psr: Disable PSR with joiner when the
 trans push is used
Thread-Index: AQHdjh7RrCy5B/XGZ0y/4vA4zsHgB7diyUEAgARiT3A=
Date: Mon, 21 Dec 2026 09:09:56 +0000
Message-ID: <MW4PR11MB6570FA1F41FC6D54EFDEF840EF592@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <cover.1797337994.git.mika.kahola@intel.com>
 <2577694bad3e69d992d8e09c690d5e87b97cf459.1797337994.git.mika.kahola@intel.com>
 <8905dcf1d1d03006e580045427c84082afec9577.camel@intel.com>
In-Reply-To: <8905dcf1d1d03006e580045427c84082afec9577.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|MN6PR11MB8218:EE_
x-ms-office365-filtering-correlation-id: 51192d35-7e7b-43de-99c3-08df5f422e8d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|4143699003|5023799004|11063799006|22082099003|18002099003|261028144727099003|261022105027099003|261021121427099003|261102123227099003|261009223027099003|261026140227099003|10067099003|38070700021;
x-microsoft-antispam-message-info: DuXQqpMXLpuKTOfrrT5MNhitr3EMiQOQvgFX1OqtPwrHQY9qxGfwsXyF/OZ7V+2qYOD05NJNje8jtn1Hsg6hVSaMSx1ednBqmDw/2OPgY5622YQwsvv4UnjyNViiYy1nXPYgHeCkIR/p2I5wUWx/sDES2bFc417rZdOW19upgpaULAAgbSj53YBgH8jL5tFyo0bsqZViwfe369CwHcsXL5EvLJhb91K5bf+iypU+Lfi/EPYOPgrypXZU9tWMS7FQ6sEKIpvYfTZklKUz0Vn1RABFuTMxRzixiXrJcX2kfHlGS5s0myLSd8+Z9Wb4CdgMURHVaX5Eu77oaw4Gd2pUIDuchq9t3dYLZYnCIrv0gyrcaxnWoE5Tvawl36IXTx5wp8oFkAHEUxE8hbjbz9Z+4a2gQE+viWjsSrTH4QTuSLIKahaWp1kE13bhxuC9SzqY1w3MDszitsCZsxYNkwJdZ8WjniwjsrIcoLmDLTcjTRwp6Kc0Cc/5z8MThnFc0FierlCS4Lc5sl3psDzeiV2WoJDrhBNiSR9mIJjkimXcdEFD1HPljAuuPXtjjxgX89RHhD8ygXGS2F87S9AhTJKRYTeFWBaiTP9hBJwsBsUW86+Q54aOpmIvRRqKxiP4eRAskrAWQThB8mKWuE8jFGEctfG1xL8xNQRwBawk4woox6nptLY7Wp2eGoN6HdzIUNA6SDrn5FF4WRRdVIcTyb3q3mZAuDv0Y/ADZDATmwE3Kg0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(4143699003)(5023799004)(11063799006)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ZFVxS2QzRkVEeTdsdVBtczFFd0ZNK2pWWDBDWlhqSW5LelhreXNSVHpGK0VK?=
 =?utf-8?B?a0MrSFRpazhpSkdlRDdPcUZFOFhNTkZpQlBEaEJmK3J1M1BQa1ZRMG9KdTMw?=
 =?utf-8?B?anpkNE9uMDRVaEdLdUdpaUFid24zSTNpK3BCVUpEWW8vSUY5dWMreEtva2Mz?=
 =?utf-8?B?eTlPbEFBTitKcTVHSkhuaHhOV1BJUm1Rc3dGZnlzbXB5RWdLZy9GUnVWelBG?=
 =?utf-8?B?YWcra2p3cUN4L2gzSkM1U2dvby9KbFFGSVl1VWZ5SjFHMkc0Vnl6bk1ackpH?=
 =?utf-8?B?eTBsdkppY2pXVnNUZ2lLeS84bUdaNTg2Z1VkTGNWZEVlelB4NHBTeTUyTnVH?=
 =?utf-8?B?VHNaMVZsd0VyZlZrUDBQWjNqRWUzODAxajd2cUlqdlo0UTBuS2w5VXhFaHZZ?=
 =?utf-8?B?S0JlTVgrb1YxcFhkb2tOdkhXaHFkMkZqdlNjdm1uRURQQldKT3ZGQzZ1VGx1?=
 =?utf-8?B?bHZMQmJOWlQxOHFQcjZCQ1I3TndWYjhqMHpvL0FDNEEwRXNGM1VsMmFha2Jv?=
 =?utf-8?B?aCtmcUVlYUNJMGl0YkJZRkFvWktWM1E5SHluWXpMZWVKS2l2b1Q1OFk2VW45?=
 =?utf-8?B?WU5qZ2QwY0dhbFNZL0lJcWloMkJmZzlVRk45bW5xVGtybnc5bytHN3g2MHZj?=
 =?utf-8?B?OFBnaUFzTzVLY1UwS0Z0aW0xcndUWG02bUtTM0crTFFZVFB2cDU4cVRiU01F?=
 =?utf-8?B?NVVQTlQxWHNzRzNxaUt5QldZOHhBVUxtaEd6aEdaN3BqWTFaeWhWSVBYd3pv?=
 =?utf-8?B?YmpJb1lRZVFTVjE5V1B4QlN0dHRxdVJ6cFI3cndsdk0rY0xmcjd4ajc0WFVU?=
 =?utf-8?B?c2lPd2FrR0FocHZibzArdlUxMjVOakRaS201aXk0Wmt4NHRGMHJwd2RhKzU2?=
 =?utf-8?B?dCtlenVocm1kSFEzWVlIKytTdEhkMnUyU01YWWZScGRrWlNyNzUvYzhBYVRS?=
 =?utf-8?B?ZCtwYXFUMGRLVnNlcjJNMmoyTXEzYkNod00yZk1tY3lGZ1VHV3NXZXRXNFZl?=
 =?utf-8?B?TkxLUzVreFRSMmF6MFBZbGlOVGprU0VRd3J6Y2FrRi9kdm1iemt2bGxrZHpV?=
 =?utf-8?B?azdjTERqU0dvZ2dLeE5kM2x3YUxlRC9sYVN2Z2t3TGxHWG42UmNNUkpDZjRv?=
 =?utf-8?B?eUh4dU5FMUdFUTFheHgwekpKdkxTL3lYSnhtazlhTFNKamRDMWEraFIycjR4?=
 =?utf-8?B?WEVVdVpZQUluRVB0cFlsUWY3RE92ZWlTMWNTME5RVy9WeGp2UmkzM2RxeUFR?=
 =?utf-8?B?SDB2YTNBelBseGZPcTVia1J6SitOMXVqNXMzVTZDVjFOMldJYkRrcjlLMHpX?=
 =?utf-8?B?THdXZnI0MExTcjY1WThZRXBicDlaMER6eWJ4bHlyMHdhMkNWMHkwSS81NVBS?=
 =?utf-8?B?NFBBa25zWVNhL28wSmFLSkNFc3BnOW9Ba1VZL0lmY3JXdHVEYlhubUFTNmN1?=
 =?utf-8?B?UHd0djRHSWttbWhUaGhjWFB5WElJT3ZBT3hObXpxR2kwWjlFbWFHWlUxb3Vh?=
 =?utf-8?B?clkxV3hlaHhPZGl1RHNFUGc3anVHbHE3STRPc3hvYzVLWXFHMUxFWHZMeDhV?=
 =?utf-8?B?QjM2YWdHek9INVdSTDdCNjFTQVY3ZWtZTFNsYnFvSExoVzVZOGdBdUFMSXNz?=
 =?utf-8?B?djYyamJhVFJoeWJkN0dMZE0zQ0ZJR3ZDMmFtY2RFRm1YOWZpMjNCZXhGUWxr?=
 =?utf-8?B?dVVjMnNydEpjMDQwQ3B4MmtpcmszRzZsb1N1WStpVSs4Qlk4R3NhMjkxTE1z?=
 =?utf-8?B?V0l0ZEFUV2NyNmJFdVN4b1BHMXIrWjBkekVEeC9MVW0ySDJmcmUxbC8vb2l6?=
 =?utf-8?B?S083Y2hGRFF4aCt6V3FSRHoxdDU0azRUYzNjTi9IcmRGeUc1NExCRjRCNTJ6?=
 =?utf-8?B?a1hXWHFnRUZsNnRUNk9CQjV2RnRNS1hHSEp2NWNzVld1NURXL1pHdFNtNE5h?=
 =?utf-8?B?bG9vOUZ3dEdJVVIwUGVYNitJZE94eWR2blI1bGNzNEwvMmFGeEJENXZra1hE?=
 =?utf-8?B?UHRuMjQ0K2Nyb0t0czhreC8yL0RMcjJVS1JIWC9yWTZWV3dHY3dxdUlCUFpX?=
 =?utf-8?B?aU1JVkZqR0Urc0NZalJSNUlraTVFYWQ2U3hDY1lVZXk5MFdVcE9LeC80dEVo?=
 =?utf-8?B?cWVaVFU0azBNSUkwbWR3K0E2SFRVWlVZbDFXYjF4SVZ1MWlpUlBDVXR6cTl3?=
 =?utf-8?B?Y1BnamRqRnVoZUZiSUFQaU9kcDc3OWQ5MXlPUmpHZkRPSTZ2MzROL1RZbUxZ?=
 =?utf-8?B?QTZxbzNqaFg0azVva0dKcC9aQmtMM3Z4WXBhYk10REZSUzF3ZFNXL0xYU2Ro?=
 =?utf-8?B?UkRYbWhaY2syTjNScDUyMUhyQWF0Qm1NMUpHMFoxUWE2R25CdlZiUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CkbB1u+pp9yOsxy9N1+32Ja9s2sVUvQYX3LGLborn1TXBCSBBH6DniJHoAVNIucYfrjvXAm5jM9q4XZYHEkbrXdNvmPAohpolCfh6bnp+6AONcw/Sm9NMdSzwxQcZq8PfZYWR8oU4qH66JmIzASYPKdXqMRwoG1I2CWv8s5CreiYIvyb+RnXtIAc2XZ9FY0UXXVnxwD0PW7TXwAx72ZxfjgQQGXP0rTvGGEhVvZsaIBJeYUEtBXnngR3PoCHutE31le3Mzo9OkjWRXtlk9a38YhXrZRueSM18pPORdPZtVkxLN4cjhm/nDqHJ3HWjURUxTVlXUUpaqLH5IsxWcKzPQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 51192d35-7e7b-43de-99c3-08df5f422e8d
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 09:09:56.3013 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: uKlqkJm5jHuHz1CRYbUz2vf8hcCKbOS25IMumc1JHWx65+SYmo2Fa8rSE1mgC7Jne1etT9H1Xy5ldNg3on0Rpg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR11MB8218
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBIb2dhbmRlciwgSm91bmkgPGpv
dW5pLmhvZ2FuZGVyQGludGVsLmNvbT4NCj4gU2VudDogRnJpZGF5LCAxOCBEZWNlbWJlciAyMDI2
IDE1LjIyDQo+IFRvOiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IEthaG9sYSwgTWlr
YSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9y
Zw0KPiBDYzogdmlsbGUuc3lyamFsYUBsaW51eC5pbnRlbC5jb20NCj4gU3ViamVjdDogUmU6IFtQ
QVRDSCB2NSA1LzVdIGRybS9pOTE1L3BzcjogRGlzYWJsZSBQU1Igd2l0aCBqb2luZXIgd2hlbiB0
aGUgdHJhbnMgcHVzaCBpcyB1c2VkDQo+IA0KPiBPbiBUaHUsIDIwMjYtMTItMTcgYXQgMTI6MDQg
KzAwMDAsIE1pa2EgS2Fob2xhIHdyb3RlOg0KPiA+IE9uIGRpc3BsYXkgdmVyc2lvbiAyMCsgdGhl
IFBTUiBmcmFtZSBjaGFuZ2UgaXMgc2VudCB3aXRoIHRoZSB0cmFucw0KPiA+IHB1c2ggZnJvbSB0
aGUgRFNCIG9mIHRoZSBwaXBlLiBKb2luZWQgcGlwZXMgc2hhcmUgb25lIHRyYW5zY29kZXIgYnV0
DQo+ID4gZWFjaCBvZiB0aGVtIHJ1bnMgaXRzIG93biBEU0IsIGFuZCBub3RoaW5nIGd1YXJhbnRl
ZXMgdGhhdCB0aGUNCj4gPiBzZWNvbmRhcmllcyBoYXZlIGFybWVkIHRoZWlyIHVwZGF0ZXMgYmVm
b3JlIHRoZSBwcmltYXJ5IHB1c2hlcy4NCj4gPg0KPiA+IEtlZXAgUFNSIGFuZCBQYW5lbCBSZXBs
YXkgZGlzYWJsZWQgd2l0aCBqb2luZXIgb24gdGhlc2UgcGxhdGZvcm1zDQo+ID4gdW50aWwNCj4g
PiB0aGUgRFNCcyBvZiB0aGUgam9pbmVkIHBpcGVzIGFyZSBzeW5jaHJvbmlzZWQuDQo+IA0KPiBX
b3VsZCBpdCBiZSBwb3NzaWJsZSB0byBkaXNhYmxlIHRyYW5zIHB1c2ggdXNhZ2UgaW5zdGVhZCBp
biBwaXBlIGpvaW5lcg0KPiBjYXNlPw0KDQpUaGVyZSBhcmUgYWx3YXlzIG11bHRpcGxlIHdheXMg
dG8gYWNoaWV2ZSB0aGUgc2FtZSBnb2FsIHNvIGl0IHdvdWxkIGJlIHBvc3NpYmxlIHRvIGRpc2Fi
bGUgdHJhbnMgcHVzaCB1c2FnZSBpbnN0ZWFkLg0KDQpUaGUgY2hhbmdlIHdvdWxkbid0IGJlIGEg
YmlnIG9uZSBzbyBJIG1vZGlmeSB0aGlzIHBhdGNoIHRvIGRpc2FibGUgdHJhbnMgcHVzaCBpbiBj
YXNlIG9mIHBpcGUgam9pbmVyLg0KDQpUaGFua3MgZm9yIHRoZSByZXZpZXchDQoNCi1NaWthLQ0K
DQo+IA0KPiBCUiwNCj4gSm91bmkgSMO2Z2FuZGVyDQo+IA0KPiA+DQo+ID4gUmVwb3J0IHRoZSBy
ZWFzb24gaW4gdGhlIFBTUiBzdGF0dXMgaW4gZGVidWdmcywgc28gdGhhdCB0ZXN0cyBjYW4NCj4g
PiBza2lwDQo+ID4gaW5zdGVhZCBvZiBmYWlsaW5nLg0KPiA+DQo+ID4gRml4ZXM6IDgyYTI3Mzgw
MmUyOSAoImRybS9pOTE1L3BzcjogQWxsb3cgUGFuZWwgUmVwbGF5IGFuZCBQU1IyIHdpdGgNCj4g
PiBqb2luZXIiKQ0KPiA+IFNpZ25lZC1vZmYtYnk6IE1pa2EgS2Fob2xhIDxtaWthLmthaG9sYUBp
bnRlbC5jb20+DQo+ID4gLS0tDQo+ID4gwqBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX3Bzci5jIHwgOCArKysrKysrKw0KPiA+IMKgMSBmaWxlIGNoYW5nZWQsIDggaW5zZXJ0aW9u
cygrKQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkv
aW50ZWxfcHNyLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNy
LmMNCj4gPiBpbmRleCBlYzAyYzhiODFkZjUuLmJhYmY5NGI2ZWEzMiAxMDA2NDQNCj4gPiAtLS0g
YS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+ID4gKysrIGIvZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiA+IEBAIC0xODk3LDYgKzE4
OTcsMTQgQEAgdm9pZCBpbnRlbF9wc3JfY29tcHV0ZV9jb25maWcoc3RydWN0IGludGVsX2RwDQo+
ID4gKmludGVsX2RwLA0KPiA+IMKgCQlyZXR1cm47DQo+ID4gwqAJfQ0KPiA+DQo+ID4gKwkvKiBG
SVhNRSB0aGUgRFNCcyBvZiB0aGUgam9pbmVkIHBpcGVzIGFyZSBub3Qgc3luY2hyb25pemVkDQo+
ID4gZm9yIHRoZSB0cmFucyBwdXNoICovDQo+ID4gKwlpZiAoSEFTX1BTUl9UUkFOU19QVVNIX0ZS
QU1FX0NIQU5HRShkaXNwbGF5KSAmJiBjcnRjX3N0YXRlLQ0KPiA+ID5qb2luZXJfcGlwZXMpIHsN
Cj4gPiArCQljcnRjX3N0YXRlLT5ub19wc3JfcmVhc29uID0gIlRyYW5zIHB1c2ggbm90DQo+ID4g
c3VwcG9ydGVkIHdpdGggam9pbmVyIjsNCj4gPiArCQlkcm1fZGJnX2ttcyhkaXNwbGF5LT5kcm0s
DQo+ID4gKwkJCcKgwqDCoCAiUFNSIGRpc2FibGVkLCB0cmFucyBwdXNoIG5vdCBzdXBwb3J0ZWQN
Cj4gPiB3aXRoIGpvaW5lclxuIik7DQo+ID4gKwkJcmV0dXJuOw0KPiA+ICsJfQ0KPiA+ICsNCj4g
PiDCoAkvKiBPbmx5IHVzZWQgZm9yIHN0YXRlIHZlcmlmaWNhdGlvbi4gKi8NCj4gPiDCoAljcnRj
X3N0YXRlLT5wYW5lbF9yZXBsYXlfZHNjX3N1cHBvcnQgPSBjb25uZWN0b3ItDQo+ID4gPmRwLnBh
bmVsX3JlcGxheV9jYXBzLmRzY19zdXBwb3J0Ow0KPiA+IMKgCWNydGNfc3RhdGUtPmhhc19wYW5l
bF9yZXBsYXkgPQ0KPiA+IF9wYW5lbF9yZXBsYXlfY29tcHV0ZV9jb25maWcoY3J0Y19zdGF0ZSwg
Y29ubl9zdGF0ZSk7DQo=
