Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 907F3606A691
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 11:32:47 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HG/R+3jY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 550F010E617;
	Thu,  3 Dec 2026 11:32:42 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 424E810E64C;
 Thu,  3 Dec 2026 11:32:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796297554; x=1827833554;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ssvmaLTBxcnHeD0XopF+sLnsVdQz/8Zar9aovEIElcA=;
 b=HG/R+3jYTUuNi3WafiIRk0PmuHC+tPu9gIJjSnRumk5NNWjmUEoHpbs/
 mS6dXV2J80Bp1agdjZ4Kxx6YVDgDbWLT2GLZ3ahcl3ExwqJW/7sMMNLzH
 HF0rWC6YNDUdQ5gtOLS+80iZ1wr7jbBMIy1otqazNz9yAxN9UFHZJSq0h
 zFNoXunk4i4fHIGU/15QiW6rQPWyhLSzGP22kb/bdFgyKZRimJdDsZssK
 +bf1Q0+lhlEh2VO6gtGxtf8GhTxMlmCmubEYWfYeIsWWBuQpDJUtKqKUn
 2pBR1uUpQxRMNZ8F6vA6Dv8j3aHuzgP784hFd4VdaU2Fh3ewdkhgI6rhv Q==;
X-CSE-ConnectionGUID: 6lCBoVjFSeuldFseUMcgYQ==
X-CSE-MsgGUID: qdrskZIhRy+YCQaJ4zu8Gw==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5224941"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5224941"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 03:32:33 -0800
X-CSE-ConnectionGUID: TBIuTENGTLudzEKvQn1whg==
X-CSE-MsgGUID: g2/gHR43Qvm9CsngfHTf7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13926021"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 03:32:33 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 03:32:32 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 03:32:32 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.18) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 03:32:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MG7rr1xousJ4W5NVDWaBvDVde5YCEZCWnKAas7vg8SyG/4Q3pMVYWKAZyy8dEWeFnmvMPFy5+Vz/YjP70IZDEWgog9Q5tPXrSQetfVgo+DnTgwAFTQ39J7NKGIYXF3bIx+NVRS0Bn890kLCyIzDH/cB5gBikrdRbUbK2rOn+A0ayjWsRzQVPfnGBvIc209xpgyd7tohyF/pK7BwSLUUvHmLBoWb3StlBdmnEQaVL3BVJbZKMyWJ/aX4uTrtd3SrMpaJuJQZnMuBcR4Q1gezBpJvnHwN6CKES8JMiKqoQEf2dL266h98zVFNGUjmrVcNvvqfAkC/6gKqhyvoB3QGJxw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ssvmaLTBxcnHeD0XopF+sLnsVdQz/8Zar9aovEIElcA=;
 b=uLwFNU1M0Ok+6TA95HRjnzzHvz/QRjFSu1gaN9Q2BTraiqfTOfdRLqMF13C/WqXdHvbes2dLDuHBkWokhiVnPeoM4GwROsESVt5Fo28EF3Nsih9X1uYAB8SYpqqwvocfDq04sbjKzwHMft7FSLv17+wQeAkL9GHh2eBOh36hSOYx/KrsY1gJutbhBe6mVo4Lwu6RKRaYyoAGAOl+kKO5ofmJIIjqT6u6g7+Tm2i1qiT1U07D8nrdZgBaO4kY+TXGk7i9+1/q+Dz086vtY6ou89Wo5DNRdO80/rlXR68XMEW5o9xAd443vHrjYsOphByRoqb92CSglRJ3PdDyYps57Q==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by DM3PPF6A4412A55.namprd11.prod.outlook.com (2603:10b6:f:fc00::f2a)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 11:32:30 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 11:32:29 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Deak, Imre" <imre.deak@intel.com>
CC: "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH] drm/i915/display: Select AUX path before power-up
Thread-Topic: [PATCH] drm/i915/display: Select AUX path before power-up
Thread-Index: AQHdglM46H8VOy0OTEO/JCOlpir8PLdJ00OAgAFbtQA=
Date: Thu, 3 Dec 2026 11:32:29 +0000
Message-ID: <MW4PR11MB6570DE88DA4A15A638D10103EF4B2@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261202114932.3985646-1-mika.kahola@intel.com>
 <axAvV0P0N-rYAfyG@ideak-desk.lan>
