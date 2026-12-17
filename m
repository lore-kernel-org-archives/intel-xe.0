Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C551606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 21:02:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KB47Jtid
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DB27A10E963;
	Thu, 17 Dec 2026 21:02:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id ED13B10E963
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 21:02:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797541322; x=1829077322;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=wEmmePjuQfgja61eir0dG0w2JjfV/KKG4S/5FTT8ErU=;
 b=KB47JtidPqSQ9K369c9QKZQmv679uhaZNEEf+SByAaEGAiKrz/hb1zOb
 Gb1VnKCZHvcqPi3GLXUofzYVB7o31o//hAA1Oo2o+igVtFkMf3rDXAvHq
 BvXTSnkJtz2SUF21LJcvBDqgQeoLPHttyPL5YIxzmTKpU0cWhJlUw+lhy
 sTk1cF2b3pcjqAbeip146mn5e56zkf9x+tUSaCKXTDXrsDqpAlMiEbbQ8
 uqsHDGDXgFvt7XQ7ZaACEgplAkzudk1yQh71MACsLfEiDY4k8qpRniTu/
 gtKDT5ESK9YgMelhmIYnJYFMskT1Ld0HBUXu1Jg53gdO7bp0/v8EiTkJ7 A==;
X-CSE-ConnectionGUID: 4ZKICXr3Sg6kzcSdC2TrAQ==
X-CSE-MsgGUID: +wW0AIb5Q2mDVFIzLGEjOg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6703685"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6703685"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:02:01 -0800
X-CSE-ConnectionGUID: 33nfVAvaQGWe6B6h9/oUkg==
X-CSE-MsgGUID: 80dcU/XrTf2HmsTqVCNR0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17795117"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 13:02:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 13:02:00 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 13:02:00 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.27) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 13:02:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=E5ZLUU8MSx5Dwu+FqEwqevfR0AlyMMaakGHbu4XZto+h86BARE0u6asQcapm+CZLEVBaECK5jpF3+6Rwi3rLCZuXjVwNqj3kBmxPoAKQ4ejK7XFOAH4LbxwFMFBULBA47XazTcCwqvaHvMskLkRn648ipwOSu1lTuNAqVhaNUzOsZV+q2f0sNVO8Wub9CYhimd9rQEtO0++H5FxONETvLXyQylt1OOp0ocT/dJMxYgYgvqAcXWBel4V3PpQa2pE8K6IgZuLLP32cUgAQVwWImZ4PylR64gU4di8WcYnB7AgkyFYHlS8yCZDaLlAVxitxBbqibBTji7Jf+2gnmigPtA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wEmmePjuQfgja61eir0dG0w2JjfV/KKG4S/5FTT8ErU=;
 b=yaGlNQfDXObf4pYoi4LfckkFE2smtLALdIyoJ103TguZEfgw5fODiyeJrW8fZq3WCL+rsm4DqWlxCASqRB7cG/UnkqNHC/DpeenkAhgGQ/qQzwbE2bloxT1zXE/IL6taI1O6kijRz0I7tgB+s9gIvngdB+YQuJzBFRqgH3Sue6XjQ6arVyF/SdU3BRRu5opk7HwKf4+159sOselM0N6ryqnr3q+4G40NBzm4zPB68YQivoLOl9eKhpo7eG7r6JcB6ZjGGmUO9smonO8bawQWXlnz7W5myap+JfebvySbbJ+wKVZazvvoSbgOQey4tIcLfNy+ppFGGGDj67dgxeKxQQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SA0PR11MB4766.namprd11.prod.outlook.com (2603:10b6:806:92::20) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.709.10; Thu, 17 Dec 2026 21:01:56 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 21:01:56 +0000
