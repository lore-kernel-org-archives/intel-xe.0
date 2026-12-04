Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 290CF606A32D
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 00:28:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OhnYVrqm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DD56D10EB9D;
	Fri,  4 Dec 2026 00:28:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 045FF10EBA1
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 00:28:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796344113; x=1827880113;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=o8ANXtq9cXBfSOozQPO2siNJ0PrTlZI9AOT59qvL1no=;
 b=OhnYVrqmmgdzgNWMiF/EQNaaNw/vErhjAlpkjT+nFf0Hx37liEX2Q49l
 XV5SiXyW9ORus4xCokzucfR75JVgUNL++Gm0GxFzHbQODTEzx2uTf6Un5
 8kwwMTSRy4lhXjNyUkxvEu/3lbxsERxvlVFw1UY3EWEjy5Xnd3dpocodU
 j/Cj1tVmSSR85wCJxHf53A3U2P3KNDC865FaDASGgL2Fs1mNX2JH58Iv7
 X6XI84ea2rpJvLNtvzwESS+OQOzHuwSQOmrCEPpyG2ctiueZ9wWqtUi87
 JrHZGEiThoyUECdmjFL0aS75ds5KFbsEg1hE5ehZN/8D4qb860cSeeras w==;
X-CSE-ConnectionGUID: 9/VEDk97Ssqd/a95SDRdRg==
X-CSE-MsgGUID: cVrnCx4cSa24prlySO1ztw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5242133"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5242133"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 16:28:33 -0800
X-CSE-ConnectionGUID: DKBzz2slSautV9i+Jb6Irw==
X-CSE-MsgGUID: tKZIfDu0QoqCr6j4KA3kgQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14251763"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 16:28:32 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 16:28:31 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 16:28:31 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.46) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 16:28:31 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MyKZs3yA0Gx54S5iFv+gKrFLA2ZyeDGzXZ2ICficHtwcapMTDb5paA7Zdknpra7ydC/F2ptT0Qz3QEUsbl8hTV40xfDXDcug7h5XLUwt4LNQwW3BGB+8IgahJLuXOhgMJTMX6dPQHV0JYuJLjv31hd8S1Wy532UdQrSmpZDtfgBsL2TJL3lYKpoacMz1aPtNv6xtOr+ko3XDTor7jS4paIPRk23sL2qa0a6QzD1kxHP22nSldIcZbKRFW++l7brdkeGxFkjdm+WCwjMbdsZ71Iik7E74nLFrOyZAfT5f6JwJQcOEZdDzgumpw9hgrkffJA1ev/kgzA8NS3GJTis35w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RJE8OkqLS9QwO1knVOZM9dXIkbBmsKRDRYxifrx9ti8=;
 b=yuBMxQOaBzV6WYHrGjYROHhyVq3UOZMrZJm0wgjOFZpSjsCC3KfyrnWfvuAFj8ijFFJ+XoDAKA9WbVyrgJgIZhoWGB0AiITSnBHZLfVp0WHmJpnY1Lf50XU6O+xpMxzv3l/vHcwPSheRbVCJQ2bmVe4FeFT9jL3LNNl9Rdnd5oItoXsyWvrB3KR9hzNfLzTV1bBHY78WsCGT6ULDwcjQYZH1xWhKiPHfuJm/3K979YAs5Pgb/8+CvbSiNfi1qBKeV6EIwylZbwNc5iVrUeW37oJHYDbIoYcCgm1KkiKC3cBeJbVdrcDXWbvV6Z6if87QbGBEel77HzwtZ8GCLb84OQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by LV8PR11MB8746.namprd11.prod.outlook.com (2603:10b6:408:202::10)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 00:28:23 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 00:28:22 +0000
Date: Thu, 3 Dec 2026 16:28:19 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: "Summers, Stuart" <stuart.summers@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Remove the 256G VRAM limit in the identity map
Message-ID: <axIJIwm91zFmjaXe@gsse-cloud1.jf.intel.com>
References: <20261202174137.3331767-1-matthew.brost@intel.com>
 <7e2844dfecd6b30dfe9b80f576b1f50f58b8f208.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <7e2844dfecd6b30dfe9b80f576b1f50f58b8f208.camel@intel.com>
X-ClientProxiedBy: PH7PR17CA0004.namprd17.prod.outlook.com
 (2603:10b6:510:324::15) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|LV8PR11MB8746:EE_
