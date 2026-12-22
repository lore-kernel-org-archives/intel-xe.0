Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A4E3606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 00:27:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fde21Cv3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B998310EA8C;
	Tue, 22 Dec 2026 00:27:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 89C5710EA17;
 Tue, 22 Dec 2026 00:27:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797899231; x=1829435231;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=MdiB8s8dJUklIjuvwALe0Vp19jz0PEPq76F2bYKs7+Q=;
 b=fde21Cv3rzVRpDVeF7+hyPpAJvgdDKExFpmTE68v9cxO6OXDMz5CsLws
 wkNamMNQvKDeRNQb9h3KKnMaET4Q3IBiP5AX4EqUhJQm+MzwrATqWeRfZ
 YaSMPNFckzGRm3A0K6/nHE/VxaVBk4578OaA1BVDHUSz0hMesNZsuT/Wl
 ts2I80STwm6bYHV2VGerSU+woVSUKwelPVgIIxc3AC20Xz9hIzxun6+SF
 y3D2J01eMmoXYjvST39VxPALCeTvjTkI8EJRbgfYnqh5DxsZXgRAe9nBP
 FM8Mbek6Iwjj2fP3wfbawcfp8KViRe6EQar1/dnt/H0TZvlXFDhpvarX+ A==;
X-CSE-ConnectionGUID: GBLzPoDTTMWtnq1QLIlRGw==
X-CSE-MsgGUID: NFRyx5RiSnWcAxrQby/sFA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7011052"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7011052"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:27:11 -0800
X-CSE-ConnectionGUID: ks4lvgagTb6OEeIzLWAz4w==
X-CSE-MsgGUID: vqXlzSlWS6Wa+oQ08OvFug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19121031"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 16:27:11 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:27:10 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 16:27:10 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.5) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 16:27:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uWVjgFmJFq+04wnm+y4e7xmjq43YA/F94P+QsKWLy9YE9iHl43iZvsGaDlEHqC1jjqN4x5+wQMcgeA7bpvj5pzCHNhN2wWfYOxfNRNrYhRj22Q5NuC0iH8i013tJQskFaENSbDAYfmXCtQGMyqbA2Gd7p8ARAx6NGDZuhl89YAYLxmXDQVP5Z0yTMuXS/D5qbkueVKTKkRJxW4S2Q63z4uQUH7x7m5lUaUW8pdAY2BztgeD8j3U4Mz9vmxZsShvxm53Vol7yarxxyGU0Ks0ZGMzrDqRxXA3cy8UaeA4VlfmSVHQS5ZI5wfC62d+HGamwkaXd89AXM5Tpr4TjCGR/MA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=MdiB8s8dJUklIjuvwALe0Vp19jz0PEPq76F2bYKs7+Q=;
 b=MMWP/Ex4ANBV7VLTmz2oUczrrB+aOiIPO5+tdhIGkDyPGYBoeSZhL3OxfNIi9E/Ce6+Dce7cY6Zxo8Bms6GZCmBIN5ApBuZxjm1Wtmboz7XjaZzGgk19hg9Y9emmhiGjuyXpOhE3EJ2n64xV+1oxoPl3OPANWwCJLVCb/Jd3pXGuFpN9+KQ2XdpMva5adLCzacNbq0iNWqcdf/7elcUYp2VlT5l8Wxkklw5crPVjWu9RRxejPmAgOM/1V+vse+su8KhrzK2+yTC3BpXdfBmG50vN4QKqkvlXvYRdJXqZhMlR/qaoZ+Tm2+vtk3qL8MLsE5xeY8m9un/jit3FYdvGSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6676.namprd11.prod.outlook.com (2603:10b6:510:1ae::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 00:27:03 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%5]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 00:27:03 +0000
Date: Tue, 22 Dec 2026 02:26:56 +0200
From: Imre Deak <imre.deak@intel.com>
To: Jani Nikula <jani.nikula@intel.com>, Mika Kahola <mika.kahola@intel.com>, 
 Ville =?iso-8859-1?Q?Syrj=E4l=E4?= <ville.syrjala@linux.intel.com>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, Mark Brown
 <broonie@kernel.org>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: =?utf-8?B?4pyTIGk5MTUuQ0kuRnVsbDogc3Vj?=
 =?utf-8?Q?cess_for_drm=2Fi915=2Fddi=5Fmgr?= =?utf-8?Q?=3A?= Add support for
 dynamic DDI allocation (rev6)
Message-ID: <aynD0KRBaGwZoM5e@ideak-desk.lan>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <179689168140.6796.17068028208665232747@a7b790ad6564>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179689168140.6796.17068028208665232747@a7b790ad6564>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV2PEPF0004816A.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::48f) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6676:EE_
X-MS-Office365-Filtering-Correlation-Id: bde70e1d-0e8e-42b2-80a8-08df5fc24ccc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|261021135927099003|261021133027099003|261021123027099003|261009221727099003|261021121427099003|261009223327099003|261021130227099003|261009220027099003|261009221227099003|10067099003|261009223027099003|3023799007|56012099006|260925022911599003|260925021311599003|260925021911599003|261026140227099003|261022113327099003|261026130827099003|261022115727099003|261022075727099003|261102123227099003|261028144727099003|261026135527099003|261022105027099003|261026121527099003|11063799006|4143699003|5023799004|22082099003|6133799003|18002099003;
X-Microsoft-Antispam-Message-Info: 6wrAK6wqovw+JtIBhSddhZ7aojssKhA57jAs2cBvGBzPdncHPq8TBooKSXdilYS/P5aTzJskcJxEOTHP03Ls8zYW7MORfTlLHDonhYolUQ4xhN0w5fPKRKuOkco0WLf2bPI8C/JEdHdr+I+5biFs148a77kamalorWRkPhpZxaSU4gOgrIXtS8tp4xStxMCAbmY5Y1Roia4+PlpFN/sX1L6pO1frd+YmmyPhJECTH48Es7o0UGl4iULnUu+HaiDEPYu2D8V4tRFwmVgMN58LiCVmMGNTsb7tPbxyo1jHzKjQnVV2h1yWDPGvDUjGYGOzdugVj5BW6SNSBlYXDHRv32o39jIJtIKVhqPHzTiHQtwNeggKGZEl8RPu9lo6ewVCd9uYcLn0mJTxR9TFknKWrA5HktY1wMZ6v2cPsdM1lyqobRmQjhjG5Qj73GNgfC3PY+PfOX0xc3ABKc2YCVss6g+3/R2/RyaPl1P8OuE76gGUPsJwMVBQhK+rKE7w4YR68I2ResoUD5UG1aJjdSV/l1gptdvx5UfUV+5OwG9aVl8VbK8I0BExzgcR0q5J5C4xsJR7Vn21O9XDnM7mgnoa40JnHRe6vMDBbJqb6q54UrI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(261021135927099003)(261021133027099003)(261021123027099003)(261009221727099003)(261021121427099003)(261009223327099003)(261021130227099003)(261009220027099003)(261009221227099003)(10067099003)(261009223027099003)(3023799007)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261026140227099003)(261022113327099003)(261026130827099003)(261022115727099003)(261022075727099003)(261102123227099003)(261028144727099003)(261026135527099003)(261022105027099003)(261026121527099003)(11063799006)(4143699003)(5023799004)(22082099003)(6133799003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?iP+uhW3TL9rzPHIAqxnTAus+f7twAOOMEp7fIg+7kH9765VOx1IkqrKonZO7?=
 =?us-ascii?Q?HgOWDml3EuoMquB31AHdru3/WiK0XXC5Mfz9Cem0FZTIXpfWn8GMr2Dafw+/?=
 =?us-ascii?Q?qBgIOj3WBNPQj5EFlu7qxcAB2MGXdEJJIBNtSrP8SG2xYFKBqXSp8tCJChGC?=
 =?us-ascii?Q?fnDZNDK5wqkFmAGGkItc1kT7QxzE2c/LHc+OHZjmw32sS2cNii5qBhDs/ChK?=
 =?us-ascii?Q?U6JltNKHyLF3fDciQiGWbZh7yVf8TmQTdLeFmfWUuyKLvdpe72Cb1+3yWEla?=
 =?us-ascii?Q?vh5qIbpljIaFZmYnOZWcuEIzTR07fLkfYej0AnZHYCkmuDoHQ9tl7MXxCh1J?=
 =?us-ascii?Q?9+OMpn7qQUIHxbFBlmwYu76Aw34jZXjYMBGtwQJTU3L0Gotqbc++yT1ldLNp?=
 =?us-ascii?Q?ewVhLs63ssu4pfNV66uwcTJP9CfOmDvfzOuD4cziDFt8OkwfEXMCIfn1U+w2?=
 =?us-ascii?Q?IPbk7Qj2hrZBeKr9yE+jCu83LjIFAzKy6B5EFoFCJGaWGBqCjua+xDJvfesj?=
 =?us-ascii?Q?PYrsZOqX/H0JgLDPJOQScCir4nTBO67pqaVwJrGNEUL7nN2b/NslpPdQRAvk?=
 =?us-ascii?Q?Mhmw1NRjb3sXOZKpWkGhDKtvS8uweiclZ/KKSHYYDYFm4Ps7BMehN5VjHgHv?=
 =?us-ascii?Q?ElpkFmb16Zhm+edgpX9HVQ+kVWCHZ8QaQD1K9nFHCwsOYOnmazIxuigmfNGR?=
 =?us-ascii?Q?mBOVvmHH14kiObuiaiLDoUYvvWRsLnAn22AkdR5egROMMBKsap+gRlxIk5KM?=
 =?us-ascii?Q?0sfrItMdK1YCULabyZL6zdOqRpSmgodjOFnTUfNHmdJeUiTd1xL/ijLPNKFO?=
 =?us-ascii?Q?nLGSDV3eAYJAf/aWNW+4sMcyEaftSL/4Jo6omQsHH7Y7ElYbXsyb6+YFPayU?=
 =?us-ascii?Q?EKL3dlImmKLRtetFzzYRJRQZOFkj0Vsh/zW3eAVJK95Nm6grjsJEcBWljSas?=
 =?us-ascii?Q?hXFiI1Ia4URNHpDocWg2fO4gsFu+mJBjZe863vGOH1zFHQHCN8AJEScOLPPF?=
 =?us-ascii?Q?9kLPZF7JUeDs4l+cv/qggPoqYCMu8ARUNXNeEjLy7JZQF+XpxwtqGtpGwGQE?=
 =?us-ascii?Q?XkAsbgJUiPIsMXYe7aCIIHn4agkCaIB8oXnbFBf+x923cDY65E6sEzlEI8NE?=
 =?us-ascii?Q?8pTkuyMvoMJczcyAP7jEeh0h7rrKUqtEoAIZohimnDqr6TOFMws6hVeCRF5v?=
 =?us-ascii?Q?Hao++E00TY13CBbwzswGu37iZj9FFiwRg+n+8NQWhGN9GyS1s5KyBKvOKA6x?=
 =?us-ascii?Q?7aUkwGxurQmbrD/UK04vrhWytHECYRmi+JyPAcYPkCVUbwFuFhEp6pUvMaPy?=
 =?us-ascii?Q?S19ppMecb3VZKTXhj/7Z+8+Cl0EneJTJRDsqJWM5TlX+mLTpwZO4zfh+AG+v?=
 =?us-ascii?Q?edJPntrxrRMwZ/T/P2JeJ6cfP3mMHvJ/opZfhm3V7iqJs872CKkHOGYrmYCZ?=
 =?us-ascii?Q?9uOrhJlJXpt6+yXmcjiq/7qOuJ/8sP9cS35sn0Dg5m55NSVuGYPgapU2GhVA?=
 =?us-ascii?Q?y/Bv5pSaPg6loDhHcpaY7CWt9GZEk8zrLy9JYng4FihJjGQOop861ym+qLiD?=
 =?us-ascii?Q?W+d+TdVOCHI2Lv6rqwrCgev7gE28os+mPW/6cUBs7Cesc3gHxfuTQ0qoC/UM?=
 =?us-ascii?Q?gzAKfFjsGUUIb+3FGIfhTpnJZT9JWrJU3RhlZoevPYbg2rIw8VKKHoCMOW0Y?=
 =?us-ascii?Q?PywdnXSsQiH/7DNQlwd6BpVyBR0eFw3Rn9vXforQR8xJ3oE28p4lNUKAZ8ej?=
 =?us-ascii?Q?33wxi3QXWw=3D=3D?=
X-Exchange-RoutingPolicyChecked: TFQL0fsTaQcFzgNAAl2mFKeHSVJhcqYyOU79557dBDiz0ctWXtzaYomcywIfmF6/Ae8T+cZkddHArdKS9GPQW2WFMl46ed23aFSillekvgXoa4Y2oQxJH5kzv+qH94HtuMNbXxouHZGrvx8lR9gVjpLyM8SzycaWVf7tadOoZFkd9Sh4i0VdW5ei6LIah1hZf/peS8gh1edw1iPOSpNPWAL34tKp8tCSXq0ZF+g2fDTZaJiTxY2s+8jWspU1gtl02upoo1SfmuShU0OrMu7j8fDptFRAg+s7TwitmRIwQF3OiWJMHKmJCnLFJp2SJOpvVhWfUfwREcADruCe1fZEhw==
X-MS-Exchange-CrossTenant-Network-Message-Id: bde70e1d-0e8e-42b2-80a8-08df5fc24ccc
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 00:27:03.1686 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j9gbqdAP/Vq1ZPOxUHN5Mx2RvefLVFWRnIle7HC7wBPs8bpm/COZiXLsEQRyIZdEI6Uqu7uu/LtMqCASazUADw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6676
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
Reply-To: imre.deak@intel.com
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,MENTIONS_GIT_HOSTING,SPF_HELO_NONE,SPF_PASS
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 10, 2026 at 08:34:41AM +0000, Patchwork wrote:
> == Series Details ==
> 
> Series: drm/i915/ddi_mgr: Add support for dynamic DDI allocation (rev6)
> URL   : https://patchwork.freedesktop.org/series/179737/
> State : success

Thanks for the reviews and ack, patchset is pushed to drm-intel-next.

One patch conflicted with drm-next, see below, so adding also Mark in case
the resolution in drm-tip is not reused for intel-next.

While merging, I added

Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9698
Closes: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9753

to the last patch.

commit 12589bf8ec35 ("drm/xe/display: Distinguish failed system suspend recovery")

in this patchset conflicted with

commit ff03d9510426 ("drm/xe/pm: Introduce xe_device_suspend/resume()")

in drm-next while merging drm-intel-next to it. The conflict is resolved according
to the resolution at [3] (dim rebuild-tip also needs a
fixups/drm-intel-next.patch due to the silent conflict in xe_device.c).

Jani's "[PATCH v4 0/4] drm/intel: add intel-display.ko kernel module"
patchset at [1] needed to be rebased onto drm-tip. I pushed the rebased
patchset to [2] for reference.

[1]
commit 110aa378dd03389345c04a4f6128eb20098e7183
Merge: e7fc225773a2 85fe8663fe82
Author:     Imre Deak <imre.deak@intel.com>
AuthorDate: Tue Dec 22 01:43:48 2026 +0200
Commit:     Imre Deak <imre.deak@intel.com>
CommitDate: Tue Dec 22 01:43:48 2026 +0200

    Merge remote-tracking branch 'drm-intel/drm-intel-next' into drm-tip

    # Conflicts:
    #       drivers/gpu/drm/xe/xe_pm.c

diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
index d1a6ed2d1500..195c3fbdf990 100644
--- a/drivers/gpu/drm/xe/xe_device.c
+++ b/drivers/gpu/drm/xe/xe_device.c
@@ -1480,7 +1480,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
 	return 0;

 err_display:
-	xe_display_pm_resume(xe);
+	xe_display_pm_resume(xe, true);
 	xe_pxp_pm_resume(xe->pxp);
 	xe_hwmon_suspend_abort(xe);
 	return err;
@@ -1563,7 +1563,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
 		 * Try to bring up display before bailing from GT resume failure,
 		 * so we don't leave the user clueless with a blank screen.
 		 */
-		xe_display_pm_resume(xe);
+		xe_display_pm_resume(xe, false);
 		if (err)
 			return err;

diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
remerge CONFLICT (content): Merge conflict in drivers/gpu/drm/xe/xe_pm.c
index 8914d1ddbe1b..19a46f3907fa 100644
--- a/drivers/gpu/drm/xe/xe_pm.c
+++ b/drivers/gpu/drm/xe/xe_pm.c
@@ -199,43 +199,6 @@ int xe_pm_suspend(struct xe_device *xe, bool hibernate)
 	else
 		drm_dbg(&xe->drm, "Device suspended\n");

-<<<<<<< e7fc225773a2 (Merge remote-tracking branch 'drm-rust/drm-rust-next' into drm-tip)
-=======
-	xe_late_bind_wait_for_worker_completion(&xe->late_bind);
-
-	for_each_gt(gt, xe, id)
-		xe_gt_suspend_prepare(gt);
-
-	xe_display_pm_suspend(xe);
-
-	/* FIXME: Super racey... */
-	err = xe_bo_evict_all(xe);
-	if (err)
-		goto err_display;
-
-	for_each_gt(gt, xe, id) {
-		err = xe_gt_suspend(gt);
-		if (err)
-			goto err_display;
-	}
-
-	xe_irq_suspend(xe);
-
-	xe_display_pm_suspend_late(xe);
-
-	xe_i2c_pm_suspend(xe);
-
-	drm_dbg(&xe->drm, "Device suspended\n");
-	xe_pm_block_end_signalling();
-
-	return 0;
-
-err_display:
-	xe_display_pm_resume(xe, true);
-	xe_pxp_pm_resume(xe->pxp);
-err:
-	drm_dbg(&xe->drm, "Device suspend failed %d\n", err);
->>>>>>> 85fe8663fe82 (drm/i915/ddi_mgr: Enable dynamic DDI allocation at load)
 	xe_pm_block_end_signalling();
 	return err;
 }
