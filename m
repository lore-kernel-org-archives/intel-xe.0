Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52178606A335
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 20:21:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SCjQDQPD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1EDF1112E93;
	Thu, 10 Dec 2026 20:20:56 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 497E0112E9E
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 20:20:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796934051; x=1828470051;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=mUCAgMI6Lupyd/NOOYpd1Gu3GuiN9SyJ2KPqaLiHTZM=;
 b=SCjQDQPDSwVOglY2PAtNZOqhSLhLromkOXLoKhnrp07i8P7/ibS5PHAc
 1omx6YfnsH23MVjGAaM3W/LdemtGfkO9lWekW5OQTdXLuJrfii9qPvFjp
 YSItKgBlUVfl3bBSi4VyGm3TeXI0VUAL06EwhPsQaEEFhlaZl8i63oz6Z
 3PAuYTgubrbuUhCHNVCD+l0+Mf3OVJrWlnTHoeDXuPcHHQsRxeAy5z9ab
 PZUExgfwgBQf5g7hKJKzHJsAY6+qze/FcLHafW3aQihR4nHXPpgiz9ZnZ
 jxcvs/R+ZyDt97R768YGPi8On7xjV+9yd3wyZfXaiuRGyeoL8aQf41Y7K w==;
X-CSE-ConnectionGUID: U3umXa+RQhebL4XhXR25ug==
X-CSE-MsgGUID: jPgFVGIYT7m/7tuOR8M9qA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5956853"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5956853"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:20:50 -0800
X-CSE-ConnectionGUID: ZlqhmKYyRh6Jb0/q2tJf6Q==
X-CSE-MsgGUID: qkqiaK3dS1++un+/TBTOuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15695995"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 12:20:49 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:20:49 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 12:20:49 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.50)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 12:20:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=R+85olJfoVeF6je5mUw3uta3Jjxw/Ud/s2wZkP0OWDXwmHKe3x+a+HsrdGuSxJYt/89XvfXnIJ+aeH1LPwRwBz8S3rt3u5Rsucu8ZKZiiF7nyi28n51XoWHLvQcjGEmEDmHxAr7suPfqbIXpUyHSRWF0+UxPZcYuLtGVX61tsEqt9e6kCyyslgUHXDtk0yDScSpCoCUqNQHVRFVm69sDPctEp8lv+nf4CgPWaAHoevmKgVHFgCpWX3t3dO1vcIRdJALwqKA8tcUdPD3S4lxWOrd4GEgYt++t6k08JE27+T8PvlswOd9ZOaL3INSerFu2oztfIEW1HT4CyGmB9o8D7A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iJSJPd4uvfU9DO3PIApxiGkd6gPSmUM0c9s9sfg00SQ=;
 b=I1EfYjzxkgHq0uEWhSrh4ifLIYdpzXs9mCfcTEcKIQDribcfyeQ4jCWW4pmOoC+EqFeHZcdr2wJsaZSj1iq9ezRRXVjObTc9jDTcuMqR0Q/NnIkfluX9aiHw4bn2chQ1atDmZjC8eJmH0y1aEAQuhIUV80T1oLUdWcNXjg2BX/PDkRXa53Gp5GLSkP1v5N9E0tK3wByARzt46OMnxEr4KP6uJgI8/HGSuuV4pRbcmEaigqxcohChZEsD9qNrURYmzWCipLidC1zXZ/UJuWeGuZcUpeNDG8odlEOG+lWWfJ0OpBjAw6rjKpUkI8fU+IY6nFuBpseCUgqIY/tCOdskew==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 LV0PR11MB135625.namprd11.prod.outlook.com (2603:10b6:408:3e0::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 20:20:44 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 20:20:43 +0000
Date: Thu, 10 Dec 2026 15:20:40 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: "Poosa, Karthik" <karthik.poosa@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Soham Purkait <soham.purkait@intel.com>, 
 "Michael J . Ruhl" <michael.j.ruhl@intel.com>
Subject: Re: [PATCH v2 10/14] drm/xe/debugfs: Read the residencies as PMT
 samples
Message-ID: <axsJmBwVxtDn9JQp@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-26-rodrigo.vivi@intel.com>
 <6df00185-9ca3-4991-9ce2-56f365671ff3@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <6df00185-9ca3-4991-9ce2-56f365671ff3@intel.com>
X-ClientProxiedBy: SJ0PR05CA0178.namprd05.prod.outlook.com
 (2603:10b6:a03:339::33) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|LV0PR11MB135625:EE_
X-MS-Office365-Filtering-Correlation-Id: f105e9f2-0eb9-453d-6ece-08df56fb1105
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|376014|366016|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261028144727099003|261022105027099003|261026140227099003|261021123027099003|261009223027099003|261021121427099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: vQ7n5EjuyyDnlecQh7AawosbzILTxNdpv6J/IOaPpdqkI2yHKs3XMvoAZA8X+bjlzYQgKdtW8uKKsTZVU+2gxykCJulWv7rfdasdnEKGn1BhXsMaNhIor6znefhfOJV3lUsdjE+69McCCJrqA5dliMYJUNnvOZ9SPbWWPRzzB4hEyWpXkhEFLkcfrMHdlu1e6sP/Ys50lM3Efnc6X6XD2JE1LB9I2U/gNDY79iDOeNMZQVqZgeJ87rYJl/0Ku6/EJddAwo+VaMHFcqF6avBztr6RNCQBEtttUtVNWS92FBLW4vHVEyenY1Ph9FBvYX9FG1YNfLqPY7x55ZfeISJhqXQjkDwnpfJPPjoqpZG/+vt60yCQRLkOoL3gZ3Tch2hoKzsmU0EBR9RI0krbaDJoyUfFfb91qSuu9LukCsDVuCFLxli6fTc2rKK4hjZBiIwQbj8rbQOPUdrmZWhItaJYsvnsVc9ipe1YPyqdTans3sh2Sgbxax+TQNupx3vgGiBtiqWRIkOZvQBlanRyV72WjQyuQnTR9MGYb/2gcw/JM6/luR1iABKrkVtSldAk9ULI9FY8Q0dMMpTGo2GjhVx9n01ZVC+yr/kIARw+ilSZIstLBSZagiFDY5uji51iaK3NVilXfFCwCNB/P81MBPuqGCql6yNpheHN2gwTGrEClnM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(376014)(366016)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261028144727099003)(261022105027099003)(261026140227099003)(261021123027099003)(261009223027099003)(261021121427099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?4RiCcqvzu68uT+m8NDyuEukYAKu60jZSpk30S4TtGjVi7kSbrkruZQNecx?=
 =?iso-8859-1?Q?CpQsPX6DwNgGtyj3JOV829PGWfRX4MlKXdEpy1dCuFHCyEc8TvjaElXO2U?=
 =?iso-8859-1?Q?GCIoYJEftE6uQ/GE0pDsiEU5ky/fdxyrKHklxs1AC+JdHFzR4jQwqrr/we?=
 =?iso-8859-1?Q?TS1kdpbW31KmlELYoqrUnFWLe3F5RRBp0W2+LWVFlTAByhrgGQnHaKsfuc?=
 =?iso-8859-1?Q?rNGl+gmEreXFHSsNYVVZSwHQH7ekxjEz5Vl8znri7PHGbfcQPXfcbcg99n?=
 =?iso-8859-1?Q?Lo+a9KbMDGKf8g6uPEYJLQWPY05AHYWDua/Ad+HyI5CTMGOXlVwqzIGKhS?=
 =?iso-8859-1?Q?a4jcG/tZ+zkCcD9xGzviUD480rf+gFofXaEa43u5Yv9xICffWU9STlMPyu?=
 =?iso-8859-1?Q?/dlCkNIuGLi7FKxWxNgxf2VqdvgTvzH3dmeUyAzJR6ggcS10vODrCsIw3Y?=
 =?iso-8859-1?Q?SMX3qaLRN80UmJgA+2Jv1DGMdCPC39ER3UPbcXPsf/3X0h3jvETrkq7WEE?=
 =?iso-8859-1?Q?6EkLAIvjXcVzozXuw08KA8irmU70tdlbsEKBZqIV4Q4BW3Rgir6siNxaNi?=
 =?iso-8859-1?Q?C0/768ejb8r7EPpmKPexygAD+4A7GF6qW+TJl2iLVZVPyfVrkefppZUesb?=
 =?iso-8859-1?Q?ZCCVEamFDV/cSpeFvkOkNNHxc1RLF2Jaxaf2DNqFH6unKLbYTBVVSM19QB?=
 =?iso-8859-1?Q?qCbhAswmppNdX42vuHq6x7snOK2JGdGRBw/uCIRMwI8vKjFbSQGnW3X5yT?=
 =?iso-8859-1?Q?I6bw5h0ZVXAbV8chE1mS3pPOFFZh2AMUd6PcYxVSbaGIo6JihoG5kZDp6a?=
 =?iso-8859-1?Q?Bw139oUWoAI4A+jm1/PnZh2Jxw+as3nTMjkvT3/mW07qIa567AbSheQ0qo?=
 =?iso-8859-1?Q?m+dPA+CsjyxshFP0Gmqfce33iEalYxVWgyro3lU+bGu0cZIDtAy7/FGrwE?=
 =?iso-8859-1?Q?iyttYXsoU/TmPp0GrzEpblBl4v6+HwP7UjL2kjupB3DeNy9DNlTotArgZJ?=
 =?iso-8859-1?Q?5MdRkrA9Fo5y6kIJRasr0nk6gngzJITbSAPRstslsw7Fky6ACEFnGbxWCC?=
 =?iso-8859-1?Q?xC1mFL+rdBIhLphwYkocO/XoQ7s6ewnIQkUmrvd4tYZ7dFtjAiRuBUfhdx?=
 =?iso-8859-1?Q?1kAgV0sujI1L1uCKqBtyyhyzQSlAIflQv8SKGo9T/tiLEGDxbvrSmAvj2h?=
 =?iso-8859-1?Q?wUtDqfQ0wkthzJo3fEDsXAdzoWaDZc4xeHcid+VPL2VRkjj4mNfdAzeSJj?=
 =?iso-8859-1?Q?K5bVEAVLBRBKMVp1E9xvC0VvWJxPIhiVPG2KFi0+/Exm13IS7GrjDlgFnP?=
 =?iso-8859-1?Q?WXuTsvMkZg3oYtKg8CtqftTLj7GK7m7WlTR7p1HpJjFhVfM8LLO9fglsji?=
 =?iso-8859-1?Q?EVU5LkA2T5jRrL3DBUn1KcoXed/r7A1kfxXP1gtgQ9cOFPJb7ijfZNI1Tj?=
 =?iso-8859-1?Q?mM+XS9Y1lrVcV88BloDT3+KCZZf5oiKrP7kPHUkYlo2Kd2GPBzmL1mqTcs?=
 =?iso-8859-1?Q?jYUy+DbbueI7Q3NBxvqfHDj11tmdgcm8voEorkDrNxnQqTbl8Gl+9gqGG2?=
 =?iso-8859-1?Q?O9IN602AkUeE3nBHaGQBmHsZDBu4P+VxwGxeT++rYd7iOG2w83FAVoulPt?=
 =?iso-8859-1?Q?Xz5PtsjUbpXP6sl7F332Fofysjdv2uXLL8PufRxOI8EcOIeOBypBK8NVDK?=
 =?iso-8859-1?Q?qVnwwPpE2DBa6hps/cRExc6zpYNEyrVyRmFw0l0plwQpTatXo/otSkaGe2?=
 =?iso-8859-1?Q?TU3iYP4W55jom9RyemeUh+clzr21dmaFgwvKRWcbyv4X7uyw3ein7osi4p?=
 =?iso-8859-1?Q?mL7hg/xgzg=3D=3D?=
X-Exchange-RoutingPolicyChecked: VKzHhtnGn0PNvbdGUe6lkzXufOClTBP8hKgGIwOlvx4tf1vKq3uDNfAgvKUAhubFOlwkADatlBZLdqXxbV5rClsflCZjQ/Gq6Jgl1hjjph8DZjrmf2G7euXCx1dfHEeJ6Ugs3svdA02++bW36uzyHaYLWAtdZd1VBFDWD+NIcSyiFiLHyTrzuUSXsDgQuaIasI0XtlK3JyI0p2cKXLT4rkNJsv6zVZjErbcCUXrPq8Q9sy51IB0LRxxkqtw6t9Gjt1IQuq2B09a/Hya1fhog8Rr0pvbyst35k2TnXRHIJfg+w6GD7CcgrpLUwe2X5cco6mdJYu1CV7fkyqjPO4ZYNQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: f105e9f2-0eb9-453d-6ece-08df56fb1105
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 20:20:43.4471 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 97nyQH71oiceswRnuLjCYHlfOZ6wXYEMNAWQ0NWWTXneGuShxcaHSVZmlCahIwtDAtFyCBs/3CMdkMyurlqGRg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB135625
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

On Thu, Dec 10, 2026 at 11:38:59PM +0530, Poosa, Karthik wrote:
> 
> On 10-12-2026 04:12, Rodrigo Vivi wrote:
> > Read the package and PCIe link residencies with xe_pmt_read_sample()
> > instead of reading them at fixed offsets. Add their definitions to the
> > PUNIT GUIDs, at the offsets read today, and remove the fixed offsets.
> > 
> > No functional change.
> > 
> > Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
> > Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> > ---
> >   drivers/gpu/drm/xe/regs/xe_pmt.h | 12 ----------
> >   drivers/gpu/drm/xe/xe_debugfs.c  | 36 ++++++++++++++---------------
> >   drivers/gpu/drm/xe/xe_vsec.c     | 39 ++++++++++++++++++++++++++++++++
> >   drivers/gpu/drm/xe/xe_vsec.h     | 18 +++++++++++++++
> >   4 files changed, 74 insertions(+), 31 deletions(-)
> > 
> > diff --git a/drivers/gpu/drm/xe/regs/xe_pmt.h b/drivers/gpu/drm/xe/regs/xe_pmt.h
> > index b9e2edb38a50..a736146edf90 100644
> > --- a/drivers/gpu/drm/xe/regs/xe_pmt.h
> > +++ b/drivers/gpu/drm/xe/regs/xe_pmt.h
> > @@ -17,16 +17,4 @@
> >   /* for CRI discovery and telemetry are in an indexed window */
> >   #define CRI_PMT_OFFSET			(SOC_BASE + XE_PMT_BASE_OFFSET)
> > -/* PMT telemetry sample offsets, see xe_pmt_read() */
> > -#define BMG_MODS_RESIDENCY_OFFSET		(0x4D0)
> > -#define BMG_G2_RESIDENCY_OFFSET		(0x530)
> > -#define BMG_G6_RESIDENCY_OFFSET		(0x538)
> > -#define BMG_G7_RESIDENCY_OFFSET		(0x4B0)
> > -#define BMG_G8_RESIDENCY_OFFSET		(0x540)
> > -#define BMG_G10_RESIDENCY_OFFSET		(0x548)
> > -
> > -#define BMG_PCIE_LINK_L0_RESIDENCY_OFFSET	(0x570)
> > -#define BMG_PCIE_LINK_L1_RESIDENCY_OFFSET	(0x578)
> > -#define BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET	(0x580)
> > -
> >   #endif
> > diff --git a/drivers/gpu/drm/xe/xe_debugfs.c b/drivers/gpu/drm/xe/xe_debugfs.c
> > index 4ca53b0b5e80..174e2893b038 100644
> > --- a/drivers/gpu/drm/xe/xe_debugfs.c
> > +++ b/drivers/gpu/drm/xe/xe_debugfs.c
> > @@ -149,16 +149,14 @@ static void xe_fault_inject_debugfs_register(struct xe_device *xe,
> >   	}
> >   }
> > -static void read_residency_counter(struct xe_device *xe, u32 offset, const char *name,
> > -				   struct drm_printer *p)
> > +static void read_residency_counter(struct xe_device *xe, enum xe_pmt_sample sample,
> > +				   const char *name, struct drm_printer *p)
> >   {
> > -	u32 record = xe->info.platform == XE_CRESCENTISLAND ? XE_PMT_CRI_PUNIT :
> > -							       XE_PMT_BMG_PUNIT;
> >   	u64 residency = 0;
> >   	int ret;
> > -	ret = xe_pmt_read(xe, record, offset, &residency, sizeof(residency));
> > -	if (ret != sizeof(residency)) {
> > +	ret = xe_pmt_read_sample(xe, sample, &residency);
> > +	if (ret) {
> >   		drm_warn(&xe->drm, "%s counter failed to read, ret %d\n", name, ret);
> >   		return;
> >   	}
> > @@ -303,19 +301,19 @@ static int dgfx_pkg_residencies_show(struct seq_file *m, void *data)
> >   	guard(xe_pm_runtime)(xe);
> >   	static const struct {
> > -		u32 offset;
> > +		enum xe_pmt_sample sample;
> >   		const char *name;
> >   	} residencies[] = {
> > -		{BMG_G2_RESIDENCY_OFFSET, "Package G2"},
> > -		{BMG_G6_RESIDENCY_OFFSET, "Package G6"},
> > -		{BMG_G7_RESIDENCY_OFFSET, "Package G7"},
> > -		{BMG_G8_RESIDENCY_OFFSET, "Package G8"},
> > -		{BMG_G10_RESIDENCY_OFFSET, "Package G10"},
> > -		{BMG_MODS_RESIDENCY_OFFSET, "Package ModS"}
> > +		{XE_PMT_G2_RESIDENCY, "Package G2"},
> > +		{XE_PMT_G6_RESIDENCY, "Package G6"},
> > +		{XE_PMT_G7_RESIDENCY, "Package G7"},
> > +		{XE_PMT_G8_RESIDENCY, "Package G8"},
> > +		{XE_PMT_G10_RESIDENCY, "Package G10"},
> > +		{XE_PMT_MODS_RESIDENCY, "Package ModS"}
> >   	};
> >   	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
> > -		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
> > +		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
> >   	return 0;
> >   }
> > @@ -330,16 +328,16 @@ static int dgfx_pcie_link_residencies_show(struct seq_file *m, void *data)
> >   	guard(xe_pm_runtime)(xe);
> >   	static const struct {
> > -		u32 offset;
> > +		enum xe_pmt_sample sample;
> >   		const char *name;
> >   	} residencies[] = {
> > -		{BMG_PCIE_LINK_L0_RESIDENCY_OFFSET, "PCIE LINK L0 RESIDENCY"},
> > -		{BMG_PCIE_LINK_L1_RESIDENCY_OFFSET, "PCIE LINK L1 RESIDENCY"},
> > -		{BMG_PCIE_LINK_L1_2_RESIDENCY_OFFSET, "PCIE LINK L1.2 RESIDENCY"}
> > +		{XE_PMT_PCIE_LINK_L0_RESIDENCY, "PCIE LINK L0 RESIDENCY"},
> > +		{XE_PMT_PCIE_LINK_L1_RESIDENCY, "PCIE LINK L1 RESIDENCY"},
> > +		{XE_PMT_PCIE_LINK_L1_2_RESIDENCY, "PCIE LINK L1.2 RESIDENCY"}
> >   	};
> >   	for (int i = 0; i < ARRAY_SIZE(residencies); i++)
> > -		read_residency_counter(xe, residencies[i].offset, residencies[i].name, &p);
> > +		read_residency_counter(xe, residencies[i].sample, residencies[i].name, &p);
> >   	return 0;
> >   }
> > diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> > index b2d62699643c..5d29dad28efd 100644
> > --- a/drivers/gpu/drm/xe/xe_vsec.c
> > +++ b/drivers/gpu/drm/xe/xe_vsec.c
> > @@ -820,6 +820,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
> >   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
> >   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> >   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> > +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> > +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> > +	/* ADM_C6_RESIDENCY in this revision */
> > +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> 
> can you avoid adding it here, as it is not there ?

