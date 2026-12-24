Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E13F606A33D
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 05:56:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XGMNyjxp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AF67C10E4DE;
	Thu, 24 Dec 2026 05:56:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BFBC710E35D;
 Thu, 24 Dec 2026 05:55:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798091757; x=1829627757;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=BgUGkmlgaq0ZaFIvOZmwYyO19hTG91y51iu1dxgBGgM=;
 b=XGMNyjxpw/MVYpDwWJMLtyT2nRqNMx318oq/7STG670b79OsopfTjNOc
 eAmc8tt+WRDXREzv4H/Ogos0X7F2tQpb4KWEJIecHRUa4ur9JV7BA8auf
 k8yrctmvecXH8oakwseCH54W474i3GLTyL1ss7rlfEsED2QEnZ+rYhCWd
 Acu04mCcTxe6aJvN28tBP6n4OhfdZwQQ2v9yJAyRbmQCWozjtlqew94Vl
 +qQaNeJZ0mCgtgL+3j0DCW9FSgTomwKb8151fwtbRZFNXpoLihqD8cqUI
 3srTGTO2o5Df5M71q8x8YdV4LN9LjedOmOAEUQUD4MXsuXVY4yy52GalO w==;
X-CSE-ConnectionGUID: moJnvMaaSyuLIvPh4VF08Q==
X-CSE-MsgGUID: l6CZASu6ScCa7hOpiUSXKw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7224134"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7224134"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 21:55:56 -0800
X-CSE-ConnectionGUID: aTgjQ4oPRnyFenFFUmoo5w==
X-CSE-MsgGUID: 9ycHMw91RI+cyoTnNIQgKA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="19552206"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 21:55:56 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 21:55:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 21:55:55 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.71) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 21:55:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=N3omk+ytWAsowMCkm7GaGN6uoJH8IydJcT1FjF3/jVBusXRDCUGKRUNmYdt28HtVXpJSEFyqx5wunivq6UkgDW5NHgvW/UO3C2IuCvLrbS7Q8vWoVYU5BMZNQ5yhJbiJv4r8v7CMW7jPeQpS0TORAEU5mgzOXlH29rqibjlwLr1/4NTWrCCumchhvSB/80TJijDK/wmbk/88CCPQtQLEsCGowUptM8FaprS+BmKVB0NQ5PCkkMC//3QDdlyHsgvz4pwNZekaC5S/tCBLMqG31CwvzOYyTLIo6lfVVoPGi+PV5aZBEN9vu30OGEzz5ZMWHxrzmxqYQirT3/DCAusqPQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BgUGkmlgaq0ZaFIvOZmwYyO19hTG91y51iu1dxgBGgM=;
 b=XOGXL7NG0w6TvGmByVXQ5XrwNqg3U7RJXITCNZ9QNSBQqAEKct8HadwBP7H8kWfZwmyeAu2KBSMix7okHyzrNoqkV5PWGPsDj2oHYZNBmGWk5STFBEiWOL6N56joNQYcyZeeiochENMVTopk12bKUKp0PpOlfltBwPkvhOmnnraK0O8dv+befVlrAP4TfM54EzmSh/QIrWBHdcQ54EaUaAdIzY4e8VLEgg470EE9PkX4uisrOau0+kTp1fQeou0ezGZuT9HFH7tQGfI1InIsZh4+UB8HuvDh/ubFwJ2Xqd6sAYbrqjj0SCoJDgQS7vXa2K+w3Ub5UJC0z4p+NkWZdg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com (2603:10b6:a03:2da::22)
 by PH3PPF7A88A980A.namprd11.prod.outlook.com (2603:10b6:518:1::d32)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 05:55:22 +0000
