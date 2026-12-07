Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1981E606A336
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fWj522QP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D3A4B10F5D8;
	Mon,  7 Dec 2026 19:15:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6FEBD10F5D3;
 Mon,  7 Dec 2026 19:15:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796670937; x=1828206937;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=9UEpExBjmDm83D3fJ+aOoPzSO5N/iJEAKHuw3PK0cTU=;
 b=fWj522QPGI/nY9I+xU1VqTzicxTE9NWL9GWnDZHUwt/evcey2zih9T2Q
 e/2hOWRoqvqfwYYKKcaqq8pee+MEfYPo/oZ2vA+diakI9QgoykCKJVy1T
 IB02Hlarn3DTg1gXdvUhco6a443ogifMsilyl3DytQWgOsLzRasbIMBqr
 2++qiYi/F+xO4ofbITjUKKACtviJhEN+10584GTPOER+E/cni5rfHF3Bc
 41FeaYcW6lwxK9NkGdW3IRJGqJ4D0shwyxOfWarEfZrJ8ICyiQkaL4Q1C
 UKCgGGrctSM1uK4UXhYt6zMHujciWrvxyzOgE1Q5HnUhftx62YpxVk3+G A==;
X-CSE-ConnectionGUID: xXrNeoIbQl+7JmlR9DTZhw==
X-CSE-MsgGUID: ixsFWTyHQ/KKunnZrnojbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5487957"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5487957"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:15:36 -0800
X-CSE-ConnectionGUID: FIINTtcPTZOwRLzpDOfX0A==
X-CSE-MsgGUID: gS3e8bp8QOW0t6y5gGyhqw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14582892"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:15:35 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:15:34 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:15:34 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.52) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:15:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cPJy3D4ErDoFGm0VFkczY+ZBqUTBBWJlZLO1MEfxEHqSnxJIXS+odR+laJ43ZOO1tbLisBQd+770Z+U8kmAcHNPN/0FSZ7J40osvFMG0h5Ao6Y1vvbjOryBKuxQzUo/53WfglWRQpXDlAXRL66HopbgWx5Pwfqgq/I8gKfPT/eICpqiq7nipdYOB35Lr8aWUOE0oh1/pJkNTU59WgQUSKjjE/KdF6eIAiu0OFvPkPPbZ9gIHbQkOr28mgmUwzmG/cNb+6sqyxcG7bB653mUvkUmJfXJTsOOK5WXnQLtjBzrTiDyEiB8MWM04UQs2etWqaDIN9lzLfP9ACPWd6teOdg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9UEpExBjmDm83D3fJ+aOoPzSO5N/iJEAKHuw3PK0cTU=;
 b=wm0YBcTu1ZECP1w53VMNljBifQcnri1MDzrYtIoV+zkB42ZmQECuAtc7Q8qEUO/LcdZ8QevbFlyGdIRwiHM+yH4FV5Bv6Ztv+68iLFp96uJguwGSpgJJOzOpb27bRGGWCLh/y9ROWsko3JeZbjcHzZ4aGejO9vVn7FXyLHsT7dmWNyhRnqnUsYuDrbitJBA6dUWo4WHYACk2Bb8g0k0tm4LfWmefCo3EOWZtAPijWor/Nly+DB5UeNj2/tkvCSod8L+MgtCrRpfHCgO32u2ZVM031eSF6HudDOPkDr1TXEQc+f2Agzoe2drRrgq0O43fhjIhIwbly1VDObhWCvywJQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by DS7PR11MB6038.namprd11.prod.outlook.com (2603:10b6:8:75::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Mon, 7 Dec 2026 19:15:29 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:15:28 +0000
Date: Mon, 7 Dec 2026 21:14:52 +0200
From: Imre Deak <imre.deak@intel.com>
To: Jani Nikula <jani.nikula@linux.intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 04/13] drm/xe/display: Distinguish failed system suspend
 recovery
Message-ID: <axcFrAoWJ6xNWpwv@ideak-desk.lan>
References: <20261126100755.1252635-1-imre.deak@intel.com>
 <20261126100755.1252635-5-imre.deak@intel.com>
 <6c6693b410e6ea3ff65cc30fb4f373c9301bcc1e@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6c6693b410e6ea3ff65cc30fb4f373c9301bcc1e@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV2PEPF0004678B.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::246) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|DS7PR11MB6038:EE_
