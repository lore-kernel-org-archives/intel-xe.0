Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EA5606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 21:15:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GDZfEcyQ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3E96E1122AC;
	Tue, 15 Dec 2026 21:15:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9040311229D;
 Tue, 15 Dec 2026 21:15:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797369328; x=1828905328;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=h5kvnt3EgPuHdmgl84FskpQNDfrj2vDBTs0paAPkXkA=;
 b=GDZfEcyQpqJAWe/te7mjRWDp9xcDUGCrjfhKvp/SqarCoSYNY9v6aUa/
 R9KS9GUpTJVrfW764brXEMvUvmWwJ/uknXuaBCpIbrGomHflS23fYg8Z1
 25e6AlZ3y6IEoMtAgqSUrTwE14M2go6CRZpV0tsuSkCeiuZS7vbtH0CaS
 haAlrorOWzJhIPwUZ1t9L5TIazoLsl7L/r6bPk6uvYjjGjxNMbqDJJnZc
 h/sVRjKkzRi32o0tCI2NkuAWDvite1RuuqNr1DHYcX2ueqBDDNcZ5T0Vi
 pRj+UMdPjbGOVhcxD9E4CxUoQ/wDgvpWjTM6Y1a7ZPnnoatS1GJGw7azA w==;
X-CSE-ConnectionGUID: 3pfRIutYSOmxwwSf0L/BYA==
X-CSE-MsgGUID: h7yYIicORLWjXb3SN6Dh9g==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6461721"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6461721"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:15:27 -0800
X-CSE-ConnectionGUID: 44tOZgUnQeergVP3jX4BzQ==
X-CSE-MsgGUID: lyAOvfAPTb2a5vopkSvtWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17377253"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:15:27 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:15:26 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:15:26 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.1) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:15:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UNL0hUvVhUgi1yBNkl+u2wdO8FfNBuOWlRcnehIJB4R12o66tw/uDEiPc3+DKaU5RQFYUZRon6UWe+ptf65NHKwEMNv2xMzCZjk0UBR/+oekYsHzjRLOLFVx3WFyf1ykr2Qu0rUbRc5afS5xT7K7KikXibM0HGcHZb+4x3kKRei/OdzYuMkW899g23X8Ii6qbYrUj26KlVtim5UNzNMLhGKETZlAqcTyFYhpY7LGsRqP1uErW7QDEKIdMzurf+qI4B807e7zDuY8wtYI7FJ3L2i/XxelPdMOEqY1O9mqKm7ZY4ktrMCySoUtOJnbLIX6GovJm2rUdmYlgizg7d96Xw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h5kvnt3EgPuHdmgl84FskpQNDfrj2vDBTs0paAPkXkA=;
 b=SDVU4+8dIk5YTczW/eySfosOrYgS01KfZWqJSsIlgRRNcp/ienjfDg4NCGBEOC3oYMrdi3QHUPWkPKI84Is2JmgMc+RMTeGKfd/oM5DWbxVSmAdgAnAYwlw4O40ttUE1Mt3HAiqNXOxdYB4XoLe0IFmI9LBMcBYWlfeCLNOVgED5SQZvinsoZBVOIaD1A8JV7x1oJLgYiLY1lnebl9b1vhZnWbW5wHve9Va2GUH1BjLDdtFe7Q1kf6Gf/rr6+6GE+5LXVNva+04ebdRd/KS+KeqikDC9zGBSXYFbJ0Ih+ANO5OWyGACQfeK3OMCMhY3WRN8JP8CrRWvggHgHZkYB+w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by IA3PR11MB455208.namprd11.prod.outlook.com (2603:10b6:208:54b::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.19; Tue, 15 Dec
 2026 21:15:24 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 21:15:24 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>, "Samala, 
 Pranay" <pranay.samala@intel.com>, "Sharma,
 Swati2" <swati2.sharma@intel.com>
Subject: RE: [PATCH v1 5/8] drm/i915/color: Copy plane color_mgmt_changed to
 joiner secondary planes
Thread-Topic: [PATCH v1 5/8] drm/i915/color: Copy plane color_mgmt_changed to
 joiner secondary planes
Thread-Index: AQHdiIoBefhpgLp740WFwqyJS4VHmbden4hg
Date: Tue, 15 Dec 2026 21:15:24 +0000
Message-ID: <BL1PR11MB5383B4A2597F2847E1BAAF44F45F2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-6-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210091340.1257377-6-chaitanya.kumar.borah@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|IA3PR11MB455208:EE_
x-ms-office365-filtering-correlation-id: a6003710-3e69-4e0b-86ce-08df5af088b4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|10067099003|11063799006|5023799004|56012099006|4143699003|261009223027099003|261022105027099003|261026140227099003|261021121427099003|261102123227099003|261028144727099003|22082099003|18002099003|38070700021;
x-microsoft-antispam-message-info: I4joi14CrpKVIkYq/f6Y2SNbHO8XITXF4MCHOwBs4Gjk/ofrSAmfz0Q/JfvbdRRtJibdCtaGSD5r5BatqXNkQsXCW1sSUnGYfRHovSEqyaunSw/6QgprmDghSvbtXKhBA++SbwSFEg79fr54fOJKN1aY8DOFfwQ6doxAvFJbgua4oP74Jiaxim5vhxCPgdOlz25EE6c6QEZT39dgKlna4lCWi/7xRS0cgjaiABBSPkL7j2rWlLu1upGwHcXgByAsfGp2OEFi1g1JGo9IHt2l2XlrJwCguBFjxYOFNs/CrkMur7YySE4gWXR+11laO4Tj5FIFl81U8yfWbDXWywMI4GyXZhla/LU/9oZ9wu7Xes/dLSWyUe+j9TVnS34VfrSh0014Ngk3c/qD9n0Ii81h4joweVOME2A1UoWtsjZLSH3aS1pG6nmjqsjYqcsf3IN4iXr4LH9kzj+BjhfH5ZtQG4tGG/eelD0jo5GL19utKA4dvuhR58FJqVG5wRY9A+sguMzkP61FHmiavj1J4PeUoSMJSykaQ5j58IN+ldm1TGVpBmDcTLC6lIqGzUmECuVE7gxAVIbBcG/58buzN074i/3JdtkoRIozfQfaGh584QVzgyHwT9nLqMZeqNkj9t8zby6W68D3tBN3cnnluO1vK07j0ePSxHIhe84EpEK1ON1Q17dUfxuQtkSmiIssfQtMS1+DTOE1xim6V90BNe30DfhBzlU8U/ieNMqF2HNA2js=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5383.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(10067099003)(11063799006)(5023799004)(56012099006)(4143699003)(261009223027099003)(261022105027099003)(261026140227099003)(261021121427099003)(261102123227099003)(261028144727099003)(22082099003)(18002099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?gWBVewvsb+MqwMEGLyi4D5Y7PczqSKxHbjggZJ6abbSFAfdSAkCUbqtGNKoG?=
 =?us-ascii?Q?VXSPB0MuVY977gclosQVpHAppVLALjTUfeEBLJkvSrn5biWEOdkpGO+dtfvg?=
 =?us-ascii?Q?MlKXI6CQzYhMKfdDO5PfEy14g0Z7UZste/ZrgWb57fYPbA2XCDuE6BWZACaQ?=
 =?us-ascii?Q?RgEl9+dojCQHIRWLybKI2dNY1VCwtf/z+5bHkG0bDedFetO/9bha4J47aPsW?=
 =?us-ascii?Q?HguD6Yi71FjpV9A9czpJicCzJvjyVG33hYO097+M8JOGLd3aAZPf1OXxhkkQ?=
 =?us-ascii?Q?hvveCkGpudpzYfvo2NmjMj+QliBHFoLsc/Dd9sbJBoEg3xta3p9bsHA2mvMX?=
 =?us-ascii?Q?IBavqiAOE9B5hNotNfctsYiGMojwhX8FA2/N/hBzG0s8y8AYM3iFNa4BJP+/?=
 =?us-ascii?Q?7xRzufMutVOAcmqVOWL932oVnjyQ14qMdKem8i36qhvWF39j3LTQDU0IYSOO?=
 =?us-ascii?Q?YoBO2bN9ctyLxKfA7C3/196kBp5LDXjirTSE3/TKyycNMNTYkNjTNMU9x3fA?=
 =?us-ascii?Q?nl0xVw5PhA2Vr/8ww804ll7YUp6+n+VakvfgJGYGITr0tVbZxha/6n1X3kwK?=
 =?us-ascii?Q?Wx4seerfJfIWax7cnwN560oxV45mEcdC4wHVTA1MbQeytDZXWpvkjdtEBWuG?=
 =?us-ascii?Q?Mr/9M9gG9GB24ii89QqPlQ+LLnbJFBynKmVIUxZE9gw2XTKvbBAzeO91uqSk?=
 =?us-ascii?Q?HpLRtw3GSXHro14LSDqjddknG4DeEgSyS2zx9O4cIR76/Gphl24G3HcEoAWf?=
 =?us-ascii?Q?R1070BrwPeZb1ZuHbwrsW9FhCC5FkcRht0jBtSdJZck9/oDJSim54a5fcN0Y?=
 =?us-ascii?Q?u32EywbkEkSXSPGvKW/LdZtd3SlcQ2YpbGl4i/D049714tx2ycY3K9KnrKyo?=
 =?us-ascii?Q?XyuuU7htAlxOlxKdF9/MVdV0SEPBRTkb290xEQknHIV3quC6vh64rblXCNrs?=
 =?us-ascii?Q?4HFb0m/o52j6wpHKSsFuJ+NO/EbVgAJFem8OZLg2nTtFq5O4/sc02iZbsenO?=
 =?us-ascii?Q?OqNo7SmI1+UATX7+5TeREp1OnNjSt9OD03cCt4WMX5HxoL0bSgRI9W2TPreq?=
 =?us-ascii?Q?XrwVK3IUM8l2kjLE9XiVDq6Z1jWay+TNelzvTqxloURKHz+qyKtMMnE4Enw7?=
 =?us-ascii?Q?Q1eBdn08chK6+AJ6eb2W2ZUHH9a5Rnthrf/vZNxiXkTjAeQ5wE3Qq2HTUtwj?=
 =?us-ascii?Q?U0wcQFjeRwKdM30EtjwCEnSZbqb30bKS15qag9DfJcYiEhMYTg4f4MtjApCR?=
 =?us-ascii?Q?WkSIwSUKD6dnIn1F+5GSLz4y7xc5hRy95p7dsBwR+AN67eN2oCYpZdSZGJNY?=
 =?us-ascii?Q?fqU8Ejpyq8OwdjxsLFed06nyqGJNMaJ70ZFdcEf4hy15dY+4II65bNXadHVS?=
 =?us-ascii?Q?rAPOuTUzm4p6UxoEBQfg0k4Uy07twY0VoX2bH0bGiNgxsjId9uJgDLWMUS36?=
 =?us-ascii?Q?eh5lWW7uVGG1ug+nJOMdW2GSEEg76JZkrvxtUkI6HeWd677nsjj1IGv1T11n?=
 =?us-ascii?Q?y4OYT07Ste/sT8j8d77gf72HgpL+6Q1JpezEL/XLqiviAypm9xY/XPBcvrcv?=
 =?us-ascii?Q?Z4u5rd8zpNxNe5mETT3g9IzWeCkiwk97jMolQctwy/kBhGfmv025gj1fTATZ?=
 =?us-ascii?Q?g7RLnV0x5yfzT6Ryk8oJhqA6TUs7HPZ4Ycwgbuw3e50e8lKzzql6S5nEEbvf?=
 =?us-ascii?Q?ni5VLl04LSVC7EkUWJ/lOFei2ieB/FP/yZ+/Vi1wzdlfsMYnFhQG3mE37mTr?=
 =?us-ascii?Q?iA/AxYPzvg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: HGE9umSDXQte1UwwBiIVS1mwTHy7ME2FGNB4nY/xUBGYPli5G7YonZQyfhrfaBxdGoLdMSkLiEs9k/tpd3PbuQkuswwoNg4uyKAnX9Rlst6k0po4T9+YDYgoPLLYzVkufS3j5Z826GNOZmYISgGA8DZPUiiMHWhNv/nNHzmOfLHLVKtHDC2pltf/S15Yvi/mHMvBRvbKjlVz+IMjsqLrLcfRUA+TLsscXOJeELOGMCwl+oBnJ1ZGL4swYoWzHotcS1eqnn2rSRkmxBNnTTcrjLN2+7xDAuWy7eIQ7QFSs/wEtxsb3sfjF2B9two29t0VNPNVqR0+3BcNUOUPicxD1Q==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a6003710-3e69-4e0b-86ce-08df5af088b4
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 21:15:24.1283 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: C9h2joAB4VZGlSBf9fkGOHuTBqGf3jBTOnUkkZnXJ5NRvOisMt+ir+0c3vjfWY/rk8InEnm+1EWAFRgL1KYy1A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB455208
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
> Subject: [PATCH v1 5/8] drm/i915/color: Copy plane color_mgmt_changed to
> joiner secondary planes
>=20
> drm_plane_state.color_mgmt_changed is set by the core on the plane usersp=
ace
> touched when COLOR_PIPELINE or one of its colorops changes.
> On joiner userspace only touches the primary pipe's planes, so the second=
ary
> pipe's planes never see the flag.
>=20
> Copy it from the primary pipe's plane, the same way the crtc flag is copi=
ed to the
> joiner secondary crtc.
>=20
> Nothing uses the flag yet, so there is no functional change.

Nothing additional to add on what Gill already mentioned, with those addres=
sed this is
Reviewed-by: Uma Shankar <uma.shankar@intel.com>

> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_plane.c | 3 +++
>  1 file changed, 3 insertions(+)
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c
> b/drivers/gpu/drm/i915/display/intel_plane.c
> index 8fe51418e107..7ac0146fd0f6 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> @@ -1007,6 +1007,9 @@ static int plane_atomic_check(struct
> intel_atomic_state *state,
>  					  new_primary_crtc_plane_state,
>  					  crtc);
>=20
> +	new_plane_state->uapi.color_mgmt_changed =3D
> +		new_primary_crtc_plane_state->uapi.color_mgmt_changed;
> +
>  	new_plane_state->uapi.visible =3D false;
>  	if (!new_crtc_state)
>  		return 0;
> --
> 2.50.1

