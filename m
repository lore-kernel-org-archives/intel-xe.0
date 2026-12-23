Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93754606A337
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 08:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JT6Xr8H3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5564F10E710;
	Wed, 23 Dec 2026 08:42:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F05D510E9E4;
 Wed, 23 Dec 2026 08:42:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798015364; x=1829551364;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=xlta6OxsahctTdCcVJV951PnCkmKKqGTkGwWA1L55wA=;
 b=JT6Xr8H3F2TgzP/5mE/XZmkQB3JdTkkdn6ap8PP+aKh5sfnSJXfyL9QQ
 hVDydxM9TG5n2RrDbSfF/XcKENtENqRq0CCebVuL8pAC8SVb5lJfhMoUN
 2L7sDtmQpZI04uXf/o4VxaWNlx/yJtRYJsDqMHxAsfHBe+2PEzAHSa20l
 ZVaItwZ08dv0LHAD9CQpSRFfQTEe5egQ8ZRfY6SLw4+b+NEbnjZRXrg9+
 eveqHgXd9xa9CIbReLs/KuOKbNR7924K+8bygwB2/NaRDJlwlAehlGzlK
 iMBV/75xNRIW58oD8wOYIXkX+TZNE1FBJW8NQzhMiAKnlGFWsn8fG2Pao Q==;
