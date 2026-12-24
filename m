Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEC2A606A333
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 02:49:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UTqE6XJp
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9E81E10E048;
	Thu, 24 Dec 2026 02:49:09 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 78EA510E048;
 Thu, 24 Dec 2026 02:49:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798080543; x=1829616543;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=N/vIGvS5kjNC7mKFhAlzV5QPv9te/nz053ZAZAoZ6gE=;
 b=UTqE6XJp9WRR/RCOAjB2KUFkkGm//usU4ygUST29fMDUDMJuYrTXCO43
 yCJAPuWcf4lyhHfdCwROlgA8JKkz1qMOkkc8hfEx+tXFMWe8Nl8ml1w8t
 y656l6evs74uxM+TKXUCdVKKMerQ8hX0FDutaeq5v4d4XsUUm7lQJo9os
 tyV4EkENCfy9wueIEvN8FxAhNDZbmtPaeZv2tnFE53EVIYvDgoUFmp/ei
 NjPg9nfkoNco/7R6uC5NXqkWcFAV42ErKBgtCE8+EeS0hITBjws2dtEgf
 DasGeATXD/iX0RN6TBuuiAfXsdCgkdxjxvfNHP6Ah/zwtR47ZLTvJHLLD g==;
X-CSE-ConnectionGUID: s3GdhNEdTH+a6y5z4b4k5Q==
X-CSE-MsgGUID: 6VfikrQOSG2iMmV4IkVctg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7158223"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7158223"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 18:49:03 -0800
X-CSE-ConnectionGUID: joeGXp7UR1yuP99WKXiUgg==
X-CSE-MsgGUID: vhNO6GdJRRGWOBEwt3ox5Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; d="scan'208";a="16596208"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 18:49:03 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 18:49:02 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 18:49:02 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.52) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 18:49:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kwf75X1NDtO6Bg0+2kBrA72wWDBr+ZtMSElj3xn2exno0WofyprtMJVQbZ+Z5znXTnpAqNDY19Et381kwHOQ+H4Lh9nDIZpFjJ4zAw8GI3fQGtt0AfQhZxfeaAzR9nGjzhqSoEwbzboM4NPq5Z7/L9SAJ/u/QR9RsOsRbo5yLZICpu5RQCWnKdnbil9It8Gr6RjyeAcarTa4uHD0z8kPjtx2opIEy7rSn1vEbYTSNFRzjjF8pZY8hb8Ip/8s2xbJLZPwkakmpGo85Z5aONXJkpRkj5n6doFB1GtHEPCxBWsHMao1Ii3ieKVLjzdG+LVWkkd2BHBLgMkVYjKp/JIUHw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=N/vIGvS5kjNC7mKFhAlzV5QPv9te/nz053ZAZAoZ6gE=;
 b=DZ6MWkulPFGWwZ8yTiN+qNCXhsjdbVb88XchD0gQqIct9htPGxl8UhEeq8Qe/gdp+p1d3GSWy3PvBeVe3hIyadi6F7ygGVxjHyoNZsi2NaYo1m9yzKhRGNRDzqP30zsBuDSmhsYRFkyaH+LXwzW2VYphBuDGFgVnmycVnQMVxyclpTjDGRe7ea9kReMVOAPqaeqG+jGDe9bYRHyX36cq0llutjsySp/6wHzA3UjcffEdsLSuia+8rtFe0Ig8/DqPxzp05nvC+4TLJZtfMkim1t2USnFBM+JfrwYWSIPrq0zHr55MRJzPrG80bDaz+UmSiLXnZCnCsx4DZ+qVCfFDZA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by PH7PR11MB8250.namprd11.prod.outlook.com
 (2603:10b6:510:1a8::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.12; Thu, 24 Dec
 2026 02:48:52 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 02:48:52 +0000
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
Thread-Index: AQHdkqEpYDcu9qQtaEeB2qYp/wXHo7dqaoYAgAEP+tA=
Date: Thu, 24 Dec 2026 02:48:52 +0000
Message-ID: <DS4PPFE901A304F11B1759E36DC5E778853E326A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261223054718.1890970-1-suraj.kandpal@intel.com>
 <ayuhiDJUbN_yplKC@ideak-desk.lan>
In-Reply-To: <ayuhiDJUbN_yplKC@ideak-desk.lan>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|PH7PR11MB8250:EE_
x-ms-office365-filtering-correlation-id: aa1c5724-c060-4747-51ac-08df616871e0
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|4143699003|11063799006|56012099006|261009223027099003|38070700021|22082099003|18002099003|261021123027099003|261026140227099003|261026121527099003|261022105027099003|261102123227099003|261021121427099003|261028144727099003|10067099003;
x-microsoft-antispam-message-info: TuxNdXXNhb9RVVxGYLRLs/ll83INQWZv5+NG0PX5jI9aEah2r1Y4EKsF6gdnHULqWA74TfGcW/sj75NrYXjIsdaj6OcYbvIBak7RGk4qkdmtOKnGypT/lKE46gujX1OpHPc7KrV8tpUkvxQNlob9msQAo6HwcxeZIDBt2T6ZLAdBrb30LI55oiUgvnH6fteEVFHgwa/Er0LiMKaRSU1wyA6a+0IQansJq93UwfDPysPl8srt10cUPbMftqqoy0TuSt5R6wDzV9A9KPjp/RGECQvpS7QDRPk1ESdGGLExdMGMRLKl+XQLo9vnZtL5yd6ZZsJEr8dp4+vpD9QP1Uv/CVnJleYK/jmaG1ubgMgTxHpOiPIphWxYyVYpx3LoipCnvKzjhLJHQhizK5NhwA8+1cmHxYAb2xdHiPDZj8q+RV79zhFfbTYaalzHc2ReoMI88GTxIoPwY6vCQdjyx7uve4u0o4PgySaM+T8ToaafbsNxw74QHM/EGSkPhAxXZBb029KotzkpRf+ZnjoebgYSpSLy226k4FmZNNTc6tSBx2xKOJ6oi4DgbP/MpUaYJMgi+lZu/PJff0JQ3L3SekmNDbb0XXi7L+h0oNKWlKvcPCynMcWQ5rL97uu7+7e04YT2/Jej8PTbivzGk3eC3YN6KL7v8aa8A0gTFFl3b5wWDFPnApS5GlI1zsBoxVMhYJalW3w3qInaI2C/YBjUXhz/A00jFQt5N7SU9v+Qzg+L3W8=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(11063799006)(56012099006)(261009223027099003)(38070700021)(22082099003)(18002099003)(261021123027099003)(261026140227099003)(261026121527099003)(261022105027099003)(261102123227099003)(261021121427099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?X53rg34P47C9vFHcCT7cI9yLAHJ/xL6I9/mIZJSET2NpQqraidfns45ohyew?=
 =?us-ascii?Q?dIQkjuXkfEUx10KNF25smzumjKh9TaNdn0ilYEh44Xlm26hHOryy6ERhNReA?=
 =?us-ascii?Q?XsOWkRO57vJ2hcy70c+ziVPbS83bn/FGJBZ+oA13Zm5yKzVulFb3g5bn6hyo?=
 =?us-ascii?Q?BmfjjJTi/DwawiVKeI2FgF/V8r4g3+839Y12vq7DyE1vZblF5c96db0Ax5hp?=
 =?us-ascii?Q?DO0LtIQOqAhw+8Uas+/nagOnNA0TjM5Hz7uov9jdl7YfRqczzOAuEYBGhcmx?=
 =?us-ascii?Q?U5CvjQF9thoVqwY3naVBlhjXuD7a/chGhASMhVDgdbg8Rdux+DgQ49aYWyyR?=
 =?us-ascii?Q?Uj8GKNS07epCR6ljnw/k20okQKfJSyHg4M0b7KpIVj4HXojDyYgxnkDWsmbS?=
 =?us-ascii?Q?Q/+XMYSxcKQ/gpWJ+jh3vNFbTq33omsblSE/alRntx/+M8sjxoiSF1WI15w0?=
 =?us-ascii?Q?I8wwEK5v0pGwWZEERD2IWOuw6eK7OiEQt30Uf6fiXTYI8+9reCF3Zk0Pj8nN?=
 =?us-ascii?Q?sS9LRFZRu290YP1oF98kAzN7+6mIzXqhEXwn3/nHzzaEILAKlc9RwkM9iOaU?=
 =?us-ascii?Q?OG2xXeI3J+NNohhcFNMUn62N75oyblS3PT42iOcO86vVJx5Yo0Ybvquiwo44?=
 =?us-ascii?Q?4u3hVirraTZHCDqjVk1L4WraELhFh6aDeBO7UIs4PDtsbki1CduzDFr7eR7a?=
 =?us-ascii?Q?ohoORTsbR1aHQpkEFYcxvlHr/pO4FohcBPEDtYBfnxvhNamMe8AaGvSBhsOt?=
 =?us-ascii?Q?6g2LuvlPqvykk39k2B8SQOm7KllSdfeec+xp0PFnPeuFCsNs91eIUp0xmRn6?=
 =?us-ascii?Q?mQULU0BpBqglffmpM3mHNhf7OdsWyA4vV5zOFYHKuglxNoF6x+dYQOVYYMpT?=
 =?us-ascii?Q?HzH1dyulEB27gHuSlBdA9/mTGa+3WVMwICUGShL0rR/xqvg/BZviOk6c2JbQ?=
 =?us-ascii?Q?Uk9qEZ3XogXVesyChj7UURBWQSqtyidKGpnZooucBGm/TjDWjq3uzUHYd3Bi?=
 =?us-ascii?Q?4hEnIu2OGzgyAVbYcTPBjPsjZ7uh27pzIsWGqLshzxOGdn7FKcgJbog96nni?=
 =?us-ascii?Q?sdEMIv+J/Mqh/UxgkqmSh3Fgq647jXoaItKwZNpbOCsAxUW0Qc0M2KYuV1Uq?=
 =?us-ascii?Q?XLNqB17M4rmJsFAtc0kTdRv6Un1fuVTxe6MAohuONDrnquVt4TPyIlQjSzBQ?=
 =?us-ascii?Q?FopcTeRhOS3hTwVu9Ja+X6THLYxNWALeiSnuSplWCLa/n4stw3owCWPYOQ9x?=
 =?us-ascii?Q?+TA9yORnPdpZFu6V0HngFvMtkL+cf8Y/hqX64pCOZJvnUuOgiwAMRQszEpVv?=
 =?us-ascii?Q?yrGXebnAtoEc6807EHIaqvLDOVySx7CvObF+pBlzKZErq+1VFKldzdDhGH+Y?=
 =?us-ascii?Q?KEUAXwQxG4eeFO2N1rAcRqmOxQNVaNYSum/zhAaHvUZ+7hvb1q3m/DnlYDlZ?=
 =?us-ascii?Q?ChtAbh6Ir78QGNYA9nvoenOGRR95/8kQryJCjtYJqTBvdAghixvdB8IUfkkP?=
 =?us-ascii?Q?OXzIrQWYymrVnITw/iZo91wKO0wAqjv8u21Sb5IaDffXa2soRNMNCjiyfGlB?=
 =?us-ascii?Q?fr5mY4IOOnsQnTq2odUE26lPAgd5YdgRXQ/GHeT1VjmllWiin/94clfIZZNS?=
 =?us-ascii?Q?WuLLEGmQ7045L2jLfPVHiaGb7hWMZ1lev3MJvbA53EhGvVUR1uM37LNOQUo1?=
 =?us-ascii?Q?T6w84xBqCVK/7e508tdLi/Lq/Ud1QMgO75mqRI2zzKzFLb60HOr3J22Z1nfc?=
 =?us-ascii?Q?0eDGq0xYrA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: TGAQgeVmoG70q38zjqwu+nhjwYepDcujSaf363JCFAKgnfkMeuM+6ffC4AL3pIpyAPdsvxDDWGCUG3xiRUASlHU6VFLQxhz+fPmpxxjQOrvie3211POEreQfYlKcaUTXLuTIso2nPKP6KuAeK8/jAuH3Rhr4/woeXPqJ7fJY6KlIDvpX53P/K6n11FpKtPJujj3SmK62lgkBrBnj/FdEyPpEep+/zpcRcfVPm9qtg1IXooYbUZ5QXgDuXWOV62qp/XKU2reKbp39DT8sqjar+Qn35vo3gK3K4Eyg69jVu5XnU25+fr/nnlx5NgtGe5om0pj/ssd1Dw6TmGwJu2B+Zw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aa1c5724-c060-4747-51ac-08df616871e0
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 02:48:52.4299 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: rOEqrdH9JC93IP1OPQGgWIWr8ebjw9OGoDDeldKGqjTLBBfNJ9m/UbHxRWGEiNOZT2vJQ3k9Zb1E+TWX3vgsHA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB8250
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
> From: Deak, Imre <imre.deak@intel.com>
> Sent: 23 December 2026 15:55
> To: Kandpal, Suraj <suraj.kandpal@intel.com>
> Cc: intel-gfx@lists.freedesktop.org; intel-xe@lists.freedesktop.org; Naut=
iyal,
> Ankit K <ankit.k.nautiyal@intel.com>; Shankar, Uma
> <uma.shankar@intel.com>; Borah, Chaitanya Kumar
> <chaitanya.kumar.borah@intel.com>
> Subject: Re: [PATCH] drm/i915/tc: Disconnect the PHY synchronously only i=
f
> the sink is gone
>=20
> On Wed, Dec 23, 2026 at 11:17:19AM +0530, Suraj Kandpal wrote:
> > Since commit c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left enabled
> > in DP-alt mode after the sink disconnects"), disabling a TypeC port
> > disconnects its PHY synchronously. This is so that a port left active
> > in DP-alt mode with its sink disconnected doesn't keep blocking the
> > HPD status update of other such ports. However it also happens when
> > the sink is still connected, including a modeset that enables the port
> > again right away. The PHY then gets disconnected and reconnected
> > within a few milliseconds, instead of staying connected as intended by
> > the delayed disconnect added in commit 3e0abc7661c8 ("drm/i915/tc: Fix
> > TypeC PHY connect/disconnect logic on ADL-P").
> >
> > A port whose sink is still connected doesn't block the HPD status of
> > other ports. So only disconnect the PHY synchronously if the sink is
> > gone, i.e. if the port's TypeC mode needs to be reset, and otherwise
> > leave it to the delayed disconnect, which a modeset enabling the port
> > again cancels. This is how the PHY was disconnected before the above
> > commit; the DPLL is still disabled before the PHY gets disconnected,
> > as required since commit b108bdd0e22a ("drm/i915: Disable DPLLs before
> > disconnecting the TC PHY").
> >
> > If the HPD status of the port itself is stuck in the connected state
> > because of another such port, its PHY now gets disconnected after one
> > second instead of right away, still well within the firmware timeout
> > the above commit guards against.
> >
> > Fixes: c598c335da42 ("drm/i915/tc: Reset TypeC PHYs left enabled in
> > DP-alt mode after the sink disconnects")
>=20
> I don't see any problem of reconnecting the PHY across modesets. What
> exactly is this change fixing?

I added this while debugging a 4K DP monitor behind an LTTPR on a DP-alt po=
rt on NVL,
which ended up at 640x480 after boot. When fbdev's first commit modesets th=
e port,=20
the PHY got disconnected and reconnected within a few ms between the disabl=
e and the enable.=20
The sink then didn't answer AUX for about 1.3 s and NACKed the EDID reads, =
so the connector=20
only got the fallback modes. When the initial commit did the same with ~750=
 ms between the disable and the enable,
there were no AUX timeouts, so the quick PHY reconnect looked like the caus=
e . It wasn't though.
So I see your point I will drop the fixes tag from this commit.
As for the commit I feel like not resetting a TC port for which the sink is=
 still connected makes sense.

Regards,
Suraj Kandpal

>=20
> > Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> > ---
> >  drivers/gpu/drm/i915/display/intel_tc.c | 10 +++++++++-
> >  1 file changed, 9 insertions(+), 1 deletion(-)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_tc.c
> > b/drivers/gpu/drm/i915/display/intel_tc.c
> > index 63191cae6fff..ddedd961a05d 100644
> > --- a/drivers/gpu/drm/i915/display/intel_tc.c
> > +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> > @@ -2024,9 +2024,11 @@ void intel_tc_port_get_link(struct
> > intel_digital_port *dig_port,  void intel_tc_port_put_link(struct
> > intel_digital_port *dig_port)  {
> >  	struct intel_tc_port *tc =3D to_tc_port(dig_port);
> > +	bool sink_gone;
> >
> >  	intel_tc_port_lock(dig_port);
> >  	__intel_tc_port_put_link(tc);
> > +	sink_gone =3D !tc->link_refcount && intel_tc_port_needs_reset(tc);
> >  	intel_tc_port_unlock(dig_port);
> >
> >  	/*
> > @@ -2034,8 +2036,14 @@ void intel_tc_port_put_link(struct
> intel_digital_port *dig_port)
> >  	 * that are active in DP-alt mode with their sink disconnected, until
> >  	 * this port is disabled and its PHY gets disconnected. Make sure thi=
s
> >  	 * happens in a timely manner by disconnecting the PHY
> synchronously.
> > +	 *
> > +	 * A port whose sink is still connected doesn't block anything, so
> > +	 * leave its PHY to the delayed disconnect. A modeset enabling the
> port
> > +	 * again right away then keeps the PHY connected, instead of resettin=
g
> > +	 * the TypeC mode, which some sinks take a long time to recover from.
> >  	 */
> > -	intel_tc_port_flush_work(dig_port);
> > +	if (sink_gone)
> > +		intel_tc_port_flush_work(dig_port);
> >  }
> >
> >  int intel_tc_port_init(struct intel_digital_port *dig_port, bool
> > is_legacy)
> > --
> > 2.34.1
> >
