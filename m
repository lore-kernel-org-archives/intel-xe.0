Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23073606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:46:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KaO4/ISH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D570E10ECD4;
	Mon, 14 Dec 2026 22:45:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E01810ECD4
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:45:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797288349; x=1828824349;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=cEqL/BlI25JPol70mVSaof6sReRL/Vwzcwc264ICYeI=;
 b=KaO4/ISHmxk+AaQirKW4icwqpQfUKuUcCYK1+eFFmqWMDyFxm20ojwXI
 jAQL4FSXrhchbggsAq/w4CoECC/TStPzOK1Tk9GTG3QG/m8i8fAIsu+pq
 /KtcEyfiUpbXinyGIqVNzS8qVyEF6wuRERrLqIEfB3x4EdPdVO658cPyZ
 6gnjEVA8LA9fTc5Wbo04/9hibOX/IvlgeSGwpIdD48No6cxzDSWwizqu4
 hrS6cg2hy7vLcFyWc9PRgIRpwug4XvauVpPChD+J5kbO+os1MIARdp/qp
 NZYjvGL1VDQfJSddu/cnVlIH+L2CR56Jg0M3nw8FVaBlHO/eZhVGBoHeU g==;
X-CSE-ConnectionGUID: sH+b1dZ9TVm4S9qBXxCd3A==
X-CSE-MsgGUID: NMS/Ps6WQMuPvbNFQKd5qg==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6354228"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6354228"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:45:48 -0800
X-CSE-ConnectionGUID: /2eUiF1iTOyknQB+JQyVIg==
X-CSE-MsgGUID: n7lgk6nTRkKHj25s7sKuAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16880335"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:45:48 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:45:46 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:45:46 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.47) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:45:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LU/IHh0FX7DJmwAmDWnIwUZp3z7fL92uz7uW3fO3p28lMWqVSlgyn8x/FO6Puc3v666aRRaRKoKtQ8Sx5Ob62wdeP1ImgicVPC6rja64XlY8vaHNMWLG+HlGTVD/HQJkArIbYDsXGGd3Jq3UpNMesn4p9DN/6USDhTGk/qF20JSSvok815lEKMMs6E6kSzfzv61hM3eaaZX3KyODYNi7Rg5yB2ZLjyaopPoF0PC0l1Xz77wAlgC6P4R0/+WNfBW+b+snUEszQjNZYFDZ8ewto7nhJ9kRiz8hNS5j+5b63Kb8NIn1hsEAsoNvnr/bfUUGGqS/F01tlx+F4j65pd1F5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cEqL/BlI25JPol70mVSaof6sReRL/Vwzcwc264ICYeI=;
 b=Zecs3cpn8uq7nis8rSEGSjIJj/htuiwKJfZcQDNu8b1M8pPCfc03pE6Co1noKvHjNXbjzdg1g+qe4gsaHAykXImPbx8DhrHchzF+sTdxt4d92XTkk6ySmbTiGxT1p3CezWk5+5H3hychcipReyEWyVkVEr1uX/R7fmzZxWcNrACES9vVX9QNkdP4BySdITK3pFSEOeRSvJb/kI+hsv44EOhmLFkRfG3d04sfFfYhlS2DH09/yl9xSMUH+WEKx18NLIjLz14/ink0poo9sPghoWB3k2d66+3/AIoZi1VS7DcA83cZ4GEbCednjVb5E85BrXU5xwODknvgZRU0SxAyig==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by IA3PR11MB8893.namprd11.prod.outlook.com
 (2603:10b6:208:577::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 14 Dec
 2026 22:45:39 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:45:39 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 10/13] drm/xe/debugfs: Read the residencies as PMT
 samples
Thread-Topic: [PATCH v4 10/13] drm/xe/debugfs: Read the residencies as PMT
 samples
