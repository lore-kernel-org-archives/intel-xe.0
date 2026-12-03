Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 08B8B606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:58:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ghfTiEEh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C47D610E192;
	Thu,  3 Dec 2026 21:58:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 42EA610E192
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 21:57:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796335076; x=1827871076;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2AiF1QTRU+oXY/se2HwqIsLAlKiWzQ0JTscmJF5fzUY=;
 b=ghfTiEEhQBR18gDy0DRM2Jwt7N/VT+B94s4p5D8UJ3KGdhpu5b9JqCOg
 n1ylpM5H4UZnHM1Dz0ZivvMnWTJRpxoPnRNTGnQVIsyxlS6gQKm0HqUYu
 EZdsoboWK591VzpPv+B9ylKbpOGgGtMYJaoG1oFzgmdOucYdcKrLsX4ZT
 QHSosn16Yqb4xfEHEKfky1/SFzKushay3vD0fiqeP6TibyiVHAnKgM84/
 wo15RZr5SZDxaOdIVNiW/jQlthbhXVrZjJAzkIj6DpoBQgprE4umwvW4u
 NH/it+jCe7mA2Qh31bhRmj0QxKVmkT4MEobTGVanzjdaTbXCDiwV4Sygk w==;
X-CSE-ConnectionGUID: W9Rj8RI2QYWf852uNayCyQ==
X-CSE-MsgGUID: BUT5ZMJtRJWS7z9Tf/5BKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5226836"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5226836"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:57:52 -0800
X-CSE-ConnectionGUID: CXsid6NVTsKfGyjYm3icIw==
X-CSE-MsgGUID: h0ZAC9cvSL6Nm69AuMfrDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14110006"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:57:52 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:57:51 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:57:51 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.67)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:57:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ljn0m8uMybRHeXTlI2nKJqRV8IeenHI+vufUUlFGxNeAlOLQ2ZycDbyySyFEsiSj6XYru4MMV7NDfVXGDg5rNvV5zouprt1Yhw8Rrp2cOAgzL3q3N1zc245R+NIksxZ2AWaRA7yl9q1YG53BwBm4lOBxJMtUK6sF/Z18DBpjqI4JwIYpGusLqcug9af1EtO9IYakWIoj8QCTJ0iE9gjHLryTqCPlHNDgtcrpZhdjtVCZuNC739mytl+5UaV9yZl3uZYornjBrUyeRpVH7UgVIPShI0MWKbyBJ8xj528VYl+0MgCA6ZvvCauCxcDTsjtXF+kp6eesWqdbGFCkz6hrLA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2AiF1QTRU+oXY/se2HwqIsLAlKiWzQ0JTscmJF5fzUY=;
 b=u8TL5HwcD4GOI6Ue+xoYeRYsSihdWbOc6GdyIm+o9/R1YZTvx1mr0GBodkCL68HEzqtbiWorF1X5yIGLJklGDpID47sIlnyLsryI6Qq40ToIC2+tb7ZVfKEdCefRri93sAdBaBir/x+mXVa0+J5n4plJlxPt5r/uysVLmLWL5/4duW2z1di3/C+uf5Y3JySaPIIIBFShvp6kXWXwxuN8XBXZ6FZAM2Ibm8dR+4D1TZbA8fKTMPZN+i9sLzGFb3zr/ENQV5MVx/7cRqE1gA08MLbHVswQ+Zxs7/lMVoTNg72gTJWUFwC+TxDtu2SKurYG6IwXnD2GNgAdkWiGV75edg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by MW4PR11MB7078.namprd11.prod.outlook.com
 (2603:10b6:303:219::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 21:57:45 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:57:43 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Gupta, Anshuman" <anshuman.gupta@intel.com>, "Poosa, Karthik"
 <karthik.poosa@intel.com>
Subject: RE: [PATCH 03/15] drm/xe/hwmon: Use xe_pmt_read() for the PMT
 telemetry
Thread-Topic: [PATCH 03/15] drm/xe/hwmon: Use xe_pmt_read() for the PMT
 telemetry
Thread-Index: AQHdg2JUffI6ee1pPEafr3bNf5X8MLdL25Hw
Date: Thu, 3 Dec 2026 21:57:43 +0000
Message-ID: <CH3PR11MB046149C487FC41AA93629CB25FC14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-20-rodrigo.vivi@intel.com>
In-Reply-To: <20261203201003.2301159-20-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|MW4PR11MB7078:EE_
x-ms-office365-filtering-correlation-id: 75614f27-b68f-402f-7eff-08df5188755a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|18002099003|22082099003|38070700021|10067099003|56012099006|261022105027099003|261021121427099003|261028144727099003|261102123227099003|261021123027099003|261022115727099003|261026140227099003|261009223027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: eCfMCR5/+Mr+FiKpeIfutGF3bQnm5i/zuD55IVf4AN8ZB3SGJM6A4USog48wCL0H9SEKhYfYlPLzFxkDn6XZ+os5n86GUtM3vTMOLun686BzSBy1xod7nDoPO5yzNu1RGiuTQtwIjv5CN7JJ/V9beJbao6W5FjBHrK9h8q/P59u+pRxbtdqSoCfns4Cb+3i5NOUNaFqKDbEs9VsuIrGWqdcikzLRZ0bJZkmr1KRMf1VxpjvEhayaPAxt3eYTVrzmCxNrIvwMLKEBP+BBgiFw8CBqngA44wGvTCA38qbzBoYQnZZi3zKismGn6Hr8RWLugtdwla5y5Q7yAJ4nZrN51O0IymB2HnzuYHPSMOQBW+L+usuC8j3JSArpD0O3GqAmW45bpTYX3BvtU2Hs4xp9+944ZHq88PcTxPqBZ1lIyAaBjvsQqqJrwxdnbwn14OUthN3l6GI8aXOIYEeUzbkU0bkwSAWIprjjePX3gqdQbB1I5viPQol60VJdQjHwV9JQemsVVI8ce2s4HuMXWwsDuDLVlZIXgtg73jCDhljUOh98F0qRQU5N1nbkNmHQxjv4w0pznL2HHBLinTvTbOtbqUDpoFRfIDLLYGE3wH7EYI7vFNc99I4P5c1OmBJP4LZU0IuVxZu2ZPtX0yTkMN2L19afrLsXxJDDHtSQRWqqn8IwigBolHPP1LDsxiuJOyKmKWlSMOreDjeHxY7AyIj/oyZpHUUxrdrUNW2bhRTIGK0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261022105027099003)(261021121427099003)(261028144727099003)(261102123227099003)(261021123027099003)(261022115727099003)(261026140227099003)(261009223027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?pqrLwSjFsMm+sSf+F1oBbcBuuNvr5f1eoB5PvUF8A76Ke7RGUZWDB9ZhqiX/?=
 =?us-ascii?Q?mP6ZeyAyel7vV3mFsDIny+ROQXuyLEdI60zVyr1sVbWpfxQdWVexA2eb5IM7?=
 =?us-ascii?Q?qIz5O0h/t3Mu8CjeKOiPswfRisQqYd4gxTrnP5vKCdGygBxeUQRg8Xw/fSud?=
 =?us-ascii?Q?Vf4NOyXx2ww0nJKY1u3LJwadS7dP5GTyxyZuwxJRpU6dDxU50PnG21F/Sbm7?=
 =?us-ascii?Q?JPWJ7Gq02ZlwMnq/Q04cI37H8RthU9EN9hthxqaafCR1UQHhqEfM7+RLFf7N?=
 =?us-ascii?Q?gGdCYtEYzRnhD0dfI8qA9HShroo1DDKj2izHvT+MecbUG25fZ3dIX3JZqrQ5?=
 =?us-ascii?Q?Y2km7zocx8icsUMtuYz5IMrUmrZLPbNKIXGDD4SUheCDozWAThDcS/Ly37vU?=
 =?us-ascii?Q?UrXmexupD/7fPvywgUWzt+TyOBLvTag203ss5HvM5+tYF4v5SKYITzoX/Hvv?=
 =?us-ascii?Q?HjJm5S9Ojcw19IQG0m9X7lZu56ApHPupQSN9jjLtDTIIofgSNPoKRy5z7CSY?=
 =?us-ascii?Q?qYhl+vjnixybK70Sj42Psaxv4lhfQMcHH/VRLfjZkYQPapPuuTKxZn5OGn3M?=
 =?us-ascii?Q?RVaTrTFuHiudkLXYah6cD4FBYeQyFBBlsgaDJZkVmwzsqwFGrHxAVLV7uu1H?=
 =?us-ascii?Q?y1ZruQezMmBfxhcFohbnFtY2EW3x0EAwvDYrCO6aO/SIpsq/7Lnqrhr5nHpz?=
 =?us-ascii?Q?FBA4Pk9LF/HDSO1XD5qrN92/q4gGmgvhvYXKn0Q3ADIytGr6kiwfSFRx9CnO?=
 =?us-ascii?Q?Gu3NFfH1wxaIosSqQjfeBH//t0I8O+170nZH4T0axl8J2m49+YQUarXGYZd/?=
 =?us-ascii?Q?ruCzcFyQtq6G6qakhXBwQ3wHvDifUew+311si3vgndbgxN6HExU1KZYAWppI?=
 =?us-ascii?Q?DtZwW6MZcImh3Qrfc4syndjmXIugcWL0+rMB6+sgbqDcRFdx8MAZHtz8Zpwv?=
 =?us-ascii?Q?XE4eg+t2CLW1M8eh/b4Z+MMaBwcmTFSOvON0W3qGf9M1tzI61i/X809JdKpw?=
 =?us-ascii?Q?ChGUFTBIgTYtFxHM1KnWVIwJXIun4MZaAnnGU9eJaUP9RnXUiq8KpP0QzvQ9?=
 =?us-ascii?Q?fMKr92JwRI3XqPAoAhz8bvXBt/hYlGSPfELTevutVv3GNwTtZnPH0k1UUhFz?=
 =?us-ascii?Q?xUacjWdSxYCHV7HlBBW6DjKVamEm0oCEyCZDFql6AzB/UyBzIwO+U8HLxZ0p?=
 =?us-ascii?Q?xecxbf3dLOil5kKcBMDYXoAJLtafAxbGtyim8mC/DhkMNnBxCBahuY1+jgMf?=
 =?us-ascii?Q?O1MiOrYKRszvA4PNxlKEwq11vzc7nyBsF39+zF3yrV2idGohIOUiK/JAHfb7?=
 =?us-ascii?Q?PYN6TiqNiHGEkhKkQK9b24zp3xr05cHLtF+Hcdt34Ld9oeno2krv8Mljuc6L?=
 =?us-ascii?Q?gSVPnxRnUNJR7AqLMPn2rPCKLjwRz2+lnJZvximCyEbipqLCTjWVYWWmXJoo?=
 =?us-ascii?Q?DNgIRXPA7n2Vb8Wn5yq4XBfAuRLnOCP+sNMFdXcMxkb+UGU27sBK3/ptVHgu?=
 =?us-ascii?Q?KNkRONheTOCkP7rxSFG5oDqtMNR5ecoGUVn48GIi40CF0MofNgmKz/0M06+S?=
 =?us-ascii?Q?QaryiKy/yefIA98bxpjzgK+TU1Nrhy024aL5DS7GNuGCETHMK7pOf11/caRn?=
 =?us-ascii?Q?BPWFM4ByLUTtNvpOekMsUKhf3CGqpzsGJoypUdGO/7V3sKk8jaPdbNvAUha8?=
 =?us-ascii?Q?5r5H1cPk7N9kvl3DDS/UOQpOZnrPsDo7ItaEKbiex0j6bxV5RxzGQe8wwNhh?=
 =?us-ascii?Q?Q63xjffEcQ=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: e1nhKtFELORPiI0zx3WPEFIrAkFv6P9MqCWlyGomgh3lGiDu/bpawvs5iEeBxQl7Hx5RoKZJlbkbXvsRmoK4snQst1201u+3HtSamn8UeauvFReiQDvIhGXhPp72rpzV9PHY4wAyvpeA3f2HZfOWaAakCGGVjAKVMCMhsNJnR+kdZiD/yD6AoUTJgtblD2ydv3Ev3waAnLVMN6F+jlraf3/o7UmyuD2ThTja4cQeVz/0ZoFKGjKATteD6eD1BprKP0yz0agz5x/c3yx7ZkvbYiQmfuT3wYWkrDOW9WnOVZehm1qX9bZFBV0V2YLZl9ZTBqLijemH8a1o1FSI9pd0Eg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 75614f27-b68f-402f-7eff-08df5188755a
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:57:43.5779 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 0jrs9TewzvSnCLK6YUW98xuDjz+1W39Aa7zCgjwka7m/kEZxb5EMuvq36KuAVGoqnFjUG5zGuFcB7ivpUDyhdWRJLvF8BV5IvqcJMg6Fwzo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7078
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



>-----Original Message-----
>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Sent: Thursday, December 3, 2026 3:10 PM
>To: intel-xe@lists.freedesktop.org
>Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>; Ruhl, Michael J <michael.j.ruhl@intel.com>; Viv=
i,
>Rodrigo <rodrigo.vivi@intel.com>
>Subject: [PATCH 03/15] drm/xe/hwmon: Use xe_pmt_read() for the PMT
>telemetry
>
>Read the BMG energy and fan PWM from the PUNIT telemetry with
>xe_pmt_read(), instead of getting the GUID first with
>xe_vsec_get_guid() and then calling xe_pmt_telem_read().
>
>No functional change.
>
>Cc: Karthik Poosa <karthik.poosa@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_hwmon.c | 23 +++++------------------
> 1 file changed, 5 insertions(+), 18 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_hwmon.c
>b/drivers/gpu/drm/xe/xe_hwmon.c
>index 152699801e05..e7406337e39e 100644
>--- a/drivers/gpu/drm/xe/xe_hwmon.c
>+++ b/drivers/gpu/drm/xe/xe_hwmon.c
>@@ -805,16 +805,9 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon,
>int channel, long *energy)
>
> 	if (hwmon->xe->info.platform =3D=3D XE_BATTLEMAGE) {
> 		u64 pmt_val;
>-		u32 guid;
>
>-		ret =3D xe_vsec_get_guid(hwmon->xe, &guid);
>-		if (ret) {
>-			drm_warn(&hwmon->xe->drm, "PMT device is not
>available: %d\n", ret);
>-			*energy =3D 0;
>-			return ret;
>-		}
>-		ret =3D xe_pmt_telem_read(hwmon->xe->drm.dev, guid,
>-					&pmt_val,
>BMG_ENERGY_STATUS_PMT_OFFSET,	sizeof(pmt_val));
>+		ret =3D xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0,
>BMG_ENERGY_STATUS_PMT_OFFSET,
>+				  &pmt_val, sizeof(pmt_val));
> 		if (ret !=3D sizeof(pmt_val)) {
> 			drm_warn(&hwmon->xe->drm, "energy read from pmt
>failed, ret %d\n", ret);
> 			*energy =3D 0;
>@@ -2633,7 +2626,7 @@ static int xe_hwmon_get_active_table_pwm(struct
>xe_hwmon *hwmon, int channel, lo
> static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int
>channel, long *val)
> {
> 	u64 pmt_val;
>-	u32 guid, pwm;
>+	u32 pwm;
> 	int ret;
>
> 	lockdep_assert_held(&hwmon->hwmon_lock);
>@@ -2641,14 +2634,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct
>xe_hwmon *hwmon, int channel, long *
> 	if (hwmon->xe->info.platform !=3D XE_BATTLEMAGE)
> 		return -EOPNOTSUPP;
>
>-	ret =3D xe_vsec_get_guid(hwmon->xe, &guid);
>-	if (ret) {
>-		xe_warn(hwmon->xe, "failed to read pwm, PMT unavailable:
>%d\n", ret);
>-		return ret;
>-	}
>-
>-	ret =3D xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
>-				BMG_FAN_PWM_PMT_OFFSET, sizeof(pmt_val));

>+	ret =3D xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_FAN_PWM_PMT_OFFSET,
>+			  &pmt_val, sizeof(pmt_val));

Is this BMG only, or is the same for CRI?

M

> 	if (ret !=3D sizeof(pmt_val)) {
> 		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
> 		return ret < 0 ? ret : -EIO;
>--
>2.56.0

