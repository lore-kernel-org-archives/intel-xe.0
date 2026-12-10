Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA8F8606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 23:24:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HVCvfN9Z
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 712BA10EDFF;
	Thu, 10 Dec 2026 23:24:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F06D510EDFF
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 23:24:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796945062; x=1828481062;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=JHdsqggXiKP68rrBKZhh+w/zW6rh9hvAyghbfo/wcYo=;
 b=HVCvfN9Zr5Nzeqbgts/ESGz8kAF4IkI4WNeQeQKzmVHdTdRwIJUgQ9Iz
 3HcNZVmn5vGCSMrd+jJ5739bblwP4l/IHAZA7fL5kK3a1YdTiZxM5udjJ
 vzJVEFV2iXIdrkq8P3R1seuxRXVAzr43Mw6+1kCMH/hr9DSIpC7LoTiNn
 n+E6F39IZ+6vD3Q0aYSztLAvC7lKrBhF4NiWtSBNdb5Ja9i13zIq0+dd7
 GUDk064fEALikyOvJuhej7hhABjLG47FdTFiNdidwohYQbHPbNlGePkOH
 s1SQjZN5/Rhg9hNMMGDn1FXS7blmBmGgagIIQqhpu2hxZta+MO/iJJ7Wc w==;
X-CSE-ConnectionGUID: TzYsE9XXQ7G8WYp2R3c+Zw==
X-CSE-MsgGUID: WQD141aKSxai1+DXUCqPqQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5887683"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5887683"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:24:22 -0800
X-CSE-ConnectionGUID: tiNsXNO1Tgyd9heBGm1+rw==
X-CSE-MsgGUID: N7xt5IF0SLuMAXU58VFwlw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15722985"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:24:22 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 15:24:21 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 15:24:21 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 15:24:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V7ZZazMJWyj1foXQyJpmYWVc1AkzYpHVD2mBkf+3Ky3f/qr68g6Coy3NKN4KUCClAe2WbNVN5qz56NJBZl7j8moQ8Qz0Z1GyCh5yfdfZLvLJf6QwZ1pKczkLa+bZaWxnrfMYz425RCZogHz3uAF8elohhm/4PR+Eqnt4oal6Xm2p6HQlwhuor/wSpE9vxRSTrw+OoRT4N2LIAbtMEnXkHOn3lIm9FuR2iT4FxljMbFhQlkJDjOYbQOm1gzH8ubCxZ8rmflc9aqQqXPSTamOjmc77FHTC68GFcJi2NpmVN44P30bFi3cCzWzhRS0/LrcQSH2xh0zcrvx5YjRiSDjP3w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JHdsqggXiKP68rrBKZhh+w/zW6rh9hvAyghbfo/wcYo=;
 b=qk5tYy3Zfu23XNQSVBjSYo5UrbvnUU4CFMKzv1Kk1WeMaYYJ3XYaeqJsOpyZ0zwRrqqlmMYF/f7BUI0MvKDkXIqbgbjNspEOx5bHXMa7Xs9OtMzN8XiOjy6M9E8UcuagGCZ8hViKb1PJs7KNV4/szJp9CzsNACX+3lBi8ihpPaegkWhnRD7b25Qw3cjpPiDKhrdyv1++2uteC/a9RgAsppkroQ32Rv3X9Wex7G6A+5N4eGeemoR/wVVoEzG1lQWOvvBlfuoUnk3+oRcZNuZGQELyjZ8/iWJ/WAz6Qg+Bm+bvcSBqPPokpngVOiuqSURw5Gkb+L6OTybbiaJrdWQLNw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by DM4PR11MB5245.namprd11.prod.outlook.com (2603:10b6:5:388::20) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 23:24:18 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.005; Thu, 10 Dec 2026
 23:24:13 +0000
Date: Thu, 10 Dec 2026 15:24:10 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>, <alan.previn.teres.alexis@intel.com>,
 <fei.yang@intel.com>, <anoop.c.vijay@intel.com>, <riana.tauro@intel.com>
Subject: Re: [PATCH 1/1] drm/xe: Work around media 52-bit limitation on CRI
Message-ID: <20261210232410.GY6134@mdroper-desk1>
References: <20261210220701.134145-3-stuart.summers@intel.com>
 <20261210220701.134145-4-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210220701.134145-4-stuart.summers@intel.com>
X-ClientProxiedBy: BY3PR03CA0029.namprd03.prod.outlook.com
 (2603:10b6:a03:39a::34) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|DM4PR11MB5245:EE_
