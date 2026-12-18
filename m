Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 997CB606A32F
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 13:22:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nS4W7aPG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 596F210E684;
	Fri, 18 Dec 2026 13:22:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A6A110E684;
 Fri, 18 Dec 2026 13:22:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797600122; x=1829136122;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=6EoUc71YXxgJZGOH3I+WW6Ka37tQqpFKNEymGXyEiDA=;
 b=nS4W7aPGUlLNPorikNA3Md5fEWyHVYeLenJGmyJdbJ5dMglDYVMI1RE7
 q7ciDJ8CuGkJijVDNzBLI1KF75ebVocun7VAXDEhWE53dlm6pzkU+E+qz
 QevpJNfUjoz5xkb8G5chMUSymtmRncX+Hd9DkZ+g29Jp7NvuIZDFCUb26
 p1YWXbpLp1Y/158NcYOV8QZ4zo+Df7+GnlXMz9mOgw9mtFuwLkI/bX381
 zvUIFhsVK5753bySiRZuYO3OJpqzmUhHSuKDgMX7wQt0iRg360fQJOJck
 Cc++98NVeD9/405cFwLZZkRr28bLg7dAdhO8oHzwAUOTDvp121gJCwWPd Q==;
X-CSE-ConnectionGUID: BGiwVatBR82kyrdudlDLZg==
X-CSE-MsgGUID: D3EJpmxCSGal+xSBHLsT4Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6772805"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6772805"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:22:01 -0800
X-CSE-ConnectionGUID: wtMm1ZLiRHKVXAUjyy1oUw==
X-CSE-MsgGUID: Sg1uoImORLy8iE+ro+Xdyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17900569"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 05:22:00 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:22:00 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 05:22:00 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.15) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 05:21:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G3oM+Sg0xA4x8RsOVeFRl+yUWlVEFKNFDCg6VLfdK8MA1GCpst7VP7bIJiGO1Ok5yRskyWJRF+FgETQtZjwdu/HijFLT0GMDSBQ7gBrr0nW//Qrm7WHQiPCd8DQXCRx7B/wpLXgFoJquFSJGIr/5rNB74DA9X8KgWeLpcnZuPYpK/LYkAyAtpyiqpaKO0CRDjx3byFjTIZe3/5DYpXIkBFcwdja//5HpveXyGv1Tu0WHw9/pQOA4byXvUbrcU3OcXayrsiXtsW+G5m/uANxX+syerrEsjaWbUQxn5um2XUiAH3qkOlZM3hqKMQYTvUqhA1JdakeCfJO2lPuho4QqPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6EoUc71YXxgJZGOH3I+WW6Ka37tQqpFKNEymGXyEiDA=;
 b=VLR4ypP6UaZUQQwPCS3mm2ynjom8OM/T0O8mF7kLDaKWDO5oUCIdEyII0rlIQAOSgFzz6JKLhfmRJAZfyck7326o7WT0lbpG9GLE0tin8gdMZwmz2I6UXdRVAeMhRo9qaemf8v0b1ToireL5adgX5qQIG+FmicwLmH6Yid6KMENesCX/o8wk9+x7AhW0/3rTWjEw0M7kzqmquVm+oKcjAIE6djeJD9MoXrJ/Lgnc1x9Mf0UegsnIw1+z1I6aFxKYPJ4IzhmLpl2R6ndezLiId1ILCm4etxf6/ahqM3ZGRllWemRxYephKsqyJ3xxM6fT+5PVth///UCBmO2kKUf2Kg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 DS7PR11MB6128.namprd11.prod.outlook.com (2603:10b6:8:9c::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.9; Fri, 18 Dec 2026 13:21:55 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 13:21:54 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Kahola, Mika" <mika.kahola@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
CC: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
Subject: Re: [PATCH v5 5/5] drm/i915/psr: Disable PSR with joiner when the
 trans push is used
Thread-Topic: [PATCH v5 5/5] drm/i915/psr: Disable PSR with joiner when the
 trans push is used
