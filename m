Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5E5E606A31A
	for <intel-xe@archiver.kernel.org>; Wed, 23 Dec 2026 01:03:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=beDkGnaB
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 88FED10E6C9;
	Wed, 23 Dec 2026 01:02:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 96F8F10E6C9
 for <intel-xe@lists.freedesktop.org>; Wed, 23 Dec 2026 01:02:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797987773; x=1829523773;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=JYpSGbfgqlfMNYAPsH32MSza9spfRd52kF332mrSt1Y=;
 b=beDkGnaBGxmEseuOwe3zFCdzIntvrtFYTTJkwWur0U+54o9TfLEg3Q/E
 XPqSsPmViIdw6+kEpm6ThNLAzyg25p5gKuB121nuB75PaKaDk/WeZf72r
 v91sLdGg70G/kOUdhT/tGlMV+o7SdTR+P8auSLBAHIpvZzO7BlvP7GkUd
 eHZ3f58M6p4N/v7AG/Lqav3NMLK8VL9ZfWKATn1zmfVW/gXnuP4TelMDV
 6nclJbuBvvfbhVAV96/QZT08KRp46ra/H1KnCkUCPjpIrp6Pv0Si1GzU3
 l95CQzZi9Xq+67+kFg3PLYE6Eo6cHpMUHsOXv513JyrvtKkd2G2ryl9rE w==;
X-CSE-ConnectionGUID: DNFVgrR9SYmdpkWOkvk8BA==
X-CSE-MsgGUID: BeNvuEfDSACxwjeJC5RZ9Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12004"; a="6962721"
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; 
   d="scan'208";a="6962721"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 17:02:53 -0800
X-CSE-ConnectionGUID: wPX1ZBIgSOCLkS+BAFNgTQ==
X-CSE-MsgGUID: rPGPP2CLSv6bKuGBfSLfAQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,121,1794902400"; d="scan'208";a="10748713"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 17:02:53 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 17:02:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 17:02:52 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.46) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 17:02:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pDlwcmWbkAfIQk0kQGm2r71VEmcfy18/FqkEhUQykvlSbhmoAFOvZa3alGVqRNQsQkExIYgJHEa2shaT2JAq/wCG3bAASQefFx7cWr4IAz7PkYRaxlSYI3uAbNd7PEs+DNeMAQnEBjhM/GA6faksb0xtn6vggnqCQ472Ub6yQ5BCcsvyh0HESCXzizGFhELo1Bjg+R1nXCvlJch6Pmxpn8KkuGdxGKNTdDdEzyTD43N5Gs013fbcdU0YWTpYREfihdH75ZoRtIsnw+XY7L5DRCwX8C4qUTMonveG8o50Ty2agTmX+SZ1ZhOfKL219JNXeNmcvqsBNVHmTc2sYedE9w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JYpSGbfgqlfMNYAPsH32MSza9spfRd52kF332mrSt1Y=;
 b=LWKt90I9GI1U1PXnEogvZ7Q8ZtdC/VGEcAVTgwJmK73wQAyWML9xLEXg9yNMdoADkuEOR41yNNOzN2EWpL6FlZwIpKkMGk65jigp6xugmyh0LOR+x4AeNQxlBfSY3fU/iG3FSK11j7RJZUUdzG4fdstgx2g3ashgEH56M25weNHRILhRbKgg8EJDmpzzDK5YMt3BlCwTx/adu0nzv0t1mojBXpWvIcfO8uuv4+Pq1NWcaFgOdFmOBLbm3OnB25t+eKriNg7c1whdZyIMls1KMtKi23YTFi8s2R2uDBunBJrEUouLMGXNwlyT3r07ulea+gFDHDkXYGYb2Ji5DLo0DA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS4PR11MB126895.namprd11.prod.outlook.com (2603:10b6:8:50d::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Wed, 23 Dec
 2026 01:02:48 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0755.012; Wed, 23 Dec 2026
 01:02:48 +0000
Date: Tue, 22 Dec 2026 17:02:46 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: Varun Gupta <varun.gupta@intel.com>, <intel-xe@lists.freedesktop.org>,
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH] drm/xe/svm: Skip teardown on xe_pagemap_create() failure
Message-ID: <aysdthvtA41EJPx6@gsse-cloud1.jf.intel.com>
References: <20261218065703.2032822-2-varun.gupta@intel.com>
 <aym0RpZtuKUpVPzS@gsse-cloud1.jf.intel.com>
 <6e7e9e18-b8d6-4979-b2fd-172bae4dc6e0@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <6e7e9e18-b8d6-4979-b2fd-172bae4dc6e0@intel.com>