X-CSE-ConnectionGUID: mBJyGtPHQxWGn6LiAoyk/A==
X-CSE-MsgGUID: 0XTrqWONQ62qLHOcqUzxGw==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="7147994"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7147994"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:42:43 -0800
X-CSE-ConnectionGUID: KNtiwhShTHa6Zwp5bfOHZA==
X-CSE-MsgGUID: JK7L81XVRm2Rb/jqACU+Yg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; d="scan'208";a="20914413"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 00:42:43 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 00:42:42 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 00:42:42 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.4) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 00:42:42 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cP1yAA+qlLBdwJqjxXquqgO4N05cOk3OmFpqAu9LbZz/Uc0bv3mufDsRgOxsP0YyXZSh9a10rIRYdKR+y6iMjEoi1iFhNSp83BaT5avBZ2IxWtH3EDHsVmy5qyFQLAAGa2QyOuaop9ZnouSYzQgT2DjQjtwYeqZAcZXXDC0aaVBeBoPTgomj+EipZaW1MMKs54uQRZwsixP/QzER2F1/1mjsR4uqk4N+bFwmUxvlYRzdrIfsjXaGjqxbK9RxX0/N6LuL5kSvubr8HAfUXj6T8EEFoB83jp0HECc7WMc/9/WbeiqIIkKg4GUWOZPihVtjAuV2GA4O0n2PtH41G/F8lw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=xlta6OxsahctTdCcVJV951PnCkmKKqGTkGwWA1L55wA=;
 b=DxG+P2iIpM1Uu17TEHnbObBUnr73OzTq8mHpGEBWfC8TGgnyE5igo8MmouO9n9QhRnuOQFZswn8oFmWWeI78wf35mxDoOOY2n/1Ta9dmBktjQ2JZdqEjo8u6XBZ3MK5XRJlG2KG1mssQPIR3HW3ayr9uWfNSLxJNfYdBH09XjLmbBhnQfZmhH9ASYd188CrP1u5oRgs2g03O11pOkJz/L7etrcIjULiRJKkCa9RQeuwwm1ciB90wg0dwW2n0IDJ0HmIScaCSaIZaM5e2gM0Zv/6kUjhL6E5ZHCoAe0MmgtQCtlWiGODiz9yuQu0bWDrEKN3+oVvm0J+mvucwMn+Spw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by SA1PR11MB8473.namprd11.prod.outlook.com
 (2603:10b6:806:3a7::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Wed, 23 Dec
 2026 08:42:39 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 08:42:36 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "Murthy, Arun R" <arun.r.murthy@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Deak, Imre" <imre.deak@intel.com>, "Nautiyal, Ankit K"
 <ankit.k.nautiyal@intel.com>, "Shankar, Uma" <uma.shankar@intel.com>, "Borah, 
 Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Topic: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Index: AQHdkqgpkj/kfEWcQkKrhFWcNKD+rLdqTS4AgAAARBA=
Date: Wed, 23 Dec 2026 08:42:36 +0000
Message-ID: <DS4PPFE901A304F3FEE1DCE57AE4A903ACEE327A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
 <SJ0PR11MB5039A1BFD5AEDEEB570B5FE3BA27A@SJ0PR11MB5039.namprd11.prod.outlook.com>
In-Reply-To: <SJ0PR11MB5039A1BFD5AEDEEB570B5FE3BA27A@SJ0PR11MB5039.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|SA1PR11MB8473:EE_
x-ms-office365-filtering-correlation-id: dac250f4-4b73-4ac6-177a-08df60d0b203
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|56012099006|11063799006|4143699003|5023799004|38070700021|22082099003|18002099003|261026140227099003|261022075727099003|261021121427099003|261021123027099003|261028144727099003|261102123227099003|261009223027099003|261022105027099003|261026121527099003|10067099003;
x-microsoft-antispam-message-info: mbnbgLDhfCDm9CQGKStOqV6N7ylDvt9AmwFhcVFjMpRhiFq6v2T7FBrr4+d4+aMzOUsy7i+ZRwadkwpRQtJg7Bd6MbGYKLt8JAW1Gdzs3rRTA8Orei49NQejsqS97s6OJylTM9PBQziW2udsW78wCSL5oG74wv3g/781vHjB4zSKEf0qFzc4eJOYpc4SSMRclekr5XzamOf5wb+/aGH8auenUACp8tnR42Kc6uslYnvzWgD9D1Ul1pDAQ6qZWf78VIRJwjlPFE7uAtsBnwkGgVl092QjplCmS1CFXj8+brGlvgGxUo0nlEe/OGLBOpp8J1Nnu27a82VdIhYsrTR8Ez/dHI2P6Biqbm0LvtzKALFvShUSxETWzOSWNRQBV+tYxPSLMa5AwWzmj307DvdUEBBY1/fEM7QGB1yWo7WrYQFbPEjRjLrVeLUb7SOJSlQOkWqYlWuI9IkzNh21IRnEuU/uF6qjh1yaOLiWwUYlbTFfTOcig+TlYp/bfqUESmWs/rqu6150R0jC6rE7/pXZjkc16Rodh7v3TsWW/RyUwxEITXAjl9WSkjfj4TOHJhl+JTBwyqz3AfrlOjrd2JMWKqizSlvY8lWaQiuaYXc363mKdKW5bBRpXPXRYSmzog+5pw+qnhYh07Wy8RX8y3OVTQnwvjZ9kxxr1M6AWHzb6XV4dO4YK7RzI37ZjBAH4wzsFg4UHAEhkbKozjmLv25CkTc7uNQKSwlUmiFOFfH/X6Q=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(56012099006)(11063799006)(4143699003)(5023799004)(38070700021)(22082099003)(18002099003)(261026140227099003)(261022075727099003)(261021121427099003)(261021123027099003)(261028144727099003)(261102123227099003)(261009223027099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?6ScPg4ektEwcZOygCI9Rkbo4DRrD5Ncx567hlYx+AkaOaaMf+LqqHN5DE//m?=
 =?us-ascii?Q?ou3+jKJO1mYuB5Sg/sAItwDjUQ94co61+hZpXHk9OCMH4imvdLbNclHasve6?=
 =?us-ascii?Q?0gExj3p30+zZFGeeZNWc3d1zMV/9paX/04LWtP8VXyARzKDTfp8/u5Yobh6X?=
 =?us-ascii?Q?hvRmBp8+Jr7V61PpfkhozNEWW7+t8n3ClfLIniLKrN+RMZjbqBg8EM/O5QY+?=
 =?us-ascii?Q?gXHOgwCHfHEWLutA6YWQ3mud4rzjiHdUG3Ov5T55sLnyH5JsQ1Tvw8e9mvFd?=
 =?us-ascii?Q?GTYe/jQgAi+KJcSw7pDzzxI+7fH2JgQNO4G43Uj6eoC7GqMn4HtlnxjEpNMH?=
 =?us-ascii?Q?MubEy2mvuImTkycyZP/HLg7K2CObirxhc1SCQs7g4D6BO3pu4ZMaCdr++gx4?=
 =?us-ascii?Q?bZKgdEZDQmmQL6p+xexwvWQCK560RA+G4BtgtWbn7YcfEjNZEnGFkOwOg3mE?=
 =?us-ascii?Q?/BoXJ2Y/BlFtljZg2ZS0G2WVG2Yc67W1ngurPXTBANBllbUedpWx+E45nL86?=
 =?us-ascii?Q?9hC6icGZ14TttYGpjIAvvCn8tvMQSpF4dRTTGlUNd55DWyVQz5QKlqopLel8?=
 =?us-ascii?Q?k184LMx1jr+IJbkxFtl05l6qcyuR4l0My5flIzU+P9FWYVa762WE75H/5A32?=
 =?us-ascii?Q?ThPxNvNU1Hxr6u0DtQCb2a5rWq8PqCy8R0FqA2tv8bVl/TeGy/GjpXtgvvnU?=
 =?us-ascii?Q?QegYEKEoYfDRb30LGULa7M33hoXunL7vnVUj90jkh8m3QNQN2jQAp2piWPfq?=
 =?us-ascii?Q?/9dm7wyoGM7VWvPYPgoY8I2mN37Hl++s+ziJFq9FkfgIntPqs8NbL5IhawB+?=
 =?us-ascii?Q?LWmXnBFrQw21txrN0EWVR72SPZayiggkEBkClugO2lbOhzidfdi92A6c/DVA?=
 =?us-ascii?Q?msjS+xQ86F+qYX4Ra/mEeJqbVGR6mCj+sz26e5KA469Ggiy2QluQ1qgYxtCU?=
 =?us-ascii?Q?rutThos7Ro0ovS9udN35JWoZsbqwHLoIntnB6aUZsrjGIoh0yC5JO+CAzEry?=
 =?us-ascii?Q?op7TefWXiaWnmgZ+IPnUW0RM4iIuKkc08VIcBPrVZ+jx3WDolOyM86usgiyp?=
 =?us-ascii?Q?H4tQnhBy3f6E9uHsow4Bo6HpR5pggsTF6lkJqJWKqSn4QwdRCLSo75y5dtTS?=
 =?us-ascii?Q?/PZHZCR0kB1J3BJPvEqdVC1/0p59Kc1OD3YKlwJUr6JL8WJZROYMU0HfdWTO?=
 =?us-ascii?Q?4sVEDD4uZ7W1zzTJi9SJ5C7l/OJ8NznIivRaLtVoVmOXjgklp1OsMtDrPeR+?=
 =?us-ascii?Q?PS6DtVS9vH9q6ZwTp5jHUJzczlhSbh7qDTKrqxb6O+SqZeAUjT6jZk9QU5XN?=
 =?us-ascii?Q?W+t76OR9ZWIP/XTMK5POl4ru1Mt21i0VXmgkA6OTc94LUlb8lB+BwTrYOepR?=
 =?us-ascii?Q?wnftVv9fRy0+cEeIlBAcj1aDUFDTvBy4H60D6iMV99vY9cXtsi4r1SI3F0JU?=
 =?us-ascii?Q?L8RxNVJ22pN1FEGWw9DPrhGjOm+BtyUNSbM+Y3wg4MlacPz4xyLlZ7cXhVjb?=
 =?us-ascii?Q?dJ7o/1uaVm17peP0DDDBiJCZS/8+8qu4JY9dBfH++B0gd22MGUOfu4YIrJp+?=
 =?us-ascii?Q?brcFLsuHEoIpkTVzJrrlGhmevfDDUHnS0/jdMUjrfMSYhx2vX+fgTgdaPT6q?=
 =?us-ascii?Q?eNhGR0j97jppurORSHq5NZKJn1VvXI8+5/aLE7TlpjfcNxNcA/lmTEi2jUli?=
 =?us-ascii?Q?tdLuN6ncLyYIEtY7+VVrdt2LLVUvKrIntsaB46xc5FuMCTnFiM+DYvKBGZr2?=
 =?us-ascii?Q?jM6YmpCqkQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: PCR5Q1Dijyzy/zMdRH2jYhg4pFyGKgPPk8QHlYTFoE1wltFt/73x7mUK6uCtYBC+QO2o9EazuO4CBc2GQuU8NzMVk2v350rzLkgZDyVKHYHZmGVpHwMLmhasc5Bf6jKhq0oliq3+NasdrDxjAqdxqy10qTJFGf8sDb1/GPgMBmobd+TkiSqGcMVUouqvrsLesHVNfKOJMjSfzwou9WHsAW+ovVO0Ts1QvL7tDqvcpFRUgFVP2iBp4Oh49UC2Dz7+WSkZ4ouR56qaAY6hIvOMCn3j21T/lVuQa+hOAl4/1iPtbuoWf3RwZebAsojfrtGz7OhG7TDAFAP0DuQ3ojtigQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dac250f4-4b73-4ac6-177a-08df60d0b203
X-MS-Exchange-CrossTenant-originalarrivaltime: 23 Dec 2026 08:42:36.5824 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ikS5fRYzv8IQb52xk4AdFHKNOZ8XuxqDzqX6ylRH39YZ6RDrmsuwsLY4s/fGdjQlmxlGXiWKDeLiNIvNheBprQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB8473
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Murthy, Arun R <arun.r.murthy@intel.com>
> Sent: 23 December 2026 14:10
> To: Kandpal, Suraj <suraj.kandpal@intel.com>; intel-gfx@lists.freedesktop=
.org;
> intel-xe@lists.freedesktop.org
> Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com>;
> Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Kandpal, Suraj
> <suraj.kandpal@intel.com>
> Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a connected s=
ink
>=20
>=20
> > -----Original Message-----
> > From: Intel-gfx <intel-gfx-bounces@lists.freedesktop.org> On Behalf Of
> > Suraj Kandpal
> > Sent: Wednesday, December 23, 2026 12:08 PM
> > To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> > Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> > <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com>;
> > Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Kandpal,
> > Suraj <suraj.kandpal@intel.com>
> > Subject: [PATCH] drm/i915/dp: Retry reading the EDID of a connected
> > sink
> >
> > Some DP sinks NACK EDID reads for a while after their link was
> > trained, even though they already answer DPCD reads. On some 4K DP
> > monitor behind an LTTPR on a DP-alt port, every EDID read about 100 ms
> > after the link was trained gets an I2C NACK. The connector then only
> > gets the
> > 640x480 failsafe mode until a later probe happens to read the EDID.
> > drm_edid_read_ddc() retries the transfers only for a few milliseconds.
> > If the DPCD says that a sink is connected, retry a failed EDID read a
> > few times,
> > 100 ms apart, before giving up. Sinks whose EDID can be read right
> > away are not affected, and for a connected sink without an EDID the
> > detection takes 300 ms longer.
> >
> > Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> > ---
> >  drivers/gpu/drm/i915/display/intel_dp.c | 27
> > +++++++++++++++++++------
> >  1 file changed, 21 insertions(+), 6 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_dp.c
> > b/drivers/gpu/drm/i915/display/intel_dp.c
> > index a4c70a8133df..f4c9512590aa 100644
> > --- a/drivers/gpu/drm/i915/display/intel_dp.c
> > +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> > @@ -6372,11 +6372,17 @@ bool intel_digital_port_connected(struct
> > intel_encoder *encoder)
> >  	return ret;
> >  }
> >
> > +#define INTEL_DP_EDID_READ_TRIES	4
> > +#define INTEL_DP_EDID_READ_RETRY_MS	100
> > +
> >  static const struct drm_edid *
> > -intel_dp_get_edid(struct intel_dp *intel_dp)
> > +intel_dp_get_edid(struct intel_dp *intel_dp, bool retry)
> >  {
> > +	struct intel_display *display =3D to_intel_display(intel_dp);
> >  	struct intel_connector *connector =3D intel_dp->attached_connector;
> >  	const struct drm_edid *fixed_edid =3D connector->panel.fixed_edid;
> > +	const struct drm_edid *drm_edid;
> > +	int tries =3D retry ? INTEL_DP_EDID_READ_TRIES : 1;
> >
> >  	/* Use panel fixed edid if we have one */
> >  	if (fixed_edid) {
> > @@ -6387,7 +6393,15 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
> >  		return drm_edid_dup(fixed_edid);
> >  	}
> >
> > -	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> > +	while (true) {
> > +		drm_edid =3D drm_edid_read_ddc(&connector->base,
> &intel_dp-
> > >aux.ddc);
> > +		if (drm_edid || !--tries)
> > +			return drm_edid;
> > +
> > +		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read
> > failed, retrying\n",
> > +			    connector->base.base.id, connector->base.name);
> > +		msleep(INTEL_DP_EDID_READ_RETRY_MS);
> > +	}
> Internally in drm_do_probe_ddc_edid() a retry for 5 times is done and on
> explicit to that its 4 time so 20time but with a delay after each 5 try w=
hich
> happens back to back. So can adding delay between these internal 5 retry
> itself help rather than adding an external 4 retry.

That changes the behaviour for all drivers using this drm core helper.
I am aiming for this to be a i915/xe driver fix.

Regards,
Suraj Kandpal

>=20
> Thanks and Regards,
> Arun R Murthy
> --------------------
> >  }
> >
> >  static void
> > @@ -6478,7 +6492,7 @@ intel_dp_update_420(struct intel_dp *intel_dp)
> > }
> >
> >  static void
> > -intel_dp_set_edid(struct intel_dp *intel_dp)
> > +intel_dp_set_edid(struct intel_dp *intel_dp, bool retry)
> >  {
> >  	struct intel_display *display =3D to_intel_display(intel_dp);
> >  	struct intel_connector *connector =3D intel_dp->attached_connector;
> @@
> > -6486,7 +6500,7 @@ intel_dp_set_edid(struct intel_dp *intel_dp)
> >  	bool vrr_capable;
> >
> >  	intel_dp_unset_edid(intel_dp);
> > -	drm_edid =3D intel_dp_get_edid(intel_dp);
> > +	drm_edid =3D intel_dp_get_edid(intel_dp, retry);
> >  	connector->detect_edid =3D drm_edid;
> >
> >  	/* Below we depend on display info having been updated */ @@ -
> > 6740,7 +6754,8 @@ intel_dp_detect(struct drm_connector *_connector,
> >  	intel_dp->aux.i2c_nack_count =3D 0;
> >  	intel_dp->aux.i2c_defer_count =3D 0;
> >
> > -	intel_dp_set_edid(intel_dp);
> > +	/* only retry if the DPCD says there is a sink */
> > +	intel_dp_set_edid(intel_dp, status =3D=3D connector_status_connected)=
;
> >  	if (intel_dp_is_edp(intel_dp) || connector->detect_edid)
> >  		status =3D connector_status_connected;
> >
> > @@ -6782,7 +6797,7 @@ intel_dp_force(struct drm_connector
> *_connector)
> >  	if (connector->base.status !=3D connector_status_connected)
> >  		return;
> >
> > -	intel_dp_set_edid(intel_dp);
> > +	intel_dp_set_edid(intel_dp, false);
> >
> >  	intel_dp_dpcd_set_probe(intel_dp, false);  }
> > --
> > 2.34.1