@@ -260,55 +223,6 @@ int xe_pm_resume(struct xe_device *xe)
 	else
 		drm_dbg(&xe->drm, "Device resumed\n");

-<<<<<<< e7fc225773a2 (Merge remote-tracking branch 'drm-rust/drm-rust-next' into drm-tip)
-=======
-	xe_display_pm_resume_early(xe);
-
-	/*
-	 * This only restores pinned memory which is the memory required for the
-	 * GT(s) to resume.
-	 */
-	err = xe_bo_restore_early(xe);
-	if (err)
-		goto err;
-
-	xe_i2c_pm_resume(xe, true);
-
-	xe_sysctrl_pm_resume(xe);
-
-	xe_irq_resume(xe);
-
-	for_each_gt(gt, xe, id) {
-		err = xe_gt_resume(gt);
-		if (err)
-			break;
-	}
-
-	/*
-	 * Try to bring up display before bailing from GT resume failure,
-	 * so we don't leave the user clueless with a blank screen.
-	 */
-	xe_display_pm_resume(xe, false);
-	if (err)
-		goto err;
-
-	err = xe_bo_restore_late(xe);
-	if (err)
-		goto err;
-
-	xe_pxp_pm_resume(xe->pxp);
-
-	if (IS_VF_CCS_READY(xe))
-		xe_sriov_vf_ccs_register_context(xe);
-
-	xe_late_bind_fw_load(&xe->late_bind);
-
-	drm_dbg(&xe->drm, "Device resumed\n");
-	xe_pm_block_end_signalling();
-	return 0;
-err:
-	drm_dbg(&xe->drm, "Device resume failed %d\n", err);
->>>>>>> 85fe8663fe82 (drm/i915/ddi_mgr: Enable dynamic DDI allocation at load)
 	xe_pm_block_end_signalling();
 	return err;
 }

[2] https://lore.kernel.org/all/cover.1797528775.git.jani.nikula@intel.com
[3] https://github.com/ideak/linux/commits/display-module-rebase

