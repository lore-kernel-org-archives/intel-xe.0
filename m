Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E14D0606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 15:18:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QtzGyPx2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A9D78112FDD;
	Fri,  4 Dec 2026 15:18:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 012A610E84E
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 15:18:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796397493; x=1827933493;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=liz/NYKBOjUE93VJ2HiLaPE+sG1fV8T20Lly/bdaEOw=;
 b=QtzGyPx2tmsQ2TqAT7BuBlaIhZ+A5M3X49ruuf3lUMPzUuQiCHOPJdwM
 PCy1hhqPURjR0hlMX/1scZaLXm+NO6UaZ8UCeJrWkD3NJBWg2yb3DuzK9
 P5ijLTDGbS+NGuvGKm9Wn9OHpIIK3Kxwet2SbIpyFSq4nO2aRCHvYYR3K
 AluonktRhxJk4Tx4zjfDrthGi7ONuxx57Ho+Eu9ygyLT3o/hZ8GxRbOAz
 UeCAr+eHK2DWhkIg5rCrxasRYdeaHXMZetbQbpi/K6+RWYCWLh9+g1YS6
 bCVb/36tYpAEGnM5PIokNQj2QFXdY3/MRwy3fQ6m9yrWxlukdUvqibh7x Q==;
X-CSE-ConnectionGUID: OT81SUffTsGwmPschLsXGg==
X-CSE-MsgGUID: +XoV+INdQN6olQApTU0T+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5427922"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5427922"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 07:18:13 -0800
X-CSE-ConnectionGUID: 5cZ2kYNQSFqIBdyaAzXpvA==
X-CSE-MsgGUID: jIOKYzHTTbW4yx/SPtsjWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="14391682"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 07:18:13 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 07:18:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 07:18:11 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.16)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 07:18:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ATKOHXWoBMDtIP/ZQo65Rzkyd+LIEF4GpuYC9a0KKLfwg0F9eumt0rX80E5vs/kqjNiuDGObdMumlE6ZCMBhJuCkXqYJpf79DyuAfxzrSRR7jIljrkLc3+uYg4nyoNGQ1Fl8PchHBkULMbD3zHsmqeO2x3OEoTrq+gWEU2xybxgedg/4S/Bqt2CbrNlkhwwv65Pgl+RCipYpdg2990nlXwqRVhfKbO160WT6r8YyRHNjJwKshnbxHa60/L9m7w9PVZQaeSwmaAgS3UpFEwtYtJttY3KPxh549HjBJY9oEFbedRaOWqqf9FxJO2TjG9LeWIHw7XZDu4gDvktHMC5YOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=liz/NYKBOjUE93VJ2HiLaPE+sG1fV8T20Lly/bdaEOw=;
 b=KrPzxzRLUuVevXOKX9zWsn6PdPQbclqYK0mpqaDpKy9v/wy8d0f41ajtRSkJGSlExWLGBuAU2mylTyMN2xBX1369rbdfEvMxXDFosPa8tSSzTxUKbnYHCq1AxdR8bskv4rbXMSqbyxP1VWdlIpHqvtA52RlqeRWnPdizS6PPAaVPndivqjBDyrtN0x1pVMJ1nIwdYp5VxYWU4QIbZOAZA2iFMctiiaViW4e+LrMwFYmv2Ga6QwOm8TWUbi1JZ+JtCutL2DRejk6J7rhBRLVjTErr7bhfMWf/a8lZrK7nqAb9mDc70f/EzoIG5ThsOlQkJzKCBYrV3vlsb2ShxdMWbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA3PR11MB9088.namprd11.prod.outlook.com (2603:10b6:208:57a::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Fri, 4 Dec
 2026 15:18:01 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 15:17:59 +0000
Date: Fri, 4 Dec 2026 10:17:55 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Ruhl, Michael J" <michael.j.ruhl@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Gupta, 
 Anshuman" <anshuman.gupta@intel.com>, "Poosa, Karthik"
 <karthik.poosa@intel.com>
Subject: Re: [PATCH 03/15] drm/xe/hwmon: Use xe_pmt_read() for the PMT
 telemetry
Message-ID: <axLZo_u9I90ajBzA@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-20-rodrigo.vivi@intel.com>
 <CH3PR11MB046149C487FC41AA93629CB25FC14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CH3PR11MB046149C487FC41AA93629CB25FC14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
X-ClientProxiedBy: PH1PEPF00013308.namprd07.prod.outlook.com
 (2603:10b6:518:1::15) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA3PR11MB9088:EE_
X-MS-Office365-Filtering-Correlation-Id: 8b5712cb-63dc-4da2-f5f2-08df5219c81c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|4143699003|261009223027099003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261028144727099003|261026140227099003|261022115727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: 0agHvZPxmvQDYnyHdVlcyDeqtjplpfO0fWYY6zAaUJcRukW0FOU+lePDTCQdvdEYSSeh7vCpN8vlpcpCWwYJ4aw0uEWT0c1MY21ur+Ijm7UMq8EfxusEKsJcedq67EWI6VOlny/6tKd+vzz3nk5y0ESIv5MkVUNc5KlgQ5ewLC4OvhPRnagA2pSW6n0c5Yk9gIo0p98m9GxLBmHkPC6i3cAOpmPOz66TcxiaMEStqux7c7BiFiBEw6gytW8kmzYKAoajHt6eVPVsTVuVr8C4v/9jHUJ+3req2ZPCGxKEiRiZmfgHVmHDFaIWzSDCqPkEtdREaAdHEWy4uj3hVUqkL3HEeajRpI4KFTW13k9SiQsAbfKRuEKyJHbAc/XaZqk40WALw5Ll79ou46dg6n50KtDKlcJE/p47HEMIRG1U7Z1nj0h4zh1MqcFWUs0Mp/d73IEs7Cg9goTVqUqcJfPqfruJVrSMobXInRnEUq4t4aWuYnMh1m5cykZxcioYpNulrQ+04YUT0aGdjrBXtGERsCnNmKR5om0GixI3dZ3c7gEN1DHwf3khGMr6XgCOGdaw/mxbX10ECFXomeRdAN91NFx0rO/JwRAXFzJo+bVNcguBkrDDHhsKeZy+CQVXvarDZmTxcH5DmgOwSQckQrUk0YsVlHJftWvGwfhCz2kHUOA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(4143699003)(261009223027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261028144727099003)(261026140227099003)(261022115727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?/BXywLY0p/Lqc/UvB/gnVc9TqxvmHnUvE+Ss7rP23Ilb2jpOF1u2nY+JC3PW?=
 =?us-ascii?Q?H2/TN2cd2wy4XDzx7f5o3HOPIeoBC5jNEd/+MScnTWsslP1M2IesGlMsoVoy?=
 =?us-ascii?Q?nuDeyhahy9voj7PBnbx8lEGC35Nu2GTBwX7I9CcNnD8KZwaf/N5LKC3Wd8qA?=
 =?us-ascii?Q?JlyymJPbzwbnmMDVJJMdcpi394PiU8ZuiArkuGDEzwT70+qqZ/Q9PCYU5ad1?=
 =?us-ascii?Q?xzWiBBsVXbUgbuyqBdmrBU49ev/2lLkM4ECVU2i6iVTZ8hQ2I/sT8xdDHlnN?=
 =?us-ascii?Q?iu4jLy82NL+geR2d56JDkRZLTWHOkovSZvcjkjOnoh90dnksR85CJBxVzQmz?=
 =?us-ascii?Q?8uG1ozJ1m+C2pj/tEYSyH7FNSxYNxQeLBJI/pRNhkOCKRpUVQS7rcU4DuUJJ?=
 =?us-ascii?Q?it23tIp5h/gfjSwsP8jUo1XzkyemoUDubiApc8UjgxToxfYiIUyRvdSW9kbu?=
 =?us-ascii?Q?h0EXdctMStfU6boDQ5OCslnikQuc+ukXnj6aadDjhPfjjyFfLNhLH3QnEWuy?=
 =?us-ascii?Q?kxCOFj1VMQDS5WMgbsvg7RXwhuahkcleJmP5IofDvg8aEOjgkIrLIkse5Km6?=
 =?us-ascii?Q?knSvSAjOF0xGSpLAstrgN3k/VTE7YD21HhXrcw6XNTeG+XMNKB3EMjnlGexF?=
 =?us-ascii?Q?DwWLxDdEgD1XMEtTr874gGozc9AmACPaKjS0xSnj7LHhPioqVhyFmFIEF5ly?=
 =?us-ascii?Q?o2rdMMPPkZ+mIGmhRWpmRuQ/qWOpApgVLXs1i1mmB2DjWl+RhLG5DEym00df?=
 =?us-ascii?Q?oibvJHaiswHz6TS2039W9Faxix0R1FaaEiC81AXKNf1MD0ZLGTHj3Ak+wXHI?=
 =?us-ascii?Q?AGWabhcRNRLxQoMRIvWzSVirYp72TiENTBtOHfqajLMNJsXybMYOJLA2aZqe?=
 =?us-ascii?Q?9O+ett9+yrJJZSj4BFICJafTDI2mPh8w+8FtYVEvLcOdgGAryYpT87/DmMUZ?=
 =?us-ascii?Q?TS87paO0paHVmEFL24z+Q0B2+rON/FOqqBgKb2eNMfoORH8s1Z3gkMm0rPeR?=
 =?us-ascii?Q?CuE00SS9dpDdswLEfYjSp2kp0FAbXZ8cZrg9B0Jhax6xOE5v9XDa22BkHGZS?=
 =?us-ascii?Q?HYOxEK9kcFMECzrCpV/t3FRSREf1g9KbZm1pGuQllwrbm8uBhlZAn+kuNngP?=
 =?us-ascii?Q?CSDrTQ7d+bLF0+IQ0/dLA2XXTtvI2hzRaiJUgP7ivpg0LQgs/l19QPxujVIP?=
 =?us-ascii?Q?F/lQioCGgyln7UhUVx41HmaNpQJSvesnxYn9nB6GbVJA1DomY1bClHGM6K1L?=
 =?us-ascii?Q?IvEYxIEw1WfrXwgkM5rMWh4gOAh9Aj5zkbzg0TZnpT1uywFrl7S1sdrkQUvk?=
 =?us-ascii?Q?17AIfuYUgoCarm3OFIMGockNqbr4/U0lqMxA3boat1as1oKNEmWzh1UZGFQO?=
 =?us-ascii?Q?cojR5Ipzn27z8G17IP1ABfT4WmlAS3NCgn3TDEbqANSCWTpiXO/3txUJzrF2?=
 =?us-ascii?Q?zNDSYy7EsMZIZJAD6av8W9qlgYSizoTV3A16qRDvn2BNCETL5VBUPajI2GZR?=
 =?us-ascii?Q?qF4jpAYwv63lO5xhk08eBA557eKtTS5lj+FiJsK0n5CIFk3B1eWoAJ25kDfu?=
 =?us-ascii?Q?vbwTKRVNubgzlb5sO6gPZDnU/yHT28hvYHGrPeDBMpQms4cvpqKuuig5n8iu?=
 =?us-ascii?Q?nwOoUIFQcSRcQX/FQbxls6wCyN7XCRr/uB7rkLG6Qs30p0dOof7bsBEC5EsW?=
 =?us-ascii?Q?wIhGvqhdJiulo53aq8nEA6FwpyLZKoIbSI0uSSgtNKh+1uotlb4Sbuz+UqVz?=
 =?us-ascii?Q?cJG2c5LUfw=3D=3D?=
X-Exchange-RoutingPolicyChecked: bou+cMvwu+TrKvmJfiMPWtBhBSUFtdBDqO9JSajdNA04IQI+qiPrlbxSF0uKTA8kRGYXNBhYDvK6y/+mvnmy9APXgL713Trmoxes2TevWwCGLxfazz+LxHjHu1lpqJ78TUDntt1j826gcjEGn54Jg/fcQrymhwsAX6fJd9xr/2KyIh8t/H1jD1hzzSkOk9znvTvumOvO4dzp4wVk3P03ZRUA1cV2cF+MiKfchQj/x7gfppaffvIY4MbUOavyGZM8K4mzTiGo1GZsMkzEgDaEdnfquL4xnx2bwHqbhZBSeOS5Nydct1CpuRCFDEYEyEBgeVIR7uxjbPapmVSEPcOGgg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8b5712cb-63dc-4da2-f5f2-08df5219c81c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 15:17:59.8685 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lAn+cl0hoY8yUP4pU7lYz6bXfrPQwnz1LMsKpOdiosembBo+opI5uQd5imwgrWGAaAwvn48zu/pdsQA0TJtQ+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9088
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 03, 2026 at 04:57:43PM -0500, Ruhl, Michael J wrote:
> 
> 
> >-----Original Message-----
> >From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
> >Sent: Thursday, December 3, 2026 3:10 PM
> >To: intel-xe@lists.freedesktop.org
> >Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Poosa, Karthik
> ><karthik.poosa@intel.com>; Ruhl, Michael J <michael.j.ruhl@intel.com>; Vivi,
> >Rodrigo <rodrigo.vivi@intel.com>
> >Subject: [PATCH 03/15] drm/xe/hwmon: Use xe_pmt_read() for the PMT
> >telemetry
> >
> >Read the BMG energy and fan PWM from the PUNIT telemetry with
> >xe_pmt_read(), instead of getting the GUID first with
> >xe_vsec_get_guid() and then calling xe_pmt_telem_read().
> >
> >No functional change.
> >
> >Cc: Karthik Poosa <karthik.poosa@intel.com>
> >Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> >---
> > drivers/gpu/drm/xe/xe_hwmon.c | 23 +++++------------------
> > 1 file changed, 5 insertions(+), 18 deletions(-)
> >
> >diff --git a/drivers/gpu/drm/xe/xe_hwmon.c
> >b/drivers/gpu/drm/xe/xe_hwmon.c
> >index 152699801e05..e7406337e39e 100644
> >--- a/drivers/gpu/drm/xe/xe_hwmon.c
> >+++ b/drivers/gpu/drm/xe/xe_hwmon.c
> >@@ -805,16 +805,9 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon,
> >int channel, long *energy)
> >
> > 	if (hwmon->xe->info.platform == XE_BATTLEMAGE) {
> > 		u64 pmt_val;
> >-		u32 guid;
> >
> >-		ret = xe_vsec_get_guid(hwmon->xe, &guid);
> >-		if (ret) {
> >-			drm_warn(&hwmon->xe->drm, "PMT device is not
> >available: %d\n", ret);
> >-			*energy = 0;
> >-			return ret;
> >-		}
> >-		ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid,
> >-					&pmt_val,
> >BMG_ENERGY_STATUS_PMT_OFFSET,	sizeof(pmt_val));
> >+		ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0,
> >BMG_ENERGY_STATUS_PMT_OFFSET,
> >+				  &pmt_val, sizeof(pmt_val));
> > 		if (ret != sizeof(pmt_val)) {
> > 			drm_warn(&hwmon->xe->drm, "energy read from pmt
> >failed, ret %d\n", ret);
> > 			*energy = 0;
> >@@ -2633,7 +2626,7 @@ static int xe_hwmon_get_active_table_pwm(struct
> >xe_hwmon *hwmon, int channel, lo
> > static int xe_hwmon_get_pwm_from_pmt(struct xe_hwmon *hwmon, int
> >channel, long *val)
> > {
> > 	u64 pmt_val;
> >-	u32 guid, pwm;
> >+	u32 pwm;
> > 	int ret;
> >
> > 	lockdep_assert_held(&hwmon->hwmon_lock);
> >@@ -2641,14 +2634,8 @@ static int xe_hwmon_get_pwm_from_pmt(struct
> >xe_hwmon *hwmon, int channel, long *
> > 	if (hwmon->xe->info.platform != XE_BATTLEMAGE)
> > 		return -EOPNOTSUPP;
> >
> >-	ret = xe_vsec_get_guid(hwmon->xe, &guid);
> >-	if (ret) {
> >-		xe_warn(hwmon->xe, "failed to read pwm, PMT unavailable:
> >%d\n", ret);
> >-		return ret;
> >-	}
> >-
> >-	ret = xe_pmt_telem_read(hwmon->xe->drm.dev, guid, &pmt_val,
> >-				BMG_FAN_PWM_PMT_OFFSET, sizeof(pmt_val));
> 
> >+	ret = xe_pmt_read(hwmon->xe, XE_PMT_PUNIT, 0, BMG_FAN_PWM_PMT_OFFSET,
> >+			  &pmt_val, sizeof(pmt_val));
> 
> Is this BMG only, or is the same for CRI?

BMG only, as before: xe_hwmon_get_pwm_from_pmt() returns -EOPNOTSUPP on
other platforms, and this patch does not change that.

I'm addressing all your comments and going to resend a v2 next week.
Thank you

> 
> M
> 
> > 	if (ret != sizeof(pmt_val)) {
> > 		xe_warn(hwmon->xe, "pwm read from PMT failed: %d\n", ret);
> > 		return ret < 0 ? ret : -EIO;
> >--
> >2.56.0
> 
