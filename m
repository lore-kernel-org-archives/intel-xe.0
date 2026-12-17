Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4178C606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 22:06:52 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Vtv1rOMc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EF98111342E;
	Thu, 17 Dec 2026 22:06:46 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BF44C11342B
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 22:06:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797545200; x=1829081200;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=Ro9bsRY4tqvyVNgft0t/KoSLDR3afKkmBmj31AYnwI4=;
 b=Vtv1rOMcBxLKO95BybN0uw4b5vywIgprOL5H7i+WZxhJRPGM0A7EebS2
 pn3vUS2Dq3Sjfc27aXgbfPXzUVMpz+N/eifdDwzgUWb5TLwjqV9uxloDA
 O35XqWcTjzKGeoEL3UZ8Vu/MuG9qhtWfguwvYX0m6ozTRANEf7EfPym2l
 EEnr8ukj8JG2+JF2FIMolTMSTzWdoljSE5BJ1GczSx/nMIz3/7kpSSDl3
 9atwCYtm9CyZq+JyYETZ6rH4/WCPA9nPM03mTSb8FdBLPxcx2jpmeZY30
 gEDmSvmCPvMctJ4lUtpc6+Ms4idde/gl6dN0j+uJ6G4sYo8yWOSF3BQE2 Q==;
X-CSE-ConnectionGUID: LW0Nzy9gSDW4kjfUysEIjQ==
X-CSE-MsgGUID: pfgwJSxjSKiax180Uw2EmA==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6605820"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6605820"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:06:40 -0800
X-CSE-ConnectionGUID: MOwmmA5GR+Co1iW8kXuyfQ==
X-CSE-MsgGUID: k/FT+B5zTRyRu9BhntX5Sw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18327316"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 14:06:40 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:06:39 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 14:06:39 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.68) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 14:06:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=TE3W2klsWr5EiQOk25GlN6Z7P3sv4o6LWr/Z23Apef7WsQXgjpU3aIyAYGOwWZnhIBGUWv++zVta2tsxQBCm5zPrS2SMJMmiQ9lENhbfw5pawKup7pfhLqPDcGsV8dzS4YfdQehIK/aHe30vcFsQ9aq39534pkIzUOU1i0iFx+kKbU8AEqRPGSkiJoHEwf/f5/s5zSjiCLCwkB4fWSCyaNr4t+QrezeVIdRjLq6+Tj4gr/S2mAfhaVZl3t8QctJK8A9Wp4bqOOpIXKpPjpQBj5EQLCUYk6OeHdXmwXspQrjwNHtHC+gOeKQ79ykFZgm736+42fMnNnxzCSLk+N7mcg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=NAIrmMUxnTvELMJyUO7jMB3t/Tu8BP4mdhDEir26G9g=;
 b=ZI4bL9uvvjW7VB4aENRjNskDIM1WpPo8kT0XwMaQXpaomVIWknC2H5ZfcgtzALSa62uyI/c11Zy655BOrsXaykGCyOLuBFX0tYU+dvXWMO0gjqndOP/w+yAa68EVnNoJ5249LBEV9gSn5shlWsHXdOwHb4wXpHkkJO5zaGudHsdM+cpzVfUT1znHJDC7ZFquonKktFB06mghkOdqq9N2NzwrffD2pYVQdWbxfCD6PU8DJYv/Hjcs0vIC00im8jUSP//XHS3Ioz1jljLrkZFwwxP1TkJy7AJLCs47HndZlSZgvN+Jhjmw0a6RJv0saWrsTQciQB4GSUK9jhOesNqgMQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by IA3PR11MB8987.namprd11.prod.outlook.com (2603:10b6:208:574::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Thu, 17 Dec
 2026 22:06:32 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 22:06:32 +0000
Date: Thu, 17 Dec 2026 14:06:29 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: Matthew Auld <matthew.auld@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Thomas =?iso-8859-1?Q?Hellstr=F6m?=
 <thomas.hellstrom@linux.intel.com>
Subject: Re: [PATCH v3 3/6] drm/xe/vm: make PREFETCH to TT sticky
Message-ID: <ayRc5V+q9+be6jIc@gsse-cloud1.jf.intel.com>
References: <20261217-drm-tip-v3-0-dba2e94b3d37@intel.com>
 <20261217-drm-tip-v3-3-dba2e94b3d37@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261217-drm-tip-v3-3-dba2e94b3d37@intel.com>
