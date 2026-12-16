Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 492A9606A321
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 14:21:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MaFl15AP
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1450911297E;
	Wed, 16 Dec 2026 14:21:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 26E3D11297E
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 14:21:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797430862; x=1828966862;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=J3BU4EnoQCaZg/+75Q/51uT+3MDQhLXEbWyLVoPY8e0=;
 b=MaFl15APLXeUYMk3d65gxFSusO1B/AEDVsJG9yXDWWgcxsl/w7Uty5+6
 hFqg6quavo8uGD+HNvShC7/EAb9ohyjc2HINqmzEtsnpGAInVgT89WJTM
 FGIxUCi4Tq4E3gMWxIt9zsBK8e20WaUqJ+jkzjL9bJWaxQgE4e8Yllipc
 EbEzjM6qVrly7jSF0nzUyMa0krCrHVdjljVxFsN44YvQ6F5v7WeBPQGAu
 LmWjuDNcf4nOgHakJI4ot+vxjKQD/0f8qlJbSc4zJYD+veT61Y+R6Kg5a
 d94ZJwyYgaNJgHcgPDs7Z0onmmVl5PcRoxkIbEtaZVkRH5U9MS2vwg7am A==;
X-CSE-ConnectionGUID: EM+tshUDTl+YKa9ElHU/rA==
X-CSE-MsgGUID: NPiYJx1jSDef66poyIwTTQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6380306"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6380306"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:21:02 -0800
X-CSE-ConnectionGUID: q18DqQ5qTvmuFoUENpo8kg==
X-CSE-MsgGUID: 23QtuPz4RSaLpkVHfD57Vg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17521414"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 06:21:02 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:21:01 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 06:21:01 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.32) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 06:21:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=on5bk3sZLEjGS5AlIMKYcrbjvscEkaY5APWQt+siwjDmhufyrNqVRTPyDik915PMRXDjaZTswqSjBjncUCqp+SY6p5nkZhirWINZt0wYg/JMubPLZ8isFYpZc1gv04Dq/O9pdZyv+JERSvzBhQqfpIDgFoXHZmjehhRWKlA3skow+qw8a9q1oNlA4ss06AFY9efKNNpXji9DcsVQLnxF/26hNlRPD/GiokvdAJTjPlygaTMtJnnv8QSbfk2THcQ/sF8/QfKK/AzJ4EKx3RwOttCk0LgQrN852RCFS+Gj4wrIZq4dWim/XMjytZKYI9MSVWa7fLYfTkI3L2yxMmmsgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=J3BU4EnoQCaZg/+75Q/51uT+3MDQhLXEbWyLVoPY8e0=;
 b=EzM2ef+186D9+WjqUUCMuuiVSSBWopLZ1L1N60+Q4XR0S6yK95SkFPOTkFlYrm1AFnuWSh6bfVngIJ/xs6Rdym+y3iGI6yK+EZ4+xhq2LmvisLsGNvgI8FJ4aaKwN9SU+u+fp8Ut7x3Oh4fkoV3w53LfPMoiMbY0z/vOnuvytRA2Ym54XFw8asa0yYU0cqCwmyYrDaK9AHKf98aS1Cqa8oXJ3tgfsk9Jj7qCp9swrulZ1dlMcGLw9ejJ5Bw8Yw7doJ1VmODGk0lHPGW+G5EMfT0h/yevkJD5bnI6ZbiyQmBIKDn8d87z4BKjfvxeccD/GPBArNCfAJUhbBJQb14KNg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB7529.namprd11.prod.outlook.com (2603:10b6:8:141::20) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.15; Wed, 16 Dec 2026 14:20:57 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 14:20:56 +0000
Date: Wed, 16 Dec 2026 09:20:53 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Matthew Brost <matthew.brost@intel.com>
CC: Ryan Neph <ryanneph@google.com>, <intel-xe@lists.freedesktop.org>, Thomas
 =?iso-8859-1?Q?Hellstr=F6m?= <thomas.hellstrom@linux.intel.com>,
 Zhanjun Dong
 <zhanjun.dong@intel.com>, John Harrison <John.C.Harrison@intel.com>, "Julia
 Filipchuk" <julia.filipchuk@intel.com>, Ashutosh Dixit
 <ashutosh.dixit@intel.com>, <fnu.vishwanatha@intel.com>
Subject: Re: [PATCH 3/3] drm/xe/guc: Reduce GuC log snapshot chunk size to 16
 KiB
Message-ID: <ayKeRYwvN-68gv2C@intel.com>
References: <20261215-guc_log_chunk_size-v1-0-5e9ee67f0db0@google.com>
 <20261215-guc_log_chunk_size-v1-3-5e9ee67f0db0@google.com>
 <ayIo/z3epJ6L8nhY@gsse-cloud1.jf.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <ayIo/z3epJ6L8nhY@gsse-cloud1.jf.intel.com>
