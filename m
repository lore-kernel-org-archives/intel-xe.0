Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BA35606A32C
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 11:42:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ey7am1OH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D5C111214B;
	Wed,  2 Dec 2026 11:42:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7A18C11214B
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 11:41:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796211714; x=1827747714;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=5+LWFTEsD0O3gWhkfeEphvOsmR7gfFhAbG3SPiN0bWA=;
 b=Ey7am1OHDz0slUqCehqZtKhCkJxBKuYfJSI7S9AAagTqc0PuoAQmyEN3
 5K1/Valq97KU6ZPmzI+f5XwNSv44VGw388Kp69881RDKx7HeLNjBLvj6W
 xUNdbTcXc6T0m2TZ+2angBpvMKa1krU3rsRkHMAvN9LFohFSsSMbKG2Zg
 8dBAxRpYnPcjPl7QPoSZbEEVz7Cbhngp7YQ/wTKaGm+YBrnU6YELfbqAN
 H0+pEB9peBtBWILnyhdtG6tOITRbaB/mkPMktiCQKEaYPbfD6QNE3ITwY
 rCcHRQNylTL6IOK6hSyGAGIY/5CI+mVJyJanvhiuSDmgYgVr0+JqqzZdh Q==;
X-CSE-ConnectionGUID: hrPLq8oQRS6u4b6JXPgTmw==
X-CSE-MsgGUID: +jS95217TUuDmd7oexc2rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5149881"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5149881"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:41:54 -0800
X-CSE-ConnectionGUID: QjSvLdLPSGO3K6CrO8Jyyw==
X-CSE-MsgGUID: Va0f5m6mQGWBIbodaea6jw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13302973"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 03:41:54 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 03:41:53 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 03:41:53 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.46) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 03:41:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qymqCMDe7iNWsy5MMEeo++TwBF6KwrXEq3JwhGojaYRTEh00eZNG9AjWu6Mfzq6a0b4EZagz3NlYxlwlNdewsj3NHL4hK+MQXhFEP+WUq+Q+mvtba7GNsTNy1f81jyfpsTIzQ7dTMNPzIzLHwklVUoJtv6Sgh6wjLPz8KxXzCFginn0AtY28Bb8TKBV88jyQWm/G2YSGyGYgCMCTtGc0D/F25HfSiyhI/fUxcZGEJ0BtlU96HjtcIwbqmaeLa9TXoPRoZBZwFt/35r8Z9wXj7g/X4w3PvMCcaRELIUyiYJzUqKFc944QoVCAsBxEPYHEkwJl1fAMV9seyKVshcbD0w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5+LWFTEsD0O3gWhkfeEphvOsmR7gfFhAbG3SPiN0bWA=;
 b=E/L73WMPqPJrOYogdYjxj8AO2WZ+ENJiClyzXRgTllf5MkA9meU8RYAgv+jIbUxFcfPjcxJOfDyrx3jwjDXaAvc8ROx+XwdC/bvkO62zVjqXQyIvN+IdhmbJQ1DXHcLIQw0nHmaRLu+gpTwtXtl6ENPHh7aQRIU7b2KwiPJtPRPjZpxfWxe6AF0hGO+VyrBZ9f7g08bEQSDYNklvsh6LOQ4J4U3ceMAFtKUDEAy4c7lhedppaJ+XffBtvuXGDLw1u8oT1yYhJ5woi9cbo9zg+wXAH+JOEi8mKHyDPqBESxxebJKIq2mbqUoXVOq93UtQ8MH8rQXStCLUKlBubUwt2w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by PH8PR11MB9856.namprd11.prod.outlook.com
 (2603:10b6:510:3c4::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 11:41:50 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c7e3:9c29:8c22:715d%8]) with mapi id 15.21.0688.010; Wed, 2 Dec 2026
 11:41:50 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Gupta, Varun" <varun.gupta@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Roper, Matthew D" <matthew.d.roper@intel.com>, "Sousa, Gustavo"
 <gustavo.sousa@intel.com>, "Tangudu, Tilak Tirumalesh"
 <tilak.tirumalesh.tangudu@intel.com>, "Piorkowski, Piotr"
 <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v2 1/2] drm/xe/xe3p_lpg: Implement Wa_14028597154
