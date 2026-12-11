Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE692606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 03:21:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZxVGWvi0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B637010E02E;
	Fri, 11 Dec 2026 03:21:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AA3AD10E02E
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 03:21:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796959289; x=1828495289;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=1H0mPAno/i1Jb1cE33QMXlufqjPFPtZrkKDWanSRKd4=;
 b=ZxVGWvi0AtEKE8wYpwZAkXYxXOtTe8gowaHUG23wrknUs1xK/Yr1lYki
 cjj1tbWdAlVpxZaqlfe42wy7zN9u+1X+b23KJ+mPzUV/ZHDa15j7p5N4G
 RixymLvmIi4+bmRffK42HuWcChyY0+/4q4PLEfUVUTzOCT+ryYWgL0UJL
 BuDyoRiroONd3g8NiB6uiDaWp5aA8YBQjAqiIRalWDXzz11nFQ/XKildk
 I2LvpfIgvIlckA4DeBIygZin11HJCiTZJ449RgcNGlSCXJImH7r6Bndju
 8qXj5lLOwMARcD2hc0B6U39L7FoCVDMcgxp2lz9kZ7ADYTojN5CabiW0A Q==;
X-CSE-ConnectionGUID: YFl0tYNyRz2Q4um8bnBzwQ==
X-CSE-MsgGUID: rOvaQbAeSMO/EplwJJQC8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5991826"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5991826"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:21:28 -0800
X-CSE-ConnectionGUID: +EvUywXvTFiy8OpP7uv08A==
X-CSE-MsgGUID: qtk3jWyOSlGWjcEZNROlkg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15545674"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 19:21:28 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:21:27 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 19:21:27 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.15) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 19:21:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=mx6TFS37B1YWAiZnv+Y8QaaNA2c3yTDsQcckk0R7rZvNQxz1MR4n753TWefGSYUgqtPWr9AJOxebRmeOJB+kmOCEDma+MPV1kh8lsr4QOYPKYAzBm3iGX7PAPYLZkOunJODyfBTPeaglaPGhdN6M89i9ayHxsCm4Ysn0ZuXTCALoCbAcaYRsJcgzUp1iNSVedOlj6JEljCVbJ5SJnR58ZR9t6l466yQ64qPSVJOquhGNPKMjRla66TE2Zr8vnVTV89Kgd/5dOg3hkMNYDu18yqMjHRD8QD6PDRc4ScpaGHQfbfEYcEisuRGeu1m12OSDLtkhlpjNZ5angxFQy9UShA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1H0mPAno/i1Jb1cE33QMXlufqjPFPtZrkKDWanSRKd4=;
 b=rPhJ4/8Bd6rha3OwRBrcHzS82qBMcZy4haTnSB6WhrQsM0M8UkGJUX8afFbxEOWiC/ulbI3mFOvrlkFf1En/Svltj4VBlOvEDG41Q/ayzEKkMhgLb20xcb21fNf+sDpQckzs3YmaE9ji9in07tHYQU3TVnedsClxBSIntBMjK1m4uyHBbF1kH1nB9RavAnmKb8sHNkGT8hN/bTfJ/rEP910cjfk7w+TY3XCeAFivqe4hglfSFO5VpiEsHAxYQiLkshRg6i76W5f4rvNHdQ8p8VlN5I5z1qAW3UlTZxNUq8mSS4zNS221WIonzhjCAd7HaInXUHmCLtfV6tWvwYX92A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH0PR11MB7472.namprd11.prod.outlook.com (2603:10b6:510:28c::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 03:21:24 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Fri, 11 Dec 2026
 03:21:24 +0000
Date: Thu, 10 Dec 2026 22:21:21 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Badal Nilawar <badal.nilawar@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <daniele.ceraolospurio@intel.com>
Subject: Re: [PATCH] drm/xe/xe_late_bind_fw: Add MODULE_FIRMWARE entries for
 ocode
Message-ID: <axtsMYquUUwQUV5q@intel.com>
References: <20261210061556.1977778-2-badal.nilawar@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261210061556.1977778-2-badal.nilawar@intel.com>
X-ClientProxiedBy: SJ0PR03CA0178.namprd03.prod.outlook.com
 (2603:10b6:a03:338::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH0PR11MB7472:EE_
X-MS-Office365-Filtering-Correlation-Id: 581d0149-fbcd-4aad-8367-08df5735d604
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|56012099006|261026140227099003|261026121527099003|261028144727099003|261022105027099003|261022113327099003|261021121427099003|261022075727099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: PNvBM7y8jFsHwxpmdslWtFAc0ryO0xEt6Duy4GUdN1m75AL7NW9CcHty+fhv1s4PUwFpQTR/cfDOr65iy4JKYuw58oqs+92MIjJ5Z80P/if1pshGBYJiLDrapZc5bC1j/wSjIMYGXcP3Qujz4xOZ17brRnGMlQOs36fwMizKIpgYNQxf1BUfMMgW8M8vRjtXCkDrwF5pD1OEo9+NZ9Xo0/Nf2fpFWVbLhg1DGIo1F2xzI8LKxUTyeGpgrduDPywtFoMzAFAW2ZVigYLl0BHRo0K+M0Nav+OdRoVi8UivtzHs+bk/lxeHHBl6DJ2+6bGHi6QrfuvrGhRrvD4N1tA0QOZOJN1V/TbB6RTQq7ojZJqlWdkk+4Hy2hgeE4nYq3QcMABsmOVltcrHsERl1LvSL2mnWOYhVY5o31g1wqqZhZ6s1YMwylIDu5qxpIIqOFLOqOs+AZVG92JfzpbFSexq3yYft4ltEFPWFDahEvvJSV+m4OicYP2Exrv5gkhgOa5lZVEF4MJCuSYSDgIh67le6F2HgZXYPbOm9SxafJTV2RM3DNg1GlKSNf1xFkdc3RupcRyhmNigMta7Ho3Vf1iRsbzPXrcTflm2FCaeipu8AyXqwVnMvY9aUWejWnASxIsNP4nOcCqNPGrIkkpJPKoUrRSFVUn90YdG3rPRbUXFvvk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261028144727099003)(261022105027099003)(261022113327099003)(261021121427099003)(261022075727099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?DFBidIaZ+okaknn/UgC9KZXQ6LNvKpWfpB9fsObp6DFMZZw59pKzrLmoA2tI?=
 =?us-ascii?Q?Pjd0kVkK4ka0PEp+NloM16YhCzd5JNryHPbUrDuof4ax5JzUXZfHT5e/DQvK?=
 =?us-ascii?Q?MoFZNPKogxcuvA504Kj9Ky76wd/WhRSbA7126FsYGQxEcoyHk/S589OrhnGR?=
 =?us-ascii?Q?Abq4Q3TPZwZsKL3bXwODhJ+EFdC5PCtpVjd5zu5IfQMBPc3tp/lg1IozrgXH?=
 =?us-ascii?Q?0fa1kZk4Er8/GZD4T+SFSmzO6EhvOAVXRr5mNyY2hjAxrSQwh9bp+L4tTlin?=
 =?us-ascii?Q?OafuR6Esukk1d+pD3uVjE/VyjXWYeGpAR98MzJgAL6P8NLdpOR/Dc6TaSozz?=
 =?us-ascii?Q?E3VL+Yey8JgHfSr3IdDgWtHPKOrMDJIrg0bhXFzOeSP0Q5B7wkXYucpDdEWB?=
 =?us-ascii?Q?tZ4eOzUxq+sCxpu0pbGNL+aqeucm42I3hvj6vi/0uxCaLuT7TDGvF94TuEdk?=
 =?us-ascii?Q?Kn2up60qI3Ve19yTYaq4YGAqaHTFTBZ4M7R8GzFAW+R3tzAYArg8m6W3mxsR?=
 =?us-ascii?Q?uepCFRIiBnI+yGHrUM2A0GqZjE490g9ogXdi3mZablPzjckB2gOIrTP5V+RF?=
 =?us-ascii?Q?DmojRDgLon7Jz00HDbJT0hpTSnXXDvwIdTjX84foCbB3STTbrcwWrhOGOFmr?=
 =?us-ascii?Q?jX9LbWgFvQvX6V97KCdErqFwkARBemaUEvYmwQSRoaZW+hFDpPiRz3nVWTPY?=
 =?us-ascii?Q?KdyupdpmY4MGkF8e2y1VYVWDDqey+Rx5bwJA5qVPJ/YGIy2Ui/cGzM7wTjMy?=
 =?us-ascii?Q?2SwnVJ6vmZn21yporFP8ZDRHrFEek3yXiiqvQiYBEhv/uPmLd+NLfba2e7pq?=
 =?us-ascii?Q?BMjHfo1rs+09cqupDUCxLDnECXltcnpN/osQA0HNiRwORY0CJQYq+iENhl0N?=
 =?us-ascii?Q?+2lVHpZVQGn4nZUbGQ6lhJEaA6Advja3RaQPjXEn5je1M/qHZvIS/MDHvWpR?=
 =?us-ascii?Q?3umBfwNv0N+0qKV/b8qRLkdoPppz8x4TCb4DiLVxwh3z3tbGFY4GA/btZahg?=
 =?us-ascii?Q?1PC3hBZLImhm8JJRDmtqhGdAZobGefVsh0jVC7glQAUVigVwVS171yjMj4Ou?=
 =?us-ascii?Q?Di+UnH9ggNyKDpO+UgU16HzhvKU1GY3QWKpKpMWdhFijX4VChXEJqZqdGaBS?=
 =?us-ascii?Q?6wN6KaboMd6EXpQT49bAmq/1Si7RlBkflwoEoPiVqWMQfWuH1RGGV3nBIaYH?=
 =?us-ascii?Q?o/x3++og3RpHBTx1eDLMvWw8Ds+Z+DNPIdUtGqtEe7nqZPsUi4TeN6A1zlbT?=
 =?us-ascii?Q?aJksFZkXS5qtYJ3p9RSR1Be9+Ycj4Cr8RuluQrCOopP/WgTQiMgHBXYlMK4E?=
 =?us-ascii?Q?uLJVkFYpJ/gNkX6PLO6dJ6jZHkKcO1/9E4ZanCzGgObTBWpIxULdyUMRfQjY?=
 =?us-ascii?Q?Kaopr5tZbBUQiOcpRccPmxPgu2v+coGLYn4WuJYjc1NBik3/bZJY0NEYVI2h?=
 =?us-ascii?Q?2LZzpHJ2lCDDCTjQ9a0l2cCSASondmQksTJQMvRucaAwL6caUO6/uGOcb9aH?=
 =?us-ascii?Q?djWRXttHYFYXHX7k3d3Sz9BuO7hEhUimRU4LxS5v5BkyKnvln0o0A/0CxAop?=
 =?us-ascii?Q?q+KXILkw5nhvCVbQN+IyC6Kpq69Tl+mThoAXVDcULm0CtckErIqWHeGe5xY2?=
 =?us-ascii?Q?yPoMYi6nwKVAuScaPTVLqJmPDCno+sB3BIZb7qj/6lE3+eYOVlrf9LWhNfaF?=
 =?us-ascii?Q?YJ8tYBNzOVeJ2GTFxKwiK0f9xbf6t7Na5mXrn0ZoH06y4BFT2vg7TDcz1cTG?=
 =?us-ascii?Q?Baqubg5I3Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: WkS1PDwNWo31a0tY7uzCl89pvNvk8WwlhW+rycBfyBrNv4GwNLD0acMt1Fxu3T2WYfapwX4tH27HBtOsCe6sAzcWd96hYqfPBIWVmaLL5kid1Uz+QbwA773JpFmecOCgMuSoUDmpJCpLcwvxbQArjp+4NmANUm0kuXtq08EY5aUtvRadgi1vgtmfJkBu05fpFlTGa1bTUWN+PC3Yy9jUpdn4CJgP13W0ER6fNT+mY6ZPsgtNjukvt4n8CwSnOz/FPoKrgei+5xMbt4xh6FS5otJfiDlhvZrcNRLOg2XFPrO9+lkw2XVzPcbfL8gtXAie/r/XPcPlQil2eqYtTPG+xg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 581d0149-fbcd-4aad-8367-08df5735d604
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 03:21:24.7474 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Ixl4rv2oBFhc6t7aEsCIq6FFbjpS7e6/cHbTRsvkkeyRUf9b1Evop4fJdi1JDDvdiyi8+ZswTyF2YfHOThTBLA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7472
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

On Thu, Dec 10, 2026 at 11:45:57AM +0530, Badal Nilawar wrote:
> Add MODULE_FIRMWARE() declarations for cri_ocode_27.bin and
> cri_ocode_28.bin.
> 
> Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_late_bind_fw.c | 6 ++----
>  1 file changed, 2 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> index ad39383a7e41..629f217010ef 100644
> --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
> +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> @@ -20,10 +20,8 @@
>  #include "xe_pm.h"
>  #include "xe_sysctrl.h"
>  
> -/*
> - * TODO: Add MODULE_FIRMWARE() for xe/cri_ocode_<ver>.bin once the
> - *       Ocode firmware binary is available upstream.
> - */
> +MODULE_FIRMWARE("xe/cri_ocode_27.bin");
> +MODULE_FIRMWARE("xe/cri_ocode_28.bin");

I can't find these in linux-firmware yet (nor in drm-firmware). Until
they land, every initramfs build with xe will warn about missing
firmware, which is what the TODO was avoiding.

Is there a linux-firmware pull pending? If so, please mention it in the
commit message, and we merge this after it lands.

>  
>  /*
>   * The component should load quite quickly in most cases, but it could take
> -- 
> 2.56.0
> 