X-ClientProxiedBy: SJ0PR05CA0166.namprd05.prod.outlook.com
 (2603:10b6:a03:339::21) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|IA3PR11MB8987:EE_
X-MS-Office365-Filtering-Correlation-Id: ca1f10da-0624-4e01-2505-08df5c8a021b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|261102123227099003|261021123027099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021121427099003|261022105027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: xZiB9QaaEcUCQoqIUQwKW3JmU5wscAnT31cdERcPxtz7MpZoEtaIoGZNQVCLe4I1JZmjWSCRVXXr3D3VNXPzCaVtiiA/TLF3IX4bW5/Ck9hdlUIkvrKHFGqMp6BKn0mZBy0MbBkKVzWnudYEs6yuDia2Iif69uQeQfu9+YSsar3e3dHUy0KdeA2zaU8E21XkWHTCsMrYKpLkIf3VU40JMCYrpDjVOgvF+6ws3A7Xa0dyj/51uZJT6Tr/TDxUDsQVbjez8C7BV66X4PPxJQTm0OzxdRmYcHgV/i2UCHRMARzu4k09XAqpzLwYxpxOMAXyxzallFhXJVu5tWXE5qexsjvfdWjQObAEy8HrZH7q17jtNATUQw9rRvj2wWuXcqfB32vpvQUXAMXxGERZkqKMjOFWOAk0WYnhhrNGX9XkNiWowwJKQyZSiSbREH34qZH5qrz37FI1aeHwTgDVW7+dty2u2Y8zME+qzyv7M5EFSvsM8OUJpCSEpV/3wn/lF2bDhgX3I+dRTN1DZGP428zNn+fSPZs2Wtm4l+uUM21sMEalj06mWK60uBVt+Gl7PJzCBDJcJKdOg9R9MfITOy9d7FsJjHb51SXcZwDY8qvjHdgK6kgrcUpG0sDisMihRgYKn+PoNUnLOB9MlGIR9Et3vlo0qttYyztLoaxEt7ZhAuI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261102123227099003)(261021123027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021121427099003)(261022105027099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?CrU8PYBpnLrGHw2PZq8+WjvYoCPYtMO4yI5SmESIS7LxKqxJ/IXPV3y+Za?=
 =?iso-8859-1?Q?l3z2Mw9SyZ7VvbpJ06zUwM9Fd6CndVtn2WpVA2w2xOaVdsCAGMxCIc+jFl?=
 =?iso-8859-1?Q?wLTQNYcgoImcYZLZX9c92h/fYNmJ0BJ2SjWlCN/QuiaSPKX/ISBW/ugfXr?=
 =?iso-8859-1?Q?JOCVLgrYdKCdFMczx3CY6Y1Mp/Ecq+AKGn5hIgRsf2scQPQUo0QIMBFNAb?=
 =?iso-8859-1?Q?Y0nwH8QCyqvTNN9Tr0Zg7Z2fzTUgLdAZuoLSLKcs0sNkOJwJcW9Yy1/VmZ?=
 =?iso-8859-1?Q?/1JuKGen0JFrBS3QKpubusWIRoxAEaMLmgpWVCNb2qrb+t3V7J+/928MdB?=
 =?iso-8859-1?Q?ObLcg4KDyM6IgYWCfUzfL3LQQQrGv24C9Dv6R8wV1qG9UdmLP+8OGTO7gd?=
 =?iso-8859-1?Q?N0gRdYL28NaKAmnVSExVXPOlJ2i4SHWOkLpEmMn6djnxINZD5lEIyqaOOI?=
 =?iso-8859-1?Q?esBCO+m81/6o6PhuOLNiFbrAMY0CrvjXgUHGOGmVl2WT9Eu60/JNMWB8CH?=
 =?iso-8859-1?Q?V9fF5L6fEQZoN+oisrCW/RvwgOcihHVbxRYDxQaVBqCwJLWZsbpMJBJDkh?=
 =?iso-8859-1?Q?lqJZhKR794waBpXvv0VZ13sWgCvKPWViE9DPOUyNcoNMRfJliPHfdT1tDy?=
 =?iso-8859-1?Q?zNTVSiYUDDmtOt3ju36hkp5iorCadKwd1ZZe6PH0sUluu9Z3CiOzves4h1?=
 =?iso-8859-1?Q?O8EE+jufFG5CA3kFBg8W3ncZXwGBfMM/h5drW1kjKXYo1gw8DHyhnKi/qs?=
 =?iso-8859-1?Q?kJXuQR5d7zKNjBEZT0ttBgW9Ypmuxdm3BRiOwVj4vXHsHbhDXOEOBJ/wlh?=
 =?iso-8859-1?Q?qZMwd8zBALu/otiCFnWgCEc7EHibLeKQnXv0284hoL/lt4SZDKnX+Cd4S6?=
 =?iso-8859-1?Q?bpH31E6d2c0S3bR717rNvAAs2AfDTBrlXdQXsSqXgDlnttyhMeH2VzlTNQ?=
 =?iso-8859-1?Q?mew5X8lBtrMxxHcxtF+CWi/frirhsntr8UgAm58zrQqxctdym0g1VMeHlT?=
 =?iso-8859-1?Q?S+vclHa+Cg1P2smGfTAqB4Zzuin56IXmltJZOAuJ1uT9aLEBZofJzcwDMB?=
 =?iso-8859-1?Q?hP9je3g6bhBaPasO4ZJA3xlQ8U2qtLXXcMo2zz41SB1y1Ef977LyG9laSl?=
 =?iso-8859-1?Q?gMMcz+WV22356bkD+KzW9i7WoW1GCmsAp6S9vTDaRMRoBWoxRgVfVf6qVY?=
 =?iso-8859-1?Q?mBzApyyn4M0IWztc7/ghQijhLFrdpVdllNqpmzMliWh3vQJG5jk25Nr8PT?=
 =?iso-8859-1?Q?hQjUKuZS2+6ACY27UtEj4BiTsbYhM87kMbToZiHVI0K9wk5Y3mdHbTlOOz?=
 =?iso-8859-1?Q?n7w7X07WIQsdvu7fk50b3932fX8v99Gkzdytdq8UQZd5CoYUyvIbOSU5vN?=
 =?iso-8859-1?Q?A/8Z5ZMJwxThAT6AH1aQG1c6rSxy/Htts869hZEsWpXDpVHlH366YDNal2?=
 =?iso-8859-1?Q?BOZPwdOkkXJVJMapcr2TECoHYigQShO3//ja+nbStZlXrkUl8+g3/vJZV/?=
 =?iso-8859-1?Q?V5ll8GGGSp7ToD/u2tV0EObaJh5Q0zyH43UAzK6qZRaBEPjKQHzzfLpiPg?=
 =?iso-8859-1?Q?LEkgI4MFTj4sltD6wOQwkozSDPD7kZ5K5zve6EhFy6g3R7e+INCzj6T5Cv?=
 =?iso-8859-1?Q?OwK29xq7OH5sAFrXeIp+XTrMDUw7v2a7o8xWzVd06lrd3VAVoLSuUxGhfh?=
 =?iso-8859-1?Q?HZy21DvywcpOd7L0Za0UdR0QKpqxX83MWBL1WtWLcCE1dp7rc9T6TAeFDc?=
 =?iso-8859-1?Q?rtsJod8QKj/0MFYVq4lelV913/5kgwuVHaN/o1rXseC5Tsry0I68xuZrZW?=
 =?iso-8859-1?Q?vx2zBAB11A=3D=3D?=
X-Exchange-RoutingPolicyChecked: a0TUU40sRwQCX4NIRcgCuxvQ7iJnZv/8BWVuhWdO5jAjRLifip47HULRz9F3+NfIzU4bXOtRk1yG8X/tAaVxiUAhWov6RsBuhFoLrm+34V5DB4C7B8fRaIaJJ3IiBHQyGImn4GwLNPGy+yrBoRruoiftGeBpQTvUpB0jfaDAogtmXVNt86Xi9QGn+CFoAtsV5tebm8moJS5pMO6/nbPQELUq21dH2ZmNvVEbEA0Rwo/U7n2x9bkWb9wK+iPX7mft/xyNY3ZYk9jP4T9lf1egUxSVTDrZ0y7Gbpbl9FV8vkVpBdj/zs67THDuLkzlu9RI1HO8vO684rV/V1/NdMVXcQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: ca1f10da-0624-4e01-2505-08df5c8a021b
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 22:06:32.2548 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 0LAOwgs8cSE9lhYbmRuxDA25EY0cr6fSPBEGUq7kYGvizANoUJm2eyBSMfJl+wuPEGfSSPQMMH9u6g+lL+WgCA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8987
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Thu, Dec 17, 2026 at 03:49:34PM +0000, Matthew Auld wrote:
> When userspace explicitly requests DRM_XE_VM_BIND_OP_PREFETCH to system
> memory (XE_PL_TT), xe_bo_migrate() moves the buffer object to TT.
> However, because XE_PL_TT is marked with TTM_PL_FLAG_FALLBACK in the
> buffer's default placement (introduced in commit 5c87fee3c96c ("drm/xe:
> Attempt to bring bos back to VRAM after eviction")), any subsequent
> validation during exec immediately migrates the buffer back to VRAM,
> completely undoing the userspace prefetch request.
> 
> Use xe_bo_migrate_tt_sticky() with XE_BO_STICKY_TT_PREFETCH when
> prefetching to XE_PL_TT so that the buffer remains resident in system
> memory across subsequent validations, and unwind the prefetch sticky bit
> if the VM_BIND transaction fails or retries.
> 
> v2 (Sashiko):
>   - Track PREFETCH stickiness with a dedicated XE_BO_STICKY_TT_PREFETCH
>     bit so xe_dma_buf_detach() cannot clear a userspace TT prefetch
>   - Track newly set prefetch stickiness per-op with
>     XE_VMA_OP_PREFETCH_STICKY_TT and clear it on VM_BIND failure or
>     contention/OOM retry while the BO locks are still held
> 
> Reported-by: Thomas Hellström <thomas.hellstrom@linux.intel.com>
> Fixes: 5c87fee3c96c ("drm/xe: Attempt to bring bos back to VRAM after eviction")
> Signed-off-by: Matthew Auld <matthew.auld@intel.com>
> Cc: Matthew Brost <matthew.brost@intel.com>

Sashiko flagged a couple of issues which IMO are non-issues (i.e., on a
multi-OP VM bind unwinds on errors might have some less than ideal
behavior but I don't think anything explodes)...

So unless you disagree, I think this is good to merge.

Reviewed-by: Matthew Brost <matthew.brost@intel.com> 

> Cc: <stable@vger.kernel.org> # v6.12+
> ---
>  drivers/gpu/drm/xe/xe_bo.h       |  1 +
>  drivers/gpu/drm/xe/xe_vm.c       | 43 ++++++++++++++++++++++++++++++++++++----
>  drivers/gpu/drm/xe/xe_vm_types.h |  2 ++
>  3 files changed, 42 insertions(+), 4 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_bo.h b/drivers/gpu/drm/xe/xe_bo.h
> index 417e7587b4b2..05144fa9d8b3 100644
> --- a/drivers/gpu/drm/xe/xe_bo.h
> +++ b/drivers/gpu/drm/xe/xe_bo.h
> @@ -436,6 +436,7 @@ uint64_t vram_region_gpu_offset(struct ttm_resource *res);
>  bool xe_bo_can_migrate(struct xe_bo *bo, u32 mem_type);
>  
>  #define XE_BO_STICKY_TT_DMABUF		BIT(0)
> +#define XE_BO_STICKY_TT_PREFETCH	BIT(1)
>  
>  int xe_bo_migrate(struct xe_bo *bo, u32 mem_type, struct ttm_operation_ctx *ctc,
>  		  struct drm_exec *exec);
> diff --git a/drivers/gpu/drm/xe/xe_vm.c b/drivers/gpu/drm/xe/xe_vm.c
> index c774804ca556..c2df8ad29f63 100644
> --- a/drivers/gpu/drm/xe/xe_vm.c
> +++ b/drivers/gpu/drm/xe/xe_vm.c
> @@ -3517,7 +3517,19 @@ static int op_lock_and_prep(struct drm_exec *exec, struct xe_vm *vm,
>  				mem_type = region_to_mem_type[region];
>  			}
>  
> -			err = xe_bo_migrate(bo, mem_type, NULL, exec);
> +			if (mem_type == XE_PL_TT) {
> +				bool had_sticky = bo->sticky_tt &
> +						  XE_BO_STICKY_TT_PREFETCH;
> +
> +				err = xe_bo_migrate_tt_sticky(bo,
> +							      XE_BO_STICKY_TT_PREFETCH,
> +							      NULL, exec);
> +				if (!err && !had_sticky &&
> +				    (bo->sticky_tt & XE_BO_STICKY_TT_PREFETCH))
> +					op->flags |= XE_VMA_OP_PREFETCH_STICKY_TT;
> +			} else {
> +				err = xe_bo_migrate(bo, mem_type, NULL, exec);
> +			}
>  		}
>  		break;
>  	}
> @@ -3548,6 +3560,21 @@ static int vm_bind_ioctl_ops_prefetch_ranges(struct xe_vm *vm,
>  	return 0;
>  }
>  
> +static void vm_bind_ioctl_ops_unwind_prefetch(struct xe_vma_ops *vops)
> +{
> +	struct xe_vma_op *op;
> +
> +	list_for_each_entry(op, &vops->list, link) {
> +		if (op->flags & XE_VMA_OP_PREFETCH_STICKY_TT) {
> +			struct xe_vma *vma = gpuva_to_vma(op->base.prefetch.va);
> +
> +			xe_bo_reset_sticky_placement(xe_vma_bo(vma),
> +						     XE_BO_STICKY_TT_PREFETCH);
> +			op->flags &= ~XE_VMA_OP_PREFETCH_STICKY_TT;
> +		}
> +	}
> +}
> +
>  static int vm_bind_ioctl_ops_lock_and_prep(struct drm_exec *exec,
>  					   struct xe_vm *vm,
>  					   struct xe_vma_ops *vops)
> @@ -3562,16 +3589,22 @@ static int vm_bind_ioctl_ops_lock_and_prep(struct drm_exec *exec,
>  	list_for_each_entry(op, &vops->list, link) {
>  		err = op_lock_and_prep(exec, vm, vops, op);
>  		if (err)
> -			return err;
> +			goto err_unwind;
>  	}
>  
>  #ifdef TEST_VM_OPS_ERROR
>  	if (vops->inject_error &&
> -	    vm->xe->vm_inject_error_position == FORCE_OP_ERROR_LOCK)
> -		return -ENOSPC;
> +	    vm->xe->vm_inject_error_position == FORCE_OP_ERROR_LOCK) {
> +		err = -ENOSPC;
> +		goto err_unwind;
> +	}
>  #endif
>  
>  	return 0;
> +
> +err_unwind:
> +	vm_bind_ioctl_ops_unwind_prefetch(vops);
> +	return err;
>  }
>  
>  static void op_trace(struct xe_vma_op *op)
> @@ -3778,6 +3811,8 @@ static struct dma_fence *vm_bind_ioctl_ops_execute(struct xe_vm *vm,
>  		if (IS_ERR(fence)) {
>  			if (PTR_ERR(fence) == -ENODATA)
>  				vm_bind_ioctl_ops_fini(vm, vops, NULL);
> +			else
> +				vm_bind_ioctl_ops_unwind_prefetch(vops);
>  			return fence;
>  		}
>  
> diff --git a/drivers/gpu/drm/xe/xe_vm_types.h b/drivers/gpu/drm/xe/xe_vm_types.h
> index 9e11c1142c3c..7eb68f10c34f 100644
> --- a/drivers/gpu/drm/xe/xe_vm_types.h
> +++ b/drivers/gpu/drm/xe/xe_vm_types.h
> @@ -520,6 +520,8 @@ enum xe_vma_op_flags {
>  	XE_VMA_OP_PREV_COMMITTED	= BIT(1),
>  	/** @XE_VMA_OP_NEXT_COMMITTED: Next VMA operation committed */
>  	XE_VMA_OP_NEXT_COMMITTED	= BIT(2),
> +	/** @XE_VMA_OP_PREFETCH_STICKY_TT: Prefetch set sticky TT bit */
> +	XE_VMA_OP_PREFETCH_STICKY_TT	= BIT(3),
>  };
>  
>  /** enum xe_vma_subop - VMA sub-operation */
> 
> -- 
> 2.56.1
> 
