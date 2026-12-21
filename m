Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F9DB606A31A
	for <intel-xe@archiver.kernel.org>; Mon, 21 Dec 2026 15:11:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TNzJS43j
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3F5FF10E97A;
	Mon, 21 Dec 2026 15:11:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E583310E97A
 for <intel-xe@lists.freedesktop.org>; Mon, 21 Dec 2026 15:11:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797865896; x=1829401896;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=AnbHcrn4hn806ErN6m9ub9GeCcaOajrIYxEHmqAXbWw=;
 b=TNzJS43j5dcrW9NnCW+i1z7e+0FGNNypCmu0nfTmA2aDJCXsdDrXliPR
 zepXAGtwoEYbCVWkKmP8BNL69hKUokiOp5G8Ms9TN82BkwvPbsgg2yYD+
 9ap+/7G9YVr3ZlfjCL+3hddpGA+oAtSSu6kHOWL/BAqZaXZtFgDzlDGGi
 zY7FHQ6oyBLekrWQtdAw1tU829XPgdce7MI3yqnUSFod7fLTs6bVX4npw
 8R21hCjpWK/Fjw7ls9RFArTAMwqDNSq6zyS16dR/cqyCVbqTlurHUIREu
 oH59+Q0n+MLDWiPz5Z4Oq4sjqBN/OmMFwzrpzX4b37x7TcahZ2s2ZyrFk A==;
X-CSE-ConnectionGUID: 7mruJZVBSya/zELwzbzS3g==
X-CSE-MsgGUID: scoVi6vIQrG4uo+xegJNQQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="1712629"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="1712629"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:11:28 -0800
X-CSE-ConnectionGUID: UA7i6Nv3Qi6SbzcR0UnnkA==
X-CSE-MsgGUID: /DtzhGD2QgynOf2y1tYHWQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="18672740"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 07:11:27 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:11:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 07:11:27 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.32) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 07:11:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=eqgtSkqpRyzNV3JEabUvrXWumilj5sO+Un8RvlL0w5hEds2k4UNQzD5NoOK62no3RrpP7DOBKXEL0eOdcB229Sz6kfSOcnpAfRWhbEoXP3n8EIdKZbvumiWihqmQ4lDLAMAxdgN6gIGOBEEBBZAs4MmgowpU7uZMwVJpF610DlcS7D7n8emL0wQUHmk49ZMIUr1sTlIXgHDihEzL4N8TEc8UlJgYkVAj1gK/adFnjZxM7LhDFMBnfoSGszFNSb+SzFfUBgOJaL0BOVOlk5w1uH71VQoWTT4XEqEkE3cimSttmZYGXB+QfRcmZsAczjGY5IzY6TjLnDAMRqZB11eJ5Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=AnbHcrn4hn806ErN6m9ub9GeCcaOajrIYxEHmqAXbWw=;
 b=A4CO53gELKvfIE33yaatW+idlX5OzrvMjvr7rwkdR46ZglWi1QXORLrsWws3SnapevRzQu8WzjownA41rcS7KZcK32QCqA7JhE3R9MwvxQUau64MxwMeVQwZ/eK4vo6fEb4E7AFoRktJb+RGfTt9GKbDZ07ETwCACjOUXyXPw3NmTAQ+Z5zXWNhHvNqiR8zFfNMZCj6xuhDBZ6u2rm27D6+IrVhOT913OD5zo1tkgPGeXeos3HooFVhZx0af40sxu3rwt+mpsDLRddlbSXtCpw/IqLTzQJ+Hq6j9aXcXytOSTLTAojWKZiNjssO4zKzEaRG4hwBQL0TGN1In02WZxw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by DS0PR11MB876909.namprd11.prod.outlook.com
 (2603:10b6:8:3de::24) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Mon, 21 Dec
 2026 15:11:24 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0731.011; Mon, 21 Dec 2026
 15:11:24 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v3 01/13] drm/xe: Update reset logs in VRAM page offlining
