Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 42434606A334
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 23:37:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=E9HPOpWo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 03F9B113013;
	Thu, 10 Dec 2026 23:37:51 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 90CD8112FDF
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 23:37:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796945866; x=1828481866;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=CiFht1to8IN9tYhqnuiclfvHk8RTUE8qAJKiFYToC0E=;
 b=E9HPOpWoVTh4kMaa7RJ/BqEY+WSpccVgYc7hNdibak9raSlOKI4aoaH7
 fS6l85hEJy/qXQ+uwfT/UgmIdMgkHgJc2z5hlBBT82Ae75uhUW7Bk8NMC
 skqh94F7y3TGDMPO90IFwIari9MfraYHDWai+s25h8Uj6fCsjOTKMeME0
 w0kv6Zlhqham4YgwyoWuYI2fgqRcz3iOYgWFDW8BHGSdvnlTijVUsy1pE
 he4eVyFCK/UFiAj2QUKenXDJ7xyqDEhaXk6mOwozKOOOpIGoXZBH25tfA
 tJVrReu2RsxPD0CEpggwB4Bwitn8lGqQyU4L1gmJsGc6o+a+e/694yLBL Q==;
X-CSE-ConnectionGUID: HCMnkiXwTDmkjpndPg4KMw==
X-CSE-MsgGUID: Ec1X3duuR0yObC/9NdoQQw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5811382"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5811382"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:37:46 -0800
X-CSE-ConnectionGUID: 66uVCsMjQIqhfRuqYFTWvg==
X-CSE-MsgGUID: ga93E/zqRFOoYIgu+g52HA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15594417"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 15:37:45 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 15:37:44 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 15:37:44 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.52)
 by edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 15:37:44 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=DhFDqiE2wjICiaQsoX5tsYHuvdkLH5E198ORXd2rv4e4pJFC1JtbzGNfyniDkvMEaSJc6NRTycgjuGAxrrZTRZdQnknrDv3xOTN6lCyU5jcnlER+nUtbVjrl6QrQW58nEydGLzqY8mQDi5CUqUaof4ci/9tFCUJeM49kx/3veSlFBActsnxiH1RB4i9y2ieZoWsGoE1wm4SUr4liLn5ehgxIqJwpxwVga/OcOW4K+VZmiLiBV4poDLoAQ5nJ2r+AMNkD4jCJHXF1nSz7zxRxbf5PV5b88PKfAuEGwfgT9rFc56JcTvSxzMhwdHBr+2erdtD0Yvuiew9SFHD6PcevRA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CiFht1to8IN9tYhqnuiclfvHk8RTUE8qAJKiFYToC0E=;
 b=Pc7HjLwYRbyQtDWXy9GLQn2vX0idIeXTYbUJgszvEzonWTMtzxcOGxe7GrM5BL7snSQlETyH57iRelvhhJ2OL6N8YgH4gCVj1sPpoD7Pb7znS+yxPZF0pLb45lELmnrrrNRX+LC4co/9UmFYMpP2YkFnYoGiGmDNy1h2c8k5bO73AEclnuCxMOFeHBsyqWS8Ljo+z1qt9GZKfwUZxiPUkrKCV8amZb2EdJDp/Al6mQDTe8LOjZ0UhsMKZTd0V7JO4XrsfLanF8wZYVCfSp3An9ezqXMlCKPfteQkb8+Dt96iRho9pr4GwE9pvtzWc3UfFbHmXQ5hlGpPosb4CwaRbQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by DS4PPFA92F35354.namprd11.prod.outlook.com (2603:10b6:f:fc02::44) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Thu, 10 Dec
 2026 23:37:37 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0688.013; Thu, 10 Dec 2026
 23:37:37 +0000
Date: Thu, 10 Dec 2026 15:37:33 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Matt Roper <matthew.d.roper@intel.com>
CC: Harish Chegondi <harish.chegondi@intel.com>,
 <intel-xe@lists.freedesktop.org>, <balasubramani.vivekanandan@intel.com>,
 <gustavo.sousa@intel.com>
Subject: Re: [PATCH v4 3/3] drm/xe/eu_stall: Don't clear the buffer address
 when disabling EU stall
Message-ID: <axs3vR9WqcuQAhYG@soc-5CG1426VCC.clients.intel.com>
References: <f21b047f78b40ee8a44be3a3d43103e69bbc5809.1796858140.git.harish.chegondi@intel.com>
 <6eefd8a3a264203fd6e1da4d3557bb3e01adbc63.1796858140.git.harish.chegondi@intel.com>
 <20261210203549.GW6134@mdroper-desk1>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <20261210203549.GW6134@mdroper-desk1>
