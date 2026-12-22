Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B8E1606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 20:56:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nb7fJTf0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5042010E788;
	Tue, 22 Dec 2026 20:56:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D936C10E788
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 20:56:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797972966; x=1829508966;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=cyva4DPVwQDJcO3ay5WmvSW5Io5/xhii8r56nO3pqi0=;
 b=nb7fJTf0ydDGiQ8PjAiXdYbVWP7QP2FRyy0lD5dp8YTtOazbM4lyoAjE
 0aM4RKJqIflb1pIH6Oityl/KxM9qRbMkxDC0CX5MfBW3bsklNGmhswxKk
 sSNY10J4cCb7UMydBo6Ddj8wyvgQu02zX09Yr59eL9meiI3dLxNf3q3z/
 lv3XtTOjqHG4UBOxWlJ6dPMBBCIYbjphz5F78wn6xFgc6GpSUUhhp69U1
 vILrc4b6lOSgnsoozArXS2m4oHVT4yqd2fXI0lL9piiJG74LnbDjyShrD
 Oq3B6ZPkRTfGkVZk6AjU0NBC2QrAiw3P/e/DuhfqWg0oes0AHKi0zQla5 g==;
X-CSE-ConnectionGUID: nUKg1alASByS61zNd41n2w==
X-CSE-MsgGUID: tZeoUFonS4es1zJSPq24sg==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="1847072"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="1847072"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 12:56:06 -0800
X-CSE-ConnectionGUID: tOK7X2VXQn2g6OVLK8gqlg==
X-CSE-MsgGUID: sat8M6paQ1yYxFTxgqEaCQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="19154147"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 12:56:06 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 12:56:04 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 12:56:04 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.42) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 12:56:04 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UtEGRXSXCavX6vAbEfTZ2MYOvjj+W1H1XBKDjti474kULUX6OvfnSqHGdlEAVuHtvF+GuLp5/3gvtlZ4LhNNhZyUB4mhtoEBPBjiPjn/Lmyd9clhPUG1+zEyR6Eedt0vf97w6hCBFB5ZYSanBpj2i+W8HavYGPY+GzHWnYe4XDt1LTA5sCYELKPkoDpTjzv6iQzrfvmxFReLAwularJoSzM3rgDeP2oypzwgPabCmx0giC5ZLuBjeKpMqNdWcMfaP0VuBYg7nJWiAA9mHrDDodAnZ6eQBLDPOg+wFMXZCzIi+/T9nRQcQnZLYNAPE9I/j9HcHqyxpRzgQtNm7pbM0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ToZkxTg+8PG6FHo/o8+ww56bMlWT55bKHFnhH802CFg=;
 b=Eib+WDdHczJIyrfgOhJnufn/g3p8A5g95dSydLBbfq/Egch6GhS2qzpBg+gi3T2Iofk+rcitPmWP1eFfgBtK6O7KJFaeAH0ATJOoBWtvkMtl6lAII71/rMNUwiltMUCJLXtz2C1WdgLRwv5FyMAVCbqHfI9G76v5M/TjmBCaRZZ3pWuE8fO89v+isgZQURXa5ptbjW3o8ywKhP9T4Hj+gcs6Z00P6Q5xMGPrlgJX7/Dt6xxHHDkSjO/Y8x2qKdtm0ZXrialX/6VDbEbuTh3PjtmCDxpNSxoAcZoESxZYTWpAd66FkrWXPcD1ATMScD3quWOoQYFxqWRPDl6MulC87Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH8PR11MB9699.namprd11.prod.outlook.com (2603:10b6:510:3a3::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 20:56:02 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 20:56:01 +0000
Date: Tue, 22 Dec 2026 12:55:59 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>
Subject: Re: [PATCH v6 3/8] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
Message-ID: <ayrj37OPVqjSteiN@gsse-cloud1.jf.intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-13-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222165518.2200388-13-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: MW4PR03CA0268.namprd03.prod.outlook.com
 (2603:10b6:303:b4::33) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH8PR11MB9699:EE_
X-MS-Office365-Filtering-Correlation-Id: ad9808cc-06f4-4192-7743-08df606dfc86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261028144727099003|261026140227099003|261021123027099003|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: pwl2lu8r5bvAKQPwIz8/2/lwI/+RE1niLKNOe7rTqz20zwJwhzS2A6leULeD9d8aJuUAdUaT1ZpGmnRWzl0/motVfZEYdcy8U015k+uWpPjgn9ZzsiszXv2A9MpBUqCtnoIqXQYot6Pwv4c406tkhhaYtk1BtK8eR7r26E2ad8rYw4TF45Au6Nyx8cfmtEY4l2uIG+7r7JhaG+044r0ITG88tR/62PWf3z6m6C4UG/QeuFD9K6wM0JISKOfX85WuqU3rAINBpZNEMsh95wh650fdYg1vFCK411eFv2eaCW3+Vp1f062NtKcClLeJN1MDCxwElYmlExYcGd1hh149O8dkfEsoJ8Air5qj9NK9TlouVEt5L0TB0kM4YwkdmhMjDoP3wmMG9csma9T0Ac1A0Hy295DL2MmcCErZoqgUxtRobEsQnQ20PMyUw140WL7IGyuZI8uMoGgmwDyj0d3F5DpGe75viCkKgawMmh8UaV3+ljBAXK+02c5q0GIihuLAJdpg3075kIqr5JoSB8B9KFyS9uGteajcgolrVsBb7Shhr0Z2jjlGtB5R651QAGrgPjPqYEEj3tibzXY8WhlFpTIyyD8yHLqHIbPl+M7dZjxxSrB4kOpfX9sMv3/ORXQpTOHaJR6aRbNYC7Ly6arPanL9ziUT1qeP/przDt5wQT4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261028144727099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?gtK+GljQDaRbUY64p9sR7s3DuiD2wI2uFyXacs/ni/MxknMCg0dkMzkWgLqh?=
 =?us-ascii?Q?SilgcNFFCYaTpSP99fMf+UVcJH+BeOI1nrl1j+v0D7RkitNZhSqFcX8wRrvh?=
 =?us-ascii?Q?X9oyzYEhrvCFjE3KF9pniiQ3kXzORjKWxWeOD5jNJgeHl+PSH3q5pM+bD/3F?=
 =?us-ascii?Q?90Ci1MUezNRbsxfkmWwS6RV9r+EBduBWeRiTreFFQz6QgV7OwzVoknJQuBTC?=
 =?us-ascii?Q?2dTQVCxbNJFWfJfxplJgil5iQ0NiO8en3sPQYebRq/MPDNHDUQ1t1DPoPvPm?=
 =?us-ascii?Q?qj5yOfq3CUZbNbhApjiNz1noRHwMFaX2Aqf9wpnvUDqYDBklAVm2eS4Wq3ag?=
 =?us-ascii?Q?v/Ne57eiYw3RPNgkoq6gl/8tAcWMAt7ZYw9upy/0KwhtadDyKqObnU5fC93S?=
 =?us-ascii?Q?xFaBnioeiX+YYTjmrc7/ZGWp4g9Rf9/i13QVdr/Ha18Wy8XKX3KckFzxrys4?=
 =?us-ascii?Q?UJtTvk0henvfObXKzV4pKtQ2RCwFSZXWfJ6YPedc6qqFwxrjWqYC826RZVM7?=
 =?us-ascii?Q?nFywDmmmhgpA50vyu9S6T5x6ghUUsJQtcv9Q2+UA+N0o0Jns80TtAA0yISqR?=
 =?us-ascii?Q?5h708pWdi2LLIm4u6fy1RvIjKt/jSsFmp5XBOuZEyKgSI7jbkwNPyX5+5LkD?=
 =?us-ascii?Q?6IweYxVu4iNELXp8cwtGNZkmIwZUOIGqk2FqqDF34WtmX2iqWxgbLemkuqQJ?=
 =?us-ascii?Q?/ey2kAzlkXUylMqL+wRjkPX3DH8BZHjd5ZwL3VpeRLo5ES1gsAaipjJo4h5/?=
 =?us-ascii?Q?KW4hwV10e87g1FPd4RKVHTv1/cEcd+ndQ7LRIjXPxsOvygpCI6cVH10dX9Tu?=
 =?us-ascii?Q?K6Cv2ug/0YYwSx/y0HO6zDiC1D3BZeZ1oTLzfX9GJkC+TJiW3Bby0VeIfdmu?=
 =?us-ascii?Q?SDIGeZpF39sIaUkaMK/VLX/hYDz6CA2pmyydS04aXgUQikjrCaJU5X5vaBEJ?=
 =?us-ascii?Q?hpJEgqb5YYV0f8kQaGraK58wnEyOyZ9TRJj8sHU2D9LRtMyXOgS5rFMVgOGW?=
 =?us-ascii?Q?i7u56moWhx/ki6+hZEgbA3vP4hovoUU3uq0b25VA//OHKAn2uYLJwKjtLXc6?=
 =?us-ascii?Q?/e4lPNnSt7XxlJzRuVkKA9AR159Q+Ul7wWeV74z8e1qExuXA6Jfh9kPMSV4C?=
 =?us-ascii?Q?ce9q1z/gZbvbOlcUehJJtxJkX4TPUtXoEIbdv9W1dP4Gd6e/7vHjxWaL39B3?=
 =?us-ascii?Q?x1NDYc6JATXKEPDYonx1jGARV4U+6eAkiZdCHDVavRu3BBYXc3BXfiAItbBk?=
 =?us-ascii?Q?NHE11ycuTp4NfQMlVJPEwbah6mmUTC/Ia9OP/Xk2JXLXMkW748HSNow6Bl5c?=
 =?us-ascii?Q?nKLc4BDflrtm/IKeUlb7VeUwg2zNj7KLDsa8kryJYU7hW2PVr1nJWKz68XBL?=
 =?us-ascii?Q?4O8pKQ+5DeTODpovmjR5FIO9tmzleX8CAO7Vk1zoiOPVem2GiME4FQpQQddd?=
 =?us-ascii?Q?RCsAyWEDNbyw7NdXXfJU8WKRaEMWmPQ/Bl/kYxhhILR3zamh1fgZIfTQNt1O?=
 =?us-ascii?Q?0iYPEpoMu2f74U4SeGBdp1Kxis8Ah2KLEVyXashlQ3duqlrlYHKei3+smEqk?=
 =?us-ascii?Q?9zqSiPfQa4w25/vCemw3fYYWLydyDVwyRjiRd82dGlVg8G/gz90mLoZh/h5G?=
 =?us-ascii?Q?/6svrIVjUUYVfHWMhy6PrUR+hg0Z9ExoXk5d31BYgPgr/W/9M15Yf53i94sK?=
 =?us-ascii?Q?4NMhE/5PqAiFeJl6KviD7zftrIT/whpeNjrqxHNXV7AdLr+JXxBMZVGldQoM?=
 =?us-ascii?Q?hlWG4F0S3CilRRbQf3Ls0GA2BY+qev4=3D?=
X-Exchange-RoutingPolicyChecked: bOj9Axn8FXSXKStKCnfVLKdZJmkIJETBLIxkaVruCpwscQkv8MYfVfRPyNUb7v3qKsWuNPrzuhNwsIj2WcPGk2xHu+UlyzQ1HbqhYjpZmorn4FANET8dE8VicnrLxYQMjB6OTS/SMW3VgSWxOqE8JRgle4FVB3t1fvAH0xStwPikYg8qMB72VaoT23zP67L+Ob5Q+m7nFaEA70jgJsmRy/0J0NJ2MUhtBRK+iy3OOQXnaaMf9ZbxEUobBZ9Ege1qwi9gMpGYQryYdw4WZeedNLTMXE6MOeGkRY9CmdJRATJLDR/3Trfuudhvqp9lXklLGcnpXXTThByzdSy9o+j6og==
X-MS-Exchange-CrossTenant-Network-Message-Id: ad9808cc-06f4-4192-7743-08df606dfc86
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 20:56:01.6085 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Sgbf/aVF9PqIzPHyG6At7ksYMd/b5wlevxvLdjJ3EibCmoMRQgZNaZNPoOZwRmdzPL55021VIrk/3FnFxO63FA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9699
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 10:25:22PM +0530, Himal Prasad Ghimiray wrote:
> A job queued behind a context that is slow to preempt, e.g. an LR
> compute kernel, can legitimately wait up to that context's preempt
> timeout. When this exceeds the job timeout, the TDR of the waiting
> non-LR job fires first, sees the job as not started and escalates to a
> GT reset, killing healthy queues.
> 
> Rearm the TDR while a job has made no progress (not started or stuck
> context timestamp) until the engine class preempt timeout, plus the
> margin GuC needs to reset the holder and run the job, has elapsed.
> 
> v2:
> - Use the max preempt timeout of RCS and CCS for either class (Sashiko)
> - Track hold-off by elapsed time instead of TDR count (Sashiko)
> - Skip hold-off for a zero job timeout (Sashiko)
> - Reset hold-off on job (re)submission (Sashiko)
> 
> v3:
> - Add XE_PREEMPT_TIMEOUT_MARGIN_MS to the hold-off bound (Sashiko)
> 
> v4:
> - Move the hold-off bound into xe_exec_queue_preempt_hold_off_us() for
>   reuse by OA (Sashiko)
> - Escalate once the hold-off bound has elapsed, not one TDR later (Sashiko)
> 
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_exec_queue.c      | 29 +++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_exec_queue.h      |  2 ++
>  drivers/gpu/drm/xe/xe_guc_submit.c      | 25 +++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_sched_job_types.h |  3 +++
>  4 files changed, 59 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
> index 196de68d9d8e..656b740d90d9 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> @@ -1599,6 +1599,35 @@ bool xe_exec_queue_is_lr(struct xe_exec_queue *q)
>  		!(q->flags & EXEC_QUEUE_FLAG_VM);
>  }
>  
> +/**
> + * xe_exec_queue_preempt_hold_off_us() - Longest time GuC may keep a job off the engine
> + * @q: The exec_queue
> + *
> + * GuC may keep a job of @q unscheduled while it preempts another context, which
> + * takes up to that context's preempt timeout plus the time to reset it and run
> + * the job.
> + *
> + * Return: The hold-off bound in microseconds.
> + */
> +u64 xe_exec_queue_preempt_hold_off_us(struct xe_exec_queue *q)
> +{

This really only works if at most one queue, at the same priority, is
ahead of a job/queue that hasn't started or whose timestamp is stuck.

I'm thinking we really need a better solution here. What we want to be
able to determine when a job is stuck is whether something is
permanently hung on an engine instance within a class or whether the GuC
is completely dead. If something else ahead of us is making forward
progress, it's generally OK if this job isn't getting scheduled.

IIRC, this not-started/no-forward-progress check was introduced when we
had a bug in indirect ring state switching between engine instances,
where some odd combination of GGTT addresses would permanently hang an
engine instance, and only a GT reset could recover the device. We've
since fixed this, though.

So what I'd really like is a robust solution that scales to multiple
queues ahead of the current job or higher-priority queues starving the
current job from getting scheduled. Off the top of my head, I'm not
exactly sure what this would look like. Maybe it's a new H2G or
something, or perhaps some shim we can use to inspect the health/run
state of engine instances, etc.

I think this series is OK as an interim solution, but we really need a
fully robust, long-term follow-up, as I foresee this will keep breaking
until we figure out something better.

Matt

> +	struct xe_hw_engine_class_intf *eclass = q->gt->eclass;
> +	u32 preempt_us = READ_ONCE(q->hwe->eclass->sched_props.preempt_timeout_us);
> +
> +	/* GuC may serialize RCS and CCS, so either class can hold off the other */
> +	if (q->class == XE_ENGINE_CLASS_RENDER ||
> +	    q->class == XE_ENGINE_CLASS_COMPUTE) {
> +		u32 rcs_us =
> +			READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_us);
> +		u32 ccs_us =
> +			READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout_us);
> +
> +		preempt_us = max3(preempt_us, rcs_us, ccs_us);
> +	}
> +
> +	return (u64)preempt_us + XE_PREEMPT_TIMEOUT_MARGIN_MS * USEC_PER_MSEC;
> +}
> +
>  /**
>   * xe_exec_queue_is_idle() - Whether an exec_queue is idle.
>   * @q: The exec_queue
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.h b/drivers/gpu/drm/xe/xe_exec_queue.h
> index d48775ef6baf..f53e89559cd3 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.h
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.h
> @@ -117,6 +117,8 @@ static inline struct xe_exec_queue *xe_exec_queue_multi_queue_primary(struct xe_
>  
>  bool xe_exec_queue_is_lr(struct xe_exec_queue *q);
>  
> +u64 xe_exec_queue_preempt_hold_off_us(struct xe_exec_queue *q);
> +
>  bool xe_exec_queue_is_idle(struct xe_exec_queue *q, int extra_jobs);
>  
>  void xe_exec_queue_kill(struct xe_exec_queue *q);
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> index 7ffeb9a5f1d9..8b6d1f30196e 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -1340,6 +1340,7 @@ guc_exec_queue_run_job(struct drm_sched_job *drm_job)
>  			register_exec_queue(q, GUC_CONTEXT_NORMAL);
>  		if (!job->restore_replay)
>  			q->ring_ops->emit_job(job);
> +		job->held_off_since = 0;
>  		submit_exec_queue(q, job);
>  		job->restore_replay = false;
>  	}
> @@ -1476,6 +1477,23 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
>  
>  #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
>  
> +static bool job_held_off_by_preemption(struct xe_exec_queue *q,
> +				       struct xe_sched_job *job, u32 timeout_ms)
> +{
> +	ktime_t now = ktime_get();
> +
> +	/* A zero job timeout would rearm the TDR back to back */
> +	if (!timeout_ms)
> +		return false;
> +
> +	/* The job had already waited timeout_ms when its TDR first fired */
> +	if (!job->held_off_since)
> +		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
> +
> +	return ktime_us_delta(now, job->held_off_since) <
> +	       (s64)xe_exec_queue_preempt_hold_off_us(q);
> +}
> +
>  static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
>  {
>  	struct xe_gt *gt = guc_to_gt(exec_queue_to_guc(q));
> @@ -1485,6 +1503,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
>  	u64 running_time_ms;
>  
>  	if (!xe_sched_job_started(job)) {
> +		if (job_held_off_by_preemption(q, job, timeout_ms))
> +			return false;
> +
>  		xe_gt_warn(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, not started",
>  			   xe_sched_job_seqno(job), xe_sched_job_lrc_seqno(job),
>  			   q->guc->id);
> @@ -1495,6 +1516,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
>  
>  	ctx_timestamp = lower_32_bits(xe_lrc_timestamp(q->lrc[0]));
>  	if (ctx_timestamp == job->sample_timestamp) {
> +		if (job_held_off_by_preemption(q, job, timeout_ms))
> +			return false;
> +
>  		if (IS_SRIOV_VF(gt_to_xe(gt)))
>  			xe_gt_notice(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, timestamp stuck",
>  				     xe_sched_job_seqno(job),
> @@ -1507,6 +1531,7 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
>  		return xe_sched_invalidate_job(job, 0);
>  	}
>  
> +	job->held_off_since = 0;
>  	job->sample_timestamp = ctx_timestamp;
>  	ctx_job_timestamp = xe_lrc_ctx_job_timestamp(q->lrc[0]);
>  
> diff --git a/drivers/gpu/drm/xe/xe_sched_job_types.h b/drivers/gpu/drm/xe/xe_sched_job_types.h
> index c8cdbe68843f..b7a78dead363 100644
> --- a/drivers/gpu/drm/xe/xe_sched_job_types.h
> +++ b/drivers/gpu/drm/xe/xe_sched_job_types.h
> @@ -7,6 +7,7 @@
>  #define _XE_SCHED_JOB_TYPES_H_
>  
>  #include <linux/kref.h>
> +#include <linux/ktime.h>
>  
>  #include <drm/gpu_scheduler.h>
>  
> @@ -96,6 +97,8 @@ struct xe_sched_job {
>  	u32 migrate_flush_flags;
>  	/** @sample_timestamp: Sampling of job timestamp in TDR */
>  	u64 sample_timestamp;
> +	/** @held_off_since: start of the current TDR hold-off without job progress, 0 if none */
> +	ktime_t held_off_since;
>  	/** @ulls: ULLS state of this job */
>  	enum xe_ulls_state ulls;
>  	/** @ring_ops_flush_tlb: The ring ops need to flush TLB before payload. */
> -- 
> 2.43.0
> 
