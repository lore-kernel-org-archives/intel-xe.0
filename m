Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1CCE2606A336
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 11:04:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MbYiWpv+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D774A10EFE9;
	Fri, 18 Dec 2026 11:04:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0FF0410EFE9;
 Fri, 18 Dec 2026 11:04:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797591880; x=1829127880;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=iH6ljKLg9Ucru5kWh9YH0JQLzFl/PEH3XSPAVk4WwkQ=;
 b=MbYiWpv+ahn2iD9Rpua6YpYu8pNATFTworG4ThTVKPYMN2VX0tsVFxhF
 c6yXuBcjHLLkWJ6WZv1ItxOSeUqQiQOXIc9Rlc2G3aToUz7XmI3A167XG
 YKSUhY4SmkEYcWGVYxYUiWX+Et6d40bRQQXLwdw9qmsDj5ogiQpkopqW/
 MupbKlJmrH42uKg5mOqMx7JE3jFlrPi9Xt2FUto3+HIDn6lUIXLXNQDPH
 teWLpA7pJr2+kMqDEG2WgDuDgRpCt7bvCLDo9+HyHPCPMUEcQgeJ5eP+y
 utE2ECbMHy/LEwF5s6favRMbCeA91WrcJJjidYt0XxuYf0W567RRu/nzw A==;
X-CSE-ConnectionGUID: 8Lw9BcZZT5qxH27MZuNgig==
X-CSE-MsgGUID: dZ5ef6kpQa6MfAxITNl5Ag==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6739561"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6739561"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:04:39 -0800
X-CSE-ConnectionGUID: rwAHtwbZQAqHedoDDH2wTw==
X-CSE-MsgGUID: HnccGphGQcaHS0qrAV6pPg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19605591"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 03:04:40 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:04:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 03:04:39 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.36) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 03:04:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=s9G4KDLWH7CtqG7bHDImO7pKLWq+UxX7HNLOzftuk5QyZdL6Qwvur1YcfSyDyA8PgXVAqT0EFkfyxn3gJzHFdlpSU8p2mWNBqCWbUEejKgVFQaO9B1t6NqGTzYzYUcGz3y62Va+ETfG6WGUEJqTAvPceRLSjzwImbKoZjF1cZsrbOKooTkccm8oSZwN/S1n05noM8AIWB1zDZQMEM97UNykZXJPX3/3Xaz6RTBsV40mZm5V8kNtBahLyiKLNQxHRs54VJOCG0orMGzHRDzW4qAhrwcUKBaHY8njXJB7Zk3vpGjSy8+S0FQHVwMySexXT9XTHHQEAxIauIYVRzHC7rQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iH6ljKLg9Ucru5kWh9YH0JQLzFl/PEH3XSPAVk4WwkQ=;
 b=bNktxFCQxO4ihi9NQiUEPsL7fObT2N0HCl7nPuEhDQfcg1ybo+gQ68sOyC2tnK2i+CJ0eRekkXQ/xNQYlHdraEg/2NKeQvHiPYZk588T8CEX4Bx83BRowQylhDGTSPVwwvf2mkmW02UTGsHVXCa0TVcfDijB4yrIAIu7VNdlU5Buh8oyPq+I8BneaOLaE1W7ZLNNNp0YG1bQ5CaqemN6YvqsKziQLouGynroLqkerqwTwxtNiEh+QrRaw7MvMglXXvu25H207sFXDE7ju44I3vgxKXryss+xRVlxkPXqURZ2+z6u2pfiRl7vMJN0fIjxbnCnkfLBwmlAFAdaPujmEw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by SJ5PPF7CF5FEA5F.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::838) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 11:04:35 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 11:04:35 +0000
Date: Fri, 18 Dec 2026 13:04:30 +0200
From: Imre Deak <imre.deak@intel.com>
To: Matthew Brost <matthew.brost@intel.com>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
CC: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-gfx@lists.freedesktop.org>, 
 <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 04/13] drm/xe/display: Distinguish failed system
 suspend recovery
Message-ID: <ayUTPjsdREaOeVCr@ideak-desk.lan>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-5-imre.deak@intel.com>
 <ayURA9IJH9nBaIy1@ideak-desk.lan>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayURA9IJH9nBaIy1@ideak-desk.lan>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GVZP280CA0062.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:150:270::14) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|SJ5PPF7CF5FEA5F:EE_