Thread-Index: AQHdjAoJecirY/GQBEWxoCGXDVRqF7ddIYfg
Date: Mon, 14 Dec 2026 22:45:39 +0000
Message-ID: <CH3PR11MB046149B1D65EC9A522F3B56E08C1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-25-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-25-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|IA3PR11MB8893:EE_
x-ms-office365-filtering-correlation-id: 79d19993-62f2-409f-250e-08df5a33f9d9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|4143699003|11063799006|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261022105027099003|261009223027099003|22082099003|18002099003|56012099006|261028144727099003|261102123227099003|38070700021|10067099003;
x-microsoft-antispam-message-info: wWIfu8hq7788/m/t3F2SgfrI8rGdBMWbP8b7qPGTJE1bS5atPu9V9gSR8KqjcdElnfnYEXrwlj9rEOVOA49/FY7chLjGjV0KiOD+s4/I/eaun6VU9Vx435sUnBbw5FrEVsXerisIQgeC96QUAeF7gMJWZ4k4KNSzbRNemsXGQPNhWw46gBXq8Ua1HWtqCXGk+HWgFhHHmn1WF+/Ypmu77gbRKmm1oxSYqNgYCxb+55bWZcbb2l0A7bgtlyH5kgx2k9AD/+rzZRpU6QIdr1iG0ohYvGXLGdzVUZtuovJkzFFh5GbHzDpkXIMbX/W8xFtlFDyF/6LFRtTTFWKDLhfrqcbkugwRC98Y1RiQ5PMs9dGB+oPfwCe7WRcleI2ilI12IQB9fpimW6QW4EOpL8KAIn7+Dl9fAqpLFYT/MfltNdOsph3hxvfQdJaLHl/+U2/e5JxpstT9BRz9o/1qWnX1Uj5Jawb8Z82tjevYCoTiobxSx1YUAp4ZaIvENhQuqPbMgymKGjSvQSJuaEJl4IzUBpAAnP/z3IZgn3rGY7oje2H467uBmfh94TRyOd9vY/b8dp7CnETdUzNEjJnIdW42US76CZ/e6dYfzbvED31xiF63YnsM2td37XRcg8ttK6wDekZDlYgvIcF9AbtW4xBP6aVrnNEDzbH5QEwGVuTCZUi7Yhiotsy2shc7zgqmLs10BDK6ILEAIji6imNUz2PDvkhMkiCM+YSUZ70y4eJoDg4=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(4143699003)(11063799006)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261022105027099003)(261009223027099003)(22082099003)(18002099003)(56012099006)(261028144727099003)(261102123227099003)(38070700021)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?pIM4Js2mGfwiaRcWhzedgtLo9gkHDJn8MRaef9POmgmA9A+m1wwZYZxI9g5G?=
 =?us-ascii?Q?y42dLuhtX+55m0Uo5SU+MG9mIA/cHka9yu/0Wcku79SikzBDC88wp/zYNpRL?=
 =?us-ascii?Q?rVVKG6+GBBEdk+j9T7GWMUlelVzA4m3g8FKZG1mkYadcQragwMAeP7j4EQwY?=
 =?us-ascii?Q?9k31XoE+xhzYCS2nq0YvX5H9x26q3ot/NW3jJIyKnTWlbDCW8OAmYdthcgQ1?=
 =?us-ascii?Q?DoZUiG+aIg9Hktx/WzxFuPxNjKzAyzapftY1b+kg1IPf4o0ozNXU5/JO/m8U?=
 =?us-ascii?Q?gPSUTcLNk8jU85AFZUaV6ziZ2E6eJcZwwVLZO9gOVvLHM8L9Xp6vnqC/6UqW?=
 =?us-ascii?Q?xZo+hRlzt18yNW6k9Elbx6YnO3IU/Eh8jsEd/XXU9t9wdp/BYzSvrlbK/odi?=
 =?us-ascii?Q?B/FaFReJU/sfC4gCgiq28fI2rOq202RRVQlO0YcpsOTlPR+HJcc/L5x9/GF1?=
 =?us-ascii?Q?VLhFTtuMZ8VORSo+OOOQsuE2K2NVNsFWc00HX4fkHodl0YVFMMdy4g78mmeA?=
 =?us-ascii?Q?U0xRFL8BZjjosgBtmuBa0QUWYpkJf05Gi/AvPf/4qDhLBRv+kzVguqAyuqIN?=
 =?us-ascii?Q?hhs+so/jHva5EM0poWrMcyCWAUCAEE3FzTgHp/IC8gmWhVZpb43S9cw6qZAz?=
 =?us-ascii?Q?jpHhgGhsO5fad0z7loxQqkiQfOUsvyFcBxnDIziQUzJp12xrHXqNETWvAgDZ?=
 =?us-ascii?Q?dCIzJjBs0zQUFib6nQlRP0eu6Xc703mpxj8REwYjVl4wrpIrmg58WjpOMDcA?=
 =?us-ascii?Q?NMCX9hVAcU0+etsZhsSHzYg0yXSFkeMAnGZgPvy8DpmiTrxa0/Xd9klvhQK6?=
 =?us-ascii?Q?a49HNH5YOA497w4ap3uHK9X7Dnpekf2z45yMfWm+VUbuY9IbhZ0WWJVdJPRF?=
 =?us-ascii?Q?+Ub5ckK8gnjxYSBaQPcqBQWTok4hPPdNkg6bHkqE/c4+J9qbQ0VMXCvwIDvs?=
 =?us-ascii?Q?hn+U/AfG4KlICilJAZx9ozgev9+y22IMS6kQR3y4BbinVhvqlKefxVfMe9Jo?=
 =?us-ascii?Q?/9zHfN5hVaNB4WZm7Of42YECpqEOMsL/HBDOQEQtftr6lCfvVU0s3KfDh2qW?=
 =?us-ascii?Q?GgRGAJV9doCwZlHvZ85SjDCE8wUyQQ46rX3Tn4sQWBTEoV1DBSJVerZxQIoG?=
 =?us-ascii?Q?DOcmQK1Hllj7xxwpaKJuWLNIOqeTIh/yLSTbL1Co9NshdDYSBe67qa01Qukb?=
 =?us-ascii?Q?o4UBuWzc88+JxR5y+i24n/0QV7IM3y3ot4/p77A1ph0WVgitqR7qnu7mjDC3?=
 =?us-ascii?Q?yGdIfcy6uMApCDfhXsldGNDgV1T1ssMOzodfTlJ4u/d4p4z4jm4J989Ip89r?=
 =?us-ascii?Q?QIR9SywO85ZwOA0FtDMSpOnPsmuCdr2PzKiDbMPGMUwzlG49gKmMpLPmcswp?=
 =?us-ascii?Q?eMHVX1OKSD6T8QOLuV1MD2D9rfi9AcrPxlQ6xZ2z4+SVqpvBgEbSZXw+nTw6?=
 =?us-ascii?Q?H+G3YkMYoStta8d7ZF+XAzrYPg1KNEEzHMEoKBSo4DVlhDXsPadhpRMZS12c?=
 =?us-ascii?Q?SvB73vVR7n8ETjtg1NH3hiS9YyJXQcGgEXCZCPletYFrmwbdX8PC0jzLiFPS?=
 =?us-ascii?Q?zojVOjXd9mvNLXFnNF9EnzIHB9aPYgw63muFumA04RP/CpGl62XYGG92/v0A?=
 =?us-ascii?Q?J4/zPJQlnueKDQqZdm4KdESzNpAy98w8i0YtYCp1oQKti75g+0f/JJGVd0oz?=
 =?us-ascii?Q?EHADoEmJrso4ejke/VoxR2SiltRtuYNcKZZXgGaZKWCWZcOpBXfaYzeyARbp?=
 =?us-ascii?Q?9Yyw1DWgUg=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: L1FHflxE7wNRuHnY1yTgQoFvDM+a5DsD5lsPBqrBN/iFK+5F+n9uM/NeRxGkweDTlsLUbzU0SfJdc1HhPbAfBrFW8U70KAv6TDf3lehDaoG1xPUKaXjd4SIFIinLoRjZBcihAmPtJMFIDXJ1wpx0acEoXIkVCSe/r5M4cK3rExLgTJQeC9OMVVgL1U2tMZMcnKxCtvW0LbRDSikuG1XdAs9wd2c37qO8ZeUvfmAiE433JKafIsYGyR2HYUq/2ltRsTsCejNH/5JOKCySIxT5O6QwUX2PC7NCiqnc1WfCqvBqNW8SQunypSdexoWecLP12q487xfhkmVyIiLJ5wa7Qg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 79d19993-62f2-409f-250e-08df5a33f9d9
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:45:39.1022 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NqBOaiBdZNuvCQaunv91rlwqc1JIg1Ka9tktiweGf5Wj4FSUHDIBVNBGemu0HibhOBQronZwld9tV0JmOhuGrxWnOuHkq40R6DCGIwI4h00=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8893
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
>Subject: [PATCH v4 10/13] drm/xe/debugfs: Read the residencies as PMT
>samples
>
>Read the package and PCIe link residencies with xe_pmt_read_sample()
>instead of reading them at fixed offsets. Add their definitions to the
>PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.
>
>No functional change.
>
>v3 (Rodrigo+LLM):
> - Drop the include of regs/xe_pmt.h, not used anymore.

Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>

