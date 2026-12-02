Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E368E606A323
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 09:07:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AMRhayQv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9DF9D10FF7A;
	Wed,  2 Dec 2026 09:06:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B81EF10FF7A
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 09:06:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796202414; x=1827738414;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=SzUeBsjbjCEs8GdAaYAjEc9Zr2POqHX05oCDsp+Nv40=;
 b=AMRhayQv6/lOCRllvyhY6saigqUwsvFhlxaa9RIHNLCNOs+Np93X9XyO
 yuSEg7mf9KKkdbR4d8LHAhPdhOxcod8SUGS2qmKtubwbE+C+81uNv6NJZ
 ph6FRcWqq0T9rRwp62XsXC+x/A8YNnpc4xKtw0fWhd55E2SIaiJID6WnY
 BmUJViTVeheNjGjYS0getqYBjVZnKTkWFePUVNQlgNoNCfWa6Zn3v77fG
 7aaxPax9TGQQ0SfDTnBq8XH0xgf0ejtp6oexcuCsqnd+x5Uium60lv7Xy
 DJMDHQDBngLHux3hdSvoSL3ZrbMKeBctjzS9dEhbk0LBKZUXSDv2pxrEt w==;
X-CSE-ConnectionGUID: 57KyWoOUSQCZSMGo5eS2rg==
X-CSE-MsgGUID: ZDFHI26gT9mRHDa/x5u0pQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5113179"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5113179"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:06:52 -0800
X-CSE-ConnectionGUID: Dwyrz32uT2iBuW0V2xl3Vw==
X-CSE-MsgGUID: p+RODjk0R3qoR2PdK5lfRg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="14031021"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 01:06:52 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:06:50 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 01:06:50 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.19) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 01:06:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oKue/f383WhmtDtxBljuJzBaQCZmIIM7PLMTxNLhIFsWP04d/PckADxhlTjja7h2I0WSmhZQmPAHgY1oqEXlOdFI9hQHt8laQ3ysddG8adO/PA4vmKX4l1aqiSgjNgZ6od3gf+l/I4Bgf3/iFkApSbRlEUJpf3YCXi9eIQ1aNhg8xx/DSZCejXGifF5AYrJUStgUJYgWFNnaXeUsXe0DGcx2s4rTI31ghmtWXOiPLd1BjA2HpkNE5ogdclCwaqcRW55jJFyyCMzQys+FV02kAOxW1T6iiEJR417I96Z4q5jIGycFicVBXczJO/ge5tZsFI7UPFplm+y59+uxMIFTFg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SzUeBsjbjCEs8GdAaYAjEc9Zr2POqHX05oCDsp+Nv40=;
 b=UZFCJkX6WwKoWBAiKdC8V08zPmYHjb62iJW35j2zFi3CyS0bS4QuypSuk4ITUxY98Lyvosn/H/RH1ad4NtNxmAVeNotJockNdH04ELXDeB28AsGdBqL+f2S+qLWna9lvkv/pXO04KoEnFaPUkWtxmb6Z+MG+wmT96BSFkPxD4ebnDmx2F+tinZWHx7BKRGeW7IvloFooIn4zVTthgotEzIXtvJ7xjv6ZY3JK/M3EUiHzrFqHr2g6QvHRHxjRQ0psiZ5N/azcgn5U1AAil656P7lZPfyIqbR5tJD4tlX3IAg0XYmQjcuz96k/bsMFgc4BXcybQcR43CskJ0QifIsukg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CY8PR11MB7777.namprd11.prod.outlook.com (2603:10b6:930:71::14)
 by SA1PR11MB9634.namprd11.prod.outlook.com (2603:10b6:806:4dc::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 09:06:43 +0000
Received: from CY8PR11MB7777.namprd11.prod.outlook.com
 ([fe80::5a6:cd7:969c:fa41]) by CY8PR11MB7777.namprd11.prod.outlook.com
 ([fe80::5a6:cd7:969c:fa41%4]) with mapi id 15.21.0662.007; Wed, 2 Dec 2026
 09:06:43 +0000
From: "Govindapillai, Vinod" <vinod.govindapillai@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
CC: "Hogander, Jouni" <jouni.hogander@intel.com>
Subject: Re: [PATCH] drm/xe/pm: update pme flag on GT C6 state poll failure on
 runtime suspend
Thread-Topic: [PATCH] drm/xe/pm: update pme flag on GT C6 state poll failure
 on runtime suspend
Thread-Index: AQHdgPT4xs8O+AoNg0a035DfkBU0p7dIxdiAgACxIAA=
Date: Wed, 2 Dec 2026 09:06:43 +0000
Message-ID: <649d5a3587e797f48c5dea7b0f7f4ea3cad33dc5.camel@intel.com>
References: <20261130180232.205404-1-vinod.govindapillai@intel.com>
 <3a6408f3-23c7-488c-a005-29c6c2cad937@intel.com>
In-Reply-To: <3a6408f3-23c7-488c-a005-29c6c2cad937@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CY8PR11MB7777:EE_|SA1PR11MB9634:EE_
x-ms-office365-filtering-correlation-id: 76239750-2ae4-4c50-6991-08df5053957f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|10070799003|366016|1800799024|23010399003|11063799006|4143699003|261009223027099003|261009221227099003|261028144727099003|10067099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|56012099006|261022075727099003|261022105027099003|22082099003|38070700021|18002099003;
x-microsoft-antispam-message-info: 7dGlaIqQv/5bNJBQNl9WIG7bgsA2V7yGc2KF1sZVoSOD3WchtrwULYc9LCcU4iBS9os1pskNiQ65us0KrBgYfswPEdnII0fbDBNjQw7cno5wP8p6UV9YiayQ2bQ32clpATt6RV19dlZU1E6Fq/MD0Cik819zDp6rpeseDIVD8pGKHhKOzaLNJL1vK1TfOuNan9kt/iGCc5YZDVBJGCQo2NPIwaz2eD/m7pdFFfpTKjcbR/msUw4UD7d3+70Ce+grWJcLYZAd7vSvBB92NFDIFdroL0652Z7ES3fP/gdccJNybuXV3n4j5yID9ZCUrR4xtEN9VmW+PlwOd6g02NI6S0qfZ8+DyAK3A54hVjlKyhIwCXybTJ468WxjDukRu3pVRntgTI9GA+eQwgnbVS1UrzzHS1gDvyjPGlDJ8pOcxP9raKX+E7FvDguR0uSwIiZWEOh1SXGokKuCqfXV4aVjre+w+Z54NLsbaY/Ssh+JRSbkmhscsWkgg3iFltHc9x0W0XxemdpAaTD3rsWVXbnmbsdti7iRSDS8yXxRfike7pVfCRDdIF9MaBdPH3BB51Q39o6xxK7XptBMBr2vwyVrQcIouAHmBouRsTFNO+CBITUPYwfFJXbZ95nIQ6yvQBfg2TPc8yCrUYFYz8crOBIoTKmqcbd+TWfP4EwlysME/3Upg+U5Bki/mtRgub4ehBEdusCHNH1p4T6UAnZRlnGQl3BJ0a8pFDE6LHHCzOvfRP4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CY8PR11MB7777.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(10070799003)(366016)(1800799024)(23010399003)(11063799006)(4143699003)(261009223027099003)(261009221227099003)(261028144727099003)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(56012099006)(261022075727099003)(261022105027099003)(22082099003)(38070700021)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 2
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?cnkyL2FCbGkwNzJxZGNVN0IwZmpUckpUY0QvS0lITWNaclRMRnIxNDU2NmYw?=
 =?utf-8?B?anpuOUJJRlhJQlFOL3Ftb3NtSW5hYzBzTGIwYlVWZ0xONTJCR3FZMURKMEFW?=
 =?utf-8?B?UHFoR0NMaHVWQnpQTzl3NXVaVkpUVFhzRW8rbk1xclRGR0dzWENyd045ZnBR?=
 =?utf-8?B?b0pnNElxbVRWTVdtZ1hQUUs3am1OaG5MRzlDN3VrZCtFbUozVkFmTENPMGFy?=
 =?utf-8?B?ejd2VmNqeWdoVXhlcUc4S3YvVFZ1OGVYQmhGcFlMb2YwMDc5WWlLNTBVdFlP?=
 =?utf-8?B?WXprY21JQ1dLQ29WYmhBdFAvL1R5K0tuYnI1Nk5UMDFGaGlRVzlONStWaWN3?=
 =?utf-8?B?QWNQOFRJQjY3blZCZGY1T1ZDZ3ZvamhvWGR1STdKWEV1b2t4VTB3bzVDbkk5?=
 =?utf-8?B?c29TZ0tnM1dSa1NMTFp6QUltbDQyUkFpd1VQQmxEZzB1QmxQcU5Dam52QTJD?=
 =?utf-8?B?cGN6M0dYYW81d3lXUENIZ3JHR1Y5Y1dRMDRwVTl5T1BYdlM0Y1hTdXRpL2RD?=
 =?utf-8?B?L2dkdDlwWWlLRE5uVW9HVk9zc0syTEIvWStmVFVnMUZudGlqTDd1azdPdnhM?=
 =?utf-8?B?ZHpBRVo2ZEtFSG9tNGtQQjBVTEUyUXRoWUVlQ0lET1MrOFZBWkJ0MjR5Tldj?=
 =?utf-8?B?ekpqejZkNkhzQzh1SmhxRlpaMHJqNHp1akZXZVpFNzJsTEN2aGdEMU5wVHhF?=
 =?utf-8?B?Y0VtQkdqcjYrYW9TeVN4UUtZSnRzNmRob09xUDVNM1hvdTdpY1V1THQ0WUdw?=
 =?utf-8?B?VFhTZ3hoSUR1dCtqNkoxdTdNNmJKRE1vUE4vKzd1SEVFUFZoYk5lTko2aWhI?=
 =?utf-8?B?blBuU21uOGlobkFCcGZyUXg3UHV0cnRsY1BHWElIcFhXaEJNWDJPczJmY2lT?=
 =?utf-8?B?K1k2Z2lMZEdUeVJKMEJXaHZwdFRzTnBYaXZlRjBadko2dEJzQ0dOSTh4Y3lG?=
 =?utf-8?B?am8reUxMblkrcW94YzIwSzVZbXJFWElzTXNGRVpQem5OMmtiV2QzV0Q0NHBQ?=
 =?utf-8?B?Rmk4MHhpTUI2Q0NhNXBmRzdMeGk4WUVjVWVUUUxVVVdlakVhNEp4SHZBa3FQ?=
 =?utf-8?B?TDB4Q1I1d1dBczdBdE9lRzBDN3Zmai9FT2RKVFpiN0RoVENLU3F2TnJ3amlW?=
 =?utf-8?B?Z2FQT08zVE1icDc4SUVmTi9jN2hFWmdTTFhQWUR3Rjc2TDZJdFhocjE2TVpY?=
 =?utf-8?B?bHR3SkxCSHZlNlFTRHpnQVNKM25oVytFUEtjZTVzMUlhWUlFU0MvOEJkUXU5?=
 =?utf-8?B?SHJiTktPMjFaZG5tSGhsaUkvelV0ZGV1RWk4ejdyRWtwY2FrZlJuOHgxU0Vn?=
 =?utf-8?B?TkZGMHVNMjNZdkdQYVkxcG1HRTVycEZzaE9TUGlVS0MrRktTNGlVWGdrVmpx?=
 =?utf-8?B?QjhPR05UQXpJY3c2K3h6cHZaZDJvTjdFVEhyaWJZUGdSS2tHNWg1dWlTRHlM?=
 =?utf-8?B?dlh6Qkt2NUtVVktqcmw3MWtmWWhmWmxzbFlrT29vMjRqaTdycUNOL0l1bmx1?=
 =?utf-8?B?VEVDK0lma1VrTWttN1FjU0lERnhCS2NlMEJyc3VLdnhPckx1NWlMKzNkR3pU?=
 =?utf-8?B?MWxpajRRTDZsUjZwWC9ZM3RzR2lVZWRPa3A2Ykl6MDFtUWFhYTlEUVE4NmRF?=
 =?utf-8?B?NldkNUoxd0s3TnVaZmtEeitxYWxJQ1JGdHlqdEVtc21IS0JTVzlQK09VUFk4?=
 =?utf-8?B?bFdaZjM5eFR0b0VCbjJ0dWtUcmdLS09uWlY4ZU9Qc0dsOVA4QWp1NGd3WTRk?=
 =?utf-8?B?czFIRDlEWGNucjdIVWJocTZBMTJaeDlud3BLc3lKT3k4UWdFU2M4MTVSWnZk?=
 =?utf-8?B?cU1ZVnp1NHJ4MVNscjUxb2tTc0JTUG5nYUorRzFoTThmK0VIVFV5dzl5Y0Fi?=
 =?utf-8?B?Y0pPdFBwTDJGY0ZsTGR4V3R6bFRJa0dUSmYyK3NNdXB1WnBpN1E2QlVyb0dF?=
 =?utf-8?B?VjFhZ2pvenBhTCtYYUZ6NlhxWWNta2hhUmZmRzJMQ284cG5BSXlQc2FnTmw1?=
 =?utf-8?B?ZjI3R1VYYzhoeWpEaEoxMEw3cVJuSldQTnZaRUFYbUtRN3ArR2xpbjFBek10?=
 =?utf-8?B?T2lCZTg5ZjBHbWIvOEp0TENYWjlHZDB0aWdHZC95R3ZUYlpna1RLK25iTUxL?=
 =?utf-8?B?TjBYSWIzR3JCSmV6dzJ2WElhU1ZIL2kyQVhzZ25yNXU5dFFPeVBIaUJtTUlh?=
 =?utf-8?B?WkNmbFZKSUJLZWZuNTVhOWZrMk1CRURHTDdkbHJVRHo4TGRKYU9VdU5RSnBm?=
 =?utf-8?B?bHNNRU9Bd1lYMU1DVk1oQ2U2citTcDFLV1JsTllRZGk2NnBtWHBZNFpXSURF?=
 =?utf-8?B?ZkhRT216SmZNaTJhdnpGdDhONWJtTFhCWnF0QVNVRjY0enphMnUySmlXRDJP?=
 =?utf-8?Q?zanqJr9RQY1p4Y4uqwSEpFSpEiD+xTdjVuIOzFgo9keLk?=
x-ms-exchange-antispam-messagedata-1: /HuZ26C1Qs1QkInAa3etD8cQX2pxFrPBwwo=
Content-Type: text/plain; charset="utf-8"
Content-ID: <CF3D4BE2E4DA9E479423F1BBFAC779F7@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: AxKmt3mh+E+eiyN261XocijnWIC+udjFGmXXwXScwTIOM6XHS0aR6rwGELXK+Eh9ri9pYHETMbmYJxeugRMXxCTB1d40ZnTEAduD2/qParBFOzrQI2ayzQPfFMMJbLzRIUI8qrHXCQFUIyrITKL9qDZlfOM3/d6a/a8eKviF1Z9XR/HyvTt02M5uY36x+NoW4wk04aoQ6hgtnCQmyqJ7W3juXksW+Th//TEFRBlOEmIgHm58YbpLkRjyHiJF1t477E2w2IuO6nDp6tRaHPtTNoOnCCAVG0Ci5IFMQOltHGr8IwNsvWjz9GvJld8eBbl5NwXrZGtm5bp56qekpez33Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CY8PR11MB7777.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 76239750-2ae4-4c50-6991-08df5053957f
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 09:06:43.0495 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: akxhrV2lwm62bqgnuNy1zKBgMv28zk67iKajKhvv0FAIrj7ZAM4QQAeQyPw3xWQHj+07I5dgNeuhqJBargVE3M3bb6DLTlSQ5dIUZRdpX/4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB9634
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

T24gVHVlLCAyMDI2LTEyLTAxIGF0IDE0OjMyIC0wODAwLCBCZWxnYXVta2FyLCBWaW5heSB3cm90
ZToNCj4gDQo+IE9uIDExLzMwLzIwMjYgMTA6MDIgQU0sIFZpbm9kIEdvdmluZGFwaWxsYWkgd3Jv
dGU6DQo+ID4gRHVyaW5nIHRoZSBydW50aW1lIHN1c3BlbmQsIGlmIHRoZSBHVCBDNiBzdGF0ZSBp
cyBub3QgcmVhY2hlZA0KPiA+IGJlZm9yZSBEMw0KPiA+IHRyYW5zaXRpb24sIHRoZSBkZXZpY2Ug
aXMgcmVzdW1lZCB3aXRob3V0IHN1c3BlbmRpbmcuIEJ1dCB0aGUgUE1FDQo+ID4gZmxhZw0KPiA+
IGlzIG5vdCB1cGRhdGVkIGluIHN1Y2ggYSBmYWlsdXJlIGNhc2UuIEZpeCBpdC4NCj4gPiANCj4g
PiBGaXhlczogMzIwNjYyMzgxY2EyICgiZHJtL3hlOiBQb2xsIEdUIGZvciBDNiBiZWZvcmUgRDMi
KQ0KPiA+IFNpZ25lZC1vZmYtYnk6IFZpbm9kIEdvdmluZGFwaWxsYWkgPHZpbm9kLmdvdmluZGFw
aWxsYWlAaW50ZWwuY29tPg0KPiA+IC0tLQ0KPiA+IMKgIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9w
Y2kuYyB8IDI1ICsrKysrKysrKysrKysrKysrLS0tLS0tLS0NCj4gPiDCoCAxIGZpbGUgY2hhbmdl
ZCwgMTcgaW5zZXJ0aW9ucygrKSwgOCBkZWxldGlvbnMoLSkNCj4gPiANCj4gPiBkaWZmIC0tZ2l0
IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX3BjaS5jDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0veGUv
eGVfcGNpLmMNCj4gPiBpbmRleCBhYzA0YTQ1YWIxM2UuLmE3NDFlZWQwNzBmMyAxMDA2NDQNCj4g
PiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfcGNpLmMNCj4gPiArKysgYi9kcml2ZXJzL2dw
dS9kcm0veGUveGVfcGNpLmMNCj4gPiBAQCAtMTQyNyw2ICsxNDI3LDIxIEBAIHN0YXRpYyBpbnQg
eGVfcGNpX3Jlc3VtZShzdHJ1Y3QgZGV2aWNlICpkZXYpDQo+ID4gwqDCoAlyZXR1cm4gMDsNCj4g
PiDCoCB9DQo+ID4gwqAgDQo+ID4gK3N0YXRpYyB2b2lkIHhlX3BjaV9ydW50aW1lX2Rpc2FibGVf
cG1lKHN0cnVjdCBkZXZpY2UgKmRldiwgYm9vbA0KPiA+IHBtZV9lbmFibGVkKQ0KPiBUaGUgbmFt
ZSBvZiB0aGlzIGZ1bmN0aW9uIGFuZCB0aGUgYXJnIHNob3VsZCBiZSBkaXN0aW5jdCB0byBhdm9p
ZCANCj4gY29uZnVzaW9uLiBNYXliZSB0aGUgYXJnIG5hbWUgc2hvdWxkIGJlIGJvb2wgcG1lX3N1
cHBvcnRlZD8NCj4gPiArew0KPiA+ICsJc3RydWN0IHBjaV9kZXYgKnBkZXYgPSB0b19wY2lfZGV2
KGRldik7DQo+ID4gKwlzdHJ1Y3QgeGVfZGV2aWNlICp4ZSA9IHBkZXZfdG9feGVfZGV2aWNlKHBk
ZXYpOw0KPiA+ICsJdW5zaWduZWQgaW50IGZsYWdzOw0KPiA+ICsNCj4gPiArCWlmIChwbWVfZW5h
YmxlZCkgew0KPiA+ICsJCWZsYWdzID0gbWVtYWxsb2Nfbm9yZWNsYWltX3NhdmUoKTsNCj4gPiAr
CQlwY2lfZW5hYmxlX3dha2UocGRldiwgUENJX0QzaG90LCBmYWxzZSk7DQo+ID4gKwkJbWVtYWxs
b2Nfbm9yZWNsYWltX3Jlc3RvcmUoZmxhZ3MpOw0KPiA+ICsJfQ0KPiA+ICsNCj4gPiArCXhlX3Bt
X3VwZGF0ZV9wbWVfZW5hYmxlZCh4ZSwgZmFsc2UpOw0KPiA+ICt9DQo+ID4gKw0KPiA+IMKgIHN0
YXRpYyBpbnQgeGVfcGNpX3J1bnRpbWVfc3VzcGVuZChzdHJ1Y3QgZGV2aWNlICpkZXYpDQo+ID4g
wqAgew0KPiA+IMKgwqAJc3RydWN0IHBjaV9kZXYgKnBkZXYgPSB0b19wY2lfZGV2KGRldik7DQo+
ID4gQEAgLTE0NTQsMjAgKzE0NjksMTQgQEAgc3RhdGljIGludCB4ZV9wY2lfcnVudGltZV9zdXNw
ZW5kKHN0cnVjdA0KPiA+IGRldmljZSAqZGV2KQ0KPiA+IMKgIA0KPiA+IMKgwqAJZXJyID0geGVf
cG1fcnVudGltZV9zdXNwZW5kKHhlKTsNCj4gPiDCoMKgCWlmIChlcnIpIHsNCj4gPiAtCQlpZiAo
cG1lX2VuYWJsZWQpIHsNCj4gPiAtCQkJZmxhZ3MgPSBtZW1hbGxvY19ub3JlY2xhaW1fc2F2ZSgp
Ow0KPiA+IC0JCQlwY2lfZW5hYmxlX3dha2UocGRldiwgUENJX0QzaG90LCBmYWxzZSk7DQo+ID4g
LQkJCW1lbWFsbG9jX25vcmVjbGFpbV9yZXN0b3JlKGZsYWdzKTsNCj4gPiAtDQo+ID4gLQkJCXhl
X3BtX3VwZGF0ZV9wbWVfZW5hYmxlZCh4ZSwgZmFsc2UpOw0KPiA+IC0JCX0NCj4gPiAtDQo+ID4g
KwkJeGVfcGNpX3J1bnRpbWVfZGlzYWJsZV9wbWUoZGV2LCBwbWVfZW5hYmxlZCk7DQo+IA0KPiBz
YW1lIGhlcmUsIHBtZV9zdXBwb3J0ZWQgd2lsbCBiZSBiZXR0ZXIgaGVyZSB0byBhdm9pZCBjb25m
dXNpb24uDQo+IE90aGVyIA0KPiB0aGFuIHRoYXQsIExHVE0uDQo+IA0KPiBSZXZpZXdlZC1ieTog
VmluYXkgQmVsZ2F1bWthciA8dmluYXkuYmVsZ2F1bWthckBpbnRlbC5jb20+DQoNCkhpIFZpbmF5
LA0KDQpUaGFua3MgZm9yIHRoZSByZXZpZXcuDQoNClBNRSBzdXBwb3J0IG9yIGNhcGFiaWxpdHkg
aXMgZGVjaWRlZCBhdCB0aGUgcHJvYmUgYmFzZWQgb24gZ2Z4IHZlcnNpb24NCmFuZCBQQ0kgUE0g
Q2FwIHJlZ2lzdGVyLiBQTUUgZW5hYmxlZCBpcyBiYXNlZCBvbiB0aGUgcGNpX2VuYWJsZV93YWtl
KCkNCmNhbGwgd2hpY2ggd2UgbmVlZCB0byBkbyBleHBsaWNpdGx5IGJlY2F1c2Ugb2YgeGUgUE0g
aG9va3MuIFNvIHRoYXQgaXMNCnRoZSBjb250ZXh0IGZvciB0aGUgbmFtaW5nIGZvciBwbWVfZW5h
YmxlLiANCg0KQlINClZpbm9kDQoNCg0KDQo+IA0KPiANCj4gPiDCoMKgCQlyZXR1cm4gZXJyOw0K
PiA+IMKgwqAJfQ0KPiA+IMKgIA0KPiA+IMKgwqAJZXJyID0geGVfcG1fd2FpdF9hbGxfYzYoeGUp
Ow0KPiA+IMKgwqAJaWYgKGVycikgew0KPiA+IMKgwqAJCWRybV9kYmcoJnhlLT5kcm0sICJSZXN1
bWluZyAtIEdUIEM2IGNoZWNrDQo+ID4gZmFpbGVkISIpOw0KPiA+ICsJCXhlX3BjaV9ydW50aW1l
X2Rpc2FibGVfcG1lKGRldiwgcG1lX2VuYWJsZWQpOw0KPiA+IMKgwqAJCXJldCA9IHhlX3BtX3J1
bnRpbWVfcmVzdW1lKHhlKTsNCj4gPiDCoMKgCQlpZiAocmV0KSB7DQo+ID4gwqDCoAkJCWRybV9l
cnIoJnhlLT5kcm0sICJSZXN1bWUgZmFpbGVkIGFmdGVyDQo+ID4gc3VzcGVuZCB3YXMgY2FuY2Vs
ZWQiKTsNCg0K
