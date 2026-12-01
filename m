Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7B720606A33D
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 13:48:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kuc/AD3x
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 424D710E126;
	Tue,  1 Dec 2026 13:48:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 32C7210E126
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 13:48:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796132917; x=1827668917;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=7zPLuiFi0zvTSmZBwTNtq5s0QZD/VQHZBoWtP9kSPV8=;
 b=kuc/AD3xEycwp+x/607QODo4B/ksW6/QwbNIild1YsT9X7AvBPOmc3Ci
 lIe2Hl5ESjrAlEGeTUzSCAMjBRjfYi2TKm17qvCM3Q0PcY6j11AL1BcJR
 vLw1qXiPpa5i1ljbxxavNBayWA0qErYCMn2SdM303bgxqDU0tVRgLulzV
 3wR/2WtcqiXMN68fHX41VFTswvZAwtXDqoJfwuS4hyqSopbSPT2l+vr7k
 ygIwZp/RJX3CMLq5crk7QSqatxsktFjM4/Tut0xOx3stw/C1k8HqFhYtE
 veujZXYl5WuxJxNQuO+4FHf0uzYQQnjGRT4ogQvS7kN8BXn59IkixNM9e Q==;
X-CSE-ConnectionGUID: 66yvHEn+Q4uyGvNfwZ+orQ==
X-CSE-MsgGUID: kqErkGtoSui3uT/3hEMi0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4855550"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4855550"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:48:36 -0800
X-CSE-ConnectionGUID: aidOheLgQseLAWDl8NU5sg==
X-CSE-MsgGUID: Cq3T7uIAQnKMJvFBWkFHNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13474217"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 05:48:37 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:48:36 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 05:48:36 -0800
Received: from SA9PR02CU001.outbound.protection.outlook.com (40.93.196.64) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 05:48:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i657IGyqN045bl8o+6DjZD0lq3lfGU2xn/UDt3+7wpFqaNFsaseUtDtUg4AEQUjBwgS6XF1zg3xTi7FIyVhqO5sFjbcv2x14ut+WLLt62PybdNDPOco+nRribknewi/700k56yfPQfeRC8y27l/YwLYA6K92kA02FiefZ7l/SEOS+xUlw1jcIFu+po1zdX9gahQa5u84zOdQX1nJs/aUDcu0KcnCk/vksymK0JSOL08TwPObmgW2/rNrU3uyb3zI7BAzMPm5eE6x8yHlh4tBEj5qhTymd+mojQTAxzWoZ5v7n11wnxWtnDr/0dU1Ky5M26BoKUkbXdSTzOeTf4HF4Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7zPLuiFi0zvTSmZBwTNtq5s0QZD/VQHZBoWtP9kSPV8=;
 b=UMGwCH80lmo4fN4gxtsC0vg9SOkVG/zq8Ia4obzkMEXYf+5eXPQFzhOdx5ThLwBuz0mh16uxUi39rZiSkauITlVOKPa77mOVjtD/ROi4SK5UzQ+A98Lrz8hyscMW2id95rPlXZOARLprdhEtvZQOgSv+D+z9NnaqmQbyzd7LvQIz96vdQwiSez/vWA5kftVSi1VZDbxTgSUKSRqzpfIzllgBpSrCxECNc1qXm64CI1oLz2MCIJ/OhnYSexbcXuFdsl0uUsLNHCcEQiRe++Ha4Po9bCY/lOzC+7rVQpzEauhoMiu+gHgNpVYJwSZizWNAq4h48oDfhC4gGhUnitmqWw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 PH0PR11MB5829.namprd11.prod.outlook.com (2603:10b6:510:140::8) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.10; Tue, 1 Dec 2026 13:48:30 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 13:48:29 +0000
Date: Tue, 1 Dec 2026 08:48:25 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <riana.tauro@intel.com>, <anoop.c.vijay@intel.com>,
 <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH 0/2] Refactor to prepare for CRI media workaround
Message-ID: <aw7QKcQkZemPcZH5@intel.com>
References: <20261130215010.199139-4-stuart.summers@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261130215010.199139-4-stuart.summers@intel.com>
X-ClientProxiedBy: BYAPR01CA0039.prod.exchangelabs.com (2603:10b6:a03:94::47)
 To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|PH0PR11MB5829:EE_
