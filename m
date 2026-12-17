Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CE670606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 21:50:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AYAT4ZjW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 944C310F096;
	Thu, 17 Dec 2026 21:50:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DBC6B10F0F6
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 21:50:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797544219; x=1829080219;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=AqSuCJeZLbIPUHx4o2mgMa3vFFlnJ6Ij9iDTbvDr82s=;
 b=AYAT4ZjWnmfHBPPyjqvOqlgr4Kg3xIotI8nKMHZI82bIo1IrCGvhq4++
 vmxDOtGTMcUvpj8kkFIB/lEtlu47viTucCb43VgwTGIm+06npwTe+EKzf
 yTo94ycCgcFXQj7MMz5Jd20GYNfECp522R08FupDtFMkfEq/SX/76Pg8K
 Kpj6aeOwAAHuRL3hQJzkX5oDHVhKfcKcuRIwGTUiUKgftp0ShEyotcmSG
 0xhyYJ/tYELIxtExKcYqyM2Zvlwx0sgb63IjVXtRC8N40wPUn+BguTrSp
 HWTUjl5TFx4hOC1TeNa6s38vynWR8zljRCi7c4ltHlmftJ0D/9vJij5qh w==;
X-CSE-ConnectionGUID: Qrf0y7tARzKjcLmNjvIlEA==
X-CSE-MsgGUID: hwFFnOJuQmKnI8zLvx3pUQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="817434"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="817434"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:50:19 -0800
X-CSE-ConnectionGUID: RJil1vJkS2yEc7QzLui5aw==
X-CSE-MsgGUID: BKNgZ6dGR1m67nJOOp5jtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18097576"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:50:19 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 13:50:18 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 13:50:18 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.44)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 13:50:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hHigiiq9SFiTuDEy5WcGHJhq6On+ywzMX0onjpUOsaGOMMuSdmFrNiynR+b7ikmbfhIXEMNWdTxbST6ZcBBvn8RTIa9WifMxb7dzcAtJ8/GTpMF6xYzUKvHwlhsD/JCmCmdHVjLuwIitEo71Uw/KXjlzZyXLzUDAvMgc8TY5acAC1kMpuB0spKqBa/sItkHcqYGZnamuQDcCx5RoM38VcBuHrsPafDzPkjVVpq4DiGBmzFqEyI1SY4XC64md2CztViHXL1LJ+Ii0mvmytzOyCJhP1TzkrNL2qA8Ttr4e9YKds9iAalxhuwDE3AYhpvyzt5fEckEd08gd2NwQDqhgpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wEvMRU0XhOqw9XKkWbTksMXs18vKhqPLdPB/PLm55IY=;
 b=V8KUDdKYQ4SF9V8sTaCn1WmuRE9Mls+g/4Fq0nWd57KOMVkDj5OEhMigkYDy09oUcSkb5O2MqNcXAgXnnuhp8ehbArJ7XZvA3loVzWBrq5jlo0Y6fXqE/DhjSodgYL3Lmm3YbziwrBfpjNrJNaEVBzL27E7COysKYN5nRH5zqOFF/0M9KbahImn/IuaunN+1o5MN3ml5i8RBjlRxHfcdvHiONMztcWRvq+wsMUBBIcUFByuBrfIhhQyeOXxwCyCKDw8ID3NDgCiN2wPE02o0KGNrw6cdNztGezr2o2vlB91pWDUrPeAh2YyB1waqhmsUJkifdY6sn32EyR3KCEyw4g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by CY5PR11MB6284.namprd11.prod.outlook.com (2603:10b6:930:20::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Thu, 17 Dec
 2026 21:50:13 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 21:50:13 +0000
Date: Thu, 17 Dec 2026 13:50:10 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v3 2/6] drm/xe/dma-buf: keep non-p2p imported buffers in
 system memory
Message-ID: <ayRZEimfuZzHU95b@gsse-cloud1.jf.intel.com>
References: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
 <20261217-drm-tip-v3-2-dba2e94b3d37@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-drm-tip-v3-2-dba2e94b3d37@intel.com>
