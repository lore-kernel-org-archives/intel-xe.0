Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BDE36606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 20:42:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=K2e1AL1C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7F50310E9F8;
	Fri, 11 Dec 2026 20:42:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E73CF10E9F8
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 20:42:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797021760; x=1828557760;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=h4TnH6HrKYLGTnXiGvvZQ33skS0NkfEYoRAp6BnWL8I=;
 b=K2e1AL1CQsRwMIVDhGsqd73m8upzmylK68zUXJbovNcod3mLxskuVnW2
 qAEzylYfxahTttwtjYnPAknHf29L+inBmWdL55gSzWzyEKP0v80PyEmTP
 L3PZooW1VYKBA/siVacdGIOiQuVshOFwiGAZqQ8/cqo+OkFerAy9LOqnf
 VvmtPAhH3rxRPiTqfCqFqNa1TBZtapqrMeKJ7U46lD45PkDU6KGaBjoNN
 Z2A7NTYpxz4vqJHl1RyAjTgve+2DwAZRp2WfqaJNH8C4mYWOS+KiJ0hfY
 zTUVmVADvS+GA6Z9vn1CBe7zpB49NnwP+FM/tC0munhgjT8UDjcg9rDTx g==;
X-CSE-ConnectionGUID: OSxLfIZ3QEOnBBB8Iy91wQ==
X-CSE-MsgGUID: Si9rKeiURcKeMADAhW5fRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6000148"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6000148"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:42:40 -0800
X-CSE-ConnectionGUID: JpJDrCPVS1qRKHTqfG5qkQ==
X-CSE-MsgGUID: JLFkBATXShqlIOimHq0uTA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="15858898"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 12:42:40 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:42:38 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 12:42:38 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.20) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 12:42:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=NncEXse/QPyWA4XdCY+wuHUPW5TMUvHKPzA4+v9AZu/KfM+/ybnt4X59anD0EO/C2zcz5Zm1La0o5mBJLWfqlQr96jhJaJCwbxOS4h0awbCfj6YpOn8Jv9KikZqZGbZO/netrzPAIbyAZ42OpZlLbU2j1ZoUyfiW7i/DGegw5l0/WbFZbmZSWS4H5z/sDudunoozZjZ+yAno98ZPKGKgRWvd4xVwYJvMqn377ESdDhdQMPt8RJnTAVks3h6Zvmxh1t15UUJCtSyit7zx35NoUlmtgp6evX+Ql/87hJ7kaEqCpYV2+ks3xlYgfyU7RdTmDc/+NLUC+cn1z9IwjVq0qQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=h4TnH6HrKYLGTnXiGvvZQ33skS0NkfEYoRAp6BnWL8I=;
 b=lXebaJze/3Km9km5QHtbNPT7yUVKR3De9z9bhwO16P44XnFLZrqM/VpP1tcsgSv8m+ArcAxOmOiL+dOiHnMRxvY2JhVmQpWovA4LxtgWzoiDxLFv14iShz1nFPh7mQGpF5TvPU/aYFrvza6OBCNgUyv5LA2T24jXShPSaotMHSl2gapMITyNJgfvMBkSh6L9JS2LsmJ3BeaM4irChaBnvgklkwt2RKn37iqfxCru+IfjkUQ8J/C820eI9yqAk3N3+Onzv/L0PKWzTbIfELOLEH2pB7Rg/18+hoZYwRqvTL/sdLS/rL7ig07EFBzkIjqSq+EvsLzwwBWRuw8OmDiuCg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by DS6PR11MB281697.namprd11.prod.outlook.com (2603:10b6:8:529::12)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 20:42:36 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0709.005; Fri, 11 Dec 2026
 20:42:36 +0000
Date: Fri, 11 Dec 2026 12:42:34 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Brian Nguyen <brian3.nguyen@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH v2 6/6] drm/xe: Allow VMs to be created with their own
 TLB invalidations
Message-ID: <axxgOiiUGiqLEaO6@gsse-cloud1.jf.intel.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <20261211001041.2772922-14-brian3.nguyen@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261211001041.2772922-14-brian3.nguyen@intel.com>
X-ClientProxiedBy: MW4P222CA0007.NAMP222.PROD.OUTLOOK.COM
 (2603:10b6:303:114::12) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|DS6PR11MB281697:EE_
