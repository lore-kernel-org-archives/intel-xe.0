Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A355606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 18:58:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XiKzESik
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E3A6810EE8F;
	Fri, 11 Dec 2026 18:57:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E5D4010EA3B
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 18:57:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797015469; x=1828551469;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=DV1bts487Pm1xSihoR51QAjCtcZgA+bCdE5o122WyIU=;
 b=XiKzESikLZhPuansjRgOKzCos0CCdAYkZU9KYpru0T7Dgtd2zjgo8jMW
 vqffete1wXCpKM2toXuf/hzE0qJoqHlLVynM+eRzT1zxxN6k3FwB8NWom
 LUrVmlmjaHRSi/jse4plpWjy/AzX/0m36AmQYw2VGEn0RNTW4F0NQOxGs
 qW4ayMQhfsuolaeTZVLbQj5zsAzSaKvenxlQc78AMtmJDcENegd/tPvW/
 P+YgfTXoj07oqsvrbR/9v5yaiRMp7CijRiO35151S+xHlY2/4Oc20ICyK
 HcvwHmB7v+F89lNn+U9EGexgQwBLnmRo0KorvxsXce7gux7gBBZDK56DY g==;
X-CSE-ConnectionGUID: GZ1u81l7TqOUWfGtbc/AxQ==
X-CSE-MsgGUID: IcA+6edwRuSYruQFH8pLIA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5920457"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="5920457"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:57:49 -0800
X-CSE-ConnectionGUID: ng0Dq/l+RAO/eKAzc9QrCQ==
X-CSE-MsgGUID: nsTTfDMlQWO0w1Pn8Xsmow==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15717189"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 10:57:49 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 10:57:48 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 10:57:48 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.13) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 10:57:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LQ1eTt/dTmaX/RcEaFW3BgwNUodyp11jC6XiZb9fWa+/AYJ0GG441jASJvDOCZhcDLubtMehEQV/7nbBR1T+hzlexlf7IX308FYS2id6xmhMdTHfwxfEzN3+CeBNd+RCj7gfi8dCjNeeTxU/zTjV6timxJI2e0R9eos3D7iagscLaA12WDsjYDMrvCZhAVpjG7P3Py440VEHaEsKLDmYW9fX2DulB1Q1RKo/3r0NctNpytkTH7KgujCESYGLHaytdaYRx0zyhIrpQcwsvlnjsWCNkws7/F4ruF2v0ZbezVNyKZBDmiLDLpmIw13HptIpUwmhcbG9X0qlpuuWlwMWCg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DV1bts487Pm1xSihoR51QAjCtcZgA+bCdE5o122WyIU=;
 b=s6+tm0EzexrZ7RufdeYo16crbbGLiuuFB0a04Y1KNHoFFVqsGOYcGHSd0E/ns7p6CHRhspX+TvYJFK5INBsVJfbiSV2unRjnXDJKHB1RKDWIyN/9TwDbRszsci3cXPb+f+aDbm2OZzIICImqcVr+gIXV430kE9UZKtJr/sk/lCjAnSAFq8GpZdED2TRSjBhm/wjNeImgqtAaV61NLoFY1GbW6JEw4YLH3FD6K5ht0tOWiiBTB/RRV4ltQBvVdSfW5Po6pFG27JKPPwjAb8yfzRTE9mjT8xqB/davNIDBqxR2QJqGSQ8e2QxIk9dVDEp2LHMi782pgxrqqf6QBt8taQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB8185.namprd11.prod.outlook.com (2603:10b6:610:159::12)
 by CYYPR11MB8430.namprd11.prod.outlook.com (2603:10b6:930:c6::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 18:57:44 +0000
Received: from CH3PR11MB8185.namprd11.prod.outlook.com
 ([fe80::443e:8ff8:c5ac:1ac4]) by CH3PR11MB8185.namprd11.prod.outlook.com
 ([fe80::443e:8ff8:c5ac:1ac4%6]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 18:57:44 +0000
Date: Fri, 11 Dec 2026 10:57:42 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Enable read L3 caching for all engines
Message-ID: <20261211185742.GZ6134@mdroper-desk1>
References: <20261211084005.2115895-2-balasubramani.vivekanandan@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211084005.2115895-2-balasubramani.vivekanandan@intel.com>
X-ClientProxiedBy: SJ2PR07CA0009.namprd07.prod.outlook.com
 (2603:10b6:a03:505::6) To CH3PR11MB8185.namprd11.prod.outlook.com
 (2603:10b6:610:159::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB8185:EE_|CYYPR11MB8430:EE_
X-MS-Office365-Filtering-Correlation-Id: d455df18-e659-4929-5871-08df57b8a3b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|11063799006|261009223027099003|22082099003|56012099006|18002099003|261022075727099003|261102123227099003|261026140227099003|261021123027099003|261026121527099003|261022113327099003|261021121427099003|261028144727099003|261022105027099003|10067099003;
X-Microsoft-Antispam-Message-Info: /JvuFolAcrWgmv9NipX7topm1xNIJ58oVDjd+aZF/oZnZtSxfnE9qGcmSlFCGAMQej1gs5yPFazcyloUgilVPKNH2vS+XkIIIc9aU569mP5r3f0ljy3kaZKstVGcE97gwTMpGUeYFLglmuCQsZFA7jEJ+oeu4C3LspZK2yfv/hdwBppoaU4EdH/Nb+ViagroWu9SCe6/jSmM7Yqgf0WiMXfReBcqPPav+GN92JQVAg8sY+1vnPSvGFpseICSi42K56Wq0NVZNUO7SZY36gMANf/i4HhZbhg3fkppWCWfJ7j92nL3LNtddcPdFHm2LmH8uqEIJ978UKiI+gh5tdMWh5RcZ49jmG1u1I4vRTUbo8k7eBfU0bOQwjdxtjmkwjhm45ms/cA7w57tyHXh4pnhJpD2R27ltzKXKfgPA3+bYyn10BDjgKaO5ORcBJaJhr9HfwzClooznzVBpZv8tJmeq/2VwRumUpeTLyDJu5aK1DvYgsyXObY+7coRjF8vlsVRVNIgjq1WilqmwxCjgytPfl+rtBaUelKCjBpiyvAN6V4tuDV7QIdkALnu4+ef7Kn/EY81MfX2dbrzQGZNHuhy4Pm4heRoXmNysfkkAO1mCPazU3y2HG3zssfWPVitEwHCNeM349uEdfmR4l5QPS6dhtUl0PSyF0JUJV68b6xaGNc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB8185.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(11063799006)(261009223027099003)(22082099003)(56012099006)(18002099003)(261022075727099003)(261102123227099003)(261026140227099003)(261021123027099003)(261026121527099003)(261022113327099003)(261021121427099003)(261028144727099003)(261022105027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?tLrYZB5CQ3Qu0800+NQSECWC7ztmJI0CJv03TnzpZfIz8tm3GRzeSXdDcfAq?=
 =?us-ascii?Q?1ZDmfq5doGu//nDWFFwVEkG0P6KY7g5JpQWBOiK7Qm7OTrZQf2vJTZ6bGEoA?=
 =?us-ascii?Q?0UksxlyO+WOZwnxLjLJpAca4Mv32X/iCfxbxyZ24yGlITMoA/I1dy5MvsBck?=
 =?us-ascii?Q?h+uybX9tNmxfFRCbyn5qIFXlA9BYtHw+TYJowJKoa445mUeStnhaW9oH9ySn?=
 =?us-ascii?Q?SMJ2mI7ZMPqZJzkiVjJU1Z8f6wk6UnU6EvaqHEAh6UznrVXRoxsefmV5OdxO?=
 =?us-ascii?Q?UvKwwSdwmScJ+OchiMCkBJ6vkF2EVk5ddgQ8YH1YmUISV95SNFz5zbWix+gR?=
 =?us-ascii?Q?tnZdIcLPLLxZm0YH1swxNyLZhJlJyw3r9Le2eivm9OuybKkWV5PuQ6DvGXEn?=
 =?us-ascii?Q?VxaQCjzKAYk6e0n64aIuVKEuGrvyScy8VqSkT/7iTfT08x/ylz2QqYqPCZ1P?=
 =?us-ascii?Q?XFFYPHZ53eYYXNVUYdiUZVwoOveqRIyPy2s7rmFRSP4lxPhneL13lj71Di2e?=
 =?us-ascii?Q?SgLJolS8Ff9gzJ83goQWcCHvIPG+MQW86Xa5MEsGQn9pS5SCDEnZFZmHpacJ?=
 =?us-ascii?Q?mgXXzAlagK3/VJZ1n5MZmWO3+FTuA8EB2+1M/WWI+47fvps5JcTnR0FSCzJe?=
 =?us-ascii?Q?2UQ04AjcMAThZV5ADpltSxRxNZ4nDhJ3Aj4ASta3VlenNkL5/RTikWkisGl7?=
 =?us-ascii?Q?p9P7XRMxSUbG2kcKDo+V8tKBPMrKdOXTBgWqvWjIhj9LlKjnMR3Q+WPo2JfP?=
 =?us-ascii?Q?vxokpw4+v8QuKTc/py2CVkcFrldo2WGsjf6PqbXWk+uwhU8zX0vIhrPsuZGx?=
 =?us-ascii?Q?w6Qt4x4bux6614VdAB0yCr0muOd27c8CLivHJmtc9IYmz35b59JkykIJlj9s?=
 =?us-ascii?Q?/gFPB9udDSFo6pErD6qv0UAijo0e6HwHezxlFwj7iy+o7J5HGGHRjKR/1RNa?=
 =?us-ascii?Q?oVbmaWtKSLXmcu1apMzarUkYafwkcmKEvrnfclFev4BGrLAjjvqiux6K2/TA?=
 =?us-ascii?Q?BN1YE/wDl34jhqpjTTalFg28R1OZWY7eepbKCHQwYRheN3FZlfvM4sbFrLY5?=
 =?us-ascii?Q?+hPCXq5Hwwi7cwrKz2JhktzrRXQg/RPm01bSojVrceI5rq7Y+GmMfEvEKTNt?=
 =?us-ascii?Q?dS//CpEF7WzN9yfEH5pBg/m2EfCca4EF/rWi3gcXgZQoT6WKLjb5pFNS2AmZ?=
 =?us-ascii?Q?DOl8Ep1B0Ri7XL5P+yfPKFCHYxdQ6B0+RWItCyyyklOlR8yS0GcaH47rxBk4?=
 =?us-ascii?Q?HxKLOXouJil12jBKtZ2Dsb1dr0JvpZ1ZdYfxyXPtswlpkfGqWvXisyPoYZxX?=
 =?us-ascii?Q?rSDnBW3h9Y8GrlDwJ/6JLz/GC0IeY7kUAhHxPOfKaF5apnDXybuwnQY/Ng7N?=
 =?us-ascii?Q?CoLe9IGbPgMOIL6U3g1S/K1Pz+81uMhpa/HWoZ15zCWhXvDH18fQofBMxmEU?=
 =?us-ascii?Q?fPSl1wC6DbjU7rObS5piAYbs2gRH3aKD9A8ds/rRojqKpDejHE8de8KxEEI9?=
 =?us-ascii?Q?QYzi8ssQaigD8/0ICmMA8LVMJRq8Q1RhyECIPYwrIZaj69JYkQtArCeYRNmn?=
 =?us-ascii?Q?n57+7aoTk4TNjsS6C2FVRkS6gSVypKB6I4WPc9Hwjx3N3R+/tlaAHj7HAnZ8?=
 =?us-ascii?Q?dHmSC9B0sH5NQU2WIZ1ZeGVDigGm8NjmwAhVlzbhrdl2nWL7phOBUUdpXm1P?=
 =?us-ascii?Q?fesXSrPxeZ/c+itqT6gxyNPz6Gfy6vTIWqixGkpgfbs9a/yVKtM0q3kT5Azy?=
 =?us-ascii?Q?8zQjlbh3HfSNj7fLnyLyRp8q9GhOPvA=3D?=
X-Exchange-RoutingPolicyChecked: MaHGVl7xsQPu+M/UQ7/NeDyVipjPWnZsYuaF0sNJFb+AnvmoIR7c3qJd1hD5QiUQcPV4C7fCsVPZ+62VLoDWYltkubacmPUoAo5UvWhqoesZCrWLlRGDi9kEsL1KLNo1iJBgEmAXfKYROuiBZAkCdxMtmgjAq6EBDgOlCqWWR+sBS4jRQxgBYZbUZpLXVup/wt1snA1vescfICU1UzD8TrS5GM65ZUmzI/eXHHDiWMqbTJ8FrU5dfgiSISsWYOQ5i8yTC8W661sWCybSzLyA3p5+eEX/wDzaHWonpBFTUs0cl7Ekd9oavlr02orpZtxZVceF76x0qKj6GC5AQ5/I2w==
X-MS-Exchange-CrossTenant-Network-Message-Id: d455df18-e659-4929-5871-08df57b8a3b4
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8185.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 18:57:44.4599 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eINPCn/A/8gIBAakNq2LU0uE0PcQ+NpmkL1+MBHgeFhRoVTQFmenxm92O7MpAvo1uiwn/Fm1eRFOUvAHg8AJJXBRiPx+nDKGulC91vTiLJ0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8430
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

On Fri, Dec 11, 2026 at 02:10:06PM +0530, Balasubramani Vivekanandan wrote:
> L3 caching for CS reads was enabled only for Compute as recommended by
> the Bspec.
> However, it was a typo in the Bspec. It should be enabled for all
> engines. Bspec has been corrected.

That wasn't a typo, that was a very deliberate decision that the
architects made at the time (back in the PVC days).  There were times
when the driver actually used a WB index (0 on PVC) by accident due to
driver bugs and it definitely caused functional failures.

It could theoretically be changed to cover all engines going forward,
but doing so alters the caching behavior seen by existing userspace and
could cause regressions on platforms like BMG / ATS-M.  So I don't think
we can accept a retroactive change like this on Linux.

I think the bspec update that happened last night was a mistake; I've
already asked them to take another look at that.  I'm hoping they'll
revert the change and instead possibly add a _new_ tuning guidance
specifically for CRI and later where we don't have to worry about
breaking existing userspace.


Matt

> 
> Bspec: 72161
> Fixes: 328e089bfb376 ("drm/xe: Leverage ComputeCS read L3 caching")
> Signed-off-by: Balasubramani Vivekanandan <balasubramani.vivekanandan@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_hw_engine.c | 2 +-
>  1 file changed, 1 insertion(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
> index 959661ecb1a26..ec97931ebcbe3 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> @@ -413,7 +413,7 @@ static u32 ring_cmd_cctl_val(struct xe_gt *gt, struct xe_hw_engine *hwe)
>  	struct xe_device *xe = gt_to_xe(gt);
>  	u8 mocs_read_idx = gt->mocs.uc_index;
>  
> -	if (hwe->class == XE_ENGINE_CLASS_COMPUTE && IS_DGFX(xe) &&
> +	if (IS_DGFX(xe) &&
>  	    (GRAPHICS_VER(xe) >= 20 || xe->info.platform == XE_PVC))
>  		mocs_read_idx = gt->mocs.wb_index;
>  
> -- 
> 2.53.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
