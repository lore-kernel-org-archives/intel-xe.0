Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80B18606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 19:25:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XXUnloQx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 355FD10F60A;
	Mon,  7 Dec 2026 19:24:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DB8B010F60C;
 Mon,  7 Dec 2026 19:24:52 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796671493; x=1828207493;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=86HFQ4MO+Q1jOUTu/uWm4RQTpUZnQIuXmG88Lbn+wes=;
 b=XXUnloQx98Ofp7DWI5FRqZ1k2r+umznwahLszF4rWCYAIhMOB1zQwh68
 yhpNukyGuECbAV5i1bpN6fXW+4CbPS1AyujpUlD8cXyFEgn1l9jKLZrhx
 +ApyaSu7p2qvK2TO8VXuztn9P6f8opsIsy1V18c09ah6AJjXQifwyRrdP
 gC349oVin7609KzJ/S7CkMUWI8UjTUKdfNO+mW+gC5+FP/MGRVEep/EKv
 7+0UhVyyfJri3QIi2kkeNc1GnjSnadxvztnz3dlOY0jvQiZzNydZFV6TL
 cPTOCOH6rUxMwl/8K7OPVsBXP1ih298rWGEbAifH521LIEdYzZOLALcyr g==;
X-CSE-ConnectionGUID: +YxYDQMyQP+9NxRdwNva0w==
X-CSE-MsgGUID: 4Hx+oKLOTa2n9ulSHr7Mew==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5482973"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5482973"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:51 -0800
X-CSE-ConnectionGUID: l2x17NTBReaLXt1wjOPhGw==
X-CSE-MsgGUID: avTrhV9+SmSCBNJPv5CmcQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14898160"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 11:24:51 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:50 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 11:24:50 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.35) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 11:24:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LlJkzepzYURYMt26LmuUT3ZN1UN2s+5eP/1zkVs1o8IJhnwb9E6csnpO1Gswuknabmj6spsxrhCM+bW0AvDgbNuz72hSML0BVS9asA8qbyzyS8WJ2AFgEVY5ppN/+OvEPKTtV3w0oe0ugV5OgTifpB7lDzzEx8NO1vbGalcCCVyWb9YuxpYA1LLoPsPTQ7V1t/+I0CD2zbGrzBapIBbThz+qc0t2dKV7M9gUbHiPiMepeNdfiwbv4xKpYAYrjCxpaz4XloCKId3DVoDWbnXFi/dYwVUU1IUGxrf+Ne2m5anpp7e0iNWuHrBxRo6donyDtX9Dz/s7aEwqt58UQb4jRQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=86HFQ4MO+Q1jOUTu/uWm4RQTpUZnQIuXmG88Lbn+wes=;
 b=Y/Dvyw2NbrC5NrRuGmlsz9NhH1FbwZUw9WL/zhNou5SHHENWxBHUEzBrKAV0SzSiiYFbKxt+6p5Bzbh3VhO0lTn639PcVMCA0C0nMnN0RIH/SO5TG0gKkQIgB/A0Yeoxs31xFJ8b2qe/yam3LNP4yA47B0KQY+iPPhYWGsPLcF5e0FJRM6Jfc6FE96zXh+cd/F1VmVpbHQ8gLhXVgThRIiEqXgeG2IwGcisDLQPUTekhOPkEMNHxHOWOhCUGDSJLEwwLKG6XOjPJLavKUituCT4tZX8gim6BomBwyeGT0MguB+OKZaYkrP7fjUTyH5fzsB85esaVv9csTB24VXPXSw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA3PR11MB9273.namprd11.prod.outlook.com (2603:10b6:208:573::17)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 19:24:45 +0000
Received: from IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa]) by IA3PR11MB9273.namprd11.prod.outlook.com
 ([fe80::31a4:58c:e3b5:43fa%6]) with mapi id 15.21.0688.011; Mon, 7 Dec 2026
 19:24:45 +0000
From: Imre Deak <imre.deak@intel.com>
To: <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Ville=20Syrj=C3=A4l=C3=A4?= <ville.syrjala@linux.intel.com>
Subject: [PATCH v2 07/13] drm/i915/hdmi: Add a proxy DDC/I2C adapter for DDI
 pool connectors
