Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01C53606A31D
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 14:18:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gFq2vkvo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B114911296A;
	Wed, 16 Dec 2026 14:18:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C57F511296B
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 14:17:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797430678; x=1828966678;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=5tU2VFeIwYHNZYPjIxAqW3Z9uboTJMOvrx+euOViMuk=;
 b=gFq2vkvoAoFOq2liYUpb3vgKB3XORoa/xSJpIXb4+AAq1Vqn8B0ff3iL
 VaN6l4LRe+eUZpDNkpm0foVLtI66l94Lxeg3EO9IoFC6cB13w6rDGfXaP
 7Aet1c08c6o243m9Os+uVTlmQCuTBOZZDNNG/sGVG73zTsQ6e0IimItHF
 ElvOC/SP1VlEKCCEkvy/j3MMN73sYMChU2+wuOg9Vfd3dGmnqUh7lm+33
 IpgOu1hEhTku0jgq5jk/dLSlr4MY/n+fW7c3fSLdLf0nsBVGfG96+gRBd
 Gqtex1szrfaPfHLeGV4iK62CHkAqf4wBpjth7XaFeqnstSSXhXLRxBf7e g==;
X-CSE-ConnectionGUID: p1Ow3xk7TZORN4Ift7fsVw==
X-CSE-MsgGUID: VAIjoHgcScWGPUZcUaYuvA==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="154393"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="154393"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:17:57 -0800
X-CSE-ConnectionGUID: v7bPP2YPTqmrkapVk46kTw==
X-CSE-MsgGUID: gubytOpoQxW0+JS3jAU7dw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17304402"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:17:57 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:17:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:17:56 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.59) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:17:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KsBgLBti/Gpcme52gAuQyhtKaIIHiI/PeKNf0oA6XPT5ogw6LIHnFnlt2bNfORuIDBUBF6Zq9sedDrWqubA1kSEFpiJZQcJ/HPG11Wmuj90ri9GBhqhE9Wk3SNEADB+uNhJodb7zy7ZEBaarCSugn7J6iH1RWRXjQ0ndlFUMbz/Ij4mtubLpFurAo9TDYJ8lCPyIXDeNMo+ety/VSMOfBFzTFTb4piOplhtUXozGlbwz21J89cewmnfEC5fdSMetrlgn350VckF1TX2CuTrSfq+JywwYOMpGlx0DNDoOlvsEMNGK/6C4keCXBjzLR0M2tHW7aounYKud6m5wD6xJOw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=zrmpbLIpAUTAnarsVfH8ociqllGLJocCo3c+v7Tp8p8=;
 b=incOCbOXJOjs0wiL5LMaNgWZBruwiRLPvJFlwK+xz/FGnO6jldbvolGlz6d1SJ6gnLMNRIsGW9PXL/eS+tsqdnqltksIeQHcWRcwks8w8GTnzIlWLwZnjGc4K7j/RvTuO6G0QQJe6bSqgZhc6FcACHoR1Qe4LfDspw7j3RsRZK3KD8lE3IWxNr5lu8Ew79v7URZ/PTLmN+pAlGYxmjXBLQWF4SxC6RVD2vt963aj+va3yrJXNMJK476hv+6+XGrPn3+Fn7/r5hQ9zpKoQomWxWI/PvX+UUcH5Xk2fVabX41lFA2dOIMRpL4tsvpgEnTGCeqEIUwgE1xTVxExmUwH5Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB7529.namprd11.prod.outlook.com (2603:10b6:8:141::20) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 14:17:51 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:17:51 +0000
Date: Wed, 16 Dec 2026 09:17:48 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Ryan Neph <ryanneph@google.com>
CC: <intel-xe@lists.freedesktop.org>, Matthew Brost <matthew.brost@intel.com>, 
 Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Zhanjun Dong <zhanjun.dong@intel.com>, John Harrison
 <John.C.Harrison@intel.com>, Julia Filipchuk <julia.filipchuk@intel.com>,
 Ashutosh Dixit <ashutosh.dixit@intel.com>, <fnu.vishwanatha@intel.com>
