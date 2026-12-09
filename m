Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06053606A31D
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 00:41:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KGZiLFvS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B928410E1C6;
	Wed,  9 Dec 2026 00:41:39 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4264D10E1C6
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 00:41:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796776895; x=1828312895;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=wmFZ3DZq5YScRLqom7ME2dvcYPg0IvSONABWw3sluIM=;
 b=KGZiLFvS+ud+PqcS6y4nMmiL196PaagwTqYdcI0fX3E9sC92ilqQmlDm
 Ll4tzlsp9bbuADnN8Qd2dRBQ2cCfxhmoKCA40mbMG2n4+ulGFUpLbGblV
 9WmPL7H3YULdyyR+z4iz/rh8JI4IN7Zwvo2LogTEIDQUFHte3KEPYOEjx
 b8V9kcRSZgClChMnYtDm2gJOUvonnIPBmhPKlq2J1RJnkwyvZun3jvIRd
 5hG9NV0ixCiz3eohJ0JuI93Wd5sokZCSaEftm30kTXIhCW3B74MXdLBtJ
 F/xU0FNSEztb9eS7xkmLAsIEk1kpZOYhlDuyg6pt3eTbCTOa4wux4qzBA Q==;
X-CSE-ConnectionGUID: zzT0hGWyQ1GWLA/pYv8yFg==
X-CSE-MsgGUID: eohnoHZESrqCQsSG5bk7HQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5818152"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5818152"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 16:41:35 -0800
X-CSE-ConnectionGUID: gp8xzC2EReSyqCU10an+tQ==
X-CSE-MsgGUID: PNmTozVNQ4mxaZv3nJAJvQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15334365"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 16:41:33 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 16:41:32 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 16:41:32 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.45) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 16:41:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=j7tvP9cYZ2jMc9hlKcHoZeECZjqz8jc8VUOzyELpbnZoFRTcAoKc+GCNJfJCBpmXt3/0w1JoG27/AErl70kandvHQR9DCcQ778Gp4ryF2FnQu+s+tdKFGzIiE3rVX5lLdqcRd1wea0rwRBsGLcaO+nj51O9OC6xQZkP66+CYqQGHCvTyg6p3xXz7OqAt9RrYVZOg0+978AT6PVXoc7g9nBCNIUZQ6fTWYOXf65UaUHuECfD850eeenjGAU/s59Om0C/Utq84OK8TGANnnfUIKRIRuWJHfs9yP8D9HimAXzWq0tWWmRQU11jOXKXrtFAf+6xykdSNGW6TDAymtAkjcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wmFZ3DZq5YScRLqom7ME2dvcYPg0IvSONABWw3sluIM=;
 b=oaAD/OsLe9QvQ/GQWFexrONmM2fXqNlI/X7JH1AF0gAh1j7s9FL+6sDu1r8aN3VAtJzopkmncWG/CrgNJIlIRTGXLB75VrmD0VzKCjt28agPTqtCQhq/m5BrUxUn/I6IHMhI/6NxcwPx3rUm/btXYqyn2Pvkg8DU14WB2WXxpI5SF+Kn7+/1Nr4Q8GoOWvVXP5TCh8nY2LNUx1QN0F8ciKalvOsaHzHqN3kP4N1vdSOUHPll2ITptOQuv6fN/TMcJLLRVkgTMS81sF7PyCeDKf85bFfAC1Tss2T+/uX7haMmibS3Yn9j6cN3Azjb9FKpw0yRmrjZSQF1z6+NZI8DXQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from MW3PR11MB4684.namprd11.prod.outlook.com (2603:10b6:303:5d::14)
 by SJ5PPF162366726.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::813) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Wed, 9 Dec 2026
 00:41:24 +0000
Received: from MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315]) by MW3PR11MB4684.namprd11.prod.outlook.com
 ([fe80::2f5a:96ce:f7e4:c315%7]) with mapi id 15.21.0688.013; Wed, 9 Dec 2026
 00:41:23 +0000
