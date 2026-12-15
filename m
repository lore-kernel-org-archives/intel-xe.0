Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 63630606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 21:07:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ST6eSZxC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2A8BD10EDC7;
	Tue, 15 Dec 2026 21:07:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5029B10EDC7;
 Tue, 15 Dec 2026 21:07:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797368844; x=1828904844;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=AZAgMlausjFqwycmyT8m7XleabNoqha4yGMbOQMKqLY=;
 b=ST6eSZxCCMbpgs6zW3bQy8UEoO8scRx5fIfBiAFmVog7MGoGcXfXC7Uu
 ZA1dQXzF17OKTdcnPrpdovpB4CX+3kRX90cbSVzkeuMQ4+VKR0U3dqXPt
 A+q6IioynidevdZLiLFkl1w27m2Liu+PlrN5Y/8LKBm75X+YeBg+r79NL
 ggT4GzhkVrOh9FujyptkZ2Z6q2Gdib7vzyiuQsGyni6SJ4CltXqrJFkkF
 7l4+DbfUjsUSh65Q+09wnc33TBAKn/fNBnZ+NGMqe4Q5sgpYwrlKOa3ip
 3YjoOoRU489A4Won5m3EurZfAi2ghBX70neXwzA2wLO1t39wdxprLSsCa A==;