Subject: Re: [PATCH 2/3] drm/xe/tests: Add KUnit tests for GuC log crash dump
Message-ID: <ayKdjOCeeMinCdpJ@intel.com>
References: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
 <20261215-guc_log_chunk_size-v1-2-5e9ee67f0db0@google.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261215-guc_log_chunk_size-v1-2-5e9ee67f0db0@google.com>
X-ClientProxiedBy: SJ0PR03CA0288.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::23) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB7529:EE_
X-MS-Office365-Filtering-Correlation-Id: 763ce88b-8cc9-4e34-c848-08df5b7f5e71
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|23010399003|366016|1800799024|56012099006|4143699003|11063799006|261009223027099003|6133799003|18002099003|22082099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|261028144727099003|261022105027099003|261022075727099003|10067099003|261022115727099003;
X-Microsoft-Antispam-Message-Info: MXkDi84iHua7Ml6ipVofretEIfRMgRZkAbCixxH5Q9H3+zBEn3H9msjvwZZKr0PhgNoVUSlXskmuB56Pp8C4NMuVC1S4qvgL+w5v/shK+sae1sIS5XaIwk8RHHAzBarhdHLdWfEjMMn60xH6Z6gfDp2y4GKcIRnj4ljVL7EtAS57DPhen6G3Qw7d6bL+TuORwa9tm6FmUASv7ps2gEdZrhw6VtIMoS5TjDIFGuEtoDKPJ5Snx+Wdi9nrAYkAnAmmA3Itd3ZprutCnuEiBqpJwLQXKBsdNWWUPZZk1fNO2GI8MEFT029e0T7HzJydhQ4vtFu2IVdf3D4+izagx01sKHEjO9n2VeCDOLywRPlBHcJd0Fm/ADhY8D3WHWPQq3LjF49Rw17psh9DrkmMBjTsizZo1bSbcuOyDqUcGDYKOOW9Dkn2UY2kUzzAYha9l0TZcV8c4YxpZw+GvqjDSVaB8RE7dovU9Lbk5bVFQuacFTqnm6V9ewE0VdiO2kOgaam3J96ttEYfdADruf2ltsZ60s2A1StxI7tHttlHDY/c97TdCq6H/1CkllM9IgzycbrpoVm9GLtyPkr/lPsHWgMpRSYK44J2081vChtSo44ygFX4yZFlJ1D6/i9w+TMFf1ztbCbpkWWscRVnS73HVjSU002lchebsxmnkCZls3BsuzM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(23010399003)(366016)(1800799024)(56012099006)(4143699003)(11063799006)(261009223027099003)(6133799003)(18002099003)(22082099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022075727099003)(10067099003)(261022115727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?iOfhAALFzT0som9VZ9u1f2yjMr0KgFvspuF/QgcsJT+80meffboZiHjZ74?=
 =?iso-8859-1?Q?DBj1bFQtSmGqk52/vYZzkrlOKuFv1fxFU6iS2+QbSuD7fQzQpyleJL1OUc?=
 =?iso-8859-1?Q?i7GPBmXY6ndXrJxlxWiXLUzlHPWGNTBHN1zYxbXQaHriPQFoTv1T3Wr4bt?=
 =?iso-8859-1?Q?8LR8O2dteiPlnsO61mlsb884bmvRw+HShFe3HUaHoucwiimC+i2ZGnba2V?=
 =?iso-8859-1?Q?9TGtLFzKsy41vIcSynqu0imjiqQMKcrlZHHfG/bk3cQKcEVJ4S9mo1Lgun?=
 =?iso-8859-1?Q?uIQKzI+X6LCoP4nxYf8ssgyUyhzF/2rhEvfUfyfimDin0eKQFvcfv74r9i?=
 =?iso-8859-1?Q?SZ70nhnd7b6TfJZ5r7dQhYAnPbd0Graap52R9E7oypYfPp7Vsz6ajcqEMY?=
 =?iso-8859-1?Q?1JOt9dWjnl6REzs7OMTsE418VLk9vq3scSvKwjw0hmY+AXnKWVYV1AIAoH?=
 =?iso-8859-1?Q?YP8YVl8U8ftx+IhijeWtbgACQ+b2dRTQQDctHmWngxGFzM8KOF0nj5xoEX?=
 =?iso-8859-1?Q?IntxgE7gHlS7tGn+Q3N/Qh+miy+bsO19+T74+NtMXrgU667ouODJ+RVflJ?=
 =?iso-8859-1?Q?Pc5lmknXP4OYOoMzBm6AtprGSShbJdUySXa+AsN2+r9IZOs4cEtzxQDthA?=
 =?iso-8859-1?Q?w5jOz5F7TxaCNR9uCzt/BIGpZvB8bka8292jLkZbL0gH7KfXL2/HavvtGT?=
 =?iso-8859-1?Q?Yh3SAKZLuAzpnHMLeYd2dz/omm2J4xGtN2u8xIBiEjSBabuwTfx4IawPnx?=
 =?iso-8859-1?Q?QP1OhDgXrLASbp2ecuZ2eGG9qwD8BblaXKMkpnUotiGb+7hYfe3tF0NRst?=
 =?iso-8859-1?Q?0Y3Yg7dsqMvi9D+d0+wmkI/t7kUtIWuKF6LfKq/P18cVYAlNODuZ0IOgq4?=
 =?iso-8859-1?Q?93aDbi0nIY6bYQnr+DBwavVTBkbkJT5/8c5h0lYnWdodf4/4VAsrU92rLS?=
 =?iso-8859-1?Q?ujs3FP/3ed6Nh5Vrt8gSvTb2nOecycmT8Kj/D0X/FEwmpS4fnwwT1vtCdN?=
 =?iso-8859-1?Q?P26OGz/ftDyhgUGoWtIfa33hbvcrOz2UXyd9oFZjTkqpLp0NSGCSrn9haL?=
 =?iso-8859-1?Q?etWwiK3Pm24dBBbPumIKpHZuKodKTJ+beRekUqGRKWUamMJE74F7mNV+lD?=
 =?iso-8859-1?Q?I8qLtlh+mqZB3Z7kHRdq0pHKbcGEJkNitiZ/m5OYaDAp14b+l0pcEHQovc?=
 =?iso-8859-1?Q?JLV7wh5Npj/QClWd8mwQqThJ2dOONYhFhH0dzQ6sRYzrNgbhGz3mbJRCLT?=
 =?iso-8859-1?Q?QRHkI6TS3R005u4Qj6GdS/Ovz5mfyT+KXIMxzOkogQlT6Zyd8HFEU5dL5y?=
 =?iso-8859-1?Q?FECNb82byPoUcLdScbpOyhQ0FxqXEOZvwLAO1dyfxSzoJ2y+uYkxggAyCq?=
 =?iso-8859-1?Q?usqCMJqz82+l4PKSppZuu0iuk+p2C0a12qBBbTDqGkuC+y2QU/tnbHEQkY?=
 =?iso-8859-1?Q?6zfsUhQCsstqqtmRIwvgMCpPXbrXmEtcedGOWophF5nq/r21pkxDPbxQ0x?=
 =?iso-8859-1?Q?0hKqlDnJlJWbKNPKF37K7GwYmRjTrUqm/OEHQzJlUBXUFdtnVS714+X5FC?=
 =?iso-8859-1?Q?/VkYW6CwbT7YIt5bFWRcDTcYxpSgd8+F05hMOZQ1kyNd+1osKnmJimvkIe?=
 =?iso-8859-1?Q?wMqqvITXKs7JgzswpvN+mr3WWy4UU9q44jawBWGO5hc7AKIAZRRe+GVZyr?=
 =?iso-8859-1?Q?zDNJqdVP/rhZbKcLvmup+jUuPyb6hnhBe0vzo3y8NpCj4ljCMAFv1yeT78?=
 =?iso-8859-1?Q?KEF8YsLPz8azKpv5vg4Ao9QUGbpU3RZGiyUBwT0o7I62Flt3/hiSdvvfeU?=
 =?iso-8859-1?Q?yw09WgrQ1A=3D=3D?=
X-Exchange-RoutingPolicyChecked: c8+1DVY9D/PFrRogW7YNPrhv1juZGw9+3/pUb8L4E2m0bdr9pjkkAO/19+aGZ10tvCn4aWJu5HoVtADWuv5DWwQEQZBen+bru01YwI1e2NHyClmTDeocyKOPHE7ExjuBpl05/hpd3235dzqcQHaDaCFvuJeFeKhptv72pW5xgKVp/EE5w/puDWx+D5dUp8dcGy5Z1aSeeozKJov3N62ZAfuuGuOQI/UMgAyNQnXMD8F0VhExn7MY4gJEQ3GXrGJ1VCIKB1pmmuLmSzRTXX1SkqrAZbTsMxoTgd8L5Dj9Kv5W4OVTl05UvdnuD2ntvhJCJ33/NUVIg9dOynV0sJUwjQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 763ce88b-8cc9-4e34-c848-08df5b7f5e71
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:17:51.6714 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4eDb71YPywV7CkIol0q5r13UI/+RptsZQwhL/hipqVvERlJgXtJ65TVK5sTTxS/YUz5bvkTfWLZxt5cxCzv8WA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7529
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

On Tue, Dec 15, 2026 at 06:56:11PM -0800, Ryan Neph wrote:
> Add parameterized KUnit tests for xe_guc_log_add_crash_dump() covering
> zero-sized, single-chunk, multi-chunk (2- and 3-chunk), and
> chunk-aligned snapshot-end crash dump ranges for both all-zero and
> non-zero payloads.
> 
> Chunks are allocated with vzalloc() so each chunk is followed by an
> unmapped guard page, and neighbor bytes immediately outside all-zero
> ranges are poisoned to catch boundary overruns, underruns, and chunk
> indexing errors.
> 
> Assisted-by: Gemini
> Signed-off-by: Ryan Neph <ryanneph@google.com>
> ---
>  drivers/gpu/drm/xe/tests/xe_guc_log_kunit.c | 199 ++++++++++++++++++++++++++++
>  drivers/gpu/drm/xe/xe_guc_log.c             |   4 +
>  2 files changed, 203 insertions(+)
> 
> diff --git a/drivers/gpu/drm/xe/tests/xe_guc_log_kunit.c b/drivers/gpu/drm/xe/tests/xe_guc_log_kunit.c
> new file mode 100644
> index 000000000000..acd8caab4476
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/tests/xe_guc_log_kunit.c
> @@ -0,0 +1,199 @@
> +// SPDX-License-Identifier: GPL-2.0 AND MIT

I was going to ask if you really meant AND instead of OR, but then I
noticed that most of other tests also use this... so, let's not bother...

> +/*
> + * Copyright © 2026 Google LLC
> + */
> +
> +#include <kunit/test.h>
> +#include <linux/seq_file.h>
> +#include <linux/vmalloc.h>
> +
> +#define TEST_NUM_CHUNKS 3
> +#define SENTINEL_VALUE 0xaa
> +#define GUARD_VALUE 0xff
> +
> +static void action_vfree(void *ptr)
> +{
> +	vfree(ptr);
> +}
> +
> +static void *test_vzalloc(struct kunit *test, size_t size)
> +{
> +	void *ptr = vzalloc(size);
> +
> +	KUNIT_ASSERT_NOT_NULL(test, ptr);
> +	KUNIT_ASSERT_EQ(test, 0, kunit_add_action_or_reset(test, action_vfree, ptr));
> +	return ptr;
> +}
> +
> +static struct xe_guc_log_snapshot *
> +alloc_test_snapshot(struct kunit *test, int num_chunks)
> +{
> +	struct xe_guc_log_snapshot *snapshot;
> +	int i;
> +
> +	snapshot = kunit_kzalloc(test, sizeof(*snapshot), GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, snapshot);
> +
> +	snapshot->num_chunks = num_chunks;
> +	snapshot->size = (size_t)num_chunks * GUC_LOG_CHUNK_SIZE;
> +	snapshot->copy = kunit_kcalloc(test, num_chunks, sizeof(*snapshot->copy),
> +				       GFP_KERNEL);
> +	KUNIT_ASSERT_NOT_NULL(test, snapshot->copy);
> +
> +	/* use vzalloc() to place guard page after every chunk */

I usually complain that AI adds a lot of unnecessary comments. In
this case it was useful, but on the wrong place... I had the doubt
on why vzalloc on the vzalloc itself inside the test_vzalloc function. :)

but let's not be pedantic, at least the explanation is there and the
tests looks useful and right. So,

Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> +	for (i = 0; i < num_chunks; i++)
> +		snapshot->copy[i] = test_vzalloc(test, GUC_LOG_CHUNK_SIZE);
> +
> +	return snapshot;
> +}
> +
> +static void snapshot_write(struct xe_guc_log_snapshot *snapshot, size_t offset,
> +			   u8 value)
> +{
> +	u32 chunk_id = offset / GUC_LOG_CHUNK_SIZE;
> +	u8 *chunk = snapshot->copy[chunk_id];
> +
> +	chunk[offset % GUC_LOG_CHUNK_SIZE] = value;
> +}
> +
> +struct add_crash_dump_param {
> +	const char *name;
> +	size_t offset;
> +	size_t buf_size;
> +	ssize_t sentinel_offset;
> +	bool guard_region;
> +};
> +
> +/* tests xe_guc_log_add_crash_dump buffer access safety */
> +static void test_add_crash_dump(struct kunit *test)
> +{
> +	size_t guc_lfd_hdr_size = offsetof(struct guc_lfd_data, data);
> +	const struct add_crash_dump_param *param = test->param_value;
> +	struct xe_guc_log_snapshot *snapshot;
> +	struct guc_lic_save config = {};
> +	struct seq_file seq = {};
> +	struct drm_printer p;
> +	int ret;
> +
> +	snapshot = alloc_test_snapshot(test, TEST_NUM_CHUNKS);
> +
> +	if (param->guard_region) {
> +		if (param->offset > 0)
> +			snapshot_write(snapshot, param->offset - 1, GUARD_VALUE);
> +		if (param->offset + param->buf_size < snapshot->size)
> +			snapshot_write(snapshot, param->offset + param->buf_size,
> +				       GUARD_VALUE);
> +	}
> +
> +	if (param->sentinel_offset >= 0) {
> +		snapshot_write(snapshot, param->offset + param->sentinel_offset,
> +			       SENTINEL_VALUE);
> +	}
> +
> +	/* setup fake crash dump region */
> +	config.entry[GUC_LOG_TYPE_CRASH_DUMP].offset = param->offset;
> +	config.entry[GUC_LOG_TYPE_CRASH_DUMP].buf_size = param->buf_size;
> +
> +	seq.size = guc_lfd_hdr_size + param->buf_size + 1;
> +	seq.buf = test_vzalloc(test, seq.size);
> +	p = drm_seq_file_printer(&seq);
> +
> +	ret = xe_guc_log_add_crash_dump(&p, snapshot, &config);
> +	KUNIT_EXPECT_FALSE(test, seq_has_overflowed(&seq));
> +
> +	if (param->sentinel_offset < 0) {
> +		/* empty crash dump should not print anything. */
> +		KUNIT_ASSERT_EQ(test, 0, ret);
> +		KUNIT_ASSERT_EQ(test, 0, seq.count);
> +	} else {
> +		const struct guc_lfd_data *lfd = (const struct guc_lfd_data *)seq.buf;
> +
> +		/* checks for crash dump buffer underrun/overrun, header
> +		 * validity, and sentinel value placement.
> +		 */
> +		KUNIT_EXPECT_EQ(test, guc_lfd_hdr_size, ret);
> +		KUNIT_EXPECT_EQ(test, guc_lfd_hdr_size + param->buf_size, seq.count);
> +		KUNIT_EXPECT_EQ(test, GUC_LFD_DATA_HEADER_MAGIC,
> +				FIELD_GET(GUC_LFD_DATA_HEADER_MASK_MAGIC, lfd->header));
> +		KUNIT_EXPECT_EQ(test, GUC_LFD_TYPE_FW_CRASH_DUMP,
> +				FIELD_GET(GUC_LFD_DATA_HEADER_MASK_TYPE, lfd->header));
> +		KUNIT_EXPECT_EQ(test, DIV_ROUND_UP(param->buf_size, sizeof(u32)),
> +				lfd->data_count);
> +		KUNIT_EXPECT_EQ(test, SENTINEL_VALUE,
> +				(u8)seq.buf[guc_lfd_hdr_size + param->sentinel_offset]);
> +	}
> +}
> +
> +static const struct add_crash_dump_param add_crash_dump_params[] = {
> +	{
> +		.name = "zero_size",
> +		.offset = 0,
> +		.buf_size = 0,
> +		.sentinel_offset = -1,
> +	},
> +	{
> +		.name = "single_chunk_all_zero",
> +		.offset = SZ_4K,
> +		.buf_size = SZ_4K,
> +		.sentinel_offset = -1,
> +		.guard_region = true,
> +	},
> +	{
> +		.name = "single_chunk_nonzero",
> +		.offset = SZ_4K,
> +		.buf_size = SZ_4K,
> +		.sentinel_offset = 12,
> +	},
> +	{
> +		.name = "span_two_chunks_all_zero",
> +		.offset = GUC_LOG_CHUNK_SIZE - SZ_4K,
> +		.buf_size = 2 * SZ_4K,
> +		.sentinel_offset = -1,
> +		.guard_region = true,
> +	},
> +	{
> +		.name = "span_two_chunks_nonzero_in_first",
> +		.offset = GUC_LOG_CHUNK_SIZE - SZ_4K,
> +		.buf_size = 2 * SZ_4K,
> +		.sentinel_offset = 0,
> +	},
> +	{
> +		.name = "span_two_chunks_nonzero_in_second",
> +		.offset = GUC_LOG_CHUNK_SIZE - SZ_4K,
> +		.buf_size = 2 * SZ_4K,
> +		.sentinel_offset = SZ_4K,
> +	},
> +	{
> +		.name = "span_three_chunks_nonzero_last_byte",
> +		.offset = GUC_LOG_CHUNK_SIZE - 64,
> +		.buf_size = GUC_LOG_CHUNK_SIZE + 128,
> +		.sentinel_offset = GUC_LOG_CHUNK_SIZE + 127,
> +	},
> +	{
> +		.name = "end_at_snapshot_size_all_zero",
> +		.offset = GUC_LOG_CHUNK_SIZE,
> +		.buf_size = 2 * GUC_LOG_CHUNK_SIZE,
> +		.sentinel_offset = -1,
> +		.guard_region = true,
> +	},
> +	{
> +		.name = "end_at_snapshot_size_nonzero",
> +		.offset = GUC_LOG_CHUNK_SIZE,
> +		.buf_size = 2 * GUC_LOG_CHUNK_SIZE,
> +		.sentinel_offset = 2 * GUC_LOG_CHUNK_SIZE - 1,
> +	},
> +};
> +
> +KUNIT_ARRAY_PARAM_DESC(add_crash_dump, add_crash_dump_params, name);
> +
> +static struct kunit_case xe_guc_log_test_cases[] = {
> +	KUNIT_CASE_PARAM(test_add_crash_dump, add_crash_dump_gen_params),
> +	{},
> +};
> +
> +static struct kunit_suite xe_guc_log_suite = {
> +	.name = "xe_guc_log",
> +	.test_cases = xe_guc_log_test_cases,
> +};
> +
> +kunit_test_suites(&xe_guc_log_suite);
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index fb21874af8b5..78d291ff2cbc 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -879,3 +879,7 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log, enum guc_log_type typ
>  
>  	return overflow;
>  }
> +
> +#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
> +#include "tests/xe_guc_log_kunit.c"
> +#endif
> 
> -- 
> 2.98.0.rc1.278.g4ba0cf19fe-goog
> 