X-ClientProxiedBy: SJ0PR13CA0018.namprd13.prod.outlook.com
 (2603:10b6:a03:2c0::23) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|CY5PR11MB6284:EE_
X-MS-Office365-Filtering-Correlation-Id: 617bcfec-f1f7-4cc6-bf91-08df5c87bab4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|4143699003|56012099006|11063799006|5023799004|6133799003|3023799007|18002099003|22082099003|261026121527099003|261022075727099003|261021121427099003|261026140227099003|261021123027099003|261028144727099003|261009223027099003|261102130727099003|261022105027099003|261102123227099003|10067099003;
X-Microsoft-Antispam-Message-Info: BTRvVjezCAIlJUNIE/woCJVmRgCpRkvWKe70oDZElr1i87QVK5W6ktjIVIxCQ1PaLo8/O/R0LKbLkdFMx9g4Gj4gEMdoJEI8cJ1GNPq1ZXM6m9b0F14QRs4X4osPnp4EbidNyKf/2IVubLvtKkcGIs59nFjzaQqPEDSrIS/IQ6qzr9lCy1kTUQnAiCDomW+xIXZBToayyR+wTqoDfQU48C/O7/hlA7ZHCcU7F2QUQBIJ2JcArRdLDjkllMPkHaTQQxYIMXEkv5MCNFfV/8B4kV8dUda0q7HFe8v1Z5/D0jeUkG3X+kSOrYu127TdpnUoEPCwRyXc+3B6V1SXkFOdf2BwnGlairlaxZ0hM5tJg7aGPDlPWzWMYUy3DyYTNGKOGNKwZSBlLwzytPRuJRgF7caWmlkNSS8WnxSTIES11IBrMHvjcDDY88HiFzb7SfbQkHzlwZfhxCq4LlNdznvXM2YJxUPQpD3mttJ75irkMj5p4EGaynPQsrJhDzMJCAHlCR6Sy9nPZK7G1gTd6qWkMwq1BCWb+oC3JJDKiCEXSn+aypWJAQCYsTukYjBWCbdJrr3zmGa/8bI/VAt2GH8cyaUtQUEklrxLeW7sDmMVLG9mUVZdzurvT9ji0/twRUq/
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(4143699003)(56012099006)(11063799006)(5023799004)(6133799003)(3023799007)(18002099003)(22082099003)(261026121527099003)(261022075727099003)(261021121427099003)(261026140227099003)(261021123027099003)(261028144727099003)(261009223027099003)(261102130727099003)(261022105027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?1stOnv19L9gK0gfenjmhGZL3W5LoIfocMdvPOdFs4C55pzmM4rbVuOQe8K?=
 =?iso-8859-1?Q?248ODQW7U0AbxXW2U/nx+kkUE/AEMXqEuU3gYJ3cegF6KjEsmw+vUbab8p?=
 =?iso-8859-1?Q?KYh3h3UQDM/WQUHKSRhLLaUB2rrtVCzSTnQb6/4qAV6wbugy+E4tLGKz7t?=
 =?iso-8859-1?Q?cSSk7fH7ifl6JRYjoR6F5EbS7hCSpbYwuawDdfMYEwNN+vsVMjieETiNJV?=
 =?iso-8859-1?Q?Sj4WYS1pCwHC/byeAkWS2Cx4H5FzovdCH2kjFGdmkcSVdZKs+poeujPdj5?=
 =?iso-8859-1?Q?wObAcHEXOx9WMfkFVjn5ecacvRQVG3llBVg3PYdDy0hr3P10mca3rg+Tv+?=
 =?iso-8859-1?Q?L7JhCugp/9JQnTz9FVb3ne9UX1EJMLqyYAM0wZHsPaYN/S0x0SwF1UJx84?=
 =?iso-8859-1?Q?1IRJSHrZXKlcKS2wJv0r1Se3tcedvXYtwn/ldumn6trHrTtFbtyQwKvu+B?=
 =?iso-8859-1?Q?QLvlDNZ/V791bcm3we2fpJQZj3LbIjex592H75KXgdruHH3XiWTnPVodqu?=
 =?iso-8859-1?Q?vHOdPSRyNjQCZIDITZyFQg95TTtN0jcEJqEfifGTGQa5FgtRnbGnvR6KOY?=
 =?iso-8859-1?Q?ThUJwu9cv4FSSuvPFBo5r23+zIRCYqlo7Qpn868SH7NEfO3LQSlxh0fI2r?=
 =?iso-8859-1?Q?hBlwxAsrtzw0zLq+edidXoHvNaiLg0H9w2kuO6K+lanDjO+VemxCegLVLt?=
 =?iso-8859-1?Q?2J2JLmwM7HuuWlmDuPbdcfaFxkHa3/1uIWALipyUGLnylTvebKi75+elk2?=
 =?iso-8859-1?Q?dM4ltzd79770RqTPB677qhAbVp18eBcmiTuRqxHPcUZ5h/wSCwyckrG7Zz?=
 =?iso-8859-1?Q?GosrC1o0r52sktTi3TwDnDlNmK2NxnfWYpZFpT/Pv50mp9TCP83uIk+0oM?=
 =?iso-8859-1?Q?u4tLWkf5zt65/UFJgBcvFTHE3c7izjPdcy6tVl9GOO020s6UEhT9upSf14?=
 =?iso-8859-1?Q?WUVi311dJnubTimnzAHFVI0EOspuxbQKavLbrHHDFo6paGwZWpBQUvesk9?=
 =?iso-8859-1?Q?WHI/1RdS70g+6hDyicnK/Yyckj/Us+JW4eNBe0lfiiv7nMLc+ij+iStTu5?=
 =?iso-8859-1?Q?MIUXGY/h5fnW52G+i1X1sWYxRSbC54bYixtEUEAA53LT0fB9s2n/wY6FeN?=
 =?iso-8859-1?Q?b1yX4SULZB/EjzRdMPQQUKYr60W9AbVfc96NHuLHSna4J/32kyXtnn6ZkR?=
 =?iso-8859-1?Q?qcBjv/TYm96Bcpg3cn6bMrc1kJmoo30fsNni/pfmIWPsfnR5kBi6Hb+IiD?=
 =?iso-8859-1?Q?auJsegulWRf152EQ0pYK8pe3DNBrbfg6EhWE8VykggjsE1LBift+GwwhwM?=
 =?iso-8859-1?Q?eENe6O2urHzO3ubJr3z5SpInpEj8BdA1mgqAE01mgiYE857cfY/u1VFOF+?=
 =?iso-8859-1?Q?twDvOcJ056hL3dvpR01rYK7lHRMNezE2fV1igbMiTia2hQ+qBJU6vPlM/L?=
 =?iso-8859-1?Q?vAb7f7l9cLvwuxrX2YPlf7Ph6X5psKbBRIgwVR89/T1w4KO5Em1XBrwRiX?=
 =?iso-8859-1?Q?1EoahVrE+vYaEvvPrbZWZ0QOYlkV8Rf8OW63jVe2VAub8RCm+4betEbWrM?=
 =?iso-8859-1?Q?nvQN6+KB4EnHmZx9/xD4PeYdOvHl2t5FwbSfBykbsHBYEZrqnExKQo9aVo?=
 =?iso-8859-1?Q?KkPPXnOQYK6T0jDBa2v/apNlgzSKlCx6vNTeb/9a+Za2dQykniOfaw79Fw?=
 =?iso-8859-1?Q?MYTpvAOxdmB1Sfrtl+UxRB3YG0XGJGzi9OwFXwwUBOkKLENlL+DynXFf2X?=
 =?iso-8859-1?Q?H7N+/R5LQvqD6TU8V35IcUwYLWQ60KrhsZ+koV1qUzeRRs8Z9I4bu50g+O?=
 =?iso-8859-1?Q?VAHOnWhtBv9NIcvOzqSKiYuP1N2dhU4=3D?=
X-Exchange-RoutingPolicyChecked: iEf/ijMo13sdNEKRv4RvVvroEQq+FAYlKTYRpz0TR18cdlXdDtOl/RWFNHtUsJN5koqzoJLrJ0E5dMvhV49KFviIBgCT5m5MO5BfEeNHqS6/MwCO5FEXrygGroUXeM5MjX7TVpmM7mr+YZZqItsAMNQflX+tK39lLt25d0opZNF4NLjPjQy6Zx9MIlSMOeuM5B5JRUrJXeJre7juwpakH7LUuk+jCxcbqvTyf3SavnFkNJpN6t1bqHXpoEhzqTlNJ5XzcMdEu5zE1VzAHvLbq804PE9vossSRrBDDcZYRuUtFRMtEUKNQFu3+u8mFoRgR8+iDxPu89ZPVywb3E51pg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 617bcfec-f1f7-4cc6-bf91-08df5c87bab4
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:50:13.4813 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +JwuNYCiAXVecn8TU0CsjFMFXVzEEY8S5fgyRZ3opJDg1batBBxHdjn7zjaTvoZYJNSnK3mFHFrqNKH0G5m8XA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY5PR11MB6284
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

On Thu, Dec 17, 2026 at 03:49:33PM +0000, Matthew Auld wrote:
> When an exported buffer is mapped by a foreign device lacking peer-to-peer
> DMA support (such as an integrated GPU for display offload),
> xe_dma_buf_map() migrates the buffer to XE_PL_TT so that system memory
> pages can be accessed by the importer.
> 
> However, since commit 5c87fee3c96c ("drm/xe: Attempt to bring bos back
> to VRAM after eviction"), XE_PL_TT is marked with TTM_PL_FLAG_FALLBACK
> in the buffer's placement. When DMABUF_MOVE_NOTIFY was enabled by
> default (meaning dynamic attachments are no longer pinned on map), the
> next xe_bo_validate() during render submission sees TT as a fallback
> placement and attempts to migrate the buffer back to VRAM. This can lead
> to constant ping-pong.
> 
> To fix this, introduce xe_bo_migrate_tt_sticky() which records a
> temporary sticky placement in XE_PL_TT on successful migration.
> Subsequent validations use this sticky placement to keep the buffer
> in system memory until the non-p2p attachment is detached or memory
> pressure forces a fallback to the default placement.
> 
> v2:
>   - Only record sticky placement when the BO also has VRAM placements
>   - Only reset sticky placement in xe_bo_migrate() when migrating to a
>     non-TT placement, and update kerneldoc
>   - Assert BO lock is held in xe_bo_reset_sticky_placement()
>   - Also use xe_bo_migrate_tt_sticky() in xe_dma_buf_pin() when
>     !allow_vram
>   - Only reset sticky placement in xe_dma_buf_detach() when detaching a
>     non-p2p attachment
>   - Use a single ttm_bo_validate() call with XE_PL_TT primary and VRAM
>     fallback placements (backed by a bool sticky_tt) to avoid retrying
>     ttm_bo_validate() with a wounded ww_acquire_ctx on eviction
>     contention
> v3:
>   - Mark non-fault-mode drm_gpuvm_bo entries evicted in
>     xe_bo_reset_sticky_placement() when all sticky bits are cleared and
>     the BO is still unpinned in XE_PL_TT, so subsequent submissions
>     migrate it back to VRAM
>   - Convert sticky_tt from a bool to a u8 bitmask with
>     XE_BO_STICKY_TT_DMABUF so callers own independent sticky bits
> v4:
>   - Also mark non-fault-mode drm_gpuvm_bo entries evicted on the last
>     unpin in xe_bo_unpin_external() when all sticky bits are cleared and
>     a VRAM-capable BO is still in XE_PL_TT
> 
> Link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9415
> Fixes: 5c87fee3c96c ("drm/xe: Attempt to bring bos back to VRAM after eviction")
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> Cc: <stable@vger.kernel.org> # v6.12+
> Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>

Reviewed-by: Matthew Brost <matthew.brost@intel.com>

> ---
>  drivers/gpu/drm/xe/xe_bo.c       | 114 ++++++++++++++++++++++++++++++++++++++-
>  drivers/gpu/drm/xe/xe_bo.h       |   6 +++
>  drivers/gpu/drm/xe/xe_bo_types.h |   7 +++
>  drivers/gpu/drm/xe/xe_dma_buf.c  |  23 +++++++-
>  4 files changed, 146 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_bo.c b/drivers/gpu/drm/xe/xe_bo.c
> index 82a32259a731..ac5dacdd51b2 100644
> --- a/drivers/gpu/drm/xe/xe_bo.c
> +++ b/drivers/gpu/drm/xe/xe_bo.c
> @@ -3473,6 +3473,23 @@ int xe_bo_pin(struct xe_bo *bo, struct drm_exec *exec)
>  	return 0;
>  }
>  
> +static void xe_bo_mark_vram_restore(struct xe_bo *bo)
> +{
> +	struct drm_gpuvm_bo *vm_bo;
> +
> +	xe_bo_assert_held(bo);
> +
> +	if (bo->sticky_tt || xe_bo_is_pinned(bo) ||
> +	    !(bo->flags & XE_BO_FLAG_VRAM_MASK) ||
> +	    !bo->ttm.resource || !xe_bo_is_mem_type(bo, XE_PL_TT))
> +		return;
> +
> +	drm_gem_for_each_gpuvm_bo(vm_bo, &bo->ttm.base) {
> +		if (!xe_vm_in_fault_mode(gpuvm_to_vm(vm_bo->vm)))
> +			drm_gpuvm_bo_evict(vm_bo, true);
> +	}
> +}
> +
>  /**
>   * xe_bo_unpin_external - unpin an external BO
>   * @bo: buffer object to be unpinned
> @@ -3492,6 +3509,7 @@ void xe_bo_unpin_external(struct xe_bo *bo)
>  	xe_assert(xe, xe_bo_is_user(bo));
>  
>  	xe_bo_unpin_account(bo);
> +	xe_bo_mark_vram_restore(bo);
>  
>  	/*
>  	 * FIXME: If we always use the reserve / unreserve functions for locking
> @@ -3524,6 +3542,32 @@ void xe_bo_unpin(struct xe_bo *bo)
>  	xe_bo_unpin_account(bo);
>  }
>  
> +static void xe_bo_sticky_tt_placement(struct xe_bo *bo,
> +				      struct ttm_place *places,
> +				      struct ttm_placement *placement)
> +{
> +	unsigned int i, c = 0;
> +
> +	places[c++] = (struct ttm_place){
> +		.mem_type = XE_PL_TT,
> +	};
> +
> +	for (i = 0; i < bo->placement.num_placement; i++) {
> +		if (bo->placements[i].mem_type == XE_PL_TT)
> +			continue;
> +
> +		xe_assert(xe_bo_device(bo), c < XE_BO_MAX_PLACEMENTS);
> +		places[c] = bo->placements[i];
> +		places[c].flags |= TTM_PL_FLAG_FALLBACK;
> +		c++;
> +	}
> +
> +	*placement = (struct ttm_placement){
> +		.num_placement = c,
> +		.placement = places,
> +	};
> +}
> +
>  /**
>   * xe_bo_validate() - Make sure the bo is in an allowed placement
>   * @bo: The bo,
> @@ -3549,11 +3593,19 @@ int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
>  		.no_wait_gpu = false,
>  		.gfp_retry_mayfail = true,
>  	};
> +	struct ttm_place sticky_places[XE_BO_MAX_PLACEMENTS];
> +	struct ttm_placement sticky_placement;
> +	struct ttm_placement *placement = &bo->placement;
>  	int ret;
>  
>  	if (xe_bo_is_pinned(bo))
>  		return 0;
>  
> +	if (bo->sticky_tt) {
> +		xe_bo_sticky_tt_placement(bo, sticky_places, &sticky_placement);
> +		placement = &sticky_placement;
> +	}
> +
>  	if (vm) {
>  		lockdep_assert_held(&vm->lock);
>  		xe_vm_assert_held(vm);
> @@ -3565,7 +3617,9 @@ int xe_bo_validate(struct xe_bo *bo, struct xe_vm *vm, bool allow_res_evict,
>  	xe_vm_set_validating(vm, allow_res_evict);
>  	trace_xe_bo_validate(bo);
>  	xe_validation_assert_exec(xe_bo_device(bo), exec, &bo->ttm.base);
> -	ret = ttm_bo_validate(&bo->ttm, &bo->placement, &ctx);
> +	ret = ttm_bo_validate(&bo->ttm, placement, &ctx);
> +	if (!ret && bo->sticky_tt && !xe_bo_is_mem_type(bo, XE_PL_TT))
> +		xe_bo_reset_sticky_placement(bo, bo->sticky_tt);
>  	xe_vm_clear_validating(vm, allow_res_evict);
>  
>  	return ret;
> @@ -4116,6 +4170,7 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
>  	};
>  	struct ttm_placement placement;
>  	struct ttm_place requested;
> +	int ret;
>  
>  	xe_bo_assert_held(bo);
>  	tctx = tctx ? tctx : &ctx;
> @@ -4150,7 +4205,62 @@ int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *tctx
>  
>  	if (!tctx->no_wait_gpu)
>  		xe_validation_assert_exec(xe_bo_device(bo), exec, &bo->ttm.base);
> -	return ttm_bo_validate(&bo->ttm, &placement, tctx);
> +	ret = ttm_bo_validate(&bo->ttm, &placement, tctx);
> +	if (!ret && mem_type != XE_PL_TT)
> +		xe_bo_reset_sticky_placement(bo, bo->sticky_tt);
> +	return ret;
> +}
> +
> +/**
> + * xe_bo_migrate_tt_sticky - Migrate an object to TT and record its placement as sticky
> + * @bo: The buffer object to migrate.
> + * @mask: Bitmask of XE_BO_STICKY_TT_* flags identifying the sticky owner(s).
> + * @tctx: The ttm_operation_ctx to use for migration, or NULL for default.
> + * @exec: The drm_exec transaction to use for exhaustive eviction.
> + *
> + * Like xe_bo_migrate() to XE_PL_TT, but on success records @mask in
> + * @bo->sticky_tt so that subsequent validations try to keep the object in TT
> + * instead of falling back to the default placement. The stickiness is removed
> + * if validation falls back to the default placement (e.g. under memory
> + * pressure), on any migration to a non-TT placement, or once all recorded bits
> + * are cleared via xe_bo_reset_sticky_placement().
> + *
> + * Return: 0 on success. Negative error code on failure.
> + */
> +int xe_bo_migrate_tt_sticky(struct xe_bo *bo, u8 mask,
> +			    struct ttm_operation_ctx *tctx,
> +			    struct drm_exec *exec)
> +{
> +	int ret;
> +
> +	xe_assert(xe_bo_device(bo), mask);
> +
> +	ret = xe_bo_migrate(bo, XE_PL_TT, tctx, exec);
> +	if (!ret && (bo->flags & XE_BO_FLAG_VRAM_MASK))
> +		bo->sticky_tt |= mask;
> +	return ret;
> +}
> +
> +/**
> + * xe_bo_reset_sticky_placement - Reset sticky placement bits for an object
> + * @bo: The buffer object whose sticky placement bits should be cleared.
> + * @mask: Bitmask of XE_BO_STICKY_TT_* flags to clear.
> + *
> + * Clear @mask from any sticky placement bits recorded by
> + * xe_bo_migrate_tt_sticky(). Once all sticky bits are cleared, subsequent
> + * validations return to the default placement; if the object is currently
> + * unpinned in XE_PL_TT, mark non-fault-mode GPUVM bindings evicted so the next
> + * submission revalidates it back to its preferred placement.
> + */
> +void xe_bo_reset_sticky_placement(struct xe_bo *bo, u8 mask)
> +{
> +	xe_bo_assert_held(bo);
> +
> +	if (!bo->sticky_tt)
> +		return;
> +
> +	bo->sticky_tt &= ~mask;
> +	xe_bo_mark_vram_restore(bo);
>  }
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
> index 6a1ae07d2904..417e7587b4b2 100644
> --- a/drivers/gpu/drm/xe/xe_bo.h
> +++ b/drivers/gpu/drm/xe/xe_bo.h
> @@ -435,8 +435,14 @@ uint64_t vram_region_gpu_offset(struct ttm_resource *res);
>  
>  bool xe_bo_can_migrate(struct xe_bo *bo, u32 mem_type);
>  
> +#define XE_BO_STICKY_TT_DMABUF		BIT(0)
> +
>  int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *ctc,
>  		  struct drm_exec *exec);
> +int xe_bo_migrate_tt_sticky(struct xe_bo *bo, u8 mask,
> +			    struct ttm_operation_ctx *ctc,
> +			    struct drm_exec *exec);
> +void xe_bo_reset_sticky_placement(struct xe_bo *bo, u8 mask);
>  int xe_bo_evict(struct xe_bo *bo, struct drm_exec *exec);
>  
>  int xe_bo_evict_pinned(struct xe_bo *bo);
> diff --git a/drivers/gpu/drm/xe/xe_bo_types.h b/drivers/gpu/drm/xe/xe_bo_types.h
> index beae25d3ad4b..be0ff038d446 100644
> --- a/drivers/gpu/drm/xe/xe_bo_types.h
> +++ b/drivers/gpu/drm/xe/xe_bo_types.h
> @@ -110,6 +110,13 @@ struct xe_bo {
>  	/** @ccs_cleared: true means that CCS region of BO is already cleared */
>  	bool ccs_cleared;
>  
> +	/**
> +	 * @sticky_tt: Bitmask of XE_BO_STICKY_TT_* flags keeping the BO in
> +	 * XE_PL_TT across validations until cleared or forced to fall back
> +	 * under memory pressure. Protected by the BO's dma-resv lock.
> +	 */
> +	u8 sticky_tt;
> +
>  	/** @bb_ccs: BB instructions of CCS read/write. Valid only for VF */
>  	struct xe_mem_pool_node *bb_ccs[XE_SRIOV_VF_CCS_CTX_COUNT];
>  
> diff --git a/drivers/gpu/drm/xe/xe_dma_buf.c b/drivers/gpu/drm/xe/xe_dma_buf.c
> index 90c9b90de552..49c6d7979e7b 100644
> --- a/drivers/gpu/drm/xe/xe_dma_buf.c
> +++ b/drivers/gpu/drm/xe/xe_dma_buf.c
> @@ -59,6 +59,23 @@ static void xe_dma_buf_detach(struct dma_buf *dmabuf,
>  			      struct dma_buf_attachment *attach)
>  {
>  	struct drm_gem_object *obj = attach->dmabuf->priv;
> +	struct xe_bo *bo = gem_to_xe_bo(obj);
> +
> +	if (!attach->peer2peer) {
> +		bool has_non_p2p = false;
> +		struct dma_buf_attachment *a;
> +
> +		dma_resv_lock(dmabuf->resv, NULL);
> +		list_for_each_entry(a, &dmabuf->attachments, node) {
> +			if (!a->peer2peer) {
> +				has_non_p2p = true;
> +				break;
> +			}
> +		}
> +		if (!has_non_p2p)
> +			xe_bo_reset_sticky_placement(bo, XE_BO_STICKY_TT_DMABUF);
> +		dma_resv_unlock(dmabuf->resv);
> +	}
>  
>  	xe_pm_runtime_put(to_xe_device(obj->dev));
>  }
> @@ -87,7 +104,8 @@ static int xe_dma_buf_pin(struct dma_buf_attachment *attach)
>  	}
>  
>  	if (!allow_vram) {
> -		ret = xe_bo_migrate(bo, XE_PL_TT, NULL, exec);
> +		ret = xe_bo_migrate_tt_sticky(bo, XE_BO_STICKY_TT_DMABUF,
> +					      NULL, exec);
>  		if (ret) {
>  			if (ret != -EINTR && ret != -ERESTARTSYS)
>  				drm_dbg(&xe->drm,
> @@ -129,7 +147,8 @@ static struct sg_table *xe_dma_buf_map(struct dma_buf_attachment *attach,
>  
>  	if (!xe_bo_is_pinned(bo)) {
>  		if (!attach->peer2peer)
> -			r = xe_bo_migrate(bo, XE_PL_TT, NULL, exec);
> +			r = xe_bo_migrate_tt_sticky(bo, XE_BO_STICKY_TT_DMABUF,
> +						    NULL, exec);
>  		else
>  			r = xe_bo_validate(bo, NULL, false, exec);
>  		if (r)
> 
> -- 
> 2.56.1
> 
