Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C4F5606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 06:57:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ir0AiKiF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CFB9C10E621;
	Thu, 24 Dec 2026 06:57:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7F57C10E621
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 06:57:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798095428; x=1829631428;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=tTFtiiiBLiKs3G5RjHpZ8UW8WrVVn9yaOVpeHXJki3o=;
 b=ir0AiKiFxHQ9KmKLrmcKEHfIRNpGcYGkRceZXWbJ3MIRD/uVFQEvRiJD
 f8gK2Firo6hYVUfElxUg/Ed/wwrZpWNerMlqcS9PdvbnL3Xexn0pUmYtM
 Su/YN0NJRdzv4+kXfyVBCO+odf7iEhpoDktsI//HEtPexSKdJBP2w97Lb
 82LXsh0x/ewGbPUe5hISEkG88rgAOKwHp1NfXX4EatQeKnR1oWd2QJuOp
 5orbb1wCLxi86hAY3XY+ASRZp8Lp19ahctTagWAEJ+0MyaFpLcsX5gyDA
 Iq4csUKdwYlo+IfYg6LeJC+NND0zInBMHWH3Pxjxu4aqQxM0ROy6a15zV w==;
X-CSE-ConnectionGUID: 0KzC7aKhT/mYqv81vGjmiQ==
X-CSE-MsgGUID: uIKtMmT1TtGKxkGCbS1t/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7076054"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7076054"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:57:08 -0800
X-CSE-ConnectionGUID: a0yW7tsaTXaQxChxiTWRXQ==
X-CSE-MsgGUID: f3mJR6oHTJ+xqxmDFroJfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19347806"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:57:08 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 22:57:07 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 22:57:07 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.55) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 22:57:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AkIYmuaySip1U+Rd6Ygj2WanSbLZeUSjBYp7uCVlD751xn5qSHcmuN76dhK/vldv7iEXP3ns2QnI2ebR32y7mZZInjXsOAUHXc9KOrI4jVKRnCJGHY2mE2T0jq64ZSbJrAYQO8H71lf0YE/1WyzDOSgXr0I7zmlpTHayXAZOLzpFlL9XOSj5V1GLlKsCjXjwk2+QYm/7a9+4tXKsYqHdKwuwjeQH2Aj6yRnhpBqicvBbD+hOedqpkl8JEYjUxtpiOF4Lna+ZZrJgYD5P2ItubKhtUOLQLcU3rsJ7SUqK9nYf5DTM6gO2g7pRunM4wF4OM/ExoXCslhZWBle1znN8hQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tTFtiiiBLiKs3G5RjHpZ8UW8WrVVn9yaOVpeHXJki3o=;
 b=TlHQxPz5ZEVL8h2DUqrJUYCtfpQK+oMVWS3j6E1OVXRhrlugo2Q30kU5JxgUPiaLODaevp2sfuULCchnsMuVi4QlGGHDaOWZe08PgsXqfmRtdQkNJ/WAUITBRU3Rq5rVXPH5y3pqfhTx8zFDx78VFreZkMhvhSv/Xgxn47tmE2Q1/EP4mgsokTKSUZmwLviiDjKLRRed+rkiBuwly+7rqQvlO/yyp+kwhI03iWPPYna03ouBeU1IMh20VsFSkTUYFPwbV3t83mIBlRv1/2Jgi/i9EQWRmFicj1su+j1QTEzdEo4GGpKQOupFy8EaOxCePxQ6s7tBoajqGzLE4RbZVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS7PR11MB6198.namprd11.prod.outlook.com (2603:10b6:8:9a::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 06:57:04 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 06:57:04 +0000
Date: Wed, 23 Dec 2026 22:57:01 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>
Subject: Re: [PATCH v6 3/8] drm/xe: Let the TDR wait out the preempt timeout
 before escalating
Message-ID: <ayzCPf7ZPZORcS2y@gsse-cloud1.jf.intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-13-himal.prasad.ghimiray@intel.com>
 <ayrj37OPVqjSteiN@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayrj37OPVqjSteiN@gsse-cloud1.jf.intel.com>
X-ClientProxiedBy: BY3PR03CA0004.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::9) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS7PR11MB6198:EE_
X-MS-Office365-Filtering-Correlation-Id: 2863a5bc-1ca6-4fe3-d454-08df618b1df5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|366016|376014|1800799024|4143699003|11063799006|56012099006|261009223027099003|6133799003|18002099003|22082099003|261028144727099003|261022105027099003|261022075727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: eAat3sBcOKtSdlRe2IxEAnXj3G1c6GOLbjGAO9k9Z9KXyDSGboxjy2KBSLdcLA1dAJ+nCk4tSJhiMAu2SsSBJVjHpcRq13Tw7lMbvGdZjYoUzWIebZD3ZhFy+Rzifewh505ePMPf8jhJ8QdtfHaqYe3UhXSQL+Wb/oTokfBNekVbWpw6YVgVDRsC0wwHnAlSMeMJDQbnI7Fwtn9aBLpnakY80mEpFWbCGZEKAi09K4v//FnMfh3VDEhjNzFmSKmted+zcPX1BbXlzKkag4yvrpS2l6OoqNI9DAhyx3l8q7kcXBmGQKeDkdQlVCBwg8YzLaAG5442gS3/1SW/Dixq71oAGLQ5JrOEyuWqVSrcXzo652tr5MXamBbUPz1xXdvJnYrACQwMn9SCC1DJNXN3+DyzLxFgpYTaWsFahRv6Boq9Vgn2baQQR0U/wJ2jnar+Y0tzrRfAtSfus+LpsEAHzDAjwX1HWtB7qW2iRdr3CQXAEEGjAgdxptaH06MIpCpYBt1q2RzTpiKiWxI26I/9BE3yH/nnu1b3fQ6pgFaEpYc2ibGl2OEw9HY32mkZP/wclF1sk0n/2iFA0K8Kp/PXT1DzuVhcuy/7dT0m4rtpbgLYn33kBtT2POE6STCKU7iL95gFXUB0aQ4vIzQ1GNG7T4lNniRkSi5ScIHavZmuCmM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(56012099006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261028144727099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?jc/9C6fLZydMMNChCxS1aiJG1Ans78FCR53J56pYKgZkapJQmkw2rLGVvC83?=
 =?us-ascii?Q?/Z3y+HMlHib6sADyh6/VK7DdvPZ17HLKfUEYjcc/VfsuZGt+2ukD/TgjXt33?=
 =?us-ascii?Q?wSzkpkjdg0l7DfZOstkQ0O5YliuVMACzweZEHI/D1joe8z80xDoLsUAMPdvj?=
 =?us-ascii?Q?sueNvlvHzC86E5+SZMTQCc3gPNivQuhft83V7IMpFwoPDtd0JQhceaAUvZB0?=
 =?us-ascii?Q?bu39D9aYAdFoOMYtnnT93SgIIv6IxxG79eNuj4EYoB7fYsBUTdlydaIFm6Nm?=
 =?us-ascii?Q?Yy6754I4NwtHBAomWwVzMjYI8ypY6UDBvCNFbFjl5cHpb8Sqtgfh+cnSEsKu?=
 =?us-ascii?Q?r+/PLSNhse/k5WumzkqcHMizGz7S/eub1GifRd56QPnbDwJC+BUHsir/N6nh?=
 =?us-ascii?Q?bL4i7PObMmUps4zLXuQu8RurQ1OezucdLwKYOQaeMPRi+ZOgZxRyFFdJ0vpY?=
 =?us-ascii?Q?z18tWnwTzguD4KDdHcmE3R5aoC5MkfyTblMbnj6RKRDTjUKIvOr9xY/MFfNj?=
 =?us-ascii?Q?6DKjCKZ9nklt4jgZEzCrYYCERtwBYo9LI34C7cuzhF6agzfg9B5kpr5ERVXx?=
 =?us-ascii?Q?F8KdP+iu0U/XvXk0bmXWCMll0sYu07YlMPhPvQgWKJ3NBTpsDTB6o3YhNIIL?=
 =?us-ascii?Q?NeEn8g5My+XV/rcv/CwSc8BOqjpN3jizXdQ2CU+yKdoFfQWL5AFN3oL9QT3v?=
 =?us-ascii?Q?nU8Pl26mG+eCWTZZjTrIvNAzmCigR/mNlTL2BTnoy6YMn3Nx0RTGqxTpTbN/?=
 =?us-ascii?Q?ZOSJglFXVd1p2gDY/uW1KyqAwc7mMHAt1CIU8D1krLAQacKh/XzrQjex8mYD?=
 =?us-ascii?Q?GvqL7zgvpaatl2oiaQZDQSWTRBhJtww657QBs39JdZH16dwSf7fTs8OSkho9?=
 =?us-ascii?Q?kfpljHcNNdtICG2EDjnoX97jym7O6Kj30jhV4gcs9adRo8fzsKJ4KsFR51oh?=
 =?us-ascii?Q?m5rrjo5qw6gakQE1Yp8S6KuDq1qU/QnxOkZ2ewjBwmtTyXSkFsvokdotwKoj?=
 =?us-ascii?Q?j05/d8IEk0c2zVQCXvT9QB9FPETLmrSkvQciyNynyXWSD286q3PCKzpnFwHF?=
 =?us-ascii?Q?aP6pPvRr1adSZ+DXfibbjTS5bKJWyj2/QpNBZVes0Az/irj/NNB2bufq6ZFg?=
 =?us-ascii?Q?XT9pLD+VU7DHSQBcn+Ue3N2q9hdd44M02leOO8/veinizLDzSEswqYUAUSRT?=
 =?us-ascii?Q?gJDzjWmjm5Cn5Vul2ZyQx28o7oAsZ4VxCtqOGGZfDJcj7/6H29u54V1bUX/c?=
 =?us-ascii?Q?4xFv3PzYivjIjLYZpxU2CREfytGXxwKqdgpESN63H4h3qVWGDcJy52gGp4Gp?=
 =?us-ascii?Q?5CP2Ak/7oSoWsaE+YGm1UPLaha3+MzXXegCiYUqHaLNQgL+asrekCWolZ5nM?=
 =?us-ascii?Q?T1kRleZZtg+3U4JNk8mKC+uC9WHDXr66J5XzUMzmkLdoiS+Af4D/d0D9rVVJ?=
 =?us-ascii?Q?XCfipG45OcxSnkh2n9IdWJ7Z9/YkZzlKbqP992XouDJPl4ZbX3hMD2THF2ti?=
 =?us-ascii?Q?hVW3517DPRp44cr0UiJ0Cts+eVFqkt8ysPEz2crJZ0aKQXIxeHtikpW9hfWW?=
 =?us-ascii?Q?DyEUGquFwOlWC1f/mJmqxbIQJc7azYNoFFg5MVeaChE20b3fj8w/9NG1siSf?=
 =?us-ascii?Q?oxG6ie1FCaB/RioFtb3L4g/Cr50ytoEWzsvK/Jfyk5b+vfrGjsotixUnDMsI?=
 =?us-ascii?Q?3iMCgI5bDmCWNtR8DOoel7fbIXJe/FgVKG80AQZrEFB6bHs+2TH55YvYJSHD?=
 =?us-ascii?Q?ViPrL6Wqzg=3D=3D?=
