Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8F2B2606A32C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 22:51:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CH3Oi6Kk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4F1A810F526;
	Mon, 30 Nov 2026 22:51:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9921C10F51E
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 22:50:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796079055; x=1827615055;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=0nphwNY8Jhp70UEbGjeukCiOh0dfVvBlti/W1ExDH/g=;
 b=CH3Oi6Kkm4K4py4UsVp3Nh70Ebq0TFIGHush62ZH1k9xoPNMFXX5g1a+
 6CrhLUZXRNIc6Wl/PIN1fGhEFA7F1/hJved3joQQZueuM2B1p3YeULMFF
 GoX+VhE0Jpu/XQ0HhMP5UxnsHgWA+33l2jtmDmbFuzLj60w+9+GU6V8C5
 DJIT7L60sJgRomQ9JwtzrfrYXW/p9XaJK0I2DafGQBYsjF28XeRkm9f1K
 /zoRqhbYPFvRUuf0LnamSCig6PgmAfrg+5umAgPrbtrR7xD3Le0DTrNNq
 Vt3ecD79HgFIuveSHJh+Ihgemc+d3mxSNdBcpbjxcc2GsY3MUQ+rKlIig g==;
X-CSE-ConnectionGUID: b0ZuXfEyRjaassn/MzUwhQ==
X-CSE-MsgGUID: 5FAmJMaoStOkE1PVlQ+LhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4997692"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4997692"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:50:54 -0800
X-CSE-ConnectionGUID: LnHZj1bkRnKEOuykOPcbZQ==
X-CSE-MsgGUID: QwzUiTPbQn2cjiPcCxV/RQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13358523"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 14:50:54 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:50:53 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 14:50:53 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.46)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 14:50:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UgVifIu0hnhjy4HzrFh//miIEMGOyd/T1VSfJI3dLGTxHztGxlHOZfus+XEjP6twHuQzIcHAz6Lju7VDZYYJIE8Ujwiuly59i5zpSbrD3uMP5Mj7cA3+y7B7tDUwHMBtP52FDoz+Vg2VM+UFNV9drnaSU5PyHk3ZGsx4AeXDkrId/GHH6gQsJvztTMgg6YxsDnX4X5sNLPmNL2zZmzkQ/KJd2GC6yqa2fbToPP1oizemV5X6i6V7B5AFjkzyKR2uAdjBzAmEP3/B76uLZLY7QqKo1+ttwglnYa5SVxTWwEgKmCuY3kdOMkIVPzG2p8KqbP8YTXNbh0LSX0HqFsyscw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0nphwNY8Jhp70UEbGjeukCiOh0dfVvBlti/W1ExDH/g=;
 b=Jz7QrtU83UZ5bujmbq3nVyL904Y+zT2gVeaV7ouhjHdGVQi0z3XgVw4LxXb8f9TpezIJjpxioZOPgMtjNplcIwgHm4DKVyhWNajyzY0Tc6BCijVsIrWk4VefthuWIiVmFrs1Rl3blJyhXskrfiosiVRbq/H/5DzrjdCGaF0l13JrEgnkqi5FeZzBp+P39Oi148VzeOyEDmfJldV6qei8wQMyHipJi4380Uw5IlKc62DihbNrtrKilKP3tBfmjkF88u6a3ig087D9nqdTdofF1NwOrs/SNElu0+MnPzPlWwdxKc6tpY3F7kgZFgAno+au9ugNjAPq2oEPodcI7wWKvw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SJ2PR11MB8348.namprd11.prod.outlook.com (2603:10b6:a03:53a::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 22:50:44 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 22:50:43 +0000
Date: Mon, 30 Nov 2026 14:50:41 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: <tilak.tirumalesh.tangudu@intel.com>
CC: <niranjana.vishwanathapura@intel.com>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 2/2] drm/xe/multi_queue: Expose CGP address to debug
 tools via PPHWSP
Message-ID: <aw39weWyz0UAZtDm@gsse-cloud1.jf.intel.com>
References: <20261127130818.1382215-1-tilak.tirumalesh.tangudu@intel.com>
 <20261127130818.1382215-3-tilak.tirumalesh.tangudu@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261127130818.1382215-3-tilak.tirumalesh.tangudu@intel.com>
