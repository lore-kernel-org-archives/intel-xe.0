Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 75F4D606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 22:50:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=doBSbpSA
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 25F7A10E60F;
	Fri, 18 Dec 2026 22:50:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D387910E60F
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 22:50:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797634236; x=1829170236;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=bpvDswy2jGp2pzGRkBtzXYKpkbzBbHQXigpNfl64qDM=;
 b=doBSbpSAnKrX37sfEMJjG2X7SuUQnUxaQrOgrgjFXiBLCequ8HxC6klB
 wJDJcUZt6TIMnWLU72RplKLad5v2MYoyOur6Gch7iLTgsAuE3OKJKBEcd
 vBaiKaoQGme5F9g9f5Fm/yk5ipliVawv2YDk1RcnU821OEGP/nYBFO0NS
 ylCoD+qa8uOUEU6JSbMI+5kgH8U7nzGs5a8mb1RMS6KxLTPBZnE5mdctU
 cbwJneZWt3FP8/+F822zzBKc3Ik7ulXGseOyP3AAsZujIxCAPQo43EnCp
 2f7WW+OeCJZ1CwwhtQ6QiUy0PkNa4oG4m2TMc245WE4hO+tkcuv6Q6yic A==;
X-CSE-ConnectionGUID: yb0TRGQERSSmp0w+yZ06yw==
X-CSE-MsgGUID: /NsdvagKRQqJpd7iu6x8BA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6727083"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6727083"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:50:36 -0800
X-CSE-ConnectionGUID: V+rdSdkwTZu5EPiWUxS5nA==
X-CSE-MsgGUID: GLP95XemRWmAXjxStFX1JA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18146030"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:50:36 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:50:34 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 14:50:34 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.0) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:50:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=VM7qGfMlf43m2piVIAC0TmUctSz0H/TGz8UBJWF2ze4QvdKkFbjjvbvEpEbDUjiYLy6uEKobGTMsr4Vefdj326Bw+2AxmbyHuTu7o7QM47uG8WeEDfOOYcPo6FDTy41Xm771BYW1Mn9ulbL/3QaSAEC5Aok9X93yVWyv8Wh+Meot1eVq5DmENudVpNvB0w+Lfb4qYWoXZnUn1sY0m43j+EtcEvkKwmFmyCWyIu6rDk+XJIZXA/88Y72p0MENohuUDhzP70jRMIgSEUmp/yd7quvOp2VfVptv7cm/cQaOi10eOgOO+FHl2qe3i5nN/iA2SlZHf+jzoaoV2wRtCgXdNw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=bpvDswy2jGp2pzGRkBtzXYKpkbzBbHQXigpNfl64qDM=;
 b=qlMHJ6OUSmAtP85vX9b3ncBAAJwF7z4bhAUaN9fAZGjxGA4tjmoftUn1FQ7g/hri6I+vvQdRSrfzZvCECVKCj+HNpGu6V21yCv7uKkZObpUDXO4xSy5b4ZTmyr+CODkOwD5v+OaEplqzdLuvj/Gc/2LrTFlBEssPhnB43DQdLw8OA9cj8p0yUEULxXW5x/ZDA4Nfye0uvXrbBKI1M6zCvD9310JbvD+W0Q5bSbrlRpye5jWMGrOS4+JZ6ClXxGDbjfo7Yyf3kD0Z1/mmeqCne4CJzdyC8llJElojMlSNfHetWDyYDncW85BEb0Yn2rQCmc9su/R/SrxtaTA2HDVf4w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by SA7PR11MB9593.namprd11.prod.outlook.com (2603:10b6:806:4cf::10) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Fri, 18 Dec
 2026 22:50:27 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 22:50:27 +0000
Date: Fri, 18 Dec 2026 14:50:25 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <matthew.d.roper@intel.com>,
 <sujaritha.sundaresan@intel.com>
Subject: Re: [PATCH 4/5] drm/xe/eu_stall: After disable, poll write ptrs
 until they stop changing
