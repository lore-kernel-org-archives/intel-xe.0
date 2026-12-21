Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C209606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 23:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Wf7mpRQV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D4A7F10E42D;
	Mon, 21 Dec 2026 23:12:52 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DA46510E42D
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 23:12:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797894766; x=1829430766;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=w6fkUkuUGqvRIZiLZ/sH1/dYv7VVmENc49vwfzF5do0=;
 b=Wf7mpRQV6zB+374YZRQbY0fteC+9lzRNbglBPftDJsFkLTuAKq+ybLH5
 hKT4p3Wb+I1XbXlerBmmT49yBRtIN70E3ZGOequPY0MycA+jsx1gxSnuI
 2hlPJV5tDne4ir22hX/MgnIBk9RHPETn0mK15akJekSBnZlVIRopadkqO
 w3i0tt7AcL7UKuziaqKzEQSaqDBguV59iPssOXKtdk2nyhIazbn/HxbnS
 H9jN9JXgp5qr5OKBTzuHw+Gg57NvawZAmg2ERGCV2I34fXWTPG0PdHhbV
 mareKsXE8pt8w+pGKDCwLnCW5/3sDl2JYSY/GRM0YMGx7tNWpn1yx5fJR A==;
X-CSE-ConnectionGUID: /DVV3njgS/Kv6JAW4EJH1A==
X-CSE-MsgGUID: sDsyZSAKRhaDnuAO1JkOkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6918394"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6918394"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 15:12:46 -0800
X-CSE-ConnectionGUID: v9Gq0tY3Sl6ksqdPO9K3/w==
X-CSE-MsgGUID: AsawzaVYQp6X/UcrVFdsYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18592028"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 15:12:46 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:12:46 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 15:12:46 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.46) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 15:12:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wzMm6yUUhgiIXDrsxjF+ZtcBpOlDX5KQftk6j4SYo63YlcpSxjOeQZ1xEmkY92lP5Xwvq2WFD96F3PqxXFj8+AxKS4aFX1g6XGjgMNtrQVhN2LrYDXOPz+8q1caJ8a/KF/jsDh6hR45Y+G9ieWTm9Xl1falYLNIfR0yP/aAzX83BJdS5FDc68Di6JYE/11He0BjLTBk0u6UgIgWjHe6lWQ/ehgOTlgf9vmWGQ1XHVjeo9GsuqggTVCicyotWzo7EB3JSsUGHl/9N/BErZolhtjX45L7BJCAD4lXU/GoOmopjJ1MxFx+rZ7P1R1BIqHD/TMYEcs/9X+D90GH/RvDx/w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=w6fkUkuUGqvRIZiLZ/sH1/dYv7VVmENc49vwfzF5do0=;
 b=ylxu96BIY5RxWbmvn7W0cJoXoIQIX/z1NUDMPKNNcnJJa6EaqurqVtn/TwnyvnRHouIV8Da3lhyOLCS2uhaOEdZBH4vUJ1ij0jqPHVZvsBRSxPR802UObbMRc0kmjNHqA0FqqUC0HoLTfpJ3DLThw2NqqpfBz0AbTLlqMnF7xVvyXl9Ywl8xXCjAGreT/QQNLq7XdzHzX4u9T/dKYgEpQ7DyfRBfrIKwUd9JBlTNhhaQt6rMAxSrDQjjE2MSUFs0uZRSjLa21dFAMWlO467qHlbfcWHWj+9e6Hp6AUsa0w6Zo6yR3ccboYz/BPUdyuFhUMD0PDBxu3L0wIjFoKrWSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS4PPFCECA32305.namprd11.prod.outlook.com (2603:10b6:f:fc02::51)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 23:12:41 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 23:12:39 +0000
Date: Mon, 21 Dec 2026 15:12:36 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 4/6] drm/xe/pagefault: invalidate local cache on failed
 prefetch faults
