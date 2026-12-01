Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 49865606A320
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 11:57:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=l7xyM0e0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1084A10E1F4;
	Tue,  1 Dec 2026 11:57:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EA78A10E1F4;
 Tue,  1 Dec 2026 11:56:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796126220; x=1827662220;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=AX1MLwAz5zcPMfKBKtPkjqi+0ozX7Qxvj0wxegVWa04=;
 b=l7xyM0e0rh/BRyucExv8rKyNqRI3cc457lj6F0CnZfvHW4dypkFi1/NR
 l3/pxYzIaAf0GhdwLAtqcg0OvAbtb8Jt854DcSZ7/Yu22oF+KRfBo01S7
 Zt9kw3AQz9RKdhSkbEE19xrnkBRpRRyci9qykYhoq+PH5Z2I3rj6HzXYq
 V80JiiBr6fn8cmCwmDPLRaaNCcwJAhxcAacEsX7XoineO2Z2buQlB9IWw
 HfatquNsVO40pAGqA12ohe6X72hMFdvwTtY11CTEMWzzdZtEoFaWmXOqc
 dLCz5aYN7LgrZjSSbL8NqmeNJK140TDvFt5oqTr3TaGAhPEib0L7997su w==;
X-CSE-ConnectionGUID: P6/fyVB3SLWWiSoLxCcr4g==
X-CSE-MsgGUID: Xxs4PwCRRB21W9nz5/9SQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4936909"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4936909"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:56:59 -0800
X-CSE-ConnectionGUID: w97EiJ0ERAO6+VqI68VRGA==
X-CSE-MsgGUID: NDP01Hu3QJKsXtfft6EjrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13064987"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 03:56:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:56:58 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 03:56:58 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.6) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 03:56:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=T8G9Ya8dNCRFpedfZUwcq2xDCxQTn9xrA1c7Ja4ZSvPheuosIynrMJ/eoUJXz5nzKAhZGh2OCg/+I00LXQcMvObbBkqHBeH8CLNnTe0GtwF0YxdJOXtxgk+3kBKgnkMm2sssDFIF1+yJ1JaeWaAuKGtMPWbysCwi+uvgJmsjeWB/hbO/l0Ufy27iJWZK+DEwL8x5ntl2wZ+YJUDjprcy0P5GF/jJTMhmjh95DQkCWNwexoDjQr1IwzKERHZkLGaXG+oMIDwzC/chq44gDOWSg9QBV7rIfAr+Yjl86UsUyyI7qb+I2dEbOaXnjuDVyp7eV1FoSbq6u9IqtAorjMfblA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AX1MLwAz5zcPMfKBKtPkjqi+0ozX7Qxvj0wxegVWa04=;
 b=Ci070CehrM4kSh/N9hB0BUWhUGV9Sdap6iHibTIlkbrD7cBB4twm8c0FqoKKpddbJMQwkB5F90Hf0aJC/OSxaUp6bM6IJgyqXh5nXIDya+9cTXA8qwUi6RmKPMiRJTtdXbMtEiy3aU5gUtQNwUU+AZgJGuDAKW+QGpfPwE4DtSjWW91vlVktHHFHi6bTTy1vEg/C9Z8ALo0M2F9CnBKO1fGdJE1t22GvtsDb7+EGEdghr1U4zdrddlQbyIJH67zj0ttPkbnCSdOmmSZwwESkkypcORgVmUeRiWhZR6iUv70saQmx1JenGnZTQ4n+HHf71UxXRDvhYx4TOBc+0XQ6Ew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by PH0PR11MB7587.namprd11.prod.outlook.com (2603:10b6:510:26d::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 11:56:54 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 11:56:54 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Srinivas, Vidya" <vidya.srinivas@intel.com>,
 =?iso-8859-1?Q?Ville_Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH] drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK
