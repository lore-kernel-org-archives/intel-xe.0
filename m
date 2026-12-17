Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12862606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 06:29:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dvyTb6Fl
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id C766010E18E;
	Thu, 17 Dec 2026 06:29:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 298AE10E18E
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 06:29:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797488960; x=1829024960;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=W4hCuBRuQfRa/MbaM8jJPchHxj5r6os9Q9Elo9O4VHw=;
 b=dvyTb6Flz+xabBh6s0zirVgnYbeP+yXKULilMHGIilvoxAtwU/8ivCaT
 MuWWaibIaMqSuhWxJ3j1J8TSXVAup8cZHIo7Ib8kehkI7yrFKqd9+RVT3
 eyp+EkeQzAO+dLdFooghMeMZBQssiebnPB59Ah2ou4tbqI9MuP2Z6GjVk
 yRvX+ENKpkRy3fx7XNZW1cwMw0fZ8cLY5dbn2r4VIQ4x76FZ96hcTcw3g
 z3hjKx9O3WtZw8+kd3jbleFylEqUVKjEoWfUQLhENX9HKWj1Iqe23KyN4
 mDVfG0mMwDlYDr4q1qJ4SrtDw2S06Emdns7TFW16xpMFeTeZUlWaFDzO4 Q==;
X-CSE-ConnectionGUID: sCKmu89ETqehKFPaQT5fyw==
X-CSE-MsgGUID: SWETKGRLRpK2ukeGiXT7vQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6593037"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6593037"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:29:20 -0800
X-CSE-ConnectionGUID: Rjt0DVPAR8u8IBXjZr23Yg==
X-CSE-MsgGUID: dsbcNM2AQImohxFixBNFgg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17449418"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa008.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 22:29:19 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:29:19 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 22:29:19 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.69) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 22:29:19 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=X2tRA06JSU5g0iMqFIgoKV2koMF4i18QjRy53wG+R/DyvbHwrzBIaVz9T8fkmjtFZfEBZYCvSKjrkIdsX13TVf/orS6kFmNqSAmJMiLqsB3IqQHn/BYi2jH9qCpbLbX16EHaSTnBXE5Ut9n3fsH8pJEoJG4THj86Ef53lgAXNDTa+IeVMmpUVDHa1XKBbJ8n6LlfgPsQZjBljUX/8zoszbXMdf80plYtIV6y9eRvLst5yQPBxaeoWAQeCMrNotet0OdSWEnf+8tQ3YSGg+H0nS+Ao1cFrFxm0+M1A6YSgqMyUyBIBUKn0fvjPS1nyv5v40hDqIK1LciZVUQHNy+fGA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=6b3p49aGoj9dKH3x+5PfMY6IHiA8ekt9vJK1ryN8E4c=;
 b=MNEUZYy18sLkBjTOXASQ1A3V+ObOX2pqwbbBAwnJKOR+ZQQPkIMDzvAlEusTQuFl8PFqHcmYqj3/uZgtb+sBE99SKDcR9DZ7iV1CALn9sluCPO1nR9VMQvmjddHT7RgMMiSetsasl3U9SchQlAQCaDZRTpog31zfQjsTSK3XhHx+3LaMaWttm8/C3NvMsMLigSmNjOCL7Qskeazv57DPGlycu+ss0gxNcObndzcrNBWVET+TaBnNdnmkm49B3y0EOkvI5RwkpI1ioDMb93BwaypMHhaEzQdowY2wnBAXuqeK2NpMkJfajOfYiU+jmu29l8TeW0rFttwXd5fknJN2Lw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by LY0PR11MB051729.namprd11.prod.outlook.com (2603:10b6:404:214::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.18; Thu, 17 Dec
 2026 06:29:17 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 06:29:17 +0000
Date: Wed, 16 Dec 2026 22:29:15 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH 5/6] drm/xe/dma-buf: reject mapping VRAM-pinned BOs for
 non-p2p importers
