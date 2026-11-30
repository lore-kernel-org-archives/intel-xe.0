Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4012606A33D
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 16:47:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=S+4iHSTF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6050810E93A;
	Mon, 30 Nov 2026 16:47:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 44D7E10F277
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 16:47:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796057242; x=1827593242;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=bz0jWEwnN3jjLCi2gIXDAqXh3zV2mjqLyD9yq/bmPs4=;
 b=S+4iHSTFpRHVEPTNvjtxxHCPPbSACVGxbFj4iNjTmg7fRFbWGeJKz51N
 HTLJVEi3ftQ0Jb63EvEaCtlsRHspq57mWi43ZSS/4BTXUHs0nuaonKxzP
 rDB93byYpawREeDSVdFbLdlyGgHZkmIh462Ptgr0qNcRmQ9DgDAVvnmvu
 vAb0SftbnosYVBeJxr8u/+fTS8YY/pG5c3zcmM/kaoFMJJW+kSfcufhau
 qnBm9noQHlz72loH6vXJI/4oNT3+ioDKeMru9pmtMZ/LF5aOQwXcjLhU5
 qYQ03vfNpeLJwpJSUadxdHCY5qfeEFaouSmUCSE4ve5aPkuQ3U38w+LL0 Q==;
X-CSE-ConnectionGUID: rE0ljDyWTlO+9R8N+5gtvA==
X-CSE-MsgGUID: vHjE6WynTA6dDoXCmNVg8g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4884991"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="4884991"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:47:22 -0800
X-CSE-ConnectionGUID: zDCEVIaPTbOy3TfbHXDf6w==
X-CSE-MsgGUID: 1Us4CaCcREKAm/kBaNP/tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; d="scan'208";a="13485022"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 08:47:22 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:47:20 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 08:47:20 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.34) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 08:47:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sQfYN/HiaM0uF4fTst9rCK0eeToqn7xi6SFAMn4XbtqZ3/vMpRgw9HZxyDHFD/7fc5mK3erAEQnwmccNgQjBHbJjP5ha+P2pBypHAT41kw2IuZzZJWgcinranHZ8MLHaNc0KusKlCoB8zyjUFQoNK7gmSrCnm4ObHpGoTITvMHtnji46rQsQsIaRXvJPj+mE2MazIfDb3Qssa/F9p5h3knoFbPMeI/qTjFNt6OXLzGvwLYyOYrg+PEaX29IluYRm85pXcVxsvCMUltmZbqN/GlLw0PucZ/ZVZm0Kq1HYSlZMRsUmt8xnc71quT4dndLmsCCl84RoJN9IQyFfBERfyA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bz0jWEwnN3jjLCi2gIXDAqXh3zV2mjqLyD9yq/bmPs4=;
 b=OVjABb5Vr7VXSeuFcWslVmA5z0vuZledruvFvActbs3KdIo0B8X0pPtdSJjeOvVy6kUxeutuWpfxR2uGaXr1H1MLqFqSF6twf/v888ssedIzUzijFCV7+8h1M7rJNI9Qh+cUxAP9jqaLGJTJI8VNDddqHLuIU6xrcEColbawKoD4tvynYmVkrtapOjmUh7oMm2OJxqdqxdqx//I6BCJgz8FKrWWW/0QV11gjNpLmpE0AwyvNAJKCJ1RY8tJ6AhKRTcnSfmVeMsoh2vcg6hQB/XZaQb2aUMRUAHnXRu70c5Yez6oxDrbMuYxtjjIK2WNWMZZpfvQA9XEqve6IcuGmwQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by IA4PR11MB9033.namprd11.prod.outlook.com (2603:10b6:208:566::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.6; Mon, 30 Nov
 2026 16:47:12 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 16:47:11 +0000
Date: Mon, 30 Nov 2026 08:47:09 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Raag Jadav <raag.jadav@intel.com>
Subject: Re: =?utf-8?B?4pyTIFhlLkNJLkZVTEw6IHN1Y2Nl?=
 =?utf-8?Q?ss_for_drm=2Fxe=2Fras?= =?utf-8?Q?=3A?= Distinguish between
 detailed and aggregate counters (rev4)
Message-ID: <20261130164709.GI6134@mdroper-desk1>
References: <20261123151727.2115677-1-raag.jadav@intel.com>
 <179576116758.97381.11975937377169679043@9ac1b63fe3ea>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <179576116758.97381.11975937377169679043@9ac1b63fe3ea>
X-ClientProxiedBy: SJ0PR13CA0208.namprd13.prod.outlook.com
 (2603:10b6:a03:2c3::33) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|IA4PR11MB9033:EE_
