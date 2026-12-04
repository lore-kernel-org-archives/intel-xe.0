Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3BEE1606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 08:24:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iSr6vXC0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A4BFD112D8C;
	Fri,  4 Dec 2026 08:24:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B2F8210E1F3;
 Fri,  4 Dec 2026 08:24:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796372674; x=1827908674;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=5v3vpzs8iGrGoxr/l0vD39zimxHyGjv/OYFJPwPQ2WY=;
 b=iSr6vXC0SkKLSY6JXpcl5WeDnNEOS+B4nUQddx9OoZsoyTquNgJZ/vuo
 UzrEkUyFvqe2cARvXmJJbTGJkX/rFa6EyvdZ9oXPavCuYLxdeXOepmCOH
 iQqccIqWm381lt2a4IKafi64bkNeMiGsu0i4yrpbTPovq7K5JN0JruZPV
 ReJHy3HV4z2Wku7EDg0fC6/dR7UrqF9KNrP8kvrWmSrHcWpI0tWxqzQCp
 Ad1rbUHshTFfeW9Ini9MRZGBKFYYyBlrtRyExLE76kvDAVaXxlM6IIxkf
 DLASICR8a9Xzm6kHPcTwHsAGI5qH7RX9byNzwwOfwIDFLyvprjgPVJd0p g==;
X-CSE-ConnectionGUID: 5S1oM7WLR6OJXluXTYAHUw==
X-CSE-MsgGUID: CTtfO3CGQyS3kVeAhnah5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5264305"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5264305"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:24:33 -0800
X-CSE-ConnectionGUID: oDdocTlIQECaTCkWDW7qlw==
X-CSE-MsgGUID: OQbtcA+7QbWI6mkhJiZZsg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5510475"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 00:24:33 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:24:32 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 00:24:32 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.12) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 00:24:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ErKF7K0T13rqGrzWhXcFv9W94mOKHrXgqxckAzWVOoz0ZY7FpsBcE+gqb9YWbhciDbIc0eajksaCPT/whZPucu/SDvvaBMJBoVJA6B8BfLqdOqdZa/NQ+GW/SRtVYmPhE++aZCo6LypjZq/mhNaTrJIS8e0967INAFm1Wt5PnKkwQi1bbtLFjPLFyo0XbdPCwKj5QBf1H+jnpjDkBOIq4ybTmeloTmOgmBP8Fxmc/ok1LRHsVvrOJu+DtOgdC1+UPlNOTsznUQTetGKy5R2s5Me41/qesUUVNgxx33tyzty013Orah6CeiR+BZtWdBtb5kt07VgubrXCoyS+AdrwgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5v3vpzs8iGrGoxr/l0vD39zimxHyGjv/OYFJPwPQ2WY=;
 b=QeGRqC20YZ9mW8ApikH3C5mG7G///KLx2Stk+G6kcOfIUMihidndNEZHJWadjxA0twVbfAbbzSotT7ALIafIbHW4OwmJqEgl9huRLyrGKbbxBoNMMY2VwAO0lB6JHYTfvaV3iTqg1OoJcekT0X5o9/8qT+G5DS2o3vo6xdBUpd6Ze/T0bPxNDbCWHecJCxtuBDXPHUiFXLTMBp+k8KVZHZZ+/l+c3If87vfEQTTe86zACOwlVgn0/Hu6dLEoS7PKPA8DnxMkchYeeDpVW/ej6iriDrL4HoV9UxpimA8c+Zr1huzmv5bT2/Gkys69ETCDZcX9eC6UmgI8B/07mMcUsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 MN6PR11MB8104.namprd11.prod.outlook.com (2603:10b6:208:46c::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Fri, 4 Dec
 2026 08:24:25 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%6]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 08:24:18 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Lee,
 Shawn C" <shawn.c.lee@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: Re: [PATCH v3] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
 time
Thread-Topic: [PATCH v3] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
 time
Thread-Index: AQHdgxK5/Nf4sD7HVEyvqt0NbJujbbdMi40A
Date: Fri, 4 Dec 2026 08:24:18 +0000
Message-ID: <c39312ecb8be356c6ee71760ebad2a98d8f96787.camel@intel.com>
References: <20261203034645.582597-1-shawn.c.lee@intel.com>
 <20261203103822.585716-1-shawn.c.lee@intel.com>
