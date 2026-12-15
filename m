Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C159A606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 21:35:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HH885L5T
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 452CF10F6C8;
	Tue, 15 Dec 2026 21:35:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DE6F610EDB2;
 Tue, 15 Dec 2026 21:35:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797370535; x=1828906535;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ZCa2LYchZFAnBJ3bLzuc4g+rOC4XuJNL688uNXQ2/Bk=;
 b=HH885L5T0Oye3QGaBDClSzeyb1mr9K20K7XnNwvVrmG++d3oLR3P8OUs
 jT2y9JjjlNbXMfg7N5M3Z7RmouYT9ufrkq1mk+EizPwESxBE8cFfXAmeM
 oG4sVhWmtOHP8dp1suV9PfrI3MqT0c2qQzIyQR7Tk37f4Zh8urNhpvk4V
 PvPFcbt1BF7yXQQif38yd63LUiUuPD5s9zwZsopHnul8mdZQbPPala/vd
 LSwthVfjU5wYVPOMwGRywJYHEICVXjcRWb9WqTSkkKFJMlPeHnR+5fYET
 UUr22LLkylQkAMCa6kL/KparNwlpTeVA0AZuXY/P36NLb7pYBHhy5zhMq g==;
X-CSE-ConnectionGUID: y2eI/549QgGTQYkW87Xt2Q==
X-CSE-MsgGUID: q7bMb9pcRuqXjOk2Yl/IWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6366896"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6366896"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:35:34 -0800
X-CSE-ConnectionGUID: Pc5eefZyTsaT8pRe/Hd3bw==
X-CSE-MsgGUID: Oh2ymxgfRmCt/Dmqi/MbRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17812627"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 13:35:34 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:35:34 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 13:35:34 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.9) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 13:35:33 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GvHgEn0ZIJeKAXZb3tvJipxLogKHRz27wD4zimANpy+Q2Rl6b0WFM5G9D8lF5CagSu39j3yAPK58ugxy+31B/6cZP9YmLUgAMx3mI4Fs1IH1pGWrTBdhWguYJ5PZ7cJDQ6zX7eTvniy/SjqIBQEeY9gKHuw6+XBzzpYtKwKRGadwwkKj2BCk0BOOMPA4X92IgzHEE6c+Ji/Hsyp6Z7QNz23xnT9MwKBkFpwly8tqe1Bpn8JXZ5SkuBZV4FC6sboNfp31tZrlWuQszi/Eb2zoi/57v1JJiuQMPPCKkp3EPhZnRw0wFREgdqC93fa5KOCAM7ZO7b6a7tJ2jE+Ursy9ww==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZCa2LYchZFAnBJ3bLzuc4g+rOC4XuJNL688uNXQ2/Bk=;
 b=nuzGd4w4tMgjFt9sr1q5OhVOEIktuK/nxJZpSzSQ8WhvINXYp/JmWsoISRzVZTmNjQ3rsxvPBhSeLcQw/wypg9xQGZqWjmnxZUM6FXOw7fomaxyQzkl9ok6o5ddt4dw5MY6xVFAa1ACzE1EvmL/MtfoyLKVt7rbi+ykdZnKvS+1F1Cw9TthB772ZXt2cOxS9Qh0yc8fwA7Y3gSWpieqJB+HTxXFGW2UUxShCiOmH8zB1lkzeO/vYbU+PZvay7jjJ53mUXrKbXW9BsOplCG0TBm5JA2ocy1vAK2MiTzjOocjc+HmRmd2KreSTgninIpNSGHOfVcFnXeScRpHeM/0/kw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from BL1PR11MB5383.namprd11.prod.outlook.com (2603:10b6:208:318::20)
 by SA0PR11MB4751.namprd11.prod.outlook.com (2603:10b6:806:73::9) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 21:35:31 +0000
Received: from BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1]) by BL1PR11MB5383.namprd11.prod.outlook.com
 ([fe80::4277:f517:aed1:ff1%7]) with mapi id 15.21.0688.018; Tue, 15 Dec 2026
 21:35:31 +0000
