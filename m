Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6B78606A322
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 22:16:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JRX1+Hc/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8ABA7112567;
	Wed,  2 Dec 2026 22:16:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id DC3F5112566
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 22:16:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796249786; x=1827785786;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=pxkWVPxUl3aNbDfbrTP4xTukJeoehXt1oBft7MOW7Xo=;
 b=JRX1+Hc/gsmweJKIN5CTQerUMA4OZG2G+XU/U61ioTs3l5HY239kLGqh
 Yx1e9PBcE2qVIcFnYoYLaippjpu1Js/Bl27kGL3/wUx72eM3wntwL5YMd
 gBWPzW/2cpR8UdD7PxwD7EO/s1ieFIXvDUgWCylIRIjEe/t12TgZJcZYu
 q/cScs2UD8sltoefdAy+aH2B9Stgkxislu3EzBqvfBjbfhWWl+1KgtUSk
 9D4C1bfL6IZLGeIsV0iguyU9TDnT6DoC5mnFf8qFlVq5rIUCZ3VVL46h9
 23Yh7cLLeq5RKOUhxwuz7jPSLnG2Of6pj6Ns2PCBXr/D8kks++UoHVY0r Q==;
X-CSE-ConnectionGUID: ImeWBw3US1CyqPU5zoLafg==
X-CSE-MsgGUID: ZLeub00bS76iIDykNulfjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5127844"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5127844"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:16:24 -0800
X-CSE-ConnectionGUID: eIu8iA0CQzaBX9FKw+O90Q==
X-CSE-MsgGUID: sz0OXxWVRr2P3rQIRvIIrQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; d="scan'208";a="15386263"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 14:16:24 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:16:23 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 14:16:23 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.62) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 14:16:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=V84OZkh6rx2rCeqcTu1SqoTFR9kytQjQz14Z8nh8e8Srf/4zW3xesc2iHgWLK3bjsTZSfPuzIGXAiI4PgcT4UPoIP/pa1uBO77+38cnSgKviCRuqiOp5kdCbKOSPHbmSWfK7IvV86u1nYBbZGKwN03f5rQ+Hkc1lGqgiS5/2rVTNoO/2kB/WjnKPXSONFEqH51ZYtCbFhheT/UEHcqU63I+BuYTIP1JhrsQcMastb+T8Yfe0uHw5d2CzGHuMFGRnZvwg9JGVsFMIWKj0uWveZYSc4D1kLsUqLsgRnIQJJeZfQpAcErT4bdDl3SdhiR5zvbeHQ9gVtkLEeG8f3flaaw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cfKc1VdpvJ8t9Ga+Td0gT/TZb4SvLIlUywBjNWWVc7Y=;
 b=q9mW2/hx9eMoaN0R5LqG5bLjTquRRhtx5ECeBXWe+vKWCLwCBcl0XxvFKpFmZeyxc5S+GrxmY+2/+w4i4iuHOWPO4Znt1CoDkSNh7PWpHS+QiWEx8ETuYMUwRtM47kyotnRFxU684DOn5GwWBpkcxJf2lQtMwS83EV6rTVo5zAD4ZdIkab0Qbs0R3b17SJx2lTpBtd0fXvxqZswSPM9QT48v2Vn5Sb8fsxAaP+dK1RELpVUzTzZyHumxCcphDlnYHgo9KFTSSVFf6cIPptw4QBPeIfhzfskORbk8ALmrxXAcurpppgowBV51ifRHlO1K9TSsXNrh8MGmlvQmwB2G5g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB8182.namprd11.prod.outlook.com (2603:10b6:8:163::17)
 by PH0PR11MB7524.namprd11.prod.outlook.com (2603:10b6:510:281::18) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 22:16:07 +0000
