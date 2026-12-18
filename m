Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC93606A32F
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 10:55:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E4bPm0fr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5006A113591;
	Fri, 18 Dec 2026 10:55:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 197D6113591;
 Fri, 18 Dec 2026 10:55:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797591322; x=1829127322;
 h=date:from:to:cc:subject:message-id:reply-to:references:
 in-reply-to:mime-version;
 bh=4wgm2mOKstt+2to8EJkdYBLNmb+UV+nU30CQ00tsWOQ=;
 b=E4bPm0frxM44p3I5XrGeTI4eIuyRnCCRUloL0Yg6a61n2N52p6iV7MsZ
 FpfsNHi1j8vALhDFegPeeKyrFvPZFjgOcAPr8kuxNq2qxpMsVV0cAJ3E0
 ktrW5jSLXaaz4f17dnDq9KNkvu+gJt1mq+ZnEbbySl6kfw9MbeN/tlo5n
 R6eOQcb006fo33R3YmFBgTcEeidABTzo/ZkVge6bSh1aSNCs2zL844qNA
 oTar+vX8qOcKJnGP4BsBSNO2f1BVzuVg9Y9QwWzj6QMO7wwUTbfyt69VS
 Dd4sgBYPDpzIydcij/4rLZeabS0G/n8zmdIY4Ifc/vkXqsdrKZMZ/GM+l w==;
X-CSE-ConnectionGUID: Ff14tLtIQjGVSrMzaFmV6A==
X-CSE-MsgGUID: Jjom/2SMTTeO9d7Sk50hng==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6664500"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6664500"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:55:21 -0800
X-CSE-ConnectionGUID: 0Mx/RGZkSdS0AfC1FZP1QA==
X-CSE-MsgGUID: U3uPiKweTi2027NymUS3Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17892480"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 02:55:21 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:55:19 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 02:55:19 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.37) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 02:55:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DIy5hiKaSv3GVvTH9/kl/zLCGZbYyowrc/MpLAaGp06A1eGZBzVY7rfWoyVXqsLrAFlMne79bICwBHEpxhRbq5a95myMkxUWhsjbBaaL6NaTe2I+6rxkKQ37vhwv22rYPDKziROj9H9WBzSM9WytR9P7mWnS3mKSOWDi/4olMXCeVyfeg3nqT24lWi0UvbDLxX0R0ei2jE2rgp5MYfAOrJQLxpLooeaoaF4ose7AtJYl2N8QJkO2MQ5kmicS0dHOB3JkHbavRrGD+SNT0FzKW3riSUcIQwtmba/4qfBi5QZ85as8dXjKjvmKS1O+3WMAjhEeJE12jxNtM43sKKlyow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4wgm2mOKstt+2to8EJkdYBLNmb+UV+nU30CQ00tsWOQ=;
 b=YFHSd3CdIeQv1otncPFmqjO7HbGAfvURbKRGYpSnQ5KexSOimTuDyWf8SBVofoMa8D95GrwwM0JSZg8SYj8hz48K1O/OivshzakOV35+6+zzArQrYjf51BLOQG6sGLgXYWx1F8YNHSPg4BhIEX7jM6qhslckbjFucaSS096IGfy6+bIazaWAlKpVs0oHndaHXbza98ZsowbToJLMve3WXsieqB3R1Kt38ddSTWE4IQRMGNHGDos5Ptgs98ewwJZy7EIVvZJsFtxZwhSMkw9T4g4ndl5ZfkO4zOev0PGooseKxgKPdhwZi7VM/OyhPR9/2TiJ2CP2Lb1/dyryRUGmhg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6056.namprd11.prod.outlook.com (2603:10b6:510:1d4::20)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.17; Fri, 18 Dec
 2026 10:55:09 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%5]) with mapi id 15.21.0709.015; Fri, 18 Dec 2026
 10:55:09 +0000
Date: Fri, 18 Dec 2026 12:54:59 +0200
From: Imre Deak <imre.deak@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 04/13] drm/xe/display: Distinguish failed system
 suspend recovery
Message-ID: <ayURA9IJH9nBaIy1@ideak-desk.lan>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-5-imre.deak@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261207192418.1584765-5-imre.deak@intel.com>
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park, 6
 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
