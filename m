Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA6BE60A2609
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 14:05:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VWV9u0XA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A37BA11294C;
	Wed, 16 Dec 2026 14:05:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0DBC211294C
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 14:05:44 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797429944; x=1828965944;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=M9x5CXZ8alerzBe6VV875bGDS8rp+yeNIXjkUQ1+3WU=;
 b=VWV9u0XA0lkXKTyQXnYvzdDuc3zmC+8VfEQnkmBP5ZCiyZQ9TYyWoPuU
 NL4wVVYdkfHwSyVj7AnWEZnXlP/J3L19dj211BfaPbPTOUy6P8alyDgB9
 4MnDssDcWisJYEidC2UwwS8cVaqx9rsiu5IdTq1DJ6anFQtefjEx2/DYy
 hSrZPx9VADN5goR8EW7Bh3xQTjoQ2TiapYZzVotA8RpQfT3kph5aR747U
 KgN/gpy7G5ycgULthKd1CAfbvzMCvYsg9tCGCzSb9JM6sxMfCUrhryE8Y
 EI1C80MYyTebRfw1BIM59luVK2qZpBHKSzn+OjhKiprnW1TEpvGLzSz36 g==;
X-CSE-ConnectionGUID: HY5OPQeSSC6skm+YSBO77g==
X-CSE-MsgGUID: ZWwX+Lo8RHeYDHF+g2+VAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6557571"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6557571"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:05:42 -0800
X-CSE-ConnectionGUID: z1h1llD5RrKOMHP9NCqpqA==
X-CSE-MsgGUID: 0g5Gt5bOSOmIK6a+HLdAHg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="8878139"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:05:41 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:05:40 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:05:40 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.23) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:05:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=d6C5htU89b6c0xt8bdGC49f3rBwx5wexgtNAX6QKn2pj0kGIE2LqXq80FkCyLW88ssztgjL6wGRVrlsSWW/tdd2+qGTgETmdaLqo5Ahc5FcqOO5MO4xSTKNbowowRns4VNEXo76gAmqA2bzH5ZhHAGK0EGpwnrakiE6vLfgIHL9W3toKTThC00t6RDo5/FDHPGBa7Ey6/PGiYhhQ0QuXYiZvF5evfnQuNqQYjJbf9GBGxPE5iekHwLK1Ff3RqNpPmRkAuHKRXls78+NSryMhl6jzu/MLaqQosJymQnKMHjFyflcejczPEGO/cVTaN5Yv+X8Oh14WMgl95R/YyDY5tw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=M9x5CXZ8alerzBe6VV875bGDS8rp+yeNIXjkUQ1+3WU=;
 b=uywwKV+5B38lbFCLDG3vsG4F4uzv/QgCu+k+SraaS7FreH/CBtQ3dLS2kp2tlfJN920OXc0gvfO60RpaUzeRgrDZmhkyMh12b0TBJJnM/hxXOEcZRPZtYYChCpulQ0B4/142c5SE7AsGSZ8B6HF0as3R/6SA6BCV0uTvmx1UYEBoDJjcG+uLgGHUCBzvBDwAjRLDEgxZcUwNFxdW53w/OK274jxxzpWGCX4gy8e+Wc9yZ1nxgZIGu5kSnd08XHi8JTCo7XAFl1nxYiRDRuwkqV4c7S+GdXu9OWRdzbh5ew6/3riG9O8cRIRzFDFWPaFcKIgI1OfJnCmGXlvnY2AcwA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LVWPR11MB9905.namprd11.prod.outlook.com (2603:10b6:408:3be::23) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Wed, 16 Dec
 2026 14:05:37 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:05:36 +0000
