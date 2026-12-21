Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E184E606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 23:07:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Lgk/PmCm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A3FE410EEA5;
	Mon, 21 Dec 2026 23:07:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7E80810E3E0
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 23:07:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797894433; x=1829430433;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=YYx3WAWJg34xdrxlYe5HEW90VAoHMIOKC/Y/LRRuBrg=;
 b=Lgk/PmCmn/Ra4LkRW3NhtfxT85DYXsSyeL2UjsGtYeioKJIqRgsvUTG1
 hU9qv5HsAu3YjOuO5t1LiwEk42kaD67pybFE5r0ZgNww2s3k3U8oWeCgZ
 KG8IF6dSSvKXkp3JzxLBWB9a7ldiNlA8XTB48aGeOWPj4Pt3jDPuACiUA
 d5m8ASFyDUGUW4zTR3h9coYszKrG+TOdxk7cYHo6n444Rsmp8Z8OWeYoB
 OewwkvCewsZF9+W8Gfxv5qWdv6WFhilUYBuJepg7f6RDtymdtez2fLWdo
 YmCXZtHNW1G1Dbb3vBajJgekF7b23mQkNAdDJBeLSDNQy1Or022LRJOwA w==;
X-CSE-ConnectionGUID: ypyfFWBLTQqE/Vi8YC79xQ==
X-CSE-MsgGUID: e1HELBtHQsSsKDT5O/NN5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7021555"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7021555"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 15:07:07 -0800
X-CSE-ConnectionGUID: /fK44wjASfqKNOZPEdL5BQ==
X-CSE-MsgGUID: KqhmoJPOQi6K/nC8MLDXfA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18779800"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 15:07:06 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:07:06 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 15:07:06 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.33) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:07:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DL4iunqZgvIZPvqURwas/yIrgkwCFFzK+AQ8O2DF++VuGfIGjlyFWXa4YVLvvRTsn2AOiqSCOdwHIg/p2eXAz5vBJsccp4TD3JcY+v/9HMR0J+hOARpIzpypoBmI3VYc//6h1hEyf0aw/bAzG7AoXoiquIBWyg3Zggs+T4J7h8t9y0kRiOORY1MfxpqHrEWfHGCIz8anAkEuJ+x8RIerOoVBK2NodbU1Qz2Fotpr5cuGowBGGdyV0KVtcF+h1sBmHQE9Ss3NV14VPAHeczJQ6VaUw17Kf896VXAx40JPcIb1Ip6SQ96AK/DZTxjLdq1dQwxrbxyZns5DpP0do2fBtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YYx3WAWJg34xdrxlYe5HEW90VAoHMIOKC/Y/LRRuBrg=;
 b=BkROtfByiGf3dbq7F5hN2PtX6ZM3nO20aDQozBEYJlW2XI+lgejiUQXM/OtnVYj8TsImEfOAFLjaxtlQpduBCQYR+ZieKwvCvetvUaZIV81/iSO1M5RtxzCg/nYeBxr3UGEmEJ5Sn2Vc6TbV3YdLyVoDYmCTzEkITAWzFZpVCbzVZOAzhoXUhBpRaqPia5VoIB1cDSx2m/6nJEwVHTKH7sb5cvRAyyN5ft9fcrbpbvCLhAFOtv2NU+mK/QGvXLSj8rdbbX9NbXLq5W4B5jbqxzaWbep6kbEGMTfPxEsh8Yq/OfAmLpu+fj55GOZjOiXJEsRQhyffOTHT2b4oQcVhPw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS4PPFCECA32305.namprd11.prod.outlook.com (2603:10b6:f:fc02::51)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:06:57 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:06:57 +0000
Date: Mon, 21 Dec 2026 15:06:50 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 2/6] drm/xe: run pagefault and prefetch workers on device
 NUMA node
