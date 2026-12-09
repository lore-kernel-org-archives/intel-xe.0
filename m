Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9777606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 14:35:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MU7ubFXh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B79C112301;
	Wed,  9 Dec 2026 14:35:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F2A0E10E6D1;
 Wed,  9 Dec 2026 14:35:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796826902; x=1828362902;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=VqZzHx6+qQK69ptxRZA2q5rFnlVIeyevL95UUqK86vw=;
 b=MU7ubFXhmewIA3IrBmCF6lWsmqoyunyUedctT1dhWZoIJ9tw0wNqSzzs
 9VxS71wBnJ8gJXjGcF8lP0i24RI2HNFHCAvJnW/3f28V4gkB9TY5V4MVM
 Tw8W/oyP8vZA+Nyc357bn45UNYjpEbQQ1jidA44ooD9e3Dw1Ob5Hwt02o
 d57rDl9RkVtjtewcXTkGuuaxfHdjW918Y19Q8nNOjGvTN3gNoJdEeBR0N
 MoXCBZNkI5VdpopwhFSx9wMZsjgSayKq0L0CUAHTEugB1tpufTga+9jiW
 MVsG587j3Yi9+HEtDrPXEuKc5voSBIYXKCG4+viEfqFfm2oOoQMrLW2cc g==;