In-Reply-To: <20261203103822.585716-1-shawn.c.lee@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|MN6PR11MB8104:EE_
x-ms-office365-filtering-correlation-id: 78008215-d922-4091-768a-08df51dffd87
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261021123027099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: Tqy8rFP46UANA7GSSJdIIWKA3KnoKPFlK+fWfFxWsSH972s7kVu19Jb9z1wt1vvK1dJu4BEMdLZEIrd03kfEAb9dysEaiRqFGILH0xcUib6EN9PkCsAS72y/w87XIfSbz+WkleakJbtzQJQphqP5Vv0ywXVx7576CSEo48hDdtl7Mn2JY1SFzHs1k8nHalv5ZuQrtD0yRg4A/KF0m5d97q49qJuxskjaQKWIlO9pX/ObT3/CyQeeYbOYlaRlFrj21+6vQKhKhjna56g/Hchlm6QVi9Tle53q/IF02Cs2g0TND9aD+6hztrtFyCClehdFI7xNOZWLsnwImsaeYRgFUKBIJ6cRWwfb/cg1cFsHhgTOCnb3N9L6ihgvQPU22XNXLrHimYkeZOemBOTS+32Qp4cxTUTGYNYTLMrQyHBCBL4ZtaCUtkML/e1QjL+lZkUdn3xCMac6aJ2WxvFpwQIysy4YS8GAxcourzdVBsAvPq0z95YRf0Yrwbvj3RX8/blvHux1kvz0uDZyLY1Z34SpoDY1fWfKuE7AfNfa+rLR8TElx++5gVjBF645govAtur19TpjcWhHruAWFvaWwQBS+JqHGKPqLQrXSoE4epBIyhK2gVTY3baI9KaID1FUn4h/LmnWWuAXGQfhPfPFRH8lrXlf/ftyedmBcuDDVAzTLw3Ec6EViRQ3H2S+PGw2VcirseSXyqmYHEDpUOHzTULZ2GpTHG0Qhd2QaGHhOvfk68Y=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?UU90NzNMbS9OakxSOUFOakFxSWRVbEhxamtSWHRoSHE1aXFha2RIdzBYdE9q?=
 =?utf-8?B?SVYycldwNjhIYkQrcS9DK3hmTzBML3gyVTYxeXhjTDBnT1d6MmsxbTdRcWd4?=
 =?utf-8?B?RjVRVFMwdnM4SFhUR2pVSmVQdXBLdm9qNzhYT3NzUG5TQVdzUGNsNnFPUCtW?=
 =?utf-8?B?M0srd2toK2ZKakRDWlFvYnA2Mlh2VU4wZExSeXdlWVFqUE54NnVwdE52VXlx?=
 =?utf-8?B?alloSHM5NVhyT0ZjREpKOFBGY2luK2tSSmZEbGdZU2FlUGxYZ0VxWFlGZ1dW?=
 =?utf-8?B?T2JaL3NhN2ZHRThyMjRzYkRtWTlUV3ArVjNrZzJLWUhKbk1WVDdkZm9Sakpx?=
 =?utf-8?B?WTJ3aW02REs3OUlDT3c4MEF4cmdYT095QVFETElHSHFNdlU5UUxTWFE3TnlG?=
 =?utf-8?B?ZWNVQSt3NjlHV3hUT2hhNUtYQ0FkY1lQQ1ZyamFDVXplQ2FiZDdiTkFiaWdR?=
 =?utf-8?B?QjN5WCtqSWRCNCt5cE41cUg5Tm1tTExKcHArd2pDTUR0OGpMY0hhbVozc0d4?=
 =?utf-8?B?eEsyZjRZUXpWTHpGRGVYNC9ZTElxd1pDbG0wQktKVDFBM3ZiTTZvVVF0cEsy?=
 =?utf-8?B?SHAzTjJSa3ZFbFRSTXhVb2JOUDRzSGdCdUJNQ2xlVk5RSDd2OHlSN1d4SG9G?=
 =?utf-8?B?Y1JNSGEvY3owVllOdGRRbzJkYjNOc0ZmTHVXeFZWdzNFcjN0WUN6ZHRadE5F?=
 =?utf-8?B?eGt4ckJuK3hWQVBrdkpzZzVMR3hMVDlYRzZ0QlF5N2lUcjMrcjZiVm85d25M?=
 =?utf-8?B?dWhMNDloLzQ3N1JHZ050d2Rsd2dYSHdIWmtRMzdTbkI3YkxQejN1MlJ2elBr?=
 =?utf-8?B?SDhXVm4zbjZpaHNTV29DRWg0aDMzRTdOQzlsc1N6VDhTdkI5blBjUE5VWmhx?=
 =?utf-8?B?aXVOQnptOGRKNGRSY1IvM1pka1QwY2gxaWlpM1paVWFYSEJZaVBTdGZUYy80?=
 =?utf-8?B?eS9STUxSbUVMYzhubUJDbnNUYVR1TDFlYjJidzRDcTgrK0UzQmtEeERTMUFK?=
 =?utf-8?B?Mzl0RlVyNTNmSldqRjBJbXI4a0ZEdzhJN2RKUkV0V2NvWk1Hc1k2WENEVXVp?=
 =?utf-8?B?U2J5NGliOXUwSmMwekRRMFZxK0ZmNjFPZjRZOWpxNmdYUEcxdXRNN25yL3RL?=
 =?utf-8?B?U0dWMVp2K2pKYlNaWEpybDZRM3pUcVA0QjQwZmYwc1dUUk1lNFRzSENXQWEw?=
 =?utf-8?B?NXhmUkVpQ1IxUW9yL1Y4MFN6eXlzV0FWUXhsKytBNEZEelRFbUQva2dnZldx?=
 =?utf-8?B?czJVVHpXL1ZnNkRtb0FrQTQ5VElNWHRvSkNyS25xRkc2WUdiZHRSdTFZQ0dB?=
 =?utf-8?B?K2h3RFBiSjRabitoN1ZYaXRuNFhYN25LeTlIRjdtR3ZVbmk2OXgyK2V3djUw?=
 =?utf-8?B?THVqRzVpVlhUSkczbTBZSzRBUGhoRDMzeDlIQlBKejJ3Q2YyTEtOREV6eHd5?=
 =?utf-8?B?Sk0wc0c1RFNoTmk4UXhndWxYU3M4alhDK0U0ZGNpYS9JTzNLM3g0ZTVnT1V0?=
 =?utf-8?B?RklCOE05cWQzSkxtR1BIbit6WGpRSzJKbStjZmh5cjJ4M0xtL2k1Wk9yby95?=
 =?utf-8?B?KytlYzVBKzJFMnJobEpGUHBUc2RwUmx6amZMWitrdWVsdkFYNG5sNERNWUtp?=
 =?utf-8?B?VUd0cE5aNUZtNUtBZ3lsdTRpT0lkQ2Z4SldEejRpdjhrQklzRHVoaGhFZUZo?=
 =?utf-8?B?V1BaOEx0ZjVaS3ZuMkxsWmpnZlgvRXpNS2p3Zi90d0RYR0lUbm90clNmajlO?=
 =?utf-8?B?SERKc3VETU9ENXNiNHN5dnNqaGh3SXE1VjczcnVDYmZPL1BFMlE1aEZYVTV4?=
 =?utf-8?B?ekNKWkpMNjdpbndBU2Mva1ZkRU9QaDFPcmhPYTNYVjR2UFpoQ3BPa0FWY2dk?=
 =?utf-8?B?R2ZhOVFWTXV0Ukc0R0M0My9CaC8xME8ranlwK3gvVitieFdLR3owV3V1aXpz?=
 =?utf-8?B?Tmh4WVhwTDU5Y0VGQ0FUOXhEVENETkY2dlE3L3d5L0w2Q3J6N1YxeURyRTk0?=
 =?utf-8?B?SkU0ekpUOGVzMVNQSFhKR3ovRk45MUZTUG1rUms0YmhYcU5sSHdZOStLSVRJ?=
 =?utf-8?B?VjFreGVvQ1A5YkpMT0xLNXI1VDV6SHpUN1dxV1FqdHRDbXBLL2ljaFRlZVds?=
 =?utf-8?B?RjNOdHZsRFBqMWN3WGVXTWEyRk44YUdlTEtnWnhUdmxHckh3MGJyOXNhbDlJ?=
 =?utf-8?B?NURURjdzYUpVL1lka3IvaFlOYVZsY0VNOVhjRTlmSi9HdGk5aFJsaXFRTFMw?=
 =?utf-8?B?MnppdWJXNW1MaUNjSFg5S29RZ0luSjRSVEk4alE2bE5TRlNlMklMVVZBN0JJ?=
 =?utf-8?B?MGVTYzdienlkQ0tZUGNXcnlyZkZCNVhMOFYyOXhZb3pxZ05yTmwxQUNXbG9M?=
 =?utf-8?Q?dkj1DrF7sHtGgVw0=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <8EB2D3ED5160FA4FA2042A72A670442A@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CEVfD05uYg5nosx1UstKFvlQCCN2ovqExBBEBv79nxNGsw6Zp7P/bdKaJkRJj9ksyZvLxtkMC185g0+YvDQdeZGCh3dq0ewqTCNot1KJEZ16v+zlXoJZP9dPzYboZZCk1H2HMQvtqqpulZFFmFiE8sjhEqECpa1vtnlBG3IpeWgRuLzNHODFVYb1st5pWkR2fCOg8204x8OC+jZIpj4QqtoaTglHqaq/6yeaT6K876/3zIm+/rWPQOi/E1MbhmypsJI8yR2yfrAfaLGda7EOF7YDund5xA67Qaqh5B7cNHRaXua2Iuemq59nm8l4n0k74kaZtSMCqFVdj/ZyHqVMRg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 78008215-d922-4091-768a-08df51dffd87
