Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1228606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 23:20:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DZrkje/U
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7ADA010E42D;
	Mon, 21 Dec 2026 23:20:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1045B10E42D
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 23:20:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797895248; x=1829431248;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=SyNyIHjamnKLRLg57+x+DXdcQMfgaFi5ndrRnYSKEJk=;
 b=DZrkje/ULDjkgPN8xlffjdiifMKOMUSxAiLdHqqhfbySap7zZXCBEGXV
 lXSL6i3IyKGqFbMmwokO/4WTf8cvuH1xS/W6vNBdrxeFMfQXfr2sBT+XT
 9PMtlICp46dzoeDCL7A51NH9WZxmf6ls2SWTrowK5RFOuuJLK6p2stcoD
 ymS5IosIFbt+qFbiL67iX5OFyHAOa7ox/OP+cfVSey9Gxb0fzl5M6pwZT
 J3bqT3cRv/mNB8Yu9+mjFJ9a6z91RlfY0VZDPtfePWP6N/0zLna8SdnFo
 C5cjFAZCyJnoO3MvQnDv56WAtIOaelG/Uy11qm+zGbS+16sNFzeYljuLK w==;
X-CSE-ConnectionGUID: tXxKfCuKTNyTLjuMfr7L7g==
X-CSE-MsgGUID: NtGWM96HTNWWMzjDZMh8MA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7005132"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7005132"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 15:20:47 -0800
X-CSE-ConnectionGUID: awMHSFI1QCyPKS4X8PVeeQ==
X-CSE-MsgGUID: Fov6MjE0SJ6dKLYCET2s6g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="19430260"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 15:20:47 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:20:47 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 15:20:47 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.7) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:20:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ft5jcec4PdjbitCSCSEeXQB94mdBnYyF3GzLxdXjrpKoWAX+Xzs1vwxuURR3MHa8R+wbJ72GFkCfxTmt4heReMOkFd8nxmCgrPBwxbwMeJi37cNiLeQUhy0riRTZhRnbIc0j4f1AxLwa/SrOHitiBhzvDDJS0yj9S2qyeVV8Vm46PTGrOptQ8mDH57UzIE9z4Do5/j23SzF9RNYVhrNHT38eFzg1DkcxZ/gcMrMv63dOkppWZKlozYAR75Y7xwSNS35X3FipvT1wn4MpMImookYeq0ed0JrBISfyhZFKube07zWk3BlZH71JEpWkWGD0RkH4Pae9oynFrg1sTv3Qzw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=SyNyIHjamnKLRLg57+x+DXdcQMfgaFi5ndrRnYSKEJk=;
 b=edg0nAD2s6okOXGOHVVZLAcE1DmZgbJmtWxoBO+JwN5ltNRho+vDB8AXUOfvIuxDy81VEqhEITBc9SJsv0GHe8cFFCvd+avAZXYv1IVNapdkiKJG2qNj6pK0AZ+ZYBQnCya0/3tsC6IbhGmrw+cikp7EoybHT3sWOyyoFSUkftP2RHNsBv2UutFSbUpVpOojez00wGkZAriSyjoDHnTK5ZipbS0d27aenBk7Edv/cuEckxgutjit8l9LRMWmrhcARAcfbrWx4E/MAqW0Rq0h0MgelQQ87gWX/7eyfJ7GrEPiWOG+RoL1ItpdhoAQnSEwjA9pjLGr+XsUer4veh07kQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS3PR11MB746707.namprd11.prod.outlook.com (2603:10b6:8:43a::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:20:40 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:20:40 +0000
Date: Mon, 21 Dec 2026 15:20:38 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Varun Gupta <varun.gupta@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Himal Prasad Ghimiray
 <himal.prasad.ghimiray@intel.com>
Subject: Re: [PATCH] drm/xe/svm: Skip teardown on xe_pagemap_create() failure
Message-ID: <aym0RpZtuKUpVPzS@gsse-cloud1.jf.intel.com>
References: <20261218065703.2032822-2-varun.gupta@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261218065703.2032822-2-varun.gupta@intel.com>
X-ClientProxiedBy: SJ0PR13CA0165.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::20) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS3PR11MB746707:EE_
X-MS-Office365-Filtering-Correlation-Id: 780e70d7-3208-4c61-4cc6-08df5fb9073d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|5023799004|6133799003|18002099003|22082099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: guED6utW2iZw+p4RgLwojb/PzO8qWY4UEtGa4dVRLE/MH5NixOdThKhXjWPnVZWdnmvawZHc2PjdwNE81gTrBbk8BSSiaMVLNN/FE5Y9jhhmExk9INxRng6BkV1/aeN4eQ6AVFqVcC/RSAqqK0z1hDXWeblMvGKVpq3329zu0/hdF4s9v7OPsq5X+4ccIRKEjrZz9HACn4xAaGcjmR+xnjKCPxfEsDJIWMAtEtRmCTlmCGpIULwI6N7WgHCPz+YnABdgDZ1ZCkQqMbkL5+OZwPnM0UQo2ADDoFWXUd1tDKiOLpntTudEL198vT0eYRoaMfR1jwQ9Fgk8T89eOdWyAYjXan8wylocmMFS46869mRwGenu9dH9tM4efyn5g1PVM1ksC+8QhKG69kybgMCun3sIXkBU4MJHBt51EKtfOXTHDPWMn91WYyBNeK6nurz8m8/WZAV61yJL2Zi6nPxbaLiY2K6gmt5MK9wtceZKQgh2wEGuCH81ulMBgtgQRKdujbUS6lMRnDQzwnYpHu5TYQ0Gjo+YrspcwR5ndoR1FFirgnZWuQLKIFjut6PzvBPbnWaC0EWAcjMX1nBElnL7pEAhAiW1OwNMt9B7FEjlPq5xpOAsJS8hReBuhrJAJCEAdS1kLqt1qSl7W8lZR0U4N+ZDIhHD/t9o9xjq7Fh+zuQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(5023799004)(6133799003)(18002099003)(22082099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?yFhJmKjn4fkaszL7yVcUvy6qQ46ptcHnW8/xLWfZhcK9ad+ka+mdbuQGOL8/?=
 =?us-ascii?Q?WKAkL/aI6xA+ebwzkVkJXcsMoOBLeYqnM1Xv7OS6ySV/7gMGdx1L56sbHwsa?=
 =?us-ascii?Q?eRNscYFVMIhpbrc0bS/qfuwTaw18xBDLnT0k3fTg9IEVudDWO69W1yNvIHv5?=
 =?us-ascii?Q?i09lqTlLyR9u07Wn/8hd130W9ZWq+dq2BEaAH1k2Y9qCDWaZ2NrMinc/MK/V?=
 =?us-ascii?Q?B4OH8pBUrfFDtakMEjqjQbdBkir1CGRkW0OhsP8XydD/1ExlYjOEfFwW1hDU?=
 =?us-ascii?Q?zdF3W8WJu5EwKJ+ADZtp/j2BuSqCFjzIQEp3neRNg5t6ebP9n1DJQLKc/A7t?=
 =?us-ascii?Q?IIH9T28bx/NNVUmGJKqsmoJMqV9rh/oLBagM0JuB5tkp2DuJJGPNGDuc0zjq?=
 =?us-ascii?Q?6nfCRsiBfGzrCbP8NdvxnkgSUya/phhTKnzmOcq16cdi0elXvOOCwIcJXG6Y?=
 =?us-ascii?Q?+H090r8+xGXCtJm8LwlwdoNEnkJY7t98z9CMDkiWjIq4hX+vFKndUcwjMiKh?=
 =?us-ascii?Q?ZAAU/pEqjUOXT1NVh63ju5sAnFHTeAWaFlDIG6BEUhWj/AyzXg9WzL1FF+PD?=
 =?us-ascii?Q?fREoHNmwyv3WjRAz6Aa+qmi2EimzM1jWcJj8xc8C5kNZz7KNSdWDMsxne2+X?=
 =?us-ascii?Q?Kxk6gUzF1gbb75IWgPOgGtHtTsE+5MNIcfi+x5If+lyh5mnxPcR88DGzTcWb?=
 =?us-ascii?Q?gpk/MHXxRT2f7+7TRFMoCdlBnHfCQ6/gvZPs4zRUE3P2dbo1tr6k+iipgjSv?=
 =?us-ascii?Q?i2sdIaZX/RD637jE8/zM1YCPPbDXPxhlHUXZ1LvUhg7XPmqBKCUcj81a+qr5?=
 =?us-ascii?Q?kiHOArjr8KCs7TxXkEfviUauleTZcxWZSfsZGhLoUBFQ2e9N2auPTXv8SYsK?=
 =?us-ascii?Q?cniVKz5VPJAVPNNpVy6nLB5QBpfpWVlBSVbcblRIKysyPz0a2zWPekS6Tl59?=
 =?us-ascii?Q?Jpw4Ii7cC332DLoPwSKXushmeoZG74T4dtT+4pT+SMrpJFcVRbmhuLVdtpZf?=
 =?us-ascii?Q?mmi/CWWa1SKjnKwY/CwVmhokTMnMV3G38jU3kX+nU7GgInZug1lJkgcENV9t?=
 =?us-ascii?Q?4UfDNpL3whMpPkPDta3QoRO8hkEl/ER6AGr4fUC25O+NG+JU/+DT8jCn/0PX?=
 =?us-ascii?Q?lLsFYAcpwJgdf72YIi2ieEbsbFCaSRQHK52XUdT4M9M7V9y+5w8Z/i44AF8m?=
 =?us-ascii?Q?5mrAOyRCSDAdo0KwSpfO5js35dtE1DLXdMbgj3+GCwW6jpe6eFJ4Fhvq3aQ7?=
 =?us-ascii?Q?SPfqP4BP4BxXeJz4G4IGG0HgKGuNcfGLkBTESD6pHA/4ydEwUcwoI33N6btH?=
 =?us-ascii?Q?EmPtTRrobTTQEc5CivLDZDrbHZZKe57mArCXrqTC8384600QOr29n7A+eZ67?=
 =?us-ascii?Q?YSzXWXgARo1004I2JveOQEeSpq2r7C900bYMkwc9mPJYYMZgTxSxplfizdY/?=
 =?us-ascii?Q?Kg+Hqs88xqumPxJiPr9rPX4/GYXfbc/LQni5+w7nFrdyto9Ab1lwqXrtIKes?=
 =?us-ascii?Q?tyOnRdrijCs61U1eRJGM7Wth1KAKinlpq3BrqP5KjnvsIptVqkXK841w08DU?=
 =?us-ascii?Q?mZe2gI16tl+tZErpXGqwf0S6O9PyIDNgoIaVDsueAJ5fQRXR1DW+0Yuwz5rL?=
 =?us-ascii?Q?w3WvExCTvqQ2xBYpH4NmQl2Vb3RY8Jf3HjdpUzD/FpZrS174Y38oXR/24Tqg?=
 =?us-ascii?Q?q2FKBN1KxFnytP3R26Y1Pp7HhvIOefJ2YHG2vw7X9ofJlzBFF7HhRp1LlKzA?=
 =?us-ascii?Q?aN58skCq21zziEoHRjUA4viNvZOlnXk=3D?=
X-Exchange-RoutingPolicyChecked: Q0Kqa9Ii3T9ips/KGRinmFJv3iyC42PHLKHUNcLBj6czWsbNUIx10IQwESe2U9sv2XXQ6w4Cj5V1iZkyfVjdKuGC/Ar2sAuxyX5Ae4y17zITk489jXOzAyW9T/bQTe9DdJaaFJ/ixoQ1A5nVvQleKZGZUZNunUciF3ylf4dVL4B3dDGnc1JgDNuGtv7io9TR8p3wMPej7aNohw/ZExFq6xhpnJopSNpof8mqHcjTyzoDJCgweu1d+u6FCuotOVy4RkfU5b3eV+BNqrJWm7o5t/YWnShC5p9uxDsDIfac8LhvC69fQc13CX1fZYHQH6zF3s6okN96ur5MnG63ZZQBSQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 780e70d7-3208-4c61-4cc6-08df5fb9073d
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:20:40.6878 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TW/61lz+dPbjb7b58cfFy9s4QA/98/OQnuWztHZ+4jjv09Y2RWcnSThlWGa2f6BnCFh6E8BIZl1rVScyZpAEcg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS3PR11MB746707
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 18, 2026 at 12:27:03PM +0530, Varun Gupta wrote:
> When xe_pagemap_create() fails after drm_pagemap_init(), drm_pagemap_put()
> invokes xe_pagemap_destroy_work() and attempts to unmap pages, release
> the memory region, and release the owner even though they were already
> cleaned up or never acquired, triggering devres warnings.
> 
> Return early after kfree(xpagemap) when xpagemap->hpa_base is unset.
> 
> Fixes: 8a52f4d9b1ef ("drm/xe: Use the drm_pagemap cache and shrinker")
> Cc: <stable@vger.kernel.org>
> Signed-off-by: Varun Gupta <varun.gupta@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_svm.c | 6 ++++++
>  1 file changed, 6 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> index bc6902b5bf57..bd4a55f40780 100644
> --- a/drivers/gpu/drm/xe/xe_svm.c
> +++ b/drivers/gpu/drm/xe/xe_svm.c
> @@ -1896,6 +1896,12 @@ static void xe_pagemap_destroy_work(struct work_struct *work)
>  	struct drm_device *drm = xpagemap->dpagemap.drm;
>  	int idx;
>  
> +	/* Skip teardown if xe_pagemap_create() failed before setting hpa_base */
> +	if (!xpagemap->hpa_base) {
> +		kfree(xpagemap);
> +		return;
> +	}
> +

I don't particularly like the special casing here but I can't think of a
better way to do this.

So...
Reviewed-by: Matthew Brost <matthew.brost@intel.com> 

>  	/*
>  	 * Only unmap / release if devm_ release hasn't run yet.
>  	 * Otherwise the devm_ callbacks have already released, or
> -- 
> 2.43.0
> 
