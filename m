Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5736D606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:27:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bPsIeCIS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C4AA10E57A;
	Tue,  8 Dec 2026 09:27:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0F0E110E2E6;
 Tue,  8 Dec 2026 09:26:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796722016; x=1828258016;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=HQ+0diMAqpe0dKt++E/g1zv4fAkGGzjVSGh0JITtd3w=;
 b=bPsIeCISAB/wMd0AFuljrES+kVyUwXOBthtEa8XMCcAfzTnHrKvfysbN
 WVXW98FKR7w9atS0N0HlcIuWWN2JzU9GgkqAHngOSrSdo6ONoXM7+SMbH
 RfsXQRV2/XA5n9xfEMvuUfZenuRjkYUKaOYZvJPM4KryizHnbyCSGjPAv
 0FAzkinsbYX12FvjF9Mry+EvaejcjFTCO76pSv9Mqb984EZv1wAez+FP8
 JFjw1rt/EXu8TL2qL8q+lEqXDbpuiiaxqj/35ZU6zxWRjBQxI/3dylOPu
 l7GsM+VxtvUltB90vuduhNjMIWRoAVK4i3gjY+pKzbf4VBt/z3nlYHET7 A==;
X-CSE-ConnectionGUID: nIn2lNZpRXy7hgZttwBh2A==
X-CSE-MsgGUID: 2IWDKQ8ZT0CNUOMGpFoIQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5675273"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5675273"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:26:55 -0800
X-CSE-ConnectionGUID: ooCrnd22TN2Kt15k2sWnoQ==
X-CSE-MsgGUID: da4lbQNVSzO2vl1USLqcoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14874380"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:26:56 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:26:54 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:26:54 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.18) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:26:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w78OBDQVonL6aGTQXW97adxTHzDqyq5hSboMIXVyw/IGC4CJvnk5Bzdb1jkBOpy/4ojFcRE4C8Ztj8JPleyESgGLnLHr8ZUYaOUfJdHBs6zLGqJ5Azhpt+ic9fdylJB1a4YRuktR8WlZgdVgymSgtKLMhG//KiK+UXWiOUvjzkWu2r4umup1QxYBNkPs1KqawIToP+2mv8OJFI+nDZzekdyyBn5SHZfFlV4jJ8Q7BiZH+VgjWbyYJ3NwIkrQRu+0tvsHZBEjJHWGtr9GDOvBFepVir5QAn1TbkXVE5/RT4dg0MzLQPI2SJYNnV9j5NOAXV2kY8T98gMpYNMWXDylyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HQ+0diMAqpe0dKt++E/g1zv4fAkGGzjVSGh0JITtd3w=;
 b=xXKXipxrfoPcVKKwyid21wVXYmNLFApOxbvrlxM/4K0JQyxLwV1LtMpJ7nXQyzqsPOZxuMuG8CFpwOP3CYMnC4aojySQLJC5Gwk5riNYjs+FaBX1AsFlmxOLrLJAVxSUIBL/n2H3BG9YlheW0YiSd8X758iti8P2etCo6WsDPmgWeWgPvjOMcpit4u+Dydt2jt0PNaZOnTM1zR8zTW0LJYUULy+lLKDb05Uu64ZYT4vUa8H0EcvfFRHgOWEpaQIoqkBKR3Fozq63u90Z8UM1ngcH40hgxl/tk7hG0RarTMK61pMpz0Py5fod2SLX34va+wgfivbke/LBqzj/mfPc2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by DS4PPF708A6BB3E.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::30) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:26:46 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::5359:a576:4e49:cef4%5]) with mapi id 15.21.0688.011; Tue, 8 Dec 2026
 09:26:46 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Shankar, Uma" <uma.shankar@intel.com>, "Borah, Chaitanya Kumar"
 <chaitanya.kumar.borah@intel.com>, "Nikula, Jani" <jani.nikula@intel.com>
