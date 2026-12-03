Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 68A69606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 20:59:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d7qkG6eT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3489C10E65B;
	Thu,  3 Dec 2026 20:59:43 +0000 (UTC)
X-Greylist: delayed 426 seconds by postgrey-1.36 at gabe;
 Thu, 03 Dec 2026 20:59:36 UTC
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D2FC210E65B
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 20:59:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796331577; x=1827867577;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=Q/uXvxcG0PAUeUjlL8VfjwrElXf65qeWnifxTvWm/eQ=;
 b=d7qkG6eT57OfJQ1ryyqyhBmBT18XUZu5duVTjNVtLAs4hR/NizeW/Fmg
 lahYN2Ukofi0p6HTZbdVkq9sOLFHu3rUS1iQARmfSC8/03hakMg5QvmDn
 jo1iDVYwg9GVkbFCZGeIZfxzErd2BBD8iKWleA7nsk/5ZocJYZIWOZvFU
 yQx+h/JH+0WbYfn1HF2/2X4qTx9dGDk7o6hRXSScO3ut9s75sggsAKSd6
 Q+ykwmAcG3pCaJXzZoBo2lzbJ+nIKZJ6abSe1MVy/wYR5ZTJnfLnQBM7X
 ECEpu9lqEpj0cvM8L9MujG+KbdQ1OG0RKeC8nOtHWK35G923IZbKlZaFX g==;
