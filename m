Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5EE4606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 22:26:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MlHPwxiY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B038F10EDD4;
	Tue, 15 Dec 2026 22:26:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0FFA10EDD4
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 22:26:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797373575; x=1828909575;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=dnT6+hcVUj2a3eOsGyWb+IzREJmJOM+yH39Nh1Mv86E=;
 b=MlHPwxiY3xlN8m4vriGzXDPCWNi8gawRWKPLoXb49pdI4/odySvdglGb
 QLg19mrgO8+S/Po7Vr0Vugk6TNA8DcgK5yDvWnTrYb2oqqdFrr9vHgeZu
 MQbBH4krQR9H6HUEEJIQrfi+l3uRYsiIu47O3sNiyZTFa5G9K1j5coabC
 +r0V27tt/a9UBFHsW78ak++K2tzjatmxPC3GchInb4U0jYdWcvyO61eGK
 ZO7lFo4xMfSYClLdutpJpR9IdPuGVPrGibZjlwRqPraa5WxCc+eGBXqoU
 7w7onGmssimq0RElzQ5r8QbGpGKrO5+8BzaQ4e9JQ8NLqZAty7LbhDGWA Q==;
X-CSE-ConnectionGUID: oq3OBYSTQO2vCI0ewV06wA==
X-CSE-MsgGUID: 2QGKiVm8T/2uviOg2Ut4hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6308199"
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; 
   d="scan'208";a="6308199"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 14:26:15 -0800
X-CSE-ConnectionGUID: f/YWBzxFROKmEDbVLDbXqg==
X-CSE-MsgGUID: JoQdNXnmSNG6CGSyHd7Jug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,104,1794902400"; d="scan'208";a="17355914"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 14:26:14 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 14:26:13 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 14:26:13 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.2) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 14:26:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=w3JxCCN/kiVqVqZi8cMddAv51davohnSBWCIpGJnW4JvXDP6ZOAcB+LQCoC0bnohU9zqp2q8TE4JzWeLnifAdfiYrNYqt6qTKJ9lwNW31OpvbpILPFiqDqPAZH5DzHKUt6mPePAEV5G9d9GFtNJUoL2ifibdxaRPcpLv11GJoj5VPtHytm2JT3qaP4upbM5jpbJ3u0q6HGSjm5NsaaYU/MNH9llmGuwvoQ2cBddsMcO4BYXswu19d3tEcCtK7wzk0Y5yrtyKwgH2uZKwqIpaL3fDPULBUHd+LuzUVHuQ86EHOte7ssoZeuD7eaXI2KyuRaCNyOozvI+Al2xd5kKI8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dnT6+hcVUj2a3eOsGyWb+IzREJmJOM+yH39Nh1Mv86E=;
 b=EtpGhKd0zXLTJpD8A0pjXuenVakQLkHwvO+l5soaZqgMhKpPwNnvHvLkPU2lVrgmQrjaI1oPTudHQ/ADhmGFl9+h11zsLDYtGMxt79ANuFdAq774fO4BmMt2PsvWPAu43iPxEGy7o16+lIbiIDoKo21oNqokVmksOBA+7OfawTSUnIoJ2P8fo+fjPEkWWVL6A9haPoX06PUbNnUIu7Ze3KP/Gnyxcbog+3656Bgz7RHNjQYP5CpsVj2PMYApN4rXmeEo5QncedXqh4ZPVJjhwuebVGF5udROc33uHTtd18Jo/6/J7QxGuu4/xfdq4W7kC7RKEkj2FTo6aCy36S/2UA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by PH7PR11MB7051.namprd11.prod.outlook.com (2603:10b6:510:20e::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Tue, 15 Dec
 2026 22:26:11 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%4]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 22:26:10 +0000
Date: Tue, 15 Dec 2026 14:26:07 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <riana.tauro@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>,
 <ayaz.siddiqui@intel.com>