X-ClientProxiedBy: MW4PR03CA0028.namprd03.prod.outlook.com
 (2603:10b6:303:8f::33) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|DS4PPFA92F35354:EE_
X-MS-Office365-Filtering-Correlation-Id: b1740283-3928-498e-8ca7-08df571692b4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|23010399003|366016|261022113327099003|261022105027099003|10067099003|261021121427099003|261009223027099003|261021123027099003|261009220027099003|261009221227099003|261009223327099003|261102123227099003|261009221727099003|261028144727099003|261026121527099003|261026140227099003|56012099006|22082099003|18002099003|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: wLNR5TtKQnCKsPeKCku/UoIQZhAyDiCzafJtyO+phVenH8Jctex7A2RMxQGofeRUzhvhbyrmeGzk3kSZkr/s1eP6RtmM+AP0LUH4hjbYYcSjuUtN7+7P3MB80uamVUGBePWbmyn+kKHgzSUzje1wkMEojzxaL+/9vtZXy2APSYJRB+OjXQc+kGfH37I0WU9xxP/gHALuWGPloP6pm2yXXeTtgJzBvXDl7o/64fxRBps7ubKLgCY2h7n/dlofDifQyAXNo28DA7iYdD7b4FMkQbSyKE0heRvCaF0fpVjlCW7MCA34cB0R1UH/Fsw5enXj5VTPIfQJZVr9qS8tfw3Wz4b8KOlkLT/oPC2MwGFphqSqf1z66ssAeorJHLnunYRHbwdPQjVcN6xuF0jyXJ4glqO1wXuYtSv1DRguV1GC2tq6yPxO6DB8G8BCJ5TWynDjPLZZacRXh0olvIbBLhiTImN40InnPb8338+byfy2g/h8p9grm7iHPZEngLCj5Mzs5n1GzAipodGx2NGzA+C03Spt4hxKMHonKAFpzkcGscAFlapNWnz92tMlcm688fumLzStZ5/N//5kqDyaOxTm0tZYawqSUnNqi0HbPsrXMJc2o+P6o0saEOqrLrAnbr/Ac9f5empe9fh0+GgIegY8111ApywAZ1z/dv+gZT/Q91Q=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(23010399003)(366016)(261022113327099003)(261022105027099003)(10067099003)(261021121427099003)(261009223027099003)(261021123027099003)(261009220027099003)(261009221227099003)(261009223327099003)(261102123227099003)(261009221727099003)(261028144727099003)(261026121527099003)(261026140227099003)(56012099006)(22082099003)(18002099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?REJlVm1Wd2Jjb1B4bzFtbXgzUHRzaXEzMW5udTllNzM5V1hhYkJwVVRjRnhW?=
 =?utf-8?B?ekNadlM0QU45U21jOWF4MWdIUENoOXNNM3NjeVdHNWxSR29MZDRrVVhmcFlO?=
 =?utf-8?B?WCtVWE9EY1ZHMlFiaUJ3T2FZTHJtbUI5SE1NTDVBUFY1M2dTMlc4VHhiMjJx?=
 =?utf-8?B?bHZRYnJkclAvVzRBVENmM1ZnV2pSR3d1ZnNYOHZvNTU0cGg4UHl4MDZhd3pG?=
 =?utf-8?B?NGw5TXFZV3lta05qM1hTMmdNcG4zMy9hNHlDZk04UENOV01MQ3d1V2hKdFFG?=
 =?utf-8?B?ek9qV0s4OHl6TC92bWh2WWFMQTRnYzUydEM5RDV6NWFlU1lOSHljdnZCRll1?=
 =?utf-8?B?bXFPY091MmhGOHBxYUVMV09GaXh6M2I3UkhQeUtuRTk2QkpZcytNTGJmbHUz?=
 =?utf-8?B?cG5LZVRJcHl1bXNRemFkK3ZMaUIrTjg2bGdpNDBBclU3WHZNbWFrWk4xSmI1?=
 =?utf-8?B?Y0NJUmNCNkVMOTJBcDlUY3orUWpBZVFXMVNpcmNYRTZXYUlvaUhYK21vN08z?=
 =?utf-8?B?ZlZRSWtrbGIzRkpLb2FRdmIzM3I4SWZhaU5WTEpNTE45Y3czNXhyaCtxRGsv?=
 =?utf-8?B?SkZOWVdOZVdZeWorVTNtTTlZWEdQMWtrUVJndTNhYUppaExtQXBlVzVHWW5E?=
 =?utf-8?B?M2wzTENGQWZ5VXVrZ2lBS3JXZkM5VE80YmxqWmF6NXE4QmMwN1YvY0dvOTFj?=
 =?utf-8?B?bEdjUUxPWEdncllyVnhrbEVCNnhySDF4L3Q4YWdTaHhqMkI4MFQ0U2tJMU9V?=
 =?utf-8?B?OXZ1V1BxaG5ud0NIaDVrNGI2ZmNESzU4V053M3pZUU10cU5LZlpDYWI3L05s?=
 =?utf-8?B?dnY3MEtlUHFYbDJtRkoyTWJnd0dHbUFILzFOdWxRTHg3TVkzK1Q0MXlSSmFt?=
 =?utf-8?B?TGJUMGtTZWd4ZWF0cXM2QXBVN05HVk4xaG5WWnZjTjAwWnE4Rkh4bEV6VnhI?=
 =?utf-8?B?QTFySTY0R0hla2xnRjQyMzZlY01nZ0V0N0wxZkY5Qno1eGhrZWhCa0hhUHJl?=
 =?utf-8?B?TEtzYlpGdmtXWHpUSHFOMlAwRUhTK002RUhjRGVNQy9GWlNHQnRSNFdNVVZj?=
 =?utf-8?B?WnRJZEJjODZ3R0J1ZjM1SXdxeXRzN0NyelNuRXhZWmdqWUo1VmpPdmNEc2hS?=
 =?utf-8?B?ZFMybURmbm1BYW5oWjd3UjdMR1hrbTYzVUErRGlheHpwTmwrVTVIUW8ybnpx?=
 =?utf-8?B?T1RmbFVEOCtDTS9PWkVKNWhGVWV4eHF5TW5xU2czM2tqdWgwWHdLd2VlamRj?=
 =?utf-8?B?QldReXFBOG4yL0J5dFh1MHZ0a1BQTE1ybXdKOUFzdDlIY1BDYyt2QVRRWkhK?=
 =?utf-8?B?WnVuTjA2RlNtbW5PV09KN3Qrem1TekZrQkM2Zm90MzJ5WnZiN3BENXF2K05z?=
 =?utf-8?B?KyswejEzVnN0bHZ4cmhhNUN3TFZ5d3Y1SnJrcUx0M1lpSmNtWnVwT3FDK3dr?=
 =?utf-8?B?VnlBWk1lcm1NY2Ywem1hNlpSbG96NWlYSTBFNUdtNWFKYzBFK29CRGdsenFr?=
 =?utf-8?B?bi80ZU9TWTE0ditkZCs5SFpUMTArWTJKZkVacU9JOC91UG1tVk8weURCOUxW?=
 =?utf-8?B?akI3dllXVGJHa0RKR0kwWkVyWnNFcnczbFpRWVhtUEV5UUlPOHRWSE5HL1RP?=
 =?utf-8?B?OE8wZFJ5SlNaYlVIK0Q4SUJWWnNrdmpoakNyR1pKU1BUSFE2ZGJ1WExtWnpK?=
 =?utf-8?B?WjlRcHl3N24weDIrOHNZU3hzZ1dVNk10NTVHaW01dHU5VzBETldUQzFNeEZW?=
 =?utf-8?B?aGdIM1FKTkNPMURCQWE0QmZaYk00ajlpSXlHeThhaS9kWkFZWVRiQVczOG9x?=
 =?utf-8?B?TzJlY21WOU95Y3dpY2IyRGE0SHMyUlNaeU5uQmo0WFBYMzRMbUJtL3hRWVZZ?=
 =?utf-8?B?TFlnaUovMkNOMjFuZWI5blF3K1RWSWVmTy83QVlNUjJMN1pPdXlIb3BjSGpK?=
 =?utf-8?B?ZFhQSm4xaUsrWXdWTXRBYTR5UGxQQ2N3UWlnUEUySXBwNlY5Q1BzZnhPMjdJ?=
 =?utf-8?B?bXJpNG5WbUV0STdrQjlmRnVPb3VZb2VjbDNXeHc4c1dNaDlMdlYrUGNNSERF?=
 =?utf-8?B?MGpEZ0pjSXEyb2RsV0M5aGRNVHlHbUlMTytzR2VWUkhOdTZFZnNCQTcyWEJS?=
 =?utf-8?B?a3R1UzMzTnRZRGlJbUQ0OG9YcGV4cTJZSkpmRlIrL1I5L0FLV21LZjNxQm8x?=
 =?utf-8?B?akNJQWVISURqV1Q1Y0tLV0ZFbjN0cHVsV0dQOTRrVGFTd0RNU2NUUG0zUFk1?=
 =?utf-8?B?UklsTFJLYXJLNHkrZlpSNXVJc2xQaDByaTBsU1lucVZYNkUxSmxQVXZnYWk4?=
 =?utf-8?B?dnFGNXk0NEVFcGN5ZjMvM1FqVndsUVVRMlZWbE1xUS9yZ2xzLzY5TVh2WDA0?=
 =?utf-8?Q?cbAOag1hJYPDUObk=3D?=
