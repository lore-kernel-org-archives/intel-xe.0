Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A989B606A335
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 08:17:01 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mKGyIndU
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D708A10E408;
	Wed, 30 Dec 2026 08:16:55 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5F00810E2AA;
 Wed, 30 Dec 2026 08:16:49 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798618610; x=1830154610;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2xoCcdGeaefG25gKeBQ/Cna3AoyPoAUJ7qn1CV2GIlY=;
 b=mKGyIndUJIth3JXQiEnDRRjoTmdNTpvl6/GpbYrZBiwwBVCoZHjU31wR
 +o13gaZd9zt+hDJCzBUUdCfjOTS8XQw07trJ9ZataJ92lcCFp0UgC5C/t
 CIjlQwyedyZwvP6fPEcFJ6VX/DTHxsk3mgIteTBmOtm/h/LUps5Q5sYS9
 7z6wBdjJCKeJre9iuzYhrqibXQGq90te3/JD2XlxIGQGqgduCU96S51CM
 SDbPiDNxYVIavCk5xA3ltXluAwq2n7/zjiBdZbcqTQR+pAgMOZ1jv+V1D
 LhoKN9PmdsusbLqChx+680y+toiKadqWUZH/OWZLUrRTTbe/EvAIGEhzo w==;
X-CSE-ConnectionGUID: UXpIhtaHQdmdRq1tKijKsg==
X-CSE-MsgGUID: IAbZh2UfRGqjTRkpPLrtyA==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="402627"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="402627"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 00:16:19 -0800
X-CSE-ConnectionGUID: cH1WL7TiTVCt7xJjZ5MLtg==
X-CSE-MsgGUID: 0IIlFaeIS7yQ0YQLZI0Vtg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="20560843"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 00:16:18 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 00:16:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 00:16:17 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.29) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 00:16:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kQBgXie4kW96ifZ2weGVM9PWyxXqZHDvP6+fCD8/6iW9c/KFAkKW9EvmCDWpTNKuK9r0OGZGHCs6REBZqma+2P/KkyI+czs15r3OSOIRf3prejA8aMw9HzK3VRRTisILFTYrHG4eJA575weI33atzqTyDTkXm/chHORL7JN752XoDLmPBzWuRO0fSfggen0CpWAM9SqRPV8EIrSQT/GzIeL2d6YulCYgLLcWHoUZblygiGug29RRAaFACTrCoXJqk0g0I+35xjUtNAFpag1bUHWCdQLjp9WCmtwAVLtyLYuNbbFcwlB+61CDeZzKIrdfZgMC3vCPrP4ho7XvGA7MOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2xoCcdGeaefG25gKeBQ/Cna3AoyPoAUJ7qn1CV2GIlY=;
 b=xbTliDS9cYQKdj2FDnMRsQafUiASuC88doHkn0hH1FMbpKY7dxHoxeP5/mvspqxBjy1NRjoZv8m8gla2Tp0k3vkgGPwgsuL06gWntB/ylGy3d8H0Xtr0f79wFhMki7yxzwFmMK/zy/SENenuxBp1zCoDUXnGb6nnzr7mSSNhaGJObJc4RkcN4b9jCs8Q2B0IcZxB1of+7nMNWvAw2QdwQgCnSmp/QIPeK4JtflfiPhe5FrFJU/UVXiUkwaXwmOCfccpzP5SUGN9iqVdCKZrqFYl++8mYlqC+kzdMZgUw+KquEI8Uz97TOQmQzw1Q4PAq0uGBxaDBImh+2i67kBWExg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::5b) by CH3PR11MB8590.namprd11.prod.outlook.com
 (2603:10b6:610:1b8::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.9; Wed, 30 Dec
 2026 08:16:07 +0000
Received: from DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436]) by DS4PPFE901A304F.namprd11.prod.outlook.com
 ([fe80::cbe1:5331:dc19:6436%6]) with mapi id 15.21.0779.007; Wed, 30 Dec 2026
 08:16:07 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: Maarten Lankhorst <dev@lankhorst.se>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>, "Borah, Chaitanya Kumar"
 <chaitanya.kumar.borah@intel.com>, =?utf-8?B?VmlsbGUgU3lyasOkbMOk?=
 <ville.syrjala@linux.intel.com>
