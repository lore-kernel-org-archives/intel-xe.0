Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DEDCE606A321
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:44:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kl/UL2wo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A193010ECD4;
	Mon, 14 Dec 2026 22:44:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 495A910ECD0
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:44:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797288268; x=1828824268;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=DjwRRVNnoUR5C6WN1Nvo6gxyM0IF5LmUhEcWS7TqPxY=;
 b=Kl/UL2wopZX/cqL2dL6zTexSGQ+a05rl+t5CjjFA13uPlk4M1Jgt3i+z
 wkrWNWXwlG+BOVSgn4YeEnCnMw71rI8+ArZXE/9POGIKpVryVHkOhEbcC
 ssKqC7iJoihMCoHTd/Jon2jJSdqQ3+MZmeYvK7UFwP52/zyZ3IHaleLqW
 asIp/jQiJcgwoTFirV3xFw7tkeXy9xDkz3BpmEWMVeAfG2gO+EWRbK5XS
 hNQvCt8KmYFLXxqPGXnVAMnpK7c7kYm5EF1NDtlDzkk4lSgKwKkslMiGR
 D/Onq7HUW2y9dBUlBNFN+tsd4iyXjkxCG445RNT8sACr4OCbjnXz6RIzM w==;
X-CSE-ConnectionGUID: e05lWsBIQoOnfm/w6HbKVA==
X-CSE-MsgGUID: j4siKjZrTS6MuYC1s5SBag==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="1092337"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="1092337"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:44:27 -0800
X-CSE-ConnectionGUID: yNwiprbdSKO8/W0lu1od6Q==
X-CSE-MsgGUID: sjgfoP6LRzSZqouCy1i8mQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16588012"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:44:26 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:44:25 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:44:25 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.39) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:44:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YscWdPxPfrHrk8YcUyR6CTXLlMHZ0efm//H7is3ebDU9S02Auci0HYFM3rDnqg5P+HHXLLyOHagYtSAU8m2TZSHE4frf8n2VHZaRGzvA1rx5my5fUz4x2HhXIUc1efyKu8HVPB/ZKfYI57/iFb6Ett+UbiNjaVTBRmzD9HY8c3oYO7W86svdl36pqpFlviF9FQEP2vCjBQc2l2W8m38kDZgJRbH10v0DqmwPw1N1A/WDAFlknBlEzQ4x4z75zUCwS1KFAvdM4zilXaOBZvVZi+Cu4QYHx7ayWrfTsQQwRyVSh7Zl7DIqRBQSzghvionnnWB0uYB75MvS/+U80Sdc6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lSz6iKRLNY5EPwUqUjIoaeUnBeGm6l/8QMIoQNq4xnY=;
 b=nJzkau2w/yEcPlKoNvi4VX7Cx1shIfPrFB2XY4B9Ot9qMiqLSBHeNmTxHJ7hRLwLcKPnLb8YZFYa1uWsIkD8eflpFaTVeWpfS/EC4wbdRG4X18eemS2QyXp28BZ/kwlfcUl23J3Kv47LZLw13/3Vm+FZ+Jj8lXq5CIVqKDlqYZBj7cgznZAfyYJ24c9NGspp+VAgKUQnI4hOyaBMajsOL2dLzOvpNeQGxp1hzKp4kDt5HgJlxCER6TTDUpHwnMaUGVTjBo1RS/svjp+XUJfAJh6uZvoxDFq9uRVMtCuvWA9EdsCJO/2eZf4n2XlQSwlOAoAixYxSHB6bTRn9VY5v6Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by EAYPR11MB9586.namprd11.prod.outlook.com
 (2603:10b6:303:2c0::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Mon, 14 Dec
 2026 22:44:20 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:44:18 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 13/13] drm/xe/debugfs: Only show the BMG G7 residency
 where the PMT telemetry has it
Thread-Topic: [PATCH v4 13/13] drm/xe/debugfs: Only show the BMG G7 residency
 where the PMT telemetry has it