X-MS-Office365-Filtering-Correlation-Id: 8ea0f806-ccf5-448f-0a77-08df5714b32a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|5023799004|11063799006|4143699003|6133799003|261009223027099003|261009221227099003|20046099003|3023799007|22082099003|18002099003|261026121527099003|261026140227099003|260925021911599003|261102123227099003|260925022911599003|261028144727099003|260925021311599003|56012099006|261022105027099003|10067099003|261021135927099003|261026130827099003|261026135527099003|261022113327099003|261022075727099003|261022115727099003|261021121427099003|261021123027099003|261021130227099003|261021133027099003;
X-Microsoft-Antispam-Message-Info: faYoKsjQXdzpvr9VlyL6kRpYF5thMZBlNduPkZwaypr3ZMWdKCb1QNZDrftmyzBj7UHT0/AZg75w8PPKOijlX2HXUfArCC+3/I96qkLE09sFssimTh/n04FcraEVRLrCNahd3wj1S1qZp93QRMig4lloElHOIAGFc5gkG1pHG0VrWbKrUIlITnSVsvEvOazKmIy2wZV7XF+otTUeM2h35SBmPl1kyZPxf1vXMI4kxESVhXO7ecRPqAHhGXaG5VOaJ+AjUw72k7LsKvV1+gv3ApoCvInO+CttaN69AecKnu/CESsn8FpO9c16gR5ZUY17gHxbQTnvVpjrY2Tb0VAY3AL7YvdGGAq3cLWVGIA0AMwUs5TxKSc46iGPFAdWpS/06MtCZlAsRKROFosLydNWSo2SAaNV6RccBP6GxjWHnHvscWAk2cmO3I/Ms9+bKH3vmwfdXDsc8bOBtrHDVic4mGnYvEKdrAHPCF/fB5O4lbQ4Okeva2Qg82hzHY3/7XRf6ug+8LEbDWCcIYONYwxe5nwlLYEBc8qEa1WA+hiibesi9fnxJc8S/IExJ4BaZVnjSDLVPyZs5mQTuaB/HkXpVfZe+9PvXLl/WJeTzCrzWCdZu/NHBs7oQWKbFahsD7CAsfEcN4CAhBcvEq3O5q4a1mHbopwAdee75QHskSk/vGE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(5023799004)(11063799006)(4143699003)(6133799003)(261009223027099003)(261009221227099003)(20046099003)(3023799007)(22082099003)(18002099003)(261026121527099003)(261026140227099003)(260925021911599003)(261102123227099003)(260925022911599003)(261028144727099003)(260925021311599003)(56012099006)(261022105027099003)(10067099003)(261021135927099003)(261026130827099003)(261026135527099003)(261022113327099003)(261022075727099003)(261022115727099003)(261021121427099003)(261021123027099003)(261021130227099003)(261021133027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?duNc5hK8uSBENDr8ekdDy6mpV8D7tXclH7XYtmSMquyiZmDAjPbsarTo7HnX?=
 =?us-ascii?Q?akLdnPVG/xyEtmVFUOgCvZwTYe+8n3OXta3oIfq7Y++l6vEwGWewpZRJ7rg7?=
 =?us-ascii?Q?ji4kq+3CNWYpaCdyKmZSaHfE0n46AR4/8tnhRfuBD4rUqQQcGuJSxXAMnd0m?=
 =?us-ascii?Q?OWX1tx5DC/10hTHVJN9prcj5bU5hDXG6BAuC+EtbqfnUhTAizEP5mV9ES8PI?=
 =?us-ascii?Q?UoUeKtLSeyH9zyykYT9j4h4sQbwThdQOa9FRo/u/ulLdN0r8CIaxcmFWqDmV?=
 =?us-ascii?Q?b8xKJX5RBroCRgMGKLAfVGk/8GfuG3J2daqB385q9dh+fvGOdLKrHLJFJzFi?=
 =?us-ascii?Q?RsxogN0luaaOe+oFaKSfUE80zR54jYGDF9i11jfg7zOlQ6+wJhHvgl05hBA6?=
 =?us-ascii?Q?yvFc/DZmGLiciRc2mPp89b1mjJJI7h1rUioAFtq5KQiu8tngmVac3x1b2XVf?=
 =?us-ascii?Q?fCRZmq5S7CZHeZDGb6SAF6QdtH0bWPTa7hjFiqHkkVeIVaF4ZPBK13OTLha8?=
 =?us-ascii?Q?jUyCRzlBdgOC+nRP6uSNI3wPyU5vajOWKF3J95GZU4HRWKMLN8Pi5a5M3Z+k?=
 =?us-ascii?Q?/hKKd6rXMpFbsObNcYjpXfnZmwvRuyQKJym1jEigXtPLGIWbiRZAtdIJylxm?=
 =?us-ascii?Q?thCta+aDtWeqZgMSZMIYB2Wuxct4JM7SsVOexnR74mY7nWE2Ds1ltjyu+I9t?=
 =?us-ascii?Q?QO50m1utAMtftJVbx5d39XjdFE+AinIQagPG8cSWJf9l5dylR4RJS8U3VAti?=
 =?us-ascii?Q?soMuIrHky21PVhTY3Tnv0F83nLgwer7hjw+EGsXtHSWhGizMvZ7QRtGmVNYS?=
 =?us-ascii?Q?C1uau4O3wtAT34Zks70/hmpiGrHF1DbgWko7orHYlawEQc3LGpCeeD1a/bfj?=
 =?us-ascii?Q?8ysAl8GpqoJM8qJ9GEgn/EWoJWemrLmHpbQ6O2RSD5avQ6dmetTAWTgSyo2k?=
 =?us-ascii?Q?yhTKVo7jd3tWzmr0WTYuHeD/J6nh6F4UMzFys2FVyJBL5gK4exiDgnkrIxwl?=
 =?us-ascii?Q?Xeu9QiXXPTHgfKwOk2UVh+knE5ZVCV9VrLiTeT9jyGgX9FRlY2iq6Xw+BbD9?=
 =?us-ascii?Q?U+uuEt1pwWtlutWMaX03wvmpsblUK+FI6SFCVUcw8nsC73MSpYlmo02/Lswv?=
 =?us-ascii?Q?/9uacd4dQr57efaedNThKvfM1DngWevce1NRIzXYGk7xjjh4+MaSiHUTx2Zw?=
 =?us-ascii?Q?T2fVVTbxoYJWI5YmmVpiCZ4WvDyEAMzTT5YGZL3NqKAPLCWuDFsLIAbAM15A?=
 =?us-ascii?Q?pwVgsxkFsAgcQSdKlyJF+vt2PQ9CirCsfYoZtES7GQhiSgm+wgZAmo7Tg+I9?=
 =?us-ascii?Q?/eGL9ztH9pfQKKaqwuQmPrwpVSVZLea4bH8p47SdDFgYg/9LI5tLzcjEAyxQ?=
 =?us-ascii?Q?teKbHk+vKDlW6BPEj25SErmi0zFpsEkfep9OJv9h0XeLMfZwR2XCBd7s+Jc/?=
 =?us-ascii?Q?doYwZrFmPUDVt3XVIMCqxHYW1rWhxBVnJV05PGc2lc7J8OrevysGS3Xpx9NU?=
 =?us-ascii?Q?XJ4v3ZXCehachi2Ur6P/0fzYlNJmXcK4rstwLNMvI56WbpCwkc3kf2yotYdK?=
 =?us-ascii?Q?Lfiug68VlZmeWtmqwwTKtCnvV7W4pcSJ4MLFcFJKpy4aZT6XADVhm7V9zjSf?=
 =?us-ascii?Q?Mk5o4bVlUqacROa6Sh+kbZDTDBJEQQQO/tYxqMxynDjJ8hjW+DSl3kd320Op?=
 =?us-ascii?Q?DAvIBUDEHwYoCZCvxysCM/4mGbAz2LCzgp1T16mzLS3sjji++WeGfRCw2Gru?=
 =?us-ascii?Q?CnV4NXAXHPHIN08+YRVVBIjYbJTKY9c=3D?=
X-Exchange-RoutingPolicyChecked: h6V9OIKP49pfxoG032sc/buFIcMHT+bkBCUeXTB1SpNZrOG5Q57ZguPWVNe0DDva0Ban9GFbKKid8UIW7BfTQ7REVrSUsd6wp2B0dmdwSFkA4plpvhMVWH351dqfbCougluqeXYrVNFEaaVL4A9R/PKKQ2mfseuH1Js3YxsgDP0Nb49lJH8QkaVtMbb19FzibFOkU3SIgX3qAWA6GjTZI/x3nebFU96dbk2EDqCmpdlVahm3oA8vWOnSg0r3n/LbjktWTdr0sh88GBRyn5+2/Y3+naDTjxJc0mprBa+hwiF4i9kKh2svcsge4/HKh8ge4hQsqIawAjjLE12Xa4eO0Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8ea0f806-ccf5-448f-0a77-08df5714b32a
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 23:24:12.9019 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fsFtBimUXvCZJ8LvmEzDxJPcRmMD5fE+lFQEYnWhEM6731w+eyn+jURt9VSdislswWOdm0PLegDqmoq848/6FXng4Kh3T6pI+MVew6shxrc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB5245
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

On Thu, Dec 10, 2026 at 10:07:01PM +0000, Stuart Summers wrote:
> CRI media only supports 46-bit GPA. With the IOMMU handing out IOVAs
> above 46 bits this shows up as ATS translation errors and a media
> GuC load failure.
> 
> The workaround for this is broken into a couple of parts:
> 1) Media is now disabled by default on CRI. It can be enabled by
>    listing it in the gt_types_allowed configfs attribute.
> 2) When media is enabled, implement certain workarounds to
>    ensure compute performance remains optimal and media accesses
>    do not result in the above mentioned translation errors.
> 
> The first part of the workaround means for the customers who are
> not interested in using media, they can retain the full 52-bit GPA
> range for a broader PCIe installation without worrying about any
> specific limitation to support the media workloads on this device.
> 
> Additionally, to ensure power is not consumed by media in this
> configuration, a new interface is added between the KMD and the GFSP
> firmware to bring media down into a low power state.
> 
> The second part of the workaround again is broken down into a few
> parts:
> 1) The whole device is restricted to 46-bit GPA.
> 2) Disable address translation in the media block alone to allow
>    faster translation for compute workloads with PCIe level address
>    translation enabled while ensuring host accesses beyond 46-bits
>    (e.g. coming from another 52-bit supporting device) are still
>    limited to 46-bits for the CRI media.
> 
> Media needs every device DMA address to stay within 46 bits. With the
> IOMMU translating device DMA that is guaranteed by the IOVA allocator
> honoring the clamped mask. Without it, DMA addresses are host physical
> addresses, so media stays enabled only when the end of the host
> physical address space (iomem_resource.end) fits in 46 bits. This is
> the CPU physical address width rather than the extent of RAM, since
> MMIO and hot-added memory can sit above it. Host memory encryption
> (SME) adds the C-bit above that width to DMA addresses, so disable
> media in that case too.
> 
> In order to disable address translation for media, a certain register
> programming which is not accessible from the host must be engaged. To
> facilitate this, an additional new interface is added between the KMD
> and the GFSP firmware to do this programming.
> 
> A VF makes its own media decision but cannot see the PF's, so it may
> want media the PF has not brought up. The media GuC then never replies
> to the VF bootstrap, so treat that as media being absent and continue
> without it rather than failing probe.