In-Reply-To: <axAvV0P0N-rYAfyG@ideak-desk.lan>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|DM3PPF6A4412A55:EE_
x-ms-office365-filtering-correlation-id: 0d89cc58-b15a-448b-504b-08df51311d57
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|38070700021|56012099006|11063799006|10067099003|5023799004|261021123027099003|261021121427099003|261022105027099003|261009223027099003|261102123227099003|261028144727099003|261026121527099003|261026140227099003|22082099003|18002099003|4143699003|6133799003;
x-microsoft-antispam-message-info: cqhPRT9CJIdpny8B/eiH1T9Q0qibJOYQRPYc4clUSAaprBw8AyKcRIXlf+fKMgqo67EPbFz0d3YCeDZ27xUWMXNRcEQOPiWyiOCm+0DvXqaYREUYyJOiInnE/v18wbFiX3d4IaxW/UdpwNqPO1cTrQTtyz+PTU0vU+eOwIl7SJTyBtDtAINmc83MXkJeTS34yLJTVGL8r7W0yanDL7DDA196M14FN/6ebD8h03sVJlwtOHgFL5FNb+m5I1E9jkQ3hzATEHKqmaLvIuZsslokeeNtsPWm5v9NEg7siBgR61U+pTtqwAm832Q63D+zmBIk0Ry1zxDZxrha/m5x0v9ldg8ZJs3QQIj4BO5B4Ih652dZ6TpQ9g90H7wlV2us/4rWzVI99dD48CUK8KavoieU+me+p8len8tuO9HQXQLr4eZPNa9OPbT7sgkPGBlW/3f1yjVP4K64VdM0n6fkUrqQ2NlVsqpPAr7J+827Vf9F3pfLC321LmEb+TqD7YWtk29FUT9YVZA4PZ6YyUfJhXLCFdLs04cd34hLorsX7Lmx4vVsNYK3ykQIy01AYKW8tCcOecACtjUPdnHQiw93g/HUuz62zZnpZ4Egj1Tic7TgU8p7hICllo1ae2dj32SbV4A+eavOfP7KujM4fQRWi20oquNTrL4U8mlySF7oOk/5zqeveh9Z4WjKYWXN9D1dlo92HQO+Cd8id0L6jkIC2Zps2o9AT3DPoWHaC9pRc7E1ggE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(38070700021)(56012099006)(11063799006)(10067099003)(5023799004)(261021123027099003)(261021121427099003)(261022105027099003)(261009223027099003)(261102123227099003)(261028144727099003)(261026121527099003)(261026140227099003)(22082099003)(18002099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dlZUOU9ENGZkZ2YwYWpjb0Yvd3R5UjF5dWZERjh2aTRuSzRtbTlqR3JMRm1w?=
 =?utf-8?B?cW5SWml0QlluVEd3SzYzWXZWOVR3RVFXakhyM09uWUpVTEVoMHdoU1pQb0NH?=
 =?utf-8?B?eEdKWDhzQVlFN1F6N1kzNTJlZUV3YTBUaGFHb2dRa1hwOERHMFd0MDllWUh3?=
 =?utf-8?B?N293VkYwbVM4Rm1UZUtlcnovY0tLcUVOOUVzV0ZHOTltMVRIb3BLYU85cDB1?=
 =?utf-8?B?TTJtUmZiaE1TMUdJNWZSVldzdmthbzNLSHpYU0lEYWtWU1Y4Q3dLcUJEKytX?=
 =?utf-8?B?ZXJ5bDhYaXZTOFN2T2JiS09sZWhKUGNiUk81QWVkcHQ0NG9YUHdQUmZGbkQr?=
 =?utf-8?B?bzFLdng4UFB6Wk5pbWg0cklCakZOazVtUno0TVpwanJySlB2QVlYb1NqV3VI?=
 =?utf-8?B?eENlMHNxM3pnampNd0p2N0FVaXB1OXV1T0JieTZWZHpaZ0VVbTNKRkZqUDZ2?=
 =?utf-8?B?WHdiNXZDcUg5aU5STUhqQ1NHLzBVV2l3Z1dqa1RqL3F1ZVNxMXVVT0lEMWZT?=
 =?utf-8?B?OWxFSlhCY3JjenQyOVZITVY3QnNsMlNVeE1nNTlBMVg0aW9MazROaDRyMlRB?=
 =?utf-8?B?L2ZKeHBBTFhGeFZYdkgyT1Y5cXpSeFk1UUx6dkxnR0Rsb1RMRVJlcnN3RFl4?=
 =?utf-8?B?THhRTWc0VzZsbE9tWG1LMnVJWlRsMnU4UGRkSXpvKzV4SHFDYUhyYmlubUVH?=
 =?utf-8?B?ZTZDV1hhK3oyYkVjY05OYWIrN0trNWZTdCtrSElPRmtMb0xvK05qa05ZNm5B?=
 =?utf-8?B?QTVaOFNiREZNRnhWY0UxSjVhNHpxSHpqNWxPTTRFS1JjMmFJUG54MmtLZTIy?=
 =?utf-8?B?MlB2eDQzVUp5SFJVSWVhU3hwazVxS3MyancvUjNEVjRHelJSY2NVZmlhZUxl?=
 =?utf-8?B?UmhFSU9YZkp2ckZ6T0Nab3VNOVZIQTNsMEtmcytOTEhRby91Yml0akZRL0tB?=
 =?utf-8?B?elZrRDViUmlMemhGeWtPYzFySlhISjdybHMrNnR5eEh0WVZSalN1c0UxQTBp?=
 =?utf-8?B?d0thUVkvREdicFJIUGp2QzBuK2ozUENvNitqOWF6SVBXM1lmTnBMVm13TW1n?=
 =?utf-8?B?YTkxMUhqNUIzYk5Oc2tlbGtjd0pzc2hSUll1ZUJhQm1nKzZWU3BVU2tQdmZM?=
 =?utf-8?B?QWgrV01zZUpMbFREczNOUHJNMnVCMHFIY0M4SDF1OXl5TzFRN2hDTGJaTXhs?=
 =?utf-8?B?Y3kzRkk3RUpYa3dIUkN0cmtnb2FObmVIWFUyYUIxSEFCRUpsOEhxMUNZWHBR?=
 =?utf-8?B?MXV2eWxlc2puQjREZmJHbUhjOWpaUkpneG5RRDU4QytlNWJYSFNYVHFPRTE3?=
 =?utf-8?B?Z3FEeWsxTXZxWDUxbzZSejhhekt5S2ozaTMvRDFBb1JkN0dwQzlXNlJqd0g2?=
 =?utf-8?B?Q3ZMUGRtUzFqci9EZnp0dUpsaXh2Q3VGVk5NSzFJK0FGQWIwUjFmeUt0ZkVN?=
 =?utf-8?B?SklpSWVuZnRBaHhrOUVtQ0lTV2x1WjFIS1R3ZURFOCs1Y0pJNVZOeEd6S3R2?=
 =?utf-8?B?cjhRcWJBNVlRS1RIMXY5anVSNnhKbDBLcjRFaE5YZ1RlRDl5eVo3cVZGOUt6?=
 =?utf-8?B?Y0pqdFN1NElSaGhpWTB4L2tnRnVobHp4M1hlTU5tTXJGTG1ZOU43aDlmZFF5?=
 =?utf-8?B?MmVSeHN3T29CbTlZdGF4NVVoaWlGOUs2ays0MEloOUlIM0JsZ29ZdWZFR2Nw?=
 =?utf-8?B?ZVV5WmdVTncwY1dnd0ZsWndycmc2MENtWjZ4aitzZUdKTE9BMUFabUwzUmJ6?=
 =?utf-8?B?NG5MTTdtYjJUd0gwc3VIK3kyK3haVEZWV0JZZk1TdngvNlJaYk5qUDhnMGpP?=
 =?utf-8?B?Nkozc3NhcC9MTThENjhBRGpBZUwzdW81dUFQLzNNQVkwNDJHM0ozM0dSQ1cx?=
 =?utf-8?B?a1NsMnMrbEp3elUzM1pJcEpkemRMZGt3RW95TDZZaFdRRmRSNjY5SXRrK0ND?=
 =?utf-8?B?WVFrUnRFY0lGK0tQWk93UVpOM2xnUThDeExpTmlNMVRhblRuWlNCTWkzRnFS?=
 =?utf-8?B?MjdZZHBiQ0V6cFNTR3pxbmN6Z2NIdDhJT3R4MFdYN20rb21lbmpQQVB3NTNX?=
 =?utf-8?B?Mk85d0hnRjllQ0tTQzNuUDlsdEk5c2RlcjFHQTB2MlN4SVpibWVPYVNSYlZY?=
 =?utf-8?B?YkRCRlhWSFF0dml5WUVFVEt6T0V0c2pEbXYxRDlvS29aS0ZXZENDNXRRWjgw?=
 =?utf-8?B?UWRxSDVpSVhrNjVFN2t4elN6aHdQU3BTRHkyalRVYnhyUGw4aVlCakxhRHVa?=
 =?utf-8?B?WGpEUXR0UjhDSGZQWXVDVzJCVkJPZWRiZmsyb0xtM0JHM3ZKYkYyeGRVajMz?=
 =?utf-8?B?U21XY2dTL3VQWDFYMEh1R3ltWVdLRFllUWVBRFVwclI4T1YxeUJMQT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: d/QR+Ppe8eg7UInn9kNPcTVlqMuPZd1L83EHFjz6O+2AgY/4zhYo40oZkepLXZUO4NTIvhyJ6+7nHcMutzSEbmzD2A2Xh7z9p7+/nOmhkaUM/zolqYjZ6mqqkVCxjdBMj+WnWYLmEYZLkt23aH/uUwIUbe7kOgLHxHWV/8EmYs4Jc3yR9FQDA3qw6YtVpTx2XOWb3uZvyJvSxa5RRwxXXbLKd86neVGWXqEQTpLwuAq+m/MuOW2amxN2V7tZoBS6ZtmmQjSWJJrTXxjHRaVy5E6H4w2rGncmHbZZPDDi0i163Y5d66vWtKddGSUBh2zYygn2cd0601tKMsUmC2T4rw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0d89cc58-b15a-448b-504b-08df51311d57
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 11:32:29.7328 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: X+lsephHAIsOKwr0dRMblzeI7zozM8NuyuQdiAoLo/w4sA38fv8kbvu2MOMV0bI1wJII0t0mQb77CIxIKhsq2A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM3PPF6A4412A55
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
	SPF_PASS autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBEZWFrLCBJbXJlIDxpbXJlLmRl
YWtAaW50ZWwuY29tPg0KPiBTZW50OiBXZWRuZXNkYXksIDIgRGVjZW1iZXIgMjAyNiAxNi40Nw0K
PiBUbzogS2Fob2xhLCBNaWthIDxtaWthLmthaG9sYUBpbnRlbC5jb20+DQo+IENjOiBpbnRlbC1n
ZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmcN
Cj4gU3ViamVjdDogUmU6IFtQQVRDSF0gZHJtL2k5MTUvZGlzcGxheTogU2VsZWN0IEFVWCBwYXRo
IGJlZm9yZSBwb3dlci11cA0KPiANCj4gT24gV2VkLCBEZWMgMDIsIDIwMjYgYXQgMTE6NDk6MzJB
TSArMDAwMCwgTWlrYSBLYWhvbGEgd3JvdGU6DQo+ID4gU2VsZWN0IHRoZSBBVVggSS9PIHBhdGgg
YmVmb3JlIHJlcXVlc3RpbmcgcG93ZXIgb24gTFQgUEhZIHBsYXRmb3JtcywgYW5kDQo+ID4gY2xl
YXIgdGhlIHNlbGVjdGlvbiBvbiBkaXNhYmxlLg0KPiANCj4gVGhlIGxvZyBzaG91bGQgbWVudGlv
biB0aGUgZWZmZWN0IG9mIG5vdCBkb2luZyB0aGlzLCBpLmUuIHRpbWVvdXRzIGFmdGVyDQo+IHRo
ZSBmaXJzdCBkaXNhYmxpbmcgYW5kIHRoYXQgYW4gQVVYIHRyYW5zZmVyIG9uIGNvbXBsZXRpb24g
bGVhdmVzIG9uIHRoZQ0KPiBmbGFnLCBhbmQgdGhhdCBvbmx5IGEgcmVjZW50IGJzcGVjIGNoYW5n
ZWQgbWFkZSBpdCBjbGVhciB0aGF0IHRoZSBmbGFnDQo+IHNob3VsZCBiZSBzZXQgYWxyZWFkeSBm
b3IgcG93ZXIgd2VsbCBlbmFibGluZy4NCg0KSSB3aWxsIGFkZCB0aGUgZXJyb3IgbWVzc2FnZXMg
dGhhdCBhcmUgcmVsYXRlZCB0byB0aGlzIHdoZW4gd2UgZG8gbm90IHNldCB0aGlzIFRCVCBJTyBz
ZWxlY3Rpb24gYml0Lg0KDQo+IA0KPiA+DQo+ID4gQlNwZWM6IDY4OTY3DQo+IA0KPiBMZXQncyBh
bHNvIGFkZCA2NTI0NyBmb3IgTVRMKyByZWZlcmVuY2UgKGFuZCBwZXJoYXBzIGFsc28gdGhlIG9u
ZXMgZm9yDQo+IElDTCBhbmQgVEdMKS4NCk9rLiBJIHdpbGwgYWRkIHRob3NlIHRvby4NCg0KVGhh
bmtzIGZvciBhIHJldmlldyENCg0KLU1pa2EtDQo+IA0KPiA+IFNpZ25lZC1vZmYtYnk6IE1pa2Eg
S2Fob2xhIDxtaWthLmthaG9sYUBpbnRlbC5jb20+DQo+IA0KPiA+IC0tLQ0KPiA+ICAuLi4vZHJt
L2k5MTUvZGlzcGxheS9pbnRlbF9kaXNwbGF5X3Bvd2VyX3dlbGwuYyB8IDE3ICsrKysrKysrKysr
KysrLS0tDQo+ID4gIDEgZmlsZSBjaGFuZ2VkLCAxNCBpbnNlcnRpb25zKCspLCAzIGRlbGV0aW9u
cygtKQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkv
aW50ZWxfZGlzcGxheV9wb3dlcl93ZWxsLmMgYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5
L2ludGVsX2Rpc3BsYXlfcG93ZXJfd2VsbC5jDQo+ID4gaW5kZXggY2M5MWVhZmIzMGY4Li43MWNj
ZjE0YWQ2N2UgMTAwNjQ0DQo+ID4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9kaXNwbGF5X3Bvd2VyX3dlbGwuYw0KPiA+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfZGlzcGxheV9wb3dlcl93ZWxsLmMNCj4gPiBAQCAtMTk0MSwxOCArMTk0
MSwyNSBAQCBzdGF0aWMgdm9pZCB4ZWxwZHBfYXV4X3Bvd2VyX3dlbGxfZW5hYmxlKHN0cnVjdCBp
bnRlbF9kaXNwbGF5ICpkaXNwbGF5LA0KPiA+ICAJCQkJCSBzdHJ1Y3QgaTkxNV9wb3dlcl93ZWxs
ICpwb3dlcl93ZWxsKQ0KPiA+ICB7DQo+ID4gIAllbnVtIGF1eF9jaCBhdXhfY2ggPSBpOTE1X3Bv
d2VyX3dlbGxfaW5zdGFuY2UocG93ZXJfd2VsbCktPnhlbHBkcC5hdXhfY2g7DQo+ID4gKwlzdHJ1
Y3QgaW50ZWxfZGlnaXRhbF9wb3J0ICpkaWdfcG9ydCA9IGF1eF9jaF90b19kaWdpdGFsX3BvcnQo
ZGlzcGxheSwgYXV4X2NoKTsNCj4gPiAgCWVudW0gcGh5IHBoeSA9IGljbF9hdXhfcHdfdG9fcGh5
KGRpc3BsYXksIHBvd2VyX3dlbGwpOw0KPiA+ICsJYm9vbCBpc190YnQgPSBkaWdfcG9ydCAmJiBp
bnRlbF90Y19wb3J0X2luX3RidF9hbHRfbW9kZShkaWdfcG9ydCk7DQo+ID4NCj4gPiAgCWlmIChp
Y2xfYXV4X3B3X2lzX3RjX3BoeShkaXNwbGF5LCBwb3dlcl93ZWxsKSkNCj4gPiAtCQlpY2xfdGNf
cG9ydF9hc3NlcnRfcmVmX2hlbGQoZGlzcGxheSwgcG93ZXJfd2VsbCwNCj4gPiAtCQkJCQkgICAg
YXV4X2NoX3RvX2RpZ2l0YWxfcG9ydChkaXNwbGF5LCBhdXhfY2gpKTsNCj4gPiArCQlpY2xfdGNf
cG9ydF9hc3NlcnRfcmVmX2hlbGQoZGlzcGxheSwgcG93ZXJfd2VsbCwgZGlnX3BvcnQpOw0KPiA+
DQo+ID4gIAkvKg0KPiA+ICAJICogVGhpcyBpcyB0aGUgc2FtZSByZWdpc3RlciB0aGUgQVVYIGVu
Z2luZSBpcyBkcml2ZW4gdGhyb3VnaCwgc28NCj4gPiAtCSAqIG1hc2sgU2VuZCBCdXN5IG91dCBv
ZiB0aGUgcmVhZC1tb2RpZnktd3JpdGUuICBPdGhlcndpc2UsIGlmIGENCj4gPiArCSAqIG1hc2sg
U2VuZCBCdXN5IG91dCBvZiB0aGUgcmVhZC1tb2RpZnktd3JpdGVzLiBPdGhlcndpc2UsIGlmIGEN
Cj4gPiAgCSAqIHRyYW5zYWN0aW9uIGlzIHN0aWxsIGluIGZsaWdodCwgd2UnZCB3cml0ZSBTZW5k
IEJ1c3kgYmFjayBhcyAxDQo+ID4gIAkgKiBhbmQgdHJpZ2dlciB0aGUgdHJhbnNhY3Rpb24gYWdh
aW4uDQo+ID4gIAkgKi8NCj4gPiArCWlmIChIQVNfTFRfUEhZKGRpc3BsYXkpKQ0KPiA+ICsJCWlu
dGVsX2RlX3JtdyhkaXNwbGF5LCBYRUxQRFBfRFBfQVVYX0NIX0NUTChkaXNwbGF5LCBhdXhfY2gp
LA0KPiA+ICsJCQkgICAgIERQX0FVWF9DSF9DVExfVEJUX0lPIHwNCj4gPiArCQkJICAgICBEUF9B
VVhfQ0hfQ1RMX1NFTkRfQlVTWSwNCj4gPiArCQkJICAgICBpc190YnQgPyBEUF9BVVhfQ0hfQ1RM
X1RCVF9JTyA6IDApOw0KPiA+ICsNCj4gDQo+IEkgZG9uJ3QgdGhpbmsgc2V0dGluZyB0aGUgVEJU
X0lPIGZsYWcgbXVzdCBiZSBhIHNlcGFyYXRlIHJlZ2lzdGVyIHdyaXRlLg0KPiBJIHN1cHBvc2Ug
eW91IGNvdWxkIHVzZSBjbGVhcl9iaXRzIC8gc2V0X2JpdHMgdmFyaWFibGVzIGFuZCBzZXQgdGhv
c2UgaW4NCj4gYSBwbGF0Zm9ybSBzcGVjaWZpYyB3YXkuIEkgdGhpbmsgTE5MIHNob3VsZCBhbHNv
IHNldC9jbGVhciB0aGUgZmxhZywNCj4gbWF0Y2hpbmcgdGhlIHVwZGF0ZWQgYnNwZWMgc2VxdWVu
Y2UgdGhlcmUgdG9vLiBJIHdvbmRlciBldmVuIGFib3V0IE1UTCwNCj4gaXQgd291bGQgbWFrZSBz
ZW5zZSB0byBtZSBpZiB3ZSBuZWVkZWQgdG8gc2V0IHRoZSBmbGFnIHRoZXJlIHRvbywgc2luY2UN
Cj4gdGhlIHNhbWUgdGhpbmcgd2FzIG5lZWRlZCBhbHJlYWR5IG9uIElDTC4gTWF5YmUgc2V0L2Ns
ZWFyIHRoZSBmbGFnIG9ubHkNCj4gb24gTE5MKyBmb3Igbm93LCBtYXRjaGluZyB0aGUgYnNwZWMg
dXBkYXRlIGJ1dCBkbyBhc2sgZnJvbSBIVyBndXlzIGlmDQo+IE1UTCB3b3VsZCBuZWVkIHRoZSBz
YW1lIChzaW5jZSBJQ0wgZGlkIG5lZWQgaXQgYXMgd2VsbCk/DQo+IA0KPiANCj4gPiAgCWludGVs
X2RlX3JtdyhkaXNwbGF5LCBYRUxQRFBfRFBfQVVYX0NIX0NUTChkaXNwbGF5LCBhdXhfY2gpLA0K
PiA+ICAJCSAgICAgWEVMUERQX0RQX0FVWF9DSF9DVExfUE9XRVJfUkVRVUVTVCB8DQo+ID4gIAkJ
ICAgICBEUF9BVVhfQ0hfQ1RMX1NFTkRfQlVTWSwNCj4gPiBAQCAtMTk4MSw2ICsxOTg4LDEwIEBA
IHN0YXRpYyB2b2lkIHhlbHBkcF9hdXhfcG93ZXJfd2VsbF9kaXNhYmxlKHN0cnVjdCBpbnRlbF9k
aXNwbGF5ICpkaXNwbGF5LA0KPiA+ICAJZW51bSBhdXhfY2ggYXV4X2NoID0gaTkxNV9wb3dlcl93
ZWxsX2luc3RhbmNlKHBvd2VyX3dlbGwpLT54ZWxwZHAuYXV4X2NoOw0KPiA+ICAJZW51bSBwaHkg
cGh5ID0gaWNsX2F1eF9wd190b19waHkoZGlzcGxheSwgcG93ZXJfd2VsbCk7DQo+ID4NCj4gPiAr
CWlmIChIQVNfTFRfUEhZKGRpc3BsYXkpKQ0KPiA+ICsJCWludGVsX2RlX3JtdyhkaXNwbGF5LCBY
RUxQRFBfRFBfQVVYX0NIX0NUTChkaXNwbGF5LCBhdXhfY2gpLA0KPiA+ICsJCQkgICAgIERQX0FV
WF9DSF9DVExfVEJUX0lPIHwgRFBfQVVYX0NIX0NUTF9TRU5EX0JVU1ksIDApOw0KPiA+ICsNCj4g
PiAgCS8qIGRvbid0IHdyaXRlIFNlbmQgQnVzeSBiYWNrIGFzIDEsIHNlZSB0aGUgZW5hYmxlIHBh
dGggKi8NCj4gPiAgCWludGVsX2RlX3JtdyhkaXNwbGF5LCBYRUxQRFBfRFBfQVVYX0NIX0NUTChk
aXNwbGF5LCBhdXhfY2gpLA0KPiA+ICAJCSAgICAgWEVMUERQX0RQX0FVWF9DSF9DVExfUE9XRVJf
UkVRVUVTVCB8DQo+ID4gLS0NCj4gPiAyLjQzLjANCj4gPg0K
