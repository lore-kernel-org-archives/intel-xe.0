Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 842DF606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:10:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aY8v69Rb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 43E4010F6D3;
	Mon,  7 Dec 2026 22:10:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 4368210F6D3
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 22:10:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796681435; x=1828217435;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=HwEcKBK1OobjwjeN6UyOtMUEYbTWAU0c2Zx9DlfjxAI=;
 b=aY8v69RbZ8uPwOq3O5INxm291lJCSMhx9Qff9RASJpjRx76iRhwfBESw
 Qefm3+YhuonS/CfWgDadhgL89fv+aAx3uC6i/kRJgG2CmeHjCmOroPWIy
 IsJEfM0PH6JPOaSBdhvL+Nt/GXfkdzL/U4zYQoUQBs1x1mlmp5o8MQcGJ
 gCxJpfo5Qg6wynU5jTlU4MK0sl6+3nRooLnywXtsHFBZxsOJLicucIrHK
 MA7sXAYif40FE20LiKjgXfJu4C0xvA8VD0hq8rhhHqdtJxHPPYxmOntO1
 Q0viFC6laaXZnU3bqSJ2t8JKmH2yfxjP78qdvDB317l0M7nToMuumNKQ6 Q==;
X-CSE-ConnectionGUID: wY+gP/gyT9606g6VCr10Xw==
X-CSE-MsgGUID: TypA2BwQTkWEOsN394fvtg==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5719094"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5719094"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:10:34 -0800
X-CSE-ConnectionGUID: KforiLYwQoW7yfWHJqv+lA==
X-CSE-MsgGUID: 9VY1MbsuSAOUl/dyWSaO+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="16463056"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:10:34 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:10:33 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:10:33 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.37)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:10:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=SYj3gbTt7uRsJlCkKkZt0VTr4Up/gJusqRXBaw+crpsJhY5suwSdzla3+V7Mi+N6boZcwLJDVzKJ5y2q4Oc4bk7FLxO4QI++73IXuYSHQ6GT6oFdIQvms7Se8PDlzfPYEciqpNZUG4q45ZZEWBypxanZP8eInEcmMsKcU2nV7/25VDm+KKRbHWYWhNqN7If5lUJvgM28nKcsWoSDKKNyFLlGV85Eu4Hmm6QvMgfIn6LbJW4uFhc/+EZORB+nnZ+pAQYwfGTclG7GoX+/lRQpbQI64j02lkpdZ0yzB53ejfXsDpt5UtZmYwWaAb+iM3CSjcGJsnZHqT551YBx1fCZiA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KFe7dNR4BNgym371Ai8OP2y6D/0I+S/3RhW86XUVFUM=;
 b=agVwVAszY/QRVg9Yb5Jmz/RSzdllH0+0L8FajOTtPNqexR4wV1mrNzedYds+ji7ReOkD2o0ThncQkNFmCX3tDufMXgVPnCl/X78SAQ/0yX3gkk3SMFRCgZBFcs7bHSY1+MxqwBvxQTSNjzJe/4fUK4COs7XAAH6OtswNmCgF0E9wse2JdQ+T99EnFXvZYJM1Cu28+GoegkVsAiC9Y5KTpHSZAdZfsRD/S/fQG0h6guTi07RlZ4nbPEqdjE8+68prtjIZmMGlPd4Sc9x27XG88VRFK0ctOy4fHOkem9rq3eY3LhmWISlbBE4PM1XY4p/dHFvh7UrW2FGMcOyswjkelw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by PH7PR11MB7478.namprd11.prod.outlook.com (2603:10b6:510:269::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:10:26 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%6]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:10:23 +0000
Date: Mon, 7 Dec 2026 14:10:20 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: "Summers, Stuart" <stuart.summers@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Vivi, 
 Rodrigo" <rodrigo.vivi@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>, 
 "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>, "Yang,
 Fei" <fei.yang@intel.com>, "thomas.hellstrom@linux.intel.com"
 <thomas.hellstrom@linux.intel.com>, "Vijay, Anoop C"
 <anoop.c.vijay@intel.com>
Subject: Re: [PATCH 1/2] drm/xe: Add enable_media module parameter
Message-ID: <20261207221020.GT6134@mdroper-desk1>
References: <20261203190926.249488-4-stuart.summers@intel.com>
 <20261203190926.249488-5-stuart.summers@intel.com>
 <20261203205221.GN6134@mdroper-desk1> <axHeEVTBMbue1bWG@intel.com>
 <20261203215023.GO6134@mdroper-desk1>
 <cef7dd2d2d7e809234eeb601cdd9d9ce481946b0.camel@intel.com>
 <cadaf18a3eab6aa17773458b1268b81b7fd85042.camel@intel.com>
 <20261207211950.GS6134@mdroper-desk1>
 <3289bc02374f1642c9ca1133ecff475da947b0c2.camel@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <3289bc02374f1642c9ca1133ecff475da947b0c2.camel@intel.com>
X-ClientProxiedBy: SJ0PR13CA0178.namprd13.prod.outlook.com
 (2603:10b6:a03:2c7::33) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|PH7PR11MB7478:EE_
