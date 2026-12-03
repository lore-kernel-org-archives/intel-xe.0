Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 96F7C606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 07:32:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Gid4HWxe
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 58285898C4;
	Thu,  3 Dec 2026 07:32:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5962B10E13B;
 Thu,  3 Dec 2026 07:32:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796283168; x=1827819168;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=kpKabevbt3j7ZaymBTIaH+PMPcCn7ae6IDyeHL+U2N4=;
 b=Gid4HWxeKugyVTdrQ9RmK7m4ftfu/QgSIk3KXCjyAJ8MhbTd1PfnuvP1
 VFwH9tH4rX1dsndev3x/EYs2JEGC2KeSUHkGuDROjpmqUeV5GjXrFyOAz
 m3wEdKyy9slWfw+3CL1qsIBvh2fSt0OeOulqaq28dtm+RFarg3xP0Mud0
 kUs9CvRFSw4krtCGgezArWsymdozd12JPBSKiZIKQCGwuZxQEabdRjoE6
 bptVpQzgt+7MXpOZFFHv9X6IGOPvRZnzATd6nedAvSSVAF2fpkZYnGAFl
 3p/ftAuGMNMhoYldySSLz6eVbY3KrcaWUYnNLbZ4bV/nk2uICOHSibioQ Q==;
X-CSE-ConnectionGUID: zplA7yNaTMucm0O+SWp7jA==
X-CSE-MsgGUID: G1A36W/jS/Wdtj2bBav7lw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5147206"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5147206"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:32:48 -0800
X-CSE-ConnectionGUID: e2XdWxmkSveJw4sB8Mxfzg==
X-CSE-MsgGUID: efHzXD+0Rt2jgxe9Z/FFCA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="14253807"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 23:32:48 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:32:47 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 23:32:47 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.24) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 23:32:47 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=b5a+xHqw8YL8wRB2e53qxHSQEFfcF1FRsNuekclPuF3uU27ZHaBc/6SRxibGxdf/viUdq4lRH76vsbdWZn5smeWNtnqXITDzOtzVCttsBzH1H5rbc2hhqyV+idER3JXrJnVodjOpaE9Jd3u+SpLYrJB9nEH971JCVbBjsMhGuIoBRirSEoMpT6QdLk8SxR0mmqyzL2woOzWDB26K29yh4G8v1OKuisbC2HBVGCQaK+oGgsnc8VPmQ7/nSRwaEqZRS4ifI4i2sdxxXbHDi5LXiL14+IZ1XiQz+CcRUtOH7rzjIk9MHzdhGFUAkVTz25q2eutHUg59QDU8KSP4kLPLIg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=kpKabevbt3j7ZaymBTIaH+PMPcCn7ae6IDyeHL+U2N4=;
 b=WRlgC/McN7lngLvp05gN5LuXqBBWM6yxMVhypOkIGVPhdiXK/l+rganGer9db2ePuKoVH+9YRE7ZeBaohethXQ9Tzr8q9enMi3Q6guabaEgAMXElPZhjWTgBfN6Y56WLixW3tkxehj/+4bkET6z/+dNd+xS3zRd1cmvv+csn9SSzl9kazcRbgVq+KIGmg9bYo1ANi+2u16KTi3guNgA49JH/5HKeTNDA5BJGWWoA9pA2jCY+C2lKfMlflGnSpPnq3ZLZdiqKYLKO0RnorSAIEqBqktau7QGxmtYCDaHUrYdCxGk6S8nTyjBfUqrBWhEHqIG19PJ7Zue1nh1Mpf49bQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 PH0PR11MB5901.namprd11.prod.outlook.com (2603:10b6:510:143::11) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 07:32:44 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 07:32:43 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Lee,
 Shawn C" <shawn.c.lee@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>
CC: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
Subject: Re: [PATCH v2] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
 time
Thread-Topic: [PATCH v2] drm/i915/alpm: Fix tCDS multiplier in AUX-less wake
 time
