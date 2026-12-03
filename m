Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0FC606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:01:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KC2/29Pn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D78C810E0A6;
	Thu,  3 Dec 2026 07:01:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9FB2E10E05B;
 Thu,  3 Dec 2026 07:01:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796281277; x=1827817277;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=shoOz8KVGV8gJvhtSS7zzeFRZiB82TTRTIJ6kBdcPo0=;
 b=KC2/29PnyekyBdsVJjaXZv8u5b1+zvcD9hRl/VzZCTULPduOEOwkbfmT
 Q+9A+aTBV32t+kp7IaVaGYCBLZB039xwq4UcSp7zeKwmneHVxFeWGMLgC
 8by9uXMQbZfLg62RshkZg3+NdJC+H8c/cKCq/yFPIQwCjkn6SPYBHod2w
 jX41olUUpMsz2wXNsJTEVrkhgCOpO7h1uCAHViOlawKs4ugwVrpcKPBQn
 pGg3xwomUvZHr8TA1lxxqCpJXqQPbV6/e+fhSq7AONia5jqd/Ywz1e8Ih
 tglYbHGDJHcG3gOF/a75Fz8XRlq8m+FF1DvqyG+5XdmT0kXsIJJjY+Yow w==;
X-CSE-ConnectionGUID: Nk1k67o+Rj+XeRf9Ng6ghg==
X-CSE-MsgGUID: NJmfbfJATkGgFFM+UOYVHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5134799"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5134799"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:01:15 -0800
X-CSE-ConnectionGUID: x794+pzATcyXMk7bed9VzQ==
X-CSE-MsgGUID: 0zfqrQ9wRbGMKSNHzm8cTw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5208380"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:01:15 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:01:14 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:01:14 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:01:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qHMcjA5l4SjrhkXF9drCP8jcItbo64qCRmmtF+TIWFaPX6qM3OlHWLegPAJFq5AIDJ27YojiQU4bzCKcArBwgrW6PJgozMW77xwG8n8DtqJowXhpDVm411w6/5fQ1s+zWMuW/tOfDh+wiwc55nuLVp0Mv1SLnWpJI+5TRDgI1ofNCrwAa88/196YQDeGTXR6sVxQedvcHtJEuTUAxg3WH7wheAg4KgaG41DotbMvYbVNgU1ygQA40H1pMfTyI1d0QM5herAmXY+EBLiVwOKoQ5HW7g4Z2TcgniTzqNTkFTFHH7m5dWfWVUA1ioePlGewu/bYGNuiW90rdayN0PoTqw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=shoOz8KVGV8gJvhtSS7zzeFRZiB82TTRTIJ6kBdcPo0=;
 b=b1hqIxIxrf3I81c0MIhl8tu1+bd4vcCyJr0cdzkhE9xhWRdkdeNRZ6vVXziUx7YA1vk5Q//mE53dSBZBxwtdZxqLzx2IqNNvPylkVyXAYmmqkoAcHJeRprDECH6AjifAdtTdHk4D51nWs/NK+dOMtp041V7LNvSbqKx9W+0zZc0CG2hhUymV+uEiuwz9xNYSMcH/NQ3bCWIvS+WqsYCGE0tJC+Vd+7sFEZypCduYdY0Y5qZi9Q8Zi8a1dRGsIzufhysa+b6itML00orJCAXxs44bdx2jDw85jqQjfoK4/VX3Av4RjJf49GhXpTOZwQyWZiSEGtbrUZMoCoB9HljzbA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CH0PR11MB5378.namprd11.prod.outlook.com (2603:10b6:610:b9::6)
 by BL3PR11MB6507.namprd11.prod.outlook.com (2603:10b6:208:38e::8) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 07:00:57 +0000