Date: Wed, 16 Dec 2026 09:05:33 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Ryan Neph <ryanneph@google.com>
CC: <intel-xe@lists.freedesktop.org>, Matthew Brost <matthew.brost@intel.com>, 
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Zhanjun Dong <zhanjun.dong@intel.com>, John Harrison
 <John.C.Harrison@intel.com>, Julia Filipchuk <julia.filipchuk@intel.com>,
 Ashutosh Dixit <ashutosh.dixit@intel.com>, <fnu.vishwanatha@intel.com>
Subject: Re: [PATCH 1/3] drm/xe/guc: Fix chunk boundary overrun in crash dump
 check
Message-ID: <ayKarfx5P4FcpdoB@intel.com>
References: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
 <20261215-guc_log_chunk_size-v1-1-5e9ee67f0db0@google.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261215-guc_log_chunk_size-v1-1-5e9ee67f0db0@google.com>
X-ClientProxiedBy: SJ0PR13CA0087.namprd13.prod.outlook.com
 (2603:10b6:a03:2c4::32) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LVWPR11MB9905:EE_
X-MS-Office365-Filtering-Correlation-Id: 572c5ca2-8fd7-421b-fbe9-08df5b7da86f
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|10067099003|261009223027099003|56012099006|261102123227099003|261028144727099003|261021121427099003|261026140227099003|261022075727099003|261021123027099003|261022105027099003|6133799003|4143699003|11063799006|261026121527099003|3023799007;
X-Microsoft-Antispam-Message-Info: DWWOS9bLaF4anY2TchVK3gZlFYgEwUsvI/Y8vg8Wa64SWmohZl/NvdWKvbvd3OYeOb3Q+YDndpwj/nUmz5BXN1KBQZIACKidnmrb1582VkiGfon6M+grordAfCMHhelqLXb6nmmK1fppYOy0SXnBBIqyRMxCrbUvQSAoV5D3oH03jxdmna+GzgphZ5gsfm+ryqWfzYJatfKwMkDnVYd1ny9ztFHt3VYdEqOZU7ShI02coSPrzGJ/t+7psa8ZW1/Vd97HgxljDrFAj7N0smKNAZZGNt5yuGF3StG+JWscfWEsGU6EcIpOVpZmyfo68m6Na37wYYGb6MNQZRSxsiwLF6KM05jljp3qeJnoY7DvKnoqEJ4TiT2fyQgex2UL+mjiCypDbJrBgkGO3ThnZQ1xfpKfe28tbmX+ikFYVwtfOLqe/jV3XXaotWe+UxQNOgXrFf2CJ7xo++bUZG64a9W/p/UQIhT3reh3iDfGXciSOXCDbgrl+nAC3SZUQvq3zlcBmNNFL3bRP7YMLa7eKf+QmXM0Mu8tl2TaiHF6kVO5KvedMD3yE6KCwZr06YlwXUtoPpCSxXU54kdsKqMVemNpx4VBEnbf/uKA0eLYbOXUz5Bdb+MHWctc9EZnlL5mG8IGxtIUV/ggkcJPz+uY7v3OTJoaafkfBIqqd55MPDf8/JQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261009223027099003)(56012099006)(261102123227099003)(261028144727099003)(261021121427099003)(261026140227099003)(261022075727099003)(261021123027099003)(261022105027099003)(6133799003)(4143699003)(11063799006)(261026121527099003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?sbiGErbmVs9w4I8nFzwCGsPNRja7SyzWzxwQcUmhj1FAZhDrsFWrT6VnR0lY?=
 =?us-ascii?Q?rXQ85B6pYb1IyW6wOn5xq5iP17n4pw3sANsT0F+z73uiVGE9JFqa31nl3Yr6?=
 =?us-ascii?Q?E+VmAVVPLdw1Oh2CJjUtQzs4i0ilIMmB5y8EZAggA4wtRAICe5hQkn2UZ0qe?=
 =?us-ascii?Q?56T5jA3EUsYHR3Fc6PXyzuvrWcZtm2L0Yo6gFyAzAZ5FMQElwYKYOEUynnAh?=
 =?us-ascii?Q?EmZn0Umio5Cn1LeYKftwH76StiM71hoc/oFnV6gpKf2FXORVI2+u0yUJ7oud?=
 =?us-ascii?Q?4qrfqLNPi2AAosg6mqp/ix2I79RTSLOBGLd6K680iIH2fh4IKSFShdmchC2t?=
 =?us-ascii?Q?KbizHTHLPRewDg/liFFlSY+GXXhIVfFFad8IYtK0adg93WJaP7vpthQ0hh6/?=
 =?us-ascii?Q?JfQ4ena/HuC3gFppwQtFDX+581XdUTrKzMTcOJS3/cm6IEqy/CFeeHn8lIFq?=
 =?us-ascii?Q?Vv+HOcmhPjjnB4/Z9FvBrnWVjXaSE2spTr0pzH6LxQGoPMGVWhN17NxsBJAt?=
 =?us-ascii?Q?PQWv1ZjlbXoB9pm0Iax3aVENvNdvr6ILdfltEWYwhBJX6ZaPfq/bJeFm3S9L?=
 =?us-ascii?Q?/zgKFLdadDQudIgTlgdH80rC9mLSz1dnwQN+R3JpHkjES79BZ1ZjG61Mh9L7?=
 =?us-ascii?Q?uD4HgFsHFizuybA0BapM4IDc9LAsi5Xvi2lTCtdIMRckymKwlVE/E5yPsm8v?=
 =?us-ascii?Q?xPqS5l4e8J2BX1av7Z6floRjHWVgSGcJbbkVryRCvYzy8TnIiwz2bni70KeP?=
 =?us-ascii?Q?BsvnXumZjvo0OV7iGPcHMYrD6CASlkjUFF9z1ocPyVdjgm9fBotbP9kT76pM?=
 =?us-ascii?Q?A3oc6j95TPunTNnvc6mZQHDJMqG8eXEdpWwg+DCApSDQCpt68apOCoZ+bAGR?=
 =?us-ascii?Q?rD+joXqfmSoL0f1fgNL/1mMS6L5Sb45U4w0D0J9M32G9ZgpYaJ5tBq69x01J?=
 =?us-ascii?Q?sODx9Y3jUIeZfyzVOUpLPYPTn3cgjPGagcUenEmgAC1A01MIJf8FPCvipAUj?=
 =?us-ascii?Q?zu+uKIhn5TsWSZUPXNSHbd59gFSH2grpd0Hm5XWktG+4sIh2ClZ03j9GAjYP?=
 =?us-ascii?Q?DsbDu14+X4ZhbJs1dzuR1axMHKpxIN7CyTGF7vRlHxLvzlYkftz/qaBvUZIK?=
 =?us-ascii?Q?YvaXgHzQ2H77Tq27j51QEGH9EqqNNapn4FPNalwBybUZblF8kRosyjt3DZ38?=
 =?us-ascii?Q?HDCacKs54A3QO+l/6P3zxGg0TiLuuPMOtFintVgoHFZsLQd9gBMQb4S3fW4U?=
 =?us-ascii?Q?MVpAteWIkvhmNdfSjJAkFbLViBLSHSnVhFHzqvc+CS/c2xMf/oyfh5TiK5IQ?=
 =?us-ascii?Q?fHIaT5xGN2ULlw35q25w0JXWbMrBVlfJ52OLXviq7rKpazEbDk/AFX5QH1Zi?=
 =?us-ascii?Q?ebdBvYTncGe1r6uSLIIF1qPypZQNkmh3MUPXkBfALWUgDTjyBjI1ZTXFKH7j?=
 =?us-ascii?Q?YaeG3xJ/mwRLm2uG1GjbWxfEbM4AwSrR6e1sAV5wWmBjv8Eyv3huE5N6CxCO?=
 =?us-ascii?Q?ZYqlXM/aHINMXsh8JWbur3Y/ecjdlMt6TvJ6wO1uz+ceP6ej8N8ssLbNg5t+?=
 =?us-ascii?Q?YmqWOQ8gz6YsG+wJ3/sIg+5kcJFMiYwtQZohPdSucMmNWyZDz1W4H5r85Q92?=
 =?us-ascii?Q?xArERE++vgxXUuuxNC2frZTVf5/tvHEtcpuWtTazSsp8d+/Vg9M3vD1cMZRY?=
 =?us-ascii?Q?I5HxN0nuhG493270Kok8uqZKakg1VxKLrW+5TMLMTGVfkZ0n5Oc9mmZQcOEG?=
 =?us-ascii?Q?VZZAipK+UA=3D=3D?=
X-Exchange-RoutingPolicyChecked: lGYW1WsSuDVXlGO/ZAxt6qm/jOWjwohyTTZ65TTVwPfkO+/hEPeQNs2Ng5QrdlTiMUf4gnc5gx+f449Qqxbm+BOIGHUgdRSJ7WL8oXLnMKUtoFWzyEJcDVdyvKYJ2lCSjKja0RUTDrPbbyNrG8E8h2BeugXZGtZ6C+DHW2tlgZRTVJAIhR7L32DB7uborsHaexzUvYp81K5J+C7uCmvl8h6TBmGx0rs8ygJY9oP+A4kkcPeL0/IO0w9kXIS3BR2sSGDvF506RVztBNvJ7lVoYmrIW5NQeNHWKNYLBrBDPM9zCkl6qqCIVb7UQsJINkkTZuJLu517AbhCCSpaTB0usA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 572c5ca2-8fd7-421b-fbe9-08df5b7da86f
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:05:36.8361 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YdVsU9ru+2YyyDEYXNOA3FafJ0OW9H6gyF/M9FnCC/pUUNlvtGHxTeYWR2Q9E/Wv2FPdMl6dBnbBPds7ZSO8Rg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVWPR11MB9905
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 06:56:10PM -0800, Ryan Neph wrote:
> xe_guc_log_snapshot_alloc() splits the GuC log snapshot into separate
> GUC_LOG_CHUNK_SIZE allocations stored in snapshot->copy[]. While
> xe_guc_log_print_chunks() walks ranges across chunk boundaries, the
> all-zero check in xe_guc_log_add_crash_dump() starts at
> snapshot->copy[chunk_id] + chunk_from and reads entry->buf_size bytes
> linearly without advancing to subsequent chunks, causing out-of-bounds
> buffer reads.
> 
> With GUC_LOG_CHUNK_SIZE set to SZ_2M, the current GuC log layouts
> happened to keep the crash dump section within a single chunk, hiding
> the bug. However, if the crash dump section crosses a chunk boundary
> (for example when using the smaller SZ_16K chunk size), an all-zero
> crash dump reads past the end of snapshot->copy[chunk_id].
> 
> Walk [offset, offset + buf_size) chunk by chunk using memchr_inv(),
> matching the chunking logic in xe_guc_log_print_chunks().
> 
> Fixes: 09fb6bccef82 ("drm/xe/guc: Only add GuC crash dump if available")
> Assisted-by: Gemini

Assisted-by was dropped from the docs in 1e035297ffda ("docs: remove
Assisted-by references"). The tool use now goes in the cover letter

But patch is good and we can remove this while merging it...

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> Signed-off-by: Ryan Neph <ryanneph@google.com>
> ---
>  drivers/gpu/drm/xe/xe_guc_log.c | 66 +++++++++++++++++++++++------------------
>  1 file changed, 37 insertions(+), 29 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 80d80393b05d..fb21874af8b5 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -10,6 +10,7 @@
>  #include <linux/zstd.h>
>  #endif
>  
> +#include <linux/string.h>
>  #include <linux/utsname.h>
>  #include <drm/drm_managed.h>
>  
> @@ -688,47 +689,54 @@ xe_guc_log_add_log_event(struct drm_printer *p, struct xe_guc_log_snapshot *snap
>  	return size;
>  }
>  
> +static bool
> +xe_guc_log_has_nonzero(struct xe_guc_log_snapshot *snapshot, size_t offset,
> +		       size_t buf_size)
> +{
> +	size_t chunk_from = offset % GUC_LOG_CHUNK_SIZE;
> +	u32 chunk_id = offset / GUC_LOG_CHUNK_SIZE;
> +	size_t remain = buf_size;
> +
> +	while (remain) {
> +		size_t len = min(GUC_LOG_CHUNK_SIZE - chunk_from, remain);
> +
> +		if (memchr_inv(snapshot->copy[chunk_id] + chunk_from, 0, len))
> +			return true;
> +
> +		remain -= len;
> +		chunk_id++;
> +		chunk_from = 0;
> +	}
> +
> +	return false;
> +}
> +
>  static int
>  xe_guc_log_add_crash_dump(struct drm_printer *p, struct xe_guc_log_snapshot *snapshot,
>  			  struct guc_lic_save *config)
>  {
>  	struct guc_log_buffer_entry_list *entry;
> -	int chunk_from, chunk_id;
> -	int from, to, i;
> -	size_t size = 0;
> -	u32 *buf32;
> +	struct guc_lfd_data lfd;
> +	size_t size;
>  
>  	entry = &config->entry[GUC_LOG_TYPE_CRASH_DUMP];
>  
> -	/* Skip zero sized crash dump */
> -	if (!entry->buf_size)
> +	/* Skip zero sized or all-zero crash dump */
> +	if (!entry->buf_size ||
> +	    !xe_guc_log_has_nonzero(snapshot, entry->offset, entry->buf_size))
>  		return 0;
>  
> -	/* Check if crash dump section are all zero */
> -	from = entry->offset;
> -	to = entry->offset + entry->buf_size;
> -	chunk_from = from % GUC_LOG_CHUNK_SIZE;
> -	chunk_id = from / GUC_LOG_CHUNK_SIZE;
> -	buf32 = snapshot->copy[chunk_id] + chunk_from;
> -
> -	for (i = 0; i < entry->buf_size / sizeof(u32); i++)
> -		if (buf32[i])
> -			break;
> -
> -	/* Buffer has non-zero data? */
> -	if (i < entry->buf_size / sizeof(u32)) {
> -		struct guc_lfd_data lfd;
> +	size = xe_guc_log_add_lfd_header(&lfd);
> +	lfd.header |= FIELD_PREP(GUC_LFD_DATA_HEADER_MASK_TYPE, GUC_LFD_TYPE_FW_CRASH_DUMP);
> +	/* Calculate data length */
> +	lfd.data_count = DIV_ROUND_UP(entry->buf_size, sizeof(u32));
> +	/* Output GUC_LFD_TYPE_FW_CRASH_DUMP header */
> +	lfd_output_binary(p, (char *)&lfd, size);
>  
> -		size = xe_guc_log_add_lfd_header(&lfd);
> -		lfd.header |= FIELD_PREP(GUC_LFD_DATA_HEADER_MASK_TYPE, GUC_LFD_TYPE_FW_CRASH_DUMP);
> -		/* Calculate data length */
> -		lfd.data_count = DIV_ROUND_UP(entry->buf_size, sizeof(u32));
> -		/* Output GUC_LFD_TYPE_FW_CRASH_DUMP header */
> -		lfd_output_binary(p, (char *)&lfd, size);
> +	/* rd/wr ptr is not used for crash dump */
> +	xe_guc_log_print_chunks(p, snapshot, entry->offset,
> +				entry->offset + entry->buf_size);
>  
> -		/* rd/wr ptr is not used for crash dump */
> -		xe_guc_log_print_chunks(p, snapshot, from, to);
> -	}
>  	return size;
>  }
>  
> 
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
