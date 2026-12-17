Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4ED4D606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 09:07:16 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WsC4NXmi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 104A910E9A8;
	Thu, 17 Dec 2026 09:07:11 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DF8A10E9A8
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 09:07:04 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797498425; x=1829034425;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=FGmTtZop5MRAw4QHUxtcngFsDfebdf+aGCJG5Tq/mP4=;
 b=WsC4NXmi4gL55hjKtLl+scHUwMcm7XunEAzZC/hzVP2W3YFeEF+zfZ88
 E71Ty44sby8x3aG6aIqWpTu4hy78bRDp4CXOisUNqyrLSn8nxmV2MBltP
 69vDS/HgPFBd9lHqrX4vpH4v3mM0fNSfqVK4fu+Ag6Jw/VS5dRVQaoild
 ofFIu4zFJ5e4MubhbIHcPOA7xXTrh9sOi58PjplbW2Cs71hYIrMI7JukA
 iHxIsi3+2Un+do6SjfaJhi13eMHH30hU1eo9tS0pxybyMIuVjTqFtW/Eh
 lteB0Hdiuj61lNwRckpzUgu+WwmeFp3XJlGHgQWy4jTXBwmPq/IonLxac g==;
X-CSE-ConnectionGUID: dOua3sMfRCSIwiLMJ9mFmQ==
X-CSE-MsgGUID: I+VRrrEOTPmQlfaaF9u93A==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6586042"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6586042"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 01:07:04 -0800
X-CSE-ConnectionGUID: uxYwVm3YRMOpqNhpKOd6bg==
X-CSE-MsgGUID: mUOQPyM+R9GB1FMHuKhKEA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17368949"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 01:07:03 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 01:07:03 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 01:07:03 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.55) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 01:07:03 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=At8UMKE+ppvic5ALFIjciIwWYp68FRS1PgiHH4o5J+m7+jT2h8URHqHfacwfda6Adplgp10KybkCGvA0WptFBDfHz95yHx6Qtqzvpp3a2DcXDl4yrvJBr+Tc7emllRzJXI++mc1PItQbe85dc9UVu3CpFOMpsFsRdjLAhwNYDqvhsO0v3ts35urIko4colNtjhsmKF+1LAJW+uUEinPIJGB5gP1+nPi8abU8qzvpfbvCzPKhQrhMhJPWIlNzGA0iVSk0DAFAfJFBArACD6O+yXZdbKPwWCNzzW8RPyjG9lU65OU0Iz734VigdcSRI1TrkNUC4DbklR1RmmFfW45ffw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=FGmTtZop5MRAw4QHUxtcngFsDfebdf+aGCJG5Tq/mP4=;
 b=gfvwatALfrNYNLYM+EdNXgm0zpsO/xrsIWYYUeAnBoIxmnkqARTivWGBzVDM1uTmnk/mPTdFujWNRgXq6DHHsS1U486zGln8pbRwc5g2Uj6kjYxxfj3SdHrHen4H/9kraAGG6zB5qFfvIaie7cOPc7RScI67U2TWGbcbNYgOS8JEj+rtQZvFZpAMfGA2tVT7OWxZ/BkWVHoRoSJqEfqLsVmsynhMuGYEXSF1YSdHPJaqpacrm+1EhjjMvBIykQ6j1FqMu5qaDIBDW8zCIEvpqZzWU21rUyOj5zFSywlo1ibBFwL7ZF4O2sIM70nfU7b8e8ucCuaxjf6aN5VlNNAgtw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by PH8PR11MB6925.namprd11.prod.outlook.com
 (2603:10b6:510:227::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 17 Dec
 2026 09:06:54 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 09:06:54 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Kumar G, Naresh" <naresh.kumar.g@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Ghimiray, Himal Prasad" <himal.prasad.ghimiray@intel.com>, "Nilawar,
 Badal" <badal.nilawar@intel.com>, "Kumar G, Naresh"
 <naresh.kumar.g@intel.com>
Subject: RE: [PATCH v1] Docs/ABI: drm/xe: correct Xe GPU max memory bandwidth
 unit
Thread-Topic: [PATCH v1] Docs/ABI: drm/xe: correct Xe GPU max memory bandwidth
 unit
Thread-Index: AQHdjfbZb5D0pTTbhEeGHu62+gBsVbdg73nA
Date: Thu, 17 Dec 2026 09:06:53 +0000
Message-ID: <DM3PPF4C59643287927C16E1E3FF2BE41E0815D2@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261217071339.2585346-1-naresh.kumar.g@intel.com>
In-Reply-To: <20261217071339.2585346-1-naresh.kumar.g@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|PH8PR11MB6925:EE_
x-ms-office365-filtering-correlation-id: 0f54ea0b-5d73-4293-94f9-08df5c1d184a
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|23010399003|366016|10067099003|261102123227099003|261022113327099003|261021121427099003|261021123027099003|261009223027099003|261026121527099003|11063799006|38070700021|56012099006|22082099003|18002099003;
x-microsoft-antispam-message-info: Tz+UA93Vqbcd+GJkJFNApOXlR9hwcVbr6ZO2uFutZa08drD4Oixs4vzHkxFj3MMC9rGNX/D0yR4FwJ1geh0K/jHjFzuisqgxKgELfCXohMtKIDXtRpAl30vxda8HddERGLAe01XBXNOTEbF7gQ3yK19aWkzot2P4rscXZYPdTw9hvhXz7oLwRN18nSJV4nBVl9QsGxaPw1E51EN3a+5GDDmKU3PnsMT4LWP0itYvMtjWrfAqz9AfyHov6BiXK5TFI0VL/NrOYrvpF3cHL9c1q7gJzBzEKh8d/0zd/XBbYSBtGs0nB4XH/Q4CdInXQcV6sGMMNE5Wne1lDeCf5SKu411cN8p7VBN9RwZcN6Q/kqZan6WBNCxq4I2Xx77EgncKk+sEdg5+3J8wd9JnubRuqtNZ7vWEo6/taX+g46ZzTYBP24jXHAApM8g4DeAdQF3JhqEKSpoHdEd2Gy/HcxILTjbv4+rSdVW1LGIUVBaym9fl4kZlaOi1g1Ck2Qn9/1dSJS5H+G2w2BNzUuntJvqTblMGiRGWvISWMZ5sUeKSZGbNQiZ4+KzFxj+pzpFMKtLVnVg6HebmgD9+DbRvPfG90lK7e+vWtqtDkGVb0+VFgPxFE8OaOI1zYMGwXk+0/izbYV1Y1/VML75TOj5ONnddYGubxXEGbtPwXEyk5/9Bk+/rH+7g/gUS9JQKLQ6t8FOklwIL65qF2OMEUBjNRwYCnb8GRC60bEl985xQLO0PPBA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(23010399003)(366016)(10067099003)(261102123227099003)(261022113327099003)(261021121427099003)(261021123027099003)(261009223027099003)(261026121527099003)(11063799006)(38070700021)(56012099006)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?Cf/tCBiDDQkFxd/dQR57HrdRO1hwu7kWZuZfAGNifSHhl48QQvKT+MKe/RDX?=
 =?us-ascii?Q?as+dccu+s3OZKYpsWYmIzHdj+xxj/0h0wnNExsNE5DbWKRUYvo4xhkZDMxSc?=
 =?us-ascii?Q?SojAvX8ap1FR5knmQXFmhvLCFD+U7fMc/CIS8dX+JdU+z1jXdDOGF2DO29px?=
 =?us-ascii?Q?umuxP/2sSGFTmE4NqtOxUTFU2M1gAD+r/Wpf5J1k8G4LzUKB2zmtWjbmUdJj?=
 =?us-ascii?Q?Q6oop67c4yeA+idaA12kT790/qEaXJ2DMS5NPyMDTmrp783fgBV+Pk76LGV2?=
 =?us-ascii?Q?OEBtcmAxTB3Ho7Y9k+DsKIsUvDCdx7dyzm99gAA100UKWH4OUh171eSvMS1C?=
 =?us-ascii?Q?tyFx0oIomCV2JOukZ303/1n7fO3smtMeG1mGph2hnOdwCoVjpTlJUruCB0VO?=
 =?us-ascii?Q?x7bUQlGPEfHBAnsJi8m7+yKqO7zhefwIkuiaS6aJ6bJ3D2qJoS19Mk/99XZd?=
 =?us-ascii?Q?g45ej1EOt1qkXnPSE1KqCHdJJvlUxSOMseqlKzBp4BjT/ACJKDGR90aPydaV?=
 =?us-ascii?Q?zaV0bpqIpQ0bo2x4wUDTGZEMMPJr9wYXOuDe6xtP2Z9M36MLx/WR2oj3LgFQ?=
 =?us-ascii?Q?8D/sMnty/xmLR4ikU7zfOUcjmPwOH1Cmgm5rBUspI0oepIpGkJ4+kV6aWgX4?=
 =?us-ascii?Q?S8oNnG55GUTQLAn9rM3W0TayYBIaVZW9RrIo6OpXy7Krx7yV0iJLPCK3JDX+?=
 =?us-ascii?Q?ft5CcSOgpwN4ocbgmJa+0ZWm69IYIwkCeyiSloQAW3lPodnUoV9Rb8Un0uHt?=
 =?us-ascii?Q?8QPXjXTcB1S6c0awIa534Kd3i4iT3woneKbzMfOPJtex6o2XwW5cvpHeM5MV?=
 =?us-ascii?Q?7X5BGlGLjZ3KtHFNeuiuAHrFmRVa2awZTflaZ9sBiFWNlndvu6RegenT7kUV?=
 =?us-ascii?Q?OVWlc4n+hqyRkINgsCoUh57Z8ahP4w8zJSevPVmRinObA6RDZqLAFT/YBVB+?=
 =?us-ascii?Q?2/vfr8OVokl8VlAzqh6tEUer7imfBi2DjNqb1qiyjN78i9hGyYyGXqXgZr0A?=
 =?us-ascii?Q?ZW0J7sngYAC9D/Gf206nRinUG8MoiVdPZdjesTRCRg3jPvm1nhA75i6vxRBo?=
 =?us-ascii?Q?GtIUR+RtyoPemaP/LqUVPEaH9lrVvWp8eRu1cadwPT8XMXf0QktGGrPuhD8B?=
 =?us-ascii?Q?OSQRRrCm+i9ktreAP+wiJZvTp9fkl01muCJKyDW7wuJcLgtxBOTjVtsv/C02?=
 =?us-ascii?Q?ZQDpWBViagDX6KPTvXz18fImbdEEWI9dNw7wPJFaB1XVEOFCNu+JQ0ymB32x?=
 =?us-ascii?Q?8ij9skFq/O9+llNzq9mFRsUHEncIiuDNWuJY6dwnBdUOT+zKz+5s1gqsAU59?=
 =?us-ascii?Q?LXZzaMPzUEjPvpOk1JtiYOOJ5JJLRmUZSWQuLc1k+DiFSjVptGt1uu9XDNyZ?=
 =?us-ascii?Q?RE9SO4kuUxQw1Ilxy1EVdd8NaQUV91L5cZO+g7JXWrGC0oBj/sT1Zyv9yKlQ?=
 =?us-ascii?Q?1Y6boYDv/w1tG/Hgisz9ST/m5MGU0l90yn6H2HlSIJ7zNbkfeU8bc55Gj6nc?=
 =?us-ascii?Q?rdcbfHPXqyL/IYFCC5JTMMkpxv3roMsgi5h+CVixHlc7KxA2AXmRBY9A4chI?=
 =?us-ascii?Q?InwLZKQjJyasJHExpULnDW0gvSOmDwdjlJwzaHVcF+VPY7xW5NI2rIljlW4f?=
 =?us-ascii?Q?ySdXGtB8gSjyo20wNG1ZkgX+0sn43NcIq8WZLG6uyyyeoUrJw2XPw74CWhIX?=
 =?us-ascii?Q?iKSrPVvcKELZ8VENhGaDSCLHZkqJXixQpAQWv9fRa+ISsCa0vUnEioiCyUej?=
 =?us-ascii?Q?TGyKaAESZw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: C+7b3u8IxH61/tUJnykpvfycTGUvHPA2q4gKws//4jXWpb9qT77+8jwNVUC/YMtguFhqBr1GdNywLgCn2oqTsO+RQyuM75cgg9sSHvJNHb+5Lop042gfwap2p/KlWuNJOfF7Nh5dy2XS6sk3c1HKjnwcvdb1USgJU3obht/AemOXHaRXg3OlAY3fTDy3H8NmtKA/114zs3xDPFmrO5nRYerzzepozaXsd6N6MeFnrA5RY+Jnum+jz8BisSHJIT7vvHHuIUSR/3U/BZzUzMF1zIbF4xHXkU7OQTYOkyNA0LwOZOEJcjQBNX+eqPfLhWc1o5TwF3qqhyVWM+y6Xqyxag==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f54ea0b-5d73-4293-94f9-08df5c1d184a
X-MS-Exchange-CrossTenant-originalarrivaltime: 17 Dec 2026 09:06:54.0625 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tORNjZ7uojqolEFApmLf9b1am1BNmOL37cUJhW/F3iJbYcmSAfqR777shzQ9iEmJzBHrrj+9OgrO8wzg4MIXWfYLi7audvxOKuivty1gyRQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6925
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

> -----Original Message-----
> From: Intel-xe <intel-xe-bounces@lists.freedesktop.org> On Behalf Of
> Nareshkumar Gollakoti
> Sent: 17 December 2026 12:44
> To: intel-xe@lists.freedesktop.org
> Cc: Ghimiray, Himal Prasad <himal.prasad.ghimiray@intel.com>; Nilawar,
> Badal <badal.nilawar@intel.com>; Kumar G, Naresh
> <naresh.kumar.g@intel.com>
> Subject: [PATCH v1] Docs/ABI: drm/xe: correct Xe GPU max memory
> bandwidth unit
>=20
> The firmware-reported maximum memory bandwidth is expressed in
> megabytes per second, not megabits per second. Correct the documented
> unit to MBps.
>=20
> Signed-off-by: Nareshkumar Gollakoti <naresh.kumar.g@intel.com>
> ---
>  Documentation/ABI/testing/sysfs-driver-intel-xe-gpu | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> index 2ff5939af249..c5fa0d76038a 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-gpu
> @@ -15,7 +15,7 @@ KernelVersion:	7.5
>  Contact:	intel-xe@lists.freedesktop.org
>  Description:
>  		RO. Maximum achievable memory bandwidth reported by
> firmware, in
> -		megabits per second (Mbps), as a decimal integer.
> +		megabytes per second (MBps), as a decimal integer.
>  		This is not a measurement of current memory bandwidth
> usage.
>=20
>  		This sysfs file is present only on Crescent Island devices.
> --
> 2.56.1