Received: from SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e]) by SJ0PR11MB5039.namprd11.prod.outlook.com
 ([fe80::d9f2:247d:ca72:fc1e%3]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 05:55:22 +0000
From: "Murthy, Arun R" <arun.r.murthy@intel.com>
To: "Kandpal, Suraj" <suraj.kandpal@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Deak, Imre" <imre.deak@intel.com>, "Nautiyal, Ankit K"
 <ankit.k.nautiyal@intel.com>, "Shankar, Uma" <uma.shankar@intel.com>, "Borah, 
 Chaitanya Kumar" <chaitanya.kumar.borah@intel.com>
Subject: RE: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Topic: [PATCH] drm/i915/dp: Retry reading the EDID of a connected sink
Thread-Index: AQHdkqg6BdFz4xVSkU+87AexJs9QNLdqS3AQgAACXQCAAWCwMIAAAnUAgAAAH6A=
Date: Thu, 24 Dec 2026 05:55:22 +0000
Message-ID: <SJ0PR11MB50397A3D3A32498447C2D572BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
References: <20261223063751.2047775-1-suraj.kandpal@intel.com>
 <SJ0PR11MB5039A1BFD5AEDEEB570B5FE3BA27A@SJ0PR11MB5039.namprd11.prod.outlook.com>
 <DS4PPFE901A304F3FEE1DCE57AE4A903ACEE327A@DS4PPFE901A304F.namprd11.prod.outlook.com>
 <SJ0PR11MB50393111716F9F320F32E0C0BA26A@SJ0PR11MB5039.namprd11.prod.outlook.com>
 <DS4PPFE901A304F5C731534028A76AC8940E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
In-Reply-To: <DS4PPFE901A304F5C731534028A76AC8940E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: SJ0PR11MB5039:EE_|PH3PPF7A88A980A:EE_
x-ms-office365-filtering-correlation-id: d287a57e-ca70-4b1b-2bcf-08df61827f61
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|1800799024|23010399003|22082099003|261022075727099003|261026121527099003|261022105027099003|4143699003|10067099003|11063799006|261026140227099003|56012099006|261021123027099003|261028144727099003|261102123227099003|261021121427099003|261009223027099003|18002099003|38070700021;
x-microsoft-antispam-message-info: AKw9ncNie6wQkWYTao23l40FMPXb+NII8f4n40IkdiJQeOhICkyiDlqlb+78maoVBSC2Fu0dj6oLRhvr4i++arpW5j+oBiHagtr9FVQ0pdK0SVWiEk6EaPn/JA3310+VqYrcam3UNFWWdRxzB3PPzn1pS2fCJByrrk2vY3slniTUidUfC27BDyXoS84gZ7/BVZty0L1mN6rkSTY5woaBnF+dlIcNx0LGfKb7aTss79lf8hj2MRTx/LV0eid/Y/0q5QgKeQwTfTb5iO9IOxDjNydOFjm0DVyFBggCwk3RvZuGtT2xiJX6C6kpzUJE1WQUWt/ExFp5/vmDm61TAw8QTcyC554YoyVXa829yAxjGMBIknkYZSJkiUzpi9eLWuBKpc+QXsed10vnxyqEc/qwMiDQA+jkuX0FZfo8td8YdAaLv5wS12IM7usxw42cYDIbXQAxpLMFdml3J3gy4A9Vp6BcM+yrnBRZvvFlqJ29wbfjam1vP1xrzKbh1GT6AuHOEPPS99kGUSxuC/93gnoChz+wCmPI97jnRl/662WY8YUNLUZThqokoZRkhN06wprAA21GPHWAGDRhudVWanEiZ/fP5LWAY15M8NZVzTt+QneFAEgslc86/HzT13iGN+c2yiRWXUj0ifQKzHup4pHS6mHchzKridVMYnpNL+UL8MwEVovrD+hVkViZ2rPeyBWjjDst8Na8RIff6Gq007UjWpo+BtktX5zrU1WYH+21xi8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:SJ0PR11MB5039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(1800799024)(23010399003)(22082099003)(261022075727099003)(261026121527099003)(261022105027099003)(4143699003)(10067099003)(11063799006)(261026140227099003)(56012099006)(261021123027099003)(261028144727099003)(261102123227099003)(261021121427099003)(261009223027099003)(18002099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?s1QfTOjO21hRsiRXDkQ/mdPPSRoT7s0n0Ng5VWvKPagh4NpAuIANey6y/Ai0?=
 =?us-ascii?Q?/fCVrL4LpbLtxb7vh07OqseIPYT7MBqeXs1R1HdrPykUfnaPOORreOTwTaRD?=
 =?us-ascii?Q?kYIZS/Cq22uCvTbtKu+GuTYUK1lSqtGyVhESsYLpxhUfqA3KynWfi2A7jMA0?=
 =?us-ascii?Q?LeSHk5nDi++jtDFya5F2pFhtbXcOike2h4HkWVSP8ZB1qsmdIxkpTjoyYRQf?=
 =?us-ascii?Q?cW6OS02To9OVPftdWY4zsw67hDTG7DQZVXH/4ty78HQBEh6ry+x1Wh66d5VC?=
 =?us-ascii?Q?8uw0N8n300pKJC+oFpTYziG2P+CmMemdObiPAjBohLkuV/OxmnU7BGUIFUb4?=
 =?us-ascii?Q?T3yVz2kSKpGH4ovtUaOHG9Wke6tLoMK6v4GAwR46UgEn+f10EIJpBnf12gz/?=
 =?us-ascii?Q?eM6+w5K/EspQv93CT0fTij7mehyjVI5d/gb2Ve93Tf7/XRrqQHWllkXW17kj?=
 =?us-ascii?Q?WvfbtlF1zSWG1fSgELmsdE3B+E++RfedGnOA7SlMK1whdCxZk+/PiiTgzVH0?=
 =?us-ascii?Q?TtEwUZx+CRAZVzMXOJu+iuD5CPfWLoI/WEufprCQa/Um0ReBDtoo08aZUdXl?=
 =?us-ascii?Q?lKwCk0kpAKNK3M4orgEsusRDGwfRmtzQfMK87n0Vesv+nrpSjfiY8CdQ2YLR?=
 =?us-ascii?Q?AgMxSfWbRknfhf7xcHvqC+0Lxng4h4cDobFMKUcXB7oPf9+RnB2HjCkFoa6y?=
 =?us-ascii?Q?ZwugwBGIrYG2Qd9QK9SZGqiPWIxUvthMBFh/oyAS0FrezchzmWFZXOq3YD+l?=
 =?us-ascii?Q?OGozoT876dquxy8TeZ1FdZmYqSZhDjaT+XFhUPNBlw1J3c1VPzCMaqabNDBJ?=
 =?us-ascii?Q?YzvHKP8k8R+HxJALcs1nK7L0U5ASub6rnbID861ch+r2o/YQYTTonG8ArA0T?=
 =?us-ascii?Q?9cm9LyKeznB6VAhOcwRaMDrGm+s+HPQlp7Zo2lOL0I5aLM+RReZpy/v3kTWd?=
 =?us-ascii?Q?7gmeQIpfFt0laxwdMZPg7hGtnou/coa9Wsuje5M/UzdX334YQwYGt0EKGxNc?=
 =?us-ascii?Q?LnqWSalgk3OaLwi7wmZcdPHLg3oD1fkgXPnG1eYZlSAV8UESjNiSKwhLjE08?=
 =?us-ascii?Q?nJQZKg0dSiAEmzV8yAZYUqj9UuR3XwOqRwzl8SDZ/8FZ5vIZn9NoZboe24jp?=
 =?us-ascii?Q?QKtrIxB6/UkhDqJgpx5zxXBd4zQ6r947k7vc8jBGJNL5vRIoijfnJJdAR1pd?=
 =?us-ascii?Q?GLuV8KiPArINbnF23PoX0wQvW0HsoSTFBnZhR1KxqSAzqjMtxtvi48C6dy7/?=
 =?us-ascii?Q?uKNAXZlMcmKFw2z1aQONb0LsSDc8Y7npAc9EI0dfrcdsi7APhLk4S6DUr/+F?=
 =?us-ascii?Q?naNqFQc9dPCs2HXNhOhEVwsPxM8sy1gygQsF+KXYId5RDoq0/pIRFZcqPvba?=
 =?us-ascii?Q?S9+gjVPnUJamM2k1hgVpI61kxFiwq5AB3YEkSGSUGSpTrBSN815sgOXO8oCp?=
 =?us-ascii?Q?7Twdz3AEbs2YOktI+w6fL3fK+28GM3txafRwbpPR4HuMxnUy1hngP/IXsxzI?=
 =?us-ascii?Q?Vkyi9xxo+QB9DwZqL/zqVBEcSTKe6Njp9Bt9uEykDTdaP4IY/B8V9lozYDMQ?=
 =?us-ascii?Q?mzD3EXTz2URJSs+eF22V0HluFBsnU8qIi5sea/CU7uDiH4Kj7SqDBDRe9w7o?=
 =?us-ascii?Q?6w3fV3rKzjjEMGBR+lJbV7hO3Z8rktAGSj89Uz0L5oLDoZYDaGJAWzxL0Qq9?=
 =?us-ascii?Q?J9z5QICs17HxA68hpQGsGFSHUDq/iuPPkRRhHrikzK8CKUMhfrozTUTw5+s1?=
 =?us-ascii?Q?JeMxaWi5pA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: kYUtV5qOBm9l/sRZxSFZlHxfh+Xmd04q7U4M4eaYQUdsehqxlS2WS/FTqH4Fr2bWD9mlDiMIXERopwHVBZg7Rkr72I6yXFmlKVGI8b6JDz575Bnsbdx7xyCPzs5PCYI6rVRtzqv4X5msd6r+dCGSZdJKWTKinrtP1HFiwdgdUjirIwBrF94T8lk8VxiLciury+dhpxgQtFRN+Gp+yhT6hCgCQC6xITxZJWWLDoGRBpRNVS4Rpk6lu9TxxKvMNdPlM/Wr/ku2ytdf3b1HCM5+SSHnONHZHJq1MKFt8IYp8CYcrFKxolZ+1yzG7aDT5g1QBV2RGm8xlP+PZH+eBVm0gA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: SJ0PR11MB5039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d287a57e-ca70-4b1b-2bcf-08df61827f61
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 05:55:22.0251 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lpc7trqomcnOc6eB78N/0EZqyK9WYB7EUjLh0ix24/2IGce2vjrEigCfEkfn2LoatHoMHoFjqWDP8sgx6PC+eA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH3PPF7A88A980A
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

> > > > > Some DP sinks NACK EDID reads for a while after their link was
> > > > > trained, even though they already answer DPCD reads. On some 4K
> > > > > DP monitor behind an LTTPR on a DP-alt port, every EDID read
> > > > > about
> > > > > 100 ms after the link was trained gets an I2C NACK. The
> > > > > connector then only gets the
> > > > > 640x480 failsafe mode until a later probe happens to read the EDI=
D.
> > > > > drm_edid_read_ddc() retries the transfers only for a few millisec=
onds.
> > > > > If the DPCD says that a sink is connected, retry a failed EDID
> > > > > read a few times,
> > > > > 100 ms apart, before giving up. Sinks whose EDID can be read
> > > > > right away are not affected, and for a connected sink without an
> > > > > EDID the detection takes 300 ms longer.
> > > > >
> > > > > Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> > > > > ---
> > > > >  drivers/gpu/drm/i915/display/intel_dp.c | 27
> > > > > +++++++++++++++++++------
> > > > >  1 file changed, 21 insertions(+), 6 deletions(-)
> > > > >
> > > > > diff --git a/drivers/gpu/drm/i915/display/intel_dp.c
> > > > > b/drivers/gpu/drm/i915/display/intel_dp.c
> > > > > index a4c70a8133df..f4c9512590aa 100644
> > > > > --- a/drivers/gpu/drm/i915/display/intel_dp.c
> > > > > +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> > > > > @@ -6372,11 +6372,17 @@ bool intel_digital_port_connected(struct
> > > > > intel_encoder *encoder)
> > > > >  	return ret;
> > > > >  }
> > > > >
> > > > > +#define INTEL_DP_EDID_READ_TRIES	4
> > > > > +#define INTEL_DP_EDID_READ_RETRY_MS	100
> > > > > +
> > > > >  static const struct drm_edid *
> > > > > -intel_dp_get_edid(struct intel_dp *intel_dp)
> > > > > +intel_dp_get_edid(struct intel_dp *intel_dp, bool retry)
> > > > >  {
> > > > > +	struct intel_display *display =3D to_intel_display(intel_dp);
> > > > >  	struct intel_connector *connector =3D intel_dp->attached_connec=
tor;
> > > > >  	const struct drm_edid *fixed_edid =3D
> > > > > connector->panel.fixed_edid;
> > > > > +	const struct drm_edid *drm_edid;
> > > > > +	int tries =3D retry ? INTEL_DP_EDID_READ_TRIES : 1;
> > > > >
> > > > >  	/* Use panel fixed edid if we have one */
> > > > >  	if (fixed_edid) {
> > > > > @@ -6387,7 +6393,15 @@ intel_dp_get_edid(struct intel_dp *intel_d=
p)
> > > > >  		return drm_edid_dup(fixed_edid);
> > > > >  	}
> > > > >
> > > > > -	return drm_edid_read_ddc(&connector->base, &intel_dp->aux.ddc);
> > > > > +	while (true) {
> > > > > +		drm_edid =3D drm_edid_read_ddc(&connector->base,
> > > > &intel_dp-
> > > > > >aux.ddc);
> > > > > +		if (drm_edid || !--tries)
> > > > > +			return drm_edid;
> > > > > +
> > > > > +		drm_dbg_kms(display->drm, "[CONNECTOR:%d:%s]
> EDID read
> > > > > failed, retrying\n",
> > > > > +			    connector->base.base.id, connector-
> >base.name);
> > > > > +		msleep(INTEL_DP_EDID_READ_RETRY_MS);
> > > > > +	}
> > > > Internally in drm_do_probe_ddc_edid() a retry for 5 times is done
> > > > and on explicit to that its 4 time so 20time but with a delay
> > > > after each 5 try which happens back to back. So can adding delay
> > > > between these internal 5 retry itself help rather than adding an ex=
ternal 4
> retry.
> > >
> > > That changes the behaviour for all drivers using this drm core helper=
.
> > > I am aiming for this to be a i915/xe driver fix.
> > >
> > Would a TODO/FIXME help in keeping track of this out of spec WA to get
> > things working and not leaving the display in a bad state ?
>=20
> Sure will update in the next revision
>=20
With TODO/FIXME

Reviewed-by: Arun R Murthy <arun.r.murthy@intel.com>

Thanks and Regards,
Arun R Murthy
-------------------