X-ClientProxiedBy: MW3PR05CA0004.namprd05.prod.outlook.com
 (2603:10b6:303:2b::9) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS4PR11MB126895:EE_
X-MS-Office365-Filtering-Correlation-Id: 9b7f3096-a954-46fa-d70c-08df609075f5
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|18002099003|22082099003|10067099003|261026140227099003|261021121427099003|261022105027099003|261102123227099003|261009223027099003|261022075727099003|261028144727099003|261026121527099003|6133799003|11063799006|56012099006|4143699003|5023799004;
X-Microsoft-Antispam-Message-Info: dqPwx7Lx9ATebstN4VbvDuED6MMV/9r6GX0fsZw2oaAsyKdbdIeb1s88lTLO9wXRtISOzS+Jkkh0G2yuG+uICknwXUvpxUa+0MOC7Nr+FXQdN5LpZZZa0WPBDXSIOT8B9bsGcWJom8/yaIRRcrlZZjcmjJS305Fr1O4jlzBSEMxzMesrPSKFTqcj0tihRHT3aCY2+Yt01xeOwir0CGPJIZfkJ+kT5oxIOgJP480F9zm/zb7yscmUhLV4AHxXN4t4psmcm5luKcTYDpDej50F8Bnw4KoDGa6pPSDyWLUkcMxZgKOt/ogDmB+Nvk3Te7KhqcJ0DRGsGLyjAX2/D8cZQfTMcku9hOmJaDREDGVf+1wdUBUffzDBnS9Lf4yX8v116KXI3oaCWJ+u7+YePpk7emYBZE/5wcceYC+mN31xtYVuh0WSk2tifuqaxivzwg/+VvcAPdYlJJSAM9qiAee+Jy8WteSRLn4Z7HK4PQSEa8oPucPSZlPNIdE/Ttoh/i7I6xnI0zzr8dM1IMFs4FRwthSBqAKEnL5kDur6nEvfVpGviE/svQ5+kwv5+u3YWNS38Cdid/AgfwLo/XqebahayvMPlp+eJM6/ZdCqkBcgN6IXt72dd7jwAIGnwvf1zW3oPIWATPsU03v0z+lkb9nbjmv5WiwYcjfDwDvf/Hj2ftY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(18002099003)(22082099003)(10067099003)(261026140227099003)(261021121427099003)(261022105027099003)(261102123227099003)(261009223027099003)(261022075727099003)(261028144727099003)(261026121527099003)(6133799003)(11063799006)(56012099006)(4143699003)(5023799004);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?dLI3LFmiAkSUDA0YGXfDft1OBwYPUprAWTPKQIFcLWjJO+/b+5Cg/VKQ+S3b?=
 =?us-ascii?Q?zlDTvAzE0FoHlInMRkyVOCRCADpCzC+2iRqQKGmUMWfBPRsuyC/jODSE0TEH?=
 =?us-ascii?Q?lJCsjfArHfsOUT20/pynLkHDC+k6mCf90ezh47YKgr5URE1LRGng6ogIsuL1?=
 =?us-ascii?Q?lQbqKgqah0iG31bBnnIi+ta0/Vz5ZZQ8uQPAsGm+pRweMbo0sRuyYvhFOjTe?=
 =?us-ascii?Q?qG9udMZiD9lixN8p+Es4/l8obnZKqmRqpmPMOZKW+c9H0GgIKjVV+rM5XY1u?=
 =?us-ascii?Q?3jvCONQAeQAgKLlvE3kh18RE2eq26g2dVhqjE2g7C5/2CT5CxQO+u0M+nLvT?=
 =?us-ascii?Q?qqK8p7zzZVMhe+1qICZao/PbDZYXXJigzvfTHp7y5ZkgMT2NgACNhSOMMOfw?=
 =?us-ascii?Q?Lra6QBMPZNRYmLaYUmdXNcipCALv+3nC4gNyK6AeuVDQRuVa5dURw/C1wxYi?=
 =?us-ascii?Q?NC0tKKpsNZQoHIPnQ4+oxWZicFyTCbcs4ExP4GpxiuPUFKGNaA/D6lh1irKF?=
 =?us-ascii?Q?rG2s+tQbDJVPrO2k9T8Zy+tIdc/iin/mRgoyLDclTCpXFkpQpuKYKgS8b5EP?=
 =?us-ascii?Q?aEyaiIkFQa89SD5VpkOqFzPtk8jKdhWZrCChgS+aVaddhVeKtZauCNoAjisG?=
 =?us-ascii?Q?n6pwIWm8xrr8JYzCcb0rQI9GNE3CWuzzi7nHk5OovSOETdHlRG9C1Iz1vFqc?=
 =?us-ascii?Q?Ch1aLjLHaXXbmGyh8edP8pb86smpAa1UYhwkgWw7jD4moW+ZSsxgA+UWWPf8?=
 =?us-ascii?Q?HxRhxcT8nVBsaM2euJfzTM3uJt3rKog8OwycXl2sNu4C6gffiOP+uU1yZB9P?=
 =?us-ascii?Q?PtKXNMO23H7TcAFKrKQ2H3oB8k1hFrg3IVOydNtb462wikQr1ShWpoxWTDHH?=
 =?us-ascii?Q?Jt119YFs6s3F21vY4vQ2NP853gpKx927/Fb6zfSgIvf4OoQZLtyHXdw5qwkJ?=
 =?us-ascii?Q?ambNl56NtzNyiBw6ZDukg+7op3+wsHi9JL2Aoruba/1qpF9sptJHRiiQhr4O?=
 =?us-ascii?Q?Tmu8L4CGi63D9thenz/gA3Vbj2pxjIkZkzQx/pvBmZ0NR+tudnhvPlz4P9qB?=
 =?us-ascii?Q?qQ87j+Wyhksq1zYcQR/H7Wegj1BoKl2R4QuhVEbwo3kHVDNnC4J9NyfAiIKQ?=
 =?us-ascii?Q?Uvgz0WDvIFUfJu7Ka2JMwFgYlAuPptTOaG/83pU58YCMGkWBbwZHaSoNzSXm?=
 =?us-ascii?Q?wh78027kHPElrRw0JrHBi+lCg4ntZRJ5u/vZ6ML3uaVEIeUoTHckwij5Bq50?=
 =?us-ascii?Q?vLU6Z20lbiE+bx8pD4IeTfrVnvIJc4h+4xyhLp6KUjT5Cu5rwa6fzZBIU7xk?=
 =?us-ascii?Q?X85szn5L88HH6DVK1mIzOGkuxPvs9KRAxJfdO6aN/lnx70i3esrpI5gsyHPL?=
 =?us-ascii?Q?V7pXlr8RFJeKMLXB2lt1o1DvH0rksxPwZNFSXyzvWU2h9SDM0NIJJdlgYyiJ?=
 =?us-ascii?Q?UUb1p3Po4Or0vPRFjCaetRIRJDKxfWuQcUUcWbocpwVnTgqJXlmAgzNQY+2Q?=
 =?us-ascii?Q?ANl4xtMhG5zRJufPS/ej9N4TDadqKxhBODoT01+A+GRl83RhP0sNlZYduf5o?=
 =?us-ascii?Q?aVbIef4JulCUKKLUIVLANW3aUpsSaqr7bgykNzRf4w33utGeLsa7ByG7goqh?=
 =?us-ascii?Q?052wsYBQyVuv6pYD7qYfA2zJjzcBddGaIoDD/4RAIp4sEXobCpYLZlkrJi3V?=
 =?us-ascii?Q?9ZqDQAaeWLBMJHmOFjxMHAtCbTqPdKbF9XwLDhpuYum92zmYIR+mfY9L1x9c?=
 =?us-ascii?Q?MD9gf2ZXY/oQbvMccpuN6jR6VIDpx74=3D?=