Subject: RE: [PATCH v2 17/18] drm/i915/display: Use pipelock on PTL
Thread-Topic: [PATCH v2 17/18] drm/i915/display: Use pipelock on PTL
Thread-Index: AQHdfjYCJ/s+2smGqE2aj1DiJ0BlZbdS6rEAgAAFQ6A=
Date: Tue, 8 Dec 2026 09:26:46 +0000
Message-ID: <DS4PPFE901A304F5A4AE3B9B8C80FD647F6E3562@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-18-suraj.kandpal@intel.com>
 <432cae1c-42d2-43c7-be69-5f6c79775a1f@intel.com>
In-Reply-To: <432cae1c-42d2-43c7-be69-5f6c79775a1f@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|DS4PPF708A6BB3E:EE_
x-ms-office365-filtering-correlation-id: d4f7d8c1-7c97-429a-7379-08df550d6126
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261022075727099003|261026140227099003|261026121527099003|261022105027099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: uvEgHS3+ONmXE+5fOqEgCeW1wVPufhGoTM7Wzaw3ByHAR2BSxOlk7vewIZvuZki9KpUXH1CLa+rpPjh5frVkMYMPBzziXOZDxUvW20f/YWATj2nnSOP4uiHkSaxPgH9a08M3lo/rmUdeT+7VGnX3b0HKpS4A3sOBHlswfJ6M5pqFi5I8Ke22AWGUXc9FjEMQ0QtI10p86Cp/7+oMUEvwtpQmIUZ45Si5jFoTZs6dpnOrb9DZM5EGAxTfhbez1cCRb9et4hz6KgoTqLwxJkbZ3mFrqhE0Ki3sWNzdahSrpfgGiJf3nz1zmzfbGM9Qc2H/Otezhu+sNwYf2+21FupIAV7LWZiE6/P9Fw4AAp+xeWZRgb8N1YFKiq6D8m0WpkKJsrGjtb2LYeVgtGoJF+iCV5q6xvB+yjQxDTw3IYHKCurKtG5NumiE6tAqvT0nYIQpj/AOBmeFINA541QtEMfV13W/YyHyxLDLRBRSoDDGYwr/rWePUdpCT19+hHWfZa1o9bRwybJLfyKvVe82/03mqp5uLRlk7IYYbHYOXjXMgUtp8ywKcya6mNxNP8mEwT3Gc4zZrlFshlRZ1uHlby0Q00obGEYc2i3vaTp3Uip0OEWpv7s2VZjwOBCzGeBDKObdY+FalwVCz0i6xwIOp8RWigacYRDVn7m5a2+NKQFwZEP6KKhgQijPdbKgRUAITXHyYMAzyCO0RZ78ineAQj0t/g==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261022075727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Wkg1RHAxMkxEalNrOFdGbUZZTStkeDllNWFRMURnK3hvYllBZ09SdzJ3aVQ0?=
 =?utf-8?B?Wmk4U3lCVlN4V1ozNENHeG5rbGh1bG9qZlJRS1JZcTF1NTl4a2hyblkyNnJX?=
 =?utf-8?B?b1FDRWU4L0NWd3hveElQc3d1OGtFalYvNE8yVkxFTnhYQmsyZ1ZTN0pjRXlE?=
 =?utf-8?B?SmJvanZxeGlNR0FxSC9RT0lhZ1ljZGpSbFpCc3IycmJldnJ6NzJqQ1NYVjMy?=
 =?utf-8?B?TmcvWitURW5CU1V1THlDMnVqbWJ5NHRTd1Nwb2M0Wlh3SUdkZDFRb3J1S01I?=
 =?utf-8?B?RUxlRnA3OVBoYWVrTEw2TWlBaXAranM1Zm04WmRjd0prc2V6TlF6OTh2WUpp?=
 =?utf-8?B?YjlFMmg3Mk9YVzR4UkZ0UVo0Vm95S011bzVLM25OMUE0S0dYNEt0YVRkUTl3?=
 =?utf-8?B?N2xPSHRYY3U3ZExmZG5seXVwTmV3RUhPay9UWGtVMGxZQW9sTGhWTTdxQkVM?=
 =?utf-8?B?VHpuaE5uUW1kQjVYNVJlUjErNFFkZVN0YlUySVkzTEgrWDcwWnQ2c3ZIZEFW?=
 =?utf-8?B?RXExSnBodlNiMkMvWEkwdzQ4TFNrbU5VM3J6a2l0eWtjVlVzNFZKUVZDb2hh?=
 =?utf-8?B?K3F5TTBFUXl1MDZwWmxXUHFIekt1SWZoNDRVVmxMRkluWDl0NEZJcURxdTBs?=
 =?utf-8?B?eFhYV1J2M3oyZ1JxSThYZFk5VERqcDl6WS9uQXJUanY0OEN3SVJXVmxoR0Ri?=
 =?utf-8?B?TTFCK0dEUDBPdGdlVWhneDJKVFFZUTBMcllNcmw3Ymk4QmVjLy9vRmhrTUc2?=
 =?utf-8?B?VjhZZ2Q2RDgyWmNsTThERUx4YzlHSnBjQ3JjckY5dVB2OFFxN0pqT3pvT0hZ?=
 =?utf-8?B?S3RtZ3l2cjNaY2J3Y2dNWHNDM3BVZ05KR1lWa1VuZkFncVFFckNNRDZrMUp0?=
 =?utf-8?B?bnVhYXF2UFpNcmhjSXZqNERiVEREWG9tQ1hPaGRyYkN6UFRhWmJvbjIxVDRM?=
 =?utf-8?B?YUNYSUk2K1E0Qi9jYUUyU1IyTk9DZVJ6RC9GYzZUWnRDcEN5aytFR2pkZjBt?=
 =?utf-8?B?TEt5dSt5eW9aeHhqZnh3by83cXhrL3doWWpQNGZyeXZaalRDSzlFUVg0RGJv?=
 =?utf-8?B?MFdFY2hKSHlFazdEWTJxSW9kWldEeGxVU1A0OUtNdWZKTkIvL0FzRjlnRzgr?=
 =?utf-8?B?MlAyc1FZdTdqWVRlMkxMVUVXVUpJeVhub0V6bnNqaDBnYi9jbkoxK3hkYng0?=
 =?utf-8?B?WkVHRUtGczEvTDR1dWE2S3VuRzl2bGV1WmJUeGZQSUpheSs5VUJnSXYyQzUz?=
 =?utf-8?B?eWdPZlNSMFM0UjhhQStoMm8yNlZUUGY1b1J0NHZ6VG93cDdBdHZTZHRMdE5I?=
 =?utf-8?B?RklqRDlncGY0MVc2NzlRT2RwY0EvMEl4enVnNTVrYkttaVhBbjBERFdDbDNo?=
 =?utf-8?B?Wk9XcXd5cmNwVzdJRE9jMlZCQ1dFM0NCN0RQQTc4QzV3M0d3RnlhaUtQdmp2?=
 =?utf-8?B?dDhHSEFXV2lSMFVaZHhDWGZpazNvelQyaDdoaHNaZS9JMVAvWnVTS21CeHJh?=
 =?utf-8?B?QWVEc2dWbXE1RldBRTk5a1dCV25NTGNqTTBCWVpEaXpGazkzUVBjdXdMMUpF?=
 =?utf-8?B?OVh0MzBTanBkYUhhY2tvTEtndmpiL0hDZ0kwNTh0eXVQdk9vKzVVNEJRSHF0?=
 =?utf-8?B?dGZ1ZTJXaUlSaHhmM2h1T2FOK3BtL2xlWmg4cnlSZ1Q1OHMvdHpraDMwTE92?=
 =?utf-8?B?cVBOMDhGSW1aR0NRTlZUbDMxd2YzbnVBQnpWSXltaDVCclhtRGpBQ1E4NEN0?=
 =?utf-8?B?aG9jdE1PV0pYTmt3bERLdGwxZkhZcEczekFxMEtmY2hETWFKTzRsTGtpbVRC?=
 =?utf-8?B?d2pLc2pXMGJzS2owQnN4SnMyQUJqWjVyWlIxa0NVazQyVUMyRmU2cTFVa3d2?=
 =?utf-8?B?OFdzK1VjWnZmRkkwUkVGRWlaOUk4M0xudEN5aGUxVFd4aTEzV2tSOVJ1WkRi?=
 =?utf-8?B?Tit0cURZWGdIV2VMY3NiVDNqeXltcUhqQk8wVllwbmFEL3lNdFgzdUJHL3lE?=
 =?utf-8?B?bjVINWZaVFBUeWg4clJsNWJJWXdPc0ZpdUZ5dXg4dWFiYVkzWVR5RmJmeEFq?=
 =?utf-8?B?NktpZHAzenlPM1N3QlM1MHpyOG5nWnhndlYreU5Cc3dDaHd1c3NQaE1LQ0Nu?=
 =?utf-8?B?NldJUHpGWDBZWjRtODY1QjdSbDlMK2d6ZzFWWk1TQmtjakY0dkFoNTRjVWZW?=
 =?utf-8?B?aGZpdmI4bW4zZnVQd1hxL056T3RMWmEvVktNWTJQSlcwc1V0ek1BRTUwdmV3?=
 =?utf-8?B?dzNsMVdXem5ZUWlpVzJtaXdJdGpOVmJKbW9pcUo2NGJQcXFCd3l1dGlvUUFl?=
 =?utf-8?B?TE1FNERCdG9mb055dVl5ZEFnWmlHa0JIV0FvTHNESXYycEM3WWk5UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: RH9Gs2SS68RpUuMOBC4jeGmiORNsk75NTeO9pNNd1oaW1juOT/j1ZOuMsujR95Ra/31UteVSP7LuhESIRh+kEOd6hnnr6gZx9x2VfW3dP42Rh8wvgMhNZph0+Sof27o3y0bb0UDnAKjNCy2QncZ9qNHhQFxKmoWjduwtxgVIU23eRHOnLOjYSesiBhrvPgVNbpAfX6mGb46MA1S0E8D8h3wBAYaKcSiF0KisoaYJqMM6eES/8NwFdpm+xKYKmBjshhZEubcciovloKx+gMUh53PkTNtrXzIKwMBvp0pXg8s/SFuZst82b3XvJ6H/kiHK+b4LidFmkn+91nKSfNVAvw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4f7d8c1-7c97-429a-7379-08df550d6126
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 09:26:46.2563 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 1O/xhLpyWHcelJYGPorqbeM1ramQdL26wAUoWBLHGmqasPcpO86Z9rxtj/RE2bZLDw71yaMzf/ySRDBtW9Qhaw==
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
IDE0OjM4DQo+IFRvOiBLYW5kcGFsLCBTdXJhaiA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+OyBp
bnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOw0KPiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVz
a3RvcC5vcmcNCj4gQ2M6IFNoYW5rYXIsIFVtYSA8dW1hLnNoYW5rYXJAaW50ZWwuY29tPjsgQm9y
YWgsIENoYWl0YW55YSBLdW1hcg0KPiA8Y2hhaXRhbnlhLmt1bWFyLmJvcmFoQGludGVsLmNvbT47
IE5pa3VsYSwgSmFuaSA8amFuaS5uaWt1bGFAaW50ZWwuY29tPg0KPiBTdWJqZWN0OiBSZTogW1BB
VENIIHYyIDE3LzE4XSBkcm0vaTkxNS9kaXNwbGF5OiBVc2UgcGlwZWxvY2sgb24gUFRMDQo+IA0K
PiANCj4gT24gMTEvMjcvMjAyNiAxMTozOSBBTSwgU3VyYWogS2FuZHBhbCB3cm90ZToNCj4gPiBU
aGUgcGlwZWxvY2sgZmllbGRzIG9mIFRSQU5TX0RESV9GVU5DX0NUTDIgYXJlIHRoZXJlIHNpbmNl
IFhlMywgc28gUFRMDQo+ID4gY2FuIHN5bmMgdGhlIHRpbGVzIG9mIGEgdGlsZWQgZGlzcGxheSB3
aXRoIHBpcGVsb2NrLCB0aGUgc2FtZSB3YXkgYXMNCj4gPiBOVkwuIEVuYWJsZSBpdCBvbiBQVEwg
YXMgd2VsbCwgd2hpY2ggcmVwbGFjZXMgcG9ydCBzeW5jIHRoZXJlLg0KPiA+IFBUTCB1c2VzIHRo
ZSBDMTAvQzIwIFBIWXMsIHNvIGFsc28ga2VlcCBTU0Mgb2ZmIGZvciBwaXBlbG9jayB0aWxlcyBp
bg0KPiA+IHRoZSBDWDAgUExMIGNvZGUuDQo+ID4NCj4gPiBCc3BlYzogNjk5NjUsIDczNTIxDQo+
ID4gU2lnbmVkLW9mZi1ieTogU3VyYWogS2FuZHBhbCA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+
DQo+ID4gLS0tDQo+ID4gdjEgLT4gdjI6DQo+ID4gLSBDaGVjayBmb3IgYSBEUCBjb25uZWN0b3Ig
YmVmb3JlIHRoZSBwaXBlbG9jayBjaGVjayAoU2FzaGlrbykNCj4gPg0KPiA+ICAgZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9jeDBfcGh5LmMgICAgICAgIHwgNiArKysrKysNCj4g
PiAgIGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV9kZXZpY2UuaCB8
IDIgKy0NCj4gPiAgIDIgZmlsZXMgY2hhbmdlZCwgNyBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9u
KC0pDQo+ID4NCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9jeDBfcGh5LmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxf
Y3gwX3BoeS5jDQo+ID4gaW5kZXggZDEzYmIzYjI3NTBhLi4xZDg5MDZiNWJjZGYgMTAwNjQ0DQo+
ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9jeDBfcGh5LmMNCj4g
PiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2N4MF9waHkuYw0KPiA+
IEBAIC0yNSw2ICsyNSw3IEBADQo+ID4gICAjaW5jbHVkZSAiaW50ZWxfaGRtaS5oIg0KPiA+ICAg
I2luY2x1ZGUgImludGVsX2x0X3BoeS5oIg0KPiA+ICAgI2luY2x1ZGUgImludGVsX3BhbmVsLmgi
DQo+ID4gKyNpbmNsdWRlICJpbnRlbF9waXBlbG9jay5oIg0KPiA+ICAgI2luY2x1ZGUgImludGVs
X3Bzci5oIg0KPiA+ICAgI2luY2x1ZGUgImludGVsX3NucHNfaGRtaV9wbGwuaCINCj4gPiAgICNp
bmNsdWRlICJpbnRlbF90Yy5oIg0KPiA+IEBAIC0xOTkyLDYgKzE5OTMsMTEgQEAgc3RhdGljIHZv
aWQgaW50ZWxfY3gwcGxsX3VwZGF0ZV9zc2Moc3RydWN0DQo+IGludGVsX2VuY29kZXIgKmVuY29k
ZXIsDQo+ID4gICAJaWYgKGlzX2RwKSB7DQo+ID4gICAJCWlmIChpbnRlbF9wYW5lbF91c2Vfc3Nj
KGRpc3BsYXkpKSB7DQo+ID4gICAJCQlzdHJ1Y3QgaW50ZWxfZHAgKmludGVsX2RwID0gZW5jX3Rv
X2ludGVsX2RwKGVuY29kZXIpOw0KPiA+ICsNCj4gPiArCQkJaWYgKGludGVsX2RwLT5hdHRhY2hl
ZF9jb25uZWN0b3IgJiYNCj4gPiArCQkJICAgIGludGVsX3BpcGVsb2NrX2Nvbm5lY3Rvcl9wb3Nz
aWJsZShpbnRlbF9kcC0NCj4gPmF0dGFjaGVkX2Nvbm5lY3RvcikpDQo+ID4gKwkJCQlyZXR1cm47
DQo+ID4gKw0KPiA+ICAgCQkJcGxsX3N0YXRlLT5zc2NfZW5hYmxlZCA9DQo+ID4gICAJCQkJKGlu
dGVsX2RwLT5kcGNkW0RQX01BWF9ET1dOU1BSRUFEXSAmDQo+IERQX01BWF9ET1dOU1BSRUFEXzBf
NSk7DQo+ID4gICAJCX0NCj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlz
cGxheS9pbnRlbF9kaXNwbGF5X2RldmljZS5oDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX2Rpc3BsYXlfZGV2aWNlLmgNCj4gPiBpbmRleCA3NjlhNjM0ZjVhN2UuLjVj
NzY1MTZlYzExNSAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX2Rpc3BsYXlfZGV2aWNlLmgNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX2Rpc3BsYXlfZGV2aWNlLmgNCj4gPiBAQCAtMTkzLDcgKzE5Myw3IEBAIHN0
cnVjdCBpbnRlbF9kaXNwbGF5X3BsYXRmb3JtcyB7DQo+ID4gICAjZGVmaW5lIEhBU19PVkVSTEFZ
KF9fZGlzcGxheSkJCShESVNQTEFZX0lORk8oX19kaXNwbGF5KS0NCj4gPmhhc19vdmVybGF5KQ0K
PiA+ICAgI2RlZmluZSBIQVNfUEVBS19CV19USFJFU0hPTEQoX19kaXNwbGF5KQ0KPiAJKERJU1BM
QVlfVkVSKF9fZGlzcGxheSkgPj0gMzApDQo+ID4gICAjZGVmaW5lIEhBU19QSVBFRE1DKF9fZGlz
cGxheSkJCShESVNQTEFZX1ZFUihfX2Rpc3BsYXkpID49DQo+IDEyKQ0KPiA+IC0jZGVmaW5lIEhB
U19QSVBFTE9DSyhfX2Rpc3BsYXkpCQkoRElTUExBWV9WRVIoX19kaXNwbGF5KSA+PQ0KPiAzNSkN
Cj4gPiArI2RlZmluZSBIQVNfUElQRUxPQ0soX19kaXNwbGF5KQkJKERJU1BMQVlfVkVSKF9fZGlz
cGxheSkgPj0NCj4gMzApDQo+IA0KPiBXaXRoIG9ubHkgdGhpcyBjaGFuZ2UsIHRoZXJlIGlzIGEg
Y29uZnVzaW9uIGFzIHRvIHdoYXQgd2lsbCBiZSB1c2VkIGZvciB0aWxlZA0KPiBkaXNwbGF5IGZv
ciBQVEwgLSBQb3J0X3N5bmMgb3IgUGlwZV9sb2NrLCBzaW5jZSBib3RoIGFyZSBzdXBwb3J0ZWQg
Zm9yIFBUTC4NCj4gDQo+IEkgdGhpbmsgc3F1YXNoIHRoZSBsYXN0IHBhdGNoIHdpdGggdGhpcyBw
YXRjaCB0byBhdm9pZCBjb25mdXNpb24NCg0KV2lsbCBzcXVhc2ggdGhlbQ0KDQpSZWdhcmRzLA0K
U3VyYWogS2FuZHBhbA0KDQo+IA0KPiANCj4gUmVnYXJkcywNCj4gDQo+IEFua2l0DQo+IA0KPiAN
Cj4gPiAgICNkZWZpbmUgSEFTX1BJWEVMX05PUk1BTElaRVIoX19kaXNwbGF5KQkoRElTUExBWV9W
RVIoX19kaXNwbGF5KSA+PQ0KPiAzNSkNCj4gPiAgICNkZWZpbmUgSEFTX1BNREVNQU5EKF9fZGlz
cGxheSkJCShESVNQTEFZX1ZFUihfX2Rpc3BsYXkpID49DQo+IDE0KQ0KPiA+ICAgI2RlZmluZSBI
QVNfUE9SVF9TWU5DKF9fZGlzcGxheSkJKElTX0RJU1BMQVlfVkVSKF9fZGlzcGxheSwgOSwgMzAp
KQ0K