Date: Thu, 17 Dec 2026 16:01:52 -0500
From: Rodrigo Vivi <rodrigo.vivi@intel.com>
To: Karthik Poosa <karthik.poosa@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <soham.purkait@intel.com>, <ravi.kishore.koppuravuri@intel.com>
Subject: Re: [PATCH v3 2/2] drm/xe/hwmon: Expose memory voltage
Message-ID: <ayRNwIv_OM9uUX0x@intel.com>
References: <20261217154020.1292492-1-karthik.poosa@intel.com>
 <20261217154020.1292492-3-karthik.poosa@intel.com>
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261217154020.1292492-3-karthik.poosa@intel.com>
X-ClientProxiedBy: SJ0PR05CA0183.namprd05.prod.outlook.com
 (2603:10b6:a03:330::8) To DS7PR11MB5990.namprd11.prod.outlook.com
 (2603:10b6:8:71::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS7PR11MB5990:EE_|SA0PR11MB4766:EE_
X-MS-Office365-Filtering-Correlation-Id: 7ffc5d52-c804-4d6f-dacf-08df5c80fc07
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|18002099003|22082099003|261026140227099003|10067099003|261026121527099003|261028144727099003|56012099006|261102123227099003|261021123027099003|261021121427099003|261022105027099003|6133799003|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: qZCwzXfKRHY113rJAOjVEFO8o8jMDKWSuu+YPbdSGcgAQgQ/ntmpAjhQ1EbpVQ0mKg5StB+3HYyEFU5fqXw7lNuKHJDj5sW3kywbEjry+ei6VCQySMlSfyVxmYaPe3hcABOjTqhQ9SNvTHVdU8mPGpyWtsg0Oog6N099dVZOA1QuQXoruFB+/kaIgmRnQ/LD6U1p7+d/ycURUJ0OJbM6Z3tPbSOJUcVCMwUCLqqRf9uXJnHZRP+FL9p6Xm09Y9TCTSlc/iiSkkGhwCOILS0jGgwDr3HsM1Fi0c+7LweNKgIiF60nrjTjUcUugLEWb/JRRRzhVbq6Y5XNmmpQEJgf0SMH3q0Fsx+aS/byhnCOYGGfRhwTGM6vKpAemC5ekZ2U1HKYeKydj0KpQ1Y4w8NPS6aPrF9vYe5gIhxzHtsFhQyIb2GGpvHDWA47hyoS032ilxM0Q34Sr7V94UmsrjtxvxBfxtsXfsgD/TU4dhTc2g3az8Cj6OryDbP0V1KMzTv2BNXKIo5BOdXvrhg+afXcacRRWZPrHkXgvk5wxlx1DAPWncbGx7LuNAVZQpTf/znFsBq9jMfASlfMzyax8cpWbnliQbJTeVTpQtZw5Rhmx8zsF8Np9ifE/oBq3DMQ4FMNd/CgDQhV/IKxNtvz+Dr9kTPjIFh4NjxhhndwpaLt/c0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(18002099003)(22082099003)(261026140227099003)(10067099003)(261026121527099003)(261028144727099003)(56012099006)(261102123227099003)(261021123027099003)(261021121427099003)(261022105027099003)(6133799003)(11063799006)(4143699003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?us-ascii?Q?TjGNd8WFd+BcT/h0xdZEv7UO/g2Cg2fjJYqnVfg81Xj/AD+ilXveNN5qm3gN?=
 =?us-ascii?Q?mKXJOgvNDzotUHBXQUUQHDCshQ2rSehlj2CNzrXF/LZ1wUdsrGkwV2vRMqNh?=
 =?us-ascii?Q?IvvY+zBpFjP+Kl2hZcnFgAI4lv3mlrDnC4XHFmcO9kzUTYw8C7+HBapaNwJE?=
 =?us-ascii?Q?XUEGKEf3NtAJiOxumRhrigPwwaXD4/Rc/FGPtvq6NSGQbBigXV75X4RxdMHb?=
 =?us-ascii?Q?U0h3kFxALPnBbsmWfopr0+NA0ftpFRVFN5AC2upmKsH0td3xChCqYdIm4BHI?=
 =?us-ascii?Q?2i7eNsahZx/CKERB6USGHizmy7ilaVFTARzRIlWq4bwXSbGvaa5Aa24YU3kD?=
 =?us-ascii?Q?70KE0v1ggrIoVdc3VOq40T2hORUmxzi5WbUQAntiSFHwfRF6J/D4Z04UhwmO?=
 =?us-ascii?Q?OUmbr4oIP8TZ64XiZuvPZoC8iUCfrMAvSDDYYTtIrGFf8i9OBMz6pQeob6Ao?=
 =?us-ascii?Q?6a/yBTdEEcdcg2nl/nHn8ZU+ziX95ZE3jg5FzfEWgoLpJwH50Ftgia/8+1uY?=
 =?us-ascii?Q?Iskw24JWyiFe0uBi7td4YcnNGgI9BOOSyYOMC6bB9CPNfj8V68zwMvlJEdYk?=
 =?us-ascii?Q?W1Er/V1T1y7rU4Nl5jEqYRGzZEhD9MpnOVmw8/p6tr/oB6QGNdmbOgz9/SOy?=
 =?us-ascii?Q?+E6h/mqoPbxNI3XtDgXN4yko+QXH7gamF005jmS4W1qJYWNdpxJJ0r505308?=
 =?us-ascii?Q?gLUfaZFaKasZhpe0oszwuFkjKGtMWLhenQvH1KNxu1JtCl6jzLQrWYfQvnvA?=
 =?us-ascii?Q?vUnbNUkNvWtJ24X4q1v76O3nkUjE4DNwTdsg3MT4LBm5r3MUR8SaxIJvJizc?=
 =?us-ascii?Q?5KTwjQnRHNQqWC6RVT54J/14rXKrZJOx/kt2fw2leHS9yEnhmvIco1PLIHpy?=
 =?us-ascii?Q?DG2pS4seRjz4iaTSNcpUAe3GiMFa3BddBtPBknrSJkzhhS5SpxxDtVjlI2Az?=
 =?us-ascii?Q?CI8YRo2fJD/3NFLYeIPHM65YOzrLEP0OjLho2/Qe3LLhg3iv9jMYdH8kFCMR?=
 =?us-ascii?Q?qPGsad6r8iVQ0+jmb6gWaBJdmvHVd7L/7XObvrNdBte5kuFlKAT9/9o/Pj4a?=
 =?us-ascii?Q?GFU9ccvB4BcyU6xCuQ+jq/Z3QFy95N/Az8hM4yCgGOxbMbvXtlYyJbBNRUGL?=
 =?us-ascii?Q?4l1wr4GdBwBovQlgDlvL/NtJJp8PZbGDwUwuxxQdzpOc4EX1S/AXXdJ5mOuV?=
 =?us-ascii?Q?QzbFOoyPXx6ufwLrubM2D+elZt6sk4co7aSE9H/AMrctGMKn3DcPllB1l//S?=
 =?us-ascii?Q?fH5Hi1kXX590cDCc142zvvVsSoV2aoH85xqaVUhOgZExuS3UgozLHoIgQxB1?=
 =?us-ascii?Q?rx/s0RQd9yku/NnGNFj6fyo2khO4Rb+sFJYqtsDvvp5Ei2t99ffRf08fU0Sp?=
 =?us-ascii?Q?3bZioGME7lFAilgz5qLjUJAfaKMVHdtVYcLNluZ3knH0TSkGWImP8a80l9oh?=
 =?us-ascii?Q?l+nt+SzozpUZO33/H/IoTsJPmu7qgNQbNxddggumjF458ub3nBhoR6YQSTgZ?=
 =?us-ascii?Q?p2wtwgqQ0hVCpha11dLMms1ypd++M5ZlAkDYqguHijmqB//P/poCQecikXKs?=
 =?us-ascii?Q?xfThsrgUfd4YcNCdsWPFHA2J8DJH5F0yThJSUdv51WyulG8y92pucGOC2y6v?=
 =?us-ascii?Q?5c8FOv0mPbpbndQo12jqApBMbrbfubkq8rOcbDKACfpKLChsRkXAbGGeoWuf?=
 =?us-ascii?Q?FXu//nmSxXarQXQ9eOwHvIz4zUywGOPgNZ+lxuhw6pN0JwVIHYL84xSoyXke?=
 =?us-ascii?Q?WEFCpDsjzw=3D=3D?=
X-Exchange-RoutingPolicyChecked: a8MyY6J85N503qeo7GcUuw1FXN8gkRgpkBbxcoWFG4hytdbX354jYOu+Car0WMlUcebVdpaO/YMXd4w5vNMyfaWM8k4SGUxD12S7sHKPPIRGsEgW6fCnOTfL7vrYC2mywe7tZZ+tUaztWuY4v8bQuNFFrpuDCSyUiOhnUqlWEilP3NA4Giy9Nk+W+Y+uBLmysG3XEW65SHj1oK9VIqJUqzyc/78ZYR1b3c5U9STzo2MExqr/7kzSPrpXOW0BiSWqSvjq9qFUu4nvqJXQi2uoexdAzPkfUgbtokHY2NTAMiInKfEt9uHdPhai1/0TxnLOQHgRiZxXZVQpHiXC23ZlBg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 7ffc5d52-c804-4d6f-dacf-08df5c80fc07
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 21:01:56.6237 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: h+t2MiXVMdKTwV8t9oNnrgM7yAb/T2poqO3/5BVItRvlEhFMR/hXRakztln4wAeTUFAJVAf+y36QpINUyCuxbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA0PR11MB4766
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

On Thu, Dec 17, 2026 at 09:10:20PM +0530, Karthik Poosa wrote:
> Expose memory voltages VCCDRQX, VCCDRQ, read from the PMT telemetry,
> as in2_input to in3_input with labels, mem_vccdrqx and mem_vccdrq.
> 
> Each voltage is a 9-bit value in U1.8 format, converted to millivolts.
> 
> Supported on CRI, not on VFs.
> 
> v2:
>  - Change a xe_warn to xe_dbg in xe_hwmon_get_mem_voltage(). (Rodrigo)
>  - Change KernelVersion to 7.6 in hwmon documentation. (Rodrigo)
> 
> v3:
>  - Rebase.
> 
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>  .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 18 +++++++++
>  drivers/gpu/drm/xe/xe_hwmon.c                 | 40 ++++++++++++++++++-
>  drivers/gpu/drm/xe/xe_vsec.c                  |  2 +
>  drivers/gpu/drm/xe/xe_vsec.h                  |  4 ++
>  4 files changed, 63 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> index 091d7695f5a4..b452881bde2c 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> @@ -109,6 +109,24 @@ Description:	RO. Package current voltage in millivolt.
>  
>  		Only supported for particular Intel Xe graphics platforms.
>  
> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/in[2-3]_input
> +Date:		December 2026
> +KernelVersion:	7.6
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:	RO. Memory voltage in millivolt: VCCDRQX and VCCDRQ
> +		for in2 to in3 respectively.
> +
> +		Only supported for particular Intel Xe graphics platforms.
> +
> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/in[2-3]_label
> +Date:		December 2026
> +KernelVersion:	7.6
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:	RO. Label of the memory voltage channel: "mem_vccdrqx",
> +		or "mem_vccdrq" for in2 to in3 respectively.
> +
> +		Only supported for particular Intel Xe graphics platforms.
> +
>  What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp2_crit
>  Date:		January 2026
>  KernelVersion:	7.0
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 55d2d4f82d78..75d359745c12 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -73,6 +73,12 @@ enum xe_fan_channel {
>  	FAN_MAX,
>  };
>  
> +/* inN channels following the card and pkg voltages */
> +enum xe_in_mem_channel {
> +	IN_MEM_VCCDRQX = CHANNEL_PKG + 1,
> +	IN_MEM_VCCDRQ,
> +};
> +
>  enum xe_temp_limit {
>  	TEMP_LIMIT_PKG_SHUTDOWN,
>  	TEMP_LIMIT_PKG_CRIT,
> @@ -1076,7 +1082,8 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
>  			   HWMON_P_MAX | HWMON_P_RATED_MAX | HWMON_P_LABEL | HWMON_P_CAP |
>  			   HWMON_P_CAP_MAX),
>  	HWMON_CHANNEL_INFO(curr, HWMON_C_LABEL, HWMON_C_CRIT | HWMON_C_LABEL),
> -	HWMON_CHANNEL_INFO(in, HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL),
> +	HWMON_CHANNEL_INFO(in, HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL,
> +			   HWMON_I_INPUT | HWMON_I_LABEL, HWMON_I_INPUT | HWMON_I_LABEL),
>  	HWMON_CHANNEL_INFO(energy, HWMON_E_INPUT | HWMON_E_LABEL, HWMON_E_INPUT | HWMON_E_LABEL),
>  	HWMON_CHANNEL_INFO(fan, HWMON_F_INPUT | HWMON_F_MAX, HWMON_F_INPUT | HWMON_F_MAX,
>  			   HWMON_F_INPUT | HWMON_F_MAX),
> @@ -2051,6 +2058,29 @@ static void xe_hwmon_get_voltage(struct xe_hwmon *hwmon, int channel, long *valu
>  	*value = DIV_ROUND_CLOSEST(REG_FIELD_GET(VOLTAGE_MASK, reg_val) * 2500, SF_VOLTAGE);
>  }
>  
> +/* Memory voltages from PMT VRAM state in U1.8 format. */
> +static int xe_hwmon_get_mem_voltage(struct xe_hwmon *hwmon, int channel, long *value)
> +{
> +	u64 pmt_val;
> +	int ret;
> +
> +	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform != XE_CRESCENTISLAND)
> +		return -EOPNOTSUPP;
> +
> +	ret = xe_pmt_read_sample(hwmon->xe, channel == IN_MEM_VCCDRQX ? XE_PMT_VOLTAGE_VCCDDRQX :
> +				 XE_PMT_VOLTAGE_VCCDDRQ, &pmt_val);
> +	if (ret) {
> +		xe_dbg(hwmon->xe, "mem voltage read from PMT failed: %d\n", ret);
> +		return ret;
> +	}
> +	xe_dbg(hwmon->xe, "mem voltage read from PMT : 0x%llx\n", pmt_val);

Same as in 1/2: do we really need this one? It prints on every read.

With that:
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>

> +
> +	if (value)
> +		*value = DIV_ROUND_CLOSEST(pmt_val * SF_VOLTAGE, 1 << 8);
> +
> +	return 0;
> +}
> +
>  static bool xe_hwmon_temp_probe(struct xe_hwmon *hwmon, int channel)
>  {
>  	struct xe_mmio *mmio = xe_root_tile_mmio(hwmon->xe);
> @@ -2480,6 +2510,8 @@ xe_hwmon_in_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>  	switch (attr) {
>  	case hwmon_in_input:
>  	case hwmon_in_label:
> +		if (channel >= IN_MEM_VCCDRQX && channel <= IN_MEM_VCCDRQ)
> +			return !xe_hwmon_get_mem_voltage(hwmon, channel, NULL) ? 0444 : 0;
>  		return xe_reg_is_valid(xe_hwmon_get_reg(hwmon, REG_GT_PERF_STATUS,
>  				       channel)) ? 0444 : 0;
>  	default:
> @@ -2492,6 +2524,8 @@ xe_hwmon_in_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>  {
>  	switch (attr) {
>  	case hwmon_in_input:
> +		if (channel >= IN_MEM_VCCDRQX && channel <= IN_MEM_VCCDRQ)
> +			return xe_hwmon_get_mem_voltage(hwmon, channel, val);
>  		xe_hwmon_get_voltage(hwmon, channel, val);
>  		return 0;
>  	default:
> @@ -2977,6 +3011,10 @@ static int xe_hwmon_read_label(struct device *dev,
>  			*str = "card";
>  		else if (channel == CHANNEL_PKG)
>  			*str = "pkg";
> +		else if (type == hwmon_in && channel == IN_MEM_VCCDRQX)
> +			*str = "mem_vccdrqx";
> +		else if (type == hwmon_in && channel == IN_MEM_VCCDRQ)
> +			*str = "mem_vccdrq";
>  		return 0;
>  	default:
>  		return -EOPNOTSUPP;
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index c5c6e336de34..e6a4b1f024cb 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -890,6 +890,8 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>  	[XE_PMT_VR_TEMP_2]			= XE_PMT_SAMPLE(29, 32, 0, 31),
>  	[XE_PMT_VR_TEMP_3]			= XE_PMT_SAMPLE(29, 32, 32, 63),
>  	[XE_PMT_COMPOSITE_TEMP]			= XE_PMT_SAMPLE(34, 32, 0, 31),
> +	[XE_PMT_VOLTAGE_VCCDDRQX]		= XE_PMT_SAMPLE(7, 9, 32, 40),
> +	[XE_PMT_VOLTAGE_VCCDDRQ]		= XE_PMT_SAMPLE(7, 9, 50, 58),
>  };
>  
>  static const struct {
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index 17b72441855e..8343fecaa520 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -32,6 +32,8 @@ struct xe_device;
>   * @XE_PMT_VR_TEMP_2: VR temperature 2
>   * @XE_PMT_VR_TEMP_3: VR temperature 3
>   * @XE_PMT_COMPOSITE_TEMP: composite temperature
> + * @XE_PMT_VOLTAGE_VCCDDRQX: voltage of VCCDDRQX
> + * @XE_PMT_VOLTAGE_VCCDDRQ: voltage of VCCDDRQ
>   * @XE_PMT_SAMPLE_COUNT: number of samples
>   *
>   * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> @@ -59,6 +61,8 @@ enum xe_pmt_sample {
>  	XE_PMT_VR_TEMP_2,
>  	XE_PMT_VR_TEMP_3,
>  	XE_PMT_COMPOSITE_TEMP,
> +	XE_PMT_VOLTAGE_VCCDDRQX,
> +	XE_PMT_VOLTAGE_VCCDDRQ,
>  	XE_PMT_SAMPLE_COUNT,
>  };
>  
> -- 
> 2.34.1
> 