X-CSE-ConnectionGUID: jwe2j+OEQCS63ksrluwWfw==
X-CSE-MsgGUID: x4rCOT0JTR2pF1fWZ9RSsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5810990"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5810990"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 06:35:01 -0800
X-CSE-ConnectionGUID: HfUtHY/6TcawtavCBhAE5g==
X-CSE-MsgGUID: cMja+TT2Qo6YvMQE9/vhOQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15167781"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 06:35:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:35:00 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 06:35:00 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.34) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 06:35:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=H+4XhoS5puoHWs5Y6m+IEPjRZn1BbtbOKvXGmcmL6TEn9pSnvcJvW3cWLP1xU2p86HNcxoWiVA2hE1WJd3hrsyI7MJjqzMGTkYoWXSoP73b7C1eKSCdJ+JW0ziNv4rNBecofbSt1eqNsQQ6QNN7atJ5Ojj6ARhtd4B9TqKTY0ptm6CmNJ3MVWPnbpL+GlUmMS3TDNhA0f7qSX2ibaNDUjCCgf3yUYB37ZoMRfWt49dqHaZ5U1Qp8OlF3/pwJezjCzFmsuo5zd4tzYiaOvfEg4YE4Y7IHkjVaz+c/oHdhYwk+Ts/yMRnv/yr3i/yLu6ThIg3xYW+cJjkm3ela9Y1raQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VqZzHx6+qQK69ptxRZA2q5rFnlVIeyevL95UUqK86vw=;
 b=yJraFq959zTjxs38RAX4HXwWtu4UA+0Na+SyWMbUS03tEzqdZ1nY2Y6dwJzeJk88GCKBISE0pYaW3qpGofzFAxMrDJTHFxX9BvtzCUa7Cbb/+pXky7+vIADgQsMtMBAyU6ioONPyHco4G/sqWquNRkMYpZ/OCJy9KfBe0od3xQR0zJ47CoJl3UWqs2CHS9qAAEiykgGhHsxTbqw97wHdlDwZuJLHHGgyLdsVwPL1SL/PmrLdvl9R+rhrgYBbIVkl5T/7xmlH9/KXd/SEqQYePYscJZ8fgHVdulowCgyhygD4/oE/xOR7TxJ8+h62TPU5ol78CAg714DeKz1bM7voeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by CY5PR11MB6534.namprd11.prod.outlook.com (2603:10b6:930:42::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 14:34:52 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 14:34:51 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: Jani Nikula <jani.nikula@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
Subject: RE: [PATCH] drm/i915/dsi: Allow 5 ms for link readiness
Thread-Topic: [PATCH] drm/i915/dsi: Allow 5 ms for link readiness
Thread-Index: AQHdh9ViTlqKCTcg1k+KZerAr+QKVLdUsXyAgAATHUA=
Date: Wed, 9 Dec 2026 14:34:51 +0000
Message-ID: <MW4PR11MB657011E2C5544DB294479D4CEF552@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261209120341.2026634-1-mika.kahola@intel.com>
 <834013101d0439639457d14d23167da584bf4e2d@intel.com>
In-Reply-To: <834013101d0439639457d14d23167da584bf4e2d@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|CY5PR11MB6534:EE_
x-ms-office365-filtering-correlation-id: ec2f262a-234e-4d37-e344-08df560195d6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|38070700021|261021121427099003|261026140227099003|261022105027099003|261009223027099003|261022075727099003|10067099003|261102123227099003|261021123027099003|261028144727099003|11063799006|4143699003|56012099006|18002099003;
x-microsoft-antispam-message-info: lqLhRc4+UaIfaj8q0PqjtcWNXNtMunSdB60rVDjToytq+XbPZmS+Z/Nptr7NKDhYXLY/AY5ohrhmHmoKrfOjWkY68Pvv5tJhIJ6asahIovNMU+mc3xGtbNN4fQQe9YvsxX7dCFaFdFZrzVsBtxYY1KX3SN+EIiwEUaquMIpDyjXNA+hj93DrsgT5pZ3OgWNOHvRxhQNsDgEzFCRVwFqwfjUkx9kjSgEUEAVU9ZwRWakYPJYUVkLi+jDHdzI2GvetAEj+cSVl2izU/4e7fUEuAok115Kp4cPk9kgtvLH6iKjNZAeNUJEIQkhD94RUv2VMfBAxOwjGdsXmdg5/IyNUS92EHeyrFNT+YnVxCm3fpGfxOid91KBhHhfAIfn/GOg282okjOw9uHpT8j11sHrgHZlT2JVyFLyuZbs5fwJtKNQpKAt+zP6+a5Qr+IOpEUDd+/oItjwFaUNKYTX38fbi7QfJPJMGLPNENUyXNGpD2z6QlCrEE0NKnJF5c2p3efaOOqTlx0goRVf/hmvPvV+HcGBqbEVI8xi1b2sNXS0Ih97WwoflA+LwMi6whZ1gNUAFfuoeVI4AKJDDVRKHW2aTc2lFRW9xIGuki6J2aYySudhVQX3cUFD4JrHTdX+M4H3aGXifYUB1fR3ZArLO83OQsT/JQIBGxIREKsgvUbxzDZtYoZVz4THPjHURNPwn554t6oxiFwOF4t2qkz6ZG9yh+g==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(38070700021)(261021121427099003)(261026140227099003)(261022105027099003)(261009223027099003)(261022075727099003)(10067099003)(261102123227099003)(261021123027099003)(261028144727099003)(11063799006)(4143699003)(56012099006)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Z2RkMEhhd0VNaDI2YTQ3a0xlV1Fob3lMYVBzYklhd1h0bk40Q2NQSGpHQWRR?=
 =?utf-8?B?ZEFVNk0ycGVQU0VoSUxQbXRhSjJRYVYzVVp1OE90ZGVvRnF6U2ZsYUhlQ2lC?=
 =?utf-8?B?bmc5bHpORlFwd2ZGeFFreUFZV2s5RjY4TG1WVUkyT3ROamkwN1pFb3RpMEVk?=
 =?utf-8?B?ZyttN0VPaHVzUE01a0dBM0lHOTZPSUp6YW1zd0xUNXZCWEl0SWpQMEtlZzJr?=
 =?utf-8?B?YXhNdVJVVXJwcDN3RTYrbS9ucE96NlF4MTlJVDBkREYvdXBOanFWcHZYYnFs?=
 =?utf-8?B?S0dHN3ZsMHVNa1JXdlI5SXMxa1F1Wk84NGpTSDNIRzBIa3RPUVZMYy8xVHVX?=
 =?utf-8?B?M2ROL1I5cWFXenZEd2YzL0VhcXF0bkJUcEp6OGxUbHJIYmNCeWxJOVUrTFlF?=
 =?utf-8?B?OURwdU8zZlJ2MmpzOXJEL3JUa3pjb0U1dmgwdW5nNGdOZXo0ZnhCV0FoQm5Y?=
 =?utf-8?B?TEM1dktnZnRXN1JGWmMvVDEzcy91S2ZhaEN1YzJTZjdvRGFwQzJmeVhOYkM0?=
 =?utf-8?B?NlhCVmNvS3E3TktidWZ2c0RDMkN6b3NSNlVKNGZVSnN4bmMxQSsyOW80aktq?=
 =?utf-8?B?NkNNQ1kzYjhDQ3lVRWdoYlB2WEZIK3RiU3FtZjY4aFlkNDErbWNNNVQrZmJz?=
 =?utf-8?B?MGJIUmpZOHVSSnFXd1VEakJOS21wRXl2Qzc3eWdCYk5xcCtYQURmSnF1TzJn?=
 =?utf-8?B?TzV0L29vdlR5N0tob2lsQVZ0QzdLbThseE15cTArSHJEUDFXbXNwYmRXWU94?=
 =?utf-8?B?b3RPeE1tL25UL3VTTHhQL0VjdEFSQ0V3VlJFSlJERVMxR2t2Z2FieExYNk9W?=
 =?utf-8?B?dklxczRIODFnbVFIbVJET3J1bVc0bkhPdzBBcHhMN0lEdm1sN3hLOWJveGxC?=
 =?utf-8?B?SjJBRkJRNG1UeG1YSXRaa0tBeDlES1dpbkFnbU9NdHpHNGNJZTFHRGdCbE9u?=
 =?utf-8?B?NTJLUENEcEI4dnRMcTcydEZBN2xXcDZzUHQ2SGxwQ3hHNFhFMnhEVjFmekll?=
 =?utf-8?B?Z0xtWXhjaEdQcGxCT1R4VWFWakxHd1NCa1M0MFNRRVNSb09hRzdTUk5BTWgv?=
 =?utf-8?B?azUzMUZIY1Vha1dKTDhmc1hRUFNqdndDZy9iNWQ5Zis0Z1hGY2FIUTZ6NmJU?=
 =?utf-8?B?SnJIQVlDcTQ4Y05POFZTUHZKOGhqS1pvR294M0ttd0oyZ3JmTW5PdS9Ka3p4?=
 =?utf-8?B?NFExSVI1ckRNdC9qckJRLzh1UzVmcWs0cGpQL2FOZjFSVWR3OHpWY2REbDFX?=
 =?utf-8?B?aXNCZW5WaVRJdkhqWEVyREpNMit1TUxETktzZmRjRXpFQXBHZXhtd1RmOW92?=
 =?utf-8?B?cHEvZmIxbjIxb1YwRisyWElwTm5sWERhNWx3VXlheUxwdUw3aGN1bWR5VHV4?=
 =?utf-8?B?VWhNRHBaTVdPYmV4QzdCWWo5WFhDelZtZUtoWmJrRUVJS0hBckY0bkdJSm1V?=
 =?utf-8?B?ZldTSkZkcGFyYmhXNTlpNi9FQ1RBbjdMdHRzVFNWSmlPYUMzd2NTZytUdVNk?=
 =?utf-8?B?SmtxdUpWck5lbkRLcG5UYTg3M0V4cmdVbFNldlIxTStXUjVIV2hXeUk5UDE4?=
 =?utf-8?B?N1VKa0NhWS80b3FKMmpTZUJsaElXK3JkQTVLUVFCcldyYW1KZzAvWFFuOVFY?=
 =?utf-8?B?VFZQT2FJMGpybUtiS09mZXFjMlJSTkExR2Z6bGhnaGZ2UW5xSUxSME1JaWdS?=
 =?utf-8?B?UVk4LytGRENXdEw0MEQ0UHorU3NqbkU4Nmh6RVdyYjlYc3E1YXFYTFM2Wndi?=
 =?utf-8?B?RVJkWFBYRGhaNUR3YXlxMVNpVG1GTnYzSE9iSDh2dVN5dHhBWWVsck5UZUdH?=
 =?utf-8?B?dmJJRXdGcTZBRysrK05qTUlLeHNXWnBRRDVROCtMNTBVYWhrOStKVjJCVHdh?=
 =?utf-8?B?aUYzaWJxR1R0M2pHdHhyeU5Gbko1U1VCY1ZKSFozNGtYV0lJVEVLUDREd3JH?=
 =?utf-8?B?KzdZM1AvUEROenpPNUdSQTlkVEFZWnNwWmFMYjNuSHVYcVZRR1dzYkdVYWNa?=
 =?utf-8?B?VG1xVXNnT0hPQURLZVl3SldhQ0NnZTRTUlR3YUM3eno0M1NmeWtkcHYvcmM3?=
 =?utf-8?B?Nmt1Qjk5TFloZGsrRHVIMWRuY2FVWWFENXNjbVl2YU9SUDFwRjFIZis3ZUVT?=
 =?utf-8?B?MnFRbTgrdWFwU0lPYnpXV3o1MmhraHllMm9XVmk4WFB3Z0tiSm5oOGFqeGUv?=
 =?utf-8?B?Y1pnK3daNjlIaDZmZWhLTnhCdmhLYVJ4aDFvWnM4S0hadHJaL1dHNTFhM3BI?=
 =?utf-8?B?ZVQxeGlXOWlNcGVNY3JlL1I3RDlnbUswc0FIWGRncTBmUFBVK3I2NExsT3Vv?=
 =?utf-8?B?RktNYzFSQ1JnQnMyVzJwTy9sZDNrVm11YzVOZWljSXFDOWM4RzQ3Zz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: b1b+ybhbHlewSF4RothI9L8Iqw62jtZzb6JAmq5367x885uh6T4slLOuVJjXgjGEXCVuVu5TlssPsNzrMdCuYCTF2HKV6uGJ0hjYqyVK+QlsR1hgZ8liGc8w7HTQu9LHgMm4fITBGn+1Sz+nYTWLb/ki6eDG0WR41c9/Dco/iqDsXAP8F34VEmQAu0W1tji+PKDcvlx74xoijgwpedrw2p3kTt1Tpl0/VrCGrAlx6ba477mz2Lgds4V1MemiyxoV0I4cn6lc5u8FOazidHl85Ohr2wQywwtZEJWhi1ZAFfd1aW2vt65F6lrbjErhajkAYHE3ijqYQakeDUMxiSEOkw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ec2f262a-234e-4d37-e344-08df560195d6
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 14:34:51.8630 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 81zCYe3kxMRvtN5pBdJYfjYVNDm1d6H8w1zEtdgmnVuVy9OW1x3q9EystJ3jbxFcQTXWWiAc8Me7W55m+cnFeQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6534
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBKYW5pIE5pa3VsYSA8amFuaS5u
aWt1bGFAbGludXguaW50ZWwuY29tPg0KPiBTZW50OiBXZWRuZXNkYXksIDkgRGVjZW1iZXIgMjAy
NiAxNS4yNA0KPiBUbzogS2Fob2xhLCBNaWthIDxtaWthLmthaG9sYUBpbnRlbC5jb20+OyBpbnRl
bC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IGludGVsLWdmeEBsaXN0cy5mcmVlZGVza3RvcC5v
cmcNCj4gQ2M6IEthaG9sYSwgTWlrYSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPg0KPiBTdWJqZWN0
OiBSZTogW1BBVENIXSBkcm0vaTkxNS9kc2k6IEFsbG93IDUgbXMgZm9yIGxpbmsgcmVhZGluZXNz
DQo+IA0KPiBPbiBXZWQsIDA5IERlYyAyMDI2LCBNaWthIEthaG9sYSA8bWlrYS5rYWhvbGFAaW50
ZWwuY29tPiB3cm90ZToNCj4gPiBTb21lIERTSSBwYW5lbHMgdGFrZSBsb25nZXIgdGhhbiAyLjUg
bXMgdG8gYXNzZXJ0IExJTktfUkVBRFkuDQo+ID4gSW5jcmVhc2UgdGhlIHdhaXQgdGltZW91dCB0
byA1IG1zIHRvIGFjY29tbW9kYXRlIHRoZW0uDQo+ID4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBNaWth
IEthaG9sYSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPg0KPiANCj4gU2hvdWxkIHRoaXMgaGF2ZSBG
aXhlcyBvciBDYzogc3RhYmxlPw0KDQpGaXhlcyBtYXliZSBub3QgYXMgSSBoYXZlbid0IHJlY2Vp
dmVkIGEgY29uZmlybWF0aW9uIGZyb20gdGhlIG9yaWdpbmFsIGJ1ZyByZXBvcnRlci4gQ2M6IHN0
YWJsZSB3ZSBjb3VsZCB1c2UgYXMgNW1zIGlzIGluIHVzZSB3aXRoIG90aGVyIGRyaXZlciBpbXBs
ZW1lbnRhdGlvbi4gDQoNClRoYW5rcyBmb3IgdGhlIHJldmlldyENCg0KLU1pa2EtDQo+IA0KPiA+
IC0tLQ0KPiA+ICBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ljbF9kc2kuYyB8IDIgKy0N
Cj4gPiAgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0pDQo+ID4N
Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pY2xfZHNpLmMg
Yi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ljbF9kc2kuYw0KPiA+IGluZGV4IGVhMGNk
Yjc4MjJmMzkuLjkyMTkzOWZmYTdlYTggMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJt
L2k5MTUvZGlzcGxheS9pY2xfZHNpLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ljbF9kc2kuYw0KPiA+IEBAIC04NjQsNyArODY0LDcgQEAgZ2VuMTFfZHNpX2NvbmZp
Z3VyZV90cmFuc2NvZGVyKHN0cnVjdCBpbnRlbF9lbmNvZGVyICplbmNvZGVyLA0KPiA+DQo+ID4g
IAkJcmV0ID0gaW50ZWxfZGVfd2FpdF9mb3Jfc2V0X3VzKGRpc3BsYXksDQo+ID4gIAkJCQkJICAg
ICAgIERTSV9UUkFOU19GVU5DX0NPTkYoZHNpX3RyYW5zKSwNCj4gPiAtCQkJCQkgICAgICAgTElO
S19SRUFEWSwgMjUwMCk7DQo+ID4gKwkJCQkJICAgICAgIExJTktfUkVBRFksIDUwMDApOw0KPiA+
ICAJCWlmIChyZXQpDQo+ID4gIAkJCWRybV9lcnIoZGlzcGxheS0+ZHJtLCAiRFNJIGxpbmsgbm90
IHJlYWR5XG4iKTsNCj4gPiAgCX0NCj4gDQo+IC0tDQo+IEphbmkgTmlrdWxhLCBJbnRlbA0K
