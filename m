Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBFD606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 07:58:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M57/WHze
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C22E210E14E;
	Wed, 30 Dec 2026 07:58:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 036A410E090;
 Wed, 30 Dec 2026 07:57:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798617446; x=1830153446;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=KM+D/rZUOtGXVBP3FJLo/YdhfpkCPhEuaJGjtxqR7Co=;
 b=M57/WHze4E7+Lt0wyT8WDreYmD1zm2slcd9P2g7kYnTc6MCZXgO4ToMM
 2LJfdeFqGHQZ9T24thO/c61pXYN3td0VuEzqqLDqw3EYjJa4qbCv19YK5
 55+EQtb+tUZkJTi+47Ic0evpZtizEmHo+v9wzN/cY2SJXNlGC7tjeMr9+
 37KuRbfoD25wcaVGCVHL9416SR5ip3BuGIUiGQge0UlJve7PpkZfB4Xyd
 EV0olzyA0ugNSMQWgzmm+mhRR6xKfDnSaLeYktXSJ9sevo4oazdctuKq+
 NVmRVZYO5UNWt0t7v1T2JgQJQFQiieVb2X+p+qPa/KkL7+qiCc6crK5cU g==;
X-CSE-ConnectionGUID: wQbC3TBsQn6Fk75Nzt1rAA==
X-CSE-MsgGUID: hU7b/xueSGGILs7Q4+i0dw==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7476567"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7476567"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 23:57:25 -0800
X-CSE-ConnectionGUID: epvXiRS2R0a+ziBIOuTL8w==
X-CSE-MsgGUID: jxCxpnYuTiWhlZqFR1xJvA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="17300497"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 23:57:26 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 23:57:24 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 23:57:24 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.64) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 23:57:24 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fnQLKEiCOJqMDOBfetpSoqHpisPK4ez9yaeUGc2nxp6g/K66sZbabqv7ddJCYARTqy7gzZSikR2gLNNE4J/T4cZfNG/Ap2WgkpBh9smdriyX2xwHFvFquy8XBEYNiMyv/OjImqM+155pvpl+YKvunWC+I90WZwtYqbDYEckvENRXjrZ9TjsAKGDOOWTTdRxJPmi6ASncwCSyCourOLPscYf0PVN3Xyko52Ef+y96sZTfe1jCO/zbeaoxRkOS1psotm7Z2mpnT3kXy6i4QEkKPjQJ76lQFp6KCcazlPQsxdz+hGFL0klGPpAVC42dRhKEIcpSpiDfS2hePUGWNuprMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KM+D/rZUOtGXVBP3FJLo/YdhfpkCPhEuaJGjtxqR7Co=;
 b=OOdm/tEUTPZP0p6SYF/2syHAKtsw7X0BNTKuCtjBrekuVvR0+2JHQ2bkFI0wA+YWdOZnOK6mLRcKFOWtmEn0VUhrYUR9OMvyt7KgtEoDwkNbRnkh3PP3Pv52Tf1NBGogtBmDlz5GdjO1J2NL7334EWe9/K5zw8n4qXsUBvx3fDnmaYkBg0PkoqHvxYgvLgYoSk1SUY3/wWft08BjaAzP00+nU2Dtw91jzmA6X0p01m4UHiVeLJ24X7Fwkp7GrKTxa8EKgp1gZM15aFgyfeB6UWyPrQl9VFipR8/AzYtgFR1TOc1PgtS8X3vqMSr0IL9a0rbRWHRAxbcRZYqL1UCKHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by DS4PR11MB643888.namprd11.prod.outlook.com
 (2603:10b6:8:53e::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Wed, 30 Dec
 2026 07:57:15 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 07:57:15 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "Deak, Imre" <imre.deak@intel.com>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Nautiyal, 
 Ankit K" <ankit.k.nautiyal@intel.com>, "Shankar, Uma"
 <uma.shankar@intel.com>, "Borah, Chaitanya Kumar"
 <chaitanya.kumar.borah@intel.com>
Subject: RE: [PATCH] drm/i915/tc: Disconnect the PHY synchronously only if the
 sink is gone
Thread-Topic: [PATCH] drm/i915/tc: Disconnect the PHY synchronously only if
 the sink is gone
Thread-Index: AQHdkqEpYDcu9qQtaEeB2qYp/wXHo7dqaoYAgAEP+tCACHWZgIABUEpw
Date: Wed, 30 Dec 2026 07:57:14 +0000
Message-ID: <DS4PPFE901A304F4215580742A5A23A7324E320A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261223054718.1890970-1-suraj.kandpal@intel.com>
 <ayuhiDJUbN_yplKC@ideak-desk.lan>
 <DS4PPFE901A304F11B1759E36DC5E778853E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
 <azOeUVKPgvOmKih7@ideak-desk.lan>
In-Reply-To: <azOeUVKPgvOmKih7@ideak-desk.lan>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|DS4PR11MB643888:EE_
x-ms-office365-filtering-correlation-id: f01b943a-39fd-4c7a-f2b9-08df664a84af
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261223233116899003|22082099003|18002099003|38070700021|10067099003|261021123027099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261009223027099003|261028144727099003|261102123227099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: pPRT81Iw4NAg7y8l8YCLTZgclDb/U89KXWexw+iwjNxBtqj97JVbOp2esewONkbcvRqz5A1+9LCF3lkLEC4cx06bgMYdKGoHsSRLaYwuS535obLlJZ9xagyLlrPDOoo692R5oUHjcgZqLhGiGeyCoF6gaxKdGsGmmcp4Rqb0bcwuqw9Q+iH/7spKr1ygSLEN+2ONOZg/AFPStlcGpjVcVkebv5k1d9s0/rk7Ch4MI0YNu1zljedEvgixsOjK+yUc9Q/qf6ZFOrkuFXnCA78siKEVKepOVIpnYOFnNir05nmfU2FXKKIwqCBk2KfyqQ/NASJtE8LIRZ9pk6zdn33j3ZClmeGdIxsmUAuns7Vq9YDsA7SR27/BauEebOhZxU3WGiRAm0RsNKxOKx8YYIO+GSYCTktSRy59RLTxo18Z1Osz6qatSjzR5wuasuFB5KumnEIZ1Ja4JN6O7hocTFaacVffISnc+RCXKTqA+jTaaXm/p7H/1mb7uXvqm2Ncptij40aLLrpATTLZC1LJZR51wGxIgUkgUMyu42RoivqTH5X7kKYwtIlSRlD+p7+qY3cWcgqeEnCgy4PHAhaWqtDqNpZngD1a67L4q3fRVUABOsWhe0Cwl5n6CXVRH6x7ho2f5SSDSl/xw50JESGNcym5qYM4+LgkgJTbDM36aL8CipzjG94pAcjNu/xEh+XugWcW1A4F3tOfXJ/oFkOUdbzei/sek7aT60cwZjmpj9Z5mo4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261223233116899003)(22082099003)(18002099003)(38070700021)(10067099003)(261021123027099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261009223027099003)(261028144727099003)(261102123227099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?EfCbKOp7HhedZJKXm8CXAY89Rvsh3t9vOLRj2pZwOOqkvQ+V7ZmPiDjXYOZm?=
 =?us-ascii?Q?MPi01rPENM3Lf8XQTRD6zZiQ0yv7C+uNk6MiSa9vm0wc6IMfxVqeWqs/NtXL?=
 =?us-ascii?Q?oqBn1Hbrt7dgjOYKMwVFIxsMWNYp6kasXaRBokyK0aAMHToze/fX72dqxwe2?=
 =?us-ascii?Q?D7kGAg/SGlL2bWpcGt14KaaXTxnSlUtYR4afVwlcAOREsmHqjqFKT40H5qVQ?=
 =?us-ascii?Q?wQRkIsiCTT8kxyRt0IKtRMrY87U+WQGRTRA6ZgWeJ7zYaSwnTLaWTMffuED4?=
 =?us-ascii?Q?1qizRbS4pi/KF/89n6X4ypWcJjzvUd/cXLVDkNpRrRjfJmA3VkrnuHVZfmTX?=
 =?us-ascii?Q?L1UnreBVaH80jiM47qdBMyZTgR1joxFzdIs3hb09RKXVWN5Xw5pIrWtrjSeu?=
 =?us-ascii?Q?hEVQTKMqy/fJBUCDOoa2kFVRymG9S3q7hgz9XJ+bFTyfbK9gkrDyB2UhI/IX?=
 =?us-ascii?Q?XQKeoNL4XfPDG03RyzsPIQcQdav8UdXpDSA9iE5GhBcXcDSeaGjBoc+kE5O1?=
 =?us-ascii?Q?ruL2Ta9pwepqxlh+xp5/MiYHFFIpaqVNCYmizdlZxIroNM/X2WxLmkfRblzX?=
 =?us-ascii?Q?BQ//jeSAq3yNuQJUWT+veL4HjQdzlvEJFFBKU/72E7wCjiJ//igeBR1aYeRB?=
 =?us-ascii?Q?RF7DFZ/qGK1VNUIBs3lspMr/2NObV3dz02Dj7Dy3l51egeTqKMVdW9yvK/+h?=
 =?us-ascii?Q?4gsuoJBMBuoM0QFG0WMCHNEX109l1CkNI1nTWCAHFyHeoD+Egmjfe0ooukyj?=
 =?us-ascii?Q?MmVx0HA24eP5V6O2vy/l80yz25S6JY6qQW17dcbwix2uwCDCorHz3b8c+Z8F?=
 =?us-ascii?Q?Lezl0dUF3VoVwpmOT2o8Sr28/sO/RG+R+dVUCIQGSudD46Jh+tA7RlkPwkuz?=
 =?us-ascii?Q?8fzrODajeHMY2MOmxoXvo4TGhtTltmvUhHtLUwDFkY590BtffziYB7polSCA?=
 =?us-ascii?Q?JGmtnZOmBMEhHjOsi29q5VQculEfbA4vTI8Rg/7ELSD8cIFzTsBR9A8EXPsf?=
 =?us-ascii?Q?gyDZCwRdilNPvKQ1Il+t9hSJAlXAFfT9KXMVCk1/46BZzzAgZl0IFv1TZ45L?=
 =?us-ascii?Q?oUUVjzIOb+Nmk4ObfOMSA2qH6cj4DaBKuySL3UFrVeeGVsdqDwjbAwGdSo8I?=
 =?us-ascii?Q?kS0e+UC2Kv0OdYwxGvyw2urxIcXwP6PdAQfYUUj+6lI9mRlkjOepT894XkRx?=
 =?us-ascii?Q?O6QV5eeSubx0bu4JescEN3mwwMmmAAYhb2g50zfYJmU2Hl3rauk2Pf12TDrO?=
 =?us-ascii?Q?RuRW1qN9CuNuLDRFSd46+dHteN9rVQs0paGMBGYMB0ciyW/M4rjjWD/LXOUT?=
 =?us-ascii?Q?Emk/PU5BopOT1sRjLyIU/jkn37AOQz3E8p0P3UM26KZF7FNWBSuVnG+e+nv7?=
 =?us-ascii?Q?SqxaLT4Ny6e45W54EAwHEGPsiwaZPzx0S6WzAym0BSZfMlAkg4/ceP4JlS1Z?=
 =?us-ascii?Q?A0A2jBaVkqQtGFLuXSvxc/zwH2hiqk9dy+0ZRmfZx1Tjq/KDxOtIrs+duafX?=
 =?us-ascii?Q?IwD/wYbjxuc/l8NN1A1ULlRdP9H4ryHNaWi/UhIBNDS775jYx5ywwdXpni45?=
 =?us-ascii?Q?ag/J25da61V8qDuURKkCUBiBGJPyntQJUAG7al+COBKpsU6O4f2c6/40fy3o?=
 =?us-ascii?Q?wcb336K/OcgtJZ+E9HEO6WIdozgAeC2jK3qme68ZftF3CnNLcV7dxqy4f5/B?=
 =?us-ascii?Q?r/abv5Ltr097VRsTZZA0m5YGmROyE5T+x/Dc4cRqn3gBEE3wpwXV51aNEAJw?=
 =?us-ascii?Q?+roe2pk7fA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YV1psf5Zu1hM+Vu4VchZKKzEkj01J6r2yOwFN0Kb4RLpqRARw3xq2iv6Zipt4lBo8gG8iVWvl7WkN0UJ7BDz+n57FoaxmB9xx4hnsfYExCEwwdJoJJtP7iwer6xDPb9nl+89RtFG0h0cMi5saG89FKk8o+bFKQbcSYhJ4etyIn0v8i2AVBidP1NneBPRHDfDKsmEBDgklcV/TSGVWd7AyWcZC0QKOKBnlg8yIaimUd0foLFBXARUVEPLOowHVh1EH/ajrU5pIwE39fQZodpCMAQ1X/JakDaTEBhB8XO5RoK8xM3X/jfKlfBDxOyShOlEnJNOcak8hMPift6g8alKtA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: f01b943a-39fd-4c7a-f2b9-08df664a84af
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 07:57:14.8853 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JY2l2thFS0yBiR2ndCgWh/dpCxykiG1ce61spoPbEgFKji9sk1r0GUgE+IKPDGZBAyWCY9CkYZJNCapaqLh/lQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB643888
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



> -----Original Message-----
> From: Deak, Imre <imre.deak@intel.com>
> Sent: 29 December 2026 17:20
> To: Kandpal, Suraj <suraj.kandpal@intel.com>
> Cc: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org; Naut=
iyal,
> Ankit K <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com=
>;
> Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>
> Subject: Re: [PATCH] drm/i915/tc: Disconnect the PHY synchronously only i=
f the
> sink is gone
>=20
> On Thu, Dec 24, 2026 at 04:48:52AM +0200, Kandpal, Suraj wrote:
> >
> >
> > > -----Original Message-----
> > > From: Deak, Imre <imre.deak@intel.com>
> > > Sent: 23 December 2026 15:55
> > > To: Kandpal, Suraj <suraj.kandpal@intel.com>
> > > Cc: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org;
> > > Nautiyal, Ankit K <ankit.k.nautiyal@intel.com>; Shankar, Uma
> > > <uma.shankar@intel.com>; Borah, Chaitanya Kumar
> > > <chaitanya.kumar.borah@intel.com>
> > > Subject: Re: [PATCH] drm/i915/tc: Disconnect the PHY synchronously
> > > only if the sink is gone
> > >
> > > On Wed, Dec 23, 2026 at 11:17:19AM +0530, Suraj Kandpal wrote:
> > > > Since commit c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left
> > > > enabled in DP-alt mode after the sink disconnects"), disabling a
> > > > TypeC port disconnects its PHY synchronously. This is so that a
> > > > port left active in DP-alt mode with its sink disconnected doesn't
> > > > keep blocking the HPD status update of other such ports. However
> > > > it also happens when the sink is still connected, including a
> > > > modeset that enables the port again right away. The PHY then gets
> > > > disconnected and reconnected within a few milliseconds, instead of
> > > > staying connected as intended by the delayed disconnect added in
> > > > commit 3e0abc7661c8 ("drm/i915/tc: Fix TypeC PHY connect/disconnect
> logic on ADL-P").
> > > >
> > > > A port whose sink is still connected doesn't block the HPD status
> > > > of other ports. So only disconnect the PHY synchronously if the
> > > > sink is gone, i.e. if the port's TypeC mode needs to be reset, and
> > > > otherwise leave it to the delayed disconnect, which a modeset
> > > > enabling the port again cancels. This is how the PHY was
> > > > disconnected before the above commit; the DPLL is still disabled
> > > > before the PHY gets disconnected, as required since commit
> > > > b108bdd0e22a ("drm/i915: Disable DPLLs before disconnecting the TC
> PHY").
> > > >
> > > > If the HPD status of the port itself is stuck in the connected
> > > > state because of another such port, its PHY now gets disconnected
> > > > after one second instead of right away, still well within the
> > > > firmware timeout the above commit guards against.
> > > >
> > > > Fixes: c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left enabled
> > > > in DP-alt mode after the sink disconnects")
> > >
> > > I don't see any problem of reconnecting the PHY across modesets.
> > > What exactly is this change fixing?
> >
> > I added this while debugging a 4K DP monitor behind an LTTPR on a
> > DP-alt port on NVL, which ended up at 640x480 after boot. When fbdev's
> > first commit modesets the port, the PHY got disconnected and
> > reconnected within a few ms between the disable and the enable.  The
> > sink then didn't answer AUX for about 1.3 s and NACKed the EDID reads,
> > so the connector only got the fallback modes. When the initial commit
> > did the same with ~750 ms between the disable and the enable, there
> > were no AUX timeouts, so the quick PHY reconnect looked like the
> > cause.
> > It wasn't though.
> >
> > So I see your point I will drop the fixes tag from this commit.
> >
> > As for the commit I feel like not resetting a TC port for which the
> > sink is still connected makes sense.
>=20
> I'd rather not special case this. Disconnecting the PHY after a disabling=
 modeset
> and connecting it before an enabling modeset is exactly what bspec requir=
es; so
> the change in this patchs seems like an ad-hoc short-cut for this particu=
lar HW
> resource.

Hi Imre,

From Bspec 68954 what I  understand is that connect/disconnect are tied to =
HPD
events, not to modesets:
Quoting the spec :
"These flows are used for completing a connection. They can be
initiated upon receiving HPD connect interrupt or finding that a
previous HPD connect was missed because of reset or power state."

"This can be initiated upon receiving HPD disconnect interrupt,
finding that a HPD disconnect was missed because of reset or power
state, or for an early disconnect where software decides it will no
longer require the port main link or Aux channel until the next
connect flow or power state exit. [...] Display software is required
to give an early disconnect if it knows it will be entering states
where hotplug cannot be responded to for a long period, such as DC9,
D3, S3, S4, S5, and un-installing driver."

"1. Follow the mode set disable sequence. This can be done prior to
disconnect flow and skipped if there was never a mode set enable."

With this patch the PHY is still disconnected right away when the sink
is gone, and before suspend and unload via intel_tc_port_suspend(),
while runtime suspend can't happen with the PHY connected. Otherwise
it's disconnected 1 s after the port goes idle, as after AUX
transfers. So it limits the synchronous disconnect to the case it was
added for, rather than adding a new special case.

If you still prefer the current behaviour, I'll can drop this patch.

Regards,
Suraj Kandpal=20

>=20
> > Regards,
> > Suraj Kandpal
> >
> > >
> > > > Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> > > > ---
> > > >  drivers/gpu/drm/i915/display/intel_tc.c | 10 +++++++++-
> > > >  1 file changed, 9 insertions(+), 1 deletion(-)
> > > >
> > > > diff --git a/drivers/gpu/drm/i915/display/intel_tc.c
> > > > b/drivers/gpu/drm/i915/display/intel_tc.c
> > > > index 63191cae6fff..ddedd961a05d 100644
> > > > --- a/drivers/gpu/drm/i915/display/intel_tc.c
> > > > +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> > > > @@ -2024,9 +2024,11 @@ void intel_tc_port_get_link(struct
> > > > intel_digital_port *dig_port,  void intel_tc_port_put_link(struct
> > > > intel_digital_port *dig_port)  {
> > > >  	struct intel_tc_port *tc =3D to_tc_port(dig_port);
> > > > +	bool sink_gone;
> > > >
> > > >  	intel_tc_port_lock(dig_port);
> > > >  	__intel_tc_port_put_link(tc);
> > > > +	sink_gone =3D !tc->link_refcount && intel_tc_port_needs_reset(tc)=
;
> > > >  	intel_tc_port_unlock(dig_port);
> > > >
> > > >  	/*
> > > > @@ -2034,8 +2036,14 @@ void intel_tc_port_put_link(struct
> > > intel_digital_port *dig_port)
> > > >  	 * that are active in DP-alt mode with their sink disconnected, u=
ntil
> > > >  	 * this port is disabled and its PHY gets disconnected. Make sure=
 this
> > > >  	 * happens in a timely manner by disconnecting the PHY
> > > synchronously.
> > > > +	 *
> > > > +	 * A port whose sink is still connected doesn't block anything, s=
o
> > > > +	 * leave its PHY to the delayed disconnect. A modeset enabling
> > > > +the
> > > port
> > > > +	 * again right away then keeps the PHY connected, instead of rese=
tting
> > > > +	 * the TypeC mode, which some sinks take a long time to recover f=
rom.
> > > >  	 */
> > > > -	intel_tc_port_flush_work(dig_port);
> > > > +	if (sink_gone)
> > > > +		intel_tc_port_flush_work(dig_port);
> > > >  }
> > > >
> > > >  int intel_tc_port_init(struct intel_digital_port *dig_port, bool
> > > > is_legacy)
> > > > --
> > > > 2.34.1
> > > >