X-MS-Office365-Filtering-Correlation-Id: ede13185-94ca-4ff5-ec8b-08df519d80be
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|11063799006|4143699003|22082099003|18002099003|56012099006|261022105027099003|10067099003|261102123227099003|261021123027099003|261022113327099003|261026140227099003|261022075727099003|261021121427099003|261026121527099003|261009221227099003|261009223027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: PVlCKsemjZLnsoiY6FMEv2oP5qY/EmgZDhaUXRPIXBqkRQfwlBk+3U1A8l3uDdBAZMO6UI2lMuv2C2xHnpvVvIGLwLDtWpSlr1xppZUqTycnpLNTfHCnG5rYzTaAHvx9QZ7I6i7f5LWKxXZ75ZuH0hOj5bbCld4nCkQ6DqcslkehbcqZmauU8bLkD5ZbJg/EvKcsWJnl5UMQMFpjZ6+qMRUqKHmgttcSXxVh04vNdERRZR4wIV3R0O3ynCWLAmXHozJRvrbihCbs5UFpabpNE0PMipy2S9m6qJZQL5/eMekaQVoKV2V1pT7zPRGfW7NZIHS9QTDpIjg0EVUz3cG3WLHLITcIpkEnYJZ/eTb0XT1+TbQCIZGp3x/vSuVfm+TqR5ur0jq0BuCZsvUbmuBD6iIe4Hkj43O8TqNgJM5dD9P2W0JKB6ZJu3NdGWbIljcnXPJBI+m9xJvLoubOWnfFD8szj4YLYcRKaZvcLzW2so2d/hyMk4T3SfjRcBLLeF8T5w2IG9ozlHef59m0WbOBmFCmjMkX8Rrct/rPw4nosDGrEwUxZ/oLFKhcm8hsophax1EUDCPtlPbebe4GNiHIpe10Tb0WUsfKIK8GVOBIleyQCTmqQtiQOjdik3p5loyc
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(11063799006)(4143699003)(22082099003)(18002099003)(56012099006)(261022105027099003)(10067099003)(261102123227099003)(261021123027099003)(261022113327099003)(261026140227099003)(261022075727099003)(261021121427099003)(261026121527099003)(261009221227099003)(261009223027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?W8AfAeoG6wx3qbOHYSxFF52Rbu6g3gCiSLgscn2g25YJCxYwaXXKX2+zo7?=
 =?iso-8859-1?Q?lmgNdkEGwfoEVZnBKqwRmsza8Lpc+am9akzgO1CiXnDgtYvr5YLvzvjiKU?=
 =?iso-8859-1?Q?EkKEcjYwWJUMLVxp0sydIGYVl5bQJf3Kd5RD46IIfZxh2qkzKftYxSVZMr?=
 =?iso-8859-1?Q?+7UcjfTWb6WvSCe9k4nKOC1AsRLSKz9i+q+jZ+Hd+uOWQIeToplmf3ESWQ?=
 =?iso-8859-1?Q?9rWIhD/4jqGcaWTzHzI+c7inV6b2VC8nqivYdL4xeYLtbDaPWHPoSYqaur?=
 =?iso-8859-1?Q?BGbpU6IAvrwFVQPT+EcznRqhUCAgXK4taGzeWd9bMJ9UWdbnlTgDAlvDEQ?=
 =?iso-8859-1?Q?GqEvnoHZLF//xZ8aLHN3kCwBm374/BoWMjzSoCWRzugR7+iCyXuUsNRm2V?=
 =?iso-8859-1?Q?8jquxKdvA4MQf1EU/4uDMhtxSTNcKO6iERR/lCb3ddoNV4YnsxxCC7thzb?=
 =?iso-8859-1?Q?OxeLfzFhmBvbYRgW/e1/PEBaaI9B1DFS24zI7sxLM/aG0EexeeNju5eoM4?=
 =?iso-8859-1?Q?6X4Gx2DE96pPyYDuDGvYUxxGSE5VnGURPO7/IjWQznVzfUXcdkScfh7msX?=
 =?iso-8859-1?Q?YS8iAU9M74gvzA1gidK/ro54Rao8X0RKR+SX+KVK3OaMbvvasp430tqdfC?=
 =?iso-8859-1?Q?mVuurbvsjr4m+yLklZxwEjOayS0OAKKx2IDXZ5qrJDTmr/4r6NxxE4qosY?=
 =?iso-8859-1?Q?BJv+FH3ytnTb7XjJZKrKIlIla15K/lIrgHIRMnjXPzrFUqTKc442QHeg6o?=
 =?iso-8859-1?Q?0Ksm30kGFZUgtLKFoTA+jwDRpWC/e9sIRYzNRzsqmcTBjEM/nNt9emAcb5?=
 =?iso-8859-1?Q?c3gH1sPt4wlxPM1iKDZ4OpEgFa1YkBl9+fNpehq5jyT62WLvrC9CYKE8Wl?=
 =?iso-8859-1?Q?/4qWZqKdumkQPlUBZWkwtgivkprw3Hlxvi+nY/Fq8StQooMWX2PzW5m+/V?=
 =?iso-8859-1?Q?op5/ylJzj1gNwQLC5SUibj1+KmOInKK6caPqDzSBkq5hoGM8v//3UOnbmc?=
 =?iso-8859-1?Q?oDvfMOthiGXrSVTBBLhGXKleOCD2w6bmh5R9k2z4wSt0umkRpS0ohCfBJf?=
 =?iso-8859-1?Q?obfgGUqNz4z0OBNr5IRQsTT/tLw9u/yKkU8two88K+mjz4oHfsR1moPCxm?=
 =?iso-8859-1?Q?oLeM7xkhB0TTuNYfr68iSNXHWS3iNX4wWlFXKV0+QIyreoI/dtMxASXVrc?=
 =?iso-8859-1?Q?tCaM6MdyYhIDLTJYLyOUdKIipHap5uQtexj9JzRsUHtkqudP6JFxKkvLcn?=
 =?iso-8859-1?Q?3R7W4ldvn1db8B9dR8rnY+O131xBDu/Scrkv+MepLq6x4M6+vSr47UaaGM?=
 =?iso-8859-1?Q?OY7FNQcGsnRu1HIPEQqEk4JQto+aOf00Ko9eXV1aFfU9LDfeMb0VVE0m46?=
 =?iso-8859-1?Q?14ce8hJ1iU0scd7n0eBZ84m7HuCvKjafUCxdwE8hhsKf2NG1Os9FTKerqY?=
 =?iso-8859-1?Q?UmulrSEht5oS4GMvhtYXBUO+F/12xCm6+FMotPzyxfbik8Gs7aZoXjitWU?=
 =?iso-8859-1?Q?lORVZ/o8dI83WzonqwJpsJEDzuD78SwoQac4WXsGTRYPbYaGyROK5P0tzQ?=
 =?iso-8859-1?Q?CEAzXf4YmZRszcrTQLX8mEVgN7DW3ITF/OoBHHBI3fyqFrYqmFOPaCzHWQ?=
 =?iso-8859-1?Q?kBtgmR4VGh45I/0TxmBVaIUrzYNl8CkYjg1UchyhunFcLIsCT2EnkDDnnl?=
 =?iso-8859-1?Q?eYfoIUHzIql2TrqVHAXyXthuJ/0DR7Rfn5o8YW9dHz81tBe5qxGekzUqsB?=
 =?iso-8859-1?Q?/f4uzxDbTq17ZhmmpO/jZl8O7KViM9kThHRrYuSOwO2iUVwepjLfYx0Cis?=
 =?iso-8859-1?Q?FDTdH76gdXvvNDwm/Y1jl6+po5MUMm4=3D?=
X-Exchange-RoutingPolicyChecked: iALOFR2kvLy09pNCmfvglVpcnnsfce6+fqg3H8kl1O7sLmwaYxL3053C4axXLRg9vGjVshzwIY50++AKhcTJ8R+66qPrDrqKBiR1+7kem/m9iDzt0Th1aZEzsCAjxmItYL0Bv1RZM8OIl7PrEKFNZitDRF5WBPaX6yDn2O763YUr6a1Nw4n/Fubwz/QbX9Gw1pQSBQGgDjA6cKQcPliCMj9b+MdlIpVwavgLsF1xDqTlSounLlxw49x06EFzpWCqFGtvgNOi/q7G+/wwmD3hQTTF1k1CMkFxrIis82r/TVhJ7v4wmvRaV1WhOBikK0OgyoJ+PiE0+HrAJEYJNDidlg==
X-MS-Exchange-CrossTenant-Network-Message-Id: ede13185-94ca-4ff5-ec8b-08df519d80be
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 00:28:22.2836 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: luVhokeZjbYbZOmMQqqrovJz3Z1+zcdma0Xbfrp2D1YATIFvab0muX/jNz3AT9FaBKat94DGoP6Rui98/DnHsQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8746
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

On Thu, Dec 03, 2026 at 05:21:33PM -0700, Summers, Stuart wrote:
> At a high level this looks ok to me. I have a couple comments below,
> but I don't quite have time to finish up a couple review details. I'll
> try to get here tonight, otherwise I'll have to respond in the morning
> with a full R-B, assuming the below comments are addressed.
> 
> On Wed, 2026-12-02 at 09:41 -0800, Matthew Brost wrote:
> > Dynamically allocate additional migration VM level-2 pages (1 GB leaf
> > entries), allowing the identity map to support an arbitrary amount of
> > VRAM instead of being limited to 256G.
> > 
> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_migrate.c | 83 ++++++++++++++++++++++++++-----
> > --
> >  1 file changed, 65 insertions(+), 18 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_migrate.c
> > b/drivers/gpu/drm/xe/xe_migrate.c
> > index 23575f9dc651..45096d3db817 100644
> > --- a/drivers/gpu/drm/xe/xe_migrate.c
> > +++ b/drivers/gpu/drm/xe/xe_migrate.c
> > @@ -265,7 +265,11 @@ struct xe_migrate {
> >  #define NUM_PT_SLOTS 48
> >  #define LEVEL0_PAGE_TABLE_ENCODE_SIZE SZ_2M
> >  #define MAX_NUM_PTE 512
> > -#define IDENTITY_OFFSET 256ULL
> > +/*
> > + * VRAM identity map starts at 512GiB, i.e. level-3 PDE 1. Each
> > 512GiB chunk
> > + * uses a dedicated level-2 PT, appended after NUM_PT_SLOTS in the
> > PT BO.
> > + */
> > +#define IDENTITY_OFFSET 512ULL
> >  
> >  /*
> >   * Although MI_STORE_DATA_IMM's "length" field is 10-bits, 0x3FE is
> > the largest
> > @@ -370,9 +374,24 @@ static u64 xe_migrate_vram_ofs(struct xe_device
> > *xe, u64 addr, bool is_comp_pte)
> >         return addr + (identity_offset << xe_pt_shift(2));
> >  }
> >  
> > +static u32 xe_migrate_identity_num_l2_pts(struct xe_device *xe)
> > +{
> > +       u64 num_gb;
> > +
> > +       if (!IS_DGFX(xe))
> > +               return 0;
> > +
> > +       num_gb =
> > DIV_ROUND_UP_ULL(xe_vram_region_actual_physical_size(xe->mem.vram),
> > +                                 SZ_1G);
> 
> Shouldn't this be xe_vram_region_usable_size()? Particularly if we're
> adding the flat ccs size below which was taken off during the vram
> init.
> 

Yes, it should be usable. Will fix.

> > +       if (GRAPHICS_VER(xe) >= 20 && xe_device_has_flat_ccs(xe))
> > +               num_gb *= 2;
> > +
> > +       return DIV_ROUND_UP_ULL(num_gb, MAX_NUM_PTE);
> > +}
> > +
> >  static void xe_migrate_program_identity(struct xe_device *xe, struct
> > xe_vm *vm, struct xe_bo *bo,
> > -                                       u64 map_ofs, u64 vram_offset,
> > u16 pat_index, u64 pt_2m_ofs,
> > -                                       u64 pt_4k_ofs)
> > +                                       u64 l2_pt_ofs, u64
> > vram_offset, u16 pat_index,
> > +                                       u64 pt_2m_ofs, u64 pt_4k_ofs)
> >  {
> >         struct xe_vram_region *vram = xe->mem.vram;
> >         resource_size_t dpa_base = xe_vram_region_dpa_base(vram);
> > @@ -381,7 +400,8 @@ static void xe_migrate_program_identity(struct
> > xe_device *xe, struct xe_vm *vm,
> >         u64 vram_limit = xe_vram_region_usable_size(vram) + dpa_base;
> >         u32 level = 2;
> >  
> > -       ofs = map_ofs + XE_PAGE_SIZE * level + vram_offset * 8;
> > +       /* Identity level-2 PTs are contiguous, so this may span
> > several PTs */
> > +       ofs = l2_pt_ofs + (vram_offset - IDENTITY_OFFSET) * 8;
> >         flags = vm->pt_ops->pte_encode_addr(xe, 0, pat_index, level,
> >                                             true, 0);
> >  
> > @@ -434,6 +454,7 @@ static int xe_migrate_pt_bo_alloc(struct xe_tile
> > *tile, struct xe_migrate *m,
> >  {
> >         struct xe_bo *bo, *batch = tile->mem.kernel_bb_pool->bo;
> >         u32 num_entries = NUM_PT_SLOTS;
> > +       u32 num_identity_pts = xe_migrate_identity_num_l2_pts(vm-
> > >xe);
> >  
> >         /* Can't bump NUM_PT_SLOTS too high */
> >         BUILD_BUG_ON(NUM_PT_SLOTS > SZ_2M/XE_PAGE_SIZE);
> > @@ -443,8 +464,12 @@ static int xe_migrate_pt_bo_alloc(struct xe_tile
> > *tile, struct xe_migrate *m,
> >         /* Need to be sure everything fits in the first PT, or create
> > more */
> >         xe_tile_assert(tile, m->batch_base_ofs + xe_bo_size(batch) <
> > SZ_2M);
> >  
> > +       /* Level-3 PDE 0 is used for the kernel mappings */
> > +       xe_tile_assert(tile, num_identity_pts < MAX_NUM_PTE);
> > +
> >         bo = xe_bo_create_pin_map(vm->xe, tile, vm,
> > -                                 num_entries * XE_PAGE_SIZE,
> > +                                 num_entries * XE_PAGE_SIZE +
> > +                                 round_up((u64)num_identity_pts *
> > XE_PAGE_SIZE, SZ_64K),
> 
> I know we're doing an assert of this against the MAX_NUM_PTEs above,
> but I'm a little worried about all the rounding you're doing.
> 
> Also shouldn't this be ROUND_UP_ULL - oh I see this is type casting
> inside the round_up function so seems ok.
> 

ROUND_UP_ULL isn't a macro?

https://elixir.bootlin.com/linux/v7.4-rc2/C/ident/ROUND_UP_ULL

Matt

> Thanks,
> Stuart
> 
> >                                   ttm_bo_type_kernel,
> >                                   XE_BO_FLAG_VRAM_IF_DGFX(tile) |
> >                                   XE_BO_FLAG_PAGETABLE, exec);
> > @@ -469,9 +494,10 @@ static void xe_migrate_prepare_vm(struct xe_tile
> > *tile, struct xe_migrate *m,
> >         u32 map_ofs, level, i;
> >         struct xe_bo *bo = m->pt_bo, *batch = tile-
> > >mem.kernel_bb_pool->bo;
> >         u64 entry;
> > +       u64 pt_slots_end = NUM_PT_SLOTS * XE_PAGE_SIZE;
> >  
> >         /* PT44..PT47 reserved for 4K and 2M identity map */
> > -       u64 l1_pt_ofs = xe_bo_size(bo) - 5 * XE_PAGE_SIZE;
> > +       u64 l1_pt_ofs = pt_slots_end - 5 * XE_PAGE_SIZE;
> >  
> >         entry = vm->pt_ops->pde_encode_bo(bo, l1_pt_ofs);
> >         xe_pt_write(xe, &xe_vm_pt_root(vm, id)->bo->vmap, 0, entry);
> > @@ -567,15 +593,37 @@ static void xe_migrate_prepare_vm(struct
> > xe_tile *tile, struct xe_migrate *m,
> >                   | XE_PTE_NULL);
> >         m->cleared_mem_ofs = (255ULL << xe_pt_shift(level));
> >  
> > -       /* Identity map the entire vram at 256GiB offset */
> > +       /* Identity map the entire vram at 512GiB offset */
> >         if (IS_DGFX(xe)) {
> > -               u64 pt46_ofs = xe_bo_size(bo) - 2 * XE_PAGE_SIZE;
> > +               u64 pt44_ofs = pt_slots_end - 4 * XE_PAGE_SIZE;
> > +               u64 pt45_ofs = pt_slots_end - 3 * XE_PAGE_SIZE;
> > +               u64 pt46_ofs = pt_slots_end - 2 * XE_PAGE_SIZE;
> > +               u64 pt47_ofs = pt_slots_end - XE_PAGE_SIZE;
> > +               u32 num_identity_pts =
> > xe_migrate_identity_num_l2_pts(xe);
> >                 resource_size_t actual_phy_size =
> > xe_vram_region_actual_physical_size(xe->mem.vram);
> > +               u64 identity_pts_ofs = pt_slots_end;
> > +
> > +               xe_tile_assert(tile, num_level >= 3);
> > +               xe_tile_assert(tile, xe_bo_size(bo) >=
> > identity_pts_ofs +
> > +                              (u64)num_identity_pts * XE_PAGE_SIZE);
> > +
> > +               /* Hook identity level-2 PTs into level-3 PDEs
> > 1..num_identity_pts */
> > +               for (i = 0; i < num_identity_pts; i++) {
> > +                       u32 idx = IDENTITY_OFFSET / MAX_NUM_PTE + i;
> > +
> > +                       entry = vm->pt_ops->pde_encode_bo(bo,
> > identity_pts_ofs +
> > +                                                         (u64)i *
> > XE_PAGE_SIZE);
> > +                       if (num_level == 3)
> > +                               xe_pt_write(xe, &xe_vm_pt_root(vm,
> > id)->bo->vmap,
> > +                                           idx, entry);
> > +                       else
> > +                               xe_map_wr(xe, &bo->vmap, map_ofs +
> > XE_PAGE_SIZE * 3 +
> > +                                         idx * 8, u64, entry);
> > +               }
> >  
> > -               u64 pt44_ofs = xe_bo_size(bo) - 4 * XE_PAGE_SIZE;
> > -               xe_migrate_program_identity(xe, vm, bo, map_ofs,
> > IDENTITY_OFFSET,
> > -                                           pat_index, pt46_ofs,
> > pt44_ofs);
> > -               xe_assert(xe, actual_phy_size <= (MAX_NUM_PTE -
> > IDENTITY_OFFSET) * SZ_1G);
> > +               xe_migrate_program_identity(xe, vm, bo,
> > identity_pts_ofs,
> > +                                           IDENTITY_OFFSET,
> > pat_index, pt46_ofs,
> > +                                           pt44_ofs);
> >  
> >                 /*
> >                  * Identity map the entire vram for compressed
> > pat_index for xe2+
> > @@ -585,13 +633,10 @@ static void xe_migrate_prepare_vm(struct
> > xe_tile *tile, struct xe_migrate *m,
> >                         u16 comp_pat_index = xe_cache_pat_idx(xe,
> > XE_CACHE_NONE_COMPRESSION);
> >                         u64 vram_offset = IDENTITY_OFFSET +
> >                                 DIV_ROUND_UP_ULL(actual_phy_size,
> > SZ_1G);
> > -                       u64 pt47_ofs = xe_bo_size(bo) - XE_PAGE_SIZE;
> >  
> > -                       xe_assert(xe, actual_phy_size <= (MAX_NUM_PTE
> > - IDENTITY_OFFSET -
> > -                                                        
> > IDENTITY_OFFSET / 2) * SZ_1G);
> > -                       u64 pt45_ofs = xe_bo_size(bo) - 3 *
> > XE_PAGE_SIZE;
> > -                       xe_migrate_program_identity(xe, vm, bo,
> > map_ofs, vram_offset,
> > -                                                   comp_pat_index,
> > pt47_ofs, pt45_ofs);
> > +                       xe_migrate_program_identity(xe, vm, bo,
> > identity_pts_ofs,
> > +                                                   vram_offset,
> > comp_pat_index,
> > +                                                   pt47_ofs,
> > pt45_ofs);
> >                 }
> >         }
> >  
> > @@ -599,6 +644,8 @@ static void xe_migrate_prepare_vm(struct xe_tile
> > *tile, struct xe_migrate *m,
> >          * Example layout created above, with root level = 3:
> >          * [PT0...PT7]: kernel PT's for copy/clear; 64 or 4KiB PTE's
> >          * [PT41 = PDE 0] [PT44...PT47 = 4K and 2M vram identity
> > maps]
> > +        * [PT48...]: dGPU only, level-2 PTs for the 1GiB vram
> > identity maps,
> > +        *            hooked into level-3 PDE 1 onward (512GiB+ VA)
> >          *
> >          * This makes the lowest part of the VM point to the
> > pagetables.
> >          * Hence the lowest 2M in the vm should point to itself, with
> > a few writes
> 
