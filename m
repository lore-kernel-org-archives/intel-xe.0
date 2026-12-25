Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ACF6E606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 25 Dec 2026 01:40:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QsyYBkR6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6254210E231;
	Fri, 25 Dec 2026 01:40:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5766410E231
 for <intel-xe@lists.freedesktop.org>; Fri, 25 Dec 2026 01:40:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798162821; x=1829698821;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Xu3qgJR0UfqfoVIoUXJRxng+3gbzLLsN974C3uI12aM=;
 b=QsyYBkR6ns4IZPVXDIxdAbNqY4ZiY/NviZw/OXUTWdphkWjKKtAIbDj6
 CruT0b/69GQriF8cbViM6xbXt8gDBp87Rxf5HboHb8Ocis2TtJGvFCpkD
 oc0OlQcKzhBnKBLmZyYaGvjoEI87FOlHFmEoZC6TK7cN/HMLDwHNGrT+Z
 WniHC6tTr9c1QVuIee+GRnmLELvMWTIRwp10RI6yqE6hwkW9BdMEbqOPy
 9+RlAPthkxcLSG7XS34DTw/Hfb8iTB+KH4foPTQ3rPDZEqf9SK6zf5Q5G
 fhqOXS+beXsrr4eYoi08GYHIsQVKw5mBh5GnZ/I4e8iOrIogm1/oLpbFe Q==;
X-CSE-ConnectionGUID: NrMbuSnmQk2KCVT5guErWA==
X-CSE-MsgGUID: Ck8n3vQaTueDo+uVonMs+g==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="6866536"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="6866536"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 17:40:21 -0800
X-CSE-ConnectionGUID: FjcXX+jxTrWyEevvoehMQw==
X-CSE-MsgGUID: +7ra4rM1QN2lQowm2Wf2YQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; d="scan'208";a="19353963"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa005.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 17:40:21 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 17:40:20 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 17:40:20 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.59) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 17:40:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rNJEkk1FmGAX2mrvXahTrTqjksS+kZaX0GQDmleuzqiYQ4xki3ApF5yxrR2AOn5GgFjdaR9sA2QgnTMqTzz27xx2i7PucDISNtquFK82oimdfezGoV6cNNvlrcmlWm7hIU7T7+fmEUrhoZljufqZ2fvIYO7TnrJ8o2jB2heAYsz5N12E/VcylPJ9hlCK0fzip/rAc30LpD4i6zKOKe1PmsnqbNDMS5Tm+hhqPf9p3v3me6x3J1JIdTwp1ln/fX4BPddh/b8EQ160nct9t2YBO2fAl3ta3R2tvowgDt1piikyzthg4CBRE7/QbxCx5VN1yDbNWiMW5sG/lMpte1bNYg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Xu3qgJR0UfqfoVIoUXJRxng+3gbzLLsN974C3uI12aM=;
 b=koWHdnNYC9jLsCN9yeTJbaE1hPIfdECvAyj8izSOvVQ1CQUoe2+EYAbI6MN0wQSRJdF6Uqsws6EpzDGfwJsDYlYkQmVVttBXaYc000BhrA/rr8b7mH7dwrY1CWKWAhTbk+dhe25nEnfFiGDWWH8Je67JTI46a+lz7FN7IAS9JMMBBuIDaahMabstd8Rcc2LFQLRGm7vYh7C4NdRQP3nE3Ka+4ejMOsJqNxcGxQYJzC9UVgbolf8+/3/3r/ea8vPxqVmWAlwwpGrgyw/CsWbgYaPSYg9jQsu7FN5Rd3M4bm98PgjefG1cTJl4r0hrNyILmnL27/cFLmlrwGKdUgS4XA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB5456.namprd11.prod.outlook.com (2603:10b6:5:39c::14)
 by DS0PR11MB7904.namprd11.prod.outlook.com (2603:10b6:8:f8::8) with Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.755.12; Fri, 25 Dec 2026 01:40:17 +0000
Received: from DM4PR11MB5456.namprd11.prod.outlook.com
 ([fe80::62e5:4a7c:f965:9082]) by DM4PR11MB5456.namprd11.prod.outlook.com
 ([fe80::62e5:4a7c:f965:9082%5]) with mapi id 15.21.0731.011; Fri, 25 Dec 2026
 01:40:17 +0000
