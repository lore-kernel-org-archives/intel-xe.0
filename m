Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AF15F606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 14:19:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Jmio9dxP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7671710E4C0;
	Tue, 22 Dec 2026 14:19:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A9A510E4C0
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 14:19:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797949167; x=1829485167;
 h=from:to:cc:subject:in-reply-to:references:date:
 message-id:mime-version;
 bh=DUCtDS9/0O47ynzitjJ2l+jJR8u6pw+egS5t5aRlUIU=;
 b=Jmio9dxPKQpdzlSay93c40DY4eSmDbQtTxSZBN5MLwsaTzsukY9QmN+b
 0npDtbojDGbIkDBgaaegblSDhJ5+d3x3TcVnfwXp1771uBtxnhViS55jT
 45ZEyZDQamWvOT8ign2ltzmnRSxQZBhxdkUov61uArE2OrgH+8CT6wF0u
 8smRsafiIo5T0akP6iI/zy36Dp7+m19HpGvS1h/DhH6xaccpStvjJeyxj
 ZHZMi0lkddKsmTA+W2FG1VTbqWfDQYbt+Dlsk1mraiJi8bhKIKeIUCICF
 elMGM94Wbe0ZPNYpD5BD7Y/FMtTHUHakZTJLTbtcQdVH6f1wSFwBhcwwd A==;