X-Exchange-RoutingPolicyChecked: jvcgwsREIl01RNTguprF8IY+xNU8s7ajsIZ3k41CxTUG0kdyo664gDbGPpPs5F8GT06blGBVcyZ4K7pGVq3Lw3c6nM6e0y0M2K/NSHTVsdjud3zO2DGumnonWTt+wwht1kW1n6/uwjVjosIYnDVyjrTXEtrnEjXh3AueCsmDbWum4rndcxxNeRKTe9tN8QbvXo7XzthMqLJyKov7mv+8obuMQ5VWsdENVlxO1Gzi42HIUiiOyhcrGQI+/cI5k86rxxSs+BeYD/boTasBNkX56x/TknEvOvsv/RFC8nsIgWviFC+CjUQcauz7Bs/rwSj+KdYI9FVueBfmefzFxoJrqw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b1740283-3928-498e-8ca7-08df571692b4
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 23:37:37.4570 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WBLygAJhWu9k8aoR4/NVDvYXqhLVSMqc9MRs5u4C+yyU8qmCg7xnALBFpgNXog7THGnYyfm2ahRhprEAD50xFloq5wbC/C1/0qfsAguEpLs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPFA92F35354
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

On Thu, Dec 10, 2026 at 12:35:49PM -0800, Matt Roper wrote:
>On Wed, Dec 09, 2026 at 03:25:31PM -0800, Harish Chegondi wrote:
>> Do not clear the EU stall data buffer base address when disabling
>> EU stall sampling. There can be memory writes to the EU stall buffer
>> in progress when EU stall is disabled. Clearing the buffer address in
>> the register can cause any in progress memory writes to error.
>> Use xe_gt_mcr_multicast_rmw() to clear just the enable bit.
>
>Rather than leaving the buffer address programmed and hoping that the
>memory sticks around until after the hardware has finished its writes,
>is there a way to flush those writes (e.g., with PIPE_CONTROL) so that
>we know the hardware has truly quiesced before moving on?
>

