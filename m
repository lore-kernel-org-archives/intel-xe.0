Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E654606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 22:47:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=B8oSET0P
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id F382D10E4AF;
	Wed,  2 Dec 2026 22:47:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8C28610E6BA
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 22:46:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796251620; x=1827787620;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=0L5zQfCfxe9v5QDmPhQ9O2RIRrV50jpXKoib9var7zs=;
 b=B8oSET0PBQ/GsyzGkBldVSKpK3WJdZwfmU1/i8xzUDhqMoX9hICjC/70
 N/TyBBCz+FTZkWAGJMCYjCQFBpgOer+fK8JAZgvVcbwzJMO3TUrfCTXAE
 tTO0HGrdZZ14oDPMZF/IREAUxwOPV9Cv7w2idXZobxHd0z95Hj5tJ1Cwu
 suceOKHIvsi4jEbaeoPfDCToLai7s8PQonYgjELnwFJT63iOahSv4Qvh6
 cJs8/mQwjXZ/x5BWu8GMaiftEjte7Hg+a9aNqpnslLzxLLriTT9WHXHAC
 M8VQ2+YY99OVPu+fCCyx/UnIrkjrOyjMm8AEVeb+Z2SIJ3I+SeJvQcCsR Q==;
X-CSE-ConnectionGUID: z65S6pH4QVefGiFiP1sEwA==
X-CSE-MsgGUID: bSVRhl9OQY2FjyhLXElZsg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5209513"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5209513"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:46:59 -0800
X-CSE-ConnectionGUID: epIVsR84QhKUMdko932P2w==
X-CSE-MsgGUID: KajPdXqgRBettVAkVDwtQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5118939"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:46:59 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:46:58 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:46:58 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.65) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:46:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GsB+UIqGhjTqZZkpZowVfqUywtoXC0j+J03yvYBM4k2DFAmM66uDtgpqAj8j/hGpeW49wjg2imzZ/TuVDcFTJJ63J0GthVczA0h5NtXOYk6NMzhB7GC7aRuTANWMdBuIVwNlHkIU5dmICV7K0lbYoH8uyWfCS3clnoCgnwwtBS09Qf2+mn4txVGGJXMuvjTYaA9gnuj3TYUG0fiufFluUJ29cVgBFkx4L3WwjX0tzYFbdgwQ6vWu0KZC9VS2bWInqrabKBMPc1+X1sEV+wV5M2iV26p4XyizKe04ZDXcq0upqDQgsiJpzo/InvrnBCkPdmNfKpbln4ryS743cEdlzg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rhHz9YzreXWwWVjS6Qcoc+XcT2rnl6GUsTywfKZoIrI=;
 b=etTCy++vuKcx1pm1ylrEpBzRxZR8Lx2uNV6NOgHU96JxqWIZvud8UMuDonanbyOwfdboS2x8574YziHHjjEccTKQT7s3fQv+TjGlo3qDPyhNXz8ESVDPnpb8rE/l/fFqM3pi8353VHVZa6NJ5oT6Vbo2and1H1y6EmPmhPXFivVQmypKsdVMBqtd0xsAVYEqY1YH7yI6kpxi8Qs3jkiB2zrU6RGJq0ok0X7ZO1uQo33wiVY0BGE877honAQfL28GCOAHp7Kh8JpUdTzwW+YXt6xYS31FnlntPJ228lEKyx46Fu51pZab1xqbjJP8AnaIEl7EVkmVscZorKg5b9vReA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by PH7PR11MB5767.namprd11.prod.outlook.com (2603:10b6:510:13a::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:46:55 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:46:54 +0000
Date: Wed, 2 Dec 2026 14:46:51 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: "Summers, Stuart" <stuart.summers@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Vivi, 
 Rodrigo" <rodrigo.vivi@intel.com>, "Brost, Matthew"
 <matthew.brost@intel.com>, "Nerlige Ramappa, Umesh"
 <umesh.nerlige.ramappa@intel.com>, "Ceraolo Spurio, Daniele"
 <daniele.ceraolospurio@intel.com>, "Sousa, Gustavo"
 <gustavo.sousa@intel.com>, "Lin, Shuicheng" <shuicheng.lin@intel.com>
Subject: Re: [PATCH 12/15] drm/xe: Add infrastructure for debug configfs
 parameters
Message-ID: <20261202224651.GE7214@mdroper-desk1>
References: <20261005220636.602826-17-stuart.summers@intel.com>
 <20261005220636.602826-29-stuart.summers@intel.com>
 <20261202221557.GM6134@mdroper-desk1>
 <1287be09cea4a2a69c1c3509c7e13619474aa92f.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1287be09cea4a2a69c1c3509c7e13619474aa92f.camel@intel.com>
X-ClientProxiedBy: SJ0PR05CA0202.namprd05.prod.outlook.com
 (2603:10b6:a03:330::27) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|PH7PR11MB5767:EE_
X-MS-Office365-Filtering-Correlation-Id: d75b0da4-8a43-4bfd-a6b3-08df50c62966
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|56012099006|261022115727099003|261021121427099003|261102123227099003|261022113327099003|261021123027099003|261021130227099003|261022105027099003|261028144727099003|261021135927099003|261022075727099003|261026121527099003|261026140227099003|10067099003|261009223027099003|261009221227099003|11063799006|5023799004|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: rZq8Z+/8wEFIE8su1n0TRvf0oBUyV2wEjVrYhQwuXMSGeNqu+nt6IZcXlg2yHF9x3Gqm4k8RqUoZb3f6B4wUHr3BXIQsy5mRid72GyV9jzaXX2qMR2wCtJOnKl3AOmRN0lzJDewf1ZJ3AlJvR9OWSemZvI6IGG/xM2V+k3Jg7i0k8WjAiMquHppJ36czh8LWYnFUxI3wKihvrJ8cwPaXbjDWxBy0IPhbshtfJxgZrVyxFzBa7cNvq/cchi+hUtKJzG4vdr4aJeAIbGLCwY+M0QRvaYnBSj2C18dgBnHJvYjMJyQLBnB2pTSOsYvBXYEdGH5rq2IlK17kqybs7oqXu2pehe7kzvPLZeWzctlFh13Ham0aMNJluAXee7/k54RRRq9oiHEvIf6Tr/jMpDPhGd2M5CMNEWOFBGSVJecC4cwHe5KrH+CebmigOd5Le6rakEYd4cFXmqx2iLjKaRaQlCSJxYQfVj8b9obD/jCnx8st/mYomq1wxcRjl+TrMUHsCQGxdovAg21JglOUbb7sn11AFc3Xl1peita+DSP5qyDLdLc77Mp8ez4OsUG+Y0mmcE1FLyshxem7dyFswVkLTYuzuyufTxiNMc9de9GNfCuzwgjchOcPvlQlRau16N7WEGloKQrRczjkCvjCfresTS9h/x8fLlPaWt3Pk5ioR8o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(56012099006)(261022115727099003)(261021121427099003)(261102123227099003)(261022113327099003)(261021123027099003)(261021130227099003)(261022105027099003)(261028144727099003)(261021135927099003)(261022075727099003)(261026121527099003)(261026140227099003)(10067099003)(261009223027099003)(261009221227099003)(11063799006)(5023799004)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?jHDtjjCSsalowRouPvKzy5fRHef5tCZ2ZB9NNnonPk85uzhu5FiWg3DSvI?=
 =?iso-8859-1?Q?+dmDS1731xM5epZbM+bNH6giC2q06n9TNeFDwYhufAVdtbkCv4HsHok1CA?=
 =?iso-8859-1?Q?q/v8bremTnt1ysUhdif57FEw9ofU4UCWVeGQ9axP8kb4zOWS1/OArYqbJ4?=
 =?iso-8859-1?Q?Pwjm4NZ6e7q4ummkJ30KTTUxhNMcPcbjWRlcEN/YAc/wp5yxX7aDK3wwen?=
 =?iso-8859-1?Q?dCOJcF3tsVI3LmAyKYqTvBNP4q/i9PcYYD8acHAnYvPaWsYIjkfGlFyVil?=
 =?iso-8859-1?Q?gzHs45T8BAWLFR+/UZC3J6Wgy5O0wecod4rZHp7NsCy209QDMxFKTB0eC4?=
 =?iso-8859-1?Q?3XOh/k+ffrP3kUoSeQ1Aorb7J7AhHrDMn8P14ZSVbHI6suKvnwkDTXcBSe?=
 =?iso-8859-1?Q?E6urgNrJHwQasIB80k3MpXIiXonfZj6pmEWtH+OU0jeN/8aaWDejHSJgTD?=
 =?iso-8859-1?Q?t/2XX1kDB1KwBvAvf8TTZZGDzJNN8gTZ2sMgT8YKlJ3jRYsL8lJUZupTP4?=
 =?iso-8859-1?Q?hCfno6Qs+FqyAhH8x4dqM2uezjKylug6Kj0mLKKQrN/W2BoxPck4nsic0b?=
 =?iso-8859-1?Q?QvVjk4j3t+cZmVdzvoiQn6sL83WzRQZ3bX+Qig0tQf4tF840aSYVgCisZD?=
 =?iso-8859-1?Q?BOAybht8OeTwpI/6q0EDwTQxwvDX5S+vLsnOrUbelU0ShqCo5d3sS29S7Q?=
 =?iso-8859-1?Q?cybkhWgpuS6ep3Qq4F5t2l6AkMCDw/Cl5yi1sNzNtYVs0PyDXijOVK7Yi0?=
 =?iso-8859-1?Q?EXGvIrsqp8/brzqfETUh76dFVskHb6aSpmgLY5cm1KBETVuSq9337Xa+fp?=
 =?iso-8859-1?Q?vGYe3D5JO8hUhU84fd+p1pucSxFue+v3+imrlOKuBNe5JYaIAo9PCSebOS?=
 =?iso-8859-1?Q?O8KxzX+gogLOMjSl8tWIOo36fdvO688adv8c4OUev156Pr2Vd2syQChG0d?=
 =?iso-8859-1?Q?0FQtgAaR8qbkj2nqcuQjVmBeqwCxd1a30SraL/McH6aVa4Lg6+94ouXSsC?=
 =?iso-8859-1?Q?g2Ncd4iTcJZYcrYMVS7o82n05bLKyTvtERvYaMUAKMb1rPUS7Qi7+Ff4Z7?=
 =?iso-8859-1?Q?5ZmEmAVYxUtIGOLPdKsa/6QvjFDEf8CPuu50ee55R5PCRR80mc+YixTxfK?=
 =?iso-8859-1?Q?62T3/PwcheEfu8fpxt13cHq3v+AqR0QgmIVO7Wi6uFc/QgJFSx6djiSHvj?=
 =?iso-8859-1?Q?wXD1EF28xI1jPUV+b5H08bbiypOKWfy8TLe0OruX/Ctn9nu2sdAn/p66BF?=
 =?iso-8859-1?Q?zJ5OJ9Gep8Q66/muaeI8nEIlx6xmeA9Xa8O6PvuuQuFnrufT7x/1iOwi8x?=
 =?iso-8859-1?Q?H76Hx27BXpRvXKMnTT/p3PFYK9OZekvMvIu8ZsmOPvaO7+ZSZWw+Qix8AA?=
 =?iso-8859-1?Q?naqUNujDNt53YY5bRHuw6IEQatXkQ6EOw2gvJLiMeLlTTMewOLscFaRlZQ?=
 =?iso-8859-1?Q?48vb/HNNuTWbtlxSACEoo2gEZ17sBanFZoLuen96eP0kdt71g7Cwc9yCIK?=
 =?iso-8859-1?Q?w4jbDv/w6N2nHyckeHjtrHgXjKnsT0R+L8Zq8PRAQGHP1sBec8kg+985f2?=
 =?iso-8859-1?Q?+VBN7LyVsKRwNB2zoPu/PmVZcCy2TK0HSB9lC5NtUFlKwWKzxFTebOvCZ4?=
 =?iso-8859-1?Q?Hpsc2BvQUQguKPzY1GF0yUauiCjKDgMLQlMgpvToqa34BhvhV79Zoc+scO?=
 =?iso-8859-1?Q?eATyXHzfg9Fe2x22RMVOAmlJ0/3fO1/15X9DPmU+pn8fGyDX9Rds027ewR?=
 =?iso-8859-1?Q?oam6kMgEoFUw8eyfltWZ+5Pd/4aHHQFivjGXR7MDp+cKvhe8LHyDkfis+Z?=
 =?iso-8859-1?Q?ugYhSbylUqbrWb4mx3O1P7DgUdJ4wIo=3D?=
X-Exchange-RoutingPolicyChecked: BsmcgGCuAlVfXyKsjGF+Vc5h8ovc3yIyi6vaLmozt/RW+czm7YROyzxb/FHh6X9+otEXd6wm+EWBQcbixKurxx6tzYMOQk+g64hZWHZfmPNVxqRb3HPmgscU81ggDztaJkJcPVNVl2N+fpQoEEqwlCFlnMrohyCBcmyQ3JraMFhCW3n134WAhxMHDWgDMIWpNUmXI/v2CgIHfZGaHlsgpJJx/r595Y8xndq5E3Sf+Ql0yqklgLSNU2wV0KGk0oxlXahACY/0sBIe8lmN4S3dn4yFWzqlfNuJJIv3G2W2HLetpzItf6x9hVpJ/JnK8TazWzg+ls5vtJuXPMQkSz3orw==
X-MS-Exchange-CrossTenant-Network-Message-Id: d75b0da4-8a43-4bfd-a6b3-08df50c62966
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:46:54.6936 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: kJ39ByQ3CxYLoG9FsB1eGtZe28I4QHI9b8MYiKtfyJiGkCeOABo2AE0sXFvs0AnEuR4o8iwbdt/tKcgfl4aAQGlZuqBYmaRCcVQFd849Q38=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB5767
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

On Wed, Dec 02, 2026 at 02:30:23PM -0800, Summers, Stuart wrote:
> On Wed, 2026-12-02 at 14:15 -0800, Matt Roper wrote:
> > On Mon, Oct 05, 2026 at 10:06:48PM +0000, Stuart Summers wrote:
> > > Borrow the X-macro pattern from i915_debugfs_params.c and adapt it
> > > to
> > > the Xe debug configfs interface, so future debug-only configfs
> > > entries
> > > can be added with a single line.
> > > 
> > > Add a new header xe_configfs_debug_params.h that defines:
> > > 
> > >   XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(param)
> > > 
> > > invoked as
> > > 'param(type, name, default, validator, visibility, getter,
> > > fallback)'
> > > for each debug configfs parameter. The matching backing struct,
> > > default
> > > initializer fragment, configfs_attribute objects, show/store
> > > handlers,
> > > entries in xe_configfs_debug_attrs[] and the
> > > xe_configfs_get_<name>()
> > > accessor are all generated from this single list.
> > > 
> > > Supported type tokens are int, bool, u8, u16, u32 and u64. Sized
> > > unsigned types are used directly rather than mirroring i915's
> > > int/unsigned int (which exists there only because those debugfs
> > > entries shadow module_param values, and module_param itself does
> > > not
> > > support sized types).
> > > 
> > > The validator slot is a function-like macro that takes the parsed
> > > typed value and returns 0 or a negative errno.
> > > XE_PARAM_VALIDATE_NONE
> > > is provided for parameters whose full type range is acceptable.
> > > Function-like macros (rather than function pointers) let the
> > > compiler
> > > fold trivial validators away entirely.
> > > 
> > > The visibility slot is a function-like macro that takes a
> > > config_item
> > > and returns whether the attribute should be visible.
> > > 
> > > The getter and fallback slots drive the generated
> > > xe_configfs_get_<name>(pdev) accessor: getter(dev, name) computes
> > > the
> > > return value from a found device group, while fallback is returned
> > > when no device group matches. Most parameters just read the stored
> > > value and repeat their default as the fallback
> > > (XE_PARAM_GETTER_READ);
> > > a parameter can override either slot when its accessor needs
> > > different
> > > behavior.
> > > 
> > > The auto-generated handlers, configfs_attribute objects and getters
> > > live in a new xe_configfs_debug_params.c so they do not crowd the
> > > hand-written entries in xe_configfs_debug.c. The attribute objects
> > > are
> > > non-static (declared 'extern' in the header) so xe_configfs_debug.c
> > > can
> > > splice them into xe_configfs_debug_attrs[] and reference them from
> > > is_visible().
> > > 
> > > The parameter list is intentionally empty in this patch; converting
> > > existing entries (or adding new ones) is left to follow-up changes
> > > so
> > > this infrastructure can be reviewed in isolation.
> > > 
> > > Note that the expectation is a user will only set these debug
> > > parameters when CONFIG_DRM_XE_DEBUG is set; the entire facility
> > > lives
> > > behind that Kconfig.
> > > 
> > > Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> > > Assisted-by: LLM
> > > ---
> > >  drivers/gpu/drm/xe/Makefile                   |   2 +-
> > >  drivers/gpu/drm/xe/xe_configfs_debug_params.c | 151
> > > +++++++++++++++
> > >  drivers/gpu/drm/xe/xe_configfs_debug_params.h | 174
> > > ++++++++++++++++++
> > >  3 files changed, 326 insertions(+), 1 deletion(-)
> > >  create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug_params.c
> > >  create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug_params.h
> > > 
> > > diff --git a/drivers/gpu/drm/xe/Makefile
> > > b/drivers/gpu/drm/xe/Makefile
> > > index 23accd9e6503..c8280a05aff0 100644
> > > --- a/drivers/gpu/drm/xe/Makefile
> > > +++ b/drivers/gpu/drm/xe/Makefile
> > > @@ -168,7 +168,7 @@ xe-$(CONFIG_HWMON) += xe_hwmon.o
> > >  xe-$(CONFIG_PERF_EVENTS) += xe_pmu.o
> > >  xe-$(CONFIG_CONFIGFS_FS) += xe_configfs.o
> > >  ifeq ($(CONFIG_CONFIGFS_FS),y)
> > > -xe-$(CONFIG_DRM_XE_DEBUG) += xe_configfs_debug.o
> > > +xe-$(CONFIG_DRM_XE_DEBUG) += xe_configfs_debug.o
> > > xe_configfs_debug_params.o
> > >  endif
> > >  
> > >  # graphics virtualization (SR-IOV) support
> > > diff --git a/drivers/gpu/drm/xe/xe_configfs_debug_params.c
> > > b/drivers/gpu/drm/xe/xe_configfs_debug_params.c
> > > new file mode 100644
> > > index 000000000000..c28d2e4693f8
> > > --- /dev/null
> > > +++ b/drivers/gpu/drm/xe/xe_configfs_debug_params.c
> > > @@ -0,0 +1,151 @@
> > > +// SPDX-License-Identifier: MIT
> > > +/*
> > > + * Copyright © 2026 Intel Corporation
> > > + */
> > > +
> > > +/*
> > > + * Auto-generated debug configfs parameters.
> > > + *
> > > + * This file expands XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH() (defined
> > > in
> > > + * xe_configfs_debug_params.h) to define the show/store handlers
> > > and
> > > + * configfs_attribute objects for every parameter in the list.
> > > + *
> > > + * Per-type ops generators are provided for the simple scalar
> > > types
> > > + * supported by &struct xe_configfs_debug_params: int, bool, u8,
> > > u16,
> > > + * u32, u64. The integer template is parameterised on the kstrto
> > > helper
> > > + * and the printf format string; bool gets its own template
> > > because
> > > + * kstrtobool() has a different signature.
> > > + *
> > > + * Each store handler invokes the per-parameter validator (a
> > > + * function-like macro from the X-macro list), allowing range or
> > > + * sentinel checks to be expressed declaratively next to the
> > > parameter
> > > + * definition.
> > > + *
> > > + * Generated configfs_attribute objects are non-static so that
> > > + * xe_configfs_debug.c can reference them by symbol
> > > (xe_configfs_attr_<name>)
> > > + * when assembling its xe_configfs_debug_attrs[] array and its
> > > is_visible()
> > > + * callback.
> > > + *
> > > + * This file also generates the xe_configfs_get_<name>() accessors
> > > used
> > > + * by the rest of the driver to read a parameter's effective
> > > value; see
> > > + * the DOC section below.
> > > + */
> > > +
> > > +#include <linux/cleanup.h>
> > > +#include <linux/configfs.h>
> > > +#include <linux/kernel.h>
> > > +#include <linux/pci.h>
> > > +#include <linux/string.h>
> > > +#include <linux/sysfs.h>
> > > +
> > > +#include "xe_configfs_debug_params.h"
> > > +#include "xe_configfs.h"
> > > +
> > > +#define _XE_PARAM_DEFINE_OPS_NUMERIC(_T, _name, _kstrto, _fmt,
> > > _validator) \
> > > +static ssize_t _name##_show(struct config_item *item, char *page)
> > > \
> > > +{ \
> > > +       struct xe_config_group_device *dev =
> > > xe_configfs_subgroup_to_group_device(item); \
> > > +       XE_PARAM_TYPE_##_T val; \
> > > +       scoped_guard(mutex, &dev->lock) \
> > > +               val = dev->config.debug.params._name; \
> > > +       return sprintf(page, _fmt "\n", val); \
> > > +} \
> > > +static ssize_t _name##_store(struct config_item *item, const char
> > > *page, size_t len) \
> > > +{ \
> > > +       struct xe_config_group_device *dev =
> > > xe_configfs_subgroup_to_group_device(item); \
> > > +       XE_PARAM_TYPE_##_T val; \
> > > +       int ret = _kstrto(page, 0, &val); \
> > > +       if (ret) \
> > > +               return ret; \
> > > +       ret = _validator(val); \
> > > +       if (ret) \
> > > +               return ret; \
> > > +       guard(mutex)(&dev->lock); \
> > > +       if (xe_configfs_is_bound(dev)) \
> > > +               return -EBUSY; \
> > > +       dev->config.debug.params._name = val; \
> > > +       return len; \
> > > +}
> > > +
> > > +#define _XE_PARAM_DEFINE_OPS_int(_name, _validator) \
> > > +       _XE_PARAM_DEFINE_OPS_NUMERIC(int, _name, kstrtoint, "%d",
> > > _validator)
> > > +#define _XE_PARAM_DEFINE_OPS_u8(_name, _validator) \
> > > +       _XE_PARAM_DEFINE_OPS_NUMERIC(u8,  _name, kstrtou8,  "%u",
> > > _validator)
> > > +#define _XE_PARAM_DEFINE_OPS_u16(_name, _validator) \
> > > +       _XE_PARAM_DEFINE_OPS_NUMERIC(u16, _name, kstrtou16, "%u",
> > > _validator)
> > > +#define _XE_PARAM_DEFINE_OPS_u32(_name, _validator) \
> > > +       _XE_PARAM_DEFINE_OPS_NUMERIC(u32, _name, kstrtou32, "%u",
> > > _validator)
> > > +#define _XE_PARAM_DEFINE_OPS_u64(_name, _validator) \
> > > +       _XE_PARAM_DEFINE_OPS_NUMERIC(u64, _name, kstrtou64, "%llu",
> > > _validator)
> > > +#define _XE_PARAM_DEFINE_OPS_bool(_name, _validator) \
> > > +static ssize_t _name##_show(struct config_item *item, char *page)
> > > \
> > > +{ \
> > > +       struct xe_config_group_device *dev =
> > > xe_configfs_subgroup_to_group_device(item); \
> > > +       bool val; \
> > > +       scoped_guard(mutex, &dev->lock) \
> > > +               val = dev->config.debug.params._name; \
> > > +       return sprintf(page, "%d\n", val); \
> > > +} \
> > > +static ssize_t _name##_store(struct config_item *item, const char
> > > *page, size_t len) \
> > > +{ \
> > > +       struct xe_config_group_device *dev =
> > > xe_configfs_subgroup_to_group_device(item); \
> > > +       bool val; \
> > > +       int ret = kstrtobool(page, &val); \
> > > +       if (ret) \
> > > +               return ret; \
> > > +       ret = _validator(val); \
> > > +       if (ret) \
> > > +               return ret; \
> > > +       guard(mutex)(&dev->lock); \
> > > +       if (xe_configfs_is_bound(dev)) \
> > > +               return -EBUSY; \
> > > +       dev->config.debug.params._name = val; \
> > > +       return len; \
> > > +}
> > > +
> > > +#define _XE_PARAM_DEFINE_OPS(_T, _name, _def, _validator, _vis,
> > > _get, _fallback) \
> > > +       _XE_PARAM_DEFINE_OPS_##_T(_name, _validator)
> > > +XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DEFINE_OPS)
> > > +
> > > +/*
> > > + * Define the configfs_attribute objects. These are non-static so
> > > they
> > > + * can be referenced from xe_configfs_debug.c.
> > > + */
> > > +#define _XE_PARAM_DEFINE_ATTR(_T, _name, _def, _val, _vis, _get,
> > > _fallback) \
> > > +struct configfs_attribute xe_configfs_attr_##_name =
> > > {                              \
> > > +       .ca_name        =
> > > __stringify(_name),                           \
> > > +       .ca_owner       =
> > > THIS_MODULE,                                  \
> > > +       .ca_mode        =
> > > 0644,                                         \
> > > +       .show           =
> > > _name##_show,                                 \
> > > +       .store          =
> > > _name##_store,                                \
> > > +};
> > > +
> > > +XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DEFINE_ATTR)
> > > +
> > > +/**
> > > + * DOC: Debug configfs parameter getters
> > > + *
> > > + * xe_configfs_get_<name>() accessors for every parameter declared
> > > via
> > > + * XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH() are generated below from
> > > that
> > > + * same list. Each looks up the &xe_config_group_device matching
> > > @pdev,
> > > + * applies the parameter's "getter" macro to compute the return
> > > value,
> > > + * and drops the reference before returning. If no matching device
> > > + * group exists, the parameter's "fallback" value is returned
> > > instead.
> > > + *
> > > + * The CONFIG_DRM_XE_DEBUG=n stub for each of these accessors is
> > > + * generated separately, in xe_configfs_debug.h.
> > > + */
> > > +#define _XE_PARAM_DEFINE_GETTER(_T, _name, _def, _val, _vis, _get,
> > > _fallback) \
> > > +XE_PARAM_TYPE_##_T xe_configfs_get_##_name(struct pci_dev *pdev) \
> > > +{ \
> > 
> > The tradeoff of using macros to generate functions is that it makes
> > the
> > functions harder to find manually.  For the show/store functions that
> > are only really used by the filesystem code that's fine because
> > nobody
> > tries to call those functions directly and there's no reason for a
> > developer to ever go looking for them (or even know their exact
> > name).
> > But the xe_configfs_get_foo() functions are a bit different since
> > they're an exposed interface intended to be called by developers
> > throughout the rest of the driver codebase.  As such, developers will
> > often try to use things like cscope integration to jump to the
> > function
> > definitions, and that doesn't work with macro-generated functions. 
> > Even
> > grepping for the names won't turn up anything except the callsites,
> > leaving people unfamiliar with this code generation scratching their
> > heads.
> > 
> > I know during i915 development lots of people (including me) got
> > frustrated by the uC state-checker functions
> > (intel_uc_{support,wants,uses}_*) because it was hard to figure out
> > where these functions were coming from with standard tools.  I worry
> > that this part of the patch will cause similar frustration in the
> > long
> > run.
> 
> Yeah it's a good point and I hit all of these same issues with the GuC
> code in i915 and was equally frustrated :)
> 
> > 
> > So personally I'd prefer that we keep regular C function definitions
> > for
> > these "interface for the rest of the driver" functions.  I think it's
> > fine/good to use macros to generate the code inside the function
> > body,
> > but in this case not the functions themselves.  In some cases these
> > functions also already have human-written kerneldoc descriptions
> > today
> > which would be good to keep (and possibly extend to the other ones
> > that
> > don't have it yet) since it's important to understand what the value
> > truly means/implies when other code fetches it.
> 
> On the kerneldoc side I was thinking here we'd move that documentation
> into the parameters themselves rather than the getter functions since,
> while these are of course used by developers in the code, they are
> primarily used for debugging a live system and so having that
> documentation close to the parameters being used is interesting (or at
> the top of the file in a big blob like we have in xe_configfs.c today).
> 
> Hm.. I know this is in relation to what you have. I guess I'm fine
> either way. Would you prefer to take this into your series? Or would
> you like me to respin here?

I'm fine with dropping my series and moving forward with yours.  I
overlooked your work on this earlier and didn't realize I was
duplicating a lot of the same work as you.

My series didn't try to take the macro stuff to the next level of GuC
firmware-style FOR_EACH macros like yours does, but I don't have any
specific concerns with that extra layer if the maintainers are happy
with the design.


Matt

> 
> There are a few other patches in here I was hoping to incorporate
> (moving things to the debug infrastructure, giving a few example
> parameters for the new parameters to show people how to add them,
> tainting the kernel on debug, etc). 
> 
> Thanks,
> Stuart
> 
> > 
> > 
> > Matt
> > 
> > > +       struct xe_config_group_device *dev =
> > > xe_configfs_find_group_device(pdev); \
> > > +       XE_PARAM_TYPE_##_T ret; \
> > > +       if (!dev) \
> > > +               return (_fallback); \
> > > +       scoped_guard(mutex, &dev->lock) \
> > > +               ret = _get(dev, _name); \
> > > +       config_group_put(&dev->group); \
> > > +       return ret; \
> > > +}
> > > +XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DEFINE_GETTER)
> > > +#undef _XE_PARAM_DEFINE_GETTER
> > > diff --git a/drivers/gpu/drm/xe/xe_configfs_debug_params.h
> > > b/drivers/gpu/drm/xe/xe_configfs_debug_params.h
> > > new file mode 100644
> > > index 000000000000..3ed7ed22961f
> > > --- /dev/null
> > > +++ b/drivers/gpu/drm/xe/xe_configfs_debug_params.h
> > > @@ -0,0 +1,174 @@
> > > +/* SPDX-License-Identifier: MIT */
> > > +/*
> > > + * Copyright © 2026 Intel Corporation
> > > + */
> > > +
> > > +#ifndef _XE_CONFIGFS_DEBUG_PARAMS_H_
> > > +#define _XE_CONFIGFS_DEBUG_PARAMS_H_
> > > +
> > > +#include <linux/configfs.h>
> > > +#include <linux/errno.h>
> > > +#include <linux/types.h>
> > > +
> > > +struct pci_dev;
> > > +
> > > +/*
> > > + * Internal type/format aliases resolved by
> > > XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH().
> > > + *
> > > + * Each parameter declares its type using one of these tokens; the
> > > helper
> > > + * macros below and in xe_configfs_debug_params.c resolve the
> > > token to the
> > > + * underlying C type, printf format, and kstrto helper.
> > > + *
> > > + * Supported type tokens: int, bool, u8, u16, u32, u64. Add new
> > > types by
> > > + * defining matching XE_PARAM_TYPE_<token> and
> > > XE_PARAM_FMT_<token> here,
> > > + * plus an ops generator in xe_configfs_debug_params.c.
> > > + */
> > > +#define XE_PARAM_TYPE_int              int
> > > +#define XE_PARAM_TYPE_bool             bool
> > > +#define XE_PARAM_TYPE_u8               u8
> > > +#define XE_PARAM_TYPE_u16              u16
> > > +#define XE_PARAM_TYPE_u32              u32
> > > +#define XE_PARAM_TYPE_u64              u64
> > > +
> > > +#define XE_PARAM_FMT_int               "%d"
> > > +#define XE_PARAM_FMT_bool              "%d"
> > > +#define XE_PARAM_FMT_u8                        "%u"
> > > +#define XE_PARAM_FMT_u16               "%u"
> > > +#define XE_PARAM_FMT_u32               "%u"
> > > +#define XE_PARAM_FMT_u64               "%llu"
> > > +
> > > +/*
> > > + * Per-parameter validators
> > > + *
> > > + * A validator is a function-like macro that takes the (already-
> > > parsed)
> > > + * typed value and expands to an int expression: 0 if the value is
> > > + * acceptable, a negative errno (typically -EINVAL) otherwise.
> > > + *
> > > + * XE_PARAM_VALIDATE_NONE is the no-op validator for parameters
> > > whose
> > > + * full type range is acceptable.
> > > + */
> > > +#define XE_PARAM_VALIDATE_NONE(_v)             (0)
> > > +
> > > +/*
> > > + * Per-parameter getter helpers.
> > > + *
> > > + * "getter" is a function-like macro invoked as ``getter(dev,
> > > name)``,
> > > + * where @dev is a non-NULL, already-looked-up
> > > &xe_config_group_device;
> > > + * it expands to the value xe_configfs_get_<name>() should return.
> > > + * XE_PARAM_GETTER_READ is the default for parameters with no
> > > special
> > > + * behavior: read the value straight out of the stored params
> > > struct.
> > > + *
> > > + * "fallback" is the value xe_configfs_get_<name>() returns when
> > > no
> > > + * device group is found for the given PCI device, and
> > > unconditionally
> > > + * when CONFIG_DRM_XE_DEBUG is disabled (the generated accessor is
> > > then
> > > + * a static inline stub in xe_configfs_debug.h, with no device
> > > group to
> > > + * look up at all). Because it must be evaluable in both of those
> > > + * contexts, it must never reference @dev or
> > > &xe_config_group_device.
> > > + * It is usually just the parameter's default value; override it
> > > when
> > > + * the "nothing configured" value differs from the initial stored
> > > + * value, as with guc_log_level falling back to the guc_log_level
> > > + * module parameter.
> > > + */
> > > +#define XE_PARAM_GETTER_READ(_dev, _name)      ((_dev)-
> > > >config.debug.params._name)
> > > +
> > > +/**
> > > + * XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH - iterate over debug configfs
> > > params
> > > + * @param: function-like macro called as
> > > + *        ``param(type, name, default, validator, visibility,
> > > getter, fallback)``
> > > + *
> > > + *   type:      parameter type token, one of {int, bool, u8, u16,
> > > u32, u64}
> > > + *   name:      parameter name; appears as a configfs file at
> > > + *              /sys/kernel/config/xe/<bdf>/debug/<name>
> > > + *   default:   initial/default value of the parameter
> > > + *   validator: function-like macro ``v -> int`` returning 0 or a
> > > negative
> > > + *              errno; use XE_PARAM_VALIDATE_NONE when no extra
> > > constraints
> > > + *              apply beyond the underlying type's range
> > > + *   visibility: function-like macro ``item -> bool`` returning
> > > true when
> > > + *              the attribute should be visible; evaluated in
> > > + *              xe_configfs_debug.c where the platform descriptor
> > > is
> > > + *              accessible; use XE_PARAM_VISIBLE_ALWAYS for
> > > unconditional
> > > + *              visibility
> > > + *   getter:    function-like macro ``(dev, name) -> value``; use
> > > + *              XE_PARAM_GETTER_READ unless the accessor needs
> > > bespoke
> > > + *              behavior
> > > + *   fallback:  value returned when there is no configfs override
> > > to
> > > + *              consult; usually just repeat the default
> > > + *
> > > + * To add a new debug-only configfs parameter, append a single
> > > line to
> > > + * this list. The infrastructure auto-generates the struct member,
> > > + * default initialization, configfs attribute (show/store),
> > > inclusion in
> > > + * the debug attrs[] array, the xe_configfs_get_<name>() accessor
> > > (both
> > > + * its CONFIG_DRM_XE_DEBUG=y implementation and its =n stub), and
> > > the
> > > + * diagnostic dump in dump_custom_dev_config().
> > > + *
> > > + * Generated configfs files use the default permissions provided
> > > by the
> > > + * configfs core (read-write); a system administrator can restrict
> > > them
> > > + * at runtime if needed.
> > > + */
> > > +#define XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(param) \
> > > +       /* No parameters yet - add entries above this line. */
> > > +
> > > +/* Generate the struct that backs all debug params in
> > > xe_config_device. */
> > > +#define _XE_PARAM_MEMBER(_T, _name, _def, _val, _vis, _get,
> > > _fallback) XE_PARAM_TYPE_##_T _name;
> > > +struct xe_configfs_debug_params {
> > > +       XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_MEMBER)
> > > +};
> > > +
> > > +#undef _XE_PARAM_MEMBER
> > > +
> > > +/*
> > > + * Designated-initializer fragment for
> > > &xe_configfs_device_defaults. Use as:
> > > + *
> > > + *     .debug.params = {
> > > + *             XE_CONFIGFS_DEBUG_PARAMS_DEFAULTS
> > > + *     },
> > > + */
> > > +#define _XE_PARAM_DEFAULT_INIT(_T, _name, _def, _val, _vis, _get,
> > > _fallback)   ._name = (_def),
> > > +#define XE_CONFIGFS_DEBUG_PARAMS_DEFAULTS \
> > > +       XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DEFAULT_INIT)
> > > +
> > > +/*
> > > + * Forward declarations of the per-parameter configfs_attribute
> > > objects.
> > > + *
> > > + * The objects themselves are defined in
> > > xe_configfs_debug_params.c (as
> > > + * non-static so they can be referenced from xe_configfs_debug.c's
> > > + * xe_configfs_debug_attrs[] array and is_visible() callback).
> > > They live
> > > + * in the same translation unit as the X-macro-generated
> > > show/store
> > > + * handlers; consumers should reference them via
> > > xe_configfs_attr_<name>.
> > > + */
> > > +#define _XE_PARAM_DECLARE_ATTR(_T, _name, _def, _val, _vis, _get,
> > > _fallback) \
> > > +       extern struct configfs_attribute xe_configfs_attr_##_name;
> > > +XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DECLARE_ATTR)
> > > +#undef _XE_PARAM_DECLARE_ATTR
> > > +
> > > +/*
> > > + * Helper used by xe_configfs_debug.c to splice the auto-generated
> > > + * attribute pointers into its xe_configfs_debug_attrs[] array.
> > > + */
> > > +#define XE_PARAM_ATTR_PTR(_T, _name, _def, _val, _vis, _get,
> > > _fallback) \
> > > +       &xe_configfs_attr_##_name,
> > > +
> > > +/*
> > > + * Declarations of the per-parameter xe_configfs_get_<name>()
> > > accessors.
> > > + *
> > > + * The CONFIG_DRM_XE_DEBUG=y implementations are generated
> > > alongside the
> > > + * show/store handlers in xe_configfs_debug_params.c; see the DOC
> > > section
> > > + * there for what they do. xe_configfs_debug.h uses this macro to
> > > declare
> > > + * the matching prototypes for its callers.
> > > + */
> > > +#define XE_PARAM_DECLARE_GETTER(_T, _name, _def, _val, _vis, _get,
> > > _fallback) \
> > > +       XE_PARAM_TYPE_##_T xe_configfs_get_##_name(struct pci_dev
> > > *pdev);
> > > +
> > > +/*
> > > + * CONFIG_DRM_XE_DEBUG=n stub for xe_configfs_get_<name>(). There
> > > is no
> > > + * configfs facility to consult in this configuration, so the
> > > accessor
> > > + * unconditionally returns its "fallback" value. Used by
> > > + * xe_configfs_debug.h.
> > > + */
> > > +#define XE_PARAM_DECLARE_GETTER_STUB(_T, _name, _def, _val, _vis,
> > > _get, _fallback) \
> > > +static inline XE_PARAM_TYPE_##_T xe_configfs_get_##_name(struct
> > > pci_dev *pdev) \
> > > +{ \
> > > +       return _fallback; \
> > > +}
> > > +
> > > +#endif /* _XE_CONFIGFS_DEBUG_PARAMS_H_ */
> > > -- 
> > > 2.43.0
> > > 
> > 
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
