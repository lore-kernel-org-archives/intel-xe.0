Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9D4D606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 16:13:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lNNxq97N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5D3210E730;
	Mon, 28 Dec 2026 16:13:00 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8D69D10EB0D
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 16:12:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798474375; x=1830010375;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=CYlFyOaDZHyn+mlxofS/ydGwke1c3ce+o/mSLFnUGJg=;
 b=lNNxq97NUU2wtirmPrOszWNRi4pILDMeKiObTQvYqmVZkTBXj7DTdAey
 6/NN2dlCKgtZ0bwSr8P290a6uTpfynJTnd0atuXPevYWTKYQUVfdFaPqp
 MTVeTPRL20xpT27RJ+5+lr4FYy9CvEc9h9hVjNL6xdzynOHd2dhevNYqB
 wKOhO7NvcUI0sLA2qpIeZRZTl4irUICrF+YRMtLAmyN5ZimI6zF/yxqN6
 k2NAmOM480iv44tK1b/szTFFBFgnT8SGgV9/ZBmJAv2DSXjweUZ4RvyuC
 uchYJqPhIP33A5UeyYwwa5Z9Qq+zKj8gmU4pxaVllfy8dFT14pgkPdx6O Q==;
X-CSE-ConnectionGUID: BV58VC/5R42YmZr9JCZ9GA==
X-CSE-MsgGUID: wye0AS8jTpKZF1axidU57w==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7437039"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7437039"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:12:53 -0800
X-CSE-ConnectionGUID: wJWzLtufSsyBCgVvZN2O1Q==
X-CSE-MsgGUID: Hf9m+5dQTyimL+Il+2hBUQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="22214564"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:12:52 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:12:52 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 08:12:52 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.37) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:12:51 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Lni52vCqMVjVrO52rm8edHtUHKJFm0Or866qiDlC9u7qOczmeXC+OK/WMHUPNOf8XbG73yZHLlVLIN3JhHoJLkkdcS8o/olbTCBEpAjS0us8t9E6sWhFRmCG6hDjc0eCoMkfa7TDejlPrwjWVuz5iv7bgwv1hrmTfe5CwsoDWiyWZWmpIA64JW+bGDmzCbn/nBx2bxRIf5UShD2f3efF3a9DUzCReI5bTocl50W0mUlC5TH7vax/SmEcb3KOT0szBMGuNpu2Bq8KO7tkExv8SkjZ0+44MXP5UN0KL00H8grvzhTVSaY4Uxa82DbLMCvNACIrNylaEQbMaD1ry1i2Sg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CYlFyOaDZHyn+mlxofS/ydGwke1c3ce+o/mSLFnUGJg=;
 b=DSK3p4hpTVeKNhc3MJ/wpUlInDNGQe25KSzxywGUG7ofX41v49GlzW5iiztVZVthSppGOq7mUw6pzZgNJ+rHeaSa5zFPKHH21pOYQ/yUMiOOhvf1TiGEgpULAwrg4su/4sxdTZjxPawMEecDNmZG7C8X+vzZ1yEJHsiZA3iWvvy6yoEn+j/pqIfzWT+QXqcwm8mKqz8mv1QDZm3koVYHDST9yWi0saNPV4/mliYz3HKOuIYFnsEWWbd4c4cFaUlK3eEKo5UlCIN3Y5gP6hWeGqKAbYHBWYGzG9T+XsMfg5XZ2j2Kbmu0+PHb35r84bMxQRdP6OWLCmBPgSL/qUMLoQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by EA8PPF8DD15FF6B.namprd11.prod.outlook.com
 (2603:10b6:30f:fff5::795) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 16:12:50 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 16:12:49 +0000
Date: Mon, 28 Dec 2026 17:12:46 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v5 05/13] drm/xe/vf: Query and reserve bad LMEM pages at
 init
