Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4715606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 06:04:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Pj2ny3xY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A3A510E1E9;
	Thu,  3 Dec 2026 06:04:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 99C8110E1E9;
 Thu,  3 Dec 2026 06:03:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796277828; x=1827813828;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2SLTz5eDlJdakva3WGQ0DPcvKWNybK3a4MBDYfbdy9Y=;
 b=Pj2ny3xYt7VdaqG3E3QzoZrXjIIvTDNqm9CXo1tp+KypdrIwwz8VBzsa
 B7iF1ABmh2g3vSlbWa1TaONrs62NMdR+jrLEUy2Hu2eAx2NWW32BUwInj
 kcPebOyUBk2yBv4dTX9AArPHNBg2HEHnb8JHc15YepXiPdxt6zGjrvVv8
 Rww6awsN5B+8IddoOe+9fNSoDzL/jsD6fjP4OczgsaZHSx/Yc8fD22+xD
 fiRi46tNnTkhipsPPf7XT6Mx4l8e7EbvgH17oHa7fFMquR5gVhZM47LDv
 KwyOY1JiGtQcB1lQr7PvDGpg6Aiv+8kx1YDE7ZOIvzIZMtEIIWUZPgs4l Q==;
X-CSE-ConnectionGUID: qP/ZrZIhTi2MoI+sHS8rYQ==
X-CSE-MsgGUID: 8Uyy5fZURl21I4uYCJqOoQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5325995"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5325995"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:03:46 -0800
X-CSE-ConnectionGUID: WJIAdcYDTdi16JuXHfITUQ==
X-CSE-MsgGUID: KW97BV/5QQ+cpxoK2xCfUw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13970477"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:03:46 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:03:45 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:03:45 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.60) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:03:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bxQ2fC7/BCbxiIFC5xgs/7W8mXLdwUnfh8iUl+9Y3Uuj3qEzpt8z3KUQ7JvWVa4GDbrGkRKYLmIMB8tn6CjKAzIvC1MDAhCRKzm60YngoN4MTuL6N57uUIFocEzE1NsHjmFn3DdED5ASb0yXgAiUjPOIglO/Q2n2riCf/ieYSK+uHg7m2s2tA14HAkjS9BZEWWFbWKYEW7J5WY9Is/kT/LOyuxplWclGp3tE4m9o6v0C7KcOmZxRRfk99hX/3niwoOWjcjj5obn1QurxjSsuYe3jvSm+JjdcHy9Ci7OaFUns5pO7Bbjw4Rg6OidH7xOFSxNMAT+jUAbTGLx7EJBuUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2SLTz5eDlJdakva3WGQ0DPcvKWNybK3a4MBDYfbdy9Y=;
 b=rPBbLizns7vBM366lHu9REoixOPeFVrZ/DSE+PBLvZPNKfe07b+jVSP48rwU0+MznWfH4PPV45aBLkECzwdlNRhnYE/5Hfi5rDn0vaUvaT16zVFo/lpstSCIUV6xEJujjXM63aCql28ZdxQ/6NVt2aNGAloGKZJ03IyPpcH6YbwIhzjaAiFlbp064uNMqsneSjFgQTKL15Bq9WzFnAhv6S2giALSBCSk4NUZQMNkNiTPF2Xk+86AyLut45ye9k5JDSwlkr1yUzY1geRraRnOrgYr4exV8PzHge2r3AThvBh+o5Xq4IiQvCX48lsCoEinKsF4WeP21AubxGpUvcDv7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PR11MB131308.namprd11.prod.outlook.com (2603:10b6:8:502::7)
 by DS4PR11MB455855.namprd11.prod.outlook.com (2603:10b6:8:507::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 06:03:38 +0000
Received: from DS4PR11MB131308.namprd11.prod.outlook.com
 ([fe80::40c0:7a50:a98c:8920]) by DS4PR11MB131308.namprd11.prod.outlook.com
 ([fe80::40c0:7a50:a98c:8920%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:03:38 +0000
From: "Tangudu, Tilak Tirumalesh" <tilak.tirumalesh.tangudu@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "igt-dev@lists.freedesktop.org"
 <igt-dev@lists.freedesktop.org>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Sousa, 
 Gustavo" <gustavo.sousa@intel.com>, "Atwood, Matthew S"
 <matthew.s.atwood@intel.com>
Subject: RE: [PATCH i-g-t v2 2/3] lib/xe/xe_spin: Use MI_SEMAPHORE_WAIT_64
 when needed
Thread-Topic: [PATCH i-g-t v2 2/3] lib/xe/xe_spin: Use MI_SEMAPHORE_WAIT_64
 when needed
Thread-Index: AQHdgtYi7DWxO3nLpkOIdmGf2fXmlLdK0liA
Date: Thu, 3 Dec 2026 06:03:38 +0000
Message-ID: <DS4PR11MB131308CAAAEDD09EE76304D306C84B2@DS4PR11MB131308.namprd11.prod.outlook.com>
References: <20261202223856.1032200-5-rodrigo.vivi@intel.com>
 <20261203032636.1383656-5-rodrigo.vivi@intel.com>
 <20261203032636.1383656-7-rodrigo.vivi@intel.com>
In-Reply-To: <20261203032636.1383656-7-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PR11MB131308:EE_|DS4PR11MB455855:EE_
x-ms-office365-filtering-correlation-id: e90b1f7c-1a9a-4437-cd08-08df51032cd9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261009223027099003|4143699003|11063799006|6133799003|3023799007;
x-microsoft-antispam-message-info: YlT6MYStfhUt1Wb/T4YmT1SPgZ623SNsH2zOJP+shMD252I7N7y5EudIdygkBzacFgOA6afXtytC7FKXLsHO7fcykoTti/+fIMUZhOGaVq11HZ19DsbWH6M7E+WBQpDJAbf/o6li4wGFuGKtMUAqEEaYdZ+/Qhaflnlvip/rl0mfnrKz+mpML10UQXDmZvgMEmOJZxcQG7FtkKwHryaBkGdO6oeXpQH9MKaJUGkI+Q/7uIIIbKN8zPVAPxiLpOfmB+G2/dxJ/Pw9qkQzBG5lcKai5e4kpA81ESg7HCTts4kBc9GwHhsGBm3OxefAmd36BsskfiH4IE6XY+zfYC/1KP7aGQyErkwydwdy4TRe8nWGPJz1SNpP/+Dp2k8BpYekIWsb1bhZq6Q77AX7IXHYtQxFUgsCTq610b/2tVNh2snX2O2yNNwdiAW2a1bOuRQnRxOEjW78ITJqOArUvz0H3+Ecc7eqMxoaW+Y5T7oDXHaQlhdPetabDRVFaiAlJH3xUl0Lj0FCf2mwr4USDCxn3VEaQRhZew2XdA4uMg4tDpHf7xA5aINiMZ5+6tGnxJg+hiuG3U78aNkpbDdq3/OYyTMvwN+unW0C+PYT7JROg9S6A0hOnG7tu+InWu2DIfcIOpkjM/yGR6ezojiXIwWQ7Za/IJPwyxcPve7d+AP80EvZDdCT+V5M2e1T2HetiFyF38fpfTvdmt1NTB/agVU4OvSnuxwToTie7QDtQZ3DLyA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PR11MB131308.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261009223027099003)(4143699003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?/z7GDImF5+/YUJfppdlQcVI/sO2BKli7kA08EQRqIRgQPMsYqJwhTD1zFZr0?=
 =?us-ascii?Q?XmJoMtW9LDXKW1nW5I1VaGObZHkklV75/1/wBeIZV0EiionZE6muy2mgdH6J?=
 =?us-ascii?Q?UCFhL6VPJqfgHBAKeUTaEqlDFbMK1c4FGbHcODL76gIB5Qr5NIeJ/6MNqBf1?=
 =?us-ascii?Q?HCn2jaT7iHUT+q58QCjF3Hu/0/vM6X3AW19aIFU2zKp5yie7PqvHUSFWQtq1?=
 =?us-ascii?Q?AAaRK8vGwqrebpu1knnemd5iKxqJt0ZZhKTKRbXeoj9mgbYL/w3XAoCfRrUi?=
 =?us-ascii?Q?TrIurpGRiOYPfGWdIM9Zsg30knFzHDl+5pbkiKRK6DtPFN8Ik/pUZNTApm49?=
 =?us-ascii?Q?OXxHsQmd4wSXWWeFvby5ky2C1UnhCbtkqJ+5pO5zGPOBeKwDHnTPD1bVLV7s?=
 =?us-ascii?Q?wPvCkqMrVky5MCfeGMOTRmpUjbaaMoS8epnHcc0cd1120mX1qPPjMZ0anEif?=
 =?us-ascii?Q?/5eGXb6K2GfMmof1edV5kVEoQYfBgMQeH4QoKq2Bh4As86E481nQGQ6zeURB?=
 =?us-ascii?Q?q+1+45BCBZwsXPsomT3U/dR4tLGLNj4ZKKArcjbjJth4yFSba9NseQAsDYZl?=
 =?us-ascii?Q?DVCN70op2kzlEZOKtwnhhkAL1A2cZZHqhLn+a+4hOK19beT12sLMSUgjOBWg?=
 =?us-ascii?Q?+koFTozYyqL4k4i3KueNkBpDcoMxNAeXnAgzte0U70BlOkpixYIif/4pXKNp?=
 =?us-ascii?Q?hSAwRrNC4ni9p0iqStE2X4dR6nV6DRZutp8qpAof+Q/94KJa/EtjORgdiFaU?=
 =?us-ascii?Q?rXqluoCvvouLZH+4JkGZHnGOxy3LtOLs3FbriDNmUYqNh2yoYyefG7xXMli8?=
 =?us-ascii?Q?2yXsTQteufyK/bn5BOBLw5cxLx46hLYprLcL02WToZhjW/stNZHt/dtrVx9Y?=
 =?us-ascii?Q?+kEYWSXK5wqrrAVcMBO67JNVUi+yQPFstv8Ocd1UvUHWbnVDIznK8HAcTN0D?=
 =?us-ascii?Q?czoAC50vO9XoSXWFl6WVqE4BOe6R8UyE8dUvagfVPoStG4oBfvE2ACRhEQPf?=
 =?us-ascii?Q?+Rfo94npAcq484ogNRjsnJlZq1W9vdWroW/wTKc1PRTUHtHxL6RX8TmBUL5k?=
 =?us-ascii?Q?CkT85ghutfbzx59Np2DuJTlZAOrnt3Y4NgsUDFswEhNfHtCwYgJS7u0YzSIQ?=
 =?us-ascii?Q?/Q9Gu64v793PIbaSiDcw9BS2kedqdlg8MAu2s66u1Qcm1Vj+ZJkDkfyrp/n4?=
 =?us-ascii?Q?+6tBAdtT7exWZxEsIbFUNfQYsIkjD0w14k9ToL++sXlhT3RBtbtYywlsq2SW?=
 =?us-ascii?Q?VwA4KpKX7EfO9OfmgjZ7ZSh/55WT+2eRdygFd26cMNlAGxjXCXXNcVbVWVUo?=
 =?us-ascii?Q?WxzArdrE9p/vfeuvnsNUBXQqMWqvtsvCQh1xmYQ9ImKAouPKfuwUDPB4YJgq?=
 =?us-ascii?Q?mC3lEsm/Ri/Cg5k1ssmsJweRy7gCGQdPVgF4WM/oZ31FwZcxg7KlY/gfONwb?=
 =?us-ascii?Q?vBIRQENuthStgtua1pZ9ZYOxU0D7te/itLgE0ysnGxTsg9R2fDCJ579A+lsw?=
 =?us-ascii?Q?SKKM3yEQ/HXmBkeKTIq5DRQ/ErXWp0SQBoKSez/mHC9A4XaQHdQgR7fagGTw?=
 =?us-ascii?Q?+53XDTdQ9qhL1J0s1epKMPXZPkG2jk9axeSdxAXJhDLYpnSoMNi52U4tTNHV?=
 =?us-ascii?Q?5Ee0YT9QuUG9wEHmHxvfcVfySHNa4MTSMWBN2uSi4I/iu4nN1n+njahDbZVD?=
 =?us-ascii?Q?61PPTOUcUh9Ds6ieBm89YT8Cvr8VKsPy1BEb4vtDqYM3jAwpsfioNLuBv0k/?=
 =?us-ascii?Q?3N68X/gNkIAubchN/gXgALI2iPVqnh4=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: hMXLu5hGbsgYocdqErFUMcjuc2kHik/hC6sSkN4PB7SInvGjbRT5qoC1xC3XlhOEHWWb+ZNzcNcnYaxZoy/YS03bzr7r6KLEIhIuF3XQyjOxqhWk9nLI2kQNmOcgQ2K1OXjgqJi7E1BTdsxMhfkMFJUn09g6jBXqftyaCQAec50CAX1m3dNZVJQ01Z6iufSQiYP5ana013H3lX5ci/av++f1/blLVGhdPrcKb/ZWq1OPZD4/ggUgg4tHr5W5mbLSKC+A+0K3cZFWHFacxVj4EWh6W/XBk7dOn9y9EaOOdSjr2Sl6kJNXIUeBBwg4dDet+Oke6awL50BQ83mS3a0BCw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PR11MB131308.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: e90b1f7c-1a9a-4437-cd08-08df51032cd9
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 06:03:38.8729 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: C8e3TobOngVo3EHdmCJa88b3ILClS4RpudPSkCi37hG5nFMZawe8yiIIHPzXtNxxWixyiUaxw6KjszV705oUVS0GZkN8737A4kFla8xYjfKTkkovvgLbgyN60izhaw5f
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB455855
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
> From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
> Sent: 03 December 2026 08:57
> To: igt-dev@lists.freedesktop.org
> Cc: intel-xe@lists.freedesktop.org; Tangudu, Tilak Tirumalesh
> <tilak.tirumalesh.tangudu@intel.com>; Sousa, Gustavo
> <gustavo.sousa@intel.com>; Atwood, Matthew S
> <matthew.s.atwood@intel.com>; Vivi, Rodrigo <rodrigo.vivi@intel.com>
> Subject: [PATCH i-g-t v2 2/3] lib/xe/xe_spin: Use MI_SEMAPHORE_WAIT_64
> when needed
>=20
> The spinner emits a semaphore wait with ctx_ticks and for the multi queue
> switch point. Use xe_emit_semaphore_wait() so it is
> MI_SEMAPHORE_WAIT_64 on the platforms that need it.
>=20
> xe_spin_init() has no device to check, so add an fd to xe_spin_opts. It i=
s only
> needed for the options that emit a semaphore wait, and it is checked ther=
e so
> a missing fd fails on every platform. Pass it from the callers that use t=
hose
> options.
>=20
> v2 (Rodrigo+LLM):
>  - Set the fd after xe_legacy reopens it with CLOSE_FD (Copilot).
>=20
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
LGTM
Reviewed-by: Tangudu, Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> ---
>  benchmarks/gem_wsim.c             |  2 ++
>  lib/xe/xe_legacy.c                |  1 +
>  lib/xe/xe_spin.c                  | 30 ++++++++++++++++--------------
>  lib/xe/xe_spin.h                  |  3 +++
>  tests/intel/xe_exec_mix_modes.c   |  2 +-
>  tests/intel/xe_exec_multi_queue.c |  3 ++-
>  tests/intel/xe_render_copy.c      |  2 +-
>  tests/intel/xe_spin_batch.c       |  4 ++--
>  tests/intel/xe_sriov_scheduling.c |  2 +-
>  9 files changed, 29 insertions(+), 20 deletions(-)
>=20
> diff --git a/benchmarks/gem_wsim.c b/benchmarks/gem_wsim.c index
> 8cdf940f9..a538cb404 100644
> --- a/benchmarks/gem_wsim.c
> +++ b/benchmarks/gem_wsim.c
> @@ -1904,6 +1904,7 @@ xe_alloc_step_batch(struct workload *wrk, struct
> w_step *w)
>  	w->duration.requested_ticks =3D xe_spin_nsec_to_ticks(fd, eq-
> >hwe_list[0].gt_id,
>  							    1000LL *
> get_duration(wrk, w));
>  	xe_spin_init_opts(&w->xe.data->spin,
> +			  .fd =3D fd,
>  			  .addr =3D w->xe.exec.address,
>  			  .preempt =3D (w->preempt_us > 0),
>  			  .ctx_ticks =3D w->duration.requested_ticks); @@ -
> 2884,6 +2885,7 @@ static void do_xe_exec(struct workload *wrk, struct
> w_step *w)
>  		w->duration.requested_ticks =3D xe_spin_nsec_to_ticks(fd, eq-
> >hwe_list[0].gt_id,
>  								    1000LL *
> get_duration(wrk, w));
>  		xe_spin_init_opts(&w->xe.data->spin,
> +				  .fd =3D fd,
>  				  .addr =3D w->xe.exec.address,
>  				  .preempt =3D (w->preempt_us > 0),
>  				  .ctx_ticks =3D w->duration.requested_ticks);
> diff --git a/lib/xe/xe_legacy.c b/lib/xe/xe_legacy.c index b7054756c..e9f=
de2b6e
> 100644
> --- a/lib/xe/xe_legacy.c
> +++ b/lib/xe/xe_legacy.c
> @@ -87,6 +87,7 @@ xe_legacy_test_mode(int fd, struct
> drm_xe_engine_class_instance *eci,
>=20
>  	if (flags & CLOSE_FD)
>  		fd =3D drm_open_driver(DRIVER_XE);
> +	spin_opts.fd =3D fd;
>=20
>  	vm =3D xe_vm_create(fd, 0, 0);
>  	bo_size =3D sizeof(*data) * (n_execs + extra_execs); diff --git
> a/lib/xe/xe_spin.c b/lib/xe/xe_spin.c index 2863d2163..6bedf13e5 100644
> --- a/lib/xe/xe_spin.c
> +++ b/lib/xe/xe_spin.c
> @@ -55,6 +55,13 @@ void xe_spin_init(struct xe_spin *spin, struct
> xe_spin_opts *opts)
>  	uint64_t timestamp_addr =3D opts->addr + offsetof(struct xe_spin,
> timestamp);
>  	int b =3D 0;
>  	uint32_t devid;
> +	bool sem64 =3D false;
> +
> +	if (opts->ctx_ticks || opts->multi_queue_switch ||
> +	    opts->multi_queue_switch_on_wait) {
> +		igt_assert_f(opts->fd > 0, "xe_spin_opts.fd is needed for a
> semaphore wait\n");
> +		sem64 =3D xe_has_sem64(opts->fd);
> +	}
>=20
>  	spin->start =3D 0;
>  	spin->end =3D 0xffffffff;
> @@ -82,10 +89,8 @@ void xe_spin_init(struct xe_spin *spin, struct
> xe_spin_opts *opts)
>  		spin->batch[b++] =3D ticks_delta_addr;
>  		spin->batch[b++] =3D ticks_delta_addr >> 32;
>  		spin->batch[b++] =3D 0;
> -		spin->batch[b++] =3D MI_SEMAPHORE_WAIT |
> MI_SEMAPHORE_POLL | MI_SEMAPHORE_SAD_EQ_SDD;
> -		spin->batch[b++] =3D 0;
> -		spin->batch[b++] =3D ticks_delta_addr;
> -		spin->batch[b++] =3D ticks_delta_addr >> 32;
> +		b +=3D xe_emit_semaphore_wait(&spin->batch[b], sem64,
> MI_SEMAPHORE_SAD_EQ_SDD,
> +					    false, 0, ticks_delta_addr);
>  	}
>=20
>  	loop_addr =3D opts->addr + b * sizeof(uint32_t); @@ -180,22 +185,18
> @@ void xe_spin_init(struct xe_spin *spin, struct xe_spin_opts *opts)
>  	}
>=20
>  	/*
> -	 * Insert a MI_SEMAPHORE_WAIT_CMD instruction with condition
> controlled
> -	 * by the user which acts as a queue switch point in multi queue
> mode.
> +	 * Insert a semaphore wait with condition controlled by the user
> which
> +	 * acts as a queue switch point in multi queue mode.
>  	 */
>  	if (opts->multi_queue_switch || opts->multi_queue_switch_on_wait)
> {
>  		uint64_t wait_addr =3D opts->addr + offsetof(struct xe_spin,
> wait_cond);
> -		uint32_t sema_cmd =3D MI_SEMAPHORE_WAIT_CMD |
> MI_SEMAPHORE_POLL |
> -				    MI_SEMAPHORE_SAD_EQ_SDD | 3;
> +		uint32_t flags =3D MI_SEMAPHORE_SAD_EQ_SDD;
>=20
>  		if (opts->multi_queue_switch_on_wait)
> -			sema_cmd |=3D
> MI_SEMAPHORE_QUEUE_SWITCH_MODE;
> +			flags |=3D MI_SEMAPHORE_QUEUE_SWITCH_MODE;
>=20
> -		spin->batch[b++] =3D sema_cmd;
> -		spin->batch[b++] =3D 0;
> -		spin->batch[b++] =3D wait_addr;
> -		spin->batch[b++] =3D wait_addr >> 32;
> -		spin->batch[b++] =3D 0;
> +		b +=3D xe_emit_semaphore_wait(&spin->batch[b], sem64, flags,
> true, 0,
> +					    wait_addr);
>  	}
>=20
>  	spin->batch[b++] =3D MI_COND_BATCH_BUFFER_END |
> MI_DO_COMPARE | 2; @@ -500,6 +501,7 @@ void xe_cork_sync_start(int fd,
> struct xe_cork *cork)  {
>  	igt_assert(cork);
>=20
> +	cork->spin_opts.fd =3D fd;
>  	cork->spin_opts.addr =3D cork->addr[0];
>  	cork->spin_opts.write_timestamp =3D true;
>  	cork->spin_opts.preempt =3D true;
> diff --git a/lib/xe/xe_spin.h b/lib/xe/xe_spin.h index 75a6ada42..d919cee=
00
> 100644
> --- a/lib/xe/xe_spin.h
> +++ b/lib/xe/xe_spin.h
> @@ -44,6 +44,8 @@ struct xe_spin_mem_copy {
>=20
>  /**
>   * struct xe_spin_opts
> + * @fd: xe device fd, needed with @ctx_ticks, @multi_queue_switch or
> + * @multi_queue_switch_on_wait to pick the semaphore wait instruction
>   * @addr: offset of spinner within vm
>   * @preempt: allow spinner to be preempted or not
>   * @multi_queue_switch: Add a SEMAPHORE_WAIT multi-queue switch point
> @@ -57,6 +59,7 @@ struct xe_spin_mem_copy {
>   * Used to initialize struct xe_spin spinner behavior.
>   */
>  struct xe_spin_opts {
> +	int fd;
>  	uint64_t addr;
>  	bool preempt;
>  	bool multi_queue_switch;
> diff --git a/tests/intel/xe_exec_mix_modes.c
> b/tests/intel/xe_exec_mix_modes.c index 373058277..adef8ff2a 100644
> --- a/tests/intel/xe_exec_mix_modes.c
> +++ b/tests/intel/xe_exec_mix_modes.c
> @@ -279,7 +279,7 @@ run_job_multi_queue(int fd, struct
> drm_xe_engine_class_instance *hwe)
>=20
>  	for (i =3D 0; i < N_GROUP_QUEUES; i++) {
>  		/* Yield the shared engine at a switch point instead of busy-
> spinning. */
> -		xe_spin_init_opts(spin[i], .addr =3D addr[i], .preempt =3D true,
> +		xe_spin_init_opts(spin[i], .fd =3D fd, .addr =3D addr[i], .preempt =3D
> +true,
>  				  .multi_queue_switch =3D true);
>  		sync.addr =3D addr[i] + (char *)&spin[i]->exec_sync - (char
> *)spin[i];
>  		exec.exec_queue_id =3D exec_queues[i];
> diff --git a/tests/intel/xe_exec_multi_queue.c
> b/tests/intel/xe_exec_multi_queue.c
> index b9f72968b..a34b37877 100644
> --- a/tests/intel/xe_exec_multi_queue.c
> +++ b/tests/intel/xe_exec_multi_queue.c
> @@ -475,7 +475,8 @@ __test_priority(int fd, struct
> drm_xe_engine_class_instance *eci,
>  	for (i =3D 0; i < num_queues; i++) {
>  		uint64_t spin_addr =3D addr + i * sizeof(struct xe_spin);
>=20
> -		xe_spin_init_opts(spin[i], .addr =3D spin_addr,
> .multi_queue_switch_on_wait =3D true,
> +		xe_spin_init_opts(spin[i], .fd =3D fd, .addr =3D spin_addr,
> +				  .multi_queue_switch_on_wait =3D true,
>  				  .write_timestamp =3D true);
>  		/*
>  		 * Pre-set all spinners to preempt-wait so each queue, once
> diff --git a/tests/intel/xe_render_copy.c b/tests/intel/xe_render_copy.c =
index
> a2a0f652d..4c5bdc24b 100644
> --- a/tests/intel/xe_render_copy.c
> +++ b/tests/intel/xe_render_copy.c
> @@ -488,7 +488,7 @@ static void mem_copy_busy(int fd, struct
> drm_xe_engine_class_instance *hwe, uint
>  	spin_addr =3D intel_allocator_alloc_with_strategy(ahnd, bo, bo_size, 0,
>=20
> 	ALLOC_STRATEGY_LOW_TO_HIGH);
>  	xe_vm_bind_sync(fd, vm, bo, 0, spin_addr, bo_size);
> -	xe_spin_init_opts(*spin, .addr =3D spin_addr, .preempt =3D true,
> +	xe_spin_init_opts(*spin, .fd =3D fd, .addr =3D spin_addr, .preempt =3D =
true,
>  			  .ctx_ticks =3D xe_spin_nsec_to_ticks(fd, 0,
> duration_ns),
>  			  .mem_copy =3D &mem_copy);
>  	igt_assert_eq(pthread_mutex_unlock(lock_init_spin), 0); diff --git
> a/tests/intel/xe_spin_batch.c b/tests/intel/xe_spin_batch.c index
> 6d2736eeb..08f628b3b 100644
> --- a/tests/intel/xe_spin_batch.c
> +++ b/tests/intel/xe_spin_batch.c
> @@ -282,7 +282,7 @@ static void xe_spin_fixed_duration(int fd, int gt, in=
t
> class, int flags)
>  	spin_addr =3D intel_allocator_alloc_with_strategy(ahnd, bo, bo_size, 0,
>=20
> 	ALLOC_STRATEGY_LOW_TO_HIGH);
>  	xe_vm_bind_sync(fd, vm, bo, 0, spin_addr, bo_size);
> -	xe_spin_init_opts(spin, .addr =3D spin_addr,
> +	xe_spin_init_opts(spin, .fd =3D fd, .addr =3D spin_addr,
>  				.preempt =3D true,
>  				.ctx_ticks =3D xe_spin_nsec_to_ticks(fd, 0,
> duration_ns));
>  	exec.address =3D spin_addr;
> @@ -371,7 +371,7 @@ static void xe_spin_mem_copy_region(int fd, struct
> drm_xe_engine_class_instance
>  	spin_addr =3D intel_allocator_alloc_with_strategy(ahnd, bo, bo_size, 0,
>=20
> 	ALLOC_STRATEGY_LOW_TO_HIGH);
>  	xe_vm_bind_sync(fd, vm, bo, 0, spin_addr, bo_size);
> -	xe_spin_init_opts(spin, .addr =3D spin_addr,
> +	xe_spin_init_opts(spin, .fd =3D fd, .addr =3D spin_addr,
>  			  .preempt =3D true,
>  			  .ctx_ticks =3D xe_spin_nsec_to_ticks(fd, 0,
> duration_ns),
>  			  .mem_copy =3D &mem_copy);
> diff --git a/tests/intel/xe_sriov_scheduling.c
> b/tests/intel/xe_sriov_scheduling.c
> index 75f1b2322..e1ef2208e 100644
> --- a/tests/intel/xe_sriov_scheduling.c
> +++ b/tests/intel/xe_sriov_scheduling.c
> @@ -162,7 +162,7 @@ static void subm_workload_init(struct subm *s, struct
> subm_work_desc *work)
>  	s->expected_ticks =3D xe_spin_nsec_to_ticks(s->fd, s->hwe.gt_id,
>  						  s->work.duration_ms *
> 1000000);
>  	for (unsigned int i =3D 0; i < s->slots; i++)
> -		xe_spin_init_opts(s->spin[i], .addr =3D s->addr[i],
> +		xe_spin_init_opts(s->spin[i], .fd =3D s->fd, .addr =3D s->addr[i],
>  				  .preempt =3D s->work.preempt,
>  				  .ctx_ticks =3D s->expected_ticks);
>  }
> --
> 2.56.0