X-MS-Office365-Filtering-Correlation-Id: 6b96882e-888d-49ef-9025-08df4f019456
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|56012099006|10067099003|11063799006|261009221727099003|261021133027099003|261009221227099003|261021130227099003|261021123027099003|261022105027099003|261022113327099003|261009223027099003|261022115727099003|261026121527099003|261102123227099003|261009223327099003|261022075727099003|261021135927099003|261026135527099003|261021121427099003|261026130827099003|261026140227099003|261009220027099003|261028144727099003|4143699003|18002099003|22082099003|6133799003;
X-Microsoft-Antispam-Message-Info: CTnOfNlhWeXOVigiZGAlth2QNiKuS17leII8rbP0g1f0cjCL+H1BWe0KbrTFq2vO8HLD9k5vFu3t6RrRfLr8Cj44ia0tKECWByZ7rvRvMyqgcnphSa2eNsqRQUUQ2zWUrXXe9ER8Cq5KB5HyKGgxX+IY8YQo77aJWs/jIQd4ckAHLS1yMKdbq2tkyZmB0n87XpgK90Er88Tnb9KIPA9Xc/mlSynuvBSGNfdC+TaTyrkjdU72pd3fQkOd84Psfp14Mmoe8WTyvn4XmUUGDQpRBJSsyTnQJ+kJ2GWZxEV5MU02s7Q1oMXEQgHYajmqdq8m031GLL5ZiYa5tYIPoIl+r8s41wpUO6hoObZWPas8pWjq5kedREqy22D7HcnoT7Q3/CxGc5U67L51+ijLfrbUspXXGRQ/8VnU8l9YglfASelzNfjR8XsGKpQHewS+H88UzCMnPOPzpn9KKJcayIRDU+OHjXVFVw90q2gObn87u7gEdxbBovI14m8s/1TidjYRd1pE6CyHfUcY39XlmGKVIaJl7Ig87Y+BZnaXpVBG4Ixg/prGCPmQu8cj6TmDwpnzo8Wfhk/gqJKxj1OQ9C1x98UGx9toW24+fzMGVAErlnI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(56012099006)(10067099003)(11063799006)(261009221727099003)(261021133027099003)(261009221227099003)(261021130227099003)(261021123027099003)(261022105027099003)(261022113327099003)(261009223027099003)(261022115727099003)(261026121527099003)(261102123227099003)(261009223327099003)(261022075727099003)(261021135927099003)(261026135527099003)(261021121427099003)(261026130827099003)(261026140227099003)(261009220027099003)(261028144727099003)(4143699003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?Ho7n4jzsW1ekN7L7wB3cxgpVzUJf0NLxQmTbgcsoHVT7wcWz7lCuoBhXQtIJ?=
 =?us-ascii?Q?7Gin5EntRNWowCnXrxmZL9BV9zwuQSZFKZG9Lequyp009/7Q0D+zy/4xOmw2?=
 =?us-ascii?Q?aUzpWJH3CBBKS3RMFhgNIhgiMtlTr6AWfTL52BAbbzrLyxP289Qt7Ud8B+JP?=
 =?us-ascii?Q?LakbAxMylSy3H3yFRmnWt92yursnOea2wb5K3McnGJaDiWephoZ3AYZM6Se6?=
 =?us-ascii?Q?aUsAbiB/b7xQaJ/9nSFOPyEyXPpwcx/oG5jKuVbm8uw4ITHsfu/JwekfukHr?=
 =?us-ascii?Q?XnpG8vnEb4uj4RnVra7OGOv9sMur2XUESLk9K7gWkGnilPX/7VBOX/JQ0IVc?=
 =?us-ascii?Q?EPIZ1KDc40kyd8oTgqeN2UROTJYU1B6bAtWpv6TUcVOvTr7iZkWs+V8MJrhN?=
 =?us-ascii?Q?rDXUMHEyvhCTE9a5OZm8rhx8Ycu9FukdzOaFo+KcVFsrgAQqqKDgh/4Qg9oK?=
 =?us-ascii?Q?Z/U1j8PjRK2H3Bl4rRi5yfnyTq83PujaWxhEKyter5FvnMbV9Rr4Wju51GF2?=
 =?us-ascii?Q?ORGMmcwVpgIVDXoZn5UjyKfbv3jQPJN0quc6JiLskElvvo24J44xdYRNppSB?=
 =?us-ascii?Q?BtIf6Fatk19Vi0PZMCoN1F666QB9LkwpwUS069y1ha8gZkhyd7F0pzI1RYpc?=
 =?us-ascii?Q?PwlXwidmP8JL6e/923a1Nlzl04w/YPJ6zZ9vAIKVTThcowxQPZ+9GsITFE8I?=
 =?us-ascii?Q?/8wSing26ItmNW4qmpLWewR9FCAb8hEdZ7uWDBT+wBOsn93mFHV7HGWqN7IZ?=
 =?us-ascii?Q?jPVuss9rvsU2w5I0/aQ6ulYIAZGhl5HarR7RGmmKOXQNiGifIoZoBixGpRTK?=
 =?us-ascii?Q?ULXfi2E/GzyvAlheWJNv3QZ3ZW6kdC/hE6b4RlIDrqlOKZxiO+QViIvXoEbQ?=
 =?us-ascii?Q?op+nODxA5eH0+TfAYlqjPWvkszdJUYTxMeokL2kjAdNl2Pi3bWlY6XTkQxHg?=
 =?us-ascii?Q?mBpIijoJwVWZptDDoXpwe59d/VzYm12RmftMbcqS7MP3N19u+CZYLaMpbP0W?=
 =?us-ascii?Q?FVBOg7zIdzLEC5MGgcK9DX71EEuhBqAPUM+Ylm/rtZD14xhWRmTgPzWQb0nq?=
 =?us-ascii?Q?hPSZn+OlwPpv4erYnJSRTJsH7WxcfCmzj1s+83IYIXStwTcy5/1/1jg/M7nm?=
 =?us-ascii?Q?nq9zHnZoSCeo4bgaHTX05p6m0pIHFxXwTgpdChRXbr5JzyHvEg7KQK+czvK6?=
 =?us-ascii?Q?T7r4naDxRg0YHRwz9qSUMqQJx5VaySqkMbJ9r3QSZ0yVon6reP3ZUk1mqJEw?=
 =?us-ascii?Q?Fd22epHR5sinw3uW7nhJ4Ip7OYLOs2Iko2U5OJ2UNOYzg8W93kyMu3jmzcKU?=
 =?us-ascii?Q?tDy/eHYNmL7KLKppWaEzonhKNkbq+fjZIibYxGgVfMpsSDeZg7VjiTB7TBt7?=
 =?us-ascii?Q?d6KLjOyJXw0Z5Cp6v4Mh4gfj2i1t/kI0ke10wbopVShCCJejlzu0K5ugymQc?=
 =?us-ascii?Q?4nvdUjenX8MLNGzskxzqIbfWKbV2rUH4VbGnr2vkClBO8L4yBuL6Vg+XJyYm?=
 =?us-ascii?Q?rFXfp3J+H1q7QBkMWgmxPmcyZPWJfNLJCp+cBhZ5V6R21cM5uTiPUEnvfXhP?=
 =?us-ascii?Q?fHROXqZE1YCEzDEkqTi7oPhpkasrDGieOuxdA1U4pSxXT4ysz1pGs4HV0Q/I?=
 =?us-ascii?Q?H/QeS6KXzhM7NrHeBSfmTCwIlsfMpkNdMLGGSsfsTnnF79uZNq0AJHYSpRPH?=
 =?us-ascii?Q?iW9f8NoHt+ejWzxqPsHhJfeanCclPe8/d7tkyqkeVASFcHlFEDiQiIWhEkoN?=
 =?us-ascii?Q?Cc2F5uQugJBTcPMuSv7wTulTj1qN9bI=3D?=
X-Exchange-RoutingPolicyChecked: JGhtBl0LD1nWh5Ipii2LlfRGBnBvti9h4dNySX0vjVH3IB/2qFDJVN61/70kAMXE/hIgLngUbksUlRo7ZEMBXdrdl8KAm6p7EoM0A0HqD07xH4mq1YGAfKQF7ZZuT6peKBKH8HcVODkMc7jZvNENZyZZx3pbH+HJWKBIiWClbly6bUGOnd6m/R2u4DY7h4kbYflcF/ElG+69KXLd8CzIx0rP9ZLXvDa4HJZSTfnp9IorBe7Zv/y7fShIczY88Wcrv7Y6tgTVXG720eFTyZFm/bZNL3Jo71fVt5HVN4rRcH4rhNNi0ZDfundHjJvUcAMPHT32BhC4+kAHOd6XQe+AoA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6b96882e-888d-49ef-9025-08df4f019456
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 16:47:11.7143 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: SlVOhfTNjvCuo01JnT2UMv6UhBukPojdC63nep0oPCYLW2UoccfC+u2jKY3bhsidrJdBGBEOiwfo5/Z57rjrtiqk1UN0tBfwtIfuQLMbUlw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9033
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

On Fri, Nov 27, 2026 at 06:32:47AM -0000, Patchwork wrote:
> == Series Details ==
> 
> Series: drm/xe/ras: Distinguish between detailed and aggregate counters (rev4)
> URL   : https://patchwork.freedesktop.org/series/177428/
> State : success
> 
> == Summary ==
> 
> CI Bug Log - changes from xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5_FULL -> xe-pw-177428v4_FULL
> ====================================================
> 
> Summary
> -------
> 
>   **SUCCESS**
> 
>   No regressions found.

Applied to drm-xe-next.  Thanks for the patch and review.


Matt

> 
>   
> 
> Participating hosts (3 -> 3)
> ------------------------------
> 
>   No changes in participating hosts
> 
> New tests
> ---------
> 
>   New tests have been introduced between xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5_FULL and xe-pw-177428v4_FULL:
> 
> ### New IGT tests (1) ###
> 
>   * igt@kms_content_protection@srm@pipe-a-dp-2:
>     - Statuses : 1 fail(s)
>     - Exec time: [111.35] s
> 
>   
> 
> Known issues
> ------------
> 
>   Here are the changes found in xe-pw-177428v4_FULL that come from known issues:
> 
> ### IGT changes ###
> 
> #### Issues hit ####
> 
>   * igt@core_hotunplug@hotreplug-with-load:
>     - shard-bmg:          NOTRUN -> [ABORT][1] ([Intel XE#9841])
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-10/igt@core_hotunplug@hotreplug-with-load.html
> 
>   * igt@core_hotunplug@unplug-rescan:
>     - shard-bmg:          [PASS][2] -> [ABORT][3] ([Intel XE#9841]) +5 other tests abort
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-bmg-6/igt@core_hotunplug@unplug-rescan.html
>    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-4/igt@core_hotunplug@unplug-rescan.html
> 
>   * igt@kms_addfb_basic@invalid-smem-bo-on-discrete:
>     - shard-ptl:          NOTRUN -> [SKIP][4] ([Intel XE#3157])
>    [4]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_addfb_basic@invalid-smem-bo-on-discrete.html
> 
>   * igt@kms_async_flips@alternate-sync-async-flip:
>     - shard-bmg:          [PASS][5] -> [FAIL][6] ([Intel XE#3718] / [Intel XE#6078]) +2 other tests fail
>    [5]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-bmg-10/igt@kms_async_flips@alternate-sync-async-flip.html
>    [6]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-7/igt@kms_async_flips@alternate-sync-async-flip.html
> 
>   * igt@kms_async_flips@alternate-sync-async-flip@pipe-c-dp-1:
>     - shard-bmg:          NOTRUN -> [FAIL][7] ([Intel XE#6078])
>    [7]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-7/igt@kms_async_flips@alternate-sync-async-flip@pipe-c-dp-1.html
> 
>   * igt@kms_big_fb@linear-64bpp-rotate-90:
>     - shard-ptl:          NOTRUN -> [SKIP][8] ([Intel XE#5901]) +1 other test skip
>    [8]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_big_fb@linear-64bpp-rotate-90.html
> 
>   * igt@kms_big_fb@x-tiled-32bpp-rotate-90:
>     - shard-bmg:          NOTRUN -> [SKIP][9] ([Intel XE#2327]) +4 other tests skip
>    [9]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_big_fb@x-tiled-32bpp-rotate-90.html
>     - shard-lnl:          NOTRUN -> [SKIP][10] ([Intel XE#1407]) +1 other test skip
>    [10]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_big_fb@x-tiled-32bpp-rotate-90.html
> 
>   * igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-180-async-flip:
>     - shard-ptl:          NOTRUN -> [SKIP][11] ([Intel XE#5808]) +4 other tests skip
>    [11]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_big_fb@y-tiled-max-hw-stride-32bpp-rotate-180-async-flip.html
> 
>   * igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0:
>     - shard-bmg:          NOTRUN -> [SKIP][12] ([Intel XE#1124]) +9 other tests skip
>    [12]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-0.html
> 
>   * igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180-hflip-async-flip:
>     - shard-lnl:          NOTRUN -> [SKIP][13] ([Intel XE#1124]) +2 other tests skip
>    [13]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_big_fb@yf-tiled-max-hw-stride-32bpp-rotate-180-hflip-async-flip.html
> 
>   * igt@kms_bw@connected-linear-tiling-2-displays-target-1920x1080p:
>     - shard-ptl:          NOTRUN -> [SKIP][14] ([Intel XE#7679])
>    [14]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_bw@connected-linear-tiling-2-displays-target-1920x1080p.html
> 
>   * igt@kms_bw@connected-linear-tiling-3-displays-target-2560x1440p:
>     - shard-bmg:          NOTRUN -> [SKIP][15] ([Intel XE#7679])
>    [15]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@kms_bw@connected-linear-tiling-3-displays-target-2560x1440p.html
> 
>   * igt@kms_bw@linear-tiling-4-displays-target-2160x1440p:
>     - shard-bmg:          NOTRUN -> [SKIP][16] ([Intel XE#367])
>    [16]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_bw@linear-tiling-4-displays-target-2160x1440p.html
> 
>   * igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs:
>     - shard-ptl:          NOTRUN -> [SKIP][17] ([Intel XE#5822]) +6 other tests skip
>    [17]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_ccs@bad-rotation-90-4-tiled-dg2-rc-ccs.html
> 
>   * igt@kms_ccs@bad-rotation-90-4-tiled-lnl-ccs@pipe-c-dp-2:
>     - shard-bmg:          NOTRUN -> [SKIP][18] ([Intel XE#2652]) +3 other tests skip
>    [18]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_ccs@bad-rotation-90-4-tiled-lnl-ccs@pipe-c-dp-2.html
> 
>   * igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc:
>     - shard-bmg:          NOTRUN -> [SKIP][19] ([Intel XE#3432]) +1 other test skip
>    [19]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_ccs@crc-primary-suspend-4-tiled-mtl-rc-ccs-cc.html
> 
>   * igt@kms_ccs@crc-sprite-planes-basic-4-tiled-mtl-rc-ccs-cc:
>     - shard-lnl:          NOTRUN -> [SKIP][20] ([Intel XE#2887]) +3 other tests skip
>    [20]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_ccs@crc-sprite-planes-basic-4-tiled-mtl-rc-ccs-cc.html
> 
>   * igt@kms_ccs@random-ccs-data-4-tiled-dg2-rc-ccs-cc:
>     - shard-bmg:          NOTRUN -> [SKIP][21] ([Intel XE#2887]) +10 other tests skip
>    [21]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_ccs@random-ccs-data-4-tiled-dg2-rc-ccs-cc.html
> 
>   * igt@kms_cdclk@mode-transition:
>     - shard-bmg:          NOTRUN -> [SKIP][22] ([Intel XE#2724] / [Intel XE#7449])
>    [22]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_cdclk@mode-transition.html
> 
>   * igt@kms_chamelium_color@ctm-0-50:
>     - shard-bmg:          NOTRUN -> [SKIP][23] ([Intel XE#2325] / [Intel XE#7358]) +1 other test skip
>    [23]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_chamelium_color@ctm-0-50.html
> 
>   * igt@kms_chamelium_color@ctm-blue-to-red:
>     - shard-ptl:          NOTRUN -> [SKIP][24] ([Intel XE#5824])
>    [24]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_chamelium_color@ctm-blue-to-red.html
> 
>   * igt@kms_chamelium_color@ctm-negative:
>     - shard-lnl:          NOTRUN -> [SKIP][25] ([Intel XE#306] / [Intel XE#7358])
>    [25]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_chamelium_color@ctm-negative.html
> 
>   * igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt709-lut1d:
>     - shard-bmg:          NOTRUN -> [SKIP][26] ([Intel XE#7358]) +2 other tests skip
>    [26]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt709-lut1d.html
>     - shard-lnl:          NOTRUN -> [SKIP][27] ([Intel XE#7358])
>    [27]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_chamelium_color_pipeline@plane-fixed-matrix-yuv-rgb-bt709-lut1d.html
> 
>   * igt@kms_chamelium_edid@hdmi-mode-timings:
>     - shard-lnl:          NOTRUN -> [SKIP][28] ([Intel XE#373]) +1 other test skip
>    [28]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_chamelium_edid@hdmi-mode-timings.html
> 
>   * igt@kms_chamelium_frames@dp-crc-single:
>     - shard-bmg:          NOTRUN -> [SKIP][29] ([Intel XE#2252]) +5 other tests skip
>    [29]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@kms_chamelium_frames@dp-crc-single.html
>     - shard-ptl:          NOTRUN -> [SKIP][30] ([Intel XE#2252]) +3 other tests skip
>    [30]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_chamelium_frames@dp-crc-single.html
> 
>   * igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot:
>     - shard-bmg:          NOTRUN -> [SKIP][31] ([Intel XE#9671])
>    [31]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot.html
>     - shard-ptl:          NOTRUN -> [SKIP][32] ([Intel XE#9671])
>    [32]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_chamelium_hpd@hdmi-hpd-after-runtime-suspend-d3hot.html
> 
>   * igt@kms_content_protection@legacy@pipe-a-dp-1:
>     - shard-bmg:          NOTRUN -> [FAIL][33] ([Intel XE#3304])
>    [33]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-7/igt@kms_content_protection@legacy@pipe-a-dp-1.html
> 
>   * igt@kms_content_protection@lic-type-1:
>     - shard-bmg:          NOTRUN -> [SKIP][34] ([Intel XE#7642])
>    [34]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_content_protection@lic-type-1.html
> 
>   * igt@kms_content_protection@srm:
>     - shard-bmg:          NOTRUN -> [FAIL][35] ([Intel XE#1178] / [Intel XE#3304] / [Intel XE#7374]) +1 other test fail
>    [35]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_content_protection@srm.html
>     - shard-lnl:          NOTRUN -> [SKIP][36] ([Intel XE#7642])
>    [36]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_content_protection@srm.html
> 
>   * igt@kms_content_protection@uevent-hdcp14@pipe-a-dp-1:
>     - shard-bmg:          NOTRUN -> [FAIL][37] ([Intel XE#6707] / [Intel XE#7439])
>    [37]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-7/igt@kms_content_protection@uevent-hdcp14@pipe-a-dp-1.html
> 
>   * igt@kms_cursor_crc@cursor-offscreen-512x512:
>     - shard-lnl:          NOTRUN -> [SKIP][38] ([Intel XE#2321] / [Intel XE#7355])
>    [38]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_cursor_crc@cursor-offscreen-512x512.html
>     - shard-bmg:          NOTRUN -> [SKIP][39] ([Intel XE#2321] / [Intel XE#7355])
>    [39]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_cursor_crc@cursor-offscreen-512x512.html
> 
>   * igt@kms_cursor_crc@cursor-onscreen-128x42:
>     - shard-bmg:          NOTRUN -> [SKIP][40] ([Intel XE#2320]) +3 other tests skip
>    [40]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_cursor_crc@cursor-onscreen-128x42.html
> 
>   * igt@kms_cursor_crc@cursor-rapid-movement-32x32:
>     - shard-ptl:          NOTRUN -> [SKIP][41] ([Intel XE#5900])
>    [41]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_cursor_crc@cursor-rapid-movement-32x32.html
> 
>   * igt@kms_cursor_crc@cursor-sliding-max-size:
>     - shard-lnl:          NOTRUN -> [SKIP][42] ([Intel XE#1424]) +1 other test skip
>    [42]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_cursor_crc@cursor-sliding-max-size.html
> 
>   * igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy:
>     - shard-ptl:          NOTRUN -> [SKIP][43] ([Intel XE#5962]) +1 other test skip
>    [43]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_cursor_legacy@2x-flip-vs-cursor-legacy.html
> 
>   * igt@kms_cursor_legacy@flip-vs-cursor-legacy:
>     - shard-bmg:          [PASS][44] -> [FAIL][45] ([Intel XE#7809])
>    [44]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-bmg-1/igt@kms_cursor_legacy@flip-vs-cursor-legacy.html
>    [45]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-9/igt@kms_cursor_legacy@flip-vs-cursor-legacy.html
> 
>   * igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions:
>     - shard-ptl:          NOTRUN -> [SKIP][46] ([Intel XE#6035])
>    [46]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_cursor_legacy@short-busy-flip-before-cursor-atomic-transitions.html
> 
>   * igt@kms_dirtyfb@fbc-dirtyfb-ioctl:
>     - shard-bmg:          NOTRUN -> [SKIP][47] ([Intel XE#4210] / [Intel XE#7467])
>    [47]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_dirtyfb@fbc-dirtyfb-ioctl.html
> 
>   * igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train:
>     - shard-bmg:          NOTRUN -> [SKIP][48] ([Intel XE#9528])
>    [48]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train.html
>     - shard-lnl:          NOTRUN -> [SKIP][49] ([Intel XE#9528])
>    [49]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_dp_link_training@non-uhbr-mst-tbtalt-train.html
> 
>   * igt@kms_dp_link_training@non-uhbr-sst:
>     - shard-ptl:          NOTRUN -> [SKIP][50] ([Intel XE#9530])
>    [50]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_dp_link_training@non-uhbr-sst.html
> 
>   * igt@kms_dp_link_training@uhbr-mst-direct-train:
>     - shard-bmg:          NOTRUN -> [SKIP][51] ([Intel XE#9527])
>    [51]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_dp_link_training@uhbr-mst-direct-train.html
> 
>   * igt@kms_dp_linktrain_fallback@dsc-fallback:
>     - shard-bmg:          NOTRUN -> [SKIP][52] ([Intel XE#4331] / [Intel XE#7227])
>    [52]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_dp_linktrain_fallback@dsc-fallback.html
> 
>   * igt@kms_dsc@dsc-basic-ultrajoiner:
>     - shard-bmg:          NOTRUN -> [SKIP][53] ([Intel XE#8265]) +1 other test skip
>    [53]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@kms_dsc@dsc-basic-ultrajoiner.html
> 
>   * igt@kms_dsc@dsc-with-bpc:
>     - shard-lnl:          NOTRUN -> [SKIP][54] ([Intel XE#8265])
>    [54]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_dsc@dsc-with-bpc.html
> 
>   * igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner:
>     - shard-ptl:          NOTRUN -> [SKIP][55] ([Intel XE#5907]) +1 other test skip
>    [55]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_dsc@dsc-with-bpc-formats-ultrajoiner.html
> 
>   * igt@kms_flip@2x-modeset-vs-vblank-race:
>     - shard-lnl:          NOTRUN -> [SKIP][56] ([Intel XE#1421])
>    [56]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_flip@2x-modeset-vs-vblank-race.html
> 
>   * igt@kms_flip@flip-vs-expired-vblank@a-edp1:
>     - shard-lnl:          [PASS][57] -> [FAIL][58] ([Intel XE#301])
>    [57]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-lnl-5/igt@kms_flip@flip-vs-expired-vblank@a-edp1.html
>    [58]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-4/igt@kms_flip@flip-vs-expired-vblank@a-edp1.html
> 
>   * igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-64bpp-ytile-downscaling:
>     - shard-lnl:          NOTRUN -> [SKIP][59] ([Intel XE#7178] / [Intel XE#7351])
>    [59]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_flip_scaled_crc@flip-32bpp-ytile-to-64bpp-ytile-downscaling.html
> 
>   * igt@kms_flip_scaled_crc@flip-32bpp-yuv-linear-to-32bpp-yuv-linear-reflect-x:
>     - shard-bmg:          NOTRUN -> [SKIP][60] ([Intel XE#7179])
>    [60]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_flip_scaled_crc@flip-32bpp-yuv-linear-to-32bpp-yuv-linear-reflect-x.html
> 
>   * igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-16bpp-xtile-downscaling:
>     - shard-ptl:          NOTRUN -> [SKIP][61] ([Intel XE#7178]) +1 other test skip
>    [61]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-16bpp-xtile-downscaling.html
> 
>   * igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-upscaling:
>     - shard-bmg:          NOTRUN -> [SKIP][62] ([Intel XE#7178] / [Intel XE#7351]) +3 other tests skip
>    [62]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_flip_scaled_crc@flip-64bpp-yftile-to-16bpp-yftile-upscaling.html
> 
>   * igt@kms_frontbuffer_tracking@drrs-1p-primscrn-pri-shrfb-draw-blt:
>     - shard-ptl:          NOTRUN -> [SKIP][63] ([Intel XE#5800] / [Intel XE#6312]) +4 other tests skip
>    [63]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_frontbuffer_tracking@drrs-1p-primscrn-pri-shrfb-draw-blt.html
> 
>   * igt@kms_frontbuffer_tracking@drrs-2p-scndscrn-pri-indfb-draw-mmap-wc:
>     - shard-bmg:          NOTRUN -> [SKIP][64] ([Intel XE#2311]) +48 other tests skip
>    [64]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_frontbuffer_tracking@drrs-2p-scndscrn-pri-indfb-draw-mmap-wc.html
> 
>   * igt@kms_frontbuffer_tracking@drrs-2p-scndscrn-pri-shrfb-draw-blt:
>     - shard-lnl:          NOTRUN -> [SKIP][65] ([Intel XE#656] / [Intel XE#7905]) +11 other tests skip
>    [65]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_frontbuffer_tracking@drrs-2p-scndscrn-pri-shrfb-draw-blt.html
> 
>   * igt@kms_frontbuffer_tracking@drrs-rgb565-draw-render:
>     - shard-lnl:          NOTRUN -> [SKIP][66] ([Intel XE#6312] / [Intel XE#651]) +2 other tests skip
>    [66]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_frontbuffer_tracking@drrs-rgb565-draw-render.html
> 
>   * igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-cur-indfb-draw-render:
>     - shard-lnl:          NOTRUN -> [SKIP][67] ([Intel XE#6312]) +1 other test skip
>    [67]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-cur-indfb-draw-render.html
> 
>   * igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-spr-indfb-draw-mmap-wc:
>     - shard-bmg:          NOTRUN -> [SKIP][68] ([Intel XE#4141]) +11 other tests skip
>    [68]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@kms_frontbuffer_tracking@fbc-2p-scndscrn-spr-indfb-draw-mmap-wc.html
> 
>   * igt@kms_frontbuffer_tracking@fbc-argb161616f-draw-mmap-wc:
>     - shard-ptl:          NOTRUN -> [SKIP][69] ([Intel XE#7061] / [Intel XE#7356]) +1 other test skip
>    [69]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_frontbuffer_tracking@fbc-argb161616f-draw-mmap-wc.html
> 
>   * igt@kms_frontbuffer_tracking@fbcdrrs-1p-offscreen-pri-shrfb-draw-render:
>     - shard-ptl:          NOTRUN -> [SKIP][70] ([Intel XE#6312]) +4 other tests skip
>    [70]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_frontbuffer_tracking@fbcdrrs-1p-offscreen-pri-shrfb-draw-render.html
> 
>   * igt@kms_frontbuffer_tracking@fbcdrrshdr-2p-primscrn-cur-indfb-draw-render:
>     - shard-lnl:          NOTRUN -> [SKIP][71] ([Intel XE#7905]) +11 other tests skip
>    [71]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_frontbuffer_tracking@fbcdrrshdr-2p-primscrn-cur-indfb-draw-render.html
> 
>   * igt@kms_frontbuffer_tracking@fbcdrrshdr-2p-primscrn-spr-indfb-draw-render:
>     - shard-ptl:          NOTRUN -> [SKIP][72] ([Intel XE#5812]) +28 other tests skip
>    [72]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_frontbuffer_tracking@fbcdrrshdr-2p-primscrn-spr-indfb-draw-render.html
> 
>   * igt@kms_frontbuffer_tracking@hdr-1p-primscrn-spr-indfb-onoff:
>     - shard-lnl:          NOTRUN -> [SKIP][73] ([Intel XE#7865]) +8 other tests skip
>    [73]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_frontbuffer_tracking@hdr-1p-primscrn-spr-indfb-onoff.html
> 
>   * igt@kms_frontbuffer_tracking@psr-2p-primscrn-indfb-plflip-blt:
>     - shard-bmg:          NOTRUN -> [SKIP][74] ([Intel XE#2313]) +51 other tests skip
>    [74]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_frontbuffer_tracking@psr-2p-primscrn-indfb-plflip-blt.html
> 
>   * igt@kms_frontbuffer_tracking@psr-argb161616f-draw-render:
>     - shard-bmg:          NOTRUN -> [SKIP][75] ([Intel XE#7061] / [Intel XE#7356]) +2 other tests skip
>    [75]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@kms_frontbuffer_tracking@psr-argb161616f-draw-render.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-spr-indfb-draw-blt:
>     - shard-ptl:          NOTRUN -> [SKIP][76] ([Intel XE#7865]) +8 other tests skip
>    [76]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_frontbuffer_tracking@psrhdr-1p-primscrn-spr-indfb-draw-blt.html
> 
>   * igt@kms_frontbuffer_tracking@psrhdr-argb161616f-draw-mmap-wc:
>     - shard-bmg:          NOTRUN -> [SKIP][77] ([Intel XE#7061]) +1 other test skip
>    [77]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_frontbuffer_tracking@psrhdr-argb161616f-draw-mmap-wc.html
> 
>   * igt@kms_hdmi_audio_bw@audio-bw-hblank80:
>     - shard-lnl:          NOTRUN -> [SKIP][78] ([Intel XE#9312])
>    [78]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_hdmi_audio_bw@audio-bw-hblank80.html
> 
>   * igt@kms_hdr@brightness-with-hdr:
>     - shard-lnl:          NOTRUN -> [SKIP][79] ([Intel XE#3374] / [Intel XE#3544])
>    [79]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_hdr@brightness-with-hdr.html
>     - shard-bmg:          NOTRUN -> [SKIP][80] ([Intel XE#3544])
>    [80]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_hdr@brightness-with-hdr.html
> 
>   * igt@kms_joiner@basic-force-ultra-joiner:
>     - shard-bmg:          NOTRUN -> [SKIP][81] ([Intel XE#6911] / [Intel XE#7466]) +1 other test skip
>    [81]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_joiner@basic-force-ultra-joiner.html
> 
>   * igt@kms_joiner@invalid-modeset-force-ultra-joiner:
>     - shard-ptl:          NOTRUN -> [SKIP][82] ([Intel XE#6900])
>    [82]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_joiner@invalid-modeset-force-ultra-joiner.html
> 
>   * igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier-source-clamping:
>     - shard-ptl:          NOTRUN -> [SKIP][83] ([Intel XE#7283]) +1 other test skip
>    [83]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_plane@pixel-format-4-tiled-dg2-mc-ccs-modifier-source-clamping.html
> 
>   * igt@kms_plane@pixel-format-4-tiled-modifier@pipe-a-plane-5:
>     - shard-ptl:          NOTRUN -> [SKIP][84] ([Intel XE#8303]) +1 other test skip
>    [84]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_plane@pixel-format-4-tiled-modifier@pipe-a-plane-5.html
> 
>   * igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-5:
>     - shard-lnl:          NOTRUN -> [SKIP][85] ([Intel XE#8303]) +1 other test skip
>    [85]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-5.html
>     - shard-bmg:          NOTRUN -> [SKIP][86] ([Intel XE#8303]) +1 other test skip
>    [86]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_plane@pixel-format-x-tiled-modifier@pipe-b-plane-5.html
> 
>   * igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-cc-modifier:
>     - shard-lnl:          NOTRUN -> [SKIP][87] ([Intel XE#7283])
>    [87]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_plane@pixel-format-y-tiled-gen12-rc-ccs-cc-modifier.html
> 
>   * igt@kms_plane@pixel-format-y-tiled-modifier:
>     - shard-bmg:          NOTRUN -> [SKIP][88] ([Intel XE#7283]) +4 other tests skip
>    [88]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@kms_plane@pixel-format-y-tiled-modifier.html
> 
>   * igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y:
>     - shard-bmg:          NOTRUN -> [SKIP][89] ([Intel XE#8076])
>    [89]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_plane@planar-pixel-format-settings@nv12-tile4-src-y.html
> 
>   * igt@kms_plane_multiple@2x-tiling-none:
>     - shard-ptl:          NOTRUN -> [SKIP][90] ([Intel XE#4596] / [Intel XE#5854])
>    [90]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_plane_multiple@2x-tiling-none.html
> 
>   * igt@kms_plane_multiple@2x-tiling-y:
>     - shard-bmg:          NOTRUN -> [SKIP][91] ([Intel XE#5021] / [Intel XE#7377])
>    [91]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_plane_multiple@2x-tiling-y.html
>     - shard-lnl:          NOTRUN -> [SKIP][92] ([Intel XE#4596] / [Intel XE#5854])
>    [92]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_plane_multiple@2x-tiling-y.html
> 
>   * igt@kms_plane_multiple@tiling-y:
>     - shard-bmg:          NOTRUN -> [SKIP][93] ([Intel XE#5020] / [Intel XE#7348])
>    [93]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_plane_multiple@tiling-y.html
> 
>   * igt@kms_plane_scaling@plane-downscale-max-crc-rotation-180-x-tiled@pipe-b-dp-1-p010:
>     - shard-bmg:          NOTRUN -> [FAIL][94] ([Intel XE#9780]) +3 other tests fail
>    [94]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-7/igt@kms_plane_scaling@plane-downscale-max-crc-rotation-180-x-tiled@pipe-b-dp-1-p010.html
> 
>   * igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled:
>     - shard-bmg:          NOTRUN -> [SKIP][95] ([Intel XE#9779])
>    [95]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled.html
>     - shard-lnl:          NOTRUN -> [SKIP][96] ([Intel XE#9779])
>    [96]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_plane_scaling@plane-downscale-max-crc-y-tiled.html
> 
>   * igt@kms_pm_backlight@fade-with-suspend:
>     - shard-bmg:          NOTRUN -> [SKIP][97] ([Intel XE#7376] / [Intel XE#7760] / [Intel XE#870])
>    [97]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_pm_backlight@fade-with-suspend.html
> 
>   * igt@kms_pm_dc@dc5-psr:
>     - shard-bmg:          NOTRUN -> [SKIP][98] ([Intel XE#7794])
>    [98]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_pm_dc@dc5-psr.html
> 
>   * igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait:
>     - shard-lnl:          NOTRUN -> [SKIP][99] ([Intel XE#1439] / [Intel XE#3141] / [Intel XE#7383])
>    [99]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_pm_rpm@modeset-non-lpsp-stress-no-wait.html
> 
>   * igt@kms_psr2_sf@fbc-pr-overlay-plane-update-continuous-sf:
>     - shard-ptl:          NOTRUN -> [SKIP][100] ([Intel XE#7304])
>    [100]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_psr2_sf@fbc-pr-overlay-plane-update-continuous-sf.html
> 
>   * igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf:
>     - shard-lnl:          NOTRUN -> [SKIP][101] ([Intel XE#2893] / [Intel XE#4608] / [Intel XE#7304])
>    [101]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf.html
> 
>   * igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf@pipe-a-edp-1:
>     - shard-lnl:          NOTRUN -> [SKIP][102] ([Intel XE#4608])
>    [102]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf@pipe-a-edp-1.html
> 
>   * igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf@pipe-b-edp-1:
>     - shard-lnl:          NOTRUN -> [SKIP][103] ([Intel XE#4608] / [Intel XE#7304])
>    [103]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-exceed-fully-sf@pipe-b-edp-1.html
> 
>   * igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-sf@pipe-a-edp-1:
>     - shard-ptl:          NOTRUN -> [SKIP][104] ([Intel XE#5858])
>    [104]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-sf@pipe-a-edp-1.html
> 
>   * igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-sf@pipe-b-edp-1:
>     - shard-ptl:          NOTRUN -> [SKIP][105] ([Intel XE#5858] / [Intel XE#7304]) +1 other test skip
>    [105]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_psr2_sf@fbc-psr2-overlay-plane-move-continuous-sf@pipe-b-edp-1.html
> 
>   * igt@kms_psr2_sf@pr-overlay-plane-move-continuous-exceed-sf:
>     - shard-lnl:          NOTRUN -> [SKIP][106] ([Intel XE#2893] / [Intel XE#7304])
>    [106]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_psr2_sf@pr-overlay-plane-move-continuous-exceed-sf.html
> 
>   * igt@kms_psr2_sf@psr2-overlay-plane-move-continuous-sf:
>     - shard-bmg:          NOTRUN -> [SKIP][107] ([Intel XE#1489]) +5 other tests skip
>    [107]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_psr2_sf@psr2-overlay-plane-move-continuous-sf.html
> 
>   * igt@kms_psr@fbc-pr-dpms:
>     - shard-ptl:          NOTRUN -> [SKIP][108] ([Intel XE#1406]) +1 other test skip
>    [108]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_psr@fbc-pr-dpms.html
> 
>   * igt@kms_psr@fbc-psr2-basic:
>     - shard-bmg:          NOTRUN -> [SKIP][109] ([Intel XE#2234] / [Intel XE#2850]) +9 other tests skip
>    [109]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_psr@fbc-psr2-basic.html
>     - shard-lnl:          NOTRUN -> [SKIP][110] ([Intel XE#1406] / [Intel XE#7345])
>    [110]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_psr@fbc-psr2-basic.html
> 
>   * igt@kms_psr@fbc-psr2-basic@edp-1:
>     - shard-lnl:          NOTRUN -> [SKIP][111] ([Intel XE#1406] / [Intel XE#4609] / [Intel XE#7345])
>    [111]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_psr@fbc-psr2-basic@edp-1.html
> 
>   * igt@kms_psr@fbc-psr2-cursor-plane-move:
>     - shard-ptl:          NOTRUN -> [SKIP][112] ([Intel XE#1406] / [Intel XE#5835]) +1 other test skip
>    [112]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@kms_psr@fbc-psr2-cursor-plane-move.html
> 
>   * igt@kms_psr@psr2-primary-render:
>     - shard-bmg:          NOTRUN -> [SKIP][113] ([Intel XE#2234])
>    [113]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_psr@psr2-primary-render.html
> 
>   * igt@kms_rotation_crc@primary-rotation-270:
>     - shard-bmg:          NOTRUN -> [SKIP][114] ([Intel XE#3904] / [Intel XE#7342])
>    [114]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@kms_rotation_crc@primary-rotation-270.html
>     - shard-ptl:          NOTRUN -> [SKIP][115] ([Intel XE#5821])
>    [115]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_rotation_crc@primary-rotation-270.html
> 
>   * igt@kms_rotation_crc@primary-x-tiled-reflect-x-180:
>     - shard-ptl:          NOTRUN -> [SKIP][116] ([Intel XE#5813])
>    [116]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_rotation_crc@primary-x-tiled-reflect-x-180.html
> 
>   * igt@kms_sharpness_filter@invalid-filter-with-plane:
>     - shard-bmg:          NOTRUN -> [SKIP][117] ([Intel XE#6503]) +1 other test skip
>    [117]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_sharpness_filter@invalid-filter-with-plane.html
> 
>   * igt@kms_tiled_display@basic-test-pattern-with-chamelium:
>     - shard-bmg:          NOTRUN -> [SKIP][118] ([Intel XE#2509] / [Intel XE#7437])
>    [118]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html
>     - shard-lnl:          NOTRUN -> [SKIP][119] ([Intel XE#362] / [Intel XE#5848])
>    [119]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html
> 
>   * igt@kms_tv_load_detect@load-detect:
>     - shard-bmg:          NOTRUN -> [SKIP][120] ([Intel XE#2450] / [Intel XE#5857])
>    [120]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_tv_load_detect@load-detect.html
> 
>   * igt@kms_vrr@flipline@pipe-a-edp-1:
>     - shard-ptl:          [PASS][121] -> [FAIL][122] ([Intel XE#4227] / [Intel XE#7397]) +1 other test fail
>    [121]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-ptl-5/igt@kms_vrr@flipline@pipe-a-edp-1.html
>    [122]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@kms_vrr@flipline@pipe-a-edp-1.html
> 
>   * igt@kms_vrr@lobf:
>     - shard-bmg:          NOTRUN -> [SKIP][123] ([Intel XE#2168] / [Intel XE#7444])
>    [123]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@kms_vrr@lobf.html
>     - shard-lnl:          NOTRUN -> [SKIP][124] ([Intel XE#1499] / [Intel XE#9271])
>    [124]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_vrr@lobf.html
> 
>   * igt@kms_vrr@lobf@pipe-a-edp-1:
>     - shard-lnl:          NOTRUN -> [SKIP][125] ([Intel XE#7638] / [Intel XE#9271])
>    [125]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@kms_vrr@lobf@pipe-a-edp-1.html
> 
>   * igt@kms_vrr@seamless-rr-switch-virtual:
>     - shard-bmg:          NOTRUN -> [SKIP][126] ([Intel XE#1499] / [Intel XE#9271])
>    [126]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@kms_vrr@seamless-rr-switch-virtual.html
> 
>   * igt@xe_ccs@vm-bind-fault-mode-decompress:
>     - shard-lnl:          NOTRUN -> [SKIP][127] ([Intel XE#7644])
>    [127]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_ccs@vm-bind-fault-mode-decompress.html
> 
>   * igt@xe_compute@eu-busy-10s:
>     - shard-bmg:          NOTRUN -> [SKIP][128] ([Intel XE#6599])
>    [128]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@xe_compute@eu-busy-10s.html
> 
>   * igt@xe_configfs@survivability-mode:
>     - shard-ptl:          NOTRUN -> [SKIP][129] ([Intel XE#8428])
>    [129]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@xe_configfs@survivability-mode.html
> 
>   * igt@xe_evict@evict-beng-threads-large-multi-vm:
>     - shard-ptl:          NOTRUN -> [SKIP][130] ([Intel XE#5764]) +2 other tests skip
>    [130]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@xe_evict@evict-beng-threads-large-multi-vm.html
> 
>   * igt@xe_evict@evict-small-multi-queue-priority-cm:
>     - shard-bmg:          NOTRUN -> [SKIP][131] ([Intel XE#8370]) +2 other tests skip
>    [131]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_evict@evict-small-multi-queue-priority-cm.html
> 
>   * igt@xe_evict_ccs@evict-overcommit-standalone-instantfree-samefd:
>     - shard-lnl:          NOTRUN -> [SKIP][132] ([Intel XE#6540] / [Intel XE#688]) +2 other tests skip
>    [132]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_evict_ccs@evict-overcommit-standalone-instantfree-samefd.html
> 
>   * igt@xe_exec_balancer@no-exec-cm-parallel-userptr-rebind:
>     - shard-ptl:          NOTRUN -> [SKIP][133] ([Intel XE#7482]) +3 other tests skip
>    [133]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@xe_exec_balancer@no-exec-cm-parallel-userptr-rebind.html
> 
>   * igt@xe_exec_balancer@twice-parallel-basic:
>     - shard-lnl:          NOTRUN -> [SKIP][134] ([Intel XE#7482]) +4 other tests skip
>    [134]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_exec_balancer@twice-parallel-basic.html
> 
>   * igt@xe_exec_basic@multigpu-many-execqueues-many-vm-basic-defer-bind:
>     - shard-ptl:          NOTRUN -> [SKIP][135] ([Intel XE#5575] / [Intel XE#7484]) +2 other tests skip
>    [135]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@xe_exec_basic@multigpu-many-execqueues-many-vm-basic-defer-bind.html
> 
>   * igt@xe_exec_basic@multigpu-once-null-rebind:
>     - shard-bmg:          NOTRUN -> [SKIP][136] ([Intel XE#2322] / [Intel XE#7372]) +8 other tests skip
>    [136]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@xe_exec_basic@multigpu-once-null-rebind.html
> 
>   * igt@xe_exec_basic@multigpu-once-userptr:
>     - shard-lnl:          NOTRUN -> [SKIP][137] ([Intel XE#1392]) +2 other tests skip
>    [137]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_exec_basic@multigpu-once-userptr.html
> 
>   * igt@xe_exec_fault_mode@many-execqueues-multi-queue-userptr:
>     - shard-bmg:          NOTRUN -> [SKIP][138] ([Intel XE#8374]) +9 other tests skip
>    [138]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_exec_fault_mode@many-execqueues-multi-queue-userptr.html
> 
>   * igt@xe_exec_fault_mode@twice-multi-queue-userptr-invalidate-race:
>     - shard-lnl:          NOTRUN -> [SKIP][139] ([Intel XE#8374]) +3 other tests skip
>    [139]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_exec_fault_mode@twice-multi-queue-userptr-invalidate-race.html
> 
>   * igt@xe_exec_multi_queue@few-execs-basic:
>     - shard-lnl:          NOTRUN -> [SKIP][140] ([Intel XE#8364]) +7 other tests skip
>    [140]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_exec_multi_queue@few-execs-basic.html
> 
>   * igt@xe_exec_multi_queue@many-execs-close-fd:
>     - shard-ptl:          NOTRUN -> [SKIP][141] ([Intel XE#8364]) +8 other tests skip
>    [141]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@xe_exec_multi_queue@many-execs-close-fd.html
> 
>   * igt@xe_exec_multi_queue@two-queues-preempt-mode-basic-smem:
>     - shard-bmg:          NOTRUN -> [SKIP][142] ([Intel XE#8364]) +23 other tests skip
>    [142]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@xe_exec_multi_queue@two-queues-preempt-mode-basic-smem.html
> 
>   * igt@xe_exec_reset@cm-multi-queue-close-execqueues:
>     - shard-bmg:          NOTRUN -> [SKIP][143] ([Intel XE#8369]) +1 other test skip
>    [143]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_exec_reset@cm-multi-queue-close-execqueues.html
> 
>   * igt@xe_exec_reset@cm-multi-queue-gt-reset:
>     - shard-ptl:          NOTRUN -> [SKIP][144] ([Intel XE#8369])
>    [144]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@xe_exec_reset@cm-multi-queue-gt-reset.html
> 
>   * igt@xe_exec_reset@multi-queue-close-execqueues:
>     - shard-lnl:          NOTRUN -> [SKIP][145] ([Intel XE#8369]) +1 other test skip
>    [145]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_exec_reset@multi-queue-close-execqueues.html
> 
>   * igt@xe_exec_threads@threads-multi-queue-basic:
>     - shard-lnl:          NOTRUN -> [SKIP][146] ([Intel XE#8378]) +1 other test skip
>    [146]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_exec_threads@threads-multi-queue-basic.html
> 
>   * igt@xe_exec_threads@threads-multi-queue-hang-fd-userptr-invalidate-race:
>     - shard-bmg:          NOTRUN -> [SKIP][147] ([Intel XE#8378]) +5 other tests skip
>    [147]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_exec_threads@threads-multi-queue-hang-fd-userptr-invalidate-race.html
> 
>   * igt@xe_exec_threads@threads-multi-queue-mixed-many-groups-priority:
>     - shard-bmg:          NOTRUN -> [SKIP][148] ([Intel XE#8780]) +1 other test skip
>    [148]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@xe_exec_threads@threads-multi-queue-mixed-many-groups-priority.html
>     - shard-ptl:          NOTRUN -> [SKIP][149] ([Intel XE#8780])
>    [149]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@xe_exec_threads@threads-multi-queue-mixed-many-groups-priority.html
> 
>   * igt@xe_exec_threads@threads-multi-queue-mixed-shared-vm-userptr-rebind:
>     - shard-ptl:          NOTRUN -> [SKIP][150] ([Intel XE#8378]) +1 other test skip
>    [150]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@xe_exec_threads@threads-multi-queue-mixed-shared-vm-userptr-rebind.html
> 
>   * igt@xe_mmap@pci-membarrier-bad-object:
>     - shard-ptl:          NOTRUN -> [SKIP][151] ([Intel XE#5100] / [Intel XE#7408])
>    [151]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@xe_mmap@pci-membarrier-bad-object.html
> 
>   * igt@xe_multigpu_svm@mgpu-pagefault-basic:
>     - shard-bmg:          NOTRUN -> [SKIP][152] ([Intel XE#6964]) +2 other tests skip
>    [152]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_multigpu_svm@mgpu-pagefault-basic.html
>     - shard-lnl:          NOTRUN -> [SKIP][153] ([Intel XE#6964]) +1 other test skip
>    [153]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_multigpu_svm@mgpu-pagefault-basic.html
> 
>   * igt@xe_oa@non-zero-reason:
>     - shard-bmg:          NOTRUN -> [FAIL][154] ([Intel XE#7334]) +1 other test fail
>    [154]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_oa@non-zero-reason.html
> 
>   * igt@xe_page_reclaim@boundary-split:
>     - shard-bmg:          NOTRUN -> [SKIP][155] ([Intel XE#7793]) +2 other tests skip
>    [155]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_page_reclaim@boundary-split.html
> 
>   * igt@xe_pat@pat-sw-hw-reset-compare:
>     - shard-bmg:          NOTRUN -> [FAIL][156] ([Intel XE#7695])
>    [156]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@xe_pat@pat-sw-hw-reset-compare.html
> 
>   * igt@xe_pm@d3cold-mmap-system:
>     - shard-ptl:          NOTRUN -> [SKIP][157] ([Intel XE#5741])
>    [157]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@xe_pm@d3cold-mmap-system.html
> 
>   * igt@xe_pm@d3cold-multiple-execs:
>     - shard-bmg:          NOTRUN -> [SKIP][158] ([Intel XE#2284] / [Intel XE#7370])
>    [158]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-6/igt@xe_pm@d3cold-multiple-execs.html
> 
>   * igt@xe_pm@s4-basic:
>     - shard-ptl:          [PASS][159] -> [ABORT][160] ([Intel XE#9362]) +2 other tests abort
>    [159]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-ptl-6/igt@xe_pm@s4-basic.html
>    [160]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@xe_pm@s4-basic.html
> 
>   * igt@xe_pm@s4-mocs:
>     - shard-lnl:          [PASS][161] -> [ABORT][162] ([Intel XE#9362])
>    [161]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-lnl-3/igt@xe_pm@s4-mocs.html
>    [162]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-5/igt@xe_pm@s4-mocs.html
> 
>   * igt@xe_pm@vram-d3cold-threshold:
>     - shard-ptl:          NOTRUN -> [SKIP][163] ([Intel XE#5611] / [Intel XE#7456])
>    [163]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@xe_pm@vram-d3cold-threshold.html
> 
>   * igt@xe_pm_residency@gt-c6-freeze@gt0:
>     - shard-bmg:          NOTRUN -> [FAIL][164] ([Intel XE#9254]) +1 other test fail
>    [164]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_pm_residency@gt-c6-freeze@gt0.html
> 
>   * igt@xe_prefetch_fault@l2-prefetch-fault-svm:
>     - shard-bmg:          NOTRUN -> [SKIP][165] ([Intel XE#8815])
>    [165]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-5/igt@xe_prefetch_fault@l2-prefetch-fault-svm.html
>     - shard-ptl:          NOTRUN -> [SKIP][166] ([Intel XE#8815])
>    [166]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-2/igt@xe_prefetch_fault@l2-prefetch-fault-svm.html
> 
>   * igt@xe_pxp@pxp-stale-bo-exec-post-suspend:
>     - shard-bmg:          NOTRUN -> [SKIP][167] ([Intel XE#4733] / [Intel XE#7417]) +2 other tests skip
>    [167]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_pxp@pxp-stale-bo-exec-post-suspend.html
> 
>   * igt@xe_query@multigpu-query-gt-list:
>     - shard-bmg:          NOTRUN -> [SKIP][168] ([Intel XE#944]) +1 other test skip
>    [168]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_query@multigpu-query-gt-list.html
> 
>   * igt@xe_sriov_flr@flr-basic:
>     - shard-lnl:          NOTRUN -> [SKIP][169] ([Intel XE#7569])
>    [169]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_sriov_flr@flr-basic.html
> 
>   * igt@xe_vm@overcommit-fault-vram-lr-no-overcommit:
>     - shard-ptl:          NOTRUN -> [SKIP][170] ([Intel XE#9597])
>    [170]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@xe_vm@overcommit-fault-vram-lr-no-overcommit.html
> 
>   * igt@xe_wedged@wedged-at-any-timeout:
>     - shard-bmg:          NOTRUN -> [DMESG-WARN][171] ([Intel XE#8963])
>    [171]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_wedged@wedged-at-any-timeout.html
> 
>   
> #### Possible fixes ####
> 
>   * igt@kms_atomic_transition@plane-toggle-modeset-transition:
>     - shard-bmg:          [FAIL][172] ([Intel XE#8098] / [Intel XE#9561]) -> [PASS][173] +1 other test pass
>    [172]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-bmg-8/igt@kms_atomic_transition@plane-toggle-modeset-transition.html
>    [173]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-8/igt@kms_atomic_transition@plane-toggle-modeset-transition.html
> 
>   * igt@kms_flip@flip-vs-expired-vblank@b-edp1:
>     - shard-lnl:          [FAIL][174] ([Intel XE#301]) -> [PASS][175]
>    [174]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-lnl-5/igt@kms_flip@flip-vs-expired-vblank@b-edp1.html
>    [175]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-4/igt@kms_flip@flip-vs-expired-vblank@b-edp1.html
> 
>   * igt@kms_hdr@invalid-hdr:
>     - shard-bmg:          [SKIP][176] ([Intel XE#1503]) -> [PASS][177]
>    [176]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-bmg-9/igt@kms_hdr@invalid-hdr.html
>    [177]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-8/igt@kms_hdr@invalid-hdr.html
> 
>   * igt@xe_fault_injection@inject-fault-probe-function-xe_ggtt_init_early:
>     - shard-bmg:          [ABORT][178] ([Intel XE#9841]) -> [PASS][179] +3 other tests pass
>    [178]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-bmg-3/igt@xe_fault_injection@inject-fault-probe-function-xe_ggtt_init_early.html
>    [179]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-3/igt@xe_fault_injection@inject-fault-probe-function-xe_ggtt_init_early.html
> 
>   * igt@xe_pm@s4-basic:
>     - shard-lnl:          [ABORT][180] ([Intel XE#9362]) -> [PASS][181]
>    [180]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-lnl-5/igt@xe_pm@s4-basic.html
>    [181]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-lnl-7/igt@xe_pm@s4-basic.html
> 
>   * igt@xe_pm@s4-multiple-execs:
>     - shard-bmg:          [ABORT][182] ([Intel XE#9362]) -> [PASS][183]
>    [182]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-bmg-2/igt@xe_pm@s4-multiple-execs.html
>    [183]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-bmg-10/igt@xe_pm@s4-multiple-execs.html
> 
>   * igt@xe_pm@s4-vm-bind-userptr:
>     - shard-ptl:          [ABORT][184] ([Intel XE#9362]) -> [PASS][185]
>    [184]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5/shard-ptl-3/igt@xe_pm@s4-vm-bind-userptr.html
>    [185]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/shard-ptl-3/igt@xe_pm@s4-vm-bind-userptr.html
> 
>   
>   [Intel XE#1124]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1124
>   [Intel XE#1178]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1178
>   [Intel XE#1392]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1392
>   [Intel XE#1406]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1406
>   [Intel XE#1407]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1407
>   [Intel XE#1421]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1421
>   [Intel XE#1424]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1424
>   [Intel XE#1439]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1439
>   [Intel XE#1489]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1489
>   [Intel XE#1499]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1499
>   [Intel XE#1503]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/1503
>   [Intel XE#2168]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2168
>   [Intel XE#2234]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2234
>   [Intel XE#2252]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2252
>   [Intel XE#2284]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2284
>   [Intel XE#2311]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2311
>   [Intel XE#2313]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2313
>   [Intel XE#2320]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2320
>   [Intel XE#2321]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2321
>   [Intel XE#2322]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2322
>   [Intel XE#2325]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2325
>   [Intel XE#2327]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2327
>   [Intel XE#2450]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2450
>   [Intel XE#2509]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2509
>   [Intel XE#2652]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2652
>   [Intel XE#2724]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2724
>   [Intel XE#2850]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2850
>   [Intel XE#2887]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2887
>   [Intel XE#2893]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/2893
>   [Intel XE#301]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/301
>   [Intel XE#306]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/306
>   [Intel XE#3141]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3141
>   [Intel XE#3157]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3157
>   [Intel XE#3304]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3304
>   [Intel XE#3374]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3374
>   [Intel XE#3432]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3432
>   [Intel XE#3544]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3544
>   [Intel XE#362]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/362
>   [Intel XE#367]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/367
>   [Intel XE#3718]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3718
>   [Intel XE#373]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/373
>   [Intel XE#3904]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/3904
>   [Intel XE#4141]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4141
>   [Intel XE#4210]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4210
>   [Intel XE#4227]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4227
>   [Intel XE#4331]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4331
>   [Intel XE#4596]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4596
>   [Intel XE#4608]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4608
>   [Intel XE#4609]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4609
>   [Intel XE#4733]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/4733
>   [Intel XE#5020]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5020
>   [Intel XE#5021]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5021
>   [Intel XE#5100]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5100
>   [Intel XE#5575]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5575
>   [Intel XE#5611]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5611
>   [Intel XE#5741]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5741
>   [Intel XE#5764]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5764
>   [Intel XE#5800]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5800
>   [Intel XE#5808]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5808
>   [Intel XE#5812]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5812
>   [Intel XE#5813]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5813
>   [Intel XE#5821]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5821
>   [Intel XE#5822]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5822
>   [Intel XE#5824]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5824
>   [Intel XE#5835]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5835
>   [Intel XE#5848]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5848
>   [Intel XE#5854]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5854
>   [Intel XE#5857]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5857
>   [Intel XE#5858]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5858
>   [Intel XE#5900]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5900
>   [Intel XE#5901]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5901
>   [Intel XE#5907]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5907
>   [Intel XE#5962]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/5962
>   [Intel XE#6035]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6035
>   [Intel XE#6078]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6078
>   [Intel XE#6312]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312
>   [Intel XE#6503]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6503
>   [Intel XE#651]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/651
>   [Intel XE#6540]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6540
>   [Intel XE#656]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/656
>   [Intel XE#6599]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6599
>   [Intel XE#6707]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6707
>   [Intel XE#688]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/688
>   [Intel XE#6900]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6900
>   [Intel XE#6911]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6911
>   [Intel XE#6964]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/6964
>   [Intel XE#7061]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7061
>   [Intel XE#7178]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7178
>   [Intel XE#7179]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7179
>   [Intel XE#7227]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7227
>   [Intel XE#7283]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7283
>   [Intel XE#7304]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7304
>   [Intel XE#7334]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7334
>   [Intel XE#7342]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7342
>   [Intel XE#7345]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7345
>   [Intel XE#7348]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7348
>   [Intel XE#7351]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7351
>   [Intel XE#7355]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7355
>   [Intel XE#7356]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7356
>   [Intel XE#7358]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7358
>   [Intel XE#7370]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7370
>   [Intel XE#7372]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7372
>   [Intel XE#7374]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7374
>   [Intel XE#7376]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7376
>   [Intel XE#7377]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7377
>   [Intel XE#7383]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7383
>   [Intel XE#7397]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7397
>   [Intel XE#7408]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7408
>   [Intel XE#7417]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7417
>   [Intel XE#7437]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7437
>   [Intel XE#7439]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7439
>   [Intel XE#7444]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7444
>   [Intel XE#7449]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7449
>   [Intel XE#7456]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7456
>   [Intel XE#7466]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7466
>   [Intel XE#7467]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7467
>   [Intel XE#7482]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7482
>   [Intel XE#7484]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7484
>   [Intel XE#7569]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7569
>   [Intel XE#7638]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7638
>   [Intel XE#7642]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7642
>   [Intel XE#7644]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7644
>   [Intel XE#7679]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7679
>   [Intel XE#7695]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7695
>   [Intel XE#7760]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7760
>   [Intel XE#7793]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7793
>   [Intel XE#7794]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7794
>   [Intel XE#7809]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7809
>   [Intel XE#7865]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7865
>   [Intel XE#7905]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/7905
>   [Intel XE#8076]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8076
>   [Intel XE#8098]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8098
>   [Intel XE#8265]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8265
>   [Intel XE#8303]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8303
>   [Intel XE#8364]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364
>   [Intel XE#8369]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8369
>   [Intel XE#8370]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8370
>   [Intel XE#8374]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8374
>   [Intel XE#8378]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8378
>   [Intel XE#8428]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8428
>   [Intel XE#870]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/870
>   [Intel XE#8780]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8780
>   [Intel XE#8815]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8815
>   [Intel XE#8963]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/8963
>   [Intel XE#9254]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9254
>   [Intel XE#9271]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9271
>   [Intel XE#9312]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9312
>   [Intel XE#9362]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362
>   [Intel XE#944]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/944
>   [Intel XE#9527]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9527
>   [Intel XE#9528]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9528
>   [Intel XE#9530]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9530
>   [Intel XE#9561]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9561
>   [Intel XE#9597]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9597
>   [Intel XE#9671]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9671
>   [Intel XE#9779]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9779
>   [Intel XE#9780]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9780
>   [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841
> 
> 
> Build changes
> -------------
> 
>   * Linux: xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5 -> xe-pw-177428v4
> 
>   IGT_9204: 52e9317c945f97f29fbec75be29280fc7b00cf32 @ https://gitlab.freedesktop.org/drm/igt-gpu-tools.git
>   xe-6242-91d4e6d273671ae6821e97e2bebabaa0a553dde5: 91d4e6d273671ae6821e97e2bebabaa0a553dde5
>   xe-pw-177428v4: 177428v4
> 
> == Logs ==
> 
> For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-177428v4/index.html

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
