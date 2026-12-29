Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E91C5606A335
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 20:53:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mWQGtmWH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AAF7810F900;
	Tue, 29 Dec 2026 20:53:20 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BCD7610F900
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 20:53:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798577595; x=1830113595;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=ffOTrfhglbzkQzutI8nJ85z+IDQAFCFzPwniT44hu98=;
 b=mWQGtmWHMNT1PD5ELb22tZPTDIj5+HnNM5RMh4UK+Ea5w2OCBEkkWPOE
 FeS5L8NPVh8nS9e77zBr/HAJtOT2epOVgtvfrNjQXaTPl2fTKJUN6Gcbv
 b1HoT4sVnoA70LYUuFBPn3zAXgNCzo+kWElpGc2GvaQqlm9MBTxlPZVhG
 EsX3OPrh0G3jVZwnJaMe1HU9On3z8+MOMHfQxnp+oseebTOQRLMQ1TFHB
 6scLJP1gLrk0vpaqQAxPb9fKKxLtB2/UPa6Wm2IY0Ric/ddCXVUcVgVm2
 MPLgEPdnIcKMVoJ0H5LpjzA+CrnzAVOPAI8LRlqBknWKSzXqpJrN7e9xg Q==;
X-CSE-ConnectionGUID: AS4imXVyRSuXu+/3UJj/zA==
X-CSE-MsgGUID: QIsKwxXQRyqRKrLM70g5dQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7365548"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7365548"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 12:53:14 -0800
X-CSE-ConnectionGUID: O23ifnKOS+uCrI6fJeIdMg==
X-CSE-MsgGUID: 0IQ4Mxu2SGK4XzGvuAtn3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="20451304"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 12:53:14 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 12:53:13 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 12:53:13 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.16) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 12:53:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Em4gBAaZ838rYDOJe4ScPSXMrNY+Y9QYqW7XaOolfydemFMKAZel2rvN1E/bExrn2HRsclbdWKe1lluYe5IWOvnAy2rKHj/7z2jPsFFV4hk9IhGmd1F+46LPL7tzT2kEoKMtbwkV0FMIPlxKOPAeXUjpPiczO90NfiaIhkADUBzmcHzLfdimHbHm8y2POEafMuuFQOwUN3fLAocf/WVcn5l5G+KBl7F7p+EkZLHO98itRp5M0X+5YjwSTW35Zc0tIaHLfLNCtjZjyx5rUbcMe1DIrM5c3CK4yP64h20/FL0Z0aabVECL5sUeHJBDND/mtBkG2sZlqiHvxHRgvUEA2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ffOTrfhglbzkQzutI8nJ85z+IDQAFCFzPwniT44hu98=;
 b=fPSYp8QmmeONm41YrGblsHc4STNqvuJhJxCKHd1cjWi3HfrEcTNW/7oibX9vvLyX22I2dYSE8VHRzSc0Hnt0GTZBqJqQVJwdBfsokAIaTGEGldRiXBoPlv9EEa82iVf86m+tUQeeW23mSV0s5ANdcrEw/u4BxmYB5RsnF/iWJXhYG7aDsDTa/9/Hk4yXycwdfuc/Pnw3tJVt/4hqjXOE6j20E8leof9TwHNHUEd37Fq/S0YUULZJpaR7DzaCCEZ/P84lMYdB6JKm5nvtNQi5zeNnO1Uk0W5MKCDhShb9euXHJPgZm1LQBrVghtjj3g6Fyap9Op0/BYBfT1EQXJbk/Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CYYPR11MB8406.namprd11.prod.outlook.com (2603:10b6:930:ba::13)
 by BL3PR11MB6363.namprd11.prod.outlook.com (2603:10b6:208:3b6::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 20:53:03 +0000
Received: from CYYPR11MB8406.namprd11.prod.outlook.com
 ([fe80::f294:e510:f043:a245]) by CYYPR11MB8406.namprd11.prod.outlook.com
 ([fe80::f294:e510:f043:a245%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 20:53:03 +0000
Date: Tue, 29 Dec 2026 12:53:01 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Don't escalate stalled jobs of low priority exec
 queues
Message-ID: <azQdrUyxaZyAb8hN@gsse-cloud1.jf.intel.com>
References: <20261228100123.34103-2-himal.prasad.ghimiray@intel.com>
 <azK+ToORZnZJ8HiS@gsse-cloud1.jf.intel.com>
 <bc5a1911-817c-4ff6-b051-a2101dc564ec@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <bc5a1911-817c-4ff6-b051-a2101dc564ec@intel.com>
X-ClientProxiedBy: MW4PR03CA0272.namprd03.prod.outlook.com
 (2603:10b6:303:b5::7) To CYYPR11MB8406.namprd11.prod.outlook.com
 (2603:10b6:930:ba::13)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CYYPR11MB8406:EE_|BL3PR11MB6363:EE_
X-MS-Office365-Filtering-Correlation-Id: 5b3d6d60-a538-4116-d146-08df65edbb25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|376014|1800799024|56012099006|11063799006|4143699003|18002099003|22082099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261009223027099003|261022105027099003|261022075727099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: SuFsI8kmNK/Ch+zbRwtCf6Hzu7KkpehmlxOHv1P6SeBg5kPE8vNbB9zneajKWJywWPZZ3E1nParpVzPuKRwR1yrDId1z6tT4v817jRSNqDO1zqJgX6TyzNF5Lo6N28poNNLqficvoUR+mG/K1V/iPszk4SGVW/svFnxsntpZw0BcPve6V58VZrlFGW/mUHEyn+jeNAFLZ9BqJEQi/MCR2fBhfh1mpjvqAOh02z5kpjFbeh4myZbqZDkPwMCt6c5x4O6IjGyUtRojH40ZNsm++eNyFQsJmdB/mBYN0BNkpHEO27rlC1BrOx76DmKZAoK53vF+4Hj2IUIF3T4zP5pIo8cHJo6xTHhEY9AJb5igedt3f9niTAlCcObpbkQiPzLHpuyGT1EBr3ifeP7E7H6m2NdaVQPM1Jqh93n9u28hmg/GJmuW+GyxN9RLsMPv53cmC7PHNUaMF5UjB2hN4IH1L9umanZcySDvep0kdTL+Q9CykygVZX2Jlh5DlyNHxPeW9aPYmxTbjYse+85IgyGf8KaSKYU61lSiJICD2a+ryeD5txelbRAPa7FC1W3QWs8vDEl9+JKfkGo3X1P9u6Q928dZxup76DT/PHYFUK1K6IxWEU2kZmYbl/nOdUMjIM4b09poRkGeNTCRqwrpCzDTvTRGxtCuTzmqJj5LraDFgO8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CYYPR11MB8406.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(18002099003)(22082099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022105027099003)(261022075727099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?iv1gYESywbzqt6Qtw2mTEALFeU3XFvSPxkzLCBhxeBB9+upAlqJQCr+ZiaQZ?=
 =?us-ascii?Q?nGcXXweRD1voh6I+WaipV+0pdLfnJ1kVAjcaYM6SOgHqfgh9nPhlPdTu/u5+?=
 =?us-ascii?Q?cIve5HMq28ZwBz6ni6KfnBRgv+8G1bE8WM3JKim+nErCwzsJLMVZML6KlP7n?=
 =?us-ascii?Q?GtNwBBp1dnNp1QvM8jTsYkeLl0AU2V3U39uKESgRQxmy8l6twPnPEhwIQach?=
 =?us-ascii?Q?3dtjrUzCqpzqPUzIRowSPBx4DYdcPZsPhvExvbEmaCE70TPTKGL63qfDk05R?=
 =?us-ascii?Q?jZ2dqxidUN8MTR0MRbTpX3sYRtqkANcW8V8O+89/0vwR4XDcoS67++yyUgw9?=
 =?us-ascii?Q?jk/G6WX2GP6SEOKAw3fkeaP7WL3MgekdR0EzV8MiPqb9G3A/z2naOY+9RJUE?=
 =?us-ascii?Q?U517/IlJyyQtLVAku3B/t8jGyi48U01UvY5HAClYBnvUTzmEP4epmDCnAKcl?=
 =?us-ascii?Q?pKmUnTtSZT2X/5r6tWD8huFV4wv0iHl/0/Ct4zVtgcof4iKwgAec77hF69fA?=
 =?us-ascii?Q?oj3p5lLldbQUjnJKFWD+CQoyJfgby0Rx0krxSNp4XZYt6f9zgZSvzKkJIzC0?=
 =?us-ascii?Q?JJJ1w9Hm8NkNL76Bledj0QgMsuBGpgV7dwtMfOq94oiaTJlJk1bLWUXqABns?=
 =?us-ascii?Q?TBO2HZWAFZrX9z9P/upD8BB2MObHDFx1Rp1JsEhNVKee8HaR3yb//wbCy/sv?=
 =?us-ascii?Q?A1YTq+L0WK4qFhPfR9xbNQkE17iNJYx+EV/+n/HWi3jgkLm3rzQCZd3DG8tD?=
 =?us-ascii?Q?OJUDBtSu+jSxoD5Vau3tXORPafAFx75DXnbk/g8KRIrY37prdEMyq3MUNSnM?=
 =?us-ascii?Q?1IkFzhG9srTF007+JsghYibtitvJeF+XlXe28Yd7XElkmhsV7X5rmDltTFoC?=
 =?us-ascii?Q?SB9Nex89FUYW5sliVgSDnOH8H/mqZ9FEL3U8ayqD5dr4eD7KiDID7dXcOhDn?=
 =?us-ascii?Q?7x9hQpQDJxf6d6+NUF4UwId+0eBCpEQf7gu9OuZcLWo1YseEsb+XoF5/cNaw?=
 =?us-ascii?Q?0BVM53pmbqSpl6QdbDxfJ+1No5TvLJOP+XBS5C8TRUPYOVxSo9vLf+h7HEhN?=
 =?us-ascii?Q?MrKD6cgNK3N3GYop1v2zXjJmDSxQG+kpT87Rm+Q+TxYkT4CruMUarJer92af?=
 =?us-ascii?Q?8VZWMiA4B39Knz6SB8pE28hoNdP8WJ+bp9DjCpI/TqEcsTIG6Oll85JDBBsw?=
 =?us-ascii?Q?RNtpLPIv0EJczd3tsnel55BcAqvKkOzcVu0zoc23rFtUtDtHDQ1/YW5wlNUX?=
 =?us-ascii?Q?TUHr+yqieU3mKbryfcQLD4xvwg89il/P9sYMr78rxMCFgdLLJNirTGDvGmQh?=
 =?us-ascii?Q?PQcGuBuiAykIoDIyFdWWgFMsFat++dTwo1s8q7r+Hrqd+SsySZDfsObSA4r4?=
 =?us-ascii?Q?w7UZVaQzNNEJCxwGE9Bdr8BaRgwjyaHaKcpb0ED2h1gr6dq6zEdqMKtYDCOe?=
 =?us-ascii?Q?xnc/jXb5JrEzBnCAnvpFdMbd0NTh44t9pmWqpQ1y7L25+S1M5ualLQOkwoXh?=
 =?us-ascii?Q?oAlc76zKR9/TshKUqNozarlh0+dxlsB2+PIdoFcLyvkWiBh/RAfHdjGIFCcV?=
 =?us-ascii?Q?upf+ZaFq7OWlNdT0ZXJIQgUgFjlqWr677QRfLpGezokxSRg5i3yd953Gn9OI?=
 =?us-ascii?Q?d/rIyVY8hNR4Ty/xse4sTR0nKteDztSCzYDBlRxneWnccJghhwqyS7NiySsi?=
 =?us-ascii?Q?5+miJliCMgpJRvZwoiQFMbDWDCmNdJgGCvanXYbJzKej/Tn5EOldQvniUflR?=
 =?us-ascii?Q?3HehfqZGNUAe3JWu7VvJiQiC75yMNgo=3D?=
X-Exchange-RoutingPolicyChecked: ZkqB2qjB6h25mJKRk7+DRQjerHxUNJq18CojjUhMjL6EpSwUaZR+K083gFOLoGhPQFB9DYW23rmiVpBK3wsUo+YIXYBuLwn/lYyM2lMtsGOPHnCPhsMkn7kZSLhpVIXR8AUoOQ5q2Sg4zQcVwP/WFjlnNwNvrpvYj47T4sw7lhMNdi17QXZGEWSM3O1cWMdAEz20uY4oBI2KsvPPFRix/tbd3Nl+E1WTIUr0a4JTmQ6NbAIs7s18eumz6HMvfLj4W0pzWj/pqsojRtwWhlsywPfXdErgX70jsqtRmgQatBqTjCPAfgXuCph98LZBlTGAq5Dt/qiqMZqCkrnYdU3+IA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5b3d6d60-a538-4116-d146-08df65edbb25
X-MS-Exchange-CrossTenant-AuthSource: CYYPR11MB8406.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 20:53:03.3787 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: CnvUwNduMSE5E/X7ZeyTpzmFLIO4zoVUpOdr+oZY/h+IfU4+f6RAbAfHICirXu9PxOZUX/QkL0YZc2LpQD0sOw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6363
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 29, 2026 at 03:41:32PM +0530, Himal prasad Ghimiray wrote:
> 
> 
> On 29-12-2026 01:23, Matthew Brost wrote:
> > On Mon, Dec 28, 2026 at 03:31:24PM +0530, Himal Prasad Ghimiray wrote:
> >> XE_EXEC_QUEUE_PRIORITY_LOW maps to GUC_CLIENT_PRIORITY_NORMAL, below the
> >> KMD_NORMAL priority of default exec queues. GuC schedules by strict
> >> priority, so normal or high priority queues, e.g. compositors, fully
> >> using the engines may legitimately keep a low priority job off the
> >> engine for an unbounded time, well past the preempt timeout based
> >> hold-off bound. Its TDR then sees the job as not started or its
> >> timestamp stuck and escalates to a GT reset, killing healthy queues.
> >>
> >> As an interim workaround, keep rearming the TDR of a low priority queue
> >> while its job makes no progress. A job that runs is still bounded by the
> >> job timeout, and a dead GuC is still caught by the TDR of other queues
> >> and the H2G/G2H response timeouts.
> >>
> >> A robust replacement requires GuC to report whether a waiting context is
> >> legitimately blocked, tracked separately.
> >>
> > I thought of a another interim W/A that makes all of this work better.
> >
> > It can built on top your other series and we can drop this one.
> >
> > - Anytime job hasn't start or timestamp is wedged at a value, toggle the
> >   scheduling on the context via a H2G.
> >
> > I think it responds (i.e., we a G2H), we can infer that GuC scheduling
> > is healthy and we allow the job to keep on running without escalating to
> > a GT reset.
> >
> > What do you think?
> >
> > Matt
> 
> Sounds good, I'll drop this patch. I'll keep the preemption hold-off first,
> then on
> each TDR toggle scheduling and rearm if GuC acks. A missing ack already ends
> in a GT reset.
> 

Yes, exactly if schedule toggle doesn't respond we'd then do a GT reset
as likely means the GuC / HW is toast. 

> Not sure about multi-queue though. Toggling a secondary never reaches GuC,
> and toggling the primary kicks the whole group off the engine. A job can
> also just be waiting on other queues inside a running group. Maybe rearm
> while the group timestamp moves and only toggle when the group is off the
> engine? Or use a no-op CGP_SYNC as the probe? Any preference here ?
> 

I'm not sure about multi-queue either. Niranjana would be the expert
here, but yes, I think the entire group will be removed from the
hardware, which isn't ideal, though I do think it's functional. If we
had some global timestamp (unsure if we do), we could sample it and
elide the toggle if it's making forward progress.

> Also, does the toggle push the context to the back of GuC's runlist?
> 

Yes, by default, with a value of 0x1 in DW2 of H2G (see
MAKE_SCHED_CONTEXT_ACTION), but a value of 0x2 will put it at the front
of the runlist (see GUC_CTX_RUNNABLE_STATE_RUNNABLE_TRY_RUN_NEXT in the
GuC spec). So maybe we should use a value of 0x2 on re-enable?

Matt

> Himal
> 
> >
> >> Suggested-by: Matthew Brost <matthew.brost@intel.com>
> >> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> >> ---
> >>  drivers/gpu/drm/xe/xe_guc_submit.c | 5 +++++
> >>  1 file changed, 5 insertions(+)
> >>
> >> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> >> index 2d4134a2c4e0..13edad9ff28d 100644
> >> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> >> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> >> @@ -1489,12 +1489,17 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
> >>  static bool job_held_off_by_preemption(struct xe_exec_queue *q,
> >>  				       struct xe_sched_job *job, u32 timeout_ms)
> >>  {
> >> +	struct xe_exec_queue *primary = xe_exec_queue_multi_queue_primary(q);
> >>  	ktime_t now = ktime_get();
> >>  
> >>  	/* A zero job timeout would rearm the TDR back to back */
> >>  	if (!timeout_ms)
> >>  		return false;
> >>  
> >> +	/* FIXME: Higher priority queues may starve a low priority one indefinitely */
> >> +	if (READ_ONCE(primary->sched_props.priority) == XE_EXEC_QUEUE_PRIORITY_LOW)
> >> +		return true;
> >> +
> >>  	/* The job had already waited timeout_ms when its TDR first fired */
> >>  	if (!job->held_off_since)
> >>  		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
> >> -- 
> >> 2.43.0
> >>
> 
