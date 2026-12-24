Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4941606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 05:54:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d7YSGFpV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9943910E1A8;
	Thu, 24 Dec 2026 05:54:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0445610E04F;
 Thu, 24 Dec 2026 05:53:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798091634; x=1829627634;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=zrPTTiYpKrfGqI8ArHr97GaamZzGtozdmv8ptLaMkmM=;
 b=d7YSGFpVdoeDNBtDwZKYcsYxpBXnL2unrXqsE3SIJ8vnto/yn/y9Sx33
 EYVsxrE9HBvIiRv/J7QkL34QSiEiMP1Bukn/i7y+fQRd6NUB4zpK0k7W7
 rGzYAfhNG8kpScs9ObC0JH+QYn6/GUVp3GWh9EnlKiTvWcx70Hjt/X4MS
 1vlwrzsQQTmiiispSJJj7QlpIehItUoWjudIKqiiKaN9pzrWjbRT8jJxq
 +tF5DBp0g9E5hDJ8dqymyxwLkihJavWEPAGYr19WHO5xPLJawtSeQ2ksF
 4GtFUp2QQXaV1ORAXgZfm6zzgJT169lSLp2v5f4C9GqRJbbKGHGSzupBT A==;
X-CSE-ConnectionGUID: iA/qPxsGT6u+FnVANn9x1Q==
X-CSE-MsgGUID: lyj78m1DQneshWrM7LLIRA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="251128"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="251128"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 21:53:53 -0800
X-CSE-ConnectionGUID: 8LHJrybXQUarZThcwoDDeg==
X-CSE-MsgGUID: c8UShGdxQliQPNVumb7U7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19988541"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 21:53:54 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 21:53:52 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 21:53:52 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.20) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 21:53:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sPT6E4RGMxKf9IA+JQbvuUO+2nwH41O4lGzix6Iho+yOY99OfsytXCPQCLUKhq6a3qz9QwPJWAkm4ODf6mnZauVafJFez14YktRex0yzsH/woHQx5E74mZy5ciiw/FH0kzc/U5q5Spz49Mf3A/MNJqPQxv6m2pq/hjB9BOJNm6kiXsoMtXqiB1RYSKx2dZR7XVuZ6qCBdCAtPCQ0aTLY19OaayTyfyJt9xPtHTEvIvEf7usdGq4RdSWYRpAR7CfXkBYho2SNxly896ka5z50R0nmNfLjcGikoAHM8cuWqOe+lnQLmKGs1f0m7g8bacgDLL3L3wIUBsNbLIMAQNqnIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7ECoUQp3gagwcYcSZeiYprrVQly/Bhc75nWC4s5f6To=;
 b=QZ/drkayR/Ci4kvcwe5l7aVArbL3SoqmaX+iZl4dQNFHhhXlrrocGqivjeRi7oJrW6LgDj01pOKtrc7z6d+/T0nkRhmucPoukOJcsJL9W/OM60qIIe+LNCu8LdyRdzrMLUv5FlkkEsE+zEfjBLTpMoZO0EWcBgfA1OtyUtJnQn8nUdmk76L50dUAa4Ly9dTmHQFHPExt1f3GgjN9i5kLRpLKLc/Swxtvd7JKSxwWA94bkUXdaq6JpMLgL8qRv087/SXthAPLt9SjGRXA3OIlNm/l6gQeDqFHZXD3Df2eEnHrK4sdorWLoBhqTv54iylyRRTYvyLDNYPAI3VtC0iG3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by DS0PR11MB7831.namprd11.prod.outlook.com
 (2603:10b6:8:de::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Thu, 24 Dec
 2026 05:53:42 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 05:53:42 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "Murthy, Arun R" <arun.r.murthy@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Deak, Imre" <imre.deak@intel.com>, "Nautiyal, Ankit K"
 <ankit.k.nautiyal@intel.com>, "Shankar, Uma" <uma.shankar@intel.com>, "Borah, 
 Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Topic: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Index: AQHdkqgpkj/kfEWcQkKrhFWcNKD+rLdqTS4AgAAARBCAAWL9AIAAAGfg
Date: Thu, 24 Dec 2026 05:53:42 +0000
Message-ID: <DS4PPFE901A304F5C731534028A76AC8940E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
 <SJ0PR11MB5039A1BFD5AEDEEB570B5FE3BA27A@SJ0PR11MB5039.namprd11.prod.outlook.com>
 <DS4PPFE901A304F3FEE1DCE57AE4A903ACEE327A@DS4PPFE901A304F.namprd11.prod.outlook.com>
 <SJ0PR11MB50393111716F9F320F32E0C0BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
In-Reply-To: <SJ0PR11MB50393111716F9F320F32E0C0BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|DS0PR11MB7831:EE_
x-ms-office365-filtering-correlation-id: 0aafa40c-9b95-4ccd-1272-08df6182440c
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261028144727099003|38070700021|261022105027099003|261021123027099003|261102123227099003|261021121427099003|261009223027099003|261026121527099003|261022075727099003|261026140227099003|5023799004|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: Mk3f5QwxEcGW7/CQa3Kb6yOGzheliA/aRf7zE1lul4d2hC54jWDYecUpYY9kdpXrtIFEZ7wHef+y87CmQ9YYPdJJ4VxWXH2cSlco7wFJVqr68W4O+H7dlPtVyUioYWWYHTRMUY7GE5kndeyFzhOKX/foRneGX31ngTEwYHcxEP078pfG0RzAg6ELZ8ceMs6syLzIjM5SLwX38b95/Cd+IH3Ign5Lcy/gi1TnL1lWve4tQhmM8255YY284wSE4XpitvTquokak/mTacuVsz1GjzCYI0bcCSQNT/BXeaIKpN0KGz8hFzkuUozRoJ5NqGHBr+Mb5BYT5oSEU5gIE/d7WfgPDnIXD/dGzdQ6lG3gmqCq+Dm/PTfuEEIk+JXnO3ldQBJ1rAVuZJOs6QJifNQTarBVwNMr2ccuihXB/M8FO08bbMviy6v8zXxHWz+nnswQPm2Hy5ZoNzDatJqNA3UOPXZ0h2RdK5a+BaV+76GddJk4dUXl/3i83Y3zaIj5gMKleg+l3/aAjKmrM5+lyCYzD6QaFt/iACYrAJPHE57hgBj6edYEqYYqqPes+VMyYnqwOr5wujGN4nW0m7WVo8rOR5+ALUROoW2LwB+pqLxJwjXHA9cwc6Yy0vnUh+awE57irmYnvKVtlkzOrQduHHbbn219UX7FJQN9QwHOlnq9IEmuBHIuzTW/2H3FaFYIE8fTpe1qgSpiSc1Lyvf8ysSs+7o7YOPds2n6SDTZ5lpWmYo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261028144727099003)(38070700021)(261022105027099003)(261021123027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026121527099003)(261022075727099003)(261026140227099003)(5023799004)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?+G3cy1iha5qS3MDnwsje0LlVYNQysgPn1tmStzQ/iaUWzseVIzkGGeEYPsjg?=
 =?us-ascii?Q?WOyPmEL/usVzZ+GpMN5MiZr4HyKoNZLxhzsuWiZpFr8zmwPTm8m4m37I/HGk?=
 =?us-ascii?Q?9LnrVkjwCo+PbvDAO5uroZbXTmI7eKKvDQOkE4i4UBKpgkmHiKAcRtsmyRrU?=
 =?us-ascii?Q?/wb9P6nbTSr0HVtl3vbNsO7vNjiyIX5dwCFmzyCiZTSxyxX+BnEVpUEdjCL7?=
 =?us-ascii?Q?exA2gjC3Xt5cYMd2JWL9VIpCmgwW3C96eeaW3QGl6vjwvppeI58ju5Es72fq?=
 =?us-ascii?Q?YdqDMZh8w9lmZaC6rhlcmzwq3blUj1JUcaLBCDVz0ca+5ic3f/nfxHCVv1x4?=
 =?us-ascii?Q?arO2yIh+991vyJ7aVMbaaAr+vnuRl3vrd6ZI8CSqHnjTsbsV6GvQS8fBvUT6?=
 =?us-ascii?Q?EiIatsyFm+FYmarmiMF/rnBbEDODJyQhw5u/jQRlnL6hM2cjuByr2t8xtm5w?=
 =?us-ascii?Q?bL3V2QOb5J3hr7UXEOH5Z+YqmLDcV69u1yTZRBZs+HoxoOJHLalSs3YQuHN6?=
 =?us-ascii?Q?lzwqswIMlF/LDqoi0Gq6LgPCFzZj9HpXSXjby90ji0WRpqpd5odRwjgzq7G2?=
 =?us-ascii?Q?4K8rJ5E9tGQxHXFil2Ulid/6VzfBqYgPS/ZIWaliH+nfvcxGvPbiK+Y7i/B1?=
 =?us-ascii?Q?BG4R7KV8WOdH43/PsiMhdPIy4js/q5W/rH+6+wfT3wAohdNy+CsmhfFcNiR1?=
 =?us-ascii?Q?Twv/O3KnFEy0b91jfQDk2s6eih2kfgma/KFk6cMXvwu64Ynq99OtJpAKlDrJ?=
 =?us-ascii?Q?v5QwcIWiiO5XwMqkBTOppU/IvK40AVSnmmkQmfDKnZ/XaVDUYX5DmZMEHSkb?=
 =?us-ascii?Q?G65OxhDmTpa7A8FIXIVXdjTiGVvjizB7mBOVUYe5Ec/EgsnvilkvHyY5101s?=
 =?us-ascii?Q?m8KLIUlodz10RZ74ocTO7YOCgY7OP+nLAbUcyZkeV1ZsQ6tk1Ye8cZFgqB81?=
 =?us-ascii?Q?A7O7K+jM4jlNaxc3T3PM+TRYI9aaGerwdFs9LHMutBiu9IIExt0NjobFygLP?=
 =?us-ascii?Q?OShGZfkOGSgURudM3sPC6Sf24oPzF7BV2n+X2phvbAiQgO8nMhvYw/S2or5o?=
 =?us-ascii?Q?3BU1zfihMZ86YF/u+9nPXoB4+jwIFSmaEj47O599xR2F5RqA8gkAXK5YeKkX?=
 =?us-ascii?Q?l7awcTnT3cQvDgotPAFhPRIw5cGPxmTmcOgWMcHzc7zQP9WgV+TRNcgUbRBN?=
 =?us-ascii?Q?A4IrQRbaqPPH8FIepk0QI6QQ5FqvuTYIlabG9v0nXqwBkc98CkeBtJ95VxLt?=
 =?us-ascii?Q?h1JLEbfWLbpQTdG9d4UZR9MadgECY0NlKo4X+3AQU1J/Cgn/536HtHTWz1Wo?=
 =?us-ascii?Q?ysgGTCwFNMLd23hEyalSvaTq46bN4rh2+MoEbjE9HF4PXgO1AsI8iwVMUtK1?=
 =?us-ascii?Q?n/ONBQF3Pr4xg/dQoaeJxP2V4Gg8K+8d+04XQbg8C5NPb4ybQIPF9RrOslWB?=
 =?us-ascii?Q?llxEvliHIqMRuqFnetqUlwVn4ir3OWOFlu/7dmQa+QXWYKsrWrpRlOORj2nV?=
 =?us-ascii?Q?w58czO3lYtz8d4fAGtn6iwYfXDZ8/Y7aawbr5RnOn9kmeog/jM7ZwQl6xi1J?=
 =?us-ascii?Q?1RcNIsQGVA5nYuvXxsjDvVhj/dXBc0JmIDJc+Sh32Pn1Xm9hmzlpNY/f0ckR?=
 =?us-ascii?Q?5BtOnyDWtgVU8G45p7wykqcpto3iOSwc7nljpQhOmdlGmvqMDFrcnXpbhymW?=
 =?us-ascii?Q?o2ubaLMAtIjjUtBEBwvOWWX+ZhVxZDbiKUDeabGLd+8MDRdxk/olfkw7bm2T?=
 =?us-ascii?Q?3qM5Uy1VNA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: VO8KjyiBaC5mkHVTnxTx93BXU+9uROGwCg4mIsHz4hIJOo3ouiJuQKUlr74MixHMaEadX5CDILPR/e0BooBTiu+UH38df5uFXxTRGb9qTWo2edlO4fHjE5yhfX1+amNTNTDLuaIScMQRU0CGPI3XELYLYDw1ZMfDii0G6v4kawInohrUcNgnvONjL9ODA+DXFKe9SDvJeN4SddorHojhSlyPHAYq17+E33s451vIAZiLuABtpnDtsy6vdpCuMrCWz9Xj3iqQrSXrVW2SPLtmhzrCK153lL/h55Sdlz0/LKw9yXWLeV6MV9CVz1Xejg7IeqjaW0PHCIVN8a7uIyigMg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0aafa40c-9b95-4ccd-1272-08df6182440c
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 05:53:42.4126 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: SWCOEx28Eh8IhU7MhhR1JJCdvrjLz73l0dKOYIicq+om21Nxk2V2LM+g/edcUptMeXdyR4gbJ68OVKiXDCoYJw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7831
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
> Sent: 24 December 2026 11:22
> To: Kandpal, Suraj <suraj.kandpal@intel.com>; intel-gfx@lists.freedesktop=
.org;
> intel-xe@lists.freedesktop.org
> Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com>; Borah=
,
> Chaitanya Kumar <chaitanya.kumar.borah@intel.com>
> Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a connected s=
ink
>=20
> > -----Original Message-----
> > From: Kandpal, Suraj <suraj.kandpal@intel.com>
> > Sent: Wednesday, December 23, 2026 2:13 PM
> > To: Murthy, Arun R <arun.r.murthy@intel.com>;
> > intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> > Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> > <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com>;
> > Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>
> > Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a
> > connected sink
> >
> >
> >
> > > -----Original Message-----
> > > From: Murthy, Arun R <arun.r.murthy@intel.com>
> > > Sent: 23 December 2026 14:10
> > > To: Kandpal, Suraj <suraj.kandpal@intel.com>;
> > > intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org
> > > Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> > > <ankit.k.nautiyal@intel.com>; Shankar, Uma <uma.shankar@intel.com>;
> > > Borah, Chaitanya Kumar <chaitanya.kumar.borah@intel.com>; Kandpal,
> > > Suraj <suraj.kandpal@intel.com>
> > > Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a
> > > connected sink
> > >
> > >
> > > > -----Original Message-----
> > > > From: Intel-gfx <intel-gfx-bounces@lists.freedesktop.org> On
> > > > Behalf Of Suraj Kandpal
> > > > Sent: Wednesday, December 23, 2026 12:08 PM
> > > > To: intel-gfx@lists.freedesktop.org;
> > > > intel-xe@lists.freedesktop.org
> > > > Cc: Deak, Imre <imre.deak@intel.com>; Nautiyal, Ankit K
> > > > <ankit.k.nautiyal@intel.com>; Shankar, Uma
> > > > <uma.shankar@intel.com>; Borah, Chaitanya Kumar
> > > > <chaitanya.kumar.borah@intel.com>; Kandpal, Suraj
> > > > <suraj.kandpal@intel.com>
> > > > Subject: [PATCH] drm/i915/dp: Retry reading the EDID of a
> > > > connected sink
> > > >
> > > > Some DP sinks NACK EDID reads for a while after their link was
> > > > trained, even though they already answer DPCD reads. On some 4K DP
> > > > monitor behind an LTTPR on a DP-alt port, every EDID read about
> > > > 100 ms after the link was trained gets an I2C NACK. The connector
> > > > then only gets the
> > > > 640x480 failsafe mode until a later probe happens to read the EDID.
> > > > drm_edid_read_ddc() retries the transfers only for a few millisecon=
ds.
> > > > If the DPCD says that a sink is connected, retry a failed EDID
> > > > read a few times,
> > > > 100 ms apart, before giving up. Sinks whose EDID can be read right
> > > > away are not affected, and for a connected sink without an EDID
> > > > the detection takes 300 ms longer.
> > > >
> > > > Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> > > > ---
> > > >  drivers/gpu/drm/i915/display/intel_dp.c | 27
> > > > +++++++++++++++++++------
> > > >  1 file changed, 21 insertions(+), 6 deletions(-)
> > > >
> > > > diff --git a/drivers/gpu/drm/i915/display/intel_dp.c
> > > > b/drivers/gpu/drm/i915/display/intel_dp.c
> > > > index a4c70a8133df..f4c9512590aa 100644
> > > > --- a/drivers/gpu/drm/i915/display/intel_dp.c
> > > > +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> > > > @@ -6372,11 +6372,17 @@ bool intel_digital_port_connected(struct
> > > > intel_encoder *encoder)
> > > >  	return ret;
> > > >  }
> > > >
> > > > +#define INTEL_DP_EDID_READ_TRIES	4
> > > > +#define INTEL_DP_EDID_READ_RETRY_MS	100
> > > > +
> > > >  static const struct drm_edid *
> > > > -intel_dp_get_edid(struct intel_dp *intel_dp)
> > > > +intel_dp_get_edid(struct intel_dp *intel_dp, bool retry)
> > > >  {
> > > > +	struct intel_display *display =3D to_intel_display(intel_dp);
> > > >  	struct intel_connector *connector =3D intel_dp->attached_connecto=
r;
> > > >  	const struct drm_edid *fixed_edid =3D connector->panel.fixed_edid=
;
> > > > +	const struct drm_edid *drm_edid;
> > > > +	int tries =3D retry ? INTEL_DP_EDID_READ_TRIES : 1;
> > > >
> > > >  	/* Use panel fixed edid if we have one */
> > > >  	if (fixed_edid) {
> > > > @@ -6387,7 +6393,15 @@ intel_dp_get_edid(struct intel_dp *intel_dp)
> > > >  		return drm_edid_dup(fixed_edid);
> > > >  	}
> > > >
> > > > -	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> > > > +	while (true) {
> > > > +		drm_edid =3D drm_edid_read_ddc(&connector->base,
> > > &intel_dp-
> > > > >aux.ddc);
> > > > +		if (drm_edid || !--tries)
> > > > +			return drm_edid;
> > > > +
> > > > +		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s] EDID read
> > > > failed, retrying\n",
> > > > +			    connector->base.base.id, connector->base.name);
> > > > +		msleep(INTEL_DP_EDID_READ_RETRY_MS);
> > > > +	}
> > > Internally in drm_do_probe_ddc_edid() a retry for 5 times is done
> > > and on explicit to that its 4 time so 20time but with a delay after
> > > each 5 try which happens back to back. So can adding delay between
> > > these internal 5 retry itself help rather than adding an external 4 r=
etry.
> >
> > That changes the behaviour for all drivers using this drm core helper.
> > I am aiming for this to be a i915/xe driver fix.
> >
> Would a TODO/FIXME help in keeping track of this out of spec WA to get th=
ings
> working and not leaving the display in a bad state ?

