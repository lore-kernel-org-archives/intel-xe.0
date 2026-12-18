Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62691606A32C
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 00:07:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fGlqzxZS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0D73C10E5C5;
	Fri, 18 Dec 2026 00:07:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 93D2410E5C5
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 00:07:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797552432; x=1829088432;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=KYk7v87qq2ElhCzLk2ImC2OU0U9SgXH/trHSQ1DIRVE=;
 b=fGlqzxZS6GoZJN1ngAqMpr50OsLdyU5csHVWm9e4BlzHSIDpbFTODI1v
 mxK0OkNs8moWxigTOGhuLoH3diVjOr/FZSrw5R5yRVRaLq9wOQcLF7oVd
 aWZuWes2SXD91ajVebjb4iyMJ1JbC3UTI9TsTBoEjBahKXkRHezlD7QFA
 RcH2zzIPGKoPxjQGYB3mvHOu2Jt/2MBJo1rYxrVJ8vpAVqRzLr1SINwcV
 Wg0S1qCOBBLPBD51LYbD1WJVGQBCId99EavjNoew3LqTI+mZkImwBB5vU
 rM6SV/sz/fxLsP/YY+5fxuuSfbQ2C3bVclrslnsLfAHFHCp0slY4/IobG w==;
X-CSE-ConnectionGUID: ZWkukILnTZ6Vj3UY73rd0A==
X-CSE-MsgGUID: mKGkAR+DQ1Gqs5kuIjBiVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6615001"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6615001"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:07:11 -0800
X-CSE-ConnectionGUID: fFAIaWnxSfahQbnNNpXq9g==
X-CSE-MsgGUID: BCegVxQ6SCuXlkysEl6DZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19537679"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 16:07:08 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:07:07 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 16:07:07 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.21)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 16:07:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=oVZXo46+ZePWlVgR/yC4/QXnh6h+VfloXMBQsGkSQ/BeM5QfwsDmiD/gP0o7LIEEZIwDZd4XKSWO7lTaorGgvcX2oFSuALzMJM1INJkLp+Fp6QdkGzIYqmI96p8nfyhC+b8OzpSGaeopaNnMAyOjRv1XEi8Dzwgvnorf7HPNENG4zv0Sofjwosle3ZLweeO2wZw/CzZJ0zhaIIJMLqFc00bsNxDiQb7RFOTznMpd50AKFmuWQI/5ZjkNyUcAKdiwVBDt9wP3XZctFMax2Hs47X/iuL0vnmviushHYJIed94d2wWTeUMp12duinQYXvIe6GaENy2l8vkeQcpfmaa8zA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KYk7v87qq2ElhCzLk2ImC2OU0U9SgXH/trHSQ1DIRVE=;
 b=inj/YCgxN6rGw1U4TEYQG2BhDIElbfG8Fr91pT9TG4ApWbvK/q8EP3pW7WUAN7mX67YBKsUzd/8PkfIQqaAeHisJCV0trIrxbIMtXqyasljd1rAiij/kv26qzLhYhT8a/TB4YOzv8t68qkdJ3AneTMnOGgw+tPSxYCyDPQd0GalpgbRC+imOOpNkcDJGpJURsbP1LCUhGUFEuj0O8cn5iNAckY7nrElDhg+GjuTAG5XMaH0dldtbcGWTvyVlX9n8oKxFXxF1n8nuqaRcuKDe/ALZ4tuk2otcgNrqcwpyPgnl5g2ilLwp15xVnGYL4i5klnV+VTzqyV2AlySlfBSXeg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CY8PR11MB7826.namprd11.prod.outlook.com (2603:10b6:930:76::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 00:06:55 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 00:06:54 +0000
Date: Thu, 17 Dec 2026 16:06:52 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Niranjana Vishwanathapura
 <niranjana.vishwanathapura@intel.com>
Subject: Re: [PATCH v12] drm/xe/hw_engine_group: Fix resume racing a pending
 suspend
Message-ID: <ayR5HKJRLuK2yp+F@gsse-cloud1.jf.intel.com>
References: <20261217115525.1747337-1-krishnaiah.bommu@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217115525.1747337-1-krishnaiah.bommu@intel.com>
X-ClientProxiedBy: SJ0PR13CA0210.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::35) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CY8PR11MB7826:EE_
X-MS-Office365-Filtering-Correlation-Id: cc942c10-0319-494d-2092-08df5c9ad2ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|1800799024|366016|11063799006|56012099006|6133799003|22082099003|18002099003|261028144727099003|261022105027099003|261026121527099003|261022075727099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|261026140227099003|10067099003;
X-Microsoft-Antispam-Message-Info: KHotfoUQU5NyphSPVYuOTFXaHpe13+P1FCBgupcZPg62AcbB1Fo0cFU2FrqQDll4bhrzO9ErmWc7vEuVj4HSAZ1L8/HpZ/JvHoWpwImziF9eD3G8Jy5FPZH+IqPVgKugpdTD2q39vr4pb2h9bCiDV1kMVE5G2Pn7lGCAvVhYaXhQKS+tYHyQXX3C0aK5bsgLqmZzFViAWas7Ngd++Ukmdn3E01skThFpO93NkQb9y9zOKSeBgqyejf90L7RZHzPA8qqWtmyz2BMqSgaX2CJuaHSrICNJdyrVpliL6Z0Xp5AqiFUcbz4EqcyfgGVV11yIxMCLlJLv+rn35DAjze5C+GO3DaaLC+pZZQERf614R0YhYBjJWtudaWvE5NxqCvFXecD9YTvfZApV3BUvpA5cWPMraiWWBfgrp0LcRSqD3QOVph/l3Uf0236d7z0rILQW21ApjuSVvmLXXroqvGKhyt6YVlM5y903MlYQkJ11uityqYCpEOgLMG82s9k1FViHZCDrdFyFh5ZREKpTcN5Wm0ML0a67KPhT7rjdgSsK17bhi+J+vnTpWdQUv6dJrn25B+OssmqfAHJpyHb3gV5z8R889HnV4k7ZU92M2mWpKApxULPUKT9uhTKKG6zi2qeQ
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(1800799024)(366016)(11063799006)(56012099006)(6133799003)(22082099003)(18002099003)(261028144727099003)(261022105027099003)(261026121527099003)(261022075727099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(261026140227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?z5IyXIpcSJk6GiDPPb0NrOh/nL6auogDlM9ox6a0hsz3rnZ6GuLK2z9D4RII?=
 =?us-ascii?Q?rO3C7FHLIO7K6iao8Le7xV7Jxik6Dj7Jm7TRJzy6pDrZfLqcfIWPSIk1doMh?=
 =?us-ascii?Q?PeDtT77T+zAB/iS+v8opnqxjzCBIxnChx79Lu75HSIR4MmL2DveQm/RGdup1?=
 =?us-ascii?Q?oZFjPo2ShQYTXG9UKqmcjS89B6/8yiD4yH+tUEbygXqeWmubvvCduv22d2kx?=
 =?us-ascii?Q?Cf7+G/gA421wzIvvslxfTASYH2T/a4+61LO5pmfOmIx/ysHn5ERgqZ9xUME8?=
 =?us-ascii?Q?6QJDjeBNhi3m5qeqpBAtHPlvVz7eoIb3pKVOb1uYu0/fZZgX7nxy91goIPKU?=
 =?us-ascii?Q?hRpmkdl/J2LksxKVZTZx1VcDNhTceGmpWfoBACe5b7p6IR04SAZ/McFiPngI?=
 =?us-ascii?Q?8WjUa5KdHsjNQjlemNoiJygfbxsa1RM72yCJd4BvZGho0J1hb4iF4FbGmbiY?=
 =?us-ascii?Q?qIwttZYKvHfS+OffGrRba1ewFKlFfOF7Y8j7/s2cgRfI6Ij6sT4pS07aS2RG?=
 =?us-ascii?Q?USLvqfGAWo6Boe8jCrB9wGb7Ztgf0rrlXOm2/YeojvYBMEdrBTHLDXc6xeji?=
 =?us-ascii?Q?OcGzLn2zseXLeyixcf7VxkIJcDrpO3rSmy6GIoDfqp+vRQ9Sb6W7lygk8vj8?=
 =?us-ascii?Q?yL+tJRgxoDpnd7vBhPAzxHqj0RSmzir5qSQUpK1AhCRY3BzFDQ2zJpxbx4Qv?=
 =?us-ascii?Q?+3t57YFyEmElPd3RLbPFy5zceAFX+ZDWjqu8WQQzezzx0wRcZTHKWOr6F3Wz?=
 =?us-ascii?Q?rU65rgPbvJVLgsSxDZpwpj3pW14/rB/+mhyhh4bS6QJhs221j6QNoNllF2KY?=
 =?us-ascii?Q?9E6WBNmZxxWt6eIlN9lRGHtlrTrnUIFYITHqQqJF/GjbTQT4urqajTvyKtU5?=
 =?us-ascii?Q?kdI1SNoa7I8yZJkvOhVfD9vxT9scriyyYGUTmgc0eJUAkwwwuR6B0LSyxQEh?=
 =?us-ascii?Q?ugyx1wVyJGyv9O9Ac+UsZdDLkr+PbHZgo90h3fo4dW8TGwB/JWqNrl76h0DO?=
 =?us-ascii?Q?qQMVIgcl+EyA9LfQPoakwokSjpzM39yBYw4WKAaKV7+2Q8yqH7i0ydKrfY0F?=
 =?us-ascii?Q?JwDJ8XcJMpXNyjJKGAoGva/WtEgnV4fWhCtsjr+L057PYBbw1qwYHYhUWIvo?=
 =?us-ascii?Q?hU/1tyWipos9citeX+kJZrtMw0mEE1p6BcxDtEozdLMWjOwPPmBbn8j4h0BJ?=
 =?us-ascii?Q?Ravyqp+1AYD6WKKRYmmrMdzl74Kc+vX9UXMhzBpSgkVGSC2kX5uHh75CJqBZ?=
 =?us-ascii?Q?FPMly2IAMu4hMVbXxhrEL7YFi7teMu/3VscJtBW8ZYmqFp1HKKx34tISho9W?=
 =?us-ascii?Q?80F/pfbK602Lo8hbcP0dZIsA74DWFM4gVVQVByfhuls3nUgd+ffgAVPNnqdC?=
 =?us-ascii?Q?de1ffcV1Ya+JBSpSaiLnJolJb1E4C20swjJL9lxxZud/WhR+qIrzCxcs9PzP?=
 =?us-ascii?Q?0uj0w/SpwgT4rh9gYezRQkXVqaJ6DL23gTJuLqSwEqjNIxXI5bif1iGtOsw1?=
 =?us-ascii?Q?3xhcUK92zx2iRKCvdWFB5mQRQWnt6/XA1Xr7/CyZ3FSPxrayErr0tz/qPc3c?=
 =?us-ascii?Q?BnoS6SphwGDWLdx3dj/nzlAsxZVsawpn8pR3yJgpt6x139XDftTFFgg4Z2Ty?=
 =?us-ascii?Q?ldEGfZJGOHaSSSOQfP76LM9z/f3J+RBB2v2lmtYN/yiqaf8bH+2bGZ3gKOOO?=
 =?us-ascii?Q?frkC0+gxX4r+sn4Mh34HVcVVH7YimWa90YZyY2w9JvUPFyLbZ92pSxCgzVR1?=
 =?us-ascii?Q?e/FAmRJGEpf+QJJW6276rjMUcD/dG3o=3D?=
X-Exchange-RoutingPolicyChecked: bMSF4Cr2qqBkZN4kTcWKL2CEIMu2gGRRhLvno4PONx+y9Gu6L0lzjecCA6TeBEVdrCjzpu70S1V6C8HPyCopxqCf2zb2KnjRP0AUdbGyInGPreBRZZ01YsaA41/l0rSkkB6eXwxWSIYzsF2v76X1LzwyHt0p+A8hOm/gxJs5/F1u+HeJf6k8nnNNxfdNIzZ9uae/433P4VpKOFa737Z5q4dm/nRHx0ICH4bu9tpZXsbujh/5SMk34RhJ66geA2esmsP3B5ZTcOTUF9W1klhlMXsKuIlnPO22b1G4Mwo34KpkWAP86W1U/+eNnzt6RkB42YzRQ01ZkroPj+Lxd2FFuQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: cc942c10-0319-494d-2092-08df5c9ad2ff
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 00:06:54.6082 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TiSku/1B2wWcOxEdDmDiHhnYPCd7Bz/skr9GfMd3KPXLAYcEYSfO0F+JsD/6sjKQASMdmQThDALYrsUJBhbXHg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB7826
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 05:25:24PM +0530, Bommu Krishnaiah wrote:
> hw_engine_group_resume_lr_jobs_func() calls resume() on every queue with
> lr.suspended set without checking that the queue's suspend has
> completed. resume() requires the suspend to be done and asserts that
> suspend_pending is clear unless the queue is killed, banned or wedged,
> so a queue that still has a suspend in flight when the worker runs trips
> it.
> 
> This is hit around a GT reset: a SUSPEND queued while GuC submission is
> stopped cannot run, yet the wait for it returns early.
> 
> Do not treat a stopped GuC as completion in suspend_wait_*(). Instead
> have the stop remove a SUSPEND that has not run, and a RESUME queued
> ahead of it, so the wait ends when the stop clears suspend_pending and
> the stale RESUME cannot undo the suspend once submission restarts.
> Also end the wait for a queue wedged without a reset, as no stop
> follows to complete its suspend, and do not queue a RESUME for a
> wedged, killed or banned queue, as an earlier one may still be in
> flight. On a VF, do not return at once for a VF recovery while the
> device is wedged, as the wait would loop without sleeping. Fail
> creating a queue once the device is permanently wedged, as the wedge
> walk would miss it and its suspend could never complete.
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Suggested-by: Matthew Brost <matthew.brost@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Cc: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
> Signed-off-by: Bommu Krishnaiah <krishnaiah.bommu@intel.com>
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/4084
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/5790
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9358
> ---
>  drivers/gpu/drm/xe/xe_guc_submit.c      | 48 ++++++++++++++++++++-----
>  drivers/gpu/drm/xe/xe_hw_engine_group.c |  4 +--
>  2 files changed, 41 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> index a92d99026191..7910a38ca7a5 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -1417,6 +1417,8 @@ static void disable_scheduling_deregister(struct xe_guc *guc,
>  			       G2H_LEN_DW_DEREGISTER_CONTEXT, 2);
>  }
>  
> +static void suspend_wait_wake(struct xe_exec_queue *q);
> +
>  /**
>   * xe_guc_submit_wedge() - Wedge GuC submission
>   * @guc: the GuC object
> @@ -1442,8 +1444,10 @@ void xe_guc_submit_wedge(struct xe_guc *guc)
>  	if (xe_wedge_mode_is_no_reset(xe)) {
>  		mutex_lock(&guc->submission_state.lock);
>  		xa_for_each(&guc->submission_state.exec_queue_lookup, index, q)
> -			if (xe_exec_queue_get_unless_zero(q))
> +			if (xe_exec_queue_get_unless_zero(q)) {
>  				set_exec_queue_wedged(q);
> +				suspend_wait_wake(q);
> +			}
>  		mutex_unlock(&guc->submission_state.lock);
>  	} else {
>  		/* Forcefully kill any remaining exec queues, signal fences */
> @@ -2224,6 +2228,12 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
>  	q->entity = &ge->entity;
>  
>  	mutex_lock(&guc->submission_state.lock);
> +	/* Wedging sets this before it walks the queues, so it may miss this one */
> +	if (xe_wedged_permanent(guc_to_xe(guc))) {
> +		mutex_unlock(&guc->submission_state.lock);
> +		err = -ECANCELED;
> +		goto err_entity;
> +	}
>  	if (xe_guc_read_stopped(guc) || vf_recovery(guc))
>  		xe_sched_stop(sched);
>  	publish_guc_id(guc, q);
> @@ -2251,6 +2261,8 @@ static int guc_exec_queue_init(struct xe_exec_queue *q)
>  
>  	return 0;
>  
> +err_entity:
> +	xe_sched_entity_fini(&ge->entity);
>  err_sched:
>  	xe_sched_fini(&ge->sched);
>  err_release_id:
> @@ -2477,11 +2489,13 @@ static bool __guc_exec_queue_resume(struct xe_exec_queue *q)
>  		     exec_queue_killed_or_banned_or_wedged(q));
>  	xe_gt_assert(guc_to_gt(guc), ge->suspend_count > 0);
>  	last = (--ge->suspend_count == 0);
> -	if (last) {
> +	/* A torn down queue needs no RESUME, and one may still be in flight */
> +	if (last && !exec_queue_killed_or_banned_or_wedged(q)) {
>  		bool added = guc_exec_queue_try_add_msg(q, msg, RESUME);
>  
> -		/* slot must be free at 1->0 */
> -		xe_gt_assert(guc_to_gt(guc), added);
> +		/* slot must be free at 1->0, unless the queue was torn down meanwhile */
> +		xe_gt_assert(guc_to_gt(guc), added ||
> +			     exec_queue_killed_or_banned_or_wedged(q));
>  	}
>  	xe_sched_msg_unlock(sched);
>  
> @@ -2564,7 +2578,7 @@ static void guc_exec_queue_suspend_timeout_ban(struct xe_exec_queue *q)
>  
>  /*
>   * Wait for @q's own suspend to complete: suspend_pending cleared, or the queue
> - * killed / GuC stopped. With @blocking, wait uninterruptibly and do not handle
> + * killed or wedged. With @blocking, wait uninterruptibly and do not handle
>   * VF recovery (for callers that must complete on behalf of a possibly
>   * cross-process queue); otherwise wait interruptibly.
>   *
> @@ -2595,11 +2609,12 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
>  	/*
>  	 * A kill does not clear suspend_pending, the queue may still be running
>  	 * on the hardware, so exec_queue_killed() is what ends the wait in that
> -	 * case and the queue is torn down asynchronously.
> +	 * case and the queue is torn down asynchronously. Likewise for a queue
> +	 * wedged without a reset, as no stop follows to complete its suspend.
>  	 */
>  #define WAIT_COND \
> -	(!READ_ONCE(q->guc->suspend_pending) ||	exec_queue_killed(q) || \
> -	 xe_guc_read_stopped(guc))
> +	(!READ_ONCE(q->guc->suspend_pending) || exec_queue_killed(q) || \
> +	 exec_queue_wedged(q))
>  
>  retry:
>  	if (blocking) {
> @@ -2610,7 +2625,8 @@ static int guc_exec_queue_wait_suspend_done(struct xe_exec_queue *q, bool blocki
>  						 timeout);
>  	} else if (IS_SRIOV_VF(xe)) {
>  		ret = wait_event_interruptible_timeout(guc->ct.wq, WAIT_COND ||
> -						       vf_recovery(guc), timeout);
> +						       (vf_recovery(guc) &&
> +							!xe_wedged(xe)), timeout);
>  	} else {
>  		ret = wait_event_interruptible_timeout(q->guc->suspend_wait,
>  						       WAIT_COND, timeout);
> @@ -2792,6 +2808,17 @@ static const struct xe_exec_queue_ops guc_exec_queue_ops = {
>  	.reset_status = guc_exec_queue_reset_status,
>  };
>  
> +static void guc_exec_queue_cancel_msg_locked(struct xe_guc *guc,
> +					     struct xe_sched_msg *msg)
> +{
> +	if (list_empty(&msg->link))
> +		return;
> +
> +	list_del_init(&msg->link);
> +	if (msg->opcode & MSG_PM_REF)
> +		xe_pm_runtime_put(guc_to_xe(guc));
> +}
> +
>  static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
>  {
>  	struct xe_gpu_scheduler *sched = &q->guc->sched;
> @@ -2806,7 +2833,10 @@ static void guc_exec_queue_stop(struct xe_guc *guc, struct xe_exec_queue *q)
>  			do_destroy = true;
>  	}
>  	xe_sched_msg_lock(sched);
> +	guc_exec_queue_cancel_msg_locked(guc, q->guc->static_msgs + STATIC_MSG_SUSPEND);
>  	if (q->guc->suspend_pending) {
> +		/* A RESUME queued ahead of the suspend must not undo it */
> +		guc_exec_queue_cancel_msg_locked(guc, q->guc->static_msgs + STATIC_MSG_RESUME);
>  		set_exec_queue_suspended(q);
>  		suspend_fence_signal(q);
>  	}
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine_group.c b/drivers/gpu/drm/xe/xe_hw_engine_group.c
> index 418ff427ae30..6e54205eb909 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine_group.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine_group.c
> @@ -293,8 +293,8 @@ static int xe_hw_engine_group_suspend_faulting_lr_jobs(struct xe_hw_engine_group
>  	 *  - suspend_wait_blocking() fails: on a GuC timeout it bans the queue
>  	 *    and triggers cleanup, so the queue is being torn down; or
>  	 *  - reset_status() is true: the queue was reset/killed/banned/wedged.
> -	 *    suspend_wait() can return success in this case via its killed/
> -	 *    stopped wait condition while suspend_pending is still set, and the
> +	 *    suspend_wait() can return success in this case via its killed or
> +	 *    wedged wait condition while suspend_pending is still set, and the
>  	 *    queue is being torn down anyway, so its state is resolved by
>  	 *    teardown rather than by a resume here.
>  	 * In either case leave the queue marked suspended.
> -- 
> 2.43.0
> 
