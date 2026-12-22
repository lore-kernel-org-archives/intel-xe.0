Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2FF6606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 08:10:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BYUCJmGH
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 858CD10E952;
	Tue, 22 Dec 2026 08:10:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 75B3910E067;
 Tue, 22 Dec 2026 08:10:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797927031; x=1829463031;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=c7t+wv4uW+PIulJT8kz18DfCtoTJ3fnzxZcR//o31RM=;
 b=BYUCJmGH7OgwjoKriJJRBgEIxZlDEC/Yh6TXl6ku1j6guY6KErUmGuyp
 uyQS1fOmeNsly1RO8qDU3M5/xcEooXQU+jZT1VNJsm2eJTMviwU4n6fGU
 WwfbSnbnlqtzojPAovHbCZK2QIO9EcQffUfiF9yPM+pKXNLrzRr16TmYk
 HiEbWntoFHy95cI7zK3i1QKVYi60zA83x2feZIwwbRIbl8Ao4qqa54Nle
 1jgERnnrNGXwDGrtVKQDZJOvm1V3clHbmc1Fbp5RiOW0d1VLsGvzTt+aA
 PG9XJl3v4p0gB1Zc0pXTXfSMrKKiyTb9fDdbQiFEufc/JaRtXDEeNRzks w==;
X-CSE-ConnectionGUID: J1D9/pCzTu2AZBYKmSuRfg==
X-CSE-MsgGUID: I6Jgyl4tRZKq8k6V+Cv3XA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6914219"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6914219"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:10:31 -0800
X-CSE-ConnectionGUID: rfGstL4cTQ2p6C19S90NTQ==
X-CSE-MsgGUID: KacJnQ2HREeHhvk13Otw3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18756895"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:10:31 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:10:30 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 00:10:30 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.33) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:10:29 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=I7594kuetZ42vGtzriZ78gmr2YSniPrTuZCvTtt2e9PXxx60FxDIdkWm/YoOHXl1xvYsQWfiPyXdm6GWEyf8tD4089D/VWSTCln1b0J8HpV9AOy1CA4jABgahMMoy2moUJAzymPhXl6VHwxGB7sfZK1OAudq1vNylE20ICrfiO84IPAv8Pbxd1j6vM7Emp1wJ+1OXHPIqAS2a8Yp5F951autHo8nq8KYvafXcqaq4sC8vMylXq3wkjpEH0kDL46yAnwWoQvjqwQLaviAuAkN2wRc+Cwg2ZZMcqYHusQFJsErW0PlbjAktf3f8mNZpsHx4w0w89WMyrOPf/a+3GQquA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=c7t+wv4uW+PIulJT8kz18DfCtoTJ3fnzxZcR//o31RM=;
 b=ihziHm/WIkbMc12vgv33cCxEhRBhOHSydwsCH4qD/yMea4yUpMGFNmkEluSMxpXlIGmy6YRqREhIfzh5fRF3iRN7+ls7Lgl1YkiVmZxCdloazj151Bc9MiLRzxPLfGKU0UGWw4st9qhYrgLOXfINgqgEh+x+lDD0LJ23ZGh3Q3zyZYDL7RDQ6O7mV1Q2RwHX8jUtme6LCMxToY3vWb7AHvlrpEGL7r9eSXMhHOSinl4o7bCDSBM0EjZZ4D+z9UPF7X008OOCq2eHCfvyHlRWQrUAap0m6pfqh8DLRplaaaMqYBvrWKD4NNI5snYswGD0in5M6u3PVb48+vNl5mzAzg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by IA4PR11MB9232.namprd11.prod.outlook.com (2603:10b6:208:56e::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:10:22 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 08:10:22 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: =?utf-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Hogander, 
 Jouni" <jouni.hogander@intel.com>
Subject: RE: [PATCH v6 3/5] drm/i915/wm: Add all planes of a selective fetch
 pipe when the ddb changes
Thread-Topic: [PATCH v6 3/5] drm/i915/wm: Add all planes of a selective fetch
 pipe when the ddb changes
Thread-Index: AQHdkTj4gQzbkg+wV0mKHgKrJTagr7doNMsAgACAZxA=
Date: Tue, 22 Dec 2026 08:10:22 +0000
Message-ID: <MW4PR11MB6570E7CE5385F6DDE4D69F7EEF58A@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-4-mika.kahola@intel.com> <aynEmj8i56sk-4v9@intel.com>
In-Reply-To: <aynEmj8i56sk-4v9@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|IA4PR11MB9232:EE_
x-ms-office365-filtering-correlation-id: 5c1960c1-a59c-485a-832a-08df600306a4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|22082099003|38070700021|18002099003|10067099003|261026121527099003|261102123227099003|261021121427099003|261009223027099003|4143699003|56012099006|11063799006|5023799004;
x-microsoft-antispam-message-info: meA0I4ZItsrNZSF7qiS55ENWOrcIwnefH5F7z90R1T/HpR8+EI02gcgsHlXzWCu0DIheJZRJ/h6L/q7SDctHMA1ZQHVFP6RbE9dHIHKjvaGs629D36XdNcvtZGpAxL6n4FHyyKRm/3Yov2qQ3+J14hdXbwmvtq8Ynvx0LhzqQjvqfbYTS5NKh1dbL4vZguPWZsxgVKFgQC2HkddXeAZglp2ucs4RY8nj5efpWebIAvn9x2RJzEWQNmSahHKa3U8JV4jyKLs7u+AprqovG9IBnKX9CZEsXuJNG7SGk6mpqiLDICvP8MVFqjjEmLR7VUO1ExHXYIGf6PvNmOZneGTc/G5PhBHm5ff/USQiPrssI8GMjcrFVxxM0E4KySOuIo0Xs7ojCQ3QMPLHxIX07qCf3t5C6ujNdgrEWjcAEVR8sTPAys+aKBXVcMNR3JC2Zdq/g0WKI+7ZaFdlwvE459MO/a+NyeJoVfChv/Uu2T7mrqsMQ61xZvhMFHmFTXC4JnPuFGEtDbdRvyB0dPZKTDqhE3yCoS9DjwoULG588tTq5b2Al0a0qZzSVJ8Z8/o3JYzQm2rPtmJhrqTw+7WToJ2IkS3U6NB30dfYMGDugtHu2GA+5oA2f452NXBhHRlLY+Ol2xPWTe6fd+j7YgeAWFjpKwSQR/yc3NS+08covFxIJlad9HYYuY+8ks2c+WMsjDCH7mnzHHchBUMqycfJN9EWoU5mHKhPky2qFKj064dUsVY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(22082099003)(38070700021)(18002099003)(10067099003)(261026121527099003)(261102123227099003)(261021121427099003)(261009223027099003)(4143699003)(56012099006)(11063799006)(5023799004);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MW5La2xZZzBrMjd5aExHOEpiU05LaDNIbkQxTmwzanlWbjhHb3dCcVFaZjZn?=
 =?utf-8?B?WW1LMnloQkFubVMrQlJmVGZyZTArSzRaOFZTUFlibFFlWWlFQlc5RXl4Mldp?=
 =?utf-8?B?MlZnaHhxcGh0OFk0cy81cTh5QTBGbTl2cThGMXRvUmxIdEJUNklNWDBoYXlS?=
 =?utf-8?B?OVdkaHY1ZEZHY3p5SlQ5QjAvVkVlUzNObTNkSEQvMWZBRHJ6ZFpidW9qMTFC?=
 =?utf-8?B?Mkd4RXoxWkRPTy8vREhFSS9ZWkluWG5ZLzlPdkFSZ09FSU9oNlV0YjhVSEFM?=
 =?utf-8?B?eGRUY200UUUwOFh6U3Mwa0pWMFdpUitnWFpza2xVTmRhbkNqV3crRXBuUUJo?=
 =?utf-8?B?aW5HNFc4elZsWEI1K3Nna3Q4TnZZSkJnWG55cjJUVmJQajlMb3lkYkJEdmRR?=
 =?utf-8?B?TVV5UnRCTUVlWnJieFhNdXIwK1oxQ3czSFZMWTlEM2RDbzBMUGJadHZIc0Ru?=
 =?utf-8?B?YWY1NGNoclphdG1UTHdyY0pTTDQ0NU5mV0NnUFFsY1N6Z1lQR1FSODBTa0Mw?=
 =?utf-8?B?dGIxYlJPeDE2MWNpeWYrU2NiampGNnoyZDR5clhJdGp1REpaRHFUclBNZ0hS?=
 =?utf-8?B?NURGeHN1VUYwV0dZdjFxR3EyUHUzRzh3eHpRQ3RFSUJuVmFhL0lOU09hV0Y3?=
 =?utf-8?B?dHBXTWlrZUIrZnVwWXpmS3FNcHVWVXFvSTMwdlJzVitRR3hYaHo5d2c4R0pR?=
 =?utf-8?B?SjFSZjl1UUdDWGI0ZFd4REgwQTBVQ1hGclVqc2F3Y3ErZGdLRFhRWHZrWDN2?=
 =?utf-8?B?cWJFOXUvZXYwTlVyUzU3L3p5VjBVSzViVnhpdUlQeVRRRVJXQ3Q1RDFMTGpU?=
 =?utf-8?B?Ym1QNEFHRVBuMFhxc29rSVM0Rmg2SFNSTWZJTjJzVUZiZkNVbHdoaGpkQk42?=
 =?utf-8?B?WE9GeU1PK1UvZGViUnFRMjFrcUR3VWpHcUlqQ05TL1IwenRua1QyQkRscDEx?=
 =?utf-8?B?MkhOVjg2bm9ock56OTFXZDk3eG9nZGVBNFBTMVhBTWVtNzh5NDczSVVkYzlE?=
 =?utf-8?B?NlBnVXFhdmxnRzUvbFRPOXd4MkR6eXNURjh5OU56TlA1OUozZURlL3N2MzZF?=
 =?utf-8?B?aGZRTjRZQlVaOVBEVUR5TzFjbVU5M0xMMnZwZytwb0wvN1JnK2J1QzY4a1lI?=
 =?utf-8?B?WnIyRTRFc3ZMeDdTbHlZQ2d1TmMyZElLaUpCVGMwOXprVkEreDJDdlR3dCsw?=
 =?utf-8?B?cm0zVEo1YUorTmVqZnhiVVpiNU12TXhzUlA2NmRBY0pROFRvMFUvd0I3L0U4?=
 =?utf-8?B?QXpqQnF0UExOeGFkMUp5bmJ4NHpQdGZ3dm1jT1lPMHRoUG43bytxQkw4ZVZj?=
 =?utf-8?B?Y2ZnS0tobVRVemlVdEJWb3NoUWgrKzBRTUhwcGR1TUdCOUhVbktBOHVVZEgv?=
 =?utf-8?B?L0ozTkx0T3EzYzNBeDJFVWJobU1GVFlTbGttVXRrTmJkRmFxT3o5SUtHQXhQ?=
 =?utf-8?B?aXhlak1SM20xc29Ib3p2SHVEOWtLMk1NY2grd2F6aSs0UEF2cVg5UG9Iallu?=
 =?utf-8?B?M1hRdWxHZmtyRU90ME9vUGhCUlo2ZDlLWUd4T250TXVkaTR5Mmg1aXMwam5H?=
 =?utf-8?B?OEpiZnh0aUtvQ3daT2piS0txY2psZkxCdENhN1pZa01jQ0FoYnJMQUxQR0M2?=
 =?utf-8?B?aGU2MWZKb0l5SytYdENDTldORGRmK3NyQnoxdDZiSHM5cVJPOHltQ3AyR2NX?=
 =?utf-8?B?ZWlVRjVIc0I1SW44NjR5bnlBUm9TQzBkbmREaENYUzlic05xVEsxWEM2Rzky?=
 =?utf-8?B?RUlBQ3BTRTIxemlZYlNMb29QWUlibmhpS0I2d2hONWpxSUdWY0dSMERENEpH?=
 =?utf-8?B?UHIvcE10R01MYTIvTityckIrbXJCbE84RmdpZFNBWTJjdGNjcVU4S1ZySnBY?=
 =?utf-8?B?NTl3TjVLOURKUTEwVlpha3VOR2pMcDBJWVZkZkpGcHVpSmcwS04zYUJHdWJ2?=
 =?utf-8?B?SCtXVTRFN2VCcHE2bjJQQXM2NmFYMXJLdkNkMmVNWHgwMTh4VXI3M2JOTyt0?=
 =?utf-8?B?RXY1cElnWHE1MHhVR0gzWVZDV3p5NTUxa21NbEd1ZVhXMXkwK2ZlSGxzU1lq?=
 =?utf-8?B?QU9UQmhpSVlBakJjUTBKZnd0T3drNTA0Q0R6M2ltQzVMZjMxYU95Tk00UC85?=
 =?utf-8?B?WENRQUczdzRCYkV5Q3V5NEdWRFUxQVc4K3dBaFpFSTArbHFXWU5FWk02YnE2?=
 =?utf-8?B?ZEtJbkFPSDNzbEdZcFA1MjRJb2JJKzN1VlFrQnE2aklBSDdmQXliREhubldm?=
 =?utf-8?B?UVVFUU05bmNHQzZQNDdIRFpTN2VyMGI3KzZaOGlobVFOdkJ5UlJHc21kQzFC?=
 =?utf-8?B?ei9EM3JKejRJbjl4MzVLeFZzdWVwV1BwdEU0UThYOHU2Q0ZybHVWUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: gPnqr7U7AKzSj2RWqmXkwtkaGX9UBpaUZIaoAKv6d7+j0VCUuRMMODkpH9pOvVaepx2LaEo5wk4UrRZDVfs0zNTGuvsjg79XhfLJrzsZ0CkhgIuqX733mJ5ywMH8ZSJJYOCrJU3zpIH6istVt2LaX/p1b8nPBeF7fjdPWsDoPOX8O2EUIRBMaNhnmQrDeAnU+t2ghu+m5ZiPW47aTPf3eECr4Xlqyi4RwA/mjKoDTQmbEinpsDy7WBHc3JCVjYakE14sjJoao91XK35TQnxL4yOjac+4BSHdOeoLYiyxE7B7RtfluVExbWuNN3kX/O2J52VmrVAw+ShaWHdlAJWeDg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 5c1960c1-a59c-485a-832a-08df600306a4
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 08:10:22.1938 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 64N7nlDVVNgKQYaZF6ztpobN9gftQDz4PAUg+C+0qbGSZxUxg1IShiFxgKu5+KjD4+E0OXv9DhRp/RXNAP/v8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA4PR11MB9232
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

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBWaWxsZSBTeXJqw6Rsw6QgPHZp
bGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0KPiBTZW50OiBUdWVzZGF5LCAyMiBEZWNlbWJl
ciAyMDI2IDIuMzANCj4gVG86IEthaG9sYSwgTWlrYSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPg0K
PiBDYzogaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgaW50ZWwteGVAbGlzdHMuZnJl
ZWRlc2t0b3Aub3JnOyBIb2dhbmRlciwgSm91bmkgPGpvdW5pLmhvZ2FuZGVyQGludGVsLmNvbT4N
Cj4gU3ViamVjdDogUmU6IFtQQVRDSCB2NiAzLzVdIGRybS9pOTE1L3dtOiBBZGQgYWxsIHBsYW5l
cyBvZiBhIHNlbGVjdGl2ZSBmZXRjaCBwaXBlIHdoZW4gdGhlIGRkYiBjaGFuZ2VzDQo+IA0KPiBP
biBNb24sIERlYyAyMSwgMjAyNiBhdCAxMDo0OToxM0FNICswMDAwLCBNaWthIEthaG9sYSB3cm90
ZToNCj4gPiBTZWxlY3RpdmUgZmV0Y2ggaXMgY29tcHV0ZWQgZnJvbSBhbGwgdGhlIHBsYW5lcyBv
ZiB0aGUgcGlwZSwgc28gdGhleQ0KPiA+IGFyZSBhZGRlZCB0byB0aGUgYXRvbWljIHN0YXRlIGJl
Zm9yZSB0aGUgcGxhbmUgY2hlY2suIEEgcGlwZSB0aGF0IGlzDQo+ID4gYWRkZWQgbGF0ZXIgYnkg
dGhlIGRkYiBhbGxvY2F0aW9uIGdldHMgb25seSB0aGUgcGxhbmVzIHdob3NlIGRkYg0KPiA+IGNo
YW5nZXMsIGFuZCBhIGpvaW5lZCBwaXBlIHRoYXQgaXMgYWRkZWQgd2l0aCBpdHMgcGVlciBnZXRz
IG5vbmUuIFRoZQ0KPiA+IFNVIGFyZWEgaXMgdGhlbiBjb21wdXRlZCB3aXRob3V0IHRob3NlIHBs
YW5lcyBhbmQgdGhleSBrZWVwIHRoZWlyIG9sZA0KPiA+IHNlbGVjdGl2ZSBmZXRjaCBhcmVhLg0K
PiA+DQo+ID4gT24gTHVuYXIgTGFrZSwgZW5hYmxpbmcgYSB0aGlyZCBwaXBlIG5leHQgdG8gYSBq
b2luZWQgUFNSMiBwYW5lbCBhZGRlZA0KPiA+IHRoZSBqb2luZXIgcHJpbWFyeSB0byB0aGUgYXRv
bWljIHN0YXRlIHdpdGhvdXQgYW55IG9mIGl0cyBwbGFuZXMuDQo+ID4NCj4gPiBBZGQgYWxsIHRo
ZSBlbmFibGVkIHBsYW5lcyBvZiBzdWNoIGEgcGlwZSBhcyB3ZWxsLg0KPiA+DQo+ID4gRml4ZXM6
IDBkMTczODk4YjExMSAoImRybS9pOTE1L2Rpc3BsYXk6IEFkZCBlbmFibGVkIHBpcGUgcGxhbmVz
IGludG8gc3RhdGUgZm9yIHNlbGVjdGl2ZSBmZXRjaCIpDQo+ID4gU2lnbmVkLW9mZi1ieTogTWlr
YSBLYWhvbGEgPG1pa2Eua2Fob2xhQGludGVsLmNvbT4NCj4gPiAtLS0NCj4gPiAgZHJpdmVycy9n
cHUvZHJtL2k5MTUvZGlzcGxheS9za2xfd2F0ZXJtYXJrLmMgfCA3ICsrKysrKysNCj4gPiAgMSBm
aWxlIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZl
cnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvc2tsX3dhdGVybWFyay5jIGIvZHJpdmVycy9ncHUvZHJt
L2k5MTUvZGlzcGxheS9za2xfd2F0ZXJtYXJrLmMNCj4gPiBpbmRleCAzMTYzZDU2NWViOWEuLjA4
YWY2NDZlOWJiZiAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L3NrbF93YXRlcm1hcmsuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkv
c2tsX3dhdGVybWFyay5jDQo+ID4gQEAgLTI2MDQsNiArMjYwNCwxMyBAQCBza2xfY29tcHV0ZV9k
ZGIoc3RydWN0IGludGVsX2F0b21pY19zdGF0ZSAqc3RhdGUpDQo+ID4gIAkJcmV0ID0gc2tsX2Rk
Yl9hZGRfYWZmZWN0ZWRfcGxhbmVzKHN0YXRlLCBjcnRjKTsNCj4gPiAgCQlpZiAocmV0KQ0KPiA+
ICAJCQlyZXR1cm4gcmV0Ow0KPiA+ICsNCj4gPiArCQkvKiBTZWxlY3RpdmUgZmV0Y2ggaXMgY29t
cHV0ZWQgZnJvbSBhbGwgdGhlIHBsYW5lcyBvZiB0aGUgcGlwZSAqLw0KPiA+ICsJCWlmIChuZXdf
Y3J0Y19zdGF0ZS0+ZW5hYmxlX3BzcjJfc2VsX2ZldGNoKSB7DQo+ID4gKwkJCXJldCA9IGludGVs
X3BsYW5lX2FkZF9hZmZlY3RlZChzdGF0ZSwgY3J0Yyk7DQo+ID4gKwkJCWlmIChyZXQpDQo+ID4g
KwkJCQlyZXR1cm4gcmV0Ow0KPiA+ICsJCX0NCj4gDQo+IE5vdCB0aGUgY29ycmVjdCBwbGFjZSBm
b3IgdGhpcy4gVGhlIHNlbGVjdGl2ZSBmZXRjaCBjb2RlIG5lZWRzDQo+IHRvIGRvIHRoaW5ncyBj
b3JyZWN0bHkgaXRzZWxmLg0KDQpPay4gSSB3aWxsIGZpbmQgYSBiZXR0ZXIgcGxhY2UgZm9yIHRo
aXMuDQoNClRoYW5rcyENCg0KLU1pa2EtDQoNCj4gDQo+ID4gIAl9DQo+ID4NCj4gPiAgCXJldHVy
biAwOw0KPiA+IC0tDQo+ID4gMi40My4wDQo+IA0KPiAtLQ0KPiBWaWxsZSBTeXJqw6Rsw6QNCj4g
SW50ZWwNCg==
