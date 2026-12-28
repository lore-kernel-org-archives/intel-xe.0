Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB3DB606A31F
	for <intel-xe@archiver.kernel.org>; Mon, 28 Dec 2026 16:05:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n7sihNW3
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B32610E730;
	Mon, 28 Dec 2026 16:05:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B761210EF89
 for <intel-xe@lists.freedesktop.org>; Mon, 28 Dec 2026 16:05:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798473932; x=1830009932;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=CVBip6O35a8YIyIt36xBKi1ccA7D3PcbZH/NpTO1L/w=;
 b=n7sihNW3eAHqkFatqWMYcHHi22aB6WT29iEdlaTRBlo5UX+zFvWHaiWM
 cYYA+dx3rrocVa4xrYhwR6rUtuV4hpWGWFEeNp8edAtB4vb/p6D13Is/J
 hcpZbZnlIYA+ZwHOXQ+90+OhbkNS70Q91CaZc2q3ueZCtfF4tR7zEfgr9
 mrXbJgMXQek5dR+TsidC1ignkGh7bxHNXEGgnAK+CEkw39SZZYkVL6SfM
 02810bL4yrbKBUGzapaaWwhgu2beUCL12A7sbo9wkZBcL1SAtMgdyfjl6
 80tESKH819T6U9CIkik+Q+JPXTDp+TK7GKY7onLpUHQ2mYOZkgqqZXliv w==;
X-CSE-ConnectionGUID: FR44AvWgTkeK1Q5eJ9asjg==
X-CSE-MsgGUID: 9aYj87WMSy2ucHqE32XLdw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7372146"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7372146"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:05:31 -0800
X-CSE-ConnectionGUID: JjNXcLcnT8i5nLgccJ26xw==
X-CSE-MsgGUID: jzSEeZKwTQyySOItJjTsKw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; d="scan'208";a="18083808"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 08:05:31 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:05:30 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 08:05:30 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.49) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 08:05:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=riY6rT3uMMJas8ELNn+NG45zfJ+2pZmx+mo4CblONUkPE3tQPIHuJuhZfdkroICP0SKcTM250GA3QSn9OW9nBH7J3kc8gs+5w3wkqtRqMad/4OU6tI/vpT0Js87MJwaJnDsPMb8etxFWfKs5jycMBklb/oTzH9ecqz4F26EcNDRB4Yt087vcCwJz3X7RPCjCTynbkc5xFamWNZ/gBJuWLdzNOQcQUunBzpFd1AvDa+nXtAFdroK4igukyL9iBm65oDB376lU+AXcaRRfei1OqKFdw0u4vAjOmLL3tACUVH0jiAtotFHZrVezkw7oIv7s8RdGK2r6xxPyEGf6sB1Wqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CVBip6O35a8YIyIt36xBKi1ccA7D3PcbZH/NpTO1L/w=;
 b=xZ3eRt6fJCKygpFE/EmKaWzrdRZgFtM2SXVSoy3GiGOBajHNAs0OAt16gW2ammCJfWCVWaXSfMWgBftS632XHFzJ0mRMbpWh4yTXeZ9WCF5D4ZC/TsM7/xHYLDMv422MG6nlzGZ6/IskeUYkR+/sVcozz6GpQeZjTLDZ25Ob5G0Fy7E3qiB1NwMQtxWrZlkce+fyfhRYPMd6JMvOo6DSaVyxBBOMVE/XfaThm+9BGYSWglmd4mqp1qELkbQtY/LS9IX778tmf9nRfTEEMPYzVjEFMJHZw1JDgdA9ratPb7oPNYTBiiUqYMGXqNDf/dcGM4OGDqceq5D6mhsfjSiy/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by MW4PR11MB7161.namprd11.prod.outlook.com (2603:10b6:303:212::9)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Mon, 28 Dec
 2026 16:05:28 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0755.013; Mon, 28 Dec 2026
 16:05:28 +0000
Date: Mon, 28 Dec 2026 17:05:24 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Lukasz Laguna <lukasz.laguna@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <tejas.upadhyay@intel.com>
Subject: Re: [PATCH v5 03/13] drm/xe/vf: Document that page offlining
 configfs is ignored
Message-ID: <20261228160524.ozolzbh7nd6r2mkj@intel.com>
References: <20261222175933.888879-1-lukasz.laguna@intel.com>
 <20261222175933.888879-4-lukasz.laguna@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261222175933.888879-4-lukasz.laguna@intel.com>
