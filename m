Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8C8606A696
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 19:40:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sveq8F8E
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E69A310E7EE;
	Fri,  4 Dec 2026 19:40:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 33E2710EC67
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 19:40:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796413232; x=1827949232;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=nop0SvhEPE9ysNeB58qh89kcjNxNi9DqeyRwme78+98=;
 b=Sveq8F8EXkNTnq2SJCJGnJCJAi1NxMrBG+xeb92VosuPWbIaKQ9AK45j
 X05HcaaIILZa7k7XWoeG+Q2lrG0iKmSzAKkv788g778p6y7kgZxXZZkL6
 jIo4YTfVVtf9AkbY0KnuLqW+60WfYYl9IHPpvBTzI22yYWd+2nxH129Ep
 GXzZTHGScvq47X7xheoFlmcibhOMXj3sHRs9SZtDaxjMXK4rBo3QjCZP+
 GVH7a6LzdxBjOgGUVhD8LUCu737tkuOK7HE3sYer8RiT5SX8sYt+fxcDG
 AASaK9iYu/dQcdYvUlON7SbMNuE/OTX2Wf8zcvahC8mUQFuyAOzIl/W0E g==;
X-CSE-ConnectionGUID: J6RU8YdjQ9u6qZrxkNjkGA==
X-CSE-MsgGUID: GJLiWxgLTo2UUQYuz+Av8A==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5506470"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="5506470"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:40:31 -0800
X-CSE-ConnectionGUID: 2FcZ86jKTJ+yX40VclkbYw==
X-CSE-MsgGUID: drJIw75YTaGD+FMbiizcEg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="15911281"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 11:40:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:40:30 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 11:40:30 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.55) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 11:40:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E+jZi6OVVIc/eDwi/9WvmH82fR1/AAgh895p82S9GemJnwcE0tnxZIbBthuW3wBpNy9EREdqnEgDhOhC7IySUcbIqFPGYRJDLpBDM+o9qpzkpgSNswsyBomGJGkEcTYYDkorBWMSu+avcCiAtiLIJ6nPdwbJgvXgUnBzFJM3D2V2/XBOBAh0n9w1Htmm9BhuiL6EOjzXIzBha8jEmYq0HKqtff6tDLp7FNLV6uCbh/TfejQ0hxe+kf/X22L+flJpGnA6qkw1wK29kLY7O3Tgm8d5gBK9CP9qkudtvO33b+TdCX5sIj78VJmXbaKKRRL8633A/wRu63zgixFwy6T4xg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VP6zvEwr/9IKNM5BWYsjBUTP5mWYxoQd6gHO7Vmx/F8=;
 b=HyOhHnjszC+OV4tkrqQilsVJq57kBpDnEaBXwk2DdgS9L0gDea1hEK5IeE6bW+VTAUu0KXqFKsJAx5652EeX1YrDLrc1F4aS0NZnPN1YWinyMkRATyAU9i1eondXtFRFhmrkcbw2dJwE1txM1Tc253cF93QLeRWc4Mqf9OfFacKSxnP1z0QeGuqfZC78RkHFkZjHtjO0NpGosjcAlan1byfjMIhsmGd2CAB21zkMeB+uyHzXA4wDUuikncQusv0y6OR+klSTdDtnnsjlw4PzDIKSLKhYe23MhlgQc8Fk6KZp1vtQsAVZcDE/j5e01EoaURz9c2qRkKVOvsLoAHOVHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4787.namprd11.prod.outlook.com (2603:10b6:303:95::23)
 by SA3PR11MB8003.namprd11.prod.outlook.com (2603:10b6:806:2f7::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Fri, 4 Dec
 2026 19:40:28 +0000
Received: from CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd]) by CO1PR11MB4787.namprd11.prod.outlook.com
 ([fe80::e7eb:a872:53d1:21fd%4]) with mapi id 15.21.0688.011; Fri, 4 Dec 2026
 19:40:28 +0000
Date: Fri, 4 Dec 2026 11:40:26 -0800
From: Matthew Brost <matthew.brost@intel.com>
To: "Summers, Stuart" <stuart.summers@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: Re: [PATCH] drm/xe: Remove the 256G VRAM limit in the identity map
Message-ID: <axMXKgdW8BE8kLly@gsse-cloud1.jf.intel.com>
References: <20261202174137.3331767-1-matthew.brost@intel.com>
 <40692cf6e1941a54580b80b971421f0a1a216ce0.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <40692cf6e1941a54580b80b971421f0a1a216ce0.camel@intel.com>
