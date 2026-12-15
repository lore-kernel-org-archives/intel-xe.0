Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D28B606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 23:10:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XaK66v1l
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DABBE10E132;
	Tue, 15 Dec 2026 23:10:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9535110E132
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 23:10:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797376213; x=1828912213;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=+s+JVquBXixKq3jJ6xMdEDU8Q9qTurij1SySvpR0Hvo=;
 b=XaK66v1lI5FrY4AFQi5n+JAu+Vjy569lAuAfbBO827SKoMmR4EdmMLSg
 2MGaIf5X1Fi9P03spY+G1t/NkC+mVNBDv+7sLPgWZZZ949qD72lgaoMKJ
 B4GgiWhcWn/K3rwitfd3GkpqzY2PbqcN9XNqLfZNh3boXZqqicVP/DsYv
 E/EIn4chaPujnklMxJwcZkY6uGmerIZZJhw5aCZxgQsmjEFHB3qowivtu
 9e9r0i8eoqpcXHfVp/5HG4YnUSeuv8UXg0/5SRm2XLej/9+Vlh2hj21Vi
 SqsOr7zuVVTxhGzlAUgEAu9sw8CEoNz2QaVYPP4Vr1rOlCuyKGlRmbhJq g==;
X-CSE-ConnectionGUID: z2sVUQaZTG6oO6J11fpVnw==
X-CSE-MsgGUID: HLYe9UBnRZipkaQ1Zm4vTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6470277"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6470277"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:10:12 -0800
X-CSE-ConnectionGUID: Z01RF2ArT8aQY+oS0aFN+Q==
X-CSE-MsgGUID: tkfh/DU4STCXYnt00HXPBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17062711"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 15:10:12 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:10:11 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 15:10:11 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 15:10:11 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MOqMIQZLp6El4Rw1ZVgtWe8e1zqikQmaAYMaLAknG7jKh3YmMRgfCpJWhLUF4mt6FHrzF5pRVC3gD3y2gdiYQcScGuaNp1xiHonkP6zSnBKUbZztjwfTCIBYtKghA/yfEWCXuBbeIoHN5DjGvDjXNvGwKMI1nzlCjhAIRohl3UGNBeg5tSfnmTVubSwulm+TjuDarskaO+2pxrvYOa4M9Q0Cet2dYfptJaixE2Pf+hN+HlR092QWyk2Do6uPRbLs6rza0gKDyjm81GCs6no5kijEHNLKIxqH/55Bhe35OvPVHopC18cglza/zF1ZaL5wJEYpfiqSZdRTDO4hP6Lqcw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=+s+JVquBXixKq3jJ6xMdEDU8Q9qTurij1SySvpR0Hvo=;
 b=LDyiYdfa44JfLW50+y2HGebPYQLfEcE1rf0z8J5YzsoNJlTEA6BJDPdy2KLuojnEJ1zJEjEhf5FDlTv/7aOioCx7eMRb3u6udl/HvxM9Hepxe26hMNeFMS2EWokNnEcU8nS1as+XySvfjAz0t3NoLwyXLaqjnhuuQ9QHy4fDaJSaZyiKThiue5A6zjGQm0KcM9u4bVqg+vupYzxN6xmF4OWcViN/G3Y3qsLQAn427cAFfXWupjcto6dsxkMJDb68+m4Cb14Hz3Jkpt34qgC8iL8RhsZSjhhzmiywMu+3ThqfURLuRJb3fuoXWNV+cdO/9P/dnBMti8WQ7ayxHjrhdQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ0PR11MB7156.namprd11.prod.outlook.com (2603:10b6:a03:48d::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Tue, 15 Dec
 2026 23:10:07 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Tue, 15 Dec 2026
 23:10:07 +0000
Date: Tue, 15 Dec 2026 15:10:05 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe/guc: Skip unallocated LRCs in exec queue snapshot
Message-ID: <ayHIzfLc19KVzRYq@gsse-cloud1.jf.intel.com>
References: <20261215114423.821391-2-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215114423.821391-2-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: MW4PR03CA0078.namprd03.prod.outlook.com
 (2603:10b6:303:b6::23) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ0PR11MB7156:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ed17307-809f-45c6-34e9-08df5b008f6f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|56012099006|22082099003|18002099003|261021123027099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: DfOu8X/b7FjiYhAeEPO088jT7o0JHHRL7+3tMKmAAtUdW60/kwTKlAydCI+0uJG5ZtJA4BPF/5dubSm+af40IzV51b7igu6Vawu+jL6WxEzTVO4Pu0xYl5khDOIsyONBw+0GzWkY7onJYz/uESut6ATlMfesCIR8dMjKouAvm5bfKlKh8diggR9VJF/9t9x5W7xpEdJ7llG4sAjoA7J8w/PDBhqfR3TYV0eNgKCnnuzr8xcU6gFYu3fhqQw3GVQO5LcAabR/kTpO6H+zzJkNlXZytK5y//eVgZiI3I9Yp9y+bPvZ0s/UTOi5GMgy8GGjev+YaHVms0NC3dkZtjEG+5n/7U1bF2S3eVm3DuHj6DZVnpN6DmKu9WiCmMeWUR2lsxzS0TWZV5okTS5ePf6bA8veL0UL/GOIzJE0HJH6Z+dSKqlSdDWG60HEg1uo+Jx4479CxuItRXBjVTc3l1O9NeZmy7NILfSNrfqeHPiGYpfmJzUMuPNUyEZkTtpml7HEYuQ5dg8p1vV8aSy9keFOiP2OGif85SZyEV8l+gyT6XqqGBdoH1dt7mYrH19LUm27uaaUY8JfxxYI8TbgaS+dAvThL6PB2EEBHybo5ebphYd1geQgToHd3SHfCSc8AfKujkgmn0BqQwT6Nil0WLdZOKa3VxAtOvqSBRb7/70EZ7g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(56012099006)(22082099003)(18002099003)(261021123027099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?lmP6fC8kpdNHMYN5No9MYpGM9YwFY3ozBHqQ77daGHbJYmSogjfCollnaPZo?=
 =?us-ascii?Q?OvlSEYfKp53DlGQtVpMwGvbtclfuiIzImWkgofsedrKq7oeuLZaurPtp6kej?=
 =?us-ascii?Q?1455bTdrEHbGQFfp1ldPApaPQg+S4L9xLHBxAFoOQpU0YZFcyZhJZrOT6AVl?=
 =?us-ascii?Q?ne3IkxId2z//zAMAdUlecpQ6lzPTNwab082CDtv4PQqwaRbNhRiVIKvGgGG1?=
 =?us-ascii?Q?ivW1E2mr9MqLbdSWRHMd6XcU7HrKRFgG5+7wy8uDxCYEbkq4lULSG+0KmSca?=
 =?us-ascii?Q?mJja7CsXN7RBtu6ppejIHFhUlj4oeaTmZPnnjnnU6qwfRfbZf62I+7767QzK?=
 =?us-ascii?Q?vQ8ev8j0HCDZk3aJbO+oKymTccB4J8auhgRCYGPSmhUsF6nbZDcWipBU9KVp?=
 =?us-ascii?Q?Z+KPV8OccY1v7Nb9jhAwHoit6ktw5Q37oWzLeeKeTw79GJdq1OCTvPMAaKXT?=
 =?us-ascii?Q?mDxytOd7YVh+WSVLUa0W1JCVWHOHOU/dmWjleV/ElOCR65zbFNV96ENGWOk0?=
 =?us-ascii?Q?JhNhALLqS/S9A91qcpQpY/QxgS9eBIBA0mkyBjcCkOc9WGX0Dw94RkKy4gQ4?=
 =?us-ascii?Q?oQ2VvpgwPR2k0yske8ChfTejRF0VBRKyF+KujNQHC3S3Soba8TGIjeRziuAT?=
 =?us-ascii?Q?9HpNu274tyyv+aRVYphoFc1e2sFXAIXWR7HDbFwcKsjIxBhcKwcfxQlLm/u9?=
 =?us-ascii?Q?OMNEFVCcuhaF4mxerZx5UqIIDP0yBPmRIGgdYZf0qQvyosEjUfrITK0eLq+/?=
 =?us-ascii?Q?a9cIvybtqjWi1pnqJJEKeWfxcfRG3ZD5irZ0784nPMTO73FZXC8N/XQaIgPx?=
 =?us-ascii?Q?yao5Ouo5SKhne5NfZWO5NEH1g9hXTP/iA8V5nfz/6RH2OwdoWV0KvEX/m+TB?=
 =?us-ascii?Q?ni6V2scmmdtiUnZQEEDHiFpmwHQMROYm+9I4A1Eq9OouZ1Of3L39lYzI6uf0?=
 =?us-ascii?Q?JmMfYkNd7jlEVEnqGF1hP3lQniOpl9hxpoaWaP6/oPIEBIVvEZKumclwij9s?=
 =?us-ascii?Q?WQj2SluG2UKdFvBzAHuEhCN9zuTEeWw++WSIiZR+sC0uQ15ytUHUkMRL0i78?=
 =?us-ascii?Q?Simzc4yL3SBeOIYZ5sszWG+ECpjx1or0wUVehpXf7TQA3omsHoYlAwPvS4Fh?=
 =?us-ascii?Q?NCwWPltDQfH+UEMiIqXBFgQgEGbR+BE1qG5DoWia2/XgIig9ThFZUmCKB+8Q?=
 =?us-ascii?Q?f2m1auMrRIpwjcZaes7wB46E0xfgNlty9qMS7uQLUT2Dm5WwSN60IKonc9gB?=
 =?us-ascii?Q?/ewIaYn5CsIGy1/2R85RScCug2yNE73ZaEvzep1M97nDKTayiNWDrL41gu4+?=
 =?us-ascii?Q?IeTiBj3Qxxfr/5+mpaeEX4Elh8GmpmYxrwQnnKxgNM5c/jQSTe7b86OJlEvU?=
 =?us-ascii?Q?Yc3IbAVlpeLEgpS1sm6BZ5zQ6DJUi8+KY8Mt2VLsxAFum+Ntwtr+eiIoLGUk?=
 =?us-ascii?Q?yUY5Rm15rhMvxoufQqN2JipJOdPwIEJauvVRrNjr1knIovY9iz/AIGewa6j2?=
 =?us-ascii?Q?gjqgchQqvtEGZe0ou0G0k5xRHaE4koUEZLRbDu5JkTjYQLEo1466FTYinA4O?=
 =?us-ascii?Q?hBGEbBfAhUH5G07wbkdV3yzSpmTaTrGcAq+eogT+IpLW1S77pJY2TEyfyyu5?=
 =?us-ascii?Q?ZbpjIxhrdTwEA9IQn+dfvGe0q5aQxXrmVvM4hf6XXSzximCsK/EvSkxqPLVk?=
 =?us-ascii?Q?0U3eiJW+3ZGVJDVp6+94endFDtKe7GmMR0KbLgtXXchxJjTTZOdbfG5mQUdB?=
 =?us-ascii?Q?dkgpAQHewC/HA5z3cFftCJHvlBE4mag=3D?=
X-Exchange-RoutingPolicyChecked: l/tDtlzuQ1k/aBXnuGGuS0kaugrr2ThbaWylR5XZAf7IhKX4X2ce9xZid6GEdSG0sW97rm0yW7UavAbykQwalIs62Tgd8J71cVzUoX/DZ4K9y1iCVmckRO4dckLf1N3ew6YMb2wxs9jG8fAcnvrkZUkDWYNyXDIYsG+YRLS84sevxyhJ+5UTFbO2Hq7hiEjFWdLs+w+SFBh9jOrkzUtCHW+fk52Xu+npKHF2slKhNMWa3fRurhHUBa068pZtHEuj/p95dhA76I0666GKarBwJVcSDn36Wma2wsVwhDYKExo5xOgLDXGkhsMEHCcnG2LgSns7sdUb9InY1F49aPrFig==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ed17307-809f-45c6-34e9-08df5b008f6f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 23:10:07.6447 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lFUvFNegJb76AlfK1fQF7vni31o7G0uj4rHtqhW7+a0X2dwZLy6zmtde+u32e/ADHa3I3lFuCERHvlnRTy6dNQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB7156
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 05:14:24PM +0530, Himal Prasad Ghimiray wrote:
> Since commit 3c1fa4aa60b1 ("drm/xe: Move queue init before LRC creation"),
> a queue is in exec_queue_lookup before its LRCs are created, and on a
> VF an LRC may be replaced after a migration fixup. Reading guc_info in
> that window makes xe_guc_submit_print() snapshot a NULL or freed LRC:
> 
>   BUG: kernel NULL pointer dereference, address: 0000000000000000
>   RIP: 0010:xe_lrc_snapshot_capture+0x58/0x3b0 [xe]
>   Call Trace:
>    xe_guc_exec_queue_snapshot_capture+0x112/0x1d0 [xe]
>    xe_guc_submit_print+0xb4/0x110 [xe]
> 
> Capture each LRC under q->lrc_lookup_lock, which xe_exec_queue_set_lrc()
> publishes it under, and skip LRCs that are not set yet.
> 
> Fixes: 3c1fa4aa60b1 ("drm/xe: Move queue init before LRC creation")
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

Sashiko is flagging another access not the lock which is probably right
too as I suspect to same debugfs race could possibly happen.

Matt

> ---
>  drivers/gpu/drm/xe/xe_guc_submit.c | 7 ++++---
>  1 file changed, 4 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> index e68ed3cbbdea..4f0965ccf351 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -3986,9 +3986,10 @@ xe_guc_exec_queue_snapshot_capture(struct xe_exec_queue *q)
>  
>  	if (snapshot->lrc) {
>  		for (i = 0; i < q->width; ++i) {
> -			struct xe_lrc *lrc = q->lrc[i];
> -
> -			snapshot->lrc[i] = xe_lrc_snapshot_capture(lrc);
> +			/* LRCs are created and replaced after the queue is in the lookup */
> +			guard(spinlock)(&q->lrc_lookup_lock);
> +			snapshot->lrc[i] = q->lrc[i] ?
> +				xe_lrc_snapshot_capture(q->lrc[i]) : NULL;
>  		}
>  	}
>  
> -- 
> 2.43.0
> 
