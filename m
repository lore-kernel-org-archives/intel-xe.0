Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFE60606A339
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:19:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Kkq7IRh7
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AD76710F604;
	Mon,  7 Dec 2026 19:19:02 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 34DDA10F5E7;
 Mon,  7 Dec 2026 19:18:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671136; x=1828207136;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=yFHOwHWjo5kPU26ji3SMKILgF7FMRUBOageC8Eq7I6A=;
 b=Kkq7IRh7Kpl13fGdUKqWjI4FZofjrRoRnuU1Un+6gF+Ngrf3bIxloNa9
 z4vDUaodkyVAHzG3iwUaHRZjLobmkF6O3UKLkGjJENLXlpjN7BRG3DMVq
 SBqrKNMbUlvPeiBCI7cOhsiZrmxpnooVBolkJ4vuLKLn2FzWyfwUlYFre
 aUw3X39bJi1pMLNejQtp9eATF2vIDp2rS5QVnDvJaBknAGsbvmXsaVi8V
 wxmigWTVIBPB436Fj4H1L0hZlxFTKBiA3ml+6y9bjxWT6kYJhfWOi0dPL
 wwIZ7Xm0LyOE93SF+RfaFJ58fVOlBEKw0i4Misk7MbREoJZmX4incf4bD A==;
X-CSE-ConnectionGUID: 3oEDYchgTSWOKk2+LOmW1A==
X-CSE-MsgGUID: pCkPDOgUTDeBeNFR3QrzKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="53708"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="53708"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:18:56 -0800
X-CSE-ConnectionGUID: YRN728FHSbaJujb1TznJoA==
X-CSE-MsgGUID: +r5xV0QmQwakSJ2rUJLAaQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14793328"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:18:56 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:18:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:18:55 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.15) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:18:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AGpPwgyQLXuggPWJbc/IxEkfsKm9hZQlVnaF4A8DB6VBiAbaifjkTTMVyKLXwy3xi4YMLIu/HlaumVVLToir6Z08xZ/mk/QSJ/mrXxNZ6TQkyB4ovvvUc8o0p/lQAOHCTQnSBb4dMGsK+Vk3hPhN24yPXXWaZU8pgrJXrppumniVlP3iQuANlcuUJbYfs1OJsrYAeZLK6IJCna6H5Blq5kV6ouuG6f9FA9954NJ2tuZV9SeumCqPbURfJTDzQu7lOTAGJF10UPqPaDGFqBXhKciPuU4mktKntQOx5pgYtkiq0zE5LOpz0BFC/HPl2uMP6sGC7qgH6TzO68AUOA3qsw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cyFDHtAcPpq0VX7TP/3i+sUIaBtP0PCPtK6yBspTyLo=;
 b=idXB1FqFqpIf1kzBK8e4yJMvJrPFsirl5H/jA0ZawAFknr31q443MuWXAznpvlk6nwesxGRUaLUKhtT35AD9sBxQ/Kc4WONjl96b0Z+N5FZxqWpGP9DPJh0QS6PJdI/DSLzXiGu92Pw9GYLnnaZQiG9cMN1iKVWJTXUjckwcM90jdbuQbf5nbD3MIfrUfUBsTI0AsajbLPKVu1QkahIHd4URyTaC0DYYBxUJ0IFiN1ck+be7goa2jSZg9YrrFGFai1JpyM+L2VRuFM0hbwG7zF5mz6gy2hj8MXoOvhIBq4MBK4F0tqLiuVfUfSEcO9zOuNVctpvbhNwIPIGXikrPpA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by DS7PR11MB6038.namprd11.prod.outlook.com (2603:10b6:8:75::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 19:18:52 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:18:52 +0000
Date: Mon, 7 Dec 2026 21:18:47 +0200
From: Imre Deak <imre.deak@intel.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 11/13] drm/i915/ddi_mgr: Verify and restore DDI
 allocations after runtime resume
Message-ID: <axcGl-NDTMSqLamR@ideak-desk.lan>
References: <20261126100755.1252635-1-imre.deak@intel.com>
 <20261126100755.1252635-12-imre.deak@intel.com>
 <ba22619bb6a72f0148c62f1ce123fc5c67c37f53@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <ba22619bb6a72f0148c62f1ce123fc5c67c37f53@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GVZP280CA0057.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:271::11) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|DS7PR11MB6038:EE_