X-MS-Office365-Filtering-Correlation-Id: ff5fbe88-75af-4478-c0e9-08df4fb1c7ab
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|18002099003|22082099003|6133799003|261009223027099003|261021123027099003|261021121427099003|261026140227099003|261022075727099003|261022105027099003|261028144727099003|56012099006|11063799006|10067099003|261102123227099003;
X-Microsoft-Antispam-Message-Info: TkaTzQ8GhMJg2fQLSrnSsoPWtbAl/KjFT/xur+ZvO/sb6R8k5mIq/sXyXzHkyx13IVbKpCYZnvxx0zYfAivlUj8B5tL44GQjHmTqdfvsoJnO13JPmzgc8aEdwNtSU4wkIh3KXL/Mm7z3pllVYIXTyRn/B5X5XHb0zjCPG6VlUJCzt+8cbMwLmLgx38oKt2qqTPCdS5sgiIHX9QJnyA9Pf1Rl+lI4b4BNTtHrR2ckroZMgcwy/28yfFzgrjOzn5gFPyq+r6QUBDMPzsio6Bd1kBP1PA+HZmwqrVHDrhz3JOPOsN0bTYKWmYSK6xjX3mXG9U4/CUi4ZvPWcWDkHkkboT8wy5nGLFdisWCtv65Kem8GSvFdZfI+QcFTVI2K2yJXc6cKz1R6t/yNXMOUTjavn3IAPjdXNLhuafbtwpcuUT2CLjit+82JUrx2inmdEzCpYX4IyZeIlh7VIpvNeTN6jKBNMstSteH820aM2jn8ubrn52NDVALIVMi/0k2u9ldqlQfjQ7o0KRV9OY5wUW2kgCLTrALxXdFdwKnIcmV4cMoTCJeXg3O4D8Rk7YpgVATjrtS/7QRF1MDXdEKPjpWlBRhnLURfn+wrukE2BSPl3sIyKOL+i5Z/iFUxY0L3Nva6
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(18002099003)(22082099003)(6133799003)(261009223027099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022075727099003)(261022105027099003)(261028144727099003)(56012099006)(11063799006)(10067099003)(261102123227099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?mdyNJtbePyRBpm4MXI7xipoEMk7vVjZ31z56b5SRBYQZcl9HL0ke3jib6FMZ?=
 =?us-ascii?Q?HMS9i+dvJ5k7l4CD2ELqKa0DV9EJFcJBwLdZ77K9DQdQw3JDl60pycTj/iIy?=
 =?us-ascii?Q?l1TCpD+nQZwv21Ggec7f02t1t+x9TwyVtXKXGmla/WNDnngsTARaQjNHhiAM?=
 =?us-ascii?Q?k8k1H6m5/w4dRIxwLdeIibuOl40Vdaeg5qET3JhEww1PiKEgF+9gtHHi6C+z?=
 =?us-ascii?Q?CTVFpvU4t7tuXk4CdnOm0ZtX8pyOOtH6tDcNi7VAxgn0u8ZXu84IFHpJmscb?=
 =?us-ascii?Q?BWc8achVACS4muD/15NXa0+HsQRuNCs7grQ1/t/o1Pr4/F0Ji0wcTZPLE4xz?=
 =?us-ascii?Q?HBGb4GDHmZekqy9k0oqB4eZY8wyKDpFb+vfHJGOD8GemRaWZamDksZRZaYP9?=
 =?us-ascii?Q?K/6U0sB9brsNmVvL5rSsvgwApu0ojqTcLTRmlrueHyClDj7Vvv4DegiM+nOT?=
 =?us-ascii?Q?Md63I9ofZxpxQdObecgfvtMXQ1SViqLflRqgV/3PurfnB5Mrl5vVAdOuYYAB?=
 =?us-ascii?Q?b6fbksJqXE0QutZWwCBBqqNeYW7fxUg8crGvVmSXF4YRjFCMPPH9/3uszan7?=
 =?us-ascii?Q?crgW1UIpL4LBcgblXlQeL16Lkkve21iGVBTBhqjaQETUVpWuV1tqdNmpcSJr?=
 =?us-ascii?Q?v2WRvGt4DcwtJ1qaIPD1usP25zdO/fGd+7CGyBK4HKc69Slq3cwtA4M+6oGF?=
 =?us-ascii?Q?lTD/lG/l6O1Qzzw9LqFtpDiWzMwb19PonnbEct2N0u1F5yEYpUGZMAHuWeN6?=
 =?us-ascii?Q?5iArhm70FIcXeyj7f+lZTYJM5+M90WhpIFfDUBgo/90aasbZj3kRPsrKMDKh?=
 =?us-ascii?Q?a+QUJ2aGUd78CFkkes6jBg6Aw/Voevvnw5usPacs/XhEsdS7eBUhPfmQhh59?=
 =?us-ascii?Q?tNjWAOBrS0SzSjg45yXI2HWldKraSELJ8UG8f/HpN3+nwmJsfOhhb6IcXj+q?=
 =?us-ascii?Q?36jF5MZu4bDmts71DzuuUTKKpOM4Njtk23jRrkXvLUupdQU9GWurPJOEVVOD?=
 =?us-ascii?Q?Ul7pXBRmHRW8zuMC1gaUQiIJjWzxsAI12Fwqi1C/6GCIddLmNjwu2uGzEIwc?=
 =?us-ascii?Q?FbSBv1oPsqLdZsQSR1AFLsaiqiiams4bj2crH9piR2daKCzJ0FwfeepOqEKg?=
 =?us-ascii?Q?jejVDSSUUyHAvu90Y4Jh+7s7vDISOSDIjT7qOBvzvJaYK5e5iXISP0YB1gtX?=
 =?us-ascii?Q?QYohwpPajVLSLC91862ecQqdvhkr59tDS9A2oceRjnmQ94fUXFW5MDKPVO5p?=
 =?us-ascii?Q?4CrgSOmuHs8XMWvYwNS0tseL8qIOIQIvI429hSPt0K3fsoVFQ0cP5FHQEZAN?=
 =?us-ascii?Q?8NjUzyepeQ9QxLLz1a1tnpBQoBB1xqR764Xi5w0PcP0nYUWP3Gm9I2ffUXWz?=
 =?us-ascii?Q?pXmFdmOQOIqerfOzMs9K9uBJn66kl1E/NsRYepFyHBFnrwDsC2dZ9bFhbtZ/?=
 =?us-ascii?Q?VtWRbt3EH9YQZy+LpLcUf0rrAqUe8cky6kDXFvEqTKAyRcHf5+PTKsc9AezG?=
 =?us-ascii?Q?XqJy60Qb7sTo03mXOGUtB8oLTNFOp4NRnH9I1aTIKrUeLDYuPC7D1/G/mFlR?=
 =?us-ascii?Q?2hjQXmaOdVdx/l2V0VGa+zLSxBR+QlitYch9McRj7tviM+yDSwItvLfFDPXe?=
 =?us-ascii?Q?jfQqJQNCe+DVJff5VKkFUtXABEUtwkJE5UOUlzduG+A7+qSrGtduIkE0CtQ/?=
 =?us-ascii?Q?CWUFi9ulfFYXa/g2chVrOvZ5AcEQfBat5iDAW38CT1SjpPS87HLfC4mL4tG4?=
 =?us-ascii?Q?B596z5xFiw=3D=3D?=
X-Exchange-RoutingPolicyChecked: JzOwTxa0TigykmjhnbwzcZ7W0jllGqhLhXjCX4qcYV9TZuWrQ2rAWSElWE0HC6hugS/i/M9sQBWislEj6GxKlcLGBu5GXjuxpuulWBhyHAm4mpVPS7lNFqStHF4denjKbbU7kOAe60EPmb06qjQH0D+1CIulUldd+3ae3MbJpViulYGTLn9DZH8ManFTk2GMZJndxaMdxrdanW66y/wh3JC4qKgtBGgySP8Y+4CJLWi7Uu0WglFOeEGePCQ9Pyzbnq9M68Dm0SnTwBiM1nM4BM52WhQXLgpr14r53A6RopxIaYAnfBqP+ZdbUowZJglDT6NKzOZd0mKP4cfUhkZYww==
X-MS-Exchange-CrossTenant-Network-Message-Id: ff5fbe88-75af-4478-c0e9-08df4fb1c7ab
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 13:48:28.9457 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ANdtTFfLLyT0d6KF0dGVBUK5NK4Cuk2WSFzfdoyyV1vPt1N7Y5XytIuGAuhz6GBzKWIhQNleK/0eR8DEuO2z0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5829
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Nov 30, 2026 at 09:50:10PM +0000, Stuart Summers wrote:
> This is a continuation of the original series posted in [1].
> These patches are in preparation for the larger series [2].
> 
> The first patch moves from a dynamic allocation of some of the
> sysctrl buffers to static allocation to avoid re-allocation in the
> resume path. The second patch moves the workaround initialization
> a little earlier in the driver for an easier hook here.
> 
> All of this was developed in collaboration with Claude Opus.
> 
> v2: Dropped the third patch from the original series for now - if
>     this turns out to be needed I'll repost with better justification.
>     Also removed the spurious comment in the code Rodrigo called out.

Thanks,
pushed to drm-xe-next

> 
> [1]: https://patchwork.freedesktop.org/series/177792/
> [2]: https://patchwork.freedesktop.org/series/179173/
> 
> Stuart Summers (2):
>   drm/xe/sysctrl: Use preallocated mailbox staging buffers
>   drm/xe: Process device OOB workarounds during early info init
> 
>  drivers/gpu/drm/xe/xe_device.c          |  3 --
>  drivers/gpu/drm/xe/xe_pci.c             |  9 ++++
>  drivers/gpu/drm/xe/xe_sysctrl_mailbox.c | 56 +++++++++----------------
>  drivers/gpu/drm/xe/xe_sysctrl_types.h   | 11 +++++
>  4 files changed, 40 insertions(+), 39 deletions(-)
> 
> -- 
> 2.43.0
> 