Message-ID: <20261228161246.jblo5uxdc7jmtcmj@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-6-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222175933.888879-6-lukasz.laguna@intel.com>
X-ClientProxiedBy: LO4P123CA0449.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:1a9::22) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|EA8PPF8DD15FF6B:EE_
X-MS-Office365-Filtering-Correlation-Id: 017261f8-5680-4f2c-b6ba-08df64fd6b37
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|18002099003|22082099003|10067099003|261009223027099003|261009221227099003|261021121427099003|261102123227099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261022113327099003|6133799003|4143699003|5023799004|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: cS/bKnrvFuSUvM4m/z6LwxDffAvpmWCsdw+QhOF7hKqPqtERZZhStAA38DDD9KLG0/KUrdLA64dHUb19pB3TaclkE9j1fvdqlEOGcXW0HgGqE7nYdDDyV8RO+ruSsjKbvJ1pEBo84vwrbALvE7xnzeXhfv43p9BneP3WjVt+ac0aLKqIyYF2fukn7+jj0Ge0iZ9w4nQ47U7LB7KAQu3ZUVlttZXl+8C5WiM1ZxxoPFN/4CG/UzVR6dkXZglAne6xrqOsEbcCNQXXHdsJZ8slFSs54Ia78+JQCsFmNxufsQ7kM+k82d5qS7cKV7s857rd27dmLRKPZXrLlp4W3aruztSm3RUfKZ4EQ9gUG7S9hYjYJY1PNujABSjLaoQ1fsUyQYGK3hiIuMb/YPRn6+bGfN9h8jYTVmqh6FJWiu+LWazj+gWGnOiwb0CS4l5oY7f7nizLO3VHa5kmyl6Wq3Wzsr4NvpB6bdp52iTbALP/Tz/aQI4zTXoEqUmYD1e3QHjbyhCgdogIYNb0m+HZepcXHCXiQOS9BvvQqXsa3UVSKJNpOoL1FcphscccjMIcJ/mP9EffCRyh2TpAO5thn/GidFTnnF/FJXZVUM0v3HhI4cHFK7S8yMY5fBKPvh2OdkDLr3XMP3YY/K2BrM7roXfLuEzS5yfHZXA5T6oPzSi9M2A=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(261009221227099003)(261021121427099003)(261102123227099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261022113327099003)(6133799003)(4143699003)(5023799004)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VFNJRE1yNmFmeVcydjBTZE9TU3lOSEhRcVRHS0VscGNsTS9ZM0xJUnArOWcr?=
 =?utf-8?B?VHV2RTIwUU1kdjZRVDlWQmNCZDdBSWdtZ1lDeFY2SlRMdTFDY3RiY3hpbHZi?=
 =?utf-8?B?RGNXb05TamV1QTBxNTF6Vy9BV0lhYnd1YkRSb1UyMkdUNTAvZUFMZE81a09w?=
 =?utf-8?B?d1hjTlNwKy9ZVTVOZ1Z0K1A2TG8xdTFtaEV1V2hpbjVGc3dYOHM0ZStoOU5W?=
 =?utf-8?B?SXpaSTdwWmxtdHovdUNjbXFuWDJGT1AyVldFN3Q5T29EaERLWjhSTWdoeTBC?=
 =?utf-8?B?ZEdTWThmSDdiWmk1VjZTRm5heWRGTWlxYlZFWnMxQ3dPK2RwMVEya0QxNTFt?=
 =?utf-8?B?cHBYczhYcE1yT0prMklmSmFLdEJGVEFFVGZFeExwTjNCU1I4YUJvTk5MTE8y?=
 =?utf-8?B?VFNCNjBVM2NGc00yYzlxeWU2aVhDMUh3bVhWb29mdGN5MG9MNFlNSWptSVBS?=
 =?utf-8?B?bnM2TXhNQjcvQUc5U2t3MkRPNWplNG51UWR4dUpwRjVYVlRLbHRCUHMwa0g4?=
 =?utf-8?B?ZjQwakNtdjYxNVZYcTkxdlljVWVlQTYvVUR2MXBmNEJQMloyTUlROHFnMEx1?=
 =?utf-8?B?VjFYeWtpV1c5NS9aWlRFbXdSWktBOE9JbFZSdXBPWW1aTXAvZFdtOGcrVmZl?=
 =?utf-8?B?N291L0JDV2NaUkZNK0xUUFhSQW5pd1htaHNWbU1Na1d4SlBncXB2TEI0MTRk?=
 =?utf-8?B?Y1pDREdNaEE1U2xtUGQxNFppZkJQL0xJVklPUjFqd0ZHU0hHK1lPS2o0dm93?=
 =?utf-8?B?VW9QTjF3ZkxzejhHdFFldVczcXpEcWNDaUpwSWx5bDBTUmR4MVZxclpQazAw?=
 =?utf-8?B?OGFleFFWZlViUmUzWXA3WGREUkt3MktaZG9UTXFvR3FLbWcxWGVNVFJFNzRZ?=
 =?utf-8?B?YTZQRWNYQTRVWllVaGJsU3JUTW1TaUtpanJ6YW0zR2hPcFdUK1AybGV6VW13?=
 =?utf-8?B?OUJOSmk3dTlTSUc5aUVqejkvL3YzeUlBWlkrTFdIQ1NTMjdwUWJJc09HMWsv?=
 =?utf-8?B?ZHZQc01vTmRua3lHSG9tT2FvYVlWQjQrS1JIT1RVdXpNUHh5WVhuWE5mblhj?=
 =?utf-8?B?MDBSNlExVFIwZGRrZUF3a3BmR0xTWi9EN1ZlL01sRFFLMHE4S0FKeVdyOVNM?=
 =?utf-8?B?VHU3NVdWN2YrR2tSOHF6clpEU3k0K2drUTRSZHg3MzhwRzFkUjI1cURmMWo2?=
 =?utf-8?B?Q1puNXRaYzVXRVVWQlRCQWtpdVB6K3dpN1NKOXQxaG9YMElqdCtneWs3L3d4?=
 =?utf-8?B?d0pZKzhRWklzQm5tb2crZjN4YVExV0IyMUx1YWxrVDlWTXNZU0F5RE5tQWdE?=
 =?utf-8?B?MVduRG04V1VacTlwMFFIV29FTDVSejJjWnYrYWk2RDdISW1sOUZscy82M3dv?=
 =?utf-8?B?bmVwL21kV2dvYnROODdIcXA2bnNoQnV1ZGNxNzlPZGpVVHBwUS9UbDd3a3pP?=
 =?utf-8?B?blkyK1VEMW5FeVh6UEhTRk54NDNOSW9NZFArSUo4QnNlUE1PZWlBZjI4cm1m?=
 =?utf-8?B?ZHFWanoxcDJnYk9MVjhFVGtrdE14d1RFNVY1eUVTS3BLQnIrcEZlOVhvNlAw?=
 =?utf-8?B?dm9RYkZZeEtjODcrQzVGRm9aQ3E5TFFzUENiNHZWQzQyWEV2M2psSGhPRy9p?=
 =?utf-8?B?cGlKMFJIWGtjdWc4U3lmUS96cDR2T0FvaWtQeFIvZWZwR1QwaXVUV1B1NGxG?=
 =?utf-8?B?SE16Y2IyRFZGQXN5cVN5RlJmZXlSc2JiZ1JJdUFrUEswS1I4dXRVTDc1ckVz?=
 =?utf-8?B?K21XTWR2RXdkUFZQUHN2NFM3RTFjUVVGbUtaeFQzSW5jU2RvVVhqY09ZQ1Fs?=
 =?utf-8?B?Z1hjOUwzeGxVNDllWHRpMUwvSXZDb1h3ZE1aUW5HVFE3eUVjOVh6L0tYWDRi?=
 =?utf-8?B?emliRDBKTW5JTmRBa0ZMOS9kWTRtVC9PUXcrWnFjTDdab2ZzL21FUVFVK2kw?=
 =?utf-8?B?bDgyYjVaTC9tcUpUQ3JqZWRUVllpandtZFVmRXFoY0dRWHNTY3RvMXpoUUFG?=
 =?utf-8?B?UnEyV21iS1dwM29MVHNHM1d0VkdmTjQwczRYUUs5TjU3VDB6M0EyVXU1NmQ4?=
 =?utf-8?B?aUhOMlVDeEl3VnZPa1VaeEZibDJEQzJUTkszZUpSZXFMODdvN0JqeWdrbnQ0?=
 =?utf-8?B?enAzZWdTNzBobTMrT3gwOWdoQUtHMHlvL0I4WkJtVTA1VitZSUxJOEhFQUtp?=
 =?utf-8?B?NE02RVpwOVFkdWsvZDBSZDNiK2FLYkJkV2VDWStnenhvUm9aKytlekt2dWVY?=
 =?utf-8?B?d1ZPcHVoTEhsdE4wSWt3ZnVBRTlhNzNkQ2ljOTliNWdYMXpHR05GVUhpdmgw?=
 =?utf-8?B?RTFZOGxHa2hPZDRJMG5iQ1ZPUzJzWFZWSTROczkvV3R5RGMyR21ZOW0rK2ZI?=
 =?utf-8?Q?DPhpAsMCJrJzOSkI=3D?=