Thread-Topic: [PATCH] drm/i915/cdclk: Fix 2 PPC hscale adjustment for min CDCLK
Thread-Index: AQHdfdbYJ4ei5Vjo7Ueg+COMarBvbLdAwK2AgACC+4CABtZ0oA==
Date: Tue, 1 Dec 2026 11:56:54 +0000
Message-ID: <BL1PR11MB538300C05CC573E51487BDBEF44D2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261126191032.1961148-1-uma.shankar@intel.com>
 <awiLffAoM4GsVxUw@intel.com>
 <PH7PR11MB82520C4CF29E7A57FE2142B489412@PH7PR11MB8252.namprd11.prod.outlook.com>
In-Reply-To: <PH7PR11MB82520C4CF29E7A57FE2142B489412@PH7PR11MB8252.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|PH0PR11MB7587:EE_
x-ms-office365-filtering-correlation-id: 87322233-f895-4e2a-03a9-08df4fa231bd
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|4143699003|18002099003|22082099003|56012099006|10067099003|11063799006|261022075727099003|261026121527099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003|38070700021;
x-microsoft-antispam-message-info: +ywy/rCfBYlsFKsFZN+1HD28NdpuYFhamwjdjVYg5c5Xvr5q7l+RDafDfAHpCCfC43YPc4VsJudXXUqBfYkvHGhJ71C4cIQjgCjhq18zQKQaXFKoTTEkWe0mBwedmp3cSpyGcfe7cSL3UcN9/AbXYQ5eqdMe4fs2C+2qB5bp9xLpaZAUy6q6Ez+8CNWLJD5Dat4kW6aYbN6sjTwGidOeOiO+RrRtAk8Yj/y+hklj7oAblUrxAsm97a5+US1H4UX15n5iEql3/F2smFlxk04cU42MZq5DtMPkG4Jzs65U/c/cUKm7uk2ANmesQ9s9fpLZtxgWGVfmM22mwX09QB/4udbkGxdXOk6UAUutJ1RiphSPj2ZPils+GjJaPuzEFlYkvY2prQ958+npKYsZfytSqDb6OhstgcOB/MAxTLALZ+BAyY8A9LPWvAer1N2bgH8vB77RlTNUbx/m0nggIP7/UdZnMj2KKSEq68xWUjEwua/XfCr62FDJGak9kHl6BqFo+peAYNQYzWF6xYe0Fgd1bHOd7qQ7LEHYzoBntSrJAIIstyfokJfD50spPvCLzE7U6TykenhFZHKbG4EWEHLSInIX3mgd84a/Mgnh3BqET0zCudpW6+iZxb6WzJrwpdgMErPLduoQBDue0HkMhlgCpJyBnslOiMV8xTGWFTfK+3uZDHz2G0Ft2def1+SbPanr/q6vlerzuN23UNluk1njc7DgTsE4F3FtjGWXOoybXX0=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5383.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261022075727099003)(261026121527099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?/6OhbRJ70y4n3dawLlRbT1CyRxt3+ThLUHEjKH8pyU34BcXLDDi+cxaDye?=
 =?iso-8859-1?Q?Ra+SGU1RGSzqb5PzLOvBMeo4Q1+1qjBuLP3lcyF7iTIPOG1uZedLdzW0qP?=
 =?iso-8859-1?Q?MVvi+Ooth7/nd4MbaR60GsDoNiuBio3/84AFcd/sezdltFiUBtkve4wk7K?=
 =?iso-8859-1?Q?4QF0cHPpI5xfCq544Ciwoaa2iSmKa1zxWzli4hHoECbtKxQ6Op2FE4mcBD?=
 =?iso-8859-1?Q?1Mgjgcy6AImJ+rZA46BT/lzkOP53mNR0sVyJUhsbSCnCCq0ISYtH3Yk6vx?=
 =?iso-8859-1?Q?yZ02glzIdS5g7w6Ax/pWmeAyOpHaKU778QL05DJ2U8MZjqlIpTxpj5lZ9W?=
 =?iso-8859-1?Q?d38K27Kor8fqlrMag1+BFWURLLQHoMSEDTEJVntpZdsmf/avVR6d8q8q3c?=
 =?iso-8859-1?Q?ujI5LKIrhim1j8H4mshArbEoIDY9w+uM+ssfx/18e+MNspSs6eJdXExhZ3?=
 =?iso-8859-1?Q?uZeoehV1efmCTLmbfx11x15xq3GQpBMfRRH+I0YYP2zgU93b59gSc8VSCT?=
 =?iso-8859-1?Q?gl2AVn7oTTSQkvFdXS+KcCeNilc3Y5CiAfWecvK3TrO1vU/X++eAZao8/r?=
 =?iso-8859-1?Q?dhqyXABtgK2HE4/qLMPzs8wz6nYJOvPPbFQa1vF2V16gjpf5LZASMqz5cU?=
 =?iso-8859-1?Q?EoGsyHWBClxt5gwyfLH5FgfVylvtk5mNVrNxm9/rH3sRFSFvGiqF4zDwZ1?=
 =?iso-8859-1?Q?J8e5gZqu7TltQrCMTQJUCaMTV/5KErSpEZW0RL1uSKxfGnnC9dk9USzWf8?=
 =?iso-8859-1?Q?ZBBF5aN7fiIWgQJDuNSDfnSMEDlFxj5h2CaDe92s08PlgpQQvFEJX7mzNP?=
 =?iso-8859-1?Q?5JpsNWmdzS6DoxBHhcSwi2jYRmZrRr4fFJNEGEbs+ASNawNhSMLsCkVSZq?=
 =?iso-8859-1?Q?x1ViPtJRom6sdcKy2r+IUf5sc8hCo9A15D1Z/b14YoVCeLSCGgBniEWA7U?=
 =?iso-8859-1?Q?RoS6cRwVTZmncCrno5N8n6qxH/Jq5t9FHOP34Q0+R8Roewr3MPmo+vNmZ+?=
 =?iso-8859-1?Q?p+NZPNzvClXiJ0d6z9aV4Rd9e9QA4ErzZo0s7UZxooQnrB1+kAomrv7Eso?=
 =?iso-8859-1?Q?AiS0A0y5LhAuLqwqbIR6uma3hlWOj9wk4EVQzsan89T9PnfbJ2uQEJ0KjD?=
 =?iso-8859-1?Q?9snDuNFhdZg/lE3ax9Ph0S96vEcRmBVnNFXInvWBlGTwDxFxkw98J9h4eh?=
 =?iso-8859-1?Q?KAk3m/iZ+yWgH7mYLuYaDJ5YUodWLnWE+cfUxOMdqDx3VYTqLrDEWmfk3e?=
 =?iso-8859-1?Q?CdOd6NbV9wh0Wbzv4YW4RgWBE9EJ9xOwcGxmKmuLXrsMdm9kJ4p9MyHyyv?=
 =?iso-8859-1?Q?Oc2k1QwVRAJVItshzfMaDBQTHR5Zz81exiIgcNcc8QyxurFApOHAYd/vtO?=
 =?iso-8859-1?Q?tsSSjtZ4Koxzn0DA0RK8YSvnpgQLBsrVOOUGNJ5KMBUWYyAqLsMmkPRRQP?=
 =?iso-8859-1?Q?d6tnkUE949b2RB8X/CaMISA5LDN+skAx+xeVfkmED5SGwpCECP9vdVwY0r?=
 =?iso-8859-1?Q?2jswtFI+6LIIXIGN14ZyY1RYNRep9dt9xs+OsNQanp+0r97eQ2L/J06LPj?=
 =?iso-8859-1?Q?y28fwDP68udHl5h5nYWi0ZSVGtHiANxDavZ9HYJSfLbOJ3M+711/7QrlZb?=
 =?iso-8859-1?Q?fO0pVG/ssvxTtBSQ8QiyVxnY2fbuilQc8vh7UdwKnTt5N2Oc0xAfN6yogB?=
 =?iso-8859-1?Q?nEfKPaeGsp1qncsdHlmz7UO1SLe6oRbJ9nJOL7/PgsdOR9Fiwwo1QMHsb7?=
 =?iso-8859-1?Q?nLoRcGExtS98aPbWIMv0SG5vakHXkCg/ZUYDIq0NJRPhCU?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: JsdOjDmU1I7TsjVe7GaxsWJdC/UPDQpir6NhbfonC+QE4hgiGWhmsVe0E2u5JdBGbeBB4vvWc//uy90HGPwU6qff5Y82t99znMWxZ+c3UI5v/ZoZ0Av5P0VFQt5CHp9ZoO2nwtehQtEqzQV2c45/u36tA2TMY7VSQh6HRLP9onCVh2L8fX3tHawXveUvk77hi9WotcAq6mb8cHii9MC+WwHUY4C6s6DWtbihI9ndsq5jvA18p1PM28VEJLeLY6IIW/5OdHw4wPJoe+SDrQtVJFPu8JG5nzbuDW4Rz1SUl3QV44fDQhqw3uWkfy4Wktjr172Dfl69YnriN2v3bYxfeQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 87322233-f895-4e2a-03a9-08df4fa231bd
X-MS-Exchange-CrossTenant-originalarrivaltime: 01 Dec 2026 11:56:54.7545 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: vPDNdrdea6dgCvk1YV+mxBiHlV8AsEUKixid1bEDZa0hfxSfdqPOqtgMEA+otuky8GiorXJidW8XNCDo9rfhKQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7587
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
> From: Srinivas, Vidya <vidya.srinivas@intel.com>
> Sent: Friday, November 27, 2026 9:01 AM
> To: Ville Syrj=E4l=E4 <ville.syrjala@linux.intel.com>; Shankar, Uma
> <uma.shankar@intel.com>
> Cc: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> Subject: RE: [PATCH] drm/i915/cdclk: Fix 2 PPC hscale adjustment for min
> CDCLK
>=20
> Hello Uma and Ville,
>=20
> Thank you very much for the fix.
> Tested-by: Vidya Srinivas <vidya.srinivas@intel.com>

Pushed to drm-intel-next. Thanks for the reviews and validation.

Regards,
Uma Shankar

> Regards
> Vidya
>=20
> > -----Original Message-----
> > From: Ville Syrj=E4l=E4 <ville.syrjala@linux.intel.com>
> > Sent: 27 November 2026 01:12
> > To: Shankar, Uma <uma.shankar@intel.com>
> > Cc: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org;
> > Srinivas, Vidya <vidya.srinivas@intel.com>
> > Subject: Re: [PATCH] drm/i915/cdclk: Fix 2 PPC hscale adjustment for
> > min CDCLK
> >
> > On Fri, Nov 27, 2026 at 12:40:32AM +0530, Uma Shankar wrote:
> > > The horizontal scaler filter works at 2 PPC, but still needs a full
> > > clock for a fractional shift of just one pixel. It doesn't shift by
> > > two pixels and re-align the taps, so the extra clock doesn't average
> > > out.
> > >
> > > Bspec now documents the downscale amount used for the min CDCLK
> > > calculation as:
> > >
> > >   hscale_ppc =3D int(hscale) + min(1, ppc * frac(hscale))
> > >   downscale  =3D max(hscale_ppc, hscale * vscale)
> > >
> > > Compared to the empirical formula we have now, the fractional
> > > penalty is capped at one extra clock, and since the scaler filters
> > > vertically first the penalty does not multiply with the vertical down=
scale factor.
> > > Update the code to match.
> > >
> > > Platforms without 2 PPC (ppc =3D=3D 1) are unaffected as the formula
> > > then reduces to hscale * vscale.
> > >
> > > Bspec: 68858
> > > Fixes: f69946f6d891 ("drm/i915/cdclk: Deal with 2 PPC hscale issues
> > > when calculating min CDCLK")
> > > Tested-by: Vidya Srinivas <vidya.srinivas@intel.com>
> > > Signed-off-by: Uma Shankar <uma.shankar@intel.com>
> >
> > Looks good.
> >
> > Reviewed-by: Ville Syrj=E4l=E4 <ville.syrjala@linux.intel.com>
> >
> > > ---
> > >  drivers/gpu/drm/i915/display/intel_plane.c | 42
> > > ++++++++++++++--------
> > >  1 file changed, 27 insertions(+), 15 deletions(-)
> > >
> > > diff --git a/drivers/gpu/drm/i915/display/intel_plane.c
> > > b/drivers/gpu/drm/i915/display/intel_plane.c
> > > index d23de0f34e4b..4a430d6a0ba9 100644
> > > --- a/drivers/gpu/drm/i915/display/intel_plane.c
> > > +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> > > @@ -266,25 +266,28 @@ unsigned int intel_adjusted_rate(const struct
> > > drm_rect *src,  }
> > >
> > >  static unsigned int hscale_cdclk(const struct drm_rect *src,
> > > -				 const struct drm_rect *dst,
> > > -				 unsigned int ppc)
> > > +				 const struct drm_rect *dst)
> > >  {
> > >  	unsigned int hscale;
> > >
> > >  	hscale =3D drm_rect_calc_hscale(src, dst, 0, INT_MAX);
> > >  	hscale =3D max(hscale, 0x10000);
> > >
> > > -	/*
> > > -	 * Double the fractional part due to some 2 PPC granularity issue
> > > -	 *
> > > -	 * FIXME: BSpec calls for doubling only the <0.5 fractional part,
> > > -	 * and rounding it down to a unit fraction. In practice that is
> > > -	 * not sufficient, and we need a more aggressive CDCLK bump in
> > > -	 * many cases. The updated formula was derived empirically.
> > > -	 * This may need to be updated once we have better undestading
> > > -	 * of what's happening in the hardware...
> > > -	 */
> > > -	return (hscale & ~0xffff) + ppc * (hscale & 0xffff);
> > > +	return hscale;
> > > +}
> > > +
> > > +/*
> > > + * Bspec: 68858
> > > + *
> > > + * The horizontal filter works at 2 PPC but still needs a full
> > > +clock
> > > + * for a fractional shift of just 1 pixel, so the fractional part
> > > +of
> > > + * the horizontal downscale factor costs PPC times more, but at
> > > +most
> > > + * one full extra clock.
> > > + */
> > > +static unsigned int hscale_ppc_cdclk(unsigned int hscale,
> > > +				     unsigned int ppc)
> > > +{
> > > +	return (hscale & ~0xffff) + min(ppc * (hscale & 0xffff), 0x10000);
> > >  }
> > >
> > >  static unsigned int vscale_cdclk(const struct drm_rect *src, @@
> > > -303,10 +306,19 @@ unsigned int intel_adjusted_rate_cdclk(const
> > > struct
> > drm_rect *src,
> > >  				       unsigned int rate,
> > >  				       unsigned int ppc)
> > >  {
> > > -	unsigned int hscale =3D hscale_cdclk(src, dst, ppc);
> > > +	unsigned int hscale =3D hscale_cdclk(src, dst);
> > >  	unsigned int vscale =3D vscale_cdclk(src, dst);
> > > +	u64 scale;
> > > +
> > > +	/*
> > > +	 * The scaler filters vertically first, so the horizontal
> > > +	 * PPC inefficiency doesn't multiply with the vertical
> > > +	 * downscale factor. .32 fixed point.
> > > +	 */
> > > +	scale =3D max((u64)hscale_ppc_cdclk(hscale, ppc) << 16,
> > > +		    mul_u32_u32(hscale, vscale));
> > >
> > > -	return DIV64_U64_ROUND_UP((u64)rate * hscale * vscale, 1ull << 32);
> > > +	return DIV64_U64_ROUND_UP(rate * scale, 1ull << 32);
> > >  }
> > >
> > >  unsigned int intel_plane_pixel_rate(const struct intel_crtc_state
> > > *crtc_state,
> > > --
> > > 2.50.1
> >
> > --
> > Ville Syrj=E4l=E4
> > Intel