It's on purpose. Trying to keep the base patches as non-functional only.
Then, patch 13 with the Fixes you pointed out remove it all.
Easier to understand and bisectable.

> 
> offsets are fine though.
> 
> > +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> > +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> > +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
> >   };
> >   /* BMG G21 and G31 PUNIT rev2: BMG/PUNIT/BMG_G{2,3}1/rev2/bmg_punit_aggregator.xml */
> > @@ -831,6 +841,16 @@ static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] = {
> >   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
> >   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> >   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> > +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> > +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> > +	/* ADM_C6_RESIDENCY in this revision */
> same as above.
> 
> > +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> > +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> > +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> > +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
> >   };
> >   /* BMG G21 and G31 PUNIT rev3: BMG/PUNIT/BMG_G{2,3}1/rev3/bmg_punit_aggregator.xml */
> > @@ -842,12 +862,31 @@ static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] = {
> >   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
> >   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> >   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> > +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> > +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> > +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> > +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> > +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> > +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
> >   };
> >   /* CRI PUNIT rev0 and rev1: CRI/CRI_X2_PUNIT/rev{0,1}/cri_punit_aggregator.xml */
> >   static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
> >   	/* The whole SampleGroup, MINOR_VERSION to ENGINEERING_VERSION */
> >   	[XE_PMT_PUNIT_VERSION]			= XE_PMT_SAMPLE(20, 64, 0, 63),
> > +	/* The BMG offsets, not the ones of this revision */
> > +	[XE_PMT_G2_RESIDENCY]			= XE_PMT_SAMPLE(166, 64, 0, 63),
> > +	[XE_PMT_G6_RESIDENCY]			= XE_PMT_SAMPLE(167, 64, 0, 63),
> > +	[XE_PMT_G7_RESIDENCY]			= XE_PMT_SAMPLE(150, 64, 0, 63),
> > +	[XE_PMT_G8_RESIDENCY]			= XE_PMT_SAMPLE(168, 64, 0, 63),
> > +	[XE_PMT_G10_RESIDENCY]			= XE_PMT_SAMPLE(169, 64, 0, 63),
> > +	[XE_PMT_MODS_RESIDENCY]			= XE_PMT_SAMPLE(154, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(174, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(175, 64, 0, 63),
> > +	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(176, 64, 0, 63),
> >   };
> 
> as all the platforms to date, have same offsets for residencies, can we have
> single macro for the residency samples ?

They are not the same though.
G7 is only in BMG rev3 and CRI has them at other offsets.
Also my goal is to keep each table as a plain copy of its XML,
so a new revision is a copy and paste and easy to check against
the XML.

Everything else is accepted. Thanks for the reviews.

> 
> #define XE_PMT_COMMON_RESIDENCY_SAMPLES                \
>     [XE_PMT_G2_RESIDENCY] = XE_PMT_SAMPLE(166, 64, 0, 63),    \
>     [XE_PMT_G6_RESIDENCY] = XE_PMT_SAMPLE(167, 64, 0, 63),    \
>     [XE_PMT_G7_RESIDENCY] = XE_PMT_SAMPLE(150, 64, 0, 63),    \
>     [XE_PMT_G8_RESIDENCY] = XE_PMT_SAMPLE(168, 64, 0, 63),    \
>     [XE_PMT_G10_RESIDENCY] = XE_PMT_SAMPLE(169, 64, 0, 63),    \
>     [XE_PMT_MODS_RESIDENCY] = XE_PMT_SAMPLE(154, 64, 0, 63),    \
>     [XE_PMT_PCIE_LINK_L0_RESIDENCY] = XE_PMT_SAMPLE(174, 64, 0, 63), \
>     [XE_PMT_PCIE_LINK_L1_RESIDENCY] = XE_PMT_SAMPLE(175, 64, 0, 63), \
>     [XE_PMT_PCIE_LINK_L1_2_RESIDENCY] = XE_PMT_SAMPLE(176, 64, 0, 63),
> 
> 
> static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] =
> {
>     /* Existing entries */
>     XE_PMT_BMG_RESIDENCY_SAMPLES
> };
> 
> static const struct xe_pmt_sample_def bmg_punit_rev2[XE_PMT_SAMPLE_COUNT] =
> {
>     /* Existing entries */
>     XE_PMT_BMG_RESIDENCY_SAMPLES
> };
> 
> static const struct xe_pmt_sample_def bmg_punit_rev3[XE_PMT_SAMPLE_COUNT] =
> {
>     /* Existing entries */
>     XE_PMT_BMG_RESIDENCY_SAMPLES
> };
> 
> static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>     /* Existing entries */
>     XE_PMT_BMG_RESIDENCY_SAMPLES
> };
> 
> Any thoughts on this ?
> >   static const struct {
> > diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> > index f99d6f4a2213..14ebfd0b7bf3 100644
> > --- a/drivers/gpu/drm/xe/xe_vsec.h
> > +++ b/drivers/gpu/drm/xe/xe_vsec.h
> > @@ -17,6 +17,15 @@ struct xe_device;
> >    * @XE_PMT_FAN2_PWM: PWM of fan 2
> >    * @XE_PMT_FAN3_PWM: PWM of fan 3
> >    * @XE_PMT_PUNIT_VERSION: PUNIT firmware version, as struct xe_pcode_version
> > + * @XE_PMT_G2_RESIDENCY: package G2 residency
> > + * @XE_PMT_G6_RESIDENCY: package G6 residency
> > + * @XE_PMT_G7_RESIDENCY: package G7 residency
> > + * @XE_PMT_G8_RESIDENCY: package G8 residency
> > + * @XE_PMT_G10_RESIDENCY: package G10 residency
> > + * @XE_PMT_MODS_RESIDENCY: package ModS residency, ModS_RESIDENCY
> > + * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
> > + * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
> > + * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
> >    * @XE_PMT_SAMPLE_COUNT: number of samples
> >    *
> >    * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> > @@ -30,6 +39,15 @@ enum xe_pmt_sample {
> >   	XE_PMT_FAN2_PWM,
> >   	XE_PMT_FAN3_PWM,
> >   	XE_PMT_PUNIT_VERSION,
> > +	XE_PMT_G2_RESIDENCY,
> > +	XE_PMT_G6_RESIDENCY,
> > +	XE_PMT_G7_RESIDENCY,
> > +	XE_PMT_G8_RESIDENCY,
> > +	XE_PMT_G10_RESIDENCY,
> > +	XE_PMT_MODS_RESIDENCY,
> > +	XE_PMT_PCIE_LINK_L0_RESIDENCY,
> > +	XE_PMT_PCIE_LINK_L1_RESIDENCY,
> > +	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
> >   	XE_PMT_SAMPLE_COUNT,
> >   };