Sure will update in the next revision

Regards,
Suraj Kandpal

>=20
> Thanks and Regards,
> Arun R Murthy
> --------------------
> > Regards,
> > Suraj Kandpal
> >
> > >
> > > Thanks and Regards,
> > > Arun R Murthy
> > > --------------------
> > > >  }
> > > >
> > > >  static void
> > > > @@ -6478,7 +6492,7 @@ intel_dp_update_420(struct intel_dp
> > > > *intel_dp) }
> > > >
> > > >  static void
> > > > -intel_dp_set_edid(struct intel_dp *intel_dp)
> > > > +intel_dp_set_edid(struct intel_dp *intel_dp, bool retry)
> > > >  {
> > > >  	struct intel_display *display =3D to_intel_display(intel_dp);
> > > >  	struct intel_connector *connector =3D
> > > > intel_dp->attached_connector;
> > > @@
> > > > -6486,7 +6500,7 @@ intel_dp_set_edid(struct intel_dp *intel_dp)
> > > >  	bool vrr_capable;
> > > >
> > > >  	intel_dp_unset_edid(intel_dp);
> > > > -	drm_edid =3D intel_dp_get_edid(intel_dp);
> > > > +	drm_edid =3D intel_dp_get_edid(intel_dp, retry);
> > > >  	connector->detect_edid =3D drm_edid;
> > > >
> > > >  	/* Below we depend on display info having been updated */ @@ -
> > > > 6740,7 +6754,8 @@ intel_dp_detect(struct drm_connector *_connector,
> > > >  	intel_dp->aux.i2c_nack_count =3D 0;
> > > >  	intel_dp->aux.i2c_defer_count =3D 0;
> > > >
> > > > -	intel_dp_set_edid(intel_dp);
> > > > +	/* only retry if the DPCD says there is a sink */
> > > > +	intel_dp_set_edid(intel_dp, status =3D=3D
> > > > +connector_status_connected);
> > > >  	if (intel_dp_is_edp(intel_dp) || connector->detect_edid)
> > > >  		status =3D connector_status_connected;
> > > >
> > > > @@ -6782,7 +6797,7 @@ intel_dp_force(struct drm_connector
> > > *_connector)
> > > >  	if (connector->base.status !=3D connector_status_connected)
> > > >  		return;
> > > >
> > > > -	intel_dp_set_edid(intel_dp);
> > > > +	intel_dp_set_edid(intel_dp, false);
> > > >
> > > >  	intel_dp_dpcd_set_probe(intel_dp, false);  }
> > > > --
> > > > 2.34.1