Message-ID: <aymyZCA3bbTBA2Oj@gsse-cloud1.jf.intel.com>
References: <20261221-numa-userptr-fault-mode-v1-0-643450ccc271@intel.com>
 <20261221-numa-userptr-fault-mode-v1-4-643450ccc271@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261221-numa-userptr-fault-mode-v1-4-643450ccc271@intel.com>
X-ClientProxiedBy: BY3PR05CA0043.namprd05.prod.outlook.com
 (2603:10b6:a03:39b::18) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS4PPFCECA32305:EE_
X-MS-Office365-Filtering-Correlation-Id: 90d4e454-53c9-4f09-98a4-08df5fb7e853
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|261102123227099003|261026121527099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261028144727099003|261009223027099003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: XbDONJzNd0PSEdZ9BJGgwuM2uWnM8hBj9oSmBNBt/o6yEHiK0brBYE4prCh4ujTEAFjUohccnawZqUgWoJ1JXqfTquautK/GB8zraJaAlXAYRaFl6yhAF0vPv4hRapNSepQlQfREVcsGbJLJMqhHQ9E3h5+FyWqJCFToJoKPAle6YDQNCkkQNRzXek3csuOCrB/PFu1lOPli3I1AKYFiQLrIx8KPfWdjEtcC7B0X6RQRbIjf2MZ84pTLhhOrwuiUxlToQvnlhRdQ0LxkbJwctf0a2pkXSDN0MBzWy4HOg+T/+GLqn4S+Q2JnlvA7VO3zahgzIeKxz1E8wK7ZGQHMlV4xmnCWXmKPuCw7EWqA8PCDFHnXzRahL4mPlOXFSw5lhc8iVmRWQspIfQbron+seEDW6KlZLAPa/724Xph/afRkj/jPehrLQePimXdcJZ3cRi/gbqSxlBJIRfzjncngB1565XOwSrLsKAOuR8pbfl8T5qlBjh84RBHZ1xIWXh6nbbr3yasVR7iaC7+LMW2fll6BpUZS/GDvfzGRMreyjBl6+OHKFTT5LMeYPYHnVi+I5FMIzL0WsOzaOHwVqLdgI/OJNPZsLt8Gst0LnyPeUXWUyxAC7V57DGvEq/ZC1TbHsL9QfD2MgXKtIH4XmxLLjxvlOXh9ERTcxY3jesCU/yI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261028144727099003)(261009223027099003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?bqSFUtYYQl94AXCdE7a0F55tc60hK5bJ0hMIxKYg8LeBnwG5PbF1fuCncxAh?=
 =?us-ascii?Q?zwcBF4WDCv8dGuMnOeRZ92khMeHzOnuhuKeDCzVeCwdFEHmAYH2XRIbHyiPz?=
 =?us-ascii?Q?sQ4K4pQY3HS6+APCY5KHzCtEUfSYVi0QcrZnaOC1K3csYdBZjO4tG6QcLBMW?=
 =?us-ascii?Q?Tz3oKSCs7x+nTXQLYKlJLKL82jDONxJSYLrYE33Bb5Y4PCtBqnvJu0gWU0ES?=
 =?us-ascii?Q?D1MSGwmzLFhTbkNzmWSu4M3SWcfLejwtA1evn3pNWp8TJoD/nFz9nPqzaOqx?=
 =?us-ascii?Q?XvQY0ka0541BDfD5Do0C1BX3o0N4hr1C4u5LiBO+Ki6279+/ASu6ydYcS7Z0?=
 =?us-ascii?Q?KvBhniGeDxYIotUrqE+jkdmN736WWzGbnwgunY+rsQ3qR9/G3qYJ6Nh3EBoT?=
 =?us-ascii?Q?crE5h8a9jkg/INt0Yhtix5pKzhd10gnBLT8faNcZJNeVn6omdQana81F4n1G?=
 =?us-ascii?Q?rTDr3iEtafznF9ZfJqROypquv0hdP3lmz+32ch6gfrGl/iTEm4Sn1KJs5kmY?=
 =?us-ascii?Q?YHqSR/cOTdVm0M+FRDx+UaLcRG0wOM0q2yDaGHBIZY5DJxZhTUO0txSJO3+X?=
 =?us-ascii?Q?3MAvXrzWREVYQiFaBHt1cejQgUEKdNqF6Gs0hT1zpWlxHHRYagbj860z+1le?=
 =?us-ascii?Q?Z5C7w1Fgb8zX1jJTIWSM+oGrnN3b202vwc32b8DZSoVpHwKCPNMjTfDwTQ+L?=
 =?us-ascii?Q?BKwtH2JrhGU2X+oi7ptzX9+dP6dojWstPlL1iZOM+Bo1nwTsIyxJPVFXyAJO?=
 =?us-ascii?Q?oyGZxZ74eJ3Gk/Ad7/oFje5BieHTrziINdyTE+w/rcbHZHlS+bXNL8oc9geo?=
 =?us-ascii?Q?bTUk+uKixtoJ+pYBhHX6aQsF45ggAA/qYWExrx8k6g5E2VcbO7gm+u8BKxzZ?=
 =?us-ascii?Q?25UotydGZSbFW9qs2m6LQ+VvdyMq3u1W2W8ZalSmEueTFXn+2RLy09B5N1Nd?=
 =?us-ascii?Q?Sylc6pgkIeTbxn5M05QXp/NrO+rgjAIPq05Oj0ckZf0dtpejm2YgfB/6EZJE?=
 =?us-ascii?Q?jE8lVVj0izAKyieJ1RRR0P1nRbT0rSKVCay2RmzdWO0QUuQu6yhhiAdVCXF9?=
 =?us-ascii?Q?RmL3dc8FTVYz9OiFKutXsx1ABSOhg2iv4jNGfMITDsorKsv7ANK6rSmpl+fJ?=
 =?us-ascii?Q?1VjtI0aK9XpOla8xXpjrQUx4gLmWH103PifqrZ3O5qFpl3ZonzQ9wMKDFoX9?=
 =?us-ascii?Q?0am5acCDs2HCvENJ+TTgCxohR1NJgaH5YDNEJ428a8Nmw2w6mMmauwL5ZSfC?=
 =?us-ascii?Q?/OuhXtWccDyxkyV4c1O88/KCHTid5c6hy4mSHA+lKe/10rhLn4aqrv6JANFV?=
 =?us-ascii?Q?OYTkOxxHD9CZI652GF+r33SGdu1FNacjFN9e7SnT8Xq6SFfwQDC6DmkWJ5NL?=
 =?us-ascii?Q?KTpx9sqyLAvn6gcvET6R0WYFR7UAb80u7Ktpw3zU36nwAW3cPRExt7IZNRaJ?=
 =?us-ascii?Q?TkVgxhJ2IKgrClk5UDgFvS9uEClEcX9+RIQlSPLbj2a/KXuyp1miHGgnVPHt?=
 =?us-ascii?Q?79gmDZRdA14mUNuuYSDzOt2pBcP5RQ+ZnmFpPehDVZQMIMp1grw/2Z8yM5if?=
 =?us-ascii?Q?zOVo008YNWjDrrcRW8nH0OMmNJ6w6+zcXj6Np0sTLiY63Gp2lf9OBHeMOZWc?=
 =?us-ascii?Q?SKv/jUHrfoRuRxH47o5smYrqVmlQMTNYpA3IPfEbctUtDsXg24gbEg+N+OrH?=
 =?us-ascii?Q?hKLuR+FehhTsmPtb+vzQzOeX3rANrx/PKDI4R6hehKX2uBxPU2oYh9uNhhSk?=
 =?us-ascii?Q?YJWfyzQ0dO1OlUxSxoEXypeJ9MlknI0=3D?=
X-Exchange-RoutingPolicyChecked: ZS8HNgCDSgpKepBGG1kw0+qXu2LNnz10ZKlmzFTam6qWMuvUH39UxaIpgWSblozTlgmDwG6l/5Uva+lK2lWQYQgHUj10/9FEQvvnmRoIrKFP9BWsT8b5BCB1QrRYkZKAEtdO2TynEqY2hetdQS+rZEkaPM4obeoEsXdvokxvVJRO4j60MjKXiA0Xkklyc0fZoKSvErsoOgp/33lod+gdX9QyrDlRNiX4VjB1GI1KRSuTPnctEVTaLspTL4A/DvVhj4fqWwtmIYpgns9RvgZmHjs4Jk70Fx3/PYRJbSJluxNJIxdY9HH+BE1Ixq0lecziMmGOjnt7Eu0caTgZ3EUjag==
X-MS-Exchange-CrossTenant-Network-Message-Id: 90d4e454-53c9-4f09-98a4-08df5fb7e853
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 21 Dec 2026 23:12:39.2275 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: JfK4C/JOcEH7Y9YOawcy44av9JcHx8yHOSJNAsAJksBLKw85QZIuPZID46reKjwl4JE41mHfEDoSzeHWyl8MGg==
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

On Mon, Dec 21, 2026 at 03:49:31PM +0000, Matthew Auld wrote:
> xe_pagefault_queue_work() only calls xe_pagefault_cache_start_invalidate()
> when a failed fault does not have XE_PAGEFAULT_ACCESS_PREFETCH set, leaving
> the previous successful fault's local cache live after a prefetch failure.
> 
> If a valid mapping (for example [0x10000000, 0x10010000)) shares a 2 MiB
> window with an unmapped address (0x10010000) on the same ASID, a
> non-prefetch fault chained onto the failed prefetch fault inherits its
> error status in the ack loop:
> 
>   CPU0 (pagefault worker)             CPU1 (IRQ handler)
>   -----------------------             ------------------
>   service fault A @ 0x10000000 -> 0
>   cache = [0x10000000, 0x10010000)
>   pop prefetch fault B @ 0x10010000
>     pf_work->cache = [0x10000000, 0x10200000)
>   err = xe_pagefault_service(B)
>                                       fault C @ 0x10002000 arrives
>                                       xe_pagefault_try_chain(C)
>                                         /* hits pf_work->cache */
>                                         B->consumer.next = C
>     /* returns err = -EINVAL */
>   /* prefetch: cache not invalidated */
>   ack_fault(B, err) /* prefetch */
>   xe_pagefault_match(C, cache)
>     /* hits stale cache from A */
>   ack_fault(C, err) /* CAT error */
> 
> Because C matches the stale local cache from A, the while (pf) ack loop
> skips unchaining and requeueing it and acknowledges C with B's local err
> (-EINVAL, without PFR_PREFETCH), causing a spurious CAT error.
> 
> Invalidate cache_start unconditionally whenever xe_pagefault_service()
> returns an error so all chained faults fail xe_pagefault_match() and are
> requeued.
> 
> Fixes: f2b4b3f81466 ("drm/xe: Chain page faults via queue-resident cache to avoid fault storms")
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_pagefault.c | 3 ++-
>  1 file changed, 2 insertions(+), 1 deletion(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_pagefault.c b/drivers/gpu/drm/xe/xe_pagefault.c
> index a2d951dc2bdf..68caa6e8f66d 100644
> --- a/drivers/gpu/drm/xe/xe_pagefault.c
> +++ b/drivers/gpu/drm/xe/xe_pagefault.c
> @@ -715,9 +715,10 @@ static void xe_pagefault_queue_work(struct work_struct *w)
>  		err = xe_pagefault_service(pf);
>  
>  		if (err) {
> +			xe_pagefault_cache_start_invalidate(cache_start);
> +
>  			if (!(pf->consumer.access_type & XE_PAGEFAULT_ACCESS_PREFETCH)) {
>  				xe_pagefault_save_to_vm(gt_to_xe(gt), pf);
> -				xe_pagefault_cache_start_invalidate(cache_start);
>  				xe_pagefault_print(pf);
>  				xe_log_err_info(pf->gt, PAGEFAULT, err, "Unsuccessful response\n");
>  			} else {
> 
> -- 
> 2.56.1
> 
