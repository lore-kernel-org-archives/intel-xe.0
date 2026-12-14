Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29366606A327
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:28:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=V6j1pydo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E480910ECD4;
	Mon, 14 Dec 2026 22:28:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8AF5B10ECAC
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:28:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797287291; x=1828823291;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TOYop4hiPnRVbMOPcI711pugQd1CuPZgg9Wgveq7IIs=;
 b=V6j1pydoMqYOJTORxk+iMUY08JWIGffML5LDtmXeULspEeob2CisW2I1
 /887yGB0lLWKjMxozqCKhg3bXiedZe+nd195S60yc9lCkYwvLJMSsn22T
 4F3V5cJdaNwqTKudOJCh/vcAyRJ0fmF5UA5QQXNX4+2JygmiPD80vWgJl
 Ga430a3IXifArc6JPd0qb484yyFFJBM8OcqIZRAaKxC9uZ5bwgss0J4R7
 GqVvae3vgy5bVN7WpLG2vg28lYQR6DbAdWguQRtqEAJf3ZfcBMQM897K/
 FqWxxWjfULcJaKfSKa6yScuYfz9l3tRuvYlmBfzL2v+/mN1wBxZi0ZnSF g==;
X-CSE-ConnectionGUID: ZCjvUY6LS7uwe4csM8zdEQ==
X-CSE-MsgGUID: XfsK1t/6TmeYWPHita8acg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6402547"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6402547"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:28:11 -0800
X-CSE-ConnectionGUID: 8cYDtRorSNaeFovpGg341w==
X-CSE-MsgGUID: 7ugXjYGkRp2+0sEqKEjUOg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16705278"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:28:10 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:28:09 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:28:09 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.16) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:28:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XvMZBH5plhyzn3GwqgMTLHy3eL6ucrLYaAFoRp6ZNWPIUkLNQ/Ts5SJ/NRaUPvB79Mps9dkLSi72QHZo96+8JUjcJ4W3sU7FqFzFJ0JOLMTS05DZHCvjv9F+fSXr2YZTiG0sb4BIq7ZFiZ7fNSRLd2DiUR4XnRaWL5D5hTKXBhrwYCciK4vL27ziX+By59rPKq5whaaXF5pVgmzvCO8UQW8HTBSXhzabqkaDP6rOZAjpkKF5EdzDLjOZrte2j1q7bhEsNUksWIjY7E6f5OsNVkOz92rWeqcW1BAHWx4gu4OzJrOycbdDUUQQl8DLXj/4yEdhBCc9GNh3dHDQeHWOoA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TOYop4hiPnRVbMOPcI711pugQd1CuPZgg9Wgveq7IIs=;
 b=DIR6rRZT81rCBHP8C1eZHxoWPfGGn6rDTGaZHYLxfAA7+V6HJPq/CVmdRtQechwzSiIga74VK907axkY9aWa5BJ2wqhb3RnnSLU7cqr/bTfbdEch2KLUcoFxb3m2UZnc31XMYuxJNzqfGPFT+TEnrix23ksLXHHvnzNSCMKFFgmTN0XIsNYsE0CKujk9kEOSMZ0+K+LX5FZZ4/Bg6wgumYSo0qDBAdIqpIvPCLFXBmSI4unMT8CFUQAled8tAcbQZ/tWTCBgDga6zt5uGqpwG/L42D+mij9teNIPh/dI9XcJRLqAt8U0vpcOla1qxAeCJCzMMm3Uav34oVVM1FmaOw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by DM4PR11MB6118.namprd11.prod.outlook.com
 (2603:10b6:8:b2::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 22:28:06 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:28:06 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 08/13] drm/xe/hwmon: Read the BMG energy and fan PWM as
 PMT samples
Thread-Topic: [PATCH v4 08/13] drm/xe/hwmon: Read the BMG energy and fan PWM
 as PMT samples