X-MS-Exchange-CrossTenant-originalarrivaltime: 04 Dec 2026 08:24:18.2497 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: qVaiGBF4DMi6ucPT++keniH4Zn/sd0y9DUPa25ItgYRzA8jwnIlbysU0+kzu4DWiIVPHTuH+GS1wWKC4i0Kq6fiTA/lYqROi5EEd1Ais08M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN6PR11MB8104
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTAzIGF0IDEwOjM4ICswMDAwLCBMZWUgU2hhd24gQyB3cm90ZToNCj4g
ZURQIDEuNSBGaWd1cmUgNS04IHNob3dzIHRoZSBDRFMgcGVyaW9kIGFzIDIgeCB0Miwgd2hpY2gg
aXMgYWxzbw0KPiB0aGUgZGVmYXVsdCBvZiBEUENEIDB4MTE2IGJpdCAzLiBVc2UgaXQgaW4gdGhl
IHdha2UgdGltZQ0KPiBjYWxjdWxhdGlvbiBpbnN0ZWFkIG9mIDEgeCB0Mi4NCj4gDQo+IFRoaXMg
Zml4ZXMgcGFuZWwgZmxpY2tlcmluZyBzZWVuIG9uIHNvbWUgcGFuZWxzIHdoZW4gUGFuZWwgUmVw
bGF5DQo+IGlzIGVuYWJsZWQuDQoNClRoYW5rIHlvdSBmb3IgdGhlIHBhdGNoIFNoYXduLiBUaGlz
IGlzIG5vdyBwdXNoZWQgdG8gZHJtLWludGVsLW5leHQuDQoNCkJSLA0KSm91bmkgSMO2Z2FuZGVy
DQoNCj4gDQo+IHYyOiBBZGQgRml4ZXMgdGFnDQo+IHYzOiBVcGRhdGUgY29tbWl0IG1lc3NhZ2UN
Cj4gDQo+IEZpeGVzOiBkYTZhOTgzNmFjMDkgKCJkcm0vaTkxNS9wc3I6IENhbGN1bGF0ZSBhdXgg
bGVzcyB3YWtlIHRpbWUiKQ0KPiBDYzogQW5raXQgTmF1dGl5YWwgPGFua2l0LmsubmF1dGl5YWxA
aW50ZWwuY29tPg0KPiBDYzogSm91bmkgSMO2Z2FuZGVyIDxqb3VuaS5ob2dhbmRlckBpbnRlbC5j
b20+DQo+IFNpZ25lZC1vZmYtYnk6IExlZSBTaGF3biBDIDxzaGF3bi5jLmxlZUBpbnRlbC5jb20+
DQo+IFJldmlld2VkLWJ5OiBKb3VuaSBIw7ZnYW5kZXIgPGpvdW5pLmhvZ2FuZGVyQGludGVsLmNv
bT4NCj4gLS0tDQo+IMKgZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9hbHBtLmMg
fCA0ICsrLS0NCj4gwqAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9u
cygtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50
ZWxfYWxwbS5jDQo+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9hbHBtLmMN
Cj4gaW5kZXggMTA1MDA2Y2E2YmU3Li44OTdiMjRjN2ZhZmQgMTAwNjQ0DQo+IC0tLSBhL2RyaXZl
cnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfYWxwbS5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfYWxwbS5jDQo+IEBAIC05Miw3ICs5Miw3IEBAIHN0YXRp
YyBpbnQgZ2V0X2xmcHNfaGFsZl9jeWNsZV9jbG9ja3MoY29uc3Qgc3RydWN0DQo+IGludGVsX2Ny
dGNfc3RhdGUgKmNydGNfc3RhdGUpDQo+IMKgICogVGhlIHRMRlBTX1BlcmlvZCwgTWF4IHRlcm0g
aXMgODAwbnMNCj4gwqAgKiBUaGUgdFNpbGVuY2UsIE1heCB0ZXJtIGlzIDE4MG5zDQo+IMKgICog
VGhlIHRQSFkgRXN0YWJsaXNobWVudCAoYS5rLmEuIHQxKSB0ZXJtIGlzIDUwdXMNCj4gLSAqIFRo
ZSB0Q0RTIHRlcm0gaXMgMSBvciAyIHRpbWVzIHQyDQo+ICsgKiBUaGUgdENEUyB0ZXJtIGlzIDIg
dGltZXMgdDIsIGl0IGNhbiBiZSBjb25maWd1cmFibGUNCj4gwqAgKiB0MiA9IE51bWJlciBNTF9Q
SFlfTE9DSyAqIHRNTF9QSFlfTE9DSw0KPiDCoCAqIE51bWJlciBNTF9QSFlfTE9DSyA9ICggNyAr
IENFSUxJTkcoIDYuNXVzIC8gdE1MX1BIWV9MT0NLICkgKyAxKQ0KPiDCoCAqIFJvdW5kaW5nIHVw
IHRoZSA2LjV1cyBwYWRkaW5nIHRvIHRoZSBuZXh0IE1MX1BIWV9MT0NLIGJvdW5kYXJ5DQo+IGFu
ZA0KPiBAQCAtMTExLDcgKzExMSw3IEBAIHN0YXRpYyBpbnQgX2xubF9jb21wdXRlX2F1eF9sZXNz
X3dha2VfdGltZShjb25zdA0KPiBzdHJ1Y3QgaW50ZWxfY3J0Y19zdGF0ZSAqY3J0Y19zDQo+IMKg
CWludCB0bWxfcGh5X2xvY2sgPSAxMDAwICogMTAwMCAqIHRwczQgLyBjcnRjX3N0YXRlLQ0KPiA+
cG9ydF9jbG9jazsNCj4gwqAJaW50IG51bV9tbF9waHlfbG9jayA9IDcgKyBESVZfUk9VTkRfVVAo
NjUwMCwgdG1sX3BoeV9sb2NrKSArDQo+IDE7DQo+IMKgCWludCB0MiA9IG51bV9tbF9waHlfbG9j
ayAqIHRtbF9waHlfbG9jazsNCj4gLQlpbnQgdGNkcyA9IDEgKiB0MjsNCj4gKwlpbnQgdGNkcyA9
IDIgKiB0MjsNCj4gwqANCj4gwqAJcmV0dXJuIERJVl9ST1VORF9VUCh0cGh5Ml9wMl90b19wMCAr
DQo+IGdldF9sZnBzX2N5Y2xlX3RpbWUoY3J0Y19zdGF0ZSkgKw0KPiDCoAkJCcKgwqDCoCBTSUxF
TkNFX1BFUklPRF9USU1FICsgdDEgKyB0Y2RzLCAxMDAwKTsNCg==