X-MS-Office365-Filtering-Correlation-Id: af183901-f9e6-48e7-af56-08df549673de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|11063799006|4143699003|6133799003|261009221227099003|261021121427099003|261013131602099003|261009223027099003|261021123027099003|261102123227099003|22082099003|18002099003|56012099006|261022105027099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: Gxnnz+5V70OnyfXGq1V7PcdgUleqRxyoHhOcfc66NxQlpBm4FbDdwsefLlDzIeITkKVGNgw6RPiTjcHwg4CSX5nRB+4A0A5HynWsQTvBp5sJ4xA35rcmt5KaIiDOtl3l9YoLz1exxZB0+j7fy8CMUzFsL/9H9Hle96J6oFBh9FXGfOCu1bqzC3E6VtPlyAHZXas8rBFUe/4ZtJ9NH3PG33bg+wVnhWYYPcSocO1QDJ+jyyjFPsgzYGlH+6ikCUG52GhiowfKKR3/QMPvfY4GWVsbidcTlydxfW/GCgDdZJZv1Pk1CfVs99G6rfN1i+gSlwA/b9KTIp77IYss+GD+JF324VXi1qr2o7z+3cZvRjAUK874shKGlkUnCsBdTZntsxVMpbafkBcZGA9aj2vYpjJFxUKxCMda2Wogpun6jkMYbOnd98YMTj605OjDV2CptHU7JG1lrlSyzVsNwjZCZaa3yL5WysEKGxjKPW+IEpfuFlpoB1aj8hn5EhglYIGFyTS6ScYYjYaKJwTecfRnLM4AFhqKfp7jb/jtJAtnS8ijJ0T2eGTJNm8tTPYfxVB9WhHgWnF25GzqD8c2rx8eniJCpF675Uwc3WfHzMU119LXfuyYWVAE5kTA9Yddebkpj2JXae3xZUkgxBWzZRV/yL3Z9ru2NPt0PN7WBHbTEHk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(11063799006)(4143699003)(6133799003)(261009221227099003)(261021121427099003)(261013131602099003)(261009223027099003)(261021123027099003)(261102123227099003)(22082099003)(18002099003)(56012099006)(261022105027099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?XiP7czoAzdJLQ7yxErjQCCdPRV5AjFqU71STH8cwvKDuphL6D9V9u8SLH7DC?=
 =?us-ascii?Q?FNcMPqaxzhxN/5e5jHJBAVWobygzkmTQBD5SA3m38rkq9Z2vsS9rO4t6E7uT?=
 =?us-ascii?Q?9GIzD8QGuRg1AKlJdxiGilhrIcOT3vwkq2/rD4YC1KIRMGDgD69rKprvKHRE?=
 =?us-ascii?Q?H5CHF6G67SnofTNQNNXFFykNorf7dgjm2Au71EI7M/dhYIISdFL+F0mxxKYu?=
 =?us-ascii?Q?FjQNf2eBPgLQzytGK5Vwe6hqASuT3lccoZ8LhRZ0pL5gi4ptVgjq015go+2q?=
 =?us-ascii?Q?tXUplW5xjJ1Xyn7M1+E326vJ0GH+i0lvO6q6aLkKHax7iJVBIFsoPULJfvoP?=
 =?us-ascii?Q?ZX0YiCcZtqAetHXkUYfXgcFdc9IjwTao5/lVIa9TLr1qB7CFR5BtCP5yUHV4?=
 =?us-ascii?Q?vQdGZY2pesnk/+/K1IOlI2Y7dpNLPyJymRK72dqh4fF/x4jlQ1WxtyhBk1r/?=
 =?us-ascii?Q?zucMibsGJV/qlBg/Q2z+ANcuILGwkOa88rmFWFE2mGySbuPsMVr+GnQ+A0aG?=
 =?us-ascii?Q?Y7ytSsQhZojM6ZZCF96/jywcEsxEWKqSL0MuRLqztdIN+8KnKSFJeRLlfpvn?=
 =?us-ascii?Q?5mWXFaO6hvIEoPp2xdRsParXxm0zDRxFc4PjXNTn+INpjAoqixZ23VOM4uox?=
 =?us-ascii?Q?VmPFcr2LtQ7y0v9cPvn1IDPkKjUoEsg2hjKvOwrPoiuhACK+bNr285zLdSzw?=
 =?us-ascii?Q?s1G7ilwLArUKl19R+m+zldNHt81PZSjOIheyavPmQwP0xZ3/TciWbQFjPAa7?=
 =?us-ascii?Q?ZTe9DIIPQ4ZyUVHENsu0ysqmiVIraC6SNi3tN6K0t/jeApbERsho6u30Rvsa?=
 =?us-ascii?Q?OaTz+sNNgIo8g0DXWr6CMzATbeaQiKv6xkiociOyLeDMmkKRmblRpQ7QQxfF?=
 =?us-ascii?Q?zeWqPw0evXsYX10x3bFoxfRXu9BDZ/p5bUV9Vbl2YfILQAHmeuk+Cf2mRD4E?=
 =?us-ascii?Q?0urLw2ERYizOoE6JWcwECcxop/Itjrk87ZGGNLVsbbnEFf1OwidBIrQKHy2X?=
 =?us-ascii?Q?8N1QhH1Cig21u1u1ebwkIxSdzbgDsjmfwDS2Nwl3Kf92mUIXSDJJKTbWbugH?=
 =?us-ascii?Q?QaDxSn6R3tr7dVNoPP6KlmmpBhjftGog0THi2hZOA3h6IHpvl/7gTxARFiAq?=
 =?us-ascii?Q?KRKqOOXKDp7S4vOBF9AvOWqsHWgcWDid79zK333HAOv/yNQ6O+ewuOQr+db8?=
 =?us-ascii?Q?z+VYNBTr1j8m8u04SCPLSllaObGwMlS8bGCWxmIcDQHbXoqUEMhqvXgGvSVA?=
 =?us-ascii?Q?8Vkc1aEF0gJGcJJzcapuG+es3uiDfGQEtmb/ToYjvwEJgTiAT1h2M/+hpbkQ?=
 =?us-ascii?Q?DJrJQKYguhB9Zgqx6sre0AwEJGg9+Zl+jYwOPSWeuAxN6CLRN+UZe7AHXtY3?=
 =?us-ascii?Q?a7PIb5gjHjWTDc+GpodqVfhP+FeU9Mv8DMQqzxhLjq3VwfZFv5IZzvf5mS7o?=
 =?us-ascii?Q?bjkJvP97i5GgrHCB/ZJ2GV52c5A5ZgpTFfhAunYPXuHJBPRo+RLeqi1aelmy?=
 =?us-ascii?Q?zVgo0nDybMrt38F/u1WFDFEdwBEtya+RLPf/wLbZZpLMO50Achdc5D1vJpCn?=
 =?us-ascii?Q?ddMAFDeVtQylRsqiCJ/irWTVObqCXImmgetC57QV3JYlH0dqwO8RnIJ1afHf?=
 =?us-ascii?Q?np/xQPU4d0zAWlTzFqA5SkuvDgxYfcz3gKdWjxtAquLYM1mNQYq4zQow13TB?=
 =?us-ascii?Q?l5v9vBW59kL94ZV0SwztuZ+wpT/gZ2u1QHJprU9H7jCi9702TqMrPGLZwv93?=
 =?us-ascii?Q?S7ZSlfgu5A=3D=3D?=
X-Exchange-RoutingPolicyChecked: CnC2BfAbq6LcMfeCLYfFmqD64no0QL4etCJ5Vv6LHmgxYM3ljVBM0DNVgfdUKZ9vnxMpDUYBk8zYJ4lauwfw0TqgzD1iZOJoQcNSKatrfce7Zdliz8AwuSCLZadtqv4lqPuDNL2dk/jFiEeLsopo/sHgCiimqTbpEcUe6pmn1C3n8zknp0PsjhO3eG4KOikrRPDacnWFAMVwM5HiBbUmNtbLBZzmFUEuTAM4DPeecXa2GGdxjqge91WRZk7+El967BDUP3eygZAy38eESTL5762785XAtiHFmM9toz6SUnYdS8ToXujS7e6arr7MwLof1YaAul1LlmVdmOlWY8J2Kw==
X-MS-Exchange-CrossTenant-Network-Message-Id: af183901-f9e6-48e7-af56-08df549673de
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:15:28.4491 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9mZVUkWHuicUAx57Q/OZcdXv2B/OYDNdbG/Y4yVfmvxO7KC53KxKgI5HZiqsYBxABPpUSF9xBeVNUEcEZYkpAg==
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Nov 26, 2026 at 03:22:21PM +0200, Jani Nikula wrote:
> On Thu, 26 Nov 2026, Imre Deak <imre.deak@intel.com> wrote:
> > A suspend failure before xe_irq_suspend() resumes display while its HPD
> > interrupts are still enabled. Pass that condition to the display resume
> > path so a later DDI-pool change can preserve its cached assignments and
> > HPD source tables on recovery.
> >
> > Normal system resume continues after interrupt reset/postinstall, with HPD
> > masked until display initialization completes. Document replacing this
> > distinction with display-only interrupt shutdown/reinitialization once
> > those hooks are available.
> 
> This needs to be the same for i915 and xe. No xe specific stuff, please.

There is no difference introduced by this patchset. The difference
described above is the possibility already now in xe for system suspend
to fail and hence the suspend handler resuming in case of a failure.
This xe system resume happens with display HPD interrupts still enabled
in case of a system suspend failure, but with display HPD interrupts
disabled in case of a regular system resume. The DDI mgr resume code
must take into account the difference in the HPD interrupt enabled
state.

In xe the suspend failure path should be fixed to call
xe_display_pm_resume() only with all display interrupts disabled - as
described by the code comment below as well - which would remove the
need for the suspend_failed parameter added here, but that's out of
scope for this patchset, as these changes would be probably needed in
stable as well.

> 
> BR,
> Jani.
> 
> >
> > Signed-off-by: Imre Deak <imre.deak@intel.com>
> > ---
> >  drivers/gpu/drm/xe/display/xe_display.c | 7 ++++++-
> >  drivers/gpu/drm/xe/display/xe_display.h | 4 ++--
> >  drivers/gpu/drm/xe/xe_device.c          | 4 ++--
> >  3 files changed, 10 insertions(+), 5 deletions(-)
> >
> > diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
> > index 0236f69a0f883..f757cfad4bd6e 100644
> > --- a/drivers/gpu/drm/xe/display/xe_display.c
> > +++ b/drivers/gpu/drm/xe/display/xe_display.c
> > @@ -286,7 +286,12 @@ void xe_display_pm_resume_early(struct xe_device *xe)
> >  	intel_display_driver_pm_resume_early(display);
> >  }
> >  
> > -void xe_display_pm_resume(struct xe_device *xe)
> > +/*
> > + * FIXME: Disable display-only interrupts at the end of xe_display_pm_suspend()
> > + * and reinitialize them here, including failed-suspend recovery. That would
> > + * remove the need to distinguish recovery without an interrupt reset.
> > + */
> > +void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed)
> >  {
> >  	struct intel_display *display = xe->display;
> >  
> > diff --git a/drivers/gpu/drm/xe/display/xe_display.h b/drivers/gpu/drm/xe/display/xe_display.h
> > index 6c580d9593b03..79f94be0cfb65 100644
> > --- a/drivers/gpu/drm/xe/display/xe_display.h
> > +++ b/drivers/gpu/drm/xe/display/xe_display.h
> > @@ -41,7 +41,7 @@ void xe_display_irq_postinstall(struct xe_device *xe);
> >  void xe_display_pm_suspend(struct xe_device *xe);
> >  void xe_display_pm_suspend_late(struct xe_device *xe);
> >  void xe_display_pm_resume_early(struct xe_device *xe);
> > -void xe_display_pm_resume(struct xe_device *xe);
> > +void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed);
> >  void xe_display_pm_runtime_suspend(struct xe_device *xe);
> >  void xe_display_pm_runtime_suspend_late(struct xe_device *xe);
> >  void xe_display_pm_runtime_resume_early(struct xe_device *xe);
> > @@ -80,7 +80,7 @@ static inline void xe_display_irq_postinstall(struct xe_device *xe) {}
> >  static inline void xe_display_pm_suspend(struct xe_device *xe) {}
> >  static inline void xe_display_pm_suspend_late(struct xe_device *xe) {}
> >  static inline void xe_display_pm_resume_early(struct xe_device *xe) {}
> > -static inline void xe_display_pm_resume(struct xe_device *xe) {}
> > +static inline void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed) {}
> >  static inline void xe_display_pm_runtime_suspend(struct xe_device *xe) {}
> >  static inline void xe_display_pm_runtime_suspend_late(struct xe_device *xe) {}
> >  static inline void xe_display_pm_runtime_resume_early(struct xe_device *xe) {}
> > diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> > index 36693df655941..884a2be28c17b 100644
> > --- a/drivers/gpu/drm/xe/xe_device.c
> > +++ b/drivers/gpu/drm/xe/xe_device.c
> > @@ -1464,7 +1464,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
> >  	return 0;
> >  
> >  err_display:
> > -	xe_display_pm_resume(xe);
> > +	xe_display_pm_resume(xe, true);
> >  	xe_pxp_pm_resume(xe->pxp);
> >  	return err;
> >  }
> > @@ -1543,7 +1543,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
> >  		 * Try to bring up display before bailing from GT resume failure,
> >  		 * so we don't leave the user clueless with a blank screen.
> >  		 */
> > -		xe_display_pm_resume(xe);
> > +		xe_display_pm_resume(xe, false);
> >  		if (err)
> >  			return err;
> 
> -- 
> Jani Nikula, Intel