Date: Mon,  7 Dec 2026 21:24:09 +0200
Message-ID: <20261207192418.1584765-8-imre.deak@intel.com>
X-Mailer: git-send-email 2.49.1
In-Reply-To: <20261207192418.1584765-1-imre.deak@intel.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
Content-Type: text/plain; charset=UTF-8
Organization: Intel Finland Oy - BIC 0357606-4 - c/o Alberga Business Park,
 6 krs Bertel Jungin Aukio 5, 02600 Espoo, Finland
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: GV3PEPF0001DBC7.SWEP280.PROD.OUTLOOK.COM
 (2603:10a6:158:401::6b3) To IA3PR11MB9273.namprd11.prod.outlook.com
 (2603:10b6:208:573::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA3PR11MB9273:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 26d1b1ca-438c-4f2e-4aef-08df5497bf82
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261022105027099003|261021121427099003|261028144727099003|261026121527099003|261026140227099003|261022075727099003|261021123027099003|261009223027099003|11063799006|3023799007;
X-Microsoft-Antispam-Message-Info: yPMe+oIpT35Ns6AxiJf/1qSLMK5pS3lhTn1gp/yvvUFC1WVRx/UK+Zt8Nx3C75kzDb+AkkK1zwbkpPul5i5mC9cAMnj138Rh0Qw2Fje3tVBfe2dscgzpXG1MnpDXrH4l2iAjUO3NZe5j+LS8GqKdlkaEXs+6wt+JCB/b5CPU4wnOxf8grXruFRzrcCjuqZo/pEDzv2Xozff28J2sISoyAw6B0qw1JBG9W0z3zBLoVIIEau1VeqoiFfCmP6WxkFKViPgtId+6nhG32E8FbsBgQXCC0/bQeStttbIHetBqNeRmeUMiuuHGJotuTe8o5FBNn4ZOd/5lt5Q6zX49eE0HuSxhX0k8J0uOZycaDIEt1lDCxCSm0R4i/t+DDa6nM5RDs8+f0t6/R2nlrefcp8qoVNcyiJNt0eaM544ZDTPeMYrhgP3fH7DJ3UPXruhyjkSPxIyEBoZtLQqsMVg0sa5ImuyzGfRTGRaE7gmniii35hLj5pAjDV9Wl2ENXICMhukaIbPmdS7VerLmLTkWmeDSLy7kGhGEwnBcADxtIga6aA9pubiRCLVN7CjJCDGYNawgntThouqS5iPRLwIIyE8610dMMBamcfl1Pzmz8QIqTM4ykJwdUaenYN3aIqJIHbxMedO1U9GpYD9cAhLPBjekcH7wdQTPSJeolTM6vBDBX4Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA3PR11MB9273.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261022105027099003)(261021121427099003)(261028144727099003)(261026121527099003)(261026140227099003)(261022075727099003)(261021123027099003)(261009223027099003)(11063799006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aTVCVEQvS0lJRzNiTVNlVjV6K3FtWjZ3dGZwSkhDNklaQkVQVjIvTXQ2Z3Fo?=
 =?utf-8?B?d0U4c2VxTTlaVUNheW13ZjJBTkRyWVVlTzg2UDBmVGlCd1J4K215OEtNV252?=
 =?utf-8?B?L2xFUkcvWWZmYThLby9ialhVM2xHTDkxUDRENkNTWWVRZlNlUmNOK1BkWGdw?=
 =?utf-8?B?dDZUU2tXa3MvaXVGWWxQdGZ6WFk0OWlWc0J1L3ltZzZDQUo0aDBrK05OMUFB?=
 =?utf-8?B?L2VOZWtDZEpoRW9LRTBpbVVUOU10N2R3MExSTm5md05EVDBxK1FDUDVDa0hF?=
 =?utf-8?B?TlRZSzNsZVJhOFpLVmNFalZjZ0NmYktkOFIvOG5iazU4ZkRTSVpOSlRiOW5a?=
 =?utf-8?B?UU8yd0dJU0ZaRTZvU0d4ejVLMzNadUcxMHpObGtzSCtsV0x6cW1IZDdJMG1U?=
 =?utf-8?B?QjFKdEJIV01OSVh0UHF4T1k0UDZscnUrRlJrQTdFSnpTZ3UvTFpWYWVSeTZh?=
 =?utf-8?B?cTNPQTVBOWZsZ3JUNEdUa3ZSZ0pxZlcyczY5U05mV3Z5Ti9VZ21qZjUrM0N4?=
 =?utf-8?B?LzArZTgxTk1rSFlIWXRUanNFUUg1THdqNHJhQjFiSkQwcmlPRWZqQVVlNWdD?=
 =?utf-8?B?TmxQbHNWUlBhcWlRems2ZlVYaFI1VmdLYm55K2doOVgzck9TZGxyQzBmNVlI?=
 =?utf-8?B?L29HYlk4cVVscnRFdWxITGhZTzhXd2Z3d080cCt5aHdlSjJVVkVqTHlJdTRS?=
 =?utf-8?B?ekp5dzZoN1NiemphL01ycURXUVFjTGtnazZya2ZBcXNMQ3pkT0txUG1LbzNW?=
 =?utf-8?B?TXJNWVJkYkdLY1VPeEdWelZEMXJsOEx1WVdnOWlUenpOU2w4ZTdZZWw3UVlP?=
 =?utf-8?B?d3R1cG45Tmg5WnBQeFNXNmRZVTZtWldBQ0FCSnc5NjhFUGhjcFZ0N2dCWUl1?=
 =?utf-8?B?dzVENnpFRytPSTNOazZYTzl1YmYwcE45UW8xZVlucjZMeGUrMEZvSHZGeGFT?=
 =?utf-8?B?UE5WNGNHbE1wT3RhREY3WXVCd0R5Y3ZDTk9qeGFjNE5RTFNDUWV4S3NzRWtn?=
 =?utf-8?B?WnBKb1NTaVRBNm1yWUgyeTJLZk1iNVV3ZGVhaXdOM1lVZlQ5cHNrTWZvTk1o?=
 =?utf-8?B?RWVBd0IyeFZ2TGlBR3hmU1BYZEEwRzJSV1JFU0RVUEZ6cWhnU2tIR05VWnRj?=
 =?utf-8?B?cDFoMk52TndtV3YxcENjSkQwOTRwTVRvOU9RbWlCaWNFR3h0cUhzWlVvWUlX?=
 =?utf-8?B?ZCtkaDlaZmpzQlRFMFp4T1hjbWlGVllVYlRnenhDTWs0d3FBR3NFZ0g4WjVY?=
 =?utf-8?B?ZDBuN0Z1NEhKZ093Tk9MT3JZb01lY0JmTHZ5SU8zdS8wa1lDMTFicUJ1U0lF?=
 =?utf-8?B?S2hWOW1YZjlYKzI2NnNSNGpnMThscmxNdFhVcnNUQURRcERzcEI3QTlnU25m?=
 =?utf-8?B?MWZFV0paUVp6UmdrOVdYTFMreFFnR2V3ZnB6VGp6ZEk2cDVYbnZYaTloalpj?=
 =?utf-8?B?eUowWWtiYTVwZnFlcTNJb0hibmdGZ2UrYmhwbXpYcWF5ek42VmVoanFiVFBx?=
 =?utf-8?B?dnNFNjJxQWpSK2pEaHV2ZzhOWHNYaHVUbW10Z3R1UUNKZzhNSVdZamFsVEQv?=
 =?utf-8?B?NS83KzRTdmZrNVhweXBsd2hjUEZNaC83T2JreUtacjExM2ZncWpZWnhPVDhH?=
 =?utf-8?B?bXdjb2Y5bEFON1FKM2Juazc1MjhjYjRSMDFMZDdqOTlRdmZaK21mYUQ0bCts?=
 =?utf-8?B?UmlQaTljTFYwTk5uREVyc1EyRlVPWEdTemZRUjhUMkZYTThNbkRDSnZ4aWRK?=
 =?utf-8?B?aVF3ODVpQkEyNU1nUzhVTkpmM0xlUWVVOWlmeGEwaVlLZC84dndENm9TbUtI?=
 =?utf-8?B?SC9IT1BkY1JZelNwaWdHQXVqdkRhR05GdktOR0N1WkprQkUzMUIwZ0RHakxt?=
 =?utf-8?B?UXRncVlnS1BmSmlMeG9xZWY5ZzFMYVFKcUc1bEMrQmRaMHVwRHg3eTlta2pt?=
 =?utf-8?B?anZlNFVxcDRjRVBhcGY4ZmtCMjFoWnNmYisrZ01wL3pCVzFWSitnWDN5R2Zw?=
 =?utf-8?B?Yk0rVmhITUg5ZEcwOTJzakZWVFpRMWE4Ym5tQmNDS3hqYWJQcGxWWVByY2pS?=
 =?utf-8?B?eGRRWnhDdFBTQTh2bk1rbWE0Y3gvZXpwZWhyY0lrSDhiKysrOXN0amVkUGxt?=
 =?utf-8?B?aWhNOERsSjBlcENKMFdDMzBtSkJiZVlBcVg1eGZQcVJ1ZHdQaytFYlZ0dkU1?=
 =?utf-8?B?cVpZcWpWQmx1VTVheUswZ1gzb2lOakkrQXdCV1dpNWtKVU0wQTVXUWJnbW1j?=
 =?utf-8?B?NjFhQ25YNmc1MjVwTzlPalk5U1dlaURFdWRmak0vcGh3bjhNZS9mRE03dHlm?=
 =?utf-8?B?dmlWUEJ1bWJ2d1dyN011YmtPR2tOSnpEa0Vka1A1RGxoV25haVdaUT09?=
X-Exchange-RoutingPolicyChecked: TgUvdjK6QYdup62j5NZXyClOMHcXjZ6yvLYRoTAQc5xTafb4251VWvpHsbkcAMgiey8pxTc4Vd4I8Zc0o571DtQB5K/1OpqrSPyjtayk4JplGr0qYy+MucA6xUQt8VOpkWG/kpU1Y0ZUzvSFqJFWHYRWRsSPyeYP2KkEi5PSaLfJ0iBXcMujERB+7fr/IwEg6y6wrhJu2O9Bl6t9STnYo1FoFSpm2FLfCn7fz0o8G6mfUEKMOqjcsNGc8Q2TT2HUg9AxxhVxI3j/F/MH6wEtl/Z7eWZ3rJYNNzIxI06yWv41uSS+rFhXWNz/MeZ80JnpNOviYbim4RpUNUduWa4YnA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 26d1b1ca-438c-4f2e-4aef-08df5497bf82
X-MS-Exchange-CrossTenant-AuthSource: IA3PR11MB9273.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 19:24:44.3002 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zu+c/zguIqyFRMS7ji+yINKOBk/Z8DLBE6f3P7O+RdSt0ScC1B1PUxO61+EGs9qbddfvo3YpCzrQ5+LmMA2ZBg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

A pool HDMI connector needs a stable DDC adapter even when its assigned
legacy PHY changes. The proxy's I2C bus lock protects the backing GMBUS
pointer during route changes, forwarded transfers and lookups for native
GMBUS operations.

v2:
- Replace the per-encoder GMBUS adapters with a DDC proxy for each pool
  HDMI connector. Forward transfers to the existing GMBUS adapter for
  the assigned PHY's DDC pin (Ville).

Cc: Ville Syrjälä <ville.syrjala@linux.intel.com>
Signed-off-by: Imre Deak <imre.deak@intel.com>
---
 drivers/gpu/drm/i915/display/intel_ddi_mgr.c |  22 +++
 drivers/gpu/drm/i915/display/intel_ddi_mgr.h |   1 +
 drivers/gpu/drm/i915/display/intel_gmbus.c   |   4 +-
 drivers/gpu/drm/i915/display/intel_gmbus.h   |   1 +
 drivers/gpu/drm/i915/display/intel_hdmi.c    | 163 +++++++++++++++++--
 drivers/gpu/drm/i915/display/intel_hdmi.h    |   4 +
 6 files changed, 176 insertions(+), 19 deletions(-)

diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
index ed9d27fbadb4d..dab802536935d 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.c
@@ -154,6 +154,28 @@ bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display)
 	return mgr && mgr->pool_ddi_mask && mgr->has_hdmi;
 }
 