From: "Shankar, Uma" <uma.shankar@intel.com>
To: "Borah, Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: Gil Dekel <gildekel@google.com>, Sean Paul <seanpaul@google.com>, "Samala, 
 Pranay" <pranay.samala@intel.com>, "Sharma,
 Swati2" <swati2.sharma@intel.com>
Subject: RE: [PATCH v1 7/8] drm/i915/color: Mark plane color for update when
 force_black changes
Thread-Topic: [PATCH v1 7/8] drm/i915/color: Mark plane color for update when
 force_black changes
Thread-Index: AQHdiIoD2yTjHcSyl0G6IBDqWw5Vxrdepm5w
Date: Tue, 15 Dec 2026 21:35:31 +0000
Message-ID: <BL1PR11MB53838ABCF0892E9A604163FEF45F2@BL1PR11MB5383.namprd11.prod.outlook.com>
References: <20261210091340.1257377-1-chaitanya.kumar.borah@intel.com>
 <20261210091340.1257377-8-chaitanya.kumar.borah@intel.com>
In-Reply-To: <20261210091340.1257377-8-chaitanya.kumar.borah@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: BL1PR11MB5383:EE_|SA0PR11MB4751:EE_
x-ms-office365-filtering-correlation-id: 2c71f08a-ecaa-4c40-0674-08df5af35818
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261021121427099003|261021123027099003|261102123227099003|261026140227099003|261028144727099003|261009223027099003|261022105027099003|11063799006|4143699003|56012099006|5023799004;
x-microsoft-antispam-message-info: OJxKrrUNyUGv1IxhfS5JAa2zvXyOiKzeTWS19VOsjPUKDjY7DQkti8GJRRkzC1gjAO8sG2kT7X2U+km0CaFky5TlA3IG+6+Nh5T3SK5qrc/g+H4TUrqp01WOPRz2PwQId+shpsUoqnUT+f6UnBbi+XA7XV8G/FdElC7ZRkQB9NqF74FWzEsIi2sPQZgD7JojirPV6t1msoIMm59jmwkxCLhrmqKsolvdB/59FaKILgm6VC1vbq8qYX6QKt2YLl1bMknusfPr5C3huGUww6rl55GQ/bDqwL3+lK7g4ISzL2uj/NFpQa7p3S/0ulA7Q7yvSv8DQMBfyZsnyFV9ZxIJLXtYOo9vnKmUWTpzdLPsmwzorSXwTfmVkFg93LO88Pwp82plTG6BHCkeyUXx48oyNzgtgUudQu1uQq7OKzSGLi+tgaFc9MTm+Dp6NaMcIK3blUhOAMNnEq5Wv/RB6Zrqijc09iY8fxdiRb1Aw1nnEWN8neTZnB9m7ZRFah32hXIhD2kSAZ24yYT23q5IWZxyMZPtovqC9g/3eMlU31NJlgw5rG6VeUEr6OSFNpv0GMJtFlmROOjCuZFXlucA0P2aoDM/8Lx4RHdb/QvCbo2WmOwz8rIBBGzUCB/J7ubpBIaqE4hteUaoc5N+xTY3EZZqurqBmSO7xHL01OfR9+7GrhptnD6lNRw6Xi9Rn+UUarL70xS0T5w5BSl6LXViH6ae+IJJxiZaymUgM8pby+CPkDM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BL1PR11MB5383.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261026140227099003)(261028144727099003)(261009223027099003)(261022105027099003)(11063799006)(4143699003)(56012099006)(5023799004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?guU8UYbHDsDVjRDLP3iSVCKqrB2DsrHVKTYVMWYNUJQo8wHMxxQc0EjLCmKf?=
 =?us-ascii?Q?1qYmc+ia9cC3Pr5hb+dMevpb6WKLN6VentfBjqwOYJdiz6+1Jnu43U2zVMTa?=
 =?us-ascii?Q?ezPQcu4OyIEfxSRXEHww6u0phuSvEBIT7S8QIu7VfmVI1HIqg3ruTp+rnap6?=
 =?us-ascii?Q?QSotIyjkRZqlVPcZBsfd1Q7vqmzI+eb8jpBMAthPyApbqwwEVglpIJIavSYh?=
 =?us-ascii?Q?Llu4CRLHIWSe6prosXpWqk96npeAfTiyk+JgWymEo5Q7C41ibmlh5XRcj2cp?=
 =?us-ascii?Q?NxxEjJ2N6PkHgK/ZkckOxREXDczY8lmZbFHmmFRW/3X091shqM1Mp4DrB3PV?=
 =?us-ascii?Q?Ag9p9/1j0OxgROUBp1ZoV0RTQ4VY9L80ymG/EIXvDsqxzBJwlwNKKXoWGLo+?=
 =?us-ascii?Q?XwfNkmJNy0HAxZ8OoHI80JiY9DWRfazIQFsDjiiZzMjqpWUayJGms5JVq3Ir?=
 =?us-ascii?Q?M/KKZzVO7zJ//sqilYOuBNoWKvuvtm66U4C9aeqYDPq6leWIXMxYbI6DlJ9r?=
 =?us-ascii?Q?XhmQkX2ysHzzTea3D1Db9HjU6lERZiXvCMixZToKkmx6mDgJd0I+Su/F7gIX?=
 =?us-ascii?Q?5E6Drd4AHwlcWvr0Vvj540+fr/dy4J78dCmzu7Tx5Zc65BWQ6WWn0Fr+9xEi?=
 =?us-ascii?Q?Umm4MwbgRFHmzZkBLZexK1+lO9XYf7eG03GfDEYEar0gRxc2gLY1BzS9OP3r?=
 =?us-ascii?Q?GGqUZhTJv2q8/o2W7+Rfx2YlT3yP76P1ZSXWH/4b8hcIlvzZwrP/a16l1G3H?=
 =?us-ascii?Q?ApK6ZQYbMuAu7fKOhyT2ajYM3ScNHpAu19yY6ezlYz4aAn1xCfUyRY+e+lCz?=
 =?us-ascii?Q?WkPmpElizW/PphBuaJ1NiWejK3zE7CZ5W1g5SPf/P9C7LTGdm2jdY4ztVIWI?=
 =?us-ascii?Q?2vZv4V+8n7RVfO13YZs3Uy3f0zVmr6DapV6pLl5p8QI0GcjshaQUml5w/04h?=
 =?us-ascii?Q?v8TxOqySwaKTEeeg/19/U3/HKlyZlkAhCuuWKXr6YSMLQCIsfy+nPtM7HaYl?=
 =?us-ascii?Q?5FADCZRq8J79RZ5g5G6nbdisLl7Ax7eJMOu3Qqvn0WsIq0IXEjvDOy3Uuuwy?=
 =?us-ascii?Q?dcWvhdsnieSHqJ70Y9QldePmfuz9gj5g7qTjfkdc3oH3c0bCDQcY4hm81IaA?=
 =?us-ascii?Q?qTHgt+nlsa2xK5TOoXf3e7TMEB4Fo8wCZSbDxo5B8M4l53S0nibKzBiqRCbI?=
 =?us-ascii?Q?DJegBDVzrGTVVuioTp4y1og0O2bOc9Ax9rNam30cNG5fApvCyRTRk6c0zu06?=
 =?us-ascii?Q?7ta90Em8UG779jka9BIxODuwLGPeBXxdeIwm8+g9QTRGwWzxSNPqGYqnw4fx?=
 =?us-ascii?Q?SJLcGQvSLlrjoAHt3yvuv2E7cd8RDY+w8Cs33Gk1M28BVa4znDKNG0ZZmBCb?=
 =?us-ascii?Q?dVcnxFn4+FyUYlB6VskXq/gr/dStr3Z+IgMjN3YFe0XA+jnWnY99yxO74/hP?=
 =?us-ascii?Q?XnkTj9+VXXDk+1FxAHjk+pGkW0iPK+tDk0igGkxQR1ZMyuHC+QnODodk8qiA?=
 =?us-ascii?Q?vkEpTVzAMaGS9wBzX/W7yWlAQx390G4eCIfSpMzHXYFkiJgnwprRfjZ0Ky57?=
 =?us-ascii?Q?tCpFYBoSlItnpfvOIOt9xpzWIaUd9BXbaTkFSGSNGBEpc2Cj+rDQsVPAz+jM?=
 =?us-ascii?Q?1YWQikZPmFkljYRokU8ejlyWOIkVpctkNj4ohGs8caUOIAHn7bEGe2htIqpx?=
 =?us-ascii?Q?4/xIkWDuYRWAHjb+v9rcKfvi8/XLHkq3v0EJDf43t5ZVxrZ858KLapQXhi+B?=
 =?us-ascii?Q?hXCAcKRvVg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: mSsGm8/B7XoOiv7GqB0djg8wJeu/obCcajQqXmpma0V4zfTGFlI00kef5ufF9yurYpnhtQA1DBLXt5rxjhSlqWVGxvmTPGRSLb7pOSUypGeggCQ3vlK9l0g+vI5uNrzABrWsGcB4IHawcAC1r9JuGKnu9NR7bZpwjiSiLU83IwSGa9OOv+xgbVYl2ThXRSNxA64SXKNatpDyFwAOfuwP0x6wZcbO4AuylTzW5MRcmUDznJ0d4qg2jsfuhA9eP1T1x0uF/ERhpEc4aVI9RlFXk5zPSu/kFe3IZCRBOMqmcTpkHKpcKg+IzOxAKddngSrzBnISm8bUXs3XFE7akCxAoA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: BL1PR11MB5383.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c71f08a-ecaa-4c40-0674-08df5af35818
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 21:35:31.0684 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ziqDKaLuFZumZdlbAEC0N30dvKina4FOOx0i52t8C75dIp1biOOYAvXhl2M8ttldiZbRuN7ALtJkuMObL9VeMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4751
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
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
> Subject: [PATCH v1 7/8] drm/i915/color: Mark plane color for update when
> force_black changes
>=20
> When the plane's framebuffer is protected and can't be decrypted, force_b=
lack
> loads a zero matrix into the plane CSC and enables it. When force_black g=
oes
> away, the CSC stays enabled if the plane has a CTM, so the zero matrix ha=
s to be
> replaced by the CTM, even if the CTM itself didn't change.
>=20
> Set color_mgmt_changed when force_black differs from the old plane state,=
 so
> that the plane color gets programmed again in that case.
>=20
> Nothing uses the flag yet, so there is no functional change.

Agree with Gill's comments the true -> false only change and the separate a=
sync-flip patch.
Please place that async patch before 8/8 in v2, since 8/8 is  what makes th=
e issue real.

  With the private flag from 6/8, this becomes:
          if (old_plane_state->force_black && !new_plane_state->force_black=
)
                  new_plane_state->color_update =3D true;
  with a comment saying the CSC still holds the zero matrix and the CTM nee=
ds reloading.

For the follow-up where icl_plane_csc_load_black() moves into
intel_color_plane_program_pipeline(): the zero matrix sits in the plane CSC=
, but the
post-CSC LUT, 3D LUT and pipe gamma/CSC after it can map 0 to non-zero, so
"force black" may come out as a solid color with a color pipeline active. I=
t would
be good to bypass the later plane  stages while force_black is set.

Regards,
Uma Shankar

> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>  drivers/gpu/drm/i915/display/intel_plane.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
>=20
> diff --git a/drivers/gpu/drm/i915/display/intel_plane.c
> b/drivers/gpu/drm/i915/display/intel_plane.c
> index 7f29e45f511a..e08be893cff6 100644
> --- a/drivers/gpu/drm/i915/display/intel_plane.c
> +++ b/drivers/gpu/drm/i915/display/intel_plane.c
> @@ -839,7 +839,8 @@ static int intel_plane_atomic_calc_changes(const stru=
ct
> intel_crtc_state *old_cr
>  	turn_off =3D was_visible && (!visible || mode_changed);
>  	turn_on =3D visible && (!was_visible || mode_changed);
>=20
> -	if (visible && !was_visible)
> +	if ((visible && !was_visible) ||
> +	    new_plane_state->force_black !=3D old_plane_state->force_black)
>  		new_plane_state->uapi.color_mgmt_changed =3D true;
>=20
>  	drm_dbg_atomic(display->drm,
> --
> 2.50.1