X-MS-Office365-Filtering-Correlation-Id: 4944b229-90af-48a3-dd37-08df54aee377
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261028144727099003|261021121427099003|261022105027099003|261102123227099003|261022075727099003|261021135927099003|261021123027099003|261022113327099003|261026140227099003|261026121527099003|261009223027099003|5023799004|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: DxhOEreWOHF7+x8UxGjfMcsIsR6whm8cn26+jLyxVKCeAO1mipo3z8M4Z4ACdQVLhhDyFyUFDPL93xilCOa7yl4XvUekNDm+lcde/nS1Jr3qi9aLvT++sK0edElrys94f9ce2bMfGEHul3rSj1cHjz4h5MMB5e5V78+tcbAdpiu5kZvYKbjIB7sE4H1LWo9Hbit8vnl02BRGK3VUbYuo1eoZRu318LcBwkYfBZaiWzqGSg+t8CAj9gA3wGlXhggx486xFLsFRBlWbJcgOlziKmDwGmVt/vMzRXkFD0DntgFQgQzbs/Okq6A9u8jvDhSP8j5Gjll2op89+vCTI5LuKM3KvkPcAY4oKyker0F4vaGYQRzUQC7Fd3QvYNBf5hAzlWZGsw4FJD1TPslwjUZ3eyW2wfvYw+VedxeI37Yl9XCKVn81frV7I2Ldh8mb/nzAdWhwWSGxGdJHhLdn13rfTn2mq0nnYC14XUE9fe0uo1+ZRLfyNSFm7gunXB0+ogXwPEW2/MAVB1/6pobIU8MeHWdl8PKuTQhqlqlvivYHDBFzjfnZ/dv7mTHtqpQbhDWTrs5aS6Zn+MzkLyx6vdxm3v98GBFQpzYcdoJamPS/c5+ocpKCc6rEoCbaf41PGGmX
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261028144727099003)(261021121427099003)(261022105027099003)(261102123227099003)(261022075727099003)(261021135927099003)(261021123027099003)(261022113327099003)(261026140227099003)(261026121527099003)(261009223027099003)(5023799004)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?YC2AbwM6+iipkiR3kpUkDzbj8M4cN4OaKU3ytNhuiUv4Rh7Q5xoJlioojq?=
 =?iso-8859-1?Q?emXeRfogUPRBHVyy5lI/62kepYAe8zEpUPiaOuQ7/H8tcGMMe2P83Qxdpl?=
 =?iso-8859-1?Q?1rtZ+GzW6XClIF3DZs6HeHoUodOsr17nrXFVyLdO4fryMxxBK/W6gsdaLP?=
 =?iso-8859-1?Q?+Z6vdtjCSV1oFhu1o/wYh/YqAcMsgm+ehpF1E/0I7x2ANTeWD8jKIvZUJA?=
 =?iso-8859-1?Q?lR+/Z7rgARZwN+9/KMZzHclcQh/t+Jp86hHoPZe2Fa6FsVrIsCOHZBUfLz?=
 =?iso-8859-1?Q?ewBJsn9nOYgdvmzOtQTTjs46QiBa1MnJ8pVSsje8yfMiCnAFUpMpuTF4cu?=
 =?iso-8859-1?Q?2aOuU3hIiMR60dl5DVW781FFZ+epRciBl3N/9agOJk7PKV4NTsEifhhNym?=
 =?iso-8859-1?Q?Z6GkW1ySv7un4VWPLEJCEMNaHkUODyjh9fARfqnq77kNPw6AZ8xX9ry/7S?=
 =?iso-8859-1?Q?TnagfRmKPqJgIvsVHpvIebiFl8lSIHA5AgWBCrsinvbwhm6QqDgwb9U19u?=
 =?iso-8859-1?Q?0KhOKipmg75NWQitTqouf7KfenAep6CSuk0lD6TPug2JLJ9iOqCjEwjl3c?=
 =?iso-8859-1?Q?qCiEIuaZaCjwEti31HlvLsAWhoh0uFn/+Y31DrebCRXg4FD3h918dtebyY?=
 =?iso-8859-1?Q?ZWvJ9AoVTJRkat+gCLcwg3hNgd8bSsDChX068DLDeiGRKgOVneBPwt/q/G?=
 =?iso-8859-1?Q?h1c17eXkqJY8wp3/lHDEmxffujfQt2Z5eyP2bVUcE6be9tglttuD8c5+WE?=
 =?iso-8859-1?Q?832mDHcfIeqnqrXZzLNGheDEdpRZj5z0OWHYOceRmZwlEAoK0aAfhfp8FO?=
 =?iso-8859-1?Q?VMQUWeG2xv84WrByT9D199QuyvfJBluTjAA7DvJrL9z/83ktw7gmimYTjy?=
 =?iso-8859-1?Q?papGEcj975JHJ4ymf5jZ81Dev8B13LYdzbBQwYdal6PTbdjnYW7tldefi7?=
 =?iso-8859-1?Q?EG7Wa8cW7SorqDhl2gKbzVGs6ZVegtv0hLzv64FoHLzZMWkSoGPuK1fHSC?=
 =?iso-8859-1?Q?E03wLvNBTqtKHSYmULEZaevU+rgu4cZ4HKC/mLu8JfxAyZWZmohBARFdEV?=
 =?iso-8859-1?Q?p1q2DiaTSFIF3ZbUdoRixb5NI5v+chhKP15WEEnEQo3QUsCcSpGKLzpjyl?=
 =?iso-8859-1?Q?LHBOfb6G7dxnU55WP4Q3gaYhKZPUTHtWYe6cdbEcB+b52RFj+22gn2ZGUT?=
 =?iso-8859-1?Q?a/02Y/WQO5YA98scs+6d9cVnIWal8jGuGdRWtF4YgHE0m82H6yD8v+XHKB?=
 =?iso-8859-1?Q?IS1jX2VPi5mx4ChvNhu+DXWbS+fcx0IqQhOygSIV86pdFfOHTTZCLBwrnZ?=
 =?iso-8859-1?Q?jLPhqD+A9ps+a6L0wM2HAKm5/qScgJY0l4pVClCsW/id8wMt/4smOrlKHG?=
 =?iso-8859-1?Q?Sb0cAa99rv6rgDI4OdRNxTEfmuaX/qavUyl2f7B2v8CdQNVHBsmJ+gsrb4?=
 =?iso-8859-1?Q?6Qhr/wzS4iNzFIQDLnKrbYf0OE2Di46JhONU1VgnRgQao5g85wkKDDu4Rp?=
 =?iso-8859-1?Q?Xcy7/oh884vC6f4jxM2NGa2lrUfcu8Wit8cBTZmzavPRjAKOB1LT3PoqE0?=
 =?iso-8859-1?Q?CbMcoxE/PKIB6VNxfZabP6s8qtEf7afKJw3iRpDoZmuNb3WQTelXSfSFAH?=
 =?iso-8859-1?Q?H4fJrx0B0fl2wvBGKVBU60xCtftIcnm9BBpNgBK9XeKBBeK5fO9XrZevxE?=
 =?iso-8859-1?Q?ft4PFEM0XAtzaK3EX/ZvlKxsXeh+U6wkxA/4Nkv1xkqHItGnCdMEzf702e?=
 =?iso-8859-1?Q?g6NJH5nhSJXokvksX/5BCbjoRGk8N5lrLgbcoMEZjL/ljR+IPMYV25J0OA?=
 =?iso-8859-1?Q?2MDIB35T2wuy4i2gT1ZUDbxvGuvTiPU=3D?=