Ideally, yes. This needs a PIPE CONTROL followed by an LRI to disable EU 
stall (from a single batch submitted to the ring). Then we would need to 
wait for the batch to complete before returning to the caller of disable 
ioctl. Since PIPE_CONTROL is heavy handed, wouldn't that impact the 
workload since the workload could be running all the time while 
profiling is repeatedly disabling/enabling EU stall. Maybe that's a 
tradeoff we can live with since we do not recommend users disable EU 
stall while a workload is running?

I believe, if we go the PIPE CONTROL route, we do not need to clock gate 
anything and likely we don't need to preserve the address bits in the 
register either.

Thanks,
Umesh

>
>Matt
>
>>
>> Bspec: 60997
>> Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>
>> Fixes: 9a0b11d4cf3b ("drm/xe/eustall: Add support to init, enable and disable EU stall sampling")
>> ---
>>  drivers/gpu/drm/xe/xe_eu_stall.c | 2 +-
>>  1 file changed, 1 insertion(+), 1 deletion(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
>> index c728f8f4f25e..0628f98df394 100644
>> --- a/drivers/gpu/drm/xe/xe_eu_stall.c
>> +++ b/drivers/gpu/drm/xe/xe_eu_stall.c
>> @@ -889,7 +889,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
>>
>>  	stream->enabled = false;
>>
>> -	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
>> +	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
>>
>>  	cancel_delayed_work_sync(&stream->buf_poll_work);
>>
>> --
>> 2.43.0
>>
>
>-- 
>Matt Roper
>Graphics Software Engineer
>Linux GPU Platform Enablement
>Intel Corporation
