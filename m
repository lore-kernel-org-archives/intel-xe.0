Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96FBB60A2609
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 18:28:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FQe91AUj
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5AE2B10E6FD;
	Fri,  4 Dec 2026 18:28:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2472610E1A2
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 18:28:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796408896; x=1827944896;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=7EFQs+Zv3pD0xbyXzA6tBZGZrrr8XxVrI2vOOpeSJYI=;
 b=FQe91AUjiIZLl+o/Gny5/5liNLCJDkt34XRs6xT0A48X2YEDf7Fe+aVr
 av5Wo3MHKH+1EO/UbvNWWIRT3Nf7gaQ2/6ajm4Q6Nz7HJPwUJsMd7RnDF
 qZUa1CETF4h7MSGJll1zblg4ZFBdVfLDFXnya7zSpv8TfNUpj58UNeFXv
 UErViY/mE5X4QUyAKlVyadnhM9bmDVr3HV4OhZMrGehCxjTo/Jd2mKgg2
 /Ba2DMiOnlpjeKsWpXxeTfWP7XvUSVJkapYvKOx+ksY208ydO84onCQNf
 wq6EwG4vgdGlFHtUOBD2iLC9m5TvyDK9unXaL+MYDCIJkhpI6S0aWc29Y A==;
X-CSE-ConnectionGUID: L0Rke9AGSp+oP0VsSg4kCw==
X-CSE-MsgGUID: r0jQwwI5SwyGsm5tnS8zbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5337351"
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5337351"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 10:28:16 -0800
X-CSE-ConnectionGUID: epfR/KzoR9OoEDdxGJ+WpA==
X-CSE-MsgGUID: r/BjyMCXRq6X+KwIMQbDZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,78,1794902400"; 
   d="scan'208";a="5616278"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 10:28:15 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:28:15 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 10:28:15 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.35) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 10:28:15 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tg6Zv/s7Ng/dRQTu7JNWl4F7vR/P3il97zKp424MxvxZiuxQETZIXYS76uTR/m2awJzphWBAJskRGobd3pCVrlTYlWJ55H118N29rTBmO+J1STqC/XyoG2OWmKHxv4APwrswuYTLo3BJ5wQRcUarXJZCCD+eFREZ//AYcv1kP9/Hloqy7Uy6g1D154bXv7AiTlnKLj+2OHVINkkN6aaqQcazoanyElsRYIoPJYZAvfLTFI0xnPcw9iWIjLyKbsxlc7D6+0DJH7CHidJJUcNZ4haIo82oMp4L/pWEIRNKPH76y8Ja+vQ2I6mC8pF2nx4ybXT8UEtmEThhDeAVP4gTPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YUlKGrK1vVMtNJv1EIMPOOqXcb9R2koAM2OPrNt1dRk=;
 b=urujQJ7zSDgTljRiw2nZdgP6z/Cu1l9rD7o2jGIIIrLiHoqQkpUvlN6co/iz1D2JjDFmQcTQAZfxtZPagKbk/+cD9YtgvhnkMNl6btocIGvX1O1eJcJjFGln+mya48qFfz+olUebtUUNR2ehzSJSif8dVTpOMXrJavNZ8fGhnuT1hJmXfZynC4Wxoo+vsgz3sh5uYXT0XfELzPXUYm2cLQcGm+OATrBKc1DMJm1I3XVIMstIlcdXQUGRuNij6uBBebh2WZDBGi4bRBEtL7O8GtigF9SUWVIk66GWqZ6kOTOtf1cnme/N8/Q5yIC/XEItCt84Bg7iIRaR+f6OSFkBtA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 IA1PR11MB9493.namprd11.prod.outlook.com (2603:10b6:208:5af::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 18:28:13 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 18:28:13 +0000
Date: Fri, 4 Dec 2026 13:28:09 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Daniel Charles <daniel.charles@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>, Jani Nikula <jani.nikula@intel.com>
Subject: Re: [PATCH] drm/xe/cri: Drop force_probe requirement
Message-ID: <axMGOXNeMbErteGC@intel.com>
References: <20261204041137.3798734-1-daniel.charles@intel.com>
 <axLKFdZsCcSODTKS@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <axLKFdZsCcSODTKS@intel.com>
X-ClientProxiedBy: BYAPR02CA0006.namprd02.prod.outlook.com
 (2603:10b6:a03:54::49) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|IA1PR11MB9493:EE_
X-MS-Office365-Filtering-Correlation-Id: 887e72ac-7b69-4b83-03b7-08df52345af2
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|4143699003|11063799006|261009223027099003|22082099003|18002099003|260925021911599003|260925021311599003|260925022911599003|261021123027099003|56012099006|10067099003;
X-Microsoft-Antispam-Message-Info: h93MWtmtqgEmVJy5UemP2zNmGG4GcFrcVK3bD8Lcb7DR9xbE/YqfvsgNjevmQrnapYqP/HCbw/2DgmtrAXXJzMY09wSH3ulblci/d0s7JzrDpPz9J/lYuHoMry4wVAGLM6tFChyM1N+UNFD5wZ5CVs+TZdftyi9wvSwraNvPs+h8V1cXH62qUaDnGAvrl888+xVR0eXnv/YZnfzYF4+AIP+ItQWmRtJnPpwW2zKNWbDT/bZ5NjT42Iqvrh1joXI5u59I5Xr6fSLLgp/wmSk11gimAhx0NCBpTWaeIQP8+S582xwV/hJD3mFB0sHFccQtQB/YuUSLuZEYO4MC69KjyO+brP9KDaH/AuzguWDDco9Wkh8TFuIhwU4/VO6ynVC9xd2Qba+Wg1Og+56H825x3SGXu9oXfZMhY4XwwUtwc/GCN3JUQIaUmz2qBwV1fmaqgPXYB3q9SKOV6DEenEdma4evrHhoWirejOpToJvAPOBTr3oQoZmEi4BrrRc9NonxDTqhvoQjHE3SnA1bZK51Pk21N5BMgxhH29SNSuPwYnvOyHGm3SSV535iYGyzNcsMJdNftGf14+805WDdgR2kklvuR3Mo7aPJcPCU+4dnvMiEWEfEn1CoMClIf8kzKH6JBpfZdkoXz2CTH7j0vVwp9k6ncL+oN4LRpzVzM2d0kOE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(4143699003)(11063799006)(261009223027099003)(22082099003)(18002099003)(260925021911599003)(260925021311599003)(260925022911599003)(261021123027099003)(56012099006)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?jQE3RJyCBsZsnSqq/705QZrFTSJNX1XGZ/Dt41r8T8AGP5LqtwsIEcQ/Eg?=
 =?iso-8859-1?Q?YpUFCJFAe9qUFuxBCALiU8Qbs2RfhNj0N25FDIDsjWrgh7oizbH+iR7nBN?=
 =?iso-8859-1?Q?PdCDDGi9vPfM8anJxJ3vzs2ANe5lbwW/0NIVFR3dYnLUvdpb3ID4b7Cwhx?=
 =?iso-8859-1?Q?phGBOF6WvuBxjNQThNXkeM6D7gjQIgevNgfmR4XVs57WQ4TfwvgT0jQdBI?=
 =?iso-8859-1?Q?0JkSaGJ46OTrHK3ASM5tJ6KpKiVYYYKUHhMsxfCX94tvW26QEWAvMly6y5?=
 =?iso-8859-1?Q?i3m3JN321DjJz5nry+LPQdRxyLq6YoNPZ6VflIjotJAM/OE1oIG7QsLfFM?=
 =?iso-8859-1?Q?ETjVy0DbLdxVGKrZhDptEh+OPvxBAhCLME7rWiqIC1ZEpQP9a/BkIoxy0L?=
 =?iso-8859-1?Q?QbKkyBrtTAKgc5mPwiI2xL5RfpTUrXcJNt1aEm0xcEM6x1+knq3WdPybAa?=
 =?iso-8859-1?Q?uKOmGoinPiRQhOFPLClXqW0WVxlsWKI4uNUcs+yYb2jIK2G8V8QzYIPol3?=
 =?iso-8859-1?Q?TzvESgNKSSM4YJS6w/fXn/t8Shgav67S64lod+xFt3377PB6nBC740oHSE?=
 =?iso-8859-1?Q?QWwpSOuE19shhg0o5UimoIFpwrFqz5BdklQB5rtyJSyJK0RZmcn+9Q/axN?=
 =?iso-8859-1?Q?d/BtSE94WJTY1dwOh4muSkhOMWIrQ3TTO6/X0JFvdy5Mn84FDo0UoP3Bei?=
 =?iso-8859-1?Q?EC8UAlDURkWPCTMhhGZgdbpsEJl+Vl7LjbkJrdML290NyyIKnXla7b5PI4?=
 =?iso-8859-1?Q?f8rNzTTWMkF/cnbzARg1ycX/zOh3fZntw0cHgeEFk0O6sbENxMY5JdWnwa?=
 =?iso-8859-1?Q?xc4P7kpf7PruedfSvv6LfFu0feK4c0a7Lsro9p4lMg7XZ1kVH+8ok+QTXk?=
 =?iso-8859-1?Q?r4BAwCQHZbqLrD7A8//I+rK9canBMaGK7faKaHTbrdgaO2BDsUccEBjy07?=
 =?iso-8859-1?Q?7PogeiwW4Hpwqkd8C1aI1M5es4NumpoJXusUTnXhCXdL80czIcuMBauG26?=
 =?iso-8859-1?Q?rKlHqwFuSEEvnd0DWwyj3DQVFeFHsS15zyqE34klvYyAg45GTK8CyYPd+5?=
 =?iso-8859-1?Q?LhvVLcPV2PNB+6i7JEKnWwrMrXiysMFfRX5QrH6JYQG/cCo15bNHp/CotG?=
 =?iso-8859-1?Q?UMFJJeWwQy8mlZw1LSa+Oa3zluHVlO+hjqoZHZG7F5/VgQPAxUIssbmfxe?=
 =?iso-8859-1?Q?w5j9kX4cRqWqDRhm0KgUWtEARJxZvavIWJmoGiSP7TnDwGeBtZPDCO/Vhg?=
 =?iso-8859-1?Q?JYN209ubNa2miUcBCErNvzmnetW+Yus2mfON3Acz873FQLgCbvcZazKg7X?=
 =?iso-8859-1?Q?zeGGQFRgWLhdkd1AG1wQMLVkFB0rwX91qsfi8s/3eMxq0wzMLkv6u/0yWD?=
 =?iso-8859-1?Q?MLArHQCvy3O90iXnBOLsiowjlt4P5x0vBwkFUG78NMPKnx+4h8b6++CvqA?=
 =?iso-8859-1?Q?9I/jyMS/GV+qzelJ6IAj8xLm/5k/uuTYtMffJ/xas+pDYxV//WIA00xWz4?=
 =?iso-8859-1?Q?jUDJAjEsWeKDdR900pZc3wb57I87sfzxZvJpazbp7YhAZHspPR4+e5m4o7?=
 =?iso-8859-1?Q?cxZ6Jr7SbILBfb3hhrq23SlOvgLoGjSrCDGHMcKMOGYgDgThRblUKzNY8k?=
 =?iso-8859-1?Q?AGzzQPJYdXgJoKyJF38O/uE3rPZVR2T8qzabJDDnkkULCQ67OYd0PH2/VQ?=
 =?iso-8859-1?Q?lW6uvdLZexVlaRamOyzMzk1Ag13Bl9+2E1cy1mbqpum1gDJyIMRBxKpJCZ?=
 =?iso-8859-1?Q?MdKR6m7d9c2EElOIh+knQEr562gS/NNf+p9czvI3vErWeq/HTuDSNHBtPF?=
 =?iso-8859-1?Q?MIwNn4kVHw=3D=3D?=
X-Exchange-RoutingPolicyChecked: IC3hf8MXERN47D51hm4owlKyVdYTf2CIksqUBuvQpz9nTktw5KSXj+oblw6/gDMhe5q5DMXgyGl8kIKK3BraoJ4YD4gSqDKEiYJUz4PAVxV2vRKhDuFaF1a+WelYilVcrDWs9ZZIbsMPR36UDBT10XWwTxxUVUZPLc8SiG1Dz1gMvInEKOHR78kndqDj4C0jOsxjWnd9REmjuB/eTePpcE+cC9YAx205Pelf6i7FmRmDvzA/bwdN2dvpA/81tJP6BPUlvsJomCYpt2TwO+/BnACIW4Cofvw7iYd2WK+V7pCeQwcc4U04/E7J+udP/CGAdaNoaV+Mz3hu4WkAxL52kA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 887e72ac-7b69-4b83-03b7-08df52345af2
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 18:28:12.9643 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8c0LR6vh3E+osFu/OtJqUXSkPDSgCFYdUSI/bF6G0UYU6z5Kq5EJffscIicq+xJvKvfwlmgt9k/j+IuepBg8Fg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9493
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 09:11:33AM -0500, Rodrigo Vivi wrote:
> On Thu, Dec 03, 2026 at 08:11:37PM -0800, Daniel Charles wrote:
> > Enable Crescent Island support by default by removing its force_probe
> > requirement. Results on internal CI look stable.
> > 
> > Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> > Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > Cc: Jani Nikula <jani.nikula@intel.com>
> > Base-commit: f9b8124c80c95744f0510148991dab1a3befffab
> 
> $ git show f9b8124c80c95744f0510148991dab1a3befffab
> fatal: bad object f9b8124c80c95744f0510148991dab1a3befffab
> 
> please drop it and avoid anything like that in the future.

removed while pushing the patch. Thanks for the diligence on
the tests and verifications.

> 
> > Signed-off-by: Daniel Charles <daniel.charles@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_pci.c | 1 -
> >  1 file changed, 1 deletion(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> > index 9a88520aae3c..00d66ae15407 100644
> > --- a/drivers/gpu/drm/xe/xe_pci.c
> > +++ b/drivers/gpu/drm/xe/xe_pci.c
> > @@ -508,7 +508,6 @@ static const struct xe_device_desc cri_desc = {
> >  			  BIT(XE_LB_FW_OCODE),
> >  	.max_gt_per_tile = 2,
> >  	MULTI_LRC_MASK,
> > -	.require_force_probe = true,
> >  	.va_bits = 57,
> >  	.vm_max_level = 4,
> >  };
> > -- 
> > 2.43.0
> > 
