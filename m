Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59335606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 22:17:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ASZFefHg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 20DC710E140;
	Mon, 14 Dec 2026 22:17:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77C2610E140
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 22:17:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797286666; x=1828822666;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=9UWX9dl387sgp6mtvHzaRbTzUUFeDUQMgW9aXKt5kuA=;
 b=ASZFefHgtKqaL3ErrgCMC7hbhHwithUrdDnZL/ovC9G+AtgPsTvdNylT
 Om0a8PV4h34FQNgDs92aPLEGKtL1ERbpnlWY1nE1Wo/fTVzWXDzNr3QCN
 9ArhVdwju7aZtO26Fz3RQI9do7GWE1h3tsXSz31idolsLch/d7vNOW90b
 ctNjPy74NRdVPGW3FyamDnGRyVbAhjMrfb9ZIgBm0x9drP4t7IlnIDrF8
 f9wOC0h81rKcCBIlVB+CC/pjnSuDsw+J2aWPFtE1fi8Vnh8e+EOydj8Ym
 uhgQFbYucCE5xRUq9HK1DrYIajWXohALQwwQ9UYFR8YZKI+9N6KrrWF+/ w==;
X-CSE-ConnectionGUID: rP/ya8pQQAORGLbUM1slWQ==
X-CSE-MsgGUID: eWVaxkstRFSOU7HuDoXWxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6322402"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6322402"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:17:14 -0800
X-CSE-ConnectionGUID: AReRS5qyRTi3ZMj+MiN4Ww==
X-CSE-MsgGUID: ihuteSeeSv+Jz94tVxPDjA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="8285663"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 14:17:14 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:17:12 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 14:17:12 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.61) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 14:17:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Erc03ix3HwVKYj9BPCnMtgS07pUJfFBYUmt5l03cZnMciFrAXuEbGa1EUvcmQAWRWAwPE86B3gx8dIOKZKBhpHVFhIGRrUkGBH5k4GCVeW3LHrSQE3C5CFD2EqqotBlsvXuSoNCUsCS84uuG6mit7tMZDclpQvNI6DVfcrChNaBJpRgaE63/5V54D2UnAC1wAgrP5vv6zt/oxm3X9SoeJe+F8iuLFRIt0c4TYm76XDWu4AUBXP9jlylGlN+6q2yYPv/d9f7/OAm1TJXc8LvBQAvlZFa4hTqkVsB/q3AHJ14KMN68QgjYQe1VykIk96Hh5O/x59FO6C9vm/N/zLVWXA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9UWX9dl387sgp6mtvHzaRbTzUUFeDUQMgW9aXKt5kuA=;
 b=Ptal3hEMtXxIgSUQQ9KWOnbcHkNk/QdgR+1XMjL6lmAy6pr/I+/UhW143cjgwbHpxXFqoua+/AeNf9rEtyVG9lnMYtZKRPcm2RBOA7CQpmJt8k3VVSYd/bdvtuDf6WD8YP+M22u0X/VORJOOHpE+mQ1SBHRlTTqEbyQGjAbeWVq3YSl9j892IRUKkgE512kKssvpaQytFtf07A8s7j60f/ZzcW23RVV8xJcnVnKC40oq8bCww2UwBQB7+j1vqpojzTP+VHfUgyXeKEGW3I/qJN8Fu8XXUzDuJjMgUZcijWmVuUpzoz4Q5GeuZBp2a5p9xB0c9pgNJvIMeN3NVyrd9g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 (2603:10b6:610:367::19) by BYAPR11MB061508.namprd11.prod.outlook.com
 (2603:10b6:a02:8e::29) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Mon, 14 Dec
 2026 22:17:04 +0000
Received: from CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823]) by CH3PR11MB046149.namprd11.prod.outlook.com
 ([fe80::7c3f:5300:19c4:b823%5]) with mapi id 15.21.0709.015; Mon, 14 Dec 2026
 22:17:04 +0000
From: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
To: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Poosa, Karthik" <karthik.poosa@intel.com>
Subject: RE: [PATCH v4 07/13] drm/xe/vsec: Add the PMT telemetry samples per
 GUID
Thread-Topic: [PATCH v4 07/13] drm/xe/vsec: Add the PMT telemetry samples per
 GUID
