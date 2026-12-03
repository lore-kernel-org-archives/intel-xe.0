Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17CEF606A332
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:50:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J0xSH3of
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D539310E6CE;
	Thu,  3 Dec 2026 21:50:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 581AC10E79E
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 21:50:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796334616; x=1827870616;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ztypfjSCznqJyHSo5z6PnT/d6C2YnIMmqio28JEEvEI=;
 b=J0xSH3ofbKzR9SXk1jxfr4ntspvm6WF4ck4c/c/oGQQJtoI/Fj0ktIJ9
 XjqWBToI9cGmEY7dHaG47WeZym/wdmA2mi4OGSPwkhQECjqo0AJFrnOcN
 1t/kfknbs6fDCegKGzaQD6O9AzDSq7HWL9uZNwAOEj5tf32FPyOT/9523
 PgzOX5pFF1X2/R1Vs53QsAddNSbCUUpFVk5Zoa7jezHlR1YvL8sZ9lpZx
 NVSUvDz9uPkePEati+k+ftIM//853b1DoJY8q6YFB4cTmp4o20VWDFAzM
 ZTcXVu/5nKnkWEQh/VlJZ1tFg970lpg7b3CLfCirFzeKEjiG15N8sF8A/ g==;
X-CSE-ConnectionGUID: 7TJkmlZ9SiChhHA5kLCwXQ==
X-CSE-MsgGUID: xrm5JrMEQoSyyViIeu4Oig==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5165779"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5165779"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:50:16 -0800
X-CSE-ConnectionGUID: yL/damYuSrW/egUCU37edw==
X-CSE-MsgGUID: T3DMjYKtRjiR0iK3Inee6Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13827280"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:50:16 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:50:15 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:50:15 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.15) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:50:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OpYunuo5A63giNMOJagmxzrvkbB43W5k0civEJETrEepnAJjuNzH7la1eYVXHxxaO4BIpmglfzrvdEMUMJ0DEQqovpywodRUP7NrS3pobKn3ehT1Kl8Vp1SfA+Y1GvEIk5V2ejAT3UdDx79zA8vwlQAsc3l1lvHEjT56DCt827z21dnTRUTx4o5D0R7zmVyPKMsCn9BJRbxJMOFvaKDeTHu2P39z1OaHFqwdvEsH1cz3s8nO7SXr1TJdWcK4tobm2SKz0hBJGDyEFLXp4GmzaAWhw4fxN1bQxSLtu17CjAINRAr0v2fDF0LiGNcKM51ierA6tQ0YVIJ04pq73ejDUw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ztypfjSCznqJyHSo5z6PnT/d6C2YnIMmqio28JEEvEI=;
 b=wHPwWXPqkv4Ld3Kal0+8LY6xi790xEcFFW6+VBFzz5j6+HCathLOCqd6hL1vP5SaztoIuyefYYZq82s2qsvyeXDENG/jsko2TdFjxL854ym/tzyLt4vbnvFBmZNI48te6jhRdntL/AUPAdPctha7seeVfFTD9a0QLQdy0jErJ+O2ET1n4jAPKLMHJXaHbGHjLBZMuLRkJ7xUe1zFT7UeMuCphWSMK752YZK3jKBYpbLurjnrbYPlcqETdvWbiku90ofHowK9i+Ypo1Hm59DlUc4jeQATCZE+wDi32ZT8GWf1FDX4aXj7/zWwWbHudxPXXWyEY6/lptWivvSzGfJHEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by SA2PR11MB5177.namprd11.prod.outlook.com
 (2603:10b6:806:11c::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 21:50:12 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 21:50:12 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Gupta, Anshuman" <anshuman.gupta@intel.com>, "Poosa, Karthik"
 <karthik.poosa@intel.com>
Subject: RE: [PATCH 02/15] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Thread-Topic: [PATCH 02/15] drm/xe/vsec: Add xe_pmt_read() to read a PMT
 telemetry region
Thread-Index: AQHdg2JTIA4ovIECLEixihbrDszobLdL2Tdg
Date: Thu, 3 Dec 2026 21:50:12 +0000
Message-ID: <CH3PR11MB046149F3EF1A00A9B2AFDC3A90C14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-19-rodrigo.vivi@intel.com>
In-Reply-To: <20261203201003.2301159-19-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|SA2PR11MB5177:EE_
x-ms-office365-filtering-correlation-id: 7a657443-1c70-4f50-a0a3-08df5187689d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|261026140227099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261022105027099003|261022115727099003|261026121527099003|261022075727099003|10067099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: rqR9TIrvKgcqDDM5QuucBmyZwryQ0g76k5TX64PHmusHDgHSWxKw+K2W/eUcVH2mw10v5pSPtJdjMqEdWhFudxgROkmDjF25lAiLvG/+weEjFYqvZVWlGlnzbgCPvNh4wXy+P1qjg+Fpnje6PzXhN0+p0hj6nXdz+BoIaqMmBkw4yRWxy5RPKq7suO0E9d5XjEBrOwsnzlDjZdStz6eE/RHrWIiUdiF+dLd0V7nM/c0fwmrkMS4iYF/z5L6GDYqchRNYkorl5LUrNmT26OewQfgVHFxiJ9cZpc5+AH6n0F9wAL3XlD2KzHAyklmJc5+Q6vc4HJ46kpElp+/F+3oUhXDgSeP8sK0jfkWBEMKGjNC/6ai3FMhnZ75QutJr7a/JIZYqALQBfsJ4MJ8GrtHLbdebT2RsWZg5YQIiUf0jAsbisgWO7yQaNxZu4s3xS28DfcdetVTXdXd9d3D3xfB9hfmEN8go67QvPwG5jrJKECHhcjmFxTTo6C+XIII8hIOITvN1e71kPoH8IufOVQEqIrik06xTz1OORLO3ES0hsCfdu1ocDK/24OSqhPtMC1LMRg9HC7nTcznT7T0aAUp2YaakooaJnvlM0yk8VQoRyxBjTDoS/00/BjMmeXEl8SPaYpP5j3E3SfMW8ySSHnJp/+8E7rzIPRkJqtbqMYfWdxvAQWBuCpIz92pEVOjHTceD
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(261026140227099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022115727099003)(261026121527099003)(261022075727099003)(10067099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?GDyVWCwPE69gc5540qbVq0xKsVTMR1YzYWDt4YwyJTJ13aVeJFCbx4UCqH1Q?=
 =?us-ascii?Q?2I10fM/esM9iTote2A22dNNPySc7MOFwghYW642YPOsZW1WsTPblwB/ui7wr?=
 =?us-ascii?Q?ZIqBVOS6xagoQyKni6nelUqKnEsDUOhGHeTSA/j7j8GhT/2iRjCajb5wNjAm?=
 =?us-ascii?Q?rb2yIAmX70ErFrF5uhJu3OUz0aPWxK7+Q7241GT7AKQtJ6pnO1hI2eL4V5J0?=
 =?us-ascii?Q?ooimF117JMGUrPd9NlTsk+78DWspXweTz8EB7UdHStblT/5wlq9fmvRRhHVt?=
 =?us-ascii?Q?pg48AmijnTEG4HaH11TSxQxpJEMakimcYECvsE+lOHjlWDm87P+khn5bHif5?=
 =?us-ascii?Q?Yy4GgcR1S1NGqXaghTwDBzazmxypZZ4OgGs47SKCyDtDeywcRa/WKadLgSic?=
 =?us-ascii?Q?lJ8RQmCz1obri9+SeMkyRNFWX3SQSfp+KqMRYhWHEzs1AVvVM0OSZ+XV9wYr?=
 =?us-ascii?Q?H8zSCMB8ED6dBcVCKv3k/5/BPtvgl3ZetY/RS7kF+rz2oxPsTfBt3kRY2ge8?=
 =?us-ascii?Q?Xpa8KNSsqcsyUuY/7Cv0i5Roa9440GP/gYQZvnw6IHlWxskdZvQJJVIzo/+7?=
 =?us-ascii?Q?kc8iFgkPygZwS+ob35vbwuIGy9Cukc1oBJraNiQpq6g2RbZceDZcDA/FlwpV?=
 =?us-ascii?Q?MkPsMC9jk0aTgL/sJO5629Mad5pvGK1twgnBBo2WkLxfB+1+4yy2Fs/uw2zl?=
 =?us-ascii?Q?d/HVqcFLYiqw3krQKR2VZbEfwBrP31FTOnTDFTePoOCAqU1dDYmIo8NV0PSC?=
 =?us-ascii?Q?9fu5QrG+iDonWMm9yF07O3jixP9nwIiz2vO662uLzHAyx1HB1qFcrdtOMBP8?=
 =?us-ascii?Q?3mZ8MDpotNLKGFhgG93cXKBTT+aOxY9cHmHsn9NR/lYnYgTd5yeE0TOfotSa?=
 =?us-ascii?Q?yFStE7npivbU9G23fWIOYllQglZZrQjPi20fk/02gNJKqBkUitwCm8rzSe/R?=
 =?us-ascii?Q?yd1Mz0dI9R7Gwt/ZJFNhlPuESf+Z/9y56/wN1nnDDenkG6TOvFrPEj6y2CBO?=
 =?us-ascii?Q?cHH8SaTo91W2WXCNgJB52o4l/JEeIr3eP0WroDBXkHt0aErPj0fUJmYVhZNt?=
 =?us-ascii?Q?fi05y83zIDnJwTpjANHCuQ6y5bydpkvoJJ9TOqphBhM7Ba4JXXwPlCwn1pWx?=
 =?us-ascii?Q?ycfwBLbtaWlxzS3QAamGCcjZJAtUAT0PONzIK/3Lo+YYNiNMLk+sfxzsdjX6?=
 =?us-ascii?Q?LZwe5Jl5pft8rujScmZaBbJT+ZfVKisJSWDAtEtalbUkgbYpQw0jgCpJ4jgZ?=
 =?us-ascii?Q?ADT+676PF8YhnT1LRprb8GinuTofX/VYheFPCrXqA6R7v+9KXjz5Yhy/P0mW?=
 =?us-ascii?Q?F/fBhwDMozoqb8LDP8KT2L2ss2bpMw8nliBVoETDQQ3ZigqqYramMZOqHfuL?=
 =?us-ascii?Q?6YSp0x9DIR7KG19RCeHkWVGDtRWMk9eY7cEYC2BCGYsnJQ+0sr7huTuN2Tpq?=
 =?us-ascii?Q?YFqauispN7W+ojtpn+kfub4QP01e2IsW85DivDhwPdgNsfnTu9JzuMXHFucg?=
 =?us-ascii?Q?qWx/hj8WmeyBPb1F+H4s54cCHEYfBv4GhibYYnnOWb7/+PitYjMpANQwhrKn?=
 =?us-ascii?Q?G5ZzjOebARv6z6PQi+cf4vgT9ecypOXkwIDMGq1LhR21TY2i019KMg3eJNRx?=
 =?us-ascii?Q?cz+BmeICFdnzzlkJfdA+7/EoMs06o5ZuWXCq8kjlo64xaSPVbeNOFoP26tLl?=
 =?us-ascii?Q?ZC5r6uDkTPWv9xpwICGHTiS5bSOFuwWDK19KpO1159oGrNCt0bIMIty3d3Fg?=
 =?us-ascii?Q?hKpiGEXF2g=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ni/w0cpioDte0TK8/c0E3E8xHMHDDK2ZDjZciVIkCf6BncoBFj4kAf3MN4Ld02fmz4LGC0VMTfc1pySsByCd/fUcqbHp0jm0PVSBIeoMELBdN0A+hp3FhglyVZxYma5Px418vZPtWnpX8W+050zclmVOEf5Uuv1jcAOYwr0EI4N6B1tkmI2NZFD9sA4dfmEH9SECCKMUZ10B04w2Ot7e2lhViXuTeBhu+PXMqMU/xuxDW+GW+hjzAZUziZoYat0zn/gFMyted9AHoZIJ52YVMn5Hggg3idd2ph023NHMu+BNF2XQEBb0A3MENBIZwJ587ifBiG29XsyjZ1rm3l0MPA==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7a657443-1c70-4f50-a0a3-08df5187689d
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 21:50:12.7310 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: Bht1lnbh880a/RhG8rwVcTw5TyLTryOkk3bHQWv7fiD200ty9pSyH2KuVVJdYdU/0FgfcYQ4DREwmPHF4dpD2SJBP2+vbT3zWq4KU8t1zwc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB5177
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
X-Spam-Status: No, score=-20.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>-----Original Message-----
>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Sent: Thursday, December 3, 2026 3:10 PM
>To: intel-xe@lists.freedesktop.org
>Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>; Ruhl, Michael J <michael.j.ruhl@intel.com>; Viv=
i,
>Rodrigo <rodrigo.vivi@intel.com>
>Subject: [PATCH 02/15] drm/xe/vsec: Add xe_pmt_read() to read a PMT
>telemetry region
>
>Users of the PMT telemetry in xe need the GUID of a region before they
>can call xe_pmt_telem_read(), and xe_vsec_get_guid() only returns the
>one of the PUNIT region. They also need to know which offset to use,
>which the PMT definitions do not make obvious: each SampleGroup there
>has a "Groupname" address, like 0x6230 for the BMG PUNIT energy, but the
>offset is its sampleID * 8, 0x30. That is how the PMT tools from
>Intel-PMT and the Level Zero sysman read them, in:
>https://github.com/intel/Intel-PMT/blob/main/tools/collectd-agent/pmt.py
>https://github.com/intel/compute-
>runtime/blob/master/level_zero/sysman/source/shared/linux/product_helper
>/xe2_hpg_core/bmg/sysman_product_helper_bmg.cpp
>
>Add xe_pmt_read(), which takes the PMT record of the region and the
>sample offset. It finds the GUID of the region in the PMT telemetry
>discovery entries that xe_vsec already describes, and reads from it.
>Document there how to get the offset from the PMT definition.
>
>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/regs/xe_pmt.h |  1 +
> drivers/gpu/drm/xe/xe_vsec.c     | 90
>++++++++++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_vsec.h     |  2 +
> 3 files changed, 93 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h
>b/drivers/gpu/drm/xe/regs/xe_pmt.h
>index 4fec057b2dd6..2a55a10be37a 100644
>--- a/drivers/gpu/drm/xe/regs/xe_pmt.h
>+++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
>@@ -11,6 +11,7 @@
> #define BMG_DISCOVERY_OFFSET		(SOC_BASE +
>BMG_PMT_BASE_OFFSET)
>
> #define BMG_PUNIT_TELEMETRY_GUID
>	XE_REG(BMG_DISCOVERY_OFFSET + 0x4)
>+/* PMT telemetry sample offsets, see xe_pmt_read() */
> #define BMG_ENERGY_STATUS_PMT_OFFSET	(0x30)
> #define	ENERGY_PKG			REG_GENMASK64(31, 0)
> #define	ENERGY_CARD			REG_GENMASK64(63, 32)
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index f8f10c16b9fd..3d20065dd269 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -163,6 +163,9 @@ static struct intel_vsec_platform_info xe_vsec_info[] =
=3D {
> #define CRI_GUID_SEGMENT	GENMASK(5, 4)
> #define CRI_GUID_INSTANCE	GENMASK(7, 6)
>
>+/* Dword of a PMT discovery entry that holds the GUID */
>+#define PMT_DISC_GUID_DW	1
>+
> #define BMG_IDX_TELEM_PUNIT		0x00
> #define BMG_IDX_TELEM_OOBMSM		0x01
> #define BMG_IDX_CRASHLOG_PUNIT		0x02
>@@ -722,6 +725,93 @@ int xe_vsec_get_guid(struct xe_device *xe, u32 *guid)
> 	return ret;
> }
>
>+static u32 xe_guid_instance(struct xe_device *xe, u32 guid)
>+{
>+	return xe->info.platform =3D=3D XE_CRESCENTISLAND ?
>FIELD_GET(CRI_GUID_INSTANCE, guid) : 0;
>+}
>+
>+static int xe_pmt_get_telem_guid(struct xe_device *xe, enum xe_pmt_record
>record,
>+				 u32 instance, u32 *guid)
>+{
>+	struct xe_mmio *mmio =3D xe_root_tile_mmio(xe);
>+	const struct intel_vsec_header *disc;
>+	int ret =3D -ENOENT;
>+	u32 i;
>+
>+	xe_assert(xe, !IS_SRIOV_VF(xe));
>+
>+	switch (xe->info.platform) {
>+	case XE_BATTLEMAGE:
>+		disc =3D &bmg_telemetry;
>+		break;
>+	case XE_CRESCENTISLAND:
>+		disc =3D &cri_telemetry;
>+		break;
>+	default:
>+		return -EINVAL;
>+	}
>+
>+	if (!xe_pm_runtime_get_if_active(xe))
>+		return -ENODATA;

I think that all of the discovery information is stable for the OOBMSM app.=
.. but adding a wait_for_fw() here would
probably not be a bad idea (necessary for OOBMSM and GFSP regions).

M

>+	scoped_guard(mutex, &xe->pmt.lock) {
>+		if (xe->info.platform =3D=3D XE_CRESCENTISLAND)
>+			xe->soc_remapper.set_telem_region(xe,
>CRI_IDX_TELEM_DISCOVERY);
>+
>+		for (i =3D 0; i < disc->num_entries; i++) {
>+			u32 offset =3D disc->offset +
>+				     (i * disc->entry_size + PMT_DISC_GUID_DW)
>* sizeof(u32);
>+			u32 val =3D xe_mmio_read32(mmio, XE_REG(offset));
>+
>+			if (FIELD_GET(GUID_CAP_TYPE, val) =3D=3D TELEMETRY &&
>+			    FIELD_GET(GUID_RECORD_ID, val) =3D=3D record &&
>+			    xe_guid_instance(xe, val) =3D=3D instance) {
>+				*guid =3D val;
>+				ret =3D 0;
>+				break;
>+			}
>+		}
>+	}
>+
>+	xe_pm_runtime_put(xe);
>+
>+	return ret;
>+}
>+
>+/**
>+ * xe_pmt_read - Read samples from a PMT telemetry region
>+ * @xe: valid xe device
>+ * @record: PMT record of the region
>+ * @instance: instance of the region within @record, 0 if there is only o=
ne
>+ * @offset: offset of the first sample in the region
>+ * @data: buffer to place the samples in
>+ * @count: bytes to read
>+ *
>+ * Read from the telemetry region of @record, found from the PMT discover=
y
>+ * entries of the device. In the PMT definition of the region, each
>+ * SampleGroup is a 64-bit container at sampleID * 8, which is the @offse=
t to
>+ * use. The "Groupname" address in its description is not the offset.
>+ *
>+ * Return:
>+ * * -ENODATA device is not active
>+ * * -EINVAL unsupported platform
>+ * * -ENOENT no such region on this device
>+ * * count   number of bytes read on success
>+ * * or any error from xe_pmt_telem_read()
>+ */
>+int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32
>instance,
>+		u32 offset, u64 *data, u32 count)
>+{
>+	u32 guid;
>+	int ret;
>+
>+	ret =3D xe_pmt_get_telem_guid(xe, record, instance, &guid);
>+	if (ret)
>+		return ret;
>+
>+	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
>+}
>+
> /**
>  * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
>  * interface
>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>index 3715a597b7dd..20f45b890c70 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.h
>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>@@ -27,5 +27,7 @@ void xe_vsec_init(struct xe_device *xe);
> void xe_vsec_remove(struct xe_device *xe);
> int xe_vsec_get_guid(struct xe_device *xe, u32 *guid);
> int xe_pmt_telem_read(struct device *dev, u32 guid, u64 *data, loff_t
>user_offset, u32 count);
>+int xe_pmt_read(struct xe_device *xe, enum xe_pmt_record record, u32
>instance,
>+		u32 offset, u64 *data, u32 count);
>
> #endif
>--
>2.56.0