Thread-Index: AQHdjAoO5hNXtMfhXk6hTCMOUeO2xbddIRwQ
Date: Mon, 14 Dec 2026 22:44:18 +0000
Message-ID: <CH3PR11MB046149901CE2DC53F1211D2DD0C1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-28-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-28-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|EAYPR11MB9586:EE_
x-ms-office365-filtering-correlation-id: fe3a4b8d-7fb6-4c3e-c9b6-08df5a33c983
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|38070700021|10067099003|261028144727099003|261026121527099003|261021121427099003|261021123027099003|261009223027099003|261102123227099003|261022105027099003|261026140227099003|6133799003|5023799004|11063799006|4143699003|56012099006;
x-microsoft-antispam-message-info: gzUBaAeYDfpZBwRpqOeC1C03PFotysk8kRinqAHYViwbakEkeYwvH2DGvsOubRjTfu/HmJMfov+Fy0d83vEKGg+YtMZymKFvXlovY1TrDHaa4+OjDKyZCu5j8PkB/x2+VFCcMsfzQw/GoRUprUj/cP/oR1afJj8lR4XBE+AW/ujS1ckjNPE8+DRZxMUw8FSLChBLsly+ngFzC/U1EcJ6Q+FVTaWze3BYfAwQekRiOo7MseL2ygEWkiPGQrRbpfbiNtDBP5RJZgMgwxP1Dnyj+S8kb2S3uQOVe5tUigOVqqZ93PZb/7dm+D7lqq7X8hjUy/aZipueHijXoCfMuMaepbVPaSbBllVxyH8eFOPaprELoQLPp9eB4jXnciGtUMzwjXwuS4Q8IS7ztWw2Rw4VagOewctRSGkE1t9oUQfD/wc0JWjWJzutMpuP5Seu80dLxOW57Q7yGgywzmSqhbp9NwlBYklr/WcsMbjaWygnG2g4puqaGY7XmFXCp60P2a/Hl2E+iVuYuig56v0IPm0tJJKNFYBwBMt/kC0DXsqGhJ2/71fv7Ul88KBwbSvY7ENW1mLfYeIhPyX6uxCH3iHXCygOjI8XWJj+KIwD6eKP2cwUnIdKuBKJVSkiVwRgxAq1el1TQfC8QbzLghTANrexujHYWJfkoX7cIjyQODynZD/6whoHYCKhFJ1j2FdhR67JT8RljpZsk7W9ytXqSN7/bLMtmR4+afxAo4YKbv/zlOc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261028144727099003)(261026121527099003)(261021121427099003)(261021123027099003)(261009223027099003)(261102123227099003)(261022105027099003)(261026140227099003)(6133799003)(5023799004)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?h9uoxwnRhdJA/QZnzqx7XQEvQiWSaZYPV1IlXbEOPq8euHzZwTJnhDZ3wGGU?=
 =?us-ascii?Q?lufGRxqm7z3sH0qeiR2WPuPZqcWJtOQyWAVTXEKdK1sC1XTKdG1EyxJ5eoAf?=
 =?us-ascii?Q?0xAsojoPcfNINsBpeTIV4hwct/xVhkLb4DoCgePVPJwh7jRP3v6V97Mo0sgH?=
 =?us-ascii?Q?2fDGU2+hXY6gAs9nCSBvn6TucL7v1uD1vN8ilMSkUuwI6XpW0FvV5755zpt0?=
 =?us-ascii?Q?+c9wkr39BjzX7rgnXH06gv8t89RemWeeE6qE+0N3Kg57B0gHcZ5kvhw4Pna4?=
 =?us-ascii?Q?bCb75qJPnMiZSV7ZApx46Pf7Sk5raKdy533jTCmhAwfDX6fdKigw2qM8zjAp?=
 =?us-ascii?Q?zWBgrBZhjNJss4HYIXzhgTG+YurNg74SxzFhhfWmjVFmvhg8tPwI4BexwvKD?=
 =?us-ascii?Q?9y/ydfSnqUDIGiFXCPufF9rYxOnQ8oM+dFk0TjRZD7O+Hiz+9CoN767+/lDA?=
 =?us-ascii?Q?irtWq7O2AE/bK1S5HVShV483Olkw1AqNbwfwmPhWyfX5yGEFnyvfbn7TdPTL?=
 =?us-ascii?Q?8IESNEU7YNOPJ+zX4Hi947GdNBiC4EBOS+LP3vRrQlqqvacfSvHVdg2gu6yw?=
 =?us-ascii?Q?xL37xObxm3hSrzcndpxmFOoaRokZ9NqfoL8RUYUjYHd3Rcda1103Y3fJwX1L?=
 =?us-ascii?Q?NEWfJp6ZmPHOWPRMJD/NBjtBNymYtkWli02INY4XuYbd+Oo4DGH9r+TesKri?=
 =?us-ascii?Q?190lhMLqQp7Fni6gkLHvJYH6pNQp5d8HsTfrwwYkzp6vGT6whlHHipMIpxdF?=
 =?us-ascii?Q?iqXqS1YnELP9VYydDyuLTWYcuG7/p3ID2++TVIzELGuBqOU42VeuNgbQjEiO?=
 =?us-ascii?Q?zTth0CpUQBWd/8mozskIqojzegt8hFxbJv82okGnjd4aA7kSxHDJmf8XJAUd?=
 =?us-ascii?Q?3TMQFPsGqObYV4g8dUS3Ho3zX9rHLMbobNmr3hJtL1/2UYBsesOtvQgU7TGY?=
 =?us-ascii?Q?LIyg6POSxTkOpdQDpA+TWOxMdASjTntf+nz56RGO9tsfUWenATodJrbxGW0R?=
 =?us-ascii?Q?biMERroRPagGR0n8RKn/a2P0RdjKj98MClQ7ZcIQWHqO8hw4jd9x03HCyziy?=
 =?us-ascii?Q?zVg8HgOpFFFBEb7SOfmgYacGG3gszJEfVoPEDf6oGNg6dMqeAyRUrfCWfAcG?=
 =?us-ascii?Q?UfKCmhf9vhl2svdG40kdMmDJsLGx5vZB6RwS2ClSnFRl8j9bnWB5GROYqe8b?=
 =?us-ascii?Q?NnP+upiY7GuB2rKHCJfn/wG6IBxD6M8twwukSfMYQGMIcE98HZVfBYHFfi+L?=
 =?us-ascii?Q?zjwC1kbGU/NS4fCvD2U1d1NyZE39vYhPeEGCdlJs/deNYMA/YQ+YL56bxA0o?=
 =?us-ascii?Q?HU62zK6rYvyX+DS6Vw80ZH+idomIAESAhL/TQRoyJSRZSh8oLqH6PrdTHN4P?=
 =?us-ascii?Q?1S19c24CxH5s5SP8u9AbOxi3wdu8s9oTUMDZrf6Os4G9AU4SJunt4ZGxxUbE?=
 =?us-ascii?Q?sZLUEJRsffJ2RXxQMKhUAW419uK+i3pzeRl8XBkXqva9dehp7PzSXz4m7e+k?=
 =?us-ascii?Q?EcCYznxEG7tH2Z0QkJLTxEjm0X1jIVNwakoX8qJbWPptHeEMYuiNPZcb52WR?=
 =?us-ascii?Q?fruYCbC3dzPKQc+LYWIPD9XBcxUcqsb+1JQooM3piOWLUZjbBOrVdD4RTO43?=
 =?us-ascii?Q?dhJOPE6/sAoMFAny8q55n64psT1/3FZ+2RDwX2Jamo8v55+KghGESCOqG+0I?=
 =?us-ascii?Q?1zCgh4drfNM4f7J5H6xtieQFaKkk4sbMEQgBe2TR86I6G8GfPrnySgoO4UVK?=
 =?us-ascii?Q?gENzjGeuFA=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Xx2Cz+IhGCvxNVrBizaW2XwhFvNE/OgO4otEdqPqsqi0LWkbbQddyizaMi+s194f2JGzU9pswxF2ca5Z+a/acAeMYh3r2L0a5LCV3JtUAh2HFL/QJezwHs2HKELzVuOhRD6su7ritK0YGqBuCyplGk+ALHUcDPjIVCh9jnWhInUYbFx+RruXtXxY0qEnMYKp3mE8HOBjzJhND7NcTDl4d9Dz8Nw/mpf7Y7huQvuVJG66zM6uZKjNYL/8fxhd89d8CIiPBc56sINcKWTDSduz3Xom21g+Ws4/U/hbog8nG9z8QlQ4NVINcFtJinajvX2AtQNQdmmgis+xwVoycXKFew==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe3a4b8d-7fb6-4c3e-c9b6-08df5a33c983
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:44:18.0297 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 3APNubZgu166G3t8dizUUUmQEqUwXZd7emABMl8wYIIyHKQs0Qsb0TRO1QgHDfhBYC8+iMQ8oTGuwKlV8Xn45oTV3t0GfMjdsOBwH941Z+U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EAYPR11MB9586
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



