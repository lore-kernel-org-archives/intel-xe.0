Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E791606A32A
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 16:50:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T2v2yv96
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 427F710F288;
	Mon, 30 Nov 2026 16:50:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D1F5010F288
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 16:50:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796057412; x=1827593412;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=GmZrIKtum/mKcRN8smxufyyP0cOlzoZp/34r/JaPPHY=;
 b=T2v2yv96UOlN4Kah5iQ8mHAafuGUbDnO2tyfEEjvzvI+C2A/Ic0N5N13
 Fs6Ei+3bkEaCDpnTJruXPQP/t+cs5dfocq/OYFL75b28gKSybDAOeI3+q
 KksSgFg6L6fr4TIyYGtTI2OycOsu+xAgku6AvCZZDfiVUDpJBPCSodUMC
 Z6hrgEw83Fp/g8oG89hoPjK/A1aqaeNpUa1HKGR8IprOK2FTtgRuqvA+W
 diYjGxNRmUH2TeY1JyMe2/ldp9E0rVDtLZZnAFeKEa4oS3bufKVrPwGIl
 x/cKUvueTYoMbmxMz5L9r04Ofq0VTa1t9lE2CRtVmO4TtVH5eP2euJfs8 g==;
X-CSE-ConnectionGUID: 3qrFkFvdQ52809RFSpy+hg==
X-CSE-MsgGUID: a6DwK+/uSuehNaulJzAk2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4832274"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4832274"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:48:52 -0800
X-CSE-ConnectionGUID: HkAjLjH1SriaceITu+U4EQ==
X-CSE-MsgGUID: 7G8aF2t5S/uPzNwKl1Tx4g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13397778"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:48:51 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:48:50 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:48:50 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.39) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:48:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Ix43mJ7qEj2npr6NGJ1guAdQa6OdzEY8bGEY/J4iY/z13euqa0C8ds0GJr1FTSmzjs4350TF7z/UDQFsuBS/k9ubUHhvwfEURFR2jOk6uHGyxzVmYrALn00NlQLxNR2L+Fm0T8xbdx0tTwrGQLixcCmk/V4LHdy4uFFE9BhDBK1Pe3dcWkj3ZL2vgRSkGq9mrzxqNwINS+0k8lqDFdUtIS1rFcWrW+lNWTC9cNBVzyocPq6hpfzOHFYnYGA4hN2HQEpLBKpUiInjFhkK0mfnpcgDKKWnzPl2Nf+Ns7ifM2ro3iBMEKfGR2BNug/OFqXmBgFeVSKZ0KcwLZuQdPJGng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GmZrIKtum/mKcRN8smxufyyP0cOlzoZp/34r/JaPPHY=;
 b=U0U9miVJDvp2GbI6aBBQ60KfunTK4GADItRg9nsMVAJhL+aOGzhnoRMW8Q9GlncVrM1fuZMfk3B3YCuDgOj7AwNjPltGZFKCXG/BHCWXEPqf/99icvu2Qv0A6ug+V9sO3HcfZly0/9aXh+dyI2zH9UVGkxaCUXERFuMAKn6LEfardtKTREDwjhj4VR86yDwQA2AjB+lX3Vux4FXzaKWh081X2MFm5sSHWQLot2c1LLOuoGXsjpOoNG4fktc9cq6GAEbeWAeHTtd3zVXVdACBP47BvzJHShTE9iV1OV4KMEN8b1iaGhfPwZKM69zrxhsoi71v7p9JSwnUj5Xl9HSqvQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by DS4PPFDB7809488.namprd11.prod.outlook.com (2603:10b6:f:fc02::56) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 16:47:44 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:47:44 +0000
Date: Mon, 30 Nov 2026 08:47:41 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Raag Jadav <raag.jadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>
Subject: Re: =?utf-8?B?4pyXIFhlLkNJLkZVTEw=?= =?utf-8?Q?=3A?= failure for
 drm/xe: Unplug the drm device on probe failure
Message-ID: <20261130164741.GJ6134@mdroper-desk1>
References: <20261126100446.2167521-1-raag.jadav@intel.com>
 <179572317101.95280.8470383270171540310@9ac1b63fe3ea>
 <aw1sbA2RttB2Lmhw@black.igk.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <aw1sbA2RttB2Lmhw@black.igk.intel.com>