>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/regs/xe_pmt.h | 12 ----------
> drivers/gpu/drm/xe/xe_debugfs.c  | 41 +++++++++++++-------------------
> drivers/gpu/drm/xe/xe_vsec.c     | 39 ++++++++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_vsec.h     | 18 ++++++++++++++
> 4 files changed, 74 insertions(+), 36 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h
>b/drivers/gpu/drm/xe/regs/xe_pmt.h
>index b9e2edb38a50..a736146edf90 100644
>--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
>+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
>@@ -17,16 +17,4 @@
> /* for CRI discovery and telemetry are in an indexed window */
> #define CRI_PMT_OFFSET			(SOC_BASE +
>XE_PMT_BASE_OFFSET)
>
>-/* PMT telemetry sample offsets, see xe_pmt_read() */
>-#define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
>-#define BMG_G2_RESIDENCY_OFFSET		(0x530)
>-#define BMG_G6_RESIDENCY_OFFSET		(0x538)
>-#define BMG_G7_RESIDENCY_OFFSET		(0x4B0)
>-#define BMG_G8_RESIDENCY_OFFSET		(0x540)
>-#define BMG_G10_RESIDENCY_OFFSET		(0x548)
>-
>-#define BMG_PCIE_LINK_L0_RESIDENCY_OFFSET	(0x570)
>-#define BMG_PCIE_LINK_L1_RESIDENCY_OFFSET	(0x578)
>-#define BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET	(0x580)
>-
> #endif
>diff --git a/drivers/gpu/drm/xe/xe_debugfs.c
>b/drivers/gpu/drm/xe/xe_debugfs.c
>index 25c3f6dcb666..c51b21a0d599 100644
>--- a/drivers/gpu/drm/xe/xe_debugfs.c
>+++ b/drivers/gpu/drm/xe/xe_debugfs.c
>@@ -15,7 +15,6 @@
> #include <drm/drm_file.h>
> #include <drm/drm_print.h>
>
>-#include "regs/xe_pmt.h"
> #include "xe_bo.h"
> #include "xe_device.h"
> #include "xe_force_wake.h"
>@@ -149,20 +148,14 @@ static void xe_fault_inject_debugfs_register(struct
>xe_device *xe,
> 	}
> }
>
>-static void read_residency_counter(struct xe_device *xe, u32 offset, cons=
t char
>*name,
>-				   struct drm_printer *p)
>+static void read_residency_counter(struct xe_device *xe, enum
>xe_pmt_sample sample,
>+				   const char *name, struct drm_printer *p)
> {
> 	u64 residency =3D 0;
>-	u32 record;
> 	int ret;
>
>-	if (xe->info.platform =3D=3D XE_CRESCENTISLAND)
>-		record =3D XE_PMT_CRI_PUNIT;
>-	else
>-		record =3D XE_PMT_BMG_PUNIT;
>-
>-	ret =3D xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
>-	if (ret !=3D sizeof(residency)) {
>+	ret =3D xe_pmt_read_sample(xe, sample, &residency);
>+	if (ret) {
> 		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n",
>name, ret);
> 		return;
> 	}
>@@ -307,19 +300,19 @@ static int dgfx_pkg_residencies_show(struct seq_file
>*m, void *data)
> 	guard(xe_pm_runtime)(xe);
>
> 	static const struct {
>-		u32 offset;
>+		enum xe_pmt_sample sample;
> 		const char *name;
> 	} residencies[] =3D {
>-		{BMG_G2_RESIDENCY_OFFSET, "Package G2"},
>-		{BMG_G6_RESIDENCY_OFFSET, "Package G6"},
>-		{BMG_G7_RESIDENCY_OFFSET, "Package G7"},
>-		{BMG_G8_RESIDENCY_OFFSET, "Package G8"},
>-		{BMG_G10_RESIDENCY_OFFSET, "Package G10"},
>-		{BMG_MODS_RESIDENCY_OFFSET, "Package ModS"}
>+		{XE_PMT_G2_RESIDENCY, "Package G2"},
>+		{XE_PMT_G6_RESIDENCY, "Package G6"},
>+		{XE_PMT_G7_RESIDENCY, "Package G7"},
>+		{XE_PMT_G8_RESIDENCY, "Package G8"},
>+		{XE_PMT_G10_RESIDENCY, "Package G10"},
>+		{XE_PMT_MODS_RESIDENCY, "Package ModS"}
> 	};
>
> 	for (int i =3D 0; i < ARRAY_SIZE(residencies); i++)
>-		read_residency_counter(xe, residencies[i].offset,
>residencies[i].name, &p);
>+		read_residency_counter(xe, residencies[i].sample,
>residencies[i].name, &p);
>
> 	return 0;
> }
>@@ -334,16 +327,16 @@ static int dgfx_pcie_link_residencies_show(struct
>seq_file *m, void *data)
> 	guard(xe_pm_runtime)(xe);
>
> 	static const struct {
>-		u32 offset;
>+		enum xe_pmt_sample sample;
> 		const char *name;
> 	} residencies[] =3D {
>-		{BMG_PCIE_LINK_L0_RESIDENCY_OFFSET, "PCIE LINK L0
>RESIDENCY"},
>-		{BMG_PCIE_LINK_L1_RESIDENCY_OFFSET, "PCIE LINK L1
>RESIDENCY"},
>-		{BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET, "PCIE LINK L1.2
>RESIDENCY"}
>+		{XE_PMT_PCIE_LINK_L0_RESIDENCY, "PCIE LINK L0
>RESIDENCY"},
>+		{XE_PMT_PCIE_LINK_L1_RESIDENCY, "PCIE LINK L1
>RESIDENCY"},
>+		{XE_PMT_PCIE_LINK_L1_2_RESIDENCY, "PCIE LINK L1.2
>RESIDENCY"}
> 	};
>
> 	for (int i =3D 0; i < ARRAY_SIZE(residencies); i++)
>-		read_residency_counter(xe, residencies[i].offset,
>residencies[i].name, &p);
>+		read_residency_counter(xe, residencies[i].sample,
>residencies[i].name, &p);
>
> 	return 0;
> }
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index ffb092f4b1c1..483a5ea60916 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -820,6 +820,16 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
> 	/* The whole SampleGroup, MINOR_VERSION to
>ENGINEERING_VERSION */
> 	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
>+	[XE_PMT_G2_RESIDENCY]			=3D
>XE_PMT_SAMPLE(166, 64, 0, 63),
>+	[XE_PMT_G6_RESIDENCY]			=3D
>XE_PMT_SAMPLE(167, 64, 0, 63),
>+	/* ADM_C6_RESIDENCY in this revision */
>+	[XE_PMT_G7_RESIDENCY]			=3D
>XE_PMT_SAMPLE(150, 64, 0, 63),
>+	[XE_PMT_G8_RESIDENCY]			=3D
>XE_PMT_SAMPLE(168, 64, 0, 63),
>+	[XE_PMT_G10_RESIDENCY]			=3D
>XE_PMT_SAMPLE(169, 64, 0, 63),
>+	[XE_PMT_MODS_RESIDENCY]			=3D
>XE_PMT_SAMPLE(154, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		=3D
>XE_PMT_SAMPLE(174, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		=3D
>XE_PMT_SAMPLE(175, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	=3D
>XE_PMT_SAMPLE(176, 64, 0, 63),
> };
>
> /* BMG G21 and G31 PUNIT rev2:
>BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
>@@ -831,6 +841,16 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
> 	/* The whole SampleGroup, MINOR_VERSION to
>ENGINEERING_VERSION */
> 	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
>+	[XE_PMT_G2_RESIDENCY]			=3D
>XE_PMT_SAMPLE(166, 64, 0, 63),
>+	[XE_PMT_G6_RESIDENCY]			=3D
>XE_PMT_SAMPLE(167, 64, 0, 63),
>+	/* ADM_C6_RESIDENCY in this revision */
>+	[XE_PMT_G7_RESIDENCY]			=3D
>XE_PMT_SAMPLE(150, 64, 0, 63),
>+	[XE_PMT_G8_RESIDENCY]			=3D
>XE_PMT_SAMPLE(168, 64, 0, 63),
>+	[XE_PMT_G10_RESIDENCY]			=3D
>XE_PMT_SAMPLE(169, 64, 0, 63),
>+	[XE_PMT_MODS_RESIDENCY]			=3D
>XE_PMT_SAMPLE(154, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		=3D
>XE_PMT_SAMPLE(174, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		=3D
>XE_PMT_SAMPLE(175, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	=3D
>XE_PMT_SAMPLE(176, 64, 0, 63),
> };
>
> /* BMG G21 and G31 PUNIT rev3:
>BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
>@@ -842,12 +862,31 @@ static const struct xe_pmt_sample_def
>bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] =3D {
> 	[XE_PMT_FAN3_PWM]			=3D XE_PMT_SAMPLE(11, 16, 32,
>47),
> 	/* The whole SampleGroup, MINOR_VERSION to
>ENGINEERING_VERSION */
> 	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
>+	[XE_PMT_G2_RESIDENCY]			=3D
>XE_PMT_SAMPLE(166, 64, 0, 63),
>+	[XE_PMT_G6_RESIDENCY]			=3D
>XE_PMT_SAMPLE(167, 64, 0, 63),
>+	[XE_PMT_G7_RESIDENCY]			=3D
>XE_PMT_SAMPLE(150, 64, 0, 63),
>+	[XE_PMT_G8_RESIDENCY]			=3D
>XE_PMT_SAMPLE(168, 64, 0, 63),
>+	[XE_PMT_G10_RESIDENCY]			=3D
>XE_PMT_SAMPLE(169, 64, 0, 63),
>+	[XE_PMT_MODS_RESIDENCY]			=3D
>XE_PMT_SAMPLE(154, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		=3D
>XE_PMT_SAMPLE(174, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		=3D
>XE_PMT_SAMPLE(175, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	=3D
>XE_PMT_SAMPLE(176, 64, 0, 63),
> };
>
> /* CRI PUNIT rev0 and rev1:
>CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
> static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] =3D
>{
> 	/* The whole SampleGroup, MINOR_VERSION to
>ENGINEERING_VERSION */
> 	[XE_PMT_PUNIT_VERSION]			=3D
>XE_PMT_SAMPLE(20, 64, 0, 63),
>+	/* The BMG offsets, not the ones of this revision */
>+	[XE_PMT_G2_RESIDENCY]			=3D
>XE_PMT_SAMPLE(166, 64, 0, 63),
>+	[XE_PMT_G6_RESIDENCY]			=3D
>XE_PMT_SAMPLE(167, 64, 0, 63),
>+	[XE_PMT_G7_RESIDENCY]			=3D
>XE_PMT_SAMPLE(150, 64, 0, 63),
>+	[XE_PMT_G8_RESIDENCY]			=3D
>XE_PMT_SAMPLE(168, 64, 0, 63),
>+	[XE_PMT_G10_RESIDENCY]			=3D
>XE_PMT_SAMPLE(169, 64, 0, 63),
>+	[XE_PMT_MODS_RESIDENCY]			=3D
>XE_PMT_SAMPLE(154, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		=3D
>XE_PMT_SAMPLE(174, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		=3D
>XE_PMT_SAMPLE(175, 64, 0, 63),
>+	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	=3D
>XE_PMT_SAMPLE(176, 64, 0, 63),
> };
>
> static const struct {
>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>index 8b87ec959a0e..a99e62d7c5a1 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.h
>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>@@ -16,6 +16,15 @@ struct xe_device;
>  * @XE_PMT_FAN2_PWM: PWM of fan 2
>  * @XE_PMT_FAN3_PWM: PWM of fan 3
>  * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct
>xe_pcode_version
>+ * @XE_PMT_G2_RESIDENCY: package G2 residency
>+ * @XE_PMT_G6_RESIDENCY: package G6 residency
>+ * @XE_PMT_G7_RESIDENCY: package G7 residency
>+ * @XE_PMT_G8_RESIDENCY: package G8 residency
>+ * @XE_PMT_G10_RESIDENCY: package G10 residency
>+ * @XE_PMT_MODS_RESIDENCY: package ModS residency, ModS_RESIDENCY
>+ * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
>+ * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
>+ * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
>  * @XE_PMT_SAMPLE_COUNT: number of samples
>  *
>  * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
>@@ -29,6 +38,15 @@ enum xe_pmt_sample {
> 	XE_PMT_FAN2_PWM,
> 	XE_PMT_FAN3_PWM,
> 	XE_PMT_PUNIT_VERSION,
>+	XE_PMT_G2_RESIDENCY,
>+	XE_PMT_G6_RESIDENCY,
>+	XE_PMT_G7_RESIDENCY,
>+	XE_PMT_G8_RESIDENCY,
>+	XE_PMT_G10_RESIDENCY,
>+	XE_PMT_MODS_RESIDENCY,
>+	XE_PMT_PCIE_LINK_L0_RESIDENCY,
>+	XE_PMT_PCIE_LINK_L1_RESIDENCY,
>+	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
> 	XE_PMT_SAMPLE_COUNT,
> };
>
>--
>2.56.0