X-ClientProxiedBy: MW4PR03CA0248.namprd03.prod.outlook.com
 (2603:10b6:303:b4::13) To CO1PR11MB4787.namprd11.prod.outlook.com
 (2603:10b6:303:95::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4787:EE_|SA3PR11MB8003:EE_
X-MS-Office365-Filtering-Correlation-Id: 306111a6-64d8-402a-cfa6-08df523e7302
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|1800799024|23010399003|261026121527099003|11063799006|10067099003|56012099006|261022075727099003|261009221227099003|261021121427099003|261022113327099003|261102123227099003|261021123027099003|261009223027099003|18002099003|22082099003|4143699003;
X-Microsoft-Antispam-Message-Info: nJwKRxU7G5u3PsKbJ6CcpFyY6IJS0x7j/rgJukr513yUYEVykqw/kHNnyQKSkr0GLDO8B/RHh/Ncjsp//TOJVml3rUJBVU4c6RGyX/3kv06r/8RHkM9uMb+BL8Ut3qLwC5Aujly/uRkKYbFr/bZdiWhlqiBmm23VnWnltWbQCEwVQvyeZ4aM88x8NJNYiEiQELc4ALl7lO0JwwXTPN3N/ODxUR4JdAdLYuEUXFTTZO1/B7621OBCd3NSAR41VLVpibebNpvjKy7423uHxv7nj+8mViRfoImMJwU8lU9xjjduA47y+g9BqTh9ekjTY1HvZ9uBFH6DjY91pK7IDmzSmsOTwDR/zVO1VYotkV4almvr5wx7aq0U4r3/APa5D8LpCsQluswoQdg8IKeUrVhRXM4ozFe9v90vsIoKer+cVHZMhMeBBg13SnTS8gltLc/MLpGjc0FqrGkWan6hT9t4MDBGYvrW7kXyEsmYkqLf5h7q6CsOHMN6WlZ3ts1WqDMp5mvzaeeFxhs4USvdeayyf6KJ3gd6OsM+jGyvWjoXU0b8mLYkipqmEkVgw7pGBsZeY1YWJ2FF5u1wPuguoRFhrmnmVrqecReEHY07WA7k2+w/j4IP2TjW8iQ+QUHW9PCZZjRr5dWZ21wd/HtVaiW/HzLveSK6CNoVpl4bDZmDAVA=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4787.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(1800799024)(23010399003)(261026121527099003)(11063799006)(10067099003)(56012099006)(261022075727099003)(261009221227099003)(261021121427099003)(261022113327099003)(261102123227099003)(261021123027099003)(261009223027099003)(18002099003)(22082099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?6oF9aDNARsxDUAYtr2tTIoZH5rCTKwSg9IaRqxM/yBzWYMdm08WIgf2+TP?=
 =?iso-8859-1?Q?j+JiaJFQgsOGpVNw/3rKRp0vFubqvTn0OXEkM1gVWxkp2Nym4WdReDPk+R?=
 =?iso-8859-1?Q?hqbZLjp4kPpo2vFc6/NwrTPct67uRKduVxVxLX4HtNnP81YG8ymBvONeSa?=
 =?iso-8859-1?Q?0oOxjCvm+nuAD9z1+Mq5c6kHUtCmbwZI4GEpFfKcqjQAjtkxdi6xRahKkB?=
 =?iso-8859-1?Q?JlY0qimAkIac44SLQm/B94YNVylyqcjfjM3F2iEKd9F6DDO1qXpYpNCjGd?=
 =?iso-8859-1?Q?njXUlwzE60KkT+e53M5YK327sq1cj8oYphZVAdQhj+CAR0g+Klta3ItiEY?=
 =?iso-8859-1?Q?9cPEHx2S9+y4b3DOXl0/7PEFAtPQsoYBNLfYO1Vbm8Rr8UjVDi8fMJ3NZU?=
 =?iso-8859-1?Q?S1Y4Zo6WtBZgdr2KgVIlCb4lsd1YFu2q0ouUUywvjrWDRdkxNP/TuaAsAd?=
 =?iso-8859-1?Q?XQ+7vkjpjk3T3VXgrzjMh3tHumR95D8uhlDb2RjuCIJac/j2+zFmNCvbNF?=
 =?iso-8859-1?Q?tlllM4gGgQTfdBgr1W5wl+7wm1gmRVHjWK8MAAtn1kYYKrqaEg07IGlfNa?=
 =?iso-8859-1?Q?V8ZoSf8X7Ag81E16d6EYWKEbz0xujDhxwqGamMgfT1GTX4C3T2Ahy58TrK?=
 =?iso-8859-1?Q?y10Gd2SQR6Jpb4WkxS9avqJZihO265XVEgxrbE98F5e1c9LXt3XzUcOhlW?=
 =?iso-8859-1?Q?ETg2cLfYhslyQia8hSgPRXE/j6XweImBA5AbY3XF1xbpMeZ6H7TmlML00P?=
 =?iso-8859-1?Q?9IykuxWxgIGETkzfjvI4tdxKZ7w+Ft8rNdO2xa43cEC8i4jxSKTz/FfvvI?=
 =?iso-8859-1?Q?t9Qz0mUsxsnCt6lFxikTSXABk1NMySBwtw1nuNLFkxH1YT4iX3bgArzC+U?=
 =?iso-8859-1?Q?UdSPnpLLhHLE864bFY/PI3emLlTAmxusI/QXdNMJs1IcwIPyBJQZIOiV9O?=
 =?iso-8859-1?Q?DJTntiV2jcPnT2CYeRkCQ3w+pSEiMyfWLqID7HGNsmTOAPQvGL4NuJbAsd?=
 =?iso-8859-1?Q?B+r8vHtUnkM5p/dAwXKZffKTb3YNxkKJLcwy4i02l44WF/kU/6YhUNC4iG?=
 =?iso-8859-1?Q?Dd6QpmifIoQEHzYVhfmGo1tnVRY7FFVYpIE6I7jiVbPjT+dNF8RjU/CtaH?=
 =?iso-8859-1?Q?fpyX5TeQFgQPaGE7ldZHSt6nTSmL8KqXpFwNd5oYGdS/DO9nNCEAJYGcpu?=
 =?iso-8859-1?Q?ID0mh3YsCVyE9QwedPEP8vykmZhkR+z3tqg+XWMIshNghexABJhpnWFU66?=
 =?iso-8859-1?Q?fSGTRnMx88vpG9fmJTCali7LPgIpWEMH5FdP8O7tQmTIE7xEDyDxu+dVcj?=
 =?iso-8859-1?Q?ocyI2MvGmRjlBSBbDcvTyJWH5V353sF71xRYFVoDL0TeMKCzeJujMDZ5Wx?=
 =?iso-8859-1?Q?0tLC4uHOR8hFu3j0LuhfHAkJzX3/ohvOiNUdQlmQ4bqppXurpcuuJHVktc?=
 =?iso-8859-1?Q?RaR+SKFIhDyAvpQ+oFzoKrYCLeltv5c0r1nOSqVKOkwaDoozKJv3H3UVJN?=
 =?iso-8859-1?Q?TGz+qit9xEzPsd8khietqAUHL5mpHshaZ8jCkv1/C5GnvKzmvG6iGSiJqG?=
 =?iso-8859-1?Q?3Ff/Zpf4Cf0O5gyKWjDwj2ou26Jxxt7BPhgP8oJo0WGwGBrkoFOcKzEXVZ?=
 =?iso-8859-1?Q?/kEQQ93n7dO6i4tmA/jCpO6wmbnUjyHAUBcKM93kl+JrEKhdDStdEj87Go?=
 =?iso-8859-1?Q?IeJGBvwbL+hVXFZdiOTTEm+rNfN60xC4E9b3i1VI7ROKz13LuN66NlI1Hm?=
 =?iso-8859-1?Q?MUL0lUOCs+vuM/HSnCpeww6lb/RXX3rWfjjhLsfAmIN5jsyTbdMMWp+peQ?=
 =?iso-8859-1?Q?Y3a4u1i9hofV8gW9Y1QhMBXXXoxseso=3D?=
X-Exchange-RoutingPolicyChecked: O6Rm+MhTTvTBpAhypNi9YJ9ptQo4xEeLjB6HRW5T+K1bTWZxXw9DUoWRQ6GiL+KW+IM9zFvFy1ErO0rBAbxBLjrWSc2gFBzlYb2jG6WGKrdCVZtKAGNMt9myjYT29+OTUbccUObbzwHOcsplMHmDmz19KLmLAnTATw+N/6Nh5jXOzrTLY6C/G9ug+ewaPm9k8NPa0rw0MXcaaQYwGmVAhg+xl0iuVdnMj5CRRMyZPGxow2+lujD6v15YJdzserxtfyqwtX3LFACq5vS+X4DfvU7WSbb3F8wDRX8H+Vug7uX9mNsVcqB+eibain+8fBfGEpSwb7HQ4G1yah+/7jeg+A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 306111a6-64d8-402a-cfa6-08df523e7302
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4787.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 19:40:28.2674 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: RPaR2dZCDaGvSS5gSnFX8svnAzn1eT56NAhMtsVBXZ+16xz461kHaleH0jqEwLrpO0vJ5dwpCxfHhUasnMSIPA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB8003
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
X-Spam-Status: No, score=-16.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Fri, Dec 04, 2026 at 12:02:46PM -0700, Summers, Stuart wrote:
> On Wed, 2026-12-02 at 09:41 -0800, Matthew Brost wrote:
> > Dynamically allocate additional migration VM level-2 pages (1 GB leaf
> > entries), allowing the identity map to support an arbitrary amount of
> > VRAM instead of being limited to 256G.
> > 
> > Signed-off-by: Matthew Brost <matthew.brost@intel.com>
> 
> Ok yeah I looked over the patch and it looks good to me. Also gives
> confidence that CI is passing and we've had some additional outside
> testing done of this for some specific cases.
> 
> Thanks for the change Matt!
> Reviewed-by: Stuart Summers <stuart.summers@intel.com>
> 

Thanks - pushed.

Matt

> > ---
> >  drivers/gpu/drm/xe/xe_migrate.c | 83 ++++++++++++++++++++++++++-----
> > --
> >  1 file changed, 65 insertions(+), 18 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/xe_migrate.c
> > b/drivers/gpu/drm/xe/xe_migrate.c
> > index 23575f9dc651..45096d3db817 100644
> > --- a/drivers/gpu/drm/xe/xe_migrate.c
> > +++ b/drivers/gpu/drm/xe/xe_migrate.c
> > @@ -265,7 +265,11 @@ struct xe_migrate {
> >  #define NUM_PT_SLOTS 48
> >  #define LEVEL0_PAGE_TABLE_ENCODE_SIZE SZ_2M
> >  #define MAX_NUM_PTE 512
> > -#define IDENTITY_OFFSET 256ULL
> > +/*
> > + * VRAM identity map starts at 512GiB, i.e. level-3 PDE 1. Each
> > 512GiB chunk
> > + * uses a dedicated level-2 PT, appended after NUM_PT_SLOTS in the
> > PT BO.
> > + */
> > +#define IDENTITY_OFFSET 512ULL
> >  
> >  /*
> >   * Although MI_STORE_DATA_IMM's "length" field is 10-bits, 0x3FE is
> > the largest
> > @@ -370,9 +374,24 @@ static u64 xe_migrate_vram_ofs(struct xe_device
> > *xe, u64 addr, bool is_comp_pte)
> >         return addr + (identity_offset << xe_pt_shift(2));
> >  }
> >  
> > +static u32 xe_migrate_identity_num_l2_pts(struct xe_device *xe)
> > +{
> > +       u64 num_gb;
> > +
> > +       if (!IS_DGFX(xe))
> > +               return 0;
> > +
> > +       num_gb =
> > DIV_ROUND_UP_ULL(xe_vram_region_actual_physical_size(xe->mem.vram),
> > +                                 SZ_1G);
> > +       if (GRAPHICS_VER(xe) >= 20 && xe_device_has_flat_ccs(xe))
> > +               num_gb *= 2;
> > +
> > +       return DIV_ROUND_UP_ULL(num_gb, MAX_NUM_PTE);
> > +}
> > +
> >  static void xe_migrate_program_identity(struct xe_device *xe, struct
> > xe_vm *vm, struct xe_bo *bo,
> > -                                       u64 map_ofs, u64 vram_offset,
> > u16 pat_index, u64 pt_2m_ofs,
> > -                                       u64 pt_4k_ofs)
> > +                                       u64 l2_pt_ofs, u64
> > vram_offset, u16 pat_index,
> > +                                       u64 pt_2m_ofs, u64 pt_4k_ofs)
> >  {
> >         struct xe_vram_region *vram = xe->mem.vram;
> >         resource_size_t dpa_base = xe_vram_region_dpa_base(vram);
> > @@ -381,7 +400,8 @@ static void xe_migrate_program_identity(struct
> > xe_device *xe, struct xe_vm *vm,
> >         u64 vram_limit = xe_vram_region_usable_size(vram) + dpa_base;
> >         u32 level = 2;
> >  
> > -       ofs = map_ofs + XE_PAGE_SIZE * level + vram_offset * 8;
> > +       /* Identity level-2 PTs are contiguous, so this may span
> > several PTs */
> > +       ofs = l2_pt_ofs + (vram_offset - IDENTITY_OFFSET) * 8;
> >         flags = vm->pt_ops->pte_encode_addr(xe, 0, pat_index, level,
> >                                             true, 0);
> >  
> > @@ -434,6 +454,7 @@ static int xe_migrate_pt_bo_alloc(struct xe_tile
> > *tile, struct xe_migrate *m,
> >  {
> >         struct xe_bo *bo, *batch = tile->mem.kernel_bb_pool->bo;
> >         u32 num_entries = NUM_PT_SLOTS;
> > +       u32 num_identity_pts = xe_migrate_identity_num_l2_pts(vm-
> > >xe);
> >  
> >         /* Can't bump NUM_PT_SLOTS too high */
> >         BUILD_BUG_ON(NUM_PT_SLOTS > SZ_2M/XE_PAGE_SIZE);
> > @@ -443,8 +464,12 @@ static int xe_migrate_pt_bo_alloc(struct xe_tile
> > *tile, struct xe_migrate *m,
> >         /* Need to be sure everything fits in the first PT, or create
> > more */
> >         xe_tile_assert(tile, m->batch_base_ofs + xe_bo_size(batch) <
> > SZ_2M);
> >  
> > +       /* Level-3 PDE 0 is used for the kernel mappings */
> > +       xe_tile_assert(tile, num_identity_pts < MAX_NUM_PTE);
> > +
> >         bo = xe_bo_create_pin_map(vm->xe, tile, vm,
> > -                                 num_entries * XE_PAGE_SIZE,
> > +                                 num_entries * XE_PAGE_SIZE +
> > +                                 round_up((u64)num_identity_pts *
> > XE_PAGE_SIZE, SZ_64K),
> >                                   ttm_bo_type_kernel,
> >                                   XE_BO_FLAG_VRAM_IF_DGFX(tile) |
> >                                   XE_BO_FLAG_PAGETABLE, exec);
> > @@ -469,9 +494,10 @@ static void xe_migrate_prepare_vm(struct xe_tile
> > *tile, struct xe_migrate *m,
> >         u32 map_ofs, level, i;
> >         struct xe_bo *bo = m->pt_bo, *batch = tile-
> > >mem.kernel_bb_pool->bo;
> >         u64 entry;
> > +       u64 pt_slots_end = NUM_PT_SLOTS * XE_PAGE_SIZE;
> >  
> >         /* PT44..PT47 reserved for 4K and 2M identity map */
> > -       u64 l1_pt_ofs = xe_bo_size(bo) - 5 * XE_PAGE_SIZE;
> > +       u64 l1_pt_ofs = pt_slots_end - 5 * XE_PAGE_SIZE;
> >  
> >         entry = vm->pt_ops->pde_encode_bo(bo, l1_pt_ofs);
> >         xe_pt_write(xe, &xe_vm_pt_root(vm, id)->bo->vmap, 0, entry);
> > @@ -567,15 +593,37 @@ static void xe_migrate_prepare_vm(struct
> > xe_tile *tile, struct xe_migrate *m,
> >                   | XE_PTE_NULL);
> >         m->cleared_mem_ofs = (255ULL << xe_pt_shift(level));
> >  
> > -       /* Identity map the entire vram at 256GiB offset */
> > +       /* Identity map the entire vram at 512GiB offset */
> >         if (IS_DGFX(xe)) {
> > -               u64 pt46_ofs = xe_bo_size(bo) - 2 * XE_PAGE_SIZE;
> > +               u64 pt44_ofs = pt_slots_end - 4 * XE_PAGE_SIZE;
> > +               u64 pt45_ofs = pt_slots_end - 3 * XE_PAGE_SIZE;
> > +               u64 pt46_ofs = pt_slots_end - 2 * XE_PAGE_SIZE;
> > +               u64 pt47_ofs = pt_slots_end - XE_PAGE_SIZE;
> > +               u32 num_identity_pts =
> > xe_migrate_identity_num_l2_pts(xe);
> >                 resource_size_t actual_phy_size =
> > xe_vram_region_actual_physical_size(xe->mem.vram);
> > +               u64 identity_pts_ofs = pt_slots_end;
> > +
> > +               xe_tile_assert(tile, num_level >= 3);
> > +               xe_tile_assert(tile, xe_bo_size(bo) >=
> > identity_pts_ofs +
> > +                              (u64)num_identity_pts * XE_PAGE_SIZE);
> > +
> > +               /* Hook identity level-2 PTs into level-3 PDEs
> > 1..num_identity_pts */
> > +               for (i = 0; i < num_identity_pts; i++) {
> > +                       u32 idx = IDENTITY_OFFSET / MAX_NUM_PTE + i;
> > +
> > +                       entry = vm->pt_ops->pde_encode_bo(bo,
> > identity_pts_ofs +
> > +                                                         (u64)i *
> > XE_PAGE_SIZE);
> > +                       if (num_level == 3)
> > +                               xe_pt_write(xe, &xe_vm_pt_root(vm,
> > id)->bo->vmap,
> > +                                           idx, entry);
> > +                       else
> > +                               xe_map_wr(xe, &bo->vmap, map_ofs +
> > XE_PAGE_SIZE * 3 +
> > +                                         idx * 8, u64, entry);
> > +               }
> >  
> > -               u64 pt44_ofs = xe_bo_size(bo) - 4 * XE_PAGE_SIZE;
> > -               xe_migrate_program_identity(xe, vm, bo, map_ofs,
> > IDENTITY_OFFSET,
> > -                                           pat_index, pt46_ofs,
> > pt44_ofs);
> > -               xe_assert(xe, actual_phy_size <= (MAX_NUM_PTE -
> > IDENTITY_OFFSET) * SZ_1G);
> > +               xe_migrate_program_identity(xe, vm, bo,
> > identity_pts_ofs,
> > +                                           IDENTITY_OFFSET,
> > pat_index, pt46_ofs,
> > +                                           pt44_ofs);
> >  
> >                 /*
> >                  * Identity map the entire vram for compressed
> > pat_index for xe2+
> > @@ -585,13 +633,10 @@ static void xe_migrate_prepare_vm(struct
> > xe_tile *tile, struct xe_migrate *m,
> >                         u16 comp_pat_index = xe_cache_pat_idx(xe,
> > XE_CACHE_NONE_COMPRESSION);
> >                         u64 vram_offset = IDENTITY_OFFSET +
> >                                 DIV_ROUND_UP_ULL(actual_phy_size,
> > SZ_1G);
> > -                       u64 pt47_ofs = xe_bo_size(bo) - XE_PAGE_SIZE;
> >  
> > -                       xe_assert(xe, actual_phy_size <= (MAX_NUM_PTE
> > - IDENTITY_OFFSET -
> > -                                                        
> > IDENTITY_OFFSET / 2) * SZ_1G);
> > -                       u64 pt45_ofs = xe_bo_size(bo) - 3 *
> > XE_PAGE_SIZE;
> > -                       xe_migrate_program_identity(xe, vm, bo,
> > map_ofs, vram_offset,
> > -                                                   comp_pat_index,
> > pt47_ofs, pt45_ofs);
> > +                       xe_migrate_program_identity(xe, vm, bo,
> > identity_pts_ofs,
> > +                                                   vram_offset,
> > comp_pat_index,
> > +                                                   pt47_ofs,
> > pt45_ofs);
> >                 }
> >         }
> >  
> > @@ -599,6 +644,8 @@ static void xe_migrate_prepare_vm(struct xe_tile
> > *tile, struct xe_migrate *m,
> >          * Example layout created above, with root level = 3:
> >          * [PT0...PT7]: kernel PT's for copy/clear; 64 or 4KiB PTE's
> >          * [PT41 = PDE 0] [PT44...PT47 = 4K and 2M vram identity
> > maps]
> > +        * [PT48...]: dGPU only, level-2 PTs for the 1GiB vram
> > identity maps,
> > +        *            hooked into level-3 PDE 1 onward (512GiB+ VA)
> >          *
> >          * This makes the lowest part of the VM point to the
> > pagetables.
> >          * Hence the lowest 2M in the vm should point to itself, with
> > a few writes
> 