Message-ID: <aymxCq1MQlw+QZKY@gsse-cloud1.jf.intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
 <20261221-numa-userptr-fault-mode-v1-2-643450ccc271@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-numa-userptr-fault-mode-v1-2-643450ccc271@intel.com>
X-ClientProxiedBy: SJ0PR03CA0070.namprd03.prod.outlook.com
 (2603:10b6:a03:331::15) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS4PPFCECA32305:EE_
X-MS-Office365-Filtering-Correlation-Id: a548874b-329f-458d-1954-08df5fb71c6a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|4143699003|11063799006|6133799003|261009223027099003|18002099003|22082099003|261028144727099003|261026140227099003|261026121527099003|261021123027099003|261021121427099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: gF+tWEFrc+N0YLLvjfLx8WZrh9cYO8TTAWI4nJf9txYII6rYmRqXZnlP4hFcY1chMvq3DpJhUYr5EpWNZkT7zbE761KQwQekyBJfaGmeq54sWk6b/fTxexC9s46jRF91tOQ2MpfpscmnTV3Fs43szpqqltAF/FcPnLrQrZ2WJVddpxYi+qo2/7kMY25ZkjP2fjzvU1ANr0w+PHaAJMV35cFw8bnYV9gUn5ic5uV+zN+9/bO6WvETHzxpl+OsBd8toRFtdfwO2k4katsOsQqbUKgNcMJFjMAb5/AL8C5XqKnsVbMX3187dH665mn2zpNO+gHg6mMclCHojWyVERK7f3EJDzSX66osu/RLR6z/6xRRzCdxTlR7Bs4IvsJwNlHiESibv0nK3BqipeN2dzlfEnMk5C2/tDovG27EKh2a74JVGr4NGXoYw40aeQsW8YKEPzEJ8H/+g13RHJIWaMWNjH0mYXRLpbtJoeEMdHNeNOhEmVFY9Kykrc+XlBXYcEUBX4Dpqp2GeYGDyFwooGrMFWD4Utl9enEgaPlgaAPW+ojexnTqRAQj0OXYyCtzX+ECVlXZxPj3fq9kirLmWDyU5ehPgcXy/9XJJgAiYd9wSY828/gK3NGVlzVeQjz7zn2qrAZrHfvo8lqSYuKhabhqCCjsdo1SxwwyUP6LAIMHHWs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(4143699003)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(261028144727099003)(261026140227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261022105027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?n4KW3TfJ3Paz04P7AWCajxJE3Q//4slAorhnX84EJr5J+dTp8rZD/8o/yNb/?=
 =?us-ascii?Q?REozEDWe4hziJIyMHOfIoBHgcuXX0XpH3PHne0vXQ8E6oDb4dTKKYKP4bver?=
 =?us-ascii?Q?8YYJaWarPjPVb9OsmtvlK8q3HSd2ASYtvP9u+xZbzomIGLFLgWrC7dLrnZw2?=
 =?us-ascii?Q?u1n/fx7kqYXJJXB8eiSmiQsMEsqE7E5s67Qa39nPXoRMUkZY2DVN2EELu++D?=
 =?us-ascii?Q?8kcaSatfn+wue9KiHUKkMJATGYOffDHyCtbPu81VfJZI0wxTQkaDof8qQBe7?=
 =?us-ascii?Q?mrekuHZeKj6lceij969F6a7PVYnCRDlbmWHuoMQ6e6OGh56+ArqI1t3SBnGI?=
 =?us-ascii?Q?Iuo9TPwt2KJo6uAPY99jorMNsUnqjPrl+DLona/KtjVZEoJ1rtJEggH6oxn5?=
 =?us-ascii?Q?2xGfTcUCMGGaN6PjgoJNQGyaokYSUYD7gxiLJVCAL0E4WjYGjUmZDtXRspUV?=
 =?us-ascii?Q?9zIuK5GCcYcFYt6sbBvElPoZxouW6RnBMTyhhiM41dugVk2boJ+IvfC1u34R?=
 =?us-ascii?Q?xhGEi/ZzFXPdSvvIYEeZFFEWh9JGlMyW3x+n10rpt3JVPf9vvAT7BBxRkjGJ?=
 =?us-ascii?Q?SYzJ64/vFQWVte17V4YpxPLxHiNj3PZg8sCLNN5zVoLStDJsPe2FVDbLG/q8?=
 =?us-ascii?Q?fnilgZsivl7EocZpkfo0LTdCLAbwJ7Q821j8ituLXBYZCIoIqw9KOkvDb9TC?=
 =?us-ascii?Q?iz7Bb6zll8lYyW/NZT87y/IZssoEs+uvhVZe948u8djL7/xMinvMbHzHGFDx?=
 =?us-ascii?Q?0yGM72QjAS7a/UmvXurf72Ame8db7W9+8xwYEpjpepOl0hf3dadFH5a/yFnf?=
 =?us-ascii?Q?1hindfbdW7/S/q3uhUh1Z5REy/WnMUKVVUrmIAmIQUo5m8Cwk2MHECaDeTDg?=
 =?us-ascii?Q?nz2XQHDMMQs5cRkj1WZ8SrCWZ2kwvIriDzCPfieZR/5LOB9XlxG7p4GxImkE?=
 =?us-ascii?Q?mMoxoGshJ11J+otKdVv5ikp0WQ8aFojMuc58lCKM7nKuKVSoJ7cAAdiKXbg1?=
 =?us-ascii?Q?aGlXdp/UgMHwu8GiqA2z1vHuDLQe1dpDN7nd6gOesL8Ji9qxwg32z7mQTXGK?=
 =?us-ascii?Q?x3v4g1Vt15xOo4e81piH9JTvqmiKb8lEHSr8gmtfzQ90rEa3tpTTw6nblxMs?=
 =?us-ascii?Q?DI9WTSIOSpUAe3UV4gmGtsIP0ASAFNmIW4tmt7UahrmZdEX4HDJXruc0ePWH?=
 =?us-ascii?Q?K8856Q+OAfLhCrltiGFiQlDKc1J6BAAZ+QpKITsuT4lZf1mZozqu3GAJZLvx?=
 =?us-ascii?Q?IlWyk9TnNC0QoM7T9TOeZZr6eEJg2H4xUvUv0J2EU5qfvewI/2MJa2DQl7/E?=
 =?us-ascii?Q?4M+hhUfo5o8+G9vu/w0A+XLX0nj6Bqa+yYXH+XKxjGDLy4vp5CY/h8mi6D5j?=
 =?us-ascii?Q?e8z8RTCT2Ft5jB7x/Dg/UDCZMvchflFZZmkdkn90wApoDeuqe2F7CDwfe3qS?=
 =?us-ascii?Q?uEp/wPT7oBAJWI4a56XL9Xsj9SPoawTDgcl7h4gfh1aI/tEZ7zeoetBqvWlD?=
 =?us-ascii?Q?dc1faXpS11qzghhHlAKGGSN5B6p9cbxBh3o+KDzVZLSOHfqJBn4AafjCUsW+?=
 =?us-ascii?Q?cW36rV1HNw5q8RRBomVfobjwblyonx3h+D9QuwUg0JtHvPyhgld2eALS4pvG?=
 =?us-ascii?Q?n47KreKeSUpA+Fj+HmLmsE/IZhirzbm9I8w/Kts7wP8jiRaP2WN9DVdybSUA?=
 =?us-ascii?Q?j44563nwpncpfcCzLGwsaE7Cmh/g8285gzUfuiAixhWixUJEz5cmmyDmWaMn?=
 =?us-ascii?Q?hNgzFP9C3w=3D=3D?=
X-Exchange-RoutingPolicyChecked: Y/5W6kGsA3ecLqmkdWwrQDeY1juAl8po2LOxyYzb36qok00EVcC3ZrY45t7LuyzRU/xthSEj9JuXeLzVTVip5psTTi1rlwxKVFduiE0/KnmiG0yjSnAgeYWEWek+tHGllKAupA7hcJZrTUnCqlVrtL+si7vYWEweBBvBQ9S7tWr56wtHxC2njs/L0P2k8DoCW17FNjXF8nurSGFWJHHKHRf/uma+zFQWUfb7Jvwitd2iq+WYHnfWexaYyyqX/3UzjwZHMT93FzhB48iWCkFSUyqkKCEfPziCL+AGYBbT51VfY/5dAdQCwczFAOY+bpAlfuU4ru5cW+u/MHIJjsZ5zg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a548874b-329f-458d-1954-08df5fb71c6a
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:06:57.4669 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9BEXTUkPHDAOHYaA3AvxJMXFw2Qf1GhyFRmhR+9g9MEojRZ8eJzpfwinVvV4aTq2qHPh3OzW0aLf9qxJZ4/JAw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFCECA32305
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

On Mon, Dec 21, 2026 at 03:49:29PM +0000, Matthew Auld wrote:
> Commit 2c0f72dd1483 ("drm/xe: run compute rebind worker on device NUMA
> node") moved vm->preempt.rebind_work onto a WQ_UNBOUND workqueue queued
> on the device's NUMA node so hmm_range_fault() does not run on a remote
> socket and trigger AutoNUMA migrations away from the GPU.
> 
> In fault mode, xe->usm.pagefault_wq and xe->usm.prefetch_wq also call
> into drm_gpusvm_get_pages() / hmm_range_fault() for userptr and SVM
> ranges, yet remain queued with plain queue_work() across all NUMA nodes.
> 
> Queue work on xe->usm.pagefault_wq and xe->usm.prefetch_wq via
> queue_work_node() using dev_to_node(), keeping workers on the device's
> local NUMA node.
> 
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_pagefault.c | 9 ++++++---
>  drivers/gpu/drm/xe/xe_vm.c        | 3 ++-
>  2 files changed, 8 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index 038d09557041..b63975e7d58b 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -4,6 +4,8 @@
>   */
>  
>  #include <linux/circ_buf.h>
> +#include <linux/device.h>
> +#include <linux/workqueue.h>
>  
>  #include <drm/drm_exec.h>
>  #include <drm/drm_managed.h>
> @@ -772,7 +774,8 @@ static void xe_pagefault_queue_work(struct work_struct *w)
>  		ops->ack_fault_end(private);
>  
>  		if (time_after(jiffies, threshold)) {
> -			queue_work(xe->usm.pagefault_wq, w);
> +			queue_work_node(dev_to_node(xe->drm.dev),
> +					xe->usm.pagefault_wq, w);
>  			break;
>  		}
>  	}
> @@ -975,8 +978,8 @@ int xe_pagefault_handler(struct xe_device *xe, struct xe_pagefault *pf)
>  	} else {
>  		int work_index = xe_pagefault_work_index(xe);
>  
> -		queue_work(xe->usm.pagefault_wq,
> -			   &xe->usm.pf_workers[work_index].work);
> +		queue_work_node(dev_to_node(xe->drm.dev), xe->usm.pagefault_wq,
> +				&xe->usm.pf_workers[work_index].work);
>  	}
>  
>  	return 0;
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index 489fc951a81a..f50d35ef2e46 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -3385,7 +3385,8 @@ static int prefetch_ranges(struct xe_vm *vm, struct xe_vma_ops *vops,
>  			if (thread->err)
>  				return thread->err;
>  		} else {
> -			queue_work(vm->xe->usm.prefetch_wq, &thread->work);
> +			queue_work_node(dev_to_node(vm->xe->drm.dev),
> +					vm->xe->usm.prefetch_wq, &thread->work);
>  		}
>  	}
>  
> 
> -- 
> 2.56.1
> 
