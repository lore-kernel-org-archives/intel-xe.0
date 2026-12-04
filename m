Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 44728606A322
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 21:55:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XIVR9ZHm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A9FB10E8A1;
	Fri,  4 Dec 2026 21:55:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CD2141131C3
 for <intel-xe@lists.freedesktop.org>; Fri,  4 Dec 2026 21:55:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796421310; x=1827957310;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=1q0iX8Fjdtg3qj+Y7HYrxZH1dHoJdzhgOVN3UCkIXbk=;
 b=XIVR9ZHmJCAGnjOvp2irxHsY/7qh13dqInAVvG9O1pjWRlwetZq2j5s6
 8Na+LHWpfEg66jwQkj9BQ2l2iRnLy+EXimR6UnaJM1s1za5ZGLCjTmZ6s
 HXbZA6J5E5F2jB+Nh9R1VfFsjN1rAgOR949K9LQEleex5zMA+JTVzoqbi
 +UZPmbL/7UGvDqwIkUIQSEyKtoN7PH4QQYMRLWGjc3a/aw7BWYuwj5SPd
 ftpFX/eezSHwRmvRR3wxJkik95aQf3mnqjOzrOuUPXVFiLW+kRGE3OiiM
 Ujkszjy9pUruSAT2segtohlFG8TdqTd59WX1605uZEIpIqyIUmuXmP664 w==;
X-CSE-ConnectionGUID: Z5tzRNYARuOMwXpQTHSQ9g==
X-CSE-MsgGUID: ORWif25OSa2svRh7oM2cHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="164789"
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="164789"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 13:55:10 -0800
X-CSE-ConnectionGUID: h+Sg0AGYRhGKAJ/iR5jgvg==
X-CSE-MsgGUID: 9Wz1/sVMTQijhjtzVN6d8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,79,1794902400"; 
   d="scan'208";a="14505181"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 04 Dec 2026 13:55:10 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:55:09 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 4 Dec 2026 13:55:09 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.56) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 4 Dec 2026 13:55:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OqYCR+vopd1BA5I+IRk2+D5THsJyFFE1fE3gJGM4oaE/akokEqQ2Vaz25L6dgrjYy5uG1Z13ojM8CpMSYoN6YtMvsmrW5C8OIYHoxqFuVef6lVyTbvMTd/vhU7m27udGkg9sfC8Amz/wyX5+yxVps0iFA4Vv9o1NwRaZovQbYBHKCbDq5m3gT6Y0QXkilvj7PWlqgvX5CqP/8tpjAMG1yjpejvjnJ5qrs/gH1FALu9JSyAf9BKlZ65DPX1oF/mRiA7SfnnWsm48JKFQvTvRjjE+aWI9A+J1i9dwpUwvWYtWiGB5mmRGI1r/skzvOE9Mh3bWnxM8PwAWQhuFPtKStvA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=YxqumyniF+aKkkZBWf6N2RSY7eJdJMp17nROw0O09iw=;
 b=OPA0LmY+OMuV1clWWxt6uvo/nh5V3kDMKE2u0zZ3ZFI8bbJ+aHK+xuhs2HtEOMigkJrPNy7Lw6Ec55XYojChIwamCSUCcbRs8AfjqaXHBDtm4EzNQZJzox1w6rMUPc7NvdFOP9n9tZgso3yHMYgnU1hMJm2OrZaIX0IfcwflF4e5HvReEl7W1OZ8oDiYzBlwgaeuksgegXBar6QBMvFt6TsKsJjfGj5/beapj1ALRLvCIFcaKKUB735vaH7cq5DaRxquYZc32AWL5kT1o3YUpGoM6dqnCMqcgU+isOiVvmxaPJ0E6x3DeKBu8fG0fx+wAFtnja0fYje2a/LH0BVDxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by DS0PR11MB7580.namprd11.prod.outlook.com (2603:10b6:8:148::21) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Fri, 4 Dec
 2026 21:55:07 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%6]) with mapi id 15.21.0688.009; Fri, 4 Dec 2026
 21:55:06 +0000
Date: Fri, 4 Dec 2026 13:55:04 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
CC: Harish Chegondi <harish.chegondi@intel.com>,
 <intel-xe@lists.freedesktop.org>, <balasubramani.vivekanandan@intel.com>,
 <gustavo.sousa@intel.com>, <matthew.brost@intel.com>
Subject: Re: [PATCH v2 1/1] drm/xe/eu_stall: Disable TDL clk gating during EU
 stall sampling
Message-ID: <20261204215504.GG7214@mdroper-desk1>
References: <65d5cce4fb7fa8f2ed2b0b3982cf76114050cb1b.1796277820.git.harish.chegondi@intel.com>
 <axIHekfmLFB5lvl3@soc-5CG1426VCC.clients.intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <axIHekfmLFB5lvl3@soc-5CG1426VCC.clients.intel.com>