X-ClientProxiedBy: DU2PR04CA0269.eurprd04.prod.outlook.com
 (2603:10a6:10:28e::34) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|MW4PR11MB7161:EE_
X-MS-Office365-Filtering-Correlation-Id: 822c024c-1d91-4168-8ece-08df64fc63fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|261223233116899003|23010399003|376014|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|261026121527099003|261102123227099003|261021123027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: +9McYY6+594Pe4IbHo8oQw2uvm+mpi7IDk7A1BmUK9uwN63OsTp8K4beu2TayT6z3hHr/yU4rT1CIIIPclzzFeprovsJd1r7OvwqWmHPVXt+DSYRWDXwcZJe5Y9McedX6tPKQAH91fCIBtcnkLu96f9U4ikFa8oS25luQl5cuVmy7F0q2AtIVKBXRpElFKpnJDdSYFY0A9HGYOGJRhs5of8umZ9E2jMDW80lxYkGHakFEh+2Z4jyzsQBMQSJ60THEfaughmwNiFp04/rpWDz/vPW+axdDEUIvhIlOHUszpSzODiN1tXmT1YmsI5BuxwtLBpWnjuxigr57Fjf5EOLx0DzbY/x8QGyVa9IHs23I3X5JV25v2fiKWOWmTMfx0rGUUisfC7ARkMcLTG75QpNIpCi/RNpNzQia6vrtBcBA0prb5cWfUKPNFsVZElIECrosESAcRT2av05af0RQ5PDr6Ro1jeRKgmvt5V4CbgX2WLMEzW4OdTHr1WB54dL8tNXbBHE1eWilB6icTgijj4QDsGq2JsheVxu2H3H09lmOtNb2zutrz8F1vYt8SQqiFB57v4jWuw4S9zxF/Zcs15z+1lgdOKG+q9wJ9p3anWZnGl++jOwTa34AY2A/nSa0/6C1xebKwEm7IHlR5qhjlWEme0QOzuJk9O/JsUgvFz4eCs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(261223233116899003)(23010399003)(376014)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261026121527099003)(261102123227099003)(261021123027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MEowSmdIa3RQM2NSUnVZaVhJWk9tOTlIMzNjY0ZXZDZCbDBkMGp4bnozbDhL?=
 =?utf-8?B?Rk9kMU5yUVU3QWovQUI1NHJEWk10YmtlMGlLai91aDhkR3BBK0lvMGNaeCtu?=
 =?utf-8?B?cUQ2QTl5aS8zTkROMFluV2Y4eGRBMkZ5cnltY1plS3FtUTF6c3V3MlV6VVNx?=
 =?utf-8?B?MElZb0JKZnIyZVJBb1FOdkpVdnROZmc0enhlM3Vlams4REs3VFRDUzA4QUpO?=
 =?utf-8?B?T053SlE5MkllTHIxVnZySlIzbHlyYlBJVSs2KzFqT3VMK3pXVVZQdU5pbVdQ?=
 =?utf-8?B?eGdnR1JNUEYyVW9vbEorTjIvRFdtN3RoYTlEcVlqdGtkL21pTmdQd3Q5VjVs?=
 =?utf-8?B?TUcrdXNtY3c4U3YxaVBEbzk0YVpyOFJ0WjlKZG5zT3dteC9DNTJiSnNsdEVP?=
 =?utf-8?B?VUVaVmJod0Zuem80YklPL2krci85QzE2ajBrUHJadFhuR3MrandXZEk5NnBh?=
 =?utf-8?B?c0FDaERVM3pRQlBzWTNkZjNOcDhZUmx5bS9KL0FrVXF2RTQ1Qkl1b3pWT2h6?=
 =?utf-8?B?SFZlR1BpQ25HSU82cDlWR05OVkV1VzR3WWZYSEo1VlpkbmxKeE9RYjNGK1ZY?=
 =?utf-8?B?WjFpZWZ1V3E4cElCSWlPSDE4Y1JCZTF6TERqaG1VTk5YUDRUSlpWdjFxRW9O?=
 =?utf-8?B?eVhadE9TNWdzbVRnV2NKL1c5UllDdEY0WG5qTzJubUw5K2hJQWFwNkZHQ0xK?=
 =?utf-8?B?ZlU5VzBINlpWT29DWUo4bEM1YWVPZFBja0dyY3RUOUs5QVZVNDJMRVd2ZVFI?=
 =?utf-8?B?WTZLd0g4Q0p2OG5yQUtlaGFUV1BmRmlhUXhiS3BQWlVsMTNyeGcrN0piVTZs?=
 =?utf-8?B?MmJhRXJ5NFR3NUVrZysyTG5tMThKYTVTdmloNlFGRCtrYWtLQ3ZLWVRseUI3?=
 =?utf-8?B?cHV4VVdVOUM3TTRxcU1pdDBJbHc1K2RBZmE4NWRNUkpJMVNRYlFSdWZhUTdP?=
 =?utf-8?B?SXR0a3dsSWJTdGFRbG5TSGo2WmZyV2F0ZGJibHBZQnhTRy9saTg5RXVRalZJ?=
 =?utf-8?B?NFNzei90ZzVnZWZQMVphWFRZTUlGMTduQW15TGJrcjBZcENCYWEzUUtiN2xr?=
 =?utf-8?B?eDJhZngzNy9qLzBHcXovRXVoQWVUOWNjT0J2VGlMaTQyaWl5Rk9EU3h0ZGNX?=
 =?utf-8?B?ZFRyNG5jd2lyRVVtamR1Ym9hRmpnRkU5WnMrcjdmdGZZTjdudFZNQWsrRGdK?=
 =?utf-8?B?aUV0MWpldE1GOHRFZmZucE40RTIwQ3lIdHJQQjBMTHFhWFhYRlpXMjVxVzZV?=
 =?utf-8?B?MlRTOVN0MG5ta0FQZGtDYUtlV2N5Qm1BNXVJY0ZsYmRKb1I0OGpFeFk5anR3?=
 =?utf-8?B?SVBHM20vWHlCd3lZaFRiL3pyNGIxSW04SWVsY09FN3hMQ2tObnM1eW1MUkha?=
 =?utf-8?B?KzY2aExiUW9palpkMG8wdnc5WUd4cGc5RXExWVp3Szc2R0FKWEZhc3RlV05Y?=
 =?utf-8?B?bzJ6RUo4S240YVdnbFR4UjNmRkFPSGtQV1JKTVhoWmlGeEJWWkxqNElsczVr?=
 =?utf-8?B?YXc1YXBISFBCakdURWJyRmVaWm1OU3hvdXY5N0RJWGdaVzdNKzhhYkh2VUtm?=
 =?utf-8?B?SXhYU1FscEZJMUtudVlnbXlmaFExYktUVVNSNGhocExJOFN1Zk9Zemx4MUQw?=
 =?utf-8?B?bWQxSTFmbU8wbDFnZnVwS0dnaFQvV21lQkxZQjY5SUdINWVwdFVJZ0J5RzRj?=
 =?utf-8?B?QVZEV2l1SXdmTDIyWFpWYVNyMG1qZzVWSHZDRWdQV1NjUVdKK1dnMTU0UElv?=
 =?utf-8?B?UmJBMzZKY1ZlQmJiZDNiWEQwU3FCRjl0UXlVcy8yVGVXblpZZkdVOG9BR0lx?=
 =?utf-8?B?VjFJc3NXanlHU2ZVYUJnMWtqVS9qNmRNMExsdUUzcyt5K3JqSVoxVGJFRDFv?=
 =?utf-8?B?d3hqYjVKYjZiTnptK3JGdlUyZUtGRFZialcwUHhtbGQxZTE5UG5BaHBpUGtM?=
 =?utf-8?B?M1ZhT1BxRURHektxQ2xTclFRRFVEaFdRdFMxOWt1WXhtS2FhOU1yMnpsNGJK?=
 =?utf-8?B?L1k3VXQvSFNOVDhnZ1NTYzVGSW9XdUxMZklhbDAvbVp0OXRIYnBDdkxKNE82?=
 =?utf-8?B?U1dIcjJBMHdxRE9aSWNWMXFzTnNSOEZ5Q0UrK2JRdWhDdFAySklZUHpNMVNt?=
 =?utf-8?B?MXBRRE91SVF2bFVsMmNoTXZZUDByOXdIZXdKM1hyMWN6aFJDWlA5V3F0R1c2?=
 =?utf-8?B?bEtZV0ZTeStwQzRrN0NYMDQxOGR4V2ovOFJ2R1hENHNFdW5xNHNwVkVBY3l4?=
 =?utf-8?B?NERJb2lFK25aRVhvSzgvZHhHUUN6bmNnakp2L0d6eHo2MGYwWGc2bnY3WWk0?=
 =?utf-8?B?MFVUbEY1a1U3OWFZNGZWV1ZKZUNnV1NPKzV6TWltaUhndkhaV0tiUEZqNHp0?=
 =?utf-8?Q?v5ltn0pKokgZRBNI=3D?=
X-Exchange-RoutingPolicyChecked: LoZVMlvMT1UuJx5P7GwxjUnqMJg/gEWuFB27iAbaBqaZZk68R/AhYDKZ1uHJpEiF2iLuaqtUn6SsINOPcoMApqhixpVGWu2UjAwb2NTvWRGGVE702yWdmXKfQG93gpdeq4wMIG6oWi7yOOCNoRwlvu6ih/U4AYM/6xi56OgDJfBSD099GUjnAh3L56V+fM8jPuTC9UAyEF0j7JLQBWF9JJXszqSj/XxIatScjgYRjwbOfzzK66V7GIezTzg6PlhOqh2APTR4JZQB/tGjpV90zDahI8Kv1xUjtj0L9uCxVzgPH02UtYPT6v9gbrtX1FagP5Bnjwz85jNtZE3bm3lNPw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 822c024c-1d91-4168-8ece-08df64fc63fa
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 28 Dec 2026 16:05:28.4432 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /iguoHeNfTKh9AYzWneVBv8hGNiGSLvNEaKrQmPfBsUI6z+uvSPq+u0jkKkLZi7Yn/avoAnvtgTCBu9zGPhLCtzGMNy899lcMTiGawIkdpM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW4PR11MB7161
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

Lukasz Laguna <lukasz.laguna@intel.com> wrote on wto [2026-gru-22 18:59:20 +0100]:
> On VFs, page offlining is controlled by the PF, which tracks the bad
> pages and reports them to the VF. The enable_vram_page_offline and
> bad_page_decay_secs configfs attributes are ignored there, but configfs
> can't reliably hide them for VFs, as a VF assigned to a VM can't be
> identified before probe.
> 
> Document that these attributes are ignored on VFs. Resolve the page
> offlining policy in a single helper at the beginning of RAS init, so
> it no longer depends on the has_sysctrl early return, and log there
> that the configfs policy is ignored on VFs. Don't read the bad page
> decay interval from configfs on VFs either, so the VRAM manager never
> arms the local decay worker there.
> 
> Add xe_device_has_vram_page_offline() to check for page offlining
> support in a single place.
> 
> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
> ---
> v4: Resolve the page offlining policy at the RAS init (Piotr)
> v5: Add xe_device_has_vram_page_offline() helper (Piotr)
>     Don't read the bad page decay interval from configfs on VFs (Piotr)
> ---
>  drivers/gpu/drm/xe/xe_configfs.c     |  6 ++++--
>  drivers/gpu/drm/xe/xe_device.h       |  9 +++++++++
>  drivers/gpu/drm/xe/xe_ras.c          | 24 ++++++++++++++++--------
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 10 +++++++++-
>  4 files changed, 38 insertions(+), 11 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
> index 3a05e1cd9dda..f2267eb1a9b7 100644
> --- a/drivers/gpu/drm/xe/xe_configfs.c
> +++ b/drivers/gpu/drm/xe/xe_configfs.c
> @@ -163,7 +163,8 @@
>   *
>   *      # echo 0 > /sys/kernel/config/xe/0000:03:00.0/enable_vram_page_offline
>   *
> - * This attribute can only be set on CRI before binding to the device.
> + * This attribute can only be set on CRI before binding to the device. It is
> + * ignored on VFs, where page offlining is controlled by the PF.
>   *
>   * Bad page decay:
>   * ---------------
> @@ -174,7 +175,8 @@
>   *
>   *      # echo 3600 > /sys/kernel/config/xe/0000:03:00.0/bad_page_decay_secs
>   *
> - * This attribute can only be set on CRI before binding to the device.
> + * This attribute can only be set on CRI before binding to the device. It is
> + * ignored on VFs, where page offlining is controlled by the PF.
>   *
>   * Allowed engines:
>   * ----------------
> diff --git a/drivers/gpu/drm/xe/xe_device.h b/drivers/gpu/drm/xe/xe_device.h
> index 6b1e48369bdd..63efbfb071c2 100644
> --- a/drivers/gpu/drm/xe/xe_device.h
> +++ b/drivers/gpu/drm/xe/xe_device.h
> @@ -190,6 +190,15 @@ static inline bool xe_device_has_mert(const struct xe_device *xe)
>  	return xe->info.has_mert;
>  }
>  
> +static inline bool xe_device_has_vram_page_offline(const struct xe_device *xe)
> +{
> +	/*
> +	 * TODO: Replace with xe->info.has_vram_page_offline once the feature flag is
> +	 * plumbed through device info.
> +	 */
> +	return xe->info.platform == XE_CRESCENTISLAND;
> +}
> +
>  static inline bool xe_device_is_in_reset(struct xe_device *xe)
>  {
>  	return atomic_read(&xe->in_reset);
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index b759fb11de6d..4df96bf1abb5 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -19,6 +19,8 @@
>  #include "xe_pm.h"
>  #include "xe_printk.h"
>  #include "xe_ras.h"
> +#include "xe_sriov.h"
> +#include "xe_sriov_printk.h"
>  #include "xe_survivability_mode.h"
>  #include "xe_sysctrl.h"
>  #include "xe_sysctrl_event_types.h"
> @@ -1557,6 +1559,19 @@ void xe_ras_set_aer_internal_error(struct xe_device *xe)
>  	xe->ras.state.aer_internal_error = true;
>  }
>  
> +static bool resolve_enable_vram_page_offline(struct xe_device *xe)
> +{
> +	if (!xe_device_has_vram_page_offline(xe))
> +		return false;
> +
> +	if (IS_SRIOV_VF(xe)) {
> +		xe_sriov_dbg(xe, "page offlining is controlled by the PF, configfs policy is ignored\n");
> +		return true;
> +	}
> +
> +	return xe_configfs_get_enable_vram_page_offline(to_pci_dev(xe->drm.dev));
> +}
> +
>  /**
>   * xe_ras_init - Initialize Xe RAS
>   * @xe: xe device instance
> @@ -1570,20 +1585,13 @@ int xe_ras_init(struct xe_device *xe)
>  	struct xe_ras_state *state = &xe->ras.state;
>  	int ret;
>  
> -	state->enable_vram_page_offline = true;
> +	state->enable_vram_page_offline = resolve_enable_vram_page_offline(xe);
>  
>  	xe_drm_ras_init(xe);
>  
>  	if (!xe->info.has_sysctrl)
>  		return 0;
>  
> -	/*
> -	 * TODO: Replace with xe->info.has_vram_page_offline once the feature flag is
> -	 * plumbed through device info.
> -	 */
> -	xe->ras.state.enable_vram_page_offline =
> -		xe_configfs_get_enable_vram_page_offline(to_pci_dev(xe->drm.dev));
> -
>  	if (IS_ENABLED(CONFIG_PCIEAER))
>  		ras_usp_aer_init(xe);
>  
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 0b442aaa6d04..59f9d771e50c 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -495,6 +495,14 @@ static void xe_ttm_vram_mgr_fini(struct drm_device *dev, void *arg)
>  	ttm_set_driver_manager(&xe->ttm, mgr->mem_type, NULL);
>  }
>  
> +static u32 resolve_bad_page_decay_secs(struct xe_device *xe)
> +{
> +	if (!xe_device_has_vram_page_offline(xe) || IS_SRIOV_VF(xe))
> +		return 0;
> +
> +	return xe_configfs_get_bad_page_decay_secs(to_pci_dev(xe->drm.dev));
> +}
> +
>  int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
>  			   u32 mem_type, u64 size, u64 io_size,
>  			   u64 default_page_size)
> @@ -513,7 +521,7 @@ int __xe_ttm_vram_mgr_init(struct xe_device *xe, struct xe_ttm_vram_mgr *mgr,
>  	INIT_LIST_HEAD(&mgr->offlined_pages);
>  	INIT_LIST_HEAD(&mgr->queued_pages);
>  	INIT_DELAYED_WORK(&mgr->decay_gc_work, xe_ttm_vram_decay_gc_worker);
> -	decay_secs = xe_configfs_get_bad_page_decay_secs(to_pci_dev(xe->drm.dev));
> +	decay_secs = resolve_bad_page_decay_secs(xe);
>  	/* secs_to_jiffies() multiplies in u32 and would overflow */
>  	mgr->decay_interval_jiffies = (unsigned long)decay_secs * HZ;
>  	mgr->default_page_size = default_page_size;

Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>


> -- 
> 2.43.0
> 

-- 
