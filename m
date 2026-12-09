Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A09C3606A32F
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 07:59:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkYE6Fg8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68CF210FFDF;
	Wed,  9 Dec 2026 07:59:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BB01510E22B
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 07:59:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796803162; x=1828339162;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=nrA+FGrO1bTeuX9ZFq4HdhCEih8zTuaXsPImXGIbRS4=;
 b=OkYE6Fg8bKLD7gWV9bGea2IEjtZfriLl/+fFbXNJYna3yVog2pK6FXgr
 ASj6bYB2KjOAsUVLPbQPVOX15YptGVAzlmQiU4waOR27C23FGwVA3uiji
 lDgcaWS4i+RgKi2rhKCW7HKa5dhN0YFXweZ1+1XS6rXOsTr4XvTDeOgMn
 R4xIoMLErKOMvCOwoBJ354IivW7DCXan3JhsbzXOjIrKgUoXwQGlEY9NW
 K57SRw5OumyykERX6DoVJ2ErCjhD8cqLZHMAv8i4lu0McStL+MZuq95NV
 HZyH3O4E3+5BRqwpqtT1OCgG+huUeGDNcwUIN7eBK7ZlKqofLXakeen5s w==;
X-CSE-ConnectionGUID: QI/t7nZVSQqC+00t9pa5MQ==
X-CSE-MsgGUID: NSIq0fiXTji8CXHkKgJvWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5844403"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5844403"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:59:21 -0800
X-CSE-ConnectionGUID: j0SiKLKRSZ2I9HE2P3FREg==
X-CSE-MsgGUID: /tumTAyzRZCCYn7gnt1xYQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15095934"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:59:22 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:59:20 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 23:59:20 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.53) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:59:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=PmWYFDDsSWpfr6SCp1NpLN+hkTz3Fj7CPAl+lYcOUyiklTdpHFRH3f5G5zyiVqUPxhWf5ujSwoS+jfhmeeMyR38E2aFmjr+lZorOaDUpw5OQjwhWwIJ9uhZGFoBMr3qg4gGxOibO3rVT8rCViQYBwNUEDeB9eZl1Qvz6EWcZExDYUmmFcpvi3h1++xtICT0g682ZzavhHoTh9F6PsYQIMshTo7hJDIt+cJEVFqf6TGd0BCNJDgMb/NVDEOuNSQHQmH94xPVMAIfyOhm557KDqZViJmx1ue0W0DrxUzWyfn8RAWL1AtSsTqNN62c8awqAQWhhu0qvtTieygTc2pkICw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nrA+FGrO1bTeuX9ZFq4HdhCEih8zTuaXsPImXGIbRS4=;
 b=FTxIE+3QbYOeb7a0Z0gmh2Nd7lb+0K8sgs3KcaYlNNyadKMqcJiVB+kDG0tN70+RokwWHYd8xw9PE2O/tjN8dkWkl1fCRx9d8+EFNsBDuXbdmuRdqT52FZCAwh4IiCJUmpYmzNY6zJic+BowqF4rfmk0B02rs/FC2PmZC9qvGBSjUj9k5ABt430tU3NnhGIYPDgUPx36WaUPNoNcInQlf73Suf//x8y+SqkM+3wQsQl5e8rU2kj5FANSubIzs/yONypSWJEMd8s+Ugt6gIPx7cNSYZKLmBkyXhg9/L7NgnE3mD7BUhnTLDTXzJV2OqHVaE1HI5bd/Sabjya8kkVn1Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::814) by CHXPR11MB9626.namprd11.prod.outlook.com
 (2603:10b6:610:2fa::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:59:13 +0000
Received: from SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::a7e1:aafb:6bc1:fc08]) by SJ5PPF16CC3A048.namprd11.prod.outlook.com
 ([fe80::a7e1:aafb:6bc1:fc08%8]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 07:59:13 +0000
From: "Usyskin, Alexander" <alexander.usyskin@intel.com>
To: "Jadav, Raag" <raag.jadav@intel.com>, "Tauro, Riana"
 <riana.tauro@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Gupta, 
 Anshuman" <anshuman.gupta@intel.com>, "aravind.iddamsetty@linux.intel.com"
 <aravind.iddamsetty@linux.intel.com>, "Vivi, Rodrigo"
 <rodrigo.vivi@intel.com>, "Nilawar, Badal" <badal.nilawar@intel.com>
Subject: RE: [PATCH] drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
Thread-Topic: [PATCH] drm/xe/nvm: Re-Initialize nvm aux device across PCIe FLR
Thread-Index: AQHdhyNDJtOIFCUjyUmS915eTvgRhrdTUmIAgAEE25A=
Date: Wed, 9 Dec 2026 07:59:13 +0000
Message-ID: <SJ5PPF16CC3A048A2D9AC1480F0DB324F5EED552@SJ5PPF16CC3A048.namprd11.prod.outlook.com>
References: <20261208144830.970531-2-riana.tauro@intel.com>
 <axguymjk3_ymu0Ga@black.igk.intel.com>
In-Reply-To: <axguymjk3_ymu0Ga@black.igk.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF16CC3A048:EE_|CHXPR11MB9626:EE_
x-ms-office365-filtering-correlation-id: 644c9f4a-3a47-4943-a433-08df55ca50af
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|18002099003|22082099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|56012099006|261021121427099003|261021123027099003|261022075727099003|38070700021|261028144727099003|10067099003;
x-microsoft-antispam-message-info: D8BSfyco2GDbIdp1WXb6qKX5T0XjfKzVSn81OC9e2dTaBIeIFvnU1l0OWk8NAf6tkIFg1siXmBrUgPZSDByn7QZuoNNeDVvLGMkQ8zsWzCDjGqkXxbi0ylkAQmOApDHURbJ4yIn68CNTDmkfNmLb1aM/3cXg/3y8ze92iL5VwfKVujrkWjeycXGBWfihjAnPHLoN+JzEt9T2Bp/p4LXiQ70hqzyoPR/8MUPT+JcmghIJenozaBArrmwTLYJkl7o2tkkESZkGmDf9oLY9nMka3uXPXXplKvKA1NGNYxvKZoxq5GRqlB0EuSSD+h/5BAtWMFX0dJiJn1P3zjm82I30s7xDkR845uL1ZD+gYA4w4NvTEykQ8FnMiomyb+0+gJ7wIDprrJjOTSRh1oxFR+1mOcC68w08wKHXI/1KqvC2QtUmKJDRsXpXxRJ7JJ8nWnP/c/IJVs2oxMk6DR0XJ8tkqtUYWYc6hqm37HxmJW5PFbrXC7JD31i11tWqpdZNpB9ej0jOP7JGqVWnNCUhjV9Nd4y5PIM8Jlp1vIGgSN6VuKJ5POgMjhqTzTRWqLc81zzOkwZad8lx28L1CugQwPcLFZyMkxaVcWa5mzWasUB7bwGSvOhUFb28H1D5U4ajEpcv8RRb0H037uj8Ct+YV2eeZZSXdtyWbAI5FTJ8o8gFIl0Okx0T0hjw58a4GuDpLprdzsZbWmHbuMC6fgPrW95KFIjHeamwBm6exBpMdqdbtus=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ5PPF16CC3A048.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(56012099006)(261021121427099003)(261021123027099003)(261022075727099003)(38070700021)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WkR0bkNIZ0Rpb2V4UmpXeXRYYTFwZ1ViR1p2Y1ZSbmFiQzNtaEY1OGs4WUtu?=
 =?utf-8?B?dXFDV0pkSTV1T0JvaW4rZ0hibEMvWlptbmFJcUdUNGRYWEp6Z2ZQSjdBdmNF?=
 =?utf-8?B?dkpPaEZKTzdoTVpjWnlRNCtha2NKY0J1cjNZWDFnTDBQYXM0N1VZNUFXSjhD?=
 =?utf-8?B?c21TZVNmV0hhOVd0M2xHVWZpUmpPVjFzSExLN0Vmb0p5aGMzRXcrT0IvWkVs?=
 =?utf-8?B?OThjVllrZVBkN3lSVU5kRURRbEFNbE4xazM0UXc1VytEbW41S3dnenpldVUv?=
 =?utf-8?B?TDlGaWNhelR0OUFoUUpvdkwzcU0zSlAxajhJTEphbXdWNkRpbEt6Snc0dFhO?=
 =?utf-8?B?NFpreU91ZXNONWE5UVhKL2NDenB4cGYwODF0MDJCcUxseVFpeWVkNk5YSFF6?=
 =?utf-8?B?ZDF1aUZKampRNWRFOWcvdTRaR0N4SHlwQTd4WHZVS25ZUTg3Vm9Hck8zQWNw?=
 =?utf-8?B?UXYvSFZ1a24vc2VpVUZ0MkFyelRjTklRTHBGSDBuNG5Vc2QySUF0WDJMcmFD?=
 =?utf-8?B?cDFIVm53Z2NOQjYyUEtTd29qMkZBRUxwM1pob1lVY1EyTXVMeEV6RmhXRnpO?=
 =?utf-8?B?bUI0U0dSS1pHaElFcFpSOFNFTjRndUtzMk9XUW8wN3pzcmdzL04rYTdSTlVV?=
 =?utf-8?B?RWlrWDBwQ3pLc1M4MnFNNTFGbXR1VzQzbEhxYi9IR3N0L3hwSDVQWVE1c2F0?=
 =?utf-8?B?clNwWk1YRXlLbkprMk9EbFVrMzBNMGlTN044RWkyKzJzdGFTaWNiSW45SC9Y?=
 =?utf-8?B?VXc1NDFubU1ISlZLQnViQXNYZy9ERlVEWnpmZWU4cEFRVGRIcHdwSU44R1VP?=
 =?utf-8?B?MUNwWlJzNmJGWkNzUThNNG9Md0dRL1hCNE1qSzE2bWw0ZzB5OE5QWU1ONHNt?=
 =?utf-8?B?YS9ISTN4NlZhUlcyY0hNUUZLR3JjcjdOa3JLZmg1VzUxaW55SEtiYTNqREJO?=
 =?utf-8?B?UXVBKzB1VU43L2d4dDh0SkhsTDVuZUFOTVdUVWtCOGZ1N1R6dWpDc3A2VldJ?=
 =?utf-8?B?RUNyWVo5dTlPUzlzM3ZYck5HczhNQkJZczhBalpVQmRNU0kreVM0N3FjYmpx?=
 =?utf-8?B?V0N4V29qZGg1bGFGRHJnSTd5bHpJWTdVQjhaQ1ZnbUplYWdHUVJzdU9HZXUz?=
 =?utf-8?B?cDhCeUNpeGw5NlBLS2F6NE83Y3BGTkZvcGtkUFZLNmVOT1hoNUhJTDdIV3JH?=
 =?utf-8?B?eEhZdEpDTkNXSUE3SUJOZnJHM0t2TGlsendVRHZNcHRqeHV4V0tRNk5NT0Z1?=
 =?utf-8?B?bFJTUTVvVkpjSUV0QkE5Y3Q5elp6OXkvSW9GTE8rMVc2YmE3Uy94R1BLWTZa?=
 =?utf-8?B?OHh4Ui9DcGtPbWt5ajVIS3F4eDl2WXdyY2NMNUplek9ZZURGVGZWNHY0TWY2?=
 =?utf-8?B?a1VaSmp2UWlHT3Q1VE9PMlFHYWlNanJoMDRleXpabGE3NWM4eTJ5WEdqOW9w?=
 =?utf-8?B?dWdjRUxMOWduTG42bGRQM0xoRlRlb3lJSHNISllUQmdMNGp6V2NnTkg4YjdZ?=
 =?utf-8?B?eVdCcFNNUXlQVkh6YnNxWTg0dUh3WmZublBHL1g1dExMRzJRMFloTk45NTQw?=
 =?utf-8?B?Y0NScXpZZ3JHcWRCZ0xtaFphS254dTNOY2NTSHZxTEEzTGVLa1NFbzR4R3Ja?=
 =?utf-8?B?TWRURFp6YTU2Z1FoeThQekdWOTdRRDlFUUk3dytlMGhkQTlGZVl3WG5Lc1da?=
 =?utf-8?B?WWF2UGtCRW9Eb2hhVGtwejRWQXpHb2Z0eFU0SzlBZ2EwbE9kQytBeC8xdWps?=
 =?utf-8?B?OHJNRFllSVBRcWFpbWdJYzV0bEEzU21ud1RDbDU2V25wc2tuUUtZRFZ3Z2Q2?=
 =?utf-8?B?YVludVlaOWUyNUxDZ2ZiSzVtVHJYSVhUL2h6ajNtVTVCWUMxTGFndlJYZ1lL?=
 =?utf-8?B?M1ovSWU3c1d1K0FERlR0RDVjNzNxblhmT0R4OHAxODg3QzhwYklKQXovdUlK?=
 =?utf-8?B?eGdKRDdEbGV1WVlvR1dMemRYSStZczdERzRPNHJubnM1dmNIemppaGJqWFpQ?=
 =?utf-8?B?TVl6RXJWUFIvdWdNTUJYYVZ5SUw5TG52RnRlOFlZcG5OdWF0WmNLV1dIT2Ra?=
 =?utf-8?B?cTBETEJoUVZld0JwVy9McHpnMmFXTWRidExGVGg5Y0NZTTNnL2xtSGZ5cXZF?=
 =?utf-8?B?d1NoelBLRHh1NVRZT0VuUWd2T09uWUhneWQ1Z080SlN0aFVpb1ZQN1lxanhB?=
 =?utf-8?B?Vkd6dWJ4NGpaQXJJY3FpVjQrMnVxMVg0OEF4VFl0RXpIdG5ydmNYNERpdG5o?=
 =?utf-8?B?QjM4azg0ZHZZMWxZWTBJZ3RlY01tSS9EM3ZiOVRuNkgzUGpFNWE2TUJmWGF3?=
 =?utf-8?B?TEdwbXdDRk93ai9NdWdaR0p1UThNdXBudGJJVU41WlBZR3ppTTR1QT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: nOQYKVLi+/8ylqkGZU+RcT850hEu1u70Y9UEZa5L6OFICRvJ9LojY14JoQ2XEmNg9258H+wvFEtf7moNY7AzHXAZaJjlBaDPw/WH40d1ArMT9nt6PbZ7XDJvAgnpotV4Qaya17K1D4lwSLIPOJhixjq7o2HoJMaAgTs3POCW/Xze9EnH8q0bHW5meAyYctyodjDq3J80LGakBwsEV5KosYZFP2o1kirTgktRRMZ9uPhD23g/I9JW78PsbpMSn3fQBAjJQ2vj2z495VobdO/r7ik7xrvnuaZBuLiVvpZc5hOSMzJD35cuKE+E2Ejp45bEV6J8K2ehwWjTJoSLlG4yig==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF16CC3A048.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 644c9f4a-3a47-4943-a433-08df55ca50af
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:59:13.4210 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: GZMGLV20kH2LQlhe7lGY2K1bOofo2C6l7bvIlDuSrgdpYOIajXUF6vn16e6xoD5d17f6Xh6JszLyE0xY1PzDcjcr7X9OoKutzdsxnMgjgmI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CHXPR11MB9626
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
X-Spam-Status: No, score=-6.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBTdWJqZWN0OiBSZTogW1BBVENIXSBkcm0veGUvbnZtOiBSZS1Jbml0aWFsaXplIG52bSBhdXgg
ZGV2aWNlIGFjcm9zcyBQQ0llIEZMUg0KPiANCj4gT24gVHVlLCBEZWMgMDgsIDIwMjYgYXQgMDg6
MTg6MzFQTSArMDUzMCwgUmlhbmEgVGF1cm8gd3JvdGU6DQo+ID4gVGhlIG52bSBhdXhpbGlhcnkg
ZGV2aWNlIHByb3ZpZGVzIGFjY2VzcyB0byB0aGUgaW50ZXJuYWwgbm9uLXZvbGF0aWxlDQo+ID4g
bWVtb3J5IG9uIERHRlguIER1cmluZyBhIFBDSWUgRkxSIHRoZSBkZXZpY2UgaXMgcmVzZXQgYW5k
IE1NSU8gaXMNCj4gPiB1bmF2YWlsYWJsZSwgc28gdGhlIGF1eCBkZXZpY2UgbXVzdCBub3QgYmUg
bGVmdCBib3VuZCB3aGlsZSB0aGUgcmVzZXQNCj4gPiBoYXBwZW5zLg0KPiA+DQo+ID4gVW5iaW5k
IHRoZSBudm0gYXV4IGRldmljZSB3aGVuIHByZXBhcmluZyBmb3IgRkxSLCBhbmQgcmUtY3JlYXRl
IGl0IG9uY2UNCj4gPiB0aGUgZGV2aWNlIGhhcyBiZWVuIGZ1bGx5IHJlLWluaXRpYWxpemVkIGlu
IHRoZSByZXN1bWUgZmxvdy4NCj4gDQo+IEkgdGhvdWdodCB0aGUgaWRlYSB3aXRoIEZMUiBpcyB0
byBub3QgbWVzcyB3aXRoIGRldmljZSBtb2RlbCwgb3IgZGlkDQo+IHRoaW5ncyBjaGFuZ2U/DQoN
Ckkgc3VwcG9zZSB0aGUgaWRlYSB3YXMgbm90IHRvIG1lc3Mgd2l0aCBfUENJXyBkZXZpY2UgbW9k
ZWwuDQoNCk5WTSBpcyBhIGRldmljZSBvbiBhdXhpbGlhcnkgYnVzIHdoaWNoIGRvZXMgbm90IGhh
dmUgcmVzZXQgY2FsbGJhY2tzLg0KSSdtIG5vdCBzdXJlIHRoYXQgd2Ugd2FudCB0byBpbnRyb2R1
Y2Ugd2hvbGUgbmV3IGFkZGl0aW9uIHRvIGF1eGlsaWFyeSBidXMgZm9yIHRoaXMuDQoNCi0gLSAN
ClRoYW5rcywNClNhc2hhDQoNCg0KPiANCj4gUmFhZw0K