X-ClientProxiedBy: SJ0PR03CA0205.namprd03.prod.outlook.com
 (2603:10b6:a03:2ef::30) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|DS0PR11MB7580:EE_
X-MS-Office365-Filtering-Correlation-Id: 54e06306-f912-4376-9e1c-08df525141ea
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261028144727099003|261021121427099003|261022113327099003|261022105027099003|261026121527099003|261022075727099003|261102123227099003|261021135927099003|261021123027099003|261009221227099003|261009223327099003|261009220027099003|261009223027099003|261009221727099003|5023799004|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: niewEffSNKOxizwJTUQml1utA6AqFq9orQcLbM9fwTUlRYizdSnIwMtregjA9pG4gSlmyo1oiVOCs5rgDDo+TyaBGLSNhXYHZugDpGo7L4T0nS0pgNyY7C+aVjFBceWFamNzKbiQqEsWoTdJghoCEiLbLWW+B8GEYoYYc35ykevhdStdEyxJrdjlp9nS//+cam6gJGCzy0jqecYw8gE4/Z2xnpOJ/q76eWLtbuH0bOrffG+L0cdjQS0h2gzr06Y+mZdRf2EnWzsYZTN72czGsab2fFcBdk/hTR56wkhMIMZAyGNTG/38uNLpD3VJF4vu6f91Je6mHczKKTyl7Q68m8ziN3EAA4ajUvkfTg1AioXFBvXbTXiS1/VvLAD4ujJp1l3OOPKJRGv5NQggQ+JeBwyN5TPTBpWFr0iWMOPX4+jcwNmdyawEqJVdx1NRb520xt/6g48gnH1FiJrruXYP8lnTdtDhjClbNJCBLhJ/yF1W51s05Fm/+Lo0g/uWcuG4vh03VnvPjtOBlMfJEj9mUbouyxRGXsaeYCXd2mIA4Q9q+ulY5Rn4wpl4MqAAYFsHi9uodwtESGMvlUSOY2DVut4uvtBeMFdgM64418Sq/AkEn1BjlfC+vbh1IRdk0T2c9aioLibwJ9dJmUXpCzsKU/24lBC3/x9orjwCh5KeFI0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261028144727099003)(261021121427099003)(261022113327099003)(261022105027099003)(261026121527099003)(261022075727099003)(261102123227099003)(261021135927099003)(261021123027099003)(261009221227099003)(261009223327099003)(261009220027099003)(261009223027099003)(261009221727099003)(5023799004)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?wqlJDUtLcmdt+9Pdi3GUVGP0fzn4269KMcvnGq2gp7aaFlP9EtUn6BqKcieZ?=
 =?us-ascii?Q?VPNKzWS+lCwzMHFKdoseNpujel9oleMOwHT0GE56b+ob2RgYSSL16dNbtyaC?=
 =?us-ascii?Q?l6RLNumVNEAWONJ5LnHUEJmEUWUk0mCu0u82pfqs5Z7QXvWICi4aYXd8Xkqk?=
 =?us-ascii?Q?e1I/lHZh1eGq+yHGevUF+yz6VQmvx4kNf88kl71bp1JBxsHgbui254t3kLkc?=
 =?us-ascii?Q?CKIBJ6/QwYHAtMUD4p1GcPK3d+2atlFG/VnWNbsCCxr12AQ3krjua8wqRV8e?=
 =?us-ascii?Q?QOMATOriWlgvTc9qjU1yOkPnnL0F0HxHvhWBx8m91pcBsdlD6sX0Q/7lS22d?=
 =?us-ascii?Q?rPuO0ISbW/MvurCWZOVaosG339Bzd9FQvfDBrttYknA3FwJHSEkWw2ltLpR+?=
 =?us-ascii?Q?pHxwvvXClgogf1Ak80Sbi5+qtoh/+poMtW4MUWZUqDJDr0VyTXPmpzgGMToe?=
 =?us-ascii?Q?N81p4yfMjr9tZATjBbUZaLRhpd1uUIccTB7fcTL4sxXUBgj7Rz8HllPfzFSj?=
 =?us-ascii?Q?0vwkXu9Tgk2jlPEyzoryNu50Jo7tTV/E9OgbrdO1BP2UhP7aS8meEj47nLdE?=
 =?us-ascii?Q?I+OeVOym4U1jtNgzm0ASkrWK7V3d+GwbAoA63YQft4FKxrGrarwTDfgilAQ7?=
 =?us-ascii?Q?/pKp5cT3NIWyc3eSkMyX2s4vKop3DwmyKzN3ikc6eb6hr6FbcsBR8BxH6q40?=
 =?us-ascii?Q?u62Umy93I//SRTanZBbjtrX2p/EfKC0DxceURM/tzJF67RCBSz0DyFB00ZdJ?=
 =?us-ascii?Q?btWD2kjWbQksQvvidS0hKqzUKT1cYsGJBClOrgrqC9scFrMm9/hkaSf6ikYM?=
 =?us-ascii?Q?lSzp+jajKwqXjtc4JLtkfn0dRXCX3r4DdVBotWJx9DcpTZQj67jJGHIuwCKD?=
 =?us-ascii?Q?hMZk9qfwxSrmxZlW56aPBvAXwIyXyFAdau5KOl0aXtYH48xGh4c2Hr0SpkGe?=
 =?us-ascii?Q?yRx4O/Km8ugmVlXpfeDdICVfXRqGz7CKDN9MmjxfQrLWAdrfRtvg9KmmLNzP?=
 =?us-ascii?Q?1beSepv9BzsVDCKAqenhXr2eT4SJHglzwye5RR2LwggXU1WfS0hmihtz4Lnn?=
 =?us-ascii?Q?uVZp5HTyDUxyg1f/K8stW8UIYvlUBvDewvzOnrsZTKUmq/SoiYWLu959oxc3?=
 =?us-ascii?Q?9PWkWEiltZnWRWuGUc5JK7Xv4+5Q+RlIaLYN4+YUE20AB6Jh43OIJqaIG53N?=
 =?us-ascii?Q?IySpXQRdriAGK45FGFHxRfsEkiJjSVOEaiiac71tJRRCVzM5rrLBm3JzhOSC?=
 =?us-ascii?Q?iZ/Uznbu74y4B2cvTxRiPYL8XmkmtH7Tc+yNW//zt8KprNLggoT1djG/gIRC?=
 =?us-ascii?Q?lQOaVFTFEmWaRH5EFAOuEgeZfhQW+4qMAJL8PFPxY2HrTMJmAbVsnEk3vIJU?=
 =?us-ascii?Q?jO3Q7zqzjpfU2oiMLuODPIp0Nd+qBWCTcKsFSPFmaRz60fwSMlwPpwI6k6fJ?=
 =?us-ascii?Q?IUhwzGQqTnAA7O4j1epODZRWXvRxBy0zu/RkIkSuIPGuNI42g0R0D7PtOuyZ?=
 =?us-ascii?Q?xG6IrXDIz6BA29OYOdCQ6hqaM2Sg4Wu3e6TRuIgPmLx0W87HVnR2E+AzAcZ4?=
 =?us-ascii?Q?yk6enioa3CKFUDCMkOBY6qOOSHeNorTOtsAiwDP7iSPkOBFv9p9rpOw5O4rl?=
 =?us-ascii?Q?sY/mC8sR2bpX2nw7N2KLqhU424e621ebeb7OyLl7BVRx7mHEprH4BA2P9+45?=
 =?us-ascii?Q?+Z819L8VCSfXY898yR5Zyl0opjLB5nHkvLI9JLN/UWE+oNg8b4QJ0xB0cqEm?=
 =?us-ascii?Q?10Mn+w6REiFJ88gVUsn2ZZ5p6SXwn7M=3D?=