X-ClientProxiedBy: SJ0PR03CA0116.namprd03.prod.outlook.com
 (2603:10b6:a03:333::31) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SJ2PR11MB8348:EE_
X-MS-Office365-Filtering-Correlation-Id: cbf48412-5866-4072-ccb2-08df4f345d9f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|56012099006|10067099003|261026121527099003|261022075727099003|261021121427099003|261102123227099003|261009223027099003|18002099003|22082099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: TEkFMKDWpcFo3aM2fgkT+PAGPU97GXaeVib8r76EorWu1dxxgJ76P97kHs0sP55tgYUxNLofS5TugZrnsIMntyrKJh/iq8jrgGcTpov/zIeWzMSwBHOaFllFOlrwTS/FXa0VYRVXewnlDuiEzvo5altoRZlkf2WHSA2lMTrlkQ95g19B4YlTmURNajpvMM5ExtFP03KYc2JzRt+RNxe0LMOeo8lmKkS1w+xsrhPpOR+aJh1irULhuaaNlQMLlA9l325NPaFVT7tsSnaRNnaZFyOlH+3OD4ubmVmQ0da2A52wJlI53IKcm278zMd96xOKt4GVjAr5+jnFQUefX6ysl1FZzJZu+2DFXCKxzQu3c4kIZo7H1Dwe6cx3RQc2Hq3XwQoBxDRwZxo4RrFnDu9GKWuyt2trRBv4Urg/CnVHJhZWxgkItmnLVoOTcW8hgXS9QRnGwINarbj7/HAUii92kbkHa6XfPHx+ZY8jpaeodakL9DkDhLK6akQ19A3+FaEjmB+TbznFUMq8MGgjffOavVWVSjNcJHMtFjPSXg7xRG2ikukTamhwuXMInXsZ9V0/DcCVlzEqQ41kY/dc2JT5uGIzGx/u7/DrGVdTQq4LRGNO979TuHItXvwDQQln24jIscBfV15RvwlC1pHaie0zV/YWGtMYIGerHx9QCaEFKJQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(56012099006)(10067099003)(261026121527099003)(261022075727099003)(261021121427099003)(261102123227099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?KDGn5SnywnwzClCfkBuDNTDBu8TwEb8ayluVNcuDgtqK0NM5PZyXdT72J24N?=
 =?us-ascii?Q?JAlcT7GFcs56l2l0u571yqsZn8ktRBIbcMvgck2twSCPdOJEQA0wE+H8Y820?=
 =?us-ascii?Q?bK9Wn9ilFimJEFkSAIG3hhI4cgCIdcVCyaxYm0P0v+/zYVqcD/n9f0CsaR5f?=
 =?us-ascii?Q?LRGZV63tGs7wXhFong9p3J+uOmuaXRql99sORbcyDFmfSewpoAg5FAcS2bKq?=
 =?us-ascii?Q?dWKPvb7tXWjB+EvyVfaE6zrn2rsw83s9ejDCGlFL9Co0SlGby+is6Ykizr1v?=
 =?us-ascii?Q?uN6NVbKNNr1Zl0zktUdbEiqTCxashiuAH/y5Ube6xf68oopSXybue8nWbkPY?=
 =?us-ascii?Q?VUAeJLLeloJR41X2tIpIQPuk+E54dLNSsHPmLrxScN5gaFrQ1YrESgsQ3ovt?=
 =?us-ascii?Q?zs2n8Q5/M1oUOXZHJQRLEb9gZzIZgjJ4r/KXlV3qwmD7Un+G15sIGk/3WkxK?=
 =?us-ascii?Q?ZBN5lqS+0pRWPP/We+y/B1Xr05iLnAwkN2iiFze7Mc1GY7lm2d7Rf8bzSWAH?=
 =?us-ascii?Q?Jw98YB2qYgfXSxKIHV/6dP9DZs6u30FoCMGM8DeazXUJvuEBbCarlmQ4NkIo?=
 =?us-ascii?Q?8JbeKKwCX4JbEIX51kozdoOnL/fguMjjOt4vrrET9mihv9doIpNzU8Tjxrcr?=
 =?us-ascii?Q?4xdStVe/V4wIwEPJsiCB0BqdZmLWHvA0BUzXOinUbsWyFILvLeix71gKsqwZ?=
 =?us-ascii?Q?/0y6+OgGuxZQh4Sml8hvnkKCbdjuPYz8+yGbJivc7u7tMtnvgXLeePAkeNrw?=
 =?us-ascii?Q?NEkxIOF8jl7Me8D12DQCSiybdE2Tr0SLiP2hYni9lyNprDJmVgD1Incdwf0G?=
 =?us-ascii?Q?XCLj8naSRxHgikalxnTXVL48s3eZU6o9BmKJ29soFpitkzsPm0cS/cJfM/RH?=
 =?us-ascii?Q?583wZgbMTt6pLJK+ZuYXFUprUQNtvy4y+Vr4EE4grcKqvYaxhpbvIBcDVRoj?=
 =?us-ascii?Q?XWWcUGwzGTsBkmtXgecSVdHqNCDhn7UxC9qW8he9oVZev/rzcZDeRKWloTaU?=
 =?us-ascii?Q?v1Rp9bc1JFdm94A0Zfk0CTnykUBb3Zu+H7uGpdMtV2v5ypCOVKpiyTuOQTep?=
 =?us-ascii?Q?VLzl+QwXetxIz9tKVJIoieUiCWyvl6se6Ctod98qxQejVqSWikh87szOgVQn?=
 =?us-ascii?Q?zAt7XsfaRny+jzr1ZJkTEiDDSxZc5TbLBI0CsjUiD7dzq4mg1A8ZHTs96+Xr?=
 =?us-ascii?Q?xbeCfgL+AwpDPIaGYQ7c+zTdbnt2Y67I1oi+rHjy3PApNdwlWuiZOxnBXzn5?=
 =?us-ascii?Q?dO0xUq41Segy2z4QBmBPp+CtkMnnTUWe+oQDSp3mB3HIcP1HbPpR57P4PbPf?=
 =?us-ascii?Q?uEPtm62TQTVl7U2d+7XnKqwfdrTOYgN5jZVkFCK1ZbFYDJWVS0HSExGC417+?=
 =?us-ascii?Q?325IvOc9R8omKENqdslCJY9eFSfCL/QUO1C/GeSbegT6exj6to8ZKI9nmdXE?=
 =?us-ascii?Q?+oudECWRsfcBpLUc8WxORmhVUu5IuaqtGzFvPaKhVXXFZ1t+WthiHbJQ0b/7?=
 =?us-ascii?Q?kruRWHZf07MrG/dYNFeL1kBkB9pMWC1IFJqsfSc121kz26Jyrte+nd2WHzVI?=
 =?us-ascii?Q?9aE4ffte/aqbb10oYeeae54bUo/mGFrOQ7OeGHMId5RtxXigxyQiwVjn8gVS?=
 =?us-ascii?Q?y3VVupg5x3Q4UOMeZa8ezoknuRn0xBAlsnUe61VUgPiVh4bqPj0Qrvtz2F2j?=
 =?us-ascii?Q?BjNDMp3FZpZq3v+49K3JbeGcHnB87QcvCxnKE5k1WTuV6dGVwlbulr+sm1Cf?=
 =?us-ascii?Q?KNELH7gBnw=3D=3D?=
X-Exchange-RoutingPolicyChecked: hCSOMYPnoZCClD0f0LRwX1SHjB9/UQl8+qsnXtaRgvLRtKtV+2AIQWnyz8oVoqUsnznOGwBApQ7VVKYBDx6qWvf9pheEtJA21GH/M4VlDbOEFtCm1gawL2fGsHNw4fRdTo8bUbD33wvsyd+J56qyshGXS1mEpP04uwTUh9a42BC/yWR9YsA9bcrL8zhVlDrI5myaBpz10udDt2rChqkVNOPMJ+83QRomzEEBdE1wucSq9cO6ugHl6oL7ZUIx/PJey0yA5blhvI+UOX6rkB9UQ68rOvgZB8Q+0g5WGMydh3vNUf6eeHd7WpSC4CAMAJ7VcOvQxbCZ0cgnLdvqygIIHg==
X-MS-Exchange-CrossTenant-Network-Message-Id: cbf48412-5866-4072-ccb2-08df4f345d9f
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 22:50:43.9194 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6JK4wSHi8VTXUAXyGS0flhK2o7jrtsRDi6HSmS3tE4siODaYu/k/2mflsbS2uH1DFeJ1XSBVM6JsTXP3QnDmDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8348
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

On Fri, Nov 27, 2026 at 06:38:18PM +0530, tilak.tirumalesh.tangudu@intel.com wrote:
> From: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> 
> The Context Group Page (CGP) has the queues of a multi queue group and
> their LRCAs. Store its address in the PPHWSP of the group's primary
> queue, so debug tools can find it.
> 
> The address is written before the group is registered with GuC and
> rewritten after a VF migration GGTT rebase.
> 
> v2:
> - Use decimal PPHWSP offset, u32 address with xe_map_write32() and assert
>   a single LRC in the rebase path (Niranjana)
> - Move the DOC note after the CGP GuC interface description (Niranjana)
> 
> Assisted-by: LLM
> Signed-off-by: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_exec_queue.c |  7 +++++++
>  drivers/gpu/drm/xe/xe_guc_submit.c |  3 +++
>  drivers/gpu/drm/xe/xe_lrc.c        | 21 +++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_lrc.h        |  1 +
>  4 files changed, 32 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_exec_queue.c b/drivers/gpu/drm/xe/xe_exec_queue.c
> index ddd9e38aa80b..b1a8ef66ea47 100644
> --- a/drivers/gpu/drm/xe/xe_exec_queue.c
> +++ b/drivers/gpu/drm/xe/xe_exec_queue.c
> @@ -1926,6 +1926,13 @@ int xe_exec_queue_contexts_hwsp_rebase(struct xe_exec_queue *q, void *scratch)
>  
>  		xe_lrc_update_memirq_regs_with_address(lrc, q->hwe, scratch);
>  		xe_lrc_update_hwctx_regs_with_address(lrc);
> +		if (xe_exec_queue_is_multi_queue_primary(q)) {
> +			struct xe_bo *cgp_bo = q->multi_queue.group->cgp_bo;
> +
> +			/* Multi queue group primary always has a single LRC */
> +			xe_assert(gt_to_xe(q->gt), !i);
> +			xe_lrc_set_cgp_gfxaddress(lrc, xe_bo_ggtt_addr(cgp_bo));
> +		}
>  		err = xe_lrc_setup_wa_bb_with_scratch(lrc, q->hwe, scratch);
>  		xe_lrc_put(lrc);
>  		if (err)
> diff --git a/drivers/gpu/drm/xe/xe_guc_submit.c b/drivers/gpu/drm/xe/xe_guc_submit.c
> index f84848e00eaf..3b8c0e84d632 100644
> --- a/drivers/gpu/drm/xe/xe_guc_submit.c
> +++ b/drivers/gpu/drm/xe/xe_guc_submit.c
> @@ -778,6 +778,8 @@ struct guc_ctxt_registration_info {
>   * The primary queue (Q0) represents the multi queue group context in GuC and
>   * submission on any queue of the group must be through Q0 GuC interface only.
>   *
> + * The CGP address is also stored in the PPHWSP of Q0, for use by debug tools.
> + *
>   * As it is not required to register secondary queues with GuC, the secondary queue
>   * context ids in the CGP are populated with Q0 context id.
>   */
> @@ -1051,6 +1053,7 @@ static void register_exec_queue(struct xe_exec_queue *q, int ctx_type)
>  
>  		info.cgp_lo = xe_bo_ggtt_addr(group->cgp_bo);
>  		info.cgp_hi = 0;
> +		xe_lrc_set_cgp_gfxaddress(lrc, info.cgp_lo);
>  	}
>  
>  	if (xe_exec_queue_is_parallel(q)) {
> diff --git a/drivers/gpu/drm/xe/xe_lrc.c b/drivers/gpu/drm/xe/xe_lrc.c
> index 54d50b1b28eb..329e0ac571c2 100644
> --- a/drivers/gpu/drm/xe/xe_lrc.c
> +++ b/drivers/gpu/drm/xe/xe_lrc.c
> @@ -705,6 +705,7 @@ u32 xe_lrc_pphwsp_offset(struct xe_lrc *lrc)
>  
>  #define LRC_CTX_JOB_TIMESTAMP_OFFSET 512
>  #define LRC_ENGINE_ID_PPHWSP_OFFSET 1024
> +#define LRC_CGP_GFXADDRESS_PPHWSP_OFFSET 1472

Small nit: I'd make this 2048 as PARALLEL, ULLS, CGP_GFXADDRESS_PPHWSP
are all mutually exclusive based on the type of the queue.

Matt

>  #define LRC_PARALLEL_PPHWSP_OFFSET 2048
>  #define LRC_ULLS_PPHWSP_OFFSET 2048	/* Mutually exclusive with parallel */
>  
> @@ -764,6 +765,11 @@ static inline u32 __xe_lrc_parallel_offset(struct xe_lrc *lrc)
>  	return xe_lrc_pphwsp_offset(lrc) + LRC_PARALLEL_PPHWSP_OFFSET;
>  }
>  
> +static inline u32 __xe_lrc_cgp_gfxaddress_offset(struct xe_lrc *lrc)
> +{
> +	return xe_lrc_pphwsp_offset(lrc) + LRC_CGP_GFXADDRESS_PPHWSP_OFFSET;
> +}
> +
>  static inline u32 __xe_lrc_engine_id_offset(struct xe_lrc *lrc)
>  {
>  	return xe_lrc_pphwsp_offset(lrc) + LRC_ENGINE_ID_PPHWSP_OFFSET;
> @@ -843,6 +849,7 @@ DECL_MAP_ADDR_HELPERS(ctx_timestamp, lrc->bo)
>  DECL_MAP_ADDR_HELPERS(ctx_timestamp_udw, lrc->bo)
>  DECL_MAP_ADDR_HELPERS(parallel, lrc->bo)
>  DECL_MAP_ADDR_HELPERS(ulls, lrc->bo)
> +DECL_MAP_ADDR_HELPERS(cgp_gfxaddress, lrc->bo)
>  DECL_MAP_ADDR_HELPERS(indirect_ring, lrc->bo)
>  DECL_MAP_ADDR_HELPERS(engine_id, lrc->bo)
>  DECL_MAP_ADDR_HELPERS(queue_timestamp, lrc->bo)
> @@ -949,6 +956,20 @@ u32 xe_lrc_ggtt_addr(struct xe_lrc *lrc)
>  	return __xe_lrc_pphwsp_ggtt_addr(lrc);
>  }
>  
> +/**
> + * xe_lrc_set_cgp_gfxaddress() - Store the CGP GGTT address in PPHWSP
> + * @lrc: LRC of the multi queue group primary
> + * @cgp_ggtt_addr: GGTT address of the Context Group Page
> + */
> +void xe_lrc_set_cgp_gfxaddress(struct xe_lrc *lrc, u32 cgp_ggtt_addr)
> +{
> +	struct xe_device *xe = lrc_to_xe(lrc);
> +	struct iosys_map map = __xe_lrc_cgp_gfxaddress_map(lrc);
> +
> +	xe_assert(xe, IS_ALIGNED(cgp_ggtt_addr, SZ_4K));
> +	xe_map_write32(xe, &map, cgp_ggtt_addr);
> +}
> +
>  u32 xe_lrc_indirect_ring_ggtt_addr(struct xe_lrc *lrc)
>  {
>  	if (!xe_lrc_has_indirect_ring_state(lrc))
> diff --git a/drivers/gpu/drm/xe/xe_lrc.h b/drivers/gpu/drm/xe/xe_lrc.h
> index 840f303db97e..6338ca244b4c 100644
> --- a/drivers/gpu/drm/xe/xe_lrc.h
> +++ b/drivers/gpu/drm/xe/xe_lrc.h
> @@ -124,6 +124,7 @@ bool xe_lrc_ring_is_idle(struct xe_lrc *lrc);
>  
>  u32 xe_lrc_indirect_ring_ggtt_addr(struct xe_lrc *lrc);
>  u32 xe_lrc_ggtt_addr(struct xe_lrc *lrc);
> +void xe_lrc_set_cgp_gfxaddress(struct xe_lrc *lrc, u32 cgp_ggtt_addr);
>  u32 *xe_lrc_regs(struct xe_lrc *lrc);
>  void xe_lrc_update_hwctx_regs_with_address(struct xe_lrc *lrc);
>  void xe_default_lrc_update_memirq_regs_with_address(struct xe_hw_engine *hwe);
> -- 
> 2.46.0
> 