X-Exchange-RoutingPolicyChecked: UEk0hKbJiN769YUb0lS5Yvgrx8VzHMlFGHT94ZUBn7MRCVjHnNzf9wThiDb4ROZ2RUFOHGPHuF9g6iP3qfeAK5FNL//YdQBvZWehiR4QUk3x0blGlSw9eKwcNcq86tbGjQt+38H3+2q87OaUbcNpdaYdJMnPHHnGsfzSEeyAkw2EjvYFjxoZSYCBMEesXMEDsDZ7nIVcnrUoQQazEIat//FZXnd49tn/nGV1uIAFuJWVXhh/jgPYsSwYJBfiRnKhFKDdObZGjemeaXJwwDVtSbCCQDys8dlCZIh8iPqYhkhXoYepUXhDZFwgi4cc0vQBXl4i5Bzc7ssr9c8FF+g64A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 4944b229-90af-48a3-dd37-08df54aee377
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:10:23.1794 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6GXDAITKZ8eT5jHfy6frrsF38P2j0CM2tAxBQBZvYk7ZQ4RiuPe1+pXEYkFzZXNUZ8TC3QF/cdL0lPHXQiYICIOVbWx5bVDfTh09Hial3qo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB7478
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Dec 07, 2026 at 01:26:55PM -0800, Summers, Stuart wrote:
> On Mon, 2026-12-07 at 13:19 -0800, Matt Roper wrote:
> > On Mon, Dec 07, 2026 at 12:13:10PM -0800, Summers, Stuart wrote:
> > > On Mon, 2026-12-07 at 19:12 +0000, Summers, Stuart wrote:
> > > > On Thu, 2026-12-03 at 13:50 -0800, Matt Roper wrote:
> > > > > On Thu, Dec 03, 2026 at 04:24:33PM -0500, Rodrigo Vivi wrote:
> > > > > > On Thu, Dec 03, 2026 at 12:52:21PM -0800, Matt Roper wrote:
> > > > > > > On Thu, Dec 03, 2026 at 07:09:26PM +0000, Stuart Summers
> > > > > > > wrote:
> > > > > > > > The gt_types_allowed configfs attribute is intended for
> > > > > > > > debug
> > > > > > > > only,
> > > > > > > > so provide a supported way to disable the media GT in
> > > > > > > > production.
> > > > > > > > The modparam takes precedence over configfs so a single
> > > > > > > > knob
> > > > > > > > is
> > > > > > > > enough
> > > > > > > > to guarantee the media GT is left alone.
> > > > > > > 
> > > > > > > It's been mentioned before, but new module parameters like
> > > > > > > this
> > > > > > > simply
> > > > > > > aren't allowed anymore.  Upstream maintainers like Greg KH
> > > > > > > have
> > > > > > > been
> > > > > > > posting increasingly frustrated messages for years that
> > > > > > > drivers
> > > > > > > need to
> > > > > > > stop doing stuff like this.
> > > > > > 
> > > > > > The only written rule I could find is in
> > > > > > Documentation/process/debugging/driver_development_debugging_
> > > > > > guid
> > > > > > e.
> > > > > > rst:
> > > > > > "Module parameters are not recommended anymore", pointing to
> > > > > > Greg's
> > > > > > mail [1]. So not recommended, but not forbidden.
> > > > > 
> > > > > I've seen a number of mailing list messages from him over the
> > > > > years
> > > > > saying no to things like this.  And I feel like the tone of his
> > > > > messages
> > > > > are getting more and more frustrated as time goes on and people
> > > > > keep
> > > > > doing this anyway.  Personally I don't think we should
> > > > > disregard
> > > > > that,
> > > > > but if our Xe maintainers feel comfortable defending this move
> > > > > to
> > > > > Greg
> > > > > or other general maintainers who may object, that's your call
> > > > > to
> > > > > make.
> > > > > 
> > > > > > 
> > > > > > And Greg's reason there is that they "will not work properly
> > > > > > for
> > > > > > multiple devices", since one value applies to all of them.
> > > > > > Here
> > > > > > that's
> > > > > > exactly what we want: on a node with many GPUs, all of them
> > > > > > should
> > > > > > follow the same media rule. So in this case it is a plus, not
> > > > > > a
> > > > > > reason
> > > > > 
> > > > > I disagree; that's not what we want in general.  It might be
> > > > > true
> > > > > for
> > > > > some specific subset of datacenter users with multi-CRI systems
> > > > > who
> > > > > want
> > > > > them all configured the same way due to a platform-specific
> > > > > hardware
> > > > > workaround, but this module parameter isn't a CRI module
> > > > > parameter,
> > > > > but
> > > > > rather a general knob that changes driver behavior for all
> > > > > current
> > > > > and
> > > > > future devices of any type.  And we're advertising it as an
> > > > > "official"
> > > > > (non-debug) knob intended for end users, so it's very likely
> > > > > that
> > > > > people
> > > > > will wind up trying to use this on heterogenous environments
> > > > > like
> > > > > PTL.igpu + BMG.dgpu too.  There's no reason why disabling media
> > > > > on
> > > > > one
> > > > > GPU should be expected to automatically disable it on the other
> > > > > GPU
> > > > > in
> > > > > an environment like that too.  We're really doing this because
> > > > > it's
> > > > > easy
> > > > > to deal with a specific hardware workaround, not because it's
> > > > > globally
> > > > > correct in other contexts.
> > > > 
> > > > One of the main reasons I want to push this through as a modparam
> > > > is
> > > > because the configfs entry is planned to be debug only. It really
> > > > isn't
> > > > intended to be used by a normal user to force certain
> > > > configurations
> > > > like some of the other configfs entries.
> > 
> > There's nothing that says that configfs setting needs to be debug-
> > only.
> > It's only very recently that we stopped including it in non-debug
> > builds, so we could promote it back to a regular non-debug knob.
> 
> I'm worried about making this a production config. We haven't merged
> the debug-only piece yet - it's still WIP in
> https://patchwork.freedesktop.org/patch/758155/?series=165879&rev=10.
> But the idea being we don't want users to just flip back and forth
> between GT configurations without knowing what they're doing - and the
> explicit rebuild with CONFIG_DRM_XE_DEBUG=y ensures this.