Thread-Index: AQHdjAoF+gE8XqBak0KWzZ50G9V04LddGMIg
Date: Mon, 14 Dec 2026 22:17:04 +0000
Message-ID: <CH3PR11MB0461498D2C66050C505D6B1E88C1502@CH3PR11MB046149.namprd11.prod.outlook.com>
References: <20261214202805.1739731-15-rodrigo.vivi@intel.com>
 <20261214202805.1739731-22-rodrigo.vivi@intel.com>
In-Reply-To: <20261214202805.1739731-22-rodrigo.vivi@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH3PR11MB046149:EE_|BYAPR11MB061508:EE_
x-ms-office365-filtering-correlation-id: a25640ed-5840-4fd0-981e-08df5a2ffbde
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|56012099006|4143699003|11063799006|261009223027099003|38070700021|18002099003|22082099003|261022105027099003|261028144727099003|261022115727099003|261102123227099003|261026121527099003|261021121427099003|261026140227099003|10067099003;
x-microsoft-antispam-message-info: LeBXYTS5couaOSFYTrcAa3qKP+bYPy6b4Sg+PyTuTWSLBXiWJynAgreX2QpYK55CIa2ut/LEUnA8skz/ul2HwKh1QwJNe9mQ67/l6dodeeHBL18jLx8iYlMLcGCQV7fq+Z/+7stOSW+aQtBpVGmYeNM7nCOIQApibDw/YKVwXZZ1ZBsXcyUAAT5oiLaFRZv8O66Z+if6FJRm85throLtEhDQqO3Pg2qP3kM/CDEYjU67f1CcEiGANj7ILmFpGl4HZw5c0azb8rj2QpeI12A3+uuEFLPCay17OcFbfFQuQrnOEEi6LfdPh4YQbaxrjqXOfQW2yrQkTGuTAEvXfA1BGTkWcgBFlPyicqaeEreQP68dTwZf24K/vu6CqwWeBj94Vkf2UO0+EsGVfV5vJvoSRC3s1IdqUyhiN82+4tvUuRCtZMn80z//U7PRU4wvzb4NIlnUXCnunVaBqhZX8mx0+MiT1YXRzfa3iYK9ReHAjIdi51YqQwyXZQnt7O5GJFw1DFAeGzlANajfN8GZ0rmjiQEq8dWaz/B6BQVLblrvs3f0Ds4eb4VsGIU+eRSwTrn1LniFdoRQ8WJhrE+0Sdl0J4/QSjKmLnlKbkjBI/LyZoXBt0ZaBxykN4T+M9qpbW0Jw1dBUZak+1dCjs92JCbNKfj6KXj2aYb9sBAzCu4ROLGmmYBO9YKSmTKyrFzgieOUw+ilqFdsZmBAqqJ1L10oZyqEbT0oek00UBkilHyTAjc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB046149.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(56012099006)(4143699003)(11063799006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261022105027099003)(261028144727099003)(261022115727099003)(261102123227099003)(261026121527099003)(261021121427099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?us-ascii?Q?iLj1kZYMd3H/r/jtrpWgEFd4dH3iMCACLrx0BH+EQ7nDNFVXgsUa8We9fNvT?=
 =?us-ascii?Q?tAXOofR5cQgLCraO4ph3zKoAjd5v5sub6rE2T+7V3OMY904OSuGOsJFb4CaM?=
 =?us-ascii?Q?7HWX1Q8TTei/Jb/osJwP5W/DKjGAh8MTTWHB7r5HFHAIQtfW/8mvZ6YiA8CG?=
 =?us-ascii?Q?NrvR6xD4cOF5TVufVOQBa/VEhbtgciWzbRJ/6tSL4s26Ngof6xssKjYRtOu0?=
 =?us-ascii?Q?iV5medR+sfB+jb+1KZo1jqj1WXb2xlWCDXp+EsSv2QJ1LXatih3bVX8tpn/L?=
 =?us-ascii?Q?883TYsz0Z8T0/9L3idvxipocDEORTpJQwyE0sCI8jneJd7TSAw9cjJS4K2rV?=
 =?us-ascii?Q?fSL73oawy3x2HLu/mvWugsWOEpxTGRuS1WKGcqzEXcEjvCIevhAqGhotD5pJ?=
 =?us-ascii?Q?WjDgys8hQcYLkzAShvMSaKlKqvCTHEa24xgNslrQ+yCbASTS4CQpSyLJmmpz?=
 =?us-ascii?Q?FL6OJvBupjoBt01f2V3flBnQsuOLdtwiMZMPfGI5hL3DOUYSG/qoy+3Xl3C3?=
 =?us-ascii?Q?AL3Sz6B7A4o1/GFp2j8c7+xb9D/knKPeVwM31kntzyKNqr+jWiPsCF5JOOTb?=
 =?us-ascii?Q?soSL87nnfN2uRzF2bJUjepU3Xs/RicyTGu2zkRQFqYkMjsm8OucwGr8BD+Pm?=
 =?us-ascii?Q?R6UM91aVBtk4pvze+AC0GNr2TzusXNEYJLK4yCRyTCgpUnZJwVaag900pADf?=
 =?us-ascii?Q?HiTIztFf1ZOZOdADblBktBGaEWdzt9HhI0i8nxEhWl9H91g+n8ydh0CcZG79?=
 =?us-ascii?Q?PUcnqADMF7D2HAXboqZH0w4uBXThkz2FPpLaeJHkEN4Rf+5Iy8soL5tZJi52?=
 =?us-ascii?Q?GhX8pBZoasWgUy6LufsXGjuEhsus2a1XhXz7MAkURB76IUx5yD6jf5MhSbZk?=
 =?us-ascii?Q?5HllsyK6ji3FiCfbHkc0jtCLt5qLvPOFRJsy9NnuDnRysasKX9pb80Koe08w?=
 =?us-ascii?Q?sO1fyxHIY6ilf2V6ncEb5GJTon+/7C4UMMjHDKv/I8nHfxOSSBWiZISyz4Ph?=
 =?us-ascii?Q?h8useBHiDUJFE+Nb2PN5D7RFH5Tu2Ak1KEJDotYy9RHpY9KrzdBeZHvjmc/Z?=
 =?us-ascii?Q?bDMPlRq0xuioaMJD+/nJuAILwE8qf/uXrH8yV1Hn+SDbqlJLigBZaEKr80j/?=
 =?us-ascii?Q?Y8oCdywqPZKnCZ0PIiuN603GtC+v/RRXio/9j8JHYedSy5LXfVr23h3LrEj4?=
 =?us-ascii?Q?+teC1TVVVLLQ33c0HnKQvB0/Czfp1xe4pr/yASDx8vboOFDMgJOYQ5VKwq4g?=
 =?us-ascii?Q?exRufnSIzdwkO1+KH1WhHMGy5Qk6HVJ93nbyRTIrRwZ3WO8iN5r/tVJUWbAO?=
 =?us-ascii?Q?i5ekD9uqc70ptfx3k2P5z2vbHSIsF6M/u8BKrNrlZeGmqTYUErUu9n1KnnLx?=
 =?us-ascii?Q?AsamWQuTwOuC6VFi/xQ8S5SGVX2HniYpZ1k71cQCbcOlN5iAARI2DB+Yex0l?=
 =?us-ascii?Q?GwKyTfAFcC2wZFKPA0dYphsTbzraxGW8WV9hzEDvhV1KwHZrLJSglS4uCbwu?=
 =?us-ascii?Q?A3ULUclfKSyhISwNCn7zn7e4Q4k3WYodVJpHoZwG6GI2nFW6evSt5tfFKMcA?=
 =?us-ascii?Q?ku58CGu1R6x8Ooex6yyfq70aqyWXcAfxiSXZ9HBPRgK+j/Y8hQpuHT+NJS/g?=
 =?us-ascii?Q?2EoqwKlf46/oa8lzk94KbgVMhz7iApvS35Ajcl7m4q7AR5qRAMOATCDy+PpU?=
 =?us-ascii?Q?8jDlZIp8uuYUgmFevPgDyzCVh9dgHHW/tHbEo1x5gjeMUGzqIPcFBgVSX95d?=
 =?us-ascii?Q?pfABilXLMw=3D=3D?=