X-CSE-ConnectionGUID: VwVhwdtcRciLKSHaD7s7kw==
X-CSE-MsgGUID: Eb3XiNI3SySKAjUUS2ibTg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7073792"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7073792"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:19:27 -0800
X-CSE-ConnectionGUID: b6xPpzZfS2iuSYQA2+QDWA==
X-CSE-MsgGUID: Iapn3OKHSZm+YJ0cA2xs7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="20708269"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 06:19:26 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:19:25 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 06:19:25 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.64) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 06:19:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ZN7b20hy2rWo7T8aLkDdQjd4uvTsYnrqcTtRbHbudCGTA3cS9HEE2c/ewZPTE/6gDF0seEplD9OfB9TXJKge8Fih4XZrPSULv0gF+seJqlevUyPVW9hxtmZ++E1K5AS9FssrZu5xFocNye/5JNhlV3aJgZib/7ndgy4X5A6o4IVz/tbgvTaQL5gGUwEYsgfj4p3RKX3PwAIqzVE+5qSjD0kw3iKs1fvPZBByhXSX1eE6SnJHi7MOyZTvlh+rkI9lKsq37Rliy34KP1Lf0CtHFfeYLdI0/aiAfDYPRmoNmNfgycfUQzHijX9g6Z+Os7qdhyVuzvpotNXu3qlsi3K5Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DUCtDS9/0O47ynzitjJ2l+jJR8u6pw+egS5t5aRlUIU=;
 b=TXc1VGHl7Oyq2b/KMgoDMK4xEoKx4R/o5bYp6soYHli9PA3j2fJbRA1WilKjfZWmBMxKAQj26tefexVxPtZZvf7Y6Mbn248l5S1BK7Y6A0EqIMVHIs3x948RstozTi/ydVS2vCjh7zgQoQpf1G9oCwhtw2i2WP/dIXcvODg+ficU5coVyfvpQocqWl7P7VTTnkORbeiptSju6gQBYHAs9/WgoG0G99BjpMyRdYIGj60j/V9hs4s7MBUvxc3CZ1Zk4AXxSxLmG+v+SxhefI7KZWrA3LYk8y1XjMvAIXJmj5zzAg8HDu3ofO6LVZtKGErAKnAfaEN5QGcVpLPD5ClEVw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH0PR11MB5095.namprd11.prod.outlook.com (2603:10b6:510:3b::14)
 by DS0PR11MB9502.namprd11.prod.outlook.com (2603:10b6:8:295::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 14:19:18 +0000
Received: from PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded]) by PH0PR11MB5095.namprd11.prod.outlook.com
 ([fe80::770b:7229:68c0:5ded%4]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 14:19:18 +0000
From: Gustavo Sousa <gustavo.sousa@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Matt Roper <matthew.d.roper@intel.com>
Subject: Re: [PATCH v2] drm/xe/xe3p: Interpret resource copy fuse as mask of
 sub-copies
In-Reply-To: <20261221-xe3p-res-copy-fuse-subcopy-v2-1-37959a03188f@intel.com>
References: <20261221-xe3p-res-copy-fuse-subcopy-v2-1-37959a03188f@intel.com>
Date: Tue, 22 Dec 2026 11:19:14 -0300
Message-ID: <87sdzppfdp.fsf@intel.com>
Content-Type: text/plain
X-ClientProxiedBy: BY3PR05CA0012.namprd05.prod.outlook.com
 (2603:10b6:a03:254::17) To PH0PR11MB5095.namprd11.prod.outlook.com
 (2603:10b6:510:3b::14)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH0PR11MB5095:EE_|DS0PR11MB9502:EE_
X-MS-Office365-Filtering-Correlation-Id: 019264b2-b31a-465b-ca26-08df603690e1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|18002099003|22082099003|10067099003|261009223027099003|261021121427099003|261102123227099003|261021123027099003|261026121527099003|56012099006|11063799006;
X-Microsoft-Antispam-Message-Info: wkw0eKsHckij2RQYhF9qVbrRGQlE/RsC2XHoX2TWMZ7xsU3SeV/AH1EFtWLyXb3yRIGbVhOQ8kn32lHHjs+ucRbW/NJByOXseiguhsnTdf/+pbU2Z9/EfF5YnWNnQfGK6Q/vCjwNuYvwQwxsAEvktI8CHEcXZ83F2BB+6RJ/jg7KNxkhcgvpWPgasPxtquM+v5pXR3pOuCjAI7ZFu5UYBrITK2fLdhzthnQE7HFjlQ+ZJthUMGgVema/6FAls+sfY8lpR/1ollhHWInMRYcqchXIMaEmQxlP2+5fNOM7z4z1412C45w8BcFDVgNuUyVohQ/Fc9V/LSITiio5PhjoZWnrqtfuUZFNjw7Q3xq2pDtS6wu3RtZilIQkwrMLtygRIofLmK43k7mgYO+W97GzdDsgNKMrZZTOP8Wgd1l1lr/T+fjxla1bcqcF4M6+yQMLUFtzZiXuEUMCm2gnj9M4Zyj5JKfYbRcHRxHZl5KIk/lo+QsqRAOiZ26FoN+O95TAQQCE9Ub0DfmLGRyqsBpNogbPVnw2TGRt7/qfu9mtLPH49DJcZO1LVAL/KoEIkgMieWwDiYcFs0mgzKda1zv57dPtRzVRP8qrUo3M1X1p8iYFykfti4SPmfwv6l89O4FL
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH0PR11MB5095.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(18002099003)(22082099003)(10067099003)(261009223027099003)(261021121427099003)(261102123227099003)(261021123027099003)(261026121527099003)(56012099006)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?ypN+0qVr0muWfc6i5l+tIm2XW2uYh8ocdZFnA8yArdm5RNqM2m3UuHKiSwcv?=
 =?us-ascii?Q?Ra0juF2+m8x7LrEKChYYNNvSiGUeGRiRraXoTcv5XxyS2nWiBY65IoC+zJ8z?=
 =?us-ascii?Q?SYzdpKhzGCZ3zCprOUp5BX44qn7V1MeH8cM0G14y8e1ZDcOgIaf2amfuUACM?=
 =?us-ascii?Q?kp+SQmFJFplQSUPFFSrR5xUvMgtYS5cSgkKbUJ+Ww84Hum0UmkORtGsQ2WIa?=
 =?us-ascii?Q?M6gVnKwXXnkHubQ80mNYunYTEfyT/meRdPcpyzMGe49ZFDJqnPMoTAGG+sOt?=
 =?us-ascii?Q?N0BWip55Q1Aotxn4PXkFMI3EfNWpkng0KAN0vdw+FSjXuUPz4uBFIYyNfICE?=
 =?us-ascii?Q?QDCdbKDpeUAd90BqtCnZ/nXMCpC8fGiN53GlScywsCsR7kRRUU3+PFESLho1?=
 =?us-ascii?Q?cJ4O8Nw5dyuVs83X7aqf0KwvKHieyxXWZKcWfJv1TjsM1daDPRCuRHyiGcXV?=
 =?us-ascii?Q?jOnfkO/UheRk6h02+q/zeRJaxLIFrscacBmQCo1AfVuX8WBeQoFCW4H3UbY+?=
 =?us-ascii?Q?P6hfEGFQad622+RvbPJjzHmJNM3yXhruEl+QKpqepE82AOejK/+DnWYw0Ti9?=
 =?us-ascii?Q?EjON6ThBnQXFQrg4WXZ8Gc4eZzc1GesTau0bFYjwr4jmtrzyGG55CK6kcHzH?=
 =?us-ascii?Q?c96wotXPyL2vwBlx9ldDXpTawlK9qbdrEKde/2p6MwQ7PeXQSFbE73FCNseS?=
 =?us-ascii?Q?jCpZlr4P+HsroGf5Ejr+40ye4xn7kv73jmg3IZCcGPEa7H8+rwyz1J4MoJqu?=
 =?us-ascii?Q?OaLFvi9GM9eG+SMTBAmFTxeZCUcqzZp04GI4Xu2hZAYJBabBThuQ+OXeVGQO?=
 =?us-ascii?Q?43dSZSV8f4SOIlXrGZyg5DPEEoK+81s00bCQjY47qtHLNQ3Jg2494fhlP1b2?=
 =?us-ascii?Q?aPvDWLAU+7rauel2r8C0Xta9CHDxz16LlHIDQoO1xTxb68XeF2awyK1JayBF?=
 =?us-ascii?Q?JncVBN/AcR9OyB9WHM+hGBePGxDhntA4aBpM+gniUt+bAM9N9Q5mP5qPEA/C?=
 =?us-ascii?Q?40gSlDjDIWPzQjuBsxSWXWjgoZZcDO8UnTa8Q43xm8N4aTsXOidUFsHi/nID?=
 =?us-ascii?Q?kkBcZ2AKPrTa9aXPUqD896RG5zQ/ZAeJM4asKU2cUfLoCD4uwhOsv0D31fCJ?=
 =?us-ascii?Q?dyLQppSBSfKAcqFkMrmFjQ7NF60WWvyhoDsiFkD+TBCogEKHp9tJigBe1Bb1?=
 =?us-ascii?Q?obHdi+X4Xdh4sqN5TS36sO7+doQCxQny0zqePPSZdOmislovsbVNFDHguv9u?=
 =?us-ascii?Q?uRM40haKVyUSWSYO0bex8CJHkRN7jlcQZxvbyKNEogOrdvuwvIqCgrmuutfM?=
 =?us-ascii?Q?YQgMrpZp+OE5wYgbSHwqW2kqHxxaZAL2NAI8gzKUvr8BjJ4MLX/OpmVJ40o+?=
 =?us-ascii?Q?vvpGMLtG+dMbr2JkFUBB9c09TCS6llvOG7TV6Y3ZOsunsbR4c/6wU0PVdwIZ?=
 =?us-ascii?Q?uCcTZ23TB5MtQM1eX9L3vemxjKSuKp4wK0EyWFNrqnYQOaVZPHMZvVgoES0a?=
 =?us-ascii?Q?dJwg1Ybn9rM5+chzpAT52TdoBh73iR6OHLUW7SD9+vENoa54rgIz5JuZf7Gi?=
 =?us-ascii?Q?wMTzTO4G+h4aj0cxYWowRhlEtkIXitnUHeERlgSAOZVP5DLx0eJ2hJQsZMpv?=
 =?us-ascii?Q?EHMTONFH0S85v4yZXtjly9WSGHcEl+eTjZKKV0Cz40WHMjEzeszmFrJcXtOc?=
 =?us-ascii?Q?9sRuiYx3670bX/qC3Sts1yxvBlJp5CaVM0BPRI3Ww0JLn5Io2nb7OZl/V25X?=
 =?us-ascii?Q?DSaMTxi3DA=3D=3D?=
X-Exchange-RoutingPolicyChecked: Hfm/IFUqP0RrVXGi5fQe/7/6NMePe7B3AY6uy8JatKb+BRUzSOsbv+4xbGJTOY0JYtvxUxn8qi12aK+NpW9NtTcVamNVdYIW9tRkNa5rflRQkjf7quokIvMj/4D6fq7nNyVmzQbf7JtW3lgfiAFFtbrDeaifiGCqCDNcGHyxH8IuYgc3zf9c97jUNB+lYq2vRE4IyUe74l4zkuht3t+J3cuwEF2hap21dCs7uGPA/PFbn89l9gSGxmasqZ/G/eO24lyFwPsUa4cNx0UAObiVZighXWJ1u1b5C5C7j7JRZOBnnMU2vZxffjais+iyeC12rRpUFKV4DkbTXNp//MRndA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 019264b2-b31a-465b-ca26-08df603690e1
X-MS-Exchange-CrossTenant-AuthSource: PH0PR11MB5095.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 14:19:18.6537 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: L3wCARv6erlvWmPwG3dWljQ/05lM1xfHKiOMBTLgv8gfQNuxH9SNQv63aq/DTDSN44kjLCH38IX933ZSfjfWMA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB9502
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

Gustavo Sousa <gustavo.sousa@intel.com> writes:

> There was a Bspec update to the RESOURCE_COPY_ENABLE register noting
> that the fuse value is a bitmask of sub-copies.  Reflect that update
> in our driver by updating read_rescopy_fuses() treat any non-zero
> value as an indication that the resource copy is present.
>
> Bspec: 74623
> Fixes: dd7707871f1e ("drm/xe/xe3p: Read resource copy presence from fuse register")
> Reviewed-by: Matt Roper <matthew.d.roper@intel.com>
> Signed-off-by: Gustavo Sousa <gustavo.sousa@intel.com>

Pushed to drm-xe-next. Thanks Matt for the review.

--
Gustavo Sousa

> ---
> Changes in v2:
> - Rebase onto latest drm-tip.
> - Link to v1: https://patch.msgid.link/20261109-xe3p-res-copy-fuse-subcopy-v1-1-b00100deb1ff@intel.com
> ---
>  drivers/gpu/drm/xe/xe_hw_engine.c | 10 +++++-----
>  1 file changed, 5 insertions(+), 5 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
> index 959661ecb1a2..83bf5b649825 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> @@ -891,12 +891,12 @@ static u32 read_rescopy_fuses(struct xe_gt *gt)
>  				 xe_mmio_read32(&gt->mmio, RESOURCE_COPY_ENABLE));
>  
>  	/*
> -	 * Although the register field is 16-bits wide, we don't expect to ever
> -	 * see more than one resource copy engine (BCS0 in bit 0) enabled.
> +	 * There is only one resource copy and each bit in the mask
> +	 * represents a sub-copy.  We detect the presence of the
> +	 * resource copy engine by checking that at least one sub-copy
> +	 * is present.
>  	 */
> -	xe_gt_WARN(gt, fuse & GENMASK(15, 1), "Unexpected resource copy fuse (%#x)\n", fuse);
> -
> -	return fuse & BIT(0);
> +	return fuse ? 0x1 : 0x0;
>  }
>  
>  static void read_copy_fuses(struct xe_gt *gt)
>
> ---
> base-commit: 5225e9c039454a90a54581bbf9964542b4e8423a
> change-id: 20261109-xe3p-res-copy-fuse-subcopy-89e6351e3a3a
>
> Best regards,
> --  
> Gustavo Sousa <gustavo.sousa@intel.com>
