Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C536606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 21:26:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pqjhplx8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 2CABA1122FD;
	Tue, 15 Dec 2026 21:26:36 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BE6AB10EDB2;
 Tue, 15 Dec 2026 21:26:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797369990; x=1828905990;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=rPt3K/Y0KFtW78MzFFl6i1OmPb0tFg8e+bSTn/UD3Es=;
 b=Pqjhplx8wwOGL6YC+JIJPW5HDn9ej/jRe358p3gzejneTG5sDYetr6JR
 GehFQGto4n2zNX/TGC1ih0vtpahbYdb5KikR2TaTSb+EPVEqWUSIGR9ZN
 4BTDLiI9EX9rDhXqSkGu6eRlvNWRvs9aJhOFiz/dt1JY9KcLX9IZ3pGMW
 lmOpaI1AdzsmXqOYfOAE1RLn5rBfZY5RV4c154bTe3zGWByXPLgd2WIZp
 jqh570uwVTW4RUkqPY17G3b03iTl8Bcz1T7DsJsJIf7crihH/FrLQuo3s
 ebrvPlK3+zuOYLFhIDroADrHTXggFiERLzIlZ+OrmTVoYAe0M4wQUPR2b w==;
X-CSE-ConnectionGUID: mFQaUxZbSZSBD79mk86mpw==
X-CSE-MsgGUID: eX62Z1XAQ/aLu798ERqTEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6366230"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6366230"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:26:30 -0800
X-CSE-ConnectionGUID: edRMDtQpTZG5UC5s8t94qw==
X-CSE-MsgGUID: FU1zZl8ySOCwWtkeeI/yuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="18770438"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:26:30 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:26:29 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:26:29 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.31) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:26:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V/oPzm2CbxKTi6uo+Q3ovYRy/wwQeZYKVBzRAUcSTXdSaqX6/M3BV8T7HedhsUOpvCJkvIm9OQxQS0kkpu+MGO/hnL/AFhh8rWwgsbpJaoYR6aTZRkFYTW/FbLsyw4T9RN5lvbNwFIU7JtDSHhlSJ+PEM5TlS7v5km4bivBq4l8zPaJ05Iip08+g0I6NCFOL6xoKPO4SDUyXY1z9VZL9E6thAohx2EDlbwvygZynUltF1X6P7zc0qGjCq9OYXXpucAA1pTkkguJ9Y+mjWFeCmhpOtxUoE7dS5djnBzVy3KcbqsH56LJ4gqBp7EgdePAnBYN0XQ3VwxVfHZpFhLRXeQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rPt3K/Y0KFtW78MzFFl6i1OmPb0tFg8e+bSTn/UD3Es=;
 b=UfHIv7K8R+bwO6CaAPJ9mGN1RWrJbJUq58AJltVYfw1n7M2G9gxqTZmYGIqptFyWKqbu7eoIqF0WkasOFg067+3sbdfNcoQlChxGyLX414rt+c+4Y2CacG1XY8+LUp4OzHRVnfgYHSVOGFMTXD30XBJdfLFJNHi5FOjgTlL5iy6HbdxcVS6l/6icHY/MGmjSJXU0sq2zvwXYeR0yHSxYXbX1xMZHmaHh8rniSKYd6IafPQJvpDt62LRj/AkpNRwug3G8qznlZdBEdgVBMPIPYEf3FenZhPjd9xEMR87dFC+5i5q7Ji8SRHR8pxWdMw7j1qYoD+tfM0QRRdJ67dvMUg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by IA0PR11MB7330.namprd11.prod.outlook.com (2603:10b6:208:436::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 21:26:25 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 21:26:24 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>, "Samala, 
 Pranay" <pranay.samala@intel.com>, "Sharma,
 Swati2" <swati2.sharma@intel.com>
Subject: RE: [PATCH v1 6/8] drm/i915/color: Mark plane color for update when
 the plane turns on
Thread-Topic: [PATCH v1 6/8] drm/i915/color: Mark plane color for update when
 the plane turns on
Thread-Index: AQHdiIoBVdiCNZj3Q0GpptoTuldAM7deodPA
Date: Tue, 15 Dec 2026 21:26:24 +0000
Message-ID: <BL1PR11MB53835686C5042F8D3F971FF1F45F2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-7-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210091340.1257377-7-chaitanya.kumar.borah@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|IA0PR11MB7330:EE_
x-ms-office365-filtering-correlation-id: a7c997ef-d865-4fe7-b8b2-08df5af2125c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|22082099003|18002099003|38070700021|261026121527099003|10067099003|261021121427099003|261009223027099003|261102123227099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|5023799004|56012099006|11063799006|4143699003;
x-microsoft-antispam-message-info: q9eGU/3Y+lB6V1f4opoU8U5Gfq07/H3kcdRk0yMpxW5iiq5chr1m/upEk7IseumCEeEt7u+m6Mi1yITM04+BohAWh6gDUC07DbC1wkS/35YRND12jSk74euzkMGn8RPOhaXKt03I44ls7ctEmatpm2X7NyaHycxdpw/Dfxu8DgR+zgqiJ9rNgoRe8iUygYtPUHWhCqaEG2qDI3oXATKhSsTQ1J7eVZY6066ASE5fGDF9Dj9r2nUZ/+dNocEfDon1HZjOAG+AYOdp7tOsPQmfO4vhNZoDWwC1E2hfNBWJJVfFEecYc1tdZMnXf3QojP/GbTaa3qQUSM3gP1U3kmzaHhvHiZNLhGXZ1difyFqHST8rx7zIa/NqBCm7AlWaCx0PZit476JzEXIL8v2QL2ccU0upG4uhljCQkrG8RPFt4+D2Pl4VJldOz8GAJP4U3pKMZ+vIRmLFNpcNoXcKyI3wCnLqrW8aaYsZzN6Y9JQLaLYEYoPWIr4R+pWylafCCQlc7TPspNFyU3tVIUCPHroGviTBzjeIs1ZqtBH4itrWHobasNtl6DgVgG1wMVcSYIjbvAIaAfxzo0GYHgheYbUnrpRknqhvoiXa+HzfpIkPFqCHZ13PABsAQm5Zso36UUzULC7iOc/LzSNl2IbSnTp0frfP2CHw02S9AYLwKV/xQZt2/B7pk2U6rVIHzxUmxTNwy+33Hfw4JqE7hN2HmAnpQ2JZYI89M9anRxwkqcoOtQM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5383.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(261026121527099003)(10067099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(5023799004)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?HcFNMWzE8MERl5m3rO63n7kNNCanN02AHtWGR93yJtEUF0Gfp+gRdm8Vomwm?=
 =?us-ascii?Q?XEiqGFl6ZguqZKxj15ogCKySlSVQrIBcYQqEYpUqrSrOtV/QWXHnEbqXaiZJ?=
 =?us-ascii?Q?qem84I7UY+jST0qpQ8tyfnOMqcLzevgaiC2tVworo7f35UU1y/3/0KaNVasb?=
 =?us-ascii?Q?jQPpibrX4jKYr9TNR982dGmgFS0rDPTxcNjKxNFmg9UgVsc+VFlTMLoYMk31?=
 =?us-ascii?Q?ENh64P7FMEOdDz68jYEkKg2fw21/ja5iDbFDdja1mCXzC8d+zSPmx4AMPZ3r?=
 =?us-ascii?Q?lnc5W37kl0uubsZgwjC8RwkchmrRahgziqwxJgOJr7euYSLja+m0X7w2avm8?=
 =?us-ascii?Q?lk6+d1fxMP99PEO7+/WCsizRLjus4acFhSRevA/dFv6KMBAOSItlYRKwcyza?=
 =?us-ascii?Q?sKzUEVJpU2uEfonDG3cbXRLk7/aiRNJnvnilJpsD3BLvCpz7x+hPgdOzeneH?=
 =?us-ascii?Q?5tH5rmndqVv1DQsfkU0xUSGUNelL3swuv3/k6c8RuEV6am/86bD9JDJ8yKTX?=
 =?us-ascii?Q?rkNgqdqMrrYChW6uolrAYBXgkMHVLxJr8Sh4wEfNRz2/gu2vJpZSwzupdnHV?=
 =?us-ascii?Q?HpUMVwnPIovzTict6vqV3dtLUzRQNW/usVUl3zI53tX3A8j3RryO9kYSNjnZ?=
 =?us-ascii?Q?cuE6CTZ0/UhyWGHiWB5ZKuH/btl68NnGsGZW2SAXbqeisvew2D0FJCJXs8JO?=
 =?us-ascii?Q?cjO7v5JnTKS8PVuW32DhWjOnMgtwxDl262n6+B52NkeC+KkwQ/hdwnWDKV1E?=
 =?us-ascii?Q?D/u45zLz4J2DCjAdL9P2grVD1DTu3Q5ymH7CfPYrw4KzpPcuRYGOyXx8hKr2?=
 =?us-ascii?Q?lClxuVghCpbjg51TSfdx1NV2PYmXKItRWQ6/FY7TB4lm7eOz1YHpLPh1VdR+?=
 =?us-ascii?Q?obadVyOJEr5wO2+VmGwEFAG6AmfHG5y7hGl7p0BvZFtDn82JquF2mapfBTdm?=
 =?us-ascii?Q?5MWI6pMooNMp2+STA9slbSVtjLrMgVGGN/3ae8CnFhztT+hKitiPX7tnNc7i?=
 =?us-ascii?Q?AZhd/phe3XszQ/X7IdFDIVFJLc6nQidUb/nlE8E+BqRD3UAyvZ9YGWXyJLUi?=
 =?us-ascii?Q?vWPeIn8ir05PMkoyOsmnVyjFMsvDj8xTcJ+cGjdzamLTYe1NhxyfLfZ1sFxX?=
 =?us-ascii?Q?46+FFFIq5PR1m4u+mkHvNX4uaYFO5KNv8YieeMvq1nFgsR4t0J88W6Z64ize?=
 =?us-ascii?Q?4EMyOGsl/zAwpNzBKl35AIFNaMyamskCdTLl3io5q7LFom1X/vRknDVtJUOn?=
 =?us-ascii?Q?08b/am8351+fNV/fkWFyoaYgkIVmSRU4NGKKE92ZdY2RorU08ObTfTNFlJLx?=
 =?us-ascii?Q?z1QgVTj/58qLUQeJjtlgWzFdG0u7cJTdAtkhutSIELn3frmOfbWR83rztrcf?=
 =?us-ascii?Q?BV2CnqwPULkVS3buNpywf6w2BzwvZtEwSPcFNNpMfhqhUu1N7h2keoNFjAWq?=
 =?us-ascii?Q?rmuy26r5x9sGVMXX8l/4dLvX1ZyOpQ4Fm6SvpfrBFKlWpbqIHxKU9M7fV7g0?=
 =?us-ascii?Q?njNMinaJwE8NlZFEIDpteQXUTqV00Cb4xmR6WrK/CzENwJs40HFaS2gj8W5Y?=
 =?us-ascii?Q?v5MpzWDj0FaQ4GVjdu0RPFEt7mS+ERQbMbJ2DsM/dqxQvGNh56yQs/C4a+09?=
 =?us-ascii?Q?iDdxh4HuRTwi2m9m5gyYcFUqOy6n3MTwxcxtGxsY5rCXnv/qCxlBnf1bjkYB?=
 =?us-ascii?Q?4UlEri9WwwWBp0P8raay6JHzpZ3Ss9USPBMqvzhLTj800LmQxyWsV2Si3v+F?=
 =?us-ascii?Q?bFlND4xE/g=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: lmf7qzkCq8KGbEUhp3MM1vijH2ji3/jjY2eEXbDL0+xzTETkSOc1V9WbchVY1TohoMdvx67y4hgibiJ/A8j8hkLfIY0RNOq9+XR2DDP+srNQLgWjTuOBb7B7mD4ZgswVii9xVMI1bsDBq36/odXK7aNESUxHcO+8ox4+1YfXBkN6cS71pOUv/fEXlc0sJDAmADXSppu4b6vhivYem8KRgyHTxFbEiI4Ztj4YHi8+jfGWaBOZuJ/x5pTfjGQstljVC6OObZeNE9/k8J9/DMEb2flCPI4wedsMVVRWyNFgFEF1VK50ghwixMUE4j4x3rcspWZ+JhRyXPB8bTMx+4n2ww==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a7c997ef-d865-4fe7-b8b2-08df5af2125c
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 21:26:24.6157 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 6dk2CDIjs/uwKZBTbTkxtTPqeSjuMtgttXKxHqOamuT7tQfeqe8VH3rxfjxNvDoTOQGXmSUSgRdxvz+k2g4Jxg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7330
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
> Sent: Thursday, December 10, 2026 2:44 PM
> To: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> Cc: Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Gil Dekel
> <gildekel@google.com>; Sean Paul <seanpaul@google.com>; Shankar, Uma
> <uma.shankar@intel.com>; Samala, Pranay <pranay.samala@intel.com>;
> Sharma, Swati2 <swati2.sharma@intel.com>
> Subject: [PATCH v1 6/8] drm/i915/color: Mark plane color for update when =
the
> plane turns on
>=20
> A plane that turns on needs its color programmed even if userspace did no=
t touch
> any color property in that commit, so color_mgmt_changed alone does not t=
ell
> when the plane color needs programming.
>=20
> Set the flag when the plane becomes visible. Don't use the modeset case h=
ere, as
> a modeset can still be flagged after the planes are checked.
>=20
> Nothing uses the flag yet, so there is no functional change.

+1 to both of Gil's requests; they should be in place before 8/8 lands.

> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_plane.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c
> b/drivers/gpu/drm/i915/display/intel_plane.c
> index 7ac0146fd0f6..7f29e45f511a 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> @@ -839,6 +839,9 @@ static int intel_plane_atomic_calc_changes(const stru=
ct
> intel_crtc_state *old_cr
>  	turn_off =3D was_visible && (!visible || mode_changed);
>  	turn_on =3D visible && (!was_visible || mode_changed);
>=20
> +	if (visible && !was_visible)
> +		new_plane_state->uapi.color_mgmt_changed =3D true;

1. old_crtc_state->inherited: the path is
     - readout sets crtc_state->inherited =3D true for active pipes(intel_m=
odeset_setup.c),
        and a firmware-lit plane is read out as visible;
     - on the first non-internal commit intel_atomic_check() clears inherit=
ed and sets
        uapi.mode_changed, which intel_crtc_check_fastset() can downgrade t=
o a fastset;=20
     - the restored plane has was_visible =3D=3D visible, and the core clea=
red color_mgmt_changed
        on duplication, so with 8/8 the tables are skipped while PLANE_COLO=
R_CTL enables the stages.
     So:
          if (visible && (!was_visible || old_crtc_state->inherited))
     covers S4 restore, BIOS re-POST and readout-based display reset,
     without touching runtime fastsets.

 2. Driver-private flag: the leak to the joiner secondary only costs redund=
ant programming and
     an oversized DSB (nothing is missed, as the secondary sets the flag it=
self on turn-on), but it
     depends on plane check order.=20

We can consider: A private flag (seeded from the primary's  uapi.color_mgmt=
_changed
in plane_atomic_check(), ORed with turn-on /inherited / force_black in calc=
_changes,
cleared in intel_plane_duplicate_state()) fixes that and keeps the uapi fie=
ld meaning
"userspace changed it". It might be cleanest to introduce the flag in its o=
wn patch
and build 5-7 on top. (Suggested by LLM)

Please also mention the resume/readout case in the commit message or a
code comment.

Regards,
Uma Shankar

>  	drm_dbg_atomic(display->drm,
>  		       "[CRTC:%d:%s] with [PLANE:%d:%s] visible %i -> %i, off %i,
> on %i, ms %i\n",
>  		       crtc->base.base.id, crtc->base.name,
> --
> 2.50.1