Received: from CH0PR11MB5378.namprd11.prod.outlook.com
 ([fe80::b1e:8ea7:5106:4fd8]) by CH0PR11MB5378.namprd11.prod.outlook.com
 ([fe80::b1e:8ea7:5106:4fd8%4]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 07:00:56 +0000
From: "Lee, Shawn C" <shawn.c.lee@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: RE: [PATCH v2] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
 time
Thread-Topic: [PATCH v2] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
 time
Thread-Index: AQHdgtzB8PqwECAuyUe0uzG/S99BsLdK02aAgAABT4A=
Date: Thu, 3 Dec 2026 07:00:56 +0000
Message-ID: <CH0PR11MB5378532E39FD870AF51988EDA34B2@CH0PR11MB5378.namprd11.prod.outlook.com>
References: <20261203034645.582597-1-shawn.c.lee@intel.com>
 <20261203041208.583013-1-shawn.c.lee@intel.com>
 <081499f6cd9d2c0281f82d286426adae9e11ca46.camel@intel.com>
In-Reply-To: <081499f6cd9d2c0281f82d286426adae9e11ca46.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CH0PR11MB5378:EE_|BL3PR11MB6507:EE_
x-ms-office365-filtering-correlation-id: 0572ba73-e96c-4399-9377-08df510b2dda
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|38070700021|10067099003|56012099006|261102123227099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|4143699003|11063799006|6133799003;
x-microsoft-antispam-message-info: gn9fW9M7+P4eHdTchVEy780qRJTGzsHE59cjP7JTrzHl3gXWHNQeXpdFLONXKqVwm02rsEn3hhaYcAxkOJ/Vqmb9xq4sQ6+dU2nLh/5neryt1bTNZPM5ajfx/HkciS0yogwjMqXIoWgD0TUmCEHnKjyWNpKmS2UuJgs5Go6XNjUFnePRzSTLNN0N8/zMOHWp4ALUNCIQjdqL55fYxFovgKm3Yp6deNaEt5ye15QRWiBBJcER0mhGZKSkNjPYBUQHCMroTbVXiJ6rloojvBBd8yClFcolJi0g6gzmdKMGcjyjgO2N3dlkDbtG0U6gZPNoU1h+696wMtC7i69dNSkYMMm9R3bXi7VxKO9Cs8JtW+h/rb1Ehk5Yt5WHpzp5Lf3MUo9p0uFVkPLVUs8Y/GrTl967hB9XKzuYyxRxDxTGDl/ITK77lvP8jyZdWOm7E9o3UflS6n9fj2lCTR0iD7OruvAeiB8ufAKOeZT+zv1UW2FBwOIhy3GXhv2cF350zqtQPbdj1xlRuGdCCVZvyl5OP3ZJ1fcjlkOk2Q55TywkjObGoTgJTXhW3yx20DJ3F9+1ZkZPwZ9rgfPEPeiXYBfYHUGwo/jdLOHI3BVlL+VIN/AcIWgEWMM6VezJ/IXrGWy+Iodyk4Q40kBQvSGm5Dq5QvqA9zu1+laECJ5MLrBuKv57eKgQ4exYpLIZmsxD2WbE0syk+f4pDRk70nCmHsC05g==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH0PR11MB5378.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?iso-8859-1?Q?+HOFludYRaIHaSG0efb87LF0Z96i7p2UrDFWYkF9igMaQTgPjYBW1h9iM4?=
 =?iso-8859-1?Q?pXCGcPSBQ2QSnJvoLVTnlPlMZAV+2TQLbyoOHh2kRA5w6V8dYUhDzAATw5?=
 =?iso-8859-1?Q?eDwMOgzp8xJkFdnEwktAu+j6EOsobyIjFeZhmaCpqA8MEdpLWnYMv5cU/d?=
 =?iso-8859-1?Q?0BhNx5r1OKaxmkiedoa8hnfA2IP0l+Kamc9wzCPU+J1f68cRGSEk96otPy?=
 =?iso-8859-1?Q?sq9RFz4dfwvHXkDUQ3F/SdLr4gM7t81VUS/8V6xITdDwQaAL6D2X8NF/cB?=
 =?iso-8859-1?Q?ir7T9Lx9ugSDq+7JleCUjT8y/r5FuM5pe1ipQ2x1UJ+I9hGWaeG1dJeyOh?=
 =?iso-8859-1?Q?x34Igw2BpM3eJChHvfp92cvwGvgCJgQAf1QtcqYnctalaAUG9JRK/C+QxG?=
 =?iso-8859-1?Q?61sMvNwVL9rq38kF6k4InrKAMAauFye4K6dOwVhsmKDYytK5fsM1iM6D5J?=
 =?iso-8859-1?Q?QORbvTMQyAleaQlTiYKNpyeymO2xLeKRHSLpzcGkqQk4Js034yJr9BMx99?=
 =?iso-8859-1?Q?5tEz+rc+V8gmVlPZJAwep2UMv5bASA08Ja0CqIJhKkuAQOt/D/3Q7YUMZ8?=
 =?iso-8859-1?Q?QEcNMih/UYMY4yXHS8Ufi9ioSjBl7CEMr0sdaPnjbSE+j8eVSbtnuDrU1R?=
 =?iso-8859-1?Q?EU+8gaow2qsjniJCXl3vNlg5ZXuFL82AyqwVQ4HGG/0DVyEFJBPEmwk9tc?=
 =?iso-8859-1?Q?NOduPHmSL2sApAf9v7LGs33qHse70ts+GrOsY5LD8fxALW5bsF14XEsnFJ?=
 =?iso-8859-1?Q?OJUQHN/MtIjtW3iL3yLfufgasngb3ah27fG0rv52DzHJD/069hJc/i+xCv?=
 =?iso-8859-1?Q?h3sWZhYokPM7i9VemO2Cp+nRhAm/9jX0CNvU8qytdgTOGCVvxnBNnym1SQ?=
 =?iso-8859-1?Q?axIATHkZfmtbxkRsH5oE8T73dCVQTUQhslcGD6AvAdF7gUpeZn7P/7PruW?=
 =?iso-8859-1?Q?OOeiQLqPO7g+HiRlIv1n/4vHhJRQ5K4bzq7oRRqafI8BK+ZDG5iaCBq/bR?=
 =?iso-8859-1?Q?oDWU4VdTuFBvS5rqY5/ZbYSM5qvAm4t3LFlWPgQdH/7EOvkLIstXZOJgYF?=
 =?iso-8859-1?Q?1xBVB3KRaZDNk64NnbPVZw0KXK7YUHVP+pSwvo43jIO360eh+FLn4EwQlt?=
 =?iso-8859-1?Q?8U7J0e2pxBdqNy3mhq4DjBONvyEticGxaETFWuIDuKTeQP5qhNjzIPz6pM?=
 =?iso-8859-1?Q?s3vjLzszxL62EnO+1XtNAetXcsxXRzQj9TqVZLOG3UO0Bm83mO10wunTT1?=
 =?iso-8859-1?Q?k3hG6C/yeJmB6jL3PEFlX4zYOJOlRnjkfhehtKZDqqumn3pgnW3V6Bz7rA?=
 =?iso-8859-1?Q?gzGEiIiOQsQHzR16I3KuhEaEdQy/DqRUcghG7fug47LGs8FbgPIN2ODWD/?=
 =?iso-8859-1?Q?s0fHY3vporckWtPYgR16u8v0H+/nMKN2dzFndVwRICepP/OdU7Zlqm7Fnk?=
 =?iso-8859-1?Q?yd+ShhKTh6alHo6aMDUVxJulOmiTAh6DtpgLb81VREAw6n1b2E2SVNozU8?=
 =?iso-8859-1?Q?xOg0mH5YNTC4IGiSDJ7qyJqIJ64VRGMD0iOU39znLwJxqPdnjWJfvGsJCh?=
 =?iso-8859-1?Q?SAQtzpAO9OGTVlJSOiAjXpXlj8e/oL+ycKZqczAcngaNVinLWsrBVNyGQq?=
 =?iso-8859-1?Q?YjFDXQq9swWkTXsproz56u0q0qzNdAmKskQ4vX39Syv8aWgxroribQlBKt?=
 =?iso-8859-1?Q?Wjf0wKCLtjHCpUwCzNnw6oUQgiLwIH5POFXhJo61LGi+CaThSzmYxviXKo?=
 =?iso-8859-1?Q?ws6suT3cDtgmovsnI6LtPVV82UrlyYlWvyuL8i6loLRl73DtW5GRHs0+2A?=
 =?iso-8859-1?Q?BXB6XysxXA=3D=3D?=
Content-Type: text/plain; charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: f8Ym10txMbWeZQDs82NOPI7d5jtJXpyK9Bqcb5myLYC/PxFMxL8W/4huq/OvBAn/HHgUO9OV83zw1pFmtJfHTRx2aF9fEWVclUcfJxYyFiV/s/tz0Hw3yFRon0valsC6PNRQfARviOluOkeQr5IfwWac5Gkw//JdjjbqZwhnJ6nO6QF4mMY1DWWIEzH8Pdwnc5YwzIOv97O63molcis+WxoE9+AOxEDN+1nbLV0rtIqdIzEoywSmWp+r3Q+rkPrvfOpeVvUMVerM3V+6e6amC0CkxDaZAZDDFMlfL68Vip9MOBoGRlUNKTSn7wb1XITMVxqwzLlU9i+bwyGtgcZWbQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CH0PR11MB5378.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0572ba73-e96c-4399-9377-08df510b2dda
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 07:00:56.5356 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: JMIuMej4/gNEzG8aTcvYHAz9MUE1/3MKm8CkSg6BqMwo+vECpqYbIv4KTcX5kE5o6g0UL02OHCOHqu2xB7HO7g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6507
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

On Thursday, December 3, 2026 2:07 PM, Thu, Hogander, Jouni wrote:
>On Thu, 2026-12-03 at 04:12 +0000, Lee Shawn C wrote:
>> eDP 1.5 Figure 5-8 shows the CDS period as 2 x t2.
>> Use it in the wake time calculation instead of 1 x t2.
>>=20
>> v2: Add Fixes tag
>
>This is a good catch. There is a "Period of CDS Phase" in sink ALPM config=
uration register. Have you tested if it helps to set that as 1
>(1xt2) instead of switching to 2*t2? I assume this is fixing the issue whe=
re increasing AUX Less waketime by 1 lines helps.
>
>BR,
>Jouni H=F6gander
>

Yes, I tried setting DPCD 0x116 bit 3 to 1 (1 x t2 on sink), with the wake =
time calculated using 1 x t2.
The panel still flickers on Panel Replay enter/exit.

With the wake time calculated with 2 x t2, the flicker is gone. From my poi=
nt of view, 2 x t2 adds a bit more AUX-less wake time,
but it gives better compatibility with the panel.

Best regards,
Shawn

>>=20
>> Fixes: da6a9836ac09 ("drm/i915/psr: Calculate aux less wake time")
>> Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
>> Cc: Jouni H=F6gander <jouni.hogander@intel.com>
>> Signed-off-by: Lee Shawn C <shawn.c.lee@intel.com>
>> ---
>>  drivers/gpu/drm/i915/display/intel_alpm.c | 4 ++--
>>  1 file changed, 2 insertions(+), 2 deletions(-)
>>=20
>> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c
>> b/drivers/gpu/drm/i915/display/intel_alpm.c
>> index 105006ca6be7..897b24c7fafd 100644
>> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
>> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
>> @@ -92,7 +92,7 @@ static int get_lfps_half_cycle_clocks(const struct=20
>> intel_crtc_state *crtc_state)
>>   * The tLFPS_Period, Max term is 800ns
>>   * The tSilence, Max term is 180ns
>>   * The tPHY Establishment (a.k.a. t1) term is 50us
>> - * The tCDS term is 1 or 2 times t2
>> + * The tCDS term is 2 times t2, it can be configurable
>>   * t2 =3D Number ML_PHY_LOCK * tML_PHY_LOCK
>>   * Number ML_PHY_LOCK =3D ( 7 + CEILING( 6.5us / tML_PHY_LOCK ) + 1)
>>   * Rounding up the 6.5us padding to the next ML_PHY_LOCK boundary and=20
>> @@ -111,7 +111,7 @@ static int _lnl_compute_aux_less_wake_time(const
>> struct intel_crtc_state *crtc_s
>>  	int tml_phy_lock =3D 1000 * 1000 * tps4 / crtc_state-
>> >port_clock;
>>  	int num_ml_phy_lock =3D 7 + DIV_ROUND_UP(6500, tml_phy_lock) + 1;
>>  	int t2 =3D num_ml_phy_lock * tml_phy_lock;
>> -	int tcds =3D 1 * t2;
>> +	int tcds =3D 2 * t2;
>> =20
>>  	return DIV_ROUND_UP(tphy2_p2_to_p0 +
>> get_lfps_cycle_time(crtc_state) +
>>  			    SILENCE_PERIOD_TIME + t1 + tcds, 1000);