X-Exchange-RoutingPolicyChecked: kJzPZPiIBIUMiNVaPjTyOvg3HtTVx1v8Gl4IyW+1jFGaURhDRF+ZNtYAOn8tyc7lPDncWD8NQuXzQD1z9niTzo7+LP338Oi0KwYN8k4iz5GRy1lav6MCEI5WHtl9S/06GOFdFhwGcLW3FsPAxfnGOTkKpwvg/mm3L0FPJFUEWpxTDr9u4rOloYwcFaIlzXfKWYa5boQElcGwutlVXQz0ZIYpzidmJYjkoPkY5O8CjtXm0WMSd3laIkjds/SkoqlhbqbaUUVl7ajqmDzk/f7djl4noLf9Yzkr2dcKkjXOpFA2QmMcWvLM50WftVM35lSi/g29WzZn8JSpnuvUbbEDDw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 54e06306-f912-4376-9e1c-08df525141ea
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 04 Dec 2026 21:55:06.6353 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mYXoalIYd0L/IPjXU+8RPIoh8Fh5mAG+r6b2h7BCg6U8Il+8L4ht7bRMr6Uqs19cCeZ/ADrIAMcHn6kx4xufQCv4SVE80Zs0hIhAYwR/ARk=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7580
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

On Thu, Dec 03, 2026 at 04:21:14PM -0800, Umesh Nerlige Ramappa wrote:
> On Wed, Dec 02, 2026 at 10:06:17PM -0800, Harish Chegondi wrote:
> > As per the recent BSpec update, disable TDL clock gating during
> > EU stall sampling.
> 
> nit: I would reword it as below
> 
> BSpec recently included a missing programming note for EU stall.
> As per the update, disable TDL clock gating during EU stall sampling.
> 
> > 
> > Bspec: 60997
> > Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
> > ---
> > v2: Disable clock gating for all GPUs, not just CRI
> 
> You also need a fixes tag to the commit that introduced EU stall, since this
> is applicable to all platforms.
> 
> > 
> > drivers/gpu/drm/xe/regs/xe_gt_regs.h |  1 +
> > drivers/gpu/drm/xe/xe_eu_stall.c     | 11 +++++++++++
> > 2 files changed, 12 insertions(+)
> > 
> > diff --git a/drivers/gpu/drm/xe/regs/xe_gt_regs.h b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
> > index 06d45b1f2218..973901feb09c 100644
> > --- a/drivers/gpu/drm/xe/regs/xe_gt_regs.h
> > +++ b/drivers/gpu/drm/xe/regs/xe_gt_regs.h
> > @@ -378,6 +378,7 @@
> > 
> > #define SUBSLICE_UNIT_LEVEL_CLKGATE2		XE_REG_MCR(0x9528)
> > #define   CPSSUNIT_CLKGATE_DIS			REG_BIT(9)
> > +#define   TDLUNIT_CLKGATE_DIS			REG_BIT(0)
> > 
> > #define SSMCGCTL9530				XE_REG_MCR(0x9530)
> > #define   RTFUNIT_CLKGATE_DIS			REG_BIT(18)
> > diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
> > index c918fe3851c4..c384a95f4c88 100644
> > --- a/drivers/gpu/drm/xe/xe_eu_stall.c
> > +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
> > @@ -719,6 +719,11 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
> > 		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
> > 					  REG_MASKED_FIELD_ENABLE(DISABLE_DOP_GATING));
> > 
> > +	/* Disable TDL clock gating */
> > +	reg_value = xe_gt_mcr_unicast_read_any(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2);
> > +	reg_value |= TDLUNIT_CLKGATE_DIS;
> > +	xe_gt_mcr_multicast_write(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, reg_value);
> 
> I think you should introduce a new helper in xe_gt_mcr.c that will do
> this read-modify-write (RMW) and wrap that in mcr_lock/mcr_unlock
> otherwise you could run into races with anyone else touching this register.
> 
> The helper should be along the lines of other helpers in that file that
> utilize underlying primitives.
> 
> Adding Matt Roper/Matt Brost to confirm if it's okay to add a new helper in
> xe_gt_mcr.c.
> 

