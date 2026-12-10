Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9A008606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 05:53:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bowf+yHa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5A4BC10E1BF;
	Thu, 10 Dec 2026 05:53:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A9F910E1BF
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 05:53:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796882008; x=1828418008;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=v0So9wHwW2Kgjl+aYz5DkdbjaAz0qOSvhVSJq99j23g=;
 b=bowf+yHac6jRqTTt54zNgnWFT7Mw00nSxV182Mli+16QTObDiQe84bNX
 H6DccpdQEardrs+WcxFd3Aq5nxFr3E26q236qW6WHFQXrXmeIdG5pgrZE
 EQdbRIMymCcaYFTBTxiyOV0EXWYXdsGEk3HUAsJgevxKE1bxOMgsyHZ8S
 cNJqReX8NdGok5ZLJmLFnw81+a2AWlMmgMYJJORzK/ftIz1XDX+1Vs4Dq
 t1BquJGU1SyqJZBwE+z2NNXPoeck49B7rGcGDHU7fqXfm61W4g1nh1KEd
 oIif8j18MD2Wy4ixpYyh2WCUNvFnKh3AwLI/A+HAQbISOzw9M8o+hAUH2 w==;
X-CSE-ConnectionGUID: Z+gSzwg0Ts+NLuYsVHaQ4A==
X-CSE-MsgGUID: r1BuBTf3QsuSOFo4REfFAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5876249"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5876249"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 21:53:27 -0800
X-CSE-ConnectionGUID: t+0CGJgaSd2rseaO7qzoQw==
X-CSE-MsgGUID: gVRdsdfVRPaR3vc4GthrBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15450843"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 21:53:27 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 21:53:26 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 21:53:26 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.21) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 21:53:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Sg9HEgy2EoPb5tp1JBa9fGPFySdsxygPBztY7IBVwbBDxpe9MlpXvQrrx7vPO4Xm5q9u5gBzanrLIb+pgcQP4c4wZGKQQAxOnTabO2BGt1vcLcKE6jo5Qvkw3wc9ZRpfqnk1GtBc00i0DXZcp8fNAaYi1rzslbLXZI59RHs/jqpkRJxC3GKk0j9bH+sD+f7CM7IfmPHlUmmZT3wW9wsM0TMD2Z6vNu+r9OSKbg/Zo+ucxhW4RDEuAqX8xzr/Dd3XF/B7tUcB1EHI3RHam0tLDgkEGbZFhgqKuahWaVzpnVxQbHlHvF6nfV1KQtvxlx6i/M/Sa+Ji5orsXoq/5Dl3BQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=v0So9wHwW2Kgjl+aYz5DkdbjaAz0qOSvhVSJq99j23g=;
 b=EV2n0a2TOZNN+rDyxaNKNtfDWrwP05EGAiLaRb/i28xRbrR296aYa5hA7plHkejlPp9g89ilymXlsRRPhYNIeOhhygzVrB53MZZRH3gtfs9y9/mAzENXbkk9eVG/IxbL8LgtAq05hIrac+5OyK6zhlmqBjkfPHK5BVGUKZcpKaIVGs49NA9o0P8/MQWSvHp2B0XDv4OhGVl6epFSTvz3X2Ze74Mqltrw3FIEE5wO3kQMVpvwEuOOuQjGH3WT+Au6CviD3ZGUhcVajv4pDWhYtz+iaugxT2G4cMMmGCm1/iZxy3q8RLiJwHy89SwJl7Xkbr6wqvoqJWN3uDavVUlqWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by PH7PR11MB7478.namprd11.prod.outlook.com
 (2603:10b6:510:269::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 05:53:19 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d%8]) with mapi id 15.21.0688.011; Thu, 10 Dec 2026
 05:53:18 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Brost, Matthew" <matthew.brost@intel.com>, "Yadav, Arvind"
 <arvind.yadav@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH] drm/xe: Hold VM reference in preempt rebind worker
Thread-Topic: [PATCH] drm/xe: Hold VM reference in preempt rebind worker
Thread-Index: AQHdgLWhoLddha9bC0WE9D7zhsuJd7dHNUAAgA6eaMA=
Date: Thu, 10 Dec 2026 05:53:18 +0000
Message-ID: <DM3PPF4C5964328573DEFFDA2CA98B7B89F81542@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261130102837.4056493-2-tejas.upadhyay@intel.com>
 <aw36lnP2+sZFjOVT@gsse-cloud1.jf.intel.com>
