Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57C5C606A32D
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:30:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BaLU4gdw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 19EC010EB2E;
	Thu,  3 Dec 2026 20:30:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8DED6112C1B
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:30:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796329812; x=1827865812;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=140lxm4uI4cy7n2qWh0vQ15Ga7yyqTT29Hselbmp8EE=;
 b=BaLU4gdw1Kez7w0m9m+eXGwijYexSCX6uUWgUDJS9UpY4o7vSg7iTUml
 ul/VUVhUwmWpDulAbJB19V+CbE/IC5T+iIxuyfXdbp0Sv/5145T4kOY2k
 IhLnOVhbcJwI0tRcyRA/K4PNCiTV7uXcH8F+Bk04nMcM5lP778Ab3Kg4P
 VEMUVL48MmN6Ho/PICeNqiC7rYrEav2P3ucaIOXJWpUvyB5sZLy8OzAqt
 RKJ1s6ZiUFx28b/DBPoPq00KzYJtDR+QRijLWV8BQWJ0l57ZLGHatB3WL
 5PtltMbBmUF5RC2sHylCGKL4XoQZww5Pe5NuYtF2Qo1cS8WioYE/ciK93 g==;
X-CSE-ConnectionGUID: ZcR3J8XRSoKe4nGfzV2iXA==
X-CSE-MsgGUID: EPRUGVHGTvOr7dxRJjZpaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5209469"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5209469"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:30:12 -0800
X-CSE-ConnectionGUID: 6FQU+v5bRWOKgebk8j5Csg==
X-CSE-MsgGUID: WtN15E60SnGfn9dx0qy3mg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14473975"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:30:11 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:30:10 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:30:10 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.47) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:30:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=smayPpVd7RZyJhxsN2DnzbKr7Y7culoUOGHnLhYQSrxlKK4rGk8ZFGmnrX9imUZEwMPGr9zOUOZg0iCPp/9eCJs0OYJ6LQB0F4A0Fk9qWo5MZxIXe9QF18t1TxyT6dBWgPpMI8+0L5Fu05uZcnpyXvR5oDIp49GUnPmNnLu7QAYMbhO8cPoI+h72pjvyGj75Jr67RU8xH2WV4+5AdkfBqyh3zHg5x+Ca/0iOizpltbhlE/ETbMltzCArvUgmfjDhRvg0NIZiU8JmI6rpxLrFhB/LYuW9BNyiSMpp3ge1awFfWwFEGiIW6QYzzXfrpREUqn5QXI32Sd6CSjukazUwNg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CPtvzZdaSeyBNGVL2sgMQBFb3tadpqubKapFys+Ov9A=;
 b=tIQkmJiGhXEUjQmoB34B5JHa8p1dwkMpwIKuVTBIaOcah6WUPSKlGrNKi49KWk3gva8hwYYmQSI94C4j7shtadrw+4bk2Vk4CHlV2VX77heXcP3phzdAMTbPpIVJ7oHdonXPpAvfI3Dxec5u6SQnYi/JgUu1oCtIqHNDwsuG5DTaOj2grSxgboLvnHPNZaYt3ABMiJ1C8MN3JlU+hQIFvb7hbLrbEEpV27Ak7xxTllYJS7MewKqCZZ3jYXEMcNVTagE+vMOWx2AHOpCc57kzFoedAiuBw3h0ej0sLXoPlk9AYLfRuDnUACptTbWa000AKJ83uE3YermuVJVilUCMLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6352.namprd11.prod.outlook.com (2603:10b6:8:cb::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Thu, 3 Dec 2026 20:30:07 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:30:07 +0000
Date: Thu, 3 Dec 2026 15:30:03 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Piotr =?iso-8859-1?Q?Pi=F3rkowski?= <piotr.piorkowski@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Matt Atwood
 <matthew.s.atwood@intel.com>, Satyanarayana K V P
 <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: Re: [PATCH v2 1/5] drm/xe: Don't allow disabling multi-queue on PF
Message-ID: <axHRS-TAUcZKIyTv@intel.com>
References: <20261203181408.362175-1-piotr.piorkowski@intel.com>
 <20261203181408.362175-2-piotr.piorkowski@intel.com>
 <20261203200646.7rpwrjyoq62ej4uu@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261203200646.7rpwrjyoq62ej4uu@intel.com>
X-ClientProxiedBy: BY1P220CA0027.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:4ba::9) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB6352:EE_
X-MS-Office365-Filtering-Correlation-Id: 3965b03a-0e43-4e92-7932-08df517c384c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|4143699003|18002099003|22082099003|261028144727099003|11063799006|260925021911599003|260925022911599003|260925021311599003|10067099003|261009223027099003|56012099006|261021121427099003|261022075727099003|261022105027099003|261102123227099003|261026140227099003;
X-Microsoft-Antispam-Message-Info: RzlO5UlmcVAbftvk7AuPvAowmMeksvoVa/VznLmS7Vnu+1TJ6mog/URvodwIY3SUQgheDOG/X3qLHWSHf4cxlHuVnLUvx5ReiNRraT+vFol+KJ3W8/RsgXRsoYWiMgrZympVV7YCaPD3V/tHTUadi7lvo3nIUNIcyi/WzKC1cPPnRo8lStuUGBsXbRDioJbBgDLRp+sOoNxGhkQ4LMEbg0V8cH8wR1wPs1EHzMRpl11fjxZsyYFyi47fv2qKMwp+uBj44G14pmVoNHOdi5YA7bXLa1tbVijOYzdeaxcQQ6oOjwvG2x/8wMowre88x/w5Eq/idHy1ssfwVh1+AHyjjrB0o+xIiQmjIruQKiPGtO84gEuxN2G+AMaWrxf+yAm0GyAoHeeMWq0ADQNe8t8ckKHuEI5x+ZVfOeoNbrRsXSREqR4q+CVP539SCSfIKmtL557HrbCEl1wtO0xbMap0exJZvSCCxr6qZqmL9A0xM+hu8BqJpC1SzccN2Lkh3LsAZDYB0E0P10+rukgtIG/96zZdJGG/gUe8QijSpfRqtF1UPZPlepcvyOTYtAumK10fRkE/ttdtWPWLcbuupshKIopQKiV8WC9+S3S0860eGYHUjdGH1wvsnZjuFVbO1Y1hHZX9PSZmXtZr+gt/zowSrxBb+x09cg3p8TR0zuKeYtU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(4143699003)(18002099003)(22082099003)(261028144727099003)(11063799006)(260925021911599003)(260925022911599003)(260925021311599003)(10067099003)(261009223027099003)(56012099006)(261021121427099003)(261022075727099003)(261022105027099003)(261102123227099003)(261026140227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?6aFAjrreCDigNUk/vKqITMJ3apU6i3nkoefz8803csz3meCdldwMYjCQ4H?=
 =?iso-8859-1?Q?Avpaveoc8BWEL3nK9lSaB4fc2jNLiJOR3mDBwARfYkeXEvAjW/e2ufPbYU?=
 =?iso-8859-1?Q?c54Lwhk5hVmZRnGEZGUHsOtnP2wYlITQdkV7GVomtI0UUArIX9duvCSuYL?=
 =?iso-8859-1?Q?wWkoD9mqTpmHrStFreGJHLIWpcO0kBne6UHqFeuG+Mi7fKVT3raDT7c10E?=
 =?iso-8859-1?Q?82hH7/c99IoViB2Evbo8227P3Wv29uKtNeRmD7/5usyiCBuM7fWey5AKX6?=
 =?iso-8859-1?Q?GQhJZ7r/jxNj63szK43e7hrTmjOr6+Z+pg339nOrGWgsI6W427h9xIy2zh?=
 =?iso-8859-1?Q?xURbNscj4QUo6Q5lLDlxkzgCmB7xN+mgbrBiSxiSbH9+v9vjc1mrHoowrI?=
 =?iso-8859-1?Q?Nm98sHnLqReMxkVpi3JLdhY97o6kVf7fpJ8uw2KpeC5qC0CQtzhJCp2Md6?=
 =?iso-8859-1?Q?uRCuHIfgGmOTaWa0A6UojpmmMz0qPLNDrO8J7sgV+CNJONrmgft6UczFz2?=
 =?iso-8859-1?Q?/4xNyUeskpaB6Y/lYEBn29X1/kkxSvNOXPCJNzOz/keA8Wcghe+vYFpWm4?=
 =?iso-8859-1?Q?5jrZijhH1rdwfKup4B62g+cRRUcVzU2Dev2cm+eMJ14vM3GYxYKQ1pQ7lw?=
 =?iso-8859-1?Q?o4A5dF4/9KkX46j/NgxgRIdYsoGrtpCKnb/0U3yXGEf7UBAYieLege56AF?=
 =?iso-8859-1?Q?SHOk2XN0RejVIwhnhmBXf9x8ioDXBBXcJ81OKalXgkOOr/2P68Yifg0Pty?=
 =?iso-8859-1?Q?hqbs5nQErobfpB3L05CQAdzpj1FKVUJKLNvq1JGp27SUkb6nmYXsgOssaM?=
 =?iso-8859-1?Q?ucC9/zvWyNrHxlxTbRgYyr9b2IdnjG37rHYaVXwe2RP6U8UO3ola5pUTFs?=
 =?iso-8859-1?Q?jU+tBu7RsMgtVFtGuVBVjbSHoQCHHXCAgRIDWmFX2b15nHRkUWOuKfu2uL?=
 =?iso-8859-1?Q?e7Rv4FhovIgdjkfw0u6iFbFsyjkrhma4v6sxRnpNGCnr2cZPkJGOjG3OjM?=
 =?iso-8859-1?Q?JYjyfN6qdt2pvBpWbb6kQpWE/kgwQDQKLuMXcYX7qxt+/yAGO7ewoSf1GL?=
 =?iso-8859-1?Q?Bl3QGMq0IiDrzOUhlcmlEJxk+cDyhXcnjVbbrpgsq+SkOB2NWXR/jFZPvO?=
 =?iso-8859-1?Q?X69LU1ZUuNSUiCp1GNR/bklpzsl/wbddL50YEapAwNadh9B/jcngLxiINz?=
 =?iso-8859-1?Q?j5ugVIPXtuH+Ikx7k3ClpDVxogn1tnrFTdVnwIHUDGSpjmh7FvDn2XI8/1?=
 =?iso-8859-1?Q?AVWGk/ah0Dnnv3kH+3rH5apYaclGBoQ6Rtes1jMgfzlv5fCOUhVhSs3/qP?=
 =?iso-8859-1?Q?/Tpf1HypIf3brLQmIhReUoImfaRy0hOEvrFh9BXJA9LIgQ/Q92KZVG2Mmq?=
 =?iso-8859-1?Q?Y/GnRSJH9QsNw2zpWgQw8eQCdiLt2NtZ+8YQRXCEyZ7aM2Jyx/YAU4lR5k?=
 =?iso-8859-1?Q?WqJxAxG6+YobKKYafoy1bqOe88+t5NxStG4up/y1CeHElvOelUUu6ybCM+?=
 =?iso-8859-1?Q?RCHkwdZC725jG9wn17/cCh6VVe+9XxMbbeiT4K1xu8vdbdkiXZAXUNy+JO?=
 =?iso-8859-1?Q?35ab5Q4TMm8ZuEqCYOOXy9l+0XmcaYKMv2BkrPbRGQzwsIaf2MOB0zQWAK?=
 =?iso-8859-1?Q?iTF8KkoDMaFvlF7phf6eD8PI1QFdQNZPNO5fRk2WknuFnzpe7NoZzTvO4/?=
 =?iso-8859-1?Q?Qqk+dlh6gPjGzFmzNxzpI6EIt2ONXue7dvIrzaJsHrzwjUYkwNYr0iLzng?=
 =?iso-8859-1?Q?zoIHPsnNf5PdomWtHdQffeaYXCBZ/nr4/I17sowJicmyeO1dwmivRtDMlW?=
 =?iso-8859-1?Q?pxBKNsWshQ=3D=3D?=
X-Exchange-RoutingPolicyChecked: Bnp0M7P6Hu9lz0mvsc+38QhQD8OlUBa0zo1REEd5UNfvj8oyRkFZUKiXawC6lVOV01u4dalhas8FXsE2oD+6nhZAftLpPaqztXb5+WnOKej7YWgYXKkxC64/5FvePjMOCJZoQGnQskpuvShn64WiZmkCIPDqjnjlsOPglK2efxWq6VM3jh+58qeCjuoBejKWIPvj0+9eyfUi6HSCsUp4+TfV6kTi6aTZ8NEgPjG/b0wbn1MxOqxDgZr8x/7RCJBHCoSGyEVMW2CM45270zK+1KKPaLwssBWB9QlUGAD+purYJGzA5sbd2N6M12RehNyZSzQOycKKTUSZOb88OW1bMg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3965b03a-0e43-4e92-7932-08df517c384c
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:30:07.4607 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qCyyBqTfK4SFjTewUgZToxZ+yUErpItvhi8oatlMuVlqBUSG1RMLr4+LJ0oFXYLFycyepygIGNzEjJTxJWzq2w==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6352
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

On Thu, Dec 03, 2026 at 09:06:46PM +0100, Piotr Piórkowski wrote:
> Piórkowski, Piotr <piotr.piorkowski@intel.com> wrote on czw [2026-gru-03 19:14:04 +0100]:
> > From: Piotr Piórkowski <piotr.piorkowski@intel.com>
> > 
> > Multi-queue can be disabled via configfs. On an SR-IOV PF this also
> > disables it in the GuC, which is shared with the VFs. Each VF has its
> > own configfs setting and may still expect multi-queue to be available.
> > The PF also has to prepare the VF resources needed by multi-queue, like
> > the GGTT layout required by Wa_14028597154, and it skips that when
> > multi-queue is disabled on the PF.
> > 
> > Fail the probe if multi-queue is disabled on a PF that supports it and
> > tell the user to disable SR-IOV (sriov/max_vfs=0) first. Disabling
> > multi-queue on native and on a VF works as before.
> 
> This patch, as it is, is garbage - but it seems there's a way for VF to realize
> that MQ is disabled - I'll implement it in correct way

Sounds good. Just make sure the VF knows MQ is off before
xe_ggtt_init_early(), since 5/5 checks it there.

And if the VF can't apply the WA (like on an older PF), let it just
turn off its own MQ instead of failing the probe.

> 
> Thanks
> Piotr
> > 
> > Cc: Matt Atwood <matthew.s.atwood@intel.com>
> > Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> > Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
> > Cc: Varun Gupta <varun.gupta@intel.com>
> > Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
> > ---
> >  drivers/gpu/drm/xe/xe_configfs.c | 6 ++++++
> >  drivers/gpu/drm/xe/xe_pci.c      | 6 ++++++
> >  2 files changed, 12 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
> > index 3a05e1cd9dda..9ad07ee4f58e 100644
> > --- a/drivers/gpu/drm/xe/xe_configfs.c
> > +++ b/drivers/gpu/drm/xe/xe_configfs.c
> > @@ -139,6 +139,12 @@
> >   *
> >   *	# echo 0 > /sys/kernel/config/xe/0000:03:00.0/enable_multi_queue
> >   *
> > + * Multi-queue can't be disabled on an SR-IOV PF, because the GuC is shared with
> > + * the VFs and each VF decides on its own whether it uses multi-queue. Setting 0
> > + * on a PF makes the probe fail. To disable multi-queue on such a device,
> > + * disable SR-IOV first, e.g. with ``sriov/max_vfs`` set to 0, so the device
> > + * runs as native.
> > + *
> >   * This attribute can only be set before binding to the device.
> >   *
> >   * PSMI
> > diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> > index 0c6bc82d917b..1a457b3f8d25 100644
> > --- a/drivers/gpu/drm/xe/xe_pci.c
> > +++ b/drivers/gpu/drm/xe/xe_pci.c
> > @@ -931,6 +931,12 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
> >  		!(GRAPHICS_VERx100(xe) == 3510 && xe->info.step.graphics < STEP_B0);
> >  	gt->info.multi_queue_engine_class_mask = graphics_desc->multi_queue_engine_class_mask;
> >  	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(xe->drm.dev))) {
> > +		/* GuC is shared with VFs and PF must prepare their multi-queue resources */
> > +		if (IS_SRIOV_PF(xe) && gt->info.multi_queue_engine_class_mask) {
> > +			xe_gt_err(gt, "Can't disable multi-queue in SR-IOV PF mode, disable SR-IOV first (sriov/max_vfs=0)!\n");
> > +			return ERR_PTR(-ENODEV);
> > +		}
> > +
> >  		xe_gt_info(gt, "Multi-queue disabled via configfs\n");
> >  		gt->info.multi_queue_engine_class_mask = 0;
> >  	}
> > -- 
> > 2.34.1
> > 
> 
> -- 
