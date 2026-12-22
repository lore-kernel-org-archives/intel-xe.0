Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 369D1606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 05:37:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y4D7WDYf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F38AE10E6C8;
	Tue, 22 Dec 2026 05:37:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4029D10E6C8
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 05:37:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797917828; x=1829453828;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=bPUUtwheSQRVlBoe5xb8hd2905NvV1SXtPoNGSImfsg=;
 b=Y4D7WDYflI8WGNcwn0TxJmmMVh+GmbY4mHcXxjI2sSNwOySVIkeIiDN6
 4IBoZTyy7iHJ8vRDRvRKH/vaEiy/q9UyUW0oUxD2RyZc/rt5YYO9OeGwM
 oSpWgJsCc/Kf3Fy/HdIXmNQpYFD3CbdP3XxuZ9yr0JD/PEyUR3DZlasGZ
 LaU9cjkdSXk9yl/jhSKR1dcPhPhE6mDornLUrgNO/CZlWn2Al3AnFodD+
 Cjy3jHXlGgUCdH0LxcCE2cxZfduvdZITuUwZIAGDzx/EqPWGxrX/jUdCj
 7tEF//fmCWJRvrTIytDu0AoO+1WhOT3BGONBlCQcM2PP3+f4ZhBWc0WDN g==;
X-CSE-ConnectionGUID: Xf0Llfu7QG6EQkVJ7MC+UA==
X-CSE-MsgGUID: Po5rBPT5Se+oCDYBcZVxaQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6916988"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6916988"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:37:07 -0800
X-CSE-ConnectionGUID: YiGybXWNSli+Y+8QB5ml+w==
X-CSE-MsgGUID: nAFPf4yjRVmxUFhV2UeRag==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18845164"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:37:06 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:28:30 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 21:28:30 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.20) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:28:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OQ/8orA797HK6iXhK9pmjQsqGZzExF927EJK6JLpGZV0KtViw/db8Zm5B+vousry4r/jPLSxURzWusN854CU1cANmcMGNpFCaaP61DBw3SwLJsuWW2FtDNBcOuSzbTc4DKh8YlCldqjGx8gt2VOJi7DmfUCiAVPYQsJXpRlmuPA33REFeKfiJdqbhv9HZzLnAD9og+V2EtD/VANDCVr3P3oZAPKFbODnWjk5bpFnIQp0R/LzQpSHEwa0aGc41Azxkxx1zuzb7lBBoOAztrLU58OPuuMuCc8OFNlUQg8VSHA754KPnDzJ3dihZuF7WqqX3ENc0wYqvxF+zKn/2o2z5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bPUUtwheSQRVlBoe5xb8hd2905NvV1SXtPoNGSImfsg=;
 b=tA4e+Sxtea10xcgkumGXl6i/LhZJXyrhvAh5n0zt9vmwPPTIUEdc11oyQI+fPTE5rbxPveSAOyc6dqDTnevtpqg38hCsKDsxSLO+8bZ+hax5IBzZVtjOupbW930uCDaB0/omEI1h0EZqZkwAop0l3yC/sLM0jLFDii7aQnjs3MZ5/750pRCXx+uEkSNDPQQ+G/pgDZdzJrNQT1/D939UOG5ya63HMUY0c+3O5+cd1WMwGRMa0+e8GcCO8RHClkx4NsiayBM+DbtPUMHVS6HO2RLcL9+thsvNxSZQRkRRHa183BjCLxPQSd245iETgw5VqjFKbA2I2DhCVtAwU4QIFQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ5PPF33E90C8BE.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::81f) by PH0PR11MB9750.namprd11.prod.outlook.com
 (2603:10b6:510:397::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 05:28:22 +0000
Received: from SJ5PPF33E90C8BE.namprd11.prod.outlook.com
 ([fe80::f97a:f4fe:aa0b:96cd]) by SJ5PPF33E90C8BE.namprd11.prod.outlook.com
 ([fe80::f97a:f4fe:aa0b:96cd%7]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 05:28:22 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v4 05/13] drm/xe/vf: Document that page offlining configfs
 is ignored
Thread-Topic: [PATCH v4 05/13] drm/xe/vf: Document that page offlining
 configfs is ignored
Thread-Index: AQHdkYgo2isu/YEn0kmrDWY3oHCis7dohvRQ
Date: Tue, 22 Dec 2026 05:28:22 +0000
Message-ID: <SJ5PPF33E90C8BE576A508FA498038A4CED8158A@SJ5PPF33E90C8BE.namprd11.prod.outlook.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-6-lukasz.laguna@intel.com>
In-Reply-To: <20261221201453.691515-6-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ5PPF33E90C8BE:EE_|PH0PR11MB9750:EE_
x-ms-office365-filtering-correlation-id: e22bcc8d-e950-40ea-735a-08df5fec6537
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|23010399003|376014|38070700021|18002099003|22082099003|261009223027099003|10067099003|261021123027099003|261021121427099003|261102123227099003|261026121527099003|261022075727099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: HvItOI8uet2Sqv8VLZzNdIQyVtIG01dWGP4NG+atv3PgrnFFENiLucytqo2Yr3XDFzqrNyedjD/pGtSxpyeBlRYqTDNYLO25FVBzvTUHDeNvzalnoVNvM0Q/TFTZBF7gyOTkimj2PNfUdVXNxAJ5MHLxUPmRLKd+a81RaH4i+xpPlgtevsVBmICm0rYtu5JwbMuF/dsDWp+4fHbCP+KpPujkT8Bml47RDH3u4YP7dE3n98MjVyjmIgxgmFTSgW7VRykvshNBeHmCuQWLInKS9fb1DBTUyvNyo2ddoK/PK4cEJgJxy/z40KmhR5Yc4j1tfh+4somGMQiErOwD0qgBzQa5AAQ0T7cdlfXz1gffLj1plpRdkRCLMWsgWp8oyOUmrLKENVffrclJDiT91/kds2PoMtwD7IMfut4FvDHJmmDGiAoSevDAZyzWQXy6M+FkI0L2y7kqyo4H65NAXVRk8doXO/5HkfpHP0KvqveJJbsejm4JmMvWunSSH+ZcX45WwSEQNgwlOY+Np8MiFkQKt1MaYTxFD/hCGDcB3iezDdYKvgff44qWXLewgPG6R22bxD9HO6WpT48oT8lp9zVZViFGplInP9FcMy4g9SHPI2sctSGnR4amjnMrvoR8DAT/y5bpxpynguCbWwkcquMuVHFap5Bvc8TTbzChNAlGRxF7Ombn3S5ZXCerU5wqxDZwlz2IM67A+taLP/0vby4xRqsvqSJzkP0X4wInQfoxqzU=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ5PPF33E90C8BE.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(23010399003)(376014)(38070700021)(18002099003)(22082099003)(261009223027099003)(10067099003)(261021123027099003)(261021121427099003)(261102123227099003)(261026121527099003)(261022075727099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?PAbYCtLOjgI5PMdNcjV+6AmMf08c6axEGIRRVBbYIXCmzYz7I/JcuohXmO//?=
 =?us-ascii?Q?kn/kPGOGTny7brVAGGQ7gDWNVnogs4cbnZMmqaAnls31mSXRlip0PzFCuy4k?=
 =?us-ascii?Q?dH38dgdyMkKgAJtRTLGVvXk9B7+qZukXfj+/CS/mdMjs5S+3Ji03InyxCJ4v?=
 =?us-ascii?Q?MjppzTlzh/RcGlqrg3ArpdoOaTZOggIT2Tk0mkCPa8f553yJQmHd3bIWRC6F?=
 =?us-ascii?Q?BnbGw5avYnHPfli/mR/zJHIevrxmWvUJ2ednoi+F6PkZ2NbwtWQA/88iFXrj?=
 =?us-ascii?Q?IqjNa2CVIi77PxsR2Dlhz1FO6NMHPFvS3p5qToAoMATrMGEAlODG8nqruvXO?=
 =?us-ascii?Q?mj7FjMlb0HQfD/go2g0moCgia6pVtjxupgJkOE92oJHj6yABFGSgo9EKLVj3?=
 =?us-ascii?Q?d1QUHSTQlFurbKgqL3tTNxyZBvofvPqyc5UTb/oHVSs6LFFmkdyH7KI/d78z?=
 =?us-ascii?Q?JCBOqo2/+DIVfCB+14zCIp81oJf/gDgIsjb7cJasHJgWMDnGKH5SWeDcUREs?=
 =?us-ascii?Q?GLDuKYeFHw1j8u3BaiLj2YL5uvSEIKoKCrsVIK1bFxJv/pxp7O4VjfyFcPvR?=
 =?us-ascii?Q?5d5cpN9QPhjpUAihZXyDI0Lxs9vrBEdvTtzsc6zyKNUx4JcfMBbkJJY8z5c+?=
 =?us-ascii?Q?a46RVskzRGk0AX4zuHnp6L0Rmj3ESaKJIfgfLfsqt4OkOscSDQnWRoL+VdI3?=
 =?us-ascii?Q?tP/C3vZcU2pb+5PP8Tvvii0ep5xxt8ZjFYk8xfyCPmKR7liK60PFxUfMR8t4?=
 =?us-ascii?Q?F8+L85GAAPeN2AJJ85WqL1AcQ1pzSSKgPkNDM+qTKwawR0tEV6ETF6EzPZnV?=
 =?us-ascii?Q?/7O41YcmxnRIViBADNCXtOn3xKP31Gq5Qs4Axw1M3iV+3oi9zukFJWvoYs1b?=
 =?us-ascii?Q?S4s0VGSduJKa57YAkm38X68BCCdqbivUPb2ZML2U4xCSCqYiEI9c65xO+XUU?=
 =?us-ascii?Q?TIT9uEIu/61RzUoSgxTmUoGjmj9gSnnahQD0vhZN9k6i2RcuQ/V+WPPSzkeW?=
 =?us-ascii?Q?baDQah8W2FAOYhLY4Ef3gLy2YCH/ZgS5pFKJy6pxU7N58bABQ3QAbpWzHx7I?=
 =?us-ascii?Q?99SAVLdieXOy74uqSuHB+otTKg/4QfslATWe9KVnHbWaZbOm743AfB3b8FRE?=
 =?us-ascii?Q?r451O0tVhHE05nE96XiAx4/IzKD1lybEks+ZhRjSS8BDSSRHsHYJnH93I3CB?=
 =?us-ascii?Q?paxma6QuX8PpFqrrbW5e2sqim4gGbOXePOvYKcSlgDWyyv6h6bv65ui0eJ2A?=
 =?us-ascii?Q?jw0TQgGeLssam3I8Fh5AlTU9qiClKbqbpOp/K3YCoDyB67/Hxi2vD6/ApAp0?=
 =?us-ascii?Q?Xp4uTcgkaDGVP2tbE46cF6ZykFYQ0xioQSQlTROm6/ajiRfzTFYd63q645dI?=
 =?us-ascii?Q?wiW1KmJj1OuDq6GnZw0D/RkQjcThaLPuDqoBcidi+6UuZ/yILnf49jczWDlN?=
 =?us-ascii?Q?/f4MB4v0q7+omYKTzeMP66Ak18gnF/5iF4MgmVZesd7CjPypAsUoLbErJAPi?=
 =?us-ascii?Q?iohDuALxgSP/6y1eU+ph6pkLMW6yQVSNbfxBPj4nRXZk3bC2AWFp8EDEtP1h?=
 =?us-ascii?Q?iNcXK6sgu0B7NeDPRzr3U+7WQ79BCQOmnoI8C5nkU/jnJKljIXBdEyd1vvAu?=
 =?us-ascii?Q?ZtvUzgm/pFD6TpgtpG0BLY3QAYRQGlyKEvXc5ZOb6zZ6sbf24q5ffW2IYBCC?=
 =?us-ascii?Q?oYp5H1gtmY8ycAlcVmpXJ511m3s8Rfxb2XZomQhFddTF78AAHq0mYGGnnAkM?=
 =?us-ascii?Q?3U0ViDA1cA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Ts1CQzwUibMTnt9/wTWO6uPJaBlnLYHa6F7Nec5aF2iL0u7oNf9WyemgSrqhWnj+06rPy/2xauqmpQxDePXLZhlHI20lQGTGZUzx3Vi7cN8mIdXZCmuJHlqMNgOKJT0q3H6nSOrHuiiv2JD2s/xJT4bfLe9ATnkx7M91MAvobnY3NOyx59RfehsGcLCnQvDdOXV19Z2kvywgAfXJN4OQioMWe4K2J9UKKULkYc1Ujm34Z0Y/lipZVF9rrg9vEQG22KjuzIbLQSJ52o3/WB2ilP2JyPsE7glGEffcBpczRs8NqyK839m8ksdLgwZLC7iw003ewXInsce5gqurnhoi9A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ5PPF33E90C8BE.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e22bcc8d-e950-40ea-735a-08df5fec6537
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 05:28:22.4379 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9RNy/q6JxjNswZByFNIsuEnvbbWkQfXH5rjcRm2F6D3fysvoXDogO113CpERBBt6GASiOBscMm8Pfcd3EyjX4ikedf9cuOgJUblNnJqeQK8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB9750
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



> -----Original Message-----
> From: Laguna, Lukasz <lukasz.laguna@intel.com>
> Sent: 22 December 2026 01:45
> To: intel-xe@lists.freedesktop.org
> Cc: Piorkowski, Piotr <piotr.piorkowski@intel.com>; Upadhyay, Tejas
> <tejas.upadhyay@intel.com>; Laguna, Lukasz <lukasz.laguna@intel.com>
> Subject: [PATCH v4 05/13] drm/xe/vf: Document that page offlining configf=
s is
> ignored
>=20
> On VFs, page offlining is controlled by the PF, which tracks the bad page=
s and
> reports them to the VF. The enable_vram_page_offline and
> bad_page_decay_secs configfs attributes are ignored there, but configfs c=
an't
> reliably hide them for VFs, as a VF assigned to a VM can't be identified =
before
> probe.
>=20
> Document that these attributes are ignored on VFs. Resolve the page offli=
ning
> policy in a single helper at the beginning of RAS init, so it no longer d=
epends on
> the has_sysctrl early return, and log there that the configfs policy is i=
gnored on
> VFs.
>=20
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v4: Resolve the page offlining policy at the RAS init (Piotr)
> ---
>  drivers/gpu/drm/xe/xe_configfs.c |  6 ++++--
>  drivers/gpu/drm/xe/xe_ras.c      | 28 ++++++++++++++++++++--------
>  2 files changed, 24 insertions(+), 10 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_configfs.c
> b/drivers/gpu/drm/xe/xe_configfs.c
> index 3a05e1cd9dda..f2267eb1a9b7 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c
> @@ -163,7 +163,8 @@
>   *
>   *      # echo 0 >
> /sys/kernel/config/xe/0000:03:00.0/enable_vram_page_offline
>   *
> - * This attribute can only be set on CRI before binding to the device.
> + * This attribute can only be set on CRI before binding to the device.
> + It is
> + * ignored on VFs, where page offlining is controlled by the PF.
>   *
>   * Bad page decay:
>   * ---------------
> @@ -174,7 +175,8 @@
>   *
>   *      # echo 3600 >
> /sys/kernel/config/xe/0000:03:00.0/bad_page_decay_secs
>   *
> - * This attribute can only be set on CRI before binding to the device.
> + * This attribute can only be set on CRI before binding to the device.
> + It is
> + * ignored on VFs, where page offlining is controlled by the PF.
>   *
>   * Allowed engines:
>   * ----------------
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c in=
dex
> b759fb11de6d..10fa6c464e39 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -19,6 +19,8 @@
>  #include "xe_pm.h"
>  #include "xe_printk.h"
>  #include "xe_ras.h"
> +#include "xe_sriov.h"
> +#include "xe_sriov_printk.h"
>  #include "xe_survivability_mode.h"
>  #include "xe_sysctrl.h"
>  #include "xe_sysctrl_event_types.h"
> @@ -1557,6 +1559,23 @@ void xe_ras_set_aer_internal_error(struct
> xe_device *xe)
>  	xe->ras.state.aer_internal_error =3D true;  }
>=20
> +static bool resolve_enable_vram_page_offline(struct xe_device *xe) {
> +	/*
> +	 * TODO: Replace with xe->info.has_vram_page_offline once the
> feature flag is
> +	 * plumbed through device info.
> +	 */
> +	if (xe->info.platform !=3D XE_CRESCENTISLAND)
> +		return false;
> +
> +	if (IS_SRIOV_VF(xe)) {
> +		xe_sriov_dbg(xe, "page offlining is controlled by the PF,
> configfs policy is ignored\n");
> +		return true;
> +	}
> +
> +	return
> +xe_configfs_get_enable_vram_page_offline(to_pci_dev(xe->drm.dev));
> +}
> +
>  /**
>   * xe_ras_init - Initialize Xe RAS
>   * @xe: xe device instance
> @@ -1570,20 +1589,13 @@ int xe_ras_init(struct xe_device *xe)
>  	struct xe_ras_state *state =3D &xe->ras.state;
>  	int ret;
>=20
> -	state->enable_vram_page_offline =3D true;
> +	state->enable_vram_page_offline =3D
> +resolve_enable_vram_page_offline(xe);

Please move this below has_sysctl, earlier we had same CRI check, but RAS p=
refers this way. Also defaulting true was wrong thing to do introduced by c=
ommit a6276b686dd3607638d8d24049253ff62def784d
Author: Stuart Summers <stuart.summers@intel.com>=20

With moving it,=20
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

Tejas
>=20
>  	xe_drm_ras_init(xe);
>=20
>  	if (!xe->info.has_sysctrl)
>  		return 0;
>=20
> -	/*
> -	 * TODO: Replace with xe->info.has_vram_page_offline once the
> feature flag is
> -	 * plumbed through device info.
> -	 */
> -	xe->ras.state.enable_vram_page_offline =3D
> -		xe_configfs_get_enable_vram_page_offline(to_pci_dev(xe-
> >drm.dev));
> -
>  	if (IS_ENABLED(CONFIG_PCIEAER))
>  		ras_usp_aer_init(xe);
>=20
> --
> 2.43.0

