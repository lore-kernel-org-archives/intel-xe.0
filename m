Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85E13606A325
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 11:04:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MUsRxOA8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DC1A10F7C3;
	Tue,  1 Dec 2026 11:04:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00CD110F7DC
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 11:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796123052; x=1827659052;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=pu8qD0x4tyHB0zn/dXzszLkaczeXIZnnl9aGvfptYfg=;
 b=MUsRxOA8Ch9ylq/pj4Ug4v8zI9/8tWLFTDwckIt/lKLVE4Wiaw18QFz8
 1xq6N33d0NxkMEUNRDRo3tii7w8aFhF4kH71QTdtZO3W0Ld/yn05KatSI
 bXx5a3vEW0HplMDhiTb3Wl/CwbawNH94zfRBOdckEeaFQmofngwfMOpqq
 zttb49FrR6zQJUIsbCkulmUUFXoKLPmWD8eE1phtiyp1aoNuyewK+ztyQ
 sps4LqEVcLjlD0dRRiw/kXcyPxwfEBA34R0+MOHD3l90Gvzhwz4cIEBcP
 znZSgnqKpqLJlo3mqFowwKAdMgpxR3geHtZr3zxyYmD1ZaVW+TkfrxQib g==;
X-CSE-ConnectionGUID: hLbmVk3bTdivs7Y5Fg+OoQ==
X-CSE-MsgGUID: FMs5dfLnR7K5HrEQN1+IfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4995840"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4995840"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:04:11 -0800
X-CSE-ConnectionGUID: 6dhRefPFRLevca+3R0/oow==
X-CSE-MsgGUID: 1ZPsIHe3QdW0Ivo6uKp/UA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13521471"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:04:12 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:04:11 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 03:04:11 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.16) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:04:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=r3HCvDrYd9qnYfhzJRaDb/+pBbRIUFS4Ny5yJBqpOR4WHzgEr5mog/V10ZyHkaM0FjgGi29346ftShz2Ipq2kwI2QTyGrr0KJf650EmB3ipuKf7vhRtMoLr/fOAmQKpR9RBQ/mi7vnJ0IuV4Vzq89TQx7tL5uHQZ6Kb1E+i/OZFCiuru9A8RHWfiQxx11BqrAwWoMu8U/NZtYDy+4DTVFKN+puDUWYr6JRFuIVxk0jNyTo1PcdW7yfc3z/+bUI3kPEqHx+XdYI9z8JrDZ170eFRELlhsUh6rzbDMMKa95K4oxMMXRs/B9gR8E4cpDVusBLeHFpL7osnYRz+fFI0r+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pu8qD0x4tyHB0zn/dXzszLkaczeXIZnnl9aGvfptYfg=;
 b=PaxGwnC9yI0cpnEy4x9DDTys5IpVnrnEh3SfwvvjaVL3KdWVtFyqKb8KOBfswU8hpejDqMgrVcdv4Wk2a6tPARX5AiO8giXWanxa25W0MNesvzf3l646YIM60E/Z2QxV0xt8ni/5Z5L7hocM8Xt/ugagMdjbJWXCAr2/cgXe3iA5QG3FvrCTskKv32yI78rscLpRrO/asS3wbh3tqneo8QnhkSbFvDYI/cnw4h1HSjD+q/ifU4gK2oEukfLs/qYids8vco2MGtlvkAc2o/E1DEuivMyZ3nL+QLFWbJCLB0nQPy7JkXkpy6djIfJ0bhPZWrT4qAVmE49seOo6860cMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 (2603:10b6:610:408::12) by CO1PR11MB5204.namprd11.prod.outlook.com
 (2603:10b6:303:6e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 11:04:03 +0000
Received: from CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd]) by CHBPR11MB250747.namprd11.prod.outlook.com
 ([fe80::554b:b2f8:6717:77bd%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:04:03 +0000
From: "Gupta, Anshuman" <anshuman.gupta@intel.com>
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Jadav, Raag"
 <raag.jadav@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>, "Koujalagi,
 Mallesh" <mallesh.koujalagi@intel.com>, "Iddamsetty, Aravind"
 <aravind.iddamsetty@intel.com>, "heikki.krogerus@linux.intel.com"
 <heikki.krogerus@linux.intel.com>, "Ghimiray, Himal Prasad"
 <himal.prasad.ghimiray@intel.com>
Subject: RE: [PATCH v2 3/5] drm/xe: Request cold-reset recovery on AMC CATERR
 alert
Thread-Topic: [PATCH v2 3/5] drm/xe: Request cold-reset recovery on AMC CATERR
 alert
Thread-Index: AQHdgXP2Y9bADeR0hkagyFiWfQ0iUbdIBGQw
Date: Tue, 1 Dec 2026 11:04:03 +0000
Message-ID: <CHBPR11MB2507473298F3357059A278CA92954D2@CHBPR11MB250747.namprd11.prod.outlook.com>
References: <20261201091109.1343470-7-badal.nilawar@intel.com>
 <20261201091109.1343470-10-badal.nilawar@intel.com>
In-Reply-To: <20261201091109.1343470-10-badal.nilawar@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CHBPR11MB250747:EE_|CO1PR11MB5204:EE_
x-ms-office365-filtering-correlation-id: d891fe06-5553-4fa1-557a-08df4f9acfbb
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|261009223027099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261022113327099003|38070700021;
x-microsoft-antispam-message-info: kiu/dhmGnyLuKTAImy1D8dugwaDR6vFuzx5jJVGkbVUf84cbKZgAQr3T3aAV+gThrKzAvyg+mABlXOhvAPZgnrs4ZKuB2+4PvJbVunwv35vTdgm5E2vtNNKpR6LD94PxAUuLKgR9jlbOvXGBtPugEnGAJWjZXYjY7o4J6YOyqyCHBW5mnP5MhipVSdw8koEoBO4tj711agiNHPNXr5MBTDdjTvh7sp+qUK+QELfadpeon6A7WG9TDEeEBhYQpUonw1gz5oAU8JU+X91LjV9RmnYQitobJS5m+KIog2XWNgDq1sa2oPZ2leJFmugpIkXstS5z+TmvrnqdrSz7MibtjNQ8OKuLszPLDdT8uWOt4lzlI+ZCt+CKMei3Oi3yTyTecDs0+p5mXNf3NwHnyZ+4fxOga1j8UT0DfJg2d+n3+aPIC92eFcYIs67LIUqUt6Z6lNtdI40Z63UGIqbzaca3NXWim4DI4yQ8XnTHD2H0V4kvY1C46vBcQQQdhFpG/Qj/aQ48HyBIMfujvrr9Fb2yaj4SjlwtOAAsVzFVz/9dceH7ZA/5wb5W3VSorOgQ95Bn71BVvv36YMm8Xzk04mtK+TLvk/ab1mlaE2w8ZJA9sHb6R5ptjKvFUJIVZkMkcc80RKhlY7ZGzYXi8+W5dUuh9TXmnFjEMakhPnyB6dO68kc/v+cHf+p4iN3/lkzpBbYR85yMaTFAEpF6w08fOKplvu/xFGn5FOmfQdHMacAWVSs=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CHBPR11MB250747.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022113327099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?t6uCFJ4Nrx+yBWUtQtzQQ+55FZg3e+i2et/oqtX3i1kUEtVTWIYbpEgKwi24?=
 =?us-ascii?Q?l+/s16Rqym0VI5JoOe3rU1dVswDWX0gDsPZlAdrkEB22sC8V+v24B089xSdJ?=
 =?us-ascii?Q?xSACKMUmwG6wnZaSdyw/xQcvUuuRRFEXi0z2wMhRWSZz29iGS2E4CkW58x1c?=
 =?us-ascii?Q?CcT4L6U98AqPU5NDFbbu7qzkHHANJUrONtw0/dxlCt43TPF1ZD50SXVAr8Wh?=
 =?us-ascii?Q?Bh6k1dDu+ngUi3Opi8uun1ZbBiRCPEfcBh8DR3VlN97WRhXP8zgfvabikpMr?=
 =?us-ascii?Q?w2O0Or0OWB4AcfYpTKqKLvzjahZv9swDRsDZy4KuEHMAzk0AyYbPp0ax4j2M?=
 =?us-ascii?Q?aBGNvy+5LsdANYmNRQHo/a1uuXpXbHpGMepZiQHM42KTfMle3pcnjYsqRbGj?=
 =?us-ascii?Q?XNMET/7cysMQ+FE6t22sjhns7AHZ44LE+Mk16lmfMZEx9JiQ6FJHoOrknUPz?=
 =?us-ascii?Q?ScvLBvn1ESdXMvz5tsBv2EHIe2A2nd+IUgg0aeaE2AWqx818rQ7VRiZZrUmf?=
 =?us-ascii?Q?3d+zCoxKGSWfGxEqhNiKA1NBSC0TUcaRZ35HyAfg4Yv+cDOpyeaFRTpgP8iF?=
 =?us-ascii?Q?05MC10wrSj5dkFDWe1FcHTqrXjH83EOgp16n1CUqkaCcid61ni2eA1rn59tS?=
 =?us-ascii?Q?OXTSH4JGDKL/46NKAu1HAyJJFkLMSTeRwnaPfw8wGkI2XrL5NoM2kk4B/V61?=
 =?us-ascii?Q?8EWPrpRUM6lMD+Ju+zwtky9RVCq06JEyxE1JedJ2vKdfkV9BzbUvSS5c766m?=
 =?us-ascii?Q?gipVQU49UmKj0C95WACmi+0Jtxlti150ATGroN2f7y9kUvpGZ8QobtMy2mlg?=
 =?us-ascii?Q?YGujuGl4oAfK1BaqYYtuLdDHAUwgBuQLXeFP+jd0WrszKtl7ym0vZ2S03NBs?=
 =?us-ascii?Q?rvV9OXnd9C7y9T19VdqizWHvlWBvh1gty9hxPqbekiL4Ibjm5W2JHWaYMxHw?=
 =?us-ascii?Q?HugNYDnSpNzObSPxuzbXY7VawajZNkeJqITrNg69Qa7un0aE2qfhg5MgbtOg?=
 =?us-ascii?Q?4bN9gKWnQeXhXelPf7kV/5GzFRkLGrP91RWvtkUVlAoolObrUJ+h2A7Y6GXA?=
 =?us-ascii?Q?V73uXHOgpR6QxGVTP+v3wUtl+2o1GYY9BDCSRG5EqEUrw115eWRoVcasfhoJ?=
 =?us-ascii?Q?XKhrrQCpDdgWubahAB2Bg57hTiscTiMg4rZjMIYcIVDepr24dn5B37xzqdZ8?=
 =?us-ascii?Q?ejdv1rAA0VB7YWhDqVPlrYZKoMJEkgUTsA782PazlPnXFV8VVA3h42KkC0+c?=
 =?us-ascii?Q?YfQ8ErljTWxSsRpjnI168EwBJu1oTL1D7m415u5iC5X1RPGLs+oQKqzYkYLc?=
 =?us-ascii?Q?yzmogB5yO49j83iZKJZTsXgSx3GBVf5KmijsGERU8u8cO/5LTBj1wB+mUYrP?=
 =?us-ascii?Q?25LCINQ4+//sOIhJQRs6xiBENyBuShyOe5IlFmYZRHx2R/f8kNQtMC2eXuBS?=
 =?us-ascii?Q?JkuJGIVrdM8CgCxNRXvkfZ7p6bRqR6EeyxJxgSYgoFP3YahUSg6FWrrEuaG9?=
 =?us-ascii?Q?4zxIwp91n0Q16wHa9Xivav0dYM1cRSD28UaxqlHZat7aNGPx+AAWh3tU+3+n?=
 =?us-ascii?Q?SuCJ8nBY13ly/QA9anmcdcJz953yFIq5LcQ8QLjtu4vHSfRJ6dKgU0ssAgDV?=
 =?us-ascii?Q?tjRs1yAHPksGc7KihBKG8Zf6DQqZcYogHuo/WsLHOB6httFjrPsfn7p0/TWE?=
 =?us-ascii?Q?U1yalEvy59pOMW2dQPMmPn5/RWJ6DgvlGL1Zs2bT/0yqPJYJv2LdjPAgmfwi?=
 =?us-ascii?Q?GprOkZ0ycg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: j3N7ukRqgbvmKFVKIxvySO/aU3Hy7JQIqRKM3P7XlspIRtz5wSGoRKRVMuyrknOD6bvCbf2w1oOqcHFRJDhvFK68J7s1ElyR+3LYz8oR/1i3DKAn9WxO8dQ1EkwrNZjiwpTBvyLmeZuAECzA19LeOBYhadi6Zpw0q/e/VDG1h1uGvG6UR4QP5VPpG4Xu7xuW+CBySEWJuOMhy/ubq/fjfYzmFxXKfCIy2BeiLteJYqaYFD9pL/SWqIX66mxTG5tILU3/1nLS4992x1uDvr8W/wdJYNNWje+VSnSy+9tyLA5B+A6M2Ihk7C5ANNW9SI53xePHPJA51cLaI9Gq9pfAGw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CHBPR11MB250747.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d891fe06-5553-4fa1-557a-08df4f9acfbb
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 11:04:03.8578 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: fF0lNk/5vkTmKDIIxE2UFyZhFYnShovU5huakixoZmzfeWQ+xge8JHIGNZOE24p1CUyLwKvwLaondVGM+srL5jaokVA8ErZuTnBKnv/KCxs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5204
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



> -----Original Message-----
> From: Nilawar, Badal <badal.nilawar@intel.com>
> Sent: Tuesday, December 1, 2026 2:41 PM
> To: intel-xe@lists.freedesktop.org
> Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Vivi, Rodrigo
> <rodrigo.vivi@intel.com>; Jadav, Raag <raag.jadav@intel.com>; Tauro, Rian=
a
> <riana.tauro@intel.com>; Koujalagi, Mallesh <mallesh.koujalagi@intel.com>=
;
> Iddamsetty, Aravind <aravind.iddamsetty@intel.com>;
> heikki.krogerus@linux.intel.com; Ghimiray, Himal Prasad
> <himal.prasad.ghimiray@intel.com>
> Subject: [PATCH v2 3/5] drm/xe: Request cold-reset recovery on AMC CATERR
> alert
>=20
> AMC reports a CATERR when the device encounters a catastrophic error
> requiring cold-reset recovery. Notify userspace through a uevent with the
> requested recovery action so that it can perform the cold reset and recov=
er
> the device.
>=20
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> ---
> v2:
>   - Expand commit message (Anshuman)
> ---
>  drivers/gpu/drm/xe/xe_amc.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_amc.c b/drivers/gpu/drm/xe/xe_amc.c
> index 2b53c5ff0d2b..613f5434d7d8 100644
> --- a/drivers/gpu/drm/xe/xe_amc.c
> +++ b/drivers/gpu/drm/xe/xe_amc.c
> @@ -165,10 +165,10 @@ static void xe_amc_work(struct work_struct *work)
>  	switch (alert_reason) {
>  	case AMC_ALERT_FW_DOWNLOAD:
>  	case AMC_ALERT_OOB_RESET:
> -	case AMC_ALERT_CATERR:
>  		alert_str =3D amc_alert[alert_reason];
>  		recovery =3D DRM_WEDGE_RECOVERY_REBIND |
> DRM_WEDGE_RECOVERY_BUS_RESET;
>  		break;
> +	case AMC_ALERT_CATERR:
Reviewed-by: Anshuman Gupta <anshuman.gupta@intel.com>
>  	case AMC_ALERT_OOB_REQUEST:
>  	case AMC_ALERT_THERMAL_TRIP:
>  		alert_str =3D amc_alert[alert_reason];
> --
> 2.56.0

