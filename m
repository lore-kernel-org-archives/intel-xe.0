Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5649A606A32E
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 04:12:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SKKIyNdg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1BE4110E238;
	Fri, 11 Dec 2026 04:12:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6496810E238
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 04:12:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796962356; x=1828498356;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Z0IEh+UH6+NK6NfgIQ4WHcJvf7joQDup20z/dvBVI4w=;
 b=SKKIyNdgaOMoiRW9T0xPpopYDEfM2ZVdPYjmpvjuTFGuzwVkh67RdRCh
 i13DCBQE3KNFr887+92g95fnuNADyQQ+lO0jvrSAMQ+vIMMu4/F+WKsjs
 pNBWsmVzxsO+im093FKeUh7KkOU4XDtR6aIAnnC5J7CbiWRiH4Wryj9Bn
 VJCr3Nu5NmFjdVLeZrAuGB8ipnOCdYAtYEXzhKDCwzFb245/3d44hR30H
 Oy8nEy1QtomRxxRcYsea+W5OLxS1EMQvScl7Z54+0YpX1dJLi2LgZLISu
 NKfRW/lzUcbwtG+MlU4JO/0gepQKo805hOa/VeOJBn/Ed8s6kYR4o4Ls8 g==;
X-CSE-ConnectionGUID: PP7POGuvQJSNXGFBfcA0Hg==
X-CSE-MsgGUID: gTbkaPTJQ0i+kWaygSELLg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5868249"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5868249"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 20:12:35 -0800
X-CSE-ConnectionGUID: yxkhjeJyT26o23F5/znF8Q==
X-CSE-MsgGUID: /qtOkb1YTcikHolAjKc8MQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15646337"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 20:12:35 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 20:12:34 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 20:12:34 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.67) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 20:12:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=htIIWr3wGVeK+C5nNBkZ42UzFnxpB9kvxgG7uSvxZYMEKXCkULiPvThVChQ8WWOXJE5X+2eB6KY/72ZDsOwAQ1JRq98s7efqk8FcuOH9rusLSYbC/SnqwrnBsY+F/OJ2uAweqpfxLEIEVlPnNlCFrSE9x3pUONZWC+isFS0zOen1QzD+5bNvVrrAQLXCN6MbdjsY4Q7BkEzxQnAQ6Xi+QOX99xtwA2aCPImOG6+ERpC4LDTzpKycDECsxFpraKW01RgKNxPB+lv8tZCOEcOuzAlHxNiGyEDErovzD/Fb7RAChm0EUqWcr4RQjwqxHlKQCup0FMPguo3WpRFEvwdqrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z0IEh+UH6+NK6NfgIQ4WHcJvf7joQDup20z/dvBVI4w=;
 b=UgDtBlhC3G8I8hDtFNSAOyGgKicZNKwJGFRuBsS6KE8zGO2r5xoI71rIfWNGq/k0uFVjLO7MymFTY0GOtlbcZtsJtBkWO0Imhu43upTCocAt14oqn0p4j1RSA9JA0cpzScedU4GFqKmIGSc2vN77eSdJXu1B1WVMQiRKw0rJ7IEkUNj0XLSxHzE0XAAwnyGLCPdQ+jq41cpj7Be3gpVvs6DTh31I02F2j3ULaBeG1of3HKnmm0YAq5CVWh2D24bRP+HxLpiE/Vt1NqCjKJxnqqGSFVQh0KNoSeLCRfJ7ttjwuLpEoT8hfj+o75SQtH3wWJd+jeATz3zQGxDAJUr31g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH0PR11MB5064.namprd11.prod.outlook.com (2603:10b6:510:3b::15) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.15; Fri, 11 Dec 2026 04:12:26 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 04:12:26 +0000
Date: Thu, 10 Dec 2026 23:12:22 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <karthik.poosa@intel.com>, <raag.jadav@intel.com>, <soham.purkait@intel.com>, 
 <mallesh.koujalagi@intel.com>, <sk.anirban@intel.com>