X-Exchange-RoutingPolicyChecked: Crst/wB0rfhaG9nsk7hq3KcID/TqDxOkb6BaDHZBuHqKc+HnjsEZjc+YXqaaDA0GuPpJS0oU3w49MB3Q9h11GOcJqyzhakZVRCMiuePX1Rc9/IZEbXWPkN60phiOZfFxhva+QI+TjL/zNOp9LVcwJxmYjRTtHfs1wWKwHGXgcHVh3Ewzm5pOeAMhcWuXyWBP2vw05uvCikH6FigwMO6w0WV9mNodlJKVcs3TmrFk8kt+FxEeBK06sl1AesSFNnfJkxERuQ0/ubAdtsxkKqjzzRHpewjwSJNY/rzuJRYaBctyiXI1KyJOn/ZfTnlm39O5xAdAQAyPI/CgnBMSirhcQQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 017261f8-5680-4f2c-b6ba-08df64fd6b37
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 16:12:49.9298 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6xaS7gSNAVQSkVJ0uHmJsC14d/rCChOYK/OH8mv6mclNdO3G0lWSLAlpfXle2u1KRUcFhquXUGFWF2ejFGmRdEPcHiTA5hs30IAxkDN7eY0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: EA8PPF8DD15FF6B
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
X-Spam-Status: No, score=-16.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Lukasz Laguna <lukasz.laguna@intel.com> wrote on wto [2026-gru-22 18:59:22 +0100]:
> Use the VF2PF_QUERY_BAD_PAGES relay action to fetch the bad LMEM pages
> from the PF and reserve them in the VRAM manager, so they are excluded
> from further allocations.
> 
> Retiring the bad pages is best effort. The query is only possible once
> the VF/PF relay is available, so a bad page may already be used by a
> pinned kernel BO and can't be reserved. A failure to query or reserve
> them does not prevent the VF from initializing.
> 
> Re-querying the bad pages after a GT reset, VF FLR or VF migration will
> be added in a follow-up series.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v2: Make vf_reserve_bad_page() take xe_tile instead of xe_gt (Piotr)
>     Protect against buggy PF (Piotr, Sashiko)
> v3: Treat wrong PFN as a malformed reply
>     Mention re-querying after migration as follow-up in commit message (Piotr)
> v5: Follow the new START semantics and reject non-ascending PFNs
>     Use xe_device_has_vram_page_offline() instead of IS_DGFX() (Piotr)
> ---
>  drivers/gpu/drm/xe/Makefile                   |   1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 151 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  13 ++
>  drivers/gpu/drm/xe/xe_guc.c                   |   3 +
>  4 files changed, 168 insertions(+)
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 13bb3610cffa..01dcdb087609 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -175,6 +175,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>  # graphics virtualization (SR-IOV) support
>  xe-y += \
>  	xe_gt_sriov_vf.o \
> +	xe_gt_sriov_vf_bad_pages.o \
>  	xe_guc_relay.o \
>  	xe_memirq.o \
>  	xe_sriov.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> new file mode 100644
> index 000000000000..048ad71ed010
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
> @@ -0,0 +1,151 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <linux/bitfield.h>
> +
> +#include "abi/guc_relay_actions_abi.h"
> +
> +#include "xe_assert.h"
> +#include "xe_bo.h"
> +#include "xe_device.h"
> +#include "xe_gt.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_gt_sriov_vf.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
> +#include "xe_guc_relay.h"
> +#include "xe_sriov.h"
> +#include "xe_sriov_vf.h"
> +#include "xe_tile_sriov_printk.h"
> +#include "xe_ttm_vram_mgr.h"
> +#include "xe_vram_types.h"
> +
> +static bool vf_is_valid_pfn(struct xe_tile *tile, u32 pfn)
> +{
> +	return ((u64)pfn << XE_PTE_SHIFT) < tile->mem.vram->usable_size;
> +}
> +
> +/* Return: 0 on success, also if the page was already reserved, or a negative error code. */
> +static int vf_reserve_bad_page(struct xe_tile *tile, u32 pfn)
> +{
> +	struct xe_vram_region *vram = tile->mem.vram;
> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
> +	int err;
> +
> +	xe_tile_assert(tile, vf_is_valid_pfn(tile, pfn));
> +	xe_tile_sriov_dbg_verbose(tile, "Reserving bad page %#x\n", pfn);
> +
> +	err = xe_ttm_vram_handle_addr_fault(tile_to_xe(tile),
> +					    vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE), true);
> +	if (!err || err == -EEXIST)
> +		return 0;
> +
> +	/*
> +	 * TODO: on -EIO or -ENOMEM trigger VF reset and reserve the known
> +	 * bad pages on reinit, before any allocation
> +	 */
> +	xe_tile_sriov_notice(tile, "Failed to reserve bad page %#x (%pe)\n",
> +			     pfn, ERR_PTR(err));
> +	return err;
> +}
> +
> +/* Return: 0 on success or a negative error code on failure. */
> +static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
> +{
> +	struct xe_tile *tile = gt_to_tile(gt);
> +	u64 max_pages = tile->mem.vram->usable_size >> XE_PTE_SHIFT;
> +	u64 next;
> +	u32 request[VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN];
> +	u32 response[VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + 32];
> +	u32 limit = ARRAY_SIZE(response) - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	u32 count, remaining, num, i;
> +	u32 start = 0;
> +	int ret;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, limit);
> +
> +	/* this is part of the 1.1 PF/VF ABI */
> +	if (!xe_sriov_vf_is_negotiated(gt_to_xe(gt), 1, 1))
> +		return -ENOPKG;
> +
> +	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
> +		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +				GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES) |
> +		     FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, limit);
> +
> +repeat:
> +	request[1] = FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start);
> +	ret = xe_guc_relay_send_to_pf(&gt->uc.guc.relay,
> +				      request, ARRAY_SIZE(request),
> +				      response, ARRAY_SIZE(response));
> +	if (unlikely(ret < 0))
> +		return ret;
> +
> +	if (unlikely(ret < VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN))
> +		return -EPROTO;
> +
> +	num = ret - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
> +	count = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT, response[0]);
> +	remaining = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING, response[1]);
> +
> +	xe_gt_sriov_dbg_verbose(gt, "bad pages count=%u start=%u remaining=%u\n",
> +				count, start, remaining);
> +
> +	if (unlikely(count != num))
> +		return -EPROTO;
> +
> +	for (i = 0, next = start; i < num; i++) {
> +		if (unlikely(!vf_is_valid_pfn(tile, pfns[i])))
> +			return -ERANGE;
> +		/* PFNs must be ascending and not lower than START */
> +		if (unlikely(pfns[i] < next))
> +			return -EPROTO;
> +		next = (u64)pfns[i] + 1;
> +	}
> +
> +	if (unlikely(next + remaining > max_pages))
> +		return -EPROTO;
> +
> +	for (i = 0; i < num; i++)
> +		vf_reserve_bad_page(tile, pfns[i]);
> 

