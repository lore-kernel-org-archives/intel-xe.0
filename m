Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A7CF606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 13:29:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aHnseGVs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E8F4A10F621;
	Mon, 21 Dec 2026 13:29:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C390E10F620;
 Mon, 21 Dec 2026 13:29:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797859752; x=1829395752;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=hoH9qhn8JPo9HupeH2m6V/TTHQY6gZzFyNK3RtGFYjQ=;
 b=aHnseGVsAxUzII57iFw7ycw9AnqH0/RxssplFYDJQyWqW0s4G+FLb2Mq
 JyPMfWnC34y2qryi9RR89vtN8hQ2vkJarmN6JH/tnohKdR6zLsWww8j0W
 WfeT0MRcZxFEJoBl7SNLtaqKe//U8t7R/Vy1NgCedCrezDJo9K8hYlNCp
 dZ+WLikqxQubR8zvA/h26rAjQnXMXxdQiEy4k9bff7rmkbmYNSeFswe4c
 0OVnOsk+enUNI5i1jW5F3otKGqHTDyW2YoUcWjfgaW2WgtTBgQTjprdjN
 ScTxcqtchhvhVZ6e4anauQ1cHKIMi8RcqOqYBloRYs94R+wmogYLRDRRO w==;
X-CSE-ConnectionGUID: tFtuaoNCRs+d9yNCi8+hHw==
X-CSE-MsgGUID: re2S0P/5TGOM9jTNC0cifQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6547771"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6547771"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 05:29:12 -0800
X-CSE-ConnectionGUID: eJpipWT/StarluS/g4gfdg==
X-CSE-MsgGUID: sHp0ORDzTKecfjaSBsWeSA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18995417"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 05:29:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:29:11 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 05:29:11 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.57) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 05:29:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MTemc/I0/WTGtnE6B/SA5tADBbEBdRC/XONjddrtEymRSyqZI/CaWdlsUNnBzn/cY1sSCIVO7qBzSlH2Cbq6mY/jQCftN0ZqPZkMe9sPXFHxzKtXGX40HtJG40rUtpMJe35Df7TZ0gm/mOY279QS2FKBaYPJvs9Xoujdmv+GVaPYveiVKZPv3/YQxdVQJKHm7hjy9Sqz/qLWxfQoK5kmDOBHEtzCf6+A1kqk7AWP5K7tacVLt88s3MmnylFxSM0FL0giWEvUWTUAOps9iTv6lJsKLKRzCZjxD4lXG/VHLs1DyxU2aj2eOhNueuB0fFfetXfNHAGOomDbWRH6mCLiZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hoH9qhn8JPo9HupeH2m6V/TTHQY6gZzFyNK3RtGFYjQ=;
 b=xn+QSYdJlbq50dYuSn4GVrCw6hHNCQ89uZXodZ8Y31DBF5cCvoaMGiIIjOmE1SLNjaxOpJ+6MUpgn4ZnYn3lMv+e4v8MQO16FMuY0NajJJap2r+br6qXuSoeOA3hF4WH3MrXnc3tDs1bIByS7VSV2IwLE1XRPZ4RP6S6N3UHbI63y0XSNqzwCJYjXyJ0v3q/EvzlnKnDgpHXwwz5mYKbrpXNIlB7Rjrq5LVpKO/cAaxztgTMCr3tOFkzdROOAueSnCBMHsL9zC/A2UFinRGJiMqieRYFOobDvGK2T43pPO334CUnuvl6HSbR78qR4SV4VYPtk9uuN60jP67s/sSJ5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 SJ0PR11MB5815.namprd11.prod.outlook.com (2603:10b6:a03:426::9) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.731.13; Mon, 21 Dec 2026 13:29:01 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 13:29:01 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Kahola, Mika" <mika.kahola@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
CC: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
Subject: Re: [PATCH v6 4/5] drm/i915/display: Leave the PSR frame change to
 the joiner primary
Thread-Topic: [PATCH v6 4/5] drm/i915/display: Leave the PSR frame change to
 the joiner primary