But this contradicts what's stated below...

> 
> > 
> > > > 
> > > > The customer ask to have a way to configure all the cards on a
> > > > system
> > > > at once is a secondary reason of course.
> > > > 
> > > > What if we made this more restrictive to CRI only? So a value
> > > > other
> > > > than -1 isn't supported on anything but CRI?
> > > 
> > > I might also wrap this into the main workaround patch if that's the
> > > case and you're on board here Matt so we can apply just a single
> > > Fixes:
> > > tag...
> > 
> > If we're doing something CRI/workaround-specific, then I think it
> > should
> > just be a build-time kconfig option rather than configfs or modparam.
> > The default behavior on CRI would be to have media disabled, but the
> > subset of users who specifically want to make different tradeoffs can
> > select at build time that they want to enable media support at the
> > cost
> > of losing system allocator and such.  The kconfig description would
> > be
> > very clear that it's an alternative solution to a specific hardware
> > defect and give the standard disclaimer about not touching it if not
> > familiar with the implications.
> 
> I disagree with a kconfig. We have customers who want to use this out
> of box in their associated distributions and still want to be able to
> use both of these configurations for specific workload scenarios.
> Mostly this will involve reboots, but potentially a user might want to
> switch back and forth with a secondary bus reset on a single boot. We

That sounds highly unlikely; if we're talking about a datacenter
environment where there are a bunch of CRI cards, you don't want to stop
every single card on the system to change a global module parameter.  I
think that would disqualify a module parameter as being a viable
solution for this; a per-device configfs would really be the only
sensible solution since that allows you to only stop a single card and
switch its mode without interfering with all of the others.