X-MS-Office365-Filtering-Correlation-Id: 5e27b265-ac13-41c4-1d57-08df5cf6b350
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|11063799006|5023799004|56012099006|4143699003|6133799003|22082099003|18002099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|261009221227099003|10067099003;
X-Microsoft-Antispam-Message-Info: GkBEVxEHhHdauteEW4NVQJkHH6brKoFqKdhV+sG6zSkN9oFNH4toxOgB9PFXQgljwG64tQSm9IRIsS9dG6qHtOxpyG/ifXDbMIopu9Yl5qsp0oHSuNVugX+KcMCC7VkTsU8ki30sLf2NqMObKnjowsbyA6KBwRXKB6gcii3rzWVCDO3OHnblJBn9Bzzgok6c8rs2/+ycRUFR4JFPYxSvN4JW1Y3cWBRXz6jLlOOi+DKDhB/IpubdRulw7JW9MK0rgERjc7N9JRvr0oVbls5X6Dl5NGcz4bac3prRHXfIbkb7wl5y2UTZZZMnglpPRP3bq8MCAZPW6+LyeFcJTT+zy1GDv0qTMkk50h2J38wExinHfTGJVCGVyZ/auE0505glKuIFNvcwZr5TePhVxGs27X/0+GbIMBTzH6ItXfxFudmMqFU4gRoUVwwhmkseKwDAAjZpi5l6m+C47DXm59ZcrqZKkLwrVyRqud4WJYHyhMxfdJsAu7GZ/49dhF5M5hBfYm/z90ppO1vzrYbhNJDhgr7Pa62B70qqbrE4M2ww2E5Jen0yfCX1spxvg1N63tjqdFzmQD3TqiqlPGcDU/hIj2z8XG7budgSxUmESvOvaRd+AVHr+97cKLsz8qBeG3DUCsuDfiRyBmVwIF+ljM6746fjfdydbifGiBnzBo8E9Rk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(11063799006)(5023799004)(56012099006)(4143699003)(6133799003)(22082099003)(18002099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(261009221227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?3AgPIE+Fg2O59KstrfZSpkQ2t9sj0krzQT5hfBvzm0rdXUjk8TGyAMw1tJEX?=
 =?us-ascii?Q?6HUaRIpy6ndMKA/DSvw1HkxOORXGZH4xdYl6WXgARxoYj8fcZ9ADjFFYsPJ5?=
 =?us-ascii?Q?VgU5mCraSiUkkMb+7ut9GFtwZDvTniEv/I/2mqUFVGwidNQDWhM5Hma3bn+x?=
 =?us-ascii?Q?8gqZ+U5qckvWQoSiQGWglcGNC02t1lHuD6Dni8aXCberoyZJWKJ5csJGiqI1?=
 =?us-ascii?Q?EHz3w+ajXPi0tb2cxvF1oTM2ilB6iRzHCAukznSAfbYrACu0hobqWz/NMJ3f?=
 =?us-ascii?Q?4iqyVpsj9EflEdGBarXSqjKKZp7AtQulqzlPOib/rmssRDyv+L1QN/UkkM1V?=
 =?us-ascii?Q?oyrD5vYSHJrnj0hK+svkopVghfjOgPwQEmmc47hMp81JxqXuCZZGf8s8D89U?=
 =?us-ascii?Q?LAVGYpiOHMUeAFmM0TfHh32cVizziI0rbSs4vVHSCB1XNjphmOzPFjNTlJ97?=
 =?us-ascii?Q?8V/mEslBWc5BTAyiHt9veCR5YFBQ5J1xd0ipzzAqDoK6beJX/9c15JadEnEV?=
 =?us-ascii?Q?vJPcxINO9yWs4PfdzUJ5ki69tOjs//uwhjgTlV0Z6rYk5+R7k9ktHYCcseHS?=
 =?us-ascii?Q?Adb/a4zT2yYpehYxA1l88ev2dO3wibImMWG1TezXs8Pn17C6+0gA+NwCKiXY?=
 =?us-ascii?Q?S9IAFX+8M9B+K/zUbuK/ejkFKVKkM4eECFhKUVmSx1rIf3yl6uFz6M6uf+oo?=
 =?us-ascii?Q?cFGymDU5cZNOarHpgrcy5ql8Mh7U1m5CMW2Q3p+10tf/1684IyU+l1VSmvYQ?=
 =?us-ascii?Q?VMHut7IODYEfoK2jr+G5Jhjh92nwJzacl4dX6WmbEATK0yysIWcDnC0pOUM6?=
 =?us-ascii?Q?XiKfPU3Ld/s0ITGKjixUPknwA5bDjacFOop6xtguQ2FNAHAWQr1BEOBmt7Bf?=
 =?us-ascii?Q?HYSe4gVrHt5Kf4G/5WAjSvmnnBivjFQ40p9tA7jtSBchREh3v8ne3380Ajf3?=
 =?us-ascii?Q?fGprAGCuuvgfKoJvZLuluu4tUrnJGY33+S64pl94Hs71RV00ISS8xAHgzz5+?=
 =?us-ascii?Q?uWOXSNkv97b5YsuoTaRdzr8F3g8ywyAjrKXS0ElKODJYAP/4C43jcftD45G/?=
 =?us-ascii?Q?Iu/esKhVhYO6p20NkJemyreZlKEWgAqDRKlQpMfoFZwymUVzhbTSvqiOYIDf?=
 =?us-ascii?Q?KQlK8QiWhMzGzHd27FqYf1TTY+5COpVcwmoJKy/iXJc9DK4WYuJ4JTbmRqtb?=
 =?us-ascii?Q?ZM1pmrFuKTtTRbWo/s9jX3fmR0Zehkjok8RLhQductmKHEOlWAnx32a6GyPc?=
 =?us-ascii?Q?tHaQa7uuQbiuR4PX/2EAGXXvox895Rxl/fykywiyMNRV4a/LlJyfYPPVXeXg?=
 =?us-ascii?Q?UvSX4oGKXVtVp/8G3JFnZIb0tsYo5/SCP5JZZqWu0rPr9CZ7btOCsrgeXgiM?=
 =?us-ascii?Q?+0B9jCWaedesoiitA79bLBaVnFNYYamESDoQK4t+poEEWab4iejCB2pDI2gT?=
 =?us-ascii?Q?nybdnNXeV8f1kNe0Vou14odOKeln7TmbvzsgXzxlB4pbm863W7zgS4IgbIOy?=
 =?us-ascii?Q?jijDYV6REQ9xA6Jt7LJEGXaIqRRPIHA4hL4oHet4Ro3WTXwHFlsUFpwWsDX2?=
 =?us-ascii?Q?/adtF9vJt3M08tR5LsQ6IuIgRLTAPYsPzlwwP0MBK16UxLJ4t3BDYRwl00lW?=
 =?us-ascii?Q?e3WReh9RbGmukCWVYqdg75DGcVA9iUdM4TBGNNc4Zvy97bmQ6/I+LVDJ9Mc4?=
 =?us-ascii?Q?AQien+Bu/G/FPJyYxx6H5ye88XvYXM8shmvr8OO+ASBVpZdkUVrJ91h2hjTh?=
 =?us-ascii?Q?5uJWoUWjtw=3D=3D?=
X-Exchange-RoutingPolicyChecked: cUvmZ043NT7rdMayX7upSjGHGxNtwYFmk1VYJDyasXyQpZ/IKW0NUF7fx3X8sUGmh7/ZPTC56cGntGEzmEIpIgeSMTCfZMuQiQzjGFpBsDXYiEQZ7BOyE6LQyBi5uhlWCkmHyTlwD5eXdFQkXhXBbl0HuRS5G/rS8MybVFEL/wVW8BbZvjwHrgjrNAoEONX5rul+w+K9SfVKiFCtjaXuXaFQaylVoWGxKTmDr6SXk+JB5rW98tZBXDBryjXMsxpI5R0JnVB9PwuaxunFBmIUgTU4A8rWklnxnt8qsPdXX8TXYd2cbEuNJGOzhoeqVLHQIvxIZmQ/95egs27yZtkvPw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5e27b265-ac13-41c4-1d57-08df5cf6b350
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 11:04:35.0909 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 7tAyavlxK4DHmfnca2lC0tnP+xhSkOTFenBWbYz08+EuwnXJNvLaOR0vWj61jlxFFXeWBr5W7Sr/pUUuxEd1pQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF7CF5FEA5F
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

Adding Matthew and Thomas in case either of you could also provide an
ack.

Thanks,
Imre

On Fri, Dec 18, 2026 at 12:54:59PM +0200, Imre Deak wrote:
> Hi Rodrigo,
> 
> On Mon, Dec 07, 2026 at 09:24:06PM +0200, Imre Deak wrote:
> > A suspend failure before xe_irq_suspend() resumes display while its HPD
> > interrupts are still enabled. Pass that condition to the display resume
> > path so a later DDI-pool change can preserve its cached assignments and
> > HPD source tables on recovery.
> > 
> > Normal system resume continues after interrupt reset/postinstall, with HPD
> > masked until display initialization completes. Document replacing this
> > distinction with display-only interrupt shutdown/reinitialization once
> > those hooks are available.
> > 
> > Signed-off-by: Imre Deak <imre.deak@intel.com>
> 
> could you ack merging this patch via intel-drm-next?
> 
> Thanks,
> Imre
> 
> > ---
> >  drivers/gpu/drm/xe/display/xe_display.c | 7 ++++++-
> >  drivers/gpu/drm/xe/display/xe_display.h | 4 ++--
> >  drivers/gpu/drm/xe/xe_device.c          | 4 ++--
> >  3 files changed, 10 insertions(+), 5 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
> > index 6a179d0683e50..0f35105b7d29c 100644
> > --- a/drivers/gpu/drm/xe/display/xe_display.c
> > +++ b/drivers/gpu/drm/xe/display/xe_display.c
> > @@ -283,7 +283,12 @@ void xe_display_pm_resume_early(struct xe_device *xe)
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
> > index d1a6ed2d1500c..195c3fbdf990f 100644
> > --- a/drivers/gpu/drm/xe/xe_device.c
> > +++ b/drivers/gpu/drm/xe/xe_device.c
> > @@ -1480,7 +1480,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
> >  	return 0;
> >  
> >  err_display:
> > -	xe_display_pm_resume(xe);
> > +	xe_display_pm_resume(xe, true);
> >  	xe_pxp_pm_resume(xe->pxp);
> >  	xe_hwmon_suspend_abort(xe);
> >  	return err;
> > @@ -1563,7 +1563,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
> >  		 * Try to bring up display before bailing from GT resume failure,
> >  		 * so we don't leave the user clueless with a blank screen.
> >  		 */
> > -		xe_display_pm_resume(xe);
> > +		xe_display_pm_resume(xe, false);
> >  		if (err)
> >  			return err;
> >  
> > -- 
> > 2.49.1
> > 