mcr_lock is intended to ensure we aren't racing on the steering control
register (0xfd4) when two different MCR operations are in flight at the
same time; it wasn't really intended to prevent concurrent access to a
specific register other than the steering control register, but I don't
have a problem with adding an xe_gt_mcr helper function for multicast
RMW operations since this is probably a pattern that will come up in
various places over time and the whole RMW is a very short operation so
holding the lock over both the read and the write shouldn't be a
concern.

Just checking for current races...these enable/disable functions are
called with gt->eu_stall->stream_lock held farther up the call chain, so
no racing of EUstall vs EUstall is possible here; the only concern is
EUstall racing with other parts of the code. It looks like the OA code
is also doing RMW's of SUBSLICE_UNIT_LEVEL_CLKGATE2 for the
implementation of Wa_22020580414 so we could potentially be racing there
if EUstall and OA are both doing enable/disable flows at the same time.


Matt

> Thanks,
> Umesh
> > +
> > 	for_each_dss_steering(xecore, gt, group, instance) {
> > 		write_ptr_reg = xe_gt_mcr_unicast_read(gt, XEHPC_EUSTALL_REPORT, group, instance);
> > 		/* Clear any drop bits set and not cleared in the previous session. */
> > @@ -864,6 +869,7 @@ static int xe_eu_stall_enable_locked(struct xe_eu_stall_data_stream *stream)
> > static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
> > {
> > 	struct xe_gt *gt = stream->gt;
> > +	u32 reg_value;
> > 	int ret = 0;
> > 
> > 	if (!stream->enabled)
> > @@ -875,6 +881,11 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
> > 
> > 	cancel_delayed_work_sync(&stream->buf_poll_work);
> > 
> > +	/* Enable TDL clock gating */
> > +	reg_value = xe_gt_mcr_unicast_read_any(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2);
> > +	reg_value &= ~TDLUNIT_CLKGATE_DIS;
> > +	xe_gt_mcr_multicast_write(gt, SUBSLICE_UNIT_LEVEL_CLKGATE2, reg_value);
> > +
> > 	if (XE_GT_WA(gt, 22016596838))
> > 		xe_gt_mcr_multicast_write(gt, ROW_CHICKEN2,
> > 					  REG_MASKED_FIELD_DISABLE(DISABLE_DOP_GATING));
> > -- 
> > 2.43.0
> > 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
