Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92E8606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 02:55:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K3g8AnZ5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8066C10E50A;
	Thu,  3 Dec 2026 02:55:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D49DA10E50A
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 02:55:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796266502; x=1827802502;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=KD7MRVh3QApzU7JOPe7JEfhedDO0W4sop8Thkll1oVY=;
 b=K3g8AnZ5FKczgZq5NYixbeEb4yq+l6c30v5BVLtWZLSLFk2ri/5d8lW7
 utJiiehmwzvd7jEa9TVGAXh8v70zsup3h4iMh5QOWl9z8mhpy3574VODF
 MtTzhfOdlKJ7cXiglXwnSUlv594ek7vrAPuatcsyYvZo0jEvXj/MBx5U2
 NBm4QDyzrpaaO9Sci17Rgh1JEoWi6QD6UC+cX8UybLfAomQr0e7n23czQ
 qJqDCnPP0Vq080CvzpX/O/j8BUBk+k3oi1uLf4axROfG1rDrgej+seLtf
 gP6uPkzswljqrNt9nLgDy2IQZ9HrxwCqCUuqV3Ts7S9I9vftZM7rnRtA8 w==;
X-CSE-ConnectionGUID: zNYIxMo+QQGXcxHovdQckw==
X-CSE-MsgGUID: razd1vE4S7ChPvF+xtooWg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5107304"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5107304"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 18:54:59 -0800
X-CSE-ConnectionGUID: n1kBPtq6SnSCaJeKs/RyNg==
X-CSE-MsgGUID: LRAz1hXyTam7aPMsLo+luA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="13628327"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 18:54:59 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:54:57 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 18:54:57 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.4) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 18:54:57 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=B5G1WOVPcJw6CR2BeG7hu+iVXy0mG7lyYzyK3Vf7mc/MJA77z38op0qF8V9FLqY0yeq4HhWw2v2NtERBNn6cih8aOQyz+v+8wEIvxVsw6HwajUTfRoM3L9WrRPYLRlao4gIK6yyQa0mjB+FHWHF4dq4bOp+laSVQ39gTI34fQYfq88yRTQH8zUrPrhIkZx7LsYP8elKeCRUhHw5mJEF/NMbl+toVtyaIHO/SNw6cSNwXQW6Tt7YGV2LJGhs/C0NSefnO8c4eIkbpjx/tu+aUPVNE1AmUsphg+eUnexToURWtJ96gHImU1wAj5XmN1+6vrxWuhpiK2c7NzKs4bVn/Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KD7MRVh3QApzU7JOPe7JEfhedDO0W4sop8Thkll1oVY=;
 b=TT2dp/7pTnMBoFdwvRqggppUA6ACytsQ2ZLMfEVdI6BFXmQDWvtDpdBJ/PT+J1rULn2zSM1TVptjY7tq7mC4e+OIeaWdTkj4MtUG/M++CCxIgehlLRWoLBZR3mTk6D8qkQHDEDGZ7RXSWRd4pBv/dIgU1qOjmGEj7oK+FZgiS1EvEp+DRw6nfj8v3VQKx+8bV7mUA5s+uiv8n7H8zACt+VVJFM/1anenln40x5xKLD4KGtxsITYQOHwxyFfjYi5jX2S+iVRXW9StivXPijHrVaCmwllaqLlgH2L5mq/ahGTH2U8eTT3vyhf99HRfppLP2QFKeVdz9ncKEW3ixxTXkw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB6000.namprd11.prod.outlook.com (2603:10b6:408:17c::12)
 by DS4PPF6915D992B.namprd11.prod.outlook.com (2603:10b6:f:fc02::29)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 02:54:50 +0000