Thread-Index: AQHdjh7RSd2n/EwDIkWlTfOTRLXKOrdiyUCA
Date: Fri, 18 Dec 2026 13:21:54 +0000
Message-ID: <8905dcf1d1d03006e580045427c84082afec9577.camel@intel.com>
References: <cover.1796827660.git.mika.kahola@intel.com>
 <cover.1797337994.git.mika.kahola@intel.com>
 <2577694bad3e69d992d8e09c690d5e87b97cf459.1797337994.git.mika.kahola@intel.com>
In-Reply-To: <2577694bad3e69d992d8e09c690d5e87b97cf459.1797337994.git.mika.kahola@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|DS7PR11MB6128:EE_
x-ms-office365-filtering-correlation-id: 66ec7c28-576b-47d1-1642-08df5d09e2aa
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|18002099003|22082099003|38070700021|10067099003|261022105027099003|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261009223027099003|5023799004|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: Juewrk/7E72TUc591v4RUxN1HWkxR6rUq5EhWhA3iYqCgtgHba5uik6na/O61cY2z96RSJqfhAi8znYX+3fY3xvB9WUB6aSbyuJ+Uztgj3HuDXFf+D1a9GUOQw4jnQ3ohdZXJ0TjsGTrd7kpEYe6vcckpTYF7aNx6jeOQI+0PZB0FjYU5nl4fl7HJEWLQqEttEI4w+gWgCyxq+w3JMzIOJLdrUcPx+kA3HN89KAF9cKwqcBSk5HxpFMyTY8wdj0N/5ebpTHyOT43EXmRRnR0YuOXwl7242UJ7XxvCaBst06u0V+gY2nJKBQAnpxclvIeFtCKv39TiuhkdN1mXjHxCKmhzYsImQLih1QVonarbg3hHdl/dIPhGNZw7BinVXFEogfxw+5eU2PUvizi85d8Dr4RsmkaqurhDi0Du1xbIzQfAkizh5y1RWZyNwO9QYWd77pggR1sFdts2aVeM9YeM7Hu4He4QwKmuAxNXOiKJf5+Y0aaCAPRFneVWiNQ/OT7w3qvHNsISOtyjur4uYMK1GdNGalZJH2ZTquw52zjfn8RVoJ4C3uPDIOZw8E/6a4d1BxJQlVMHN5le8NbSPlHN+rgPfHzQw+fOQhdlbjhyZ0cA64Nqh11fbmgN6gFKV8yFn406rJytUp87K2SjmewnceVCpfjdXpMXXADBG2VvoUfKmqOpNhFetw30r/FU1W0z5IMqSItus37N/Slu1lxUejXd8npqT/eQgiVxhpzmjo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?alE2cG9rWjNQN3VEWmd0WEdiTUkzdC84VnloUlZsanMxMGxmQTNESWpBTWVZ?=
 =?utf-8?B?THc3QVdiY2QxazhFOFpFV0hxN0xkQWlEak1jSmdHV0hYUjVqMEU5RGcyK3h5?=
 =?utf-8?B?THhBek5FTUhFVlNvV2R2M21yald3SnhOT3R0MG4xQnB0S3hEZnVPVHdxNFN1?=
 =?utf-8?B?YlNySXo0ZnFYU1E4Rk85TVVFRzhCVVozWE9sVVJFUWlJZGttbjZKM2FKeXVG?=
 =?utf-8?B?STRIaUdsS1JsS1pNays0bE5pVGZXZVA5UHVlMk8wKzNPYVhEUUdWaTl1eXBw?=
 =?utf-8?B?bzFNdnN2eHA0cGFDV1VXbWRTRzJSVGVXeGdOb05FNWtRWFV0bWFyc09nTk50?=
 =?utf-8?B?RVQ4SlhlMHd0ZW5JWllabmJLZ28wUE5qM1NsNzNaNWFPak81WnFkSUs5U29T?=
 =?utf-8?B?U2FNZkdoQjgvNDk5a3BHeVppNkZ2SjFqQW5mMUhBTTV4cHZvUVR0T2pNdHRF?=
 =?utf-8?B?RUtKL0YzRVQvd0RFOGRlR1hDQVhvWEpmTDZBME9tTThmSFVzUmU4UHhKaW40?=
 =?utf-8?B?MXpUQmlseVhDNEJNaTBna2lXVTd2UzZnWEtlTVAwUjNJRUp3bTZOd2xBNGIv?=
 =?utf-8?B?Um9KeHN1Z0hjOVZURHBxOHE3bXZrcFJRbnZ0QzlabWxxKytmTXdkNG9GWE5w?=
 =?utf-8?B?ckFkUWRMMkUrYURFdGFHcEdlOHNEVUdRdHBhNHlkdWlSZkVWQ2FxNVlsenVW?=
 =?utf-8?B?Smx0U3F0K0c3WjRlVFFVSm9sQ3R3cHI0cmRodWdZM2d6RkRIQUltNGdDY0xy?=
 =?utf-8?B?ZCtWUEhGanBpN1FGbk1qUVhyK3NTU0QwV1k5SEYwOG5aT2tLQ1FPQ1RiTFhU?=
 =?utf-8?B?TWFZb0poUWdFcVZML3lUalNNcHVCYWZKVGRKSVZvZDN0ckNEamVUNjcxTmJn?=
 =?utf-8?B?R2NOa0wvditNMDhGbmUzM04zQm5tYTIxRlBoU2trbHpjZlIwdXFJRE9vcWtq?=
 =?utf-8?B?NTRvVDYzeW1zb1NDMWV1MkM4cGxwNk96YTcrL1BwOU8wS2h5K2l1WWg2S1pz?=
 =?utf-8?B?YzJaNi9pSVRjemV2RFdhbVhvbUZKbFM3NWtJNTZpdUVkRThOTWtWb0hxZkha?=
 =?utf-8?B?TkkrL1hwKzFYd0pvYlIyL3FJeHkyUEdWTVJyTndFWTkyYitrQ1ZybTNwd1NF?=
 =?utf-8?B?elBmQ3h5bmo0MmY5UldmanBmSERQOXh5eVI3UXNvVUZQUGcwOFBvRTVNWEJv?=
 =?utf-8?B?RzdBMk96NWVrdEozNjRPQ1lHNVRaU0hBbWlZN1FqcGxOWEJONjNWNkQ3Y25W?=
 =?utf-8?B?QjFka05NdHZqeUpGbXJsdC96K004SW5oZFVHMnhTYTNXWlNpVlB2SG83VE1L?=
 =?utf-8?B?VU1peG1vQXBnVCt6dms3MGxpRE85RTdUUEIrMjBqT0IxZzJrY0ZWYy8vZDV2?=
 =?utf-8?B?bUt4OGIwM1ZwUDAwaWF3NWNkWS9CVHA4bytGRHY4YXpoMzg1OFM0TUpobDNW?=
 =?utf-8?B?Ny94RHlmdUdkNUNDc2VrUjBBRlFiZmYxUXRFL3MyVEFnaTc3Nysya3krbEw5?=
 =?utf-8?B?OG4wTHdCbW9SNnN2QW16cnNKZk1UYVRzeUFWQUVlQTZicFhUcEdJMitDWjdv?=
 =?utf-8?B?RitRUXhFcDhBTW1YS1dwTmJMK0N3WUZxeE45S2NaMDZMYVpBQWNxZmtmTUg5?=
 =?utf-8?B?by9wd2lnL2EyZHJJY0htU1dwRFhPdStjMU0zcncrdjFBVm9ZQkpzblhlejBE?=
 =?utf-8?B?cy9FVTVOb2NqYlZlcm02UHlnaGdGUUxZZnU0dEpyY1ZCdXZVUEN4RnZrbXhR?=
 =?utf-8?B?VnpONjVwSkF2SGVpb2tGZERyQ0pFZ2l1OVBwVEhROTl6ZkkxcXh1cWxpVWJk?=
 =?utf-8?B?SkIvaDU3cUpHTHhZeVl6aHhUS2V3ZVBRVDQ5RExNUHZlYWFnbGtaNFhKK1dm?=
 =?utf-8?B?aVZoQ2RTcExRRkhVNFpSUm84WWlMQVFGYWV0cEJXczB5N0tJaGdmOGZ5MFo5?=
 =?utf-8?B?aXAxS1hnMXFVd1VlQXVJVnNva0hFVm4rdGl5Z1Y4b1hlcHhHVmZ4QVhOMkwv?=
 =?utf-8?B?UG5sQm1oVjNSeWVSVHRIWnk2ZmN4aU9pVjFMOGdhUjNOczRDWVMzZ2FWT0sw?=
 =?utf-8?B?cThFQmVYTFdTNERUc0svVWJxb1ZTRUlhVDJTSjVidUx5WUthZlZpdTAyazZo?=
 =?utf-8?B?K2xjbnVFeWptYUVuL3BtcGlseWljK0t0U0JxdW1ZaVRodkU4QmNScThEMG9t?=
 =?utf-8?B?QTQ4NGpSQUt4QnlZV1gyZ2Z6R2hveFRXU0Z6bkdmMDAvVCtNOVdCWGtoZmdL?=
 =?utf-8?B?dTBCaWVvTnBWeTBIbERPRi8zckhuWXB1ZHJSM2xUbUVTd2FwUjhuRG9TOC9S?=
 =?utf-8?B?eU9lblJwWW1OYnpIUStET21wSVN0MXJxbTRFdGdvazltVEs5Tkk1WDFaNmU4?=
 =?utf-8?Q?/OyTaLsKuqVTIXUQ=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <78954D458912A94D9C5A0554FA51A908@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Pe3OxyyFKlFh0ALcYBVmiBgjsRYy0VKBJ+aYP+m9wY+X6lvZHgvzDGufUF+6iervDlXbTXSjZf76zyD9WtetcFiZMdGcKsd9xkpdH7GmA8as7GKQjsPSLZQopYtnv+VgHBDLEzKluJVm0Y98LKAAq8mB1iHOYkebod0KD0ju1gPrgKpJ4OLHcAlrGFOxupff4baQuBO6PWgNVIxRjeratdSCDmjJBIZBzJweqsAhi1BrCMO025cyT/JiNoJ2lRe6Xhovzza9x1vvpLIpTQBTfIR9SX/Izn8mX8gK9I80sMJ1F+/z6K2kD5xez1xV2K20pyC3vR+GMq+m+1YKPtVGLg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 66ec7c28-576b-47d1-1642-08df5d09e2aa
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 13:21:54.8493 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 7dTpvSIAyjglsOPS3j/5gXcbAq93LVTJTjqdAJh2cxPiuW4zbxCAKxrNNYwxHQqnP8Cu9Ix+pdSrse/4vDvPx1wj8mCl0XSmVJELkuq2kSo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6128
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDEyOjA0ICswMDAwLCBNaWthIEthaG9sYSB3cm90ZToNCj4g
T24gZGlzcGxheSB2ZXJzaW9uIDIwKyB0aGUgUFNSIGZyYW1lIGNoYW5nZSBpcyBzZW50IHdpdGgg
dGhlIHRyYW5zDQo+IHB1c2ggZnJvbSB0aGUgRFNCIG9mIHRoZSBwaXBlLiBKb2luZWQgcGlwZXMg
c2hhcmUgb25lIHRyYW5zY29kZXIgYnV0DQo+IGVhY2ggb2YgdGhlbSBydW5zIGl0cyBvd24gRFNC
LCBhbmQgbm90aGluZyBndWFyYW50ZWVzIHRoYXQgdGhlDQo+IHNlY29uZGFyaWVzIGhhdmUgYXJt
ZWQgdGhlaXIgdXBkYXRlcyBiZWZvcmUgdGhlIHByaW1hcnkgcHVzaGVzLg0KPiANCj4gS2VlcCBQ
U1IgYW5kIFBhbmVsIFJlcGxheSBkaXNhYmxlZCB3aXRoIGpvaW5lciBvbiB0aGVzZSBwbGF0Zm9y
bXMNCj4gdW50aWwNCj4gdGhlIERTQnMgb2YgdGhlIGpvaW5lZCBwaXBlcyBhcmUgc3luY2hyb25p
c2VkLg0KDQpXb3VsZCBpdCBiZSBwb3NzaWJsZSB0byBkaXNhYmxlIHRyYW5zIHB1c2ggdXNhZ2Ug
aW5zdGVhZCBpbiBwaXBlIGpvaW5lcg0KY2FzZT8NCg0KQlIsDQpKb3VuaSBIw7ZnYW5kZXINCg0K
PiANCj4gUmVwb3J0IHRoZSByZWFzb24gaW4gdGhlIFBTUiBzdGF0dXMgaW4gZGVidWdmcywgc28g
dGhhdCB0ZXN0cyBjYW4NCj4gc2tpcA0KPiBpbnN0ZWFkIG9mIGZhaWxpbmcuDQo+IA0KPiBGaXhl
czogODJhMjczODAyZTI5ICgiZHJtL2k5MTUvcHNyOiBBbGxvdyBQYW5lbCBSZXBsYXkgYW5kIFBT
UjIgd2l0aA0KPiBqb2luZXIiKQ0KPiBTaWduZWQtb2ZmLWJ5OiBNaWthIEthaG9sYSA8bWlrYS5r
YWhvbGFAaW50ZWwuY29tPg0KPiAtLS0NCj4gwqBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX3Bzci5jIHwgOCArKysrKysrKw0KPiDCoDEgZmlsZSBjaGFuZ2VkLCA4IGluc2VydGlv
bnMoKykNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX3Bzci5jDQo+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0K
PiBpbmRleCBlYzAyYzhiODFkZjUuLmJhYmY5NGI2ZWEzMiAxMDA2NDQNCj4gLS0tIGEvZHJpdmVy
cy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiArKysgYi9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+IEBAIC0xODk3LDYgKzE4OTcsMTQgQEAgdm9p
ZCBpbnRlbF9wc3JfY29tcHV0ZV9jb25maWcoc3RydWN0IGludGVsX2RwDQo+ICppbnRlbF9kcCwN
Cj4gwqAJCXJldHVybjsNCj4gwqAJfQ0KPiDCoA0KPiArCS8qIEZJWE1FIHRoZSBEU0JzIG9mIHRo
ZSBqb2luZWQgcGlwZXMgYXJlIG5vdCBzeW5jaHJvbml6ZWQNCj4gZm9yIHRoZSB0cmFucyBwdXNo
ICovDQo+ICsJaWYgKEhBU19QU1JfVFJBTlNfUFVTSF9GUkFNRV9DSEFOR0UoZGlzcGxheSkgJiYg
Y3J0Y19zdGF0ZS0NCj4gPmpvaW5lcl9waXBlcykgew0KPiArCQljcnRjX3N0YXRlLT5ub19wc3Jf
cmVhc29uID0gIlRyYW5zIHB1c2ggbm90DQo+IHN1cHBvcnRlZCB3aXRoIGpvaW5lciI7DQo+ICsJ
CWRybV9kYmdfa21zKGRpc3BsYXktPmRybSwNCj4gKwkJCcKgwqDCoCAiUFNSIGRpc2FibGVkLCB0
cmFucyBwdXNoIG5vdCBzdXBwb3J0ZWQNCj4gd2l0aCBqb2luZXJcbiIpOw0KPiArCQlyZXR1cm47
DQo+ICsJfQ0KPiArDQo+IMKgCS8qIE9ubHkgdXNlZCBmb3Igc3RhdGUgdmVyaWZpY2F0aW9uLiAq
Lw0KPiDCoAljcnRjX3N0YXRlLT5wYW5lbF9yZXBsYXlfZHNjX3N1cHBvcnQgPSBjb25uZWN0b3It
DQo+ID5kcC5wYW5lbF9yZXBsYXlfY2Fwcy5kc2Nfc3VwcG9ydDsNCj4gwqAJY3J0Y19zdGF0ZS0+
aGFzX3BhbmVsX3JlcGxheSA9DQo+IF9wYW5lbF9yZXBsYXlfY29tcHV0ZV9jb25maWcoY3J0Y19z
dGF0ZSwgY29ubl9zdGF0ZSk7DQo=