Date: Tue, 8 Dec 2026 16:41:21 -0800
From: Niranjana Vishwanathapura <niranjana.vishwanathapura@intel.com>
To: <tilak.tirumalesh.tangudu@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <daniele.ceraolospurio@intel.com>
Subject: Re: [PATCH] drm/xe/guc: Handle context fatal error G2H notification
Message-ID: <axijsaXeGRsaLFzD@nvishwa1-desk>
References: <20261207140121.2871576-1-tilak.tirumalesh.tangudu@intel.com>
Content-Type: text/plain; charset=us-ascii; format=flowed
Content-Disposition: inline
In-Reply-To: <20261207140121.2871576-1-tilak.tirumalesh.tangudu@intel.com>
X-ClientProxiedBy: BY1P220CA0016.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::13) To MW3PR11MB4684.namprd11.prod.outlook.com
 (2603:10b6:303:5d::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: MW3PR11MB4684:EE_|SJ5PPF162366726:EE_
X-MS-Office365-Filtering-Correlation-Id: 97272b27-381d-460c-9bfd-08df558d269c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|261009223027099003|261021121427099003|261009221227099003|261102123227099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261022105027099003|56012099006|22082099003|18002099003|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: TdHJ20UUKpVBY4G3u4A+8GLS/AoZvf4eiVpak4CvVxwhi0fxF0A2sdsOHBofUhC6yIYFh1oSERCmy722JAXNhGsFe4pvyqhUg4SI3y8V5HNYTOhUK3AuX+AeEYSzkgM+CCZdYwE4frpXtZW407eLuoIh6vxWgqT9LFCQZ0eplMLNtpCHp+MUHNo2HGpPBdrsMUat34vkEInQZS4+oqu7DAgFRYWHzVchQUVZYtAPmHKe1KoyJ8VeR1m894bcd3bClmgJRsl0PcgMUbcxwwzWo2CA7za0kVvzBDU09aq6EuqYzK5YZH7FsPb+q55C9XH9tCmIt/HIgda/hTVCB7DI7YX7/bUhbQuF5GRc7wzMkLy3uDsALU5z4UH8yKq/IB5vir1BiZdvKok8IhcXDSzNfg1trUOOu3MlBzx1dJqkS3RPbeM7qCalcW+e6dIv68AwhnPPlreZwNgPBnX2O2Nmfsw+lMz+K1T9jPpyCqM6SuPFAPa/fDtNLgTMXBc4FBjUThPN6MJGsc4UMmhWfb4N9tseHFhy/TsctNieE8Z8EMOWqaTdRKmj53zZZ/yzjymOxR+8FqcgcNWrLb+MSHHclHHMX1Eur9da2otXLeQwHPVm5Tp2gXUnUOUDTqfH9oiJIzKnsht/n/RlT+mlIlvBN98upLNC6pLEtfTZKOWxNP8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW3PR11MB4684.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(261009223027099003)(261021121427099003)(261009221227099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261022105027099003)(56012099006)(22082099003)(18002099003)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Nqurz3HFdfuRv8WAWSThG5DCw7Unz3St50lNCXfwIN0+kcf+Tho1YafCttki?=
 =?us-ascii?Q?hLw8gE6nvxVmgIWgjfLn+yhvfyj8jgzZSFxyVSrl6DL4cNIW+JsajU/QP+tT?=
 =?us-ascii?Q?D5xX/N7fgpmoUmWHdqm+dP0k+zjA8Z+twqWm/AeCLCka57VKSPRfrPQ4E6xh?=
 =?us-ascii?Q?DwWAb43FmJTIIMLyrA4UQ6Ls+ZlY3LNVQrult3rsDA40IeZHkBqU1yTB8I6b?=
 =?us-ascii?Q?kXrTgdAEccqCXZ4mUESoBmPIEdTSRwvBK1Fe80OZ1Qr4jnG+hSa2QvGpJ1vF?=
 =?us-ascii?Q?/3PJFGXe3nlL5PqbkgReVLH4BrBwEQjzi3txcE32q2MpYN/a4Ku0goGR0s81?=
 =?us-ascii?Q?hf1E2n9R49R9ATCmdaIk4v4s+vgEv36eQJobxYEF9b9zP+T7bkeQ3ua+2K/Q?=
 =?us-ascii?Q?OvfESBQBCiCFDbfbZOYJB0GMvt0auMss/hDyASM/l8et5eYu8KXFGN9EbBbl?=
 =?us-ascii?Q?zKa64PzCcxSD+p/52h6Edai/5s0WxPMCm8hRXcUShPM4/YT7Z4XQHQ/LZgTO?=
 =?us-ascii?Q?r6GNZ0shcmiaZY+h85NocqpBByveCXCaJwDBDiiLEZf9LCvz8/1o5zp0uVEu?=
 =?us-ascii?Q?d7JCI3A7ulu8fw2bJr5EdG5M/bLHaLmanIRIalLNgtywA+PKSSo7m5RPqQvC?=
 =?us-ascii?Q?xO147huWdkp/m6pkAOXP/Z1a1TRJe7fxNz9Hk8fbDVJ8tvzD4Qh2JxdaOjoo?=
 =?us-ascii?Q?NmLhQQm9NwWWUJVoK2k66Sdqrw2GcFnjEU5sPkHk4olh93cPdCew212aGV/T?=
 =?us-ascii?Q?spKypqNO5xXkUW9wQVWvPH50yv/FI5PUesz8Q4CD3u9Es0AqoHWf+0KM9OCq?=
 =?us-ascii?Q?iKrjzDDNnF3plYMeiDA71FbJAClHC7Egr0sscYPCd7VI3yujtu21SiiXRJ6E?=
 =?us-ascii?Q?5zeel28Xt7tHToe2NvRPPfyeKFwO/lHdLbCtJUYV6r4f8wxmEBfUb++ArHi7?=
 =?us-ascii?Q?4AFXkitOdbt9j1j4amPIEvoz5YumP1IDcaIaGz+Jcq1/cPVOfAqW6xSxQXfb?=
 =?us-ascii?Q?fkqlS1HriEA7EMqYYsVmCatKjzcWNI/BrPpdtbrC2WJrMtskRukE2Q9mT5iy?=
 =?us-ascii?Q?zgHqpHgBI0T8APi5JduidPpDaHipeUuw86F4RH8vZUBS04fleQEXBCu8Hg12?=
 =?us-ascii?Q?x9RH3pkIQiyWfxCm+QS2BR9gry7hvLzMYJ8OAsDDG6JHs7SvKaOQB0AE12Up?=
 =?us-ascii?Q?qGe8meK91SGSVvv2hYbeIzqRLvUzOzkI8rWcfoIXk7V6RthXz5zCKzVkfYdt?=
 =?us-ascii?Q?/ePC7emabrWWAb4r5+AKNy557+Kx2uxUDQcrD9Yv56LLNwQn0bE0MQiIrRDf?=
 =?us-ascii?Q?X4fjD83war5GyubNjcgoivSRQC/3tXnbaOnNQmt8UjS+Z6s+3w/vnKU+kaT3?=
 =?us-ascii?Q?G5JEwzTrb9BtgxkY4GWEtGagU2UmE7Y082g476VibQs2PImDRaTpUENz74OE?=
 =?us-ascii?Q?In3ni7gl1HS/b4Rp+8i4nr9jWRYiwV1VYxVP1Kr0tFmmqT8Xk+rYiAyHpgTc?=
 =?us-ascii?Q?wivOQVEoVbkvkrttukv3Y8fZMpGgYVWVQ+JkUumOP8lgfDJ1q7ua4AdBtOMN?=
 =?us-ascii?Q?ct7bOhRzmp9GpUil0PEeIwN+YFu/ki+nPrWZV+3Jst/uwE0IrlFpTjLrZDuc?=
 =?us-ascii?Q?eP6HLfiBIx+bx6z0VwTzyEnU6q1FHillPkiiEn21mQmlZqp9AhCaSD0j8V5g?=
 =?us-ascii?Q?HhnCaoX8IlYzqx1ruGvhV3oo/2pSjWvWuscu4LogLF5xY5ljTSqJhzFsqEVp?=
 =?us-ascii?Q?XLf7xq5Xx/ATFzwOKUAMvJjhESzps6w9UFM4vKYX8128cVsOqbCY?=
X-Exchange-RoutingPolicyChecked: ejAXzEgpw1eoR8ZbmLWMfCcrGlu7hG9TRmTR3M5wAX0L2rMc9D4lo8IbRK4z8w1kWmspkcU7OE/AcUYf8txwRy5DH1LAcJp52aIPHmN+UThvidM/57lfdthpLWPblRCYL1R3YihWqs+/Lz9ty8FVWEPqsrYtdL2LWCaeCTrKKN63xYENAWkxu8XKzNbGHpNeTegnoJxc3aToczfmJJ3Z+MSVbEK3CyM9qb8M31yvdQyJURnyHPWMfHiHRGa44w7miHJnuFkErh1L/d/W797I5VIXIO+3oVlMuMc6CeEHwA1Jvvvr+RNmWx91CEYzFaynBEUG/aJ9DZg8Vw2xRIyFJQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 97272b27-381d-460c-9bfd-08df558d269c
X-MS-Exchange-CrossTenant-AuthSource: MW3PR11MB4684.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 09 Dec 2026 00:41:23.8103 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: czsUa3Mk44t71mNDxFDkTJM4K0uFoPJ9p4KdwSqUY2AxKZ+6CGJr+lSplwaWFtxJWQtk953e2kBszX4LVxZt2E8WIn9fTLkPztDDl21yhGVJDknAmV2T+flfu93V3kOv
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF162366726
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 07:31:21PM +0530, tilak.tirumalesh.tangudu@intel.com wrote:
>From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
>
>Add support for the GuC context fatal error notification. When the driver
>opts in, the GuC reports a fatal context error to the KMD with a G2H
>notification instead of resetting the engine itself, leaving the erroring
>context's state untouched. Currently this is used for a watchdog timeout
>on a MultiQ context with more than one queue.
>
>The notification carries the error type and the index of the Q0 context
>of the offending MultiQ group. Unlike an engine reset, the context is
>still running on the hardware, so the queues must not be marked as reset
>before it is taken off. Ban the whole MultiQ group and kick the TDR
>instead, which disables the group before signalling its fences, as for a
>job timeout. Only the MultiQ watchdog timeout error type is defined for
>now; other types are reserved and ignored.
>
>v2:
> - Don't mark the MultiQ group as reset from the handler. The GuC leaves
>   the context running, so ban the group and let the TDR disable it
>   before any fences are signalled (Sashiko)
> - Return -EPROTO if the reported context isn't a MultiQ queue
>
>Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
>---
> drivers/gpu/drm/xe/abi/guc_actions_abi.h | 16 +++++++++
> drivers/gpu/drm/xe/abi/guc_klvs_abi.h    |  9 +++++
> drivers/gpu/drm/xe/xe_guc.c              |  5 +++
> drivers/gpu/drm/xe/xe_guc_ct.c           |  4 +++
> drivers/gpu/drm/xe/xe_guc_submit.c       | 44 ++++++++++++++++++++++++
> drivers/gpu/drm/xe/xe_guc_submit.h       |  2 ++
> drivers/gpu/drm/xe/xe_trace.h            |  5 +++
> 7 files changed, 85 insertions(+)
>
>diff --git a/drivers/gpu/drm/xe/abi/guc_actions_abi.h b/drivers/gpu/drm/xe/abi/guc_actions_abi.h
>index 520b771906cd..955a17b280f0 100644
>--- a/drivers/gpu/drm/xe/abi/guc_actions_abi.h
>+++ b/drivers/gpu/drm/xe/abi/guc_actions_abi.h
>@@ -144,6 +144,7 @@ enum xe_guc_action {
> 	XE_GUC_ACTION_NOTIFY_MULTI_QUEUE_CONTEXT_CGP_SYNC_DONE = 0x4604,
> 	XE_GUC_ACTION_NOTIFY_MULTI_QUEUE_CGP_CONTEXT_ERROR = 0x4605,
> 	XE_GUC_ACTION_NOTIFY_CONTEXT_INVALID_SEMAPHORE_INSTRUCTION_FIELD = 0x460B,
>+	XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR = 0x460C,
> 	XE_GUC_ACTION_CLIENT_SOFT_RESET = 0x5507,
> 	XE_GUC_ACTION_SET_ENG_UTIL_BUFF = 0x550A,
> 	XE_GUC_ACTION_SET_DEVICE_ENGINE_ACTIVITY_BUFFER = 0x550C,
>@@ -286,4 +287,19 @@ enum xe_guc_g2g_type {
> /* invalid type for XE_GUC_ACTION_NOTIFY_MEMORY_CAT_ERROR */
> #define XE_GUC_CAT_ERR_TYPE_INVALID 0xdeadbeef
>
>+/*
>+ * XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR message layout:
>+ * msg[0]=ErrorType, msg[1]=ErrorContextIndex
>+ */
>+#define XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR_DATA_LEN 2
>+
>+/* Values for XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR ErrorType */
>+enum xe_guc_ctx_fatal_error_type {
>+	/*
>+	 * Watchdog timeout error in a MultiQ context with more than one active
>+	 * queue. ErrorContextIndex is the Q0 context of the MultiQ group.
>+	 */
>+	XE_GUC_CTX_FATAL_ERR_TYPE_MULTIQ_WATCHDOG_TIMEOUT = 0x1,
>+};
>+
> #endif
>diff --git a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
>index d6fa69f154b3..b84e6165d9a4 100644
>--- a/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
>+++ b/drivers/gpu/drm/xe/abi/guc_klvs_abi.h
>@@ -176,6 +176,12 @@ enum  {
>  *      from the CSB. If the check fails, the GuC removes the context, marks it
>  *      as not runnable and notifies the driver via G2H message
>  *      GUC_ACTION_GUC2HOST_CONTEXT_INVALID_SEMAPHORE_INSTRUCTION_FIELD.
>+ *
>+ * _`GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION` : 0x400B
>+ *      Enable the GuC to send a XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR G2H

May be instead of KMD name XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR, keep the
GuC spec name that starts with GUC_ACTION_GUC2HOST_* here which is consistent
with documentation of other KLVs here.

>+ *      when a context encounters a fatal error and cannot continue to run,
>+ *      instead of resetting the engine on its own. The GuC will not modify the
>+ *      erroring context's state.
>  */
>
> #define GUC_KLV_OPT_IN_FEATURE_EXT_CAT_ERR_TYPE_KEY 0x4001
>@@ -190,6 +196,9 @@ enum  {
> #define GUC_KLV_OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK_KEY 0x400A
> #define GUC_KLV_OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK_LEN 0u
>
>+#define GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION_KEY 0x400B
>+#define GUC_KLV_OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION_LEN 0u
>+
> /**
>  * DOC: GuC Scheduling Policies KLVs
>  *
>diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
>index 220103877413..b695f625b275 100644
>--- a/drivers/gpu/drm/xe/xe_guc.c
>+++ b/drivers/gpu/drm/xe/xe_guc.c
>@@ -677,6 +677,11 @@ int xe_guc_opt_in_features_enable(struct xe_guc *guc)
> 	    guc_to_gt(guc)->info.has_sem64)
> 		klvs[count++] = PREP_GUC_KLV_TAG(OPT_IN_FEATURE_SEMAPHORE_INSTRUCTION_FIELDS_CHECK);
>
>+	/* Only MultiQ contexts can report a fatal error, so skip GTs without them. */

Don't use 'MultiQ', instead use 'multi-queue' as that is the norm followed in the driver.

Also, add the GuC version which the below guc submit version corresponds to similar to
how the comments for other klvs do above.

>+	if (xe_gt_has_multi_queue(guc_to_gt(guc)) &&
>+	    GUC_SUBMIT_VER(guc) >= MAKE_GUC_VER(1, 47, 0))
>+		klvs[count++] = PREP_GUC_KLV_TAG(OPT_IN_FEATURE_CONTEXT_FATAL_ERROR_NOTIFICATION);
>+
> 	if (count) {
> 		xe_assert(xe, count <= OPT_IN_MAX_DWORDS);
>
>diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
>index 121955ac4abf..5ca1a8c5c213 100644
>--- a/drivers/gpu/drm/xe/xe_guc_ct.c
>+++ b/drivers/gpu/drm/xe/xe_guc_ct.c
>@@ -1913,6 +1913,10 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
> 		ret = xe_guc_context_invalid_semaphore_instruction_field_handler(guc, payload,
> 										 adj_len);
> 		break;
>+	case XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR:
>+		ret = xe_guc_exec_queue_context_fatal_error_handler(guc, payload,
>+								    adj_len);
>+		break;
> 	default:
> 		xe_gt_err(gt, "unexpected G2H action 0x%04x\n", action);
> 	}
>diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
>index 2eb2e9ca3464..5acc66f8950c 100644
>--- a/drivers/gpu/drm/xe/xe_guc_submit.c
>+++ b/drivers/gpu/drm/xe/xe_guc_submit.c
>@@ -3753,6 +3753,50 @@ int xe_guc_exec_queue_cgp_context_error_handler(struct xe_guc *guc, u32 *msg,
> 	return 0;
> }
>
>+/**
>+ * xe_guc_exec_queue_context_fatal_error_handler - Context fatal error handler
>+ * @guc: guc
>+ * @msg: message from GuC
>+ * @len: length of message
>+ *
>+ * Handle a GuC notification that a context hit a fatal error. Unlike an
>+ * engine reset, the GuC leaves the context running on the hardware.
>+ *
>+ * Return: 0 on success, -EPROTO for malformed messages.
>+ */
>+int xe_guc_exec_queue_context_fatal_error_handler(struct xe_guc *guc, u32 *msg,
>+						  u32 len)
>+{
>+	struct xe_gt *gt = guc_to_gt(guc);
>+	struct xe_exec_queue *q;
>+	u32 type, guc_id;
>+
>+	if (unlikely(len < XE_GUC_ACTION_NOTIFY_CONTEXT_FATAL_ERROR_DATA_LEN))
>+		return -EPROTO;
>+
>+	type = msg[0];
>+	guc_id = msg[1];
>+
>+	/* Other types are reserved for future use and must be ignored */
>+	if (type != XE_GUC_CTX_FATAL_ERR_TYPE_MULTIQ_WATCHDOG_TIMEOUT)
>+		return 0;
>+
>+	q = g2h_exec_queue_lookup(guc, guc_id);
>+	if (unlikely(!q || !xe_exec_queue_is_multi_queue(q)))
>+		return -EPROTO;

The 'q' must be multi queue primary. Check for that instead of
just multi_queue. Also, separate it out of this 'if' check and
print an error if the queue is not multi-queue primary.

>+
>+	xe_gt_dbg(gt,
>+		  "Context fatal error: MultiQ watchdog timeout, class=%s, logical_mask=0x%x, guc_id=%d",
>+		  xe_hw_engine_class_to_str(q->class), q->logical_mask, guc_id);
>+

As this is a real issue, probably change xe_gt_dbg to xe_gt_info.

>+	trace_xe_exec_queue_context_fatal_error(q);
>+
>+	/* Still on HW: don't mark reset, let the TDR disable the group first */
>+	xe_guc_exec_queue_group_trigger_cleanup(q);
>+

I think the issue is that GuC receives a spurious watchdog interrupt in certain
corner case scenarios and we don't want to guc to do engine reset automatically.
Hence this KLV is added for guc to forward that error to KMD so that KMD can
decide what to do with it.

I think for now, may be we shouldn't treat it like an error and just print
this notification from GuC. May be this watchdog interrupt won't disrupt
the work and that is that reason we wanted this KLV.

The sashiko reported issues are real, but the scope is bigger than this
patch. I think we should take that on as a separate work. Besides, if
we don't trigger any cleanup here, those issues won't be applicalbe to
this patch.

Niranjana

>+	return 0;
>+}
>+
> /**
>  * xe_guc_exec_queue_cgp_sync_done_handler - CGP synchronization done handler
>  * @guc: guc
>diff --git a/drivers/gpu/drm/xe/xe_guc_submit.h b/drivers/gpu/drm/xe/xe_guc_submit.h
>index 3739215dfb0b..b344a12714db 100644
>--- a/drivers/gpu/drm/xe/xe_guc_submit.h
>+++ b/drivers/gpu/drm/xe/xe_guc_submit.h
>@@ -43,6 +43,8 @@ int xe_guc_exec_queue_cgp_context_error_handler(struct xe_guc *guc, u32 *msg,
> 						u32 len);
> int xe_guc_context_invalid_semaphore_instruction_field_handler(struct xe_guc *guc,
> 							       u32 *msg, u32 len);
>+int xe_guc_exec_queue_context_fatal_error_handler(struct xe_guc *guc, u32 *msg,
>+						  u32 len);
>
> struct xe_guc_submit_exec_queue_snapshot *
> xe_guc_exec_queue_snapshot_capture(struct xe_exec_queue *q);
>diff --git a/drivers/gpu/drm/xe/xe_trace.h b/drivers/gpu/drm/xe/xe_trace.h
>index e52054eccc8d..6437e36cf7c1 100644
>--- a/drivers/gpu/drm/xe/xe_trace.h
>+++ b/drivers/gpu/drm/xe/xe_trace.h
>@@ -228,6 +228,11 @@ DEFINE_EVENT(xe_exec_queue, xe_guc_invalid_semaphore_instruction_field,
> 	     TP_ARGS(q)
> );
>
>+DEFINE_EVENT(xe_exec_queue, xe_exec_queue_context_fatal_error,
>+	     TP_PROTO(struct xe_exec_queue *q),
>+	     TP_ARGS(q)
>+);
>+
> DEFINE_EVENT(xe_exec_queue, xe_exec_queue_stop,
> 	     TP_PROTO(struct xe_exec_queue *q),
> 	     TP_ARGS(q)
>-- 
>2.46.0
>