So if the VF tries to enable media when the PF hasn't done so, it will
get a timeout when trying to initialize the media GuC for GMD_ID readout
(and then the driver will just treat it as a 'no media' case and move on
with the rest of the driver init).  How long does it take for that
timeout to be declared?

> 
> HSDES: 14028632488

This line shouldn't be here.

However what we should mention (probably at least in the subject line
for ease of discovery/searchability) is the workaround number, which is
Wa_22023247043. 

> 
> Fixes: 5e0de2dfbc1b ("drm/xe/cri: Add CRI platform definition")

I don't think this is the right Fixes line; this commit has been in
almost a years worth of kernels, so this will cause a bunch of
automation to try to backport this back to really old kernels.  Most of
the changes here won't apply at all, and there was really no expectation
that CRI was ready for use in most of those kernels, let alone able to
handle this workaround. This should probably target the force_probe
removal commit instead, since that's the point where things need to be
backported to, and where this patch would actually be able to apply.

Actually this is a really giant commit that seems to be doing a bunch of
different things.  I kind of feel like this should be broken up into
multiple commits that do specific things (e.g., adding the sysctrl
interface should be its own commit, separate from the detection about
mask size, separate from the configfs stuff, separate from the
probe-time decisions, etc.).  But the maintainers would really have the
final call on how much they want to see things split apart vs squashed
together, so probably check with them first.

> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_configfs.c              |  58 +++-
>  drivers/gpu/drm/xe/xe_configfs.h              |   4 +-
>  drivers/gpu/drm/xe/xe_device.c                |  26 ++
>  drivers/gpu/drm/xe/xe_device.h                |   1 +
>  drivers/gpu/drm/xe/xe_device_types.h          |   2 +
>  drivers/gpu/drm/xe/xe_device_wa_oob.rules     |   1 +
>  drivers/gpu/drm/xe/xe_irq.c                   |   5 +-
>  drivers/gpu/drm/xe/xe_pci.c                   | 100 ++++++-
>  drivers/gpu/drm/xe/xe_pm.c                    |  17 +-
>  drivers/gpu/drm/xe/xe_sysctrl.c               | 251 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_sysctrl.h               |   3 +
>  drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h |  35 +++
>  drivers/gpu/drm/xe/xe_sysctrl_types.h         |   6 +
>  13 files changed, 481 insertions(+), 28 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
> index 3a05e1cd9dda..329cdb3c1fd7 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c
> @@ -222,10 +222,14 @@
>   *
>   * This attribute can only be set before binding to the device.
>   *
> + * The media GT is excluded by default on Crescent Island, so it must be

I'd add a "due to Wa_22023247043" to this comment to make it clear we're
deviating from normal behavior due to a hardware workaround rather than
an arbitrary decision.