Content-Type: text/plain; charset="us-ascii"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ApsIiXurxrlZZKRiIB6AEwQjPC7GsOQYE2wdaVhjfSaRu0GcMBHGVWSegJeS+hPhwQ5gA0vju7gji7ptB7qaJ6j/mR2OQR/ROmXlxfw4eoewg+bKPzVb+X3ioye6nctoJx+fmG9odHsvDzuakbJ/b7Msz5Re0fFVKQOeXCQqHSOuRtcTzCPQpshv8hW71BUdXkmt4hASdZWuGEdaBriE9V3nSepGLcg55ENEo+OhFesiqreSBz98rSgQBcBrTg2sgPJuVpG0ijTzCpCgk24Bvmd8dyRMTP1yG90xLtgROlb6zEh5/eE8FZbaN3EK7dCgGGhl8PUw88X/VoFI/QfrkQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB046149.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: a25640ed-5840-4fd0-981e-08df5a2ffbde
X-MS-Exchange-CrossTenant-originalarrivaltime: 14 Dec 2026 22:17:04.5340 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: alwcSmepznzykoRSIyXeEaf2CuEyrwxadIjEHw5COtO4ZzPyDDgRYSkMGPP9JkYhJym/xrUOHdehZ7w7eEN5OgLaemr11JcySvOiYnQi760=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BYAPR11MB061508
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
X-Spam-Status: No, score=-22.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,
	MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