X-CSE-ConnectionGUID: HTNudVi9QeiVnc/+bXtypQ==
X-CSE-MsgGUID: z7H4iVMJSQOMo+2CEWw4GA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6319529"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6319529"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:07:17 -0800
X-CSE-ConnectionGUID: jn7suHOlQYSStn1hAFh9gQ==
X-CSE-MsgGUID: 0tXCu+pmRI2MM9uzF8cmzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17246223"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:07:17 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:07:16 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:07:16 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.46)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:07:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LcHIu880XP0QZZthED8OctGdlr3L0OU0gEQHQ3ZU741ss5rbA4EwPGCtdRoPw2Hp9Ls/Fj2ZYcics6k27RnLucSeh1TvgmfUhwrfweqR8Gpnj4W9IgQdQA6DsiiDuvhAcygP7/P7+u8k+76h3cPkAx7n+Dg5XUP6fujYlARbFndPKNOmz5e+X1C7QWLCXjtGUqra6DJNUSmBcnampMDmvc9OuIKPB62f8+N4yov4DS9lwo7Pogvd4/7SF0GzaeLzXeT1nRWELwBEjvCjXHRpLw9sKYwWaIEI6k2sqTwW2wfxG3ZEzfCqPaBh10N1bMkky0yv+aGPYqUF8El+6aT3Rw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AZAgMlausjFqwycmyT8m7XleabNoqha4yGMbOQMKqLY=;
 b=gkmZjCFLulle1vxr7Oyky0+hpwlYgOzW+Y4jpB83+Yyp8appBEkp4n4qhV0gxpOE5vdBEpBHZn04lUQsM2gN9BbgDhJglbPTguWOAxtR/pXg0d3FyW2gN3RmTiVmm9i2V3I3xdAnNfatiSeyVc/RImbXkXTYjbjmoANGMpwuxPG/yq7OtmvsP+iyn4gLlmeZjgW87QorHkjxL8lbdh20KhX0/wKEgC3ZXAo16BnnYXARxFmmMMxbjcaLqVlkjgrwVIoFRBzEeGvImyN710uZS83y04pPjQXsb57PKF6fyqfxU6X6jv5wK2g3nCUprNW8bHgqH4Iplaph0QnGd5+JcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by CY8PR11MB6964.namprd11.prod.outlook.com (2603:10b6:930:57::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 21:07:05 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 21:07:05 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>, "Samala, 
 Pranay" <pranay.samala@intel.com>, "Sharma,
 Swati2" <swati2.sharma@intel.com>
Subject: RE: [PATCH v1 4/8] drm/i915/color: Don't enable plane color stages on
 the NV12 Y plane
Thread-Topic: [PATCH v1 4/8] drm/i915/color: Don't enable plane color stages
 on the NV12 Y plane
Thread-Index: AQHdiIn9g+ZofZO3qkWxpfmt8iti77denZ7A
Date: Tue, 15 Dec 2026 21:07:05 +0000
Message-ID: <BL1PR11MB5383D623FC9035660F8437EBF45F2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-5-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210091340.1257377-5-chaitanya.kumar.borah@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|CY8PR11MB6964:EE_
x-ms-office365-filtering-correlation-id: 3db553e8-3703-4312-ca3d-08df5aef5f9f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|38070700021|10067099003|261028144727099003|261026140227099003|261022105027099003|261021121427099003|261102123227099003|261026121527099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: 7bnTIDIKkUzym+Na4thZ/a0jOA5xoZuRHSdX8hshyOAzN+bf966nT/lxga0+C/SsfGSGSUSOsPmI4By/CRZFZFftT/lXcYsatlhAZ7IwofrkW8IzAO480aAPCfVrVuaC4UgyxQLguNS4QgkeIIO0JjV5ezxYNwbLfx+808TmXwyNkoFfbCX0+x5MkpXHanmEpefkbPijJA3Q7TLerRHc4xrqOoCc14xGqJQ/MSaShsD8Vh4EufmFnu+N6r6b5eUDvMGOCSW5/HRwBJKCWoHTo6V4kZWk9hMqUJmQnnUJJ8a+yz9olvRayCqtrcWeYM1sMIao4IxUSmfJcaRHS0xWsKjhLNi7U1H2JHTohu4PaCNJUoi84c9qT/oddEzRRr0vm2FuS7Wj2Tb02mMbOdpIwLEreHrLHUK0bI8fYHsNJq3o4cOfclMY9f9cL5yPFAp92EVUz9pkoHtrwLtwHgWFRdH0vgqUVNMdGRGOiFnS3xeR/DJUDs3W7WmppZ5AUM6Iu9frnTEuGy72cnn9xekBtT3U1fb40XL3QH+EcD2legMyP8TJF4IU1Qq5JZkc8zcOYRK6/yjIulEg8fA/qe9mLcjVFSXq/vkYVmsVYL13LnQA6bbLxSNWzpVy0K6LhhuMBb9y+a7J7F6JIVCfTk7zFiDXLAA0RXrFnhMn8XgeYFe4bm3KFfQJUfFZtgP+rD8ODy3jIMJsrxZOUWCMFmBpkul6qTrOAlSfYQFaxxrFW8g=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5383.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(38070700021)(10067099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Nc7j6Ykmr+tBQleVjeLmFEZ4VlKC8HiRM+9BxiN6JRTcEk4jFuYpvpfoqtj9?=
 =?us-ascii?Q?RxrdfJ+a1KZyzzIYwtdZPZmD42dN/n3gB+QRYZDyD/LDsBHA63avq2L/+qrS?=
 =?us-ascii?Q?SHKPFSTzsjoIbrgZeDRaZMynKIE4s48tOodwme/Swl42hb4ncXelnBxN7YkF?=
 =?us-ascii?Q?SK/Tesi0RGa4rkHWfLxUtQUcyensWMcv64F3ic8LtNbb9ImZEc/5HrraKmuA?=
 =?us-ascii?Q?SPPiHjoJbezf71dzXYnhoEnq2+vt09S1jBZgZ2k3nAZup6mHMITA4xWE+Rsr?=
 =?us-ascii?Q?2OTAkQZXlAhLcUUFMKHsEdyW7LFlLB3d7G6MQKqq0IXZZL2NwQysFuW+Ih1H?=
 =?us-ascii?Q?JO+qfT1FdRtKTFnfdGUS1l/6q2AJlDqlX4HzDIVq1zWkFO3vxlDdmZciACWp?=
 =?us-ascii?Q?Ea7ZGGNg2Zch22aaXAodBkyIifH8qR68y2EgkTCutz2AQ8snn2F+5RDnHQbb?=
 =?us-ascii?Q?a86qQ/KMtntZqTKGi7FoCKZUMGO/9+Xf2TU6+Q0pbRTZ1q7OGYhlSQo5BAAh?=
 =?us-ascii?Q?qTKXaPupcsxPsj4TcWnoedfEVpznxN6JS2UrDZnJ/UyYCXDtqRC9PkagJIhw?=
 =?us-ascii?Q?tqLYWvMh08lOFcSrfKagofrtKIOfnfY7WduISN6+1K5Ybr2xgoJgUWi3V5PE?=
 =?us-ascii?Q?jCVxUDP5Fehnl4sYjfNEYo2AVwzHoFSVHjRBywnz8fdtedDYdiF74O50ZyrP?=
 =?us-ascii?Q?MlB6EOSVq/0aYYiLGpM8FG3a6qVIVO8Nr9U5jslXRrWkgRLylhQ2594nEVj8?=
 =?us-ascii?Q?UqAV6/u3dMrn80Wzu3XHIaA2WridIfGBVtr69BxzL9xXAt3qwCNI1J/cQtMJ?=
 =?us-ascii?Q?KicS3amnq/vTzwgvS5b4KnZ7CutBtLYrtLUz9n2GL+fPytKeDQ0DJZTe0Pd6?=
 =?us-ascii?Q?zMf6Wb+isRyxFa/9MpeujL/+Fw/mnmigw4IQBYNLiGZmWFCPPc2oP2RdIEK7?=
 =?us-ascii?Q?SG2honRN0sKqitszByix0FZ8GprX8ng+9ogWtOgu1HO87rOaIpQZRiV+cKJU?=
 =?us-ascii?Q?vHkerAkOIvZ48A2qwCoC1A8wd6k+XwJYqNOqeMPuyDa5LwMkwOJWHRlOeueP?=
 =?us-ascii?Q?MD7TMgXgXBZiUOBHgNzosv3RSWlfEPMPr5+OTVGgSt2yYo1J3lqzuwu6qTdD?=
 =?us-ascii?Q?lLyjYZ6ryiskD2kCENQUhMfQNKBl2hbcTAl2P7kvv6bZ/PQDUurPcM4qOygz?=
 =?us-ascii?Q?DF4TQNlrtYcuvN+Hy3ET7as9iG7yvQGwx7AzLfWjljnamMzgapfjpi7SifPr?=
 =?us-ascii?Q?5sgu7q45Yi42vQwyfhg/CqwDJLv4K8dhWfdV+BICJz9IKmJhpcfRgqJthPQU?=
 =?us-ascii?Q?A1d3QbgxQUhrQ3gSrIbldBw+1lFCBSg884zT6OEk1Huy3Yp0aRl6lMmJEW8E?=
 =?us-ascii?Q?mVX3LzeM6miiWDNPmABQn2nbtElwNGBtTJYcp/qWvygP2Yy81cZRttzRPZh0?=
 =?us-ascii?Q?b/M/zUPnExH+ZI5QKBap+Tmd/RKsHtv7pLpT+UeO9j9dil2cae3hu3O4XjmE?=
 =?us-ascii?Q?DEm8OCfMOOxXrSXbFBWusANdfCEPF9clenr0Ul7m0ACJZa5veT28dKgSmB5+?=
 =?us-ascii?Q?7Nrh4vgLhfO3h6et0kU0n/R6P75xXg7Hwq9SAOYHz5bCT4VjOUppptpzye2C?=
 =?us-ascii?Q?8v97Q/HGoIV+uBiz/VSTXkZjBGJgGU3zgEheKL4TqEMj/iH9gaHsNWIudRtu?=
 =?us-ascii?Q?GXEu9VeiDbaknHb23z2R5hUENoZ9dTFkvg7ZPDbfgUqqbLZ4jWbp2wcYgx4d?=
 =?us-ascii?Q?qjduH2BAgw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: GUVhqbHjavz5+IilQp7Hhs0H4c7rzH8WpTzEtH0G0ykSVi/zrSluUAONw9/DA9aIs40POUmnjMqFRSIOA4atMJ+THhLqHu2x3ziVirGxr5BR8BM/2Ua6G/nFP0wjKaTd4MHsXqmL3dux7Q3xYhASz0AA+49ZCeT3TrFhWlKP2y5bfxpV1xqzygBJUgvKl4rw8z4BkYRVX7mwmTZ2rGmF4+1bGmOLUqbJl/SzmncbR9f286XQDo65XCTcPYoM+kEP8mRH/+xHpUwWJV7Kruq3Bu/Ag33A4D+OSiJB8FHq31IT1uIBVwH/kL2J8zz2qSbmLxQqlXfSJ9HjcwpOJKV30g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 3db553e8-3703-4312-ca3d-08df5aef5f9f
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 21:07:05.7257 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rPclZhzMZ20s12kAN3VwYhl5D5ChrDzW9dFSl+pMWEVTAG8TzmMaxmQe5nb7NPfD/0Cl34mG2BdE++MdNwK0iA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6964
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



> -----Original Message-----
> From: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>
> Sent: Thursday, December 10, 2026 2:43 PM
> To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> Cc: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Gil Dekel
> <gildekel@google.com>; Sean Paul <seanpaul@google.com>; Shankar, Uma
> <uma.shankar@intel.com>; Samala, Pranay <pranay.samala@intel.com>;
> Sharma, Swati2 <swati2.sharma@intel.com>
> Subject: [PATCH v1 4/8] drm/i915/color: Don't enable plane color stages o=
n the
> NV12 Y plane
>=20
> When linking an NV12 Y plane to its UV plane, the UV plane's PLANE_COLOR_=
CTL
> is copied to the Y plane. That includes the pre-CSC LUT, CSC and post-CSC=
 LUT
> enables, which are derived from the UV plane's color blobs. The Y plane g=
ets no
> color blobs, so its LUTs and CSC are never programmed, yet they end up en=
abled.
>=20
> Clear those enables on the Y plane.
>=20
> This seems to be harmless as the rest of the color pipeline goes through =
the UV
> plane, but there is no reason to enable stages that were never programmed=
.

This matters mostly for force_black: the UV plane gets PLANE_CSC_ENABLE plu=
s a zero
matrix via icl_plane_csc_load_black(), but force_black is not propagated to=
 the Y plane.
Before this patch the Y plane had CSC enabled with an unprogrammed matrix, =
now it has CSC
disabled. If the Y plane's color stages are ignored, both are equivalent; i=
f not, we should
understand the behaviour change. Can you confirm once ?

+1 to Gil's suggestion to also clear PLANE_COLOR_INPUT_CSC_ENABLE.
Bits 20/21 are HDR-plane enables and Y planes are always SDR. Check this al=
so once
and confirm.

Regards,
Uma Shankar

> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/skl_universal_plane.c | 5 +++++
>  1 file changed, 5 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/i915/display/skl_universal_plane.c
> b/drivers/gpu/drm/i915/display/skl_universal_plane.c
> index def4798f8502..9fe9c6e213fc 100644
> --- a/drivers/gpu/drm/i915/display/skl_universal_plane.c
> +++ b/drivers/gpu/drm/i915/display/skl_universal_plane.c
> @@ -2459,6 +2459,11 @@ void icl_link_nv12_planes(struct intel_plane_state
> *uv_plane_state,
>=20
>  	y_plane_state->ctl |=3D PLANE_CTL_YUV420_Y_PLANE;
>=20
> +	y_plane_state->color_ctl &=3D
> ~(PLANE_COLOR_PRE_CSC_GAMMA_ENABLE |
> +				      PLANE_COLOR_PLANE_CSC_ENABLE |
> +
> PLANE_COLOR_POST_CSC_GAMMA_MULTSEG_ENABLE);
> +	y_plane_state->color_ctl |=3D PLANE_COLOR_PLANE_GAMMA_DISABLE;
> +
>  	if (icl_is_hdr_plane(display, uv_plane->id)) {
>  		switch (y_plane->id) {
>  		case PLANE_7:
> --
> 2.50.1

