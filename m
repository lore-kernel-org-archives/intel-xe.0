Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 34C28606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 06:31:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QTn5vuTJ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F20C710E12F;
	Tue, 22 Dec 2026 06:31:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2F59410E12F
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 06:31:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797921085; x=1829457085;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=xljhjJbaNx+xvcVG47gTsYN2Fw3+fB/NPM5Jjjp9SlA=;
 b=QTn5vuTJWSWqxXGw9nwvKwfF4WoEn16vz5pu3s64dlMcXojgEy05ALJY
 0xpDz4kVrkAjFdN70W3ZWs1VTM5vKUvtBVyvboi8lq6XTJJhl7q8G/bcz
 yAHAe6fyIwzrBFsxLQAa2H49d//1Pksuvx0wSHvPrmkmRb0vAuT9P/ulS
 l7gnwcgLWdYvXIVzgympPyt/Dq6uhlN7JoUQnjA5pUiEk9xegW8ifQbsp
 0i4B3Gu16J1uUZrAA5cYfNl1fheax1nbaWRv4e7pyvRskSY3+k11bzaf9
 +gKSqDsVD0NrNhMDGnmQWgyeg/D/i7eNecli9ocJokT6Kwd2yaoLim912 w==;
X-CSE-ConnectionGUID: eh+8kxSDR16GbokaOOSGww==
X-CSE-MsgGUID: h9jjYsqJSTaLq51IIwLIDA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7022969"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7022969"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:31:25 -0800
X-CSE-ConnectionGUID: iZ+D9TLOSkm2BaWHzWiTow==
X-CSE-MsgGUID: tzGWme3qSWqKmpu2pG+98w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18848619"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:31:25 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:31:24 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:31:24 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.26)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:31:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=FaC5b9RrWM/aG89nf6k8WdRSESOlJICQFPyVbGgaLFvGYiWQYmzRL5y4CcFVH8AuFxZsR1TeeMrVS9xxdmRh/YX6S5q8WZKaBseJUd4VPLrEbUMtzJA1t3327aB/tAeSy0WqjFl7miUM8Cv+7Z3okNWTK/JsEkvYBOupfrfXkDInLAVu1brPY0UFq/lhfPWNbRAZCBflwQMZm5PLiRcwziC56APsnewRv9ga3+4MUHtKOKkrwn8NUzKfmwQy321pvGTca5xRtCS3Ps5s4zNwF9/1np5KmH0kMZJg6Df2u5wUTAoDsiU3T8NG264yVb3euhBZV9YIg0mRNiYG5kO5ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xljhjJbaNx+xvcVG47gTsYN2Fw3+fB/NPM5Jjjp9SlA=;
 b=R4sNb5XkeiAy8dFlce1vMkyHb8f4FCjOnBbamxR8bTRmo7Opw0yPhta0BAQv2g4N6KVjl6yygN1S6odqo6QUwH/B4agqjfrjW6w8ZNZSA/qHVor4k+RE9QxZCWsCDepQCG8d2uMRIZcVBDO8Kflkm8p6IFQFm7HEA1Ga6MXE3h+gnZFxbetdm7Ibp18OtyaL5zW9a/jqk40uAQ8ewujUzM6duETe6X9GNoyBDTvIg9nVXWVVNc3PJ0fyyp67GXR9S/9bVIfwmfXQi8tRYiATdkyP5aeg2K1UKLkGrswN/e40worPrPPESoWxJv5Xxs/1Z1zrA01vMQjpwfpTHa+LnA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by SA1PR11MB6943.namprd11.prod.outlook.com
 (2603:10b6:806:2bc::16) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Tue, 22 Dec
 2026 06:31:16 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 06:31:16 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v4 13/13] drm/xe/vf: Report page retirement status to the
 PF
Thread-Topic: [PATCH v4 13/13] drm/xe/vf: Report page retirement status to the
 PF