Message-ID: <ayOBO0IoivrhSZLA@gsse-cloud1.jf.intel.com>
References: <20261216-drm-tip-v1-0-0c580467a11d@intel.com>
 <20261216-drm-tip-v1-5-0c580467a11d@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261216-drm-tip-v1-5-0c580467a11d@intel.com>
X-ClientProxiedBy: MW4PR04CA0270.namprd04.prod.outlook.com
 (2603:10b6:303:88::35) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|LY0PR11MB051729:EE_
X-MS-Office365-Filtering-Correlation-Id: 8f9262b1-e091-4fe6-1dda-08df5c071349
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|261021123027099003|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261009223027099003|261022075727099003|261026121527099003|261026140227099003|4143699003|11063799006|261022105027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 9WzKHkLb6A8K9obQIQDDrQCYx3KodTcgQ+Ng+eaAVm+0O29RjH6mTzkyvfQT3rST/zLNZQtJ0Xsu+loPv7YSu64LjbcLDW4p8v85VAIGxZjd9mgpgeqvNVqgSXLGBs2fj4EAS+fsguoC8/KfYm2WDJ7obICVjfpAR7e1YZpaaBuaMwFafcmATX765bYFnI9TXaMUJuuhC2nyqw1h8y3R4DHfPwLVw6KxfIbKpvZrVrC8ejiTmbJMdtktSPA7mpysx1Tus0dXZ41xH1xC7l/XXcx/QEuoArJAJ4ET3CQzFvGKLw2cCgeT/KXI0MyRN7IS3w12EnLc00dgP/OGhxioNikrr5WugqZ9pzaLpRZ1LzQ2dFuLB3+VQZwoNS+tY8soGOhyJDTdk6qDDXYtJvzPvTMLz5YbN+oA/IYEqv/8TbT8z3rdVh0py5w5U4My5uBcsHfUVu8K20UC0Cm+OU+a9ydVRM+KlWLdTnK4/rdDR7wpTbFCb976jWKD12U1YDwO5h/aVuVvluA8d2SIv830uqRDQ6R11ZGWvjaOihU3yW61x5ItEzSWmnUYsdhcHA03IcH7wPfkuZLvYt4u7jnSK0saAFoAmC/W2sErOInnOU4IWH+hj1W10XQE3KWxXybeGN8qDrc1K1Jw/1Dc6uYpo55sNSogcbzSR9jDUzkDsmg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(261021123027099003)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261009223027099003)(261022075727099003)(261026121527099003)(261026140227099003)(4143699003)(11063799006)(261022105027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?fQDalNoLEilG3XK6dV0BKAKUy10hiyS7fDtzYvMPJQcwpDlUPbTm4ECkaP?=
 =?iso-8859-1?Q?/R+xNZ3O1CpCL0t2O1odHi8+DN+ZHha8OnQlATrRuGesA1rWvMERzjujeK?=
 =?iso-8859-1?Q?nVErXR6y75pnmYb4JHyr8P0L770jRKkps4FO9SiuCkxtRPwKO6uAcmpJR0?=
 =?iso-8859-1?Q?kahXtHdvGn77UnX9e40xvRZ6QeXUJzPEay48llxTUwu0tUieZfCvihFRv4?=
 =?iso-8859-1?Q?bXBWvcLHvjc0dGvHXsous7BE5l/t/R6b4VzcL81ecYVa7qAV+/+igWiIPo?=
 =?iso-8859-1?Q?xDnXDR3hL9GQUz6jKgmwcQ3kcE+XSzfcJfL63JmuCh6DKBQpW6KVoVi4nA?=
 =?iso-8859-1?Q?cUhHuCsUPKb3FdGSokHCD1n5u6Vp3gd7wWw8QZSozSRFiXkL4xEH4fo85V?=
 =?iso-8859-1?Q?YBgtVnW2fE94e4h59aDd7apBtMu0VNRzu5vq3mS3KZgUAY1OS0OgyASUKR?=
 =?iso-8859-1?Q?4d3fYywdBN2dFmVMg8iS08h62FDYkSClNmPfIoUvtvLvSnWsxaV5s/KCfd?=
 =?iso-8859-1?Q?+k0m+DlknXhijf1oTaN8zj+e8rw5JgprhUdpchVgahKr+TfBu3qdTPcVw3?=
 =?iso-8859-1?Q?Z16ZMKB+sMOO1/I5JrhHaGZouGWneq1Hvbq0NNWAeKPwrN+UC2BgtSmXms?=
 =?iso-8859-1?Q?jN9HV696dBRncb16gnpy9yqh+HyZZSZiTl8Fur9q7SoGH1Pyibap/Oaxl2?=
 =?iso-8859-1?Q?RM6/N+TjA5W29OFXxYdPK9ZR6YszdWxZNR6WXDxIj9X43k1vHn8npLQ1Wb?=
 =?iso-8859-1?Q?34NjjVZ7JlTUvRFuPYNBjfrB86BnWotfPBAHHveUQNQzJ3NYk+DZ2OtKeL?=
 =?iso-8859-1?Q?Rs+fidG/ySV76GKoph6IikPSbpzsocdeb0S4eLD+UhB565Y+xapK40rrGC?=
 =?iso-8859-1?Q?VfZzcu2MAAE6E3uRPK1JGMzmBWrBCl11eQ4E1R16AQtmUkzvKJftmyuB9e?=
 =?iso-8859-1?Q?BKshqWGvJwgWZGnBqRnLKYVPVAbRqrpbFLYbFWMc/pgmESTWFsHOAc6AQP?=
 =?iso-8859-1?Q?1SxirU0PIWlL4GbvHbs4AqfHZ8nafOATCtcIbxs64Cqof5+XOmM+tR95bW?=
 =?iso-8859-1?Q?zYcCS+60pQvBcloX3YauzAEfKWhkqihIQBIXqvnfkb3AqQejtFfoAk9tN3?=
 =?iso-8859-1?Q?MZJFUn2SYhgXFjgJUAwE1ICKjgPr997RWpf4HG42Ti5cIozdBkGDavB67g?=
 =?iso-8859-1?Q?em6AOe60FtzsCxV/6ln+L6BJIdFKbyAAYVFpxw5o2/dPCmZB1AbB+sFYXA?=
 =?iso-8859-1?Q?JMVmSfpZSdn+Gfsf44txN+LE78ljZzPzorM87yhJlFM9yCTolDB8DucwpZ?=
 =?iso-8859-1?Q?gSuE6G+zWVJS1oDD0J4T8HtJQ3Y8kH+IfnZKT/TuUwW98qyhfWrKl9Hxvs?=
 =?iso-8859-1?Q?BW48ZCaAgvj/mfKzDCCr7p5l//7qPIKLh4D3qUrckV49za//gm96CVQdam?=
 =?iso-8859-1?Q?a6FOIhEWP0Zkj0lmB6nyCmEHkE4276F4+dMbKkrW6sgI2AnOxO4d0alZ9E?=
 =?iso-8859-1?Q?hXz/tvhmf6023JTnl364G4mDq0yIf/4P73wnACpXj7hhAh0SZmLiBKMRAb?=
 =?iso-8859-1?Q?DivpPwWHrlX3oFIZyD10YXYPfsWyJIOlIrXjl9QssDhiIeKu/VXNrhhtEi?=
 =?iso-8859-1?Q?RIme0mxJnxW7hivYb5+RocJrUYjJ0u48mGz1ZNZG6lYFEtRGFKOaCtiJSN?=
 =?iso-8859-1?Q?1vGkbeblL84rLoK0DrXQetyMB540T+l9Z6LB8pIt+bAK9EAD5+oppYSnMc?=
 =?iso-8859-1?Q?mBhdqYR26DeXAHRH1WKNsgcbdmMKvPSmScJmy5VWYEk7MqkE9claCGl+9d?=
 =?iso-8859-1?Q?O0cqBFjXpg=3D=3D?=
X-Exchange-RoutingPolicyChecked: KW7Ym557xxZKn3ltoXqlhnZJmG6srDZ9XRqRFD3pbDiAtlHqT69Qb0iNYqsLx82Aj56iGmo5A17ZH7jpiiYqHdhppnPTx4+PqWL7cMo52KshdIqO3x2dFDpOS1eXwXAPXYRL1Jv0Wx2JVlfa77hPHYLS32jGwJBVakuF9+mXb8kYh48YczISG3rHLROaHEIidsUTvzj1tlLxPI4+GM2/iZNunDnVmYEfWeNG5uFT36LndDCZuWmgsWm+WZkrhZLRvaGku1D3JI12ILWxbpRR43ytgqI4ldGB8ck1RTQIHki2aTKbdkm/44Lc0aIoLR3NC+uYaCduoQ7tlF8P9Bq2Ew==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8f9262b1-e091-4fe6-1dda-08df5c071349
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 06:29:16.9202 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 9TDG4t5uiGsVM56cJDJH18zC+4RRVbb5Efi/IEanImzQGViJ1IhxHr8zYksYuy/5YeG8TdQKHaGj/jfEjYQ4DQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LY0PR11MB051729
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Wed, Dec 16, 2026 at 09:44:18PM +0000, Matthew Auld wrote:
> If a BO with VRAM and system placements is pinned in VRAM (for example
> for scanout or by a P2P importer), a dynamic non-P2P importer passes
> xe_dma_buf_attach() because xe_bo_can_migrate(bo, XE_PL_TT) is true. In
> xe_dma_buf_map(), the !xe_bo_is_pinned(bo) guard skips migration and
> falls through to xe_ttm_vram_mgr_alloc_sgt(), returning a PCIe P2P BAR
> sg_table to an importer that does not support P2P DMA.
> 
> Drop the !xe_bo_is_pinned(bo) guard in xe_dma_buf_map():
> xe_bo_migrate_tt_sticky() already returns 0 when the BO is pinned in
> XE_PL_TT and -EBUSY when pinned in VRAM, while xe_bo_validate() already
> returns 0 early for pinned BOs.
> 
> Fixes: dd08ebf6c352 ("drm/xe: Introduce a new DRM driver for Intel GPUs")
> Cc: <stable@vger.kernel.org> # v6.12+
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_dma_buf.c | 16 +++++++---------
>  1 file changed, 7 insertions(+), 9 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
> index 5ca06b769ed1..fef0ef184c4a 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> @@ -133,7 +133,7 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>  	struct xe_bo *bo = gem_to_xe_bo(obj);
>  	struct drm_exec *exec = XE_VALIDATION_UNSUPPORTED;
>  	struct sg_table *sgt;
> -	int r = 0;
> +	int r;
>  
>  	if (xe_bo_is_purged(bo))
>  		return ERR_PTR(-ENOENT);
> @@ -141,14 +141,12 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>  	if (!attach->peer2peer && !xe_bo_can_migrate(bo, XE_PL_TT))
>  		return ERR_PTR(-EOPNOTSUPP);
>  
> -	if (!xe_bo_is_pinned(bo)) {
> -		if (!attach->peer2peer)
> -			r = xe_bo_migrate_tt_sticky(bo, NULL, exec);
> -		else
> -			r = xe_bo_validate(bo, NULL, false, exec);
> -		if (r)
> -			return ERR_PTR(r);
> -	}
> +	if (!attach->peer2peer)
> +		r = xe_bo_migrate_tt_sticky(bo, NULL, exec);
> +	else
> +		r = xe_bo_validate(bo, NULL, false, exec);
> +	if (r)
> +		return ERR_PTR(r);

I get why we have mirgate here but any issues with a migrate on pinned a BO?

I assume dma-resv + fences still make all of this safe like anyother
buffer but just an unexpected perf hit of BO someone has said please
don't move?

Assuming I got the reasoning right:
Reviewed-by: Matthew Brost <matthew.brost@intel.com>

>  
>  	switch (bo->ttm.resource->mem_type) {
>  	case XE_PL_TT:
> 
> -- 
> 2.56.1
> 