Received: from LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390]) by LV2PR11MB6000.namprd11.prod.outlook.com
 ([fe80::7fd:3ebd:962e:1390%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 02:54:50 +0000
Date: Wed, 2 Dec 2026 21:54:47 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Vinay Belgaumkar <vinay.belgaumkar@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v7 1/2] drm/xe: Disallow freq changes while mert cap is
 active
Message-ID: <axDZ95k5VFI_Do0B@intel.com>
References: <20261202180655.2231347-3-vinay.belgaumkar@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261202180655.2231347-3-vinay.belgaumkar@intel.com>
X-ClientProxiedBy: SJ0PR03CA0097.namprd03.prod.outlook.com
 (2603:10b6:a03:333::12) To LV2PR11MB6000.namprd11.prod.outlook.com
 (2603:10b6:408:17c::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB6000:EE_|DS4PPF6915D992B:EE_
X-MS-Office365-Filtering-Correlation-Id: 6542c47d-5a61-41fd-37b7-08df50e8cc74
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261021121427099003|261021123027099003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: 16JFhr9EoochqiLPY72kD9gYTNVGlbXPK2XjjuoipiWuqiIm4N6njFmfnOEqtrnfdYm/18cGta1PNIf0Frvwr7wWTwSzgQhuDZAFmMjmjK2c4sKIMjzl5t4nECD1DSiGTxLZm4slpXsM/skUfJQYFGhmNVTMOESBq5LmMaIZ1oUf0in+PDsFziBN93rz2Yw9un0lydcMLkaow/ZCBna95wOJRNhfQGH8fHR17y7pTyG9OL1LwNrusuVMauly0cr3pAM7kfpXx6Jq+lKu/oss2xc8zuv34aSu/8TyjhOcnsbAs//3zOpM9D6SBrA5JyZ9Qj82SucwG2RutYu78EPAf+cUa8RzN7ksYy4Sokkr3TOYMd2798nPMqmqShjktucFsoJlV6zFjGQzJXU6JPREs7OQTor2Ifbo/y1Lp8hwboTFEazd5LIKNRQ0iDmwz8hqp4u7wLeBFo3NTUblVzk1ANLHjYBJYHfBBboISuzSaKzXvNuq9TvuPIVSrPIQ2WHp//j2f7xWgkD1HF34/2mjvyVVQzyg6+irwAZz63Hh+OhpY10VTmo9PHiCVNl2eNFMXoL1lqHvLhFvEz/ogzV/MR3lryC7kAu/c+pip8ctFnT+rMCwmBWQeN0r1ErLmoN46RIdbO/Smw3OrPQGGyHds0pY57rauWm2XImh6iAipXk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB6000.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?O4Ipf4uIFKyOrQc6dJK3wtTKpIkw1/MGA0nQHzX4CKnI0uN9Lwn8Rv01laMA?=
 =?us-ascii?Q?/InqwGVuwbx2L3HyL033ZdQ1BDzynOKdop7oWnk3D6qvUNZZzfgXeqAqSssx?=
 =?us-ascii?Q?yS2kMxuPQTPDRnG0foul1iIYtrbfbdcREQ1H7sqcqLvN5KvaFgIFVwLxa0oE?=
 =?us-ascii?Q?C9lDGoEkoOoldr44PhBsxr5xW+vW4YpSugAbwh5xa6grjoRK+Wt/zAjbO5yr?=
 =?us-ascii?Q?gSgm9OoRpYrfo+FGfIHIognsPs1+fWsTwUsDE7CdaYXdmpkZjaV7XLY1dZSI?=
 =?us-ascii?Q?DG8IYMOsTVkry/2lNg0+mbf+StMEsaqPR9vOvL9+xLy7O/n98PyAgz+Lcxnj?=
 =?us-ascii?Q?vIkhkQeimulPGjTkbAM2O+ep2KBx+35AYXDWUCaV3JgQtq6BC6DIZZyEkzMn?=
 =?us-ascii?Q?BROQTcS0/PHuIeg3tS/nCuRqVtR4cM0wQZiPYqSe63hilcZL5hgLe4BlOIia?=
 =?us-ascii?Q?VhMBtHyw96EdKuk188q/75/TeIgWM6GLwVrJVJkeDcPFeVsoP0JIl3bAQhZY?=
 =?us-ascii?Q?0wGaRl0Jj3u5DBX0gKkcylHkyuv2Zo0Aeh6b5WsqutaslbFltv4HvEKxPKtA?=
 =?us-ascii?Q?6x8s26QZnG/QxY0qc/IcrthcVi0seRbzfdyNhB7E3VKIlx2ObkdYZtUn0yhL?=
 =?us-ascii?Q?ggKkxPVP2DfL3lCDXY0SEbX7xwRJnugIlJps2KDemxrckckc8izZmixud1y5?=
 =?us-ascii?Q?giMoCOFoa070u8GqK/I9Me6SOynBwIVQFLGOZz+lr/4K3IN7t76XxLac6jQC?=
 =?us-ascii?Q?VqY70KNwUru1DpkmKc1kES1UR0/qa4MvawrSOzoMMGj5QQuDupdYZVIRgVz2?=
 =?us-ascii?Q?rxnyVaBOszUrgGciAedzMIjkpEjXA6yv8geedHez59FUmrL+G899thEiHRON?=
 =?us-ascii?Q?Cx8i8ocnLFbPuTES6TnNLJogIUeXrDX+8lFrMa2Jv+3mvSCDF8dg9xnCSAec?=
 =?us-ascii?Q?c7t/Yz5/OquWcfkAK3Aptv1VatkszDRTqesXi0wsPdJnGGqAfUiXQ4Sjx5qz?=
 =?us-ascii?Q?q3yTmEdw9f5HGANpRfc4+tme/SbR0BwCfY5fZiKAx94fnY2k1CIInsdr+3rL?=
 =?us-ascii?Q?RkM3dOF14j52A+HNy4t1KkKZcwLU2OrEuPwql4/r6CXkzYPwj8IEgOXZ1124?=
 =?us-ascii?Q?GuQGztmjb/LGSv1ALNrDUV5wPOwKF+00Pe+llur89Ocu9rNekfe6p24gs5tx?=
 =?us-ascii?Q?bDRu/O79G4Lu0eyJJUVHc9x/ssVmrFxUFJBqhLB710PQddOMzSLioCPmUIt0?=
 =?us-ascii?Q?TzMB5/rqinkP1WDcNmYU1S2KtvoD5nrcEVqMYBrn/ZfkYDguyY6Qgj6cfZZV?=
 =?us-ascii?Q?XzrNY5h53uYuQ/q0B++DLjxfFJ7uZ+PrLaRe6/sq+wF7vn1JOQji02G4lmPf?=
 =?us-ascii?Q?EaL9oGjD/V4pYD2feQzq/rs8/oBS6XfQRbPMCU2DNQ/8JEWOJXTe8I55OiNP?=
 =?us-ascii?Q?79wrm8hH2jlkPOOkVx4Ov9cbE5bf9c3oiuu1oTVy1VMw6uX94J4HC15Pm/Fj?=
 =?us-ascii?Q?nOoUUxc0u0lDt84Z9W07n5XcO7RR4a+EPpoTlmTOd1dinYpqTs4ThO9UYBvO?=
 =?us-ascii?Q?Ag/zJF2I/Jxk/+HbsJwI/RwstGo9PyrWz6DeGDNelz2qkNLDqaAu+noU5I9J?=
 =?us-ascii?Q?23lZAEG/8fw0TMaYmecVya3HiJEYXdJi3899UU0JaVb/xCjvhbNet8e97CTY?=
 =?us-ascii?Q?KOQzLjOwHLnrF4MRgq2JX/5ny8HSiuAyW6TIiQAd2jKN98OJA0LkCBqzt2p1?=
 =?us-ascii?Q?YAeQoNBe8g=3D=3D?=
X-Exchange-RoutingPolicyChecked: bUF7cfQbq/8XbU5OK8NN09T0AFuJAZy5b9f9oZZqu3WcyJt8in5Wmem35DfwUtg11/DWz5ucc7roErqu42dwxjQQXLZuwIvY4RIcVQN3gMshjtjAt9wnqPG9Dg6kvXIW2HjPBm5S2A3ACfWRoHOqGhidGXUczSf7CxFR4at35Xb2FNBudWSA7/rIVaQlDypRgj7PTsmS+yTI8nKGIwiM8uKgS3kG+4vqoQSYpqr5+DvVvbXUOJHnRkck+GMgpTM1PSvYt6MFTySHvNBNzi2LJcpmXKloBbGCebAtsrcX+WaWg1/qnGN4OubLjlxYU390yEcA6jdaYrcgo+WJucFlmg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6542c47d-5a61-41fd-37b7-08df50e8cc74
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB6000.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 02:54:50.5756 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: UjfcqHM7C3lB2/wU8w4U23z+VMWkyz6FKKqIQ0z+wS9BHsDNhsVYHq8j5LFr/rBwomyzm3HHIHyfCPdpEJwlRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF6915D992B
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

On Wed, Dec 02, 2026 at 10:06:56AM -0800, Vinay Belgaumkar wrote:
> When Wa_22019338487 is applied, GT freq is capped until GSC load is done.
> During this time, it is possible that users can access sysfs to set min/max
> GT frequencies. Modifying the frequencies between save/restore could cause
> inconsistency. Prevent this by introducing a flag which tracks if the cap
> is active and defer user min/max requests until the cap is lifted.
> 
> While we are here, fix the minor issue where mert cap is removed only on a
> successful GSC load. Also, don't restore mert cap if GT is already in a
> reset.
> 
> v2: Restore mert cap even after GSC load fails (Sashiko)
> v5: Return stashed value for min/max during cap (Sashiko)
> v6: Fix bug and set mert cap to false in xe_guc_pc_stop() (Sashiko)
> v7: Don't restore mert cap if freq_ready is false (Sashiko) and other
> comments (Anirban)
> 
> Fixes: 3b1592fb7835 ("drm/xe/lnl: Apply Wa_22019338487")
> Signed-off-by: Vinay Belgaumkar <vinay.belgaumkar@intel.com>

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_gsc.c          |  6 +-
>  drivers/gpu/drm/xe/xe_guc_pc.c       | 89 +++++++++++++++++++++-------
>  drivers/gpu/drm/xe/xe_guc_pc_types.h |  2 +
>  3 files changed, 73 insertions(+), 24 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gsc.c b/drivers/gpu/drm/xe/xe_gsc.c
> index 8edb8cee3cbd..c818a4e7863e 100644
> --- a/drivers/gpu/drm/xe/xe_gsc.c
> +++ b/drivers/gpu/drm/xe/xe_gsc.c
> @@ -290,9 +290,6 @@ static int gsc_upload_and_init(struct xe_gsc *gsc)
>  
>  	xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_TRANSFERRED);
>  
> -	/* GSC load is done, restore expected GT frequencies */
> -	xe_gt_sanitize_freq(gt);
> -
>  	xe_gt_dbg(gt, "GSC FW async load completed\n");
>  
>  	/* HuC auth failure is not fatal */
> @@ -376,6 +373,9 @@ static void gsc_work(struct work_struct *work)
>  			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_LOAD_FAIL);
>  		else
>  			xe_uc_fw_change_status(&gsc->fw, XE_UC_FIRMWARE_RUNNING);
> +
> +		/* Undo the mert cap now that GSC load was attempted */
> +		xe_gt_sanitize_freq(gt);
>  	}
>  
>  	if (actions & GSC_ACTION_SW_PROXY)
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc.c b/drivers/gpu/drm/xe/xe_guc_pc.c
> index 9558d7196a51..cc1869e6bcbe 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc.c
> +++ b/drivers/gpu/drm/xe/xe_guc_pc.c
> @@ -344,13 +344,18 @@ static void pc_set_cur_freq(struct xe_guc_pc *pc, u32 freq)
>  	pc_set_manual_rp_ctrl(pc, false);
>  }
>  
> -static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq)
> +static bool pc_freq_in_range(struct xe_guc_pc *pc, u32 freq)
>  {
>  	/*
>  	 * Let's only check for the rpn-rp0 range. If max < min,
>  	 * min becomes a fixed request.
>  	 */
> -	if (freq < pc->rpn_freq || freq > pc->rp0_freq)
> +	return freq >= pc->rpn_freq && freq <= pc->rp0_freq;
> +}
> +
> +static int pc_set_min_freq(struct xe_guc_pc *pc, u32 freq)
> +{
> +	if (!pc_freq_in_range(pc, freq))
>  		return -EINVAL;
>  
>  	/*
> @@ -377,12 +382,8 @@ static int pc_get_max_freq(struct xe_guc_pc *pc)
>  
>  static int pc_set_max_freq(struct xe_guc_pc *pc, u32 freq)
>  {
> -	/*
> -	 * Let's only check for the rpn-rp0 range. If max < min,
> -	 * min becomes a fixed request.
> -	 * Also, overclocking is not supported.
> -	 */
> -	if (freq < pc->rpn_freq || freq > pc->rp0_freq)
> +	/* Overclocking is not supported. */
> +	if (!pc_freq_in_range(pc, freq))
>  		return -EINVAL;
>  
>  	return pc_action_set_param(pc,
> @@ -612,6 +613,12 @@ static int xe_guc_pc_get_min_freq_locked(struct xe_guc_pc *pc, u32 *freq)
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
>  
> +	/* In the middle of a temporary freq cap, return stashed or min freq */
> +	if (pc->mert_freq_cap_active) {
> +		*freq = pc->user_requested_min ?: pc->stashed_min_freq;
> +		return 0;
> +	}
> +
>  	ret = pc_action_query_task_state(pc);
>  	if (ret)
>  		return ret;
> @@ -638,17 +645,26 @@ int xe_guc_pc_get_min_freq(struct xe_guc_pc *pc, u32 *freq)
>  
>  static int xe_guc_pc_set_min_freq_locked(struct xe_guc_pc *pc, u32 freq)
>  {
> -	int ret;
> -
>  	lockdep_assert_held(&pc->freq_lock);
>  
>  	/* Might be in the middle of a gt reset */
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
>  
> -	ret = pc_set_min_freq(pc, freq);
> -	if (ret)
> -		return ret;
> +	/*
> +	 * While the Wa_22019338487 cap is active, defer applying the new min
> +	 * to GuC; xe_guc_pc_restore_stashed_freq() will apply it once the
> +	 * cap is removed.
> +	 */
> +	if (pc->mert_freq_cap_active) {
> +		if (!pc_freq_in_range(pc, freq))
> +			return -EINVAL;
> +	} else {
> +		int ret = pc_set_min_freq(pc, freq);
> +
> +		if (ret)
> +			return ret;
> +	}
>  
>  	pc->user_requested_min = freq;
>  
> @@ -681,6 +697,12 @@ static int xe_guc_pc_get_max_freq_locked(struct xe_guc_pc *pc, u32 *freq)
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
>  
> +	/* In the middle of a temporary freq cap, return stashed value */
> +	if (pc->mert_freq_cap_active) {
> +		*freq = pc->user_requested_max ?: pc->stashed_max_freq;
> +		return 0;
> +	}
> +
>  	ret = pc_action_query_task_state(pc);
>  	if (ret)
>  		return ret;
> @@ -707,17 +729,26 @@ int xe_guc_pc_get_max_freq(struct xe_guc_pc *pc, u32 *freq)
>  
>  static int xe_guc_pc_set_max_freq_locked(struct xe_guc_pc *pc, u32 freq)
>  {
> -	int ret;
> -
>  	lockdep_assert_held(&pc->freq_lock);
>  
>  	/* Might be in the middle of a gt reset */
>  	if (!pc->freq_ready)
>  		return -EAGAIN;
>  
> -	ret = pc_set_max_freq(pc, freq);
> -	if (ret)
> -		return ret;
> +	/*
> +	 * While the Wa_22019338487 cap is active, defer applying the new max
> +	 * to GuC; xe_guc_pc_restore_stashed_freq() will apply it once the
> +	 * cap is lifted.
> +	 */
> +	if (pc->mert_freq_cap_active) {
> +		if (!pc_freq_in_range(pc, freq))
> +			return -EINVAL;
> +	} else {
> +		int ret = pc_set_max_freq(pc, freq);
> +
> +		if (ret)
> +			return ret;
> +	}
>  
>  	pc->user_requested_max = freq;
>  
> @@ -1094,11 +1125,14 @@ static int pc_set_mert_freq_cap(struct xe_guc_pc *pc)
>  	if (!ret)
>  		ret = pc_set_max_freq(pc, min(pc->rp0_freq, pc_max_freq_cap(pc)));
>  
> +	if (!ret)
> +		pc->mert_freq_cap_active = true;
> +
>  	return ret;
>  }
>  
>  /**
> - * xe_guc_pc_restore_stashed_freq - Set min/max back to stashed values
> + * xe_guc_pc_restore_stashed_freq - Set min/max back to stashed/user requested values
>   * @pc: The GuC PC
>   *
>   * Returns: 0 on success,
> @@ -1112,9 +1146,20 @@ int xe_guc_pc_restore_stashed_freq(struct xe_guc_pc *pc)
>  		return 0;
>  
>  	mutex_lock(&pc->freq_lock);
> -	ret = pc_set_max_freq(pc, pc->stashed_max_freq);
> +
> +	/* Restore not needed any more */
> +	if (!pc->freq_ready || !pc->mert_freq_cap_active)
> +		goto done;
> +
> +	/* Apply any user min/max request made while the cap was active, else the stash. */
> +	ret = pc_set_max_freq(pc, pc->user_requested_max ?: pc->stashed_max_freq);
> +
>  	if (!ret)
> -		ret = pc_set_min_freq(pc, pc->stashed_min_freq);
> +		ret = pc_set_min_freq(pc, pc->user_requested_min ?: pc->stashed_min_freq);
> +	if (!ret)
> +		pc->mert_freq_cap_active = false;
> +
> +done:
>  	mutex_unlock(&pc->freq_lock);
>  
>  	return ret;
> @@ -1345,6 +1390,8 @@ void xe_guc_pc_stop(struct xe_guc_pc *pc)
>  		return;
>  
>  	mutex_lock(&pc->freq_lock);
> +	/* GT reset could occur while mert cap is active */
> +	pc->mert_freq_cap_active = false;
>  	pc->freq_ready = false;
>  	mutex_unlock(&pc->freq_lock);
>  }
> diff --git a/drivers/gpu/drm/xe/xe_guc_pc_types.h b/drivers/gpu/drm/xe/xe_guc_pc_types.h
> index 711bbcdcb0d3..9a6ea2904e33 100644
> --- a/drivers/gpu/drm/xe/xe_guc_pc_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_pc_types.h
> @@ -35,6 +35,8 @@ struct xe_guc_pc {
>  	bool freq_ready;
>  	/** @power_profile: Base or power_saving profile */
>  	u32 power_profile;
> +	/** @mert_freq_cap_active: Wa_22019338487 min/max cap is currently in force */
> +	bool mert_freq_cap_active;
>  };
>  
>  #endif	/* _XE_GUC_PC_TYPES_H_ */
> -- 
> 2.53.0
> 
