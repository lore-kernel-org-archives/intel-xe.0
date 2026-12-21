Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 040ED606A333
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A1mRm2fv
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B7C4E10F714;
	Mon, 21 Dec 2026 15:17:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CC5FF10E99B;
 Mon, 21 Dec 2026 15:17:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797866231; x=1829402231;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=sDNDsZopis2nSaz5xW0BHi3QFSRGXePnVZHwu9RAxh0=;
 b=A1mRm2fvfaWe/B0FifYdB89Zsn161tMuExkWMHm8IfbAGMbBgM28F1yv
 ncV5K7B24WqHRM8YECxIO9CrmcakqHPgLxtmWzvtj4BGHYsQWgjkwbU6N
 iftT20V6ZySJ9cpfYsnWCSlTNGWCdwRZLlG8N6zUWJm2llXIanF49rVcZ
 oNWN325tI1jsy6KreCZPzJFHH48htJLxQWMkO1vI1FC/46ggjLuEYJanz
 RtHQ2MaDYIQHWF7hXNWSwC3N781CApVkhPPvk6gkUOive8AbHY59XvjyY
 kK6I1lDg01nteQOUqqbidsN0JQSdI2sWfyE4uJCoJpDF1tTZ2XrQSGDJc g==;
X-CSE-ConnectionGUID: tmkb/Zn4Sq2vpw+5bMjLgg==
X-CSE-MsgGUID: seA87/OuRAyRp0HsNNkRSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="216840"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="216840"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:17:10 -0800
X-CSE-ConnectionGUID: h43fiCGJRhGUDglkgWDZNg==
X-CSE-MsgGUID: SA5ZPR4PSmKV32YV+kKGgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18674644"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:17:10 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:17:10 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 07:17:10 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.13) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:17:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RYzz1Rpe8a3nWMo6SHunT9Ho0e6hxbv+c1eU1SD26an/PF4r0mraQ0tZ4KsSHz/r2m7GKexy87FG/AW57/sra5yiS/v/IwiVpu0Vh0Xqyf7W++0tVtNSEjVmvu79QLJs+DVr3H5Be7rkZcx6sotAyhs6Zjt2RdDkvvg11FcQD3huP+KECLJDlHVc8pEEUH6F7diGJ4qHLsb39nSaF1CaD+UM7FoTmhiIjWHb/8Br8uAhZMwLcke2zqnHDjeQ4aKCdhSguVDbl4S1pq/sMY9r/FgUajMhtEsPGAYUWg0pFa/qYjRD22rDTOa7zc2A2+3+ddsqmiI9ZWNomJXMlO1cwg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sDNDsZopis2nSaz5xW0BHi3QFSRGXePnVZHwu9RAxh0=;
 b=Ltmmp2AcqXwZiwSY0mAHwNsM/3V5bNunigsiifneDTOjCcuCRUqID47EybyfCDizrS1Ha/OKpw7AD0HuuYX60OOWm4761pgMRbFUe1duH+LxUr4S+wrOttZu+74OMNF/VDDL/F+fQO42unmCojgrsKKvCRVqRWMiduek8NXfzteQNhI7w3p2wuxU8NnUcrQAQhsvymquSJY/8qUOm5yNp4uwKGusg2+H6P8OGcQoNxV+kXQqXraGHzoXbClk+pR437C/VE5fCu7C/g8cKCrSFweJf3tIwZbPhYk+hXn3iUg91nv41HDsPH5wUYcNov74ys9MwOEbUW7WbVXpsb539A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 SJ5PPF01FB7113C.namprd11.prod.outlook.com (2603:10b6:a0f:fc02::804)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 15:17:05 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:17:05 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Kahola, Mika" <mika.kahola@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