X-ClientProxiedBy: BY1P220CA0039.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:59e::7) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|DS4PPFDB7809488:EE_
X-MS-Office365-Filtering-Correlation-Id: f387ac5c-beb7-44b9-5c71-08df4f01a79e
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|260925021311599003|260925022911599003|260925021911599003|261028144727099003|261026135527099003|261026140227099003|261026130827099003|261026121527099003|261021135927099003|261021130227099003|261022115727099003|261021133027099003|261022075727099003|261102123227099003|261022105027099003|261022113327099003|261021121427099003|261021123027099003|261009220027099003|261009223327099003|261009221227099003|261009223027099003|261009221727099003|18002099003|22082099003|5023799004|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: KkRDjB34HUMPqdkYCJke38Yg1TonukmDcArBAWmBLO5ZTQvcZ/DCap4/OWPQJ11M+N0TqSMn0cf7WxEjL/CdBcAoe+0JCf/uupIsaIdzQpwp8XrkkZ1Zv9kEN1g22p4YMlapm7Tb5Ngi4RHIzJEsM/EFnswNCTFxqRIEUV6gcz6OTuJrdl1aV4YUkF+SzHzzhHJAIzwZMpVwocWJmkdQFzCP4Q+R4DK1TduTl0zKM0WlPJ4KjtR9Y2335nIXSObqMg6iYXYGD6rZkXoYGmXNQpM1Z6MDwZLZu603g7T08HjdD6vZkpUgVI7gf6katnHpMZuw6/86bOhgfNOaP/fqNvYkKXUIyZhcrotEDogmuHDKUvjKoUBAlfNfyEPyxufr2KHbd/QWzWAe+QKCizYyGxtlBT0qKekz75xa/MZhXfFEjtpx+BTkpHa13xQpg9AUTp6pZZB8RMmMeR5oYbrPT1+2HrOX/a2XHo0eN7GeOc5UjFV1DRyWLbS3O1/Mzu65tXLcA5dNlSiNLZ/gx5xgM1lcTUcrgLP+KL5UAEVVv6OwOQaHTynpOWdEFD9UzEHZk/RIYB/ht0woqcH88K6ob3/Os+UIJt2H8ZRNqq52GV8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(260925021311599003)(260925022911599003)(260925021911599003)(261028144727099003)(261026135527099003)(261026140227099003)(261026130827099003)(261026121527099003)(261021135927099003)(261021130227099003)(261022115727099003)(261021133027099003)(261022075727099003)(261102123227099003)(261022105027099003)(261022113327099003)(261021121427099003)(261021123027099003)(261009220027099003)(261009223327099003)(261009221227099003)(261009223027099003)(261009221727099003)(18002099003)(22082099003)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?8gZ7wfpZVH+EtmyQt6vqN3LTQqP9cOu9v+PHe9NRNmLGt1hmTnMKV3pexIH6?=
 =?us-ascii?Q?HR/m2a9559gl+bhN3YU9MNZ58lB4ziM11E9xAl8Wvk+TbYGGdHz14LlYOOFf?=
 =?us-ascii?Q?qluYUBDLq7ESiI0wFpdfzkcsBJQSTwi7FAqG67i7wY61/wG6mTN7/QBSayPQ?=
 =?us-ascii?Q?GAdwLHcop5vX5gzKWNlEDtcZ/ZuHutVqOlXT6V8+ajTvv0J4FrgDy5XS4FwZ?=
 =?us-ascii?Q?kRaY2o4m8j2spR/07WEWO8e4wt0aE3G6V+PlqeRQ4mZ9Ce5qyBYeSWCu/uhU?=
 =?us-ascii?Q?m8qkpi4alot6RP4ez0rMpXlFYPkswA7spUE3eU/OwBTi/IEpQTcrpFgt4MHp?=
 =?us-ascii?Q?KXHtW3ifJj+1FMyuy9TutpCg53IWgRMZX7vp9KQlEBkAq8km4OjHt//U1rCM?=
 =?us-ascii?Q?Qr46KUVkfTNAmZHuKFRECRCyqU76CdE8gFQ9VKsA9MIkpMkQsjd32keZ8FN5?=
 =?us-ascii?Q?TtJRhQHt8AutUs7fJ7/+njqR1VyqIe+x7ThVmRHN8MpVquAD8q2rHNH5xpfA?=
 =?us-ascii?Q?2hrrWtXRg6cxnOHpF7ltR70rJ15bt5gchajX5Xf1DPJWzgLIRYtbMSeFuON5?=
 =?us-ascii?Q?owqmVP26t2pXf/iogixPER3Nch759ghaVNdNppSbuJ6zM9bDE39S7Zab1RbP?=
 =?us-ascii?Q?z27P2iG8MtEBfLAF6/PBqqCRkQYKXSYhbE4aH6uZta1ZBp61EocvvvVqUHgf?=
 =?us-ascii?Q?vgcojmbDdw9K1iIaVeSfsQRDQLDxlnCLln8jiDggjVRD0I+iDEFn/Yc4ZNY2?=
 =?us-ascii?Q?O2xjbXalud6iM3QetLfGVycuWomCush1sW1JM6OHZCgqvZrDTwzQWu+PSpcR?=
 =?us-ascii?Q?LP1sycGsFBh524JlY5a5DVJFuLkDwtgiTb3Hu5NL2jmLwiTYU+IGovQ4+yIS?=
 =?us-ascii?Q?nUrGvK/K69J+yEI81eQnzhZmjR3OO6N+f3QjkjWpEm8C/IwVh9D8z8w/DZ0L?=
 =?us-ascii?Q?ueW30PYyXr7gVGHUm/VLSTO7jNNmuQm3RjoMwxbFGe//eSjhXQjtPjWAf7XS?=
 =?us-ascii?Q?hR7lw3MtARWGWwxfACBQ8sgY73I8Zt7TAgk2DdCTGowIA1+j10xTI+vNi9CN?=
 =?us-ascii?Q?nz4Ptf3QuoGk7rsO1rm33ymZFVM8qdT/W8B81p/nxgzB6AmSIBuc1xA/Vi4g?=
 =?us-ascii?Q?kmFhDionX+s2Le1XZKVHyKcII1UEfp5L4EVPbToUPWno9JnRIdSH20YPfDGk?=
 =?us-ascii?Q?m08NPqa46kPU5nKGWFnWicVijl70aStSdeuNcIcuA/kfgiXeML23A0qeV3Nh?=
 =?us-ascii?Q?+NrFCUdc288hixT9oMo4J5gWLlU+xtwKRxxvRzXs30JQe+QOiRCjoaKgOZfe?=
 =?us-ascii?Q?P0QCxfXAj2jFXO/MBoeAf8ESqIhnqEv7PReOI5JuPzjS/uVg8OM0SUSn9vlq?=
 =?us-ascii?Q?GCu1Tv5qHy0LQUr40pVfqi+i2eC8XHcOUrv+h0FIhXzBntG9kKlRmIJYrvUQ?=
 =?us-ascii?Q?+/fdejgn6dD2j5Ekyhw9i9CkVHiyKEi6zXxIxwNco40JFuy/Xtcb0UtGNZAw?=
 =?us-ascii?Q?ls4d5I8XAZFIJpDZ0xu3DNp25SvONYtfIJKd2D7qstPsV5vebqDmwUwFSb6E?=
 =?us-ascii?Q?FQAWPuojw5bpMzGXOx1vjjSxo4z0LC9VTDzhPPP310lXZS1xKzz9dIXyf7m5?=
 =?us-ascii?Q?HPK2A3OeulW6uXN90ypYyltb47RGPRnhD8dBLMCEYZNZucuyQBpCjZw7I3fu?=
 =?us-ascii?Q?qNMW/Dxz8d5AnzDG5/GUKHn9ilR04hny6ecFx/thYcAqhZFKelPoSeH40i1S?=
 =?us-ascii?Q?nK7BjgdnkS3bRA/QqFxJ7a0uj9s3dVo=3D?=