Thread-Index: AQHdjAoGe0eAi7WOQECbpl71hsQn67ddHGVw
Date: Mon, 14 Dec 2026 22:28:06 +0000
Message-ID: <CH3PR11MB0461495A6DA14ADB90A631049CC1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-23-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-23-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|DM4PR11MB6118:EE_
x-ms-office365-filtering-correlation-id: dc385043-880a-40ba-fc42-08df5a318646
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|38070700021|10067099003|261022115727099003|261021123027099003|261021121427099003|261026140227099003|261102123227099003|261022105027099003|261028144727099003|261009223027099003|4143699003|11063799006|56012099006;
x-microsoft-antispam-message-info: oMuAO7mj50xF5Dpv/QrD+HVoHQxz5wbtpj30ZiJdsU6IknRtI0I6PDW6Jn/2ORK9/l9hEyQnArtyZEPkESbKhmkKT/53Wcc8V6YWvKs8QqQ7H7ijv8t4NgkNgFGzAikzCAnrton2KMxwztrzj2Tywl7G2muXQkJAmd5o+M2zJ6uP0ZUupVzKxm03L/anN2n/l1IzhVGxFIuoI5qAVAChtICAdQhQbxbsYKbDjixcjSgfK21sFm4cB2UjiaTQ6FpDan6uJ0NQAigIEdeEfkaZuY+kwYt6Rw5WV6KhezUvLBZyzAU/cUAYNQRfE9LJirWUss1fgXPy1hIAvE6SehKYBrW613pP9FAx2/lsFfulBx7cAtnq3jj2V+k+T/NqznleINpYxaFuPiqXwtwZ4nV+bEGYXZeW0TQEAacPu4E5mDnqFHihtAhlCKoLoieKi4dhBs75d11G9ZEYubvr+0g5JejWjvUUyM0ROYx5mU3jgaOSUAkKyPqShWNJyFsl0bY2vts0D/BeUNCLvPV1NKqkB9mKR2ICHAJsiFjcK6gsZ03a20kjeHJauxb35oQTc25kiT3zGn2cZR7fHfiGeeadbIfeCBko9b3EO4GqilV/XEDVERumYYGHc85dbVkYIcpwy9+gUcbZEPz0pasp3m132xGL2ovdhAP9JzJ8KpOfZQrGsEV4ni8/SAC9dyamds19HF5kkq3JyM2REd4xGargzT9qHkhWrJtBOxwvcoeqFLQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(38070700021)(10067099003)(261022115727099003)(261021123027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261022105027099003)(261028144727099003)(261009223027099003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?VOu4n9HZk/fsvax5jsrv/lRgq1VtzfYIfU9JYSn7MozsFLlUExu9aZRwTUsp?=
 =?us-ascii?Q?gVpFV27vGuM5l6CQ32NUgWNQOmHcSS98GQYDZ32+mTcUW4rsWPG2RnQWJMMI?=
 =?us-ascii?Q?ax42oINCO7scz+wtmjpf7HBrR/3f0iFDiTAgcUi4pxX4qQLsNfz5inAK1Z98?=
 =?us-ascii?Q?X/cor4zXaSUakJi/xMwDXTXbtyW7jhNgojqiAym4vEvKyEgraUUKnjqh+ite?=
 =?us-ascii?Q?edAuQuqxI3u9X/ugjFOmKA3vAIa8KtYaQHkChPS170Ui5q9UO8wMVsLPwTxx?=
 =?us-ascii?Q?D4RTAeL6VasUKK6HJ2Z8QZKz+mG2Sqp8e+ccj+MVqhn5wNtQwfDUecGOAFqB?=
 =?us-ascii?Q?RHC8Km8TyaZ0WrbmcsvuXUFtJ9yq0iFVQ6M0bC0QQpl4x0zmPk0LVf8atv5W?=
 =?us-ascii?Q?8eAWC6F2iiB/C+iNstuHN676SY5IMg3MIJw3LST+39uT+aUug8VWm8E0coGJ?=
 =?us-ascii?Q?QFQWyWlq1Om+3zyriqKoK2ETsJZFJqy6AuPAv73HfDipssC6UBeKy83Pbxx0?=
 =?us-ascii?Q?0hLTeX6HW2hHGIjrGgCa8zFEFHAeN5NJAHJw9Zg0SfHqrWfXr9XM6vEya6tQ?=
 =?us-ascii?Q?0Hhq5GTdfvh2pl9CcBqecKTBrPI18UGi0/lACwSdvJ6QC1Y5Vlijw1PPArMn?=
 =?us-ascii?Q?8zOINYxWFDBEGu7eBG5SFa3iaP73RAoMQoCXh2QLB55h0hxuv8+DvO8AwhO0?=
 =?us-ascii?Q?Ttp5+je1OCbtgn03aRKqC0XjuQg/pPJJdcWyy5mzUQGUuJWD60PFByw67yiK?=
 =?us-ascii?Q?4LJqOFjmzh94hVJANro3P/3stxkCRGhfQ4PPWXVlzv9/ZdlWnO1HMHo3gbSq?=
 =?us-ascii?Q?qB3Iq38UZgwFqAHO4uWihgJYlEArEqcOQZNZZ3SXRftoxhmk86oos5xkNXfa?=
 =?us-ascii?Q?621KC0KBhWp+5xBpBqejSzpOIOuV+3ImdvCpXmsHRdpKjdPpoDXi4F0bJMVq?=
 =?us-ascii?Q?PX4kdNMD01n4AcO7G1YFwnY/+qN+A2NQUwoKxAsPAx8PI77k9+1tdQpnf0j7?=
 =?us-ascii?Q?D19PB2Kp22UbiulyApUkJ+bHKsQN4FkXM+BT79/rVtgnIjzN620Z07LCyE4n?=
 =?us-ascii?Q?aq7loyjWo5TLgwWsjORFxrybB1vN+m5xMiA1CJKwj76nA9FUeGaREekJKznX?=
 =?us-ascii?Q?6fWZibuZ+SgtnY1/fQzGOuSTy9FXyuj5ZfhQnl4lR4NFPzVmbPuOxedZkB81?=
 =?us-ascii?Q?ANme/qhRn/sy2FPyyNJAItTd4Iii8669XnZmHctqvfRJ8mhFeebt584D6miy?=
 =?us-ascii?Q?GpD2SDoQbxfp8YLHhay0MIvcBSamMWAe/pDaPjdfiHMLbGY4+6gvqiJz24Kh?=
 =?us-ascii?Q?Ra7gfdoGDYDyyTLjooElSWwDeSQruhRfMpb+snP3YH9pBCxpWyx3UhQUsxW+?=
 =?us-ascii?Q?216Jvz1S+ls7SrMAZvOGYKqezrgTBTyUbxodyvyo9FehMcWPG6FL1+oOzW4A?=
 =?us-ascii?Q?I1t0fMP9ejTf2rWV9zg08KXfgcPRP9zWIRkDiBaEUm7P1HX9yFJbdCoKrrPu?=
 =?us-ascii?Q?AhzZFjD24eqAUnJiwzGtT/1/hDeW4xfYYYtQU+1DqaWtUA0DmuQNc+zIMC2D?=
 =?us-ascii?Q?2F5xyi8ExUsER5ZdvTYNJWWC9eSXtzo3txUAnKgJVdKhwr7naV0u+pSucy78?=
 =?us-ascii?Q?/6o/8bnqyEL2rKpDW11E3+VP8pu8HTjL9cA0yzrc4ieielRVXPrW7zGFWAX1?=
 =?us-ascii?Q?WAxsgmvpZFuyw/5zZf/IFDJVVoozojagaIWcrkn7WHCRbC7Ua4soHptEKTPi?=
 =?us-ascii?Q?oSCuYnF3/A=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: U/Fcu4XPDketSvdJEJhl5IzePHtTsMI53gw1fm4P8FDMmZpMF4AkKdqmvurAz0D9mh4cQ4qD1i38eABAgQCoigRUDWX/LCFafSd9edtgtTW8hf5Q6uQBgToRSQ3jPh307aDPu5XdjXubGqg2G9k/mJkUEW7MRsBVYWLRnRU2NKWvLWzFBicadqlIdVufDEK1ac3/843MbqqHi7RmvIjfY8QKRGui3N3iCNYgC5NF1DgN0vuf/Pt/ptkGOMQZIZ27xPf0klEDW5fc7rzkM4zZjdC1CkL6fRQ89dFViQL3yIfCOfLcAstIZKC9EKzSKa7GwRnncafvFRoXg11KDoZDJw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dc385043-880a-40ba-fc42-08df5a318646
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:28:06.2362 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: V6Nq4lzpEMm0H82tJ/JyLn9buvg9APQPB1LGVAMtXkJQfyJmKbTCcVK/6a7QidbfMD2502J4sczWe9bklwSdm2lW4MrYsqlZdMPBmjUdDiM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6118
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
>Subject: [PATCH v4 08/13] drm/xe/hwmon: Read the BMG energy and fan
>PWM as PMT samples
>
>Read the energy and fan PWM with xe_pmt_read_sample() instead of reading
>the qword at a fixed offset and masking it. Add their definitions to the
>BMG PUNIT GUIDs, at the offsets read today, and remove the fixed offsets
>and masks.
>
>No functional change.
>
>v3 (Rodrigo+LLM):
> - Drop the include of regs/xe_pmt.h, not used anymore (Sashiko).
>
>Cc: Karthik Poosa <karthik.poosa@intel.com>
>Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/regs/xe_pmt.h |  9 --------
> drivers/gpu/drm/xe/xe_hwmon.c    | 36 +++++++++++++++-----------------
> drivers/gpu/drm/xe/xe_vsec.c     | 16 ++++++++++++++
> drivers/gpu/drm/xe/xe_vsec.h     | 10 +++++++++
> 4 files changed, 43 insertions(+), 28 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h
>b/drivers/gpu/drm/xe/regs/xe_pmt.h
>index bf4c3959a91f..4e6f659150b1 100644
>--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
>+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
>@@ -11,15 +11,6 @@
> #define BMG_DISCOVERY_OFFSET		(SOC_BASE +
>BMG_PMT_BASE_OFFSET)
>
> /* PMT telemetry sample offsets, see xe_pmt_read() */
>-#define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
>-#define	ENERGY_PKG			REG_GENMASK64(31, 0)
>-#define	ENERGY_CARD			REG_GENMASK64(63, 32)
>-
>-#define BMG_FAN_PWM_PMT_OFFSET		(0x58)
>-#define BMG_FAN1_PWM			REG_GENMASK64(15, 0)
>-#define BMG_FAN2_PWM			REG_GENMASK64(31, 16)
>-#define BMG_FAN3_PWM			REG_GENMASK64(47, 32)
>-
> #define PUNIT_VERSION_OFFSET		0xA0
>
> #define XE_PMT_BASE_OFFSET		0xE0000
>diff --git a/drivers/gpu/drm/xe/xe_hwmon.c
>b/drivers/gpu/drm/xe/xe_hwmon.c
>index 194b84cf4015..767c6b29e114 100644
>--- a/drivers/gpu/drm/xe/xe_hwmon.c
>+++ b/drivers/gpu/drm/xe/xe_hwmon.c
>@@ -26,7 +26,6 @@
> #include "xe_sriov.h"
> #include "xe_pm.h"
> #include "xe_vsec.h"
>-#include "regs/xe_pmt.h"
>
> enum xe_hwmon_reg {
> 	REG_TEMP,
>@@ -806,18 +805,16 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon,
>int channel, long *energy)
> 	if (hwmon->xe->info.platform =3D=3D XE_BATTLEMAGE) {
> 		u64 pmt_val;
>
>-		ret =3D xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT,
>BMG_ENERGY_STATUS_PMT_OFFSET,
>-				  &pmt_val, sizeof(pmt_val));
>-		if (ret !=3D sizeof(pmt_val)) {
>+		ret =3D xe_pmt_read_sample(hwmon->xe, channel =3D=3D
>CHANNEL_PKG ?
>+					 XE_PMT_ACCUM_PACKAGE_ENERGY :
>+					 XE_PMT_ACCUM_PSYS_ENERGY,
>&pmt_val);
>+		if (ret) {
> 			drm_warn(&hwmon->xe->drm, "energy read from pmt
>failed, ret %d\n", ret);
> 			*energy =3D 0;
>-			return ret < 0 ? ret : -EIO;
>+			return ret;
> 		}
>
>-		if (channel =3D=3D CHANNEL_PKG)
>-			reg_val =3D REG_FIELD_GET64(ENERGY_PKG, pmt_val);
>-		else
>-			reg_val =3D REG_FIELD_GET64(ENERGY_CARD, pmt_val);
>+		reg_val =3D pmt_val;
> 	} else {
> 		reg_val =3D xe_mmio_read32(mmio,
>xe_hwmon_get_reg(hwmon, REG_PKG_ENERGY_STATUS,
> 								channel));
>@@ -2625,6 +2622,7 @@ static int xe_hwmon_get_active_table_pwm(struct
>xe_hwmon *hwmon, int channel, lo
>  */
> static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int
>channel, long *val)
> {
>+	enum xe_pmt_sample sample;
> 	u64 pmt_val;
> 	u32 pwm;
> 	int ret;
>@@ -2634,27 +2632,27 @@ static int xe_hwmon_get_pwm_from_pmt(struct
>xe_hwmon *hwmon, int channel, long *
> 	if (hwmon->xe->info.platform !=3D XE_BATTLEMAGE)
> 		return -EOPNOTSUPP;
>
>-	ret =3D xe_pmt_read(hwmon->xe, XE_PMT_BMG_PUNIT,
>BMG_FAN_PWM_PMT_OFFSET,
>-			  &pmt_val, sizeof(pmt_val));
>-	if (ret !=3D sizeof(pmt_val)) {
>-		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
>-		return ret < 0 ? ret : -EIO;
>-	}
>-
> 	switch (channel) {
> 	case FAN_1:
>-		pwm =3D REG_FIELD_GET64(BMG_FAN1_PWM, pmt_val);
>+		sample =3D XE_PMT_FAN1_PWM;
> 		break;
> 	case FAN_2:
>-		pwm =3D REG_FIELD_GET64(BMG_FAN2_PWM, pmt_val);
>+		sample =3D XE_PMT_FAN2_PWM;
> 		break;
> 	case FAN_3:
>-		pwm =3D REG_FIELD_GET64(BMG_FAN3_PWM, pmt_val);
>+		sample =3D XE_PMT_FAN3_PWM;
> 		break;
> 	default:
> 		return -EOPNOTSUPP;
> 	}
>
>+	ret =3D xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
>+	if (ret) {
>+		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
>+		return ret;
>+	}

Why did you move the pmt read?

Slight functional change...

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

M

>+	pwm =3D pmt_val;
> 	xe_dbg(hwmon->xe, "fan %d: active pwm from PMT: %u\n", channel,
>pwm);
>
> 	*val =3D pwm;
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index 34a21f2584be..b03cc305beda 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -812,14 +812,30 @@ struct xe_pmt_sample_def {
>
> /* BMG G21 and G31 PUNIT rev1:
>BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
> static const struct xe_pmt_sample_def
>bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] =3D {
>+	/* Not in this revision, which has the ADM_* samples there */
>+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		=3D XE_PMT_SAMPLE(6,
>32, 0, 31),
>+	[XE_PMT_ACCUM_PSYS_ENERGY]		=3D XE_PMT_SAMPLE(6,
>32, 32, 63),
>+	[XE_PMT_FAN1_PWM]			=3D XE_PMT_SAMPLE(11, 16, 0,
>15),
>+	[XE_PMT_FAN2_PWM]			=3D XE_PMT_SAMPLE(11, 16, 16,
>31),
>+	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
> };
>
> /* BMG G21 and G31 PUNIT rev2:
>BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
> static const struct xe_pmt_sample_def
>bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] =3D {
>+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		=3D XE_PMT_SAMPLE(6,
>32, 0, 31),
>+	[XE_PMT_ACCUM_PSYS_ENERGY]		=3D XE_PMT_SAMPLE(6,
>32, 32, 63),
>+	[XE_PMT_FAN1_PWM]			=3D XE_PMT_SAMPLE(11, 16, 0,
>15),
>+	[XE_PMT_FAN2_PWM]			=3D XE_PMT_SAMPLE(11, 16, 16,
>31),
>+	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
> };
>
> /* BMG G21 and G31 PUNIT rev3:
>BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
> static const struct xe_pmt_sample_def
>bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] =3D {
>+	[XE_PMT_ACCUM_PACKAGE_ENERGY]		=3D XE_PMT_SAMPLE(6,
>32, 0, 31),
>+	[XE_PMT_ACCUM_PSYS_ENERGY]		=3D XE_PMT_SAMPLE(6,
>32, 32, 63),
>+	[XE_PMT_FAN1_PWM]			=3D XE_PMT_SAMPLE(11, 16, 0,
>15),
>+	[XE_PMT_FAN2_PWM]			=3D XE_PMT_SAMPLE(11, 16, 16,
>31),
>+	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
> };
>
> /* CRI PUNIT rev0 and rev1:
>CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>index 2c73e28cf125..9f5c0783f1ea 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.h
>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>@@ -10,6 +10,11 @@ struct xe_device;
>
> /**
>  * enum xe_pmt_sample - PMT telemetry samples read by xe
>+ * @XE_PMT_ACCUM_PACKAGE_ENERGY: package energy
>+ * @XE_PMT_ACCUM_PSYS_ENERGY: card energy
>+ * @XE_PMT_FAN1_PWM: PWM of fan 1
>+ * @XE_PMT_FAN2_PWM: PWM of fan 2
>+ * @XE_PMT_FAN3_PWM: PWM of fan 3
>  * @XE_PMT_SAMPLE_COUNT: number of samples
>  *
>  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
>@@ -17,6 +22,11 @@ struct xe_device;
>  * read with xe_pmt_read_sample().
>  */
> enum xe_pmt_sample {
>+	XE_PMT_ACCUM_PACKAGE_ENERGY,
>+	XE_PMT_ACCUM_PSYS_ENERGY,
>+	XE_PMT_FAN1_PWM,
>+	XE_PMT_FAN2_PWM,
>+	XE_PMT_FAN3_PWM,
> 	XE_PMT_SAMPLE_COUNT,
> };
>
>--
>2.56.0