X-ClientProxiedBy: GV2PEPF00046826.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:400::32b) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6056:EE_
X-MS-Office365-Filtering-Correlation-Id: 7f820954-7f6c-4cf7-fa43-08df5cf56225
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|56012099006|11063799006|4143699003|261009223027099003|261009221227099003|6133799003|18002099003|22082099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021121427099003|261021123027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: H57OqpNgZ7Iuha4Z0ZYiT0vWyw/uJnKAwx4qZr2uJZL6CuS/aziC4cQGoVV0pLljdhLCUEzIfgd2QeoHRfK/KrDpdJcCdKRX4iYJQU6utNzDCTuEHKv1QajJCfeGbCfJLQ0eCOf0x3K40R+NkGQ5eA1KV5brUoUhOoSIVnXfMAopmJrBMIutlrmLQ8SKv6T24SO0ukmo4qqJw50PfL1MKkrmzN2uOhGjOmsBVsL921VjnWaT3mLE3EB2DTbo7FgOKJsMcUgaMsvW32etpyo6HjnPAoKqk3D50uLe74NfU7rYs/cDG4LENrJU5I12LmgRkd3Jea9m7RXQHAxmnErlJO9wUUHtuJmo+VP9dYh4hrqK++WRGRoGhqAzCeq8f2Hy/DoW7Z8LQwIbVWzTHrqc4h6DDzN/Ywqz5Kf+X3EHWE2aRGt+Rg/gfqjxM9PLELisuinjrmjFWAyFstLPeuqPP6AdlHr14r04m+BbnG4MF/fYiVsLucAyy+E1uebfP0BPlu4g5WCyxlHoApLng+HMnIkzYAiLOiZQkU/a8AjnMUu3VzyXl6KB9x74/GzInXQLpj3aPO25z4ZF3DEUx/tZ6Q2erJ7DGwPAyOmt2zikcYRAFJjt3aoDmR/qNnbFzhai6hw27fwhT2aI35gA29ExEjHlvkS1xnE+PZgYts2NZLs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(56012099006)(11063799006)(4143699003)(261009223027099003)(261009221227099003)(6133799003)(18002099003)(22082099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021121427099003)(261021123027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?auPKDnL2aBcm2Dpj5s2xjnGxVSq7QMZK6C8S9+3SikTpJiToGee1EN9KgrWu?=
 =?us-ascii?Q?deMyybQxP1Jj8/dv2jaDat7tGhql85v+ZSh7vKWscSUCKh3HUg8LXquQQpGb?=
 =?us-ascii?Q?MyiS2GhXCbaoMHn358hKjhPoxiNcikv5Bx/UZoISP/kmTpddgcJRXJ8G/1Ll?=
 =?us-ascii?Q?CuHeLXIWcOvZdFV4dF39n4cQATzzVrIdTai21u3ETR2tvump3tM+V/Z3cN5p?=
 =?us-ascii?Q?oaQjQIFlEetSyenGjgR6d7O9vD1Coh/JpZh+kDlXGwkBZ+KBYPcIAV622QqQ?=
 =?us-ascii?Q?xbkH386tub+1LTE3cAqcCD7aLIY1TcqThX+3T8gSD1tuKEtMSeFxE5Y6vHyh?=
 =?us-ascii?Q?ENcmgCDkaK3MWN1olXRoj07nhKgtDjYd/rjo9xR6VPjhp0qHu+c7YWgfd/kg?=
 =?us-ascii?Q?2q1JQkZV9wMI438gOCe1kLqU4m84wKpKClt3yuRNnJzBocHDz71WDl+GC51x?=
 =?us-ascii?Q?vJ6w7QzM0ndgS/f53lDmhueaKYhrZSdn1C5sWUNsMxO6CBdWRu9z6ykWOGuY?=
 =?us-ascii?Q?rSZ887DM/kTsneC/Z/pilbLI2MJ8rt72/LIc0LmMC7DElGoYnrLu5FkWlMqO?=
 =?us-ascii?Q?7Px1LhjZL/amPnhyNpggahYuUTuQ4EpFTmHDApOidH0XuXDBubNw5MdAXN6t?=
 =?us-ascii?Q?DmCKGr9MIHjIoJHx5s7kXtfLWCbu9WZ8Drr+orrg9pj2dUvNwMcoSfH9C15O?=
 =?us-ascii?Q?AGXZwQOI6HkKBJYUvFCzW5Zjxa3TC8SsrXnUU0Cl8iPgoJxEuUhJKirFqQvB?=
 =?us-ascii?Q?IiKFwcMli6Y2Wgc9+/NqOVjZgnzaalprc4F0/lFiLUNDksp2pDvgJ7zL12YL?=
 =?us-ascii?Q?IULsxZ/CODWXIt7A+GudHp1ED2fu+Ym0gjcds2fCQXCHf5zh2xIw3xNJidwY?=
 =?us-ascii?Q?X6jKHcuSlj9XjdEl4pH0aTqitbCfbw4FHTfe9wrcV66dCCa7FYBcWi1RL9vT?=
 =?us-ascii?Q?g6O0o5Lz3aVZPINHeaR5kByTxJdsgKR3FRf+Kp5Mk97iVZuBeGT4lc08q4/C?=
 =?us-ascii?Q?DKgdqMAtq/Ul4d0dRxkkOwIuhfmENZxfdWTYF4gd5Yrv8PhfkjUku+XpKvGF?=
 =?us-ascii?Q?kAplgVjwob8azXvSCNYl88E5LIZhyK0QwQn1TLTitknfKtR6KgmhefhyOThc?=
 =?us-ascii?Q?P7tHktgoHN5P7wXcQkeqNiY/tvv19TsQUElykXmM3AEgGPCcZrvuMsaz9Szl?=
 =?us-ascii?Q?I54I9zvdZtgZvRz8xbmcU7YJQmrU4HWYP9RU+foKSqgJCy7EHF+funM6b3eK?=
 =?us-ascii?Q?ReoiVrVWiwqEInGy1VPOZWO90JAQ4rQbvYoHXGRrNg7sJ2ljLtkQP+Vu53uE?=
 =?us-ascii?Q?L4i8B9SBVmB4O1Mp8Hmbx4EICiqushcNWlnhfEv3KUxPHHD4cHARXclXl1xH?=
 =?us-ascii?Q?CQtEZSiDNSj9Tpux4nFFkSiQJQt1ONDI9GHT2hsnhMKZHIJ6AeJ3rQqW+x9A?=
 =?us-ascii?Q?AQ2nm+UllSReTJNUfJrNEj6Ca5ljxxjkMNCe36cLmRY97+HI8zpShzNcgaaE?=
 =?us-ascii?Q?/m4jZSrlR9rIpZvs0dK0t4Wq0VD06asBo+77xnbNv0Vu8icvUChsGNXwEQlH?=
 =?us-ascii?Q?2Wf+al8rH3ahVfo1B/TWveGoziOE6czltC8l0j07lXHvGwcbxzksdvIXYlTv?=
 =?us-ascii?Q?nBfr0NWfJ+RBLEMdSg1/luPhSWOqwWG8oYqlpsV/gNVtzxJIa3ogTwpWZZxj?=
 =?us-ascii?Q?loS2RfCcoA5+GLxQqzw4IXX566JirAtu5B7Lt8fu7GHcQNIeGTXsoDZsrRV6?=
 =?us-ascii?Q?eq/oWsoUqA=3D=3D?=
X-Exchange-RoutingPolicyChecked: l10jrT9vXuV2X45iFarn7ilH4B7Qyb8xKAxyt7f+6CQ0zXUmhm/XfbVzxRoZvRlwAuEVoMBZHj02pq8ZtDMd1g7NT1TVMNYXxv++1Wh+LYJD++JEFuls9xjtPq6a9zMthmcshN6bN78HkGfQNd0tIl95I5bxDoTZCNkpgy3BjawwycOQDTn1cSUkdx+9Uf5hL/zRBIcSMXxFnZewOJh/YyeAWTMOi36wDfQRzq3oyDNSkNbLZYExJLIUdOL/uuNxIN/52QmUMXnIqPESukaLTj8RQ+9nydf0cp9G+uzHsAPZy9yPwPVyGZfy72LjzxOOry/v2qvGLvz9c5O3hpQvZA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7f820954-7f6c-4cf7-fa43-08df5cf56225
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 10:55:09.4738 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: X2fhIvqYMPcmf54AkjX6Mg4sns1zTAk2tRKid4llb0utF0Sv6CwmlaGOeji+xbKOpY7MknAqvu4Lfm/SZ/JxXw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6056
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
Reply-To: imre.deak@intel.com
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Rodrigo,

On Mon, Dec 07, 2026 at 09:24:06PM +0200, Imre Deak wrote:
> A suspend failure before xe_irq_suspend() resumes display while its HPD
> interrupts are still enabled. Pass that condition to the display resume
> path so a later DDI-pool change can preserve its cached assignments and
> HPD source tables on recovery.
> 
> Normal system resume continues after interrupt reset/postinstall, with HPD
> masked until display initialization completes. Document replacing this
> distinction with display-only interrupt shutdown/reinitialization once
> those hooks are available.
> 
> Signed-off-by: Imre Deak <imre.deak@intel.com>

could you ack merging this patch via intel-drm-next?

Thanks,
Imre

> ---
>  drivers/gpu/drm/xe/display/xe_display.c | 7 ++++++-
>  drivers/gpu/drm/xe/display/xe_display.h | 4 ++--
>  drivers/gpu/drm/xe/xe_device.c          | 4 ++--
>  3 files changed, 10 insertions(+), 5 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/display/xe_display.c b/drivers/gpu/drm/xe/display/xe_display.c
> index 6a179d0683e50..0f35105b7d29c 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.c
> +++ b/drivers/gpu/drm/xe/display/xe_display.c
> @@ -283,7 +283,12 @@ void xe_display_pm_resume_early(struct xe_device *xe)
>  	intel_display_driver_pm_resume_early(display);
>  }
>  
> -void xe_display_pm_resume(struct xe_device *xe)
> +/*
> + * FIXME: Disable display-only interrupts at the end of xe_display_pm_suspend()
> + * and reinitialize them here, including failed-suspend recovery. That would
> + * remove the need to distinguish recovery without an interrupt reset.
> + */
> +void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed)
>  {
>  	struct intel_display *display = xe->display;
>  
> diff --git a/drivers/gpu/drm/xe/display/xe_display.h b/drivers/gpu/drm/xe/display/xe_display.h
> index 6c580d9593b03..79f94be0cfb65 100644
> --- a/drivers/gpu/drm/xe/display/xe_display.h
> +++ b/drivers/gpu/drm/xe/display/xe_display.h
> @@ -41,7 +41,7 @@ void xe_display_irq_postinstall(struct xe_device *xe);
>  void xe_display_pm_suspend(struct xe_device *xe);
>  void xe_display_pm_suspend_late(struct xe_device *xe);
>  void xe_display_pm_resume_early(struct xe_device *xe);
> -void xe_display_pm_resume(struct xe_device *xe);
> +void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed);
>  void xe_display_pm_runtime_suspend(struct xe_device *xe);
>  void xe_display_pm_runtime_suspend_late(struct xe_device *xe);
>  void xe_display_pm_runtime_resume_early(struct xe_device *xe);
> @@ -80,7 +80,7 @@ static inline void xe_display_irq_postinstall(struct xe_device *xe) {}
>  static inline void xe_display_pm_suspend(struct xe_device *xe) {}
>  static inline void xe_display_pm_suspend_late(struct xe_device *xe) {}
>  static inline void xe_display_pm_resume_early(struct xe_device *xe) {}
> -static inline void xe_display_pm_resume(struct xe_device *xe) {}
> +static inline void xe_display_pm_resume(struct xe_device *xe, bool suspend_failed) {}
>  static inline void xe_display_pm_runtime_suspend(struct xe_device *xe) {}
>  static inline void xe_display_pm_runtime_suspend_late(struct xe_device *xe) {}
>  static inline void xe_display_pm_runtime_resume_early(struct xe_device *xe) {}
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index d1a6ed2d1500c..195c3fbdf990f 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -1480,7 +1480,7 @@ int xe_device_suspend(struct xe_device *xe, bool hibernate, bool flr)
>  	return 0;
>  
>  err_display:
> -	xe_display_pm_resume(xe);
> +	xe_display_pm_resume(xe, true);
>  	xe_pxp_pm_resume(xe->pxp);
>  	xe_hwmon_suspend_abort(xe);
>  	return err;
> @@ -1563,7 +1563,7 @@ int xe_device_resume(struct xe_device *xe, bool flr)
>  		 * Try to bring up display before bailing from GT resume failure,
>  		 * so we don't leave the user clueless with a blank screen.
>  		 */
> -		xe_display_pm_resume(xe);
> +		xe_display_pm_resume(xe, false);
>  		if (err)
>  			return err;
>  
> -- 
> 2.49.1
> 