X-Exchange-RoutingPolicyChecked: GZstC1H0d44G4vj6qMHzMoZLshMn/x3oikPIEbB3bJNBkQ0SQda1/IvMXrGMlyRF2BF1Ib6JTuKZnFQBxFUc0nSP6E6jYK1gPDA3mACOzbZUIrrlgTefOxSKugjTNMFu64DRnn4E2R9v9MtxK/wtnR8Of8wlE1Yb2spDDQ3LvjWScAVnucEaxqjXZNaYVz4tjeYqy/msg8JlXtwzV8DTKRanNNUJLc144hc3V79S5FBkUtye9hL4KfgJWQlo91TK/zdjGaorFw2GWDcLgSDUOeLQWwgrCyTjH6a6JZLHkXfT86H2vsV0SQPMM67DXMNPhZiuZoonhjYGgOuSnXPUfg==
X-MS-Exchange-CrossTenant-Network-Message-Id: f387ac5c-beb7-44b9-5c71-08df4f01a79e
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:47:43.9964 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: PKF2P+8EyEZjaR6qhxQDRwZNd7Vz/HrqCTXj+OjWqFfkuXdcOosVgWBiAeHxh93/VdYn3fu/ezDA8tb+5w1yMbHWF9v5wYP13DzaFcR5ObE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFDB7809488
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
X-Spam-Status: No, score=-5.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 01:30:36PM +0100, Raag Jadav wrote:
> On Thu, Nov 26, 2026 at 07:59:31PM +0000, Patchwork wrote:
> > == Series Details ==
> > 
> > Series: drm/xe: Unplug the drm device on probe failure
> > URL   : https://patchwork.freedesktop.org/series/179736/
> > State : failure
> > 
> > == Summary ==
> > 
> > CI Bug Log - changes from xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e_FULL -> xe-pw-179736v1_FULL
> > ====================================================
> > 
> > Summary
> > -------
> > 
> >   **FAILURE**
> > 
> >   Serious unknown changes coming with xe-pw-179736v1_FULL absolutely need to be
> >   verified manually.
> >   
> >   If you think the reported changes have nothing to do with the changes
> >   introduced in xe-pw-179736v1_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
> >   to document this new failure mode, which will reduce false positives in CI.
> > 
> >   
> > 
> > Participating hosts (3 -> 3)
> > ------------------------------
> > 
> >   No changes in participating hosts
> > 
> > Possible new issues
> > -------------------
> > 
> >   Here are the unknown changes that may have been introduced in xe-pw-179736v1_FULL:
> > 
> > ### IGT changes ###
> > 
> > #### Possible regressions ####
> > 
> >   * igt@xe_exec_fault_mode@invalid-va:
> >     - shard-ptl:          [PASS][1] -> [DMESG-FAIL][2]
> >    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-ptl-6/igt@xe_exec_fault_mode@invalid-va.html
> >    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-7/igt@xe_exec_fault_mode@invalid-va.html
> > 
> >   * igt@xe_exec_sip@invalidinstr-thread-enabled:
> >     - shard-ptl:          [PASS][3] -> [ABORT][4]
> >    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-ptl-6/igt@xe_exec_sip@invalidinstr-thread-enabled.html
> >    [4]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-7/igt@xe_exec_sip@invalidinstr-thread-enabled.html
> 
> Both the issues seem like runtime failures and unrelated to the patch,
> which is addressing probe time failure path.

Applied to drm-xe-next.  Thanks for the patch and review.


Matt

