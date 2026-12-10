Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 25F2A606A329
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 20:33:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=exEeJ6bz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D601510E41F;
	Thu, 10 Dec 2026 20:33:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 63C7010E41F
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 20:33:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796934804; x=1828470804;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=5xWcudeTRhPzbeSYgUHjoeIHsZNC6UQuSklwUB4gwCE=;
 b=exEeJ6bzJJhzRbC+VQmGWuu/KH0iuquI5r5qMZKg4bG87wYgSvdjaQtI
 +2Yi7v8qnnR/ZQiC0SsXve3nvwMWcSC+jg5eGGtGqWS6dLLWJQxPqdCr6
 f4DiQ97v1AZxoOt5ZLLQ/xcngOd6vrKQufcJkIlLkJqGWc2NKjIcUWCE/
 kmwja6FQ8+PwI/L0RvO2AKHxBheDdnOzMhpwBpOB5g/+bm7kBTvAvo1fI
 fyQ2cUAnKcPGTDsdZ6QlCH+2BJiOSmbgbVIpPrickkkdnt/FL5I/rOGJx
 zNtpBpjfN6mQjJ4AZr0egx9NxYXJIV5TfsXUEzNpDbOpJAjw3QvLhjbHi g==;
X-CSE-ConnectionGUID: 1ejYm3+eS+mlfY5BmAOx6A==
X-CSE-MsgGUID: UO53KcSaTGecGfSTAkUjDw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6068340"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6068340"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:33:23 -0800
X-CSE-ConnectionGUID: CVin83NwQq6ZgSG7tKuhrg==
X-CSE-MsgGUID: mX+6iHH2SPePs77Ejsnlug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15560404"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:33:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:33:23 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 12:33:23 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.0) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:33:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RnOqoilHyr2MkJUerw9qEp3OZXihBPe1wrKIfxOBm+GKSOHW1de88FwIWLTWao4eBMWR5B+cNf4WBqo20XYnVwNgqk49TO4P/Vb8fjDQvUC34k1kO+oblSzlAO9Vq3bD/JXogpkPqufP2hxSL870WfCmT9QmpunZFFUm4MoofnvYoF3QXAOFS5Cc0JA+D+VMfKBxOkM7VUzMKiq2dV4iV5xzh2Yp7hxEcgnUmLqJKCX1APhIT3Bzaqf58i8c2/NJtOUQHNN5jaWLP0mMeYjq1nQAKfVWzlh4ILYDUzJggL9TngyNHSmpmiNAhJx7NkepuXGHmqEpXdmd+tRCyPfg+w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5xWcudeTRhPzbeSYgUHjoeIHsZNC6UQuSklwUB4gwCE=;
 b=PrPTALAdLK7pbWtKJjWsfShO4NFSGdJuhf/kURt2L/g5nZJbkQBW+OW0EmvUtmxSL5jBiR/1a+Xs9sdiA+6hF5WqgOTOZwVUA1dqc5cn8WRAsd2Coa/6g91iHY5Nmd0gt+55vgyv/7KrdmQ1remFpN9QiOBYgat+MUgmkBtZg7k+U/162DLt9ALKczOCOZyHTR7Pi1ZVMbANV01xzVXXmy3+FRu8FzzdNxc8m4iBThaJcPJvFYTjw0/sxzuOiJ0py2cKUQgJ3DzX1/fXJsmTBDn0j3q8JK544z9JYNGv44GzWNUb3sNKdPHcmXrUEpkTSpAGVVUwXI5x8wX6k+aedg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by IA0PR11MB7332.namprd11.prod.outlook.com (2603:10b6:208:434::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 20:33:18 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 20:33:18 +0000
Date: Thu, 10 Dec 2026 12:33:16 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <balasubramani.vivekanandan@intel.com>, 
 <gustavo.sousa@intel.com>, <umesh.nerlige.ramappa@intel.com>
Subject: Re: [PATCH v4 2/3] drm/xe/eu_stall: Disable TDL clk gating during EU
 stall sampling
Message-ID: <20261210203316.GV6134@mdroper-desk1>
References: <f21b047f78b40ee8a44be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com>
 <0e376431800ddf6cfe6f6072ffae2606dd82ee3d.1796858140.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <0e376431800ddf6cfe6f6072ffae2606dd82ee3d.1796858140.git.harish.chegondi@intel.com>
X-ClientProxiedBy: SJ0PR13CA0075.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::20) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|IA0PR11MB7332:EE_
X-MS-Office365-Filtering-Correlation-Id: 9297274d-06d7-47ca-9155-08df56fcd30f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|4143699003|11063799006|6133799003|261021121427099003|261009223027099003|22082099003|18002099003|261022113327099003|260925021911599003|260925021311599003|261102123227099003|56012099006|261026121527099003|261022075727099003|261022105027099003|261028144727099003|261026140227099003|260925022911599003|10067099003;
X-Microsoft-Antispam-Message-Info: nrzz3jM62OO5IvdoFS+Kak5gVUbjC2pOWiQXtKe5Vo87ICeqqnaXEkT6RAQCBe5kdAkWU1+SZB/mEFR/2wu7pzVeTipAvtLjQMNXBgF07tfrurMPn8H7JtjGn+WJwz3AEVnbb/hKgrfoNaXw2B8i7GIwk1rKoVccnmqT4VSD8XVPuaqwv5NiDHLS1hKDImSyysqKcQbhn6WBRjTIgllhoJXZWaRl7y/5sPnNuCwhDTrAsvge1tuMeQWkSGNXN4iIsWCbZ/Y0m1bOWgHH/Gd31lP55Np6oa0geEJTm+cwoH9GGSgp+8ICx6tqAQKt0JebTD64zBQZzMb8A8heUWVN6yXHmPqqLdU3yIjvzOiVfQmumynvjjTDMAA0g2wO9TOjAg5mFep6mIfHhP6iWXMEy90kJgZeqHDqOJ44Kzy7dSGlWtI/SLO3saFsaJSUgum1Qbo2ZaA9mnfFucsxyYd1IZ+jXR/gt8cQSdabHpAXD7s4J+hyZDiV9klziK1gJbsQ/maariKNMILWgI3RJLa8Cwb+NeC9O9cjcsgVfxWYB3l/VLxcKnw4iFVim31TPn4Pct+LocKC/5XwWKJpiUj/z4P4qzn4cK+LmacZvxhBYYs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(4143699003)(11063799006)(6133799003)(261021121427099003)(261009223027099003)(22082099003)(18002099003)(261022113327099003)(260925021911599003)(260925021311599003)(261102123227099003)(56012099006)(261026121527099003)(261022075727099003)(261022105027099003)(261028144727099003)(261026140227099003)(260925022911599003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?PfmvzN+WeIFGcM/tfHEI7n512JPRpgK9d5riFB7RqcQERzbdTUWOYN2tcCcF?=
 =?us-ascii?Q?C8dUmP7/eWovhVXdBCcH5ITTq7ZNz2/Emj8vd9CWXMPjecMKFjyKxVw1S76Q?=
 =?us-ascii?Q?Srf5g2TDmOi2JNll4vlSzEAPbqdHRMwEhhjnxjyVYfcNsho2XN9bpPx9lGrI?=
 =?us-ascii?Q?OdFe2KPpX1a9oinRyO5cJxHJwu23UCCk+PYzXlm6RhrjvhDAl7bslQr8eBv1?=
 =?us-ascii?Q?4U+swYo8oi+d1LLYA/BXWHgFEvR1J3suNzn4fbwYzc+/Dvr6D6xHjId70t9y?=
 =?us-ascii?Q?RVtC/kCkZy8DRT0rk21SUiAM1/PKZCFcLzy6EYwnhsemzuRCo3GKMHK95Rt3?=
 =?us-ascii?Q?mDGxtx5ucv25l6fBA/coyqZlBLlpKwjietYUCUVV2OWjq0c1WIISAALUU70+?=
 =?us-ascii?Q?+1F1UO0yV/NEeug1kcHr5/OIM/+tlaWqHyHUiHBAD5KMB9DszYhb84ErPUFM?=
 =?us-ascii?Q?b8L6PugmpX0+OIkLonIEJdEZqwW0qHTrvnxQrwjjrI321J1j/UbAP8jOE2L8?=
 =?us-ascii?Q?+50GkGEGbU9suae8zVxn60mP1tgM9RhXQPhwRcWU8gl0pmHiMWQl4yyBZTdl?=
 =?us-ascii?Q?NimJpJcYeSk8y4NBvxyPqIood3bAfT+55Zpnb+3E40red5BUMvpvclH/7eR/?=
 =?us-ascii?Q?QQ80uamSga7WFyhBm2AZbH/dHCywIdP9VC1Q+Q45LRS8S1gAUY/Rb79zCM0f?=
 =?us-ascii?Q?VK2rrMLHlr4utkh2er9CP7yRlIBl2SHTzBDOPyJehQcYaZ6wHIiT0PHyZY/8?=
 =?us-ascii?Q?u1dUCieL33GjhShk7LChYrv+2/T1vHOPc/viocN7GhrLJRXxuEBI7RjKB92H?=
 =?us-ascii?Q?CczYLMXAVtnYIy0fEiJjR23LjjksSCzKRkRnXEy2S7On+J3COPkldvZ0e6zi?=
 =?us-ascii?Q?zGO0WBzOusPvsTh6SbuTMG+iBR6+Uq6UBZNtOZWlL2NpcgWZn0d6RlFWghBh?=
 =?us-ascii?Q?Zd5rkXSVfY3fDd0DvSV2gW7wykYkcl5NX05u6hATfQM6+GiYFZ3onxUqVhyq?=
 =?us-ascii?Q?AE/mtqkTKrvfLyJlOscBpi8OwkKr639UX5Y0NRDLaY4KiPafgbQwkzjNS7y9?=
 =?us-ascii?Q?uRG9ZBTbjQ/FoQHkNK15+JcZjfylrItLv76nT+AAQS/tMxjMDJe3P3WteDVF?=
 =?us-ascii?Q?tqYZr+Bo6HPUAQNtAeugfKxF0UxYWf822j5W1EByHCccDqF0nE1RIAPljQTq?=
 =?us-ascii?Q?64X9CeJzXwtaaxbRtfxD+PC1S7GK4ASKrUpsSH0uQta6ECUvYGrlR/LEZONn?=
 =?us-ascii?Q?eWybeyX8NksyIUNSBQoQ6OApGk9kA7+/sOispNEzSlpoXkHCmVUG4ySxyNfI?=
 =?us-ascii?Q?EdJOdRSZ5N6Fe6DASwndhppRTFmEOqBFTuLpY8ekjr1cFdlq5f6RZosTH+3Z?=
 =?us-ascii?Q?C67usAYaK5Mf/Bq1whiLypkPtySRhBzbjM/eJbfgsJpGR0oZ/4YGHoQ1REu5?=
 =?us-ascii?Q?jrWjcuAItyZNOakZjSples2m83P17kUS/wYVIs/PE8u5RFypYZgQNIG68EQy?=
 =?us-ascii?Q?vGp0xToSxpIHd0ji0up8VEGNLoOIDJ8ljyL7ZpochrDFG9HBNmIxb5hepbTZ?=
 =?us-ascii?Q?nPqlWGxYOwmWOaWogSJSvQdMLuey+rahjo1QEm0hMtldyjgmDXgT6HWQbTrh?=
 =?us-ascii?Q?alG6n5b5X3Sa4JEp/Nd1okutx5U7NGggQM4kbhw+yjAli9XWM8pib25ptgKD?=
 =?us-ascii?Q?//QSNiTpIFKVb0wpiSvetcFOpub0o0YjLhx8ReglxbaT0bnAjHIm4QN6fwHW?=
 =?us-ascii?Q?fQ/76XQICaJ3s/Ck8Pn8/k6eeByijzU=3D?=
X-Exchange-RoutingPolicyChecked: aLxYu9Fp3KX72rCqAF27TtgogS5uDe9jgZo1pZ3UGwv0IphMhr/H+Bdaj+3HvfD/CJWwha+A0+fr4RhkdHuAqzr7Fz+9HCQ+XTO/9YXoKaY8lZZ3ffNCRRaXKgqrhN6Q7Rnn9/ORHebwwaSThOOyPxz7qOIWlhxav7qLNMJgNOhfjaiQ3lpapvxdPrVQ5UbRCv1Qgm9Rmu1r7LrRcJcJ1vB19/IKdTypWwkBJ+PF6C8nSo1VZh9Cns8sxIEti3F/z0bAb5E9+1OLcr+MXRWhKFiwmuuzN5bmZL1143aqgKjyBJ+0hZJkFuPGKEWD8JXl+DK9tcw7zm4TeAHl+YGaMQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9297274d-06d7-47ca-9155-08df56fcd30f
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:33:18.4215 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cDZqnKUIBa6AEY0QqiOZpY2eILypz0YLsfoQlCx2EFbyHAQLB8NXcHvATFOJxdZg4YbIpAuMrH77ufOEKnVx7uC3FHJF37LPfohmO26uU/8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7332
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

On Wed, Dec 09, 2026 at 03:25:30PM -0800, Harish Chegondi wrote:
> BSpec recently included a missing programming note for EU stall.
> As per the update, disable TDL clock gating during EU stall sampling.
> 
> Bspec: 60997
> Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
> Fixes: 9a0b11d4cf3b ("drm/xe/eustall: Add support to init, enable and disable EU stall sampling")
> ---
> v4: Address feedback from Sashiko bot:
>     1. Return from toggle_tdl_clk_gating() if forcewake fails
>     2. Acquire runtime PM reference before forcewake
>     https://sashiko.dev/#/patchset/4e8b63b35b64c226ca7057a7b4b3e36f68b6487c.1796799920.git.harish.chegondi@intel.com?part=2
>  drivers/gpu/drm/xe/regs/xe_gt_regs.h |  1 +
>  drivers/gpu/drm/xe/xe_eu_stall.c     | 20 ++++++++++++++++++++
>  2 files changed, 21 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/regs/xe_gt_regs.h b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
> index 06d45b1f2218..973901feb09c 100644
> --- a/drivers/gpu/drm/xe/regs/xe_gt_regs.h
> +++ b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
> @@ -378,6 +378,7 @@
>  
>  #define SUBSLICE_UNIT_LEVEL_CLKGATE2		XE_REG_MCR(0x9528)
>  #define   CPSSUNIT_CLKGATE_DIS			REG_BIT(9)
> +#define   TDLUNIT_CLKGATE_DIS			REG_BIT(0)
>  
>  #define SSMCGCTL9530				XE_REG_MCR(0x9530)
>  #define   RTFUNIT_CLKGATE_DIS			REG_BIT(18)
> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
> index c918fe3851c4..c728f8f4f25e 100644
> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
> @@ -40,6 +40,9 @@
>  #define REQ_EUSTALL_DISABLE	REG_BIT(6)
>  #define ACK_EUSTALL_DISABLE	0
>  
> +#define ENABLE_TDL_CLK_GATING	true
> +#define DISABLE_TDL_CLK_GATING	false
> +
>  static size_t per_xecore_buf_size = SZ_512K;
>  
>  struct per_xecore_buf {
> @@ -686,6 +689,21 @@ static int xe_eu_stall_data_buf_alloc(struct xe_eu_stall_data_stream *stream,
>  	return 0;
>  }
>  
> +static void toggle_tdl_clk_gating(struct xe_gt *gt, bool enable)

Nitpick:  It seems seems strange to have a function named "toggle" that
just sets a value to a specific value (not necessarily toggling it if
it's already set that way).  Should we rename this to just something
like set_tdl_clock_gating()?  I think we can also just pass true/false
directly without creating macro aliases for the boolean values.

> +{
> +	guard(xe_pm_runtime)(gt_to_xe(gt));
> +	CLASS(xe_force_wake, fw_ref)(gt_to_fw(gt), XE_FW_RENDER);
> +	if (!xe_force_wake_ref_has_domain(fw_ref.domains, XE_FW_RENDER)) {
> +		xe_gt_err(gt, "Failed to acquire render forcewake.\n");
> +		return;

If this function can fail now, it should also probably propagate an
error up to the caller (not return void).  It should be the caller's
decision on whether to ignore or act upon the failure.

> +	}
> +
> +	if (enable)
> +		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, TDLUNIT_CLKGATE_DIS, 0);
> +	else
> +		xe_gt_mcr_multicast_rmw(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, 0, TDLUNIT_CLKGATE_DIS);
> +}
> +
>  static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
>  {
>  	u32 write_ptr_reg, write_ptr, read_ptr_reg, reg_value;
> @@ -928,6 +946,7 @@ static int xe_eu_stall_stream_close(struct inode *inode, struct file *file)
>  	xe_eu_stall_disable_locked(stream);
>  	xe_eu_stall_data_buf_destroy(stream);
>  	xe_eu_stall_stream_free(stream);
> +	toggle_tdl_clk_gating(gt, ENABLE_TDL_CLK_GATING);

Is there a reason we're doing the enable/disable of clock gating inside
the open/close functions (which are mostly a software thing) rather than
in the enable/disable functions that are responsible for the hardware
side of EU stall sampling?  If we do this clock gating as part of the
regular hardware flows, that would also ensure that the necessary
runtime PM & forcewake references are held and we're not doing a
separate wakeup (and potential sleep) before we get to the point of
really working with the hardware.

I think there might also be problems mixing hardware programming into
the software-side flows if the file handle is held on the userspace side
after the PCI device has been removed.  It looks like the Sashiko review
is also raising concerns about that.


Matt

>  	mutex_unlock(&gt->eu_stall->stream_lock);
>  
>  	drm_dev_put(&gt->tile->xe->drm);
> @@ -980,6 +999,7 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
>  		goto err_destroy;
>  	}
>  
> +	toggle_tdl_clk_gating(gt, DISABLE_TDL_CLK_GATING);
>  	/* Take a reference on the driver that will be kept with stream_fd
>  	 * until its release.
>  	 */
> -- 
> 2.43.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