Thread-Topic: [PATCH v2 1/2] drm/xe/xe3p_lpg: Implement Wa_14028597154
Thread-Index: AQHdgijSphCqGvgW7U+PAuVnZ2dK+7dJn3hw
Date: Wed, 2 Dec 2026 11:41:50 +0000
Message-ID: <DM3PPF4C5964328C1826F63FCFC8F688E79814C2@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261202064544.15267-4-varun.gupta@intel.com>
 <20261202064544.15267-5-varun.gupta@intel.com>
In-Reply-To: <20261202064544.15267-5-varun.gupta@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|PH8PR11MB9856:EE_
x-ms-office365-filtering-correlation-id: b44e16a6-a7a7-4060-0f12-08df50694128
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|4143699003|6133799003|261009223027099003|260925021311599003|260925021911599003|260925022911599003|10067099003|56012099006|261102123227099003|261026140227099003|261021121427099003|261028144727099003|261026121527099003|261021123027099003|261022075727099003|261022105027099003|22082099003|38070700021|18002099003;
x-microsoft-antispam-message-info: 1UpKSkTfqCsvg1OdnVbU0P8lGBgUX9e9xVYUnSBadPOdwLU1B3mdUpGMgTS3VX2yatf9WnTkhT/iV2J9TWEk36R6GHXWnhbUG8oIMJL3eOgzj5GLbKDbB6EEX7KUTU5tqVCF6a4jAsym4w3y/lQIZnb5pbE2/UWUsH07x/aigXPssJQwdgAtpvspvzprhDr/6KZaykjlRkGrNgTKwZa8UUdOYSDRJUQKSXifDm1jhz2Q3FEl907OGsW9V+XKEmnpci8vHLOF0NiWzuTNx7LBBpGein77kPsaBO9gk8x3WQkzVt/kqHidsQPCX19rBAjWZ7eRQsuKdSHt6zedZd8zT7tQ25bz5MQoQOrhaBtRwbu/fm9wSHTX/VZwqVYYka8pcKbYPjKUbjWGWhbAjxN01ZRAqZzDbJRCdPc1EcBOtwRItBbGaD6iC32esPKmjMWy5O3esH2lTNc8rV21M312w/kvc8JP0aQuqJfM/tEYlN85li7wnahcOLTMsQWQ0PUuN6pY2WPNyhf4a/p48Chh++HlyNPZpn+ZiXBaj/776+3Eu+p9B19kn0sB07F7rDgA1llZihLkwZKQW7+13sN1pyLKOMQvOwq7/UAPH+kEQ/7hdavaUPemofa01UY/121hZvnwSS995meZArSO81sWqK4lPTlqVdtVmpdcOKAtJu545k10ox1hzMQX34JhDdZY1LA7yWhCKxjNVXEshTyPQeDHXZ3fF9Mgq5DWE4e5ePA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(4143699003)(6133799003)(261009223027099003)(260925021311599003)(260925021911599003)(260925022911599003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261021121427099003)(261028144727099003)(261026121527099003)(261021123027099003)(261022075727099003)(261022105027099003)(22082099003)(38070700021)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?5RU7+gMe4HUFuLSdPlk7ZxQ6MJN7HJ3ItO0NhxqLLE0TnDg7Mb+AvEDH31nH?=
 =?us-ascii?Q?8G5O2Msj8fSLJrGKZvgYH6jbYZQu65X6RZQ4DI3RBcz/BrUoap6AZPjRw3QV?=
 =?us-ascii?Q?0m/spE6K7D0v6Wv4JHG/lorH4p2oIhTeJEGJ/pM9hTKki2uuiBiwqyOpvSLF?=
 =?us-ascii?Q?9BxaWYMQeWMjZOKozCR71+7dXXSlFepE3/TEMtbol5KBN6uBbJINphf2fYPl?=
 =?us-ascii?Q?nJha2pellXjt5v1ypRyIv9bWiU1NhYfS0CAZaG3nqjuZJgJbV8O7KtTeclq5?=
 =?us-ascii?Q?NMlUJTep+3clntfLl5sKGDNJl+96mtxhIsCxl8q3JCbB3STKZIveQkJ0xkIY?=
 =?us-ascii?Q?LLVfFMRxJTTs8W3TzLTi+l0iW6tsWLUxHVdl5y0jbvZhQKAgkMCyuDuQDxvI?=
 =?us-ascii?Q?5DuxeQoDGyHjUw7EZcANJTACdQm0u9V7qSsQqnLybe1SIItjRszMA61Gqm+Z?=
 =?us-ascii?Q?zvYg2wcjBahvP+leqakhjLnJojRTV2W4lFbiAtUWXQ8ktdXkeqQrNRwxZk+t?=
 =?us-ascii?Q?w1Vwa+Vmt06fF2vW+/LLHJvudmdFzwPxtv95UpoD9zmqrOekgwLSWIfwlmBU?=
 =?us-ascii?Q?/12l3QrMDWkKTO0fu8PQODETpMFnHgt7h/t5nU/WoZiEzn6Ib0qtbfIGlrM6?=
 =?us-ascii?Q?cSi0e6T5wUQQluTCfpqzJ79QReFnnefLyEbGpN6040w4qKK728Ivz3aPNNim?=
 =?us-ascii?Q?tGP13HBNfiJnS6UitFaURHOVlFK650L1mdb4h4QeI7vswIYAbZNALwwjfY9d?=
 =?us-ascii?Q?Up9MyV6a35l5swybavr1nU7kQRsLnR5GoTUP7qRiEZIQWbHw9mRWPo62cxa8?=
 =?us-ascii?Q?UlITKmM/g0TozNpIqXuUPpN5HDe+diUs5u5SCQJcu8K3SBXEOu67NHKGWMw8?=
 =?us-ascii?Q?6471/r+rFA8w6l7aUaGH2BS2pFeQ12t+XheW7qByIrWSNGao2vapr5uhH6n+?=
 =?us-ascii?Q?Dik2vphWbcXoa3opW+wX4GpB099XBILYTRxpcijfAIKrzaihz3CwfpAMV4b3?=
 =?us-ascii?Q?hGq3fo4UejDKFTl40WBb5WyPDiyomre8tixcCcxvRMyu+oxCPG/5x3NasYk7?=
 =?us-ascii?Q?OzlCCWwU8KxxixMpgkAjmC7wb81Hie60vHxzS4AIS0GC5yCKUbY2MknK5/Oo?=
 =?us-ascii?Q?vtQ+0KgZa9f5PMPFB4ozu21n1rjWUKUJzA55T7cU1WqKavLvekZCJU64t9bo?=
 =?us-ascii?Q?qU1t1U6p9lkVhlxlnfLBvaxqe8il5iYQmZmbiZRsmRW8Bgaszqk6ujAipvQD?=
 =?us-ascii?Q?RK7ZRtkjzE4jsk1g6YScMK62gf7joVt+3Bert/lzeWRBJ5rxoK1rrn4piq2Q?=
 =?us-ascii?Q?Hs4yfFoN6/jB+c3+I0g2g+pspf9EI3eYbwhx8IeLzZLTN/J9VteOszhBnvGa?=
 =?us-ascii?Q?yV6hDJuiRJfD0pNsciAsJyP+8zt9PYUfNJ5G9TwxZGycy3Sl+syRTPpboFA/?=
 =?us-ascii?Q?5HvO2PLZ61CQtdPgYWwpAfZZmUhbdHdZRmYpbTf3z755aJPi6ci7QJVfLRqJ?=
 =?us-ascii?Q?SrjReSzr1coZ9CGdJjQUnI8lbbkvMXnt9OTcnJ2sbGY+t8BAXUeYlzZrGKWy?=
 =?us-ascii?Q?cfuJDp23FhDEUoy8cuP7on3RLN65K9JYQtR/RWXrWN0oLk/OnADD6wP3GWdv?=
 =?us-ascii?Q?8nXnhICSL2mlxy7tmWLu7pDlLz+84CuSasTPeK9jhlFviCaUCXYz7Fxw8pRX?=
 =?us-ascii?Q?Iy9EVyXqYg/OghfBxLahh+fAdAeGCk5ihwPkjYfmENewCG6gFMUKOfc6EuNq?=
 =?us-ascii?Q?1mFbgUFIUw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XVmTWINFGq4EOEjBuLlo2tNf1ih4KD191hGEkfoNIPLaNgVOJciChlDbZBP52+kShC64hcgg+7PUALFn2oGsyFaCnST7yNPHKzzxVsf2c1xWv1sl6m3JL+vjfV76N7hTof5sQ4emHWCI5M/qpFqCsGemqXMEqIVbikJ3vGL337kmi//cmlcFrlyLq4dH0bHI1Pvt0oiBvBRJ77+Uy+e5Vl1XCDUzsUPNSc0yLcQj1LyxDOd2Do9j92lZ2GJyz374YzultJppabS8Y8906y2jZTMP8bbliyzsCCBQyVZbEsxblSbVXbVDNkGpo6Dnbf9JIQkv5ezZl98/5TnWmlJLJw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b44e16a6-a7a7-4060-0f12-08df50694128