From: "Lin, Shuicheng" <shuicheng.lin@intel.com>
To: "Nguyen, Brian3" <brian3.nguyen@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: =?utf-8?B?UkU6IOKclyBYZS5DSS5GVUxMOiBmYWlsdXJlIGZvciBkcm0veGU6IERlY291?=
 =?utf-8?Q?ple_TLB_invalidations_from_GT_topology_(rev2)?=
Thread-Topic: =?utf-8?B?4pyXIFhlLkNJLkZVTEw6IGZhaWx1cmUgZm9yIGRybS94ZTogRGVjb3VwbGUg?=
 =?utf-8?Q?TLB_invalidations_from_GT_topology_(rev2)?=
Thread-Index: AQHdifKboztfVS1ntkOeruqY9LTRVrddLgoAgA/Yd/A=
Date: Fri, 25 Dec 2026 01:40:17 +0000
Message-ID: <DM4PR11MB54569E53066779D7E64D75F8EA25A@DM4PR11MB5456.namprd11.prod.outlook.com>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <179705027214.12274.14648102824830450270@d490b13fa482>
 <ed5bc6a1-f662-48cb-86e1-2bccb6964729@intel.com>
In-Reply-To: <ed5bc6a1-f662-48cb-86e1-2bccb6964729@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB5456:EE_|DS0PR11MB7904:EE_
x-ms-office365-filtering-correlation-id: ba862c4a-c195-477b-47fc-08df62280785
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|1800799024|23010399003|366016|56012099006|5023799004|11063799006|4143699003|13003099007|38070700021|18002099003|22082099003|261021135927099003|261022113327099003|261028144727099003|261026135527099003|261026121527099003|261022075727099003|261026140227099003|261022105027099003|261026130827099003|261022115727099003|261021133027099003|261021130227099003|261102123227099003|261021123027099003|261009223027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: Mi5nPKYFUjw5uHxI6D8Yd8SQAG/o0/5szooxLHygNHtZkB3W7kI66gXC1veql9h06ClWv3QZCtYtGJsOf93xt9MjYPP0/KVRk+3IwjqkgZt3/v9ZHwMKuJO1M+MiGFBGBmw93c/t6eP13StTbreU+ddL+MrnSdYEyvKZ+xEGGunKEKptOp7ZdwYh8H+InZFLcfyvyJi+hI128iyJT647Hb/4Qg7HvHL08Szz53EtEJahxOhFtdb0tN54kXqJYVivNFnRH4FpKMYJViegUh5n8AYMP8xpUYfECtJZt4p8gPjCKWrHXecjY87Izb/LMo9LJeTZFV7WoQm9iL4+siN8Od96R5y6VR92LanJh3sdbQi28cgK3vY9l7tXX28+GMOUthkBWLCB8C8xC3d0bj95+tS4SDsc6HCJ6ZPfanI6uk+hkxbUYsFoeZhXmSFhWnVh4SshA2Klx4dca7TUxcLQSWSL9ESgjYQcMy34XSsRkDOfDKDu/8u4udOywSec76XI7Pg3NhxKp2joi99CIaBLkQjzB26dOUxiVY90LLfyb0BmBAgMJ6CxhuDJ9f7xyjdc5MAL9MPTzeptYTvvcqhdQoaAynQjXU1KV+DuA1+fzDf3yuOw4E3ufBgBOaeAje8lEJjGVu7uLikBi443djMJJqenlqt+S61K/UeujOU3kPg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB5456.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(1800799024)(23010399003)(366016)(56012099006)(5023799004)(11063799006)(4143699003)(13003099007)(38070700021)(18002099003)(22082099003)(261021135927099003)(261022113327099003)(261028144727099003)(261026135527099003)(261026121527099003)(261022075727099003)(261026140227099003)(261022105027099003)(261026130827099003)(261022115727099003)(261021133027099003)(261021130227099003)(261102123227099003)(261021123027099003)(261009223027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Q2N0STdvbXJSNFNmalBKTkN1QWp0VTJzMWhPKzNNV3BWZGZaSlcwV253dXh4?=
 =?utf-8?B?K3hXTWRsTkhUNlJBZkU5Zlk4OERzV1h6MXByd2Fmc2R5aXNOT0c4bjVpYWJ4?=
 =?utf-8?B?WDZERXQvOWoyR3g3MGdoRUtOcFZIenBickxyK2pPRzJtSnVQbVg2amJiaVpJ?=
 =?utf-8?B?bGhwdlBYUmkyYlhpdWNWc1pTYlgxZkJaTkVZYzBTSGJiQmxJY2FlZG1WSWV5?=
 =?utf-8?B?SHhFbkp6NmovYTZZc3lueGE3RlJ5SFZ3MEozY1FneGJnUVFMbU5mMi9hZDdW?=
 =?utf-8?B?NVNzRDdrayttRFNWRnlFTm92TlZvdUtVU3JYVHpxS0ZjTzFVWTk3TXl5OGU5?=
 =?utf-8?B?WEFNRjhsUW9KTXBZR3d0emQyR2syOWlQYjJJcHBFcHBjeE5iQlUrbWJUZVB2?=
 =?utf-8?B?ZEVvaXNLalVaL1JxVmcvaGtMUy8wSERjcXhxYlZLZjN1Y0NlMGdsZ1had2pM?=
 =?utf-8?B?YjJlNElSUmRRS2F3My9jNVJqcml4Z0tyYVBBeXhZTWJYZ2c5bi9JMDdmY3NR?=
 =?utf-8?B?R0tKLzNkazBVdzkxNWtyTysyZU1rMDhTRDZMZktueXYydm5mVkpTK1pBR2pE?=
 =?utf-8?B?V1ZuUjNyZnVlUVBYZTkrdnY0T0VWRXBoeURnaGVBVlo0Yms4aG5kUSszTjdT?=
 =?utf-8?B?TzM0c290U1ZUQmVxUVRzUGxyU0dVMytlS1Q3ZkYwRFB0aWFLVVduVy8vcGdz?=
 =?utf-8?B?VFBFcU9LbnZtZjdGanhuVVVGdXFCMS9zdUFrNUVVbU1XVVhSdGdRRnR0ZWlv?=
 =?utf-8?B?SlRMUlFMV1BuTitQR0NuS3F3WWY2enB5K0ZTaFBWa1Z6UEFRMDMvT0tVcGdN?=
 =?utf-8?B?TFY2c1lEMWRYS1V0YVA4TzhmTFdWdHdSMmdmYUEwYjZId3ZLT1Q5QkxLNHBB?=
 =?utf-8?B?N0t5TVE1c1JERWhodm9vWEFibFJGNDZVODA4cWNQakZ3WkUyRE1kM050T2U5?=
 =?utf-8?B?MkNxY3FpRDFLalFJTTNUWWNwL2o3MFc4Z0RuTTZaNVdqUVd3ejAxenFRTEow?=
 =?utf-8?B?WWFndzJUVnBRaW9NcERrcDNGMHZPM3FOa3hlSnVZdG12bWU4YlFHQ2NWVkJu?=
 =?utf-8?B?QWhMcXMrVVczeVUzK2srTlFHREJWNklDSzk3dTJWRTFienRqelI4MU8wbU4w?=
 =?utf-8?B?MEdkZHZDZVpRSkEzZkw2K1UvSWFHZTdkbEVrN0JsZlQvb0hUNTl6cWFPeHpk?=
 =?utf-8?B?TlJISHpLRzZlaWwxQlhnMTdOeTVrU0d0WEhURVBJSTBWVTdNdDFIZVRsajd4?=
 =?utf-8?B?YXVXY011UURqT0NsdnpUN0U3NGMwUFA3Z0ZlcXI3N0dkMVZ6RU9vUzVEbUJB?=
 =?utf-8?B?bmQ3UHFlSVFuczhBd3o1Tm9SdUZoTDd6ZnlIdDZ5TEVJQ3R5anRsQjV1a1o5?=
 =?utf-8?B?djJHcFRYWExDUjNhelFKTURmbXB4LzJsS1o5ZWlmLzFWOU5vTFNwcUxqSHNG?=
 =?utf-8?B?YitYOGdDcmdmRlJOc1JDM3RONktobnVUcnVSNXljUExvd3dndzFzb3NUV3hq?=
 =?utf-8?B?NENuRmIraVNwSUxBNFFXTHRUSnh6NmNaOTAwM2FyUHFyTUJCNzVGK3NOU2py?=
 =?utf-8?B?b3ExL0VQb0I4M1hlUFA3NENJelpwQXFiUkpOU3o5VmMvdTY4OEJrNzk3NTJq?=
 =?utf-8?B?WUlnTEE0V0J2WmJ6aFRNN3RJbEZTVktKVC9IV3hTRWoxTjl6Zm45UHRmai9q?=
 =?utf-8?B?M3RhMWsxOTBYM2pYWk42Skpld1NwK2lyb0lVWGVBdDUyMEVsNk05N29TN3Nr?=
 =?utf-8?B?QTdsanlKNzNhZzdFaXlaVjkwL0ZDeUdmd05Va1ZwZGwrNnhOMWdra3gwSXFi?=
 =?utf-8?B?T0hUcFFGQy81THd5L2dsczR2S2NxQmdLSmFxaUh3WFc3ckRxMDV0anhEbFlT?=
 =?utf-8?B?QU9JdUo5d2NmZlJlbU1VcjhSaHZ4UFg0Tzc1UmY1MXhrbW5tMEVEdUEwd1hj?=
 =?utf-8?B?TWdiSXdzUVp3TFh4cTNHVS9mSGVLL2tRUllDSkcvLzRramhoL3h4MEpPZlZX?=
 =?utf-8?B?bHZHeU9hOE9ZT0xFUmwwQWJJWnh4RzJwVElRRCs1c1JVV0ExSS80WEtYSmFC?=
 =?utf-8?B?QlV3ZFI2Tmh5VjFlQnFyMThUWlFudmNGVXRlUVZ1UUJ2a2tvRkVYWjgxTmJa?=
 =?utf-8?B?YlJzQ0h3cXpHUmY4ZlVPOVJGR0EyTjFwN2krNm9sMmw4QVZ4WlRLbU8yVVd0?=
 =?utf-8?B?aVZ1MkRiRmxXdFlmOW1sSmRWd0xyUUErbmdWT2hjUFpuL0xQU3RkV1lhY2x2?=
 =?utf-8?B?dUxOVGhrNkxaSzhndTBrYVpsUGk2SVVRTk1rT0dsM09KNVJQalA4a1d0OSt6?=
 =?utf-8?B?YzRFWUgrUzg2ZnRKbXdsSTFYaFp5bGpHNHdoTklzMUp4N3ZxSnBkZz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Q8qBdl4J44jyT4qfReRA41xUBx4q7LIbGq8Hs3eaK9xPop2UwTmuba/v+Q4lD7zDn2RhX0DFBNH6gjsTij5Wqq8fwFdR9HdgJfrsiboBXuxJjFGViKO/PfAmlyVsf+lQ6KHqRhc1D7S3wYNwYjTKN/+4JK5n7an3/iMcBBS9OHcCk2eYyD41qr08U0olHNe1LmZ/2AdoMKOyZ1cwf4rsWbj8gprdEVRrucPi/oPy0tR9xbVP9cgJhqMIPmSf+TnKWycUbRiRrg5uH69Wrphwi02joyphvV2l32it6CSRMJP4HFQizoi6bh4K2LiCgV1bwNUSOC+sitIgfgD++r6bnQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB5456.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ba862c4a-c195-477b-47fc-08df62280785
X-MS-Exchange-CrossTenant-originalarrivaltime: 25 Dec 2026 01:40:17.4255 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8gYe/m54FiCn/cI0ctMkjfNhx3aztFHY9y2bOOxRYkg+XcZl0p3oukl6P/Os2pMcz2YvkdrKnkfO0FIXsTdT/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB7904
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
X-Spam-Status: No, score=-6.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,NORMAL_HTTP_TO_IP,NUMERIC_HTTP_ADDR,SPF_HELO_NONE,
	SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

QXMgZGlzY3Vzc2VkLCBsYXN0IHBhdGNoIGlzIGRyb3BwZWQuIFNpbmNlIGxhc3QgcGF0Y2ggZG9l
c24ndCBoYXZlIGZ1bmN0aW9uYWwgY2hhbmdlLCBzbyB0aGlzIENJIHJlc3VsdCBzdGlsbCBhcHBs
aWVzLg0KUHVzaGVkIHRvIGRybS14ZS1uZXh0LiBUaGFua3MgZm9yIHRoZSBwYXRjaGVzIGFuZCBy
ZXZpZXcuDQoNCkJlc3QgUmVnYXJkcw0KU2h1aWNoZW5nDQoNCk9uIFR1ZSwgRGVjIDE1LCAyMDI2
IDc6MTUgQU0gQnJpYW4gTmd1eWVuIHdyb3RlOg0KPiBUaGFua3MgZm9yIHRoZSByZXZpZXdzIQ0K
PiANCj4gT24gMTIvMTEvMjAyNiA4OjM3IFBNLCBQYXRjaHdvcmsgd3JvdGU6DQo+ID4gPT0gU2Vy
aWVzIERldGFpbHMgPT0NCj4gPg0KPiA+IFNlcmllczogZHJtL3hlOiBEZWNvdXBsZSBUTEIgaW52
YWxpZGF0aW9ucyBmcm9tIEdUIHRvcG9sb2d5IChyZXYyKQ0KPiA+IFVSTCAgIDogaHR0cHM6Ly9w
YXRjaHdvcmsuZnJlZWRlc2t0b3Aub3JnL3Nlcmllcy8xODExODkvDQo+ID4gU3RhdGUgOiBmYWls
dXJlDQo+ID4NCj4gPiA9PSBTdW1tYXJ5ID09DQo+ID4NCj4gPiBDSSBCdWcgTG9nIC0gY2hhbmdl
cyBmcm9tDQo+ID4geGUtNjM0Mi0wMTQ3YjhjOTBhOTQ4ODA1NmFhNTRhNmRiOWY2OTNiYjgyMDEy
Y2FjX0ZVTEwgLT4NCj4gPiB4ZS1wdy0xODExODl2Ml9GVUxMDQo+ID4gPT09PT09PT09PT09PT09
PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PT09PQ0KPiA+DQo+ID4gU3VtbWFyeQ0K
PiA+IC0tLS0tLS0NCj4gPg0KPiA+ICAgKipGQUlMVVJFKioNCj4gPg0KPiA+ICAgU2VyaW91cyB1
bmtub3duIGNoYW5nZXMgY29taW5nIHdpdGggeGUtcHctMTgxMTg5djJfRlVMTCBhYnNvbHV0ZWx5
DQo+IG5lZWQgdG8gYmUNCj4gPiAgIHZlcmlmaWVkIG1hbnVhbGx5Lg0KPiA+DQo+ID4gICBJZiB5
b3UgdGhpbmsgdGhlIHJlcG9ydGVkIGNoYW5nZXMgaGF2ZSBub3RoaW5nIHRvIGRvIHdpdGggdGhl
IGNoYW5nZXMNCj4gPiAgIGludHJvZHVjZWQgaW4geGUtcHctMTgxMTg5djJfRlVMTCwgcGxlYXNl
IG5vdGlmeSB5b3VyIGJ1ZyB0ZWFtIChJOTE1LWNpLQ0KPiBpbmZyYUBsaXN0cy5mcmVlZGVza3Rv
cC5vcmcpIHRvIGFsbG93IHRoZW0NCj4gPiAgIHRvIGRvY3VtZW50IHRoaXMgbmV3IGZhaWx1cmUg
bW9kZSwgd2hpY2ggd2lsbCByZWR1Y2UgZmFsc2UgcG9zaXRpdmVzIGluIENJLg0KPiA+DQo+ID4N
Cj4gPg0KPiA+IFBhcnRpY2lwYXRpbmcgaG9zdHMgKDMgLT4gMykNCj4gPiAtLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0NCj4gPg0KPiA+ICAgTm8gY2hhbmdlcyBpbiBwYXJ0aWNpcGF0aW5n
IGhvc3RzDQo+ID4NCj4gPiBQb3NzaWJsZSBuZXcgaXNzdWVzDQo+ID4gLS0tLS0tLS0tLS0tLS0t
LS0tLQ0KPiA+DQo+ID4gICBIZXJlIGFyZSB0aGUgdW5rbm93biBjaGFuZ2VzIHRoYXQgbWF5IGhh
dmUgYmVlbiBpbnRyb2R1Y2VkIGluIHhlLXB3LQ0KPiAxODExODl2Ml9GVUxMOg0KPiA+DQo+ID4g
IyMjIElHVCBjaGFuZ2VzICMjIw0KPiA+DQo+ID4gIyMjIyBQb3NzaWJsZSByZWdyZXNzaW9ucyAj
IyMjDQo+ID4NCj4gDQo+IFRoZXNlIGlzc3VlcyBzaG91bGQgbm90IGJlIHJlbGF0ZWQgdG8gdGhp
cyBwYXRjaHNldC4gTm9uZSBvZiB0aGUgZXJyb3JzIGFwcGVhcg0KPiB0byBpbnZvbHZlIHRoZSBz
cGVjaWZpYyBUTEIgaW52YWxpZGF0aW9uIHdvcmtmbG93cyB0aGlzIHBhdGNoc2V0IHRhcmdldHMu
DQo+IA0KPiA+ICAgKiBpZ3RAa21zX2N1cnNvcl9sZWdhY3lAZm9ya2VkLW1vdmU6DQo+ID4gICAg
IC0gc2hhcmQtYm1nOiAgICAgICAgICBbUEFTU11bMV0gLT4gW0FCT1JUXVsyXSArMiBvdGhlciB0
ZXN0cyBhYm9ydA0KPiA+ICAgIFsxXTogaHR0cHM6Ly9pbnRlbC1nZngtY2kuMDEub3JnL3RyZWUv
aW50ZWwteGUveGUtNjM0Mi0NCj4gMDE0N2I4YzkwYTk0ODgwNTZhYTU0YTZkYjlmNjkzYmI4MjAx
MmNhYy9zaGFyZC1ibWctDQo+IDQvaWd0QGttc19jdXJzb3JfbGVnYWN5QGZvcmtlZC1tb3ZlLmh0
bWwNCj4gPiAgICBbMl06DQo+ID4gaHR0cHM6Ly9pbnRlbC1nZngtY2kuMDEub3JnL3RyZWUvaW50
ZWwteGUveGUtcHctMTgxMTg5djIvc2hhcmQtYm1nLTUvaQ0KPiA+IGd0QGttc19jdXJzb3JfbGVn
YWN5QGZvcmtlZC1tb3ZlLmh0bWwNCj4gPg0KPiANCj4gTm8gUFBHVFQgcmVsYXRlZCBUTEIgaW52
YWxpZGF0aW9uIG9wZXJhdGlvbiBoZXJlLiBGYWlsdXJlIGlzIEdQVSB3ZWRnZWQgZHVlDQo+IHRv
IHNvbWUgRlcgd29ya2Zsb3cuDQo+IA0KPiA+ICAgKiBpZ3RAa21zX3BtX2JhY2tsaWdodEBmYWRl
LXdpdGgtZHBtczoNCj4gPiAgICAgLSBzaGFyZC1sbmw6ICAgICAgICAgIFtQQVNTXVszXSAtPiBb
U0tJUF1bNF0NCj4gPiAgICBbM106IGh0dHBzOi8vaW50ZWwtZ2Z4LWNpLjAxLm9yZy90cmVlL2lu
dGVsLXhlL3hlLTYzNDItDQo+IDAxNDdiOGM5MGE5NDg4MDU2YWE1NGE2ZGI5ZjY5M2JiODIwMTJj
YWMvc2hhcmQtbG5sLQ0KPiA2L2lndEBrbXNfcG1fYmFja2xpZ2h0QGZhZGUtd2l0aC1kcG1zLmh0
bWwNCj4gPiAgICBbNF06DQo+ID4gaHR0cHM6Ly9pbnRlbC1nZngtY2kuMDEub3JnL3RyZWUvaW50
ZWwteGUveGUtcHctMTgxMTg5djIvc2hhcmQtbG5sLTMvaQ0KPiA+IGd0QGttc19wbV9iYWNrbGln
aHRAZmFkZS13aXRoLWRwbXMuaHRtbA0KPiA+DQo+IA0KPiBMb29rcyBsaWtlIGEgcGVyaW9kaWMg
aXNzdWUgcG90ZW50aWFsbHkgWzFdLCBub3QgcmVsYXRlZC4NCj4gWzFdIGh0dHBzOi8vZ2l0bGFi
LmZyZWVkZXNrdG9wLm9yZy9kcm0veGUva2VybmVsLy0vd29ya19pdGVtcy85NDQ1DQo+IA0KPiA+
ICAgKiBpZ3RAeGVfZXhlY19iYXNpY0BtYW55LWV4ZWNxdWV1ZXMtbWFueS12bS1yZWJpbmRAdmVj
czA6DQo+ID4gICAgIC0gc2hhcmQtYm1nOiAgICAgICAgICBbUEFTU11bNV0gLT4gW0RNRVNHLVdB
Uk5dWzZdICsxNCBvdGhlciB0ZXN0cyBkbWVzZy0NCj4gd2Fybg0KPiA+ICAgIFs1XTogaHR0cHM6
Ly9pbnRlbC1nZngtY2kuMDEub3JnL3RyZWUvaW50ZWwteGUveGUtNjM0Mi0NCj4gMDE0N2I4Yzkw
YTk0ODgwNTZhYTU0YTZkYjlmNjkzYmI4MjAxMmNhYy9zaGFyZC1ibWctDQo+IDcvaWd0QHhlX2V4
ZWNfYmFzaWNAbWFueS1leGVjcXVldWVzLW1hbnktdm0tcmViaW5kQHZlY3MwLmh0bWwNCj4gPiAg
ICBbNl06DQo+ID4gaHR0cHM6Ly9pbnRlbC1nZngtY2kuMDEub3JnL3RyZWUvaW50ZWwteGUveGUt
cHctMTgxMTg5djIvc2hhcmQtYm1nLTMvaQ0KPiA+IGd0QHhlX2V4ZWNfYmFzaWNAbWFueS1leGVj
cXVldWVzLW1hbnktdm0tcmViaW5kQHZlY3MwLmh0bWwNCj4gPg0KPiA+ICAgKiBpZ3RAeGVfZXhl
Y19zeXN0ZW1fYWxsb2NhdG9yQG1hbnktNjRrLW5ldzoNCj4gPiAgICAgLSBzaGFyZC1ibWc6ICAg
ICAgICAgIFtQQVNTXVs3XSAtPiBbRE1FU0ctRkFJTF1bOF0gKzEgb3RoZXIgdGVzdCBkbWVzZy1m
YWlsDQo+ID4gICAgWzddOiBodHRwczovL2ludGVsLWdmeC1jaS4wMS5vcmcvdHJlZS9pbnRlbC14
ZS94ZS02MzQyLQ0KPiAwMTQ3YjhjOTBhOTQ4ODA1NmFhNTRhNmRiOWY2OTNiYjgyMDEyY2FjL3No
YXJkLWJtZy0NCj4gNy9pZ3RAeGVfZXhlY19zeXN0ZW1fYWxsb2NhdG9yQG1hbnktNjRrLW5ldy5o
dG1sDQo+ID4gICAgWzhdOg0KPiA+IGh0dHBzOi8vaW50ZWwtZ2Z4LWNpLjAxLm9yZy90cmVlL2lu
dGVsLXhlL3hlLXB3LTE4MTE4OXYyL3NoYXJkLWJtZy0zL2kNCj4gPiBndEB4ZV9leGVjX3N5c3Rl
bV9hbGxvY2F0b3JAbWFueS02NGstbmV3Lmh0bWwNCj4gPg0KPiANCj4gQm90aCBhcmUgc3VzcGVj
dGVkIHRvIGJlIHJlbGF0ZWQgdG8gc2FtZSBpc3N1ZSBbMl0sIGJ1dCBub3RoaW5nIHJlbGF0ZWQg
dG8gdGhpcw0KPiBzZXJpZXMuDQo+IA0KPiBbMl0gaHR0cHM6Ly9naXRsYWIuZnJlZWRlc2t0b3Au
b3JnL2RybS94ZS9rZXJuZWwvLS93b3JrX2l0ZW1zLzk2NDYNCj4gDQo+ID4gICAqIGlndEB4ZV9z
cmlvdl92cmFtQHZmLWFjY2Vzcy1hZnRlci1yZXNpemUtdXA6DQo+ID4gICAgIC0gc2hhcmQtYm1n
OiAgICAgICAgICBOT1RSVU4gLT4gW0FCT1JUXVs5XSArMiBvdGhlciB0ZXN0cyBhYm9ydA0KPiA+
ICAgIFs5XToNCj4gPiBodHRwczovL2ludGVsLWdmeC1jaS4wMS5vcmcvdHJlZS9pbnRlbC14ZS94
ZS1wdy0xODExODl2Mi9zaGFyZC1ibWctOC9pDQo+ID4gZ3RAeGVfc3Jpb3ZfdnJhbUB2Zi1hY2Nl
c3MtYWZ0ZXItcmVzaXplLXVwLmh0bWwNCj4gPg0KPiANCj4gS25vd24gaXNzdWUsIHRoaXMgZmFp
bHVyZSBzaG91bGQgZml4ZWQgd2l0aCByZWNlbnQgZHJtLXRpcDoNCj4gOWQ5ZjQyOWVkNjM4IGRy
bS94ZS9od21vbjogUmVtb3ZlIHJlZ2lzdHJhdGlvbl9sb2NrDQo+IA0KPiBTbyB0aGlzIHBhdGNo
c2V0IHNlZW1zIGdvb2QgdG8gbWVyZ2UsIGV4Y2VwdCBmb3IgdGhlIGxhc3QgcGF0Y2ggLCB3aGlj
aCB3ZQ0KPiBhZ3JlZWQgdG8gZHJvcC4NCj4gSG9waW5nIHNpbmNlIHRoZXJlIHdhcyBubyBjYWxs
ZXIsIHdlIGNhbiBzdGlsbCBjb25zaWRlciB0aGlzIENJIGN5Y2xlIHRvIGJlIHZhbGlkDQo+IGJ1
dCBpZiBhbm90aGVyIENJIGN5Y2xlIGlzIHByZWZlcnJlZCwgSSBjYW4gcHVzaCBhbm90aGVyIHJl
diB3aXRoIHRoZSBkcm9wcGVkDQo+IHBhdGNoLg0KPiANCj4gQnJpYW4NCj4gDQo+IC4uLg0KPiA+
DQo+ID4gQnVpbGQgY2hhbmdlcw0KPiA+IC0tLS0tLS0tLS0tLS0NCj4gPg0KPiA+ICAgKiBMaW51
eDogeGUtNjM0Mi0wMTQ3YjhjOTBhOTQ4ODA1NmFhNTRhNmRiOWY2OTNiYjgyMDEyY2FjIC0+DQo+
ID4geGUtcHctMTgxMTg5djINCj4gPg0KPiA+ICAgSUdUXzkyMzQ6IDkyMzQNCj4gPiAgIHhlLTYz
NDItMDE0N2I4YzkwYTk0ODgwNTZhYTU0YTZkYjlmNjkzYmI4MjAxMmNhYzoNCj4gMDE0N2I4Yzkw
YTk0ODgwNTZhYTU0YTZkYjlmNjkzYmI4MjAxMmNhYw0KPiA+ICAgeGUtcHctMTgxMTg5djI6IDE4
MTE4OXYyDQo+ID4NCj4gPiA9PSBMb2dzID09DQo+ID4NCj4gPiBGb3IgbW9yZSBkZXRhaWxzIHNl
ZToNCj4gPiBodHRwczovL2ludGVsLWdmeC1jaS4wMS5vcmcvdHJlZS9pbnRlbC14ZS94ZS1wdy0x
ODExODl2Mi9pbmRleC5odG1sDQoNCg==
