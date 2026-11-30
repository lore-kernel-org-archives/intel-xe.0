Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 01559606A33A
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 17:05:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ymd/OIjP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA17D10E120;
	Mon, 30 Nov 2026 17:05:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5A60B10E120
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 17:05:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796058335; x=1827594335;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=K+ZYK3A1VtciuGLs/KudFJd1mD3T+7TroioCKKTXgyI=;
 b=Ymd/OIjPShB/iIyTC64mXyqYK2s32BiBjBohXyedHbq923pAvf4EZAH7
 YTveNlYdTfWkNem+uJsUwXz+g5EvNcVjX6cEREYuJBP7yEcDUbeScNHJI
 Sc1Hbv/CoLJZ6kHMUuySL+v/PN63a7pNt1WbTjx4it0nG7/68OZobpbT5
 5O0VLyGanXTRIJUPD78a8cja3ukm584hCm091Jk+YXNu1q+HoDkAxCa/w
 TB/E5ZpaXTlNKcLKreYcKcV4Js0SeSJliVR3cBu81/6oIPnKDxGUQ2nSb
 75rGLJqgkm7r5GLJAaPZRpv+MevK9/D8NuyWi69BYu9Dt7zjzmTylJGSg Q==;
X-CSE-ConnectionGUID: fiGT7wYXQHan2/g9M0GPqQ==
X-CSE-MsgGUID: PoJkZL9RQhG5cwltfMrVTA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4960968"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4960968"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:05:27 -0800
X-CSE-ConnectionGUID: sxXmPQgOT7q1padftS9xCQ==
X-CSE-MsgGUID: nN0muhDFRIuLJGSw3Q8+AA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13367711"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 09:05:20 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:05:19 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 09:05:19 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.14)
 by edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 09:05:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=twlUyXAD6oKw2Bx3gth1TxFhRY62gDxpRuIU0YZG/CFhPxwnnD2oywyjjTsIq+t7v/PcC6HMSmF2EP85wLkD9lea6Cvclnh+NrVpOGmrPaPMrK/lbzorIiJ7I10JBDOhn1Kwyx0Hcu4MMh21TZI2HF+pcOThxGgcGFLfV13AoJhpUKrWPNy9IZGoRvgm73nOkABT2/4eFnD15NjsSYTPj3uzaGxDHaqK2YLoNnQGJ5xpJcs68jZ6tDSo58AuhQ3WsfwM0lnMEZ+X/zjLwUNQPEkw0D0xAXXdsMJjlFiL8ECkOx2lL2VfnckxBFywySoZyywJXpRnhuNH7dk/c4vFUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=js2qQUIqGxxQ0T/+GOy5Q89qmkAOItChy6DEkkEjfSY=;
 b=SzL0Alg/itWtmz7DBjpslFQVCh3JCwCd7u2E3PB7cUXhV6ZIRpN/IH1OVV8175mERGYSZBqAr1OwQKwtv7++/CzH3Mq3IUjbLevcecRs3F1ZD9EDqlyVa6VqTdth2TMs+OzEdaXyFdeISHRVNsvf56oeNG6Uja549VPe5YTLUf1Yf2FNqjiK0EU/LPS3oGAONm1EVdeDCATtLNuS63KO0uxD43/BExzLI5AvdzIZinTu/sWNbn3w5z6YU65piUS9OfzpTayA9A8YjTJoG2Puv7R+u02RmN0TTTvTM0NC/B2+yMZcw/5fpksuKwKkTLbzNcuBt03jN/iLU1IcSo1McQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by PH7PR11MB6450.namprd11.prod.outlook.com (2603:10b6:510:1f5::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 17:05:16 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 17:05:15 +0000
Date: Mon, 30 Nov 2026 09:05:13 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <sashiko-bot@kernel.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>, Jan Maslak
 <jan.maslak@intel.com>
Subject: Re: [PATCH] drm/xe/migrate: fix pte_update_cmd_size() for non-4K
 PAGE_SIZE
Message-ID: <aw2syX7S0ZbevUYC@gsse-cloud1.jf.intel.com>
References: <20261130-migrate-sram-pt-size-v1-1-ab3ff81590b1@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261130-migrate-sram-pt-size-v1-1-ab3ff81590b1@intel.com>
X-ClientProxiedBy: SJ0PR03CA0110.namprd03.prod.outlook.com
 (2603:10b6:a03:333::25) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|PH7PR11MB6450:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b744d1a-d459-4919-893a-08df4f041a7e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|11063799006|6133799003|261009223027099003|22082099003|18002099003|3023799007|10067099003|56012099006|261028144727099003|261026121527099003|261026140227099003|261022105027099003|261102123227099003|261022075727099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: Bkc/rnbYtfiPTpoVgyLBXv6xHbsNgM6Rd28CBxSDXfxq6Kgju6KvxgEll0G1oG8a7MMF1DAUZ++fGOwXwN/PodnKA6OIrmEwdjz3MLKNOnA8tAeCIcPVqrlTSq0APDORZs5fe+lfWqou2KT0kvBwx9fP/y1WbbwXyTxrLVTjQMnSyH5wv8DRc3oLeaUBCZ9FGnf/A5Btip8R6ApDQpO4FnG/ynjjEaBK4wCn8yhd+Z60Su4S19ak/kFXuyTePn/KhGyM9vzv27b2xyFlO30Cz2u5q2+XG7Y88vQImUdNgjNnqjPekEUFC66QvLigZAujmGu9WoB+XUXF8TLtp6wf2oxLJEifQpPr4mcUUJTkSjI/efwSwMP34BiEiCEeFhXyDflbgMfoIjV2jduc92v7nQgm3AYy1x1sO0Tm8vMHL3beGh6Y7rkq5u1bihmfraRkU580Ps8VAMgNoWoenz+TAPvaZNzMNL5zcp/kWzmgZ8ctgs2Xb5KUaCSEi9Htyj6dIJ/BTIekXFRR78aGJUQxi5rna/cSbK6Ca+DuNlgD0kSC8KL4BjEV4L4zcJ26DiFmqkzEsXblBqdBbWV3d6lx+cDmKNQUd3nrQTji5P4vlvA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(11063799006)(6133799003)(261009223027099003)(22082099003)(18002099003)(3023799007)(10067099003)(56012099006)(261028144727099003)(261026121527099003)(261026140227099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?+Wwr7RyLMwiNT7vIxlMf09dYN/DLNVTvYnN3p2Cc1ZcIbKMMJ4VYYHA0WD?=
 =?iso-8859-1?Q?I0RJIEhdKLXpVYe9rXxYIrUPfMjC1UX2N7Qyr0gWSMq4Pih/AeQtZ0Cobk?=
 =?iso-8859-1?Q?y8TvwZXdEknnHK6EPxUMnxjhg0279UNXu1bYygH5t6k3hB1yJOhDd8ZE2+?=
 =?iso-8859-1?Q?56s5/eLU6A3s9nfH7+s1O0jUjPnf86DlsK5d3cMk5vFvToN9lArGBboBq6?=
 =?iso-8859-1?Q?ZezzHZRQGUyHXrLdHGmWhdXMpHbnd9VefMNrcEuRKohqDDdcYpCGvwUvCl?=
 =?iso-8859-1?Q?eF5sml9LTfdjVLguz8OoF6ma+i6ghdkIfpd4r8Pl35TUNzeY/yb9XEaX24?=
 =?iso-8859-1?Q?+zTtzEGcXLmFi3BWrzmx32z15vT5ECIEN+Cjxz0eNYyPEroIOiT+vz9QcU?=
 =?iso-8859-1?Q?Z9MyfYpdaBfSLO2VdjCS6K5KeTD+x94yJ2AIT52vE32mNXEcxqNho+b8kv?=
 =?iso-8859-1?Q?bwFbpDXEgESHK6Dr9gwD6qZx+U/3jYKIjC9yqPCn9108LiY3MJCxe9vuQS?=
 =?iso-8859-1?Q?c0HcNGxW/ZD6D8yLfIlJl2a6DHDcc5UE5PyAiedWc24NO9/i9pv73qf/VZ?=
 =?iso-8859-1?Q?dTr4uSzb6snZ2T4K6wJo1FtXCvFW4s18Lz1juvxeehhxs0CbJbcjBQhklt?=
 =?iso-8859-1?Q?/4ptnn79phFOhYkQHNQvvLYMhfN7jaL+jx4QufI+kbYob5oAu1HtiPhmjY?=
 =?iso-8859-1?Q?UHvXXWyggI7SweJrTQLRi2NcTkJdbO2dl1CScbqX5sjKocep9sKSt7f6RX?=
 =?iso-8859-1?Q?aMr+9d/bH6CGhX6gHoNvG2MGYyWAql5MR/30QhIEDmyhQWrZT2NZdTzVk5?=
 =?iso-8859-1?Q?HxNpYnV6OGWsuAnacxgIzIsn5tfH+J31xsNhwBTUmn87mqjIKGDk9AGpWX?=
 =?iso-8859-1?Q?JzekDBFpXx4G4iDLo5g6KVyvQrEabOr2KzG2t1426Qb071T+WqibVeg7bB?=
 =?iso-8859-1?Q?31ZO8u6SZvHuJDC0I7DnsJpfUCpFG6hAruTCKT00vAwlW5u3I1xt1skrtl?=
 =?iso-8859-1?Q?qYXo2anlwseWAE8R/FoF7uNi39xnqPYY1ywVC7xfkXrQRaNug668MpPe8m?=
 =?iso-8859-1?Q?zo8xKXvUVz7yl9UmA87S2TRAV7ZutKTj+WsUUmRn8fTs7kK7Fhf1n0//ae?=
 =?iso-8859-1?Q?/Flxrp7ZcfCAu/HXjzAPH7gBb+3CHLB7KDyoxlltPggmywBgEYDG45RY4H?=
 =?iso-8859-1?Q?7NIZUIpKpe38HFeDEmK/iZtzbiLNzHeER8MDV86vtaHfuH5FGNhhrBs3eH?=
 =?iso-8859-1?Q?J1DmnMM2QjgTohc/3R+Ug0ZYg6hjZii3kf0a3Fx7TwALapg+8jKK1bSH1F?=
 =?iso-8859-1?Q?TzXezmo73alK0sbKBBO32pUm5Q04eneSezTRguoZXMPQ8jdwSZlmTZR2wJ?=
 =?iso-8859-1?Q?gWxpV+RNhPjPgD9ssbFUgc07rTvAjG88Xw9g1nerxrXhRue3X9PHe0Mv5p?=
 =?iso-8859-1?Q?jgjp0nuq3FgMwKLG00oq3Zzl/HRfuH0A6Y4k2Kev4wrc/e30y+4skaEfxX?=
 =?iso-8859-1?Q?b6ixljYFwrjHDhfHLphHTEaVL5360DFrCzOAvJTr0Q/v5uMfshCNa5oQPQ?=
 =?iso-8859-1?Q?7A/LdA8VAayD5Z5549XV80CFPStRqzfrLWhbNm3Lr9+h5x08OE1mC2G4Ga?=
 =?iso-8859-1?Q?DqzBpCk8J6VE8gAmyLjcu46HiEGCwh9uwqTUIA6M+/u3lvRjGYSto+7GEI?=
 =?iso-8859-1?Q?ZbEUlRSBie//zHY9vXMeIVCUldaX6mtCIK9yx5/YRcToYO3Mbm17Nouady?=
 =?iso-8859-1?Q?usaO+kbLmVPVQD5o8m2NSC7Eu5I5zaa49LWP9kFLyFSXzjtgRZ+6O64jFG?=
 =?iso-8859-1?Q?+rknPCa0XA=3D=3D?=
X-Exchange-RoutingPolicyChecked: ViuwI+TQc6taK97lLn5hWb1FAE3Gt2ldHaKunvGij92QUnGSVlvbNnblVQ7O52a0AfVP6shZJEV+BNKZfOJatGiIxRZAyHI8RLA3Na6t+x2F+eCLAnPp9ZMjOZYOh2rRVDjMx9ErKQL4vKqWbOP2a8uFWjAJOKzz5Qg7cXa6oaabPiOAk6jV3BcF9SW2wqhQlYZFJDUDQdcrRp3UISd632Drg06OkaLzc9DCPZugwCoFpepXylWJgBHIq6BaHyVWgxAIqSHACu8hbH70889dlCxvHWyEGa9URAvoMf06bZLu7FyXlLQl9bPU0j599HOoQM29nP/TCneZHMfBEfU8UQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b744d1a-d459-4919-893a-08df4f041a7e
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 17:05:15.5049 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4kPLCQd6f9FJ9wUsVgAQdqrRt+OZOnEql7cIdzQIpZjkB0Y3pegVzX8YeaVco3vBFtvU1fqex1aeQtuykGmijw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6450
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 10:45:28AM +0000, Matthew Auld wrote:
> Fix the bb sizing in pte_update_cmd_size() to match what we emit in
> build_pt_update_batch_sram() on non-4K PAGE_SIZE hosts. For example,
> with 64K PAGE_SIZE we round down the number of GPU PTEs per SDI to
> be naturally aligned to 16, but that means we don't get the full
> MAX_PTE_PER_SDI (510) per packet, so we might need more SDI packets than
> we sized for in the bb.
> 
> Reported-by: sashiko-bot@kernel.org
> Closes: https://sashiko.dev/#/message/sashiko-outbox-237412%40kernel.org
> Fixes: 55991d854f65 ("drm/xe: Fix build_pt_update_batch_sram for non-4K PAGE_SIZE")
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>

Just noticed this: looking emit_pte() - that function looks completely
busted for 64k pages but that is a different code path than what is
getting fixed here.

Anyways:
Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> Cc: Jan Maslak <jan.maslak@intel.com>
> Cc: stable@vger.kernel.org # v6.19+
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_migrate.c | 10 ++++++----
>  1 file changed, 6 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
> index 68a8107c2cb4..178750f49464 100644
> --- a/drivers/gpu/drm/xe/xe_migrate.c
> +++ b/drivers/gpu/drm/xe/xe_migrate.c
> @@ -2185,21 +2185,23 @@ void xe_migrate_wait(struct xe_migrate *m)
>  
>  static u32 pte_update_cmd_size(u64 size)
>  {
> -	u32 num_dword;
> +	u32 max_pte_per_sdi = ALIGN_DOWN(MAX_PTE_PER_SDI,
> +					 PAGE_SIZE / XE_PAGE_SIZE);
>  	u64 entries = DIV_U64_ROUND_UP(size, XE_PAGE_SIZE);
> +	u32 num_dword;
>  
>  	XE_WARN_ON(size > MAX_PREEMPTDISABLE_TRANSFER);
>  
>  	/*
>  	 * MI_STORE_DATA_IMM command is used to update page table. Each
> -	 * instruction can update maximumly MAX_PTE_PER_SDI pte entries. To
> -	 * update n (n <= MAX_PTE_PER_SDI) pte entries, we need:
> +	 * instruction can update at most max_pte_per_sdi pte entries. To
> +	 * update n (n <= max_pte_per_sdi) pte entries, we need:
>  	 *
>  	 * - 1 dword for the MI_STORE_DATA_IMM command header (opcode etc)
>  	 * - 2 dword for the page table's physical location
>  	 * - 2*n dword for value of pte to fill (each pte entry is 2 dwords)
>  	 */
> -	num_dword = (1 + 2) * DIV_U64_ROUND_UP(entries, MAX_PTE_PER_SDI);
> +	num_dword = (1 + 2) * DIV_U64_ROUND_UP(entries, max_pte_per_sdi);
>  	num_dword += entries * 2;
>  
>  	return num_dword;
> 
> ---
> base-commit: 0b5346358f32a8db281b9cb68e953dda79c9c1b0
> change-id: 20261127-migrate-sram-pt-size-81c96ec96306
> 