X-Exchange-RoutingPolicyChecked: h+OlbRKu2OH4DwGWR4AsRSyOttH/uAVRYflguCkOj8Ai7w1gJkzWBsT9xuehq17flgebBFXPTnvaAVN1wYk7Q3l2thHtVOz2Qyy6xiHVbmW854xMFsRuK4Qe1ys4mRqPHOx+21vvqcjnz+TUzZaxIkDhkQe93iP5NS/4tUhyXCrS0UlS7Hy44DUINA3ScR5fpk/zoaK/OJkrMeY4u+EjEDkAqjFjsk1cbSItxwbYv7j2FklKJfpjKju+Ak5BDOSnRT5SG36hBGdhU57Wo4oOJcQMM2eMcE+yPnsBTJvysaW3UzSIAtT0XLB++kIGvnVjpgPmUXBqw2+caEeChjvcOA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9b7f3096-a954-46fa-d70c-08df609075f5
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 23 Dec 2026 01:02:48.3786 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cpFEVb6fGfzRqMuchE4cqv9Ry06W15iIOrid8zKSs2QWPiMNi362xLw5DPUDjLEmvlY5eJHNGhp0i2pAnj6SJQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PR11MB126895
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

On Tue, Dec 22, 2026 at 02:47:35PM +0530, Himal prasad Ghimiray wrote:
> 
> 
> On 22-12-2026 04:50, Matthew Brost wrote:
> > On Fri, Dec 18, 2026 at 12:27:03PM +0530, Varun Gupta wrote:
> >> When xe_pagemap_create() fails after drm_pagemap_init(), drm_pagemap_put()
> >> invokes xe_pagemap_destroy_work() and attempts to unmap pages, release
> >> the memory region, and release the owner even though they were already
> >> cleaned up or never acquired, triggering devres warnings.
> >>
> >> Return early after kfree(xpagemap) when xpagemap->hpa_base is unset.
> >>
> >> Fixes: 8a52f4d9b1ef ("drm/xe: Use the drm_pagemap cache and shrinker")
> >> Cc: <stable@vger.kernel.org>
> >> Signed-off-by: Varun Gupta <varun.gupta@intel.com>
> >> ---
> >>  drivers/gpu/drm/xe/xe_svm.c | 6 ++++++
> >>  1 file changed, 6 insertions(+)
> >>
> >> diff --git a/drivers/gpu/drm/xe/xe_svm.c b/drivers/gpu/drm/xe/xe_svm.c
> >> index bc6902b5bf57..bd4a55f40780 100644
> >> --- a/drivers/gpu/drm/xe/xe_svm.c
> >> +++ b/drivers/gpu/drm/xe/xe_svm.c
> >> @@ -1896,6 +1896,12 @@ static void xe_pagemap_destroy_work(struct work_struct *work)
> >>  	struct drm_device *drm = xpagemap->dpagemap.drm;
> >>  	int idx;
> >>  
> >> +	/* Skip teardown if xe_pagemap_create() failed before setting hpa_base */
> >> +	if (!xpagemap->hpa_base) {
> >> +		kfree(xpagemap);
> >> +		return;
> >> +	}
> >> +
> > I don't particularly like the special casing here but I can't think of a
> > better way to do this.
> 
> 
> Matt, how about moving drm_pagemap_init() to the end of
> xe_pagemap_create(), after devm_memremap_pages()? Then the error path
> can unwind with a plain goto ladder + kfree() and never call
> drm_pagemap_put(), so xe_pagemap_destroy_work() only ever sees fully
> constructed objects and needs no special casing.
> 
> One catch: xe_peer_to_dev() derefs dpagemap.drm, which is still NULL
> during drm_pagemap_acquire_owner(), so it would need to use
> xpagemap->vr->xe->drm.dev instead.
> 
> Does that look reasonable?
> 

+1. I think this would be better.

> Varun, if Matt agrees, could you rework it this way and send a v2?
>

Please follow Himal's suggestion here.

Matt

> Thanks,
> Himal
> 
> >
> > So...
> > Reviewed-by: Matthew Brost <matthew.brost@intel.com> 
> >
> >>  	/*
> >>  	 * Only unmap / release if devm_ release hasn't run yet.
> >>  	 * Otherwise the devm_ callbacks have already released, or
> >> -- 
> >> 2.43.0
> >>
> 