> 
> Raag
> 
> > New tests
> > ---------
> > 
> >   New tests have been introduced between xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e_FULL and xe-pw-179736v1_FULL:
> > 
> > ### New IGT tests (1) ###
> > 
> >   * igt@kms_content_protection@atomic-dpms@pipe-a-dp-2:
> >     - Statuses : 1 fail(s)
> >     - Exec time: [112.02] s
> > 
> >   
> > 
> > Known issues
> > ------------
> > 
> >   Here are the changes found in xe-pw-179736v1_FULL that come from known issues:
> > 
> > ### IGT changes ###
> > 
> > #### Issues hit ####
> > 
> >   * igt@kms_big_fb@linear-8bpp-rotate-270:
> >     - shard-bmg:          NOTRUN -> [SKIP][5] ([Intel XE#2327]) +2 other tests skip
> >    [5]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_big_fb@linear-8bpp-rotate-270.html
> > 
> >   * igt@kms_big_fb@y-tiled-8bpp-rotate-180:
> >     - shard-bmg:          NOTRUN -> [SKIP][6] ([Intel XE#1124]) +2 other tests skip
> >    [6]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_big_fb@y-tiled-8bpp-rotate-180.html
> > 
> >   * igt@kms_big_fb@yf-tiled-addfb-size-offset-overflow:
> >     - shard-bmg:          NOTRUN -> [SKIP][7] ([Intel XE#607] / [Intel XE#7361])
> >    [7]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_big_fb@yf-tiled-addfb-size-offset-overflow.html
> > 
> >   * igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180:
> >     - shard-ptl:          NOTRUN -> [SKIP][8] ([Intel XE#5808]) +1 other test skip
> >    [8]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180.html
> > 
> >   * igt@kms_bw@connected-linear-tiling-3-displays-target-2560x1440p:
> >     - shard-ptl:          NOTRUN -> [SKIP][9] ([Intel XE#7679])
> >    [9]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_bw@connected-linear-tiling-3-displays-target-2560x1440p.html
> > 
> >   * igt@kms_bw@linear-tiling-1-displays-target-2160x1440p:
> >     - shard-bmg:          [PASS][10] -> [SKIP][11] ([Intel XE#367])
> >    [10]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-bmg-7/igt@kms_bw@linear-tiling-1-displays-target-2160x1440p.html
> >    [11]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-1/igt@kms_bw@linear-tiling-1-displays-target-2160x1440p.html
> > 
> >   * igt@kms_ccs@bad-aux-stride-yf-tiled-ccs:
> >     - shard-bmg:          NOTRUN -> [SKIP][12] ([Intel XE#2887])
> >    [12]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_ccs@bad-aux-stride-yf-tiled-ccs.html
> > 
> >   * igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs:
> >     - shard-ptl:          NOTRUN -> [SKIP][13] ([Intel XE#5822]) +4 other tests skip
> >    [13]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_ccs@crc-primary-rotation-180-4-tiled-mtl-rc-ccs.html
> > 
> >   * igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-rc-ccs:
> >     - shard-bmg:          NOTRUN -> [SKIP][14] ([Intel XE#3432])
> >    [14]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_ccs@crc-primary-suspend-4-tiled-dg2-rc-ccs.html
> > 
> >   * igt@kms_ccs@crc-primary-suspend-4-tiled-lnl-ccs@pipe-a-dp-2:
> >     - shard-bmg:          NOTRUN -> [SKIP][15] ([Intel XE#2652]) +3 other tests skip
> >    [15]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-4/igt@kms_ccs@crc-primary-suspend-4-tiled-lnl-ccs@pipe-a-dp-2.html
> > 
> >   * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim:
> >     - shard-ptl:          NOTRUN -> [SKIP][16] ([Intel XE#8391])
> >    [16]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt601-lim.html
> > 
> >   * igt@kms_chamelium_color_pipeline@plane-lut3d-green-only:
> >     - shard-bmg:          NOTRUN -> [SKIP][17] ([Intel XE#7358]) +1 other test skip
> >    [17]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_chamelium_color_pipeline@plane-lut3d-green-only.html
> > 
> >   * igt@kms_chamelium_frames@dp-crc-single:
> >     - shard-ptl:          NOTRUN -> [SKIP][18] ([Intel XE#2252]) +1 other test skip
> >    [18]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_chamelium_frames@dp-crc-single.html
> > 
> >   * igt@kms_chamelium_frames@hdmi-aspect-ratio:
> >     - shard-bmg:          NOTRUN -> [SKIP][19] ([Intel XE#2252]) +1 other test skip
> >    [19]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_chamelium_frames@hdmi-aspect-ratio.html
> > 
> >   * igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot:
> >     - shard-ptl:          NOTRUN -> [SKIP][20] ([Intel XE#9671])
> >    [20]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot.html
> > 
> >   * igt@kms_content_protection@atomic-dpms-hdcp14@pipe-a-dp-1:
> >     - shard-bmg:          NOTRUN -> [FAIL][21] ([Intel XE#3304])
> >    [21]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-7/igt@kms_content_protection@atomic-dpms-hdcp14@pipe-a-dp-1.html
> > 
> >   * igt@kms_content_protection@atomic-hdcp14:
> >     - shard-bmg:          NOTRUN -> [FAIL][22] ([Intel XE#1178] / [Intel XE#3304] / [Intel XE#7374]) +1 other test fail
> >    [22]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_content_protection@atomic-hdcp14.html
> > 
> >   * igt@kms_content_protection@uevent@pipe-a-dp-2:
> >     - shard-bmg:          NOTRUN -> [FAIL][23] ([Intel XE#6707] / [Intel XE#7439])
> >    [23]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-4/igt@kms_content_protection@uevent@pipe-a-dp-2.html
> > 
> >   * igt@kms_cursor_crc@cursor-random-64x21:
> >     - shard-bmg:          NOTRUN -> [SKIP][24] ([Intel XE#2320]) +1 other test skip
> >    [24]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-10/igt@kms_cursor_crc@cursor-random-64x21.html
> > 
> >   * igt@kms_cursor_legacy@cursora-vs-flipb-atomic-transitions:
> >     - shard-ptl:          NOTRUN -> [SKIP][25] ([Intel XE#5962])
> >    [25]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_cursor_legacy@cursora-vs-flipb-atomic-transitions.html
> > 
> >   * igt@kms_dp_link_training@non-uhbr-sst:
> >     - shard-ptl:          NOTRUN -> [SKIP][26] ([Intel XE#9530])
> >    [26]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_dp_link_training@non-uhbr-sst.html
> > 
> >   * igt@kms_dsc@dsc-basic-ultrajoiner:
> >     - shard-ptl:          NOTRUN -> [SKIP][27] ([Intel XE#5907])
> >    [27]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_dsc@dsc-basic-ultrajoiner.html
> > 
> >   * igt@kms_dsc@dsc-with-output-formats-with-bpc-bigjoiner:
> >     - shard-bmg:          NOTRUN -> [SKIP][28] ([Intel XE#8265])
> >    [28]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-10/igt@kms_dsc@dsc-with-output-formats-with-bpc-bigjoiner.html
> > 
> >   * igt@kms_fbc_dirty_rect@fbc-dirty-rectangle-different-formats:
> >     - shard-bmg:          NOTRUN -> [SKIP][29] ([Intel XE#4422] / [Intel XE#7442])
> >    [29]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_fbc_dirty_rect@fbc-dirty-rectangle-different-formats.html
> > 
> >   * igt@kms_flip@2x-blocking-absolute-wf_vblank:
> >     - shard-ptl:          NOTRUN -> [SKIP][30] ([Intel XE#2316]) +1 other test skip
> >    [30]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_flip@2x-blocking-absolute-wf_vblank.html
> > 
> >   * igt@kms_flip@flip-vs-expired-vblank@b-edp1:
> >     - shard-lnl:          [PASS][31] -> [FAIL][32] ([Intel XE#301])
> >    [31]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-lnl-4/igt@kms_flip@flip-vs-expired-vblank@b-edp1.html
> >    [32]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-lnl-2/igt@kms_flip@flip-vs-expired-vblank@b-edp1.html
> > 
> >   * igt@kms_flip_scaled_crc@flip-64bpp-linear-to-32bpp-linear-downscaling:
> >     - shard-ptl:          NOTRUN -> [SKIP][33] ([Intel XE#5828]) +1 other test skip
> >    [33]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_flip_scaled_crc@flip-64bpp-linear-to-32bpp-linear-downscaling.html
> > 
> >   * igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling:
> >     - shard-ptl:          NOTRUN -> [SKIP][34] ([Intel XE#7178])
> >    [34]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_flip_scaled_crc@flip-64bpp-ytile-to-32bpp-ytilegen12rcccs-upscaling.html
> > 
> >   * igt@kms_frontbuffer_tracking@drrs-1p-primscrn-pri-shrfb-draw-blt:
> >     - shard-ptl:          NOTRUN -> [SKIP][35] ([Intel XE#5800] / [Intel XE#6312]) +1 other test skip
> >    [35]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_frontbuffer_tracking@drrs-1p-primscrn-pri-shrfb-draw-blt.html
> > 
> >   * igt@kms_frontbuffer_tracking@drrshdr-slowdraw:
> >     - shard-ptl:          NOTRUN -> [SKIP][36] ([Intel XE#6312]) +4 other tests skip
> >    [36]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_frontbuffer_tracking@drrshdr-slowdraw.html
> > 
> >   * igt@kms_frontbuffer_tracking@fbc-1p-primscrn-cur-indfb-draw-render:
> >     - shard-bmg:          NOTRUN -> [SKIP][37] ([Intel XE#4141])
> >    [37]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_frontbuffer_tracking@fbc-1p-primscrn-cur-indfb-draw-render.html
> > 
> >   * igt@kms_frontbuffer_tracking@fbc-argb161616f-draw-mmap-wc:
> >     - shard-ptl:          NOTRUN -> [SKIP][38] ([Intel XE#7061] / [Intel XE#7356]) +1 other test skip
> >    [38]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_frontbuffer_tracking@fbc-argb161616f-draw-mmap-wc.html
> > 
> >   * igt@kms_frontbuffer_tracking@fbcdrrshdr-1p-primscrn-cur-indfb-draw-mmap-wc:
> >     - shard-bmg:          NOTRUN -> [SKIP][39] ([Intel XE#2311]) +16 other tests skip
> >    [39]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_frontbuffer_tracking@fbcdrrshdr-1p-primscrn-cur-indfb-draw-mmap-wc.html
> > 
> >   * igt@kms_frontbuffer_tracking@fbchdr-argb161616f-draw-render:
> >     - shard-bmg:          NOTRUN -> [SKIP][40] ([Intel XE#7061])
> >    [40]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_frontbuffer_tracking@fbchdr-argb161616f-draw-render.html
> > 
> >   * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-offscreen-pri-indfb-draw-render:
> >     - shard-ptl:          NOTRUN -> [SKIP][41] ([Intel XE#7865]) +3 other tests skip
> >    [41]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-offscreen-pri-indfb-draw-render.html
> > 
> >   * igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-spr-indfb-draw-mmap-wc:
> >     - shard-bmg:          NOTRUN -> [SKIP][42] ([Intel XE#2313]) +9 other tests skip
> >    [42]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_frontbuffer_tracking@fbcpsrhdr-1p-primscrn-spr-indfb-draw-mmap-wc.html
> > 
> >   * igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-indfb-plflip-blt:
> >     - shard-ptl:          NOTRUN -> [SKIP][43] ([Intel XE#5812]) +19 other tests skip
> >    [43]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_frontbuffer_tracking@fbcpsrhdr-2p-scndscrn-indfb-plflip-blt.html
> > 
> >   * igt@kms_hdr@invalid-hdr:
> >     - shard-bmg:          [PASS][44] -> [SKIP][45] ([Intel XE#1503])
> >    [44]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-bmg-7/igt@kms_hdr@invalid-hdr.html
> >    [45]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-1/igt@kms_hdr@invalid-hdr.html
> > 
> >   * igt@kms_joiner@invalid-modeset-force-ultra-joiner:
> >     - shard-ptl:          NOTRUN -> [SKIP][46] ([Intel XE#6900])
> >    [46]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_joiner@invalid-modeset-force-ultra-joiner.html
> > 
> >   * igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier-source-clamping:
> >     - shard-ptl:          NOTRUN -> [SKIP][47] ([Intel XE#7283]) +1 other test skip
> >    [47]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier-source-clamping.html
> > 
> >   * igt@kms_plane_scaling@plane-downscale-max-crc-yf-tiled:
> >     - shard-bmg:          NOTRUN -> [SKIP][48] ([Intel XE#9779]) +1 other test skip
> >    [48]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-10/igt@kms_plane_scaling@plane-downscale-max-crc-yf-tiled.html
> > 
> >   * igt@kms_pm_rpm@package-g7:
> >     - shard-bmg:          NOTRUN -> [SKIP][49] ([Intel XE#6814] / [Intel XE#7428])
> >    [49]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_pm_rpm@package-g7.html
> > 
> >   * igt@kms_psr2_sf@fbc-pr-overlay-plane-update-continuous-sf:
> >     - shard-ptl:          NOTRUN -> [SKIP][50] ([Intel XE#7304])
> >    [50]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_psr2_sf@fbc-pr-overlay-plane-update-continuous-sf.html
> > 
> >   * igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area:
> >     - shard-bmg:          NOTRUN -> [SKIP][51] ([Intel XE#1489]) +1 other test skip
> >    [51]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_psr2_sf@fbc-psr2-plane-move-sf-dmg-area.html
> > 
> >   * igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area@pipe-a-edp-1:
> >     - shard-ptl:          NOTRUN -> [SKIP][52] ([Intel XE#5858])
> >    [52]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area@pipe-a-edp-1.html
> > 
> >   * igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area@pipe-b-edp-1:
> >     - shard-ptl:          NOTRUN -> [SKIP][53] ([Intel XE#5858] / [Intel XE#7304]) +1 other test skip
> >    [53]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_psr2_sf@fbc-psr2-primary-plane-update-sf-dmg-area@pipe-b-edp-1.html
> > 
> >   * igt@kms_psr@fbc-pr-dpms:
> >     - shard-ptl:          NOTRUN -> [SKIP][54] ([Intel XE#1406]) +1 other test skip
> >    [54]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_psr@fbc-pr-dpms.html
> > 
> >   * igt@kms_psr@fbc-pr-primary-blt:
> >     - shard-bmg:          NOTRUN -> [SKIP][55] ([Intel XE#2234] / [Intel XE#2850]) +3 other tests skip
> >    [55]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_psr@fbc-pr-primary-blt.html
> > 
> >   * igt@kms_rotation_crc@primary-rotation-270:
> >     - shard-ptl:          NOTRUN -> [SKIP][56] ([Intel XE#5821])
> >    [56]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_rotation_crc@primary-rotation-270.html
> > 
> >   * igt@kms_rotation_crc@primary-x-tiled-reflect-x-180:
> >     - shard-ptl:          NOTRUN -> [SKIP][57] ([Intel XE#5813])
> >    [57]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@kms_rotation_crc@primary-x-tiled-reflect-x-180.html
> > 
> >   * igt@kms_rotation_crc@primary-y-tiled-reflect-x-90:
> >     - shard-bmg:          NOTRUN -> [SKIP][58] ([Intel XE#3904] / [Intel XE#7342])
> >    [58]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-10/igt@kms_rotation_crc@primary-y-tiled-reflect-x-90.html
> > 
> >   * igt@kms_sharpness_filter@filter-basic:
> >     - shard-bmg:          NOTRUN -> [SKIP][59] ([Intel XE#6503])
> >    [59]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_sharpness_filter@filter-basic.html
> > 
> >   * igt@kms_vrr@flip-basic-fastset@pipe-a-edp-1:
> >     - shard-ptl:          [PASS][60] -> [FAIL][61] ([Intel XE#6293] / [Intel XE#7397])
> >    [60]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-ptl-7/igt@kms_vrr@flip-basic-fastset@pipe-a-edp-1.html
> >    [61]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-5/igt@kms_vrr@flip-basic-fastset@pipe-a-edp-1.html
> > 
> >   * igt@kms_vrr@flip-dpms@pipe-a-edp-1:
> >     - shard-ptl:          [PASS][62] -> [FAIL][63] ([Intel XE#4227] / [Intel XE#7397]) +2 other tests fail
> >    [62]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-ptl-5/igt@kms_vrr@flip-dpms@pipe-a-edp-1.html
> >    [63]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-2/igt@kms_vrr@flip-dpms@pipe-a-edp-1.html
> > 
> >   * igt@xe_err_injection@inject_core_compute_corr_error_once:
> >     - shard-bmg:          NOTRUN -> [SKIP][64] ([Intel XE#9769])
> >    [64]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@xe_err_injection@inject_core_compute_corr_error_once.html
> > 
> >   * igt@xe_evict@evict-beng-threads-large-multi-vm:
> >     - shard-ptl:          NOTRUN -> [SKIP][65] ([Intel XE#5764]) +2 other tests skip
> >    [65]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_evict@evict-beng-threads-large-multi-vm.html
> > 
> >   * igt@xe_evict@evict-small-multi-queue:
> >     - shard-bmg:          NOTRUN -> [SKIP][66] ([Intel XE#8370])
> >    [66]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@xe_evict@evict-small-multi-queue.html
> > 
> >   * igt@xe_exec_balancer@no-exec-cm-parallel-userptr-rebind:
> >     - shard-ptl:          NOTRUN -> [SKIP][67] ([Intel XE#7482]) +2 other tests skip
> >    [67]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_exec_balancer@no-exec-cm-parallel-userptr-rebind.html
> > 
> >   * igt@xe_exec_basic@multigpu-many-execqueues-many-vm-basic-defer-bind:
> >     - shard-ptl:          NOTRUN -> [SKIP][68] ([Intel XE#5575] / [Intel XE#7484]) +1 other test skip
> >    [68]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_exec_basic@multigpu-many-execqueues-many-vm-basic-defer-bind.html
> > 
> >   * igt@xe_exec_basic@multigpu-many-execqueues-many-vm-bindexecqueue-userptr-invalidate:
> >     - shard-bmg:          NOTRUN -> [SKIP][69] ([Intel XE#2322] / [Intel XE#7372]) +4 other tests skip
> >    [69]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-10/igt@xe_exec_basic@multigpu-many-execqueues-many-vm-bindexecqueue-userptr-invalidate.html
> > 
> >   * igt@xe_exec_fault_mode@twice-multi-queue-invalid-userptr-fault:
> >     - shard-ptl:          NOTRUN -> [SKIP][70] ([Intel XE#8374]) +1 other test skip
> >    [70]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_exec_fault_mode@twice-multi-queue-invalid-userptr-fault.html
> > 
> >   * igt@xe_exec_fault_mode@twice-multi-queue-rebind:
> >     - shard-bmg:          NOTRUN -> [SKIP][71] ([Intel XE#8374]) +1 other test skip
> >    [71]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@xe_exec_fault_mode@twice-multi-queue-rebind.html
> > 
> >   * igt@xe_exec_multi_queue@many-execs-close-fd:
> >     - shard-ptl:          NOTRUN -> [SKIP][72] ([Intel XE#8364]) +6 other tests skip
> >    [72]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_exec_multi_queue@many-execs-close-fd.html
> > 
> >   * igt@xe_exec_multi_queue@many-execs-preempt-mode-close-fd:
> >     - shard-bmg:          NOTRUN -> [SKIP][73] ([Intel XE#8364]) +6 other tests skip
> >    [73]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-1/igt@xe_exec_multi_queue@many-execs-preempt-mode-close-fd.html
> > 
> >   * igt@xe_exec_reset@multi-queue-long-spin-reuse-many-queue-switch:
> >     - shard-bmg:          NOTRUN -> [SKIP][74] ([Intel XE#8369])
> >    [74]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-10/igt@xe_exec_reset@multi-queue-long-spin-reuse-many-queue-switch.html
> > 
> >   * igt@xe_exec_threads@threads-multi-queue-mixed-many-groups-priority:
> >     - shard-ptl:          NOTRUN -> [SKIP][75] ([Intel XE#8780])
> >    [75]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_exec_threads@threads-multi-queue-mixed-many-groups-priority.html
> > 
> >   * igt@xe_exec_threads@threads-multi-queue-mixed-userptr-rebind:
> >     - shard-ptl:          NOTRUN -> [SKIP][76] ([Intel XE#8378])
> >    [76]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_exec_threads@threads-multi-queue-mixed-userptr-rebind.html
> > 
> >   * igt@xe_exec_threads@threads-multi-queue-userptr-invalidate-race:
> >     - shard-bmg:          NOTRUN -> [SKIP][77] ([Intel XE#8378])
> >    [77]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@xe_exec_threads@threads-multi-queue-userptr-invalidate-race.html
> > 
> >   * igt@xe_fault_injection@inject-fault-probe-function-xe_ggtt_init_early:
> >     - shard-bmg:          [PASS][78] -> [ABORT][79] ([Intel XE#9841]) +6 other tests abort
> >    [78]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-bmg-9/igt@xe_fault_injection@inject-fault-probe-function-xe_ggtt_init_early.html
> >    [79]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-9/igt@xe_fault_injection@inject-fault-probe-function-xe_ggtt_init_early.html
> > 
> >   * igt@xe_multigpu_svm@mgpu-latency-copy-basic:
> >     - shard-ptl:          NOTRUN -> [SKIP][80] ([Intel XE#6964])
> >    [80]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_multigpu_svm@mgpu-latency-copy-basic.html
> > 
> >   * igt@xe_multigpu_svm@mgpu-pagefault-prefetch:
> >     - shard-bmg:          NOTRUN -> [SKIP][81] ([Intel XE#6964]) +1 other test skip
> >    [81]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@xe_multigpu_svm@mgpu-pagefault-prefetch.html
> > 
> >   * igt@xe_page_reclaim@prl-max-entries:
> >     - shard-ptl:          NOTRUN -> [SKIP][82] ([Intel XE#7793])
> >    [82]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_page_reclaim@prl-max-entries.html
> > 
> >   * igt@xe_pat@pat-sw-hw-reset-compare:
> >     - shard-ptl:          NOTRUN -> [FAIL][83] ([Intel XE#7695])
> >    [83]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_pat@pat-sw-hw-reset-compare.html
> > 
> >   * igt@xe_pm@s4-basic:
> >     - shard-lnl:          [PASS][84] -> [ABORT][85] ([Intel XE#9362])
> >    [84]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-lnl-1/igt@xe_pm@s4-basic.html
> >    [85]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-lnl-2/igt@xe_pm@s4-basic.html
> > 
> >   * igt@xe_prefetch_fault@l2-prefetch-fault-svm:
> >     - shard-ptl:          NOTRUN -> [SKIP][86] ([Intel XE#8815])
> >    [86]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_prefetch_fault@l2-prefetch-fault-svm.html
> > 
> >   * igt@xe_query@multigpu-query-invalid-uc-fw-version-mbz:
> >     - shard-bmg:          NOTRUN -> [SKIP][87] ([Intel XE#944])
> >    [87]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@xe_query@multigpu-query-invalid-uc-fw-version-mbz.html
> > 
> >   * igt@xe_ras@gpu-health:
> >     - shard-bmg:          NOTRUN -> [SKIP][88] ([Intel XE#9588])
> >    [88]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@xe_ras@gpu-health.html
> > 
> >   * igt@xe_wedged@cold-reset-wedged:
> >     - shard-bmg:          NOTRUN -> [SKIP][89] ([Intel XE#9747])
> >    [89]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@xe_wedged@cold-reset-wedged.html
> > 
> >   
> > #### Possible fixes ####
> > 
> >   * igt@kms_cursor_legacy@flip-vs-cursor-atomic-transitions:
> >     - shard-bmg:          [FAIL][90] ([Intel XE#7809]) -> [PASS][91]
> >    [90]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-bmg-5/igt@kms_cursor_legacy@flip-vs-cursor-atomic-transitions.html
> >    [91]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@kms_cursor_legacy@flip-vs-cursor-atomic-transitions.html
> > 
> >   * igt@kms_flip@2x-plain-flip-ts-check-interruptible:
> >     - shard-bmg:          [FAIL][92] ([Intel XE#3098]) -> [PASS][93]
> >    [92]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-bmg-7/igt@kms_flip@2x-plain-flip-ts-check-interruptible.html
> >    [93]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-4/igt@kms_flip@2x-plain-flip-ts-check-interruptible.html
> > 
> >   * igt@kms_flip@flip-vs-expired-vblank@a-edp1:
> >     - shard-lnl:          [FAIL][94] ([Intel XE#301]) -> [PASS][95]
> >    [94]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-lnl-4/igt@kms_flip@flip-vs-expired-vblank@a-edp1.html
> >    [95]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-lnl-2/igt@kms_flip@flip-vs-expired-vblank@a-edp1.html
> > 
> >   * igt@kms_flip@flip-vs-expired-vblank@c-edp1:
> >     - shard-lnl:          [FAIL][96] ([Intel XE#301] / [Intel XE#3149]) -> [PASS][97]
> >    [96]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-lnl-4/igt@kms_flip@flip-vs-expired-vblank@c-edp1.html
> >    [97]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-lnl-2/igt@kms_flip@flip-vs-expired-vblank@c-edp1.html
> > 
> >   * igt@xe_exec_reset@gt-stress-reset-bo-invalidation:
> >     - shard-bmg:          [DMESG-WARN][98] ([Intel XE#8652]) -> [PASS][99]
> >    [98]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-bmg-2/igt@xe_exec_reset@gt-stress-reset-bo-invalidation.html
> >    [99]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-3/igt@xe_exec_reset@gt-stress-reset-bo-invalidation.html
> > 
> >   * igt@xe_fault_injection@vm-bind-fail-xe_sync_entry_parse:
> >     - shard-bmg:          [ABORT][100] ([Intel XE#9841]) -> [PASS][101]
> >    [100]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-bmg-6/igt@xe_fault_injection@vm-bind-fail-xe_sync_entry_parse.html
> >    [101]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-10/igt@xe_fault_injection@vm-bind-fail-xe_sync_entry_parse.html
> > 
> >   * igt@xe_pm@s4-exec-after:
> >     - shard-ptl:          [ABORT][102] ([Intel XE#9362]) -> [PASS][103]
> >    [102]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-ptl-2/igt@xe_pm@s4-exec-after.html
> >    [103]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-ptl-1/igt@xe_pm@s4-exec-after.html
> > 
> >   
> > #### Warnings ####
> > 
> >   * igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions:
> >     - shard-lnl:          [SKIP][104] ([Intel XE#309] / [Intel XE#7343] / [Intel XE#7935]) -> [SKIP][105] ([Intel XE#309] / [Intel XE#7343])
> >    [104]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-lnl-8/igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions.html
> >    [105]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-lnl-6/igt@kms_cursor_legacy@cursorb-vs-flipb-atomic-transitions.html
> > 
> >   * igt@kms_flip@flip-vs-expired-vblank:
> >     - shard-lnl:          [FAIL][106] ([Intel XE#301] / [Intel XE#3149]) -> [FAIL][107] ([Intel XE#301])
> >    [106]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-lnl-4/igt@kms_flip@flip-vs-expired-vblank.html
> >    [107]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-lnl-2/igt@kms_flip@flip-vs-expired-vblank.html
> > 
> >   * igt@kms_tiled_display@basic-test-pattern:
> >     - shard-bmg:          [SKIP][108] ([Intel XE#2426] / [Intel XE#5848]) -> [FAIL][109] ([Intel XE#1729] / [Intel XE#7424])
> >    [108]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-bmg-7/igt@kms_tiled_display@basic-test-pattern.html
> >    [109]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-1/igt@kms_tiled_display@basic-test-pattern.html
> > 
> >   * igt@xe_fault_injection@exec-queue-create-fail-xe_pxp_exec_queue_add:
> >     - shard-bmg:          [ABORT][110] ([Intel XE#9841]) -> [SKIP][111] ([Intel XE#6281] / [Intel XE#7426])
> >    [110]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e/shard-bmg-4/igt@xe_fault_injection@exec-queue-create-fail-xe_pxp_exec_queue_add.html
> >    [111]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/shard-bmg-8/igt@xe_fault_injection@exec-queue-create-fail-xe_pxp_exec_queue_add.html
> > 
> >   
> >   [Intel XE#1124]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1124
> >   [Intel XE#1178]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1178
> >   [Intel XE#1406]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1406
> >   [Intel XE#1489]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1489
> >   [Intel XE#1503]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1503
> >   [Intel XE#1729]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1729
> >   [Intel XE#2234]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2234
> >   [Intel XE#2252]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2252
> >   [Intel XE#2311]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2311
> >   [Intel XE#2313]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2313
> >   [Intel XE#2316]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2316
> >   [Intel XE#2320]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2320
> >   [Intel XE#2322]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2322
> >   [Intel XE#2327]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2327
> >   [Intel XE#2426]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2426
> >   [Intel XE#2652]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2652
> >   [Intel XE#2850]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2850
> >   [Intel XE#2887]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2887
> >   [Intel XE#301]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/301
> >   [Intel XE#309]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/309
> >   [Intel XE#3098]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3098
> >   [Intel XE#3149]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3149
> >   [Intel XE#3304]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3304
> >   [Intel XE#3432]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3432
> >   [Intel XE#367]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/367
> >   [Intel XE#3904]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3904
> >   [Intel XE#4141]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4141
> >   [Intel XE#4227]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4227
> >   [Intel XE#4422]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4422
> >   [Intel XE#5575]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5575
> >   [Intel XE#5764]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5764
> >   [Intel XE#5800]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5800
> >   [Intel XE#5808]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5808
> >   [Intel XE#5812]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5812
> >   [Intel XE#5813]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5813
> >   [Intel XE#5821]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5821
> >   [Intel XE#5822]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5822
> >   [Intel XE#5828]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5828
> >   [Intel XE#5848]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5848
> >   [Intel XE#5858]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5858
> >   [Intel XE#5907]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5907
> >   [Intel XE#5962]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5962
> >   [Intel XE#607]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/607
> >   [Intel XE#6281]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6281
> >   [Intel XE#6293]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6293
> >   [Intel XE#6312]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312
> >   [Intel XE#6503]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6503
> >   [Intel XE#6707]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6707
> >   [Intel XE#6814]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6814
> >   [Intel XE#6900]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6900
> >   [Intel XE#6964]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6964
> >   [Intel XE#7061]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7061
> >   [Intel XE#7178]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7178
> >   [Intel XE#7283]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7283
> >   [Intel XE#7304]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7304
> >   [Intel XE#7342]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7342
> >   [Intel XE#7343]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7343
> >   [Intel XE#7356]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7356
> >   [Intel XE#7358]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7358
> >   [Intel XE#7361]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7361
> >   [Intel XE#7372]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7372
> >   [Intel XE#7374]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7374
> >   [Intel XE#7397]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7397
> >   [Intel XE#7424]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7424
> >   [Intel XE#7426]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7426
> >   [Intel XE#7428]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7428
> >   [Intel XE#7439]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7439
> >   [Intel XE#7442]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7442
> >   [Intel XE#7482]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482
> >   [Intel XE#7484]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7484
> >   [Intel XE#7679]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7679
> >   [Intel XE#7695]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7695
> >   [Intel XE#7793]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7793
> >   [Intel XE#7809]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7809
> >   [Intel XE#7865]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7865
> >   [Intel XE#7935]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7935
> >   [Intel XE#8265]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8265
> >   [Intel XE#8364]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364
> >   [Intel XE#8369]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8369
> >   [Intel XE#8370]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8370
> >   [Intel XE#8374]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8374
> >   [Intel XE#8378]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8378
> >   [Intel XE#8391]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8391
> >   [Intel XE#8652]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8652
> >   [Intel XE#8780]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8780
> >   [Intel XE#8815]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8815
> >   [Intel XE#9362]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362
> >   [Intel XE#944]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/944
> >   [Intel XE#9530]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9530
> >   [Intel XE#9588]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9588
> >   [Intel XE#9671]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9671
> >   [Intel XE#9747]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9747
> >   [Intel XE#9769]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9769
> >   [Intel XE#9779]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9779
> >   [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841
> > 
> > 
> > Build changes
> > -------------
> > 
> >   * Linux: xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e -> xe-pw-179736v1
> > 
> >   IGT_9204: 52e9317c945f97f29fbec75be29280fc7b00cf32 @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git
> >   xe-6240-3895433515d2f602b53c660afbcd2179f0326e1e: 3895433515d2f602b53c660afbcd2179f0326e1e
> >   xe-pw-179736v1: 179736v1
> > 
> > == Logs ==
> > 
> > For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179736v1/index.html

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