Thread-Index: AQHdkTj2NNhYgXSo/kSRKO8A06SdL7dnfAUA
Date: Mon, 21 Dec 2026 13:29:01 +0000
Message-ID: <791ab3d91ecfde69a30766f0d0e617f0dd66e39a.camel@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-5-mika.kahola@intel.com>
In-Reply-To: <20261221104915.289330-5-mika.kahola@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|SJ0PR11MB5815:EE_
x-ms-office365-filtering-correlation-id: e237bb7c-ba1e-4aad-1868-08df5f665ff9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261022105027099003|261021121427099003|261028144727099003|261026140227099003|261026121527099003|261009223027099003|261102123227099003|38070700021|5023799004|11063799006|4143699003|56012099006|10067099003|18002099003|22082099003;
x-microsoft-antispam-message-info: UQhPX/KXUKBdRNOlEfd1/MTV2y5hKk0k5ymBeFH0BwXyiTJTZRYIdN5gUL+Ng141ce7mGMXXWzPNkASuVhaMuClYFwEDN+JkbBaJuv4G857QJvxdxRE3s6tJ0iaYHmzJoxaTGrq9JvVimK6KIw0wv2BIuJTGc6oy9M8jmA7lhBwY6whPR1o8zyKPtzi8TDsPrS/9Y/MkM3HjYZ2z3k3KHwOZlRggBaiVc+zKyz1R2yf1RgM9opNKxTrLaVtIr9Fuv+i8e7YITbQ5Ew+KTnPTmQPDIIamCVxLwhz5k5AJHtI8zZKd+AgLJPZPtTlzjLiUeOhkYVrVUtI3g+I81QxVgycfmvZNDwomuGNQalZIAPdvdzV1YhMOV4AJwW+QUMWNQ8DsEdzq35bB0xedaBRns60w1f7HURbarWgovHCGKN7XAoMoQIhaOgQodQo9QfbNbbOVB8pj9PD1vBAM0s4yTvQVqWUkjftIzBds90WK1OZGYJVmwRNkDcItfkbv/UFXYUuJwyq6Bp1U4KsCPJNOYZRz2pydxL9hnFA5AuQI9eFyUwE4j6UKi5xLBQqoy3fFMNq0gEZRcQc+QEb7nbBRzcdOygEngDQrrFaOOtT5ul0YSiyV5yF25hGseX12UMv37qZmHQefoAJOAj1wrD9cZQvS+Qrfay7253bJhJrCJejpXfhMz77DSUcq7ZRPICrHHZ5OHJtCFnLBEEKO5CMLaZ+/gzFZM+/giOoEY5WeNhk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261022105027099003)(261021121427099003)(261028144727099003)(261026140227099003)(261026121527099003)(261009223027099003)(261102123227099003)(38070700021)(5023799004)(11063799006)(4143699003)(56012099006)(10067099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?SHNmblpyMUdITHZPQktPalg2QWx2Y1cySEVEQXpHRWd5YnYrUzc2eEtXMlF3?=
 =?utf-8?B?dEVIYXdZY0V1aFZEMGZoNUQ1WEZKYzVvcTdBcVllMTRlMWR4TkNESFdKZWtW?=
 =?utf-8?B?YW9aOC8vemJNSFlMRWcwU0ZDVHZiK0tOSEw3QmZ2SngxS25BN3NyVUZTd3M2?=
 =?utf-8?B?azVZU1MxZ0pOQjhNQkhWTk5ZMnJBZGNCVWNvMHBUTmFSSlEwQmJZRCs2SGxE?=
 =?utf-8?B?dTJ4YWhJbXVxMEpMajdQTWtGdWMySzA2aHZRdVM4SUxhQS9FSzllTzZ6SEVa?=
 =?utf-8?B?ZDVXZVdJNy8rYVQrRG5Od1dnQndOcFpMZFkvdzFmRUk1V1VzNDJlZjF0Ylo0?=
 =?utf-8?B?c3JzNWp3TThBNGZPTXVwU3hYZEowRXMwbVlseTVnMU5GTUZka0FGN3JhVEsx?=
 =?utf-8?B?elFEVDAySlpQOHJNSndBNVIraTFrWnRDRUsxWkN3VGdSMFBQcmNXcWFrUkFP?=
 =?utf-8?B?UlBpakc2ZVJyREZIeXd1bEVmVUJOOE9CNmJyUkhrWGxYMVFvS1lyOGVrODJF?=
 =?utf-8?B?aWZLTTk2bzFBYjhYNFFpcVMxWVlIUkFybkhySTh6OEJnVnhVZHNZY04xeFpG?=
 =?utf-8?B?WjNjT2lWV2ltOHRnaUNXdzF6THlsTitrQk13dm1WSlIxQklPOU1rMUdNUTFP?=
 =?utf-8?B?YVYwclZzSzdOTGo4YkpQRmVHZCszTlJzaGtQZ0R0TVBIODByRUxTSzQ5alhR?=
 =?utf-8?B?SHVGQUxibXBQMFN2Vm5lcGRkRE5odGRWK1BZcEt2OExZOFRJUlhlcTJqV3Ra?=
 =?utf-8?B?WnFVTlU1bi8wTUlQNE1CV1g2aS9paWtBenNyQS82bmNDZ3BXMGVKYlF1QndM?=
 =?utf-8?B?blArdVpSY2IrNUpXYk5GMHhkdVFKQU9MV3VxNWJUWHZqMlB6b2dCL05rcnZk?=
 =?utf-8?B?Z0I2K29Rem8vVm1MTEN6dW02Qm1VQi8zRnFlRDRlaWtLUW0wYysxRzhOTU05?=
 =?utf-8?B?Y1pVQkxsR09sZWhpZmNUaFllZGxiZlRONzkwUUxUMUZYMHNKbXJGUEl0dlVr?=
 =?utf-8?B?U0NPZmN4ODltbnlSOU02WDE1SU9KTjBaZXJTWHZXM3RNOTB2T1djZVN5bSs2?=
 =?utf-8?B?VW4wRzdqZVRWRXR2RkprSlVrQ21KbXdCV3NSTE4raUpIK0hqdHBycXVYUHA4?=
 =?utf-8?B?YzdVdEhyOE9jYU50aXVwT1hzb0JNSmNIUGlMOWRPcUNJbEYyTE5vRWs0clZH?=
 =?utf-8?B?UmpTOUFlWkhoWlU0bzA3Nk45VUZCNG1HWXF3Sm9lRWU0cWZodWJsbUdsTWlU?=
 =?utf-8?B?dS8xNUtkS012NjZBL25ZVU9ZbzZPMEQ0VjNHUUZVbjQ3K25aQlVvcDd6NC9i?=
 =?utf-8?B?aDB6c1gvVS9FRHUwV05PN1NjMVIvRWtvSWMyT3pFUzZlZGZmTVdyTDJ4Y3FC?=
 =?utf-8?B?QlJkV3RISnMvQlpEZklkWCtSd1VHQVF1bStMY1JHWXJaenRqcmlja0FBVzZI?=
 =?utf-8?B?RDVHYWdnd3NZeEhpUlFqYkt1Q1FORUh1ZTJLU0dJZEJNV0JkQUh2T1BaWnpn?=
 =?utf-8?B?RHRzKytLMnAzbFl5RmdRbmNIKzdsNnQwZnFxWDE1ZUVqYVFWMi9WTVduOUxG?=
 =?utf-8?B?Q0JZOXhNS3hWNWd6MzUreGZQMWppYXo5bGpUYkpTNDB0NzlhWGZRL0dlTjZY?=
 =?utf-8?B?ZVhlYWVzalVINWZmWGVZTDY3ZTdxNHhBUFBpYlZ3cWV0RHNJc3BZdGplZjhV?=
 =?utf-8?B?RnhYbUxkUkcybjUvZm53U1kyUy9rVitWdGZxZU96a0dGR3UyWXN1K1VxSkQ3?=
 =?utf-8?B?SVJNWWU2VGxFRzB3WmZsOUxWSHgxem90bWJPdlpQbzl5U09WOVZsWkNNM0pF?=
 =?utf-8?B?S1R3VHdPWW92T0FXMU5WT2lsZzN2VVFtKzk3MEVpVHlMYXBxWlRCU2Nnd1N0?=
 =?utf-8?B?Ulo1ZGhPalBPaHdpNXNtN1kxL1QwVUw3ZlhkejBiYldBSFFTdkJMTk11eGRu?=
 =?utf-8?B?aWc4THJJczNQNStaR00yNW1MdFZEM1hteDdDZkZXd2ZqcVdVUkxkR2FhL2xM?=
 =?utf-8?B?QWZhN2FxeWFkQjlwSW1ZbEVZa3RNZ28yTkNLenhiazRNZVI4VHZMdGE1YXhE?=
 =?utf-8?B?c3pKejBYOE9MWVZZQk5WSkZKTGZxSy8yMzZCT3Vpa2poeEN5U0dQR1pMTDB2?=
 =?utf-8?B?MzAybGp2ZGNNSDZSdWx1ZGV0OHdpdFQreU9ZZmtMM1Rzbnl2RVJ0STdIUHdL?=
 =?utf-8?B?djdSb1hDc0RiWEFIVGw4Qm1wZktQb1c4LzMzcUt5NUg2RFpZZXJWNWJwQjRw?=
 =?utf-8?B?MzI3NkxrRDUxazBZU1J6TGFVL1NXcnVDV1BrbHJuWWNJQlBOekVNaGJQbEtL?=
 =?utf-8?B?Q1hEa2h3MCtDNUVtc0RhZnU3Q3Z3cVBEQzZWbTBmeGlILzNCUUhidGJsNHg5?=
 =?utf-8?Q?+XiBouuIAqC+IMV4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4E4C5AB14EDBF040BC6AD2EE41E3596B@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: VRrdbSj90uiPQzs5xdmLdrB1GXIwOiB0CmnMlrqX0cqJemagb582/JHKej8woMQq9M1qULbNi5GoyDteZudqOH19XBRNqhSh56OCAVjNXqxd2wZZ+A95tSE/FfI3/gINMvRGa526x56nDQZPcXsmL2+2wCTKY24G9fOnuTMRNnhHGqvrUd+MRvzzDsIaH7MeGelITNX6PT7/F6EQxNbydP3dobC4I7MQjPIKuNiXyCTPL5/qjPonCU7mZyfC9PZrpLyH60+bwPHUkP93c9WjzGXaPCXuK5vNfJI6iEnIDMPzp7DWmS5gx+9HaJ8ujSe+7lbRiNEaKczr811LQB95FA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e237bb7c-ba1e-4aad-1868-08df5f665ff9
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 13:29:01.1310 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HpW9RxLyC+sXQ9dL9R7CTwoGb6qqYGHJ+q6V3DFc2Fl4hA6RXrc2TsRioNKnNAeT7swhMiIuylznIRTkyWr47u0F54nDqn60qikQgI7s4/M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5815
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMDI2LTEyLTIxIGF0IDEwOjQ5ICswMDAwLCBNaWthIEthaG9sYSB3cm90ZToNCj4g
V2l0aCBQU1IyIG9uIGpvaW5lZCBwaXBlcyB0aGUgc2Vjb25kYXJ5J3MgRFNCIGFsc28gc2VuZHMg
dGhlIHRyYW5zDQo+IHB1c2gNCj4gYW5kIHBvbGxzIHRoZSBQU1IyIHN0YXR1cyBvZiB0aGUgcHJp
bWFyeSdzIHRyYW5zY29kZXIuIFRoZSBwb2xsIGdldHMNCj4gbm8NCj4gcmVzcG9uc2U6DQo+IA0K
PiDCoFtDUlRDOjM1NDpwaXBlIEJdIERTQiAwIHJlc3BvbnNlIHRpbWVvdXQNCj4gDQo+IEJvdGgg
YXJlIHBlciB0cmFuc2NvZGVyIGFuZCB0aGUgcHJpbWFyeSBhbHJlYWR5IGRvZXMgdGhlbS4gU2tp
cCB0aGVtDQo+IG9uIHRoZSBzZWNvbmRhcnkuIERvIGl0IGluIGludGVsX3Zycl9zZW5kX3B1c2go
KSBhbmQNCj4gaW50ZWxfcHNyX3dhaXRfZm9yX2lkbGVfZHNiKCkgc28gdGhhdCB0aGUgY29sb3Ig
RFNCIGFuZCB0aGUgTU1JTw0KPiBjb21taXQNCj4gYXJlIGNvdmVyZWQgdG9vLiBUaGUgY29sb3Ig
RFNCIG9mIHRoZSBzZWNvbmRhcnkgZmFpbHMgdGhlIHNhbWUgd2F5Og0KPiANCj4gwqBbQ1JUQzoz
NTQ6cGlwZSBCXSBEU0IgMSByZXNwb25zZSB0aW1lb3V0DQo+IA0KPiBpbnRlbF92cnJfc2VuZF9w
dXNoKCkgc2VuZHMgdGhlIFZSUiBwdXNoIHRvbywgc28gdGhhdCBpcyBhbHNvIGxlZnQgdG8NCj4g
dGhlIHByaW1hcnkuIFZSUiBpcyBub3QgZW5hYmxlZCB3aXRoIGpvaW5lciwgc28gbm90aGluZyBj
aGFuZ2VzIGZvcg0KPiBpdA0KPiB0b2RheS4NCj4gDQo+IFRoZSBEU0JzIG9mIHRoZSBqb2luZWQg
cGlwZXMgYXJlIG5vdCBzeW5jaHJvbmlzZWQgd2l0aCBlYWNoIG90aGVyLCBzbw0KPiBub3RoaW5n
IGd1YXJhbnRlZXMgdGhhdCB0aGUgc2Vjb25kYXJ5IGhhcyBhcm1lZCBpdHMgdXBkYXRlIGJlZm9y
ZSB0aGUNCj4gcHJpbWFyeSBwdXNoZXMuIFRoYXQgaXMgbm90IGNoYW5nZWQgaGVyZS4NCj4gDQo+
IHYyOiBVc2UgaW50ZWxfY3J0Y19pc19qb2luZXJfc2Vjb25kYXJ5KCkgKFZpbGxlKQ0KPiDCoMKg
wqAgQ2hlY2sgaW5zaWRlIGludGVsX3Zycl9zZW5kX3B1c2goKSBhbmQNCj4gwqDCoMKgIGludGVs
X3Bzcl93YWl0X2Zvcl9pZGxlX2RzYigpIChTYXNoaWtvKQ0KPiB2MzogQWRkIHRoZSBGaXhlcyB0
YWcgKFNhc2hpa28pDQo+IMKgwqDCoCBOb3RlIHRoYXQgdGhlIERTQnMgYXJlIG5vdCBzeW5jaHJv
bmlzZWQgKFNhc2hpa28pDQo+IA0KPiBGaXhlczogODJhMjczODAyZTI5ICgiZHJtL2k5MTUvcHNy
OiBBbGxvdyBQYW5lbCBSZXBsYXkgYW5kIFBTUjIgd2l0aA0KPiBqb2luZXIiKQ0KPiBTaWduZWQt
b2ZmLWJ5OiBNaWthIEthaG9sYSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPg0KPiAtLS0NCj4gwqBk
cml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jIHwgNCArKysrDQo+IMKgZHJp
dmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF92cnIuYyB8IDUgKysrKysNCj4gwqAyIGZp
bGVzIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0vaTkx
NS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+IGluZGV4IDZjNjhkNjNhMmM1NS4uMzdjYThkYWUxYjJi
IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5j
DQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gQEAg
LTM1MTUsNiArMzUxNSwxMCBAQCB2b2lkIGludGVsX3Bzcl93YWl0X2Zvcl9pZGxlX2RzYihzdHJ1
Y3QNCj4gaW50ZWxfZHNiICpkc2IsDQo+IMKgCWlmICghbmV3X2NydGNfc3RhdGUtPmhhc19wc3Ig
fHwgbmV3X2NydGNfc3RhdGUtDQo+ID5oYXNfcGFuZWxfcmVwbGF5KQ0KPiDCoAkJcmV0dXJuOw0K
PiDCoA0KPiArCS8qIFRoZSBqb2luZWQgcGlwZXMgZHJpdmUgb25lIHRyYW5zY29kZXIsIHNvIHdh
aXQgb25jZSBmcm9tDQo+IHRoZSBwcmltYXJ5LiAqLw0KPiArCWlmIChpbnRlbF9jcnRjX2lzX2pv
aW5lcl9zZWNvbmRhcnkobmV3X2NydGNfc3RhdGUpKQ0KPiArCQlyZXR1cm47DQo+ICsNCg0KWW91
IG5lZWQgc2FtZSBjaGFuZ2UgaW4gaW50ZWxfcHNyX3dhaXRfZm9yX2lkbGUgYXMgd2VsbC4NCg0K
PiDCoAlpZiAobmV3X2NydGNfc3RhdGUtPmhhc19zZWxfdXBkYXRlKQ0KPiDCoAkJX3BzcjJfcmVh
ZHlfZm9yX3BpcGVfdXBkYXRlX2xvY2tlZChuZXdfY3J0Y19zdGF0ZSwNCj4gZHNiKTsNCj4gwqAJ
ZWxzZQ0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF92
cnIuYw0KPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfdnJyLmMNCj4gaW5k
ZXggZTU5MzQ1YmQxZDMzLi4zNDliZDMyMjAxODYgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfdnJyLmMNCj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5
MTUvZGlzcGxheS9pbnRlbF92cnIuYw0KPiBAQCAtMTksNiArMTksNyBAQA0KPiDCoCNpbmNsdWRl
ICJpbnRlbF9kZS5oIg0KPiDCoCNpbmNsdWRlICJpbnRlbF9kaXAuaCINCj4gwqAjaW5jbHVkZSAi
aW50ZWxfZGlwX3JlZ3MuaCINCj4gKyNpbmNsdWRlICJpbnRlbF9kaXNwbGF5LmgiDQo+IMKgI2lu
Y2x1ZGUgImludGVsX2Rpc3BsYXlfbGltaXRzLmgiDQo+IMKgI2luY2x1ZGUgImludGVsX2Rpc3Bs
YXlfcmVncy5oIg0KPiDCoCNpbmNsdWRlICJpbnRlbF9kaXNwbGF5X3R5cGVzLmgiDQo+IEBAIC03
NzMsNiArNzc0LDEwIEBAIHZvaWQgaW50ZWxfdnJyX3NlbmRfcHVzaChzdHJ1Y3QgaW50ZWxfZHNi
ICpkc2IsDQo+IMKgCWlmICghY3J0Y19zdGF0ZS0+dnJyLmVuYWJsZSAmJg0KPiAhaW50ZWxfcHNy
X3VzZV90cmFuc19wdXNoKGNydGNfc3RhdGUpKQ0KPiDCoAkJcmV0dXJuOw0KPiDCoA0KPiArCS8q
IFRoZSBqb2luZWQgcGlwZXMgZHJpdmUgb25lIHRyYW5zY29kZXIsIHNvIHB1c2ggb25jZSBmcm9t
DQo+IHRoZSBwcmltYXJ5LiAqLw0KPiArCWlmIChpbnRlbF9jcnRjX2lzX2pvaW5lcl9zZWNvbmRh
cnkoY3J0Y19zdGF0ZSkpDQo+ICsJCXJldHVybjsNCj4gKw0KDQpEbyB3ZSBuZWVkIHRoaXMgY2hh
bmdlIGFzIHRoZSBwcmVjZWRpbmcgcGF0Y2ggaXMgZGlzYWJsaW5nIFBTUiB0cmFucw0KcHVzaCB1
c2FnZSBpZiBqb2luZXIgaXMgaW4gdXNlLiBBbHNvIFZSUiBpcyBjdXJyZW50bHkgZGlzYWJsZWQg
aW4NCmpvaW5lZCBwaXBlcyBjYXNlLg0KDQpCUiwNCkpvdW5pIEjDtmdhbmRlcg0KDQo+IMKgCWlm
IChkc2IpDQo+IMKgCQlpbnRlbF9kc2Jfbm9ucG9zdF9zdGFydChkc2IpOw0KPiDCoA0K