In-Reply-To: <aw36lnP2+sZFjOVT@gsse-cloud1.jf.intel.com>
Accept-Language: en-US
Content-Language: en-US
X-Mentions: arvind.yadav@intel.com
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|PH7PR11MB7478:EE_
x-ms-office365-filtering-correlation-id: 487a7c9e-8956-41c0-21e6-08df5681e416
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|11063799006|4143699003|6133799003|261009223027099003|38070700021|22082099003|18002099003|56012099006|10067099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261028144727099003;
x-microsoft-antispam-message-info: XQrXtyrIERt+tU5+J8bKwibfFUX/QwW+hAgLn9JUClasn8pVcDYDdeICG12/ZpVIi8+iGZMYHtq5Wo8639OsPJnHqTN5pUvfaD4S3ttLMgf0vyBDiG9cYCgBs2/P8vdkvnmaLwAXWpAIzvXEOHtBDWzwPBG4VBZU0+a0BdsAVLvpfvMnO0kjYFAWbjENfssDuNaRsXdZomvYXTrJIjmNjqrUef88coyNd7AdWLVDRCYcY0UXRZ+SfYgz3XtqhR8uqKgQBxFDodjYRhybAvLS00nG43qPy/h4n0AihCdCPHs+PD3tLmRrZYMXq4x/beZAK/etILgwjto2Q84CKVNOMsVF2Ip/PLdWQ0fo3xJjcLtKY5AsOG4DRQ98kvcmpV6N9oRv2ZJdxzZaRvrHzgzK/ikfgPDHnb3Q6HATMDTMTu2TZlqYRcRFc+GZjwo9BHRflJpoNup6DNeg9ELXs5BBdERnBdGGTfeLm9mXmr3vZ2lnqiMI1t3jb2mMBzGLIoVGtONsTvzqQVmLHeJZhngYnb4Ksvalaff02gZpzgb3daghOshqxh1tqqS1uPgSsfehLlMyVlALfe2Pxw8T10bEscCldXRoeR0DCvuUq9MMrIR4Cd75c9JPPfhXWLixY1pJgj2WKIxWgBAHFjr1ay8z+Ih80s49NVacobcrQ1jfEGo=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(11063799006)(4143699003)(6133799003)(261009223027099003)(38070700021)(22082099003)(18002099003)(56012099006)(10067099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?vwu1SzyrYYRmtE6IfR202zVCxSDP6/AtPc31pPrtHiv14aJRJb/PxDopeI5a?=
 =?us-ascii?Q?ATSK1fqxQ+W5jG8tEEt/FYx15ResSEv03ithp7HRicFuDGQYRhOkMV9ZyptN?=
 =?us-ascii?Q?dMuqk4Fo3cxJ1CxHSuzY+5x+1dfT4fAKWqgr10G1N4Z8QKq4HxZwii4vWL1t?=
 =?us-ascii?Q?aeGJE5lWCpMGP28VKYB9Bdyxa7WgO2iTeEVxSx9qIEfznT8DAOTx3wOWWPLV?=
 =?us-ascii?Q?8/Vlu4w4dc018CLXPB4fL6W6HqYJSz4BGvWYlCoOGJI1s/A+n+UiPCT9dCYU?=
 =?us-ascii?Q?pTCwyxYV9BmIvkETKfHVFq0paqmxxxgPbcTKSPGHUVCWEcfEBWKq9R0muMUy?=
 =?us-ascii?Q?J5U9uc4zeZdyHJr6yUE6PLeGhpl3gj5WrpSRquONJMHlIEN2HUa72Q3SWbi9?=
 =?us-ascii?Q?7fzK2o5Wx8tnfIIJRGJ6yk+etx3/xP91KOKOheRi84A7VAJbg8ioEnO4nHhQ?=
 =?us-ascii?Q?/9YrppBSP6qPGlIHkiu73TIxfT5d07ZhgkB24cIY6grJc56v60oMX1Ai8v6N?=
 =?us-ascii?Q?Y/llw+u0lTuViZttNl08Dh5vlNpxZpQF8BuUjUTVBy5+Moq23DKnVhiTqaGW?=
 =?us-ascii?Q?xTW2vwNJf+3FflQWBIG7QmqXrWRuXXRTmWsEzzILPnP35+SdM+sdPfHbqNvz?=
 =?us-ascii?Q?Nrukp4fwRfVecFr95p0upU2sFYstITER50totSXoJIhJjCmLj/7UvDLY4LBD?=
 =?us-ascii?Q?lCEXHJ0Pt8xF721DVS+KgHYXy6DZBfMDYl/NPa0dAqRpeU0bsgf2Wa/VB/SR?=
 =?us-ascii?Q?+pElSJf78jBmpVQWCce1ZfRkWEGveWoC5FLQBUXxcYsvFkyRzoIw4KjKPZ6X?=
 =?us-ascii?Q?paBy0pKP/uy4XtYDX68zb9xP+4JncFX9QVgkPBe2I32kbPKG93lADyd7aKIZ?=
 =?us-ascii?Q?Z/YWlINNXJcvX2ewl5WczXWm+08/7h0aqtc+v8sor2Bpv5Te10Cfkf4RGXNF?=
 =?us-ascii?Q?iHffJwCCVfLlBo1jMBCTAWs0dGiHejMMImRCXQXJkC29ACsd56JMIrqashUe?=
 =?us-ascii?Q?kOTVTCX829/NDaO24qbc1aFM7mygnB37p7z3TUHQDLfTALI2OXrXWj+uCt25?=
 =?us-ascii?Q?u0aEvnzclActkmlXfhCSaEDBTbSj0Q8fR4qIxlMG54//wkw4FOzep6WE9bFP?=
 =?us-ascii?Q?v5I4zoHs1ivu1dRniq8TuXWzu2KTiMKR4yATg2joTaODbLJA2wo0wG1PfDZH?=
 =?us-ascii?Q?RuOZd377TBG+fw/+9MJZjj4hUWHGEneAMzUIZwWx32iYy4URwypBJVflsKZU?=
 =?us-ascii?Q?4GFhXcLLOWlQ+Ixfw5Y0v0FgqHVgVc6issL9nfnraf+/kbj8at+PEoD/nIu7?=
 =?us-ascii?Q?px1fc/TSInlbpiEPGLL0+Q1Mr/7B2b5Gb5xa3BsE4Z22P/uRZwydvAQi2IVG?=
 =?us-ascii?Q?FtnL9hf8XVC/o3LZhvgIwLGgbotI67jeXC9YlIs+6U/1LYZFTiaex66d8Dwm?=
 =?us-ascii?Q?oLRxnJ2li4YYf45cTc1etBcjis98sTFWWEtf4sdHeexR5Lzm3/oygn4tWnuq?=
 =?us-ascii?Q?y0OIiEv9TfOQN3xJ1VtVLAkto+DGjegQWmlZtK4tgIYuLXWBghRztmNLRMxV?=
 =?us-ascii?Q?uiPL9KrWurpUjsVbl0dDfmrI8m/kLjxxjapea3EvQyK10fP4erIBVKXWpVmY?=
 =?us-ascii?Q?l9oTW9NSzWFUBDJMS5Y5Iz5yF0J1bZuX/f9pOs4kaa3LEv+vZuRRjfehjrsg?=
 =?us-ascii?Q?Hm9Dba8r3vDvb68B3SarzfIEXd4UiXKay3Wse24JGvv9mj/nlIS3JDo5B40K?=
 =?us-ascii?Q?deb8MFJc4A=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: LNzvxj3Rrs4M3z1odE90K6IgzRFWKfRQRWqRTdzofz1T8qWjCAYW7UpnGlNvXBRzjkB7SYfZ5augPQZMpe2uJ/lfvWxlC9yoQyhpYCbO/DQ2SiyweEtQyUW5WrGA7Lq4Z0VQPdGYKoSvfrhs2JTP5NLuU5lxVI23cDysUxlUqRfOc0ezvMGzWUTFzqNJy3GYCdkQS6GazAtweXLNJ1Mnts98kpOKpkjFlDhGBC5hwzBidcj4b+GSao895sUmfTVaQ0DuNgKYVUxQywHZ/nyRtrKatMfVIIgNTqB45iEgK4c1ttxiM61lu2nxRu3IMz9aQLVLV1k7ArJe1YkEjwawxw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 487a7c9e-8956-41c0-21e6-08df5681e416
X-MS-Exchange-CrossTenant-originalarrivaltime: 10 Dec 2026 05:53:18.6717 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 62RKhHLFEZhjY0liQxyVLMlIfsVf2eOKPKA03ubZoV3X1+mbRGticQm1WkJW/HQohG3Oi+jBgT8GHGf5REmX5NrKfa4s/g6L/9CxxTKPJ0E=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7478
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

@Yadav, Arvind  next time please include this patch in https://patchwork.fr=
eedesktop.org/series/174252/#rev4 series. Its better to get it along with y=
our series. Please let me know your thoughts though!

Tejas

> -----Original Message-----
> From: Brost, Matthew <matthew.brost@intel.com>
> Sent: 01 December 2026 04:07
> To: Upadhyay, Tejas <tejas.upadhyay@intel.com>
> Cc: intel-xe@lists.freedesktop.org
> Subject: Re: [PATCH] drm/xe: Hold VM reference in preempt rebind worker
>=20
> On Mon, Nov 30, 2026 at 03:58:38PM +0530, Tejas Upadhyay wrote:
>=20
> Can you include this patch as part of next post? This patch is good a cha=
nge.
>=20
> https://sashiko.dev/#/message/20261130101720.2734555-2-
> arvind.yadav%40intel.com
>=20
> Sashiko is correctly complaining the last put rebind work item is a probl=
em
> without the above patch.
>=20
> > vm_destroy_work_func() runs on a WQ_MEM_RECLAIM workqueue and
> > currently flushes vm->preempt.rebind_work, which is queued on the
> > non-reclaim rebind_wq. This triggers a workqueue flush dependency
> warning:
> >
> >   workqueue: WQ_MEM_RECLAIM xe-destroy-wq:vm_destroy_work_func
> [xe] is flushing !WQ_MEM_RECLAIM xe-ordered-
> wq:preempt_rebind_work_func [xe]
> >   WARNING: kernel/workqueue.c:3921 at
> > check_flush_dependency.part.0+0xd9/0x110
> >
> > Take a VM reference when queuing vm->preempt.rebind_work and drop it
> > when preempt_rebind_work_func() exits. Since the VM cannot be
> > destroyed while rebind_work is pending or running, drop the redundant
> > flush_work() from vm_destroy_work_func().
> >
>=20
> Fixes: ...
>=20
> > Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_vm.c | 11 +++++------
> > drivers/gpu/drm/xe/xe_vm.h |  5 +++--
> >  2 files changed, 8 insertions(+), 8 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> > index ab138d495f3f..547d2c2980a7 100644
> > --- a/drivers/gpu/drm/xe/xe_vm.c
> > +++ b/drivers/gpu/drm/xe/xe_vm.c
> > @@ -586,14 +586,14 @@ static void preempt_rebind_work_func(struct
> work_struct *w)
> >  	if (xe_vm_is_closed_or_banned(vm)) {
> >  		up_write(&vm->lock);
> >  		trace_xe_vm_rebind_worker_exit(vm);
>=20
> Drop trace_xe_vm_rebind_worker_exit here.
>=20
> > -		return;
> > +		goto out_put_vm;
> >  	}
> >
> >  	if (!try_wait_for_completion(&vm->xe->pm_block) &&
> vm_suspend_rebind_worker(vm)) {
> >  		up_write(&vm->lock);
> >  		/* We don't actually block but don't make progress. */
> >  		xe_pm_might_block_on_suspend();
> > -		return;
> > +		goto out_put_vm;
> >  	}
> >
> >  	if (xe_vm_userptr_check_repin(vm)) { @@ -669,7 +669,7 @@ static
> void
> > preempt_rebind_work_func(struct work_struct *w)
> >  		free_preempt_fences(&preempt_fences);
> >  		xe_vm_queue_rebind_worker(vm);
> >  		trace_xe_vm_rebind_worker_exit(vm);
>=20
> And here.
>=20
> > -		return;
> > +		goto out_put_vm;
> >  	}
> >
> >  	xe_vm_rebind_worker_reset_inject(vm);
> > @@ -683,6 +683,8 @@ static void preempt_rebind_work_func(struct
> work_struct *w)
> >  	free_preempt_fences(&preempt_fences);
> >
>=20
> out_put_vm:
>=20
> >  	trace_xe_vm_rebind_worker_exit(vm);
> > +out_put_vm:
> > +	xe_vm_put(vm);
> >  }
> >
> >  /**
> > @@ -2109,9 +2111,6 @@ static void vm_destroy_work_func(struct
> work_struct *w)
> >  	/* xe_vm_close_and_put was not called? */
> >  	xe_assert(xe, !vm->size);
> >
> > -	if (xe_vm_in_preempt_fence_mode(vm))
> > -		flush_work(&vm->preempt.rebind_work);
> > -
> >  	mutex_destroy(&vm->snap_mutex);
> >
> >  	if (vm->flags & XE_VM_FLAG_LR_MODE)
> > diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
> > index ed590bad892c..1917deca4679 100644
> > --- a/drivers/gpu/drm/xe/xe_vm.h
> > +++ b/drivers/gpu/drm/xe/xe_vm.h
> > @@ -262,8 +262,9 @@ int xe_vm_validate_protected(struct xe_vm *vm);
> > static inline void xe_vm_queue_rebind_worker(struct xe_vm *vm)  {
> >  	xe_assert(vm->xe, xe_vm_in_preempt_fence_mode(vm));
>=20
>=20
> xe_vm_get(vm);
> if (!queue_work_node(....))
> 	xe_vm_put(vm);
>=20
> Matt
>=20
> > -	queue_work_node(dev_to_node(vm->xe->drm.dev), vm->xe-
> >rebind_wq,
> > -			&vm->preempt.rebind_work);
> > +	if (queue_work_node(dev_to_node(vm->xe->drm.dev), vm->xe-
> >rebind_wq,
> > +			    &vm->preempt.rebind_work))
> > +		xe_vm_get(vm);
> >  }
> >
> >  /**
> > --
> > 2.52.0
> >