X-CSE-ConnectionGUID: fF30ivAxQ9Sf1D+TxzT5bw==
X-CSE-MsgGUID: 1dlB0sVXRbSL/ni9zZw/CA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="7527"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="7527"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:52:31 -0800
X-CSE-ConnectionGUID: 2NdKeH68RWqaUv+BVhZgZg==
X-CSE-MsgGUID: rNdGOSfGSLKQbmSSiE4TeA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14072110"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 12:52:30 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:52:29 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 12:52:29 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.36) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 12:52:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fjiYfrAn39DA9T00HJ6Lciw1dJZXE/Ch7MDAre8nFg9LzCLZmg033F8D15rgeyT9JFbyAowWgWMq3eglvxM/sfIitKUEYyftqx7O96FoMoc8wfmYhbfld8BfB0N5Ppkj5T0NzZKpWc95kDhfFfMoQ4jzSdNhlxRFQFbjzgcg8ARa22dwpX5GKJ5ORLsrlmwm7xmY/Hlb4hXyUOipL+WK7T987NiutGriW+/ZpiUEGYMLatwQvhjj50M1wj2whAN8ge53FX3e1gFAy3RrzbxaVY+/LwhFqm/CmHqtEZ6uLyv1TjpVhUMswIkBRtJzNdBPbG+NJKagrEIh3JapsXGsSA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c6y95zH56r2GJIr8vm+6+4QDg9EwKoOFn/Le3pN/9mA=;
 b=Nx+O35S0v0g10gNt5P5P91Uv/ijbTr650HwBBubSbCpkLRIOizRkZXZKAdL6ZMg5EQDcSQDk4rDF8bN06rwWcqpUxwmQo/QMwACqDCn/DDudQKP06qs47ntY9WFiBufnG24guftO3gKQmDIju2t+stqsZZEt4jpXOiEFODgC74+A97vDjhPu/S7jIHDh7bwkcPo3wiB7d/uzYYwIjwnzZ21P/evogdZpdel+h4QRjGgEE+ERiDTdmTFAhCtsHP4bCFV6NMGLBoB0kqXp2H0d+febA5Cd02lm7EybpQPkJKPwClroHHu/sL3tUCw+LJtv/OtRsM5zRt2hh8RT/xffjg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CH3PR11MB8185.namprd11.prod.outlook.com (2603:10b6:610:159::12)
 by CH3PR11MB8773.namprd11.prod.outlook.com (2603:10b6:610:1cb::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 20:52:24 +0000
Received: from CH3PR11MB8185.namprd11.prod.outlook.com
 ([fe80::443e:8ff8:c5ac:1ac4]) by CH3PR11MB8185.namprd11.prod.outlook.com
 ([fe80::443e:8ff8:c5ac:1ac4%4]) with mapi id 15.21.0688.010; Thu, 3 Dec 2026
 20:52:23 +0000
Date: Thu, 3 Dec 2026 12:52:21 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <thomas.hellstrom@linux.intel.com>,
 <rodrigo.vivi@intel.com>, <alan.previn.teres.alexis@intel.com>,
 <fei.yang@intel.com>, <anoop.c.vijay@intel.com>, <riana.tauro@intel.com>
Subject: Re: [PATCH 1/2] drm/xe: Add enable_media module parameter
Message-ID: <20261203205221.GN6134@mdroper-desk1>
References: <20261203190926.249488-4-stuart.summers@intel.com>
 <20261203190926.249488-5-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261203190926.249488-5-stuart.summers@intel.com>
X-ClientProxiedBy: SJ0PR05CA0038.namprd05.prod.outlook.com
 (2603:10b6:a03:33f::13) To CH3PR11MB8185.namprd11.prod.outlook.com
 (2603:10b6:610:159::12)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CH3PR11MB8185:EE_|CH3PR11MB8773:EE_
X-MS-Office365-Filtering-Correlation-Id: 877bae59-4adf-4747-bb4e-08df517f54c4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|4143699003|11063799006|261009223027099003|3023799007|22082099003|18002099003|261026140227099003|56012099006|261021123027099003|10067099003|261022105027099003|261022113327099003|261102123227099003|261028144727099003|261021121427099003|261022075727099003|261026121527099003;
X-Microsoft-Antispam-Message-Info: fvm4rtCo3hR3gB+BiqrNDPgoBzGh8Fx+3rdfy6gPgjeYnCQHelM5SVc1LFVRqh92Sz8G2qaDJv8GvS/Lz1hLyabXEQ6ykeAT3eTIc3QnwAQmiSa9yAIHVkshp7nfYPHF1z9UMFdyBtEXo9XFfuPRoDsDnKJnpErXwnh6zXQe+RS4BxSFE/FekJRaWHRL+OtNdnm0lQ29uvd0HQQXrNmzwkgMjPPbNG2TbHegDosSgAj/jHvV1V46fbJgZkfeO0rieUCAK0nvEjUsDx4edignB+2Hjr+FQda6AgF8S5xqJtijYd8T2fEpcChl7LPWNsZA0iPYER6c2lmoHqL8TdgsanodtCt0kCS7lNCpDfqGe2TTjVGnCvkrKLOp5OjT00VJWVAs5DjN8ErCDqMM14teHmlayBIKMMX753BKNGhp+J4SjBuLE1opp0KUcWOrRhRXjF1JEUEC94f+BjLbIX+csbPHPFsynj/WnOA8b53j8VYJo33Ca8gL7hoMti+F8ViyW/w8fX0Tf5iIr71DHIaAkxBBs5RW2Ln2RY1aT16dg76EnMg2V5Uv/oePC9OzgTVAfVbzZX2+l2HOCwm5IJRxPUJwdY53VBE2JQ7sjxXUZnA+ovCDMbnxajGkrtk4+1fuUXYiWeXn5v+nUAqAKPCy2zmjdqOpTJ0mOqqxMje70II=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CH3PR11MB8185.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(4143699003)(11063799006)(261009223027099003)(3023799007)(22082099003)(18002099003)(261026140227099003)(56012099006)(261021123027099003)(10067099003)(261022105027099003)(261022113327099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022075727099003)(261026121527099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?u4pkIlP/n0Nd+Wnu0o3kyLSc1RUPxkTyBrU/cyDE5ynLd5dGHido9p+0kvO6?=
 =?us-ascii?Q?qMn7OIodxH37OjPgtH32DNJlHsbCeUzVa4ngifkPbGZ0bwmMP85NBbo2hYrx?=
 =?us-ascii?Q?Me2cFAfVdQbGLBXgz2lytW+lYxnoKn8PqJxegyigq/dn8Ihi5B951K/CcG5S?=
 =?us-ascii?Q?UAl8dPIHHFfDXX31wKc1RUm+AoV7KNHlY/dEapKlZa7zJxZGvfsCnt/UtLap?=
 =?us-ascii?Q?M/e+dD/+axHn9qxYOmxLnuW8NdZqke/yfsMQCF2OChWJRsLii+IJnIwQOIHb?=
 =?us-ascii?Q?gEiQcl13aGD5wFZFJTtERQLp9PSOBP+x7ADBgZn2MRpQEKBbDZ2KwZl8ifF0?=
 =?us-ascii?Q?Lr0Bvaat+QmGvpF0Eh+fc8DW0BTyOZG6sgwJgUOMaJ11/YnB5EzV7egoO8Tv?=
 =?us-ascii?Q?tBUQmU+ghYBBRiDYbFJZinv3C7A06WKNRs9moCCcE4AsNfGfJe5z27GVTmkW?=
 =?us-ascii?Q?L/MmCdf3II2GAAN0bcQyTAGc0YJwl90j3K4xYJVkKKaygqjKvMF7bOUw/sfQ?=
 =?us-ascii?Q?qoH5NREXPGhjG59qV7CwHSrkltMKUqiZxMu1cKbfh5jHreo6XZqounWLQs7E?=
 =?us-ascii?Q?S0GejES141dRi3KZwHNO1WLsVT/jyNFZRwNXRiPCQ8bYnVPJCG8NEH3PFmzc?=
 =?us-ascii?Q?nuLXUGdtmHdWEOLXQH0A349p8qi++zR0GGUugVp/nzpusHdHztCVfPGs4fw/?=
 =?us-ascii?Q?ZydvFers+8l9LjBRQh7O2btYHwfVVfbKlHEBOrD2fdZl87WKRnw0IgBA5XJS?=
 =?us-ascii?Q?BoTCN3oeio2gzm+nDTKA52pEXzuw8be8xb0Ld9cgtc++cPTzQr8dCqi/yfsI?=
 =?us-ascii?Q?CE2fxhv/TL+eAgqMjCH4W0B2OZ2ufj9fLv7PGzdiW5T2RilUN9gSI8GYh1Kt?=
 =?us-ascii?Q?uHsyl0SWcuekTegx42EuDiVrTuRAiiLcyBx4z+1CY48LTpCA8zX7ztH0dwuw?=
 =?us-ascii?Q?z5A+6x1CBGfij+8BV7prE9gHyaEe5Diu2g2EVohFhI1YIZmY9w/wW5CpdPxK?=
 =?us-ascii?Q?4cbzkO3oZJhFqjan+FheppIVsVr4TQOXHE1yuh1+bKGV6CkI7TG//XyvQsv2?=
 =?us-ascii?Q?vbcrpJKZMcJKRfDaaQL/BQlg+SrhmIaeGdeAP9Fw5q1oC+p2ZDjAiqX8P4NI?=
 =?us-ascii?Q?COwWr8oFS250D4Bxo/biAfeYlPgV9ddGmuCmFFMlvfMXAg/xlVY5bUHUyrbJ?=
 =?us-ascii?Q?8oMpgEQKLXt+Tek09MnXXQ0MVygZMEiPNwAlK96siOMv8F3lWNEyQIkUaLLa?=
 =?us-ascii?Q?FW+6va1Pc5u9t08p6OSE27dO0eoXVn2Ad+ezyy5mkRM7eW0zH/CDb3AJVp7x?=
 =?us-ascii?Q?DCIYpAe5arfMP9BB0sjizE9PnmzueYhuWlnuEy68Yq69QigUbhKaPfX1UHvE?=
 =?us-ascii?Q?QPkjfbWEgTpZFOg/lFb2DxqabT34zEfoHF/mGYxTkMnRxXz5h6hMOntEmIsw?=
 =?us-ascii?Q?e06GziBMCEmvZ8kLV+v2h/Gu3bO6FORVArW+60tI+6JxWEtRz865q+Ypcsvd?=
 =?us-ascii?Q?c6QtBylEpEi9IafCPQfstjYqP72yEtSznWU+yu9fNj+BCcFsHxyIRY0N/sQ/?=
 =?us-ascii?Q?aKsp4GmhLPHywvzYIFp08RGyUxpuDLwY/j5v4kcDThVbhFdo1xb7MIKF1y42?=
 =?us-ascii?Q?TZ05u79BM5F6KP1cIdhCJA94Don5oA2X1giBhIZFMDkN1kvtn33h0JsfKSUw?=
 =?us-ascii?Q?kNQWT4nCNZWJa1Ns+lAhgEn/ar6XCVV3hrpLy+R5m1uBhDeFLHE/NaBF97aC?=
 =?us-ascii?Q?hL/l8gsd50fAczmN7YZTwYQNlP9dW6A=3D?=
X-Exchange-RoutingPolicyChecked: ZaxRNa7J1MbNwpBDCMEPVyU5oVofKENPy1q9g0C9+r+J4aRVK0y83DVCZjPhCR5NFrZmSoM63Q91HHVhhEccucFWA8COuAmYjFufY3fqKERMlLBWCqB18oxUKydD+MiPJimDfy+yas2eLDtp3rQqEEX1ryVEoZOGuvTofb6nknoYDe/5cuzEhm/wJWIscOENMeSE/aGugUT589RgvhgIRj1fFYGIoQmGddXNdzvslBbR31278PT8eNIsjHnyNZ7hHOQHJiKZJwENyt+PSmmg3ZZuB8vcThgmfbkoU05EdjPcdpz8RySoteblT3hlkrzG663oRbvNV/ek2C5TenMhQg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 877bae59-4adf-4747-bb4e-08df517f54c4
X-MS-Exchange-CrossTenant-AuthSource: CH3PR11MB8185.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 20:52:23.7518 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5+Gf1eBkA1H6UUZbayKrnaFnvivxCUbiJTgvao6mzZCVZiLscRkUHq5A1iqSR5iDGKOmesfkfKm1qNM5x/DbS83aLvspW9GROfiodIWv9pM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8773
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

On Thu, Dec 03, 2026 at 07:09:26PM +0000, Stuart Summers wrote:
> The gt_types_allowed configfs attribute is intended for debug only,
> so provide a supported way to disable the media GT in production.
> The modparam takes precedence over configfs so a single knob is enough
> to guarantee the media GT is left alone.

It's been mentioned before, but new module parameters like this simply
aren't allowed anymore.  Upstream maintainers like Greg KH have been
posting increasingly frustrated messages for years that drivers need to
stop doing stuff like this.  We have various module parameters in Xe
today that mostly just snuck in because the Xe driver was a massive code
drop and nobody really paid much attention at the time they were going
in with everything else, but I don't think we can continue ignoring the
"don't add new module parameters" guidance that we've been hearing for
many years now.

Honestly I don't see a good reason for the module parameter here anyway.
Disabling media really should be a per-device decision, not a
driver-global one.  "Some customers are too lazy to configure the
setting on each PCI device individually in a multi-GPU system" seems
like a pretty weak justification too.  If we really want to eliminate
the need for a simple bash loop or something, we could always add a
"global" folder in configfs with settings that apply to all devices
probed thereafter so give the same kind of "set only once" behavior.


Matt

> 
> The parameter is tri-state so that -1 can leave the decision to the
> driver, which currently enables media wherever it is present.
> 
> Both inputs are writable while the driver runs, so latch the result into
> xe->info.media_allowed during early probe and read it back through
> xe_device_media_allowed(). That keeps the decision fixed for the
> lifetime of the device and makes it available outside xe_pci.c.
> 
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_configfs.c     |  3 +++
>  drivers/gpu/drm/xe/xe_defaults.h     |  1 +
>  drivers/gpu/drm/xe/xe_device.c       | 14 ++++++++++++++
>  drivers/gpu/drm/xe/xe_device.h       |  1 +
>  drivers/gpu/drm/xe/xe_device_types.h |  2 ++
>  drivers/gpu/drm/xe/xe_module.c       |  7 +++++++
>  drivers/gpu/drm/xe/xe_module.h       |  1 +
>  drivers/gpu/drm/xe/xe_pci.c          | 21 ++++++++++++++++++---
>  8 files changed, 47 insertions(+), 3 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
> index 3a05e1cd9dda..7f1a809b0999 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c
> @@ -220,6 +220,9 @@
>   * will always return one GT type per line. "primary" and "media" are the
>   * GT type names supported by this interface.
>   *
> + * Note that the ``enable_media=0`` module parameter takes precedence over
> + * this attribute: it disables the media GT even if "media" is listed here.
> + *
>   * This attribute can only be set before binding to the device.
>   *
>   * Examples:
> diff --git a/drivers/gpu/drm/xe/xe_defaults.h b/drivers/gpu/drm/xe/xe_defaults.h
> index 0884224ef7c7..8d69df72fe4e 100644
> --- a/drivers/gpu/drm/xe/xe_defaults.h
> +++ b/drivers/gpu/drm/xe/xe_defaults.h
> @@ -13,6 +13,7 @@
>  #define XE_DEFAULT_GUC_LOG_LEVEL		1
>  #endif
>  
> +#define XE_DEFAULT_ENABLE_MEDIA			-1
>  #define XE_DEFAULT_PROBE_DISPLAY		IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
>  #define XE_DEFAULT_VRAM_BAR_SIZE		0
>  #define XE_DEFAULT_FORCE_PROBE			CONFIG_DRM_XE_FORCE_PROBE
> diff --git a/drivers/gpu/drm/xe/xe_device.c b/drivers/gpu/drm/xe/xe_device.c
> index 30710e3aff2a..1d9a2655a57b 100644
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
> + * @xe_device.info.media_allowed.
> + *
> + * Return: true if media may be used, false otherwise.
> + */
> +bool xe_device_media_allowed(struct xe_device *xe)
> +{
> +	return xe->info.media_allowed;
> +}
> +
>  /* Number of allocated struct xe_device */
>  static atomic_t xe_device_count;
>  
> diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_device.h
> index 6b1e48369bdd..9f890e692784 100644
> --- a/drivers/gpu/drm/xe/xe_device.h
> +++ b/drivers/gpu/drm/xe/xe_device.h
> @@ -282,6 +282,7 @@ static inline bool xe_device_is_admin_only(const struct xe_device *xe)
>  }
>  #endif
>  
> +bool xe_device_media_allowed(struct xe_device *xe);
>  void xe_device_exit(void);
>  
>  /*
> diff --git a/drivers/gpu/drm/xe/xe_device_types.h b/drivers/gpu/drm/xe/xe_device_types.h
> index 62ca5c645179..19d235ae32e8 100644
> --- a/drivers/gpu/drm/xe/xe_device_types.h
> +++ b/drivers/gpu/drm/xe/xe_device_types.h
> @@ -231,6 +231,8 @@ struct xe_device {
>  		u8 has_pt_mirror:1;
>  		/** @info.is_dgfx: is discrete device */
>  		u8 is_dgfx:1;
> +		/** @info.media_allowed: Media IP may be used */
> +		u8 media_allowed:1;
>  		/** @info.needs_scratch: needs scratch page for oob prefetch to work */
>  		u8 needs_scratch:1;
>  		/**
> diff --git a/drivers/gpu/drm/xe/xe_module.c b/drivers/gpu/drm/xe/xe_module.c
> index 897724cb5cfb..d6f3dd54613e 100644
> --- a/drivers/gpu/drm/xe/xe_module.c
> +++ b/drivers/gpu/drm/xe/xe_module.c
> @@ -22,6 +22,7 @@
>  #include "xe_sched_job.h"
>  
>  struct xe_modparam xe_modparam = {
> +	.enable_media =		XE_DEFAULT_ENABLE_MEDIA,
>  	.probe_display =	XE_DEFAULT_PROBE_DISPLAY,
>  	.guc_log_level =	XE_DEFAULT_GUC_LOG_LEVEL,
>  	.force_probe =		XE_DEFAULT_FORCE_PROBE,
> @@ -38,6 +39,12 @@ module_param_named(svm_notifier_size, xe_modparam.svm_notifier_size, uint, 0600)
>  MODULE_PARM_DESC(svm_notifier_size, "Set the svm notifier size in MiB, must be power of 2 "
>  		 "[default=" __stringify(XE_DEFAULT_SVM_NOTIFIER_SIZE) "]");
>  
> +module_param_named(enable_media, xe_modparam.enable_media, int, 0444);
> +MODULE_PARM_DESC(enable_media, "Enable the media GT, when present (-1=auto, 0=disable, 1=enable). "
> +		 "Disabling overrides any media GT selected via the gt_types_allowed "
> +		 "configfs attribute "
> +		 "[default=" __stringify(XE_DEFAULT_ENABLE_MEDIA) "])");
> +
>  #if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
>  module_param_named(probe_display, xe_modparam.probe_display, bool, 0444);
>  MODULE_PARM_DESC(probe_display, "Probe display HW, otherwise it's left untouched "
> diff --git a/drivers/gpu/drm/xe/xe_module.h b/drivers/gpu/drm/xe/xe_module.h
> index 6272d9e41207..ffa5ca462207 100644
> --- a/drivers/gpu/drm/xe/xe_module.h
> +++ b/drivers/gpu/drm/xe/xe_module.h
> @@ -12,6 +12,7 @@ struct work_struct;
>  
>  /* Module modprobe variables */
>  struct xe_modparam {
> +	int enable_media;
>  	bool probe_display;
>  	int force_vram_bar_size;
>  	int guc_log_level;
> diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
> index 9a88520aae3c..e1c31c96327d 100644
> --- a/drivers/gpu/drm/xe/xe_pci.c
> +++ b/drivers/gpu/drm/xe/xe_pci.c
> @@ -654,7 +654,7 @@ static int read_gmdid(struct xe_device *xe, enum xe_gmdid_type type, u32 *ver, u
>  		int err;
>  
>  		/* Don't try to read media ver if media GT is not allowed */
> -		if (type == GMDID_MEDIA && !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> +		if (type == GMDID_MEDIA && !xe_device_media_allowed(xe)) {
>  			*ver = *revid = 0;
>  			return 0;
>  		}
> @@ -791,6 +791,18 @@ static int xe_probe_info_early(struct xe_device *xe,
>  	return 0;
>  }
>  
> +/*
> + * Whether the user wants media at all.  The default (-1) leaves the decision
> + * to the driver.
> + */
> +static bool media_wanted(struct xe_device *xe)
> +{
> +	if (xe_modparam.enable_media < 0)
> +		return true;
> +
> +	return xe_modparam.enable_media;
> +}
> +
>  /*
>   * Initialize device info content that only depends on static driver_data
>   * passed to the driver at probe time from PCI ID table.
> @@ -817,6 +829,9 @@ static int xe_info_init_early(struct xe_device *xe,
>  
>  	xe_wa_process_device_oob(xe);
>  
> +	xe->info.media_allowed = media_wanted(xe) &&
> +		xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev));
> +
>  	xe->info.dma_mask_size = desc->dma_mask_size;
>  	xe->info.va_bits = desc->va_bits;
>  	xe->info.vm_max_level = desc->vm_max_level;
> @@ -965,8 +980,8 @@ static struct xe_gt *alloc_media_gt(struct xe_tile *tile,
>  	struct xe_device *xe = tile_to_xe(tile);
>  	struct xe_gt *gt;
>  
> -	if (!xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> -		xe_tile_info(tile, "Media GT disabled via configfs\n");
> +	if (!xe_device_media_allowed(xe)) {
> +		xe_tile_info(tile, "Media GT disabled\n");
>  		return NULL;
>  	}
>  
> -- 
> 2.43.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