>-----Original Message-----
>From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Sent: Monday, December 14, 2026 3:28 PM
>To: intel-xe@lists.freedesktop.org
>Cc: Ruhl, Michael J <michael.j.ruhl@intel.com>; Poosa, Karthik
><karthik.poosa@intel.com>; Vivi, Rodrigo <rodrigo.vivi@intel.com>
>Subject: [PATCH v4 07/13] drm/xe/vsec: Add the PMT telemetry samples per
>GUID
>
>The offset of a PMT telemetry sample, its bits, and whether it is there
>at all depend on the GUID of the telemetry, like the Level Zero sysman
>keeps it, but xe reads its samples at fixed offsets on any GUID.
>
>Add a table of the PUNIT GUIDs, grouped by the revision of their PMT
>definition, each with the samples xe reads from it, written as in the PMT
>definition: the sampleID of the SampleGroup, and the size, lsb and msb of
>the sample in it. For instance, the definition of the BMG PUNIT telemetry,
>GUID 0x1e2f8200, is in:
>https://github.com/intel/Intel-
>PMT/blob/main/xml/BMG/PUNIT/bmg_punit_aggregator.xml
>
>A sample like FAN1_PWM, defined there as:
>
>	<TELEM:SampleGroup name=3D"Container_11" sampleID=3D"11" ...>
>		<TELC:sample name=3D"FAN1_PWM" ...>
>			<TELC:size>16</TELC:size>
>			<TELC:lsb>0</TELC:lsb>
>			<TELC:msb>15</TELC:msb>
>
>is added as XE_PMT_FAN1_PWM in enum xe_pmt_sample, and to the table of
>each GUID that has it as:
>
>	[XE_PMT_FAN1_PWM] =3D XE_PMT_SAMPLE(11, 16, 0, 15),
>
>The size must match the lsb and msb, or the build fails.
>
>Add xe_pmt_read_sample() to read a sample as defined for the GUID of the
>device. A GUID that is not listed uses the latest table of its platform.
>The samples are added with their users, at the offsets xe reads them
>today, and with a note where the PMT definition of a GUID has another
>sample there, so this does not change what is read.
>
>v2 (Rodrigo+LLM):
> - Say that the offset, the bits and the presence of a sample depend on
>   the GUID (Karthik).
> - Check that the msb fits in the sample, check the sample, and warn when
>   a GUID is not listed (Karthik).
> - Fix the BMG G21 and G31 paths, and document -EINVAL and -ENOENT
>   (Karthik).
> - Say that the sampleID comes from the aggregator XML, not from the
>   interface one (Karthik).
>
>v3 (Rodrigo+LLM):
> - Read the sample from the GUID already found, instead of looking it
>   up again in xe_pmt_read() (Sashiko).
> - Use if/else instead of a ternary of two enum types (Sashiko).
>
>Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
>Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>---
> drivers/gpu/drm/xe/xe_vsec.c | 151
>+++++++++++++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_vsec.h |  13 +++
> 2 files changed, 164 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
>index 4ba80e877fc8..34a21f2584be 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.c
>+++ b/drivers/gpu/drm/xe/xe_vsec.c
>@@ -774,6 +774,157 @@ int xe_pmt_read(struct xe_device *xe, u32 record,
>u32 offset, u64 *data, u32 cou
> 	return xe_pmt_telem_read(xe->drm.dev, guid, data, offset, count);
> }
>
>+/*
>+ * PMT telemetry samples, as in the aggregator XML of the PMT definition =
of
>+ * each GUID: the sampleID of the SampleGroup, and the size, lsb and msb =
of
>the
>+ * sample in it. The sampleID of a sample in the aggregator interface XML=
 is
>+ * another number, not used here. For instance, FAN1_PWM in the definitio=
n
>of
>+ * the BMG PUNIT telemetry:
>+ *
>+ *	<TELEM:SampleGroup name=3D"Container_11" sampleID=3D"11" ...>
>+ *		...
>+ *		<TELC:sample name=3D"FAN1_PWM" ...>
>+ *			...
>+ *			<TELC:size>16</TELC:size>
>+ *			<TELC:lsb>0</TELC:lsb>
>+ *			<TELC:msb>15</TELC:msb>
>+ *
>+ * is XE_PMT_FAN1_PWM in enum xe_pmt_sample, and in the table of each
>GUID
>+ * that has it:
>+ *
>+ *	[XE_PMT_FAN1_PWM] =3D XE_PMT_SAMPLE(11, 16, 0, 15),
>+ *
>+ * A sample that a GUID does not have is left out, with size 0. A sample =
that
>+ * is read where the definition of a GUID has another one notes it.
>+ */
>+struct xe_pmt_sample_def {
>+	u16 sample_id;
>+	u8 size;
>+	u8 lsb;
>+};
>+
>+#define XE_PMT_SAMPLE(_id, _size, _lsb, _msb) {
>		\
>+	.sample_id =3D (_id),
>	\
>+	.size =3D (_size) + BUILD_BUG_ON_ZERO((_msb) - (_lsb) + 1 !=3D (_size)) =
+
>	\
>+		BUILD_BUG_ON_ZERO((_msb) >=3D 64),
>	\
>+	.lsb =3D (_lsb),
>	\
>+}
>+
>+/* BMG G21 and G31 PUNIT rev1:
>BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
>+static const struct xe_pmt_sample_def
>bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] =3D {
>+};
>+
>+/* BMG G21 and G31 PUNIT rev2:
>BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
>+static const struct xe_pmt_sample_def
>bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] =3D {
>+};
>+
>+/* BMG G21 and G31 PUNIT rev3:
>BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
>+static const struct xe_pmt_sample_def
>bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] =3D {
>+};
>+
>+/* CRI PUNIT rev0 and rev1:
>CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
>+static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] =3D
>{
>+};
>+
>+static const struct {
>+	u32 guid;
>+	const struct xe_pmt_sample_def *samples;
>+} xe_pmt_guids[] =3D {
>+	{ 0x1e2f8200, bmg_punit_rev1 },	/* BMG G21 PUNIT rev1 */
>+	{ 0x1e2f8201, bmg_punit_rev2 },	/* BMG G21 PUNIT rev2 */
>+	{ 0x1e2f8202, bmg_punit_rev3 },	/* BMG G21 PUNIT rev3 */
>+	{ 0x1e2f8300, bmg_punit_rev1 },	/* BMG G31 PUNIT rev1 */
>+	{ 0x1e2f8301, bmg_punit_rev2 },	/* BMG G31 PUNIT rev2 */
>+	{ 0x1e2f8302, bmg_punit_rev3 },	/* BMG G31 PUNIT rev3 */
>+	{ 0x1e2fa030, cri_punit },	/* CRI PUNIT rev0 */
>+	{ 0x1e2fa031, cri_punit },	/* CRI PUNIT rev1 */
>+};
>+
>+static const struct xe_pmt_sample_def *
>+xe_pmt_sample_def(struct xe_device *xe, u32 guid, enum xe_pmt_sample
>sample)
>+{
>+	const struct xe_pmt_sample_def *samples =3D NULL;
>+	int i;
>+
>+	for (i =3D 0; i < ARRAY_SIZE(xe_pmt_guids); i++) {
>+		if (xe_pmt_guids[i].guid =3D=3D guid) {
>+			samples =3D xe_pmt_guids[i].samples;
>+			break;
>+		}
>+	}
>+
>+	/* A GUID that is not listed uses the latest table of its platform */
>+	if (!samples) {
>+		switch (xe->info.platform) {
>+		case XE_BATTLEMAGE:
>+			samples =3D bmg_punit_rev3;
>+			break;
>+		case XE_CRESCENTISLAND:
>+			samples =3D cri_punit;
>+			break;
>+		default:
>+			return NULL;
>+		}
>+
>+		drm_warn_once(&xe->drm,
>+			      "PMT telemetry GUID 0x%08x is not listed, using the
>latest definition\n",
>+			      guid);
>+	}
>+
>+	return samples[sample].size ? &samples[sample] : NULL;
>+}
>+
>+/**
>+ * xe_pmt_read_sample - Read a PMT telemetry sample
>+ * @xe: valid xe device
>+ * @sample: sample to read
>+ * @val: returned value of the sample
>+ *
>+ * Read @sample from the PUNIT telemetry, as defined for the GUID of the
>+ * device.
>+ *
>+ * Return:
>+ * * -ENODATA device is not active
>+ * * -EINVAL unsupported platform, or invalid @sample
>+ * * -ENOENT the device has no PUNIT telemetry, or its telemetry does not
>+ *   have @sample
>+ * * 0 success
>+ * * or any error from xe_pmt_telem_read()
>+ */
>+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample,
>u64 *val)
>+{
>+	const struct xe_pmt_sample_def *def;
>+	u32 record;
>+	u64 data;
>+	u32 guid;
>+	int ret;


BMG/CRI can't access this stuff if it is a VF...

The previous API did this to enforce:

xe_assert(xe, !IS_SRIOV_VF(xe));

Is it reasonable to add that here as well?

>+	if (sample >=3D XE_PMT_SAMPLE_COUNT)
>+		return -EINVAL;
>+
>+	if (xe->info.platform =3D=3D XE_CRESCENTISLAND)
>+		record =3D XE_PMT_CRI_PUNIT;
>+	else
>+		record =3D XE_PMT_BMG_PUNIT;
>+
>+	ret =3D xe_pmt_get_telem_guid(xe, record, &guid);
>+	if (ret)
>+		return ret;
>+
>+	def =3D xe_pmt_sample_def(xe, guid, sample);
>+	if (!def)
>+		return -ENOENT;
>+
>+	ret =3D xe_pmt_telem_read(xe->drm.dev, guid, &data, def->sample_id *
>sizeof(u64),
>+				sizeof(data));
>+	if (ret !=3D sizeof(data))
>+		return ret < 0 ? ret : -EIO;

why are you changing the errno?

M

>+
>+	*val =3D (data >> def->lsb) & GENMASK_ULL(def->size - 1, 0);
>+
>+	return 0;
>+}
>+
> /**
>  * xe_vsec_init - Initialize resources and add intel_vsec auxiliary
>  * interface
>diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
>index d7e44061c0f5..2c73e28cf125 100644
>--- a/drivers/gpu/drm/xe/xe_vsec.h
>+++ b/drivers/gpu/drm/xe/xe_vsec.h
>@@ -8,6 +8,18 @@
>
> struct xe_device;
>
>+/**
>+ * enum xe_pmt_sample - PMT telemetry samples read by xe
>+ * @XE_PMT_SAMPLE_COUNT: number of samples
>+ *
>+ * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
>+ * telemetry, in upper case, like XE_PMT_FAN1_PWM for FAN1_PWM. The
>samples are
>+ * read with xe_pmt_read_sample().
>+ */
>+enum xe_pmt_sample {
>+	XE_PMT_SAMPLE_COUNT,
>+};
>+
> /**
>  * enum xe_pmt_bmg_record - PMT records of BMG
>  * @XE_PMT_BMG_PUNIT: PUNIT
>@@ -41,5 +53,6 @@ enum xe_pmt_cri_record {
> void xe_vsec_init(struct xe_device *xe);
> void xe_vsec_remove(struct xe_device *xe);
> int xe_pmt_read(struct xe_device *xe, u32 record, u32 offset, u64 *data, =
u32
>count);
>+int xe_pmt_read_sample(struct xe_device *xe, enum xe_pmt_sample sample,
>u64 *val);
>
> #endif
>--
>2.56.0