Thread-Index: AQHdgtzA+PH6xiJe0kyZGHluVlt0r7dK014AgAAO/gCAAAjbAA==
Date: Thu, 3 Dec 2026 07:32:42 +0000
Message-ID: <4164b57d4669c0ed905b97ea9c36d66eacdd2de7.camel@intel.com>
References: <20261203034645.582597-1-shawn.c.lee@intel.com>
 <20261203041208.583013-1-shawn.c.lee@intel.com>
 <081499f6cd9d2c0281f82d286426adae9e11ca46.camel@intel.com>
 <CH0PR11MB5378532E39FD870AF51988EDA34B2@CH0PR11MB5378.namprd11.prod.outlook.com>
In-Reply-To: <CH0PR11MB5378532E39FD870AF51988EDA34B2@CH0PR11MB5378.namprd11.prod.outlook.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|PH0PR11MB5901:EE_
x-ms-office365-filtering-correlation-id: aec182df-1382-45e4-dc30-08df510f9e12
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|56012099006|261102123227099003|261022075727099003|261021121427099003|10067099003|261021123027099003|261009223027099003|11063799006|4143699003|6133799003;
x-microsoft-antispam-message-info: aXZyoiXMA67BJKT2op9qfw+f0XvAV5i67vHqlBtXH7oYs0xZMRZC/5n0/P0VE23VBKdQfh93RJDseBJizd2z35hSnMZ5/BpZtsb9AA6tMSRx+lezYiXDhhVClaZ7dni2GqX/LoNbglSlZ2avlxh8Vm372uxtgTEoqK9x5fGOBIQFjz+mgIEoawWpoFrOrR8q4fxdc4qEoWhj5rfMF6xPF2OfBzejdIY02YMYCodA2RXhqQrhTiq0zbhIFmtpAQw8GHZzdS5wPbw4rCL/zVjvGAByTvJUIrLftl3Fg2c8TLrnbfAIJ48jLalYGeaZkPGG7iOPdAMwEsdqVxWW/b1DB6HLnwvb82QmL1xqI2rlq5noIGdIF/9omZDrAJeed3zCWG1n9m7ZejaWVFFnTeT5QkuGBofvojQWzY241Oyj5PzgzEwir9hTP/tHE6QoalZ9Iq8Hmq+JerQOu+YRcJlJwCXQ6xcnpmkAFVNpau+7qxgoIX/ty0OO1Qyvp8nqYzrdKcaleMuq7+ITCUypDOu5ipEktY7hnP9/aHIcXIcwPbnOfXPZV6zfLwlzSkU9yO+1wR3Pd7wdARr8pBSsK6MSTVNTYMPPtjqIB90kVc5WNLC17iJpPf6Eap2lbCVveXmwCXiHEzEe5FgIqzLuk+5d0BWgx1kUOVvIUYqBJ7tSCsEZXZc1fVA2s3S3KAOyjAdnJoZhv4+jToE9KSV2qs8E+Q==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(56012099006)(261102123227099003)(261022075727099003)(261021121427099003)(10067099003)(261021123027099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?WmRMT1lBWjR3eXMwRWs2TS93MTRIWlJ1ZURwa2I2TEkvSUorYkhJczZZNUxa?=
 =?utf-8?B?Zit1QnVYTDJaRlJEU0M2RlRQMVJGN1VpeHlUQ05telMraC9OTlFWNzZGUGJQ?=
 =?utf-8?B?LzFXL2l3aFdrdWRuNndWY0x5QTZ4K0d6SlpaSzlXTkduWEJ5S09OYTRPcEZu?=
 =?utf-8?B?UThqY09zbkQvcVo1WGxpM1lNOXRWM2ZPZVM2SjJxN0tVUC96T2RoMTl6VDFS?=
 =?utf-8?B?OU82NmMvT3krMEgydmtyYjZqQUdEdXQrRldLRk96TEJmVzg4Q056TGRkUFl6?=
 =?utf-8?B?bXlIYmlJMUVGWmh5YUtqT2E2ektyUEpWQjdDRWJGaG1oTTdGWmYrc3ZGOHcz?=
 =?utf-8?B?R3E5SU5EbmRaN2VsbGpjcUlrRFc1OG5sYmI4LzgvVjAwNEptRmNkbGNCWGp4?=
 =?utf-8?B?UzFtaThUUWdYT2JRUTVWV0Y5ZDVBcStvV1F3ajNadXZsVlhLNVVWY0w4Tzht?=
 =?utf-8?B?VG10UHZuS1BIVHh3RTU4RHVrVUlZZWU1ZHllcUV4NjVhWTJxZWN0SFA5K0t4?=
 =?utf-8?B?MXZST2oxSlRBWGsxOHN0TlBGRjRFekdaZHhVVk1pWEpoWDNCMWpRNlFLaE5Z?=
 =?utf-8?B?aU1XaHZDZGlkUVQvcFJ2M3hCWDh0aURFMnZtem1wYnFBY0F2MWxGaXFueHlk?=
 =?utf-8?B?TlpoclNKY2ZxWHRVMnNobzliN2ZyUThLYktJT01LVk9UQzVmK04rMVE1cmtk?=
 =?utf-8?B?c3krNkp2OFNESmxMdWxUaWM0TEQ1VmNXSlBicmZCd0U3VzhQZXV6YVRQU0tE?=
 =?utf-8?B?OS9IQnl2TVBnQWZ5eHdXWlFYdEZDTGdhYWFjSUhLbXU2cjFxZXp1a1VYOE1M?=
 =?utf-8?B?ODl2Rk5HOGRzT3R1ZXUwUEZQMjg2b243SlpYZEtEd3lMRVIrUmxoZ0wzOGpt?=
 =?utf-8?B?V1JEdzZBOWV1TkZkdVdHZlhGbWx1Rk80RHpjcFRscW9UMjZ5VVZDeGU4K0xS?=
 =?utf-8?B?NThtVHJRNk5Gb2hVS0QvSnpDRXBPeVBGWVJsdzdFWVV2cDhxSDUyOUpkcm56?=
 =?utf-8?B?T096U043Z2V4Z21NZ3I1UVMyWUdxeGgwOEFOWGowT28wZVd5cm8vanp1ZEVq?=
 =?utf-8?B?WkIvajVzT2ExNXBDZmxtQUl6VzRXZFdDQjBIYmYwU2w4dmxaZ00xWUxtUVVK?=
 =?utf-8?B?dWpkQkRYSWpPR3pQUzVsWjJXd1FkaTVNN3J5YStob1B4YkVvRkpXSzBlUEJD?=
 =?utf-8?B?MnVXaVg5RHEzZXRpREdaZktVdUZtdzBSTSt0VUZlOXJjRUtERm1FUVdSUmRN?=
 =?utf-8?B?YVhqZk1qY2Nxd1JKOFF3TFJlU3lONGJiMkFhYkUxd2g0ZXRaeG95RDVWS3I5?=
 =?utf-8?B?azhNc0V6RTZWbFNSZEdLc2tJZUdXRE9jVDZad2lpOGJ6alNYbTFLNHJYeDJl?=
 =?utf-8?B?UG1meENIdXI3aXVma3ZSQ21WSXVadHJKU0NrYWhsMEJiV3NBZkwzSXp4Sjh5?=
 =?utf-8?B?M0JMQ1RXK2NEY2dDbWRkZU1SakNTSUFSQ3ZoMnByMmxsUjBDeUtQTUJCZ1Iw?=
 =?utf-8?B?aFEwZDFWVG5vR0dna2tWOWJzNTdSTXVnYVVxZ2lGMEdYMjllMHZ0NE5BVkJq?=
 =?utf-8?B?UnB5N09nNHM3K2VaK3BQc2ViQ3FIREVzTjJzY1lhUkFOWFNGZVluSitXVzlr?=
 =?utf-8?B?VXJMSmN5b05raGRzT3hPakZIYzVtUktOY2drT05PaUtqRzl3SXpBT2ZmQ1hI?=
 =?utf-8?B?N2EydGRFbkNaVFFFUzdBWitFQ0tXSEplc1pBdXlSR2RhZGY2S1dqRnRqZVRC?=
 =?utf-8?B?M2EvNWVYdGIyZ0lyL0pqOUVhb2JtWkVERHdnYVJiellyQlh3a1ZmNkVpQVpJ?=
 =?utf-8?B?VDlaK1JlZHhkZ2laa1J6MXZlZi9oTDR1ZGhicloyOVpaUXBSeUtLcDdURkZ1?=
 =?utf-8?B?bnp4dnQ0bXRCOW1pOFFXenUyK0lKMHFpL01iamZDRFpjVHlSdjFhNGlsaVpI?=
 =?utf-8?B?NHcxLzAwMHJGV1NEdUc5U0dzM0NqeURlemZLelFLRU5PS1JZbEdMUEIreUlm?=
 =?utf-8?B?KzR4VzdyUVZ5cnd5alZZdmpzVTdjMWkwSlNHVUowT25lVHZQZWZWVTZaaWh2?=
 =?utf-8?B?Y3NTdktvSHQ1MkZwcEhUMmU5ZThtYm1abTduOVRVT0lvNk5Ha0o3TUxWTWFp?=
 =?utf-8?B?NVRoZGxaM0g3QS9YZHp0YWpwaktXUGpHMkxNOHFxbmpsdVJRVi9kVXJndVd0?=
 =?utf-8?B?QjJRVjlsSW5aVElpUEU5Q1NnejNKMkdDTjVPM3V6UWd0UXdDemtINmRQMFov?=
 =?utf-8?B?RWk1M1A1cXMxbHVraGl2N0hTdVBxKy8vdi8wMW04ZVJuaXJRNVY4cUNGL2wy?=
 =?utf-8?B?aTI1K1o0Q2hpandIYWFMUGhlNVJvVEtsaHVpd0orQXJxTCtWOEFkaWtGYXp1?=
 =?utf-8?Q?4fLZ87oyaxt7GGIU=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <B3B257C0D79AD342B7F06C4B667C1549@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ZtkTTlaS4dQnFogO8u95eUgIJNqi0/7UnTsNb643uW1JtMKDi54WttmA1vrBHinCJfLjCYJHn5LwpVx7yv60Ft85pz4T+8mKDVOOE+7DH44c9LrqiOwsQFdGz4lBDNnQKG6ev6AF2rf9EJqx9m652mp6rwNfFj4rpl9CjLLD1Szu+Nt8nrpvG/VgtVLMkAWxxwrw7OmAwJA/SoWEioNxAcR3kyKZRU9fpf5Z4EykaDh1b+rPG3AhjFogEUh4m9liX4dkQEnNd/adPrCeYxuXmBySNi0EpuJXi2w40VMk92ZMNsaHevr7eKQfc2znmuG89CchgP3SX490eUg98P+ccQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: aec182df-1382-45e4-dc30-08df510f9e12
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 07:32:42.7647 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 9ul7JMiZteScv5MwfHF3URggQNowrqlOr8KY3duJ+Nb89sU9zw68HYDsNy4u8r1v9nixNEfGkbrXm4MaKq6Dk8l2fiWaFPH0KWJnfFe+/ZQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5901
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

T24gVGh1LCAyMDI2LTEyLTAzIGF0IDA3OjAwICswMDAwLCBMZWUsIFNoYXduIEMgd3JvdGU6DQo+
IE9uIFRodXJzZGF5LCBEZWNlbWJlciAzLCAyMDI2IDI6MDcgUE0sIFRodSwgSG9nYW5kZXIsIEpv
dW5pIHdyb3RlOg0KPiA+IE9uIFRodSwgMjAyNi0xMi0wMyBhdCAwNDoxMiArMDAwMCwgTGVlIFNo
YXduIEMgd3JvdGU6DQo+ID4gPiBlRFAgMS41IEZpZ3VyZSA1LTggc2hvd3MgdGhlIENEUyBwZXJp
b2QgYXMgMiB4IHQyLg0KPiA+ID4gVXNlIGl0IGluIHRoZSB3YWtlIHRpbWUgY2FsY3VsYXRpb24g
aW5zdGVhZCBvZiAxIHggdDIuDQo+ID4gPiANCj4gPiA+IHYyOiBBZGQgRml4ZXMgdGFnDQo+ID4g
DQo+ID4gVGhpcyBpcyBhIGdvb2QgY2F0Y2guIFRoZXJlIGlzIGEgIlBlcmlvZCBvZiBDRFMgUGhh
c2UiIGluIHNpbmsgQUxQTQ0KPiA+IGNvbmZpZ3VyYXRpb24gcmVnaXN0ZXIuIEhhdmUgeW91IHRl
c3RlZCBpZiBpdCBoZWxwcyB0byBzZXQgdGhhdCBhcw0KPiA+IDENCj4gPiAoMXh0MikgaW5zdGVh
ZCBvZiBzd2l0Y2hpbmcgdG8gMip0Mj8gSSBhc3N1bWUgdGhpcyBpcyBmaXhpbmcgdGhlDQo+ID4g
aXNzdWUgd2hlcmUgaW5jcmVhc2luZyBBVVggTGVzcyB3YWtldGltZSBieSAxIGxpbmVzIGhlbHBz
Lg0KPiA+IA0KPiA+IEJSLA0KPiA+IEpvdW5pIEjDtmdhbmRlcg0KPiA+IA0KPiANCj4gWWVzLCBJ
IHRyaWVkIHNldHRpbmcgRFBDRCAweDExNiBiaXQgMyB0byAxICgxIHggdDIgb24gc2luayksIHdp
dGggdGhlDQo+IHdha2UgdGltZSBjYWxjdWxhdGVkIHVzaW5nIDEgeCB0Mi4NCj4gVGhlIHBhbmVs
IHN0aWxsIGZsaWNrZXJzIG9uIFBhbmVsIFJlcGxheSBlbnRlci9leGl0Lg0KPiANCj4gV2l0aCB0
aGUgd2FrZSB0aW1lIGNhbGN1bGF0ZWQgd2l0aCAyIHggdDIsIHRoZSBmbGlja2VyIGlzIGdvbmUu
IEZyb20NCj4gbXkgcG9pbnQgb2YgdmlldywgMiB4IHQyIGFkZHMgYSBiaXQgbW9yZSBBVVgtbGVz
cyB3YWtlIHRpbWUsDQo+IGJ1dCBpdCBnaXZlcyBiZXR0ZXIgY29tcGF0aWJpbGl0eSB3aXRoIHRo
ZSBwYW5lbC4NCg0KT2ssIHRoYW5rIHlvdSBmb3IgdGhlIGNvbmZpcm1hdGlvbi4gTGV0cyB1c2Ug
dGhpcyBvbmUgdGhlbjoNCg0KUmV2aWV3ZWQtYnk6IEpvdW5pIEjDtmdhbmRlciA8am91bmkuaG9n
YW5kZXJAaW50ZWwuY29tPg0KDQo+IA0KPiBCZXN0IHJlZ2FyZHMsDQo+IFNoYXduDQo+IA0KPiA+
ID4gDQo+ID4gPiBGaXhlczogZGE2YTk4MzZhYzA5ICgiZHJtL2k5MTUvcHNyOiBDYWxjdWxhdGUg
YXV4IGxlc3Mgd2FrZQ0KPiA+ID4gdGltZSIpDQo+ID4gPiBDYzogQW5raXQgTmF1dGl5YWwgPGFu
a2l0LmsubmF1dGl5YWxAaW50ZWwuY29tPg0KPiA+ID4gQ2M6IEpvdW5pIEjDtmdhbmRlciA8am91
bmkuaG9nYW5kZXJAaW50ZWwuY29tPg0KPiA+ID4gU2lnbmVkLW9mZi1ieTogTGVlIFNoYXduIEMg
PHNoYXduLmMubGVlQGludGVsLmNvbT4NCj4gPiA+IC0tLQ0KPiA+ID4gwqBkcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2FscG0uYyB8IDQgKystLQ0KPiA+ID4gwqAxIGZpbGUgY2hh
bmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQ0KPiA+ID4gDQo+ID4gPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9hbHBtLmMNCj4gPiA+
IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9hbHBtLmMNCj4gPiA+IGluZGV4
IDEwNTAwNmNhNmJlNy4uODk3YjI0YzdmYWZkIDEwMDY0NA0KPiA+ID4gLS0tIGEvZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9hbHBtLmMNCj4gPiA+ICsrKyBiL2RyaXZlcnMvZ3B1
L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfYWxwbS5jDQo+ID4gPiBAQCAtOTIsNyArOTIsNyBAQCBz
dGF0aWMgaW50IGdldF9sZnBzX2hhbGZfY3ljbGVfY2xvY2tzKGNvbnN0DQo+ID4gPiBzdHJ1Y3Qg
DQo+ID4gPiBpbnRlbF9jcnRjX3N0YXRlICpjcnRjX3N0YXRlKQ0KPiA+ID4gwqAgKiBUaGUgdExG
UFNfUGVyaW9kLCBNYXggdGVybSBpcyA4MDBucw0KPiA+ID4gwqAgKiBUaGUgdFNpbGVuY2UsIE1h
eCB0ZXJtIGlzIDE4MG5zDQo+ID4gPiDCoCAqIFRoZSB0UEhZIEVzdGFibGlzaG1lbnQgKGEuay5h
LiB0MSkgdGVybSBpcyA1MHVzDQo+ID4gPiAtICogVGhlIHRDRFMgdGVybSBpcyAxIG9yIDIgdGlt
ZXMgdDINCj4gPiA+ICsgKiBUaGUgdENEUyB0ZXJtIGlzIDIgdGltZXMgdDIsIGl0IGNhbiBiZSBj
b25maWd1cmFibGUNCj4gPiA+IMKgICogdDIgPSBOdW1iZXIgTUxfUEhZX0xPQ0sgKiB0TUxfUEhZ
X0xPQ0sNCj4gPiA+IMKgICogTnVtYmVyIE1MX1BIWV9MT0NLID0gKCA3ICsgQ0VJTElORyggNi41
dXMgLyB0TUxfUEhZX0xPQ0sgKSArDQo+ID4gPiAxKQ0KPiA+ID4gwqAgKiBSb3VuZGluZyB1cCB0
aGUgNi41dXMgcGFkZGluZyB0byB0aGUgbmV4dCBNTF9QSFlfTE9DSw0KPiA+ID4gYm91bmRhcnkg
YW5kIA0KPiA+ID4gQEAgLTExMSw3ICsxMTEsNyBAQCBzdGF0aWMgaW50DQo+ID4gPiBfbG5sX2Nv
bXB1dGVfYXV4X2xlc3Nfd2FrZV90aW1lKGNvbnN0DQo+ID4gPiBzdHJ1Y3QgaW50ZWxfY3J0Y19z
dGF0ZSAqY3J0Y19zDQo+ID4gPiDCoAlpbnQgdG1sX3BoeV9sb2NrID0gMTAwMCAqIDEwMDAgKiB0
cHM0IC8gY3J0Y19zdGF0ZS0NCj4gPiA+ID4gcG9ydF9jbG9jazsNCj4gPiA+IMKgCWludCBudW1f
bWxfcGh5X2xvY2sgPSA3ICsgRElWX1JPVU5EX1VQKDY1MDAsDQo+ID4gPiB0bWxfcGh5X2xvY2sp
ICsgMTsNCj4gPiA+IMKgCWludCB0MiA9IG51bV9tbF9waHlfbG9jayAqIHRtbF9waHlfbG9jazsN
Cj4gPiA+IC0JaW50IHRjZHMgPSAxICogdDI7DQo+ID4gPiArCWludCB0Y2RzID0gMiAqIHQyOw0K
PiA+ID4gwqANCj4gPiA+IMKgCXJldHVybiBESVZfUk9VTkRfVVAodHBoeTJfcDJfdG9fcDAgKw0K
PiA+ID4gZ2V0X2xmcHNfY3ljbGVfdGltZShjcnRjX3N0YXRlKSArDQo+ID4gPiDCoAkJCcKgwqDC
oCBTSUxFTkNFX1BFUklPRF9USU1FICsgdDEgKyB0Y2RzLA0KPiA+ID4gMTAwMCk7DQo=
