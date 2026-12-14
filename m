Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A41CA606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:07:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T7OOw+8A
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 661E110EC04;
	Mon, 14 Dec 2026 22:07:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 576F310E2AC
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:07:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797286049; x=1828822049;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=gzgYX/WBTlQq/KLu25duNDBmtfGqL7ZTtAvChuOQFwM=;
 b=T7OOw+8AE5l65N+um+nmz5R1h3kVY7Bm9KOMbDEjKyCDw4sFh3Io6cKQ
 wMXcZXX2i7NOaQkk4y/GnWyr23bZIv3Cg4RiYoIUmZys6VccizV+psyvj
 xnrP/QTTYBDvDlBZLI0saZB1PiVgKvf2DNCQN5gjDr/fnHG5XduZztvmU
 UqKswfQsbLlqNPZ0vX8vgWYGLiNVd7BqbXKdsB9JAtuxoqBgfNHUmW/6I
 G5nFuUAFk2iO0Jszm/B6As1q+QhDl9HdaakyXihxaGT0soWG9ctv4qC+D
 /YYYO+qg5/x6LLTKsnCTsrNCri5dQLIixbOyoGCUIyHEoJ3eUX0t7FwOT A==;
X-CSE-ConnectionGUID: yPlu+37aSuSzS+O1voEC1Q==
X-CSE-MsgGUID: 1qnYYGoFTfOC7/AS+d4pRA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6325202"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6325202"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:07:28 -0800
X-CSE-ConnectionGUID: KiM/2SL2R3Sxe20CjHPkTw==
X-CSE-MsgGUID: NkL7MLXVQmiM2hWpt0B2uw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16697568"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:07:28 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:07:27 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:07:27 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.52) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:07:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WoRS6ioleaVvA77jFFMDk6dTkhnLkN9jrYX7c+1wW5BreApgMDDJwTz2oVuRoMgJd+PCV9s9L18WkxHIQ46OMz47s0VWXlgLmKhOuqfyKtXIEIpZLUU/n6MYxK9j0qtYhydwNNAIjpac6qCBG6vCXJplkuojc3EmD96NlfHjnAUlymYaQS05rrU6jnlWWLtHykbqLDJpcJJt9mmwjr/PNxEbBFgtEmFPQtS8cP+RCI9p84N3al3zkS5j7RjEyabXIVQUsDlsq5ZqAsXt/GgfOEgxCG22U73xR5EETjjhAIB8rufuznPlCXLhhdvN6VlvkIkygtnGkhql1g11QvSI9A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=gzgYX/WBTlQq/KLu25duNDBmtfGqL7ZTtAvChuOQFwM=;
 b=V0DGkw9UO5gqza/Mz6mGmNxbzN9rXwYyXrjsNtMjDg9u99DFCx5V+ZUUhvlDcJV+49vfGscAtp2KU0gQMQi8yCxXFtSVnK4BKahDvl7UBoyF2dFLAOm23BSsrqoHUvwLSHGGxMuIdp0hRibTmL/NQpZcngOEkg+zKebHkiASpF6muKdzvLGHuPaww1tSbz/J6sH3bttCrlbThmNyNoypd4f7iDWKm8Q3v7FjJgZs3H8RpkjQgPJhwrvIqFhiCa6CIzL0KCSwJQN4elsQQofuwhjDDoA0QOaoIWvPDEMyxd2lxXM6FVjn75OoP9gkK6UHfKCYRO7hBpeCFmqD22IRqw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by SA1PR11MB7064.namprd11.prod.outlook.com
 (2603:10b6:806:2b7::11) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Mon, 14 Dec
 2026 22:07:19 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:07:19 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 03/13] drm/xe/hwmon: Use xe_pmt_read() for the PMT
 telemetry
Thread-Topic: [PATCH v4 03/13] drm/xe/hwmon: Use xe_pmt_read() for the PMT
 telemetry
