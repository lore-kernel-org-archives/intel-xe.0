Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E71D9606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 12:46:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ostem2A0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA22C10EF94;
	Mon, 30 Nov 2026 12:46:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0EC0810EFCD;
 Mon, 30 Nov 2026 12:46:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796042767; x=1827578767;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=XDVF0eE2M0OMpyr83YrmUElIC9f0FtjEKHuCI5KZg6k=;
 b=Ostem2A0RuBtmbpCVS2RwkLjMjbo70LnEYHlumeQ1/+vgCUih7RhuNNq
 oe+1jbW1tqkezWB9kfAVOUZa9QghSQ6V650b1pUIN1jFq6d2YBvUdnA1V
 PB7oVg7JDwiY80/F3FSWeriMuzuwzCcqy5aH+ho04P+ZmR7cDxPvIrlbz
 IHqmVWif2KXpC0EgQokcRrxFL5Ewmu8oj9NB6wM/t+l9YVrDZbKcSyWo+
 N6x9mAwWXcTJ+5QZMkcoZg13g6/m2xbh8nkAdEwn2itJEDmoFWr1oYxP2
 vgLk5hGhZ0q14Xf/kNGBI59mYn34Fm0I0YKg2QhCWN1lV4oRhoC1PbZg0 Q==;
X-CSE-ConnectionGUID: YXQ3N5JaTWeClx70RGqMvQ==
X-CSE-MsgGUID: Pug/oiOJSimRWo+10dzIrg==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4932229"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4932229"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 04:46:06 -0800
X-CSE-ConnectionGUID: qeRLdQErTfOAJDxXqdlYVw==
X-CSE-MsgGUID: CwhWjCECQKSNkLSZwse28w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="13529457"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 04:46:06 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:46:05 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 04:46:05 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.64)
 by edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 04:46:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UkkIlM8t04wyejkcmozulUyvK+7BMVrebpdXCT3UjTwQ8I4Aiw7mz3r2NmASa30O18ez77LMqCXeMyCAoOebYnV8Xp/U+KTv3P4j1YtyS0yXDrpGvmtrubfIqBtSQUgeivv7gTvMl5zZ6ju/YU8UN3nLdKqAwsd1QHiUNJYDZcBxtxntj4f7+9TCSmVsJ20xP/9jvfQlodyE0RH8xwFECihiQeGSocGS+ox3UNQKeYSFsVd/MM6xk9STNyRdIDV9Oe1DMD3ImhlJB+I9e+zoXOv4HST3yeDPVODGjldn9ROdomygTW3EpgJuQfp2h2S7iC2FHxbXldgrgyE+frgfXQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=XDVF0eE2M0OMpyr83YrmUElIC9f0FtjEKHuCI5KZg6k=;
 b=sx226l/zEMGS+NhJB8JZaRODakGU0iTA0nEm6bIMa4Xqg8xP8C4nVX8NggMAnQny/tg/fLiLHCfgumTutMrr/bdknUeS/svi6FBPEJFYjNqmauzBFB13xlKp3kTWbb0MoAPQuZb5wQXvTpXfbtCKvSGUica1Gu7jfDSq/XVdJAvaN9N4J8R1KZfnfuvZ1MOVqyhY0G/+m6vRG44tUqOrQ4Q8CH2MseiZBcBdSpmgRK3hlH/AEuqC6RdCMseytF/LahVLK8TIkW85Va4WTq1uSHCI8mVjFXzqXolhPbPw3UNShR2Q32qpUs10Ck2Hmb0vAhVSmNZbum6y4CMQxa2rfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by IA3PR11MB9325.namprd11.prod.outlook.com (2603:10b6:208:571::13)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.12; Mon, 30 Nov
 2026 12:46:02 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0662.007; Mon, 30 Nov 2026
 12:46:02 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: =?utf-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Hogander, 
 Jouni" <jouni.hogander@intel.com>
Subject: RE: [PATCH] drm/i915/display: Leave the PSR frame change to the
 joiner primary
Thread-Topic: [PATCH] drm/i915/display: Leave the PSR frame change to the
 joiner primary
Thread-Index: AQHdfojDHTYtBOzFB0OolpYg8eg7vLdCKYOAgARpVhA=
Date: Mon, 30 Nov 2026 12:46:02 +0000
Message-ID: <MW4PR11MB6570A8E46AB4D633B1FFA78EEF4E2@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261127160235.3208777-1-mika.kahola@intel.com>
 <awm7WYkMeMlyjkgr@intel.com>