> + * listed here explicitly to be used.  All GT types are allowed by default on
> + * other platforms.
> + *
>   * Examples:
>   *
>   * Allow both primary and media GTs to be initialized and used.  This matches
> - * the driver's default behavior::
> + * the driver's default behavior on most platforms::
>   *
>   *	# echo 'primary,media' > /sys/kernel/config/xe/0000:03:00.0/gt_types_allowed
>   *
> @@ -323,9 +327,25 @@ static const struct xe_config_device device_defaults = {
>  	},
>  };
>  
> -static void set_device_defaults(struct xe_config_device *config)
> +/*
> + * Media cannot reach the full device address range on Crescent Island, so it
> + * is left out unless explicitly requested.
> + */
> +static u64 gt_types_default(const struct xe_device_desc *desc)
> +{
> +	u64 gt_types_allowed = device_defaults.gt_types_allowed;
> +
> +	if (desc->platform == XE_CRESCENTISLAND)

It would still be good to add /* Wa_22023247043 */ here to make it easy
to track.

At some point in the future we might want to even extend our device
workaround infrastructure to make it possible to check and match device
workarounds with only platform tests during configfs lookups before we
have a device.  But probably not worth worrying about that until down
the road if/when we have at least a couple more workarounds like this
that need configfs-time platform checks.

> +		return gt_types_allowed & ~BIT_ULL(XE_GT_TYPE_MEDIA);
> +
> +	return gt_types_allowed;
> +}
> +
> +static void set_device_defaults(struct xe_config_device *config,
> +				const struct xe_device_desc *desc)
>  {
>  	*config = device_defaults;
> +	config->gt_types_allowed = gt_types_default(desc);
>  #ifdef CONFIG_PCI_IOV
>  	config->sriov.max_vfs = xe_modparam.max_vfs;
>  #endif
> @@ -849,13 +869,13 @@ static ssize_t engines_allowed_store(struct config_item *item, const char *page,
>  	return len;
>  }
>  
> -static u64 get_gt_types_allowed(struct pci_dev *pdev)
> +static u64 get_gt_types_allowed(struct pci_dev *pdev, u64 default_mask)
>  {
>  	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
>  	u64 mask;
>  
>  	if (!dev)
> -		return device_defaults.gt_types_allowed;
> +		return default_mask;
>  
>  	scoped_guard(mutex, &dev->lock)
>  		mask = dev->config.gt_types_allowed;
> @@ -873,19 +893,26 @@ static u64 get_gt_types_allowed(struct pci_dev *pdev)
>   */
>  bool xe_configfs_primary_gt_allowed(struct pci_dev *pdev)
>  {
> -	return get_gt_types_allowed(pdev) & BIT_ULL(XE_GT_TYPE_MAIN);
> +	return get_gt_types_allowed(pdev, device_defaults.gt_types_allowed) &
> +		BIT_ULL(XE_GT_TYPE_MAIN);
>  }
>  
>  /**
>   * xe_configfs_media_gt_allowed - determine whether media GTs are supported
>   * @pdev: pci device
> + * @desc: device descriptor the driver probed @pdev with
> + *
> + * Without a configfs group for @pdev the platform default from @desc is used,
> + * which excludes media on Crescent Island.
>   *
>   * Return: True if the media GTs are enabled, false if they have been disabled
> - *     via configfs.
> + *     via configfs or by the platform default.
>   */
> -bool xe_configfs_media_gt_allowed(struct pci_dev *pdev)
> +bool xe_configfs_media_gt_allowed(struct pci_dev *pdev,
> +				  const struct xe_device_desc *desc)
>  {
> -	return get_gt_types_allowed(pdev) & BIT_ULL(XE_GT_TYPE_MEDIA);
> +	return get_gt_types_allowed(pdev, gt_types_default(desc)) &
> +		BIT_ULL(XE_GT_TYPE_MEDIA);
>  }
>  
>  static ssize_t gt_types_allowed_show(struct config_item *item, char *page)
> @@ -1525,7 +1552,7 @@ static struct config_group *xe_config_make_device_group(struct config_group *gro
>  	dev->desc = match;
>  	dev->mode = match->has_sriov ? mode : XE_SRIOV_MODE_NONE;
>  
> -	set_device_defaults(&dev->config);
> +	set_device_defaults(&dev->config, dev->desc);
>  
>  	config_group_init_type_name(&dev->group, name, &xe_config_device_type);
>  	if (dev->mode != XE_SRIOV_MODE_NONE) {
> @@ -1575,10 +1602,11 @@ static struct xe_config_group_device *find_xe_config_group_device(struct pci_dev
>  }
>  
>  static void dump_custom_dev_config(struct pci_dev *pdev,
> -				   struct xe_config_group_device *dev)
> +				   struct xe_config_group_device *dev,
> +				   const struct xe_config_device *defaults)
>  {
>  #define PRI_CUSTOM_ATTR(fmt_, attr_) do { \
> -		if (dev->config.attr_ != device_defaults.attr_) \
> +		if (dev->config.attr_ != defaults->attr_) \
>  			pci_info(pdev, "configfs: " __stringify(attr_) " = " fmt_ "\n", \
>  				 dev->config.attr_); \
>  	} while (0)
> @@ -1607,14 +1635,18 @@ static void dump_custom_dev_config(struct pci_dev *pdev,
>  void xe_configfs_check_device(struct pci_dev *pdev)
>  {
>  	struct xe_config_group_device *dev = find_xe_config_group_device(pdev);
> +	struct xe_config_device defaults;
>  
>  	if (!dev)
>  		return;
>  
> +	memcpy(&defaults, &device_defaults, sizeof(defaults));
> +	defaults.gt_types_allowed = gt_types_default(dev->desc);
> +
>  	/* memcmp here is safe as both are zero-initialized */
> -	if (memcmp(&dev->config, &device_defaults, sizeof(dev->config))) {
> +	if (memcmp(&dev->config, &defaults, sizeof(dev->config))) {
>  		pci_info(pdev, "Found custom settings in configfs\n");
> -		dump_custom_dev_config(pdev, dev);
> +		dump_custom_dev_config(pdev, dev, &defaults);
>  	}
>  
>  	config_group_put(&dev->group);
> diff --git a/drivers/gpu/drm/xe/xe_configfs.h b/drivers/gpu/drm/xe/xe_configfs.h
> index a55eeb3def17..e812bc6c685e 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.h
> +++ b/drivers/gpu/drm/xe/xe_configfs.h
> @@ -15,6 +15,7 @@
>  #include "xe_module.h"
>  
>  struct pci_dev;
> +struct xe_device_desc;
>  
>  /**
>   * DOC: survivability_mode configfs bits
> @@ -38,7 +39,8 @@ ssize_t xe_configfs_get_ctx_restore_post_bb(struct pci_dev *pdev,
>  					    u32 *cs, size_t max_len);
>  u64 xe_configfs_get_engines_allowed(struct pci_dev *pdev);
>  bool xe_configfs_primary_gt_allowed(struct pci_dev *pdev);
> -bool xe_configfs_media_gt_allowed(struct pci_dev *pdev);
> +bool xe_configfs_media_gt_allowed(struct pci_dev *pdev,
> +				  const struct xe_device_desc *desc);
>  u32 xe_configfs_get_migrate_ulls_period_ms(struct pci_dev *pdev);
>  u8 xe_configfs_get_survivability_mode(struct pci_dev *pdev);
>  bool xe_configfs_get_enable_multi_queue(struct pci_dev *pdev);
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index d1a6ed2d1500..bc08b62b474a 100644
> --- a/drivers/gpu/drm/xe/xe_device.c
> +++ b/drivers/gpu/drm/xe/xe_device.c
> @@ -379,6 +379,20 @@ bool xe_device_is_admin_only(const struct xe_device *xe)
>  }
>  #endif
>  
> +/**
> + * xe_device_media_allowed() - Check whether the media IP may be used.
> + * @xe: the &xe_device to check
> + *
> + * Returns the decision latched during early probe, see
> + * &xe_device.info.media_allowed.
> + *
> + * Return: true if the media GT may be used, false otherwise.
> + */
> +bool xe_device_media_allowed(const struct xe_device *xe)
> +{
> +	return xe->info.media_allowed;
> +}
> +
>  /* Number of allocated struct xe_device */
>  static atomic_t xe_device_count;
>  
> @@ -1003,6 +1017,12 @@ int xe_device_probe(struct xe_device *xe)
>  	if (err)
>  		return err;
>  
> +	/*
> +	 * Let the System Controller know how media is configured as early as
> +	 * the mailbox allows, before the media GT is fully initialized.
> +	 */
> +	xe_sysctrl_media_probe(xe);
> +
>  	err = xe_ras_init(xe);
>  	if (err)
>  		return err;
> @@ -1175,6 +1195,8 @@ void xe_device_shutdown(struct xe_device *xe)
>  
>  	xe_display_shutdown_late(xe);
>  
> +	xe_sysctrl_media_shutdown(xe);
> +
>  	if (!xe_driver_flr_disabled(xe)) {
>  		/* BOOM! */
>  		__xe_driver_flr(xe);
> @@ -1547,6 +1569,10 @@ int xe_device_resume(struct xe_device *xe, bool flr)
>  
>  	xe_sysctrl_pm_resume(xe);
>  
> +	err = xe_sysctrl_media_resume(xe);
> +	if (err)
> +		return err;
> +
>  	xe_irq_resume(xe);
>  
>  	for_each_gt(gt, xe, id) {
> diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_device.h
> index 6b1e48369bdd..19b8914cd047 100644
> --- a/drivers/gpu/drm/xe/xe_device.h
> +++ b/drivers/gpu/drm/xe/xe_device.h
> @@ -282,6 +282,7 @@ static inline bool xe_device_is_admin_only(const struct xe_device *xe)
>  }
>  #endif
>  
> +bool xe_device_media_allowed(const struct xe_device *xe);
>  void xe_device_exit(void);
>  
>  /*
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index b1674a9e6c8c..594bec394597 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -233,6 +233,8 @@ struct xe_device {
>  		u8 has_pt_mirror:1;
>  		/** @info.is_dgfx: is discrete device */
>  		u8 is_dgfx:1;
> +		/** @info.media_allowed: Media IP may be used */
> +		u8 media_allowed:1;
>  		/** @info.needs_scratch: needs scratch page for oob prefetch to work */
>  		u8 needs_scratch:1;
>  		/**
> diff --git a/drivers/gpu/drm/xe/xe_device_wa_oob.rules b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> index 300207596893..14308f90938e 100644
> --- a/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> +++ b/drivers/gpu/drm/xe/xe_device_wa_oob.rules
> @@ -8,3 +8,4 @@
>  14026779378	PLATFORM(CRESCENTISLAND)
>  14028586678	PLATFORM(CRESCENTISLAND)
>  14028434957	PLATFORM(CRESCENTISLAND)
> +14028632488	PLATFORM(CRESCENTISLAND)

As noted earlier, this isn't a valid workaround number.  Workarounds are
always identified by their cross-platform lineage ID, which in this case
is 22023247043.

> diff --git a/drivers/gpu/drm/xe/xe_irq.c b/drivers/gpu/drm/xe/xe_irq.c
> index 187140965e93..a2ab185507a3 100644
> --- a/drivers/gpu/drm/xe/xe_irq.c
> +++ b/drivers/gpu/drm/xe/xe_irq.c
> @@ -8,6 +8,7 @@
>  #include <linux/sched/clock.h>
>  
>  #include <drm/drm_managed.h>
> +#include <generated/xe_device_wa_oob.h>
>  
>  #include "display/xe_display.h"
>  #include "regs/xe_irq_regs.h"
> @@ -26,6 +27,7 @@
>  #include "xe_sriov.h"
>  #include "xe_sysctrl.h"
>  #include "xe_tile.h"
> +#include "xe_wa.h"
>  
>  /*
>   * Interrupt registers for a unit are always consecutive and ordered
> @@ -211,7 +213,8 @@ void xe_irq_enable_hwe(struct xe_gt *gt)
>  			xe_mmio_write32(mmio, CCS2_CCS3_INTR_MASK, val);
>  	}
>  
> -	if (xe_gt_is_media_type(gt) || MEDIA_VER(xe) < 13) {
> +	if (xe_gt_is_media_type(gt) ||
> +	    (MEDIA_VER(xe) < 13 && !XE_DEVICE_WA(xe, 14028632488))) {

This change doesn't seem necessary.  The media engine masks on the
primary GT will still come up empty so no interrupts are really going to
get enabled/unmasked anyway, right?

I don't think it matters, but if we want to avoid running this block at
all, then it should probably be a MEDIA_VER != 0 test here, which would
handle the configfs-disabled case on all platforms, as well as the
natural case on platforms like PVC that simply don't have any media at
all.


Matt

>  		u32 vcs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_DECODE);
>  		u32 vecs_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_VIDEO_ENHANCE);
>  		u32 other_fuse_mask = xe_hw_engine_mask_per_class(gt, XE_ENGINE_CLASS_OTHER);
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 2af9258f74b1..011353e590e6 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -6,7 +6,10 @@
>  #include "xe_pci.h"
>  
>  #include <kunit/static_stub.h>
> +#include <linux/cc_platform.h>
>  #include <linux/device/driver.h>
> +#include <linux/dma-mapping.h>
> +#include <linux/iommu-dma.h>
>  #include <linux/module.h>
>  #include <linux/pci.h>
>  #include <linux/pm_runtime.h>
> @@ -639,6 +642,13 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  	struct xe_reg gmdid_reg = GMD_ID;
>  	u32 val;
>  
> +	/* Don't try to read media ver if media GT is not allowed */
> +	if (type == GMDID_MEDIA && !xe_device_media_allowed(xe)) {
> +		drm_info(&xe->drm, "Media GT disabled\n");
> +		*ver = *revid = 0;
> +		return 0;
> +	}
> +
>  	if (IS_SRIOV_VF(xe)) {
>  		/*
>  		 * To get the value of the GMDID register, VFs must obtain it
> @@ -653,12 +663,6 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  		struct xe_gt *gt __free(kfree) = NULL;
>  		int err;
>  
> -		/* Don't try to read media ver if media GT is not allowed */
> -		if (type == GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> -			*ver = *revid = 0;
> -			return 0;
> -		}
> -
>  		gt = kzalloc_obj(*gt);
>  		if (!gt)
>  			return -ENOMEM;
> @@ -676,8 +680,24 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  		xe_guc_comm_init_early(&gt->uc.guc);
>  
>  		err = xe_gt_sriov_vf_bootstrap(gt);
> -		if (err)
> +		if (err) {
> +			/*
> +			 * The PF may have disabled media independently of this
> +			 * VF's own decision, leaving no media GuC to talk to.
> +			 * That only shows up as no reply at all; any other
> +			 * error means a GuC answered and is a real failure.
> +			 */
> +			if (type == GMDID_MEDIA &&
> +			    (err == -ETIMEDOUT || err == -ENOLINK)) {
> +				drm_info(&xe->drm,
> +					 "media not available from PF (%pe), continuing without media\n",
> +					 ERR_PTR(err));
> +				xe->info.media_allowed = false;
> +				*ver = *revid = 0;
> +				return 0;
> +			}
>  			return err;
> +		}
>  
>  		val = xe_gt_sriov_vf_gmdid(gt);
>  	} else {
> @@ -791,6 +811,53 @@ static int xe_probe_info_early(struct xe_device *xe,
>  	return 0;
>  }
>  
> +/*
> + * Number of address bits media is able to reach on CRI, where it has no
> + * address translation of its own.
> + */
> +#define XE_CRI_MEDIA_ADDR_BITS	46
> +
> +/*
> + * Decide whether media can be used on CRI.  Media there cannot translate
> + * addresses, so it is only usable if device DMA is guaranteed to stay within
> + * XE_CRI_MEDIA_ADDR_BITS.  dma-iommu guarantees that by allocating IOVAs
> + * below the device dma mask.  Without it, DMA addresses are host physical
> + * addresses, so media is only usable when the host cannot produce an address
> + * wider than media can reach.
> + */
> +static bool cri_media_addressable(struct xe_device *xe)
> +{
> +	/*
> +	 * iomem_resource.end is only narrowed to the CPU physical address
> +	 * width on x86, so without the IOMMU, media is disabled elsewhere
> +	 * (e.g. arm64).
> +	 */
> +	u64 host_max_addr = iomem_resource.end;
> +
> +	if (use_dma_iommu(xe->drm.dev))
> +		return true;
> +
> +	/*
> +	 * With SME, DMA addresses carry the encryption bit, which sits above
> +	 * the CPU physical address width.
> +	 */
> +	if (cc_platform_has(CC_ATTR_HOST_MEM_ENCRYPT)) {
> +		drm_info(&xe->drm,
> +			 "IOMMU is not translating device DMA and host memory encryption is active, media is limited to %u bits\n",
> +			 XE_CRI_MEDIA_ADDR_BITS);
> +		return false;
> +	}
> +
> +	if (host_max_addr <= DMA_BIT_MASK(XE_CRI_MEDIA_ADDR_BITS))
> +		return true;
> +
> +	drm_info(&xe->drm,
> +		 "IOMMU is not translating device DMA and the host can produce %u bit physical addresses, media is limited to %u bits\n",
> +		 fls64(host_max_addr), XE_CRI_MEDIA_ADDR_BITS);
> +
> +	return false;
> +}
> +
>  /*
>   * Initialize device info content that only depends on static driver_data
>   * passed to the driver at probe time from PCI ID table.
> @@ -817,6 +884,10 @@ static int xe_info_init_early(struct xe_device *xe,
>  
>  	xe_wa_process_device_oob(xe);
>  
> +	xe->info.media_allowed =
> +		xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev), desc) &&
> +		(!XE_DEVICE_WA(xe, 14028632488) || cri_media_addressable(xe));
> +
>  	xe->info.dma_mask_size = desc->dma_mask_size;
>  	xe->info.va_bits = desc->va_bits;
>  	xe->info.vm_max_level = desc->vm_max_level;
> @@ -966,11 +1037,6 @@ static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
>  	struct xe_device *xe = tile_to_xe(tile);
>  	struct xe_gt *gt;
>  
> -	if (!xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> -		xe_tile_info(tile, "Media GT disabled via configfs\n");
> -		return NULL;
> -	}
> -
>  	if (MEDIA_VER(xe) < 13 || !media_desc)
>  		return NULL;
>  
> @@ -1086,6 +1152,16 @@ static int xe_info_init(struct xe_device *xe,
>  		media_desc = NULL;
>  	}
>  
> +	/*
> +	 * CRI media cannot address beyond XE_CRI_MEDIA_ADDR_BITS, so clamp the
> +	 * whole device when media is present and in use.  This must happen
> +	 * before the mask is applied in xe_device_probe().
> +	 */
> +	if (XE_DEVICE_WA(xe, 14028632488) && media_ip &&
> +	    xe_device_media_allowed(xe))
> +		xe->info.dma_mask_size = min_t(u8, xe->info.dma_mask_size,
> +					       XE_CRI_MEDIA_ADDR_BITS);
> +
>  	xe->info.has_access_counter = graphics_desc->has_access_counter;
>  	xe->info.has_asid = graphics_desc->has_asid;
>  	xe->info.has_atomic_enable_pte_bit = graphics_desc->has_atomic_enable_pte_bit;
> diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> index 19a46f3907fa..57f1c6e5fd30 100644
> --- a/drivers/gpu/drm/xe/xe_pm.c
> +++ b/drivers/gpu/drm/xe/xe_pm.c
> @@ -663,9 +663,24 @@ int xe_pm_runtime_resume(struct xe_device *xe)
>  
>  	xe_i2c_pm_resume(xe, xe->d3cold.allowed);
>  
> -	if (xe->d3cold.allowed)
> +	if (xe->d3cold.allowed) {
>  		xe_sysctrl_pm_resume(xe);
>  
> +		/*
> +		 * During probe, we allow this to fail and just
> +		 * prevent media enumeration after to allow for
> +		 * different firmware versions that might or might
> +		 * not support the defeature interface. But for resume,
> +		 * if we get to this point and fail, the expectation
> +		 * is something critical has failed in hardware or
> +		 * firmware and we should not continue with the device
> +		 * re-enabling.
> +		 */
> +		err = xe_sysctrl_media_resume(xe);
> +		if (err)
> +			goto out;
> +	}
> +
>  	xe_display_pm_runtime_resume_early(xe);
>  
>  	xe_irq_resume(xe);
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.c b/drivers/gpu/drm/xe/xe_sysctrl.c
> index d362e8156fca..bdd46313a267 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.c
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.c
> @@ -5,9 +5,12 @@
>  
>  #include <linux/device.h>
>  #include <linux/mutex.h>
> +#include <linux/pci.h>
>  
>  #include <drm/drm_managed.h>
>  
> +#include <generated/xe_device_wa_oob.h>
> +
>  #include "regs/xe_irq_regs.h"
>  #include "regs/xe_sysctrl_regs.h"
>  #include "xe_device.h"
> @@ -19,6 +22,7 @@
>  #include "xe_sysctrl_mailbox.h"
>  #include "xe_sysctrl_mailbox_types.h"
>  #include "xe_sysctrl_types.h"
> +#include "xe_wa.h"
>  
>  /**
>   * DOC: System Controller (sysctrl)
> @@ -37,6 +41,9 @@
>  #define XE_SYSCTRL_APP_RESP_BOOTED		BIT(1)
>  #define XE_SYSCTRL_APP_RESP_INITIALIZED	BIT(2)
>  
> +/* Status flags reported in xe_sysctrl_media_defeature_resp.flags */
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER	0x2
> +
>  /*
>   * Known System Controller application identifiers, keyed by firmware
>   * application ID.
> @@ -103,6 +110,7 @@ int xe_sysctrl_init(struct xe_device *xe)
>  
>  	xe->soc_remapper.set_sysctrl_region(xe, SYSCTRL_MAILBOX_INDEX);
>  	INIT_WORK(&sc->work, xe_sysctrl_work);
> +	sc->has_media_feature_disable = true;
>  
>  	return devm_add_action_or_reset(xe->drm.dev, sysctrl_fini, xe);
>  }
> @@ -249,3 +257,246 @@ int xe_sysctrl_sdk_api_version(struct xe_device *xe, u16 *version)
>  
>  	return 0;
>  }
> +
> +static int sysctrl_media_defeature(struct xe_device *xe, u8 feature)
> +{
> +	struct xe_sysctrl_media_defeature_req req = { .feature = feature };
> +	struct xe_sysctrl_media_defeature_resp resp = {};
> +	struct xe_sysctrl_mailbox_command cmd = {};
> +	size_t out_len = 0;
> +	int ret;
> +
> +	xe_sysctrl_create_command(&cmd, XE_SYSCTRL_GROUP_RUNTIME,
> +				  XE_SYSCTRL_CMD_MEDIA_DEFEATURE,
> +				  &req, sizeof(req), &resp, sizeof(resp));
> +
> +	ret = xe_sysctrl_send_command(&xe->sc, &cmd, &out_len);
> +	if (ret)
> +		return ret;
> +
> +	if (out_len != sizeof(resp)) {
> +		xe_err(xe, "sysctrl: unexpected media defeature response length %zu (expected %zu)\n",
> +		       out_len, sizeof(resp));
> +		return -EPROTO;
> +	}
> +
> +	if (resp.flags & XE_SYSCTRL_MEDIA_DEFEATURE_RESP_INVALID_PARAMETER) {
> +		xe_err(xe, "sysctrl: media defeature 0x%02x rejected as invalid\n",
> +		       feature);
> +		return -EINVAL;
> +	}
> +
> +	return 0;
> +}
> +
> +/*
> + * Check whether the device can use ATS.  The PF's ATS Enable bit is not used,
> + * since a VF can enable ATS later (it only inherits the PF's STU) and VFs
> + * cannot reach the System Controller to defeature it themselves.
> + */
> +static bool sysctrl_ats_capable(struct xe_device *xe)
> +{
> +	return pci_find_ext_capability(to_pci_dev(xe->drm.dev), PCI_EXT_CAP_ID_ATS);
> +}
> +
> +/* Send the media defeature command, logging any failure */
> +static int sysctrl_media_defeature_send(struct xe_device *xe, u8 feature)
> +{
> +	int ret;
> +
> +	ret = sysctrl_media_defeature(xe, feature);
> +	if (ret)
> +		xe_err(xe, "sysctrl: failed to defeature media (0x%02x): %pe\n",
> +		       feature, ERR_PTR(ret));
> +	else
> +		xe_dbg(xe, "sysctrl: media defeature 0x%02x done\n", feature);
> +
> +	return ret;
> +}
> +
> +/* Whether this platform needs the media defeature workaround at all */
> +static bool sysctrl_media_defeature_needed(struct xe_device *xe)
> +{
> +	return XE_DEVICE_WA(xe, 14028632488) &&
> +	       xe->info.has_soc_remapper_sysctrl &&
> +	       xe->info.has_sysctrl &&
> +	       xe->sc.has_media_feature_disable;
> +}
> +
> +/**
> + * xe_sysctrl_media_resume() - Restore the media defeature after power loss or reset
> + * @xe: xe device instance
> + *
> + * The media address translation defeature does not survive a power loss, so
> + * it must be requested again on resume from D3cold or system suspend whenever
> + * media is in use and the device is ATS capable.
> + *
> + * When media is not in use, the media defeature sent at probe is requested
> + * again on every resume and PCI reset.
> + *
> + * Return: 0 on success, error code on failure
> + */
> +int xe_sysctrl_media_resume(struct xe_device *xe)
> +{
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return 0;
> +
> +	if (!xe_device_media_allowed(xe)) {
> +		/*
> +		 * Media disable is only lost on a secondary bus reset, so this
> +		 * is not strictly needed on every resume.  It is cheap though,
> +		 * and avoids depending on which reset or power transition the
> +		 * device went through.  Failure only costs power, so don't
> +		 * fail the resume over it.
> +		 */
> +		sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE);
> +		return 0;
> +	}
> +
> +	if (!xe->info.media_verx100 || !sysctrl_ats_capable(xe))
> +		return 0;
> +
> +	return sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE);
> +}
> +
> +/*
> + * Drop media from the device, leaving it as if media had not been allowed.
> + * Only safe during probe, before the media GT is fully brought up.  The
> + * dma_mask_size cap applied for media is left in place, which is harmless
> + * since it is only more restrictive than needed.
> + */
> +static void sysctrl_media_drop(struct xe_device *xe)
> +{
> +	struct xe_tile *tile;
> +	u8 id;
> +
> +	xe->info.media_allowed = false;
> +	xe->info.media_verx100 = 0;
> +	xe->info.media_name = "none";
> +
> +	for_each_tile(tile, xe, id) {
> +		if (!tile->media_gt)
> +			continue;
> +
> +		tile->media_gt = NULL;
> +		xe->info.gt_count--;
> +	}
> +}
> +
> +/*
> + * Media disable survives a driver unbind, so bring media back up on teardown.
> + * Otherwise a later probe that allows media, for example after changing
> + * gt_types_allowed, would find it still disabled.
> + *
> + * There is no plain re-enable request, but requesting the address translation
> + * defeature brings media back up, with address translation disabled.  That is
> + * what a probe with media allowed requests anyway, so it is safe to leave in
> + * place.  This is best effort since the device may be wedged; a failure is
> + * logged and teardown continues.
> + */
> +static void sysctrl_media_restore(struct xe_device *xe)
> +{
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	if (xe_device_media_allowed(xe))
> +		return;
> +
> +	/*
> +	 * The remapper window might get torn down during PCI error recovery,
> +	 * so point it back at the mailbox first.
> +	 */
> +	xe->soc_remapper.set_sysctrl_region(xe, SYSCTRL_MAILBOX_INDEX);
> +
> +	sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE);
> +}
> +
> +static void sysctrl_media_fini(void *arg)
> +{
> +	sysctrl_media_restore(arg);
> +}
> +
> +/**
> + * xe_sysctrl_media_shutdown() - Undo the media defeature on device shutdown
> + * @xe: xe device instance
> + *
> + * Shutdown does not run devm actions, so undo the media defeature here too,
> + * for a kexec kernel that may want to use media.
> + */
> +void xe_sysctrl_media_shutdown(struct xe_device *xe)
> +{
> +	sysctrl_media_restore(xe);
> +}
> +
> +/**
> + * xe_sysctrl_media_probe() - Configure media with the System Controller at probe
> + * @xe: xe device instance
> + *
> + * The driver and the System Controller must agree on the media configuration
> + * before media is used.  When media is in use and the device is ATS capable,
> + * address translation for media is not supported and must be defeatured.  This
> + * is done even if the PF has not enabled ATS, since its VFs may enable it
> + * later.  When media has been disabled, either by default or via the
> + * gt_types_allowed configfs attribute, media itself is defeatured so it does
> + * not consume power, and is re-enabled on driver teardown.
> + *
> + * Media cannot be used while the System Controller does not know how it is
> + * configured, so if address translation cannot be defeatured, media is
> + * defeatured and dropped instead and probe continues without it.  If that
> + * fails too, the System Controller is assumed not to support these requests
> + * and none are sent again.
> + *
> + * This is restricted to platforms that need this workaround and must be called
> + * before the media GT is fully initialized, so that media can still be dropped.
> + */
> +void xe_sysctrl_media_probe(struct xe_device *xe)
> +{
> +	bool media_allowed = xe_device_media_allowed(xe);
> +	int ret;
> +
> +	if (!sysctrl_media_defeature_needed(xe))
> +		return;
> +
> +	/*
> +	 * The media GMD_ID is not read when media is not allowed, so
> +	 * media_verx100 only tells whether media is fused off when it is.
> +	 */
> +	if (media_allowed && !xe->info.media_verx100)
> +		return;
> +
> +	if (media_allowed) {
> +		/*
> +		 * If ATS is supported, even if it isn't enabled, always send the ATS disable
> +		 * request to the system controller since the VF might try enabling while the
> +		 * PF leaves ATS disabled.
> +		 */
> +		if (!sysctrl_ats_capable(xe))
> +			return;
> +
> +		if (!sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE)) {
> +			xe_dbg(xe, "sysctrl: media address translation defeatured\n");
> +			return;
> +		}
> +	}
> +
> +	/*
> +	 * Media disable survives a driver unbind, so only request it once the
> +	 * restore is in place.  On any failure, continue without sending media
> +	 * requests again.
> +	 */
> +	ret = devm_add_action_or_reset(xe->drm.dev, sysctrl_media_fini, xe);
> +	if (ret) {
> +		xe_err(xe, "sysctrl: failed to register media restore: %pe\n",
> +		       ERR_PTR(ret));
> +		xe->sc.has_media_feature_disable = false;
> +	} else if (sysctrl_media_defeature_send(xe, XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE)) {
> +		xe->sc.has_media_feature_disable = false;
> +	} else {
> +		xe_dbg(xe, "sysctrl: media defeatured\n");
> +	}
> +
> +	if (media_allowed) {
> +		sysctrl_media_drop(xe);
> +		xe_err(xe, "sysctrl: media configuration failed, continuing without media\n");
> +	}
> +}
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl.h b/drivers/gpu/drm/xe/xe_sysctrl.h
> index c0b6d4330c88..65ed28dc77cb 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl.h
> @@ -18,6 +18,9 @@ static inline struct xe_device *sc_to_xe(struct xe_sysctrl *sc)
>  
>  void xe_sysctrl_event(struct xe_sysctrl *sc);
>  int xe_sysctrl_init(struct xe_device *xe);
> +void xe_sysctrl_media_probe(struct xe_device *xe);
> +int xe_sysctrl_media_resume(struct xe_device *xe);
> +void xe_sysctrl_media_shutdown(struct xe_device *xe);
>  void xe_sysctrl_irq_handler(struct xe_device *xe, u32 master_ctl);
>  void xe_sysctrl_pm_resume(struct xe_device *xe);
>  bool xe_sysctrl_is_oobmsm_fw_ready(struct xe_device *xe);
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> index 50b1d9abaf1f..78a2499bcda6 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_mailbox_types.h
> @@ -15,11 +15,13 @@
>   *
>   * @XE_SYSCTRL_GROUP_GFSP: GFSP group
>   * @XE_SYSCTRL_GROUP_DIAG: Diag group
> + * @XE_SYSCTRL_GROUP_RUNTIME: Runtime group
>   * @XE_SYSCTRL_GROUP_CORE: Core group
>   */
>  enum xe_sysctrl_group {
>  	XE_SYSCTRL_GROUP_GFSP			= 0x01,
>  	XE_SYSCTRL_GROUP_DIAG			= 0x02,
> +	XE_SYSCTRL_GROUP_RUNTIME		= 0x31,
>  	XE_SYSCTRL_GROUP_CORE			= 0xFF,
>  };
>  
> @@ -96,6 +98,39 @@ struct xe_sysctrl_diag_ras_err_inj_req {
>  	u32 params;
>  } __packed;
>  
> +/**
> + * enum xe_sysctrl_runtime_cmd - Commands supported by Runtime group
> + *
> + * @XE_SYSCTRL_CMD_MEDIA_DEFEATURE: Disable feature in media
> + */
> +enum xe_sysctrl_runtime_cmd {
> +	XE_SYSCTRL_CMD_MEDIA_DEFEATURE		= 0x11,
> +};
> +
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE	0x01
> +#define XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE	0x02
> +
> +/**
> + * struct xe_sysctrl_media_defeature_req - Media defeature request
> + *
> + * @feature: Media feature to defeature, one of
> + *	XE_SYSCTRL_MEDIA_DEFEATURE_DISABLE or
> + *	XE_SYSCTRL_MEDIA_DEFEATURE_ATS_DISABLE
> + */
> +struct xe_sysctrl_media_defeature_req {
> +	u8 feature;
> +} __packed;
> +
> +/**
> + * struct xe_sysctrl_media_defeature_resp - Media defeature response
> + *
> + * @flags: Firmware status flags, 0x2 (INVALID_PARAMETER) if @feature in the
> + *	request was not recognized
> + */
> +struct xe_sysctrl_media_defeature_resp {
> +	u32 flags;
> +} __packed;
> +
>  /**
>   * struct xe_sysctrl_app_status_req - Get application status request
>   *
> diff --git a/drivers/gpu/drm/xe/xe_sysctrl_types.h b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> index 605bdc62e0bf..1b44308b18b7 100644
> --- a/drivers/gpu/drm/xe/xe_sysctrl_types.h
> +++ b/drivers/gpu/drm/xe/xe_sysctrl_types.h
> @@ -75,6 +75,12 @@ struct xe_sysctrl {
>  	/** @event_lock: Mutex protecting pending events */
>  	struct mutex event_lock;
>  
> +	/**
> +	 * @has_media_feature_disable: The System Controller accepts media
> +	 * defeature requests. Cleared only if they all fail at probe.
> +	 */
> +	bool has_media_feature_disable;
> +
>  	/** @debugfs: Debugfs entries */
>  	struct {
>  		/** @debugfs.root: Root debugfs directory */
> -- 
> 2.43.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