X-MS-Office365-Filtering-Correlation-Id: d5a29e96-f58e-4031-ff6d-08df57c74a25
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|4143699003|11063799006|261009223027099003|261021121427099003|261021123027099003|18002099003|22082099003|56012099006|261026140227099003|261102123227099003|261028144727099003|261022105027099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: JQvgHR3QS+sewzaW9vwACkL8CSkjEgpe0eN43y5iKHK87udMST6rXhi9NhVr6hoC4SUvy2V1HSbDfpcc7PRljbvKBAQ1mcouvuoxS0ah9BGW31SG/V53s1mClSMA2LZHZ/ja1oM9NK4j3KfI/eZTNtlBPgHyJomPCvRP/WZGs3+hJIeQjNFImN/13PA89qklaRxJa7kZzTfEafs7pA4GK3QBfnKmQ40rfp+lHsbI6+K5eg+xZXtzuNBNtEufv0dESDGK1z5PFvL0HZpJ/6lqQOhqRHidfVxUfI+TNucoZ/AElaemYXMTjVqtUXLmpgJ9qhcfnaXGrNm7npAJKUdH6VCBqe/iR8lf3TZoB8bOFIiAQrLSqj5uYeQjZctJxjbzyCVwI8tDDE0doQFh/QKCQo7NdLaNPy7gA1y0fUC4FXEl5p3LC/vIhOpMCsKpO9vpayt3EAsma+e8A0XEvgsnFXigQtkym9PlvC4/PqchI4UU5dR9Z2YQTL145YMYpg+elk1bUM3srP3NfQcfK1Q0Lbhj6zV4X9Ly4eWTcbP3RL9DJ+xK3qft6r7YPQ9p14IMjtSPuadcEyPwyyr6E8JjzbLdkiSbEL9Gw38KmluS37OTBTEagsP62tXb1WehuN+aOc+IZ4NiBhsLnNOqIf0mqOY7yAah1JS7+U6M2kM+l7E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(4143699003)(11063799006)(261009223027099003)(261021121427099003)(261021123027099003)(18002099003)(22082099003)(56012099006)(261026140227099003)(261102123227099003)(261028144727099003)(261022105027099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?qBuCM+yIh3Z6VLA9J3+lxZOKoyX0UNNlRy5TfwepUFoJ9se5mT2CqJzzNFkP?=
 =?us-ascii?Q?4sYXqkE3uM6c5Ck1TIIsXv7vA/CRF8Q/2Co+OmTZNRAu14R4M9KsWV47mH64?=
 =?us-ascii?Q?p4rYo0N09FdypYUwuIIY28ahkQapYkmUSl9Wab4Pux/LmyMRwXBjJ8ntWkQw?=
 =?us-ascii?Q?no/HiFPc9x1l+ZhvpHvY0zp5xDpnfarcEQtbqh9Jgn/swzoa2p77+9gsXKai?=
 =?us-ascii?Q?ZmnHBJ3Kgo0Qy5jUKqG9I40gjoJ9YnZcgpb7qU+dQ/hw4bX62eLD/nLs2oHd?=
 =?us-ascii?Q?Tciea9xgjpMThOcBHwP4k3WQXs61l2Dqa26zrAyT3WzaFSi3pDUnjpVIUgV+?=
 =?us-ascii?Q?qmmoe4EddG3wYjrpxcsrjhguJrXxIGTjqAP3UNz2C/9jVECfVipa7MK3GrDL?=
 =?us-ascii?Q?IXACJtfzUDYqgvRMiRHQr0W81GEl2VrfdB/tjq8QMQqdiGWDYu/KwjAjitFa?=
 =?us-ascii?Q?8RYYF2hN/IAv9vx8xqznIi6EmnOV2ehOd8D/NK/EFhCRULS1ruWzvU4kEoTw?=
 =?us-ascii?Q?jJfH8RSJjB6AVHeDrdbFk/xsS3S7uUsQXkaho9kNGG9LTIL4y0EbBOPrVTAY?=
 =?us-ascii?Q?nN2iCgzDqmHgVCBKmRWRSLAFudspiBXkr08SUpGFFALM6z8FNprvzj23stdg?=
 =?us-ascii?Q?CEX/B44a6HUxN+B2mRoU4oF/gh7X58VtwtW/i2CVoY7HEm5b5vAiL3EiHWV6?=
 =?us-ascii?Q?8cip5AXAxnjFfafWk8bCMnQOFOUBND+61bZpbmfWMawHS3XXjwUvYlNJaQn4?=
 =?us-ascii?Q?S7R8+rO/iPTeM1rVKlrX4X0YAUYKeQ2agxbXrvBjL0Qso0SHZkPCuga67NsU?=
 =?us-ascii?Q?ItWGNfn6452B2BCrTKgO7O5qMLzJ5pa7pXi/WpZV/NE9mOrHfGbzSqsDrDC7?=
 =?us-ascii?Q?pscWKlCPbXLTAwKAkBSfLdYLRK+5/ZfSMHrRTRknYvF0jjLIPyLg2nTgO7Bp?=
 =?us-ascii?Q?lUhfVkRG1PCRpbxWgrZHiHVzGhKhOKXcaGdx9yTm10tJNlT+bOwpYXpvVkLq?=
 =?us-ascii?Q?l0bMAgPyb/wmsZkuYsTbwFmw5VE9NyS5gTpLjIca9fyDyDNPl0mb7pXZZ2i6?=
 =?us-ascii?Q?2m1dExHR0DRhBaMfin9pl8g/gwNnmFE/UokXCDV5Ch/n1MZ1xPtMVK/s6zHk?=
 =?us-ascii?Q?3GBDlnnaXF2jIHuBsKxRO6w2Zq4ckty0CKBuTW9zyDcOu3UjdnPYA9YG/Vzb?=
 =?us-ascii?Q?Stj6klLL8LF8eYnqHbxRNsS3nih4C/JAxc90ssx1fcWo2a3WbSzmPdTol6Tz?=
 =?us-ascii?Q?hdh4ESqgPuehMhQyQxMaDUVMr3fG+3bEdR/TwXEJ3O99gbDyUDU75jdpf89y?=
 =?us-ascii?Q?i9vinMpVHodWfew1nDb5ya5TM1wdCTHUDVf44/WTcJ63L4FthSSxnlFoo9Wb?=
 =?us-ascii?Q?s1Sh/magOiijG/iUDBtW/RF+Il4b2n39lD0QOVOlNYk1ChEjBZrksLfujiI5?=
 =?us-ascii?Q?TmeZLLCGgGxOV+QmbnL9hMOjftVEmH/fN0PnbblpytB1oIRrGM4rw8wk64Mn?=
 =?us-ascii?Q?82OUqX9Fkj8hxEH6KO8ABzFR0yCdULdevkcRH4tA8HbaQhHmy23KOSyc0PFD?=
 =?us-ascii?Q?1dIxBX1w+WfScCvHjKv/nu9He+zCNBSVgP8fBUSze0lPyq2t8jU2wk193sBF?=
 =?us-ascii?Q?KLWuWNClGy16ynKLPcHho7l/GXu0ujM8G+hFRdYwnyPxW/2O0PSkFNiOM7HZ?=
 =?us-ascii?Q?V2jzDxDHzBsLpJYGtK9h26IuzvuFyAJQevOQqk/qKw6b+sC/A3/NU1wpBokS?=
 =?us-ascii?Q?rZjPBvB43LQNrYIaQJ6pp7cNQADf9ao=3D?=
X-Exchange-RoutingPolicyChecked: ifViQ8fOhrE4NpZtXAK9TviLvWOmsWG9IeskMMZa6ZhXqg20uE+PB+nUhHwSQCvC4f+y+aH9REsU28JA6vom2jsoHxOB7cKqZlgEJ+l00wyqPCnzTYXMZaFUstkxQM7qmV6+WzYcQwH/H/pvHMCTXAJD+0gYHWUf1ShwDUJukuVYFinCIM5gJ1lEt19u8KZFrR/7CKdj/N06UVdHBMD+1JfGlcpWVosh16IdvDEo0kdZfo5skQ5ezbiAGmEB5k3hLwO4kHATWdPw9r1bywERWZG4qI4omHgzRz86YRLDp/buBUJ4KiUc9cth6LFBtKbdzVdb0niNO6zZddpNL9GK6w==
X-MS-Exchange-CrossTenant-Network-Message-Id: d5a29e96-f58e-4031-ff6d-08df57c74a25
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 20:42:36.5255 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: q/uTQbMt5dZPlvOlbyw31MtaTcJLGvfcsG2EECBD7gipACDEFIpZQCxxhCsofoq4FglgHSaXGLmMTGyQUlfbBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS6PR11MB281697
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

On Thu, Dec 10, 2026 at 04:10:48PM -0800, Brian Nguyen wrote:
> Add xe_vm_create_tlb_inval() to create a kernel VM with a given mask of
> TLB invalidations, rather than the mask of all the GTs' TLB
> invalidations used by xe_vm_create(). The TLB invalidations in the mask
> must already be registered with xe_tlb_inval_init_common().
> 
> This is in preparation for a future use case; there is no in-tree user
> yet.
> 

Maybe let's hold on this one for now, if this merges someone might try
submit patches to remove this, etc...

Since it is really quite small I don't see a huge cost of maintaining
this out of tree until an upstream user lands.

Matt 

> Signed-off-by: Brian Nguyen <brian3.nguyen@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_vm.c | 29 +++++++++++++++++++++++++++--
>  drivers/gpu/drm/xe/xe_vm.h |  2 ++
>  2 files changed, 29 insertions(+), 2 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index 471c49f6f793..3939de7f67d7 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -1733,7 +1733,8 @@ static void xe_vm_init_prove_locking(struct xe_device *xe, struct xe_vm *vm)
>  	up_read(&vm->exec_queues.lock);
>  }
>  
> -struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
> +static struct xe_vm *__xe_vm_create(struct xe_device *xe, u32 flags,
> +				    u32 tlb_inval_mask, struct xe_file *xef)
>  {
>  	struct drm_gem_object *vm_resv_obj;
>  	struct xe_validation_ctx ctx;
> @@ -1757,7 +1758,7 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
>  
>  	vm->size = 1ull << xe->info.va_bits;
>  	vm->flags = flags;
> -	vm->tlb_inval_mask = xe_tlb_inval_gt_mask(xe);
> +	vm->tlb_inval_mask = tlb_inval_mask;
>  
>  	if (xef)
>  		vm->xef = xe_file_get(xef);
> @@ -1954,6 +1955,30 @@ struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
>  	return ERR_PTR(err);
>  }
>  
> +struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef)
> +{
> +	return __xe_vm_create(xe, flags, xe_tlb_inval_gt_mask(xe), xef);
> +}
> +
> +/**
> + * xe_vm_create_tlb_inval() - Create a VM with its own TLB invalidations
> + * @xe: The xe device
> + * @flags: VM creation flags
> + * @tlb_inval_mask: Mask of the TLB invalidations caching the page tables
> + *
> + * Same as xe_vm_create() for a kernel VM, but with its own TLB invalidations.
> + *
> + * Return: The VM on success, ERR_PTR on failure.
> + */
> +struct xe_vm *xe_vm_create_tlb_inval(struct xe_device *xe, u32 flags,
> +				     u32 tlb_inval_mask)
> +{
> +	xe_assert(xe, tlb_inval_mask);
> +	xe_assert(xe, !(tlb_inval_mask & ~xe_tlb_inval_all_mask(xe)));
> +
> +	return __xe_vm_create(xe, flags, tlb_inval_mask, NULL);
> +}
> +
>  static void xe_vm_close(struct xe_vm *vm)
>  {
>  	struct xe_device *xe = vm->xe;
> diff --git a/drivers/gpu/drm/xe/xe_vm.h b/drivers/gpu/drm/xe/xe_vm.h
> index 06552efafba1..7baf7385b5b8 100644
> --- a/drivers/gpu/drm/xe/xe_vm.h
> +++ b/drivers/gpu/drm/xe/xe_vm.h
> @@ -42,6 +42,8 @@ struct xe_svm_range;
>  struct drm_exec;
>  
>  struct xe_vm *xe_vm_create(struct xe_device *xe, u32 flags, struct xe_file *xef);
> +struct xe_vm *xe_vm_create_tlb_inval(struct xe_device *xe, u32 flags,
> +				     u32 tlb_inval_mask);
>  
>  struct xe_vm *xe_vm_lookup(struct xe_file *xef, u32 id);
>  int xe_vma_cmp_vma_cb(const void *key, const struct rb_node *node);
> -- 
> 2.43.0
> 