> == Summary ==
> 
> CI Bug Log - changes from CI_DRM_19704_full -> Patchwork_179737v6_full
> ====================================================
> 
> Summary
> -------
> 
>   **SUCCESS**
> 
>   No regressions found.
> 
>   
> 
> Participating hosts (9 -> 8)
> ------------------------------
> 
>   Missing    (1): shard-snb 
> 
> Known issues
> ------------
> 
>   Here are the changes found in Patchwork_179737v6_full that come from known issues:
> 
> ### IGT changes ###
> 
> #### Issues hit ####
> 
>   * igt@api_intel_bb@crc32:
>     - shard-glk10:        NOTRUN -> [SKIP][1] ([i915#17576])
>    [1]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@api_intel_bb@crc32.html
> 
>   * igt@gem_ccs@ctrl-surf-copy-new-ctx:
>     - shard-glk10:        NOTRUN -> [SKIP][2] ([i915#17499]) +1 other test skip
>    [2]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gem_ccs@ctrl-surf-copy-new-ctx.html
> 
>   * igt@gem_ccs@large-ctrl-surf-copy:
>     - shard-glk:          NOTRUN -> [SKIP][3] ([i915#17499])
>    [3]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@gem_ccs@large-ctrl-surf-copy.html
> 
>   * igt@gem_ccs@suspend-resume:
>     - shard-dg2:          [PASS][4] -> [INCOMPLETE][5] ([i915#13356] / [i915#16348])
>    [4]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-8/igt@gem_ccs@suspend-resume.html
>    [5]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-5/igt@gem_ccs@suspend-resume.html
> 
>   * igt@gem_ccs@suspend-resume@xmajor-compressed-compfmt0-smem-lmem0:
>     - shard-dg2:          [PASS][6] -> [INCOMPLETE][7] ([i915#16348])
>    [6]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-8/igt@gem_ccs@suspend-resume@xmajor-compressed-compfmt0-smem-lmem0.html
>    [7]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-5/igt@gem_ccs@suspend-resume@xmajor-compressed-compfmt0-smem-lmem0.html
> 
>   * igt@gem_change_handle@invalid_handle:
>     - shard-tglu:         NOTRUN -> [SKIP][8] ([i915#17971])
>    [8]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@gem_change_handle@invalid_handle.html
> 
>   * igt@gem_change_handle@sanity:
>     - shard-rkl:          NOTRUN -> [SKIP][9] ([i915#17971])
>    [9]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@gem_change_handle@sanity.html
> 
>   * igt@gem_close_race@multigpu-basic-process:
>     - shard-tglu:         NOTRUN -> [SKIP][10] ([i915#7697])
>    [10]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@gem_close_race@multigpu-basic-process.html
> 
>   * igt@gem_compute@compute-square:
>     - shard-glk:          NOTRUN -> [SKIP][11] ([i915#17552])
>    [11]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@gem_compute@compute-square.html
> 
>   * igt@gem_ctx_sseu@invalid-sseu:
>     - shard-rkl:          NOTRUN -> [SKIP][12] ([i915#280])
>    [12]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@gem_ctx_sseu@invalid-sseu.html
> 
>   * igt@gem_exec_balancer@parallel-contexts:
>     - shard-rkl:          NOTRUN -> [SKIP][13] ([i915#4525])
>    [13]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@gem_exec_balancer@parallel-contexts.html
>     - shard-glk10:        NOTRUN -> [SKIP][14] ([i915#17547])
>    [14]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gem_exec_balancer@parallel-contexts.html
> 
>   * igt@gem_exec_params@larger-than-life-batch:
>     - shard-glk10:        NOTRUN -> [SKIP][15] ([i915#16871])
>    [15]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gem_exec_params@larger-than-life-batch.html
> 
>   * igt@gem_exec_reloc@basic-cpu-gtt:
>     - shard-rkl:          NOTRUN -> [SKIP][16] ([i915#3281]) +6 other tests skip
>    [16]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@gem_exec_reloc@basic-cpu-gtt.html
> 
>   * igt@gem_exec_reloc@basic-write-cpu:
>     - shard-dg2:          NOTRUN -> [SKIP][17] ([i915#3281]) +1 other test skip
>    [17]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-4/igt@gem_exec_reloc@basic-write-cpu.html
> 
>   * igt@gem_lmem_swapping@parallel-random-verify-ccs:
>     - shard-rkl:          NOTRUN -> [SKIP][18] ([i915#4613]) +1 other test skip
>    [18]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gem_lmem_swapping@parallel-random-verify-ccs.html
>     - shard-glk:          NOTRUN -> [SKIP][19] ([i915#17503] / [i915#4613])
>    [19]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@gem_lmem_swapping@parallel-random-verify-ccs.html
> 
>   * igt@gem_lmem_swapping@random-engines:
>     - shard-tglu:         NOTRUN -> [SKIP][20] ([i915#4613]) +2 other tests skip
>    [20]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@gem_lmem_swapping@random-engines.html
> 
>   * igt@gem_media_vme:
>     - shard-rkl:          NOTRUN -> [SKIP][21] ([i915#284])
>    [21]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@gem_media_vme.html
>     - shard-glk10:        NOTRUN -> [SKIP][22] ([i915#17543])
>    [22]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gem_media_vme.html
> 
>   * igt@gem_mmap_gtt@basic-write:
>     - shard-dg2:          NOTRUN -> [SKIP][23] ([i915#4077]) +1 other test skip
>    [23]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@gem_mmap_gtt@basic-write.html
> 
>   * igt@gem_partial_pwrite_pread@reads-uncached:
>     - shard-rkl:          NOTRUN -> [SKIP][24] ([i915#3282]) +2 other tests skip
>    [24]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gem_partial_pwrite_pread@reads-uncached.html
> 
>   * igt@gem_partial_pwrite_pread@write-uncached:
>     - shard-dg2:          NOTRUN -> [SKIP][25] ([i915#3282])
>    [25]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@gem_partial_pwrite_pread@write-uncached.html
> 
>   * igt@gem_pwrite@basic-exhaustion:
>     - shard-glk10:        NOTRUN -> [WARN][26] ([i915#14702] / [i915#2658])
>    [26]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gem_pwrite@basic-exhaustion.html
> 
>   * igt@gem_pxp@protected-encrypted-src-copy-not-readible:
>     - shard-glk10:        NOTRUN -> [SKIP][27] ([i915#17521])
>    [27]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gem_pxp@protected-encrypted-src-copy-not-readible.html
> 
>   * igt@gem_pxp@verify-pxp-key-change-after-suspend-resume:
>     - shard-glk:          NOTRUN -> [SKIP][28] ([i915#17521]) +2 other tests skip
>    [28]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@gem_pxp@verify-pxp-key-change-after-suspend-resume.html
> 
>   * igt@gem_render_copy@y-tiled-mc-ccs-to-vebox-yf-tiled:
>     - shard-glk:          NOTRUN -> [SKIP][29] ([i915#17492]) +1 other test skip
>    [29]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@gem_render_copy@y-tiled-mc-ccs-to-vebox-yf-tiled.html
> 
>   * igt@gem_render_copy@yf-tiled-mc-ccs-to-vebox-yf-tiled:
>     - shard-glk10:        NOTRUN -> [SKIP][30] ([i915#17492])
>    [30]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gem_render_copy@yf-tiled-mc-ccs-to-vebox-yf-tiled.html
> 
>   * igt@gem_render_copy@yf-tiled-to-vebox-x-tiled:
>     - shard-dg2:          NOTRUN -> [SKIP][31] ([i915#5190] / [i915#8428])
>    [31]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@gem_render_copy@yf-tiled-to-vebox-x-tiled.html
> 
>   * igt@gem_softpin@evict-snoop:
>     - shard-rkl:          NOTRUN -> [SKIP][32] ([i915#17430])
>    [32]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@gem_softpin@evict-snoop.html
>     - shard-glk10:        NOTRUN -> [SKIP][33] ([i915#17551])
>    [33]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gem_softpin@evict-snoop.html
> 
>   * igt@gem_softpin@noreloc-s3:
>     - shard-rkl:          [PASS][34] -> [INCOMPLETE][35] ([i915#13809] / [i915#16226])
>    [34]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@gem_softpin@noreloc-s3.html
>    [35]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@gem_softpin@noreloc-s3.html
> 
>   * igt@gem_tiled_pread_basic@basic:
>     - shard-rkl:          NOTRUN -> [SKIP][36] ([i915#15656])
>    [36]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@gem_tiled_pread_basic@basic.html
> 
>   * igt@gem_userptr_blits@access-control:
>     - shard-glk10:        NOTRUN -> [SKIP][37] ([i915#17507]) +1 other test skip
>    [37]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gem_userptr_blits@access-control.html
> 
>   * igt@gem_userptr_blits@coherency-sync:
>     - shard-glk:          NOTRUN -> [SKIP][38] ([i915#16871])
>    [38]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@gem_userptr_blits@coherency-sync.html
> 
>   * igt@gem_userptr_blits@invalid-mmap-offset-unsync:
>     - shard-glk:          NOTRUN -> [SKIP][39] ([i915#17507]) +1 other test skip
>    [39]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@gem_userptr_blits@invalid-mmap-offset-unsync.html
> 
>   * igt@gem_userptr_blits@readonly-pwrite-unsync:
>     - shard-rkl:          NOTRUN -> [SKIP][40] ([i915#3297]) +1 other test skip
>    [40]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@gem_userptr_blits@readonly-pwrite-unsync.html
> 
>   * igt@gem_workarounds@suspend-resume-fd:
>     - shard-rkl:          [PASS][41] -> [INCOMPLETE][42] ([i915#13356] / [i915#17880])
>    [41]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@gem_workarounds@suspend-resume-fd.html
>    [42]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-3/igt@gem_workarounds@suspend-resume-fd.html
> 
>   * igt@gen3_render_mixed_blits:
>     - shard-glk:          NOTRUN -> [SKIP][43] ([i915#17532])
>    [43]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@gen3_render_mixed_blits.html
>     - shard-rkl:          NOTRUN -> [SKIP][44] ([i915#17455]) +1 other test skip
>    [44]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gen3_render_mixed_blits.html
> 
>   * igt@gen7_exec_parse@cmd-crossing-page:
>     - shard-glk10:        NOTRUN -> [SKIP][45] ([i915#17505])
>    [45]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@gen7_exec_parse@cmd-crossing-page.html
> 
>   * igt@gen7_exec_parse@oacontrol-tracking:
>     - shard-tglu:         NOTRUN -> [SKIP][46] ([i915#17455]) +2 other tests skip
>    [46]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@gen7_exec_parse@oacontrol-tracking.html
> 
>   * igt@gen9_exec_parse@bb-large:
>     - shard-dg2:          NOTRUN -> [SKIP][47] ([i915#2856])
>    [47]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@gen9_exec_parse@bb-large.html
> 
>   * igt@gen9_exec_parse@bb-oversize:
>     - shard-tglu:         NOTRUN -> [SKIP][48] ([i915#2527] / [i915#2856]) +2 other tests skip
>    [48]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@gen9_exec_parse@bb-oversize.html
> 
>   * igt@gen9_exec_parse@bb-start-far:
>     - shard-rkl:          NOTRUN -> [SKIP][49] ([i915#2527]) +3 other tests skip
>    [49]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gen9_exec_parse@bb-start-far.html
> 
>   * igt@i915_hangman@engine-engine-error@bcs0:
>     - shard-glk:          NOTRUN -> [SKIP][50] ([i915#17580])
>    [50]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@i915_hangman@engine-engine-error@bcs0.html
> 
>   * igt@i915_pm_freq_api@freq-basic-api:
>     - shard-tglu:         NOTRUN -> [SKIP][51] ([i915#8399])
>    [51]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@i915_pm_freq_api@freq-basic-api.html
> 
>   * igt@i915_pm_freq_api@freq-reset-multiple:
>     - shard-glk10:        NOTRUN -> [SKIP][52] ([i915#17526])
>    [52]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@i915_pm_freq_api@freq-reset-multiple.html
> 
>   * igt@i915_pm_freq_mult@media-freq@gt0:
>     - shard-tglu:         NOTRUN -> [SKIP][53] ([i915#6590]) +1 other test skip
>    [53]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@i915_pm_freq_mult@media-freq@gt0.html
> 
>   * igt@i915_pm_rpm@gem-execbuf-stress-pc8:
>     - shard-rkl:          NOTRUN -> [SKIP][54] ([i915#17706])
>    [54]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@i915_pm_rpm@gem-execbuf-stress-pc8.html
>     - shard-glk10:        NOTRUN -> [SKIP][55] ([i915#17706])
>    [55]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@i915_pm_rpm@gem-execbuf-stress-pc8.html
> 
>   * igt@i915_pm_rpm@system-suspend-execbuf:
>     - shard-glk:          NOTRUN -> [INCOMPLETE][56] ([i915#13356] / [i915#15172])
>    [56]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@i915_pm_rpm@system-suspend-execbuf.html
> 
>   * igt@i915_pm_sseu@full-enable:
>     - shard-rkl:          NOTRUN -> [SKIP][57] ([i915#4387])
>    [57]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@i915_pm_sseu@full-enable.html
> 
>   * igt@i915_query@hwconfig_table:
>     - shard-rkl:          NOTRUN -> [SKIP][58] ([i915#6245])
>    [58]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@i915_query@hwconfig_table.html
> 
>   * igt@i915_selftest@mock:
>     - shard-tglu:         [PASS][59] -> [ABORT][60] ([i915#17076]) +1 other test abort
>    [59]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-tglu-4/igt@i915_selftest@mock.html
>    [60]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-3/igt@i915_selftest@mock.html
> 
>   * igt@i915_suspend@fence-restore-untiled:
>     - shard-rkl:          [PASS][61] -> [INCOMPLETE][62] ([i915#4817])
>    [61]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-5/igt@i915_suspend@fence-restore-untiled.html
>    [62]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@i915_suspend@fence-restore-untiled.html
> 
>   * igt@i915_suspend@sysfs-reader:
>     - shard-glk:          NOTRUN -> [INCOMPLETE][63] ([i915#13356] / [i915#16182] / [i915#4817])
>    [63]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@i915_suspend@sysfs-reader.html
> 
>   * igt@kms_addfb_basic@invalid-smem-bo-on-discrete:
>     - shard-tglu:         NOTRUN -> [SKIP][64] ([i915#12454] / [i915#12712])
>    [64]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_addfb_basic@invalid-smem-bo-on-discrete.html
> 
>   * igt@kms_async_flips@alternate-sync-async-flip:
>     - shard-dg1:          [PASS][65] -> [FAIL][66] ([i915#14888]) +1 other test fail
>    [65]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg1-14/igt@kms_async_flips@alternate-sync-async-flip.html
>    [66]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg1-14/igt@kms_async_flips@alternate-sync-async-flip.html
> 
>   * igt@kms_async_flips@async-flip-suspend-resume@pipe-a-hdmi-a-2:
>     - shard-rkl:          [PASS][67] -> [INCOMPLETE][68] ([i915#12761])
>    [67]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-3/igt@kms_async_flips@async-flip-suspend-resume@pipe-a-hdmi-a-2.html
>    [68]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_async_flips@async-flip-suspend-resume@pipe-a-hdmi-a-2.html
> 
>   * igt@kms_atomic_transition@plane-all-modeset-transition-fencing-internal-panels:
>     - shard-rkl:          NOTRUN -> [SKIP][69] ([i915#1769] / [i915#3555])
>    [69]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_atomic_transition@plane-all-modeset-transition-fencing-internal-panels.html
> 
>   * igt@kms_big_fb@4-tiled-16bpp-rotate-90:
>     - shard-glk11:        NOTRUN -> [SKIP][70] ([i915#17478])
>    [70]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_big_fb@4-tiled-16bpp-rotate-90.html
> 
>   * igt@kms_big_fb@4-tiled-32bpp-rotate-90:
>     - shard-glk:          NOTRUN -> [SKIP][71] ([i915#17478]) +2 other tests skip
>    [71]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_big_fb@4-tiled-32bpp-rotate-90.html
> 
>   * igt@kms_big_fb@4-tiled-64bpp-rotate-0:
>     - shard-rkl:          NOTRUN -> [SKIP][72] ([i915#4538] / [i915#5286]) +2 other tests skip
>    [72]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_big_fb@4-tiled-64bpp-rotate-0.html
>     - shard-glk10:        NOTRUN -> [SKIP][73] ([i915#17478]) +1 other test skip
>    [73]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_big_fb@4-tiled-64bpp-rotate-0.html
> 
>   * igt@kms_big_fb@4-tiled-8bpp-rotate-270:
>     - shard-dg2:          NOTRUN -> [SKIP][74] ([i915#17431])
>    [74]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_big_fb@4-tiled-8bpp-rotate-270.html
> 
>   * igt@kms_big_fb@4-tiled-addfb-size-offset-overflow:
>     - shard-glk10:        NOTRUN -> [SKIP][75] ([i915#17557])
>    [75]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_big_fb@4-tiled-addfb-size-offset-overflow.html
> 
>   * igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip:
>     - shard-tglu:         NOTRUN -> [SKIP][76] ([i915#17432] / [i915#5286]) +2 other tests skip
>    [76]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip.html
> 
>   * igt@kms_big_fb@linear-32bpp-rotate-90:
>     - shard-tglu:         NOTRUN -> [SKIP][77] ([i915#17431])
>    [77]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_big_fb@linear-32bpp-rotate-90.html
> 
>   * igt@kms_big_fb@linear-8bpp-rotate-90:
>     - shard-rkl:          NOTRUN -> [SKIP][78] ([i915#17431] / [i915#3638])
>    [78]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_big_fb@linear-8bpp-rotate-90.html
> 
>   * igt@kms_big_fb@x-tiled-max-hw-stride-64bpp-rotate-180-hflip-async-flip:
>     - shard-glk10:        NOTRUN -> [SKIP][79] ([i915#17500]) +1 other test skip
>    [79]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_big_fb@x-tiled-max-hw-stride-64bpp-rotate-180-hflip-async-flip.html
> 
>   * igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip:
>     - shard-glk:          NOTRUN -> [SKIP][80] ([i915#17500]) +1 other test skip
>    [80]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html
> 
>   * igt@kms_big_fb@yf-tiled-addfb-size-offset-overflow:
>     - shard-rkl:          NOTRUN -> [SKIP][81] ([i915#17432])
>    [81]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_big_fb@yf-tiled-addfb-size-offset-overflow.html
> 
>   * igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0:
>     - shard-tglu:         NOTRUN -> [SKIP][82] ([i915#17432]) +1 other test skip
>    [82]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0.html
> 
>   * igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip:
>     - shard-glk11:        NOTRUN -> [SKIP][83] ([i915#17500]) +1 other test skip
>    [83]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0-hflip-async-flip.html
> 
>   * igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0:
>     - shard-dg2:          NOTRUN -> [SKIP][84] ([i915#4538] / [i915#5190]) +1 other test skip
>    [84]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0.html
> 
>   * igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-180-hflip:
>     - shard-rkl:          NOTRUN -> [SKIP][85] ([i915#4538]) +2 other tests skip
>    [85]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-180-hflip.html
> 
>   * igt@kms_busy@extended-modeset-hang-newfb-with-reset:
>     - shard-tglu:         NOTRUN -> [DMESG-WARN][86] ([i915#13363])
>    [86]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_busy@extended-modeset-hang-newfb-with-reset.html
> 
>   * igt@kms_busy@extended-modeset-hang-newfb-with-reset@pipe-a:
>     - shard-tglu:         NOTRUN -> [DMESG-WARN][87] ([i915#17147])
>    [87]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_busy@extended-modeset-hang-newfb-with-reset@pipe-a.html
> 
>   * igt@kms_ccs@bad-rotation-90-4-tiled-lnl-ccs:
>     - shard-tglu:         NOTRUN -> [SKIP][88] ([i915#12313])
>    [88]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_ccs@bad-rotation-90-4-tiled-lnl-ccs.html
> 
>   * igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs@pipe-c-dp-2:
>     - shard-dg2:          NOTRUN -> [SKIP][89] ([i915#10307] / [i915#6095]) +140 other tests skip
>    [89]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-11/igt@kms_ccs@bad-rotation-90-4-tiled-mtl-rc-ccs@pipe-c-dp-2.html
> 
>   * igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-rc-ccs:
>     - shard-glk10:        NOTRUN -> [SKIP][90] ([i915#17490] / [i915#17491]) +7 other tests skip
>    [90]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-rc-ccs.html
> 
>   * igt@kms_ccs@crc-primary-rotation-180-4-tiled-bmg-ccs:
>     - shard-dg2:          NOTRUN -> [SKIP][91] ([i915#12313])
>    [91]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_ccs@crc-primary-rotation-180-4-tiled-bmg-ccs.html
> 
>   * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-mc-ccs@pipe-d-hdmi-a-1:
>     - shard-dg2:          NOTRUN -> [SKIP][92] ([i915#10307] / [i915#10434] / [i915#6095]) +2 other tests skip
>    [92]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-4/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-mc-ccs@pipe-d-hdmi-a-1.html
> 
>   * igt@kms_ccs@crc-primary-rotation-180-y-tiled-gen12-mc-ccs@pipe-b-hdmi-a-2:
>     - shard-rkl:          NOTRUN -> [SKIP][93] ([i915#14544] / [i915#6095]) +3 other tests skip
>    [93]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_ccs@crc-primary-rotation-180-y-tiled-gen12-mc-ccs@pipe-b-hdmi-a-2.html
> 
>   * igt@kms_ccs@crc-primary-rotation-180-y-tiled-gen12-mc-ccs@pipe-c-hdmi-a-2:
>     - shard-rkl:          NOTRUN -> [SKIP][94] ([i915#14098] / [i915#14544] / [i915#6095]) +1 other test skip
>    [94]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_ccs@crc-primary-rotation-180-y-tiled-gen12-mc-ccs@pipe-c-hdmi-a-2.html
> 
>   * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-b-hdmi-a-3:
>     - shard-dg2:          NOTRUN -> [SKIP][95] ([i915#6095]) +11 other tests skip
>    [95]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-8/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-b-hdmi-a-3.html
> 
>   * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2:
>     - shard-glk:          NOTRUN -> [SKIP][96] ([i915#17490] / [i915#17491]) +13 other tests skip
>    [96]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-mc-ccs@pipe-c-hdmi-a-2.html
> 
>   * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc@pipe-c-hdmi-a-1:
>     - shard-dg1:          NOTRUN -> [SKIP][97] ([i915#6095]) +159 other tests skip
>    [97]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg1-15/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc@pipe-c-hdmi-a-1.html
> 
>   * igt@kms_ccs@crc-primary-suspend-y-tiled-ccs@pipe-a-hdmi-a-2:
>     - shard-glk:          NOTRUN -> [INCOMPLETE][98] ([i915#13356] / [i915#15582])
>    [98]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk2/igt@kms_ccs@crc-primary-suspend-y-tiled-ccs@pipe-a-hdmi-a-2.html
> 
>   * igt@kms_ccs@crc-primary-suspend-yf-tiled-ccs@pipe-a-hdmi-a-1:
>     - shard-glk11:        NOTRUN -> [INCOMPLETE][99] ([i915#13356] / [i915#15582]) +1 other test incomplete
>    [99]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_ccs@crc-primary-suspend-yf-tiled-ccs@pipe-a-hdmi-a-1.html
> 
>   * igt@kms_ccs@crc-primary-suspend-yf-tiled-ccs@pipe-c-hdmi-a-2:
>     - shard-rkl:          NOTRUN -> [SKIP][100] ([i915#14098] / [i915#6095]) +42 other tests skip
>    [100]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-3/igt@kms_ccs@crc-primary-suspend-yf-tiled-ccs@pipe-c-hdmi-a-2.html
> 
>   * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-bmg-ccs:
>     - shard-glk:          NOTRUN -> [SKIP][101] ([i915#17525])
>    [101]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-bmg-ccs.html
> 
>   * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-dg2-rc-ccs-cc@pipe-a-hdmi-a-2:
>     - shard-glk10:        NOTRUN -> [SKIP][102] ([i915#17491]) +21 other tests skip
>    [102]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-dg2-rc-ccs-cc@pipe-a-hdmi-a-2.html
> 
>   * igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs@pipe-b-hdmi-a-1:
>     - shard-tglu:         NOTRUN -> [SKIP][103] ([i915#6095]) +29 other tests skip
>    [103]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_ccs@crc-sprite-planes-basic-y-tiled-ccs@pipe-b-hdmi-a-1.html
> 
>   * igt@kms_ccs@missing-ccs-buffer-y-tiled-gen12-mc-ccs@pipe-c-hdmi-a-1:
>     - shard-glk:          NOTRUN -> [SKIP][104] ([i915#17491]) +36 other tests skip
>    [104]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_ccs@missing-ccs-buffer-y-tiled-gen12-mc-ccs@pipe-c-hdmi-a-1.html
> 
>   * igt@kms_ccs@random-ccs-data-4-tiled-lnl-ccs:
>     - shard-glk10:        NOTRUN -> [SKIP][105] ([i915#17525])
>    [105]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_ccs@random-ccs-data-4-tiled-lnl-ccs.html
>     - shard-rkl:          NOTRUN -> [SKIP][106] ([i915#12313])
>    [106]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_ccs@random-ccs-data-4-tiled-lnl-ccs.html
> 
>   * igt@kms_ccs@random-ccs-data-y-tiled-ccs@pipe-b-hdmi-a-1:
>     - shard-rkl:          NOTRUN -> [SKIP][107] ([i915#6095]) +69 other tests skip
>    [107]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-5/igt@kms_ccs@random-ccs-data-y-tiled-ccs@pipe-b-hdmi-a-1.html
> 
>   * igt@kms_cdclk@mode-rejected-max-dotclock:
>     - shard-glk:          NOTRUN -> [SKIP][108] ([i915#17550])
>    [108]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_cdclk@mode-rejected-max-dotclock.html
>     - shard-rkl:          NOTRUN -> [SKIP][109] ([i915#17099])
>    [109]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_cdclk@mode-rejected-max-dotclock.html
> 
>   * igt@kms_cdclk@mode-transition:
>     - shard-tglu:         NOTRUN -> [SKIP][110] ([i915#3742])
>    [110]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_cdclk@mode-transition.html
> 
>   * igt@kms_cdclk@mode-transition@pipe-d-hdmi-a-3:
>     - shard-dg2:          NOTRUN -> [SKIP][111] ([i915#13781]) +7 other tests skip
>    [111]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-7/igt@kms_cdclk@mode-transition@pipe-d-hdmi-a-3.html
> 
>   * igt@kms_chamelium_audio@dp-audio:
>     - shard-glk11:        NOTRUN -> [SKIP][112] ([i915#17483]) +1 other test skip
>    [112]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_chamelium_audio@dp-audio.html
> 
>   * igt@kms_chamelium_color@ctm-0-50:
>     - shard-tglu:         NOTRUN -> [SKIP][113] ([i915#17427])
>    [113]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_chamelium_color@ctm-0-50.html
> 
>   * igt@kms_chamelium_color@ctm-0-75:
>     - shard-glk:          NOTRUN -> [SKIP][114] ([i915#17489])
>    [114]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_chamelium_color@ctm-0-75.html
> 
>   * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020-lut1d:
>     - shard-rkl:          NOTRUN -> [SKIP][115] ([i915#17427]) +1 other test skip
>    [115]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt2020-lut1d.html
> 
>   * igt@kms_chamelium_color_pipeline@plane-lut1d:
>     - shard-glk:          NOTRUN -> [SKIP][116] ([i915#17497]) +2 other tests skip
>    [116]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_chamelium_color_pipeline@plane-lut1d.html
>     - shard-rkl:          NOTRUN -> [SKIP][117] ([i915#16471] / [i915#17427]) +1 other test skip
>    [117]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_chamelium_color_pipeline@plane-lut1d.html
> 
>   * igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4:
>     - shard-glk10:        NOTRUN -> [SKIP][118] ([i915#17497])
>    [118]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_chamelium_color_pipeline@plane-lut1d-ctm3x4.html
> 
>   * igt@kms_chamelium_color_pipeline@plane-lut3d-green-only:
>     - shard-tglu:         NOTRUN -> [SKIP][119] ([i915#16471] / [i915#17427]) +1 other test skip
>    [119]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_chamelium_color_pipeline@plane-lut3d-green-only.html
> 
>   * igt@kms_chamelium_edid@dp-mode-timings:
>     - shard-dg2:          NOTRUN -> [SKIP][120] ([i915#11151] / [i915#7828]) +2 other tests skip
>    [120]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_chamelium_edid@dp-mode-timings.html
> 
>   * igt@kms_chamelium_frames@dp-crc-single:
>     - shard-glk:          NOTRUN -> [SKIP][121] ([i915#17483]) +2 other tests skip
>    [121]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_chamelium_frames@dp-crc-single.html
> 
>   * igt@kms_chamelium_frames@hdmi-frame-dump:
>     - shard-rkl:          NOTRUN -> [SKIP][122] ([i915#11151] / [i915#7828]) +1 other test skip
>    [122]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_chamelium_frames@hdmi-frame-dump.html
> 
>   * igt@kms_chamelium_hpd@dp-hpd-storm-disable:
>     - shard-tglu:         NOTRUN -> [SKIP][123] ([i915#11151] / [i915#7828]) +4 other tests skip
>    [123]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_chamelium_hpd@dp-hpd-storm-disable.html
> 
>   * igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot:
>     - shard-rkl:          NOTRUN -> [SKIP][124] ([i915#11151]) +1 other test skip
>    [124]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot.html
> 
>   * igt@kms_chamelium_hpd@vga-hpd-after-suspend:
>     - shard-glk10:        NOTRUN -> [SKIP][125] ([i915#17483]) +3 other tests skip
>    [125]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_chamelium_hpd@vga-hpd-after-suspend.html
> 
>   * igt@kms_color@background-color@pipe-a-background-color:
>     - shard-glk:          NOTRUN -> [FAIL][126] ([i915#17133]) +3 other tests fail
>    [126]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk3/igt@kms_color@background-color@pipe-a-background-color.html
> 
>   * igt@kms_color_pipeline@plane-ctm3x4@pipe-b-plane-3:
>     - shard-tglu:         NOTRUN -> [SKIP][127] ([i915#16990]) +15 other tests skip
>    [127]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_color_pipeline@plane-ctm3x4@pipe-b-plane-3.html
> 
>   * igt@kms_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601:
>     - shard-glk10:        NOTRUN -> [SKIP][128] ([i915#17510])
>    [128]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601.html
> 
>   * igt@kms_color_pipeline@plane-lut1d-ctm3x4@pipe-d-plane-3:
>     - shard-dg2:          NOTRUN -> [SKIP][129] ([i915#16990]) +15 other tests skip
>    [129]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_color_pipeline@plane-lut1d-ctm3x4@pipe-d-plane-3.html
> 
>   * igt@kms_content_protection@atomic:
>     - shard-rkl:          NOTRUN -> [SKIP][130] ([i915#15865])
>    [130]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_content_protection@atomic.html
> 
>   * igt@kms_content_protection@dp-mst-lic-type-0:
>     - shard-glk10:        NOTRUN -> [SKIP][131] ([i915#17502])
>    [131]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_content_protection@dp-mst-lic-type-0.html
>     - shard-rkl:          NOTRUN -> [SKIP][132] ([i915#15330] / [i915#3116])
>    [132]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_content_protection@dp-mst-lic-type-0.html
> 
>   * igt@kms_content_protection@dp-mst-type-1:
>     - shard-tglu:         NOTRUN -> [SKIP][133] ([i915#15330] / [i915#3116] / [i915#3299])
>    [133]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_content_protection@dp-mst-type-1.html
> 
>   * igt@kms_content_protection@legacy-hdcp14:
>     - shard-tglu:         NOTRUN -> [SKIP][134] ([i915#15865])
>    [134]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_content_protection@legacy-hdcp14.html
> 
>   * igt@kms_content_protection@lic-type-0@pipe-a-dp-2:
>     - shard-dg2:          NOTRUN -> [FAIL][135] ([i915#15539]) +2 other tests fail
>    [135]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-11/igt@kms_content_protection@lic-type-0@pipe-a-dp-2.html
> 
>   * igt@kms_content_protection@suspend-resume:
>     - shard-glk:          NOTRUN -> [SKIP][136] ([i915#17508]) +1 other test skip
>    [136]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_content_protection@suspend-resume.html
> 
>   * igt@kms_cursor_crc@cursor-onscreen-32x10:
>     - shard-glk10:        NOTRUN -> [SKIP][137] ([i915#17504])
>    [137]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_cursor_crc@cursor-onscreen-32x10.html
>     - shard-rkl:          NOTRUN -> [SKIP][138] ([i915#3555])
>    [138]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_cursor_crc@cursor-onscreen-32x10.html
> 
>   * igt@kms_cursor_crc@cursor-random-256x85@pipe-c-hdmi-a-2:
>     - shard-rkl:          NOTRUN -> [FAIL][139] ([i915#13566]) +3 other tests fail
>    [139]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_cursor_crc@cursor-random-256x85@pipe-c-hdmi-a-2.html
> 
>   * igt@kms_cursor_crc@cursor-random-512x170:
>     - shard-glk:          NOTRUN -> [SKIP][140] ([i915#17533]) +1 other test skip
>    [140]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_cursor_crc@cursor-random-512x170.html
> 
>   * igt@kms_cursor_crc@cursor-rapid-movement-512x170:
>     - shard-rkl:          NOTRUN -> [SKIP][141] ([i915#13049]) +1 other test skip
>    [141]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_cursor_crc@cursor-rapid-movement-512x170.html
> 
>   * igt@kms_cursor_crc@cursor-sliding-256x85:
>     - shard-rkl:          [PASS][142] -> [FAIL][143] ([i915#13566])
>    [142]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-5/igt@kms_cursor_crc@cursor-sliding-256x85.html
>    [143]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_cursor_crc@cursor-sliding-256x85.html
> 
>   * igt@kms_cursor_crc@cursor-sliding-32x32:
>     - shard-tglu:         NOTRUN -> [SKIP][144] ([i915#3555]) +1 other test skip
>    [144]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_cursor_crc@cursor-sliding-32x32.html
> 
>   * igt@kms_cursor_crc@cursor-suspend:
>     - shard-glk:          NOTRUN -> [INCOMPLETE][145] ([i915#12358] / [i915#13356] / [i915#14152] / [i915#7882])
>    [145]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk3/igt@kms_cursor_crc@cursor-suspend.html
> 
>   * igt@kms_cursor_crc@cursor-suspend@pipe-a-hdmi-a-1:
>     - shard-glk:          NOTRUN -> [INCOMPLETE][146] ([i915#12358] / [i915#13356] / [i915#14152])
>    [146]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk3/igt@kms_cursor_crc@cursor-suspend@pipe-a-hdmi-a-1.html
> 
>   * igt@kms_cursor_legacy@basic-busy-flip-before-cursor-legacy:
>     - shard-tglu:         NOTRUN -> [SKIP][147] ([i915#4103])
>    [147]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-legacy.html
> 
>   * igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size:
>     - shard-dg1:          NOTRUN -> [SKIP][148] ([i915#4103])
>    [148]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg1-14/igt@kms_cursor_legacy@basic-busy-flip-before-cursor-varying-size.html
> 
>   * igt@kms_cursor_legacy@cursora-vs-flipb-legacy:
>     - shard-tglu:         NOTRUN -> [SKIP][149] ([i915#17428] / [i915#17454]) +4 other tests skip
>    [149]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_cursor_legacy@cursora-vs-flipb-legacy.html
> 
>   * igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions-varying-size:
>     - shard-dg2:          NOTRUN -> [SKIP][150] ([i915#13046] / [i915#17454] / [i915#5354])
>    [150]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions-varying-size.html
> 
>   * igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size:
>     - shard-glk:          NOTRUN -> [SKIP][151] ([i915#17457])
>    [151]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size.html
> 
>   * igt@kms_dither@fb-8bpc-vs-panel-6bpc:
>     - shard-tglu:         NOTRUN -> [SKIP][152] ([i915#1769] / [i915#3555] / [i915#3804])
>    [152]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_dither@fb-8bpc-vs-panel-6bpc.html
> 
>   * igt@kms_dither@fb-8bpc-vs-panel-6bpc@pipe-a-hdmi-a-1:
>     - shard-tglu:         NOTRUN -> [SKIP][153] ([i915#3804])
>    [153]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_dither@fb-8bpc-vs-panel-6bpc@pipe-a-hdmi-a-1.html
> 
>   * igt@kms_dp_aux_dev@basic:
>     - shard-rkl:          NOTRUN -> [SKIP][154] ([i915#1257])
>    [154]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_dp_aux_dev@basic.html
>     - shard-glk10:        NOTRUN -> [SKIP][155] ([i915#17538])
>    [155]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_dp_aux_dev@basic.html
> 
>   * igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train:
>     - shard-dg1:          NOTRUN -> [SKIP][156] ([i915#17291])
>    [156]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg1-14/igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train.html
> 
>   * igt@kms_dp_link_training@non-uhbr-sst:
>     - shard-tglu:         NOTRUN -> [SKIP][157] ([i915#17288])
>    [157]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_dp_link_training@non-uhbr-sst.html
> 
>   * igt@kms_dp_link_training@uhbr-mst-direct-train:
>     - shard-tglu:         NOTRUN -> [SKIP][158] ([i915#17285])
>    [158]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_dp_link_training@uhbr-mst-direct-train.html
> 
>   * igt@kms_dp_linktrain_fallback@dp-fallback:
>     - shard-tglu:         NOTRUN -> [SKIP][159] ([i915#16867])
>    [159]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_dp_linktrain_fallback@dp-fallback.html
> 
>   * igt@kms_dsc@dsc-basic-ultrajoiner:
>     - shard-rkl:          NOTRUN -> [SKIP][160] ([i915#16361]) +2 other tests skip
>    [160]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_dsc@dsc-basic-ultrajoiner.html
>     - shard-glk10:        NOTRUN -> [SKIP][161] ([i915#17458]) +1 other test skip
>    [161]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_dsc@dsc-basic-ultrajoiner.html
> 
>   * igt@kms_dsc@dsc-fractional-bpp:
>     - shard-glk11:        NOTRUN -> [SKIP][162] ([i915#17458])
>    [162]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_dsc@dsc-fractional-bpp.html
> 
>   * igt@kms_dsc@dsc-fractional-bpp-with-bpc:
>     - shard-dg2:          NOTRUN -> [SKIP][163] ([i915#16361])
>    [163]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_dsc@dsc-fractional-bpp-with-bpc.html
> 
>   * igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner:
>     - shard-glk:          NOTRUN -> [SKIP][164] ([i915#17458]) +1 other test skip
>    [164]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner.html
> 
>   * igt@kms_dsc@dsc-with-output-formats-bigjoiner:
>     - shard-tglu:         NOTRUN -> [SKIP][165] ([i915#16361])
>    [165]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_dsc@dsc-with-output-formats-bigjoiner.html
> 
>   * igt@kms_feature_discovery@display-3x:
>     - shard-tglu:         NOTRUN -> [SKIP][166] ([i915#16081])
>    [166]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_feature_discovery@display-3x.html
> 
>   * igt@kms_feature_discovery@display-4x:
>     - shard-rkl:          NOTRUN -> [SKIP][167] ([i915#16081])
>    [167]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_feature_discovery@display-4x.html
> 
>   * igt@kms_feature_discovery@hdr:
>     - shard-dg2:          [PASS][168] -> [SKIP][169] ([i915#16600])
>    [168]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-11/igt@kms_feature_discovery@hdr.html
>    [169]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-6/igt@kms_feature_discovery@hdr.html
> 
>   * igt@kms_feature_discovery@psr1:
>     - shard-rkl:          NOTRUN -> [SKIP][170] ([i915#658])
>    [170]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_feature_discovery@psr1.html
> 
>   * igt@kms_flip@2x-absolute-wf_vblank-interruptible:
>     - shard-tglu:         NOTRUN -> [SKIP][171] ([i915#3637] / [i915#9934]) +2 other tests skip
>    [171]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_flip@2x-absolute-wf_vblank-interruptible.html
> 
>   * igt@kms_flip@2x-flip-vs-dpms-off-vs-modeset:
>     - shard-dg2:          NOTRUN -> [SKIP][172] ([i915#9934]) +1 other test skip
>    [172]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_flip@2x-flip-vs-dpms-off-vs-modeset.html
> 
>   * igt@kms_flip@2x-modeset-vs-vblank-race:
>     - shard-rkl:          NOTRUN -> [SKIP][173] ([i915#9934]) +2 other tests skip
>    [173]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_flip@2x-modeset-vs-vblank-race.html
> 
>   * igt@kms_flip@flip-vs-suspend-interruptible:
>     - shard-glk11:        NOTRUN -> [INCOMPLETE][174] ([i915#12745] / [i915#13356] / [i915#17183] / [i915#4839])
>    [174]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_flip@flip-vs-suspend-interruptible.html
> 
>   * igt@kms_flip@flip-vs-suspend-interruptible@a-hdmi-a1:
>     - shard-glk11:        NOTRUN -> [INCOMPLETE][175] ([i915#12745] / [i915#13356] / [i915#17183])
>    [175]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_flip@flip-vs-suspend-interruptible@a-hdmi-a1.html
> 
>   * igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling:
>     - shard-glk10:        NOTRUN -> [SKIP][176] ([i915#17484])
>    [176]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-32bpp-4tiledg2rcccs-downscaling.html
> 
>   * igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-64bpp-4tile-upscaling:
>     - shard-glk:          NOTRUN -> [SKIP][177] ([i915#17484])
>    [177]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_flip_scaled_crc@flip-32bpp-4tile-to-64bpp-4tile-upscaling.html
> 
>   * igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-downscaling:
>     - shard-rkl:          NOTRUN -> [SKIP][178] ([i915#15643])
>    [178]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_flip_scaled_crc@flip-32bpp-yftile-to-64bpp-yftile-downscaling.html
> 
>   * igt@kms_flip_scaled_crc@flip-32bpp-yftileccs-to-64bpp-yftile-upscaling:
>     - shard-tglu:         NOTRUN -> [SKIP][179] ([i915#15643]) +1 other test skip
>    [179]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_flip_scaled_crc@flip-32bpp-yftileccs-to-64bpp-yftile-upscaling.html
> 
>   * igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytilegen12rcccs-downscaling:
>     - shard-dg2:          NOTRUN -> [SKIP][180] ([i915#15643] / [i915#5190])
>    [180]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytilegen12rcccs-downscaling.html
> 
>   * igt@kms_flip_scaled_crc@flip-64bpp-linear-to-32bpp-linear-upscaling:
>     - shard-glk11:        NOTRUN -> [SKIP][181] ([i915#17522]) +1 other test skip
>    [181]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_flip_scaled_crc@flip-64bpp-linear-to-32bpp-linear-upscaling.html
> 
>   * igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-16bpp-xtile-upscaling:
>     - shard-glk:          NOTRUN -> [SKIP][182] ([i915#17522]) +1 other test skip
>    [182]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-16bpp-xtile-upscaling.html
> 
>   * igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-shrfb-draw-mmap-wc:
>     - shard-dg2:          NOTRUN -> [SKIP][183] ([i915#15104] / [i915#15990])
>    [183]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_frontbuffer_tracking@fbc-1p-offscreen-pri-shrfb-draw-mmap-wc.html
> 
>   * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-indfb-draw-pwrite:
>     - shard-tglu:         NOTRUN -> [SKIP][184] ([i915#15989]) +11 other tests skip
>    [184]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-pri-indfb-draw-pwrite.html
> 
>   * igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-spr-indfb-move:
>     - shard-glk:          [PASS][185] -> [SKIP][186] ([i915#17517]) +6 other tests skip
>    [185]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-glk8/igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-spr-indfb-move.html
>    [186]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk2/igt@kms_frontbuffer_tracking@fbchdr-2p-primscrn-spr-indfb-move.html
> 
>   * igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-cur-indfb-draw-mmap-gtt:
>     - shard-rkl:          NOTRUN -> [SKIP][187] ([i915#17428] / [i915#1825]) +8 other tests skip
>    [187]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-cur-indfb-draw-mmap-gtt.html
> 
>   * igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-pri-indfb-draw-mmap-wc:
>     - shard-dg2:          NOTRUN -> [SKIP][188] ([i915#15990] / [i915#8708]) +1 other test skip
>    [188]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_frontbuffer_tracking@fbcpsr-2p-primscrn-pri-indfb-draw-mmap-wc.html
> 
>   * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-spr-indfb-draw-blt:
>     - shard-rkl:          NOTRUN -> [SKIP][189] ([i915#15102]) +24 other tests skip
>    [189]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-spr-indfb-draw-blt.html
> 
>   * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-shrfb-fliptrack-mmap-gtt:
>     - shard-dg2:          NOTRUN -> [SKIP][190] ([i915#15990]) +3 other tests skip
>    [190]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-shrfb-fliptrack-mmap-gtt.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-pwrite:
>     - shard-dg2:          [PASS][191] -> [SKIP][192] ([i915#15989]) +14 other tests skip
>    [191]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-11/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-pwrite.html
>    [192]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-8/igt@kms_frontbuffer_tracking@hdr-1p-offscreen-pri-indfb-draw-pwrite.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-mmap-cpu:
>     - shard-rkl:          NOTRUN -> [SKIP][193] ([i915#15989]) +12 other tests skip
>    [193]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-pri-shrfb-draw-mmap-cpu.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-spr-indfb-draw-pwrite:
>     - shard-rkl:          [PASS][194] -> [SKIP][195] ([i915#15989]) +9 other tests skip
>    [194]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-spr-indfb-draw-pwrite.html
>    [195]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-spr-indfb-draw-pwrite.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-rgb565-draw-mmap-wc:
>     - shard-glk:          NOTRUN -> [SKIP][196] ([i915#17517]) +12 other tests skip
>    [196]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_frontbuffer_tracking@hdr-rgb565-draw-mmap-wc.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-rgb565-draw-render:
>     - shard-dg2:          NOTRUN -> [SKIP][197] ([i915#15989])
>    [197]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_frontbuffer_tracking@hdr-rgb565-draw-render.html
> 
>   * igt@kms_frontbuffer_tracking@pipe-fbc-rte:
>     - shard-glk11:        NOTRUN -> [SKIP][198] ([i915#17534])
>    [198]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_frontbuffer_tracking@pipe-fbc-rte.html
> 
>   * igt@kms_frontbuffer_tracking@psr-1p-pri-indfb-multidraw:
>     - shard-glk:          NOTRUN -> [SKIP][199] ([i915#17482]) +37 other tests skip
>    [199]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_frontbuffer_tracking@psr-1p-pri-indfb-multidraw.html
> 
>   * igt@kms_frontbuffer_tracking@psr-2p-scndscrn-indfb-pgflip-blt:
>     - shard-dg2:          NOTRUN -> [SKIP][200] ([i915#15991] / [i915#5354]) +3 other tests skip
>    [200]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_frontbuffer_tracking@psr-2p-scndscrn-indfb-pgflip-blt.html
> 
>   * igt@kms_frontbuffer_tracking@psr-modesetfrombusy:
>     - shard-glk11:        NOTRUN -> [SKIP][201] ([i915#17482]) +5 other tests skip
>    [201]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_frontbuffer_tracking@psr-modesetfrombusy.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-indfb-pgflip-blt:
>     - shard-tglu:         NOTRUN -> [SKIP][202] ([i915#15102]) +20 other tests skip
>    [202]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-indfb-pgflip-blt.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-1p-rte:
>     - shard-glk10:        NOTRUN -> [SKIP][203] ([i915#17482]) +27 other tests skip
>    [203]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_frontbuffer_tracking@psrhdr-1p-rte.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-pri-shrfb-draw-blt:
>     - shard-tglu:         NOTRUN -> [SKIP][204] ([i915#17428]) +45 other tests skip
>    [204]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-pri-shrfb-draw-blt.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-shrfb-plflip-blt:
>     - shard-rkl:          NOTRUN -> [SKIP][205] ([i915#17428]) +38 other tests skip
>    [205]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_frontbuffer_tracking@psrhdr-2p-primscrn-shrfb-plflip-blt.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-spr-indfb-draw-pwrite:
>     - shard-dg2:          NOTRUN -> [SKIP][206] ([i915#15991]) +5 other tests skip
>    [206]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_frontbuffer_tracking@psrhdr-2p-scndscrn-spr-indfb-draw-pwrite.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-rgb101010-draw-render:
>     - shard-dg2:          NOTRUN -> [SKIP][207] ([i915#15102]) +2 other tests skip
>    [207]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_frontbuffer_tracking@psrhdr-rgb101010-draw-render.html
> 
>   * igt@kms_hdmi_audio_bw@audio-bw-hblank80:
>     - shard-dg2:          [PASS][208] -> [SKIP][209] ([i915#17357])
>    [208]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-5/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html
>    [209]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-11/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html
> 
>   * igt@kms_hdmi_inject@inject-audio:
>     - shard-tglu:         NOTRUN -> [SKIP][210] ([i915#17472])
>    [210]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_hdmi_inject@inject-audio.html
> 
>   * igt@kms_hdr@invalid-metadata-sizes:
>     - shard-dg2:          [PASS][211] -> [SKIP][212] ([i915#16518] / [i915#3555] / [i915#8228]) +1 other test skip
>    [211]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-11/igt@kms_hdr@invalid-metadata-sizes.html
>    [212]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-6/igt@kms_hdr@invalid-metadata-sizes.html
> 
>   * igt@kms_hdr@static-swap:
>     - shard-glk:          NOTRUN -> [SKIP][213] ([i915#17498])
>    [213]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_hdr@static-swap.html
> 
>   * igt@kms_joiner@basic-force-ultra-joiner:
>     - shard-glk:          NOTRUN -> [SKIP][214] ([i915#17567])
>    [214]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_joiner@basic-force-ultra-joiner.html
> 
>   * igt@kms_joiner@basic-max-non-joiner:
>     - shard-glk:          NOTRUN -> [SKIP][215] ([i915#17575])
>    [215]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_joiner@basic-max-non-joiner.html
>     - shard-rkl:          NOTRUN -> [SKIP][216] ([i915#13688])
>    [216]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_joiner@basic-max-non-joiner.html
> 
>   * igt@kms_joiner@invalid-modeset-ultra-joiner:
>     - shard-tglu:         NOTRUN -> [SKIP][217] ([i915#15458])
>    [217]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_joiner@invalid-modeset-ultra-joiner.html
> 
>   * igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner:
>     - shard-glk:          NOTRUN -> [SKIP][218] ([i915#17617])
>    [218]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_joiner@switch-modeset-ultra-joiner-big-joiner.html
> 
>   * igt@kms_multipipe_modeset@basic-max-pipe-crc-check:
>     - shard-glk:          NOTRUN -> [SKIP][219] ([i915#17701])
>    [219]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_multipipe_modeset@basic-max-pipe-crc-check.html
>     - shard-rkl:          NOTRUN -> [SKIP][220] ([i915#15815])
>    [220]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_multipipe_modeset@basic-max-pipe-crc-check.html
> 
>   * igt@kms_panel_fitting@atomic-fastset:
>     - shard-glk10:        NOTRUN -> [SKIP][221] ([i915#17577])
>    [221]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_panel_fitting@atomic-fastset.html
> 
>   * igt@kms_panel_fitting@legacy:
>     - shard-tglu:         NOTRUN -> [SKIP][222] ([i915#6301])
>    [222]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_panel_fitting@legacy.html
> 
>   * igt@kms_pipe_b_c_ivb@disable-pipe-b-enable-pipe-c:
>     - shard-glk:          NOTRUN -> [SKIP][223] ([i915#17540])
>    [223]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_pipe_b_c_ivb@disable-pipe-b-enable-pipe-c.html
> 
>   * igt@kms_pipe_stress@stress-xrgb8888-4tiled:
>     - shard-tglu:         NOTRUN -> [SKIP][224] ([i915#14712])
>    [224]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_pipe_stress@stress-xrgb8888-4tiled.html
> 
>   * igt@kms_pipe_stress@stress-xrgb8888-yftiled:
>     - shard-glk10:        NOTRUN -> [DMESG-WARN][225] ([i915#118])
>    [225]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_pipe_stress@stress-xrgb8888-yftiled.html
> 
>   * igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier-source-clamping:
>     - shard-glk:          NOTRUN -> [SKIP][226] ([i915#17479]) +1 other test skip
>    [226]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier-source-clamping.html
> 
>   * igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier:
>     - shard-glk11:        NOTRUN -> [SKIP][227] ([i915#17479])
>    [227]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier.html
> 
>   * igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-modifier:
>     - shard-glk10:        NOTRUN -> [SKIP][228] ([i915#17479])
>    [228]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_plane@pixel-format-4-tiled-dg2-rc-ccs-modifier.html
> 
>   * igt@kms_plane@pixel-format-4-tiled-modifier-source-clamping:
>     - shard-tglu:         NOTRUN -> [SKIP][229] ([i915#15709])
>    [229]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_plane@pixel-format-4-tiled-modifier-source-clamping.html
> 
>   * igt@kms_plane@pixel-format-y-tiled-ccs-modifier:
>     - shard-dg2:          NOTRUN -> [SKIP][230] ([i915#15709]) +1 other test skip
>    [230]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-4/igt@kms_plane@pixel-format-y-tiled-ccs-modifier.html
>     - shard-rkl:          NOTRUN -> [SKIP][231] ([i915#15709]) +1 other test skip
>    [231]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-5/igt@kms_plane@pixel-format-y-tiled-ccs-modifier.html
> 
>   * igt@kms_plane_multiple@2x-tiling-none:
>     - shard-dg2:          NOTRUN -> [SKIP][232] ([i915#13958])
>    [232]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_plane_multiple@2x-tiling-none.html
> 
>   * igt@kms_plane_scaling@intel-max-src-size:
>     - shard-rkl:          [PASS][233] -> [SKIP][234] ([i915#17832] / [i915#6953])
>    [233]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_plane_scaling@intel-max-src-size.html
>    [234]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_plane_scaling@intel-max-src-size.html
> 
>   * igt@kms_plane_scaling@plane-downscale-max-crc-4-tiled:
>     - shard-glk11:        NOTRUN -> [SKIP][235] ([i915#17528])
>    [235]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_plane_scaling@plane-downscale-max-crc-4-tiled.html
> 
>   * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-a-hdmi-a-1-xyuv8888:
>     - shard-glk10:        NOTRUN -> [SKIP][236] ([i915#17833]) +8 other tests skip
>    [236]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-a-hdmi-a-1-xyuv8888.html
> 
>   * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-y210:
>     - shard-dg1:          NOTRUN -> [SKIP][237] ([i915#17843]) +11 other tests skip
>    [237]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg1-15/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-1-y210.html
> 
>   * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-2-y210:
>     - shard-rkl:          NOTRUN -> [SKIP][238] ([i915#17843]) +8 other tests skip
>    [238]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-270-y-tiled@pipe-b-hdmi-a-2-y210.html
> 
>   * igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled:
>     - shard-glk:          NOTRUN -> [DMESG-FAIL][239] ([i915#17914])
>    [239]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled.html
> 
>   * igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-b-hdmi-a-1-xrgb8888:
>     - shard-glk:          NOTRUN -> [DMESG-FAIL][240] ([i915#118])
>    [240]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-b-hdmi-a-1-xrgb8888.html
> 
>   * igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-b-hdmi-a-1-yuyv:
>     - shard-glk:          NOTRUN -> [SKIP][241] ([i915#17833]) +8 other tests skip
>    [241]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled@pipe-b-hdmi-a-1-yuyv.html
> 
>   * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation:
>     - shard-rkl:          NOTRUN -> [SKIP][242] ([i915#15329] / [i915#17832] / [i915#3555])
>    [242]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation.html
> 
>   * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-b:
>     - shard-rkl:          NOTRUN -> [SKIP][243] ([i915#15329]) +1 other test skip
>    [243]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-b.html
> 
>   * igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-c:
>     - shard-rkl:          NOTRUN -> [SKIP][244] ([i915#15329] / [i915#17832])
>    [244]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_plane_scaling@plane-scaler-with-clipping-clamping-rotation@pipe-c.html
> 
>   * igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-rgb565:
>     - shard-glk10:        NOTRUN -> [SKIP][245] ([i915#17843]) +5 other tests skip
>    [245]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_plane_scaling@plane-upscale-max-crc-rotation-90-y-tiled@pipe-b-hdmi-a-1-rgb565.html
> 
>   * igt@kms_plane_scaling@plane-upscale-max-crc-yf-tiled:
>     - shard-tglu:         NOTRUN -> [SKIP][246] ([i915#17832])
>    [246]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_plane_scaling@plane-upscale-max-crc-yf-tiled.html
> 
>   * igt@kms_pm_dc@dc5-psr-suspend-resume:
>     - shard-glk:          NOTRUN -> [SKIP][247] ([i915#17495])
>    [247]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_pm_dc@dc5-psr-suspend-resume.html
> 
>   * igt@kms_pm_lpsp@kms-lpsp:
>     - shard-dg2:          NOTRUN -> [SKIP][248] ([i915#9340])
>    [248]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_pm_lpsp@kms-lpsp.html
> 
>   * igt@kms_pm_lpsp@screens-disabled:
>     - shard-glk10:        NOTRUN -> [SKIP][249] ([i915#17573])
>    [249]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_pm_lpsp@screens-disabled.html
> 
>   * igt@kms_pm_rpm@dpms-mode-unset-non-lpsp:
>     - shard-dg2:          [PASS][250] -> [SKIP][251] ([i915#15073]) +1 other test skip
>    [250]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-3/igt@kms_pm_rpm@dpms-mode-unset-non-lpsp.html
>    [251]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-4/igt@kms_pm_rpm@dpms-mode-unset-non-lpsp.html
> 
>   * igt@kms_pm_rpm@dpms-non-lpsp:
>     - shard-dg1:          [PASS][252] -> [SKIP][253] ([i915#15073])
>    [252]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg1-19/igt@kms_pm_rpm@dpms-non-lpsp.html
>    [253]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg1-15/igt@kms_pm_rpm@dpms-non-lpsp.html
> 
>   * igt@kms_pm_rpm@modeset-lpsp-stress:
>     - shard-rkl:          [PASS][254] -> [SKIP][255] ([i915#15073]) +3 other tests skip
>    [254]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@kms_pm_rpm@modeset-lpsp-stress.html
>    [255]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-3/igt@kms_pm_rpm@modeset-lpsp-stress.html
> 
>   * igt@kms_pm_rpm@modeset-pc8-residency-stress:
>     - shard-rkl:          NOTRUN -> [SKIP][256] ([i915#17434] / [i915#17450])
>    [256]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_pm_rpm@modeset-pc8-residency-stress.html
> 
>   * igt@kms_prime@basic-crc-hybrid:
>     - shard-tglu:         NOTRUN -> [SKIP][257] ([i915#6524])
>    [257]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_prime@basic-crc-hybrid.html
> 
>   * igt@kms_psr2_sf@fbc-pr-overlay-primary-update-sf-dmg-area:
>     - shard-tglu:         NOTRUN -> [SKIP][258] ([i915#11520]) +3 other tests skip
>    [258]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_psr2_sf@fbc-pr-overlay-primary-update-sf-dmg-area.html
> 
>   * igt@kms_psr2_sf@pr-overlay-plane-move-continuous-exceed-fully-sf:
>     - shard-dg1:          NOTRUN -> [SKIP][259] ([i915#11520])
>    [259]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg1-14/igt@kms_psr2_sf@pr-overlay-plane-move-continuous-exceed-fully-sf.html
> 
>   * igt@kms_psr2_sf@psr2-cursor-plane-move-continuous-exceed-sf:
>     - shard-glk10:        NOTRUN -> [SKIP][260] ([i915#11520])
>    [260]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_psr2_sf@psr2-cursor-plane-move-continuous-exceed-sf.html
> 
>   * igt@kms_psr2_sf@psr2-overlay-plane-update-continuous-sf:
>     - shard-rkl:          NOTRUN -> [SKIP][261] ([i915#11520]) +2 other tests skip
>    [261]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_psr2_sf@psr2-overlay-plane-update-continuous-sf.html
> 
>   * igt@kms_psr2_sf@psr2-overlay-primary-update-sf-dmg-area:
>     - shard-glk:          NOTRUN -> [SKIP][262] ([i915#11520]) +5 other tests skip
>    [262]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_psr2_sf@psr2-overlay-primary-update-sf-dmg-area.html
> 
>   * igt@kms_psr2_su@frontbuffer-xrgb8888:
>     - shard-tglu:         NOTRUN -> [SKIP][263] ([i915#9683])
>    [263]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_psr2_su@frontbuffer-xrgb8888.html
> 
>   * igt@kms_psr@fbc-pr-sprite-mmap-cpu:
>     - shard-glk10:        NOTRUN -> [SKIP][264] ([i915#17480]) +7 other tests skip
>    [264]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_psr@fbc-pr-sprite-mmap-cpu.html
> 
>   * igt@kms_psr@fbc-psr-no-drrs:
>     - shard-tglu:         NOTRUN -> [SKIP][265] ([i915#9732]) +8 other tests skip
>    [265]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_psr@fbc-psr-no-drrs.html
> 
>   * igt@kms_psr@fbc-psr-primary-render:
>     - shard-dg1:          NOTRUN -> [SKIP][266] ([i915#1072] / [i915#9732])
>    [266]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg1-14/igt@kms_psr@fbc-psr-primary-render.html
> 
>   * igt@kms_psr@pr-sprite-blt:
>     - shard-dg2:          NOTRUN -> [SKIP][267] ([i915#1072] / [i915#9732])
>    [267]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-4/igt@kms_psr@pr-sprite-blt.html
> 
>   * igt@kms_psr@psr-sprite-plane-onoff:
>     - shard-glk10:        NOTRUN -> [SKIP][268] ([i915#17480] / [i915#9732])
>    [268]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_psr@psr-sprite-plane-onoff.html
> 
>   * igt@kms_psr@psr-suspend:
>     - shard-mtlp:         [PASS][269] -> [FAIL][270] ([i915#17226]) +1 other test fail
>    [269]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-mtlp-8/igt@kms_psr@psr-suspend.html
>    [270]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-mtlp-8/igt@kms_psr@psr-suspend.html
> 
>   * igt@kms_psr@psr2-cursor-mmap-gtt:
>     - shard-rkl:          NOTRUN -> [SKIP][271] ([i915#1072] / [i915#9732]) +12 other tests skip
>    [271]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_psr@psr2-cursor-mmap-gtt.html
> 
>   * igt@kms_psr@psr2-primary-render:
>     - shard-glk:          NOTRUN -> [SKIP][272] ([i915#17480]) +11 other tests skip
>    [272]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_psr@psr2-primary-render.html
> 
>   * igt@kms_psr_stress_test@invalidate-primary-flip-overlay:
>     - shard-glk:          NOTRUN -> [SKIP][273] ([i915#17554])
>    [273]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_psr_stress_test@invalidate-primary-flip-overlay.html
> 
>   * igt@kms_rotation_crc@multiplane-rotation-cropping-bottom:
>     - shard-glk:          NOTRUN -> [INCOMPLETE][274] ([i915#15500] / [i915#16184])
>    [274]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@kms_rotation_crc@multiplane-rotation-cropping-bottom.html
> 
>   * igt@kms_rotation_crc@primary-4-tiled-reflect-x-0:
>     - shard-tglu:         NOTRUN -> [SKIP][275] ([i915#5289])
>    [275]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-tglu-2/igt@kms_rotation_crc@primary-4-tiled-reflect-x-0.html
> 
>   * igt@kms_rotation_crc@primary-x-tiled-reflect-x-0:
>     - shard-glk:          NOTRUN -> [SKIP][276] ([i915#17488])
>    [276]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_rotation_crc@primary-x-tiled-reflect-x-0.html
> 
>   * igt@kms_vblank@ts-continuation-suspend@pipe-c-hdmi-a-1:
>     - shard-glk10:        NOTRUN -> [INCOMPLETE][277] ([i915#12276] / [i915#13356]) +1 other test incomplete
>    [277]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_vblank@ts-continuation-suspend@pipe-c-hdmi-a-1.html
> 
>   * igt@kms_vrr@flip-basic:
>     - shard-rkl:          NOTRUN -> [SKIP][278] ([i915#15243] / [i915#3555]) +1 other test skip
>    [278]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_vrr@flip-basic.html
> 
>   * igt@kms_vrr@max-min:
>     - shard-dg2:          NOTRUN -> [SKIP][279] ([i915#9906])
>    [279]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-4/igt@kms_vrr@max-min.html
>     - shard-rkl:          NOTRUN -> [SKIP][280] ([i915#9906])
>    [280]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-5/igt@kms_vrr@max-min.html
> 
>   * igt@kms_vrr@negative-basic:
>     - shard-glk11:        NOTRUN -> [SKIP][281] ([i915#17520])
>    [281]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk11/igt@kms_vrr@negative-basic.html
> 
>   * igt@kms_vrr@seamless-rr-switch-virtual:
>     - shard-glk10:        NOTRUN -> [SKIP][282] ([i915#17520])
>    [282]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk10/igt@kms_vrr@seamless-rr-switch-virtual.html
> 
>   * igt@perf@gen12-group-exclusive-stream-sample-oa:
>     - shard-glk:          NOTRUN -> [SKIP][283] ([i915#17536])
>    [283]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk9/igt@perf@gen12-group-exclusive-stream-sample-oa.html
> 
>   * igt@perf_pmu@busy-double-start:
>     - shard-mtlp:         [PASS][284] -> [FAIL][285] ([i915#4349]) +2 other tests fail
>    [284]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-mtlp-5/igt@perf_pmu@busy-double-start.html
>    [285]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-mtlp-4/igt@perf_pmu@busy-double-start.html
> 
>   * igt@perf_pmu@busy-double-start@vecs1:
>     - shard-dg2:          [PASS][286] -> [FAIL][287] ([i915#4349]) +4 other tests fail
>    [286]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-11/igt@perf_pmu@busy-double-start@vecs1.html
>    [287]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-4/igt@perf_pmu@busy-double-start@vecs1.html
> 
>   * igt@perf_pmu@event-wait:
>     - shard-glk:          NOTRUN -> [SKIP][288] ([i915#17698]) +1 other test skip
>    [288]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@perf_pmu@event-wait.html
> 
>   * igt@perf_pmu@rc6@other-idle-gt0:
>     - shard-rkl:          NOTRUN -> [SKIP][289] ([i915#8516])
>    [289]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@perf_pmu@rc6@other-idle-gt0.html
> 
>   * igt@prime_udl@share-import-addfb:
>     - shard-glk:          NOTRUN -> [SKIP][290] ([i915#16420])
>    [290]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@prime_udl@share-import-addfb.html
> 
>   * igt@prime_vgem@fence-flip-hang:
>     - shard-rkl:          NOTRUN -> [SKIP][291] ([i915#17448] / [i915#3708])
>    [291]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@prime_vgem@fence-flip-hang.html
> 
>   
> #### Possible fixes ####
> 
>   * igt@gem_exec_suspend@basic-s0:
>     - shard-dg2:          [INCOMPLETE][292] ([i915#13356]) -> [PASS][293] +1 other test pass
>    [292]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-3/igt@gem_exec_suspend@basic-s0.html
>    [293]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-4/igt@gem_exec_suspend@basic-s0.html
>     - shard-rkl:          [INCOMPLETE][294] ([i915#13356]) -> [PASS][295] +1 other test pass
>    [294]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-3/igt@gem_exec_suspend@basic-s0.html
>    [295]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-5/igt@gem_exec_suspend@basic-s0.html
> 
>   * igt@i915_pm_rpm@system-suspend-execbuf:
>     - shard-dg2:          [ABORT][296] ([i915#13562]) -> [PASS][297]
>    [296]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-7/igt@i915_pm_rpm@system-suspend-execbuf.html
>    [297]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@i915_pm_rpm@system-suspend-execbuf.html
> 
>   * igt@kms_ccs@crc-primary-suspend-y-tiled-ccs@pipe-a-hdmi-a-1:
>     - shard-glk:          [INCOMPLETE][298] ([i915#13356] / [i915#15582]) -> [PASS][299]
>    [298]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-glk8/igt@kms_ccs@crc-primary-suspend-y-tiled-ccs@pipe-a-hdmi-a-1.html
>    [299]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk2/igt@kms_ccs@crc-primary-suspend-y-tiled-ccs@pipe-a-hdmi-a-1.html
> 
>   * igt@kms_cursor_crc@cursor-suspend:
>     - shard-rkl:          [INCOMPLETE][300] ([i915#12358] / [i915#14152]) -> [PASS][301]
>    [300]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_cursor_crc@cursor-suspend.html
>    [301]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-8/igt@kms_cursor_crc@cursor-suspend.html
> 
>   * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-cur-indfb-onoff:
>     - shard-rkl:          [SKIP][302] ([i915#15989]) -> [PASS][303] +10 other tests pass
>    [302]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-cur-indfb-onoff.html
>    [303]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-cur-indfb-onoff.html
> 
>   * igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-render:
>     - shard-dg2:          [SKIP][304] ([i915#15989]) -> [PASS][305] +14 other tests pass
>    [304]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-5/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-render.html
>    [305]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-11/igt@kms_frontbuffer_tracking@fbchdr-1p-primscrn-spr-indfb-draw-render.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-pri-shrfb-draw-render:
>     - shard-glk:          [SKIP][306] ([i915#17517]) -> [PASS][307] +10 other tests pass
>    [306]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-glk9/igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-pri-shrfb-draw-render.html
>    [307]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-glk8/igt@kms_frontbuffer_tracking@hdr-2p-scndscrn-pri-shrfb-draw-render.html
> 
>   * igt@kms_hdmi_audio_bw@audio-bw-hblank160:
>     - shard-dg2:          [SKIP][308] ([i915#17357]) -> [PASS][309] +1 other test pass
>    [308]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-11/igt@kms_hdmi_audio_bw@audio-bw-hblank160.html
>    [309]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-8/igt@kms_hdmi_audio_bw@audio-bw-hblank160.html
> 
>   * igt@kms_hdr@bpc-switch-dpms:
>     - shard-rkl:          [SKIP][310] ([i915#16644] / [i915#3555] / [i915#8228]) -> [PASS][311]
>    [310]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@kms_hdr@bpc-switch-dpms.html
>    [311]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_hdr@bpc-switch-dpms.html
> 
>   * igt@kms_hdr@static-toggle-suspend:
>     - shard-dg2:          [SKIP][312] ([i915#16518] / [i915#3555] / [i915#8228]) -> [PASS][313]
>    [312]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-3/igt@kms_hdr@static-toggle-suspend.html
>    [313]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-11/igt@kms_hdr@static-toggle-suspend.html
> 
>   * igt@kms_pm_rpm@dpms-mode-unset-lpsp:
>     - shard-dg1:          [SKIP][314] ([i915#15073]) -> [PASS][315]
>    [314]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg1-16/igt@kms_pm_rpm@dpms-mode-unset-lpsp.html
>    [315]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg1-15/igt@kms_pm_rpm@dpms-mode-unset-lpsp.html
> 
>   * igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait:
>     - shard-dg2:          [SKIP][316] ([i915#15073]) -> [PASS][317]
>    [316]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-11/igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait.html
>    [317]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-6/igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait.html
>     - shard-rkl:          [SKIP][318] ([i915#15073]) -> [PASS][319] +1 other test pass
>    [318]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait.html
>    [319]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-3/igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait.html
> 
>   * igt@kms_pm_rpm@system-suspend-modeset:
>     - shard-rkl:          [INCOMPLETE][320] ([i915#14419]) -> [PASS][321]
>    [320]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_pm_rpm@system-suspend-modeset.html
>    [321]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_pm_rpm@system-suspend-modeset.html
> 
>   
> #### Warnings ####
> 
>   * igt@api_intel_bb@crc32:
>     - shard-rkl:          [SKIP][322] ([i915#14544] / [i915#6230]) -> [SKIP][323] ([i915#6230])
>    [322]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@api_intel_bb@crc32.html
>    [323]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@api_intel_bb@crc32.html
> 
>   * igt@gem_bad_reloc@negative-reloc-lut:
>     - shard-rkl:          [SKIP][324] ([i915#14544] / [i915#3281]) -> [SKIP][325] ([i915#3281]) +3 other tests skip
>    [324]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gem_bad_reloc@negative-reloc-lut.html
>    [325]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gem_bad_reloc@negative-reloc-lut.html
> 
>   * igt@gem_ccs@ctrl-surf-copy:
>     - shard-rkl:          [SKIP][326] ([i915#14544] / [i915#3555] / [i915#9323]) -> [SKIP][327] ([i915#3555] / [i915#9323])
>    [326]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gem_ccs@ctrl-surf-copy.html
>    [327]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@gem_ccs@ctrl-surf-copy.html
> 
>   * igt@gem_ccs@large-ctrl-surf-copy:
>     - shard-rkl:          [SKIP][328] ([i915#17854]) -> [SKIP][329] ([i915#14544] / [i915#17854])
>    [328]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@gem_ccs@large-ctrl-surf-copy.html
>    [329]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@gem_ccs@large-ctrl-surf-copy.html
> 
>   * igt@gem_change_handle@new_handle_taken:
>     - shard-rkl:          [SKIP][330] ([i915#14544] / [i915#17971]) -> [SKIP][331] ([i915#17971])
>    [330]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gem_change_handle@new_handle_taken.html
>    [331]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gem_change_handle@new_handle_taken.html
> 
>   * igt@gem_exec_params@rsvd2-dirt:
>     - shard-rkl:          [SKIP][332] ([i915#17453]) -> [SKIP][333] ([i915#14544] / [i915#17453])
>    [332]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-5/igt@gem_exec_params@rsvd2-dirt.html
>    [333]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@gem_exec_params@rsvd2-dirt.html
> 
>   * igt@gem_exec_params@secure-non-master:
>     - shard-rkl:          [SKIP][334] ([i915#14544] / [i915#17416]) -> [SKIP][335] ([i915#17416])
>    [334]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gem_exec_params@secure-non-master.html
>    [335]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gem_exec_params@secure-non-master.html
> 
>   * igt@gem_exec_reloc@basic-gtt-cpu-active:
>     - shard-rkl:          [SKIP][336] ([i915#3281]) -> [SKIP][337] ([i915#14544] / [i915#3281]) +3 other tests skip
>    [336]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@gem_exec_reloc@basic-gtt-cpu-active.html
>    [337]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@gem_exec_reloc@basic-gtt-cpu-active.html
> 
>   * igt@gem_lmem_swapping@massive-random:
>     - shard-rkl:          [SKIP][338] ([i915#4613]) -> [SKIP][339] ([i915#14544] / [i915#4613])
>    [338]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@gem_lmem_swapping@massive-random.html
>    [339]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@gem_lmem_swapping@massive-random.html
> 
>   * igt@gem_mmap_gtt@coherency:
>     - shard-rkl:          [SKIP][340] ([i915#17429]) -> [SKIP][341] ([i915#14544] / [i915#17429])
>    [340]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-5/igt@gem_mmap_gtt@coherency.html
>    [341]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@gem_mmap_gtt@coherency.html
> 
>   * igt@gem_partial_pwrite_pread@writes-after-reads-uncached:
>     - shard-rkl:          [SKIP][342] ([i915#14544] / [i915#3282]) -> [SKIP][343] ([i915#3282]) +1 other test skip
>    [342]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gem_partial_pwrite_pread@writes-after-reads-uncached.html
>    [343]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gem_partial_pwrite_pread@writes-after-reads-uncached.html
> 
>   * igt@gem_pwrite@basic-random:
>     - shard-rkl:          [SKIP][344] ([i915#3282]) -> [SKIP][345] ([i915#14544] / [i915#3282]) +1 other test skip
>    [344]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@gem_pwrite@basic-random.html
>    [345]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@gem_pwrite@basic-random.html
> 
>   * igt@gem_userptr_blits@coherency-sync:
>     - shard-rkl:          [SKIP][346] ([i915#14544] / [i915#17433] / [i915#3297]) -> [SKIP][347] ([i915#17433] / [i915#3297])
>    [346]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gem_userptr_blits@coherency-sync.html
>    [347]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gem_userptr_blits@coherency-sync.html
> 
>   * igt@gem_userptr_blits@dmabuf-unsync:
>     - shard-rkl:          [SKIP][348] ([i915#14544] / [i915#3297]) -> [SKIP][349] ([i915#3297])
>    [348]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gem_userptr_blits@dmabuf-unsync.html
>    [349]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@gem_userptr_blits@dmabuf-unsync.html
> 
>   * igt@gem_userptr_blits@forbidden-operations:
>     - shard-rkl:          [SKIP][350] ([i915#14544] / [i915#3282] / [i915#3297]) -> [SKIP][351] ([i915#3282] / [i915#3297])
>    [350]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gem_userptr_blits@forbidden-operations.html
>    [351]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gem_userptr_blits@forbidden-operations.html
> 
>   * igt@gem_userptr_blits@invalid-mmap-offset-unsync:
>     - shard-rkl:          [SKIP][352] ([i915#3297]) -> [SKIP][353] ([i915#14544] / [i915#3297])
>    [352]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@gem_userptr_blits@invalid-mmap-offset-unsync.html
>    [353]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@gem_userptr_blits@invalid-mmap-offset-unsync.html
> 
>   * igt@gen7_exec_parse@bitmasks:
>     - shard-rkl:          [SKIP][354] ([i915#14544] / [i915#17455]) -> [SKIP][355] ([i915#17455]) +2 other tests skip
>    [354]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gen7_exec_parse@bitmasks.html
>    [355]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gen7_exec_parse@bitmasks.html
> 
>   * igt@gen9_exec_parse@bb-start-out:
>     - shard-rkl:          [SKIP][356] ([i915#14544] / [i915#2527]) -> [SKIP][357] ([i915#2527])
>    [356]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@gen9_exec_parse@bb-start-out.html
>    [357]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@gen9_exec_parse@bb-start-out.html
> 
>   * igt@gen9_exec_parse@cmd-crossing-page:
>     - shard-rkl:          [SKIP][358] ([i915#2527]) -> [SKIP][359] ([i915#14544] / [i915#2527]) +1 other test skip
>    [358]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-3/igt@gen9_exec_parse@cmd-crossing-page.html
>    [359]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@gen9_exec_parse@cmd-crossing-page.html
> 
>   * igt@i915_pm_freq_api@freq-suspend:
>     - shard-rkl:          [SKIP][360] ([i915#8399]) -> [SKIP][361] ([i915#14544] / [i915#8399])
>    [360]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@i915_pm_freq_api@freq-suspend.html
>    [361]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@i915_pm_freq_api@freq-suspend.html
> 
>   * igt@i915_power@sanity:
>     - shard-rkl:          [SKIP][362] ([i915#14544] / [i915#7984]) -> [SKIP][363] ([i915#7984])
>    [362]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@i915_power@sanity.html
>    [363]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@i915_power@sanity.html
> 
>   * igt@kms_big_fb@4-tiled-addfb-size-offset-overflow:
>     - shard-rkl:          [SKIP][364] ([i915#14544] / [i915#5286]) -> [SKIP][365] ([i915#5286])
>    [364]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_big_fb@4-tiled-addfb-size-offset-overflow.html
>    [365]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_big_fb@4-tiled-addfb-size-offset-overflow.html
> 
>   * igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip:
>     - shard-rkl:          [SKIP][366] ([i915#14544] / [i915#4538] / [i915#5286]) -> [SKIP][367] ([i915#4538] / [i915#5286]) +1 other test skip
>    [366]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip.html
>    [367]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-180-hflip.html
> 
>   * igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-0-hflip:
>     - shard-rkl:          [SKIP][368] ([i915#14544] / [i915#3828]) -> [SKIP][369] ([i915#3828])
>    [368]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-0-hflip.html
>    [369]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_big_fb@linear-max-hw-stride-64bpp-rotate-0-hflip.html
> 
>   * igt@kms_big_fb@y-tiled-64bpp-rotate-90:
>     - shard-rkl:          [SKIP][370] ([i915#14544] / [i915#17431] / [i915#3638]) -> [SKIP][371] ([i915#17431] / [i915#3638])
>    [370]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_big_fb@y-tiled-64bpp-rotate-90.html
>    [371]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_big_fb@y-tiled-64bpp-rotate-90.html
> 
>   * igt@kms_big_fb@y-tiled-8bpp-rotate-270:
>     - shard-rkl:          [SKIP][372] ([i915#17431] / [i915#3638]) -> [SKIP][373] ([i915#14544] / [i915#17431] / [i915#3638])
>    [372]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@kms_big_fb@y-tiled-8bpp-rotate-270.html
>    [373]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_big_fb@y-tiled-8bpp-rotate-270.html
> 
>   * igt@kms_big_fb@yf-tiled-8bpp-rotate-0:
>     - shard-rkl:          [SKIP][374] ([i915#4538]) -> [SKIP][375] ([i915#14544] / [i915#4538])
>    [374]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@kms_big_fb@yf-tiled-8bpp-rotate-0.html
>    [375]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_big_fb@yf-tiled-8bpp-rotate-0.html
> 
>   * igt@kms_big_fb@yf-tiled-8bpp-rotate-90:
>     - shard-rkl:          [SKIP][376] ([i915#14544] / [i915#4538]) -> [SKIP][377] ([i915#4538]) +1 other test skip
>    [376]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_big_fb@yf-tiled-8bpp-rotate-90.html
>    [377]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_big_fb@yf-tiled-8bpp-rotate-90.html
> 
>   * igt@kms_ccs@bad-pixel-format-y-tiled-gen12-mc-ccs:
>     - shard-rkl:          [SKIP][378] ([i915#14098] / [i915#14544] / [i915#6095]) -> [SKIP][379] ([i915#14098] / [i915#6095]) +6 other tests skip
>    [378]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_ccs@bad-pixel-format-y-tiled-gen12-mc-ccs.html
>    [379]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_ccs@bad-pixel-format-y-tiled-gen12-mc-ccs.html
> 
>   * igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs-cc@pipe-a-hdmi-a-2:
>     - shard-rkl:          [SKIP][380] ([i915#6095]) -> [SKIP][381] ([i915#14544] / [i915#6095]) +5 other tests skip
>    [380]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs-cc@pipe-a-hdmi-a-2.html
>    [381]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs-cc@pipe-a-hdmi-a-2.html
> 
>   * igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs-cc@pipe-c-hdmi-a-2:
>     - shard-rkl:          [SKIP][382] ([i915#14098] / [i915#6095]) -> [SKIP][383] ([i915#14098] / [i915#14544] / [i915#6095]) +7 other tests skip
>    [382]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs-cc@pipe-c-hdmi-a-2.html
>    [383]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs-cc@pipe-c-hdmi-a-2.html
> 
>   * igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2:
>     - shard-rkl:          [SKIP][384] ([i915#14544] / [i915#6095]) -> [SKIP][385] ([i915#6095]) +3 other tests skip
>    [384]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html
>    [385]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_ccs@ccs-on-another-bo-4-tiled-mtl-rc-ccs@pipe-b-hdmi-a-2.html
> 
>   * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-bmg-ccs:
>     - shard-rkl:          [SKIP][386] ([i915#12313]) -> [SKIP][387] ([i915#12313] / [i915#14544])
>    [386]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-bmg-ccs.html
>    [387]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-bmg-ccs.html
> 
>   * igt@kms_cdclk@mode-transition-all-outputs:
>     - shard-rkl:          [SKIP][388] ([i915#14544] / [i915#3742]) -> [SKIP][389] ([i915#3742])
>    [388]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_cdclk@mode-transition-all-outputs.html
>    [389]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_cdclk@mode-transition-all-outputs.html
> 
>   * igt@kms_chamelium_color@ctm-red-to-blue:
>     - shard-rkl:          [SKIP][390] ([i915#14544] / [i915#17427]) -> [SKIP][391] ([i915#17427]) +1 other test skip
>    [390]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_chamelium_color@ctm-red-to-blue.html
>    [391]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_chamelium_color@ctm-red-to-blue.html
> 
>   * igt@kms_chamelium_color@gamma:
>     - shard-rkl:          [SKIP][392] ([i915#17427]) -> [SKIP][393] ([i915#14544] / [i915#17427]) +1 other test skip
>    [392]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-3/igt@kms_chamelium_color@gamma.html
>    [393]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_chamelium_color@gamma.html
> 
>   * igt@kms_chamelium_edid@hdmi-edid-read:
>     - shard-rkl:          [SKIP][394] ([i915#11151] / [i915#14544] / [i915#7828]) -> [SKIP][395] ([i915#11151] / [i915#7828]) +2 other tests skip
>    [394]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_chamelium_edid@hdmi-edid-read.html
>    [395]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_chamelium_edid@hdmi-edid-read.html
> 
>   * igt@kms_chamelium_frames@dp-crc-single:
>     - shard-rkl:          [SKIP][396] ([i915#11151] / [i915#7828]) -> [SKIP][397] ([i915#11151] / [i915#14544] / [i915#7828])
>    [396]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_chamelium_frames@dp-crc-single.html
>    [397]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_chamelium_frames@dp-crc-single.html
> 
>   * igt@kms_chamelium_hpd@dp-hpd-after-runtime-suspend-d3hot:
>     - shard-rkl:          [SKIP][398] ([i915#11151] / [i915#14544]) -> [SKIP][399] ([i915#11151])
>    [398]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_chamelium_hpd@dp-hpd-after-runtime-suspend-d3hot.html
>    [399]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_chamelium_hpd@dp-hpd-after-runtime-suspend-d3hot.html
> 
>   * igt@kms_content_protection@atomic-dpms:
>     - shard-dg2:          [SKIP][400] ([i915#15865]) -> [FAIL][401] ([i915#15539]) +2 other tests fail
>    [400]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-5/igt@kms_content_protection@atomic-dpms.html
>    [401]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-11/igt@kms_content_protection@atomic-dpms.html
> 
>   * igt@kms_content_protection@atomic-dpms-hdcp14:
>     - shard-dg2:          [FAIL][402] ([i915#15539]) -> [SKIP][403] ([i915#15865]) +1 other test skip
>    [402]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-11/igt@kms_content_protection@atomic-dpms-hdcp14.html
>    [403]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-3/igt@kms_content_protection@atomic-dpms-hdcp14.html
>     - shard-rkl:          [SKIP][404] ([i915#15865]) -> [SKIP][405] ([i915#14544] / [i915#15865])
>    [404]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@kms_content_protection@atomic-dpms-hdcp14.html
>    [405]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_content_protection@atomic-dpms-hdcp14.html
> 
>   * igt@kms_content_protection@suspend-resume:
>     - shard-rkl:          [SKIP][406] ([i915#14544] / [i915#15865]) -> [SKIP][407] ([i915#15865]) +1 other test skip
>    [406]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_content_protection@suspend-resume.html
>    [407]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_content_protection@suspend-resume.html
> 
>   * igt@kms_cursor_crc@cursor-random-32x10:
>     - shard-rkl:          [SKIP][408] ([i915#3555]) -> [SKIP][409] ([i915#14544] / [i915#3555])
>    [408]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-3/igt@kms_cursor_crc@cursor-random-32x10.html
>    [409]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_cursor_crc@cursor-random-32x10.html
> 
>   * igt@kms_cursor_crc@cursor-random-512x170:
>     - shard-rkl:          [SKIP][410] ([i915#13049]) -> [SKIP][411] ([i915#13049] / [i915#14544])
>    [410]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_cursor_crc@cursor-random-512x170.html
>    [411]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_cursor_crc@cursor-random-512x170.html
> 
>   * igt@kms_cursor_crc@cursor-random-512x512:
>     - shard-rkl:          [SKIP][412] ([i915#13049] / [i915#14544]) -> [SKIP][413] ([i915#13049]) +1 other test skip
>    [412]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_cursor_crc@cursor-random-512x512.html
>    [413]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_cursor_crc@cursor-random-512x512.html
> 
>   * igt@kms_cursor_crc@cursor-sliding-512x512:
>     - shard-dg2:          [SKIP][414] ([i915#13049]) -> [SKIP][415] ([i915#13049] / [i915#3359])
>    [414]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-5/igt@kms_cursor_crc@cursor-sliding-512x512.html
>    [415]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-11/igt@kms_cursor_crc@cursor-sliding-512x512.html
> 
>   * igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy:
>     - shard-rkl:          [SKIP][416] ([i915#17428]) -> [SKIP][417] ([i915#14544] / [i915#17428]) +13 other tests skip
>    [416]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-3/igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy.html
>    [417]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy.html
> 
>   * igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size:
>     - shard-rkl:          [SKIP][418] ([i915#14544] / [i915#4103]) -> [SKIP][419] ([i915#4103])
>    [418]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size.html
>    [419]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions-varying-size.html
> 
>   * igt@kms_dirtyfb@psr-dirtyfb-ioctl:
>     - shard-rkl:          [SKIP][420] ([i915#14544] / [i915#9723]) -> [SKIP][421] ([i915#9723])
>    [420]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_dirtyfb@psr-dirtyfb-ioctl.html
>    [421]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_dirtyfb@psr-dirtyfb-ioctl.html
> 
>   * igt@kms_dp_link_training@non-uhbr-mst:
>     - shard-rkl:          [SKIP][422] ([i915#17289]) -> [SKIP][423] ([i915#14544] / [i915#17289])
>    [422]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-3/igt@kms_dp_link_training@non-uhbr-mst.html
>    [423]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_dp_link_training@non-uhbr-mst.html
> 
>   * igt@kms_dp_link_training@uhbr-mst-tbtalt-train:
>     - shard-rkl:          [SKIP][424] ([i915#14544] / [i915#17285]) -> [SKIP][425] ([i915#17285])
>    [424]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_dp_link_training@uhbr-mst-tbtalt-train.html
>    [425]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_dp_link_training@uhbr-mst-tbtalt-train.html
> 
>   * igt@kms_dsc@dsc-basic:
>     - shard-rkl:          [SKIP][426] ([i915#16361]) -> [SKIP][427] ([i915#14544] / [i915#16361]) +1 other test skip
>    [426]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-3/igt@kms_dsc@dsc-basic.html
>    [427]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_dsc@dsc-basic.html
> 
>   * igt@kms_dsc@dsc-with-bpc-ultrajoiner:
>     - shard-rkl:          [SKIP][428] ([i915#14544] / [i915#16361]) -> [SKIP][429] ([i915#16361])
>    [428]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_dsc@dsc-with-bpc-ultrajoiner.html
>    [429]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_dsc@dsc-with-bpc-ultrajoiner.html
> 
>   * igt@kms_flip@2x-blocking-absolute-wf_vblank:
>     - shard-rkl:          [SKIP][430] ([i915#9934]) -> [SKIP][431] ([i915#14544] / [i915#9934])
>    [430]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_flip@2x-blocking-absolute-wf_vblank.html
>    [431]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_flip@2x-blocking-absolute-wf_vblank.html
> 
>   * igt@kms_flip@2x-flip-vs-panning:
>     - shard-rkl:          [SKIP][432] ([i915#14544] / [i915#9934]) -> [SKIP][433] ([i915#9934]) +5 other tests skip
>    [432]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_flip@2x-flip-vs-panning.html
>    [433]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_flip@2x-flip-vs-panning.html
> 
>   * igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytileccs-downscaling:
>     - shard-rkl:          [SKIP][434] ([i915#14544] / [i915#15643]) -> [SKIP][435] ([i915#15643]) +1 other test skip
>    [434]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytileccs-downscaling.html
>    [435]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-32bpp-ytileccs-downscaling.html
> 
>   * igt@kms_frontbuffer_tracking@fbchdr-suspend:
>     - shard-rkl:          [INCOMPLETE][436] ([i915#16056] / [i915#17984]) -> [SKIP][437] ([i915#15989])
>    [436]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_frontbuffer_tracking@fbchdr-suspend.html
>    [437]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_frontbuffer_tracking@fbchdr-suspend.html
> 
>   * igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-shrfb-pgflip-blt:
>     - shard-rkl:          [SKIP][438] ([i915#14544] / [i915#17428]) -> [SKIP][439] ([i915#17428]) +32 other tests skip
>    [438]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-shrfb-pgflip-blt.html
>    [439]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_frontbuffer_tracking@fbcpsr-2p-scndscrn-shrfb-pgflip-blt.html
> 
>   * igt@kms_frontbuffer_tracking@psr-1p-rte:
>     - shard-rkl:          [SKIP][440] ([i915#15102]) -> [SKIP][441] ([i915#14544] / [i915#15102]) +12 other tests skip
>    [440]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_frontbuffer_tracking@psr-1p-rte.html
>    [441]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-1p-rte.html
> 
>   * igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-indfb-draw-mmap-wc:
>     - shard-rkl:          [SKIP][442] ([i915#14544] / [i915#17428] / [i915#1825]) -> [SKIP][443] ([i915#17428] / [i915#1825])
>    [442]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-indfb-draw-mmap-wc.html
>    [443]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-indfb-draw-mmap-wc.html
> 
>   * igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt:
>     - shard-rkl:          [SKIP][444] ([i915#17428] / [i915#1825]) -> [SKIP][445] ([i915#14544] / [i915#17428] / [i915#1825]) +3 other tests skip
>    [444]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-5/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt.html
>    [445]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_frontbuffer_tracking@psr-2p-primscrn-pri-shrfb-draw-mmap-gtt.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-spr-indfb-move:
>     - shard-rkl:          [SKIP][446] ([i915#14544] / [i915#15102]) -> [SKIP][447] ([i915#15102]) +17 other tests skip
>    [446]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-spr-indfb-move.html
>    [447]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-spr-indfb-move.html
> 
>   * igt@kms_joiner@basic-force-ultra-joiner:
>     - shard-rkl:          [SKIP][448] ([i915#14544] / [i915#15458]) -> [SKIP][449] ([i915#15458])
>    [448]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_joiner@basic-force-ultra-joiner.html
>    [449]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_joiner@basic-force-ultra-joiner.html
> 
>   * igt@kms_joiner@invalid-modeset-force-big-joiner:
>     - shard-rkl:          [SKIP][450] ([i915#14544] / [i915#15459]) -> [SKIP][451] ([i915#15459])
>    [450]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_joiner@invalid-modeset-force-big-joiner.html
>    [451]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_joiner@invalid-modeset-force-big-joiner.html
> 
>   * igt@kms_panel_fitting@atomic-fastset:
>     - shard-rkl:          [SKIP][452] ([i915#14544] / [i915#6301]) -> [SKIP][453] ([i915#6301])
>    [452]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_panel_fitting@atomic-fastset.html
>    [453]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_panel_fitting@atomic-fastset.html
> 
>   * igt@kms_pipe_stress@stress-xrgb8888-yftiled:
>     - shard-rkl:          [SKIP][454] ([i915#14544] / [i915#14712]) -> [SKIP][455] ([i915#14712])
>    [454]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_pipe_stress@stress-xrgb8888-yftiled.html
>    [455]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_pipe_stress@stress-xrgb8888-yftiled.html
> 
>   * igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier-source-clamping:
>     - shard-rkl:          [SKIP][456] ([i915#14544] / [i915#15709]) -> [SKIP][457] ([i915#15709]) +2 other tests skip
>    [456]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier-source-clamping.html
>    [457]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_plane@pixel-format-4-tiled-bmg-ccs-modifier-source-clamping.html
> 
>   * igt@kms_plane@pixel-format-yf-tiled-ccs-modifier:
>     - shard-rkl:          [SKIP][458] ([i915#15709]) -> [SKIP][459] ([i915#14544] / [i915#15709])
>    [458]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@kms_plane@pixel-format-yf-tiled-ccs-modifier.html
>    [459]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_plane@pixel-format-yf-tiled-ccs-modifier.html
> 
>   * igt@kms_pm_backlight@bad-brightness:
>     - shard-rkl:          [SKIP][460] ([i915#12343] / [i915#14544] / [i915#5354]) -> [SKIP][461] ([i915#12343] / [i915#5354])
>    [460]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_pm_backlight@bad-brightness.html
>    [461]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_pm_backlight@bad-brightness.html
> 
>   * igt@kms_pm_backlight@brightness-with-dpms:
>     - shard-rkl:          [SKIP][462] ([i915#12343]) -> [SKIP][463] ([i915#12343] / [i915#14544])
>    [462]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@kms_pm_backlight@brightness-with-dpms.html
>    [463]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_pm_backlight@brightness-with-dpms.html
> 
>   * igt@kms_pm_dc@dc5-psr-suspend-resume:
>     - shard-rkl:          [SKIP][464] ([i915#14544] / [i915#16914]) -> [SKIP][465] ([i915#16914])
>    [464]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_pm_dc@dc5-psr-suspend-resume.html
>    [465]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_pm_dc@dc5-psr-suspend-resume.html
> 
>   * igt@kms_pm_dc@dc6-psr:
>     - shard-rkl:          [SKIP][466] ([i915#14544] / [i915#15948]) -> [SKIP][467] ([i915#15948])
>    [466]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_pm_dc@dc6-psr.html
>    [467]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-2/igt@kms_pm_dc@dc6-psr.html
> 
>   * igt@kms_pm_dc@dc9-dpms:
>     - shard-rkl:          [SKIP][468] ([i915#15739]) -> [SKIP][469] ([i915#14544] / [i915#15739])
>    [468]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-5/igt@kms_pm_dc@dc9-dpms.html
>    [469]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_pm_dc@dc9-dpms.html
> 
>   * igt@kms_pm_rpm@dpms-lpsp:
>     - shard-rkl:          [SKIP][470] ([i915#15073]) -> [SKIP][471] ([i915#14544] / [i915#15073])
>    [470]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-3/igt@kms_pm_rpm@dpms-lpsp.html
>    [471]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_pm_rpm@dpms-lpsp.html
> 
>   * igt@kms_pm_rpm@package-g7:
>     - shard-rkl:          [SKIP][472] ([i915#15403]) -> [SKIP][473] ([i915#14544] / [i915#15403])
>    [472]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@kms_pm_rpm@package-g7.html
>    [473]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_pm_rpm@package-g7.html
> 
>   * igt@kms_psr2_sf@fbc-pr-overlay-plane-update-sf-dmg-area:
>     - shard-rkl:          [SKIP][474] ([i915#11520]) -> [SKIP][475] ([i915#11520] / [i915#14544]) +2 other tests skip
>    [474]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_psr2_sf@fbc-pr-overlay-plane-update-sf-dmg-area.html
>    [475]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_psr2_sf@fbc-pr-overlay-plane-update-sf-dmg-area.html
> 
>   * igt@kms_psr2_sf@psr2-cursor-plane-move-continuous-exceed-sf:
>     - shard-rkl:          [SKIP][476] ([i915#11520] / [i915#14544]) -> [SKIP][477] ([i915#11520]) +2 other tests skip
>    [476]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_psr2_sf@psr2-cursor-plane-move-continuous-exceed-sf.html
>    [477]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_psr2_sf@psr2-cursor-plane-move-continuous-exceed-sf.html
> 
>   * igt@kms_psr@psr2-cursor-blt:
>     - shard-rkl:          [SKIP][478] ([i915#1072] / [i915#9732]) -> [SKIP][479] ([i915#1072] / [i915#14544] / [i915#9732]) +10 other tests skip
>    [478]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_psr@psr2-cursor-blt.html
>    [479]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_psr@psr2-cursor-blt.html
> 
>   * igt@kms_psr@psr2-sprite-mmap-cpu:
>     - shard-rkl:          [SKIP][480] ([i915#1072] / [i915#14544] / [i915#9732]) -> [SKIP][481] ([i915#1072] / [i915#9732]) +8 other tests skip
>    [480]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_psr@psr2-sprite-mmap-cpu.html
>    [481]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_psr@psr2-sprite-mmap-cpu.html
> 
>   * igt@kms_psr_stress_test@invalidate-primary-flip-overlay:
>     - shard-rkl:          [SKIP][482] ([i915#15949]) -> [SKIP][483] ([i915#14544] / [i915#15949])
>    [482]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@kms_psr_stress_test@invalidate-primary-flip-overlay.html
>    [483]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@kms_psr_stress_test@invalidate-primary-flip-overlay.html
> 
>   * igt@kms_rotation_crc@bad-pixel-format:
>     - shard-dg2:          [SKIP][484] ([i915#12755] / [i915#15867]) -> [SKIP][485] ([i915#15867])
>    [484]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-3/igt@kms_rotation_crc@bad-pixel-format.html
>    [485]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-11/igt@kms_rotation_crc@bad-pixel-format.html
> 
>   * igt@kms_rotation_crc@primary-rotation-270:
>     - shard-dg2:          [SKIP][486] ([i915#15867]) -> [SKIP][487] ([i915#12755] / [i915#15867])
>    [486]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-11/igt@kms_rotation_crc@primary-rotation-270.html
>    [487]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-8/igt@kms_rotation_crc@primary-rotation-270.html
> 
>   * igt@kms_rotation_crc@primary-yf-tiled-reflect-x-90:
>     - shard-dg2:          [SKIP][488] ([i915#15867] / [i915#5190]) -> [SKIP][489] ([i915#12755] / [i915#15867] / [i915#5190]) +1 other test skip
>    [488]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-dg2-11/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-90.html
>    [489]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-dg2-8/igt@kms_rotation_crc@primary-yf-tiled-reflect-x-90.html
> 
>   * igt@kms_vrr@seamless-rr-switch-virtual:
>     - shard-rkl:          [SKIP][490] ([i915#14544] / [i915#9906]) -> [SKIP][491] ([i915#9906])
>    [490]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-6/igt@kms_vrr@seamless-rr-switch-virtual.html
>    [491]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-4/igt@kms_vrr@seamless-rr-switch-virtual.html
> 
>   * igt@prime_udl@share-import-addfb:
>     - shard-rkl:          [SKIP][492] ([i915#16420]) -> [SKIP][493] ([i915#14544] / [i915#16420])
>    [492]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-7/igt@prime_udl@share-import-addfb.html
>    [493]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@prime_udl@share-import-addfb.html
> 
>   * igt@prime_vgem@basic-read:
>     - shard-rkl:          [SKIP][494] ([i915#17448] / [i915#3291] / [i915#3708]) -> [SKIP][495] ([i915#14544] / [i915#17448] / [i915#3291] / [i915#3708])
>    [494]: https://intel-gfx-ci.01.org/tree/drm-tip/CI_DRM_19704/shard-rkl-8/igt@prime_vgem@basic-read.html
>    [495]: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/shard-rkl-6/igt@prime_vgem@basic-read.html
> 
>   
>   [i915#10307]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10307
>   [i915#10434]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/10434
>   [i915#1072]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1072
>   [i915#11151]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11151
>   [i915#11520]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/11520
>   [i915#118]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/118
>   [i915#12276]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12276
>   [i915#12313]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12313
>   [i915#12343]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12343
>   [i915#12358]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12358
>   [i915#12454]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12454
>   [i915#1257]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1257
>   [i915#12712]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12712
>   [i915#12745]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12745
>   [i915#12755]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12755
>   [i915#12761]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/12761
>   [i915#13046]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13046
>   [i915#13049]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13049
>   [i915#13356]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13356
>   [i915#13363]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13363
>   [i915#13562]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13562
>   [i915#13566]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13566
>   [i915#13688]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13688
>   [i915#13781]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13781
>   [i915#13809]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13809
>   [i915#13958]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/13958
>   [i915#14098]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14098
>   [i915#14152]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14152
>   [i915#14419]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14419
>   [i915#14544]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14544
>   [i915#14702]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14702
>   [i915#14712]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14712
>   [i915#14888]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/14888
>   [i915#15073]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15073
>   [i915#15102]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15102
>   [i915#15104]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15104
>   [i915#15172]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15172
>   [i915#15243]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15243
>   [i915#15329]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15329
>   [i915#15330]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15330
>   [i915#15403]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15403
>   [i915#15458]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15458
>   [i915#15459]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15459
>   [i915#15500]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15500
>   [i915#15539]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15539
>   [i915#15582]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15582
>   [i915#15643]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15643
>   [i915#15656]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15656
>   [i915#15709]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15709
>   [i915#15739]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15739
>   [i915#15815]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15815
>   [i915#15865]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15865
>   [i915#15867]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15867
>   [i915#15948]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15948
>   [i915#15949]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15949
>   [i915#15989]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15989
>   [i915#15990]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15990
>   [i915#15991]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/15991
>   [i915#16056]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16056
>   [i915#16081]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16081
>   [i915#16182]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16182
>   [i915#16184]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16184
>   [i915#16226]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16226
>   [i915#16348]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16348
>   [i915#16361]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16361
>   [i915#16420]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16420
>   [i915#16471]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16471
>   [i915#16518]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16518
>   [i915#16600]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16600
>   [i915#16644]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16644
>   [i915#16867]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16867
>   [i915#16871]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16871
>   [i915#16914]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16914
>   [i915#16990]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/16990
>   [i915#17076]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17076
>   [i915#17099]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17099
>   [i915#17133]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17133
>   [i915#17147]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17147
>   [i915#17183]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17183
>   [i915#17226]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17226
>   [i915#17285]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17285
>   [i915#17288]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17288
>   [i915#17289]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17289
>   [i915#17291]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17291
>   [i915#17357]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17357
>   [i915#17416]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17416
>   [i915#17427]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17427
>   [i915#17428]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17428
>   [i915#17429]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17429
>   [i915#17430]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17430
>   [i915#17431]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17431
>   [i915#17432]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17432
>   [i915#17433]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17433
>   [i915#17434]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17434
>   [i915#17448]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17448
>   [i915#17450]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17450
>   [i915#17453]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17453
>   [i915#17454]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17454
>   [i915#17455]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17455
>   [i915#17457]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17457
>   [i915#17458]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17458
>   [i915#17472]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17472
>   [i915#17478]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17478
>   [i915#17479]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17479
>   [i915#17480]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17480
>   [i915#17482]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17482
>   [i915#17483]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17483
>   [i915#17484]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17484
>   [i915#17488]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17488
>   [i915#17489]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17489
>   [i915#17490]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17490
>   [i915#17491]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17491
>   [i915#17492]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17492
>   [i915#17495]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17495
>   [i915#17497]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17497
>   [i915#17498]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17498
>   [i915#17499]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17499
>   [i915#17500]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17500
>   [i915#17502]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17502
>   [i915#17503]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17503
>   [i915#17504]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17504
>   [i915#17505]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17505
>   [i915#17507]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17507
>   [i915#17508]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17508
>   [i915#17510]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17510
>   [i915#17517]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17517
>   [i915#17520]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17520
>   [i915#17521]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17521
>   [i915#17522]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17522
>   [i915#17525]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17525
>   [i915#17526]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17526
>   [i915#17528]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17528
>   [i915#17532]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17532
>   [i915#17533]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17533
>   [i915#17534]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17534
>   [i915#17536]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17536
>   [i915#17538]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17538
>   [i915#17540]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17540
>   [i915#17543]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17543
>   [i915#17547]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17547
>   [i915#17550]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17550
>   [i915#17551]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17551
>   [i915#17552]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17552
>   [i915#17554]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17554
>   [i915#17557]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17557
>   [i915#17567]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17567
>   [i915#17573]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17573
>   [i915#17575]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17575
>   [i915#17576]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17576
>   [i915#17577]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17577
>   [i915#17580]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17580
>   [i915#17617]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17617
>   [i915#1769]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1769
>   [i915#17698]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17698
>   [i915#17701]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17701
>   [i915#17706]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17706
>   [i915#17832]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17832
>   [i915#17833]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17833
>   [i915#17843]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17843
>   [i915#17854]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17854
>   [i915#17880]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17880
>   [i915#17914]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17914
>   [i915#17971]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17971
>   [i915#17984]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/17984
>   [i915#1825]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/1825
>   [i915#2527]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2527
>   [i915#2658]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2658
>   [i915#280]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/280
>   [i915#284]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/284
>   [i915#2856]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/2856
>   [i915#3116]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3116
>   [i915#3281]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3281
>   [i915#3282]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3282
>   [i915#3291]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3291
>   [i915#3297]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3297
>   [i915#3299]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3299
>   [i915#3359]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3359
>   [i915#3555]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3555
>   [i915#3637]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3637
>   [i915#3638]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3638
>   [i915#3708]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3708
>   [i915#3742]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3742
>   [i915#3804]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3804
>   [i915#3828]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/3828
>   [i915#4077]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4077
>   [i915#4103]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4103
>   [i915#4349]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4349
>   [i915#4387]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4387
>   [i915#4525]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4525
>   [i915#4538]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4538
>   [i915#4613]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4613
>   [i915#4817]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4817
>   [i915#4839]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/4839
>   [i915#5190]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5190
>   [i915#5286]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5286
>   [i915#5289]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5289
>   [i915#5354]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/5354
>   [i915#6095]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6095
>   [i915#6230]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6230
>   [i915#6245]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6245
>   [i915#6301]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6301
>   [i915#6524]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6524
>   [i915#658]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/658
>   [i915#6590]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6590
>   [i915#6953]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/6953
>   [i915#7697]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7697
>   [i915#7828]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7828
>   [i915#7882]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7882
>   [i915#7984]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/7984
>   [i915#8228]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8228
>   [i915#8399]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8399
>   [i915#8428]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8428
>   [i915#8516]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8516
>   [i915#8708]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/8708
>   [i915#9323]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9323
>   [i915#9340]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9340
>   [i915#9683]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9683
>   [i915#9723]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9723
>   [i915#9732]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9732
>   [i915#9906]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9906
>   [i915#9934]: https://gitlab.freedesktop.org/drm/i915/kernel/-/issues/9934
> 
> 
> Build changes
> -------------
> 
>   * Linux: CI_DRM_19704 -> Patchwork_179737v6
> 
>   CI-20190529: 20190529
>   CI_DRM_19704: b841fa3ee2ecdcd28da10327e886c22058464112 @ git://anongit.freedesktop.org/gfx-ci/linux
>   IGT_9231: 9231
>   Patchwork_179737v6: b841fa3ee2ecdcd28da10327e886c22058464112 @ git://anongit.freedesktop.org/gfx-ci/linux
>   piglit_4509: fdc5a4ca11124ab8413c7988896eec4c97336694 @ git://anongit.freedesktop.org/piglit
> 
> == Logs ==
> 
> For more details see: https://intel-gfx-ci.01.org/tree/drm-tip/Patchwork_179737v6/index.html
