Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3986D606A32C
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 13:47:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gq3hIQsG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E550F10E126;
	Tue,  1 Dec 2026 13:47:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 975F010E126
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 13:47:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796132823; x=1827668823;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=fdEd+0foFlcSFJyy9gqG+wxNEN10olK3zM2bYGYluuQ=;
 b=gq3hIQsGXGAjJ+Q/3e7DUnS9cWGu+GdIcGvnmEGl+Rnclx9APTqWKqql
 2b6mtiwTGLiNZSCIhWhV9xzzHoZdxdTZDDMmZHWPzHlQYAsgkW2cohlgF
 WCciQw3acqp08iYha5yT0xVGuywtvyRpD2J6J/jQxD7gSIWXD6ZwYPLu9
 KW792B25PUhgieKIO44if2eb3gaCa5mDEBBbCesO9928uKg65LUghfodp
 54W5ChjU+RFC/P6/tWGhN83RYDAPc4V89UWT5mDYd94w/Hri4rn6QP05o
 vD/IjBi6soLYoc4ds+/lURipqZbq4Mh7WMTomRrRudDg8t7ioo3+Hz0Yd A==;
X-CSE-ConnectionGUID: nbfVUQHjQJSPGAlEAniWIg==
X-CSE-MsgGUID: xsNCg1gwT2WhHRoc/kaqWw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5000903"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5000903"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:47:02 -0800
X-CSE-ConnectionGUID: 9ChaBpOvQO+DR7H9Sppxaw==
X-CSE-MsgGUID: 7nD+vCFGQRy7eh5o5mGTcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13026851"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:47:02 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:47:01 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 05:47:01 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.52) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:47:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Gl2yTV2ubUczbUi1MHB1h8H9zDWAIm90pjv78pcNNnb7Qu0DJTRryaaDVXHoF+FYIu8G0pX57QKSQ1OjjQenGEbmKnpE8mh2qp/uTmx+eIJqgX0jTN4Cjm8jJm16Wrqf6eTSW1gPQvncIkuuyBpgDT4i+6dKFcXNr1DU0pG+K1GafulsPJuPVzKkLtnXzKlwL5EUaF8Qsmu10CdUpr7Uoz3yU9MVnsGzHzNtXnTARIMd9hd//TJbICFj6ZJCEewPJrlF+CofcRZcGHGVFSzzIg3vMCQVtr1IX59XCGN+tAKlEUJF4t6/x2K9hrij2ujg/8c3agmFb8snODVWAdaM0A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fdEd+0foFlcSFJyy9gqG+wxNEN10olK3zM2bYGYluuQ=;
 b=oXVy0nDq1f57rapFivgmTGGzPuKZQRJJuEbqCyc8d7/idGPTssyciLpZl7kxqZKse4KLxkmLmmOhWrgDAxTNE5UcRRvUj1Tqpx4VDKZ12VYNBg47yAp4tOvprx54YiSHK/wSjGY6t/4rqc+hrVVUkJL0YI8KgT+VmWT8uyD+NscJX80FIO+S4tn6TMF0y64keItFWzKJObChqKqeYl9K3C85IUBinmiixIACvzSeOon1KEYSVsg7/xrjG/e5IharD1d/IZfBSRWslkVywpIrwU7aRvOzKUkBmoKGr+zv9+ymfjbLVGJ/dFF1vbzThOUtvfJU+rlaPrwk5vzx40oUdw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH0PR11MB5829.namprd11.prod.outlook.com (2603:10b6:510:140::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 13:46:53 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 13:46:53 +0000
Date: Tue, 1 Dec 2026 08:46:50 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <matthew.d.roper@intel.com>,
 <gustavo.sousa@intel.com>
Subject: Re: [PATCH 0/8] Set up for debug configfs group
Message-ID: <aw7PyosOv_iUaC8A@intel.com>
References: <20261130232438.584409-10-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130232438.584409-10-stuart.summers@intel.com>
X-ClientProxiedBy: SJ0PR03CA0031.namprd03.prod.outlook.com
 (2603:10b6:a03:33e::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH0PR11MB5829:EE_
X-MS-Office365-Filtering-Correlation-Id: 6e176e74-c264-41cb-e8e4-08df4fb18e86
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|6133799003|261009221227099003|261009223027099003|261021123027099003|261021121427099003|261026121527099003|56012099006|11063799006|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: tBWgDBT0P+lGbsqLNRA+p9eo3Pa4VENAFW/zshV3wroPGX+zjd5O0FBPO1iIT4VBNkJStABLAkKENU9Fnbc1mtH6BYBtQJpBGF9o0d1Jm0HqpcJF+S29vLqUf9lgLPGBHb1tE83KBqgbDed/eHcCQ7ol4SbMk3rS3FyUgD3cKR5oYmnRBzs0GBdmgXcEc7xFi62LwOVSZNsDBYbm72PuZb5nD/jGpTnyOtPBVKSx5kjwhsEuB1O4xcZ9wfqAPH99DKRNUbjEWsfYX3EYGHZF/tIdfSXO3WwxeBFScBi4miE8Yc6NCXCBss5DvyKMv/2Y3g2aQsFGrq5HtDtaFxIl0oar1ylQsu/S3koWMBJ1/GbTTrRoXK1xK6vXDwHFMkabeZcnqNCWoCaMp7OrFIjhIY/frx/2GaH3lf5h9rdAExsb+/HdwURtMNLrjWjKpMb7Fxo69bw9pO3ly/5OnhnOAEjqhdQuKWStE2EqOk72MiqyCcmjtWVwFFXrvE7Kxd6TEEk6U31m8o1lzKqrIDQulGiKhn4jXx5/8wFoSoZjzt+LtuPJjTwmsfSpzC0e1jkR/Hf6zfV7n+lgCvpNj9UzQC0BkQ7P//z8R6erJxjxQfmWH9oaC63BdgTYyJX7ib7R
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(6133799003)(261009221227099003)(261009223027099003)(261021123027099003)(261021121427099003)(261026121527099003)(56012099006)(11063799006)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?OhSu0HPGp1DXoQozXiSdevg38flleR/5Gxj/ZmkBk8lU8nTk6GQ58BV3XT9f?=
 =?us-ascii?Q?cNJ2dfV3Ram+fX9Ek6LxzCfCKKtgy5Ojj+HFsWQmOEJXc/VqWHp1CBzJzybC?=
 =?us-ascii?Q?M36SE1zY1BTDrZMdubd3vy0zHB+6ikLmRFbVOw0ueFotG3DGkJ1TA9XAhnzN?=
 =?us-ascii?Q?XC9Lu6ixFxstu9PmmcfmF81wW5vFZgEqk21BMuBQfHmTpZTzGDDzMsIHUixX?=
 =?us-ascii?Q?33UpM/mIzzHPrm6LsnMWajCv2o2AmqnewofzPZqeoVq/uX+mel2/YNWyfhxb?=
 =?us-ascii?Q?SDA2EGXjGh3FDkV1Uxd0R5F6c9cmJKbGv8QPAEyqSXumae7HprgaF0Ncstan?=
 =?us-ascii?Q?pirPDd+qjP+B3W7HQYZx1On6K/KrZK/iyO/wH5blime/fj/MMUhgh1auL3Wk?=
 =?us-ascii?Q?QQMjAz8qPxKR4PuT1j0kA17vjqqCOH/Ol2FbWy8dFccoliybIBJAwv0V2ANy?=
 =?us-ascii?Q?Klz9qHcSc08g0axSm0GLwWPqbocYa+QulNclQipeGuSEoR6P+Epqq+o7Pyl+?=
 =?us-ascii?Q?EwSmKUYAxM6ICVKZktYgNDz3Ob1pLdxNa5uxQVv+12lOfKe2s4/yQbJBs+aa?=
 =?us-ascii?Q?5R5+pzN99aS1TSWTi0G6d4TAA8mR2h1HuTGdw9HscEXYhJrLhiq1bZO/NJO4?=
 =?us-ascii?Q?BP9ZdqBdlydC89NHtoj43qJNsHjy9uB3WRFRABIxYzRx90iaVLFflnBEfccQ?=
 =?us-ascii?Q?HF2y8Bg1jpGkyczhsxwKrodhKfQ4Iyd9xE06eCueEWkTQwCgdt1RSs8vMItM?=
 =?us-ascii?Q?+An8ftoEJg4C2Jw1z+0oQNDGdF5+vPn3REv6IPd3+hSDXbrokADpNUJTAeCd?=
 =?us-ascii?Q?rkMKHfkoqkSO50P8L+vtWc5XcCA7DHHvAf7vzXAg4SHl04d+L8eBvBPwJzCX?=
 =?us-ascii?Q?ctD7EkXCzfWAeA65zssVs5YnFQy4YfzkPaVeVBau4IS/bESmepTrROxcFHge?=
 =?us-ascii?Q?csCL3H52nTbaMPIZ9ZMrQbXSRkaTNEf577FAG33jMx1InLRuA3j3QjrtzhQ+?=
 =?us-ascii?Q?VcibEs9LhMYvwC8ppUFGHGVafjx/P3QKsXDAUJ3km/0LNCldLTWb1oWcfyI9?=
 =?us-ascii?Q?zduyzsxqnCYhaoL4+ZFhCB8m7lso1CTyU2BV+gNqC7UZRjsnyw3Y3qeH3cTW?=
 =?us-ascii?Q?lwxDi+2lCv+JXlK3eC+KG/hDOFbl3JQV9GgwR+hD5QrWDgsf/TqGi2oqW+2o?=
 =?us-ascii?Q?8PVDQfUt1mtGIjH7I17DNMvetDNCHR0DZ5P7Wn8pcAvbsI+NQ+1W1JMwFnfC?=
 =?us-ascii?Q?cNTvR7dEUieE6OUmqmbY2neDC28DeF05z2cc7uSAWvbUkCkuX88vBSVByont?=
 =?us-ascii?Q?i2pcRmIU7VoXr7cQOjsAo/BUipXnylNs08k9JEk9mvMpMWAxvOQoUEkCws2i?=
 =?us-ascii?Q?+09XniZJ8L3ui/wrv6Bq3YgI+3uL3lFVx4h7BROO2MBL0+wpiUTeH/puzSQM?=
 =?us-ascii?Q?5Ow7ndmFEGpno5+nTEb1mTAuDDsGRl6tM5yyvXcLG89rmPUd3/iteWqy3JWf?=
 =?us-ascii?Q?lwu8c5CYqFUQTOVH14BNODQUx6unkZKXHpiDporvblNDMvXLYUyhP0YafnmU?=
 =?us-ascii?Q?jYVgK9EwvKQykGkWCjC2Qq/XOhyqBxQRsNv42hlsXgcNmRJMaFq9VA2cHUgk?=
 =?us-ascii?Q?CGpfu+L3zdCzZznQ57dAq4li7eFSx9OiOgeiVo2vuJfqSf2gZfkqFRTQzA/m?=
 =?us-ascii?Q?ukkgwtKPgCNMXGjsZU57viX6kOqRe0CD+hShs+mxi4GbVwPf0WvFW3YG/s0e?=
 =?us-ascii?Q?QWFzWycLAg=3D=3D?=
X-Exchange-RoutingPolicyChecked: QVQ7csnXDc5Cut4bFgcaoVlRvQlJiJgnD39b+XI5L5xo+OTvn97lWIXDmuNJX1UWYc3KfI7CS3zjnHQp12lJNaWMV3YsKPGDvhhr+qQ0asEJkfYXVWHVwzGIIYzqVw3hHpIcB1wURTWGWjGOSCTccZYMjFNtqCedkWo9H791hokIHddFlFoswZ0RpFggpTJQIC5MfJFfYbj4I45qhkMIEjOzEUOHbA4CTtPZla1qGFvqJrV5ZyPwYz5uxNM/8QHDpYUecL4tMCJPSax5pAQVd7ztxevbdthANL3PzlOAVZkugbvbaNfKb7HH8xQ9IR6I8frCdGcuK5cGw12/YKk6DQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6e176e74-c264-41cb-e8e4-08df4fb18e86
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:46:53.1458 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6cdFL8Q++3xm8ctiMOy1TtK0z7zNSFDY3RoyO5xZlYJccnvv9DIDkmoIa7GtBQgr4Bei+2BGyKd1syIEj8JfTA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5829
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 11:24:38PM +0000, Stuart Summers wrote:
> Splitting out patches from [1] which have already been
> reviewed to get CI results and get these merged. I'll
> send out an updated series with the rest of the patches
> after.
> 
> Note that I removed the "Assisted-by: LLM" attribution
> per latest requirements. I also made some minor changes
> around the rebase - mostly dropping the fallback functions
> since those were removed. There was also a new function
> added for the disable vram page offline configfs, so that
> function was rebased in to this series as well.
> 
> Everything here has an R-B already.

pushed to drm-xe-next. Thanks for the patches

> 
> v2: Rebase and add the new force_ocode_load entry to the
>     various refactors
> v3: Don't check CONFIGFS_FS since this is now always
>     selected for xe
> 
> [1]: https://patchwork.freedesktop.org/series/165879/#rev10
> 
> Stuart Summers (8):
>   drm/xe: Guard configfs attribute reads in getters
>   drm/xe/configfs: Fix out-of-bounds read in parse_wa_bb_lines()
>   drm/xe/configfs: Copy wa_bb out under the configfs lock
>   drm/xe: Invert vram_page_offline configfs attribute
>   drm/xe: Make survivability_mode configfs attribute a bitmap
>   drm/xe: Sort xe_config_device fields
>   drm/xe: Split out configfs data structures
>   drm/xe: Add a new debug focused configfs group
> 
>  drivers/gpu/drm/xe/Makefile                |    1 +
>  drivers/gpu/drm/xe/xe_configfs.c           | 1364 ++++++++++----------
>  drivers/gpu/drm/xe/xe_configfs.h           |   37 +-
>  drivers/gpu/drm/xe/xe_configfs_debug.c     |   14 +
>  drivers/gpu/drm/xe/xe_configfs_debug.h     |   13 +
>  drivers/gpu/drm/xe/xe_configfs_types.h     |   59 +
>  drivers/gpu/drm/xe/xe_lrc.c                |   38 +-
>  drivers/gpu/drm/xe/xe_ras.c                |   18 +-
>  drivers/gpu/drm/xe/xe_ras.h                |    2 +-
>  drivers/gpu/drm/xe/xe_ras_types.h          |    4 +-
>  drivers/gpu/drm/xe/xe_survivability_mode.c |    7 +-
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c       |    2 +-
>  12 files changed, 831 insertions(+), 728 deletions(-)
>  create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug.c
>  create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug.h
>  create mode 100644 drivers/gpu/drm/xe/xe_configfs_types.h
> 
> -- 
> 2.43.0
> 