Thread-Topic: [PATCH v3 01/13] drm/xe: Update reset logs in VRAM page offlining
Thread-Index: AQHdj88fQ2DFutdRFU2vMBJTLP56brdnm0ew
Date: Mon, 21 Dec 2026 15:11:24 +0000
Message-ID: <DM3PPF4C5964328B456538D2EC9F6B2F1BD81592@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261219153903.359273-1-lukasz.laguna@intel.com>
 <20261219153903.359273-2-lukasz.laguna@intel.com>
In-Reply-To: <20261219153903.359273-2-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|DS0PR11MB876909:EE_
x-ms-office365-filtering-correlation-id: d4ec47e7-ffc8-4f0b-a6e3-08df5f74add4
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|376014|23010399003|1800799024|38070700021|22082099003|18002099003|10067099003|261009223027099003|261021121427099003|261021123027099003|261026121527099003|261022105027099003|261102123227099003|261028144727099003|261026140227099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: +1TA0TIu+5zECPGlU6/o9tm05WX85tkg+mVRWWFplLlFykUAVGDSAd33CS3snU4NjO6M+p8f91UgGoCsMJihGcvdZbW4Zor/DgAvBM6QOOs1/c23Pq2UjMsZsmdKa+uEchCFl9LvkIZBTfiblmkYloQ+px9I2kAmaaEFQvj704tJdvJwx9DJlENl+D15HX5Z6MT5nXpCiVEUVP9l5inALpwdL1NMVXsbHbgeVKcCMOu8lGPHPXZSTlYhRL9msIBzQJ1F7EiOK9PFj1ltXhp5O47oKbAIgFNfj0N9ewpVjzuNzHQg7r82tGjoKM2Ykb5NiOKsrE2BfObFDelIlZMKMAx6IZHMxrS1AP14S26nfI21sWTcrgAkBc61INgrlDCH0YS8Z8AATMFaQFk7vuZ0HOwClN/THcjcrX6sR3jc+E2oe8PFH7zbkZARX1uWTAzMvi3asjYZTgXhlZEc6j/pjF4AyovUOGWXVCm/hD04wRuyGHARBbr10lWBa8Bci/0fR+ZiRNXMeDTqIQYHFMXE07w9UJNPtW+IZV7123SzNWL+8od2RrvsqAtDTLUhSR/Jcf3YmlIe2NTmZ6Qu5u5UE31og0stFO/JUT8EPTHBYMYQv5C42DsdSgJ4yPEdXPUuBV+dkBCYEVFz9J2tqw9lbG1rIdNzgks2vEZhCBfvGbxU9Z3U6bYQr7J7OxT/UXBD/ZdWw6FUynuZ2Dyqmbg7nw==
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(23010399003)(1800799024)(38070700021)(22082099003)(18002099003)(10067099003)(261009223027099003)(261021121427099003)(261021123027099003)(261026121527099003)(261022105027099003)(261102123227099003)(261028144727099003)(261026140227099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?R3YxajRuUEMvZnZsYTVPTE5Xd1NVSng3MXhoNXNJNGpvaVRxeUlUSnZRSkZB?=
 =?utf-8?B?NCtJVnVGcjROVDFZZDJNSUxQZDBIVlV1d3N6YnlFUXF5bXdGRExPc1QvT1l4?=
 =?utf-8?B?U0o2UVBib1Y0Tk9pdmRXSUxPVHRORE1mUFZOZE1kTk1RMEpodmJBQVFkazlW?=
 =?utf-8?B?Z3R2Mll1NzlsTUUxMkJBTlhkK21IWG9kSkxVSlRnVTgvaDB4eEpSOENnTWR0?=
 =?utf-8?B?b01rd0ZuYkNKdE9RU2I0Qnp5ZVBLUzMwR1l4ZVNSRHNwSnkwRVFObFovc0lD?=
 =?utf-8?B?T3RqL21IUkRtMHFDYWdxVTF2WUVJN2ZHY1RVTHA1OVdwRDJVdGtMQVo0UW9N?=
 =?utf-8?B?K0UySEJSS0liTmIwY1QyQTIvTGphUkw0b3cwbWozSDhUUEprdCt6QVZvUEtt?=
 =?utf-8?B?anRjV05jdzZSSit3b3llTjE3S3o3RTFwWkVEeHZveXZ1QzFPWXNtTklwQlVQ?=
 =?utf-8?B?c0dIL0Q5U2RlT0FqWmsyOFdwSnVLVEpBNFQzY0RpeDJoSW9TOVZUZC9jNGxp?=
 =?utf-8?B?RUlIbVlaRFA5eitHSWUzR0pUc01pVEVYbkt0bUFUcThLMUNSTm9HbHA0SVl0?=
 =?utf-8?B?OWZSNHRrcm5Ncm1sSHpaTVBpbjY0YjVWeG8yVG0xOWkwalpUeVRxTFhvSytD?=
 =?utf-8?B?SlJKQzE4c0E1MEpJZEdCeW9LN3M5WEovZFl6eWRBYmRmelFQYW53N2hjNEs5?=
 =?utf-8?B?OTNwOUE2S2JZSmhKc3pIVUZSaWdXU2lpZkZha1RPMWZSNFFYcTNEVWtlVjNN?=
 =?utf-8?B?NGpMTTkzakpBandlOHMzalZibitWUDVVZ0pOVFdOYlJWODlBSW8rWHFRdCt6?=
 =?utf-8?B?NXJCcjFhdnpaY0VQd1BxMkcyaVdZQ2w3dXp1dStERERTMWVsSDlsQmVnTXA4?=
 =?utf-8?B?L3J4SVdNdDhVMjZMRCtzYmh5eEhiekpKWlNXVWJQRVdFdDB5NzU3UGRHTmhw?=
 =?utf-8?B?aWNnN3hSM1FrbHZhakRRaU9wbkxDa1oxSnZPOVkvT0lTWG4wdFVTdC8wZCsy?=
 =?utf-8?B?SGFQcGFacm90Tm91bHdBczZkQ2N3YkFscnplamRXWlBLK1dUK0p4N0R5L3J5?=
 =?utf-8?B?L3VsREhjSFdoRDA0cGZEVFUvWTZxaWpyRmVPUURjM3E1bkdndXBjeEovRmZD?=
 =?utf-8?B?cHRIS3oyNW40eWFMN0NsN0xDeGllZmRwMitNMzl6cnd4YmpYeGV4aGY4UnpF?=
 =?utf-8?B?M0RiNjdRWFFteHRtWUpjZ21wM0x6UksrRUJMRUEveGdzVUlJSnNnSkIrSW9r?=
 =?utf-8?B?V1BYUUVybUtkY2ZDY1VMeFB6Y2RwNnBGRGtBRnJNZXZaTVlDbUJ3VGVFdkxw?=
 =?utf-8?B?NlRvcTh2U1AxL1NmMUpPdFJPakZONmR2Q3hHNGxjaG53VnJEdEFqajRiODlT?=
 =?utf-8?B?bUtBV1pjTkR1UXZGaTc0cXA1VmF6alZuNlRQM0YxMCtDRVNubXB5bHJBOG1D?=
 =?utf-8?B?T0F2aW9EL3RMUVZSUmJPVDRXQUY0MGJ1aStOMVFHNmZQcUhwcHdKVzArM1cv?=
 =?utf-8?B?S0x5cFBvejJQV3JJT0prUHJvVFo3T1ZXcUJkK2dhbTFObGs0S2pKY0RmOVIv?=
 =?utf-8?B?Qlp6SnVNU3gxQlFPc1ZBejRPbm1PRExmbzAzS2w3WW04bk5tdHF1KzVvakti?=
 =?utf-8?B?cm9NdVpCaEpmck96bSt0a2ZEV1ZEcDdhbzdHOUtzMUZ6b0ZxanRYY09HWUJy?=
 =?utf-8?B?dzVNVTF4b1o4bTcydWp5Qjg0K3l2NnhrSTlIMHo3NlZVL1Z1SmFaMG9IU3hz?=
 =?utf-8?B?akk2TmdUYlIwcHJFWXRBTDU0U1FrMlJ3SDArWXVZWkNXcVk5VGpKZkgwMnJt?=
 =?utf-8?B?bStWdHNsRndHaEo0cjh0Lzd0b1RXcHcydktpcjdpYTJ3UjRpQ24zTVptSnlj?=
 =?utf-8?B?TFpLS3lLRFhqMU9QR2VjdlF0OUpjOWorVjY5b0plU0FtSlBwa2tUUUtod2Va?=
 =?utf-8?B?elp2dk92b2lBZEswMkFvcjhyc25jc0RXZmY3bmg4YzY4ZDdHTEhyb29PWU1s?=
 =?utf-8?B?WnZsY2hHb045SjJYOWJIYTQxYllDNmJzSk9NSXJyOFdMQXpYczUycitOQUpV?=
 =?utf-8?B?Sk1jTEhrc1FJdmg3OEF0c1pUWE5KR25EeWtNclZTYmkwVG9pR2tFL29TVkRJ?=
 =?utf-8?B?Um5BOGZuclc2RmV4eVhZNjdUZ3dXSEJleEVvK3lCalE4SjNuWGhjMTlRZ0dB?=
 =?utf-8?B?bE5OM0c1ZUhqMk9iNGZaendNYVIvTUU5N051amtlbUYzc3pSbVZNM2o4cUNu?=
 =?utf-8?B?aVROTHhuMWlOMTRab3l6WjAvYmNtdWNUbEVlMFpyaXJ3NmhpbnZ2b1BQVFo0?=
 =?utf-8?B?NjEwSm1aOFp4T2s3VGxsZ2lTMWFEcnA0VWdpZStaV1ZEYmJkQm1jQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: XLjvawn8ilvCw7F1hcxJ0AQ1S1ACWOBESvG0oLByTIFFAdsZ4sRxqHcSNTV0YOTcFjVvjZPE4Ik6nNXTL/Clv157TNZFRE2869fuPKveeMnHCxOzeEbZ30ISna6MBGKCNxAXPOqAp/AOYtcLjRRZ2mmHsuQGEw/Ap1Qmx4x2nD6xbiWmZeuJkcwlElXSBsdwgqR/FZ8py6i//HQqh66zssAeD1fNh0Bv46XhsE+KGrRvpYWBAtG1BAjPKDBPh/s1YzTgSA8EEC0etBs0/Yc83oYzPntVQtICe4/IiOqysx7dp1cCEtIU8ks6x9hwZxK/Zy8X0JqynNc3qKqLQPo3sg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: d4ec47e7-ffc8-4f0b-a6e3-08df5f74add4
X-MS-Exchange-CrossTenant-originalarrivaltime: 21 Dec 2026 15:11:24.6142 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NOjDSipusHfSqbbqW7isoDSPzh24xXFy5i/ydD0TgaBKOc2aEd0QOv4TpKPG1lgVpnqFkV/M1+EhxW5+gExUid1+VdfsEiexOsLuhQ6fbXY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB876909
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTGFndW5hLCBMdWthc3og
PGx1a2Fzei5sYWd1bmFAaW50ZWwuY29tPg0KPiBTZW50OiAxOSBEZWNlbWJlciAyMDI2IDIxOjA5
DQo+IFRvOiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IFBpb3Jrb3dza2ks
IFBpb3RyIDxwaW90ci5waW9ya293c2tpQGludGVsLmNvbT47IFVwYWRoeWF5LCBUZWphcw0KPiA8
dGVqYXMudXBhZGh5YXlAaW50ZWwuY29tPjsgTGFndW5hLCBMdWthc3ogPGx1a2Fzei5sYWd1bmFA
aW50ZWwuY29tPg0KPiBTdWJqZWN0OiBbUEFUQ0ggdjMgMDEvMTNdIGRybS94ZTogVXBkYXRlIHJl
c2V0IGxvZ3MgaW4gVlJBTSBwYWdlIG9mZmxpbmluZw0KPiANCj4gVGhlIFZSQU0gcGFnZSBvZmZs
aW5pbmcgaGVscGVycyByZXR1cm4gLUVJTyB3aGVuIGEgcGFnZSBjYW4ndCBiZSBvZmZsaW5lZA0K
PiB3aXRob3V0IGEgcmVzZXQgYW5kIGxvZyB0aGF0IFNCUiBpcyByZXF1ZXN0ZWQuIEluIHByZXBh
cmF0aW9uIGZvciBWRiBzdXBwb3J0LA0KPiB3aGVyZSB0aGVzZSBoZWxwZXJzIHdpbGwgYWxzbyBi
ZSB1c2VkIGFuZCB0aGUgcmVxdWlyZWQgcmVzZXQgaXMgYW4gRkxSLCBsZWF2ZQ0KPiB0aGUgY2hv
aWNlIG9mIHJlc2V0IHRvIHRoZSBjYWxsZXI6IHJlbW92ZSAicmVxdWVzdGluZyBTQlIiIGZyb20g
dGhlc2UgbG9ncyBhbmQNCj4gZGVtb3RlIHRoZW0gdG8gZGVidWcsIGFzIGNhbGxlcnMgYWxyZWFk
eSBsb2cgLUVJTy4gS2VlcCBvbmx5IHRoZSByZWFzb24sIHNvIGl0DQo+IGlzIHN0aWxsIHBvc3Np
YmxlIHRvIHRlbGwgd2hpY2ggY2FzZSB3YXMgaGl0Lg0KPiANCj4gV2hpbGUgYXQgaXQsIHVzZSB0
aGUgMHggcHJlZml4IGNvbnNpc3RlbnRseSBmb3IgdGhlIGFkZHJlc3NlcyBpbg0KPiB4ZV90dG1f
dnJhbV9oYW5kbGVfYWRkcl9mYXVsdCgpLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogTHVrYXN6IExh
Z3VuYSA8bHVrYXN6LmxhZ3VuYUBpbnRlbC5jb20+DQo+IFJldmlld2VkLWJ5OiBQaW90ciBQacOz
cmtvd3NraSA8cGlvdHIucGlvcmtvd3NraUBpbnRlbC5jb20+DQoNCk1ha2VzIHNlbnNlLA0KUmV2
aWV3ZWQtYnk6IFRlamFzIFVwYWRoeWF5IDx0ZWphcy51cGFkaHlheUBpbnRlbC5jb20+DQoNClRl
amFzDQo+IC0tLQ0KPiB2MzogVXNlIDB4IHByZWZpeCBjb25zaXN0ZW50bHkgZm9yIGFkZHJlc3Nl
cyAoUGlvdHIpDQo+ICAgICBSZXdvcmQgdGhlIEdTTSBsb2cgdG8gIkNDUy9HU00vRFNNIHJlZ2lv
biIgKFBpb3RyKQ0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV90dG1fdnJhbV9tZ3Iu
YyB8IDI5ICsrKysrKysrKysrKysrLS0tLS0tLS0tLS0tLS0NCj4gIDEgZmlsZSBjaGFuZ2VkLCAx
NCBpbnNlcnRpb25zKCspLCAxNSBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2
ZXJzL2dwdS9kcm0veGUveGVfdHRtX3ZyYW1fbWdyLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0veGUv
eGVfdHRtX3ZyYW1fbWdyLmMNCj4gaW5kZXggZmI1NTJjNjBiZTliLi4wYjQ0MmFhYTZkMDQgMTAw
NjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV90dG1fdnJhbV9tZ3IuYw0KPiArKysg
Yi9kcml2ZXJzL2dwdS9kcm0veGUveGVfdHRtX3ZyYW1fbWdyLmMNCj4gQEAgLTgxOCw4ICs4MTgs
OCBAQCBzdGF0aWMgaW50IHhlX3R0bV92cmFtX3B1cmdlX3BhZ2Uoc3RydWN0IHhlX2RldmljZQ0K
PiAqeGUsIHN0cnVjdCB4ZV9ibyAqYm8pDQo+ICAJICogVGhlIGNhbGxlcidzIHVzZXIrcGlubmVk
IGNoZWNrIHdhcyBsb2NrbGVzcyAobWdyLT5sb2NrIG9ubHkpLCBzbyBhbg0KPiAgCSAqIGV4dGVy
bmFsIHBpbiBjYW4gcmFjZSBpbiBiZWZvcmUgd2UgZ2V0IGhlcmUuIFJlLXZhbGlkYXRlIG5vdyB0
aGF0DQo+ICAJICogd2UgaG9sZCB0aGUgcmVzZXJ2YXRpb24gbG9jayBhbmQgcmVqZWN0IHRoZSBw
dXJnZSBpbnN0ZWFkIG9mDQo+IC0JICogdW5waW5uaW5nIGEgQk8gdXNlcnNwYWNlIHN0aWxsIGV4
cGVjdHMgdG8gYmUgcmVzaWRlbnQuIFJlcXVlc3QgU0JSDQo+IC0JICogdGhlIHNhbWUgd2F5IHRo
ZSBjYWxsZXIncyBvd24gY3JpdGljYWwtQk8gY2hlY2sgZG9lcy4NCj4gKwkgKiB1bnBpbm5pbmcg
YSBCTyB1c2Vyc3BhY2Ugc3RpbGwgZXhwZWN0cyB0byBiZSByZXNpZGVudC4gRmFpbCB3aXRoDQo+
ICsJICogLUVJTyB0aGUgc2FtZSB3YXkgdGhlIGNhbGxlcidzIG93biBjcml0aWNhbC1CTyBjaGVj
ayBkb2VzLg0KPiAgCSAqLw0KPiAgCWlmICh4ZV9ib19pc191c2VyKGJvKSAmJiB4ZV9ib19pc19w
aW5uZWQoYm8pKSB7DQo+ICAJCXhlX2JvX3VubG9jayhibyk7DQo+IEBAIC05NTgsOSArOTU4LDkg
QEAgc3RhdGljIGludCB4ZV90dG1fdnJhbV9yZXNlcnZlX3BhZ2VfYXRfYWRkcihzdHJ1Y3QNCj4g
eGVfZGV2aWNlICp4ZSwgdTY0IGFkZHIsDQo+ICAJCQkJICAgICh4ZV9ib19pc191c2VyKHBibykg
JiYNCj4geGVfYm9faXNfcGlubmVkKHBibykpKSkgew0KPiAgCQkJCWtmcmVlKG5lbnRyeSk7DQo+
ICAJCQkJcGJvX3RvX3B1dCA9IHBibzsNCj4gLQkJCQlkcm1fZXJyKCZ4ZS0+ZHJtLA0KPiAtCQkJ
CQkiJXM6IGFkZHI6IDB4JWxseCBpcyBjcml0aWNhbCBrZXJuZWwgYm8sDQo+IHJlcXVlc3Rpbmcg
U0JSXG4iLA0KPiAtCQkJCQlfX2Z1bmNfXywgYWRkcik7DQo+ICsJCQkJZHJtX2RiZygmeGUtPmRy
bSwNCj4gKwkJCQkJIlBhZ2UgYXQgYWRkcjoweCVsbHggYmVsb25ncyB0byBhDQo+IGNyaXRpY2Fs
IEJPXG4iLA0KPiArCQkJCQlhZGRyKTsNCj4gIAkJCQlicmVhazsNCj4gIAkJCX0NCj4gIAkJCS8q
IFF1ZXVlIGZyZWUodG8tYmUtcHVyZ2VkKSBwYWdlcyAqLyBAQCAtOTk2LDcNCj4gKzk5Niw3IEBA
IHN0YXRpYyBpbnQgeGVfdHRtX3ZyYW1fcmVzZXJ2ZV9wYWdlX2F0X2FkZHIoc3RydWN0IHhlX2Rl
dmljZQ0KPiAqeGUsIHU2NCBhZGRyLA0KPiAgCS8qIERlZmVycmVkIHB1dCBvdXRzaWRlIGxvY2sg
dG8gYXZvaWQgcmVjdXJzaXZlIGRlYWRsb2NrICovDQo+ICAJaWYgKHBib190b19wdXQpIHsNCj4g
IAkJeGVfYm9fcHV0KHBib190b19wdXQpOw0KPiAtCQkvKiBIaW50IFN5c3RlbSBjb250cm9sbGVy
IGRyaXZlciBmb3IgcmVzZXQgd2l0aCAtRUlPICAqLw0KPiArCQkvKiAtRUlPIHRlbGxzIHRoZSBj
YWxsZXIgdGhhdCB0aGUgZGV2aWNlIG5lZWRzIGEgcmVzZXQgKi8NCj4gIAkJcmV0dXJuIC1FSU87
DQo+ICAJfQ0KPiANCj4gQEAgLTEwMTMsOSArMTAxMyw5IEBAIHN0YXRpYyBpbnQNCj4geGVfdHRt
X3ZyYW1fcmVzZXJ2ZV9wYWdlX2F0X2FkZHIoc3RydWN0IHhlX2RldmljZSAqeGUsIHU2NCBhZGRy
LA0KPiAgCQl4ZV9ib19wdXQocGJvKTsNCj4gIAkJaWYgKHJldCA9PSAtRUlPKSB7DQo+ICAJCQkv
KiBSYWNlZCBpbnRvIGFuIGV4dGVybmFsIHBpbiBhZnRlciB0aGUgbG9ja2xlc3MgY2hlY2sNCj4g
YWJvdmUgKi8NCj4gLQkJCWRybV9lcnIoJnhlLT5kcm0sDQo+IC0JCQkJIiVzOiBhZGRyOiAweCVs
bHggYmVjYW1lIGV4dGVybmFsbHkgcGlubmVkLA0KPiByZXF1ZXN0aW5nIFNCUlxuIiwNCj4gLQkJ
CQlfX2Z1bmNfXywgYWRkcik7DQo+ICsJCQlkcm1fZGJnKCZ4ZS0+ZHJtLA0KPiArCQkJCSJQYWdl
IGF0IGFkZHI6MHglbGx4IGJlY2FtZSBleHRlcm5hbGx5DQo+IHBpbm5lZFxuIiwNCj4gKwkJCQlh
ZGRyKTsNCj4gIAkJCXJldHVybiByZXQ7DQo+ICAJCX0NCj4gIAkJaWYgKHJldCkNCj4gQEAgLTEw
NDcsNyArMTA0Nyw3IEBAIHN0YXRpYyBzdHJ1Y3QgeGVfdnJhbV9yZWdpb24NCj4gKnhlX3R0bV92
cmFtX2FkZHJfdG9fcmVnaW9uKHN0cnVjdCB4ZV9kZXZpY2UgKnhlLCB1DQo+IA0KPiAgCS8qDQo+
ICAJICogUmV0dXJuIGFuIGV4cGxpY2l0IGVycm9yIHBvaW50ZXIgc28gdGhlIGNhbGxlciBrbm93
cyB0aGUgYWRkcg0KPiAtCSAqIGlzIGludmFsaWQgYW5kIHNob3VsZCBiZSBpZ25vcmVkLCBOT1Qg
U0JSLg0KPiArCSAqIGlzIGludmFsaWQgYW5kIHNob3VsZCBiZSBpZ25vcmVkLCBOT1QgcmVzZXQu
DQo+ICAJICovDQo+ICAJcmV0dXJuIEVSUl9QVFIoLUVPUE5PVFNVUFApOw0KPiAgfQ0KPiBAQCAt
MTA4MSw3ICsxMDgxLDcgQEAgaW50IHhlX3R0bV92cmFtX2hhbmRsZV9hZGRyX2ZhdWx0KHN0cnVj
dA0KPiB4ZV9kZXZpY2UgKnhlLCB1NjQgYWRkciwgYm9vbCBwZXJtYW5lbnQNCj4gDQo+ICAJLyog
QXNzZXJ0IHRoYXQgdGhlIGFkZHJlc3MgaXMgUEFHRV9TSVpFIGFsaWduZWQgKi8NCj4gIAlpZiAo
V0FSTl9PTl9PTkNFKCFJU19BTElHTkVEKGFkZHIsIFBBR0VfU0laRSkpKSB7DQo+IC0JCWRybV9l
cnIoJnhlLT5kcm0sICJBZGRyZXNzICVsbHggaXMgbm90ICVsdSBhbGlnbmVkIVxuIiwgYWRkciwN
Cj4gUEFHRV9TSVpFKTsNCj4gKwkJZHJtX2VycigmeGUtPmRybSwgIkFkZHJlc3MgMHglbGx4IGlz
IG5vdCAlbHUgYWxpZ25lZCFcbiIsDQo+IGFkZHIsDQo+ICtQQUdFX1NJWkUpOw0KPiAgCQlyZXR1
cm4gLUVJTlZBTDsNCj4gIAl9DQo+IA0KPiBAQCAtMTA5MSwxMyArMTA5MSwxMiBAQCBpbnQgeGVf
dHRtX3ZyYW1faGFuZGxlX2FkZHJfZmF1bHQoc3RydWN0DQo+IHhlX2RldmljZSAqeGUsIHU2NCBh
ZGRyLCBib29sIHBlcm1hbmVudA0KPiAgCQkgKiBUaGUgYWRkciBpcyBvdXRzaWRlIFZSQU0gYW5k
IEdTTS4NCj4gIAkJICogTG9nIGEgZGVidWcgbWVzc2FnZSBpZiBuZWVkZWQsIGFuZCBzYWZlbHkg
ZXhpdC9pZ25vcmUuDQo+ICAJCSAqLw0KPiAtCQlkcm1fZGJnKCZ4ZS0+ZHJtLCAiQWRkcmVzcyAl
bGx4IGlzIG91dCBvZiBib3VuZHMsIGlnbm9yaW5nDQo+IGZhdWx0LlxuIiwgYWRkcik7DQo+ICsJ
CWRybV9kYmcoJnhlLT5kcm0sICJBZGRyZXNzIDB4JWxseCBpcyBvdXQgb2YgYm91bmRzLA0KPiBp
Z25vcmluZw0KPiArZmF1bHRcbiIsIGFkZHIpOw0KPiAgCQlyZXR1cm4gUFRSX0VSUih2cik7DQo+
ICAJfQ0KPiAgCWlmICghdnIpIHsNCj4gLQkJZHJtX2VycigmeGUtPmRybSwgIiVzOiVkIEdTTSBh
ZGRyOiVsbHggZXJyb3IgcmVxdWVzdGluZw0KPiBTQlJcbiIsDQo+IC0JCQlfX2Z1bmNfXywgX19M
SU5FX18sIGFkZHIpOw0KPiAtCQkvKiBIaW50IFN5c3RlbSBjb250cm9sbGVyIGRyaXZlciBmb3Ig
cmVzZXQgd2l0aCAtRUlPICAqLw0KPiArCQlkcm1fZGJnKCZ4ZS0+ZHJtLCAiQWRkcmVzcyAweCVs
bHggaXMgaW4gQ0NTL0dTTS9EU00NCj4gcmVnaW9uXG4iLCBhZGRyKTsNCj4gKwkJLyogLUVJTyB0
ZWxscyB0aGUgY2FsbGVyIHRoYXQgdGhlIGRldmljZSBuZWVkcyBhIHJlc2V0ICovDQo+ICAJCXJl
dHVybiAtRUlPOw0KPiAgCX0NCj4gIAl2cmFtX21nciA9ICZ2ci0+dHRtOw0KPiAtLQ0KPiAyLjQz
LjANCg0K
