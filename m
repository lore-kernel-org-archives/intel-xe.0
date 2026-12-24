Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA9AA606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 06:55:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NCmocIEG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0A6A10E5E6;
	Thu, 24 Dec 2026 06:55:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A881610E7C9
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 06:55:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798095308; x=1829631308;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=WCqt/BLsdpNBzmmESqSjSStljKA5fvEaHdCKKb09vHM=;
 b=NCmocIEG5NW+UH0T3nXZZaoxHuEZYN43xBnMBEfANL6VlrjHXNj0Sp92
 N9Y8YzeFC6dYuvXqmFae8OvpyYJOs+RpXd3KVS17p4I3t3yRjzuxi7B5+
 sv7rnBTd/xWX4k9MTtOf0b/rUL9nkokY+RGETSTKrsDbPnVuIsoMLa0h0
 JL85IqembsVQI6Fbme9AoteFz5dsveTJmPqVdt3G1p2fsIgLcslZbnP65
 km3sz7j5DEMD7Xn4tZWLMHDac6hbZtYggjGZRus5n3ym6tzbDcYKfR51i
 5/2yCodH+yyfRiSYtR/OE2h22IPYJdSxgAPvlffjy0wZFqGTppjAUwi65 w==;
X-CSE-ConnectionGUID: OilSOTt4SYmcQFO80jyy8A==
X-CSE-MsgGUID: VDtK24fXQw+plNwi6MV19g==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7075899"
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; 
   d="scan'208";a="7075899"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:55:07 -0800
