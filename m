Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E4E2606A339
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 08:13:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GicrOlWX
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 01A2810EF93;
	Tue, 22 Dec 2026 08:13:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 22F8910E1E7;
 Tue, 22 Dec 2026 08:13:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797927187; x=1829463187;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Haj9UJAvFsUckUg6oxhPeU9223UbvEC+hbpBPlLVcRQ=;
 b=GicrOlWXt2GmKFi7b23jchsvjOoTMO4YaK3cQL2cGognlla4tm2TnU7Z
 k4T0pXKjpCUw2XNddfFv4jUX+od61uU9dN1zLr0ihQHc8BVHXPSbDOHzR
 b75pPDmG7sLmBhqY/4ClX72FbhqK2r1BjnWCRyfVfOgMUFQAIVO6G2v4N
 1gi0NMAnR25E1+CzSrYLv39aSMAYs3c2QZoe+TJbeW7kilx2QmA6dFsvl
 glsXYdsK3M0K8MfJ0NciDZ+reM1faDoPf0WwgVAfxtVij3wSA9Rm4WrDg
 30xmUPxtZyeK2l7So8QDotKlu+nnszTgpvK12f2TBpizmq3UyD/Toq+eg g==;
X-CSE-ConnectionGUID: VlBaV0yNSIKD8zpwnWNCYw==
X-CSE-MsgGUID: q2jR7dIiS96Yhw7NShERCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7034667"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7034667"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:13:06 -0800
X-CSE-ConnectionGUID: zbbONsOSSpOFBrPM3PaUpQ==
X-CSE-MsgGUID: lOgMPlrbStyOEGqObT8ZbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="10561420"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:13:07 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:13:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 00:13:05 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.3) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:13:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=KBhPSRHqYPwYOJVTnWTflc/YZqSVgzxXCYEUtiXBfZt7PGZ8+xOb1u0xGFz1tmvoWr2ny7fY2f+K06sRY+Nx1Mq8HaWUTq1ZkUFhFOO/ydDxDfYT4jTrY+hCD6qFegWIUo0JXwVF2DIJpX++pJsXPKqL5h/1USWbF4CrUTrcpn6yUTBZ39f+j/+eKDlMViS2ysy1itfZwEa57dAMt2u3bIFM5CXx03sZjxajhIb6L+vc3kz6CiaQZnRut6gZZAfJLusHNH+PX+P0/3tiUtkfO/fdEEWvX6lkiJTzoPGC3mhVOLPjCZjI3hsnvWnh/KFOH8TmUtoFjsPvt/H9CayAjw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Haj9UJAvFsUckUg6oxhPeU9223UbvEC+hbpBPlLVcRQ=;
 b=OiNAL4A4VfPEOnDM/ceYVmI5fp3Sd1Hf/dXZKekeREBf8PGS9ZucBGjXGhF5xJX361RQeLWp4s8lNm2CJM5gC03D+Ev0f6IksFQ94biz6CoBQiikRWS9qw8sOEX+It6aFtxaYXwL8Ld7YuHqH8yB87hGoZtgtfnbNbUGeRblnsCwveeLv4/al5hvdau3fbbhIanZzgstcynlH1DPEWTIJzLdZ/rZnomxwt2G64WJuqP5nX3RoIcthQ5T9ycE5SAr5bBm2xlHK3nYtH3AOd2xcOJuqmW38oba+0OPBfaQEuDdBRBxR4jLR6ouFN/PWDfofDrcoYdnjMHYCwDeFrhj7A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by DS4PPF821BFB4AC.namprd11.prod.outlook.com (2603:10b6:f:fc02::37)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:13:02 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 08:13:00 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