CC: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
Subject: Re: [PATCH v6 5/5] drm/i915/psr: Don't use the trans push with joiner
Thread-Topic: [PATCH v6 5/5] drm/i915/psr: Don't use the trans push with joiner
Thread-Index: AQHdkTj7FCk+WENNiEqs7tRj4IEHaLdnmjiA
Date: Mon, 21 Dec 2026 15:17:05 +0000
Message-ID: <23dd45106da98fa2dc4471362b454c7e43f233ef.camel@intel.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-6-mika.kahola@intel.com>
In-Reply-To: <20261221104915.289330-6-mika.kahola@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|SJ5PPF01FB7113C:EE_
x-ms-office365-filtering-correlation-id: 85725df9-acf5-44c1-3c02-08df5f757903
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|18002099003|22082099003|10067099003|38070700021|261021123027099003|261009223027099003|261102123227099003|261021121427099003|261026121527099003|56012099006|4143699003|11063799006|5023799004;
x-microsoft-antispam-message-info: YoY78vOgUL2Erw3zs8p2KPOggy5hzxHlllizmcr/AjH8FSfX94WCFYRmpLa99B++0LBLvyqBEiMuLKuicVSkO41gG8VvHKHJbzcyaNHVpKmwKalwUVlk0YN8ry/rKbQt0vS+pZQa1uzGFWjsdycliZ/nFtK51Ut0bSON8QoGoGhkbeR3h52C4I6At4adWTg8LnQ2+A5cuEba4xdfBi0ioU+vqL7Vt1MVPkyHokAPVlJshug21hqIKUO2VfTILXho5JYRNulX07jhfOGyQ+BYlnLVfYusyOr5ASkAoHGORZnScHRUDc5hgQTAHZYR1IOWrgopDVhgqZo/0R23zgsYFE6HH1K7wl0OcP7lrh6Z+84i3ZVmQDpvdmgO64+XXaPg3pd8pOHWB/S3asN+L57C/P0YUk0HaO3vU/PQn/agcaL1a0x0LVKhKEJxrdlOurVbjnd/rGlxEGgK6iJz0lUQZxTQDQeBc/QXW5I0YGSAXjOMUHqJwnSN7qV1gaQTjBwuhwGnSdpfO3fZ85w01tQvQq+I9GPjHIswfFt6WF8E6FW0eicoy6qZikChZNHH1BauU1c2PP9s36NMjuixTSUVxoXydqpMiPx9aIZkkAR7QO68A/efU/TNbTVtppg+zhF/oGcuJBX4lFiuw62rtiDfkfxZbqFtDgF6WYqQfpalHjkPd6S0t1oQqdoFUsn48a9zB0KiohDtw5HxrVserqG9zZcVI2Li2Pampoz9iPIlpCk=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(18002099003)(22082099003)(10067099003)(38070700021)(261021123027099003)(261009223027099003)(261102123227099003)(261021121427099003)(261026121527099003)(56012099006)(4143699003)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bUFVOUNhSXRhMFVkM1gyU092ajU3czFsczZQMFJlN0hjWkt0NVlwV05NT1lU?=
 =?utf-8?B?RFpRSnNoM2hXNkZjS3hQUWoxakhMeldJUDRFT2xMOXlhT1ROV2VhYldPYktV?=
 =?utf-8?B?V3h2ZGhTWWF4ZFQweGZ6WFJ0Mzl3MEFxdDliNWhmckFrSTduRm1RRlZ2STFC?=
 =?utf-8?B?UEVueHVvdTMzQ2o4SXZrQSt1UytmL2FQcHpwa2l2WEdBejNYVDl6bVNsYlNm?=
 =?utf-8?B?UEZuUjNVWnduOXgrRUtGYlZwR0plRHFhVFFYWXFXMjdOM0E2TTJCclNkUlVQ?=
 =?utf-8?B?d0YwUmxTSUd6MTV4Mk5sc1ZrVjlLc3cvVjExSkhTVGR3bHk0WGlNMGVyK0dr?=
 =?utf-8?B?b1VKTFVjZTBvMTFxbTRPTkllVXQ5dGd4ZU9Na0k5ME4xVDB6MUh5a0tkL1l0?=
 =?utf-8?B?Y2gxbDlFUFRkV2FLS3RwaEMxNThuKzREQyt0NitxRmFsOEo3UUVGZzJYUWhz?=
 =?utf-8?B?dkZTeTNxblNmaXJubXRhYW8yQkhTanovUFdSS04vaFBjeFJOYmd0d3Vpa1Vz?=
 =?utf-8?B?NE43cVg1YXFvK01jaFQxWlVzWWNYZ3JWVFBMZndFd0IwWVN3RTBmdzdsZGVi?=
 =?utf-8?B?SEE4MGVQbFN6VGxwZWtoSFJiNXljU0ZPMDlWT1QydGMyR0NKU3hQN1VIN1VB?=
 =?utf-8?B?aUVyak9vTTZHT2xldUNFL3JTVGNtbTEyRTBLNWI2MkpxRjBjUGN6N0F4ckZQ?=
 =?utf-8?B?TTZSTVRTcFl1QWJNQnZnUEQrdUMwdnQxQ25YS2h5dU9PSVNqY1kvTUJmNVUy?=
 =?utf-8?B?Ukk5cUk3WTZTWGljbS9yZnNMMDkzd0M1dWRFdmNvVG9DSVFKdXZZRDJudGhK?=
 =?utf-8?B?NmZRSG00SnRaV0pTdTlIVEFGQk5oYXp5bEN1Z090aW1kOHEyYXBJdFBpMmU4?=
 =?utf-8?B?cEFvVXpyWW9wbHBRMDBKc0NYbmhJQzJjSjdXOXVzZjlPUkdZSENKVmY5eCs4?=
 =?utf-8?B?T0R0NGRsb1Nub2pFM1pCd0VxTS83UDlYUVpXTi9lVHBYTjhZcm9nSm5UOXJq?=
 =?utf-8?B?STAwNEpEdTVyTk1Jbzhja29mM3VGMVJQTzRYM1lvN1orMGxKa29ncERPcXU0?=
 =?utf-8?B?R3dsZmwwOFM4VnFiRzYyRFNPRzk4MUdraEZ6VEliS0pqTmQ1eDhhazRDNTFF?=
 =?utf-8?B?bmQxa1NZYzhtUFM0V1I3ZmJNSURwdktXMEJQalJDbjd5U0RLSnFPSDV4QWNw?=
 =?utf-8?B?N0Rna01mYXV0VG9YTnB3UEppZnJKZkhCVEYwMWdnSmpHU3hoeHg4aWlGbUpp?=
 =?utf-8?B?U1g4c0EvK2xXU2xEN2tvVjdWZ09VUFZOekFWa3R2Vm5nckliQUJHYllBcm5C?=
 =?utf-8?B?RGpwQWVhbWVSUTBpdm9zenNoWGpaVmRLemVlVWRYVlBZcEZjVHpKSm44bG9t?=
 =?utf-8?B?VFc2L3dBZlZsZXROUnBBVFo1UDNIMUlWZTF4bVA3YmwxdFdtNEdvUUh5b1dJ?=
 =?utf-8?B?WTdLMmkwQkVTbXpPdTlubVlneWdENEdPdHdPd3JqTFVUUUw0TjFxSDRMSk81?=
 =?utf-8?B?N0g0dk9CaVhvSDJ2TzVuSUZqWWREajJUY1RZQm4rakF1Y3h2YUFaQUlyY2FW?=
 =?utf-8?B?cis1U0o0cnlCaGtITXI2cjhldXQ4dVlOeHhqZHZocm1xNGhlbS82TlBibDMw?=
 =?utf-8?B?aDdaWHBDR2JQYUhTMGtmb2RTblE4dmZCMUo0L1hjellsZEVMSFNNZ2U2TXU0?=
 =?utf-8?B?TnpKMFZ3OFZISU9wZkIxOUd2UjgrUHZibVRGY2F5SEd2RzUrZXVRT1FIbDhp?=
 =?utf-8?B?Mk12WCszQldsNXRZd0ExYXlDekk0cUpGZzFEK0NIdXV0QXBBVDQwYStHMEx5?=
 =?utf-8?B?MlRUVWljT0ppbC9MSHJ5Zk1EbFpZMmU3UHltcTRWakFuZWtyTSt2anptQkpB?=
 =?utf-8?B?RVBEcTJiN21XRUZHVTVTcGRLTC9JVERNeE9hcCs0TXNNc0ZoV05KT21tZ0hB?=
 =?utf-8?B?TytUR3Z6Wi9LWWREU3dRUHpTWGY3U3R1Sm1sTjFWUTArYituMzVMd0VFeXhT?=
 =?utf-8?B?bWdzN0FBeVkxZlBIVnlBUTNFaDNwMFBCV1FVT1Jrc2RQdlhiT2lVSHBGTFVS?=
 =?utf-8?B?NVpCK2JtTm9ocE8xSElqY2lrVU9UUHMrUmNJTkdJOUtkME0welJJZWxCMzNj?=
 =?utf-8?B?a2hlMkFZMlJlaExwWEE0TzkvanM1aUI5ejVGSHBBUHVUVFBzc1l0QUE2T084?=
 =?utf-8?B?bFgwMjBjL1hNaXQ1VFl2cU1CTytYZktvRzZRLzRFQkMwYmd5UDhrM2RGNEY2?=
 =?utf-8?B?YXlIUE1kbWlDSTFPcVpvQnN4N0N2dXRIbS9uRzFNditQSFc1SG1ibjNlMzRN?=
 =?utf-8?B?NktwM0ZnVFRnU0EwSFNoSlREK0U1U21XdlQzMnFFMEpPOXJLT0lrVEI0cHlw?=
 =?utf-8?Q?FTQkPsbnoYAfEJRA=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F82274FA0693044D9CAFB96AEA74B69C@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Rh+g8ZWBVSlRkmgGsUPsgakXTMWcqxRkyiiVtkP2A5Oti2rO4YKCC32Bx8kri7T5QgAI+BBsUMX4H9x+6G9B0ohXQFo3MSCRaMI9AdUr6DnpsJxNgiwj8zjNydFkXdfBq+pTMiRokADtbgYx++x5wGPM1KslfLK9VPatzNx00ALhwMDUgofm5JTH3Sg4x6kkOEV6YFVaLscWB5GO86UgbPD7SmZQ8piuIleyNLlPUO1CIqRkvinZ2eqmah2BgCfvhcaYCi6Vq/fXvUS8lBBtaiNLIVl8JPmIY1AkgwE9vD+xRNBK+xmhyG9FjHbN0YYwe2d6bV9u5bbRkye/MQyAjg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 85725df9-acf5-44c1-3c02-08df5f757903
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 15:17:05.5440 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: ShYiClZRmrMSILGwMYxNM2osuvqXsyDnI5QO9j2IHnzm2Dr5TlQgV6AjdAnCa8HQ7fg/NhbEdh8BBT3c3cy4e2CiRhGcpnsHenc6T1EOfZM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF01FB7113C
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
X-Spam-Status: No, score=-17.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gTW9uLCAyMDI2LTEyLTIxIGF0IDEwOjQ5ICswMDAwLCBNaWthIEthaG9sYSB3cm90ZToNCj4g
T24gZGlzcGxheSB2ZXJzaW9uIDIwKyB0aGUgUFNSIGZyYW1lIGNoYW5nZSBpcyBzZW50IHdpdGgg
dGhlIHRyYW5zDQo+IHB1c2ggZnJvbSB0aGUgRFNCIG9mIHRoZSBwaXBlLiBKb2luZWQgcGlwZXMg
c2hhcmUgb25lIHRyYW5zY29kZXIgYnV0DQo+IGVhY2ggb2YgdGhlbSBydW5zIGl0cyBvd24gRFNC
LCBhbmQgbm90aGluZyBndWFyYW50ZWVzIHRoYXQgdGhlDQo+IHNlY29uZGFyaWVzIGhhdmUgYXJt
ZWQgdGhlaXIgdXBkYXRlcyBiZWZvcmUgdGhlIHByaW1hcnkgcHVzaGVzLg0KPiANCj4gRG9uJ3Qg
dXNlIHRoZSB0cmFucyBwdXNoIG9uIGpvaW5lZCBwaXBlcyB1bnRpbCB0aGVpciBEU0JzIGFyZQ0K
PiBzeW5jaHJvbmlzZWQuIFRoZXkgdXNlIHRoZSBmcmFtZSBjaGFuZ2UgaGFuZGxpbmcgb2YgdGhl
IG9sZGVyDQo+IHBsYXRmb3JtcyBpbnN0ZWFkLg0KDQpZb3UgbmVlZCB0byBjaGFuZ2UgaW50ZWxf
cHNyX2VuYWJsZV9zb3VyY2UgYXMgd2VsbC4gRS5nIHRoaXMgY291bGQNCnNvbHZlIGl0Og0KDQot
CWlmIChIQVNfUFNSX1RSQU5TX1BVU0hfRlJBTUVfQ0hBTkdFKGRpc3BsYXkpKQ0KKwlpZiAoaW50
ZWxfcHNyX3VzZV90cmFuc19wdXNoKGNydGNfc3RhdGUpKQ0KIAkJaW50ZWxfdnJyX3Bzcl9mcmFt
ZV9jaGFuZ2VfZW5hYmxlKGNydGNfc3RhdGUpOw0KDQpCUiwNCkpvdW5pIEjDtmdhbmRlcg0KDQo+
IA0KPiB2MjogS2VlcCBQU1IgZW5hYmxlZCBhbmQgZGlzYWJsZSBvbmx5IHRoZSB0cmFucyBwdXNo
IChKb3VuaSkNCj4gDQo+IEZpeGVzOiA4MmEyNzM4MDJlMjkgKCJkcm0vaTkxNS9wc3I6IEFsbG93
IFBhbmVsIFJlcGxheSBhbmQgUFNSMiB3aXRoDQo+IGpvaW5lciIpDQo+IFNpZ25lZC1vZmYtYnk6
IE1pa2EgS2Fob2xhIDxtaWthLmthaG9sYUBpbnRlbC5jb20+DQo+IC0tLQ0KPiDCoGRyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMgfCA0ICsrKysNCj4gwqBkcml2ZXJzL2dw
dS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Zyci5jIHwgMyArKy0NCj4gwqAyIGZpbGVzIGNoYW5n
ZWQsIDYgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gYi9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+IGluZGV4IDM3Y2E4ZGFlMWIyYi4uZDY5Yzkx
MTgzNjI4IDEwMDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVs
X3Bzci5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMN
Cj4gQEAgLTQ4MTMsNiArNDgxMywxMCBAQCBib29sIGludGVsX3Bzcl91c2VfdHJhbnNfcHVzaChj
b25zdCBzdHJ1Y3QNCj4gaW50ZWxfY3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSkNCj4gwqB7DQo+IMKg
CXN0cnVjdCBpbnRlbF9kaXNwbGF5ICpkaXNwbGF5ID0NCj4gdG9faW50ZWxfZGlzcGxheShjcnRj
X3N0YXRlKTsNCj4gwqANCj4gKwkvKiBGSVhNRSB0aGUgRFNCcyBvZiB0aGUgam9pbmVkIHBpcGVz
IGFyZSBub3Qgc3luY2hyb25pemVkDQo+IGZvciB0aGUgdHJhbnMgcHVzaCAqLw0KPiArCWlmIChj
cnRjX3N0YXRlLT5qb2luZXJfcGlwZXMpDQo+ICsJCXJldHVybiBmYWxzZTsNCj4gKw0KPiDCoAly
ZXR1cm4gSEFTX1BTUl9UUkFOU19QVVNIX0ZSQU1FX0NIQU5HRShkaXNwbGF5KSAmJg0KPiBjcnRj
X3N0YXRlLT5oYXNfcHNyOw0KPiDCoH0NCj4gwqANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfdnJyLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX3Zyci5jDQo+IGluZGV4IDM0OWJkMzIyMDE4Ni4uMjgxMjllMmFhYmM2IDEw
MDY0NA0KPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Zyci5jDQo+
ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfdnJyLmMNCj4gQEAgLTc1
OSw3ICs3NTksOCBAQCBzdGF0aWMgdTMyIHRyYW5zX3Zycl9wdXNoKGNvbnN0IHN0cnVjdA0KPiBp
bnRlbF9jcnRjX3N0YXRlICpjcnRjX3N0YXRlLA0KPiDCoAlpZiAoc2VuZF9wdXNoKQ0KPiDCoAkJ
dHJhbnNfdnJyX3B1c2ggfD0gVFJBTlNfUFVTSF9TRU5EOw0KPiDCoA0KPiAtCWlmIChIQVNfUFNS
X1RSQU5TX1BVU0hfRlJBTUVfQ0hBTkdFKGRpc3BsYXkpKQ0KPiArCS8qIEpvaW5lZCBwaXBlcyBk
b24ndCB1c2UgdGhlIHRyYW5zIHB1c2gsIHNlZQ0KPiBpbnRlbF9wc3JfdXNlX3RyYW5zX3B1c2go
KSAqLw0KPiArCWlmIChIQVNfUFNSX1RSQU5TX1BVU0hfRlJBTUVfQ0hBTkdFKGRpc3BsYXkpICYm
ICFjcnRjX3N0YXRlLQ0KPiA+am9pbmVyX3BpcGVzKQ0KPiDCoAkJdHJhbnNfdnJyX3B1c2ggfD0g
TE5MX1RSQU5TX1BVU0hfUFNSX1BSX0VOOw0KPiDCoA0KPiDCoAlyZXR1cm4gdHJhbnNfdnJyX3B1
c2g7DQo=
