Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1DB0606A33C
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:15:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CKvJrKEh
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 78DC41128AD;
	Wed, 16 Dec 2026 13:15:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 38D421128B5
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:15:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797426938; x=1828962938;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=iiOYoDnHwWZVrsmRnhteTo7QIm+rua1MmT6YIqKrf2Q=;
 b=CKvJrKEhwJ3cgyosqX19/Dsz5QviF+gIdVceC+3H+XqdJz7Th4xdRfOW
 l1ZEQjf9SAmtuIKZpFgwvoPP0ORCulzALDMTnRLUt6OIeWhPScWTQIX6h
 EP6Q6cj0UaSIBXsHgPwWtPD5q4uhki8mY5AcXezIQIRECsosG81IsEql/
 yyeW6+MYULOF6nunnsCePiGTA0RLlTdi1K8Uv3xuY6xk0ZMDruzEFX4IN
 ED3ESR7M7qVBmZNjBERnDzyhOhSfmfTrG+rozFp1zStEV02fqhXonJ8qR
 C9Db8WsAXgvTRg7iPaT9TY0C0RDUDP5DuwwS9ffpHWLli8HvFjjEQYMaE g==;
X-CSE-ConnectionGUID: ++BTyfafRzmo7O/VlS8xaw==
X-CSE-MsgGUID: RfRRYEZtRAa4ow9T7lDSvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6417050"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6417050"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:15:37 -0800
X-CSE-ConnectionGUID: Y5Us3igZRP65bt5xZz5lSw==
X-CSE-MsgGUID: NAzeluYkS/6HlOfoSFOq3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19065436"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa011.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:15:37 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:15:36 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:15:36 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.21) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:15:34 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qyBpGpM//7JMgDmo8njRR7be6HRS6PMwO/T6cKjxEHavrs410bTraKwF2XytgtbxOHQ2g2tXhLayRZjON8WKQ8I9HMmiMLDk75vssyrhSNEuAieEVZwTEXZDJWaweNC0FiJkcOBFrRB/2oQkCE5PynHiXPjIpI0zYjrldZOnvc9m5gbXQW8l+4NxUDfpq35D7aDWdF6EyjcNxmYAm9tsduXuyTnSk7EEgT0XZA1jSXmBwNSfM9nWKCiOUBtXmVE3J4tRGzsEa0E+HRZ2izF1yS+U0NDO5o32OA5MB1YNglI0tVrxYxeUcfz073Hqc4kj3OJF2eHvQZhRS+sksCF/Ow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=iiOYoDnHwWZVrsmRnhteTo7QIm+rua1MmT6YIqKrf2Q=;
 b=ogMdVAvaQ2KSds+GCXr9op17oOhSOBS4vmJceFxDfhEd9WwtrcXUAJKCF2q4xDbJGPUuIWROvK4OUwtn5t8uBOoQJrVn8bmfISPb7ZtwhtFpEXo45sgO9+mHcKotvslXZWsq5G3fipMAZTwgCJsazAczZPTmz2VJdgc+jJ9shQ0fOn3wdodrAeS5VQJFNyuSq/o832Gj6SjswjmWGUcTPGyrSsniQHd9uG0A1nP9OH9rNofNSJKLFke/U8O2Mpl5EPRWfRhXWmE0SRpT6agfzq6n41isv3+1B0UOKv/F6cMivOyBtgMAEDJD5X6ShCt9IMCoLF6UwE+6vOjMOTqcLw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 DS0PR11MB6494.namprd11.prod.outlook.com (2603:10b6:8:c2::14) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.18; Wed, 16 Dec 2026 13:15:31 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 13:15:31 +0000
From: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Tauro,
 Riana" <riana.tauro@intel.com>, "Koujalagi, Mallesh"
 <mallesh.koujalagi@intel.com>