Received: from DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e]) by DS0PR11MB8182.namprd11.prod.outlook.com
 ([fe80::7b65:81e6:c6c4:449e%6]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 22:16:00 +0000
Date: Wed, 2 Dec 2026 14:15:57 -0800
From: Matt Roper <matthew.d.roper@intel.com>
To: Stuart Summers <stuart.summers@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <rodrigo.vivi@intel.com>,
 <matthew.brost@intel.com>, <umesh.nerlige.ramappa@intel.com>,
 <gustavo.sousa@intel.com>, <daniele.ceraolospurio@intel.com>,
 <shuicheng.lin@intel.com>
Subject: Re: [PATCH 12/15] drm/xe: Add infrastructure for debug configfs
 parameters
Message-ID: <20261202221557.GM6134@mdroper-desk1>
References: <20261005220636.602826-17-stuart.summers@intel.com>
 <20261005220636.602826-29-stuart.summers@intel.com>
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261005220636.602826-29-stuart.summers@intel.com>
X-ClientProxiedBy: SJ0PR03CA0162.namprd03.prod.outlook.com
 (2603:10b6:a03:338::17) To DS0PR11MB8182.namprd11.prod.outlook.com
 (2603:10b6:8:163::17)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB8182:EE_|PH0PR11MB7524:EE_
X-MS-Office365-Filtering-Correlation-Id: f8b065ec-16e8-42cb-d4de-08df50c1d872
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|261028144727099003|5023799004|261022105027099003|10067099003|11063799006|56012099006|261021123027099003|261021121427099003|261009223027099003|261009221227099003|261021130227099003|261022115727099003|261022113327099003|261021135927099003|261102123227099003|261026140227099003|261026121527099003|261022075727099003|4143699003|22082099003|18002099003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: dloujpoUasDwCnl6gJvvFi7n6gNLGnGKlpSqmItdaMt91j3XUiAkFrI6F8aEZrJKwUEYLk2Eo754XlZiBociYRnlSbsx6FPJWzWVDHdhkFeWFW0Yp/ovEexPzQXgQaFQgIwELdoHX80ZKpVqMq2sxPTQ89+a5HcMiZNts/RX6VmE3kHJXCEjaJtyF3jYpDjmH1bWFYnyyAos7LyRsH1uiRcIf2DejYk8eURG0HssyjtUTAB8Y2gv5LR8VPW3hQf9neGB0eo1c2FoZVK6HzSBM2oiFYIZ6nSKMtG3BmYSEOddpsEU2mUwaEmajVjXlatryavgVv3HeKBfTJPREVl+9iicBJxNAoqcpwlDxFX4GL68hZEOz8WGi+NAxKJlHlGpzqTrHyT3vDWlHLeuUdpJpxpaElsbjOBAcp/6bKjLl49wV/hrR8hzhBOBEz1BzwWy5Wyo886gz+7gOlNhP+j8lQoI7VPms1paOSjoXFInz8wk8tzLB8uiB2VsjK0oo9pRAgq6oYZS+VGXwH80XW2DVKyDioty5KkfedxhxuyMJ4rIh/m84pB0nilU0FplWeFfvGt9vcCpHW3k4ZNXw7E+1fSTDgoBLWBm9g2O8lo58nzcfDM2wV52bcJ32ySKigFQmux2cH71j4rrCh74FAg42tIrPC8QrKTiHksu1G1gCu0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB8182.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(261028144727099003)(5023799004)(261022105027099003)(10067099003)(11063799006)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(261009221227099003)(261021130227099003)(261022115727099003)(261022113327099003)(261021135927099003)(261102123227099003)(261026140227099003)(261026121527099003)(261022075727099003)(4143699003)(22082099003)(18002099003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?iso-8859-1?Q?U/v0WjTVmwaqvbjWhqH2+5scFtXc1Pr5VYtpyhRpsZK7ib9YO8SHulRiz9?=
 =?iso-8859-1?Q?s0DWkOASbwxnknCuWMmsskut7lIHx976pYsi0gKGOBGxaNhPSo5jqMKDB2?=
 =?iso-8859-1?Q?n2d/cRt2NC/H1osA6M3gpuQNZRjlfdC2H+24sAzkJN0cr8HlYXAmk31s43?=
 =?iso-8859-1?Q?ruhBfV9PEwILVPS8BoYDodXVaBdeGMgaxD9BVBAhEvDk83sppAgCQoX2pp?=
 =?iso-8859-1?Q?O87LHsRaSZENJXfr2kVIGxdw45c8QmRYfVse0kt5NCIkR37yXy5ofn39qz?=
 =?iso-8859-1?Q?e3kieKee7dh4zrWjnv7UyPxXG7A78hbfR6t/We2BoDs7Gx0TMkbMkiedIy?=
 =?iso-8859-1?Q?5mGt4j3Lry3v+onS/ifPwDw8a3yzPdTwa6bJbIMsW6h7bUVZf15J+Jak1w?=
 =?iso-8859-1?Q?4+XU7WRhPcKqZhyFIrGJdDiV+1i2vYHT7L3nqyAea0seamlBNF4UKPihM/?=
 =?iso-8859-1?Q?9aQThYMEep3P0Cx5DzUJ6l9jTqC1tomB47WKayQru/19wSt6eoTCcZ8ESe?=
 =?iso-8859-1?Q?qgLTfMQC6TMgQAf9/wMjs8JituyW+IW+eIwgZJ0Cd/gxlnwUFrH8Zc5rSy?=
 =?iso-8859-1?Q?g/85bmYJTsRuNTywCHVOwTtQffrziVNIswCKg2Spz4kFp5M8+bL0ZwpRbC?=
 =?iso-8859-1?Q?RrzgVDyiDVGIudvmNEzmkvTjxr/wiQMr7A/pRPUJxONipHP+ju8U53dxqT?=
 =?iso-8859-1?Q?RP1nXupgVl971y0Mjtnji5zk2PsYmzI6ZGVWUsyIXf+nPrpb2hwZhmh7jT?=
 =?iso-8859-1?Q?GTMBhElkiV75vAktTVWJVzfFntF0ZigEwmQl8T8l4bP1Ghp9nWWLn1z9ga?=
 =?iso-8859-1?Q?Si9oFVnlOxuSC6mNL/ph5c7vHotZBiVKwo+Sz4Yh4QI+P9GZoUqMsC7ooC?=
 =?iso-8859-1?Q?G5TsOX2EMuSrKJXpNXdpt9ZtJTecteBVn/e6HnL1WiVu6xGqtT3EPGLtd1?=
 =?iso-8859-1?Q?zSpm87QtuRb7ir2Dl3YF5jwcEptxCttw+1hccmVxMPX6pwW5yYNoBR0Mc4?=
 =?iso-8859-1?Q?R00rpsmRuQF5gc/gHANYuzEe+D5vcqoYoH/VoqojVFQYd3Hn5WLJ394eh+?=
 =?iso-8859-1?Q?MtrnE5YTRqTCzxxZTkw1MZ0KNvHBNelgCIKBWro0TrNBXOq4NwK1jd2oXI?=
 =?iso-8859-1?Q?ffNrfMZrWsYJtyzpO/biB/Be2BokJ67ZlIAn300I1hJxkYv8XhORsc1Dcr?=
 =?iso-8859-1?Q?ROzz1isDRJL/xstGiwqT0k8lBpdDHk8eE1vjDTgk+1h1RK9xp/eGPC8j9Y?=
 =?iso-8859-1?Q?6J6gRuwRwljMFPf4FXoU1GoFYRy89cqnCnnXhK9kjWDX/d0+zz03EbhcSI?=
 =?iso-8859-1?Q?izZoFz/CXSi+sDMREQYer+K0xqjQl6Jrn4ya8JcPcCAoUZ+nLrKSWzNIYH?=
 =?iso-8859-1?Q?zJAtISYfYDFvUFqB3HfEX8RqxI2JPvqCUq82A8gyVXQ0rgyeXYTl0qx//Q?=
 =?iso-8859-1?Q?rZ3CxDO5ZJkNdb30wVSMIrJkAkt/LkpwlBVHjifVhoMl8dUTztSaZDncCr?=
 =?iso-8859-1?Q?bgSGl+z3KZxGIp/6OVs0N+/9n8V22nPsQ+IAe9VHGukw17mOdhWdfW9+XH?=
 =?iso-8859-1?Q?NqLCs+pk92D5C5G5Gc2gw6KnrUrNFVN8q5NF99lsM2SuSwIaHNgqZDJw4k?=
 =?iso-8859-1?Q?mSqDxoJG5wHl6ugtOO3De1kBRh49DApEADAbaz4IbhnoMa24DlUGCnkglo?=
 =?iso-8859-1?Q?Hd0jsoFeUQM61wyjO9F52WBCYIaOrwqQ6JrtrMmHe9BV2A8NHNkj6/azSf?=
 =?iso-8859-1?Q?MMSs6ctMMXTRev4HxK9eBGp4N1m66lPKbOR7TvhYZxt94onTQqczCu25Zr?=
 =?iso-8859-1?Q?ZhKp+/xLhoI5PpmtwLE+SqISqXE0mAU=3D?=
X-Exchange-RoutingPolicyChecked: koAqPbExw9Lh9t1fpJaKf2kaE27OLQZ90kor0qlv4VpnlnfYyQ6OvqIw9fk+iEMMYUasor32WwP8k4WL7IN90IyChT4DrXaIykaRuCFUJN1gbAD8bInMvnw2STDXG0U3pwHo2SeFWWM6NuhgYi66s0i375cf4ILBdqN7Mw/Jr4hsZ+aNRn25j3VHnmHVIbjnvLbC6MwzBeP/H3kLp5os9g7BmgeC4wF90JX36+KPt0Gv8uQnkNKcvDHX5jIoPRDXCECGpMbKM4hByjgeppFvCDaVPhf92IfHd4K2+PKjaUfJsF5z27eYX12v4DS2WMLxJ3NKskCe9oK02JNvujkbjw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f8b065ec-16e8-42cb-d4de-08df50c1d872
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB8182.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 22:16:00.3887 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: flkCRphfK/Wa+7TfmBVKne607FcPJmw5qQVAWaeFHMkABmC1abimlRx4wgeDgJteNJaAzeswtYuGQu/mdD1xQASZ+j7X5n2b1JnUqtDCP2o=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB7524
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

On Mon, Oct 05, 2026 at 10:06:48PM +0000, Stuart Summers wrote:
> Borrow the X-macro pattern from i915_debugfs_params.c and adapt it to
> the Xe debug configfs interface, so future debug-only configfs entries
> can be added with a single line.
> 
> Add a new header xe_configfs_debug_params.h that defines:
> 
>   XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(param)
> 
> invoked as
> 'param(type, name, default, validator, visibility, getter, fallback)'
> for each debug configfs parameter. The matching backing struct, default
> initializer fragment, configfs_attribute objects, show/store handlers,
> entries in xe_configfs_debug_attrs[] and the xe_configfs_get_<name>()
> accessor are all generated from this single list.
> 
> Supported type tokens are int, bool, u8, u16, u32 and u64. Sized
> unsigned types are used directly rather than mirroring i915's
> int/unsigned int (which exists there only because those debugfs
> entries shadow module_param values, and module_param itself does not
> support sized types).
> 
> The validator slot is a function-like macro that takes the parsed
> typed value and returns 0 or a negative errno. XE_PARAM_VALIDATE_NONE
> is provided for parameters whose full type range is acceptable.
> Function-like macros (rather than function pointers) let the compiler
> fold trivial validators away entirely.
> 
> The visibility slot is a function-like macro that takes a config_item
> and returns whether the attribute should be visible.
> 
> The getter and fallback slots drive the generated
> xe_configfs_get_<name>(pdev) accessor: getter(dev, name) computes the
> return value from a found device group, while fallback is returned
> when no device group matches. Most parameters just read the stored
> value and repeat their default as the fallback (XE_PARAM_GETTER_READ);
> a parameter can override either slot when its accessor needs different
> behavior.
> 
> The auto-generated handlers, configfs_attribute objects and getters
> live in a new xe_configfs_debug_params.c so they do not crowd the
> hand-written entries in xe_configfs_debug.c. The attribute objects are
> non-static (declared 'extern' in the header) so xe_configfs_debug.c can
> splice them into xe_configfs_debug_attrs[] and reference them from
> is_visible().
> 
> The parameter list is intentionally empty in this patch; converting
> existing entries (or adding new ones) is left to follow-up changes so
> this infrastructure can be reviewed in isolation.
> 
> Note that the expectation is a user will only set these debug
> parameters when CONFIG_DRM_XE_DEBUG is set; the entire facility lives
> behind that Kconfig.
> 
> Signed-off-by: Stuart Summers <stuart.summers@intel.com>
> Assisted-by: LLM
> ---
>  drivers/gpu/drm/xe/Makefile                   |   2 +-
>  drivers/gpu/drm/xe/xe_configfs_debug_params.c | 151 +++++++++++++++
>  drivers/gpu/drm/xe/xe_configfs_debug_params.h | 174 ++++++++++++++++++
>  3 files changed, 326 insertions(+), 1 deletion(-)
>  create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug_params.c
>  create mode 100644 drivers/gpu/drm/xe/xe_configfs_debug_params.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 23accd9e6503..c8280a05aff0 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -168,7 +168,7 @@ xe-$(CONFIG_HWMON) += xe_hwmon.o
>  xe-$(CONFIG_PERF_EVENTS) += xe_pmu.o
>  xe-$(CONFIG_CONFIGFS_FS) += xe_configfs.o
>  ifeq ($(CONFIG_CONFIGFS_FS),y)
> -xe-$(CONFIG_DRM_XE_DEBUG) += xe_configfs_debug.o
> +xe-$(CONFIG_DRM_XE_DEBUG) += xe_configfs_debug.o xe_configfs_debug_params.o
>  endif
>  
>  # graphics virtualization (SR-IOV) support
> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug_params.c b/drivers/gpu/drm/xe/xe_configfs_debug_params.c
> new file mode 100644
> index 000000000000..c28d2e4693f8
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug_params.c
> @@ -0,0 +1,151 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +/*
> + * Auto-generated debug configfs parameters.
> + *
> + * This file expands XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH() (defined in
> + * xe_configfs_debug_params.h) to define the show/store handlers and
> + * configfs_attribute objects for every parameter in the list.
> + *
> + * Per-type ops generators are provided for the simple scalar types
> + * supported by &struct xe_configfs_debug_params: int, bool, u8, u16,
> + * u32, u64. The integer template is parameterised on the kstrto helper
> + * and the printf format string; bool gets its own template because
> + * kstrtobool() has a different signature.
> + *
> + * Each store handler invokes the per-parameter validator (a
> + * function-like macro from the X-macro list), allowing range or
> + * sentinel checks to be expressed declaratively next to the parameter
> + * definition.
> + *
> + * Generated configfs_attribute objects are non-static so that
> + * xe_configfs_debug.c can reference them by symbol (xe_configfs_attr_<name>)
> + * when assembling its xe_configfs_debug_attrs[] array and its is_visible()
> + * callback.
> + *
> + * This file also generates the xe_configfs_get_<name>() accessors used
> + * by the rest of the driver to read a parameter's effective value; see
> + * the DOC section below.
> + */
> +
> +#include <linux/cleanup.h>
> +#include <linux/configfs.h>
> +#include <linux/kernel.h>
> +#include <linux/pci.h>
> +#include <linux/string.h>
> +#include <linux/sysfs.h>
> +
> +#include "xe_configfs_debug_params.h"
> +#include "xe_configfs.h"
> +
> +#define _XE_PARAM_DEFINE_OPS_NUMERIC(_T, _name, _kstrto, _fmt, _validator) \
> +static ssize_t _name##_show(struct config_item *item, char *page) \
> +{ \
> +	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item); \
> +	XE_PARAM_TYPE_##_T val; \
> +	scoped_guard(mutex, &dev->lock) \
> +		val = dev->config.debug.params._name; \
> +	return sprintf(page, _fmt "\n", val); \
> +} \
> +static ssize_t _name##_store(struct config_item *item, const char *page, size_t len) \
> +{ \
> +	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item); \
> +	XE_PARAM_TYPE_##_T val; \
> +	int ret = _kstrto(page, 0, &val); \
> +	if (ret) \
> +		return ret; \
> +	ret = _validator(val); \
> +	if (ret) \
> +		return ret; \
> +	guard(mutex)(&dev->lock); \
> +	if (xe_configfs_is_bound(dev)) \
> +		return -EBUSY; \
> +	dev->config.debug.params._name = val; \
> +	return len; \
> +}
> +
> +#define _XE_PARAM_DEFINE_OPS_int(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(int, _name, kstrtoint, "%d", _validator)
> +#define _XE_PARAM_DEFINE_OPS_u8(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(u8,  _name, kstrtou8,  "%u", _validator)
> +#define _XE_PARAM_DEFINE_OPS_u16(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(u16, _name, kstrtou16, "%u", _validator)
> +#define _XE_PARAM_DEFINE_OPS_u32(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(u32, _name, kstrtou32, "%u", _validator)
> +#define _XE_PARAM_DEFINE_OPS_u64(_name, _validator) \
> +	_XE_PARAM_DEFINE_OPS_NUMERIC(u64, _name, kstrtou64, "%llu", _validator)
> +#define _XE_PARAM_DEFINE_OPS_bool(_name, _validator) \
> +static ssize_t _name##_show(struct config_item *item, char *page) \
> +{ \
> +	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item); \
> +	bool val; \
> +	scoped_guard(mutex, &dev->lock) \
> +		val = dev->config.debug.params._name; \
> +	return sprintf(page, "%d\n", val); \
> +} \
> +static ssize_t _name##_store(struct config_item *item, const char *page, size_t len) \
> +{ \
> +	struct xe_config_group_device *dev = xe_configfs_subgroup_to_group_device(item); \
> +	bool val; \
> +	int ret = kstrtobool(page, &val); \
> +	if (ret) \
> +		return ret; \
> +	ret = _validator(val); \
> +	if (ret) \
> +		return ret; \
> +	guard(mutex)(&dev->lock); \
> +	if (xe_configfs_is_bound(dev)) \
> +		return -EBUSY; \
> +	dev->config.debug.params._name = val; \
> +	return len; \
> +}
> +
> +#define _XE_PARAM_DEFINE_OPS(_T, _name, _def, _validator, _vis, _get, _fallback) \
> +	_XE_PARAM_DEFINE_OPS_##_T(_name, _validator)
> +XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DEFINE_OPS)
> +
> +/*
> + * Define the configfs_attribute objects. These are non-static so they
> + * can be referenced from xe_configfs_debug.c.
> + */
> +#define _XE_PARAM_DEFINE_ATTR(_T, _name, _def, _val, _vis, _get, _fallback) \
> +struct configfs_attribute xe_configfs_attr_##_name = {                              \
> +	.ca_name	= __stringify(_name),                           \
> +	.ca_owner	= THIS_MODULE,                                  \
> +	.ca_mode	= 0644,                                         \
> +	.show		= _name##_show,                                 \
> +	.store		= _name##_store,                                \
> +};
> +
> +XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DEFINE_ATTR)
> +
> +/**
> + * DOC: Debug configfs parameter getters
> + *
> + * xe_configfs_get_<name>() accessors for every parameter declared via
> + * XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH() are generated below from that
> + * same list. Each looks up the &xe_config_group_device matching @pdev,
> + * applies the parameter's "getter" macro to compute the return value,
> + * and drops the reference before returning. If no matching device
> + * group exists, the parameter's "fallback" value is returned instead.
> + *
> + * The CONFIG_DRM_XE_DEBUG=n stub for each of these accessors is
> + * generated separately, in xe_configfs_debug.h.
> + */
> +#define _XE_PARAM_DEFINE_GETTER(_T, _name, _def, _val, _vis, _get, _fallback) \
> +XE_PARAM_TYPE_##_T xe_configfs_get_##_name(struct pci_dev *pdev) \
> +{ \

The tradeoff of using macros to generate functions is that it makes the
functions harder to find manually.  For the show/store functions that
are only really used by the filesystem code that's fine because nobody
tries to call those functions directly and there's no reason for a
developer to ever go looking for them (or even know their exact name).
But the xe_configfs_get_foo() functions are a bit different since
they're an exposed interface intended to be called by developers
throughout the rest of the driver codebase.  As such, developers will
often try to use things like cscope integration to jump to the function
definitions, and that doesn't work with macro-generated functions.  Even
grepping for the names won't turn up anything except the callsites,
leaving people unfamiliar with this code generation scratching their
heads.

I know during i915 development lots of people (including me) got
frustrated by the uC state-checker functions
(intel_uc_{support,wants,uses}_*) because it was hard to figure out
where these functions were coming from with standard tools.  I worry
that this part of the patch will cause similar frustration in the long
run.

So personally I'd prefer that we keep regular C function definitions for
these "interface for the rest of the driver" functions.  I think it's
fine/good to use macros to generate the code inside the function body,
but in this case not the functions themselves.  In some cases these
functions also already have human-written kerneldoc descriptions today
which would be good to keep (and possibly extend to the other ones that
don't have it yet) since it's important to understand what the value
truly means/implies when other code fetches it.


Matt

> +	struct xe_config_group_device *dev = xe_configfs_find_group_device(pdev); \
> +	XE_PARAM_TYPE_##_T ret; \
> +	if (!dev) \
> +		return (_fallback); \
> +	scoped_guard(mutex, &dev->lock) \
> +		ret = _get(dev, _name); \
> +	config_group_put(&dev->group); \
> +	return ret; \
> +}
> +XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DEFINE_GETTER)
> +#undef _XE_PARAM_DEFINE_GETTER
> diff --git a/drivers/gpu/drm/xe/xe_configfs_debug_params.h b/drivers/gpu/drm/xe/xe_configfs_debug_params.h
> new file mode 100644
> index 000000000000..3ed7ed22961f
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_configfs_debug_params.h
> @@ -0,0 +1,174 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_CONFIGFS_DEBUG_PARAMS_H_
> +#define _XE_CONFIGFS_DEBUG_PARAMS_H_
> +
> +#include <linux/configfs.h>
> +#include <linux/errno.h>
> +#include <linux/types.h>
> +
> +struct pci_dev;
> +
> +/*
> + * Internal type/format aliases resolved by XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH().
> + *
> + * Each parameter declares its type using one of these tokens; the helper
> + * macros below and in xe_configfs_debug_params.c resolve the token to the
> + * underlying C type, printf format, and kstrto helper.
> + *
> + * Supported type tokens: int, bool, u8, u16, u32, u64. Add new types by
> + * defining matching XE_PARAM_TYPE_<token> and XE_PARAM_FMT_<token> here,
> + * plus an ops generator in xe_configfs_debug_params.c.
> + */
> +#define XE_PARAM_TYPE_int		int
> +#define XE_PARAM_TYPE_bool		bool
> +#define XE_PARAM_TYPE_u8		u8
> +#define XE_PARAM_TYPE_u16		u16
> +#define XE_PARAM_TYPE_u32		u32
> +#define XE_PARAM_TYPE_u64		u64
> +
> +#define XE_PARAM_FMT_int		"%d"
> +#define XE_PARAM_FMT_bool		"%d"
> +#define XE_PARAM_FMT_u8			"%u"
> +#define XE_PARAM_FMT_u16		"%u"
> +#define XE_PARAM_FMT_u32		"%u"
> +#define XE_PARAM_FMT_u64		"%llu"
> +
> +/*
> + * Per-parameter validators
> + *
> + * A validator is a function-like macro that takes the (already-parsed)
> + * typed value and expands to an int expression: 0 if the value is
> + * acceptable, a negative errno (typically -EINVAL) otherwise.
> + *
> + * XE_PARAM_VALIDATE_NONE is the no-op validator for parameters whose
> + * full type range is acceptable.
> + */
> +#define XE_PARAM_VALIDATE_NONE(_v)		(0)
> +
> +/*
> + * Per-parameter getter helpers.
> + *
> + * "getter" is a function-like macro invoked as ``getter(dev, name)``,
> + * where @dev is a non-NULL, already-looked-up &xe_config_group_device;
> + * it expands to the value xe_configfs_get_<name>() should return.
> + * XE_PARAM_GETTER_READ is the default for parameters with no special
> + * behavior: read the value straight out of the stored params struct.
> + *
> + * "fallback" is the value xe_configfs_get_<name>() returns when no
> + * device group is found for the given PCI device, and unconditionally
> + * when CONFIG_DRM_XE_DEBUG is disabled (the generated accessor is then
> + * a static inline stub in xe_configfs_debug.h, with no device group to
> + * look up at all). Because it must be evaluable in both of those
> + * contexts, it must never reference @dev or &xe_config_group_device.
> + * It is usually just the parameter's default value; override it when
> + * the "nothing configured" value differs from the initial stored
> + * value, as with guc_log_level falling back to the guc_log_level
> + * module parameter.
> + */
> +#define XE_PARAM_GETTER_READ(_dev, _name)	((_dev)->config.debug.params._name)
> +
> +/**
> + * XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH - iterate over debug configfs params
> + * @param: function-like macro called as
> + *	   ``param(type, name, default, validator, visibility, getter, fallback)``
> + *
> + *   type:      parameter type token, one of {int, bool, u8, u16, u32, u64}
> + *   name:      parameter name; appears as a configfs file at
> + *              /sys/kernel/config/xe/<bdf>/debug/<name>
> + *   default:   initial/default value of the parameter
> + *   validator: function-like macro ``v -> int`` returning 0 or a negative
> + *              errno; use XE_PARAM_VALIDATE_NONE when no extra constraints
> + *              apply beyond the underlying type's range
> + *   visibility: function-like macro ``item -> bool`` returning true when
> + *              the attribute should be visible; evaluated in
> + *              xe_configfs_debug.c where the platform descriptor is
> + *              accessible; use XE_PARAM_VISIBLE_ALWAYS for unconditional
> + *              visibility
> + *   getter:    function-like macro ``(dev, name) -> value``; use
> + *              XE_PARAM_GETTER_READ unless the accessor needs bespoke
> + *              behavior
> + *   fallback:  value returned when there is no configfs override to
> + *              consult; usually just repeat the default
> + *
> + * To add a new debug-only configfs parameter, append a single line to
> + * this list. The infrastructure auto-generates the struct member,
> + * default initialization, configfs attribute (show/store), inclusion in
> + * the debug attrs[] array, the xe_configfs_get_<name>() accessor (both
> + * its CONFIG_DRM_XE_DEBUG=y implementation and its =n stub), and the
> + * diagnostic dump in dump_custom_dev_config().
> + *
> + * Generated configfs files use the default permissions provided by the
> + * configfs core (read-write); a system administrator can restrict them
> + * at runtime if needed.
> + */
> +#define XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(param) \
> +	/* No parameters yet - add entries above this line. */
> +
> +/* Generate the struct that backs all debug params in xe_config_device. */
> +#define _XE_PARAM_MEMBER(_T, _name, _def, _val, _vis, _get, _fallback) XE_PARAM_TYPE_##_T _name;
> +struct xe_configfs_debug_params {
> +	XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_MEMBER)
> +};
> +
> +#undef _XE_PARAM_MEMBER
> +
> +/*
> + * Designated-initializer fragment for &xe_configfs_device_defaults. Use as:
> + *
> + *	.debug.params = {
> + *		XE_CONFIGFS_DEBUG_PARAMS_DEFAULTS
> + *	},
> + */
> +#define _XE_PARAM_DEFAULT_INIT(_T, _name, _def, _val, _vis, _get, _fallback)	._name = (_def),
> +#define XE_CONFIGFS_DEBUG_PARAMS_DEFAULTS \
> +	XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DEFAULT_INIT)
> +
> +/*
> + * Forward declarations of the per-parameter configfs_attribute objects.
> + *
> + * The objects themselves are defined in xe_configfs_debug_params.c (as
> + * non-static so they can be referenced from xe_configfs_debug.c's
> + * xe_configfs_debug_attrs[] array and is_visible() callback). They live
> + * in the same translation unit as the X-macro-generated show/store
> + * handlers; consumers should reference them via xe_configfs_attr_<name>.
> + */
> +#define _XE_PARAM_DECLARE_ATTR(_T, _name, _def, _val, _vis, _get, _fallback) \
> +	extern struct configfs_attribute xe_configfs_attr_##_name;
> +XE_CONFIGFS_DEBUG_PARAMS_FOR_EACH(_XE_PARAM_DECLARE_ATTR)
> +#undef _XE_PARAM_DECLARE_ATTR
> +
> +/*
> + * Helper used by xe_configfs_debug.c to splice the auto-generated
> + * attribute pointers into its xe_configfs_debug_attrs[] array.
> + */
> +#define XE_PARAM_ATTR_PTR(_T, _name, _def, _val, _vis, _get, _fallback) \
> +	&xe_configfs_attr_##_name,
> +
> +/*
> + * Declarations of the per-parameter xe_configfs_get_<name>() accessors.
> + *
> + * The CONFIG_DRM_XE_DEBUG=y implementations are generated alongside the
> + * show/store handlers in xe_configfs_debug_params.c; see the DOC section
> + * there for what they do. xe_configfs_debug.h uses this macro to declare
> + * the matching prototypes for its callers.
> + */
> +#define XE_PARAM_DECLARE_GETTER(_T, _name, _def, _val, _vis, _get, _fallback) \
> +	XE_PARAM_TYPE_##_T xe_configfs_get_##_name(struct pci_dev *pdev);
> +
> +/*
> + * CONFIG_DRM_XE_DEBUG=n stub for xe_configfs_get_<name>(). There is no
> + * configfs facility to consult in this configuration, so the accessor
> + * unconditionally returns its "fallback" value. Used by
> + * xe_configfs_debug.h.
> + */
> +#define XE_PARAM_DECLARE_GETTER_STUB(_T, _name, _def, _val, _vis, _get, _fallback) \
> +static inline XE_PARAM_TYPE_##_T xe_configfs_get_##_name(struct pci_dev *pdev) \
> +{ \
> +	return _fallback; \
> +}
> +
> +#endif /* _XE_CONFIGFS_DEBUG_PARAMS_H_ */
> -- 
> 2.43.0
> 

-- 
Matt Roper
Graphics Software Engineer
Linux GPU Platform Enablement
Intel Corporation