X-ClientProxiedBy: BYAPR07CA0075.namprd07.prod.outlook.com
 (2603:10b6:a03:60::49) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|DS0PR11MB7529:EE_
X-MS-Office365-Filtering-Correlation-Id: 470983fc-8c12-4b9b-acb5-08df5b7fccc7
X-LD-Processed: 46c98d88-e344-4ed4-8496-4ed7712e255d,ExtAddr
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|22082099003|18002099003|10067099003|261022115727099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|261021123027099003|261102123227099003|261009223027099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: cWuxmwG8d5uIbhNpgRD+ZCxnnMCHRE/TneAuYcgUAcmrTrXlr+zWF+K8Cy53MmNlTxrf33egxGJJtZWhHjvBSJKKIO9Eb/8BzqS0hYS/zbVk/pdtTWUKz7jzT6KdUUaHmit9Sz4BqC5TFRjW1mXam0PmWiZhR8LQV+aG+emwirQd9yU2hH+DSrNiinqe2kbTKS770qb2YeHpeaDF9WlzLf73MNjKNHzSAatsRyhWoLvgTrlgpV8Q26HL7fEZcrY/IkPO0SQFmxG5U35baNdBIsdtJgwhDon+9jYAPvy2/6mGHJcWWKYmG2xCWCUjdFxpTm6Iu7V4vA80Jbad2C6yuZ56WzAl2cmPNWIKasY2/+2wWpBLVwmAQtHn1SN6Aq9pNo6BjossTj5GC1/0R8RRkZ+Tj6g+AJ9X+uOPl4OOjc6eqQ/+MnDw6hyJMhQap00DkqbBiu+n29YCK27cmM4/vDIENmGLmcTa4fvbtkVilvO865jsPexKfCYn6lsxw+82ryc1/taifeSKpqigTqeAGpUFZ2BUkQOZwL5FefVM1C/otIYKm2puNN0juxcq6itUchlAmA4Qb400mIa4JBzMyz/IAO8vm0acsfne8jU1neo5nixswtLBeXookQDvhABWvdsPlAzv3CBcgcq2vZ5S29GoJbsVKeOP+drMHbfWgTI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(261022115727099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?V83hFIT0+gBLxWlBmgy7B7GKneMJB48lFH1/5U1BM2q7mebswTZsTnsgQjBy?=
 =?us-ascii?Q?W0LH+nnHNywnLremKEU/90GqQL6qfJBNJxHBeQGTS+Hfb11jxo3wqi056WLI?=
 =?us-ascii?Q?mtF6R5Xc17TUd9MdWHyN7z2lQQSdwbcwCqpCPXLJB7SYa2WitjoPo9GjyrNa?=
 =?us-ascii?Q?q2cy0744mKcWhHYS9VXYGgN5WA3Xl0mTWIajLowmjcHIaoDeA8ylkbA3B9J9?=
 =?us-ascii?Q?4uD9HWNsG7/2gcOk3xk0IScx5wfmt3Ezqv6j+HDgs1dBtrs+rW2Fca4WKP7c?=
 =?us-ascii?Q?cpFaMyXxl6+3hHpxIyRYRj5Rn4gj5utOI44uQ+aY4VRqQAohDFLvxxVk6WEK?=
 =?us-ascii?Q?XG7zJW5G2VdnLszk9nOQbts5x/DMXmjPNUIeasV4yXCpb3UPP6fwHqLCliO2?=
 =?us-ascii?Q?QxSDmehGDHflXcnSDaS2V6n6JB86Fnmr9qV+ZgowtuKmDMMs2zrQv4U4nMzi?=
 =?us-ascii?Q?jFfpCDixiwn8MtOPI0C0FPjtntQlVaf7Tt+sOe3ut6H8XXY9AA3gAzG6o/3z?=
 =?us-ascii?Q?mMH5UMu0eQnJndjt2dl4D9RVkxITf3kYyPTFi2mzYaFEqPEudGG3lVa/+UeZ?=
 =?us-ascii?Q?0dzBSnThbHu31Zzw2q71BCyY9c12Owf3n1Xpc1yv9b7nfNVl9kebOPtm9gTq?=
 =?us-ascii?Q?cIsYEP/Tq+cAd0XayLs3vRoPa4BkBwcarcftKBVo+pfc82rKfCQv4943AoVm?=
 =?us-ascii?Q?4RdTvGeN+qhRLJhDfwquxznyxeqZTimoYDp+ppf8vbjcZixJN/9oQIbQEV7x?=
 =?us-ascii?Q?DrkiMl7RNWyjGfR3XsY9akuXvhvE+ENv1U5w5N30IBhIVDxKS4l9jEzAhKBX?=
 =?us-ascii?Q?NFI5TGEaL3vwi+AgoQSMRX4XGALhECqqVA9hkbUba+X8pbjVxXrhsPUmoOcT?=
 =?us-ascii?Q?HZOg90eywh6p7m7pWGsisDWq/nag5LUnidKR0QGXeWzIbv6aOKwSYt1+iRDQ?=
 =?us-ascii?Q?v16A0DXzw41TjOMBdB4+dyiI3Uly46pfOOLE3ls7abtyiMZhfQhQvrvX69nN?=
 =?us-ascii?Q?WQu81aZs8xpfs3s4z5wLYMlk2TK1NhamOdG7iTOyBrmaDHQBCKIKWBcEzDIP?=
 =?us-ascii?Q?Xe/zKGTGIvj25wBRJKCyn2gwkY22N05BjeoVL9wgxgJwr6vwPJiIlEnS/WqD?=
 =?us-ascii?Q?0MZDq+N9YCuO/V35zA9F3r48nz3XK+87QV0AWbrwBRI9gfJhCVMVLGdk+QlZ?=
 =?us-ascii?Q?bVN4Ym8KqC4jRejDPxwEPV8RaR8UR3bxTaXgPuRadeCttSIhcJ0v/USIMuHq?=
 =?us-ascii?Q?byI/xU8Hb9M+Anf/MiVwubYOfXlLt4cik1bY2ghmUBikJGdRPd7bcWhEkGQF?=
 =?us-ascii?Q?KGRocqRLd5TPzGZLItYigZedVUqWeweUl1jQKgCxaM6xP39Avp7Eu4xIRL2J?=
 =?us-ascii?Q?3k07LRehgerhVg6Zq+MT4xrh67VM+r4TS2pqeSnz27UPIi6Z8QPYj9TlzHqU?=
 =?us-ascii?Q?RuL/zEG+JeNV3aLj6YTNhZjmvXSlZMDsIPHbW09hXI4hY+jumyIEkxAfkEod?=
 =?us-ascii?Q?XuEV5W1Ga1ajFQYh3Heilk4xmu2AA37YIF0XlHf5qBHPJp6fA85+wduUFJZs?=
 =?us-ascii?Q?zrOgAsaleMHxEC/IrfzNQZxsQxWtJwZkIcnNcAqtfdYEUBa0F63nRfFmDF1F?=
 =?us-ascii?Q?PK0nhurpl9FbYuB/Cei8hRaFHEC6V/DB5Midc/pn0z6bqZyVXCXOaQnA+Rak?=
 =?us-ascii?Q?VXwup/9OpXkm3IOF8XPiGEos233sfLfOjT+SpqaiQV0wPCBWJnrJ8hxj7gkd?=
 =?us-ascii?Q?dd2Gjz3Afw=3D=3D?=
X-Exchange-RoutingPolicyChecked: AhoMkLHvOPMTZHY3+RyBa6rD6+qrgHr9h4UHqSro8SO3ndlQqf76kszMixMXhvvUmmoYCeVCtT/LKCzipKGnxQnOVZfIl7YE/+KKIJpAJgRtYLnW1aM0ocW+1yfDizZQ/Q0qkVL73A+C5GbGn/KpfYcAE/ZwDEE2Gx41nsa6xgpZQaYhEu3TvbUEnj2MadwpuRCU/mX7kcYNTqnvxncNwoPBIZTni5oWqOmvhBpTPkC7Xns4yOHUIZGYVm2O6tXcK6QAxg175elm6uXInelEtkLkxZt59YWioEzwFzU6tbyp/bFpyxjtKgBpWWdJYuSgG32RLbAMXuVBXmEy/JdUHw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 470983fc-8c12-4b9b-acb5-08df5b7fccc7
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 14:20:56.7576 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: FpAbaojgmlQ79Ul8O84YG2kqh3cHd40AzXONRUw19bMYKQQyLohnian7vLGRGcWiL/Gaclo7mOuJqkeeNOvFRw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7529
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Tue, Dec 15, 2026 at 10:00:31PM -0800, Matthew Brost wrote:
> On Tue, Dec 15, 2026 at 06:56:12PM -0800, Ryan Neph wrote:
> > xe_guc_log_snapshot_alloc() allocates GuC log snapshot buffers in
> > GUC_LOG_CHUNK_SIZE (SZ_2M) chunks. During GPU hang devcoredump capture,
> > this runs in atomic context (GFP_ATOMIC), where order-9 (2 MiB)
> > contiguous allocations frequently fail under memory fragmentation
> > because direct reclaim and compaction cannot run, resulting in lost GuC
> > logs in devcoredumps.
> > 
> > Reduce GUC_LOG_CHUNK_SIZE to SZ_16K, keeping each chunk buffer and the
> > snapshot->copy pointer array below PAGE_ALLOC_COSTLY_ORDER (order-3).
> > 
> > Add compile-time assertions ensuring GUC_LOG_CHUNK_SIZE remains large
> > enough for the 4 KiB GuC log state header read from snapshot->copy[0]
> > and stays below PAGE_ALLOC_COSTLY_ORDER. Also pass __GFP_RETRY_MAYFAIL
> > for non-atomic GFP_KERNEL snapshot allocations so diagnostic log
> > capture avoids invoking the OOM killer under severe memory pressure.
> > 
> > Fixes: d8ce1a977226 ("drm/xe/guc: Use a two stage dump for GuC logs and add more info")
> > Assisted-by: Gemini
> > Signed-off-by: Ryan Neph <ryanneph@google.com>
> 
> Reviewed-by: Mattthew Brost <matthew.brost@inte.com>

I did a s/inte.com/intel.com and removed all the Assisted-by tags
and merged this series.

Thank you all

> 
> > ---
> >  drivers/gpu/drm/xe/xe_guc_log.c | 17 ++++++++++++-----
> >  1 file changed, 12 insertions(+), 5 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> > index 78d291ff2cbc..550b16f7cfa2 100644
> > --- a/drivers/gpu/drm/xe/xe_guc_log.c
> > +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> > @@ -10,6 +10,7 @@
> >  #include <linux/zstd.h>
> >  #endif
> >  
> > +#include <linux/mmzone.h>
> >  #include <linux/string.h>
> >  #include <linux/utsname.h>
> >  #include <drm/drm_managed.h>
> > @@ -26,8 +27,6 @@
> >  #include "xe_mmio.h"
> >  #include "xe_module.h"
> >  
> > -#define GUC_LOG_CHUNK_SIZE			SZ_2M
> > -
> >  /* Magic keys define */
> >  #define GUC_LFD_DRIVER_KEY_STREAMING		0x8086AAAA474C5346
> >  #define GUC_LFD_LOG_BUFFER_MARKER_2		0xDEADFEED
> > @@ -46,6 +45,13 @@
> >  #define GUC_LOG_BUFFER_STATE_HEADER_LENGTH	4096
> >  #define GUC_LOG_BUFFER_INIT_CONFIG		3
> >  
> > +/* Keep under PAGE_ALLOC_COSTLY_ORDER to improve reliability of guc log capture
> > + * under memory fragmentation and near-OOM.
> > + */
> > +#define GUC_LOG_CHUNK_SIZE			SZ_16K
> > +static_assert(GUC_LOG_CHUNK_SIZE >= GUC_LOG_BUFFER_STATE_HEADER_LENGTH);
> > +static_assert(GUC_LOG_CHUNK_SIZE < (PAGE_SIZE << PAGE_ALLOC_COSTLY_ORDER));
> > +
> >  struct guc_log_buffer_entry_list {
> >  	u32 offset;
> >  	u32 rd_ptr;
> > @@ -117,11 +123,12 @@ log_to_xe(struct xe_guc_log *log)
> >  
> >  static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *log, bool atomic)
> >  {
> > +	gfp_t gfp = atomic ? GFP_ATOMIC : (GFP_KERNEL | __GFP_RETRY_MAYFAIL);
> >  	struct xe_guc_log_snapshot *snapshot;
> >  	size_t remain;
> >  	int i;
> >  
> > -	snapshot = kzalloc_obj(*snapshot, atomic ? GFP_ATOMIC : GFP_KERNEL);
> > +	snapshot = kzalloc_obj(*snapshot, gfp);
> >  	if (!snapshot)
> >  		return NULL;
> >  
> > @@ -134,7 +141,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
> >  	snapshot->num_chunks = DIV_ROUND_UP(snapshot->size, GUC_LOG_CHUNK_SIZE);
> >  
> >  	snapshot->copy = kzalloc_objs(*snapshot->copy, snapshot->num_chunks,
> > -				      atomic ? GFP_ATOMIC : GFP_KERNEL);
> > +				      gfp);
> >  	if (!snapshot->copy)
> >  		goto fail_snap;
> >  
> > @@ -142,7 +149,7 @@ static struct xe_guc_log_snapshot *xe_guc_log_snapshot_alloc(struct xe_guc_log *
> >  	for (i = 0; i < snapshot->num_chunks; i++) {
> >  		size_t size = min(GUC_LOG_CHUNK_SIZE, remain);
> >  
> > -		snapshot->copy[i] = kmalloc(size, atomic ? GFP_ATOMIC : GFP_KERNEL);
> > +		snapshot->copy[i] = kmalloc(size, gfp);
> >  		if (!snapshot->copy[i])
> >  			goto fail_copy;
> >  		remain -= size;
> > 
> > -- 
> > 2.98.0.rc1.278.g4ba0cf19fe-goog
> > 