X-MS-Office365-Filtering-Correlation-Id: 0f5de1cf-64bb-4364-8565-08df5496edfd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|261009221227099003|261021121427099003|261009223027099003|261021123027099003|261102123227099003|22082099003|18002099003|56012099006|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: W0MhsDlevSgSY0K1dMNJsuiaTprUf+i/56wjIBbiSR/IbJ125vF58vp6d1tSplD0s9a61n8GGpCb3Umh+923lgxkmHwj+t/ejaBeRhvQlAr/1ifo7yk7DjCQCIrYzgOBADrEmQ1sV4S4z1a7bSiUn1rP7gYrpOmm6xRYR3Ru37pKp+8NOe+scvt704mbg3+JgBHWX/xJ+Yl5sneIXOqCF1P6cELw5LKdWddIMiXLwNeBv1mL7qxa0XV8kDYAzCT5kMnt4xW9Oza2RipCASuoKJe+2/R0SyW5iolHkct7GZHDb5CplCwhwB0oocInnHBD70VD/vW+mBobapDC9HqlI54gIatSNKOKm0Qt2OfHOcK43XeYM4q0JvMzA0UJnQFPaal8DpSK1G5M/ElLgQ1YZF08uqcQsqllb2YJyO7jxz/WwPgafev3v5YMwyNJXiXqgDL9j2V6cE2UIkhPY8d4xkiHARANmm52T1lm5qlVq2q7ypBHdxbAkvOiIXx1MjdKGa4fKZ3cCW5rBgrJqh7r2ZPVAgDMklxazpiSm3N7Lj/+AknrAbh6sbJaK+YJj9pmMsWARdpJCSsWH6zmcpzAgiQ4lVfE+Y20lWERmE2qMwXF/uwyQrlzOJGXHCVWBt3/0/kf0a6NeT88GmFw0HaaBDjxrX0lSXCqkUkQqTmUioU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(261009221227099003)(261021121427099003)(261009223027099003)(261021123027099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?/loGtaSCqze/EvhzqQcHXI3w4gOyck5J4y2r6oWCHsU1qJCAJdsOaGvE3f?=
 =?iso-8859-1?Q?lJgCm2VMpadcGccd74xO/8XZWl9urwNZ0lDfsIwn0JdL1Led3TOh7DrO7A?=
 =?iso-8859-1?Q?3TgcdK96hnHBJY5RHvNaOezUJFZnaV/ZH20BdQyksQi+uXZlNpQUiXL7hg?=
 =?iso-8859-1?Q?0wluHCamd2ldDz158NFMO+jstRNzUBU8oh7lCEAhXq3H7Zl+QZ6RoIwESP?=
 =?iso-8859-1?Q?9yhGYaREjvbA2VbUbkFcV0QE7oQ+q4cTrgufHDtakYxl2wJbWWKF99aScd?=
 =?iso-8859-1?Q?YfpsAeiwNfHUEH2+67FdAfIAPz49cGpfDYg+3DvhZMz9o47UKSoeN/6GgT?=
 =?iso-8859-1?Q?7X4rh0efYV3EGsBqAQAwd5vvB+k0m2Zqznl+F0lJtCLVoEc5td/yAqkjpM?=
 =?iso-8859-1?Q?743e0xypognFZXXOebJi86vLCRJvksFgU1gqritikfiLujvUkYAnwK2uhr?=
 =?iso-8859-1?Q?SjHMNuasnhCzYsOasJWCv7PQz+OG6XhWOt3Se7pgktz/R07zM8C1t8HxVm?=
 =?iso-8859-1?Q?yYwsEW+xAocB0XwD8Ec9+oxzFjGmLEkbwTwqM52auOzy2Umh2deMnkQD+z?=
 =?iso-8859-1?Q?pRLK9OIUKB2yXWZPxlA4ueGxESU8mTlM/6PdNlKJQzRz7SR33fbULpwgTW?=
 =?iso-8859-1?Q?R7HiKgmSuU24mBN8K3N3djcizHtq0Ig5XPax2V4QUFnVwNZ1cO0/Da6fNJ?=
 =?iso-8859-1?Q?TkfdKc9z8MygXz29+Gud7HsC5VyiuWC0MWwanVgoX0HqlYjlOKvfKcJHIx?=
 =?iso-8859-1?Q?dE9k7jPBth0J0SPkMCh8IbBz1KRXOmJCwYB5bP+m9t7GPH/hD7SB+h1Tsf?=
 =?iso-8859-1?Q?w8N0b4FgmJDdc9kCh3SnwB8Uw5eXPbycyuJDTdv4cGhb0Mhjh4rMkzYvgV?=
 =?iso-8859-1?Q?JA9VUb0kcJ7a6+2RhMmlS5czp9pnvOgyDHgKPlOesMDHXUtZcs4Yk/+jfJ?=
 =?iso-8859-1?Q?sPygk/1/l6E+eymTAgzftVdVu6bjSILBYSiz1S4uVjfEH2w0hR/Nkxxezn?=
 =?iso-8859-1?Q?nqwjs1PHbIJPD9EX0I98s39dQ7gYUJC1OuYnSfl7UNvcq/L6DiXa9B4+Pk?=
 =?iso-8859-1?Q?iJdoDf7P6sfVElVeP1fdhB2Xm36wifEPEqrZOZ4E87kpzZpSVYBQE6c+Qn?=
 =?iso-8859-1?Q?ltTpNqDCJimShTaYzdgg1mxnXXPTuvr5dRcJmUFDcFBuLMNt+jy55e5SpU?=
 =?iso-8859-1?Q?QMxCjP8dJ6dq6LAsQHff3KywuUtnRCe9wRSt19pjngsawPbEXjOfDxHnDM?=
 =?iso-8859-1?Q?cDZvJ3v6/1Nn68HqOD11bguoGuySzjT96WIaBSvL9SPrJBf+I1NxY6XJRf?=
 =?iso-8859-1?Q?L6LXcvY6g/kK6OQ/HLiWKfGH9uGChvY3sJcKKetOwjYpcpAFtn6qyVakrV?=
 =?iso-8859-1?Q?zl+uftUJl9Psq2OHZ+7yoQGPz5/LaqaZgTROEqsVOI+6HI403BLVTf1ZrD?=
 =?iso-8859-1?Q?amG0xRe9eEORdUGboc70h0QaUdLTdOHj+2xUke8A33v/MS/z49a5sMyIbe?=
 =?iso-8859-1?Q?QuuHqC6sDWjG9eeKwzNL8p/PUObRQERUXQ5OqmqOcO2CS8sfRxOAMlG3a9?=
 =?iso-8859-1?Q?xof0nHJjeWJf9kwp+GPc38aVd0hMvXHfj498wSJmrK91PNuvyHZ9fRlNSN?=
 =?iso-8859-1?Q?sujGKBAL600OCTmDrxG2pZa/wTPGHhscARtpHu56Ak7ylwzKVWT0ACncNt?=
 =?iso-8859-1?Q?LMRN62VDf3ncTM58AmLWczY8lP/5mxfzBVWupRFTbI/aSG4kSyYC33IX52?=
 =?iso-8859-1?Q?AJxoA3QdsxRwqTRDVXX/CdWGLFnjew8IikfK0bdjUlr4P36kh91V9KJBi+?=
 =?iso-8859-1?Q?c9NJbn8k/w=3D=3D?=
X-Exchange-RoutingPolicyChecked: oOQ5axHJBQd0yr8Cld7blRj8KBM8siqk9TneLr3rs1b90oRoh/LWlJ4JzLdxEhB6iwjZ2ON3usD3cuOXMtK1YlyN61Qyi2JgSmVOLnafC1VxxACrUaUWsoVk4Vf1DN6oyfvjTSsqbwIydNA3pIRQ0AjRL4qJ752Y5M/LJPwSFNVUDfT6jRJRLrhGJSFUcb4G5xPdDi9aPX+48WItrA5xoqKFLaFkwHCKi8a3PBItWq5IJVYgo0YP2Nmzdb0rJmhA4V2ZFOY3ZOVXUDrZP/IkyBd6l1BQfomIm8SL8oZJNpqBXLhdOJj2nU55twwhwLQBtVt/bfl5Le/LhGXz0RrSoQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0f5de1cf-64bb-4364-8565-08df5496edfd
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:18:52.7231 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: bbeza3HMVL9y/mEjSKAF8+YKpFTbcd7IVn3DZNgkMRq72SvJ1FZtE9Xy3hCSI1/q5T4ERjrLz7EqGz6PFS8Mww==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6038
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
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 03:25:16PM +0200, Jani Nikula wrote:
> On Thu, 26 Nov 2026, Imre Deak <imre.deak@intel.com> wrote:
> > Check that the IOM resource pool and recorded legacy PHY assignments are
> > preserved across runtime suspend. Restore missing legacy assignments to
> > their original DDIs when those DDIs are free and the PHYs have no other
> > assignment.
> >
> > Firmware may reuse a legacy DDI while the device is suspended. Track
> > allocations that could not be restored separately from the saved routes,
> > and report their connectors as disconnected until the allocations can
> > be restored. Reject enabling these connectors, including when the loss
> > is discovered by the commit's runtime resume, while allowing them to be
> > detached.
> >
> > Signed-off-by: Imre Deak <imre.deak@intel.com>
> > ---
> >  drivers/gpu/drm/i915/display/intel_ddi_mgr.c  | 123 ++++++++++++++++++
> >  drivers/gpu/drm/i915/display/intel_ddi_mgr.h  |   2 +
> >  drivers/gpu/drm/i915/display/intel_display.c  |  12 +-
> >  .../drm/i915/display/intel_display_driver.c   |   3 +
> >  drivers/gpu/drm/i915/display/intel_tc.c       |  33 ++++-
> >  drivers/gpu/drm/xe/display/xe_display.c       |   3 +
> >  6 files changed, 174 insertions(+), 2 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > index 236146a37fc34..8f32e7c8dff27 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
> > @@ -1,6 +1,7 @@
> >  // SPDX-License-Identifier: MIT
> >  /* Copyright © 2026 Intel Corporation */
> >  
> > +#include <linux/compiler.h>
> >  #include <linux/iopoll.h>
> >  #include <linux/seq_buf.h>
> >  #include <linux/string.h>
> > @@ -45,6 +46,7 @@ struct intel_ddi_mgr {
> >  	struct intel_ddi_route route[INTEL_DDI_MGR_NUM_PORTS];
> >  	u8 ddc_pin[INTEL_DDI_MGR_NUM_PORTS];
> >  	u8 pool_ddi_mask;
> > +	u8 disabled_ddi_mask;
> >  	u8 legacy_phy_mask;
> >  	u16 ddc_pins;
> >  	bool has_hdmi;
> > @@ -101,6 +103,16 @@ bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi)
> >  		display->ddi_mgr->pool_ddi_mask & BIT(ddi - PORT_TC1);
> >  }
> >  
> > +bool intel_ddi_mgr_is_ddi_disabled(struct intel_display *display, enum port ddi)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +
> > +	if (!mgr || ddi < PORT_TC1 || ddi > PORT_TC4)
> > +		return false;
> > +
> > +	return READ_ONCE(mgr->disabled_ddi_mask) & BIT(ddi - PORT_TC1);
> > +}
> > +
> >  bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display)
> >  {
> >  	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > @@ -165,6 +177,9 @@ bool intel_ddi_mgr_aux_available(struct intel_encoder *encoder)
> >  {
> >  	struct intel_display *display = to_intel_display(encoder);
> >  
> > +	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
> > +		return false;
> > +
> >  	if (!intel_ddi_mgr_is_pool_ddi(display, encoder->port))
> >  		return true;
> >  
> > @@ -193,6 +208,9 @@ bool intel_ddi_mgr_connector_available(struct intel_connector *connector)
> >  		return true;
> >  
> >  	encoder = &dig_port->base;
> > +	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
> > +		return false;
> > +
> >  	if (connector->base.connector_type == DRM_MODE_CONNECTOR_HDMIA)
> >  		return intel_ddi_mgr_is_legacy_pool_encoder(encoder) &&
> >  			(intel_bios_encoder_supports_hdmi(encoder->devdata) ||
> > @@ -822,6 +840,111 @@ static void update_hpd_sources(struct intel_display *display)
> >  	}
> >  }
> >  
> > +static u8 legacy_ddi_mismatch_mask(const struct intel_ddi_mgr *mgr, u32 resources)
> > +{
> > +	u8 ddi_mask = 0;
> > +	int ddi;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		const struct intel_ddi_route *route = &mgr->route[ddi];
> > +
> > +		if (!(mgr->pool_ddi_mask & BIT(ddi)) ||
> > +		    route->mode != INTEL_DDI_ROUTE_LEGACY)
> > +			continue;
> > +
> > +		if (IOM_DDI_CONSUMER_GET(resources, ddi) !=
> > +		    IOM_DDI_CONSUMER_PHY(route->phy))
> > +			ddi_mask |= BIT(ddi);
> > +	}
> > +
> > +	return ddi_mask;
> > +}
> > +
> > +static u32 restore_legacy_allocations(struct intel_display *display, u32 resources)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	u32 new_resources = resources;
> > +	u32 readback;
> > +	int ddi, slot;
> > +
> > +	for (ddi = 0; ddi < INTEL_DDI_MGR_NUM_PORTS; ddi++) {
> > +		const struct intel_ddi_route *route = &mgr->route[ddi];
> > +		u32 consumer = IOM_DDI_CONSUMER_GET(resources, ddi);
> > +
> > +		if (!(mgr->pool_ddi_mask & BIT(ddi)) || route->mode != INTEL_DDI_ROUTE_LEGACY)
> > +			continue;
> > +
> > +		if (consumer != IOM_DDI_CONSUMER_FREE)
> > +			continue;
> > +
> > +		for (slot = 0; slot < IOM_DDI_NUM_SLOTS; slot++)
> > +			if (IOM_DDI_CONSUMER_GET(resources, slot) ==
> > +			    IOM_DDI_CONSUMER_PHY(route->phy))
> > +				break;
> > +
> > +		if (slot < IOM_DDI_NUM_SLOTS)
> > +			continue;
> > +
> > +		new_resources |= IOM_DDI_CONSUMER(ddi, IOM_DDI_CONSUMER_PHY(route->phy));
> > +	}
> > +
> > +	if (new_resources == resources)
> > +		return resources;
> > +
> > +	intel_de_write(display, IOM_DP_RESOURCE_MNG, new_resources);
> > +	readback = intel_de_read(display, IOM_DP_RESOURCE_MNG);
> > +	if (readback != new_resources)
> > +		drm_err(display->drm,
> > +			"DDIMGR: DDI restore mismatch: requested 0x%08x, read 0x%08x\n",
> > +			new_resources, readback);
> > +
> > +	return readback;
> > +}
> > +
> > +void intel_ddi_mgr_verify_state(struct intel_display *display)
> > +{
> > +	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > +	u8 old_disabled_ddi_mask, disabled_ddi_mask;
> > +	u32 resources;
> > +	int err;
> > +
> > +	if (!intel_ddi_mgr_is_enabled(mgr))
> > +		return;
> > +
> > +	old_disabled_ddi_mask = READ_ONCE(mgr->disabled_ddi_mask);
> > +
> > +	err = iom_lock(display);
> > +	if (err)
> > +		return;
> > +
> > +	resources = intel_de_read(display, IOM_DP_RESOURCE_MNG);
> > +	verify_ddi_counts(display, resources);
> > +
> > +	err = verify_ddi_pool(display, resource_to_pool_ddi_mask(resources));
> > +	if (err)
> > +		goto out;
> > +
> > +	if (!legacy_ddi_mismatch_mask(mgr, resources))
> > +		goto out;
> > +
> > +	drm_dbg_kms(display->drm,
> > +		    "DDIMGR: Legacy DDI allocations changed during runtime suspend: 0x%08x\n",
> > +		    resources);
> > +
> > +	resources = restore_legacy_allocations(display, resources);
> > +
> > +out:
> > +	iom_unlock(display);
> > +
> > +	disabled_ddi_mask = legacy_ddi_mismatch_mask(mgr, resources);
> > +	if (disabled_ddi_mask == old_disabled_ddi_mask)
> > +		return;
> > +
> > +	WRITE_ONCE(mgr->disabled_ddi_mask, disabled_ddi_mask);
> > +	drm_dbg_kms(display->drm, "DDIMGR: Disabled DDIs: 0x%02x -> 0x%02x\n",
> > +		    old_disabled_ddi_mask, disabled_ddi_mask);
> > +}
> > +
> >  static int init_ddi_resource(struct intel_display *display, int ddi)
> >  {
> >  	struct intel_ddi_mgr *mgr = display->ddi_mgr;
> > diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
> > index db10d0e8b3a97..fddd69564b84d 100644
> > --- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
> > +++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
> > @@ -14,8 +14,10 @@ struct intel_display;
> >  struct intel_encoder;
> >  
> >  void intel_ddi_mgr_init(struct intel_display *display);
> > +void intel_ddi_mgr_verify_state(struct intel_display *display);
> >  
> >  bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
> > +bool intel_ddi_mgr_is_ddi_disabled(struct intel_display *display, enum port ddi);
> >  bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display);
> >  bool intel_ddi_mgr_is_legacy_pool_encoder(struct intel_encoder *encoder);
> >  bool intel_ddi_mgr_encoder_has_lane_reversal(struct intel_encoder *encoder);
> > diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> > index 19caae633d29f..1c03e801e21cd 100644
> > --- a/drivers/gpu/drm/i915/display/intel_display.c
> > +++ b/drivers/gpu/drm/i915/display/intel_display.c
> > @@ -68,6 +68,7 @@
> >  #include "intel_cursor_regs.h"
> >  #include "intel_cx0_phy.h"
> >  #include "intel_ddi.h"
> > +#include "intel_ddi_mgr.h"
> >  #include "intel_de.h"
> >  #include "intel_dip.h"
> >  #include "intel_display_driver.h"
> > @@ -6812,7 +6813,16 @@ int intel_atomic_check(struct drm_device *dev,
> >  
> >  static int intel_atomic_prepare_commit(struct intel_atomic_state *state)
> >  {
> > -	int ret;
> > +	struct drm_connector *connector;
> > +	struct drm_connector_state *conn_state;
> > +	int i, ret;
> > +
> > +	/* Runtime resume may have invalidated a DDI after atomic check. */
> > +	for_each_new_connector_in_state(&state->base, connector, conn_state, i) {
> > +		if (conn_state->crtc &&
> > +		    !intel_ddi_mgr_connector_available(to_intel_connector(connector)))
> > +			return -ENODEV;
> > +	}
> >  
> >  	ret = drm_atomic_helper_prepare_planes(state->base.dev, &state->base);
> >  	if (ret < 0)
> > diff --git a/drivers/gpu/drm/i915/display/intel_display_driver.c b/drivers/gpu/drm/i915/display/intel_display_driver.c
> > index c13471a5a10e7..b018608eae032 100644
> > --- a/drivers/gpu/drm/i915/display/intel_display_driver.c
> > +++ b/drivers/gpu/drm/i915/display/intel_display_driver.c
> > @@ -30,6 +30,7 @@
> >  #include "intel_crtc.h"
> >  #include "intel_cursor.h"
> >  #include "intel_dbuf_bw.h"
> > +#include "intel_ddi_mgr.h"
> >  #include "intel_de.h"
> >  #include "intel_display_clock_gating.h"
> >  #include "intel_display_core.h"
> > @@ -962,6 +963,8 @@ void intel_display_driver_pm_runtime_resume_early(struct intel_display *display)
> >  /* after irq resume */
> >  void intel_display_driver_pm_runtime_resume(struct intel_display *display)
> >  {
> > +	intel_ddi_mgr_verify_state(display);
> > +
> >  	/*
> >  	 * On VLV/CHV display interrupts are part of the display
> >  	 * power well, so hpd is reinitialized from there. For
> > diff --git a/drivers/gpu/drm/i915/display/intel_tc.c b/drivers/gpu/drm/i915/display/intel_tc.c
> > index f878494bcb388..e01f367007424 100644
> > --- a/drivers/gpu/drm/i915/display/intel_tc.c
> > +++ b/drivers/gpu/drm/i915/display/intel_tc.c
> > @@ -10,6 +10,7 @@
> >  #include "intel_atomic.h"
> >  #include "intel_cx0_phy_regs.h"
> >  #include "intel_ddi.h"
> > +#include "intel_ddi_mgr.h"
> >  #include "intel_de.h"
> >  #include "intel_display.h"
> >  #include "intel_display_driver.h"
> > @@ -1173,6 +1174,17 @@ static void xelpdp_tc_phy_get_hw_state(struct intel_tc_port *tc)
> >  
> >  	tc_cold_wref = __tc_cold_block(tc, &domain);
> >  
> > +	if (intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port)) {
> > +		tc->mode = TC_PORT_DISCONNECTED;
> > +		drm_dbg_kms(display->drm,
> > +			    "Port %s: skipping PHY readout, legacy DDI allocation unavailable\n",
> > +			    tc->port_name);
> > +
> > +		__tc_cold_unblock(tc, domain, tc_cold_wref);
> > +
> > +		return;
> > +	}
> > +
> >  	tc->mode = tc_phy_get_current_mode(tc);
> >  	if (tc->mode != TC_PORT_DISCONNECTED) {
> >  		tc->lock_wakeref = tc_cold_block(tc);
> > @@ -1195,6 +1207,8 @@ static void xelpdp_tc_phy_get_hw_state(struct intel_tc_port *tc)
> >  
> >  static bool xelpdp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
> >  {
> > +	struct intel_display *display = to_intel_display(tc->dig_port);
> > +
> >  	tc->lock_wakeref = tc_cold_block(tc);
> >  
> >  	if (tc->mode == TC_PORT_TBT_ALT) {
> > @@ -1203,6 +1217,10 @@ static bool xelpdp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
> >  		return true;
> >  	}
> >  
> > +	/* AUX transfers and modesets reject DDIs without their legacy allocation. */
> > +	if (intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port))
> > +		return true;
> > +
> >  	if (!xelpdp_tc_phy_enable_tcss_power(tc, true))
> >  		goto out_unblock_tccold;
> >  
> > @@ -1227,6 +1245,14 @@ static bool xelpdp_tc_phy_connect(struct intel_tc_port *tc, int required_lanes)
> >  
> >  static void xelpdp_tc_phy_disconnect(struct intel_tc_port *tc)
> >  {
> > +	struct intel_display *display = to_intel_display(tc->dig_port);
> > +
> > +	if (intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port)) {
> > +		tc_cold_unblock(tc, fetch_and_zero(&tc->lock_wakeref));
> > +
> > +		return;
> > +	}
> > +
> >  	switch (tc->mode) {
> >  	case TC_PORT_LEGACY:
> >  	case TC_PORT_DP_ALT:
> > @@ -1733,6 +1759,9 @@ bool intel_tc_port_connected(struct intel_encoder *encoder)
> >  
> >  	drm_WARN_ON(display->drm, !intel_tc_port_ref_held(dig_port));
> >  
> > +	if (intel_ddi_mgr_is_ddi_disabled(display, encoder->port))
> > +		return false;
> > +
> >  	if (tc->mode != TC_PORT_DISCONNECTED)
> >  		mask = BIT(tc->mode);
> >  
> > @@ -1880,7 +1909,9 @@ static void __intel_tc_port_lock(struct intel_tc_port *tc,
> >  					  false);
> >  
> >  	drm_WARN_ON(display->drm, tc->mode == TC_PORT_DISCONNECTED);
> > -	drm_WARN_ON(display->drm, tc->mode != TC_PORT_TBT_ALT && !tc_phy_is_owned(tc));
> > +	drm_WARN_ON(display->drm,
> > +		    !intel_ddi_mgr_is_ddi_disabled(display, tc->dig_port->base.port) &&
> > +		    tc->mode != TC_PORT_TBT_ALT && !tc_phy_is_owned(tc));
> >  }
> >  
> >  void intel_tc_port_lock(struct intel_digital_port *dig_port)
> > diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
> > index f757cfad4bd6e..b36a7cc83420d 100644
> > --- a/drivers/gpu/drm/xe/display/xe_display.c
> > +++ b/drivers/gpu/drm/xe/display/xe_display.c
> > @@ -13,6 +13,7 @@
> >  #include <drm/intel/display_member.h>
> >  #include <drm/intel/display_parent_interface.h>
> >  
> > +#include "intel_ddi_mgr.h"
> >  #include "intel_display.h"
> >  #include "intel_display_core.h"
> >  #include "intel_display_device.h"
> > @@ -340,6 +341,8 @@ static void xe_display_disable_d3cold(struct xe_device *xe)
> >  
> >  	intel_dmc_resume(display);
> >  
> > +	intel_ddi_mgr_verify_state(display);
> 
> The direction *must* be to add all of this stuff to display, not diverge
> i915 and xe more.

The reason for keeping it separate is the same as in the next patch.
There moving the display parts to display code would need to change the
order of calls wrt. GEM at least, which I consider out-of-scope for this
patchset; the changes in this patchset may be needed in stable as well.

I added the TODO: code comment based on the above and corresponding to
the one in the next patch here as well.

> 
> 
> > +
> >  	if (intel_display_device_present(display))
> >  		drm_mode_config_reset(&xe->drm);
> 
> -- 
> Jani Nikula, Intel