X-Exchange-RoutingPolicyChecked: X/0j/8qe28BFwkUyZ7P48z6Dff0hLSn7VP5GTWpHm5y5eDFI0gRkk3TX0rbEH9Vtj2msM+R5HBx+NJdpm0QnlwepkVUANJ5g4dyiFFlTPBlF8BfhLS3k0/NnzV4VKfMvMeTlWHETIPYm2S1FJ8D4ky5RO0x820peB0nDkS7Uw3TVf4lZvsZhK6R9jBPg9ooda1btOzetW0F5GRkm7TWj7dobhSJd8ommgNiPurpRF7mcZ7ncRvXjTx/14imOa3c2yWsIErEMkehq9nIQz6rm88DwCZjdk2OonqPrilAbY1JPpu80eKjDWxQ/3bIT0q0v5Kozj9wXpuGDrlKPgbAhaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2863a5bc-1ca6-4fe3-d454-08df618b1df5
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 06:57:04.3316 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: p6UGrP7W6phfd9gjeW40o5jEZJWIVuJflomOH7HaSusyowfAtW1daF38Ov/UedVc8Oqml7Kj1y2tKRbtYfDRBQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6198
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 22, 2026 at 12:55:59PM -0800, Matthew Brost wrote:
> On Tue, Dec 22, 2026 at 10:25:22PM +0530, Himal Prasad Ghimiray wrote:
> > A job queued behind a context that is slow to preempt, e.g. an LR
> > compute kernel, can legitimately wait up to that context's preempt
> > timeout. When this exceeds the job timeout, the TDR of the waiting
> > non-LR job fires first, sees the job as not started and escalates to a
> > GT reset, killing healthy queues.
> > 
> > Rearm the TDR while a job has made no progress (not started or stuck
> > context timestamp) until the engine class preempt timeout, plus the
> > margin GuC needs to reset the holder and run the job, has elapsed.
> > 
> > v2:
> > - Use the max preempt timeout of RCS and CCS for either class (Sashiko)
> > - Track hold-off by elapsed time instead of TDR count (Sashiko)
> > - Skip hold-off for a zero job timeout (Sashiko)
> > - Reset hold-off on job (re)submission (Sashiko)
> > 
> > v3:
> > - Add XE_PREEMPT_TIMEOUT_MARGIN_MS to the hold-off bound (Sashiko)
> > 
> > v4:
> > - Move the hold-off bound into xe_exec_queue_preempt_hold_off_us() for
> >   reuse by OA (Sashiko)
> > - Escalate once the hold-off bound has elapsed, not one TDR later (Sashiko)
> > 
> > Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_exec_queue.c      | 29 +++++++++++++++++++++++++
> >  drivers/gpu/drm/xe/xe_exec_queue.h      |  2 ++
> >  drivers/gpu/drm/xe/xe_guc_submit.c      | 25 +++++++++++++++++++++
> >  drivers/gpu/drm/xe/xe_sched_job_types.h |  3 +++
> >  4 files changed, 59 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
> > index 196de68d9d8e..656b740d90d9 100644
> > --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> > +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> > @@ -1599,6 +1599,35 @@ bool xe_exec_queue_is_lr(struct xe_exec_queue *q)
> >  		!(q->flags & EXEC_QUEUE_FLAG_VM);
> >  }
> >  
> > +/**
> > + * xe_exec_queue_preempt_hold_off_us() - Longest time GuC may keep a job off the engine
> > + * @q: The exec_queue
> > + *
> > + * GuC may keep a job of @q unscheduled while it preempts another context, which
> > + * takes up to that context's preempt timeout plus the time to reset it and run
> > + * the job.
> > + *
> > + * Return: The hold-off bound in microseconds.
> > + */
> > +u64 xe_exec_queue_preempt_hold_off_us(struct xe_exec_queue *q)
> > +{
> 
> This really only works if at most one queue, at the same priority, is
> ahead of a job/queue that hasn't started or whose timestamp is stuck.
> 
> I'm thinking we really need a better solution here. What we want to be
> able to determine when a job is stuck is whether something is
> permanently hung on an engine instance within a class or whether the GuC
> is completely dead. If something else ahead of us is making forward
> progress, it's generally OK if this job isn't getting scheduled.
> 
> IIRC, this not-started/no-forward-progress check was introduced when we
> had a bug in indirect ring state switching between engine instances,
> where some odd combination of GGTT addresses would permanently hang an
> engine instance, and only a GT reset could recover the device. We've
> since fixed this, though.
> 
> So what I'd really like is a robust solution that scales to multiple
> queues ahead of the current job or higher-priority queues starving the
> current job from getting scheduled. Off the top of my head, I'm not
> exactly sure what this would look like. Maybe it's a new H2G or
> something, or perhaps some shim we can use to inspect the health/run
> state of engine instances, etc.
> 
> I think this series is OK as an interim solution, but we really need a
> fully robust, long-term follow-up, as I foresee this will keep breaking
> until we figure out something better.
> 
> Matt
> 

With an internal follow issued filed + follow up tmp low priority W/A applied:

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> > +	struct xe_hw_engine_class_intf *eclass = q->gt->eclass;
> > +	u32 preempt_us = READ_ONCE(q->hwe->eclass->sched_props.preempt_timeout_us);
> > +
> > +	/* GuC may serialize RCS and CCS, so either class can hold off the other */
> > +	if (q->class == XE_ENGINE_CLASS_RENDER ||
> > +	    q->class == XE_ENGINE_CLASS_COMPUTE) {
> > +		u32 rcs_us =
> > +			READ_ONCE(eclass[XE_ENGINE_CLASS_RENDER].sched_props.preempt_timeout_us);
> > +		u32 ccs_us =
> > +			READ_ONCE(eclass[XE_ENGINE_CLASS_COMPUTE].sched_props.preempt_timeout_us);
> > +
> > +		preempt_us = max3(preempt_us, rcs_us, ccs_us);
> > +	}
> > +
> > +	return (u64)preempt_us + XE_PREEMPT_TIMEOUT_MARGIN_MS * USEC_PER_MSEC;
> > +}
> > +
> >  /**
> >   * xe_exec_queue_is_idle() - Whether an exec_queue is idle.
> >   * @q: The exec_queue
> > diff --git a/drivers/gpu/drm/xe/xe_exec_queue.h b/drivers/gpu/drm/xe/xe_exec_queue.h
> > index d48775ef6baf..f53e89559cd3 100644
> > --- a/drivers/gpu/drm/xe/xe_exec_queue.h
> > +++ b/drivers/gpu/drm/xe/xe_exec_queue.h
> > @@ -117,6 +117,8 @@ static inline struct xe_exec_queue *xe_exec_queue_multi_queue_primary(struct xe_
> >  
> >  bool xe_exec_queue_is_lr(struct xe_exec_queue *q);
> >  
> > +u64 xe_exec_queue_preempt_hold_off_us(struct xe_exec_queue *q);
> > +
> >  bool xe_exec_queue_is_idle(struct xe_exec_queue *q, int extra_jobs);
> >  
> >  void xe_exec_queue_kill(struct xe_exec_queue *q);
> > diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> > index 7ffeb9a5f1d9..8b6d1f30196e 100644
> > --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> > +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> > @@ -1340,6 +1340,7 @@ guc_exec_queue_run_job(struct drm_sched_job *drm_job)
> >  			register_exec_queue(q, GUC_CONTEXT_NORMAL);
> >  		if (!job->restore_replay)
> >  			q->ring_ops->emit_job(job);
> > +		job->held_off_since = 0;
> >  		submit_exec_queue(q, job);
> >  		job->restore_replay = false;
> >  	}
> > @@ -1476,6 +1477,23 @@ static bool guc_submit_hint_wedged(struct xe_guc *guc)
> >  
> >  #define ADJUST_FIVE_PERCENT(__t)	mul_u64_u32_div(__t, 105, 100)
> >  
> > +static bool job_held_off_by_preemption(struct xe_exec_queue *q,
> > +				       struct xe_sched_job *job, u32 timeout_ms)
> > +{
> > +	ktime_t now = ktime_get();
> > +
> > +	/* A zero job timeout would rearm the TDR back to back */
> > +	if (!timeout_ms)
> > +		return false;
> > +
> > +	/* The job had already waited timeout_ms when its TDR first fired */
> > +	if (!job->held_off_since)
> > +		job->held_off_since = ktime_sub(now, ms_to_ktime(timeout_ms));
> > +
> > +	return ktime_us_delta(now, job->held_off_since) <
> > +	       (s64)xe_exec_queue_preempt_hold_off_us(q);
> > +}
> > +
> >  static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
> >  {
> >  	struct xe_gt *gt = guc_to_gt(exec_queue_to_guc(q));
> > @@ -1485,6 +1503,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
> >  	u64 running_time_ms;
> >  
> >  	if (!xe_sched_job_started(job)) {
> > +		if (job_held_off_by_preemption(q, job, timeout_ms))
> > +			return false;
> > +
> >  		xe_gt_warn(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, not started",
> >  			   xe_sched_job_seqno(job), xe_sched_job_lrc_seqno(job),
> >  			   q->guc->id);
> > @@ -1495,6 +1516,9 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
> >  
> >  	ctx_timestamp = lower_32_bits(xe_lrc_timestamp(q->lrc[0]));
> >  	if (ctx_timestamp == job->sample_timestamp) {
> > +		if (job_held_off_by_preemption(q, job, timeout_ms))
> > +			return false;
> > +
> >  		if (IS_SRIOV_VF(gt_to_xe(gt)))
> >  			xe_gt_notice(gt, "Check job timeout: seqno=%u, lrc_seqno=%u, guc_id=%d, timestamp stuck",
> >  				     xe_sched_job_seqno(job),
> > @@ -1507,6 +1531,7 @@ static bool check_timeout(struct xe_exec_queue *q, struct xe_sched_job *job)
> >  		return xe_sched_invalidate_job(job, 0);
> >  	}
> >  
> > +	job->held_off_since = 0;
> >  	job->sample_timestamp = ctx_timestamp;
> >  	ctx_job_timestamp = xe_lrc_ctx_job_timestamp(q->lrc[0]);
> >  
> > diff --git a/drivers/gpu/drm/xe/xe_sched_job_types.h b/drivers/gpu/drm/xe/xe_sched_job_types.h
> > index c8cdbe68843f..b7a78dead363 100644
> > --- a/drivers/gpu/drm/xe/xe_sched_job_types.h
> > +++ b/drivers/gpu/drm/xe/xe_sched_job_types.h
> > @@ -7,6 +7,7 @@
> >  #define _XE_SCHED_JOB_TYPES_H_
> >  
> >  #include <linux/kref.h>
> > +#include <linux/ktime.h>
> >  
> >  #include <drm/gpu_scheduler.h>
> >  
> > @@ -96,6 +97,8 @@ struct xe_sched_job {
> >  	u32 migrate_flush_flags;
> >  	/** @sample_timestamp: Sampling of job timestamp in TDR */
> >  	u64 sample_timestamp;
> > +	/** @held_off_since: start of the current TDR hold-off without job progress, 0 if none */
> > +	ktime_t held_off_since;
> >  	/** @ulls: ULLS state of this job */
> >  	enum xe_ulls_state ulls;
> >  	/** @ring_ops_flush_tlb: The ring ops need to flush TLB before payload. */
> > -- 
> > 2.43.0
> > 