CC: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
Subject: RE: [PATCH v6 5/5] drm/i915/psr: Don't use the trans push with joiner
Thread-Topic: [PATCH v6 5/5] drm/i915/psr: Don't use the trans push with joiner
Thread-Index: AQHdkTj8ckT/GraT50Wy4oGz0IgXBbdnmjqAgAEbrdA=
Date: Tue, 22 Dec 2026 08:13:00 +0000
Message-ID: <MW4PR11MB65707D3844DC6E3D9B34549AEF58A@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-6-mika.kahola@intel.com>
 <23dd45106da98fa2dc4471362b454c7e43f233ef.camel@intel.com>
In-Reply-To: <23dd45106da98fa2dc4471362b454c7e43f233ef.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|DS4PPF821BFB4AC:EE_
x-ms-office365-filtering-correlation-id: fe229c57-5bd3-457e-d89e-08df6003650b
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|261021121427099003|261021123027099003|261009223027099003|10067099003|261102123227099003|261026121527099003|11063799006|5023799004|56012099006|4143699003|38070700021|22082099003|18002099003;
x-microsoft-antispam-message-info: Ms4xDb6S/jH7/OpTNJYCpJOWkMrwphRO2LqOCisMVFpWgODoENEBhqe1aN077ZAU6guDHnyf0g3+RfAyjB2X+Gfpd9eSvgj+K5anJerYYr71E0Z1w6NYXaSx47NQBxPpWJbBnGk0qwHmKGSClpDY6UhaZurBHT8sREbuRUPnGdh7S28rANSIkX6+srOqP8j7zFxCdq/82PKuD0v52YYPjLQe34mVclHOK7My9EvgYQecTbhgwzJgczRGx2QsBQm7FydKFNppdIghE3nmAnxSytdohij7kTcigsRZGpbeB0sE0l7T1buQyTjt14heJo5SEfDNP2HpxyB5xLQD3PjoPglxeixz43VXnKFfcSFhlTtkfhSOjire4O5g75UC6KiI5Wci7b8rMZJhrn8y8XX3CWlcm4k+TE6/udPYNQRXTk7jKHju0XrEFmMoCAJfqC+Nqya3XcdE0dKA6gkSbROlAQjcDqMVfBQGCkW8Nfp671j+13co+GukWEEifGi4G7NK2q/p7vbCHRI74DXWOg3iHsg86p3KWNcqNI85DpYxedOCAP1HvJiYwSZRfabs04zbRul6nWBCUO8g5QLbCPZ6DRx3LG1ShF3oR6bYulV/3dueG7z0Fe5Eqq7nBkm5tarvGji4D95nGJll1dPjvro8v51EFlPZ+YWzuwKkdR5EhboGRAcmzpHrV9UVjiNafbeHqL1y3SWhGXvhOq610GeSkeITMoaIhAyhVBIxcmb830Q=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(261021121427099003)(261021123027099003)(261009223027099003)(10067099003)(261102123227099003)(261026121527099003)(11063799006)(5023799004)(56012099006)(4143699003)(38070700021)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?bFRrWkJzeXFOYmhZMTBHUCtSd2U0a2o2MmptQ2N3MmZFOCtuZnZhVVlmMjlx?=
 =?utf-8?B?WDhySmkwRmxNZW1xQUhONjIxODZLV0NsanFLdUdEVTA1YU9ZUmgvV2NDZWxh?=
 =?utf-8?B?cHhHOGpvbkxmTlc0Z1B2dFQzbGs5am9jSjlCTFVxdEFzUGlXK1QzazRsZVp5?=
 =?utf-8?B?cVY1MHV2UGVDYkwwRW82S2RlMnY2elhUNEtHeFpNVnYzZXM2OXRNb2wrWUJS?=
 =?utf-8?B?TDRhNG4xMy90Nm1SRDRYQW0rbjFQbDNUS2k4ZDQrSVFrSHpla2dmb0Fja21q?=
 =?utf-8?B?c29hc0pHNnQzS2RvSUJ6V2dsUDc1VXlkUW1wOHZEMTdMZnFjVm9GZmJndC9a?=
 =?utf-8?B?b0tvdldYVjdkaVJYbEpFd2tqZ1dZTkhkK0psOHdhZGFtbWVhOFI1NWswOUJT?=
 =?utf-8?B?UnJsRU5SaTFZY0xWcW5oOEVYQVEreVQxdnk1TXAwS3VUVXIwaG43TUNqLzBP?=
 =?utf-8?B?cmEwVjl5OXFHbFJKVzZ6eWNpQXdWV0pRdGZlUGlVZTlNbE9zVGhra21sa3lF?=
 =?utf-8?B?UE1VTW0xYzZkMkVvV1RYTVM0YlpiRGZNbmtyMXZ2UVZJa3RTdnF0Z3Z2TGVk?=
 =?utf-8?B?c0wzSmlOaTNLdEtpalNqaVl2czduTVpZekN3a0NYS090djFHYnh3Qkd5Wlc2?=
 =?utf-8?B?WW5WV3NTdXB2d2M4eWpxS1IxSEdxT3RLU1g0ZXpnYXpQK1gvOHF5ZUhmeHll?=
 =?utf-8?B?UFMrTzJ2MTE2c1hFWW9PblNWTUM4NlhmaEE4MzljOXc4VlBqaFNIVkhWS2gw?=
 =?utf-8?B?cWJXTE5KOGcraTI2dzhGaUtlMmV0dFZmRy9nWjkrUURiUFFXVWgzQzRHbm8y?=
 =?utf-8?B?WlBWOWl3NE9XWWZpQWIxQk5zWUtFSTN6QW90MUc0YWV0VFR5ak84TGtCcTQx?=
 =?utf-8?B?NFZuTEpub0hWYUFHbkdDZXFFOFpUYXBvc2ppa1hIOFoxUVBRcTlueC9BTWVl?=
 =?utf-8?B?NDJ6Rm05Z0tteDU2MGxDang0aFVHVU5JVElBRmxGRlJpVVd0ZFVHZTRhVkt4?=
 =?utf-8?B?SWV5VlVNQWplRStsellzbUFjTXVOTlB2cmF4WEltVWppUE0zNUlEbG53VEtw?=
 =?utf-8?B?VXRZaWtEUjFjM2FkWTlSc0tyaTVuNDdiWmU0TDRFbWpjeUpkSVdTYUY3TDR1?=
 =?utf-8?B?RDV4ZTZKeWJFTHRMZlYzbXExWlhMZnpYMmQwQWtsdy9YaWlyUjdqcVI2Ritr?=
 =?utf-8?B?QnZVWTZiQzQ1NkkvNEJMWkFJL1IxTEJtVGJwVmcyMENkYTdmTTRMK01VZGcr?=
 =?utf-8?B?c01NZlpOZWtvMzU4VVlWdldQTkR4RnlZMVVGNkxvMGtTMm81bkhoTENRUkNU?=
 =?utf-8?B?TXFmenFNSXNjWXlUeFMrQzU3OTlsazlXbHM2blhNL1VRbSsvUTJ6djhDZGJH?=
 =?utf-8?B?Y1N5R2dXeUlvcEpxY0MvMTF1VEJUUGxuL0Jjd0ovNUdCMmtVUjFjaTkvMEho?=
 =?utf-8?B?RDB3K2RFdzNHd3hFckVBbUdpTGw5bW9DSnJVbkdBQ2t4L3pVS0FoWkVWTUsr?=
 =?utf-8?B?WVJQazRCL21TYm4rclA3UzRyOG14YjAwalc2bTNBalNVeUs0NjhZUk44ZHdL?=
 =?utf-8?B?OG5RbHdsSk8wOVBrbHljcEQyM3U1Q2VoeDBTbS92ckwvMHg4VkhCbHo3NTNN?=
 =?utf-8?B?N00wWXVmd3hjR25VelRUQi8vcUUvTjhsN25JbWV0N2F2YUoycDhMUktlSmc0?=
 =?utf-8?B?SWhndnh1dmZlc0VqZmFOS2xwYWNZMEg0NEo5SE9FTjFFc2xycTBBMFdjUERh?=
 =?utf-8?B?RUg2YndobERvODVkUUdmb0lublpwZTlNTmZxWGhpUUtRVjhMdkxDZmoxOWN5?=
 =?utf-8?B?Z2IxKys0US85SFJIbW1Rc0QrWlRXVUVOZU5ZY0ZvMEZtaUJoRGp5T3RhTzVn?=
 =?utf-8?B?Ui9jTVU4bm5pSlloaThIcysvSlJkNnFGeUZHVTRUWnJyTlBVMklxMGFXdFQw?=
 =?utf-8?B?U296NnF0aS83bXlTK2R1ZjhuQ3NzV0pvYnhkVmRUcFovUGN2c3I2TUhDMnZ5?=
 =?utf-8?B?UjgxSWUrbjNsWldBZjJua0p2dXpvSFRzYjNDekhQWFJDVGYzZzBJTkpMUDZB?=
 =?utf-8?B?OTZQUkhkZ1RVekR6dTBGR3djSGNZWlMzM3dWMndnZnBNOUpjRGFhekE3NUR0?=
 =?utf-8?B?T1RKb0xlODJyRWpLODBSWmF5czVhTU42SVFrRjgrNmlONU9QU3AwbjNUeUpH?=
 =?utf-8?B?cSt2QlZPNVlxZ3lMWnVZV3gybStvaVJCeTdTaHRrQUxVSzlwL0VxZzlaeEdp?=
 =?utf-8?B?RXhxNGRwdGQ3YVo5dU5OWU92Q29WWjkwKzFHejNHOHh3WjFsZkk5RWVPT2hh?=
 =?utf-8?Q?kcF6nDjm+QDlpKC3Lg?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ZNxHKvtR3qGOrjo1zpodVSzBvgmmJ7mksq4QV2uo4j2FGoKgc6evxkCacqyWbPh7YqMwsHZ5A0HEQs6hTQr9K/qlQYgh9wZ8YQvUODX5P3rjP+mkITkcys9CP+tYQnAG1EX46q+PLfA/HFpClpTIJCTXFuLFjF7L0bof1LqpZgCo46/LvBEdwnGeqg5RMhZ+1/OlUj3awytIjydAlhE2NvSYpeIeRtIY6W14vReQqKQmSfPPC7kNxOnT+xPKyZJj8a5ClpLYwJHUpxVTHg1EFpMMpy4LH7nR82PiQh7PK7St0jYJLxf5GXu/qN9+3XCJ/H16jud6ThJ24sPLtYN9Ig==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: fe229c57-5bd3-457e-d89e-08df6003650b
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 08:13:00.6309 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: YiwDg2C/ThOXu5EYAV/+ef4Jb8y2SebNZHK0OQ1rTrxN3Kb0VhfMUPmrXlqHQgLKLVlwXjvYM3trs3yBNc5kpw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS4PPF821BFB4AC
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
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogSG9nYW5kZXIsIEpvdW5p
IDxqb3VuaS5ob2dhbmRlckBpbnRlbC5jb20+DQo+IFNlbnQ6IE1vbmRheSwgMjEgRGVjZW1iZXIg
MjAyNiAxNy4xNw0KPiBUbzogaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBLYWhvbGEs
IE1pa2EgPG1pa2Eua2Fob2xhQGludGVsLmNvbT47IGludGVsLWdmeEBsaXN0cy5mcmVlZGVza3Rv
cC5vcmcNCj4gQ2M6IHZpbGxlLnN5cmphbGFAbGludXguaW50ZWwuY29tDQo+IFN1YmplY3Q6IFJl
OiBbUEFUQ0ggdjYgNS81XSBkcm0vaTkxNS9wc3I6IERvbid0IHVzZSB0aGUgdHJhbnMgcHVzaCB3
aXRoIGpvaW5lcg0KPiANCj4gT24gTW9uLCAyMDI2LTEyLTIxIGF0IDEwOjQ5ICswMDAwLCBNaWth
IEthaG9sYSB3cm90ZToNCj4gPiBPbiBkaXNwbGF5IHZlcnNpb24gMjArIHRoZSBQU1IgZnJhbWUg
Y2hhbmdlIGlzIHNlbnQgd2l0aCB0aGUgdHJhbnMNCj4gPiBwdXNoIGZyb20gdGhlIERTQiBvZiB0
aGUgcGlwZS4gSm9pbmVkIHBpcGVzIHNoYXJlIG9uZSB0cmFuc2NvZGVyIGJ1dA0KPiA+IGVhY2gg
b2YgdGhlbSBydW5zIGl0cyBvd24gRFNCLCBhbmQgbm90aGluZyBndWFyYW50ZWVzIHRoYXQgdGhl
DQo+ID4gc2Vjb25kYXJpZXMgaGF2ZSBhcm1lZCB0aGVpciB1cGRhdGVzIGJlZm9yZSB0aGUgcHJp
bWFyeSBwdXNoZXMuDQo+ID4NCj4gPiBEb24ndCB1c2UgdGhlIHRyYW5zIHB1c2ggb24gam9pbmVk
IHBpcGVzIHVudGlsIHRoZWlyIERTQnMgYXJlDQo+ID4gc3luY2hyb25pc2VkLiBUaGV5IHVzZSB0
aGUgZnJhbWUgY2hhbmdlIGhhbmRsaW5nIG9mIHRoZSBvbGRlcg0KPiA+IHBsYXRmb3JtcyBpbnN0
ZWFkLg0KPiANCj4gWW91IG5lZWQgdG8gY2hhbmdlIGludGVsX3Bzcl9lbmFibGVfc291cmNlIGFz
IHdlbGwuIEUuZyB0aGlzIGNvdWxkDQo+IHNvbHZlIGl0Og0KPiANCj4gLQlpZiAoSEFTX1BTUl9U
UkFOU19QVVNIX0ZSQU1FX0NIQU5HRShkaXNwbGF5KSkNCj4gKwlpZiAoaW50ZWxfcHNyX3VzZV90
cmFuc19wdXNoKGNydGNfc3RhdGUpKQ0KPiAgCQlpbnRlbF92cnJfcHNyX2ZyYW1lX2NoYW5nZV9l
bmFibGUoY3J0Y19zdGF0ZSk7DQo+IA0KDQpUaGFua3MhIEkgd2lsbCBzd2l0Y2ggdG8gdXNlIHRo
aXMgaW5zdGVhZC4NCg0KLU1pa2EtDQoNCj4gQlIsDQo+IEpvdW5pIEjDtmdhbmRlcg0KPiANCj4g
Pg0KPiA+IHYyOiBLZWVwIFBTUiBlbmFibGVkIGFuZCBkaXNhYmxlIG9ubHkgdGhlIHRyYW5zIHB1
c2ggKEpvdW5pKQ0KPiA+DQo+ID4gRml4ZXM6IDgyYTI3MzgwMmUyOSAoImRybS9pOTE1L3Bzcjog
QWxsb3cgUGFuZWwgUmVwbGF5IGFuZCBQU1IyIHdpdGgNCj4gPiBqb2luZXIiKQ0KPiA+IFNpZ25l
ZC1vZmYtYnk6IE1pa2EgS2Fob2xhIDxtaWthLmthaG9sYUBpbnRlbC5jb20+DQo+ID4gLS0tDQo+
ID4gwqBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jIHwgNCArKysrDQo+
ID4gwqBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Zyci5jIHwgMyArKy0NCj4g
PiDCoDIgZmlsZXMgY2hhbmdlZCwgNiBpbnNlcnRpb25zKCspLCAxIGRlbGV0aW9uKC0pDQo+ID4N
Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3Iu
Yw0KPiA+IGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiA+IGlu
ZGV4IDM3Y2E4ZGFlMWIyYi4uZDY5YzkxMTgzNjI4IDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gPiArKysgYi9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+ID4gQEAgLTQ4MTMsNiArNDgxMywxMCBAQCBi
b29sIGludGVsX3Bzcl91c2VfdHJhbnNfcHVzaChjb25zdCBzdHJ1Y3QNCj4gPiBpbnRlbF9jcnRj
X3N0YXRlICpjcnRjX3N0YXRlKQ0KPiA+IMKgew0KPiA+IMKgCXN0cnVjdCBpbnRlbF9kaXNwbGF5
ICpkaXNwbGF5ID0NCj4gPiB0b19pbnRlbF9kaXNwbGF5KGNydGNfc3RhdGUpOw0KPiA+DQo+ID4g
KwkvKiBGSVhNRSB0aGUgRFNCcyBvZiB0aGUgam9pbmVkIHBpcGVzIGFyZSBub3Qgc3luY2hyb25p
emVkDQo+ID4gZm9yIHRoZSB0cmFucyBwdXNoICovDQo+ID4gKwlpZiAoY3J0Y19zdGF0ZS0+am9p
bmVyX3BpcGVzKQ0KPiA+ICsJCXJldHVybiBmYWxzZTsNCj4gPiArDQo+ID4gwqAJcmV0dXJuIEhB
U19QU1JfVFJBTlNfUFVTSF9GUkFNRV9DSEFOR0UoZGlzcGxheSkgJiYNCj4gPiBjcnRjX3N0YXRl
LT5oYXNfcHNyOw0KPiA+IMKgfQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2Ry
bS9pOTE1L2Rpc3BsYXkvaW50ZWxfdnJyLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rp
c3BsYXkvaW50ZWxfdnJyLmMNCj4gPiBpbmRleCAzNDliZDMyMjAxODYuLjI4MTI5ZTJhYWJjNiAx
MDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Zyci5j
DQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF92cnIuYw0KPiA+
IEBAIC03NTksNyArNzU5LDggQEAgc3RhdGljIHUzMiB0cmFuc192cnJfcHVzaChjb25zdCBzdHJ1
Y3QNCj4gPiBpbnRlbF9jcnRjX3N0YXRlICpjcnRjX3N0YXRlLA0KPiA+IMKgCWlmIChzZW5kX3B1
c2gpDQo+ID4gwqAJCXRyYW5zX3Zycl9wdXNoIHw9IFRSQU5TX1BVU0hfU0VORDsNCj4gPg0KPiA+
IC0JaWYgKEhBU19QU1JfVFJBTlNfUFVTSF9GUkFNRV9DSEFOR0UoZGlzcGxheSkpDQo+ID4gKwkv
KiBKb2luZWQgcGlwZXMgZG9uJ3QgdXNlIHRoZSB0cmFucyBwdXNoLCBzZWUNCj4gPiBpbnRlbF9w
c3JfdXNlX3RyYW5zX3B1c2goKSAqLw0KPiA+ICsJaWYgKEhBU19QU1JfVFJBTlNfUFVTSF9GUkFN
RV9DSEFOR0UoZGlzcGxheSkgJiYgIWNydGNfc3RhdGUtDQo+ID4gPmpvaW5lcl9waXBlcykNCj4g
PiDCoAkJdHJhbnNfdnJyX3B1c2ggfD0gTE5MX1RSQU5TX1BVU0hfUFNSX1BSX0VOOw0KPiA+DQo+
ID4gwqAJcmV0dXJuIHRyYW5zX3Zycl9wdXNoOw0K