When the CT is up, the relay worker can handle PF2VF_OFFLINE_PAGE at
the same time as this loop runs. Doing RESERVE twice is fine, but the
order of RESTORE and RESERVE matters. For example:

1. The PF returns page X in the query response.
2. The PF sends RESTORE for X.
3. The worker restores X. X is not reserved yet, so nothing changes,
   but the worker replies RESTORED.
4. This loop reserves X.

Now X is reserved on the VF, but the PF thinks it is restored.

Should the PF make sure this can't happen, or should the VF block
PF2VF_OFFLINE_PAGE handling until the query is done?

+
> +	if (remaining) {
> +		/* PF must make progress, otherwise we would loop forever */
> +		if (unlikely(!num))
> +			return -EPROTO;
> +		start = next;
> +		goto repeat;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_gt_sriov_vf_bad_pages_query_and_reserve() - Query and reserve bad LMEM pages.
> + * @gt: the &xe_gt
> + *
> + * Query the PF for the bad pages of the VF's LMEM on the tile associated with
> + * the @gt and reserve them in the VRAM manager to prevent the VF from
> + * allocating them. This is best effort, any failure is only logged.
> + *
> + * This function is for VF use only.
> + */
> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
> +{
> +	struct xe_device *xe = gt_to_xe(gt);
> +	int err;
> +
> +	if (!xe_device_has_vram_page_offline(xe) || !xe_gt_is_main_type(gt))
> +		return;
> +
> +	err = vf_query_and_reserve_bad_pages(gt);
> +	if (err == -ENOPKG)
> +		xe_gt_sriov_dbg(gt, "Bad pages query not supported by negotiated VF/PF ABI\n");
> +	else if (unlikely(err))
> +		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
> +				ERR_PTR(err));
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> new file mode 100644
> index 000000000000..c62ab3e880ad
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
> @@ -0,0 +1,13 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
> +#define _XE_GT_SRIOV_VF_BAD_PAGES_H_
> +
> +struct xe_gt;
> +
> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 0e7c78092339..f61b78802d28 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -25,6 +25,7 @@
>  #include "xe_gt.h"
>  #include "xe_gt_printk.h"
>  #include "xe_gt_sriov_vf.h"
> +#include "xe_gt_sriov_vf_bad_pages.h"
>  #include "xe_gt_throttle.h"
>  #include "xe_gt_sriov_pf_migration.h"
>  #include "xe_guc_ads.h"
> @@ -1356,6 +1357,8 @@ static int vf_guc_min_load_for_hwconfig(struct xe_guc *guc)
>  	if (ret)
>  		goto err_out;
>  
> +	xe_gt_sriov_vf_bad_pages_query_and_reserve(gt);
> +



After this, vf_uc_load_hw() calls xe_uc_sanitize_reset() and connects
to the PF again, but it doesn't query the bad pages again. If the PF
sends PF2VF_OFFLINE_PAGE while the VF CT is down, the message is lost.

I understand the query is done here so that the pages are reserved
before the first VRAM allocations. Could we also query again after the
last connect in vf_uc_load_hw()? RESERVE can be done twice, so a second
query is safe.

Thanks,
Piotr

>  	return 0;
>  
>  err_out:
> -- 
> 2.43.0
> 

-- 
