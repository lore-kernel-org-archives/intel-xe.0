Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C0109606A322
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 21:37:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kTe6q7Ef
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8975010E096;
	Tue,  1 Dec 2026 21:37:50 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0871710E096
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 21:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796161065; x=1827697065;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=uc7ZqUOxEp0E7pGjbXahfP4C/PW7rZOMF1o73unrNOs=;
 b=kTe6q7EfyqgOPtkzDpT3toiDmN//+0aXt26C97EmGGNdGOlmn7TQlXNm
 +lt65DU2v4j5SZRT2aEPzGSTEjv8IbtmOQxlmd845gjmMuSuuMu3a4Jus
 5JcMhivjQBI7W+oZYrQEI8ECNkm37E8gKJJy5YLxlvmxskpx+QIiBx9Zu
 VOOxkBU0vHol20AD5CJJtRnd4xypljwJVUDHvzKsQg0GVPRMOC0s13MY3
 E5z/aKGAGwm1ACSarTAno9Ce81I4f5ier8AGgWGu4nvpB/ebjVoQ5s5zL
 rJbSwRnoHl0UZmff3pBxdzQdyOmCD1XcZFXqO2IXMxrtxuBkGvq8qmZIl Q==;
X-CSE-ConnectionGUID: AFkguwDWSwi+UL5dAfSnlA==
X-CSE-MsgGUID: ilDqb4tSTq2V/ksdsROymw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5077431"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5077431"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:37:44 -0800
X-CSE-ConnectionGUID: CXVTTS/mQs6p9RYpFWzkrw==
X-CSE-MsgGUID: XuxTy1zqQ9GKOAQgxn+g1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="15314653"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 13:37:45 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 13:37:44 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 13:37:44 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.50) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 13:37:43 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AvzPe93QCMOrFq65IWIJ9iwOkC7VHz2jRfgpGc4hwVqE51apofRvtV4ZIXXN2FPzvg8vN2fIXeKX9336E4ha/JNKpOwVP2Xgtid+3sc2iJpDJvrrn8hjL5DEfaL2D08s5h+r/AuFbB6zeJCXFAnh2KLM60JBetkhHpJLNVVSc5TS6SI9/8XLtw3sKjnqJ9V+EFKk/2ZoJjyMzoVWQBMuPx8cWSHAwIg1W3lTTeZEOOvHTZLvHwvTjC3t0Zj/AxXWrnbvcbOzy+c3phnB/tsRB5UE0UOkel8OyLAYxbc1MHfpc0Yj5bJaKjcroUkt4GBNrbNszoFGa7D2ufoL2C5yyQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=DYKZXqJVCGd3xQnmHeDw+9m/DrnjqK3x8SSr4lZ3aDI=;
 b=mn6MjB+RaLSg1GoIbjr/JQPdB2KCkDzT+uTkTPJ5w0grej/8R+pNoytM21UBIRcHHapSyOAIAyhQLl6iq+e2qxP4I7nqsUOq1wc/wcMKgQeczFxAoFm/iEZ6XzFIfMcqsU5xZHauABzLeB2tAPIr+m5iZDveZNJXOwvFqQQ9QxQoKL5E4dVcz4nOvrh8jGQn1WS5+oRHvMI6Kw6B3Kj7H0ZK0ig9409YD+oqMVwSnWQ1ILXuBic7ID6j2cjS9IC36RTudQzAKHAhXdp7P+5YkpwvaUkcpHJni9lxTNUFbT7fvcS24I/KthnCOJ68jBj1droNWzpUkD+4/UzAKNFVEA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS2PR11MB075082.namprd11.prod.outlook.com (2603:10b6:8:3c6::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 21:37:42 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 21:37:41 +0000
Date: Tue, 1 Dec 2026 16:37:38 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Thomas =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>
CC: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <badal.nilawar@intel.com>,
 <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <himal.prasad.ghimiray@intel.com>, <joonas.lahtinen@intel.com>
Subject: Re: [PATCH] drm/xe/pm: Refuse suspend/hibernate when used VRAM
 exceeds available memory
Message-ID: <aw8-Ikmc6bQ9Wjpj@intel.com>
References: <20261104135133.139627-1-karthik.poosa@intel.com>
 <593e16359e311d7206c0bf9ea960d271020950ba.camel@linux.intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <593e16359e311d7206c0bf9ea960d271020950ba.camel@linux.intel.com>
X-ClientProxiedBy: BY1P220CA0017.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:5c3::6) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS2PR11MB075082:EE_
X-MS-Office365-Filtering-Correlation-Id: 08cc24f4-35d1-4148-c1ee-08df4ff35419
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|4143699003|18002099003|261009223027099003|22082099003|10067099003|56012099006|261102123227099003|261021121427099003|261026121527099003|261028144727099003|261026140227099003|261022075727099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: XVAkPIJY4tAJFuruTej+5wBkI9r5yyA6x64kBrfRI2A/Od8ffc0K1jiuF7M0awZ0ovofajyOYhJ/58W3vA6NegqN8bi7AOAG+71OuIIn5dBK0BGVycR7oOpLRhrkUQO0w9vZNLauLoRqy4TuMi5YVnsSkZigYZkOlMVRQiPDvft0U/h442M3a20FB+7wbwaSvlPhqiEceeNuAaAfh0HYb9sd9eCt3RbadS7vfyN8LgdwILU2cZ6L3WII/BTIQE4KuFbRPBXqUQveQjOcgoEpJOnaDzAilU4L5fxjVB0DxGscqszAhaYNzXMjxCxoTfnY5x2QHZ7LeGq03pQmFosnvedlP/VS5F/NEDPDjz+vzm0DLd/KTQgD61uSMLEiEjGlR4dyjU1oyPf5ajtHcUvNuViCGMW7qhGd+CNpni4S3nNjDk72IWRYNUAEFhnrV76T1hvkgsRmi7Kl+NQWthbR/eC/iTO9ZYc8GUbec+9gBkXqrSsdcgFq1b5slBZ0sw58AEkfJocZP8p7QNQaewqYYxRO9RGjwjj6EIz9pcHM1UbS5y8sWsOiE4JPyO+RQqfS4cLsOyRFmi6ulffquLOoL9fgr5gNMUXNqpTC7VD6BQxnIK8l5v4Lw1P2rgYbt1Qe
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(4143699003)(18002099003)(261009223027099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261021121427099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022075727099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?3LDwjsEM/y/UuosOJKx0wdjWKcYhhIdyJCC+V9RE3b074fcuc/DM2gz9A8?=
 =?iso-8859-1?Q?wx8Yc8xX4WoM43CdLmai1p8d7eDd2vh28zujs3LdI5gnsNoMrAmNp9+J7g?=
 =?iso-8859-1?Q?hSWG6FMWX76T9rl5t0+0BLZEGW1+eoBuJHu2P1Jaq3bNpBan6HHvv4OrM7?=
 =?iso-8859-1?Q?Q50YRqYnpEmI+oPPSANE+B7ccDT3q8clCQxLdQwXgeZHVziumtc71YYaJ7?=
 =?iso-8859-1?Q?/CUVb2SeM3nzHwKmYQE7Dbuh202nLQ6SN3KQVLLSB/j4OOOAHtyelq0DxO?=
 =?iso-8859-1?Q?F9O2I3imHUk8d+Oihfj/y8O52xz0cluF5utOClXzrknQzaTTjFGf59pbs7?=
 =?iso-8859-1?Q?6i0AXcQahp1jt2b7ir7QAzEZG4Z03kHGYSjDO+u0UG3ak/aVU1Z4OxICO3?=
 =?iso-8859-1?Q?z/hCDTrLlG4OWdxjne+D9x8k6aTUg0+fYIIYczDm9BZZyNhSOmnni7IRTP?=
 =?iso-8859-1?Q?7j6ueThk51RxCbuj+oQ84/+VyhFwvf7hwxXIdF5Y8HwLxXK4PZoJM57CxQ?=
 =?iso-8859-1?Q?DVw2oZpYHIk2TetoZ52OqhAqY63HILS4sUYreyNRzdHhI2nu7AFm0s/99M?=
 =?iso-8859-1?Q?2QZfP7sFkyxLBUyQ3z9JOBR30QPWpvBCQOO4VJaN0b/LvNDDanqe5rm2gN?=
 =?iso-8859-1?Q?cF31N8nNMJsLggJrPYJzxVhRU5+RajTSitMmUykZOCywxRvh8RuSi31nKE?=
 =?iso-8859-1?Q?UtO21kdrB5hoF0uw7VRlNrqv3zcMlsXbu4xeVQKGqgyTzMcO1T413ChP5o?=
 =?iso-8859-1?Q?aN3Df20nThCR4aH0LQupDpsRXl+HCwjrzqR0hpuiP7qwujipLvAWNxgHr5?=
 =?iso-8859-1?Q?HvqxLOY9UjeBLrfQPNOhct0CmXJTOkptgse1gpsr1qZr2htqBCssLbbvJE?=
 =?iso-8859-1?Q?twJN6+MUkvPdulsEKKXk7WEySSXA+JT4mw7i5ItuODB2NrHQkAFHf6FrPd?=
 =?iso-8859-1?Q?P8jplSpFKmCF3b4ki8ldn4kURTXhDFV41iKgMcroFvlvpQv7KwEUllpeC5?=
 =?iso-8859-1?Q?7aDNdobfpf3FGrB0+G7GTol7X+6yxX3inY5OhklMqSalIIPYzHteLtRZgB?=
 =?iso-8859-1?Q?2GkOFAMsfFr3f88DhubXMCoOL3iz0sg+5241m8D38LzHFmDgC3yKe+Vszi?=
 =?iso-8859-1?Q?UhPCpx5mk6Ua0gzU/BBludgvMmeuyDiaMO+Cb95gxO/jAeWcnwWrUwG29E?=
 =?iso-8859-1?Q?8/jgwLVsINKmOybqmX9AWmb8QQPpVu5sM/sUSZEhjFGi8rVt+tR61J5Ar/?=
 =?iso-8859-1?Q?39sdXGb0L81ZI272axJs5tqWbMB8Oer3xbUjDnKJD/IXF+jgB2/fQuVIBt?=
 =?iso-8859-1?Q?gkagCMVFVg9ruqEdGQB2m4H1kI7CksW5Bd5SfCqIl1hxHCjKSTMT/TiFCc?=
 =?iso-8859-1?Q?FfBZ5EuzT6JX5/KzgmsimNIv9E88VoBe/+7Fh8ObMV2nBEn1diSHUVI0ND?=
 =?iso-8859-1?Q?TpWBfdTVEAJc2XiicACsIGHmrT4myI9prXnkW7C/RXIHNu9NkH2xfidboF?=
 =?iso-8859-1?Q?8F5vOq34a7ujbFzH/k6KGyLQvJPTpe2QvC3EDg/G3XPNGoxhDLtDlpUs8k?=
 =?iso-8859-1?Q?6zSQy1UmKddv60pdM1+f/3RuEi5Pppgegs3pqu982/M8Hd0DFX9vHnrjUF?=
 =?iso-8859-1?Q?P7iR9FNVzpyz8vsrpuHcirfn9zeu5U7Fc4a6uh27qpXHnIxzKRXGt+pVJJ?=
 =?iso-8859-1?Q?NHyv0u4T9N5/PaTT4nFjQeNu6m/5KhiYo5gEwcF9KMujVWIJq3kupd+Krp?=
 =?iso-8859-1?Q?R+nQ1aoQduT9HToLFTDtr/JYAVJ9Gz0qEUTimmStya8TTvdSAWQlbMSla2?=
 =?iso-8859-1?Q?9l0QebE06Q=3D=3D?=
X-Exchange-RoutingPolicyChecked: fzCFUHs5AiqAB9qudbmX60TTnthwSBc+Ekq+/qlqx3cJkX3uZV8JDB3Ro0dl8ho8Rq7znXf2g8l+TNNLRTqhFD5KKG4DN96KaWLb8YCPR+1o+Jok3bIPLeE7Kf0menpx2bU6zSh4PtWgObS15P1YC0WYxUTT9JdTIdwPhRdyVZIKquBs4GDbV94flmalZ66ZwZ/K5kWSM1u/QLhaNerl2V/mD8zRl+APGKgfJtikueMT9rkFynTohjUujvDuYSKnxg26tVXodPf/mfPtvkwvG+YImnERMScrK/BH8vXdgDi9S9a2QK4AsaFUjsZdzeCvKjuDNC23zwT4ofPuLKrzhg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 08cc24f4-35d1-4148-c1ee-08df4ff35419
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 21:37:41.8914 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: Zc2bNNqI1xeoEIjn2KpCA2HnUnKHDwZMtMQ/647ejEUwRIj3InD7ouU9E5qNefPn8STMlWSENniOR3mBoxDVBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS2PR11MB075082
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

On Wed, Nov 04, 2026 at 05:26:19PM +0100, Thomas Hellström wrote:
> Hi!
> 
> On Wed, 2026-11-04 at 19:21 +0530, Karthik Poosa wrote:
> > On PM_SUSPEND_PREPARE and PM_HIBERNATION_PREPARE the driver evicts
> > VRAM
> > contents to system memory. If more VRAM is in use than system memory
> > can
> > hold, eviction fails in the notifier, which only logs it, and the
> > transition then fails later during device suspend.
> > 
> > Compare VRAM usage across all VRAM regions with available system
> > memory
> > (si_mem_available()) plus free swap, since evicted user BOs can be
> > swapped out by the shrinker. If it doesn't fit, fail with -ENOMEM
> > before
> > taking the runtime PM reference or starting eviction, so the
> > transition
> > is cancelled cleanly up front.
> > 
> > This is a best-effort check: usage can change between the check and
> > the
> > eviction, and pinned BO backups cannot be swapped.
> > 
> > Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> 
> We have this one here:
> https://patchwork.freedesktop.org/patch/761451/?series=176481&rev=1
> 
> See also the link for the upstream issue.
> 
> But there are complications. Even if the suspend doesn't drain all
> available system memory due to the above, then other allocators may due
> to the suspend has already drained all memory.
> 
> Also zram swap may give incorrect values of available swap,
> and multiple devices suspending may be more subject to TOCTOU errors.
> 
> So in addition to all of these suggestions here, IMO want a variant
> that checks for each bo about to be evicted the available memory + swap
> and leave a reasonable amount of memory.
> 
> https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9615

I'm wondering if it is possible to get some protection in place like
this patch while we don't get the proper one?!

> 
> /Thomas
> 
> 
> > ---
> >  drivers/gpu/drm/xe/xe_pm.c | 20 ++++++++++++++++++++
> >  1 file changed, 20 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_pm.c b/drivers/gpu/drm/xe/xe_pm.c
> > index f7e2770252ec..85698361f2ba 100644
> > --- a/drivers/gpu/drm/xe/xe_pm.c
> > +++ b/drivers/gpu/drm/xe/xe_pm.c
> > @@ -9,6 +9,8 @@
> >  #include <linux/pm_runtime.h>
> >  #include <linux/suspend.h>
> >  #include <linux/dmi.h>
> > +#include <linux/mm.h>
> > +#include <linux/swap.h>
> >  
> >  #include <drm/drm_managed.h>
> >  #include <drm/ttm/ttm_placement.h>
> > @@ -439,6 +441,24 @@ static int xe_pm_notifier_callback(struct
> > notifier_block *nb,
> >  	case PM_SUSPEND_PREPARE:
> >  	{
> >  		struct xe_validation_ctx ctx;
> > +		struct ttm_resource_manager *man;
> > +		u64 vram_used = 0, sys_avail;
> > +		int i;
> > +
> > +		for (i = XE_PL_VRAM0; i <= XE_PL_VRAM1; ++i) {
> > +			man = ttm_manager_type(&xe->ttm, i);
> > +			if (man)
> > +				vram_used +=
> > ttm_resource_manager_usage(man);
> > +		}
> > +
> > +		/* Evicted user BOs may be swapped out by the
> > shrinker */
> > +		sys_avail = (u64)(si_mem_available() +
> > get_nr_swap_pages()) << PAGE_SHIFT;
> > +		if (vram_used > sys_avail) {
> > +			drm_warn(&xe->drm,
> > +				 "Used VRAM %llu MiB exceeds
> > available system memory %llu MiB, refusing suspend/hibernate\n",
> > +				 vram_used / SZ_1M, sys_avail /
> > SZ_1M);
> > +			return notifier_from_errno(-ENOMEM);
> > +		}
> >  
> >  		reinit_completion(&xe->pm_block);
> >  		xe_pm_block_begin_signalling();