X-CSE-ConnectionGUID: cyk/viiTQ1i4A/z93b5OFQ==
X-CSE-MsgGUID: sQOocjNgS/iqRRc59Tu0QQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,124,1794902400"; d="scan'208";a="19347636"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 23 Dec 2026 22:55:07 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 22:55:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 23 Dec 2026 22:55:06 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.29) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 23 Dec 2026 22:55:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DmDJsYNeUBKrOtpWBcRsSD6uRF/PQGcJzDP7OHVkx4fPd9Mk/Ykj64ZfbVREtGC7tlGlcBg1QVXu4HMKWkC972p6/hk0PD1lzvtWYrudY9Fc2pOmgBMC/n5ah/mS3/GGU27pxnfQ1sfMZTPVxlqsiZuaZ6+EYCEbtk6xn9pD2CvrsR4mQfs/X5A1KW0wpura21eqEI1wUhbEXWqGgdhSyOIiJxodSmh9WBjabAKgRq7mNPzAS9iOJ1JL87yb/5JuFX4w96DlwfWt79mEUkvf177IU+AX+2WI2909jwAkbIviiXff7OvjWBaiDpFlziQqgTd2iCHCaukNA55ewA0+PQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=WCqt/BLsdpNBzmmESqSjSStljKA5fvEaHdCKKb09vHM=;
 b=EZaax4h6/0d/7rmmvOYNWk3KQDzECx36Kby1zWH+5a4NHj9hNiYrJYraHXRBo+KbqIW7CFaFF8Pu3ldpIbVz5772NixNVioHRNfgo+AjBtCojN/Pa+sr0DwFgpKC4vsxP4IbDBnOjJTouPlpWqify/aJaZCQ6TkHXYlzRIIXUCx4AzxP13sWGwh6/o6wZe1LPheYB6wQBU+l6jFBqeEtIjfDCue8jDCxQRYQnZ9Ndzicqe2IvHtzYLsZ7dqPMFZYoEON2QnLkZRQ8oKST1MRs50dqjEI0MPd4Bnqbi6hcDPVgqeaoVOxTaN8YmXKS6/wl+Y+lofBV6Gg+hDfdZe9bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH0PR11MB7710.namprd11.prod.outlook.com (2603:10b6:510:298::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 06:54:58 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 06:54:58 +0000
Date: Wed, 23 Dec 2026 22:54:56 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Matthew Auld <matthew.auld@intel.com>
Subject: Re: [PATCH v6 7/8] drm/xe: Add a Kconfig default preempt timeout for
 compute engines
Message-ID: <ayzBwAjiGe07yOJ/@gsse-cloud1.jf.intel.com>
References: <20261222165518.2200388-10-himal.prasad.ghimiray@intel.com>
 <20261222165518.2200388-17-himal.prasad.ghimiray@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261222165518.2200388-17-himal.prasad.ghimiray@intel.com>
X-ClientProxiedBy: SJ0PR03CA0377.namprd03.prod.outlook.com
 (2603:10b6:a03:3a1::22) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH0PR11MB7710:EE_
X-MS-Office365-Filtering-Correlation-Id: e6b2fd4c-3e12-49cb-daf3-08df618ad315
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|366016|23010399003|1800799024|376014|18002099003|22082099003|261022105027099003|261026140227099003|10067099003|261009223027099003|261021123027099003|261009221727099003|261009220027099003|261009223327099003|261009221227099003|261102123227099003|261028144727099003|261021121427099003|261026121527099003|261022075727099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: oYG+dRFm6KWzDYGwWiWay8rntEJaM1Ad6t5nPc5VCpDxq59hslJzjREQ2YDGJPhAUMML1v5365EUsLFgAqLJXz0XyEwrJcm2iqFmgrGlC9bjrnkox6Z+d3HScWyFp7V4XA6OWqnGpIrsexAD2Ks96sF82uYoZ0OJaag/IOXu87zMaqa22ph6+yiMm/HoaeLqO3fy6BbzbgyORd/i397N/X0QiuCcQai/ToTtd+aQ8/dDhrU+41q2nKsuj8tLcyZoYQP4piF33pmYzkO7Sm0SpaTho7H1eJ7wqF3Qwm/tq+Bh3E6+kYhc6lceatFIYA19eKGJE5RLZNhCRLe5elQghrK/mT71dh2yiUtlv9JA3k8p6W5MXnR+BXlNoSnYKbEDPBe8XykHVD4EQsGeE+1pRylFrRim9nbKuM+2KstP1VpZ2i3KEnVnn6dQqmSr51N1DCb3d17XW2wGNjJRQ/eHOYHYxQyJv33k7sPZJmQzb7T5nXVMahyshAoKZ6bRYIpp3/2r6gaLDUiZn6Gki6jU/uV+4KSNTeVCCVzHuQH9Ddv1bIFsEWYI/wdpNWKBauwLIysFEazooctzzk8GJCTC8QeNsgRyasqYjhK9FXCIEApnQ7r2GaPnmeBXpyJKPk3LKFMgA3l6W3uWz6r8aIyagfpuWEGkwqaKgp2RNlFu4J0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(10067099003)(261009223027099003)(261021123027099003)(261009221727099003)(261009220027099003)(261009223327099003)(261009221227099003)(261102123227099003)(261028144727099003)(261021121427099003)(261026121527099003)(261022075727099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?BDLDbNGY7mXF58kx6ppK6F+QbbTAEwZccy6oyhM/PUNv1M+nRxODE1Y1udC2?=
 =?us-ascii?Q?Ig9QumGCqFdvN8CtYpi0YHdXvUxJo93xD0I+mzdDqnqySHGNj4LqbSg8D/bV?=
 =?us-ascii?Q?mgORsK48IpDyH09HbR+FpbhAH+7HX85I3GuDEQuOoZYfeoXuurQAKUKIGVgG?=
 =?us-ascii?Q?6d0nse2LSj0BG+VZ+1FCJRfMk9R9Wa4nbkWiKrv1nAK1l4uGx+8eG+HEx2x5?=
 =?us-ascii?Q?pqRk9Ur+XFIr77XydIaCkjCkRNDIJmsQtD2RxqevLfDiOERoOBI0XzsYcnOs?=
 =?us-ascii?Q?a3Tl8g4Af+a9FmWkOjrteJgpOgyQtajzI2uYe2Y1u1C3qoQmLOdSjgp7oVDN?=
 =?us-ascii?Q?OABcxq3lrZWO9qvgGXa0rzLlA2Na+5TVJM63J7nhAuahj5x42IoDHqWOkdVD?=
 =?us-ascii?Q?MyU/2ANh26Dwp5tGuK3tU4GhVc7JXPOXviBrM1HQXNg1/iz83/JGm2R+leW4?=
 =?us-ascii?Q?vEbzIYw+2ycOKzzgefgvy8dnv1SH0IkrPLODmXUcyYrV/Qvo8UC5ITFNcV5M?=
 =?us-ascii?Q?qNubqNYDufTFbmQAmqNCOIomH0mq2IMy5hKR32ymeD5fhy4kULCAOKCIAIEL?=
 =?us-ascii?Q?++S1J2ZeX634WI2Y8lPi2s1f0C6Qh5ecwbAAvM5GupqlXr8tt2aFPyMqw8k/?=
 =?us-ascii?Q?cffrJTwigtRrid22mkxwa8CU7PBNiQ7M195QKq1JelPrcP9OWSohaOJHDb8G?=
 =?us-ascii?Q?PiqEtXBY/xI/sgst3Zu2jcLLfUnPa2ipN+e69+BMFRLurlP8Ax8zCR8214ZJ?=
 =?us-ascii?Q?AeAmxpWGODiyu5QKZX89V3sMTIVF8uyvCVHAZwzyFlInEbgWSQ1d14G/99ni?=
 =?us-ascii?Q?+afAULjRU6AHUbJC7DogJGbPA++7c2efz7xVBHPhv2fB8+bU358HdeRKbNPm?=
 =?us-ascii?Q?AE+N6Ypt56nE4zudFVRMNw9K81dlUZvFHqQnhS8TSnDGRe86HFbaov57hW7C?=
 =?us-ascii?Q?sx2RUAlH4lXEVLUp2GzsKMXRo0kg5TIV4PkybeERyu+6Ej8a0AvQWnEKSGlt?=
 =?us-ascii?Q?rh7G+5Xc3C4gQr1x4taUBJ7cNe6CGjEuuc7k9gD6A7h3VJZZkBc2T4Dodijv?=
 =?us-ascii?Q?TCofZnF0IJ7LqFU/3YUEJVf2khfpLuN6L9QG0twTe/UgpaRoaIKQ9LmX+MQp?=
 =?us-ascii?Q?GyC6uydF5dIQvnJgajeKnvng8QL5JONJCO1b+5Fmks1PcUn88dlX0P0g7011?=
 =?us-ascii?Q?vSXr3KBm/mawTVZZUv18TxAA6CkDjosHNvdtP9YUeICAeIwqa0os2QoEGnwv?=
 =?us-ascii?Q?XcFZ2RVakhH2EPhU+G39fije0lfLRvpfVL4muUg5PW2ZSkby2948/OYcwNuy?=
 =?us-ascii?Q?u60/o41Wrg1RAwa6MKtf8wNasBwHaPt+Vs4oHVw8BtVl+ml7RGAoLngTWVnl?=
 =?us-ascii?Q?X6wBfvQ2dytdcUIEZSpMA7UT2pcvwfI1llGhe4nFHzXQU+0vR044QBy23shp?=
 =?us-ascii?Q?UZ8dTV6vYEO+xPsE9Gsq1J1pFZbdnq/VgBMQmypKT09Dvd0uUOMoKCjghQpZ?=
 =?us-ascii?Q?9sTUlu4RVEHFsTnvdWIQUaVyGRn82gQI4SP633jPh2iVd3+QJ/hvClhBv3J4?=
 =?us-ascii?Q?8mIWAySFeJLsugMSW6Fwc2UL371v01x8sJ1Y6b9plFF6gL/oBp6/MRjcTKQi?=
 =?us-ascii?Q?rkYaIXuhu7wyW6JS91bz7TEb5TyAUevqmHFzWDzMwXb0m0whLnb0nvjw315d?=
 =?us-ascii?Q?UJELZeoorbP0n/IfIEqczun4DHNoHoBb72XHpsd2soXda/G3gfQWCxv4fgmx?=
 =?us-ascii?Q?EekGvcJ61MP3e5KwzqNU7E1+NY+ybvo=3D?=
X-Exchange-RoutingPolicyChecked: RpZPsvuxAf1jaGjF3ZWu/HmGE2yAx+NnxpBMd0uejgoGOgyc3IzsGcQhHEE5muITzicQPUWYXdMeToqnU8GCNyR/ubO5CsOI3ejhJkdzLZ6T/YHa0GvMjBgLsYOZnM6rj27gCZ4Ql5mAwzY/cJ+B4A2SNJFHmSfKuS9ys22B3BCRKc6U7XTJHNlp0HcHJ6pU1AfQpru+EW7VxTYYL7KXO0NBHuI2EOX+lsH44Vpl+KnVduykLUZxkqokPrvXT4IbBtuenbBAFjin22Zlm+xGVgiyqW4pf9jdAEkx2AQdyDpsRV9zX43QYOEhqU5ym8upn2YUWF0kzPIDg0Z68eGSZg==
X-MS-Exchange-CrossTenant-Network-Message-Id: e6b2fd4c-3e12-49cb-daf3-08df618ad315
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 24 Dec 2026 06:54:58.6922 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ht9jTQ4mGuw9kzG4aaSFUjTzPwmiwZvOnGuG8p0ibhptW8D3u4rmDG9UzNDZhpgQtGaOWvZGpRULPj/6+L2mZw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7710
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

On Tue, Dec 22, 2026 at 10:25:26PM +0530, Himal Prasad Ghimiray wrote:
> Compute contexts using thread-group preemption can only be preempted
> once the thread groups already dispatched complete, so preemption
> latency is the remaining run time of those thread groups. With the
> 640ms default, well behaved compute work is reset whenever another
> context needs the engine. The preemption granularity is selected by
> userspace per context, so this is not specific to one platform.
> 
> Add DRM_XE_PREEMPT_TIMEOUT_CCS, defaulting to 7.5s as recommended by
> the compute side and matching i915's DRM_I915_PREEMPT_TIMEOUT_COMPUTE,
> and use it as the initial preempt timeout of the compute engine class
> on all platforms, and of the render engine class on GTs without CCS
> where compute work runs on RCS.
> 
> A compute job can sit unscheduled behind another context for up to
> that preempt timeout, so default the compute job timeout to the preempt
> timeout plus one second, but no less than 5s and no more than
> DRM_XE_JOB_TIMEOUT_MAX, to keep it from being reported as hung (8.5s
> with the defaults).
> 
> On GTs with both RCS and CCS, GuC may run them one at a time, so this
> value also bounds how long the RCS TDR waits for a job that has not
> started before escalating to a GT reset.
> 
> Both can still be changed at runtime through the sysfs
> preempt_timeout_us and job_timeout_ms knobs.
> 
> v2:
> - Also apply to RCS on GTs without CCS
> - Add Kconfig range for DRM_XE_PREEMPT_TIMEOUT_CCS (Sashiko)
> - Round up the derived job timeout using the margin define (Sashiko)
> - Update Kconfig help texts (Sashiko)
> - Use DIV_ROUND_UP_ULL() to avoid a 32-bit overflow (Sashiko)
> - Mention the 5s job timeout floor (Sashiko)
> 
> v3:
> - Split up the default job timeout computation (Matt Auld)
> - Document that this bounds the RCS TDR hold-off (Sashiko)
> 
> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/Kconfig.profile | 26 +++++++++++++++++++++++++-
>  drivers/gpu/drm/xe/xe_hw_engine.c  | 28 ++++++++++++++++++++++++++--
>  drivers/gpu/drm/xe/xe_hw_engine.h  |  5 +++++
>  3 files changed, 56 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
> index dd3985e502b8..3ccd4fbb73db 100644
> --- a/drivers/gpu/drm/xe/Kconfig.profile
> +++ b/drivers/gpu/drm/xe/Kconfig.profile
> @@ -16,7 +16,8 @@ config DRM_XE_JOB_TIMEOUT_MIN
>  	  job_timeout_ms knob, regardless of privileges.
>  
>  	  Note: the job timeout default (5000 ms) is hardcoded in the driver
> -	  and is not configurable here. Use the sysfs job_timeout_ms knob at
> +	  and is not configurable here, except for engine classes using
> +	  DRM_XE_PREEMPT_TIMEOUT_CCS. Use the sysfs job_timeout_ms knob at
>  	  runtime to change the engine-class default.
>  config DRM_XE_TIMESLICE_MAX
>  	int "Hard upper limit for timeslice duration (us)"
> @@ -52,6 +53,29 @@ config DRM_XE_PREEMPT_TIMEOUT
>  
>  	  The range userspace may write via sysfs is bounded by
>  	  DRM_XE_PREEMPT_TIMEOUT_MIN and DRM_XE_PREEMPT_TIMEOUT_MAX.
> +config DRM_XE_PREEMPT_TIMEOUT_CCS
> +	int "Default preempt timeout for compute engines (us, jiffy granularity)"
> +	default 7500000 # microseconds
> +	range DRM_XE_PREEMPT_TIMEOUT_MIN DRM_XE_PREEMPT_TIMEOUT_MAX
> +	help
> +	  Initial preemption timeout (in microseconds) for the compute engine
> +	  class, and for the render engine class on GTs without compute
> +	  engines, used instead of DRM_XE_PREEMPT_TIMEOUT.
> +
> +	  Compute contexts using thread-group preemption can only be
> +	  preempted once the dispatched thread groups complete, so a short
> +	  timeout resets well behaved compute work under concurrency.
> +
> +	  The default job timeout of these engine classes is this value plus
> +	  1s, but no less than 5000 ms and no more than DRM_XE_JOB_TIMEOUT_MAX.
> +
> +	  On GTs with both render and compute engines, GuC may run them one
> +	  at a time, so this value also bounds how long the render TDR waits
> +	  for a job that has not started before escalating to a GT reset.
> +
> +	  It can be changed at runtime via the sysfs preempt_timeout_us knob
> +	  and must be within DRM_XE_PREEMPT_TIMEOUT_MIN and
> +	  DRM_XE_PREEMPT_TIMEOUT_MAX.
>  config DRM_XE_PREEMPT_TIMEOUT_MAX
>  	int "Hard upper limit for preempt timeout (us)"
>  	default 10000000 # microseconds
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
> index 7f304b9fe0e1..2056a5f1e354 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
> @@ -516,6 +516,7 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
>  				 enum xe_hw_engine_id id)
>  {
>  	const struct engine_info *info;
> +	bool compute;
>  
>  	if (WARN_ON(id >= ARRAY_SIZE(engine_infos) || !engine_infos[id].name))
>  		return;
> @@ -545,14 +546,35 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
>  	hwe->engine_id = id;
>  
>  	hwe->eclass = &gt->eclass[hwe->class];
> +	/* Without CCS, compute workloads run on RCS */
> +	compute = hwe->class == XE_ENGINE_CLASS_COMPUTE ||
> +		  (hwe->class == XE_ENGINE_CLASS_RENDER && !CCS_INSTANCES(gt));
>  	if (!hwe->eclass->sched_props.job_timeout_ms) {
> -		hwe->eclass->sched_props.job_timeout_ms = 5 * 1000;
> +		u32 job_timeout_ms = 5 * 1000;
> +
> +		if (compute) {
> +			/*
> +			 * A compute job may wait out another context's preempt
> +			 * timeout before running.
> +			 */
> +			u32 preempt_ms = DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS,
> +							  USEC_PER_MSEC);
> +
> +			job_timeout_ms = max(job_timeout_ms,
> +					     preempt_ms + XE_PREEMPT_TIMEOUT_MARGIN_MS);
> +			job_timeout_ms = min_t(u32, job_timeout_ms,
> +					       XE_HW_ENGINE_JOB_TIMEOUT_MAX);
> +		}
> +
> +		hwe->eclass->sched_props.job_timeout_ms = job_timeout_ms;
>  		hwe->eclass->sched_props.job_timeout_min = XE_HW_ENGINE_JOB_TIMEOUT_MIN;
>  		hwe->eclass->sched_props.job_timeout_max = XE_HW_ENGINE_JOB_TIMEOUT_MAX;
>  		hwe->eclass->sched_props.timeslice_us = 1 * 1000;
>  		hwe->eclass->sched_props.timeslice_min = XE_HW_ENGINE_TIMESLICE_MIN;
>  		hwe->eclass->sched_props.timeslice_max = XE_HW_ENGINE_TIMESLICE_MAX;
> -		hwe->eclass->sched_props.preempt_timeout_us = XE_HW_ENGINE_PREEMPT_TIMEOUT;
> +		hwe->eclass->sched_props.preempt_timeout_us =
> +			compute ? XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS :
> +			XE_HW_ENGINE_PREEMPT_TIMEOUT;
>  		hwe->eclass->sched_props.preempt_timeout_min = XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN;
>  		hwe->eclass->sched_props.preempt_timeout_max = XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX;
>  
> @@ -1027,6 +1049,8 @@ int xe_hw_engines_init_early(struct xe_gt *gt)
>  
>  	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT < XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN);
>  	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT > XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX);
> +	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS < XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN);
> +	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS > XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX);
>  
>  	for (i = 0; i < ARRAY_SIZE(gt->hw_engines); i++)
>  		hw_engine_init_early(gt, &gt->hw_engines[i], i);
> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.h b/drivers/gpu/drm/xe/xe_hw_engine.h
> index 33d787636654..b08194e08006 100644
> --- a/drivers/gpu/drm/xe/xe_hw_engine.h
> +++ b/drivers/gpu/drm/xe/xe_hw_engine.h
> @@ -38,6 +38,11 @@ struct xe_exec_queue;
>  #else
>  #define XE_HW_ENGINE_PREEMPT_TIMEOUT (640 * 1000)
>  #endif
> +#ifdef CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS
> +#define XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS
> +#else
> +#define XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS (7500 * 1000)
> +#endif
>  /* Slack for GuC to reset a non-yielding context and run the waiting job before its TDR fires */
>  #define XE_PREEMPT_TIMEOUT_MARGIN_MS 1000
>  #ifdef CONFIG_DRM_XE_PREEMPT_TIMEOUT_MIN
> -- 
> 2.43.0
> 