CC: "Anirban, Sk" <sk.anirban@intel.com>, "Poosa, Karthik"
 <karthik.poosa@intel.com>, "Jadav, Raag" <raag.jadav@intel.com>, "Gupta,
 Anshuman" <anshuman.gupta@intel.com>
Subject: Re: [PATCH v2] drm/xe/ras: Improve error log messages
Thread-Topic: [PATCH v2] drm/xe/ras: Improve error log messages
Thread-Index: AQHdjI8PhGUK7I8XCE2tGjKHHeSGN7dfIqMAgAAK3oCAAAVeAIAAQSeAgAAx5oA=
Date: Wed, 16 Dec 2026 13:15:31 +0000
Message-ID: <05d341dde3ca2bb6c1932824c1ee76d20b4b6829.camel@intel.com>
References: <20261215122230.2580833-2-mallesh.koujalagi@intel.com>
 <2fa7cdfe-02c8-4157-85b1-1b1341de26a6@intel.com>
 <6946e09a-5a3a-45eb-97d8-3b4bbd5210cb@intel.com>
 <b71f51a4-15c2-45b1-bf73-2fd1a74bb921@intel.com>
 <5146eeb8-3154-46af-8e4f-e53e7a15a9ac@intel.com>
In-Reply-To: <5146eeb8-3154-46af-8e4f-e53e7a15a9ac@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.60.2 (3.60.2-3.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR11MB5990:EE_|DS0PR11MB6494:EE_
x-ms-office365-filtering-correlation-id: b7b48375-15bf-444a-ae49-08df5b76a914
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|22082099003|18002099003|38070700021|261021130227099003|10067099003|261022115727099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021135927099003|261021133027099003|261021123027099003|261022075727099003|261021121427099003|261022113327099003|261026130827099003|261026135527099003|261102123227099003|261009223027099003|11063799006|56012099006|4143699003;
x-microsoft-antispam-message-info: cGkPy/zbNKpnDew1SmmkdhLnkYsgYbprFsgyEL/XeYDOVeQnDIWrYjEHuDQm9rDm6YTMlVli82++/ju+AhCS+w8nTw6qdQwEhLFbDwCVJCnBzOl0R8rhvirU8zui6lyZi+0uj8eyHWUYth8LPEFsJ7PLEBQ3pHWKhMbTADNgVJyQRn8KKCGTDDTl4dOCVXJ3n90mb40d5sRGpRGiCiSkni9jNZlqtM+chcrucs+ySDDf9P7KXpCzJMdY5a2d10Fm2gUZ9lZ+Y7cZlhjnFMikhcck9b32oVr3/R91JfqxYTuVoORQ8+OCU4GhQAry1NKAepqUgW52dj5RCRPCXRVTndPz4Wkv3uhv7Z8Kz2p2YD3YZ1xHeiFop3ECVAXhsWRYAKviftMWt3EriLW8r09Me2ESSueFu81w9Ov6z5KQYSh0ebAOjqrttXtcotbowZ1e3Erbdbm5uL3Hq1SYRMKnepDlCdbd4Fv+ipBn6mURQL4TDPxcenYd/MpCq2BzS5uCHfEg1O21jzqEVpKwiOqDyBdAhENLo3rojj26UlAxWIsnghbNujMxxA/fcZ9mjQJt9bxNZ+iq9fTf1s8qEl/u1gf3vP/bK6qmQPjZDQvsJxDAu28G05PWJboZHszXhh/uN/acfuIh0z/0ZSl/9+nQLgRjPgLOypxa76ixHvQdpO638YM+LC2TppeIuqO573HCIWc+95gbLYILXcWw1bF7CJF7DZ7VRhp8zSfQfX6gRiE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(22082099003)(18002099003)(38070700021)(261021130227099003)(10067099003)(261022115727099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021135927099003)(261021133027099003)(261021123027099003)(261022075727099003)(261021121427099003)(261022113327099003)(261026130827099003)(261026135527099003)(261102123227099003)(261009223027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?M0kya2ZNelZvOWVhVFZXR25vZHdHWFlRMzVjS2RlaWlNaFI1bFVGOEF3cW9Q?=
 =?utf-8?B?bFIrSTVhR25UVzlhQ1dVMFUxOVNDZVIveWVjMW43QVNBclFYamRKb2VoV1pF?=
 =?utf-8?B?eWozSXVPTmlSTFplVE5SUEJ1SXNPZEwrc1UwUytxYzNmMjRpRm51NmVyWE5n?=
 =?utf-8?B?aHZCbyttbi9GRjVqOS9WT0pRZDBYVVhQTEVtNmNWanI2eDViMWRKRXltSGs2?=
 =?utf-8?B?UXNURWozQzVBMzlKVEZ2VFdZWGZmbk9RY0ttMmd1cU0zSmZTYm5MV2VteFJ6?=
 =?utf-8?B?MWRtdVNROTVQbHN6d21uWkxnZFJiLzAxMUltVzlZMFpWdUpkYWdHaWQxaFNI?=
 =?utf-8?B?WnlheXl6blE2OHkrajNmdFNxdC93eGNrSlo3WXN5a0ZDM29vdEZLem1JcXY3?=
 =?utf-8?B?UnNQZEluOFNScXpTUVpBa1RJUldLSGViQXc5cmRSQkhXRHY0NDVGeXlyaHdG?=
 =?utf-8?B?NjJaVDN2UlJJQnFUS2FOR1NvdDNneFlXQ2Q3OVJGRmhkb25Ic0xRQ204SDZv?=
 =?utf-8?B?cTBnR0JZbkRyVDlHREhJaDNYdWpxRXMxTWMvQnp6Y0JVclJNd2NodWlkOFNY?=
 =?utf-8?B?YzYydk0yUUE5L2pIS2UxTFdnQ3RLUW96RzdzSWg2TXRmWnFkbWpMNHQvWDVl?=
 =?utf-8?B?elFjU2FaMDZ0OXJwNVljWkkvcjZ3aWpsSUt0ODZlMWxja01kSUplNkZ2Z05r?=
 =?utf-8?B?Ni9FV0RUOWIxbkpFcVhqSk5DMzhYdmVybnBndjRzbXpTek80ZDZ5NUlsQXJ0?=
 =?utf-8?B?NnQ3MzlRNlF6SzFDWCtibjU1MDVlRXlmTDZ6c3R0Z2FlT2lLYzdqSGo4WUVW?=
 =?utf-8?B?YmdGOVFlbHVxVFdYYXdMQmJOR0tLL1ZHcUxZa1ZMZGRkRzJnc0VYQUIrMis2?=
 =?utf-8?B?Z29hWEtNLzlrSzVSVWsrM1l4UkszRzREOGhORzZFcmhZK3dWQjg4SE9oVWcr?=
 =?utf-8?B?eXh6YWhDWWNMVGlQZzNnNFdtdXpnWlk4cDU2YUJTRHcrL3lxSWgvRjBaelZZ?=
 =?utf-8?B?R3paNWtXU1NMdTh6UUk2WmY1RlNOeE4reHQ5NjN1RHoxR3N0WCtHM1p6M1lG?=
 =?utf-8?B?b2RxakNPeVNONlkycUo4WVdqb2wwbVBTaCtQa3R6enJiNHg0MEVrY1RneHdY?=
 =?utf-8?B?VUJkdUp6WDF1b2h4NHc0L3N4Uy90czJNYW1Od1hQVmhQMGtTb2NnQkxJcGgw?=
 =?utf-8?B?WHIyTE9TcExVVldhVzdMZTZsSHVXbkFsVHBhbUdlSDUvMEtxS2F3OXY4NENa?=
 =?utf-8?B?RW1lS2ZlQ1REa04rd1FLS1Yyb1NxOHF4MXdpQzNQSk9rcDF5TGVYZ0dXc1Z1?=
 =?utf-8?B?SFpXcE5xdTE0Q1F6MTRaRlFXbStxTXZDNU54ei9PaDU4Z0x3NUdZWkV6cXI5?=
 =?utf-8?B?MUxXZFNjQ3BYNmVnSnF5bGdiQUE4eHFmYzBBZDNBYkZBWlU3c29aM01yYXl0?=
 =?utf-8?B?RW9UNXkzNGJrMysvNkk2Wi9WRlNoVC9kYUtiSjF6WWhCbmoxYlpydXBWR1Mz?=
 =?utf-8?B?SlRYZTUwUWJKYk1pNVVuUXNVbncvMnJDK2lsTDNzWVhGWkZxQUk0OWM2WDZI?=
 =?utf-8?B?cXllNzhqNUNSTXN1Ri9RMEx3T1ZNUU5uQWdtVkVEbmp1bURjaDFtK2phWStO?=
 =?utf-8?B?VEl2cVJaVzZQRGQ0ZGpEd1o2OGZUNW40dVF1dEhBZW9yZHlqSnhRQkNaa2Nh?=
 =?utf-8?B?OUE0WDhnOTJEWVFqOTdaUDlpYmVXSnpmTVFLelc5bVZpS0ppYlNvdEoyeEFH?=
 =?utf-8?B?UThZQmhveEJzNmo2Q0FvK0gvYzBGS1pXSGJ6NHk0VUhDSzZtTkxoOWJsdGJu?=
 =?utf-8?B?M0lPbjVmQ1d3elBKdnVpZ0R4c2xqc1JmN1BLRTJyaGV4dTdUVlNBYXAyeGdP?=
 =?utf-8?B?ZE03QkswYm5Cckdldm5aaGJiNnlpN2wwa1pMNW53S1BvSVFSNGVSeEVxK1F0?=
 =?utf-8?B?MVhOTmZHUnhpclA5ZVNOVjRkV0hQdkNsTFBBanEvTXNKQWl2UEpHTSt6TlN4?=
 =?utf-8?B?Snk4YmhIUkt0ZFdpR0Q2NStSbFlCbTBzenpsa3lNZXVVbFF5UUNkVnpJZUV0?=
 =?utf-8?B?VFE3K1Z0bXJDVmk3eUcyY1AyVnJSSFFPK2dhV09uS0NkUTF1SzAxbFJ2cE1h?=
 =?utf-8?B?N1pjTTIvZFBEZnc3d1UvbnFBcStQdVFidGxSYVNuQ1FSSE9XcFBQa2JhYnJ5?=
 =?utf-8?B?UGU1OXlLSHBRdW8xVnFvMEI0ZFo3aWpwdk16MGxadEJielB6V09MditxMS8w?=
 =?utf-8?B?bkpnTVRpbFZoN0ZBdDE0dEJZM3JCQnQzNlZsL1cyMXM0d050THFDK29wTzF5?=
 =?utf-8?B?QlVYSW5tRFlvSDFaN1QvUWF0WlF3TGtlVEUwVHNxSFZxK3lSOC9LOEY1bm1p?=
 =?utf-8?Q?33qCENUN82Lwi4pc=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <F40F4450E13D534B82F6254D4778940A@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: CYEQJKhYs/QzK14u/pg7Yurb5GhzvozjqlThfVfBZay6kWdszyujkdPfLEVEbgdBu5PMR9qT1z5Vt8v7ivMYwn/Hr1AO/8GYuTt9DZ2Bah2Lc2DNZmnsghuudSAcVLXjDdvd1nklrhlEls2Qu4ed1oGVQuV7ZrLchTQPIc+cv8IhoGdw7ruPHlC3BnwCbPp+M96di8gjZqec6DGD9sNe8I18eeVVi6Ib1oZltSWxr+SHtpPtUG6q0I3AcEUKY8FxjBIjwxDhza76OjcwxhNwnz/lDImIv/Mpv6a8X623HZLw1gPz6wKy4Xzw2Tv2EI/qJuEw9yIvGgQnAiZZJpRIbg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b7b48375-15bf-444a-ae49-08df5b76a914
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:15:31.0374 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: nBWbWIUo+idu1tZZ1R5jzp7GIQRJ1/HdOEPKAmZ3f3GcWGJzOhlNj2r0S0c2PnPFh1M+/zc1sNlZ4SDxhqXZDA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6494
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
X-Spam-Status: No, score=-17.5 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTE2IGF0IDE1OjQ2ICswNTMwLCBOaWxhd2FyLCBCYWRhbCB3cm90ZToN
Cj4gDQo+IE9uIDE2LTEyLTIwMjYgMTE6NTMsIFRhdXJvLCBSaWFuYSB3cm90ZToNCj4gPiANCj4g
PiBPbiAxNi0xMi0yMDI2IDExOjM0LCBOaWxhd2FyLCBCYWRhbCB3cm90ZToNCj4gPiA+IA0KPiA+
ID4gT24gMTYtMTItMjAyNiAxMDo1NSwgVGF1cm8sIFJpYW5hIHdyb3RlOg0KPiA+ID4gPiANCj4g
PiA+ID4gT24gMTUtMTItMjAyNiAxNzo1MiwgTWFsbGVzaCBLb3VqYWxhZ2kgd3JvdGU6DQo+ID4g
PiA+ID4gQ3VycmVudGx5LCAiVW5rbm93biIgaXMgbG9nZ2VkIGZvciBnZW5lcmljIFNvQyBpbnRl
cm5hbCBhbmQNCj4gPiA+ID4gPiBkZXZpY2UgbWVtb3J5IGVycm9ycyB0aGF0IGRvIG5vdCByZXF1
aXJlIHNwZWNpYWwgaGFuZGxpbmcsDQo+ID4gPiA+ID4gd2hpY2ggaXMNCj4gPiA+ID4gPiBtaXNs
ZWFkaW5nLg0KPiA+ID4gPiA+IA0KPiA+ID4gPiA+IFJlbW92ZSAiVW5rbm93biIgZnJvbSB0aGVz
ZSBtZXNzYWdlcyBhbmQgaW5jbHVkZSB0aGUgZXJyb3INCj4gPiA+ID4gPiBjYXRlZ29yeQ0KPiA+
ID4gPiA+IGZvciBkZXZpY2UgbWVtb3J5IGVycm9ycyB0byBoZWxwIHdpdGggZGVidWdnaW5nLg0K
PiA+ID4gPiA+IA0KPiA+ID4gPiA+IEZpeGVzOiAyZGQ1NGY1ZjM3NDUgKCJkcm0veGUveGVfcmFz
OiBSZXBvcnQgZGV2aWNlIG1lbW9yeQ0KPiA+ID4gPiA+IGVycm9ycyANCj4gPiA+ID4gPiB1c2lu
ZyBTSUdJRCIpDQo+ID4gPiA+ID4gRml4ZXM6IDg5NjMxMTMxOTk2OCAoImRybS94ZS94ZV9yYXM6
IFJlcG9ydCBzb2MgaW50ZXJuYWwNCj4gPiA+ID4gPiBlcnJvcnMgDQo+ID4gPiA+ID4gdXNpbmcg
U0lHSUQiKQ0KPiA+ID4gDQo+ID4gPiBXaHkgZml4ZXM6IHRhZ3MgaGVyZT8gQ2hhbmdlIGlzIG5v
dCBmaXhpbmcgYW55IGlzc3VlLCBpdCBpcyBqdXN0IA0KPiA+ID4gbG9nZ2luZyBpbXByb3ZlbWVu
dC4NCj4gPiANCj4gPiBUaGVzZSBhcmUgZ2VuZXJpYyBlcnJvcnMgd2l0aCBhIGNvbW1vbiBoYW5k
bGluZyBpbiB4ZSBrbWQuIEl0IA0KPiA+IHNob3VsZG4ndCBiZSBwcmludGVkIGFzDQo+ID4gdW5r
bm93bi4gU2hvdWxkIGhhdmUgYSBnZW5lcmljIHByaW50IGFzIGZpcm13YXJlIHJlcG9ydHMgdGhl
bSBhcyANCj4gPiBiZWxvbmdpbmcgdG8gc29jDQo+ID4gaW50ZXJuYWwgb3IgZGV2aWNlIG1lbW9y
eSBlcnJvciBjbGFzcw0KPiANCj4gSSdtIGZpbmUgd2l0aCByZW1vdmluZyAiVW5rbm93biIuIFNp
bmNlIHRoaXMgaXMgYSBsb2dnaW5nLW9ubHkNCj4gY2hhbmdlLCBJIA0KPiBkb24ndCB0aGluayB0
aGUgRml4ZXM6IHRhZ3MgYXJlIG5lY2Vzc2FyeSwgYnV0IEkgd29uJ3QgaW5zaXN0Lg0KDQpCYWRh
bCBoYXMgYSBwb2ludC4NCkkgYWxyZWFkeSBnb3QgbW9ja2VkIGluIG90aGVyIGNhc2VzIHRyeWlu
ZyB0byBwdXQgRml4ZXMgb24gc21hbGwNCnRoaW5ncy4NCkZpeGVzIGlzIGZvciByZWFsIGJ1Z3Mg
YW5kIHNob3VsZCBiZSByZW1vdmVkIGZyb20gaGVyZSB3aGlsZSBtZXJnaW5nDQp0aGlzIHBhdGNo
Lg0KDQo+IA0KPiBUaGFua3MsDQo+IEJhZGFsDQo+IA0KPiA+IA0KPiA+ID4gDQo+ID4gPiBUaGFu
a3MsDQo+ID4gPiBCYWRhbA0KPiA+ID4gDQo+ID4gPiA+ID4gQ2M6IFJpYW5hIFRhdXJvIDxyaWFu
YS50YXVyb0BpbnRlbC5jb20+DQo+ID4gPiA+ID4gU2lnbmVkLW9mZi1ieTogTWFsbGVzaCBLb3Vq
YWxhZ2kNCj4gPiA+ID4gPiA8bWFsbGVzaC5rb3VqYWxhZ2lAaW50ZWwuY29tPg0KPiA+ID4gPiAN
Cj4gPiA+ID4gTEdUTQ0KPiA+ID4gPiANCj4gPiA+ID4gUmV2aWV3ZWQtYnk6IFJpYW5hIFRhdXJv
IDxyaWFuYS50YXVyb0BpbnRlbC5jb20+DQo+ID4gPiA+IA0KPiA+ID4gPiA+IC0tLQ0KPiA+ID4g
PiA+IHYyOg0KPiA+ID4gPiA+IC0gVXBkYXRlIGNvbW1pdCBtZXNzYWdlLiAoU2FzaGlrbywgUmlh
bmEpDQo+ID4gPiA+ID4gLS0tDQo+ID4gPiA+ID4gwqAgZHJpdmVycy9ncHUvZHJtL3hlL3hlX3Jh
cy5jIHwgNCArKy0tDQo+ID4gPiA+ID4gwqAgMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygr
KSwgMiBkZWxldGlvbnMoLSkNCj4gPiA+ID4gPiANCj4gPiA+ID4gPiBkaWZmIC0tZ2l0IGEvZHJp
dmVycy9ncHUvZHJtL3hlL3hlX3Jhcy5jDQo+ID4gPiA+ID4gYi9kcml2ZXJzL2dwdS9kcm0veGUv
eGVfcmFzLmMNCj4gPiA+ID4gPiBpbmRleCA0YzBhYzIxYTExNGEuLmY1MjQ5YjRjZDk3NiAxMDA2
NDQNCj4gPiA+ID4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfcmFzLmMNCj4gPiA+ID4g
PiArKysgYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfcmFzLmMNCj4gPiA+ID4gPiBAQCAtNjY0LDcg
KzY2NCw3IEBAIHN0YXRpYyB1OA0KPiA+ID4gPiA+IGhhbmRsZV9zb2NfaW50ZXJuYWxfZXJyb3Jz
KHN0cnVjdCANCj4gPiA+ID4gPiB4ZV9kZXZpY2UgKnhlLCBzdHJ1Y3QgeGVfcmFzX2Vycm9yX2EN
Cj4gPiA+ID4gPiDCoMKgwqDCoMKgIG1lbWNweSgmcmF3X3NvdXJjZSwgc291cmNlLCBzaXplb2Yo
cmF3X3NvdXJjZSkpOw0KPiA+ID4gPiA+IMKgwqDCoMKgwqAgeGVfbG9nX2NvbXAoeGUsIA0KPiA+
ID4gPiA+IHJhc19zZXZfdG9fY3Blcl9zZXYoYXJyLT5jb3VudGVyLmNvbW1vbi5zZXZlcml0eSks
DQo+ID4gPiA+ID4gU09DX0lOVEVSTkFMLA0KPiA+ID4gPiA+IMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgICZhcnItPmNvdW50ZXIsIHNpemVvZihhcnItPmNvdW50ZXIpLA0KPiA+ID4gPiA+IC3C
oMKgwqDCoMKgwqDCoMKgwqDCoMKgICJVbmtub3duIGVycm9yIGRldGVjdGVkOiAweCUwOHhcbiIs
IHJhd19zb3VyY2UpOw0KPiA+ID4gPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgICJlcnJvciBk
ZXRlY3RlZDogMHglMDh4XG4iLCByYXdfc291cmNlKTsNCj4gPiA+ID4gPiDCoMKgwqDCoMKgIHJl
dHVybiBYRV9SQVNfUkVDT1ZFUllfQUNUSU9OX1JFU0VUOw0KPiA+ID4gPiA+IMKgIH0NCj4gPiA+
ID4gPiDCoCBAQCAtNzIwLDcgKzcyMCw3IEBAIHN0YXRpYyB1OA0KPiA+ID4gPiA+IGhhbmRsZV9k
ZXZpY2VfbWVtb3J5X2Vycm9ycyhzdHJ1Y3QgDQo+ID4gPiA+ID4geGVfZGV2aWNlICp4ZSwgc3Ry
dWN0IHhlX3Jhc19lcnJvcl8NCj4gPiA+ID4gPiDCoMKgwqDCoMKgwqDCoMKgwqAgYnJlYWs7DQo+
ID4gPiA+ID4gwqDCoMKgwqDCoCBkZWZhdWx0Og0KPiA+ID4gPiA+IMKgwqDCoMKgwqDCoMKgwqDC
oCB4ZV9sb2dfY29tcCh4ZSwgY3Blcl9zZXYsIERFVklDRV9NRU1PUlksICZhcnItDQo+ID4gPiA+
ID4gPmNvdW50ZXIsIA0KPiA+ID4gPiA+IHNpemVvZihhcnItPmNvdW50ZXIpLA0KPiA+ID4gPiA+
IC3CoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgIlVua25vd24gZXJyb3IgZGV0ZWN0ZWRc
biIpOw0KPiA+ID4gPiA+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgImVycm9yIGRl
dGVjdGVkOiAweCUwOHhcbiIsIGluZm8tPmNhdGVnb3J5KTsNCj4gPiA+ID4gPiDCoMKgwqDCoMKg
wqDCoMKgwqAgcmV0dXJuIFhFX1JBU19SRUNPVkVSWV9BQ1RJT05fUkVTRVQ7DQo+ID4gPiA+ID4g
wqDCoMKgwqDCoCB9DQo=