>-----Original Message-----
>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Sent: Monday, December 14, 2026 3:28 PM
>To: intel-xe@lists.freedesktop.org
>Cc: Ruhl, Michael J <michael.j.ruhl@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>; Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Subject: [PATCH v4 13/13] drm/xe/debugfs: Only show the BMG G7 residency
>where the PMT telemetry has it
>
>The G7 residency is only in the third BMG PUNIT telemetry, GUIDs
>0x1e2f8202 and 0x1e2f8302. On the first two, where the G7 residency is
>read, the PMT telemetry has ADM_C6_RESIDENCY instead.
>
>Leave the G7 residency out of the definition of the first two, and leave
>out of the residencies in debugfs the ones the telemetry of the device
>does not have.
>
>Behavior change: on BMG with the first or second PUNIT telemetry,
>dgfx_pkg_residencies no longer has a "Package G7" line, which showed the
>ADM C6 residency. Nothing changes with the third one.
>
>v2 (Rodrigo+LLM):
> - Log at debug level the residencies the telemetry does not have
>   (Karthik).
>
>v3 (Rodrigo+LLM):
> - Add the Fixes tag (Sashiko).

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>Fixes: 3cc0bce86e68 ("drm/xe/xe_debugfs: Expose G7 package state residency
>counter through debugfs")
>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_debugfs.c | 4 ++++
> drivers/gpu/drm/xe/xe_vsec.c    | 4 ----
> 2 files changed, 4 insertions(+), 4 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_debugfs.c
>b/drivers/gpu/drm/xe/xe_debugfs.c
>index c51b21a0d599..036f7ad20183 100644
>--- a/drivers/gpu/drm/xe/xe_debugfs.c
>+++ b/drivers/gpu/drm/xe/xe_debugfs.c
>@@ -155,6 +155,10 @@ static void read_residency_counter(struct xe_device
>*xe, enum xe_pmt_sample samp
> 	int ret;
>
> 	ret =3D xe_pmt_read_sample(xe, sample, &residency);
>+	if (ret =3D=3D -ENOENT) {
>+		drm_dbg(&xe->drm, "%s residency is not in the PMT telemetry
>of the device\n", name);
>+		return;
>+	}
> 	if (ret) {
> 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n",
>name, ret);
> 		return;
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index c6001eafefa4..3ea2c86d0ff3 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -785,8 +785,6 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
> 	[XE_PMT_G2_RESIDENCY]			=3D
>XE_PMT_SAMPLE(166, 64, 0, 63),
> 	[XE_PMT_G6_RESIDENCY]			=3D
>XE_PMT_SAMPLE(167, 64, 0, 63),
>-	/* ADM_C6_RESIDENCY in this revision */
>-	[XE_PMT_G7_RESIDENCY]			=3D
>XE_PMT_SAMPLE(150, 64, 0, 63),
> 	[XE_PMT_G8_RESIDENCY]			=3D
>XE_PMT_SAMPLE(168, 64, 0, 63),
> 	[XE_PMT_G10_RESIDENCY]			=3D
>XE_PMT_SAMPLE(169, 64, 0, 63),
> 	[XE_PMT_MODS_RESIDENCY]			=3D
>XE_PMT_SAMPLE(154, 64, 0, 63),
>@@ -806,8 +804,6 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
> 	[XE_PMT_G2_RESIDENCY]			=3D
>XE_PMT_SAMPLE(166, 64, 0, 63),
> 	[XE_PMT_G6_RESIDENCY]			=3D
>XE_PMT_SAMPLE(167, 64, 0, 63),
>-	/* ADM_C6_RESIDENCY in this revision */
>-	[XE_PMT_G7_RESIDENCY]			=3D
>XE_PMT_SAMPLE(150, 64, 0, 63),
> 	[XE_PMT_G8_RESIDENCY]			=3D
>XE_PMT_SAMPLE(168, 64, 0, 63),
> 	[XE_PMT_G10_RESIDENCY]			=3D
>XE_PMT_SAMPLE(169, 64, 0, 63),
> 	[XE_PMT_MODS_RESIDENCY]			=3D
>XE_PMT_SAMPLE(154, 64, 0, 63),
>--
>2.56.0