But it seems we keep going back and forth on what we're trying to allow
here.  Your first comment up earlier in this email said "we don't want
users to just flip back and forth" but then this comment indicates that
you think they do need to flip back and forth.

Honestly, the typical workaround for a hardware bug like this would
usually be "media has to be disabled, no choice."  It sounds like this
workaround winds up being painful enough mitigation that we're being
nice enough to give a "which type of major functionality would you
rather have broken?" option to power users.  If this is something they
need to change dynamically at runtime, then a per-device configfs is
really the only option that can be considered.  If it's a static setting
that a specific user chooses for their setup, then a kconfig option
seems like the right way to go.

I really think this should have been figured out before force_probe for
CRI was lifted; it feels like we're rushing way too much here and it's
not great that we're adding functional regressions after force_probe is
already lifted in the tree.  Honestly the best solution probably would
be to give the "media is always disabled; no options" implementation for
the workaround, then lift force_probe, and then potentially follow-up
with some kind of configurable option (whether that's kconfig, modparam,
or configfs) once we have clarity and consensus on exactly what type of
configurability is truly necessary.


Matt

> don't want to force a reinstall every time for this.
> 
> Thanks,
> Stuart
> 
> > 
> > 
> > Matt
> > 
> > > 
> > > -Stuart
> > > 
> > > > 
> > > > Thanks,
> > > > Stuart
> > > > 
> > > > > 
> > > > > > to block.
> > > > > > 
> > > > > > [1]
> > > > > > https://lore.kernel.org/all/2024032757-surcharge-grime-d3dd@gregkh/
> > > > > > 
> > > > > > > We have various module parameters in Xe
> > > > > > > today that mostly just snuck in because the Xe driver was a
> > > > > > > massive code
> > > > > > > drop and nobody really paid much attention at the time they
> > > > > > > were
> > > > > > > going
> > > > > > > in with everything else, but I don't think we can continue
> > > > > > > ignoring the
> > > > > > > "don't add new module parameters" guidance that we've been
> > > > > > > hearing for
> > > > > > > many years now.
> > > > > > > 
> > > > > > > Honestly I don't see a good reason for the module parameter
> > > > > > > here
> > > > > > > anyway.
> > > > > > > Disabling media really should be a per-device decision, not
> > > > > > > a
> > > > > > > driver-global one.  "Some customers are too lazy to
> > > > > > > configure
> > > > > > > the
> > > > > > > setting on each PCI device individually in a multi-GPU
> > > > > > > system"
> > > > > > > seems
> > > > > > > like a pretty weak justification too.  If we really want to
> > > > > > > eliminate
> > > > > > > the need for a simple bash loop or something, we could
> > > > > > > always
> > > > > > > add
> > > > > > > a
> > > > > > > "global" folder in configfs with settings that apply to all
> > > > > > > devices
> > > > > > > probed thereafter so give the same kind of "set only once"
> > > > > > > behavior.
> > > > > > 
> > > > > > It's not only laziness. Configfs only exists after xe is
> > > > > > loaded,
> > > > > > and by
> > > > > > then the devices are already probed, unless we block
> > > > > > autoprobe
> > > > > > and
> > > > > > bind
> > > > > > each device by hand. A global configfs folder has the same
> > > > > > problem.
> > > > > > A
> > > > > > modprobe.d line is the simple way to have it set before the
> > > > > > first
> > > > > > probe
> > > > > > on every node.
> > > > > 
> > > > > Yeah, but again that's the intended way to do configuration
> > > > > that
> > > > > impacts
> > > > > devices at probe time.  We already have all the functionality
> > > > > we
> > > > > need
> > > > > without the module parameter so this winds up just being a
> > > > > shortcut
> > > > > to
> > > > > get the same result in a specific kind of setting.  And if we
> > > > > start
> > > > > allowing this one, people will start expecting us to duplicate
> > > > > a
> > > > > bunch
> > > > > of our other configfs knobs with module parameters in the
> > > > > future.
> > > > > 
> > > > > 
> > > > > Matt
> > > > > 
> > > > > > 
> > > > > > Well, in general, I agree that we should really try our best
> > > > > > to
> > > > > > avoid
> > > > > > new params in general. Not only because of the overall
> > > > > > recommendation,
> > > > > > but also because of the exponential validation.
> > > > > > 
> > > > > > But this is a true case where we absolutely need a knob and
> > > > > > the
> > > > > > module param is the best alternative of all.
> > > > > > 
> > > > > > Thanks,
> > > > > > Rodrigo.
> > > > > > 
> > > > > > > 
> > > > > > > 
> > > > > > > Matt
> > > > > > > 
> > > > > > > > 
> > > > > > > > The parameter is tri-state so that -1 can leave the
> > > > > > > > decision
> > > > > > > > to
> > > > > > > > the
> > > > > > > > driver, which currently enables media wherever it is
> > > > > > > > present.
> > > > > > > > 
> > > > > > > > Both inputs are writable while the driver runs, so latch
> > > > > > > > the
> > > > > > > > result into
> > > > > > > > xe->info.media_allowed during early probe and read it
> > > > > > > > back
> > > > > > > > through
> > > > > > > > xe_device_media_allowed(). That keeps the decision fixed
> > > > > > > > for
> > > > > > > > the
> > > > > > > > lifetime of the device and makes it available outside
> > > > > > > > xe_pci.c.
> > > > > > > > 
> > > > > > > > Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> > > > > > > > ---
> > > > > > > >  drivers/gpu/drm/xe/xe_configfs.c     |  3 +++
> > > > > > > >  drivers/gpu/drm/xe/xe_defaults.h     |  1 +
> > > > > > > >  drivers/gpu/drm/xe/xe_device.c       | 14 ++++++++++++++
> > > > > > > >  drivers/gpu/drm/xe/xe_device.h       |  1 +
> > > > > > > >  drivers/gpu/drm/xe/xe_device_types.h |  2 ++
> > > > > > > >  drivers/gpu/drm/xe/xe_module.c       |  7 +++++++
> > > > > > > >  drivers/gpu/drm/xe/xe_module.h       |  1 +
> > > > > > > >  drivers/gpu/drm/xe/xe_pci.c          | 21
> > > > > > > > ++++++++++++++++++--
> > > > > > > > -
> > > > > > > >  8 files changed, 47 insertions(+), 3 deletions(-)
> > > > > > > > 
> > > > > > > > diff --git a/drivers/gpu/drm/xe/xe_configfs.c
> > > > > > > > b/drivers/gpu/drm/xe/xe_configfs.c
> > > > > > > > index 3a05e1cd9dda..7f1a809b0999 100644
> > > > > > > > --- a/drivers/gpu/drm/xe/xe_configfs.c
> > > > > > > > +++ b/drivers/gpu/drm/xe/xe_configfs.c
> > > > > > > > @@ -220,6 +220,9 @@
> > > > > > > >   * will always return one GT type per line. "primary"
> > > > > > > > and
> > > > > > > > "media" are the
> > > > > > > >   * GT type names supported by this interface.
> > > > > > > >   *
> > > > > > > > + * Note that the ``enable_media=0`` module parameter
> > > > > > > > takes
> > > > > > > > precedence over
> > > > > > > > + * this attribute: it disables the media GT even if
> > > > > > > > "media"
> > > > > > > > is
> > > > > > > > listed here.
> > > > > > > > + *
> > > > > > > >   * This attribute can only be set before binding to the
> > > > > > > > device.
> > > > > > > >   *
> > > > > > > >   * Examples:
> > > > > > > > diff --git a/drivers/gpu/drm/xe/xe_defaults.h
> > > > > > > > b/drivers/gpu/drm/xe/xe_defaults.h
> > > > > > > > index 0884224ef7c7..8d69df72fe4e 100644
> > > > > > > > --- a/drivers/gpu/drm/xe/xe_defaults.h
> > > > > > > > +++ b/drivers/gpu/drm/xe/xe_defaults.h
> > > > > > > > @@ -13,6 +13,7 @@
> > > > > > > >  #define XE_DEFAULT_GUC_LOG_LEVEL               1
> > > > > > > >  #endif
> > > > > > > >  
> > > > > > > > +#define XE_DEFAULT_ENABLE_MEDIA                        -
> > > > > > > > 1
> > > > > > > >  #define
> > > > > > > > XE_DEFAULT_PROBE_DISPLAY               IS_ENABLED(CONFIG_
> > > > > > > > DRM_
> > > > > > > > XE
> > > > > > > > _DISPLAY)
> > > > > > > >  #define XE_DEFAULT_VRAM_BAR_SIZE               0
> > > > > > > >  #define
> > > > > > > > XE_DEFAULT_FORCE_PROBE                 CONFIG_DRM_XE_FORC
> > > > > > > > E_PR
> > > > > > > > OB
> > > > > > > > E
> > > > > > > > diff --git a/drivers/gpu/drm/xe/xe_device.c
> > > > > > > > b/drivers/gpu/drm/xe/xe_device.c
> > > > > > > > index 30710e3aff2a..1d9a2655a57b 100644
> > > > > > > > --- a/drivers/gpu/drm/xe/xe_device.c
> > > > > > > > +++ b/drivers/gpu/drm/xe/xe_device.c
> > > > > > > > @@ -379,6 +379,20 @@ bool xe_device_is_admin_only(const
> > > > > > > > struct
> > > > > > > > xe_device *xe)
> > > > > > > >  }
> > > > > > > >  #endif
> > > > > > > >  
> > > > > > > > +/**
> > > > > > > > + * xe_device_media_allowed() - Check whether the media
> > > > > > > > IP
> > > > > > > > may
> > > > > > > > be used.
> > > > > > > > + * @xe: the &xe_device to check
> > > > > > > > + *
> > > > > > > > + * Returns the decision latched during early probe, see
> > > > > > > > + * @xe_device.info.media_allowed.
> > > > > > > > + *
> > > > > > > > + * Return: true if media may be used, false otherwise.
> > > > > > > > + */
> > > > > > > > +bool xe_device_media_allowed(struct xe_device *xe)
> > > > > > > > +{
> > > > > > > > +       return xe->info.media_allowed;
> > > > > > > > +}
> > > > > > > > +
> > > > > > > >  /* Number of allocated struct xe_device */
> > > > > > > >  static atomic_t xe_device_count;
> > > > > > > >  
> > > > > > > > diff --git a/drivers/gpu/drm/xe/xe_device.h
> > > > > > > > b/drivers/gpu/drm/xe/xe_device.h
> > > > > > > > index 6b1e48369bdd..9f890e692784 100644
> > > > > > > > --- a/drivers/gpu/drm/xe/xe_device.h
> > > > > > > > +++ b/drivers/gpu/drm/xe/xe_device.h
> > > > > > > > @@ -282,6 +282,7 @@ static inline bool
> > > > > > > > xe_device_is_admin_only(const struct xe_device *xe)
> > > > > > > >  }
> > > > > > > >  #endif
> > > > > > > >  
> > > > > > > > +bool xe_device_media_allowed(struct xe_device *xe);
> > > > > > > >  void xe_device_exit(void);
> > > > > > > >  
> > > > > > > >  /*
> > > > > > > > diff --git a/drivers/gpu/drm/xe/xe_device_types.h
> > > > > > > > b/drivers/gpu/drm/xe/xe_device_types.h
> > > > > > > > index 62ca5c645179..19d235ae32e8 100644
> > > > > > > > --- a/drivers/gpu/drm/xe/xe_device_types.h
> > > > > > > > +++ b/drivers/gpu/drm/xe/xe_device_types.h
> > > > > > > > @@ -231,6 +231,8 @@ struct xe_device {
> > > > > > > >                 u8 has_pt_mirror:1;
> > > > > > > >                 /** @info.is_dgfx: is discrete device */
> > > > > > > >                 u8 is_dgfx:1;
> > > > > > > > +               /** @info.media_allowed: Media IP may be
> > > > > > > > used
> > > > > > > > */
> > > > > > > > +               u8 media_allowed:1;
> > > > > > > >                 /** @info.needs_scratch: needs scratch
> > > > > > > > page
> > > > > > > > for
> > > > > > > > oob prefetch to work */
> > > > > > > >                 u8 needs_scratch:1;
> > > > > > > >                 /**
> > > > > > > > diff --git a/drivers/gpu/drm/xe/xe_module.c
> > > > > > > > b/drivers/gpu/drm/xe/xe_module.c
> > > > > > > > index 897724cb5cfb..d6f3dd54613e 100644
> > > > > > > > --- a/drivers/gpu/drm/xe/xe_module.c
> > > > > > > > +++ b/drivers/gpu/drm/xe/xe_module.c
> > > > > > > > @@ -22,6 +22,7 @@
> > > > > > > >  #include "xe_sched_job.h"
> > > > > > > >  
> > > > > > > >  struct xe_modparam xe_modparam = {
> > > > > > > > +       .enable_media =         XE_DEFAULT_ENABLE_MEDIA,
> > > > > > > >         .probe_display =        XE_DEFAULT_PROBE_DISPLAY,
> > > > > > > >         .guc_log_level =        XE_DEFAULT_GUC_LOG_LEVEL,
> > > > > > > >         .force_probe =          XE_DEFAULT_FORCE_PROBE,
> > > > > > > > @@ -38,6 +39,12 @@ module_param_named(svm_notifier_size,
> > > > > > > > xe_modparam.svm_notifier_size, uint, 0600)
> > > > > > > >  MODULE_PARM_DESC(svm_notifier_size, "Set the svm
> > > > > > > > notifier
> > > > > > > > size
> > > > > > > > in MiB, must be power of 2 "
> > > > > > > >                  "[default="
> > > > > > > > __stringify(XE_DEFAULT_SVM_NOTIFIER_SIZE) "]");
> > > > > > > >  
> > > > > > > > +module_param_named(enable_media,
> > > > > > > > xe_modparam.enable_media,
> > > > > > > > int, 0444);
> > > > > > > > +MODULE_PARM_DESC(enable_media, "Enable the media GT,
> > > > > > > > when
> > > > > > > > present (-1=auto, 0=disable, 1=enable). "
> > > > > > > > +                "Disabling overrides any media GT
> > > > > > > > selected
> > > > > > > > via
> > > > > > > > the gt_types_allowed "
> > > > > > > > +                "configfs attribute "
> > > > > > > > +                "[default="
> > > > > > > > __stringify(XE_DEFAULT_ENABLE_MEDIA) "])");
> > > > > > > > +
> > > > > > > >  #if IS_ENABLED(CONFIG_DRM_XE_DISPLAY)
> > > > > > > >  module_param_named(probe_display,
> > > > > > > > xe_modparam.probe_display,
> > > > > > > > bool, 0444);
> > > > > > > >  MODULE_PARM_DESC(probe_display, "Probe display HW,
> > > > > > > > otherwise
> > > > > > > > it's left untouched "
> > > > > > > > diff --git a/drivers/gpu/drm/xe/xe_module.h
> > > > > > > > b/drivers/gpu/drm/xe/xe_module.h
> > > > > > > > index 6272d9e41207..ffa5ca462207 100644
> > > > > > > > --- a/drivers/gpu/drm/xe/xe_module.h
> > > > > > > > +++ b/drivers/gpu/drm/xe/xe_module.h
> > > > > > > > @@ -12,6 +12,7 @@ struct work_struct;
> > > > > > > >  
> > > > > > > >  /* Module modprobe variables */
> > > > > > > >  struct xe_modparam {
> > > > > > > > +       int enable_media;
> > > > > > > >         bool probe_display;
> > > > > > > >         int force_vram_bar_size;
> > > > > > > >         int guc_log_level;
> > > > > > > > diff --git a/drivers/gpu/drm/xe/xe_pci.c
> > > > > > > > b/drivers/gpu/drm/xe/xe_pci.c
> > > > > > > > index 9a88520aae3c..e1c31c96327d 100644
> > > > > > > > --- a/drivers/gpu/drm/xe/xe_pci.c
> > > > > > > > +++ b/drivers/gpu/drm/xe/xe_pci.c
> > > > > > > > @@ -654,7 +654,7 @@ static int read_gmdid(struct
> > > > > > > > xe_device
> > > > > > > > *xe,
> > > > > > > > enum xe_gmdid_type type, u32 *ver, u
> > > > > > > >                 int err;
> > > > > > > >  
> > > > > > > >                 /* Don't try to read media ver if media
> > > > > > > > GT is
> > > > > > > > not allowed */
> > > > > > > > -               if (type == GMDID_MEDIA &&
> > > > > > > > !xe_configfs_media_gt_allowed(to_pci_dev(xe->drm.dev))) {
> > > > > > > > +               if (type == GMDID_MEDIA &&
> > > > > > > > !xe_device_media_allowed(xe)) {
> > > > > > > >                         *ver = *revid = 0;
> > > > > > > >                         return 0;
> > > > > > > >                 }
> > > > > > > > @@ -791,6 +791,18 @@ static int
> > > > > > > > xe_probe_info_early(struct
> > > > > > > > xe_device *xe,
> > > > > > > >         return 0;
> > > > > > > >  }
> > > > > > > >  
> > > > > > > > +/*
> > > > > > > > + * Whether the user wants media at all.  The default (-
> > > > > > > > 1)
> > > > > > > > leaves the decision
> > > > > > > > + * to the driver.
> > > > > > > > + */
> > > > > > > > +static bool media_wanted(struct xe_device *xe)
> > > > > > > > +{
> > > > > > > > +       if (xe_modparam.enable_media < 0)
> > > > > > > > +               return true;
> > > > > > > > +
> > > > > > > > +       return xe_modparam.enable_media;
> > > > > > > > +}
> > > > > > > > +
> > > > > > > >  /*
> > > > > > > >   * Initialize device info content that only depends on
> > > > > > > > static
> > > > > > > > driver_data
> > > > > > > >   * passed to the driver at probe time from PCI ID table.
> > > > > > > > @@ -817,6 +829,9 @@ static int xe_info_init_early(struct
> > > > > > > > xe_device *xe,
> > > > > > > >  
> > > > > > > >         xe_wa_process_device_oob(xe);
> > > > > > > >  
> > > > > > > > +       xe->info.media_allowed = media_wanted(xe) &&
> > > > > > > > +               xe_configfs_media_gt_allowed(to_pci_dev(x
> > > > > > > > e-
> > > > > > > > > drm.dev));
> > > > > > > > +
> > > > > > > >         xe->info.dma_mask_size = desc->dma_mask_size;
> > > > > > > >         xe->info.va_bits = desc->va_bits;
> > > > > > > >         xe->info.vm_max_level = desc->vm_max_level;
> > > > > > > > @@ -965,8 +980,8 @@ static struct xe_gt
> > > > > > > > *alloc_media_gt(struct
> > > > > > > > xe_tile *tile,
> > > > > > > >         struct xe_device *xe = tile_to_xe(tile);
> > > > > > > >         struct xe_gt *gt;
> > > > > > > >  
> > > > > > > > -       if (!xe_configfs_media_gt_allowed(to_pci_dev(xe-
> > > > > > > > > drm.dev))) {
> > > > > > > > -               xe_tile_info(tile, "Media GT disabled via
> > > > > > > > configfs\n");
> > > > > > > > +       if (!xe_device_media_allowed(xe)) {
> > > > > > > > +               xe_tile_info(tile, "Media GT
> > > > > > > > disabled\n");
> > > > > > > >                 return NULL;
> > > > > > > >         }
> > > > > > > >  
> > > > > > > > -- 
> > > > > > > > 2.43.0
> > > > > > > > 
> > > > > > > 
> > > > > > > -- 
> > > > > > > Matt Roper
> > > > > > > Graphics Software Engineer
> > > > > > > Linux GPU Platform Enablement
> > > > > > > Intel Corporation
> > > > > 
> > > > 
> > > 
> > 
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