Subject: Re: [PATCH v1] drm/xe: Allow overriding Ocode firmware file
Message-ID: <20261215222607.GB6134@mdroper-desk1>
References: <20261208064452.2433083-2-mallesh.koujalagi@intel.com>
 <ayBiKwnLdhQ6nGSM@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayBiKwnLdhQ6nGSM@intel.com>
X-ClientProxiedBy: BYAPR06CA0019.namprd06.prod.outlook.com
 (2603:10b6:a03:14b::33) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|PH7PR11MB7051:EE_
X-MS-Office365-Filtering-Correlation-Id: 2c6b80f4-3bbc-47da-b698-08df5afa6b59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|261022115727099003|261021123027099003|261022113327099003|261021121427099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261102123227099003|261009223027099003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: FJNixH8d9M7A7UrzTPkfhz9DzdxqFKdlqCgSakFSSItQls9o+izvsCW8DxEBaY7B6qBctB2i2mPC6laNhv7vPg1vRPzHKSbNsbXaHbWlvSxCD4d1BCsfA5Z7V9ool0IatIWnYfxEv3/2rqZ674jrCyz1hmXbJrSQWj+Nr3+zLuPK36nMfuRig1VQYeAVDSFK5VEHJC0O+FU4+5oqcWSSqebV+TBOy3/RZF51J2bJFVeHNoYkG3RyGHHVQaKe5iV5taDwMaWlOcdjxDZmpbDDgV35baYH7WNkqJJlw/v6577/FhQR56lb4e6M958Iz+z/x37+tz0pP+4ZeY1ckXrewDkb27oerHWj/u2mIMwfGwlZmf4ewU9qVWudEnepxXkabLsDius/bq81bGJ+Pk/yMHTr7thSZk6x1Jw20cfIwA+ZXBol5tNqiUIxZftySXNsmUOuIYntus+pkpEYZMlKG5GCRFjtJbqTi7YRbrxIJ/aVZ7kL8g5sPnGtPH5MEXx8QgcxZXBBoFzpzOKSUDnzgBg4TBDSUk/zhCAKZjuDG5vLuT/KIUikSDRycTJlN2E/x70UGaAjPrmF9LcADh8vtk9yBArU02hMoBK+2lUWPe5Yth9H/cH8mDBCq0u1upUkmIvx1FV3e/BEnvMNE/7WRa1nIjVT3nMVuuvNHUNsSto=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261022115727099003)(261021123027099003)(261022113327099003)(261021121427099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261102123227099003)(261009223027099003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Mj3fgJAcYpv+l3AnVExq8S2m8P3RNUnorE9BH4IazbIytk+J1GX0xh9cpvak?=
 =?us-ascii?Q?So3Z8EW3ZmNOuY/RYeBaj+RRUIxRTJU22WdAHMTcHesQjO/OG7ob2AHOeTKr?=
 =?us-ascii?Q?xpFMKVU/ogvAf/Wx9sAxJXckGPdmVMdArhW9PZaZXD2ZPp7crVjSLfMAsyJ/?=
 =?us-ascii?Q?ljZEgzTJA+PjwP0qDE2xmq9EdZFl3c0CbIByXFPkmoOpjLqYKLXuXpcXu0RM?=
 =?us-ascii?Q?qy8aplZjZNFLpsy1B8LyNTsB2DIgjLeM1sW4cbLIIFg83UHqeY8zPhdZVVH3?=
 =?us-ascii?Q?lLlHl2tOWIpcw/VPjN8R8o6TmdsFa9KVRMT/UGXPA1xlK0fgFsDeYUldIREF?=
 =?us-ascii?Q?tba+scd6uzzMTWPNi9OuX+h6nEvN9biucgzxEONfbxGJ+SEPXANsEXgKN5pA?=
 =?us-ascii?Q?zZHzxCFVqg8NB8ESKOjcfAf/sHVKhTN/EMLVC1gNDL0Zi5+0GnfCbRgxec6c?=
 =?us-ascii?Q?/Y0tj0Kr1hsp0+ZZdyUEiJYIwQoKjFYVaiTdK7IelFbm6FcpNihN/Vz6p8dg?=
 =?us-ascii?Q?lobuPJxM7BNnAfK9u22ovSyAFCLNUm6bfQ5o9cxac6jiZ71hhlEJo0ao2keX?=
 =?us-ascii?Q?ZBDGYwK/5mEbF0dN55sdtgvPaSggLJBrJRjCMPi5+Vy1W+ldJq4sChTw6TiR?=
 =?us-ascii?Q?FG0rQg6jpgTdAX9JEST+C2zC6UL3E73uHftQa7JASlcm6lHgcsx2rlOpDcj2?=
 =?us-ascii?Q?9po/uSmFNZZhPkwwTbZcMA5U/8kRvwfT3TTBEUrMTtmnARJjeffz7PjERngd?=
 =?us-ascii?Q?kFdno8WNiJv0m2tBMz6yAsXR/WR5Pue0J5xDP4BxgeLJKQ8SeNoviTwpGmqW?=
 =?us-ascii?Q?EqfWc/0ovX7/nvSyAxxjHwfeSoizAEvNyRGJ3gjyyZfRbeQjEUmf8UEMSfUL?=
 =?us-ascii?Q?jig6G8HzGtZvmV58HzrMe72JLTv4lbX4uUCwvL9xYpe/GJ/s7RMugpuTjTFJ?=
 =?us-ascii?Q?DT8wauAJtB0mvFmh7idUm/3FjP//iQ8rKstO9zFy/MUGg8R5k1NjLivbKzBb?=
 =?us-ascii?Q?wiiYa2z6iMrOr3x03saiOInrqvOODvb5P/YAzip2f+RYSLFYOZ4ix0f4kdhO?=
 =?us-ascii?Q?a0kuC1xmWEURzmb/5r4dkMHt27FTZCBMERs/a/JBAvr5frSTCpSibkqmLH5g?=
 =?us-ascii?Q?h19dTSTZ05vJ7SWzNaKp3R59Aq09r6bDN3G+llyiCIRRjDwQRBDsz7+DFlQi?=
 =?us-ascii?Q?U/kf8icdIpjooX+y8KixASxemQ41GKG4qBb4o9JTDmFa/lqyxb+iPt7Ky4IZ?=
 =?us-ascii?Q?YbxrRoxWJ4CtKvFznMyBD9VFILQprslPunOv2h35Q9WLWNngd7yRQde2EFeR?=
 =?us-ascii?Q?k4Qeu5Ll3qUf9JxYQkN7DaH+KVCBOE7uMe5fTbzYOBlI55BMJzDxOBRmZ6fV?=
 =?us-ascii?Q?8MalhxFKniAGA9Gn25dtNCMqq0KbjGfN4BARRk8wIMOCAViGzvyfVbrRqzMa?=
 =?us-ascii?Q?biXihfFRsAg5ow2dV2qZ9bJwOioocemxAnANxnvZi2LfUxZMUrxMSa7PZ9Sa?=
 =?us-ascii?Q?nHdb6JBPdkLJDV6NnTI8GXcCxMrmBMjWQGulC1N9qWmtq+2Q6lIwaYbNvRdi?=
 =?us-ascii?Q?mm8hPvaSM0BLcaEh2yy7SYobnCyRD3HBzGU5S2nsGGNOu8UCLh8eygDil+Bt?=
 =?us-ascii?Q?jlPPXu3d/jd9WwxqJytYrFTTg3lxFzAX1SDpzmJIO0WAy5fJXzUYNS4GuT2r?=
 =?us-ascii?Q?a6obhRivWQL/W/zyH0fjNB0PL/vay5L3NuCwdxKJ5/9LnJogLirzX1+g0558?=
 =?us-ascii?Q?JpVwx0kbJSRMx1/NaGHkBg6ty7nkPGE=3D?=
X-Exchange-RoutingPolicyChecked: aK2IJzFWIFPjHt7qPmhEYm2f13pSpTWQo/CV3kDuTNRq15l4312hmPfU3hh4G9gpZFkg7rA45iQ656WCnO7q6FQsaGw9gww/tzE1rnap9Lw3bWPQ20MzAr8GL+Y029bHDixNLaKwQKuFRxD5IQ3WcnTao6JeN8BZgATIWUS3w6CqYUPpUIn/sg+tVcBSaXyHEmDZ6i/veTL185LOubIC7lWa+cq35j4zq+y+kfzTo/bRryZcXA3Yyo/bscZzua1YlHxDoIAPiCMn0iKlDzowo1Sfsvxs8JyjTY3//ROYi1kORRHJpYFe5mI42iljyzyGk2CszmIdLRtDEIMydoD+cw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2c6b80f4-3bbc-47da-b698-08df5afa6b59
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 22:26:10.4754 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 93Im4hpF9e+h6kYqzDkQlrgk1gh9qSDHiAHFieiddVYhIq7in2QPsjVuHgSaNrHRDQokj3mrcOKC0C3YCiO7dJP8tI+ZtqLqQqFGGCkR/uo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7051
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 14, 2026 at 04:39:55PM -0500, Rodrigo Vivi wrote:
> On Tue, Dec 08, 2026 at 12:14:53PM +0530, Mallesh Koujalagi wrote:
> > From: Badal Nilawar <badal.nilawar@intel.com>
> > 
> > Add an ocode_firmware_path module parameter to select an alternate
> > Ocode firmware file.
> > 
> > Keep the existing default firmware path when no override is provided
> > and report failures when the requested override cannot be loaded.
> > 
> > This allows testing custom Ocode firmware without replacing the
> > default image.
> > 
> > Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > Signed-off-by: Badal Nilawar <badal.nilawar@intel.com>
> > Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_late_bind_fw.c | 21 +++++++++++++++++----
> >  drivers/gpu/drm/xe/xe_module.c       |  5 +++++
> >  drivers/gpu/drm/xe/xe_module.h       |  1 +
> >  3 files changed, 23 insertions(+), 4 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> > index ad39383a7e41..bad26b703210 100644
> > --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
> > +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> > @@ -15,6 +15,7 @@
> >  #include "xe_configfs.h"
> >  #include "xe_device.h"
> >  #include "xe_late_bind_fw.h"
> > +#include "xe_module.h"
> >  #include "xe_pcode.h"
> >  #include "xe_pcode_api.h"
> >  #include "xe_pm.h"
> > @@ -336,6 +337,7 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
> >  	struct pci_dev *pdev = to_pci_dev(xe->drm.dev);
> >  	struct xe_late_bind_fw *lb_fw;
> >  	const struct firmware *fw;
> > +	const char *ocode_path = xe_modparam.ocode_firmware_path;
> >  	u32 num_fans;
> >  	u16 sdk_ver = 0;
> >  	int ret;
> > @@ -369,8 +371,15 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
> >  			return 0;
> >  		}
> >  
> > -		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
> > -			 "xe/cri_ocode_%u.bin", sdk_ver);
> > +		if (ocode_path && *ocode_path) {
> > +			ret = strscpy(lb_fw->blob_path, ocode_path,
> > +				      sizeof(lb_fw->blob_path));
> 
> If Ocode is already running, like after a module reload, the load is
> skipped and this override is silently ignored, unless force_ocode_load is
> also set in configfs, and that one is debug only. Should the override
> imply force_ocode_load? Or at least print that it was skipped.
> 
> > +			if (ret < 0)
> > +				return -ENAMETOOLONG;
> > +		} else {
> > +			snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
> > +				 "xe/cri_ocode_%u.bin", sdk_ver);
> > +		}
> >  	} else {
> >  		snprintf(lb_fw->blob_path, sizeof(lb_fw->blob_path),
> >  			 "xe/%s_8086_%04x_%04x_%04x.bin",
> > @@ -381,8 +390,12 @@ static int __xe_late_bind_fw_init(struct xe_late_bind *late_bind, u32 fw_id)
> >  	drm_dbg(&xe->drm, "Request late binding firmware %s\n", lb_fw->blob_path);
> >  	ret = firmware_request_nowarn(&fw, lb_fw->blob_path, xe->drm.dev);
> >  	if (ret) {
> > -		drm_dbg(&xe->drm, "%s late binding fw not available for current device",
> > -			fw_id_to_name[lb_fw->id]);
> > +		if (lb_fw->type == INTEL_LB_TYPE_OCODE && ocode_path && *ocode_path)
> > +			drm_err(&xe->drm, "Failed to load Ocode firmware override %s: %pe\n",
> > +				lb_fw->blob_path, ERR_PTR(ret));
> > +		else
> > +			drm_dbg(&xe->drm, "%s late binding fw not available for current device",
> > +				fw_id_to_name[lb_fw->id]);
> >  		return 0;
> >  	}
> >  
> > diff --git a/drivers/gpu/drm/xe/xe_module.c b/drivers/gpu/drm/xe/xe_module.c
> > index 897724cb5cfb..3ee5c9b52275 100644
> > --- a/drivers/gpu/drm/xe/xe_module.c
> > +++ b/drivers/gpu/drm/xe/xe_module.c
> > @@ -64,6 +64,11 @@ module_param_named_unsafe(gsc_firmware_path, xe_modparam.gsc_firmware_path, char
> >  MODULE_PARM_DESC(gsc_firmware_path,
> >  		 "GSC firmware path to use instead of the default one - empty string disables");
> >  
> > +module_param_named_unsafe(ocode_firmware_path,
> > +			  xe_modparam.ocode_firmware_path, charp, 0400);
> > +MODULE_PARM_DESC(ocode_firmware_path,
> > +		 "Ocode firmware file relative to the firmware search path to use instead of the default one");
> > +
> >  module_param_named_unsafe(force_probe, xe_modparam.force_probe, charp, 0400);
> >  MODULE_PARM_DESC(force_probe,
> >  		 "Force probe options for specified devices. See CONFIG_DRM_XE_FORCE_PROBE for details "
> > diff --git a/drivers/gpu/drm/xe/xe_module.h b/drivers/gpu/drm/xe/xe_module.h
> > index 6272d9e41207..51762472440f 100644
> > --- a/drivers/gpu/drm/xe/xe_module.h
> > +++ b/drivers/gpu/drm/xe/xe_module.h
> > @@ -18,6 +18,7 @@ struct xe_modparam {
> >  	char *guc_firmware_path;
> >  	char *huc_firmware_path;
> >  	char *gsc_firmware_path;
> > +	char *ocode_firmware_path;
> 
> Since this aligns with all our legacy fw handling I'd like to
> also add this as module parameter.
> 
> Cc: Matt Roper <matthew.d.roper@intel.com>
> 
> ack? or even for this one you prefer configfs?

It's unfortunate that we allowed these module parameters to slip by for
firmware overrides back when the Xe driver was first brought up, but I
guess the damage is done now and we might as well keep the mistake
consistent for the time being at least.  So ack from me.

As a separate effort we probably should work toward creating proper
per-device configfs overrides for all of these firmwares so that we can
eventually deprecate the module parameters.  Device firmware is
something that is especially important to have per-device values for
because in heterogenous environments its simply impossible to specify a
single firmware file that will work for all of the gpu devices on the
system.


Matt

> 
> >  	char *force_probe;
> >  #ifdef CONFIG_PCI_IOV
> >  	unsigned int max_vfs;
> > -- 
> > 2.48.1
> > 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