Thread-Index: AQHdjAoA8uFw6dkEK0m4o/yBH0KdDbddFs/g
Date: Mon, 14 Dec 2026 22:07:18 +0000
Message-ID: <CH3PR11MB046149839065DB0EBE7E80BFF1C1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-18-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-18-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|SA1PR11MB7064:EE_
x-ms-office365-filtering-correlation-id: 73c85332-d55c-4b80-bd03-08df5a2e9ed8
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|4143699003|56012099006|11063799006|38070700021|22082099003|18002099003|261028144727099003|261022115727099003|261022105027099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: hLmDhoSHlOxb06egIzfgt0DPy56PjcixD6gGZuGxc7Ncm/P0OMgPssHS7uY8Uojyb62q066GETPh9Haf+kxOasHqSuYIQ9pMiOlRbFhADKmaJCTCFQEmTgM/gtpJiei3UC3i2uW4ktxr1SWPseFDPl0yN7/VjwQmRpd3kSt5V9N7B1fs8i8sIZ9nHmUOXpOqiPHAeIe+TSZB+IiAY9UtE/G1feAeq2prTOdFDemrhao7l4T8u6oVtvNJxF01dB/ucXB1PGkRYI5o5S1SAhyhH2pANIEaUWJHKWueP+g43g4sgRUxD57JHXqRr2py/vaDBTpz0zi4utMRdpXlTW/k0YmaVgjCi+qKAK7vi7tmHRQOkiX7jOzmmTvB6F/s/9y20J9BqLHr2XQCPgemGV1k7YJ4adCnrXtKRTHN6Jk6CMsv7u91bBGVkZyN+FMCgVmE92p6jwmXBZziPAdU2hK/qBDEKvwc5V1I64b09dT45ZInL5UUiqj8KGEu5O1SVhq/ZfHmev6qwJzvV2guifPWBSn90Lym2I0BFkbH7Zo3gtMdtch3azTFPLXv0clx/pI47l4ljiPaBthW9Ul9GLvffyOWJO01qLyXrCDkw1iz6YoGY1RFmSM1K7T+KbPqq7QSuFeBXyHj3oSVEr+jqiMLc9j3C80b0CNbfJlpSk1y3ZARGfg5iim8VkpEUsvPnvwjdujICMIR1HHeRDLr68VARGrKd1fcRXonedfxp6fndrc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(4143699003)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(261028144727099003)(261022115727099003)(261022105027099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?xK+MYEwchkxko+5NQG01sCXoZ2LzHebQBo/a1xovy2JELfWqQzpHTJPPNRKF?=
 =?us-ascii?Q?YeYAKAeKSXREJda/PWFwWrpegvXvF0Qcx891bmzbz2FFHoPI5mRxlaiQwh2k?=
 =?us-ascii?Q?j4GDgTO1dCdzFZuk0BoCDepYCe2zQowpv3EJx/Ta4hcbZfXSgU8l4V0meDIQ?=
 =?us-ascii?Q?1NneUjC5OFvdgysQ/N65Cg8Wr95Y508fvyddFXdv/rghPAgB8NBz3ImT+yTj?=
 =?us-ascii?Q?0SZKOYJPQOcRdxGFlaJ8wrhO8DY7kuDCGTh3B8jBwDpJ/36ejjU6ZuC3P7EM?=
 =?us-ascii?Q?zbyoB14Kg/8T+57ygBrawbx56Fd4ESQVpzFRlNyUS68pTzJqCFm1qAdmlCQW?=
 =?us-ascii?Q?1rmUQIkA/vTGCEHKwSTZZdp2H4g3EKMWsqbWcrqz3lbG7NYZnK4li0cgho2V?=
 =?us-ascii?Q?6ghjBxqAn0ze63+0emITrXvVHZMbGWyG3PtAVVKD1YsOnSTRdBbNHWQtd9sz?=
 =?us-ascii?Q?QvYQe0yGLHKrF0w0YR5PjXG2oDiPUoG7JSJNmvdfbeaW5so9/355YLmlFpac?=
 =?us-ascii?Q?rN011hcQAELBt+ooy55IJUgjPCG0lydEOJiLYD3UgqLvxm9DvYB8ASn/FQGh?=
 =?us-ascii?Q?OlWj22LqhmegQoMIvdPo/i0SmSdrNsGJJ8o+EqwduojfoM0K5IBPGGw4lvtS?=
 =?us-ascii?Q?wlhacn3AIqBeDzMN2uotHYuDE1e9dW1d5zvhmBrYlRGxlwxOH1/h1nB6BlVS?=
 =?us-ascii?Q?uE6evJ8WRDVCATqOnR5wnHYJrbRnRw04k9OwdR3lJo4AV3tgcCjvkBOHmIQD?=
 =?us-ascii?Q?nrvLxiV1ZtAKYACnKq1/it/dAQSC/wv+Rq2H14SnrBRm/zq9f19IZxnnFtla?=
 =?us-ascii?Q?gW7DaTWSWztEqD73WjWDMvr3wi4XB9Ugpg7C5HcGE3vvMkC2EZ7W1rA1axcE?=
 =?us-ascii?Q?Zs4oGNwKqkU5iMP71UymuBh0omiRK9Jtkg/EwEe4Z3INxsbF1HyKGQY2pkid?=
 =?us-ascii?Q?YUGpsDxPoeGIVJO/FnvpR/CXRkZ1a73BiowLG4DpvJVSwz0CCQ04Q5ZPDzky?=
 =?us-ascii?Q?/7TDhYEjWnE4EGYQXX6CGzsIvnz8oJdQ1oHWO1nhoHRMXud80Aw/36Ks1G9P?=
 =?us-ascii?Q?bhAPFIycd6ss4CW5XRZkY0yD2nreTb+8d4O0sjZVJ8qLwnmdTBWREYgVPkEP?=
 =?us-ascii?Q?YihFmXDSBqFFkCnDju9FVNDdhdOApTWeNq9NcTsB7OXf00B53lmPMSx0umMF?=
 =?us-ascii?Q?iPSdJiRdF+ukKuONC+3K01ho/cXMYMO8Geb/9mQmNaaKSxBhnlc9LwHTAVvj?=
 =?us-ascii?Q?W8UFyHFSGdrvShEmMyvnIjhrm3PGR96u7sHRi/043pTMrEFgMkc8RBbYljhg?=
 =?us-ascii?Q?77yyPpPu0OB0P6WPgiq5Mm+/WaBbCAOpveAJgtMcuRrVlKX56yf+Nk2A6+2v?=
 =?us-ascii?Q?rw+GXU5U4Q9xYdul1jQYnL00pgg31+8ta32FmFJVpl+W9HeqByXIseihX9qZ?=
 =?us-ascii?Q?hIWbaFgt0NIq/R5YuAKREkzmZV1oMRYoElsMVZXqtqdELFDRBB4cDzePDekg?=
 =?us-ascii?Q?9OhBfn/iiYxqbqlbO7QF4Rm199IJSmk9o4pD2iVGlr/R4y2QPj4VkAFLls3L?=
 =?us-ascii?Q?Tg88Zbxi2DF3BifUrZXleuFmWtXa7oLDqe6yGBJPFDbrnixLqDZxhl9ApWBi?=
 =?us-ascii?Q?QI0cBj5CowM7q0twzAyrXMF6ZhDxx03UEfzG/pVhzD9u+stN1fkE5MURBLwV?=
 =?us-ascii?Q?he3j2dM9GTuLeoo35zvoxcDAPbew10OM8rpK/ti8EJ0ZrW30US9r2ZgdcsxF?=
 =?us-ascii?Q?Os5Xc3if/Q=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Z0P1QoHvgWZWmRBssAf6e2tGdfOPADSjZNOdJnxkLpP/PrRDB8h7Hf+1xifkkRVQNkasPvb3doV6U1QwJ+FqzyJGEJseXyfFHODi5BjubKhz6uOZwHpLm5/RvysFD/KCAm3VYQmp1RZWxaJqRiNl2vFjAzeuvSfmO/deZYEYbX+3eajdNO04JdLkHKSL6saGqJefHCKq2NUQ+Hcu1gb5Ja6R198DOVeIgcw1SI+ze8sESF3soW5UjQy/FXKbbksM3gz664IQyZ9y0jBIPBegZCdAw2l4REkxtvPHHEEBvyiOaMJQJjnO+6txDhTVqcS6ew3phWeJxjTcwe2IO0mGSQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 73c85332-d55c-4b80-bd03-08df5a2e9ed8
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:07:18.9873 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ck1xBawkOnQ/XdZdYaxlHfih/g2oC3P8nyGOA0lFW7X0vALa2qB0+68oYQ99iUDUkFL+xiFQK/S5wUaX5Q/DhUYD9kkq9fnVgZAWlriZM+U=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA1PR11MB7064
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
>Subject: [PATCH v4 03/13] drm/xe/hwmon: Use xe_pmt_read() for the PMT
>telemetry
>
>Read the BMG energy and fan PWM from the PUNIT telemetry with
>xe_pmt_read(), instead of getting the GUID first with
>xe_vsec_get_guid() and then calling xe_pmt_telem_read().
>
>No functional change.

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>Cc: Karthik Poosa <karthik.poosa@intel.com>
>Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_hwmon.c | 23 +++++------------------
> 1 file changed, 5 insertions(+), 18 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_hwmon.c
>b/drivers/gpu/drm/xe/xe_hwmon.c
>index 152699801e05..194b84cf4015 100644
>--- a/drivers/gpu/drm/xe/xe_hwmon.c
>+++ b/drivers/gpu/drm/xe/xe_hwmon.c
>@@ -805,16 +805,9 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon,
>int channel, long *energy)
>
> 	if (hwmon->xe->info.platform =3D=3D XE_BATTLEMAGE) {
> 		u64 pmt_val;
>-		u32 guid;
>
>-		ret =3D xe_vsec_get_guid(hwmon->xe, &guid);
>-		if (ret) {
>-			drm_warn(&hwmon->xe->drm, "PMT device is not
>available: %d\n", ret);
>-			*energy =3D 0;
>-			return ret;
>-		}
>-		ret =3D xe_pmt_telem_read(hwmon->xe->drm.dev, guid,
>-					&pmt_val,
>BMG_ENERGY_STATUS_PMT_OFFSET,	sizeof(pmt_val));
>+		ret =3D xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT,
>BMG_ENERGY_STATUS_PMT_OFFSET,
>+				  &pmt_val, sizeof(pmt_val));
> 		if (ret !=3D sizeof(pmt_val)) {
> 			drm_warn(&hwmon->xe->drm, "energy read from pmt
>failed, ret %d\n", ret);
> 			*energy =3D 0;
>@@ -2633,7 +2626,7 @@ static int xe_hwmon_get_active_table_pwm(struct
>xe_hwmon *hwmon, int channel, lo
> static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int
>channel, long *val)
> {
> 	u64 pmt_val;
>-	u32 guid, pwm;
>+	u32 pwm;
> 	int ret;
>
> 	lockdep_assert_held(&hwmon->hwmon_lock);
>@@ -2641,14 +2634,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct
>xe_hwmon *hwmon, int channel, long *
> 	if (hwmon->xe->info.platform !=3D XE_BATTLEMAGE)
> 		return -EOPNOTSUPP;
>
>-	ret =3D xe_vsec_get_guid(hwmon->xe, &guid);
>-	if (ret) {
>-		xe_warn(hwmon->xe, "failed to read pwm, PMT unavailable:
>%d\n", ret);
>-		return ret;
>-	}
>-
>-	ret =3D xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
>-				BMG_FAN_PWM_PMT_OFFSET,
>sizeof(pmt_val));
>+	ret =3D xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT,
>BMG_FAN_PWM_PMT_OFFSET,
>+			  &pmt_val, sizeof(pmt_val));
> 	if (ret !=3D sizeof(pmt_val)) {
> 		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
> 		return ret < 0 ? ret : -EIO;
>--
>2.56.0