Thread-Index: AQHdkYhaT9nqS8S2ZE2DSza0IAi8BbdomNzQ
Date: Tue, 22 Dec 2026 06:31:16 +0000
Message-ID: <DM3PPF4C5964328346E5221AFEEC56D441E8158A@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-14-lukasz.laguna@intel.com>
In-Reply-To: <20261221201453.691515-14-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|SA1PR11MB6943:EE_
x-ms-office365-filtering-correlation-id: 3ee412cb-6527-4e2b-c499-08df5ff52ecd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|261028144727099003|38070700021|10067099003|261021121427099003|261021123027099003|261009223027099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|6133799003|56012099006|4143699003|11063799006;
x-microsoft-antispam-message-info: 97FaSED9jRqRPwjTv3TcIrzlHQO3IezMfz7EHnDOYqT3L2tIGvnLuDNLYOAtfzvHjptpo1FIyxe25uM6kIOJ5ekDdamnSmR/YLtjE8hWZt/BFNnNXfXmDBdy1EW+fDqYaP80VLAkjl67snOJkrQ/UoUasllGxwWEqrFnLMJewoDUo5guWh5dC+kHGokL4TsBX3F9aLagH7VfHC/gCgjrLPiZ0Gm4TI0fv/uXvXEHPXNuM82TZ81S+37fshJYReyq46oGDMiWgMwYlP0DnF3cuOcetfA7mXWJYmcLQPaQ3x/pkGKh7MyUen2+4w7vFQRLGxo2E7W/bR2FW/ePBixq5Lchdr1TSHV+MLp4Gh1nkze2gc9KRTOhW7KZbHtU7BeZIxua+hViRr9l5VGEJ28YpbEemsrwkCyBPMX7cMFFYV208LeaxerUhCI0oLwV310KWblm9HVJL9yCQrrJzYDuXmbEwsjl+s3oqcKSwx+ureqcsnVnfh9FUHQ7pg8ahmDEeC9EmnhYHJ8sAYhSdeZYfQW99Tcacq+9I3OnBY4wrFZQYYJnyCFML4frqIY+ERIrB/47a5GsKM2WAjzEFjMJW2101aQIcjlAaDIvBRbve/txbwTJVL7w9CC2/wKPhNCZOOdCY9U0PL3SQ9tw1cT9u/vpL0C2VLybNw92M42DUZKhcKbcrlFZRBQ0kbTwY3iP51JpdMlY/UpX4JNvtOZh0QRnMcKgv3Y/bz8oXuZG7BA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(261028144727099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261009223027099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M2M5alNVSERDVC9VZGgzUmJmTWpNY3VjWmNQaVhPL0NDaS9SVy94NDg0U0U5?=
 =?utf-8?B?T0ZhY0YzbkJYZm01VDc2MUxaMWkwRmZOaElXR1l2djA4bWFlWUZzNmo4eXBC?=
 =?utf-8?B?b3YxaUdUWXhkNU8vL1NPc2RnMkhndlBPQUo4dVN2d01ocnc4VjFWWHdIMEVJ?=
 =?utf-8?B?MFNGeGhyTDVFUW9JSU5tWnBwbm5idm4vQ0k5VXdXQzNZZFV0SEdIRC9Qd3ZH?=
 =?utf-8?B?amxmTW5lRHc3RG5keFdmOWVzblhGNHZ5MnRpVzEvMnRBdm1kTXJUSXkzTWUy?=
 =?utf-8?B?Z0FPRGpwendLWWN2MG5zaTdzVFZZWCtOMCthVlBuakRLa0xHeWZLSEhUaURX?=
 =?utf-8?B?VTZQZ1hTZHplRlA3WWVtalUzVmk0MWJ5akJBRWwybmhhYnpMUEsvMEhUSG1p?=
 =?utf-8?B?UWU4R2lpejZDMmhnOGNxTktPVGNHa09BZWEzV204SVcrb1J4RUM3Mm5maHB0?=
 =?utf-8?B?bGJuU2FhSWFVc2xTUzFVcnc5L2Uvdkt0dVBsbHB0YVpVVXVNVmRYS2QrdUJY?=
 =?utf-8?B?cndXMDhyYVUxMGtpRHZqSjhwYm96bEtxcmFpMHNDeEtjMUI2UmxFa2VxZUZl?=
 =?utf-8?B?RjFHYnN6RE13OTZKZFFvNitqOWNlSlRRSEVEMUFYYzltaUN4RkVnTk5salBQ?=
 =?utf-8?B?Y2tvcCtoK1F2a0VqejlOUzg4aVNPZmZoWW1sZ3EzZTNSTkpUZXJjb1VYRmFk?=
 =?utf-8?B?RXJCbDlKVTRMSC9WMnNrUUk3Z0lvdWMrc2QwQlI5SlY0MnZ2cXVOMjBzSnpq?=
 =?utf-8?B?SmxGc05tTFFITURDNmN6VStoSTFRUEFQejhjRUJqZ3FPTG5hZldkWENlbUQ2?=
 =?utf-8?B?TWg4djRaMklzTnROa0VnNEdLUGRENVpFVzN3a2VPRGxqd0tNT3duTUQwTThz?=
 =?utf-8?B?VSswblhqQ2xtSEY3dGJOQXdTeG93VUdSbGk2Z2hoWU5ReDNLdlFHZDVjTnNV?=
 =?utf-8?B?Znd0TjNNWGFkb0JRZU5OWklBM1pGVTNwT3VOc1NzOEErT3VhTzJNaTBFOVBM?=
 =?utf-8?B?NG5pdjgyTTZpWmxIeENtcGRZQkd3S1lNNlU0Z2EvMjNzUWpRS0Z2eFp2Lzhn?=
 =?utf-8?B?WUwwMGJ5S1BwYWd6WmRRVVlvSDlSdHVHdW4xUFdqYlBrRHBtVzlyV1ZYRVBu?=
 =?utf-8?B?TXMrZ1BubUUwUWNya29wWkZsdkY0bllJWWlGQzEvSzlJNG8wb29GMGt2MzNX?=
 =?utf-8?B?cWU1K3J6c3luSkJRMHZ5MjhmUkpYVVphdmdQc0Iva2dLMi9yTElPNURKSE95?=
 =?utf-8?B?YkF4dDlReWZlL1JBcHZXNVFBOWZ2VkFXMktYbm5ZaTE4UVFQL0xRbFRNNzda?=
 =?utf-8?B?ejZjb2lpOWplYmYyOVYwMlZjTE83bmovdWFFZE9YbWI3YURibEpXWGwrMGpp?=
 =?utf-8?B?WVZaMHJqR21wbkMwWHlSMHQyblEvM3MwQi9ubmRoWHNKYTg1T2pLY0oreStU?=
 =?utf-8?B?VUp6VTN6WDd6eCtjWGcvakZtL3RWNkJvN0lYVzBSdm8ybHFXRzhCc2RsdkZw?=
 =?utf-8?B?VFdSMXJWRE8yUlplMkEzUmUwSXU0Ykt2bWxhRS9LekdNYk1kUGhYblRzTm9q?=
 =?utf-8?B?SWtDUDc4a0hDVjhtK0Z3OENLNlQ5cVhtNHhuaWp0emcwbmVESEV5anpVWExV?=
 =?utf-8?B?VDlaekhvL2tBNGUwVkRQSXh1WFJ2bVNnR0tjK24xWE5rOGJBdm1iemNldkwz?=
 =?utf-8?B?QnJlZ2pTdjJLNjVNK1VBMTlLVnNqdXZOaGpnNjdtZFpmcERJYVI3eTB6QzBn?=
 =?utf-8?B?NlljK3ZZMXhodGxqa3lUMldOcGo5ekFCTitldHJQRmNMdlc3bWN1VGZ1UENq?=
 =?utf-8?B?dDliL25kZnpyMWlOVVJDc01SMm1FQmdNUGlMWGoxSG9RS0V6bG1za3YxNzdB?=
 =?utf-8?B?ZUVmSEtyZGRrMVk3dk9wa0ZvTEpJTXR2ZkpnV2pTaERRMVZTZVlJV3p5ZlQ0?=
 =?utf-8?B?VGhvSGRPdElocWlWNGJqU3JnYVliTzJLMGUxRXFRTkxzbDEybGZHeXl5Smsr?=
 =?utf-8?B?VmQ5SDZsNGkwY3J6SGpZVzBEM0hkVUNNZDU5NEFZWHR0WjVmQ3FHZERpeHMz?=
 =?utf-8?B?OEQzMnpTaGJPWFUxaDQwQy82V0xoWmx5bUE1R3Axbm9yS1YxRXhjMm0vODdI?=
 =?utf-8?B?NHZBMkFTYVppcDlnL2NJOUZFWHBOQjRnMEVyQ2VkWHlMZ0tSQmowbU1CckZG?=
 =?utf-8?B?eXgzRzhrcTRzNU95R3JWL1loQVV1U2c2UEgvMHozMmdOa281TWZtVTBxanN2?=
 =?utf-8?B?dmhrcXVLcStlRkR2VFVxN21qSks2dEZpelVKSUkyaWpZaHFGa1UzSG10NS8w?=
 =?utf-8?B?Y1FEbzRJU3J3NWw4ODBrQmJUMWxVcnU2QWVHVG9DL2g5YnZ0VjR4UT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: KfU7bk4Akpuns4i/fl3MDqapvyYv4gWxrITrZxeHZQs8z+mS9BFg70gZNIMYeOD4FjDGDp8DKP1l5NHoHOxmYXk7VcGPcpFY2L/DoiryTLE5BOKlYLJmVC91HH513a7KpyQJyuDmtw1SLMClYgQNd6rzDrE0jdBDPC84UwzOczaejj+AM/3zJFUICRobR3A+O0x9C8L3qznDcyQ+lhiGFdjdFh/9PhwqMqVJ6ZMhWJNOeqE90vADTK3nQ2DDDpYP5SDfMOIn5i7u5acH8jCxJm4088ihJyYhNENMxwcIw9mPJ/N4rpORIyFxemB7oQpLiwNXKvKhdxeMN9G6YgIS0g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3ee412cb-6527-4e2b-c499-08df5ff52ecd
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:31:16.6407 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: H/YuivUvTRETBxym3axvz6aVBEW//3rUJrjYDKgijMOQAj2DRn9+Z12OJf9cO207yWXgCCpPXk2epsZSnQoSamU4pL9FX+1aG1OEaTTeTZo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB6943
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTGFndW5hLCBMdWthc3og
PGx1a2Fzei5sYWd1bmFAaW50ZWwuY29tPg0KPiBTZW50OiAyMiBEZWNlbWJlciAyMDI2IDAxOjQ1
DQo+IFRvOiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IFBpb3Jrb3dza2ks
IFBpb3RyIDxwaW90ci5waW9ya293c2tpQGludGVsLmNvbT47IFVwYWRoeWF5LCBUZWphcw0KPiA8
dGVqYXMudXBhZGh5YXlAaW50ZWwuY29tPjsgTGFndW5hLCBMdWthc3ogPGx1a2Fzei5sYWd1bmFA
aW50ZWwuY29tPg0KPiBTdWJqZWN0OiBbUEFUQ0ggdjQgMTMvMTNdIGRybS94ZS92ZjogUmVwb3J0
IHBhZ2UgcmV0aXJlbWVudCBzdGF0dXMgdG8gdGhlIFBGDQo+IA0KPiBBdCBpbml0LCB0aGUgVkYg
cmVzZXJ2ZXMgdGhlIGJhZCBwYWdlcyByZWNlaXZlZCBmcm9tIHRoZSBQRiwgYnV0IHRoZSBQRiBu
ZXZlcg0KPiBsZWFybnMgd2hpY2ggb2YgdGhlbSBjb3VsZCBub3QgYmUgcmVzZXJ2ZWQuDQo+IA0K
PiBBZGQgYSBoZWxwZXIgdG8gc2VuZCBWRjJQRl9QQUdFX09GRkxJTkVfRE9ORSBhbmQgdXNlIGl0
IGFmdGVyIHRoZSBxdWVyeQ0KPiB0byByZXBvcnQgZWFjaCBwYWdlIHRoYXQgZmFpbGVkIHRvIGJl
IHJldGlyZWQuIFBhZ2VzIHRoYXQgd2VyZSByZXNlcnZlZCBhcmUgbm90DQo+IHJlcG9ydGVkLCBh
cyB0aGUgUEYgdHJlYXRzIHRoZW0gYXMgcmV0aXJlZCB1bmxlc3MgdG9sZCBvdGhlcndpc2UuDQo+
IA0KPiBTaWduZWQtb2ZmLWJ5OiBMdWthc3ogTGFndW5hIDxsdWthc3oubGFndW5hQGludGVsLmNv
bT4NCj4gUmV2aWV3ZWQtYnk6IFBpb3RyIFBpw7Nya293c2tpIDxwaW90ci5waW9ya293c2tpQGlu
dGVsLmNvbT4NCg0KQ2hlY2tlZCBhbGwgY2FzZXMsIExHVE0sDQpSZXZpZXdlZC1ieTogVGVqYXMg
VXBhZGh5YXkgPHRlamFzLnVwYWRoeWF5QGludGVsLmNvbT4NCg0KVGVqYXMNCj4gLS0tDQo+ICBk
cml2ZXJzL2dwdS9kcm0veGUveGVfZ3Rfc3Jpb3ZfdmZfYmFkX3BhZ2VzLmMgfCA0MyArKysrKysr
KysrKysrKysrKy0NCj4gLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDQwIGluc2VydGlvbnMoKyksIDMg
ZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d0
X3NyaW92X3ZmX2JhZF9wYWdlcy5jDQo+IGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d0X3NyaW92
X3ZmX2JhZF9wYWdlcy5jDQo+IGluZGV4IDg3ZTQxOTc3NTgwZC4uMjUwYThiZTBlOThhIDEwMDY0
NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfZ3Rfc3Jpb3ZfdmZfYmFkX3BhZ2VzLmMN
Cj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d0X3NyaW92X3ZmX2JhZF9wYWdlcy5jDQo+
IEBAIC02OCw2ICs2OCwzOSBAQCBzdGF0aWMgaW50IHZmX3Jlc3RvcmVfYmFkX3BhZ2Uoc3RydWN0
IHhlX3RpbGUgKnRpbGUsIHUzMg0KPiBwZm4pDQo+ICAJcmV0dXJuIGVycjsNCj4gIH0NCj4gDQo+
ICsvKiBSZXR1cm46IDAgb24gc3VjY2VzcyBvciBhIG5lZ2F0aXZlIGVycm9yIGNvZGUgb24gZmFp
bHVyZS4gKi8gc3RhdGljDQo+ICtpbnQgdmZfc2VuZF9wYWdlX29mZmxpbmVfZG9uZShzdHJ1Y3Qg
eGVfZ3QgKmd0LCB1MzIgcGZuLCB1MzIgc3RhdHVzKSB7DQo+ICsJdTMyIG1zZ1tWRjJQRl9QQUdF
X09GRkxJTkVfRE9ORV9FVkVOVF9NU0dfTEVOXTsNCj4gKw0KPiArCXhlX2d0X2Fzc2VydChndCwg
SVNfU1JJT1ZfVkYoZ3RfdG9feGUoZ3QpKSk7DQo+ICsNCj4gKwkvKiB0aGlzIGlzIHBhcnQgb2Yg
dGhlIDEuMSBQRi9WRiBBQkkgKi8NCj4gKwlpZiAoIXhlX3NyaW92X3ZmX2lzX25lZ290aWF0ZWQo
Z3RfdG9feGUoZ3QpLCAxLCAxKSkNCj4gKwkJcmV0dXJuIC1FTk9QS0c7DQo+ICsNCj4gKwltc2db
MF0gPSBGSUVMRF9QUkVQKEdVQ19IWEdfTVNHXzBfT1JJR0lOLA0KPiBHVUNfSFhHX09SSUdJTl9I
T1NUKSB8DQo+ICsJCSBGSUVMRF9QUkVQKEdVQ19IWEdfTVNHXzBfVFlQRSwNCj4gR1VDX0hYR19U
WVBFX0VWRU5UKSB8DQo+ICsJCSBGSUVMRF9QUkVQKEdVQ19IWEdfRVZFTlRfTVNHXzBfQUNUSU9O
LA0KPiArDQo+IEdVQ19SRUxBWV9BQ1RJT05fVkYyUEZfUEFHRV9PRkZMSU5FX0RPTkUpIHwNCj4g
Kw0KPiBGSUVMRF9QUkVQKFZGMlBGX1BBR0VfT0ZGTElORV9ET05FX0VWRU5UX01TR18wX1NUQVRV
Uywgc3RhdHVzKTsNCj4gKwltc2dbMV0gPQ0KPiBGSUVMRF9QUkVQKFZGMlBGX1BBR0VfT0ZGTElO
RV9ET05FX0VWRU5UX01TR18xX1ZGX1BGTiwgcGZuKTsNCj4gKw0KPiArCXJldHVybiB4ZV9ndWNf
cmVsYXlfc2VuZF90b19wZigmZ3QtPnVjLmd1Yy5yZWxheSwgbXNnLA0KPiArQVJSQVlfU0laRSht
c2cpLCBOVUxMLCAwKTsgfQ0KPiArDQo+ICtzdGF0aWMgdm9pZCB2Zl9yZXBvcnRfcGFnZV9vZmZs
aW5lX2RvbmUoc3RydWN0IHhlX2d0ICpndCwgdTMyIHBmbiwgdTMyDQo+ICtzdGF0dXMpIHsNCj4g
KwlpbnQgZXJyOw0KPiArDQo+ICsJeGVfZ3RfYXNzZXJ0KGd0LCB4ZV9ndF9pc19tYWluX3R5cGUo
Z3QpKTsNCj4gKw0KPiArCWVyciA9IHZmX3NlbmRfcGFnZV9vZmZsaW5lX2RvbmUoZ3QsIHBmbiwg
c3RhdHVzKTsNCj4gKwlpZiAodW5saWtlbHkoZXJyKSkNCj4gKwkJeGVfZ3Rfc3Jpb3Zfbm90aWNl
KGd0LCAiRmFpbGVkIHRvIHJlcG9ydCBwYWdlICUjeCBzdGF0dXMgJXUNCj4gKCVwZSlcbiIsDQo+
ICsJCQkJICAgcGZuLCBzdGF0dXMsIEVSUl9QVFIoZXJyKSk7DQo+ICt9DQo+ICsNCj4gIC8qIFJl
dHVybjogMCBvbiBzdWNjZXNzIG9yIGEgbmVnYXRpdmUgZXJyb3IgY29kZSBvbiBmYWlsdXJlLiAq
LyAgc3RhdGljIGludA0KPiB2Zl9xdWVyeV9hbmRfcmVzZXJ2ZV9iYWRfcGFnZXMoc3RydWN0IHhl
X2d0ICpndCkgIHsgQEAgLTc5LDcgKzExMiw3IEBADQo+IHN0YXRpYyBpbnQgdmZfcXVlcnlfYW5k
X3Jlc2VydmVfYmFkX3BhZ2VzKHN0cnVjdCB4ZV9ndCAqZ3QpDQo+ICAJdTMyICpwZm5zID0gcmVz
cG9uc2UgKw0KPiBWRjJQRl9RVUVSWV9CQURfUEFHRVNfUkVTUE9OU0VfTVNHX01JTl9MRU47DQo+
ICAJdTMyIGNvdW50LCByZW1haW5pbmcsIG51bSwgaTsNCj4gIAl1MzIgc3RhcnQgPSAwOw0KPiAt
CWludCByZXQ7DQo+ICsJaW50IHJldCwgZXJyOw0KPiANCj4gIAl4ZV9ndF9hc3NlcnQoZ3QsIElT
X1NSSU9WX1ZGKGd0X3RvX3hlKGd0KSkpOw0KPiAgCXhlX2d0X2Fzc2VydChndCwgbGltaXQpOw0K
PiBAQCAtMTIyLDggKzE1NSwxMiBAQCBzdGF0aWMgaW50IHZmX3F1ZXJ5X2FuZF9yZXNlcnZlX2Jh
ZF9wYWdlcyhzdHJ1Y3QNCj4geGVfZ3QgKmd0KQ0KPiAgCQlpZiAodW5saWtlbHkoIXZmX2lzX3Zh
bGlkX3Bmbih0aWxlLCBwZm5zW2ldKSkpDQo+ICAJCQlyZXR1cm4gLUVSQU5HRTsNCj4gDQo+IC0J
Zm9yIChpID0gMDsgaSA8IG51bTsgaSsrKQ0KPiAtCQl2Zl9yZXNlcnZlX2JhZF9wYWdlKHRpbGUs
IHBmbnNbaV0pOw0KPiArCWZvciAoaSA9IDA7IGkgPCBudW07IGkrKykgew0KPiArCQllcnIgPSB2
Zl9yZXNlcnZlX2JhZF9wYWdlKHRpbGUsIHBmbnNbaV0pOw0KPiArCQlpZiAoZXJyKQ0KPiArCQkJ
dmZfcmVwb3J0X3BhZ2Vfb2ZmbGluZV9kb25lKGd0LCBwZm5zW2ldLA0KPiArDQo+IEdVQ19SRUxB
WV9PRkZMSU5FX1BBR0VfU1RBVFVTX0ZBSUxFRCk7DQo+ICsJfQ0KPiANCj4gIAlpZiAocmVtYWlu
aW5nKSB7DQo+ICAJCS8qIFBGIG11c3QgbWFrZSBwcm9ncmVzcywgb3RoZXJ3aXNlIHdlIHdvdWxk
IGxvb3AgZm9yZXZlcg0KPiAqLw0KPiAtLQ0KPiAyLjQzLjANCg0K