X-MS-Exchange-CrossTenant-originalarrivaltime: 02 Dec 2026 11:41:50.3884 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: MpzXaSvPgH0mYcPnuVu9kfJAZ/jy6xbv9wAWE88pR5Eh7vk5sB8Qo7+ZhZSDUorCsDq23/icRtL/iEyd0bLMdB7CFNXNE0twMPObIFPyvZI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9856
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
> From: Gupta, Varun <varun.gupta@intel.com>
> Sent: 02 December 2026 12:16
> To: intel-xe@lists.freedesktop.org
> Cc: Roper, Matthew D <matthew.d.roper@intel.com>; Sousa, Gustavo
> <gustavo.sousa@intel.com>; Tangudu, Tilak Tirumalesh
> <tilak.tirumalesh.tangudu@intel.com>; Upadhyay, Tejas
> <tejas.upadhyay@intel.com>; Piorkowski, Piotr <piotr.piorkowski@intel.com=
>
> Subject: [PATCH v2 1/2] drm/xe/xe3p_lpg: Implement Wa_14028597154
>=20
> On graphics version 35.10 (B0 onward), when multi-queue is enabled,
> Wa_14028597154 requires backing the low-4MB GGTT PTEs corresponding
> to the allocatable GGTT range shifted right by 10 bits (plus one trailing=
 page,
> clamped to [4K, min(4M, ggtt->start))) with a dummy page.
>=20
> Implement this on native and PF by allocating a dedicated device-managed
> system page and programming the matching low-4MB PTEs for [ggtt->start,
> ggtt->start + ggtt->size) during GGTT initialization, leaving the existin=
g GGTT
> scratch page untouched. Restore these low-4MB PTEs on suspend, FLR, and
> D3cold resume since they are not covered by pinned BO restore.
>=20
> v2:
> - Use scoped_guard(mutex, &ggtt->lock) in ggtt_map_low_4m_wa()
> (Gustavo)
> - Update SR-IOV VF deferral TODO comment (Piotr)
> - Clamp low_end against min(SZ_4M, ggtt->start) in
>   ggtt_restore_low_4m_locked()
>=20
> Signed-off-by: Varun Gupta <varun.gupta@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_device.c     |  3 +
>  drivers/gpu/drm/xe/xe_ggtt.c       | 97 +++++++++++++++++++++++++++++-
>  drivers/gpu/drm/xe/xe_ggtt.h       |  1 +
>  drivers/gpu/drm/xe/xe_pm.c         |  3 +
>  drivers/gpu/drm/xe/xe_wa_oob.rules |  1 +
>  5 files changed, 103 insertions(+), 2 deletions(-)
>=20
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_devic=
e.c
> index eafc66d686e2..b02610d2cfe1 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1510,6 +1510,9 @@ int xe_device_resume(struct xe_device *xe, bool
> flr)
>  			return err;
>  	}
>=20
> +	for_each_tile(tile, xe, id)
> +		xe_ggtt_resume(tile->mem.ggtt);
> +
>  	xe_i2c_pm_resume(xe, true);
>=20
>  	xe_sysctrl_pm_resume(xe);
> diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
> index 86fc3d186fc8..c24b7814c3ab 100644
> --- a/drivers/gpu/drm/xe/xe_ggtt.c
> +++ b/drivers/gpu/drm/xe/xe_ggtt.c
> @@ -130,6 +130,8 @@ struct xe_ggtt {
>  	unsigned int flags;
>  	/** @scratch: Internal object allocation used as a scratch page */
>  	struct xe_bo *scratch;
> +	/** @low_4m_pte: PTE backing GGTT [4K, 4M), 0 if unused */
> +	u64 low_4m_pte;
>  	/** @lock: Mutex lock to protect GGTT data */
>  	struct mutex lock;
>  	/**
> @@ -250,13 +252,27 @@ u64 xe_ggtt_size(struct xe_ggtt *ggtt)
>  	return ggtt->size;
>  }
>=20
> -static void xe_ggtt_set_pte(struct xe_ggtt *ggtt, u64 addr, u64 pte)
> +static void __xe_ggtt_set_pte(struct xe_ggtt *ggtt, u64 addr, u64 pte)
>  {
>  	xe_tile_assert(ggtt->tile, !(addr & XE_PTE_MASK));
> +
> +	writeq(pte, &ggtt->gsm[addr >> XE_PTE_SHIFT]); }
> +
> +static void xe_ggtt_set_pte(struct xe_ggtt *ggtt, u64 addr, u64 pte) {
>  	xe_tile_assert(ggtt->tile, addr >=3D ggtt->start);
>  	xe_tile_assert(ggtt->tile, addr < ggtt->start + ggtt->full_size);
>=20
> -	writeq(pte, &ggtt->gsm[addr >> XE_PTE_SHIFT]);
> +	__xe_ggtt_set_pte(ggtt, addr, pte);
> +}
> +
> +static void ggtt_set_low_4m_pte(struct xe_ggtt *ggtt, u64 addr, u64
> +pte) {
> +	xe_tile_assert(ggtt->tile, addr >=3D XE_PAGE_SIZE && addr < SZ_4M);
> +	xe_tile_assert(ggtt->tile, addr < ggtt->start);
> +
> +	__xe_ggtt_set_pte(ggtt, addr, pte);
>  }
>=20
>  static void xe_ggtt_set_pte_and_flush(struct xe_ggtt *ggtt, u64 addr, u6=
4
> pte) @@ -552,6 +568,78 @@ ALLOW_ERROR_INJECTION(xe_ggtt_init_early,
> ERRNO); /* See xe_pci_probe() */  static void xe_ggtt_invalidate(struct x=
e_ggtt
> *ggtt);  static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt);
>=20
> +static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt) {
> +	u64 low_start =3D max_t(u64, ALIGN_DOWN(ggtt->start, SZ_4M) >> 10,
> +			      XE_PAGE_SIZE);
> +	u64 low_end =3D min_t(u64,
> +			    (ALIGN(ggtt->start + ggtt->size, SZ_4M) >> 10) +
> XE_PAGE_SIZE,
> +			    min_t(u64, SZ_4M, ggtt->start));
> +	u64 addr;
> +
> +	lockdep_assert_held(&ggtt->lock);
> +
> +	if (!ggtt->low_4m_pte)
> +		return;

WOPCM size is 8M right now so it should be ok. In case it goes below 4M som=
etime we can still have issue. As WOPCM size is ggtt start.

Still in current scenario, it LGTM:
Reviewed-by: Tejas Upadhyay <tejas.upadhyay@intel.com>

Tejas
> +
> +	for (addr =3D low_start; addr < low_end; addr +=3D XE_PAGE_SIZE)
> +		ggtt_set_low_4m_pte(ggtt, addr, ggtt->low_4m_pte); }
> +
> +/*
> + * Wa_14028597154: map the low-4MB GGTT PTEs corresponding to the
> +allocatable
> + * GGTT range shifted right by 10 bits (plus one trailing page) to a
> +dummy page
> + * when multi-queue is enabled.
> + */
> +static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt) {
> +	struct xe_tile *tile =3D ggtt->tile;
> +	struct xe_device *xe =3D tile_to_xe(tile);
> +	u16 pat_index =3D xe_cache_pat_idx(xe, XE_CACHE_WB);
> +	struct xe_bo *bo;
> +	u64 pte;
> +
> +	/*
> +	 * TODO: SR-IOV VF support for Wa_14028597154 is deferred to a
> follow-up
> +	 * (requires PF 4MB-aligned VF GGTT provisioning, low-4MB VFID PTE
> +	 * assignment, and VF dummy-page mapping).
> +	 */
> +	if (IS_SRIOV_VF(xe))
> +		return 0;
> +
> +	if (!tile->primary_gt || !XE_GT_WA(tile->primary_gt, 14028597154)
> ||
> +	    !xe_gt_has_multi_queue(tile->primary_gt))
> +		return 0;
> +
> +	bo =3D xe_managed_bo_create_pin_map(xe, tile, XE_PAGE_SIZE,
> XE_BO_FLAG_SYSTEM);
> +	if (IS_ERR(bo))
> +		return PTR_ERR(bo);
> +
> +	pte =3D xe_bo_addr(bo, 0, XE_PAGE_SIZE) |
> +	      ggtt->pt_ops->pte_encode_flags(bo, pat_index);
> +
> +	scoped_guard(mutex, &ggtt->lock) {
> +		ggtt->low_4m_pte =3D pte;
> +		ggtt_restore_low_4m_locked(ggtt);
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_ggtt_resume - Restore GGTT entries not covered by pinned BO
> +restore
> + * @ggtt: the &xe_ggtt to restore
> + */
> +void xe_ggtt_resume(struct xe_ggtt *ggtt) {
> +	/*
> +	 * Called before xe_gt_resume() while TLBs are cold and GuC is not yet
> +	 * running, matching xe_bo_restore_early() /
> xe_ggtt_map_bo_unlocked().
> +	 */
> +	guard(mutex)(&ggtt->lock);
> +	ggtt_restore_low_4m_locked(ggtt);
> +}
> +
>  static void xe_ggtt_initial_clear(struct xe_ggtt *ggtt)  {
>  	struct drm_mm_node *hole;
> @@ -668,6 +756,11 @@ int xe_ggtt_init(struct xe_ggtt *ggtt)
>  			      xe_bo_size(ggtt->scratch));
>  	}
>=20
> +	err =3D ggtt_map_low_4m_wa(ggtt);
> +	if (err)
> +		goto err;
> +
> +	/* Also invalidates GGTT TLBs for the low 4MB entries above */
>  	xe_ggtt_initial_clear(ggtt);
>=20
>  	return devm_add_action_or_reset(xe->drm.dev, ggtt_fini, ggtt); diff --
> git a/drivers/gpu/drm/xe/xe_ggtt.h b/drivers/gpu/drm/xe/xe_ggtt.h index
> 59b2f0287019..78e68c2ca3ad 100644
> --- a/drivers/gpu/drm/xe/xe_ggtt.h
> +++ b/drivers/gpu/drm/xe/xe_ggtt.h
> @@ -17,6 +17,7 @@ struct xe_ggtt *xe_ggtt_alloc(struct xe_tile *tile);  i=
nt
> xe_ggtt_init_early(struct xe_ggtt *ggtt);  int xe_ggtt_init_kunit(struct =
xe_ggtt
> *ggtt, u32 reserved, u32 size);  int xe_ggtt_init(struct xe_ggtt *ggtt);
> +void xe_ggtt_resume(struct xe_ggtt *ggtt);
>=20
>  void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
>  u64 xe_ggtt_start(struct xe_ggtt *ggtt); diff --git
> a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c index
> f73f68bd449b..6a20a6648253 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -650,6 +650,9 @@ int xe_pm_runtime_resume(struct xe_device *xe)
>  		err =3D xe_bo_restore_early(xe);
>  		if (err)
>  			goto out;
> +
> +		for_each_tile(tile, xe, id)
> +			xe_ggtt_resume(tile->mem.ggtt);
>  	}
>=20
>  	xe_i2c_pm_resume(xe, xe->d3cold.allowed); diff --git
> a/drivers/gpu/drm/xe/xe_wa_oob.rules
> b/drivers/gpu/drm/xe/xe_wa_oob.rules
> index 03b713f55dfb..6bae09c0b3ff 100644
> --- a/drivers/gpu/drm/xe/xe_wa_oob.rules
> +++ b/drivers/gpu/drm/xe/xe_wa_oob.rules
> @@ -81,3 +81,4 @@
>  14028709524	GRAPHICS_VERSION(3510)
>  14028250015	GRAPHICS_VERSION(3510)
>  16031259911	GRAPHICS_VERSION_RANGE(3510, 3511)
> +14028597154	GRAPHICS_VERSION(3510), GRAPHICS_STEP(B0,
> FOREVER)
> --
> 2.43.0