Message-ID: <ayW4seRc2Y4HQb1L@soc-5CG1426VCC.clients.intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
 <79986f7ef794c3f5ba2a6f0c1d33e88ce1d74bec.1797621892.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <79986f7ef794c3f5ba2a6f0c1d33e88ce1d74bec.1797621892.git.harish.chegondi@intel.com>
X-ClientProxiedBy: MW4PR03CA0307.namprd03.prod.outlook.com
 (2603:10b6:303:dd::12) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|SA7PR11MB9593:EE_
X-MS-Office365-Filtering-Correlation-Id: 16e63706-4e2e-4c84-4dcb-08df5d594eff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|56012099006|4143699003|11063799006|18002099003|22082099003|261009221727099003|261021123027099003|261021121427099003|261102123227099003|261022075727099003|261022105027099003|261009223027099003|261009220027099003|261026121527099003|261026140227099003|261009221227099003|261009223327099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: kwb0aZC2aj4Da6LzUfjtuyxWxMVeTVajCNcgZNZlIYgZSyYGmxpdsytuEd/opIB5AxkggX/nshhkPWZTOe+ECfJ9/Z33vIr0h7secj+29pV8BFpNFRhiZ3a+s2px0RkacyV4G1d/FeEW1LW9y1zMLQB4Z89G+DWfgaX1+Vtn3SvpG99wgoID33WpjdUWJq5Tm2eoKVlXf6Nyhi1kiwgGpCrOV979AEbGZBVaAy0EgWAoIdacEKMz+TnWtKeTR+4TJqmGo3AkzC1B5bT4k2hCgIQI8LviBM9mD1+i2H06UV9kV/E2MbFrLYAx+vXF4yD8YpL+GcSPdvB6LyJek/twPIXgS7rIb7D7burtox5BDjNK0dCoX1diHALNQ+dRhqjga7fdCYi54kJ/rY82RkrGU4E4hVbR5ZyKWJNYB4BH3mve1pKMdmcT0F4hqOnjX+8BsHtKssH/bU30ysGDXhkgHyDu4vDdLN19S3AQPL60a3iJzscynCbDv24FIA6LEQBd9+Q8bfAJi7LUEEK9aGIe0mfMCfQRBYt9YP1smyIC3wfitJCr3gDvG4qdOzVCJVem+l/jfF+Qn/G+uoQ+9UR4KF207Ud5/8hMHHyidj6prwag+Gip21VC/0QFISOOWAYljXbXWDwwW7ZJi3UazfFmGObGZSRqZxiQaEx0bU+b7l0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(56012099006)(4143699003)(11063799006)(18002099003)(22082099003)(261009221727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261022075727099003)(261022105027099003)(261009223027099003)(261009220027099003)(261026121527099003)(261026140227099003)(261009221227099003)(261009223327099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SUM3R2xnQVZMVC9sQUVwZVg2SENGMTRZN2lrZnVKT0JVUXRrMi9hb251QXEz?=
 =?utf-8?B?eGJkbTNXb3lpNU1UcE8vUXlodTlMaEtTS3RjZjhwQU9uYVBzT2hPYVdLaStM?=
 =?utf-8?B?MXQwS2VJWlo4bjJHbytGLzVHRThmWXE4WU5FNGgwK21lSVp3Nk9BQk1FV29w?=
 =?utf-8?B?S1RtVEllYWMreitCTWpuNFIvVzd6WU9kNDVPbEZ1YkcrRFFIQkRxWnZUbjJW?=
 =?utf-8?B?VWM4b29ia0lSQUxLdGREdk5mbGY3Rk1FaVZYTWdxQzN5b3BKSzd5K3ExaHU3?=
 =?utf-8?B?L2srUHBsK2RrQUVuQ2wxUWlKOEhDZDNKUHpYMHh0Wi9jK0N2WEpNREtodm1T?=
 =?utf-8?B?RURSWlRYa1ZzMlExR3dpZkk2ajZrS3pVTlZsK1h5RVk3RkxZQ2gzU1h2dkg4?=
 =?utf-8?B?eHFiUXh4b0hnQjRVK1dTbkFhYnczMUN0Q2h3S0NuNGt0bXNYSllnSFVoY3kr?=
 =?utf-8?B?Q1NJTTFDWkdyVlBtc0FMdWpPQm1UUzBhSGpIcTVLb2hWdnZDemRFZWhXaXlw?=
 =?utf-8?B?MU11TzJsQWhMZk04Nlp4T0ZYTUYrWVhzSC9QVHNTSlpVTHZRbkhrWTJELzMz?=
 =?utf-8?B?QXlPNlNNMWFzQzUzWmlBM015WGZDZTZZejRTM2pieVZBb01yZnpqVXFOTFl3?=
 =?utf-8?B?UlBvbmVFcGxWb3Q2UjdGWFc1WmJCS0xud2JaTGRQcDN5R0xMZ01PNTFMRGlu?=
 =?utf-8?B?TEI5NUFZUVpKdFhLWEJFR09QMGxYbEpJeTc2SkVNWjJNTjdpVDFiN216ZTlI?=
 =?utf-8?B?OEZ0NnNrMldxZEtXOVpqQ2o4dnNzaEkwU2l5dCtvQ1A4OUtLNXpjcGJmSUlm?=
 =?utf-8?B?TVVGUmhUR0t6VUJ1bUZYMnZLUXNyd0w4eUI1cjhOQTBKVEpZTmliMEZnV3Ri?=
 =?utf-8?B?UnF1Zzk3QXpKQ3ZjdHJJcVFhRWRzcXkrQURqQ3dWbXVGb1d0SkQxaUVhbTc5?=
 =?utf-8?B?R2pTY0NrNlowK3lLQkVmMUJaT2ViWnJqejM2T0p3c2wweEhsZDdWSmJqd045?=
 =?utf-8?B?S21MbUpGR2I1dVh6bk9NRWtPbWlCb2VqQUhkTnNSV0FaZS81SFRwR2lRWmpR?=
 =?utf-8?B?TlJ1bUdXZVRwaDFCTWFJbW9NbjhzN0lvMEZhS0liUmFKVCtvNjVTSzdwRC9m?=
 =?utf-8?B?NmUwMmRDUkFkT0E5L2ZhYUYwVG8ybnJpaTRFVUJPQ3A2cGFNN1pNOEpyVENr?=
 =?utf-8?B?dStTVENzZS9LM3FHZDhFaUxaWCtJMjBuZWJHdzFDYk82WWhLUEVvaXRyeXNG?=
 =?utf-8?B?ZnpVL1drUzQyc2tQZFBDWC8xRWlnTnRxZDk0Zjdpd2UrUHpieTNEMHlwSTY0?=
 =?utf-8?B?NU5hU1U5TjdXc1ZoLzFudUxYZXBIQnVETlJWNXl2ZG0ybGRqQ2Z2MllkSEdw?=
 =?utf-8?B?YWNxNHBWWDh6K2Z0V3pkcXlaRHhLSDU2bTUxWjNocFlWMzJ5OFhGVG05Mm1q?=
 =?utf-8?B?dDRNOUlyejBPS0o3dUMrZFFXelQyUEFxZURibkFUSXZWZElLWW0rQlVCOU5D?=
 =?utf-8?B?RXNMcmszNzFmM1Exdm1NV0N0WGViNnNHbTNDbHBvOFA4TWdsUFI1ZURwSFJ3?=
 =?utf-8?B?cklRZ1hpL0NrVXhWb2luay9RVVF4R2dJTjhtRHBxMWtvc1N6bVJxODdlYThs?=
 =?utf-8?B?ek50ZVhzbU4ycW1ra044TDZISXphR3ovRG5OU25DcWdJbExJaW5Nb25wY1pa?=
 =?utf-8?B?bWtzeDJwRDk1K2Urc0dzdUc4VmZvV1RPVDRXM1dyK2s2MG02eXhkT2dVaE5v?=
 =?utf-8?B?RjYyRjJYZmRoaVNST3JLNktoUkRwamN0cEZLcFIydzFCUzJsZE00dWxrUGxZ?=
 =?utf-8?B?NWRIQlBYamZZS2loTGdESDhYUVNSZGNJN3NrdkZTcFZvWnhscTkrRDFOTFZX?=
 =?utf-8?B?d1dpQWRZWCtrU2duNFZqaDlwN2J0ekNwVkNGbHJiU2pJendZdHpvMWxLdVBK?=
 =?utf-8?B?Q2p3VEVnZHVpUmJNaUo3aWRPc0dpV2RYdlZiNWpmTlRNR2w1UHF4VmR0YVZX?=
 =?utf-8?B?YXlyUHMwQ2Nmd0tkOTU2eHVtRSsrVWxIMldMWTcrYnZPZisrUmJ3S0c3c1Nl?=
 =?utf-8?B?dlptQ0JHWEV4eTNaUE1OMVlyOHJBamptVUd3ZExyRHZwL3UxT2l2M0hVaThZ?=
 =?utf-8?B?U0NCYU94VzBKRzlBTHhPcHUrc21pRzBsM2VOLzBSRWh4cXV3TWVEUUg1cWNI?=
 =?utf-8?B?SU82bW8yMVczL3pUZzFVTjNBYll5cTVrdWhlZFA0QmFNZGd5eXUwMkVndkxp?=
 =?utf-8?B?NWR0b2JWdytIdkpXUGs0NEErd0hXSGkvbHNjNnZNT2s4RVlJN1REM2EvNE4r?=
 =?utf-8?B?RmlNSG1GVGx0Wnd3UEJ1ZkJkNjN0aS9rU3J4YUZSQmRITlFUQ1hEYVEvc0ht?=
 =?utf-8?Q?6MzAcPlAF9Vvn0OuFvSrlKkKTfxDNMbFUpCON?=
X-Exchange-RoutingPolicyChecked: fVj5mnTaU32hcahCkvpr3Jqp7UHF1a4h4Ic5d9E6glu+s46O5U5Hl0ITRQUQDDQPE9wHZ3pMiTagFusyaNhIAqOc4VRo+phsdnn5g5z3spEMAk23/xDvpPJ9cD2PSnpIAeRnO3n0cKRanz8GJKyhI0ovxUff7bqsIehpYn+5o1n3+kEcTIEOy9aRvRhz/vLvuwHixGMKWLT4kP9zxx/k9BVCSiTkfYEZ4WnBrpQga+CmBqX0XvG4n6AOHalbQ+XeCKJFNMnYCRs1ChhLMx/p7jV0hwQJoIdeOsP36VSVRBdYuf6opxwioMDwQO6XrSENBK8QuzHGsXZRVLlRamL64A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 16e63706-4e2e-4c84-4dcb-08df5d594eff
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:50:27.0232 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dbNmJL8bwAcxheu42KFvTCbdD5Wby2qe62xeJzH1t56If5Xjzw2LJFupTSTQpkYVD4mDIMbRPRBehkK1MoA02/1VHbk3L7KNc6/AemZG3sc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA7PR11MB9593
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harish,

I would send out patches 4 and 5 as a separate series and address 
Sashiko's comments accordingly. Let's limit this series to patches 1 
through 3.

Thanks,
Umesh

On Fri, Dec 18, 2026 at 11:29:27AM -0800, Harish Chegondi wrote:
>When EU stall is disabled in the middle of a workload execution, there
>can be EU stall data writes in progress which will continue even after
>EU stall is disabled. When the data gets written to the memory, write
>pointers will be updated. After EU stall is disabled and asynchronous
>write pointer update has been cancelled, poll and update write pointers
>until they stop updating. It will stop when there are at least two
>consecutive scans of the write pointers in which write pointers haven't
>moved. This is not guaranteed to capture all the write pointer updates
>after EU stall has been disabled. This is a good effort to capture the
>write pointer updates after EU stall disable that will enable the user
>to read any EU stall data even after EU stall has been disabled.
>
>Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>---
> drivers/gpu/drm/xe/xe_eu_stall.c | 52 ++++++++++++++++++++++----------
> 1 file changed, 36 insertions(+), 16 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
>index b6ef43b75623..b213b1d89fe4 100644
>--- a/drivers/gpu/drm/xe/xe_eu_stall.c
>+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
>@@ -403,25 +403,15 @@ static u32 buf_data_size(size_t buf_size, u32 read_ptr, u32 write_ptr)
> 	return size;
> }
>
>-/**
>- * eu_stall_data_buf_poll - Poll for EU stall data in the buffer.
>- *
>- * @stream: xe EU stall data stream instance
>- *
>- * Returns: true if the EU stall buffer contains minimum stall data as
>- *	    specified by the event report count, else false.
>- */
>-static bool eu_stall_data_buf_poll(struct xe_eu_stall_data_stream *stream)
>+static u32 update_eu_stall_buf_write_pointers(struct xe_eu_stall_data_stream *stream)
> {
> 	u32 read_ptr, write_ptr_reg, write_ptr, total_data = 0;
> 	u32 buf_size = stream->per_xecore_buf_size;
> 	struct per_xecore_buf *xecore_buf;
> 	struct xe_gt *gt = stream->gt;
>-	bool min_data_present = false;
> 	u16 group, instance;
> 	unsigned int xecore;
>
>-	mutex_lock(&stream->xecore_buf_lock);
> 	for_each_dss_steering(xecore, gt, group, instance) {
> 		xecore_buf = &stream->xecore_buf[xecore];
> 		read_ptr = xecore_buf->read;
>@@ -430,15 +420,33 @@ static bool eu_stall_data_buf_poll(struct xe_eu_stall_data_stream *stream)
> 		write_ptr = REG_FIELD_GET(XEHPC_EUSTALL_REPORT_WRITE_PTR_MASK, write_ptr_reg);
> 		write_ptr <<= 6;
> 		write_ptr &= ((buf_size << 1) - 1);
>-		if (!min_data_present) {
>-			total_data += buf_data_size(buf_size, read_ptr, write_ptr);
>-			if (num_data_rows(total_data) >= stream->wait_num_reports)
>-				min_data_present = true;
>-		}
>+		total_data += buf_data_size(buf_size, read_ptr, write_ptr);
> 		if (write_ptr_reg & XEHPC_EUSTALL_REPORT_OVERFLOW_DROP)
> 			set_bit(xecore, stream->data_drop.mask);
> 		xecore_buf->write = write_ptr;
> 	}
>+	return total_data;
>+}
>+
>+/**
>+ * eu_stall_data_buf_poll - Poll for EU stall data in the buffer.
>+ *
>+ * @stream: xe EU stall data stream instance
>+ *
>+ * Returns: true if the EU stall buffer contains minimum stall data as
>+ *	    specified by the event report count, else false.
>+ */
>+static bool eu_stall_data_buf_poll(struct xe_eu_stall_data_stream *stream)
>+{
>+	struct xe_gt *gt = stream->gt;
>+	bool min_data_present = false;
>+	u32 total_data = 0;
>+
>+	mutex_lock(&stream->xecore_buf_lock);
>+	total_data = update_eu_stall_buf_write_pointers(stream);
>+	if (num_data_rows(total_data) >= stream->wait_num_reports)
>+		min_data_present = true;
>+
> 	/* If a GT or engine reset happens during EU stall sampling,
> 	 * all EU stall registers get reset to 0 and the cached values of
> 	 * the EU stall data buffers' read pointers are out of sync with
>@@ -875,6 +883,7 @@ static int xe_eu_stall_enable_locked(struct xe_eu_stall_data_stream *stream)
> static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
> {
> 	struct xe_gt *gt = stream->gt;
>+	u32 old_data_size, data_size;
> 	int ret = 0;
>
> 	if (!stream->enabled)
>@@ -885,6 +894,17 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
> 	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
>
> 	cancel_delayed_work_sync(&stream->buf_poll_work);
>+	/*
>+	 * EU stall buffer write pointers can move even after EU stall
>+	 * is disabled if there are any writes in progress at the time
>+	 * of disable. Poll write pointers until they stop moving.
>+	 */
>+	data_size = update_eu_stall_buf_write_pointers(stream);
>+	do {
>+		msleep(POLL_PERIOD_MS);
>+		old_data_size = data_size;
>+		data_size = update_eu_stall_buf_write_pointers(stream);
>+	} while (old_data_size != data_size);
>
> 	return ret;
> }
>-- 
>2.43.0
>