+static enum tc_port legacy_phy_for_ddi(struct intel_display *display, enum port ddi)
+{
+	struct intel_ddi_mgr *mgr = display->ddi_mgr;
+
+	if (!intel_ddi_mgr_is_enabled(mgr) ||
+	    !intel_ddi_mgr_is_pool_ddi(display, ddi))
+		return TC_PORT_NONE;
+
+	return mgr->route[ddi - PORT_TC1].phy;
+}
+
+/* A legacy PHY without HDMI/DVI support has no DDC pin. */
+u8 intel_ddi_mgr_ddc_pin_for_ddi(struct intel_display *display, enum port ddi)
+{
+	enum tc_port phy = legacy_phy_for_ddi(display, ddi);
+
+	if (phy == TC_PORT_NONE)
+		return 0;
+
+	return display->ddi_mgr->ddc_pin[phy];
+}
+
 static const char *iom_lock_owner(u32 semaphore)
 {
 	switch (semaphore & IOM_REQUESTOR_ID_MASK) {
diff --git a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
index b1793b848c238..0f84c7286dab6 100644
--- a/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
+++ b/drivers/gpu/drm/i915/display/intel_ddi_mgr.h
@@ -14,5 +14,6 @@ void intel_ddi_mgr_init(struct intel_display *display);
 
 bool intel_ddi_mgr_is_pool_ddi(struct intel_display *display, enum port ddi);
 bool intel_ddi_mgr_pool_supports_hdmi(struct intel_display *display);
+u8 intel_ddi_mgr_ddc_pin_for_ddi(struct intel_display *display, enum port ddi);
 
 #endif
diff --git a/drivers/gpu/drm/i915/display/intel_gmbus.c b/drivers/gpu/drm/i915/display/intel_gmbus.c
index 4df518884f0e5..bd2fa6888914a 100644
--- a/drivers/gpu/drm/i915/display/intel_gmbus.c
+++ b/drivers/gpu/drm/i915/display/intel_gmbus.c
@@ -882,7 +882,7 @@ int intel_gmbus_output_aksv(struct i2c_adapter *adapter)
 	return ret;
 }
 
-static u32 gmbus_func(struct i2c_adapter *adapter)
+u32 intel_gmbus_functionality(struct i2c_adapter *adapter)
 {
 	return i2c_bit_algo.functionality(adapter) &
 		(I2C_FUNC_I2C | I2C_FUNC_SMBUS_EMUL |
@@ -893,7 +893,7 @@ static u32 gmbus_func(struct i2c_adapter *adapter)
 
 static const struct i2c_algorithm gmbus_algorithm = {
 	.master_xfer	= gmbus_xfer,
-	.functionality	= gmbus_func
+	.functionality	= intel_gmbus_functionality
 };
 
 static void gmbus_lock_bus(struct i2c_adapter *adapter,
diff --git a/drivers/gpu/drm/i915/display/intel_gmbus.h b/drivers/gpu/drm/i915/display/intel_gmbus.h
index 6f05456388329..14815ef5ed366 100644
--- a/drivers/gpu/drm/i915/display/intel_gmbus.h
+++ b/drivers/gpu/drm/i915/display/intel_gmbus.h
@@ -40,6 +40,7 @@ int intel_gmbus_setup(struct intel_display *display);
 void intel_gmbus_teardown(struct intel_display *display);
 u8 intel_gmbus_tc_port_to_pin(enum tc_port tc_port);
 bool intel_gmbus_is_valid_pin(struct intel_display *display, unsigned int pin);
+u32 intel_gmbus_functionality(struct i2c_adapter *adapter);
 int intel_gmbus_output_aksv(struct i2c_adapter *adapter);
 
 struct i2c_adapter *
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.c b/drivers/gpu/drm/i915/display/intel_hdmi.c
index 977dba7073adf..d922987433747 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.c
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.c
@@ -50,6 +50,7 @@
 #include "intel_connector.h"
 #include "intel_cx0_phy.h"
 #include "intel_ddi.h"
+#include "intel_ddi_mgr.h"
 #include "intel_de.h"
 #include "intel_display_driver.h"
 #include "intel_display_regs.h"
@@ -69,6 +70,107 @@
 #include "intel_snps_phy.h"
 #include "intel_vrr.h"
 
+struct intel_hdmi_ddc {
+	/* The proxy adapter's segment lock protects the selected GMBUS. */
+	struct i2c_adapter *gmbus_ddc;
+	struct i2c_adapter proxy_ddc;
+};
+
+static struct intel_hdmi_ddc *i2c_to_proxy(struct i2c_adapter *ddc)
+{
+	return container_of(ddc, struct intel_hdmi_ddc, proxy_ddc);
+}
+
+static int hdmi_ddc_xfer(struct i2c_adapter *ddc, struct i2c_msg *msgs, int num)
+{
+	struct i2c_adapter *gmbus = i2c_to_proxy(ddc)->gmbus_ddc;
+
+	return gmbus ? i2c_transfer(gmbus, msgs, num) : -ENXIO;
+}
+
+static const struct i2c_algorithm proxy_algo = {
+	.master_xfer = hdmi_ddc_xfer,
+	.functionality = intel_gmbus_functionality,
+};
+
+bool intel_hdmi_ddc_is_proxy(struct i2c_adapter *ddc)
+{
+	return ddc && ddc->algo == &proxy_algo;
+}
+
+static struct i2c_adapter *hdmi_gmbus_ddc(struct i2c_adapter *ddc)
+{
+	struct i2c_adapter *gmbus;
+
+	if (!intel_hdmi_ddc_is_proxy(ddc))
+		return ddc;
+
+	i2c_lock_bus(ddc, I2C_LOCK_SEGMENT);
+	gmbus = i2c_to_proxy(ddc)->gmbus_ddc;
+	i2c_unlock_bus(ddc, I2C_LOCK_SEGMENT);
+
+	return gmbus;
+}
+
+static struct i2c_adapter *register_ddc_proxy(struct intel_display *display, enum port port)
+{
+	struct intel_hdmi_ddc *proxy;
+	u8 pin = intel_ddi_mgr_ddc_pin_for_ddi(display, port);
+	int ret;
+
+	proxy = kzalloc_obj(*proxy);
+	if (!proxy)
+		return NULL;
+
+	if (pin)
+		proxy->gmbus_ddc = intel_gmbus_get_adapter(display, pin);
+
+	proxy->proxy_ddc.owner = THIS_MODULE;
+	proxy->proxy_ddc.dev.parent = display->drm->dev;
+	proxy->proxy_ddc.algo = &proxy_algo;
+	snprintf(proxy->proxy_ddc.name, sizeof(proxy->proxy_ddc.name),
+		 "i915 HDMI %s DDC", port_identifier(port));
+
+	ret = i2c_add_adapter(&proxy->proxy_ddc);
+	if (ret) {
+		drm_err(display->drm, "Failed to register %s: %d\n", proxy->proxy_ddc.name, ret);
+		kfree(proxy);
+
+		return NULL;
+	}
+
+	return &proxy->proxy_ddc;
+}
+
+void intel_hdmi_set_ddc_pin(struct intel_hdmi *hdmi, u8 pin)
+{
+	struct intel_display *display = to_intel_display(hdmi);
+	struct intel_connector *connector = hdmi->attached_connector;
+	struct intel_hdmi_ddc *proxy;
+	struct i2c_adapter *ddc;
+
+	if (!connector)
+		return;
+
+	ddc = connector->base.ddc;
+	if (drm_WARN_ON(display->drm, !intel_hdmi_ddc_is_proxy(ddc)))
+		return;
+
+	proxy = i2c_to_proxy(ddc);
+	i2c_lock_bus(ddc, I2C_LOCK_SEGMENT);
+	proxy->gmbus_ddc = pin ? intel_gmbus_get_adapter(display, pin) : NULL;
+	i2c_unlock_bus(ddc, I2C_LOCK_SEGMENT);
+}
+
+static void unregister_ddc_proxy(struct i2c_adapter *ddc)
+{
+	if (!intel_hdmi_ddc_is_proxy(ddc))
+		return;
+
+	i2c_del_adapter(ddc);
+	kfree(i2c_to_proxy(ddc));
+}
+
 bool intel_hdmi_is_frl(u32 clock)
 {
 	static const u32 rates[] = { 300000, 600000, 800000, 1000000, 1200000 };
@@ -1384,7 +1486,7 @@ int intel_hdmi_hdcp_write_an_aksv(struct intel_digital_port *dig_port,
 {
 	struct intel_display *display = to_intel_display(dig_port);
 	struct intel_hdmi *hdmi = &dig_port->hdmi;
-	struct i2c_adapter *ddc = hdmi->attached_connector->base.ddc;
+	struct i2c_adapter *ddc;
 	int ret;
 
 	ret = intel_hdmi_hdcp_write(dig_port, DRM_HDCP_DDC_AN, an,
@@ -1395,6 +1497,10 @@ int intel_hdmi_hdcp_write_an_aksv(struct intel_digital_port *dig_port,
 		return ret;
 	}
 
+	ddc = hdmi_gmbus_ddc(hdmi->attached_connector->base.ddc);
+	if (!ddc)
+		return -ENXIO;
+
 	ret = intel_gmbus_output_aksv(ddc);
 	if (ret < 0) {
 		drm_dbg_kms(display->drm, "Failed to output aksv (%d)\n", ret);
@@ -2572,23 +2678,29 @@ intel_hdmi_set_edid(struct drm_connector *_connector)
 	struct intel_connector *connector = to_intel_connector(_connector);
 	struct intel_display *display = to_intel_display(connector);
 	struct intel_hdmi *intel_hdmi = intel_attached_hdmi(connector);
-	struct i2c_adapter *ddc = connector->base.ddc;
+	struct i2c_adapter *connector_ddc = connector->base.ddc;
+	struct i2c_adapter *ddc;
 	struct ref_tracker *wakeref;
-	const struct drm_edid *drm_edid;
+	const struct drm_edid *drm_edid = NULL;
 	bool connected = false;
 
 	wakeref = intel_display_power_get(display, POWER_DOMAIN_GMBUS);
 
-	drm_edid = drm_edid_read_ddc(&connector->base, ddc);
+	ddc = hdmi_gmbus_ddc(connector_ddc);
+	if (!ddc)
+		goto update_edid;
+
+	drm_edid = drm_edid_read_ddc(&connector->base, connector_ddc);
 
 	if (!drm_edid && !intel_gmbus_is_forced_bit(ddc)) {
 		drm_dbg_kms(display->drm,
 			    "HDMI GMBUS EDID read failed, retry using GPIO bit-banging\n");
 		intel_gmbus_force_bit(ddc, true);
-		drm_edid = drm_edid_read_ddc(&connector->base, ddc);
+		drm_edid = drm_edid_read_ddc(&connector->base, connector_ddc);
 		intel_gmbus_force_bit(ddc, false);
 	}
 
+update_edid:
 	/* Below we depend on display info having been updated */
 	drm_edid_connector_update(&connector->base, drm_edid);
 
@@ -2698,6 +2810,14 @@ static void intel_hdmi_connector_unregister(struct drm_connector *_connector)
 	intel_connector_unregister(&connector->base);
 }
 
+static void intel_hdmi_connector_destroy(struct drm_connector *connector)
+{
+	struct i2c_adapter *ddc = connector->ddc;
+
+	intel_connector_destroy(connector);
+	unregister_ddc_proxy(ddc);
+}
+
 static const struct drm_connector_funcs intel_hdmi_connector_funcs = {
 	.detect = intel_hdmi_detect,
 	.force = intel_hdmi_force,
@@ -2706,7 +2826,7 @@ static const struct drm_connector_funcs intel_hdmi_connector_funcs = {
 	.atomic_set_property = intel_digital_connector_atomic_set_property,
 	.late_register = intel_hdmi_connector_register,
 	.early_unregister = intel_hdmi_connector_unregister,
-	.destroy = intel_connector_destroy,
+	.destroy = intel_hdmi_connector_destroy,
 	.atomic_destroy_state = drm_atomic_helper_connector_destroy_state,
 	.atomic_duplicate_state = intel_digital_connector_duplicate_state,
 };
@@ -3055,13 +3175,16 @@ get_encoder_by_ddc_pin(struct intel_encoder *encoder, u8 ddc_pin)
 	return NULL;
 }
 
-static u8 intel_hdmi_ddc_pin(struct intel_encoder *encoder)
+static struct i2c_adapter *intel_hdmi_init_ddc(struct intel_encoder *encoder)
 {
 	struct intel_display *display = to_intel_display(encoder);
 	struct intel_encoder *other;
 	const char *source;
 	u8 ddc_pin;
 
+	if (intel_ddi_mgr_is_pool_ddi(display, encoder->port))
+		return register_ddc_proxy(display, encoder->port);
+
 	ddc_pin = intel_bios_hdmi_ddc_pin(encoder->devdata);
 	source = "VBT";
 
@@ -3074,7 +3197,8 @@ static u8 intel_hdmi_ddc_pin(struct intel_encoder *encoder)
 		drm_dbg_kms(display->drm,
 			    "[ENCODER:%d:%s] Invalid DDC pin %d\n",
 			    encoder->base.base.id, encoder->base.name, ddc_pin);
-		return 0;
+
+		return NULL;
 	}
 
 	other = get_encoder_by_ddc_pin(encoder, ddc_pin);
@@ -3083,7 +3207,8 @@ static u8 intel_hdmi_ddc_pin(struct intel_encoder *encoder)
 			    "[ENCODER:%d:%s] DDC pin %d already claimed by [ENCODER:%d:%s]\n",
 			    encoder->base.base.id, encoder->base.name, ddc_pin,
 			    other->base.base.id, other->base.name);
-		return 0;
+
+		return NULL;
 	}
 
 	drm_dbg_kms(display->drm,
@@ -3091,7 +3216,7 @@ static u8 intel_hdmi_ddc_pin(struct intel_encoder *encoder)
 		    encoder->base.base.id, encoder->base.name,
 		    ddc_pin, source);
 
-	return ddc_pin;
+	return intel_gmbus_get_adapter(display, ddc_pin);
 }
 
 void intel_infoframe_init(struct intel_digital_port *dig_port)
@@ -3143,7 +3268,8 @@ bool intel_hdmi_init_connector(struct intel_digital_port *dig_port,
 	struct drm_device *dev = intel_encoder->base.dev;
 	enum port port = intel_encoder->port;
 	struct cec_connector_info conn_info;
-	u8 ddc_pin;
+	struct i2c_adapter *ddc;
+	int ret;
 
 	drm_dbg_kms(display->drm,
 		    "Adding HDMI connector on [ENCODER:%d:%s]\n",
@@ -3158,14 +3284,17 @@ bool intel_hdmi_init_connector(struct intel_digital_port *dig_port,
 		     intel_encoder->base.name))
 		return false;
 
-	ddc_pin = intel_hdmi_ddc_pin(intel_encoder);
-	if (!ddc_pin)
+	ddc = intel_hdmi_init_ddc(intel_encoder);
+	if (!ddc)
 		return false;
 
-	drm_connector_init_with_ddc(dev, connector,
-				    &intel_hdmi_connector_funcs,
-				    DRM_MODE_CONNECTOR_HDMIA,
-				    intel_gmbus_get_adapter(display, ddc_pin));
+	ret = drm_connector_init_with_ddc(dev, connector, &intel_hdmi_connector_funcs,
+					  DRM_MODE_CONNECTOR_HDMIA, ddc);
+	if (ret) {
+		unregister_ddc_proxy(ddc);
+
+		return false;
+	}
 
 	drm_connector_helper_add(connector, &intel_hdmi_connector_helper_funcs);
 
diff --git a/drivers/gpu/drm/i915/display/intel_hdmi.h b/drivers/gpu/drm/i915/display/intel_hdmi.h
index 2abea7b8e0c50..9d93bc4dac597 100644
--- a/drivers/gpu/drm/i915/display/intel_hdmi.h
+++ b/drivers/gpu/drm/i915/display/intel_hdmi.h
@@ -16,6 +16,7 @@ struct drm_connector_state;
 struct drm_display_mode;
 struct drm_encoder;
 struct intel_atomic_state;
+struct i2c_adapter;
 struct intel_connector;
 struct intel_crtc_state;
 struct intel_digital_port;
@@ -23,6 +24,9 @@ struct intel_encoder;
 struct intel_hdmi;
 union hdmi_infoframe;
 
+void intel_hdmi_set_ddc_pin(struct intel_hdmi *hdmi, u8 pin);
+bool intel_hdmi_ddc_is_proxy(struct i2c_adapter *ddc);
+
 bool intel_hdmi_init_connector(struct intel_digital_port *dig_port,
 			       struct intel_connector *intel_connector);
 bool intel_hdmi_compute_has_hdmi_sink(struct intel_encoder *encoder,
-- 
2.49.1