In-Reply-To: <awm7WYkMeMlyjkgr@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|IA3PR11MB9325:EE_
x-ms-office365-filtering-correlation-id: 4bf0f415-3853-43cc-db9c-08df4edfe437
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|10070799003|376014|38070700021|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003|261022105027099003|261009223027099003|18002099003|22082099003|4143699003|11063799006;
x-microsoft-antispam-message-info: Zm9JdzMUwEl1qSFB0qTUgRKjnzxaqy+S6FyTU6JyJimFqEvIMJ4dtatWbUgs7gwCPQTuCnoodQjfXFFMKvGAi2Tl7DkkaeWyHUiVlIdyf54V4WVBUq5Rw8XpY39o0ZPfCILYOAzRp9Z5FaYiJroJYaJhY/PTmZpq5ZqGSFSaL8e/nj12kpZRbfDN0YudFfob8ZCHPVl2NDGOfOAFp4nsBQAp/FYBv4jBiNeOoz/vKylYo5/pxWu9qsu8NDfZ6whq+h4fetSB7DoEM4T8N6QdZ/r+Ysl4Y2N89oTSU4O9XfjR/BLtKyXqqpyvcdB9lb3TekZSlLna7A8d5LawCv9vmF3ugrsTYlsE7Sm0ux082QTtouskvMp7CYpB/WMtMHs5cwSMrk/ccdd2qas8wL5SvFNqXTRvbbjGDjRRAzRR7DHgjPQdLgHXSpcOxz8P9Qn/EOXw1lhsZCjx0DTVbr1CyfvdLurjCwcQX0oxODqwtyhk5UaiRl0mJWpLKgCpL+U+djc3cy2E0w3Du+ZNPFBgxoLUZ/gojmdqSdQfHELW07Gbg2bfUoo0sS4WjkB3U5A1zT/dt0CE8JIXZujx0ff5nr0pAStNkH9sZFVP4u7Plrb7M1nIG/LnssfGA6AMThKxUGHwXMbJUH5b9bE1Z2p9MQxSjwOLa9IxKgBkiZZWn37WksP8zermOPY1sohV52SFjtV4uxzEayY+o8ci7M5/C10W3rEHnAposS0hny3BTNQ=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(10070799003)(376014)(38070700021)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(18002099003)(22082099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dmx3UVlia08rRG03a2I5eGtLZ1NMK2tmTThkNFNsSU1VR0dKRlE3Qkw3SVc1?=
 =?utf-8?B?azhOTE5CNnArL095Q29sdkV1VFdXRjNTOG1pd0Rpd2ljYTZLRUNMZHQ5V1pK?=
 =?utf-8?B?eUpFbW1JVHhBbko5cG9CZWErKzVqODNFTTFWaWNZR1dpMTk5QkxZRW9mMnFq?=
 =?utf-8?B?TE84MmVGNmsyUC9EdXorMVZwcUJyZy9YWVYyRmFZR3U5WDlaalcxZ1U5OWlW?=
 =?utf-8?B?WU5zNm9yRFFQQ1RwNGN2R0dEbTE4T1llM1M1RldKam9Pdy9CZ3hJcXUrNHdk?=
 =?utf-8?B?aVRScDE0OHRnQXl2aFQ5dVpXS053ZVBPQ3Zva05TbHBPRXBEVXBQenU1SlBK?=
 =?utf-8?B?S3I2RUFGSUlZR2EvdFVyZFh3Mnc0UWM5UDRpVElDR0hGQWpqNkU3TTBWR3Jh?=
 =?utf-8?B?dlMreHVCWkZyQVZYUUFZU2YrV1JJL2o2NzEvVkh5OWc1S1FIK09qNEM5MjRO?=
 =?utf-8?B?eWs2TXFyMmVyc2d0MjlsUVFWaVNQOWdqOXVSMVMwVUNBYy9QYW9lU2ZhbS9H?=
 =?utf-8?B?eUQ4RWVHTzR5QXEvYjdKSFF0SHB0aWhIU0tYcVVQN1RCOHdheUhmRCtGM1lr?=
 =?utf-8?B?UlRWTFNrQlhIN3NLQVlJdktLMnp0U2xEK3FIVGdnUUUyeDVVWG1BbTZ4MFlB?=
 =?utf-8?B?MWFhbHFITlZOQUVzWHo5Y2tiY2JKcWlpT1dNaFJ2WlFoNi9xREU0L0daUUd5?=
 =?utf-8?B?c0R2bEM5OXVQSXRjcHg3UUJNaTRNS1JlVHlFZks3NG9IUStMSFJtdkhVcUUy?=
 =?utf-8?B?d0F0QWNaL3gybnFvbm5mbGNON1E4RzZVTU9kbUZScjRiWnpWZ1hmZlRBeWsr?=
 =?utf-8?B?MmZpdWsxL0xmdEFIYWJ2SDZobFdEMWt1clYzOE0xOEh0VG9NQ1JsNS8xV3Q1?=
 =?utf-8?B?ZjVYdHNjS2hFK2dlS1VLK0ZKdmNIeGtPQ0ZZQTdEb0xRWHlhSkpRSnFRY2dI?=
 =?utf-8?B?eFQrcTB6VG5FOVo0QVBXbWxQRXdoVjRoN2Jldm9KZ21hckUxUTZPOVlIaWpI?=
 =?utf-8?B?eDZxR1hSOEhRcU5IcnJaSHZGekY0TkdkM2pTM2FSUGRnQzJKWWtPeVF3R3U2?=
 =?utf-8?B?KzhnSWJaSTAyditacmo3cUlvb2ZjRng1OXFhMW9DRVQwNStXcVRLSmRldzN3?=
 =?utf-8?B?ZHRLUUpUOEN5Q3ZkRkVJMk53cFNBS3JYMFB4Z2Q2WEp5ejZOWmgxdGNCQkF1?=
 =?utf-8?B?S1hYYkNrcGVJVnVyRDRQdWcxZjlFUVBwL0JscDNmSkk3YURCSGdsUUNRSGI2?=
 =?utf-8?B?aThHOUpwTENad2tQR2FzRG5ib1ErZ2pOWUx3dDBYeFFJRjlrNmM3TzVTL1Z0?=
 =?utf-8?B?WlRVOW96MGt2c3BUeVlLTDBMS0toZXFMY0dvZkRsNTNKUUprTEQ1Zlp0bGtM?=
 =?utf-8?B?Tk40YUpETS8vOGNQdkFCUjhVT0FPOG9TYTRhSWZpOFF6eUh0ckdaZkNWYzJI?=
 =?utf-8?B?ODYvRFNLekRPRW5OUzExUm9oU0FoYnFEL2dpTDNsQlQ0Zi9kcUJKeTFTckl4?=
 =?utf-8?B?L1U5Tzc4UFNzQll2aEtOSHNQNFZBbEQ2d1pvcUFkeHlGRkZKSHRKRUtES3gy?=
 =?utf-8?B?aDFjc1kzRXhwN2xTQ3Q3dFM1V0piTldBTFp1VlBpN0p1VU9yUFVnUCtrQzFm?=
 =?utf-8?B?NG5xUFQrU3UzTldwWTEyUUF6SWZscFYzMGNERVFCTUVuT3I3eUpkTTJoNjNV?=
 =?utf-8?B?WXVGVHNhV3dmb3VETWZNSjBqdjgvRCs0dEUyN3FlWXluUUh4UXBaUXZtSm1s?=
 =?utf-8?B?RlN6UzJWczdyUFFSQ29wZk5WUW9HSjVrMUhod1Fid0pFWDB1ZWUweWpDS3o4?=
 =?utf-8?B?N1lWS1MrU3VDRU9oejhPeHVhUEJEMG1Vbis3YzNYKzZrc00zeThuRkNqOHVC?=
 =?utf-8?B?eWtjbmlKZEdaaWlQT3VGdlh5L2Nlem5ydjJCV3ZISVZnQ3NLcEE0dlFQTnhZ?=
 =?utf-8?B?NldPTXhXTFhGMmx1Y0x0YnM4Y2ppSGY2TnNzL2RRT0psM2labXdyNm9PbjJU?=
 =?utf-8?B?SmMyVWlGOFpvNVJmRS9iR1Q0ZEZwMTBoc21kbWNLaUs3cVc0ekNWMGphS2lG?=
 =?utf-8?B?MFgwUGFtRzlGQ1V4SExFS0tXRWdZMnJSbVlsSmZOTWZvMzZIdTdQT3VNRzhn?=
 =?utf-8?B?OUQwTFo4R1pLVDV2Mk5PaHpNc0RXRU9FbTdNVnJ0bSsxYVVacEFDWEJ4bjJ4?=
 =?utf-8?B?YjdzdVJEN1hGVHRJeThmSis2QSt3RUpVRGxXVk52SGxUQUV0L2pCNDQvMWpT?=
 =?utf-8?B?dmJINDVlT0RLNGlqemZiN3VBM1BYYllpbXJzZFg0TFdCc1JBNTFqQTN5RkhY?=
 =?utf-8?B?Nno2VlNPeEI5b09EejR4ZDd0c0FSS3kvbUZYRXl5ZEFmS3ZuT3lUWkxBMkN4?=
 =?utf-8?Q?2d3UmT1XsDJZ725bNvUOPKYCyAUApQqrTzAl3?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: OqjDNGVBILH3Mg3XFgykyp2Ncieesi5bze0h1nMqXHzAwCYJAfh/hBZ+alHcYBl2VtGtNCg0szAC+pCIOyJFZEZwYxg3TUTfGMJfeiKhfpCZTsOdUt79i3zh5o2giS3fEeMONUSZnIR4mCiS/gQEpf1zF53o/48sWzeA1BYXbWyaY3TyImV9UrBhk0SVag7/RzLebtjtU2RfDZeM6lVPWiG18JLnxb8L20OraWCJsUXMm6rYxzMtqsaoAtL/6UJdVk5JVtSiMvGyIWabiReyLMr9xz0MfpVjWaUW4ZnyBvmsPkeFnI4vGd/NkF88zXnkakIOCWfuQGlUQdChGwaMPg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 4bf0f415-3853-43cc-db9c-08df4edfe437
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Nov 2026 12:46:02.3143 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: kaZibqmpjQqzezSvirnlxVEgKo+iAZ/LhU5l3iEQM8+xOvis39SyFJpkZAByiYrjtt9KdX486bSbTRC67nCA+g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9325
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

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBWaWxsZSBTeXJqw6Rsw6QgPHZp
bGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tPg0KPiBTZW50OiBGcmlkYXksIDI3IE5vdmVtYmVy
IDIwMjYgMTkuMTgNCj4gVG86IEthaG9sYSwgTWlrYSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPg0K
PiBDYzogaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9yZzsgaW50ZWwteGVAbGlzdHMuZnJl
ZWRlc2t0b3Aub3JnOyBIb2dhbmRlciwgSm91bmkgPGpvdW5pLmhvZ2FuZGVyQGludGVsLmNvbT4N
Cj4gU3ViamVjdDogUmU6IFtQQVRDSF0gZHJtL2k5MTUvZGlzcGxheTogTGVhdmUgdGhlIFBTUiBm
cmFtZSBjaGFuZ2UgdG8gdGhlIGpvaW5lciBwcmltYXJ5DQo+IA0KPiBPbiBGcmksIE5vdiAyNywg
MjAyNiBhdCAwNDowMjozNVBNICswMDAwLCBNaWthIEthaG9sYSB3cm90ZToNCj4gPiBXaXRoIFBT
UjIgb24gam9pbmVkIHBpcGVzIHRoZSBzZWNvbmRhcnkncyBEU0IgYWxzbyBzZW5kcyB0aGUgdHJh
bnMgcHVzaA0KPiA+IGFuZCBwb2xscyB0aGUgUFNSMiBzdGF0dXMgb2YgdGhlIHByaW1hcnkncyB0
cmFuc2NvZGVyLiBUaGUgcG9sbCBnZXRzIG5vDQo+ID4gcmVzcG9uc2UgYW5kIHRoZSBEU0IgdGlt
ZXMgb3V0Og0KPiA+DQo+ID4gIFtDUlRDOjM1NDpwaXBlIEJdIERTQiAwIHJlc3BvbnNlIHRpbWVv
dXQNCj4gPiAgW0NSVEM6MzU0OnBpcGUgQl0gRFNCIDAgdGltZWQgb3V0IHdhaXRpbmcgZm9yIGlk
bGUgKGN1cnJlbnQgaGVhZD0weDE0MCwgaGVhZD0weDAsIHRhaWw9MHgxODApDQo+ID4NCj4gPiBC
b3RoIGFyZSBwZXIgdHJhbnNjb2RlciBhbmQgdGhlIHByaW1hcnkgYWxyZWFkeSBkb2VzIHRoZW0u
IFNraXAgdGhlbQ0KPiA+IG9uIHRoZSBzZWNvbmRhcnkgd2hlbiB0aGUgcHJpbWFyeSBpcyBpbiB0
aGUgc2FtZSBjb21taXQuDQo+ID4NCj4gPiBTaWduZWQtb2ZmLWJ5OiBNaWthIEthaG9sYSA8bWlr
YS5rYWhvbGFAaW50ZWwuY29tPg0KPiA+IC0tLQ0KPiA+ICBkcml2ZXJzL2dwdS9kcm0vaTkxNS9k
aXNwbGF5L2ludGVsX2Rpc3BsYXkuYyB8IDEzICsrKysrKysrKystLS0NCj4gPiAgMSBmaWxlIGNo
YW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDMgZGVsZXRpb25zKC0pDQo+ID4NCj4gPiBkaWZmIC0t
Z2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5LmMgYi9kcml2
ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXkuYw0KPiA+IGluZGV4IDE5Y2Fh
ZTYzM2QyOS4uZjlkMGE1OTcyZmViIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9p
OTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheS5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5
MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5LmMNCj4gPiBAQCAtNzY0OSw2ICs3NjQ5LDExIEBAIHN0
YXRpYyB2b2lkIGludGVsX2F0b21pY19kc2JfZmluaXNoKHN0cnVjdCBpbnRlbF9hdG9taWNfc3Rh
dGUgKnN0YXRlLA0KPiA+DQo+ID4gIAlpZiAobmV3X2NydGNfc3RhdGUtPmNvbW1pdF90eXBlID09
IElOVEVMX0NPTU1JVF9EU0IgJiYNCj4gPiAgCSAgICAhaW50ZWxfY29sb3JfdXNlc19jaGFpbmVk
X2RzYihuZXdfY3J0Y19zdGF0ZSkpIHsNCj4gPiArCQlzdHJ1Y3QgaW50ZWxfY3J0YyAqcHJpbWFy
eV9jcnRjID0gaW50ZWxfcHJpbWFyeV9jcnRjKG5ld19jcnRjX3N0YXRlKTsNCj4gPiArCQkvKiBP
bmUgdHJhbnNjb2RlcjogdGhlIGpvaW5lciBwcmltYXJ5IHB1c2hlcyBhbmQgd2FpdHMgZm9yIFBT
UiAqLw0KPiA+ICsJCWJvb2wgdmlhX3ByaW1hcnkgPSBwcmltYXJ5X2NydGMgIT0gY3J0YyAmJg0K
PiA+ICsJCQlpbnRlbF9hdG9taWNfZ2V0X25ld19jcnRjX3N0YXRlKHN0YXRlLCBwcmltYXJ5X2Ny
dGMpOw0KPiANCj4gV2UgaGF2ZSBhIHJlYWwgZnVuY3Rpb24gc29tZXdoZXJlIHRvIGNoZWNrIGlm
IHRoZSBjcnRjIGlzIHRoZQ0KPiBwcmltYXJ5IG9yIG5vdC4gVGhhdCBzaG91bGQgYmUgYWxsIHlv
dSBuZWVkLg0KDQpXZSBkbyBoYXZlIHRoZXNlIGludGVsX2NydGNfaXNfam9pbmVyX3ByaW1hcnko
KSBhbmQgaW50ZWxfY3J0Y19pc19qb2luZXJfc2Vjb25kYXJ5KCkuIEl0IHdvdWxkIGJlIGNsZWFu
ZXIgdG8gdXNlIHRoZXNlIGluc3RlYWQuIA0KDQo+IA0KPiBCdXQgd2UgcmVhbGx5IG5lZWQgdG8g
cmV3cml0ZSBhbGwgdGhpcyBqb2luZXIrcHNyIHN0dWZmIHRvIGRvIHRoaW5ncw0KPiBpbiBhIHBy
b3BlciB3YXkuIFJpZ2h0IG5vdyBhbGwgb2YgdGhpcyBpcyBqdXN0IGEgaGFjayB0aGF0IHByb3Zp
ZGVzDQo+IG5vIGd1YXJhbnRlZXMgdGhhdCB0aGluZ3MgZ2V0IGNvbW1pdHRlZCBpbiB0aGUgcmln
aHQgb3JkZXIgb3IgdGhhdA0KPiB0aGUgcHVzaCBpcyB0aGUgbGFzdCB0aGluZyB3ZSBkby4NCg0K
VGhlIGN1cnJlbnQgc3RhdGUgaXMgdGhhdCB0aGVyZSdzIG5vIGd1YXJhbnRlZSB0aGF0IHByaW1h
cnkncyBwdXNoIGNvbWVzIGxhc3QuIFRoaXMgaXMgYSBnYXAgdGhhdCBuZWVkcyB0byBiZSBicmlk
Z2VkLiBQZXJoYXBzIGluIGEgZm9sbG93IHVwIHNlcmllcz8NCg0KVGhhbmtzIGZvciB0aGUgcmV2
aWV3IQ0KDQotTWlrYS0NCg0KPiANCj4gPiArDQo+ID4gIAkJLyoNCj4gPiAgCQkgKiBEc2Igd2Fp
dCB2YmxhbmsgbWF5IG9yIG1heSBub3Qgc2tpcC4gTGV0J3MgcmVtb3ZlIGl0IGZvciBQU1INCj4g
PiAgCQkgKiB0cmFucyBwdXNoIGNhc2UgdG8gZW5zdXJlIHdlIGFyZSBub3Qgd2FpdGluZyB0d28g
dmJsYW5rcw0KPiA+IEBAIC03NjU2LDcgKzc2NjEsOCBAQCBzdGF0aWMgdm9pZCBpbnRlbF9hdG9t
aWNfZHNiX2ZpbmlzaChzdHJ1Y3QgaW50ZWxfYXRvbWljX3N0YXRlICpzdGF0ZSwNCj4gPiAgCQlp
ZiAoIWludGVsX3Bzcl91c2VfdHJhbnNfcHVzaChuZXdfY3J0Y19zdGF0ZSkpDQo+ID4gIAkJCWlu
dGVsX2RzYl93YWl0X3ZibGFua3MobmV3X2NydGNfc3RhdGUtPmRzYl9jb21taXQsIDEpOw0KPiA+
DQo+ID4gLQkJaW50ZWxfdnJyX3NlbmRfcHVzaChuZXdfY3J0Y19zdGF0ZS0+ZHNiX2NvbW1pdCwg
bmV3X2NydGNfc3RhdGUpOw0KPiA+ICsJCWlmICghdmlhX3ByaW1hcnkpDQo+ID4gKwkJCWludGVs
X3Zycl9zZW5kX3B1c2gobmV3X2NydGNfc3RhdGUtPmRzYl9jb21taXQsIG5ld19jcnRjX3N0YXRl
KTsNCj4gPg0KPiA+ICAJCS8qDQo+ID4gIAkJICogV2FpdCBmb3IgaWRsZSBpcyBuZWVkZWQgZm9y
IGNvcm5lciBjYXNlIHdoZXJlIFBTUiBIVw0KPiA+IEBAIC03NjY1LDggKzc2NzEsOSBAQCBzdGF0
aWMgdm9pZCBpbnRlbF9hdG9taWNfZHNiX2ZpbmlzaChzdHJ1Y3QgaW50ZWxfYXRvbWljX3N0YXRl
ICpzdGF0ZSwNCj4gPiAgCQkgKiBoZXJlIGZvciBib3RoIEZyYW1lIENoYW5nZSBtZWNoYW5pc20g
KHRyYW5zIHB1c2gNCj4gPiAgCQkgKiBhbmQgcmVnaXN0ZXIgd3JpdGUpLg0KPiA+ICAJCSAqLw0K
PiA+IC0JCWludGVsX3Bzcl93YWl0X2Zvcl9pZGxlX2RzYihuZXdfY3J0Y19zdGF0ZS0+ZHNiX2Nv
bW1pdCwNCj4gPiAtCQkJCQkgICAgbmV3X2NydGNfc3RhdGUpOw0KPiA+ICsJCWlmICghdmlhX3By
aW1hcnkpDQo+ID4gKwkJCWludGVsX3Bzcl93YWl0X2Zvcl9pZGxlX2RzYihuZXdfY3J0Y19zdGF0
ZS0+ZHNiX2NvbW1pdCwNCj4gPiArCQkJCQkJICAgIG5ld19jcnRjX3N0YXRlKTsNCj4gPg0KPiA+
ICAJCS8qDQo+ID4gIAkJICogSW4gY2FzZSBQU1IgdXNlcyB0cmFucyBwdXNoIGFzIGEgImZyYW1l
IGNoYW5nZSIgZXZlbnQgYW5kDQo+ID4gLS0NCj4gPiAyLjQzLjANCj4gDQo+IC0tDQo+IFZpbGxl
IFN5cmrDpGzDpA0KPiBJbnRlbA0K
