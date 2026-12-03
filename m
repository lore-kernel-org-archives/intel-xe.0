Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7E4E606A337
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 21:50:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Iwa/qAIe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id ACF4C10EB6F;
	Thu,  3 Dec 2026 21:50:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C11B310EB5E
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 21:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796334629; x=1827870629;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=NRGHy4kQDGX/FY69PtYQ88k+CznqGN+G1JWykDMegW0=;
 b=Iwa/qAIeQ/9p91w0ShguVpzGv9xsrYJhMZg8iN/XnYK9a3xl5rjbUo+B
 /ssJg/zlGs4pwwoS2yRwow6mVbYhFoLPm/NChrBMmFO8mZdAccJMRELBR
 lSO+GWWjb/gPhLXRbAJLa4X33C6Tl/GPEspqrJe4o2+4nNfsJsqmxyr2G
 9bUD+tPoWoArVJey8rtbXqk8G+N4Puhle4H53c3CQaJrj9DZpi0C8xynU
 W/OeK39OiSGtu/lHDeDC8G1XVXWa1Ymax81HDzMTLdpt+ZAhsQS5AenTl
 QQCAzImXyhBrnJ4Cs68fgd0cs69aLmQBOX0HigTvrBJunpf1/42Tzs5B4 Q==;
X-CSE-ConnectionGUID: xynJvMp3TESY/b82z6bCgw==
X-CSE-MsgGUID: 6OgXjYyySzmIMMeFB7BPSA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5191109"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5191109"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:50:28 -0800
X-CSE-ConnectionGUID: 81Lp7H9rTKC5AyuvoJjIKA==
X-CSE-MsgGUID: rJJy6V37RySqBz6oVAMsRw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14079548"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 13:50:28 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:50:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 13:50:28 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.65) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 13:50:28 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=XU6fBWKqim0ftxy4z0sgHxJWT6tVrL/PUihld2dSLCFQr+Saxw7/O5OYCYASEKConU1BolyEdE+7DRJYTDgy4c/z1Ocb33nBr3tXqbZdzs9UAk7sSqHUy0L27mzBvLNQO+T1/z+qU9Qj3xWxXMQUtp3nbHeozFI5vJL/4lanMDCPXR2cmSQVFmoqcI8hjKoSc/H58PThBWZptuCjb2uonp7G02xY89nI6USjvr6PBiH/HMvLPZMSxrzJLeoIuc2oiMDoryvAaCX2/QW8byYSo+1EL43aUOtsOG4H4g9OzPXQYNZA2rFF141xQOqR/IjFFubnyNrvmmcthKOpa4FvLQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NRGHy4kQDGX/FY69PtYQ88k+CznqGN+G1JWykDMegW0=;
 b=oNgH6lmPsMukvDf8AXIVcCjOzbmGpEjoqGr/FmC6gMUjDZHWPlRZZubaptQRs+TzhFJGfJ2HrtOM3XbSWGPMphKbosILG0nacbU62joxspJxGR6qMNrSwSsdFCS34JX6rVMLeL99nTEqhciCXOhLVMNFy5mveykMSb+FX2sacVb3UPDUNno23fj5oGBZpXh9t7D2azaircYHitTSAnEQKC4NSvB16JisrXV7ek56dg1odiLoe1mQ2Zj+gyH0qOw9K6Q4cxELzkYQTl1CaEN0fZeJuYs8uq2hTg8AjkGd6/0QW9fRjT3tKpri9eVeMN3pSKdUTSeUE/KWmCYiUX7Ulg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB8185.namprd11.prod.outlook.com (2603:10b6:610:159::12)
 by DSWPR11MB9930.namprd11.prod.outlook.com (2603:10b6:8:3a0::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 21:50:26 +0000
Received: from CH3PR11MB8185.namprd11.prod.outlook.com
 ([fe80::443e:8ff8:c5ac:1ac4]) by CH3PR11MB8185.namprd11.prod.outlook.com
 ([fe80::443e:8ff8:c5ac:1ac4%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 21:50:26 +0000
Date: Thu, 3 Dec 2026 13:50:23 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: Stuart Summers <stuart.summers@intel.com>,
 <intel-xe@lists.freedesktop.org>, <thomas.hellstrom@linux.intel.com>,
 <alan.previn.teres.alexis@intel.com>, <fei.yang@intel.com>,
 <anoop.c.vijay@intel.com>, <riana.tauro@intel.com>
Subject: Re: [PATCH 1/2] drm/xe: Add enable_media module parameter
Message-ID: <20261203215023.GO6134@mdroper-desk1>
References: <20261203190926.249488-4-stuart.summers@intel.com>
 <20261203190926.249488-5-stuart.summers@intel.com>
 <20261203205221.GN6134@mdroper-desk1> <axHeEVTBMbue1bWG@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axHeEVTBMbue1bWG@intel.com>
X-ClientProxiedBy: SJ0PR03CA0060.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::35) To CH3PR11MB8185.namprd11.prod.outlook.com
 (2603:10b6:610:159::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB8185:EE_|DSWPR11MB9930:EE_
X-MS-Office365-Filtering-Correlation-Id: 90229a50-7bcc-4e2d-0d78-08df51877086
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|261022075727099003|260925022911599003|261022105027099003|56012099006|261026121527099003|10067099003|11063799006|260925021311599003|260925021911599003|261009223027099003|261021135927099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261022113327099003|261026140227099003|18002099003|22082099003|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: lSfJM8ergO4herjmkd83FOGJp+x+MsPBjWsbO13LMT7+DFPKYNdH3lAeK/ejVF1XoQO8977yTYFkm++hFtKHwoh/51d8Hc0tNEdStPj3iL8fkrTTNiVdr0ZuLrxs/QIgD0JXVU0iHBCxB7AHVohFKGe1sQBni9nFul94CQagH+lvwA6dzRH3Z3FmYszU9sZkoqgwxZkuSGn1MxgtXY3JyBOgQCMfbAM2998Gn0o5VgF2vS0YhLLbIa802EmPNbUVtrzzBkjD8NlMUPMabJ5OSQRuOvU9YyTB3pfsDbOopyuq6lICkaGnZIYnFNQoPtrqfhSkMfpYe4hpwn2kdjF+RLZV03cDyzj21PPGV9IGwwgu1VvhkyN9ta+mGOuc3htH9y+0QKkLqRNVbBlkfeLOUiWROUtfU2vH/9aBtGjWhAERtXQOKd9mEkS96PAQEgFF4ZxFc3qsop++OIKWgMgpVDrD/q3LAp8GDdpOT/lzdy7ZzlPt8YkjzwPoKV+6OLaIVekK4kdm66bpK8r7+oJrHlqJuOEiAeXcfCuubhpMWPqTZmRwqwY+NoEpbmyWMAvA9599wq7WYBAVlPY3N6dsQMwelSzQIqW7cB3yHkGm2VG0jjZKe4+cJjrxbm2a8DWC
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB8185.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(261022075727099003)(260925022911599003)(261022105027099003)(56012099006)(261026121527099003)(10067099003)(11063799006)(260925021311599003)(260925021911599003)(261009223027099003)(261021135927099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022113327099003)(261026140227099003)(18002099003)(22082099003)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?oj6gYkDw51KyisWpqJ44p7XlDJ1Xk3I75qNd+Fygv3/Bewpm8uaBEKx/Lv3g?=
 =?us-ascii?Q?9FCkfuZbrwHseCLe1xPP/bah2CXcJWzKkmPo1D+OldGx4M/CUHXtI8t0lIm4?=
 =?us-ascii?Q?hdfIiH2vVbTROxsNkd7O8hLHDdr+Emgc9u27231CUYVQdnmFnrR8pXzc8DMf?=
 =?us-ascii?Q?0SFGuwjgZBmc5+nygS14CK40FRDDGeUdpy/WB12zDMMdvHYhlcMkmkGUw0Lw?=
 =?us-ascii?Q?iai5irNxLrcfMLGVEKrzMuhVGXrfEN4xafdha5J3/0RrIG8jdOIj6GwIyipz?=
 =?us-ascii?Q?6cLUpQjwga4LUI2NUSVLajzSmwh4hBM5YM/rRi0k0UCbaFsk2baqIY8RMasb?=
 =?us-ascii?Q?2CIKd6y7rrqY/IEq55diX5VUqhhdyh+FAW7QU8drHvzJ5fihayX6b2ZEI6A7?=
 =?us-ascii?Q?KLhGDusEsnJ6xwaDgvN+PazybWB4ceZQe1X5ymZC3O6b6M/Bjgf2ERBDDzGh?=
 =?us-ascii?Q?KnpuXX+D2NQZC7A0ThePReR3K+NBjMUDajy5lt/we6vzUzCs79fcX8fbaHoY?=
 =?us-ascii?Q?BpNOkaOjDVnzfFcnTjYsfFKJGL5UbjMKuj3P1m6Oo4aEJ2I3DmCB8SVAB6N/?=
 =?us-ascii?Q?vDOxb2uGvi7jo12U6aZlDffgjgHEH2L9gs/NvNofhAO7lHUWCfU19ePsUuNp?=
 =?us-ascii?Q?4OnmIlZ+KJaZSLujs9hQEw5xc/vReNcT7G8CJLa5mZ72lJufbg3uVq5EWLPf?=
 =?us-ascii?Q?Am3EK0Ab6Qg6cwT8QhJ3JACwZEQMnGboU9edseccfhVwQg2v5dQU8LGZNfNJ?=
 =?us-ascii?Q?vpHXC8rXxkuQq8Lirjrdb8RXX9+xSKGu5t/5CqeMWCLIqTv93VOwXRrsw+27?=
 =?us-ascii?Q?reBHNOmuTiexSAMIaiMXcvOBiBrCe3lS5XfSoO5xUWRQeU0GIeY6VhWd+bEG?=
 =?us-ascii?Q?NNrXdL1yZhnsTThvN038xNdeEuBZMFKTi6kEKOJJRNZO1hl27fnJZBKgmbzw?=
 =?us-ascii?Q?sTI4dbqLDRXDmQCwpAkv2opx6bMxJBrTqfY9U7i6TqZGQ9sYAoSG1YPyHrm2?=
 =?us-ascii?Q?Gb/uj822+Z4i6v1xLalUujhtfWW+sa78jva8lVfMY8KwjEFQX+upWY9o2wHu?=
 =?us-ascii?Q?8I7empMRq2go/A2Tgr1aQcH/RLafZx9m6WINHVX9IHdUDv4HA1F6pdC/hINk?=
 =?us-ascii?Q?iGrN9fVbmYriuPisStETMMKBMx87xdkGbSctbZqxB6Xmme5fHMVZv0yM+JuM?=
 =?us-ascii?Q?Gai3udGZyB9U5kZ3wzOcqfayjbxq7jEkG6b4BBnO47dpKgdGLUVFpaSnyR4g?=
 =?us-ascii?Q?5qTwHjcbf9JSYniWpOSU0JpWu+gkXg7JkdlprpyrmXtVh3k/ubaZYGX2jyL5?=
 =?us-ascii?Q?8w1vSm8VlacgMRqp96Xm6fMdolU3j8CVmmvRw8G9Uqr4vrDnT5vPOPQ+uaIt?=
 =?us-ascii?Q?otNTCwRZrhzvVlSsTy7XABQdtFMns9GjMuoevtsOubOtfSBSlhHJsr7UahRL?=
 =?us-ascii?Q?2klEWN2cu3wCqnj+BmG2L3VKLJi9h7ZQLXZ5QKabE7EGVommIJwk6XX1Xh1E?=
 =?us-ascii?Q?zniLObu4km7cptz1YGTeakJ4rb5iS1sY2uxcYsf9SCNcyYyicsupsvYdRoMw?=
 =?us-ascii?Q?j25wwtZGJm54AjXVenyS0hZlSiPoXdeKeMge+NrwC3F83Ga9AdL/gCz/6pWC?=
 =?us-ascii?Q?oCK4X+S/nDEpiLq4aItWe54yH2sJ3lY3NEt1G9kRiLxC3BeyMbDX4lGQ2TwK?=
 =?us-ascii?Q?7NCHTI9PFYKdpn5B2lgtG5ofQVkWfcC7NCd9ouDSmp6/2caI8qKBLx6/05t5?=
 =?us-ascii?Q?ZWruOz410IhrX789VbbFScYlmA4R4mE=3D?=
X-Exchange-RoutingPolicyChecked: YL0hdiKtkd2YPy5/aYz74u6yX83secANyjUuexjpsoCCDhR+HJ2JnLp2x7kk5NX8x/WTrQOYHf1iyblgnOeSq4+gFueoIvTYqUTqL0Eq7Bp2reEVyvuGx4SEfkNJUVeCQ9DQQXCrFpdkA9i1rTC9YAqvROx2BtNWTseaBMpgFG+ekuBa/kxtcdN1wDwJRl4BxUoi4jweK5dj76v4eKOOy6YJs8dam51iQVN5WjEDNUVoAgBrqpziFm2gSRvj9lpD4Y7Vdp/86HfQ0hJXkdxcc86pNHwqqrJvtG0jQRx63ApsKJI0JQilLxk9BmBMQjNy/ZoVjmlWZvp4KIHlaROjaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 90229a50-7bcc-4e2d-0d78-08df51877086
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8185.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 21:50:26.2630 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dqhkftqUR4yZ0OhK1hYmOgnimpUqM5t47ExZF+DX6KdP0YbfdkBj89i4MLSI0XV7Md0Scf7BpsQe+xCbI/KVp/5FAmQFHXLPFcNjz2eh6Co=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DSWPR11MB9930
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

On Thu, Dec 03, 2026 at 04:24:33PM -0500, Rodrigo Vivi wrote:
> On Thu, Dec 03, 2026 at 12:52:21PM -0800, Matt Roper wrote:
> > On Thu, Dec 03, 2026 at 07:09:26PM +0000, Stuart Summers wrote:
> > > The gt_types_allowed configfs attribute is intended for debug only,
> > > so provide a supported way to disable the media GT in production.
> > > The modparam takes precedence over configfs so a single knob is enough
> > > to guarantee the media GT is left alone.
> > 
> > It's been mentioned before, but new module parameters like this simply
> > aren't allowed anymore.  Upstream maintainers like Greg KH have been
> > posting increasingly frustrated messages for years that drivers need to
> > stop doing stuff like this.
> 
> The only written rule I could find is in
> Documentation/process/debugging/driver_development_debugging_guide.rst:
> "Module parameters are not recommended anymore", pointing to Greg's
> mail [1]. So not recommended, but not forbidden.

I've seen a number of mailing list messages from him over the years
saying no to things like this.  And I feel like the tone of his messages
are getting more and more frustrated as time goes on and people keep
doing this anyway.  Personally I don't think we should disregard that,
but if our Xe maintainers feel comfortable defending this move to Greg
or other general maintainers who may object, that's your call to make.

> 
> And Greg's reason there is that they "will not work properly for
> multiple devices", since one value applies to all of them. Here that's
> exactly what we want: on a node with many GPUs, all of them should
> follow the same media rule. So in this case it is a plus, not a reason

I disagree; that's not what we want in general.  It might be true for
some specific subset of datacenter users with multi-CRI systems who want
them all configured the same way due to a platform-specific hardware
workaround, but this module parameter isn't a CRI module parameter, but
rather a general knob that changes driver behavior for all current and
future devices of any type.  And we're advertising it as an "official"
(non-debug) knob intended for end users, so it's very likely that people
will wind up trying to use this on heterogenous environments like
PTL.igpu + BMG.dgpu too.  There's no reason why disabling media on one
GPU should be expected to automatically disable it on the other GPU in
an environment like that too.  We're really doing this because it's easy
to deal with a specific hardware workaround, not because it's globally
correct in other contexts.

> to block.
> 
> [1] https://lore.kernel.org/all/2024032757-surcharge-grime-d3dd@gregkh/
> 
> > We have various module parameters in Xe
> > today that mostly just snuck in because the Xe driver was a massive code
> > drop and nobody really paid much attention at the time they were going
> > in with everything else, but I don't think we can continue ignoring the
> > "don't add new module parameters" guidance that we've been hearing for
> > many years now.
> > 
> > Honestly I don't see a good reason for the module parameter here anyway.
> > Disabling media really should be a per-device decision, not a
> > driver-global one.  "Some customers are too lazy to configure the
> > setting on each PCI device individually in a multi-GPU system" seems
> > like a pretty weak justification too.  If we really want to eliminate
> > the need for a simple bash loop or something, we could always add a
> > "global" folder in configfs with settings that apply to all devices
> > probed thereafter so give the same kind of "set only once" behavior.
> 
> It's not only laziness. Configfs only exists after xe is loaded, and by
> then the devices are already probed, unless we block autoprobe and bind
> each device by hand. A global configfs folder has the same problem. A
> modprobe.d line is the simple way to have it set before the first probe
> on every node.

Yeah, but again that's the intended way to do configuration that impacts
devices at probe time.  We already have all the functionality we need
without the module parameter so this winds up just being a shortcut to
get the same result in a specific kind of setting.  And if we start
allowing this one, people will start expecting us to duplicate a bunch
of our other configfs knobs with module parameters in the future.


Matt

> 
> Well, in general, I agree that we should really try our best to avoid
> new params in general. Not only because of the overall recommendation,
> but also because of the exponential validation.
> 
> But this is a true case where we absolutely need a knob and the
> module param is the best alternative of all.
> 
> Thanks,
> Rodrigo.
> 
> > 
> > 
> > Matt
> > 
> > > 
> > > The parameter is tri-state so that -1 can leave the decision to the
> > > driver, which currently enables media wherever it is present.
> > > 
> > > Both inputs are writable while the driver runs, so latch the result into
> > > xe->info.media_allowed during early probe and read it back through
> > > xe_device_media_allowed(). That keeps the decision fixed for the
> > > lifetime of the device and makes it available outside xe_pci.c.
> > > 
> > > Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> > > ---
> > >  drivers/gpu/drm/xe/xe_configfs.c     |  3 +++
> > >  drivers/gpu/drm/xe/xe_defaults.h     |  1 +
> > >  drivers/gpu/drm/xe/xe_device.c       | 14 ++++++++++++++
> > >  drivers/gpu/drm/xe/xe_device.h       |  1 +
> > >  drivers/gpu/drm/xe/xe_device_types.h |  2 ++
> > >  drivers/gpu/drm/xe/xe_module.c       |  7 +++++++
> > >  drivers/gpu/drm/xe/xe_module.h       |  1 +
> > >  drivers/gpu/drm/xe/xe_pci.c          | 21 ++++++++++++++++++---
> > >  8 files changed, 47 insertions(+), 3 deletions(-)
> > > 
> > > diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
> > > index 3a05e1cd9dda..7f1a809b0999 100644
> > > --- a/drivers/gpu/drm/xe/xe_configfs.c
> > > +++ b/drivers/gpu/drm/xe/xe_configfs.c
> > > @@ -220,6 +220,9 @@
> > >   * will always return one GT type per line. "primary" and "media" are the
> > >   * GT type names supported by this interface.
> > >   *
> > > + * Note that the ``enable_media=0`` module parameter takes precedence over
> > > + * this attribute: it disables the media GT even if "media" is listed here.
> > > + *
> > >   * This attribute can only be set before binding to the device.
> > >   *
> > >   * Examples:
> > > diff --git a/drivers/gpu/drm/xe/xe_defaults.h b/drivers/gpu/drm/xe/xe_defaults.h
> > > index 0884224ef7c7..8d69df72fe4e 100644
> > > --- a/drivers/gpu/drm/xe/xe_defaults.h
> > > +++ b/drivers/gpu/drm/xe/xe_defaults.h
> > > @@ -13,6 +13,7 @@
> > >  #define XE_DEFAULT_GUC_LOG_LEVEL		1
> > >  #endif
> > >  
> > > +#define XE_DEFAULT_ENABLE_MEDIA			-1
> > >  #define XE_DEFAULT_PROBE_DISPLAY		IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
> > >  #define XE_DEFAULT_VRAM_BAR_SIZE		0
> > >  #define XE_DEFAULT_FORCE_PROBE			CONFIG_DRM_XE_FORCE_PROBE
> > > diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> > > index 30710e3aff2a..1d9a2655a57b 100644
> > > --- a/drivers/gpu/drm/xe/xe_device.c
> > > +++ b/drivers/gpu/drm/xe/xe_device.c
> > > @@ -379,6 +379,20 @@ bool xe_device_is_admin_only(const struct xe_device *xe)
> > >  }
> > >  #endif
> > >  
> > > +/**
> > > + * xe_device_media_allowed() - Check whether the media IP may be used.
> > > + * @xe: the &xe_device to check
> > > + *
> > > + * Returns the decision latched during early probe, see
> > > + * @xe_device.info.media_allowed.
> > > + *
> > > + * Return: true if media may be used, false otherwise.
> > > + */
> > > +bool xe_device_media_allowed(struct xe_device *xe)
> > > +{
> > > +	return xe->info.media_allowed;
> > > +}
> > > +
> > >  /* Number of allocated struct xe_device */
> > >  static atomic_t xe_device_count;
> > >  
> > > diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_device.h
> > > index 6b1e48369bdd..9f890e692784 100644
> > > --- a/drivers/gpu/drm/xe/xe_device.h
> > > +++ b/drivers/gpu/drm/xe/xe_device.h
> > > @@ -282,6 +282,7 @@ static inline bool xe_device_is_admin_only(const struct xe_device *xe)
> > >  }
> > >  #endif
> > >  
> > > +bool xe_device_media_allowed(struct xe_device *xe);
> > >  void xe_device_exit(void);
> > >  
> > >  /*
> > > diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> > > index 62ca5c645179..19d235ae32e8 100644
> > > --- a/drivers/gpu/drm/xe/xe_device_types.h
> > > +++ b/drivers/gpu/drm/xe/xe_device_types.h
> > > @@ -231,6 +231,8 @@ struct xe_device {
> > >  		u8 has_pt_mirror:1;
> > >  		/** @info.is_dgfx: is discrete device */
> > >  		u8 is_dgfx:1;
> > > +		/** @info.media_allowed: Media IP may be used */
> > > +		u8 media_allowed:1;
> > >  		/** @info.needs_scratch: needs scratch page for oob prefetch to work */
> > >  		u8 needs_scratch:1;
> > >  		/**
> > > diff --git a/drivers/gpu/drm/xe/xe_module.c b/drivers/gpu/drm/xe/xe_module.c
> > > index 897724cb5cfb..d6f3dd54613e 100644
> > > --- a/drivers/gpu/drm/xe/xe_module.c
> > > +++ b/drivers/gpu/drm/xe/xe_module.c
> > > @@ -22,6 +22,7 @@
> > >  #include "xe_sched_job.h"
> > >  
> > >  struct xe_modparam xe_modparam = {
> > > +	.enable_media =		XE_DEFAULT_ENABLE_MEDIA,
> > >  	.probe_display =	XE_DEFAULT_PROBE_DISPLAY,
> > >  	.guc_log_level =	XE_DEFAULT_GUC_LOG_LEVEL,
> > >  	.force_probe =		XE_DEFAULT_FORCE_PROBE,
> > > @@ -38,6 +39,12 @@ module_param_named(svm_notifier_size, xe_modparam.svm_notifier_size, uint, 0600)
> > >  MODULE_PARM_DESC(svm_notifier_size, "Set the svm notifier size in MiB, must be power of 2 "
> > >  		 "[default=" __stringify(XE_DEFAULT_SVM_NOTIFIER_SIZE) "]");
> > >  
> > > +module_param_named(enable_media, xe_modparam.enable_media, int, 0444);
> > > +MODULE_PARM_DESC(enable_media, "Enable the media GT, when present (-1=auto, 0=disable, 1=enable). "
> > > +		 "Disabling overrides any media GT selected via the gt_types_allowed "
> > > +		 "configfs attribute "
> > > +		 "[default=" __stringify(XE_DEFAULT_ENABLE_MEDIA) "])");
> > > +
> > >  #if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
> > >  module_param_named(probe_display, xe_modparam.probe_display, bool, 0444);
> > >  MODULE_PARM_DESC(probe_display, "Probe display HW, otherwise it's left untouched "
> > > diff --git a/drivers/gpu/drm/xe/xe_module.h b/drivers/gpu/drm/xe/xe_module.h
> > > index 6272d9e41207..ffa5ca462207 100644
> > > --- a/drivers/gpu/drm/xe/xe_module.h
> > > +++ b/drivers/gpu/drm/xe/xe_module.h
> > > @@ -12,6 +12,7 @@ struct work_struct;
> > >  
> > >  /* Module modprobe variables */
> > >  struct xe_modparam {
> > > +	int enable_media;
> > >  	bool probe_display;
> > >  	int force_vram_bar_size;
> > >  	int guc_log_level;
> > > diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> > > index 9a88520aae3c..e1c31c96327d 100644
> > > --- a/drivers/gpu/drm/xe/xe_pci.c
> > > +++ b/drivers/gpu/drm/xe/xe_pci.c
> > > @@ -654,7 +654,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
> > >  		int err;
> > >  
> > >  		/* Don't try to read media ver if media GT is not allowed */
> > > -		if (type == GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> > > +		if (type == GMDID_MEDIA && !xe_device_media_allowed(xe)) {
> > >  			*ver = *revid = 0;
> > >  			return 0;
> > >  		}
> > > @@ -791,6 +791,18 @@ static int xe_probe_info_early(struct xe_device *xe,
> > >  	return 0;
> > >  }
> > >  
> > > +/*
> > > + * Whether the user wants media at all.  The default (-1) leaves the decision
> > > + * to the driver.
> > > + */
> > > +static bool media_wanted(struct xe_device *xe)
> > > +{
> > > +	if (xe_modparam.enable_media < 0)
> > > +		return true;
> > > +
> > > +	return xe_modparam.enable_media;
> > > +}
> > > +
> > >  /*
> > >   * Initialize device info content that only depends on static driver_data
> > >   * passed to the driver at probe time from PCI ID table.
> > > @@ -817,6 +829,9 @@ static int xe_info_init_early(struct xe_device *xe,
> > >  
> > >  	xe_wa_process_device_oob(xe);
> > >  
> > > +	xe->info.media_allowed = media_wanted(xe) &&
> > > +		xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev));
> > > +
> > >  	xe->info.dma_mask_size = desc->dma_mask_size;
> > >  	xe->info.va_bits = desc->va_bits;
> > >  	xe->info.vm_max_level = desc->vm_max_level;
> > > @@ -965,8 +980,8 @@ static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
> > >  	struct xe_device *xe = tile_to_xe(tile);
> > >  	struct xe_gt *gt;
> > >  
> > > -	if (!xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> > > -		xe_tile_info(tile, "Media GT disabled via configfs\n");
> > > +	if (!xe_device_media_allowed(xe)) {
> > > +		xe_tile_info(tile, "Media GT disabled\n");
> > >  		return NULL;
> > >  	}
> > >  
> > > -- 
> > > 2.43.0
> > > 
> > 
> > -- 
> > Matt Roper
> > Graphics Software Engineer
> > Linux GPU Platform Enablement
> > Intel Corporation

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