Subject: Re: [PATCH] drm/xe/sysctrl: Add debugfs to read OCODE status
Message-ID: <axt4Jq_26KR1byvI@intel.com>
References: <20261210084114.784237-1-hiresh.kumar.yadav@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210084114.784237-1-hiresh.kumar.yadav@intel.com>
X-ClientProxiedBy: BY1P220CA0035.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:4ba::14) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH0PR11MB5064:EE_
X-MS-Office365-Filtering-Correlation-Id: 4a32b80f-fa15-4166-d0c0-08df573cf6cc
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|261028144727099003|56012099006|261022105027099003|261021121427099003|261026140227099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: IXu/Slw/pKq3QwR8msej90dGjHmk215kvmSkgdTEHJHekDxna5P5c0za5SPobPMxNfkAfkJwdImKrhxCX/Yc/yCSESLdeDRy4fcSNH00cBH6rUMEyIgseWLOClQtqnsuL5SbQSpo4oqzKd/O0wtk8/F9lP5NIydKYlX1H01zu23uIKetfo2LJR/7KmpKGI0gT6DmJShp4m/dKkiDOow9OjYMyvpb+eiOptj1ypyHxIcdw+2onYiyv5qvD9N1yucc34sYoA8Q07a4cZx712KmT1rjagqPmA6wujuRv6aaskxhYtK6+fGwWHIrDO+Unz60n1FetzL8pcpKDfqNWPTW0uOLVYpvpJ6ckz49xC3mqUurckB5NCXgCo4K4gIK6wGR7pgmHog+iQTLJ2/2b/0fWQ/+LrYjQc4AjSkBayssV5bTrsGI7YhWh1nAee3rMxEnuK4leAzayhn2otyN5Tqb90UiXkkWxIZBMteGCs/Z/8Xr1odxAjK0qZLZASLQ0Qf2InXrFHLiyFBOoTSnVBkuNCdweII3Lbnr2Vgn6Mi+Lv2e3ypcuEfEXqQ28DQgrluOhOOVYWIL+iFSbpQWtUpn0WM3RxEPGG9FsuWqUrRg1bQIM1o8GR4o50XkiPGlJ5zs4gMbmpg0QiQo3aUWF3fImf1Mug0RAHlLIgVsmRsf8m0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(261028144727099003)(56012099006)(261022105027099003)(261021121427099003)(261026140227099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ju9NEvyIIp9GiF+jqr7Jzb/H+WRbiUoMIyHpp1ug4wB6ffVR4DP48qJsMiOb?=
 =?us-ascii?Q?ZF8gxCIdkVCt6P1Z7uxtZfLF+ZRrvsNTdr0vrzNPdg+8Bg08pxnQLCz1lnAn?=
 =?us-ascii?Q?JLPOSkM2BzwkpxxknjV1am9ssd0J2pc5kaAegpk0h+wVx01YHkGvSDUKh+9E?=
 =?us-ascii?Q?UzBxqnH35w9D7jrBiabgKmv6nni9FQ62s3So7NhH7BGYtM3EKGtJkkeu0w59?=
 =?us-ascii?Q?iF5MSW38cVphcWn5+rT8/5+FGHNDstkPevE0f8oajcXig5iz1L4mcUzVtp+s?=
 =?us-ascii?Q?y+4Ulj/dugvKgFyXMBUTPO6NyucYmWI7NdyXyAP59enK7kdEy51U1Lnpnyhk?=
 =?us-ascii?Q?/7ABacBovAky7lLdJvIdzb5Pgmp3d3Z9Ffopfgy3neLQSzkhSEMqQgDRsC8Y?=
 =?us-ascii?Q?DGhTkeMThpI7NqAVKEzLmBbfJfhiC19YEK5tBqDoWOfRof0V6L+dvMOfAa5T?=
 =?us-ascii?Q?gjKAgMZuIQ9VaJP8lL3g0XRobFbzeecD8yfBiRISNcoqYzw7vF7Yp7d5VuA0?=
 =?us-ascii?Q?AeUio+CjPsy+fp7qiLMEoeN6rIahkaw322+2ya6BMDv/5mF9LcnOZHh3FHeK?=
 =?us-ascii?Q?6SXGh5w+q+H/o3aVAKXLSLMLEExboCD0LM7jhXt9les7/36sZdwBeem0pBAq?=
 =?us-ascii?Q?ekTskUBLptRJeBlPY519xZroQ7ZWnyRSlMbnxO2T/UxtPv6Nq/shdMBTFqkw?=
 =?us-ascii?Q?Xqyz6VxQR0mBcCDI7t/TFMYFP03GrVcxHy0d44mGm02KPyTp8UqulF9drvBU?=
 =?us-ascii?Q?mKVCk/yGRoIJjDSSrS60gYR73PrVX/8ME2d2OKc49LvXrM4m72QOpohbRr/U?=
 =?us-ascii?Q?MgVvRNLYHYT2JJiSlftX35LTEOXSz2xwmoSNTVv+qeMH1cBTqxt225N0QEwg?=
 =?us-ascii?Q?RGCCpGbIHApmXoQkG/++ehtIBzlNAjRns2PER8hCeCju/QxdyCbR9Bz54WVv?=
 =?us-ascii?Q?f91HpCyWMuBhcACBeiS+N/ML1yPT2C1N8dJhwgw/C1wYoahIMRBjn4wx6W3A?=
 =?us-ascii?Q?RGpBSx2CB4ffIhIhcSeW6VL/KNx/YuHBttVC+2KkamZMQ+fPLv/7P+AXglGC?=
 =?us-ascii?Q?BppIz4B4n82fwV/1Ee4SQB/y2OCsXiOR8yqAGNL1AtYioVP9fHp5KI5BQxXF?=
 =?us-ascii?Q?O91Au7tV++JJ8zQHGjL9fooi8BmU84tffBQO1pnyxkTLeYsDTGcRBr0wJPYF?=
 =?us-ascii?Q?aNIaHzP9kc4uRtmwivjjrBlZ9G7Q9UK9x8k7NbC2tVbXmmcansKct/boQ4EJ?=
 =?us-ascii?Q?sPtaoPdpdEsXWNhhDHgwiJQKFFh+UTzqA9IdbW42bu7AYsnTrMGAxJ63vRPz?=
 =?us-ascii?Q?aR26bNs0DQ8wzSeBQQxKFlta5mXpSIcbbTbzJGM1TQTKjPSGabG/f0MgS4qy?=
 =?us-ascii?Q?aNOx5TTX8TWzKIETjK0jQKO1/qoBDaw9xRrO8XVF3tWiPjPW9xnHAbN8KGRR?=
 =?us-ascii?Q?JzEiz3b8BrsfFDDh89glEiFze8SVYjqBdnOtXejsuQDkcanG1AK6DI5YTmvT?=
 =?us-ascii?Q?hBQZvxM3WbaWCX6S4i7qnvM8iALUzHoULbiTOF72a0X/wG6CCh54Zta/4d/P?=
 =?us-ascii?Q?hFXVpU5NBr37ABCIJaw5abF7ky4/l+a08LUzf/J0sNf3BBO0ggkSdEqqTTU9?=
 =?us-ascii?Q?lWZJ6VQ/h23g768RLmWSoO1s+i7NWBO26vNtQYbC/ngd42oCHhoa6ZEWzs2M?=
 =?us-ascii?Q?fq8+/ZzYkOkdF62tHbvmraQQM72GW6DakOXwOWvm5pYug0XaE32WC7iljXag?=
 =?us-ascii?Q?6mMCQexMLA=3D=3D?=
X-Exchange-RoutingPolicyChecked: PU3hOoWVlritPDf/WzwfWY5RqLR2Su57FHc9/gowUnw9N2zbWhFqz3iNarDTM87XxLG1qdG5PpyncorKUI6/u3FvCFjesFhjd9g5NCh/4m48EYk8nb0z2uG7eFynYPllpz7zagoryEi20zv8a5+NGHMV0qkrzF18hRCD00ftzoV5BXpDn7hKyvuMOV0zsd8Rw0NGEhZffcGNCwNhkUXcW06U4yRpCVbaFFW+tOLIhATmrEEk0lEUXHvsIr/ChUsTrQ39/0AOBvkjWHyqKpBoH0YLiV4oWhJ4oAVFEivQFhEzLtAIPOxJvU1JCXtPbLv1lpxwb+WmlnxbpHZrSm0KMQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4a32b80f-fa15-4166-d0c0-08df573cf6cc
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 04:12:26.3508 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: grejffy7as7TJT9QQtV2NbjAJG3mJXpr3lUJlT8WhPu+kquYn6ZAvTL6eI0YV8CfvHXOE64IDMznt7Vox20vPQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5064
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

On Thu, Dec 10, 2026 at 02:11:14PM +0530, Hiresh Kumar Yadav wrote:
> Add a read-only debugfs file, sc/ocode_status, that reports whether the
> OCODE firmware is running on the System Controller.
> 
> The file queries the application status through
> xe_sysctrl_is_oobmsm_fw_ready() under a runtime PM reference and prints
> "status: RUNNING" when OCODE is initialized, "status: NOT_RUNNING"
> otherwise. It lives next to the other sysctrl debugfs entries, so it is
> only created on platforms with a System Controller.
> 
> This lets tests check the OCODE state after probe, resume, or a forced
> load, without parsing the kernel log.
> 
> Signed-off-by: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
> ---
> 
> Notes:
>     This is the status hook for an IGT test I am writing for the OCODE
>     late-bind flow (skip-if-running, and forced load via force_ocode_load).
>     The IGT patch will follow separately.
> 
>  drivers/gpu/drm/xe/xe_sysctrl_debugfs.c | 17 +++++++++++++++++
>  1 file changed, 17 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> index e0db099ef0ad..a93e663de735 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
> @@ -472,6 +472,20 @@ static const struct file_operations xe_sysctrl_mailbox_fops = {
>  	.release = single_release,
>  };
>  
> +static int xe_sysctrl_ocode_status_show(struct seq_file *m, void *data)
> +{
> +	struct xe_device *xe = m->private;
> +	bool ready;
> +
> +	scoped_guard(xe_pm_runtime, xe)
> +		ready = xe_sysctrl_is_oobmsm_fw_ready(xe);
> +
> +	seq_printf(m, "status: %s\n", ready ? "RUNNING" : "NOT_RUNNING");

We already have enum xe_sysctrl_fw_status with all the states. Let's use it
to print the states instead of only RUNNING/NOT_RUNNING? A mailbox failure,
not loaded and booted all look the same here...

> +
> +	return 0;
> +}
> +DEFINE_SHOW_ATTRIBUTE(xe_sysctrl_ocode_status);
> +
>  /**
>   * xe_sysctrl_debugfs_register - Register debugfs entries for System Controller
>   * @sc: xe_sysctrl instance
> @@ -497,4 +511,7 @@ void xe_sysctrl_debugfs_register(struct xe_sysctrl *sc, struct dentry *parent)
>  
>  	xe_sysctrl_register_entry(root, &sc->debugfs.mailbox, sc, "mailbox", 0, 0,
>  				  &xe_sysctrl_mailbox_fops);
> +
> +	debugfs_create_file("ocode_status", 0444, root, sc_to_xe(sc),
> +			    &xe_sysctrl_ocode_status_fops);
>  }
> -- 
> 2.34.1
> 