Subject: RE: [PATCH v2 4/4] drm/xe/display: Don't bind the initial FB over the
 firmware's GGTT range
Thread-Topic: [PATCH v2 4/4] drm/xe/display: Don't bind the initial FB over
 the firmware's GGTT range
Thread-Index: AQHdk1qBO1wHwz73mk2BRcwGG1SDlrd0SN0AgAD7U1A=
Date: Wed, 30 Dec 2026 08:16:07 +0000
Message-ID: <DS4PPFE901A304F7EA8D82810C2085AEFDAE320A@DS4PPFE901A304F.namprd11.prod.outlook.com>
References: <20261224035412.3035032-1-suraj.kandpal@intel.com>
 <20261224035412.3035032-5-suraj.kandpal@intel.com>
 <fd2b0ec0-12cb-4387-8e83-a255e4357af1@lankhorst.se>
In-Reply-To: <fd2b0ec0-12cb-4387-8e83-a255e4357af1@lankhorst.se>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS4PPFE901A304F:EE_|CH3PR11MB8590:EE_
x-ms-office365-filtering-correlation-id: cc7f2445-e93e-4a11-7595-08df664d278d
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|1800799024|366016|376014|23010399003|56012099006|4143699003|5023799004|11063799006|18002099003|22082099003|261026121527099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261021123027099003|10067099003|261026140227099003|261021121427099003|38070700021;
x-microsoft-antispam-message-info: tvJST534W/ewgoQ0rCjs1w47SjtdAm2UEEBHQSZQKBpT5wQ1GXC92NwOJVbeR14QvD81HcPUOYqiUvnHxRS8PFb+6pzFGKP83kJwKym39TJPRn/Ixs96QRu1IyKTYSYE5pLA5kHDgW+JN6AtbenkF7BJV6YSoqR0sUkdug18vwWLAzSHfCPXUEYRNGn5AzZF9jRw3rvChZOkSsFi9kjCZMeOvxA5HtKE9DuyPwBnn6ttDjyA2SaW8JjZ5mVtH/9UwwAs0VWFFT5bZvVkX0BofPuIU0tto26fO1nzoy3zEefUna5X1Kanm7VzeJ3zqGHoQu80k70kklYN2HqFb0mNeuzh6MVCctw/oMuIz8mzaoL6OuFCPKtpeFYL5o0D68nFu75bHitbj8cKK007gsYtJovz7b1Nf2NW7iA9x52q0EOukr1N+coXtXxQ8zmuJp3ZZhQp3fsa09gBVESAoVyzVJQvnI7Oy9buSZzJkOxXOfS3B3GS1Gpcn1RB/rIq4QkCCbS/2FNH/UAyd9U4Q+vm4hH6mVQL0e7dQH9gXfjClxal+20vp8BVb7gK6VAtrVEYWHqdge53A/6Fw7u58C+pPCRA7KJ4pO3zIcILfR2OpAKe1NQT+Spht7TJnLtLq5e0QCrFdHbT3fAvqLTVAK7YvMsxLJLZeWfb1dtQs727Vlg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPFE901A304F.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(1800799024)(366016)(376014)(23010399003)(56012099006)(4143699003)(5023799004)(11063799006)(18002099003)(22082099003)(261026121527099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261021123027099003)(10067099003)(261026140227099003)(261021121427099003)(38070700021);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?V2FoSG02ZTQ5bEJPODJ4NkZFdGpZQk9obGlrekIwVHh2VStxZlllSDV6MmRh?=
 =?utf-8?B?U0hpdDA3VW5zRzZML3JIRWcyS2JNTlZ1d2phWXB5VkwrMHdPZGxZamp1NG9E?=
 =?utf-8?B?T3R6ZnBWa0ZhZitGWFdaVzFVK0VlL0w0emJvczhvbTMrSm5RVEgrMWNudnE3?=
 =?utf-8?B?clcwZGlmeTIyRlN4SlJRT3dNUnB0Z3B1TjlEaHpMV2pOTCtVS0owZmtiTGF3?=
 =?utf-8?B?c0E3NHhHYW4rSS8zYU9zbUZTZnFaZmhkNERFeFBqK29lMEwyV0pTOXVKbmRj?=
 =?utf-8?B?aUNQa0F4Mi9hckRzc2xrRDEvb3YvOXk3WXM1NVFMWjBtNjJuUHJzRzIycktZ?=
 =?utf-8?B?MGt1NTlLWmgvditmbk9BNURmS2tSN2EwZ1o0TWorNGNqT1k1ZEZERWxyL3dj?=
 =?utf-8?B?bUdFL05HV25IVFc1NTl3SkJ6dzdoNnR6WldWMFRLMVJxV01jYVhzNTJVK2lJ?=
 =?utf-8?B?bjFvbzVPWFl4QSsyL1Jqb0NkbjBucWhwVzJUdlhidjk5K0tjTjdFdUV3S3hH?=
 =?utf-8?B?UWxFMjVKb281M09JYVFCUWpHUlZEZitYc1phcVVNTkZvQys2ZkttSmoxMlRv?=
 =?utf-8?B?eUU3b3NTT2pEbjNvRng4QTBGdGFCRnNGd1hKL1hmbTdyQ2RTYXJCQ3ZYdi9r?=
 =?utf-8?B?eWlheGQ5a2s1WkFiRFhjY1cwcW9GK1F5WUFMTVJHMUkrSHBCU2dUUU1yRVpC?=
 =?utf-8?B?dHF4ZkVxUkx6ai9hcyt2WS9nMTRiWDZ3Wko5YUdiNXZxYktIalJjVWJtV3dt?=
 =?utf-8?B?SkZleVJUeXNraFU5d3BIVGJSVERiZlZIMWdiYm50RUNHWW4yaTllUzN4MWtx?=
 =?utf-8?B?dE5nQ1ZKNUdaeThjWjZkNlVFK3RON1JRTCtoSDh6M2Y3b3lsK3JRVWhRWXVP?=
 =?utf-8?B?RkFSZ0d5cDYwSVJjaEpaZVp5NDFpUXBmWFZkUUpTUmV2b2FzMlFYWE5qSXYx?=
 =?utf-8?B?TUhtcWRrSU9wbEQ1cytzMFBUT0Y5czRSeTJLZTFlL3hwNFJmTzRzWkFhbjQ1?=
 =?utf-8?B?Y2U3bkVrMGFzRGxRUjNJa0NEc245ZVY1bm9pZldmbUgzaGxucWdlK1ZmYTh4?=
 =?utf-8?B?RXVtcnliSXhLVmp2bEtzb2JTYVF2eG1ESUhLbld3M3dVRXRIRlBPdHRlOFJz?=
 =?utf-8?B?UGVydjRQTS9XTW1VS2RrN1lkeHJFZVkxZVZqdU1SU1hRSGkra0RnVm8xcDlk?=
 =?utf-8?B?SjFwOHZ5YytYVUZzNnUzb0R3S2dXbHIrK1ozUWt6bGJ2bU53Tk5JK0paMTJ4?=
 =?utf-8?B?bi9YMUxPRlIxQ2tTMkN1R0NjWHNxL1YrRjJHaUVlcC9FZnE1T3NVTElnOW8v?=
 =?utf-8?B?OGhFVy84NFdtR1hvb29XbmpaY01JZGpqUHRRWktTOUNTb29ZWUI1dzVORTlB?=
 =?utf-8?B?RDhkTmJpcFBPUk15VE1oMWxSeHpGZktPK1ptdm1FcStVdXZSM01KQzBiSXRx?=
 =?utf-8?B?TUgxL0xUTGpLRU9BK0tvcUtKTjMxT1Z1cGhZS1lYaWVYRlJTYnhIMjh6MVJY?=
 =?utf-8?B?bzh1WXpjRG5aQ0VnNHJxbWtrRmFBc2ZKbjI4YjNQc2Nubk5udnZ3TFRQMkFC?=
 =?utf-8?B?YjIySVByRmkvSndYd0doaDZqWDAwN3cyK2NraHY1RDBnMndQTXVtSy85cWtr?=
 =?utf-8?B?ajl4TVZ4d3haWFdhL0I3R0dpK04rdC92alREVTVFVkN2SmQxNnRPUk1iOFdw?=
 =?utf-8?B?VGtRbXlNMUZJMUJxQzdDc250WklmckEvdXNES1R1T0ZBNkNsNUFJeTFNWjV3?=
 =?utf-8?B?eTR3aE1Wb2Z5VjJoalN0YjVUd2VlKy9ZY2JSMDV0TlZ4ZGZnR1UwS20vbTFv?=
 =?utf-8?B?MWlDb2tTZmNMYXRpeG1QSHpyZnJSdHNraWlianY0eDZtdjlBbS9zM2E2Q09L?=
 =?utf-8?B?UDBBUGppTjZoa0JVSmthMmJXY0hCdm93VEw3ci93NzJGYkM4MG5aUUQrTEQz?=
 =?utf-8?B?TEtodEZZSVpGbTM1VGVpR005YnFyZWtFZFh0bUFNRzI0cktQejhGOFhVemUv?=
 =?utf-8?B?LzFmbVlCUmIxdkhsejVQbS9HbU16TVdaY0ZnQjg2TnJSbTdvYlZBSDNUNDhM?=
 =?utf-8?B?RldJaFIycmcvZGVpR3pzcW9UZTJWTEhGWGtUOGxSVzRiTXI1WGhuSE52S1RY?=
 =?utf-8?B?T2Nsa2JMTnRtV0lLM3NQOXpOYytMM2ptNFNGOWZNV0orZmxROUd0UjVKVWl4?=
 =?utf-8?B?NmovQnp2UmNhT0ZudUh4ekZ2N0tWSkJXWGV3eVVWWjVPZUlNOUQ5ZkxvYjRh?=
 =?utf-8?B?Wlk3bUc0TkJjN0pLVG9NNmJ4M245NWtSMjRJbmhFWUJwVWZodmFYTnlwS0k3?=
 =?utf-8?B?KzJaYVJsZHBhbHVXOWV4cUlpRUVEYThncy9LZFkxbFlPMWczNU44dz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: VQQ7XM4cEUx7jvp9cybqqkBvjWFH2pUDmLXFQYrW7x0+q0b8lS/7SPgmj56UgfYASLs0jMJb+gwo8reJecD8PzBU0DLDy/hmtrAPjfejKuFLGWpT40Xbfr3yNTsmRwy76MYdsRXInRZhFDGALzl2XG+ZFOj5Fzt32VSEbqRWpCAg4zuCbqPpUF4B1E1qbv8o+YEGQmPsDzWrxNxrQ2sNS3nSJqjdItKma9eQMNY7aS+I2nrqECM/Wrk9sDKYIgYP4MdxB0zytElfA1A3T38tXShG5njVWZSZS5Ko+lGKJKQBBzkhjpQPYasVR6m3AszCm3h7cThcp4FCyKT6r9v5Fw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS4PPFE901A304F.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: cc7f2445-e93e-4a11-7595-08df664d278d
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 08:16:07.1393 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: dXeNk9iEbJFPzuqM49jh0zybBxDy1FbbVtnXXjqjWH7hDbE94yw2Pe6qHMimFgX37XchqCRWxg75OfKFdiqVrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB8590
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTWFhcnRlbiBMYW5raG9y
c3QgPGRldkBsYW5raG9yc3Quc2U+DQo+IFNlbnQ6IDI5IERlY2VtYmVyIDIwMjYgMjI6NDMNCj4g
VG86IEthbmRwYWwsIFN1cmFqIDxzdXJhai5rYW5kcGFsQGludGVsLmNvbT47IGludGVsLWdmeEBs
aXN0cy5mcmVlZGVza3RvcC5vcmc7DQo+IGludGVsLXhlQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0K
PiBDYzogTmF1dGl5YWwsIEFua2l0IEsgPGFua2l0LmsubmF1dGl5YWxAaW50ZWwuY29tPjsgQm9y
YWgsIENoYWl0YW55YSBLdW1hcg0KPiA8Y2hhaXRhbnlhLmt1bWFyLmJvcmFoQGludGVsLmNvbT47
IFZpbGxlIFN5cmrDpGzDpA0KPiA8dmlsbGUuc3lyamFsYUBsaW51eC5pbnRlbC5jb20+DQo+IFN1
YmplY3Q6IFJlOiBbUEFUQ0ggdjIgNC80XSBkcm0veGUvZGlzcGxheTogRG9uJ3QgYmluZCB0aGUg
aW5pdGlhbCBGQiBvdmVyIHRoZQ0KPiBmaXJtd2FyZSdzIEdHVFQgcmFuZ2UNCj4gDQo+IGh0dHBz
Oi8vcGF0Y2h3b3JrLmZyZWVkZXNrdG9wLm9yZy9zZXJpZXMvMTcwNDMwLw0KPiANCg0KDQpIaSBN
YWFydGVuLA0KDQpUaGFua3MgZm9yIHRoZSBwb2ludGVyLiBZb3VyIHNlcmllcyBjb3ZlcnMgdGhl
IHN0b2xlbiBvZmZzZXQgYW5kIHRoZQ0KR0dUVCBvdmVybGFwLCBzbyBJJ2xsIGRyb3AgbWluZSBp
biBmYXZvdXIgb2YgaXQgKHBhdGNoZXMgMywgNCkgLiBDb3VsZCB5b3UgdGFrZSB0aGUNCmZldyBi
aXRzIGZyb20gbWluZSB0aGF0IGFyZW4ndCBpbiB5b3VycyBpbnRvIHlvdXIgc2VyaWVzIChwYXRj
aGVzIDEsMik/DQoNCjEuIFJldXNlIGEgc2hhcmVkIGluaXRpYWwgRkIgYmVmb3JlIGFsbG9jYXRp
bmcgaXQgYWdhaW4uIFRoZSBHT1AgDQpzY2FucyBvdXQgdGhlIHNhbWUgRkIgb24gYm90aCBwaXBl
cywgYW5kIHRoZSBzZWNvbmQgcGlwZSBmaXJzdA0KdHJpZXMgdG8gYWxsb2NhdGUgaXQgYWdhaW4s
IHdoaWNoIGNhbid0IHdvcmsgc2luY2UgdGhlIGZpcnN0IHBpcGUNCmxyZWFkeSBvd25zIHRoYXQg
bWVtb3J5LCBhbmQgb25seSB0aGVuIGZhbGxzIGJhY2sgdG8gcmV1c2luZyBpdC4NCldpdGggeW91
ciBzZXJpZXMgdGhhdCBhdHRlbXB0IGFsc28gcmVzZXJ2ZXMgYW5kIHJlbGVhc2VzIHRoZSBHR1RU
DQpyYW5nZSBmb3Igbm90aGluZy4gRmVlbCBmcmVlIHRvIHRha2UgbXkgcGF0Y2ggYXMgaXM6DQoN
Ci0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfaW5pdGlhbF9wbGFuZS5j
DQorKysgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2luaXRpYWxfcGxhbmUu
Yw0KQEAgLTEyMyw2ICsxMjMsNyBAQCBpbnRlbF9maW5kX2luaXRpYWxfcGxhbmVfb2JqKHN0cnVj
dCBpbnRlbF9jcnRjICpjcnRjLA0KICAgICAgICBzdHJ1Y3QgaW50ZWxfaW5pdGlhbF9wbGFuZV9j
b25maWcgKnBsYW5lX2NvbmZpZyA9ICZhbGxfcGxhbmVfY29uZmlncy0+Y29uZmlnW2NydGMtPnBp
cGVdOw0KICAgICAgICBzdHJ1Y3QgaW50ZWxfcGxhbmUgKnBsYW5lID0gdG9faW50ZWxfcGxhbmUo
Y3J0Yy0+YmFzZS5wcmltYXJ5KTsNCiAgICAgICAgc3RydWN0IGludGVsX3BsYW5lX3N0YXRlICpw
bGFuZV9zdGF0ZSA9IHRvX2ludGVsX3BsYW5lX3N0YXRlKHBsYW5lLT5iYXNlLnN0YXRlKTsNCisg
ICAgICAgY29uc3Qgc3RydWN0IGludGVsX3BsYW5lX3N0YXRlICpvdGhlcl9wbGFuZV9zdGF0ZTsN
CiAgICAgICAgc3RydWN0IGRybV9mcmFtZWJ1ZmZlciAqZmI7DQogICAgICAgIHN0cnVjdCBpOTE1
X3ZtYSAqdm1hOw0KICAgICAgICBpbnQgcmV0Ow0KQEAgLTEzNCwxOCArMTM1LDE1IEBAIGludGVs
X2ZpbmRfaW5pdGlhbF9wbGFuZV9vYmooc3RydWN0IGludGVsX2NydGMgKmNydGMsDQogICAgICAg
IGlmICghcGxhbmVfY29uZmlnLT5mYikNCiAgICAgICAgICAgICAgICBnb3RvIG5vZmI7DQoNCi0g
ICAgICAgaWYgKGludGVsX2FsbG9jX2luaXRpYWxfcGxhbmVfb2JqKGRpc3BsYXksIHBsYW5lX2Nv
bmZpZykpIHsNCisgICAgICAgb3RoZXJfcGxhbmVfc3RhdGUgPSBpbnRlbF9yZXVzZV9pbml0aWFs
X3BsYW5lX29iaihjcnRjLCBhbGxfcGxhbmVfY29uZmlncyk7DQorICAgICAgIGlmIChvdGhlcl9w
bGFuZV9zdGF0ZSkgew0KKyAgICAgICAgICAgICAgIGZiID0gb3RoZXJfcGxhbmVfc3RhdGUtPmh3
LmZiOw0KKyAgICAgICAgICAgICAgIHZtYSA9IG90aGVyX3BsYW5lX3N0YXRlLT5nZ3R0X3ZtYTsN
CisgICAgICAgfSBlbHNlIGlmIChpbnRlbF9hbGxvY19pbml0aWFsX3BsYW5lX29iaihkaXNwbGF5
LCBwbGFuZV9jb25maWcpKSB7DQogICAgICAgICAgICAgICAgZmIgPSBwbGFuZV9jb25maWctPmZi
Ow0KICAgICAgICAgICAgICAgIHZtYSA9IHBsYW5lX2NvbmZpZy0+dm1hOw0KICAgICAgICB9IGVs
c2Ugew0KLSAgICAgICAgICAgICAgIGNvbnN0IHN0cnVjdCBpbnRlbF9wbGFuZV9zdGF0ZSAqb3Ro
ZXJfcGxhbmVfc3RhdGU7DQotDQotICAgICAgICAgICAgICAgb3RoZXJfcGxhbmVfc3RhdGUgPSBp
bnRlbF9yZXVzZV9pbml0aWFsX3BsYW5lX29iaihjcnRjLCBhbGxfcGxhbmVfY29uZmlncyk7DQot
ICAgICAgICAgICAgICAgaWYgKCFvdGhlcl9wbGFuZV9zdGF0ZSkNCi0gICAgICAgICAgICAgICAg
ICAgICAgIGdvdG8gbm9mYjsNCi0NCi0gICAgICAgICAgICAgICBmYiA9IG90aGVyX3BsYW5lX3N0
YXRlLT5ody5mYjsNCi0gICAgICAgICAgICAgICB2bWEgPSBvdGhlcl9wbGFuZV9zdGF0ZS0+Z2d0
dF92bWE7DQorICAgICAgICAgICAgICAgZ290byBub2ZiOw0KICAgICAgICB9DQoNCjIuIEluICJk
cm0veGUvZGlzcGxheTogVXNlIHRoZSBjb3JyZWN0IGNhbGN1bGF0aW9uIGZvciBwaHlzX2Jhc2Ug
b24NCmludGVncmF0ZWQiLCBtYXNrIHRoZSBhZGRyZXNzIHdpdGggWEVfUEFHRV9BRERSX01BU0so
KSByYXRoZXIgdGhhbg0KfihwYWdlX3NpemUgLSAxKSwgc28gdGhlIFBBVCBiaXRzIDUyLzUzIGRv
bid0IGVuZCB1cCBpbiBwaHlzX2Jhc2UsDQphbmQgY2hlY2sgdGhhdCB0aGUgRkIgbGllcyB3aXRo
aW4gc3RvbGVuIGJlZm9yZSBjcmVhdGluZyB0aGUgQk86DQoNCiAgICAgICAgcGh5c19iYXNlID0g
cHRlICYgWEVfUEFHRV9BRERSX01BU0soWEVfUFRFX1NISUZUKTsNCiAgICAgICAgLi4uDQogICAg
ICAgICAgICAgICAgdTY0IHN0b2xlbl9iYXNlID0geGVfdHRtX3N0b2xlbl9ncHVfb2Zmc2V0KHhl
KTsNCg0KICAgICAgICAgICAgICAgIGlmIChwaHlzX2Jhc2UgPCBzdG9sZW5fYmFzZSB8fA0KICAg
ICAgICAgICAgICAgICAgICBwaHlzX2Jhc2UgLSBzdG9sZW5fYmFzZSArIHNpemUgPiBzdG9sZW4t
PnNpemUgPDwgUEFHRV9TSElGVCkgew0KICAgICAgICAgICAgICAgICAgICAgICAgZHJtX2Vycigm
eGUtPmRybSwNCiAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIkluaXRpYWwgcGxhbmUg
cHJvZ3JhbW1pbmcgdXNpbmcgaW52YWxpZCByYW5nZSwgcGh5c19iYXNlPSVwYVxuIiwNCiAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgJnBoeXNfYmFzZSk7DQogICAgICAgICAgICAgICAg
ICAgICAgICByZXR1cm4gTlVMTDsNCiAgICAgICAgICAgICAgICB9DQoNCiAgICAgICAgICAgICAg
ICBwaHlzX2Jhc2UgLT0gc3RvbGVuX2Jhc2U7DQoNCkFsc28sIHRoZSBzZXJpZXMgbm8gbG9uZ2Vy
IGFwcGxpZXMgb24gY3VycmVudCBkcm0tdGlwLCBwYXRjaGVzIDEtNQ0KY29uZmxpY3QgaW4geGVf
Z2d0dC5jIGFuZCB4ZV9pbml0aWFsX3BsYW5lLmMuIEknbSBoYXBweSB0byB0ZXN0IHRoZQ0KcmVi
YXNlZCB2ZXJzaW9uIG9uIE5WTC4NCg0KUmVnYXJkcywNClN1cmFqIEthbmRwYWwNCg0KPiBPbiAx
Mi8yNC8yNiAwNDo1NCwgU3VyYWogS2FuZHBhbCB3cm90ZToNCj4gPiBOb3cgdGhhdCB0aGUgaW5p
dGlhbCBGQiBpc24ndCBhc3N1bWVkIHRvIGJlIG1hcHBlZCAxOjEgYW55bW9yZSwgaXRzDQo+ID4g
bmV3IEdHVFQgYmluZGluZyBjYW4gZW5kIHVwIG92ZXJsYXBwaW5nIHRoZSByYW5nZSB0aGUgcGxh
bmUgc3RpbGwNCj4gPiBzY2FucyBvdXQgZnJvbSwgYW5kIG92ZXJ3cml0ZSBsaXZlIFBURXMgYmVm
b3JlIHRoZSBwbGFuZSBnZXRzIG1vdmVkLg0KPiA+DQo+ID4gS2VlcCB0aGUgYmluZGluZyBjbGVh
ciBvZiB0aGF0IHJhbmdlIGluc3RlYWQsIGFuZCBsb3cgaW4gdGhlIEdHVFQgaWYNCj4gPiBpdCBm
aXRzIGJlbG93IGl0LCBsaWtlIGk5MTUgZG9lcy4gVGhlIHBsYW5lIHRoZW4gZ2V0cyBtb3ZlZCB0
byB0aGUgbmV3DQo+ID4gYmluZGluZyBhcyBiZWZvcmUuDQo+ID4NCj4gPiBDYzogVmlsbGUgU3ly
asOkbMOkIDx2aWxsZS5zeXJqYWxhQGxpbnV4LmludGVsLmNvbT4NCj4gPiBDYzogTWFhcnRlbiBM
YW5raG9yc3QgPGRldkBsYW5raG9yc3Quc2U+DQo+ID4gU2lnbmVkLW9mZi1ieTogU3VyYWogS2Fu
ZHBhbCA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+DQo+ID4gLS0tDQo+ID4gdjEgLT4gdjI6DQo+
ID4gLSBCaW5kIHRoZSBGQiBiZWxvdyBvciBhYm92ZSB0aGUgZmlybXdhcmUncyByYW5nZSBpbnN0
ZWFkIG9mIGF0IGl0LCBzbw0KPiA+ICAgYSBoaWdoIGZpcm13YXJlIEZCIGVuZHMgdXAgbG93IGlu
IHRoZSBHR1RULCBhbmQgZnJlZWluZyB0aGUgQk8gb24gYW4NCj4gPiAgIGVycm9yIGNhbid0IGNs
ZWFyIHRoZSBQVEVzIHRoZSBwbGFuZSBzdGlsbCB1c2VzIChTYXNoaWtvKQ0KPiA+IC0gQ29ycmVj
dCB3aGF0IHRoZSBjb21taXQgbWVzc2FnZSBzYXlzIGFib3V0IGk5MTUgKFNhc2hpa28pDQo+ID4g
LSBSZW5hbWUgZnJvbSAiZHJtL3hlL2Rpc3BsYXk6IEJpbmQgdGhlIGluaXRpYWwgRkIgYXQgdGhl
IGZpcm13YXJlJ3MNCj4gPiAgIEdHVFQgYWRkcmVzcyINCj4gPg0KPiA+ICBkcml2ZXJzL2dwdS9k
cm0veGUvZGlzcGxheS94ZV9pbml0aWFsX3BsYW5lLmMgfCA4ICsrKysrKy0tDQo+ID4gIDEgZmls
ZSBjaGFuZ2VkLCA2IGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+ID4NCj4gPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL2Rpc3BsYXkveGVfaW5pdGlhbF9wbGFuZS5jDQo+
ID4gYi9kcml2ZXJzL2dwdS9kcm0veGUvZGlzcGxheS94ZV9pbml0aWFsX3BsYW5lLmMNCj4gPiBp
bmRleCA2NDk5M2M3YzAyNDguLjhiMmQ3NDA2Yjg0MCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJz
L2dwdS9kcm0veGUvZGlzcGxheS94ZV9pbml0aWFsX3BsYW5lLmMNCj4gPiArKysgYi9kcml2ZXJz
L2dwdS9kcm0veGUvZGlzcGxheS94ZV9pbml0aWFsX3BsYW5lLmMNCj4gPiBAQCAtMTIxLDggKzEy
MSw5IEBAIGluaXRpYWxfcGxhbmVfYm8oc3RydWN0IHhlX2RldmljZSAqeGUsDQo+ID4gIAkJCSAg
ICBkbWFfYWRkciwgJnBoeXNfYmFzZSk7DQo+ID4gIAl9DQo+ID4NCj4gPiAtCWJvID0geGVfYm9f
Y3JlYXRlX3Bpbl9tYXBfYXRfbm92bSh4ZSwgdGlsZTAsIHNpemUsIHBoeXNfYmFzZSwNCj4gPiAt
CQkJCQkgIHR0bV9ib190eXBlX2tlcm5lbCwgZmxhZ3MsIDAsIGZhbHNlKTsNCj4gPiArCWJvID0g
eGVfYm9fY3JlYXRlX3Bpbl9tYXBfYXRfbm92bV9hdm9pZF9nZ3R0KHhlLCB0aWxlMCwgc2l6ZSwN
Cj4gcGh5c19iYXNlLA0KPiA+ICsJCQkJCQkgICAgIGJhc2UsIHR0bV9ib190eXBlX2tlcm5lbCwN
Cj4gPiArCQkJCQkJICAgICBmbGFncywgMCwgZmFsc2UpOw0KPiA+ICAJaWYgKElTX0VSUihibykp
IHsNCj4gPiAgCQlkcm1fZGJnX2ttcygmeGUtPmRybSwNCj4gPiAgCQkJICAgICJGYWlsZWQgdG8g
Y3JlYXRlIGJvIHBoeXNfYmFzZT0lcGEgc2l6ZSAldSB3aXRoDQo+IGZsYWdzICV4Og0KPiA+ICVs
aVxuIiwgQEAgLTEzMCw2ICsxMzEsOSBAQCBpbml0aWFsX3BsYW5lX2JvKHN0cnVjdCB4ZV9kZXZp
Y2UgKnhlLA0KPiA+ICAJCXJldHVybiBOVUxMOw0KPiA+ICAJfQ0KPiA+DQo+ID4gKwlkcm1fZGJn
X2ttcygmeGUtPmRybSwgIkluaXRpYWwgcGxhbmUgYm91bmQgYXQgR0dUVCAweCV4IChmaXJtd2Fy
ZQ0KPiAweCV4KVxuIiwNCj4gPiArCQkgICAgeGVfYm9fZ2d0dF9hZGRyKGJvKSwgYmFzZSk7DQo+
ID4gKw0KPiA+ICAJcmV0dXJuIGJvOw0KPiA+ICB9DQo+ID4NCg0K
