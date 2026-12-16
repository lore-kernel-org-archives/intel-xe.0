Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 481B7606A681
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 13:53:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eMv1PVN/
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0A0D310E968;
	Wed, 16 Dec 2026 13:53:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6320F112915
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 13:53:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797429213; x=1828965213;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-id:content-transfer-encoding:mime-version;
 bh=4LnyozEhsMI12wnP7q9pK5DX9JNmuQe9jFztfVqvl3I=;
 b=eMv1PVN/I2D9ADv5f0Y4/2gyHyA5zZM/qKVURpeshL+2utzIScw6/cj3
 axsa48h6YLRRN+j+d56UnMWeYCeJemg6B5mByXB8hxszf1sZyJrJqfO7s
 wT1pizoQz1IK4IFHEMsPS0/0dAoYwI7O+OSlRNKn0Mf5kb9NwvV/AEbmt
 Fgd0e48sx3c/A8RtLpP+6DmaFtNbNWP6cXxmhVVDgiGLgRL2KA0Y3zqsa
 nWR28Pi3xjWnGyBexcE2m5EgZ+3QB+rwqa3EJxVMRzEhnPwAXC43fNFSu
 i6SBA/SNJn13iDxF5VVpf8nM27J/bREjH6Nms4aShb5J/fS0RGJk6grfJ A==;
X-CSE-ConnectionGUID: +tAeuL3+SjK1+UoSR9IANg==
X-CSE-MsgGUID: cp+t3nb3QJiZQFLM89qRaw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6555467"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6555467"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:53:23 -0800
X-CSE-ConnectionGUID: ENyt6GCIQrSU01Gn3Eu+1w==
X-CSE-MsgGUID: MU5WS3SoScOhAkcp97xgbg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="17437896"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa007.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 05:53:23 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:53:22 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 05:53:22 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.51) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 05:53:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kPoMdzQFQW/Fu2kkSzFV+FpJju1uJ2+pDS82n+BsEZDYDtG3yK0wU8JQAxuFzZy5GEUwbwhm//xAGD6sptK0cyjUJ1TmfOfGEn0AaDdzXGflutOVxXf4AWeNmyEU/BKCyTzTZuVc2Jv9fDGNifz7iZe/J8nwAkh7mAYV8W2ThDCm47YTAkbtBDZcgl+GNvIMJwTBzgUbLq6Ez7xbuz97ykIzI8Ttz8eqopKaW70ZjAMe4/uAdgS5HA2f30FDJkI7AB4x2Me8dZk4PS+sNLCKTyZtmuiuZzyWfuymyLxXyE1h0OHYXXVEmhan+3vTLwwDVHBXdUe2Co5FZwqLY6UZXw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=4LnyozEhsMI12wnP7q9pK5DX9JNmuQe9jFztfVqvl3I=;
 b=kHS9MKUJ4xEO8aJKDhApUVTEEwgYNoRUXifED+4IaaDYA+6uwG8g7EuDDQ9GhdY2JP91ERuu8RkVudkKF4vZshDtyCs1XCoC/GdMVwNtaA6ds7Kk9bce45rKHRyKmUXCBVShfitJ0CkIyQazm8tMAJNfsHcA0FsMF9hUlL6Oiy0W8+xlK3gbbtj71rGqY7yMbaYyprTU9JQNbuz6i4K4G+bfRMxGpXlow1qe9YTt2m7Ciy5Y3ETX0eVykX9oEgMJagiabFYWs5lKfLrY++1e7Z5fkW7wpwWuAMBw5N5+sICwVgOP/hHFU4c/fj3i6FpL9GM0p3eeq6JhVqpJuyBkGg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DS7PR11MB5990.namprd11.prod.outlook.com (2603:10b6:8:71::5) by
 SJ0PR11MB4798.namprd11.prod.outlook.com (2603:10b6:a03:2d5::12) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.15; Wed, 16 Dec
 2026 13:53:14 +0000
Received: from DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899]) by DS7PR11MB5990.namprd11.prod.outlook.com
 ([fe80::133c:5eed:3aec:b899%6]) with mapi id 15.21.0731.005; Wed, 16 Dec 2026
 13:53:14 +0000
From: "Vivi, Rodrigo" <rodrigo.vivi@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Jadav, 
 Raag" <raag.jadav@intel.com>, "Koujalagi, Mallesh"
 <mallesh.koujalagi@intel.com>, "Purkait, Soham" <soham.purkait@intel.com>,
 "Tauro, Riana" <riana.tauro@intel.com>, "Nilawar, Badal"
 <badal.nilawar@intel.com>, "aravind.iddamsetty@linux.intel.com"
 <aravind.iddamsetty@linux.intel.com>, "Gupta, Anshuman"
 <anshuman.gupta@intel.com>
Subject: Re: [PATCH v11 2/3] drm/xe/ras: Skip page offline processing if page
 offline policy is disabled
Thread-Topic: [PATCH v11 2/3] drm/xe/ras: Skip page offline processing if page
 offline policy is disabled
Thread-Index: AQHdjSf7qdkLMmZB50O1ILUGmJb3hbdfituAgAAkaQA=
Date: Wed, 16 Dec 2026 13:53:14 +0000
Message-ID: <751f534a5495e22120cd1bb503868e599a73e467.camel@intel.com>
References: <20261216063732.922450-5-soham.purkait@intel.com>
 <20261216063732.922450-7-soham.purkait@intel.com>
 <be24606a-0ddd-494b-82c3-ab7e8166805b@intel.com>
In-Reply-To: <be24606a-0ddd-494b-82c3-ab7e8166805b@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.60.2 (3.60.2-3.fc44) 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DS7PR11MB5990:EE_|SJ0PR11MB4798:EE_
x-ms-office365-filtering-correlation-id: efae5500-324b-46bd-93c0-08df5b7bedfc
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|56012099006|11063799006|4143699003|38070700021|921020|22082099003|18002099003|261102123227099003|261026140227099003|261022105027099003|261028144727099003|261009223027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: kK/FtDZnFTWVKhrvOC1GIlm91UEUrvZDl5ce/nJ3B2WSRjY5YRmmvL4PLbDxB8csijNFNkmFmC0nQv8iGT1RPFfD8VWvpx7FXiJ3iwaDW5ejwKQPFZY01lCRIxKEOL0itKFNZ1umv9JHax389C883xg62DL3PJMWKmpygE0HQVCRuUCKnPQbe+O+pbJh9VuGLJYHoO2Ra5neCS8EyIAuTJ5gpVulqKfwrpgKLsWU5p1snHo/IkgOWg8K2Wc1I7DXjstMglxGFoIj42Mh52aDEPPZqcWwowgkx/IQUQomsD2jkrD7iZHUKiMeG0cizr1GPPxMDzopjfq11y8GlHGzo+xGSrK2ehG7eqFiGrK+CtoHutCN1lZqbplm4FGZ3rS6aQ8X3zpM+gR7Yq5hUlReN8HaMWOjgjJHocnwdVLIgqZnrwzAjHgIRAFlX/7IXdSjxhydxepHeFhAKpY6sQ/uAbBAccE5nPW+HTLgDJ/saMvWxRefmOH9oII1QWOSTgNMYyR7eYtUWyn9v+kFWNRRk6uOF43syG5slQmgV9LDuXSestEARiGAXmk7Rc6bxnh+UohTGKY8MOH63LXdVPl9Jk6ExtHdaU9dYqe8mcsFaxsDVnQdG/rqrzKgqwkvSK9T7Csz4aLi0IL5+49p8nqouNDcDeQz6fP8dAiikHs48FpDKdIwzKQV4F2jbqOvTH4PW3Eq9C8kh9Xqzxtd9yklo1FPCrYNNfL8inu4qn2SMbjl1UADpf6jibAt3dqLkGMh
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS7PR11MB5990.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(56012099006)(11063799006)(4143699003)(38070700021)(921020)(22082099003)(18002099003)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(261009223027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MVFUUUd4blNpS0Y4Z1lLOUtHTjFNOVRwUHFyNGJTQnVIWHpsZ1A4eGVvRXdy?=
 =?utf-8?B?WGhXMlFDazVDTjNHRGUwWVI0cVBEVmRQYWFTMm03ZnNLL0dMSW9mbEtrVTJi?=
 =?utf-8?B?dC85V0FGclpwaTFMWmE2WXppTTJhV3dWaUg4MHg2WHFsNjhzUHBwbFcvY2p3?=
 =?utf-8?B?QUZuWW54QUMrNS9xYnNvM0N3UTJKK0V0T0VXS2xYSU9RMkFTRmhyOTBmWkVG?=
 =?utf-8?B?MGZlNG15MmFnSEk3RnlSdzIvaHlwQ0o3MGlMNEMrcUJNR2NoNUdNellSTWpr?=
 =?utf-8?B?TkQwMGk1cEF1NFk5UmRTaVZsaFlKSFlkUjhoYjl2d0MrUy82WlBjQjRyOVNs?=
 =?utf-8?B?cWo2MGYxSzBMenR4a3VuZHJMZmlrZUtwa0hrclR2bFNXalE2TTBFakE4SnUv?=
 =?utf-8?B?Zm8vWDdPSXJyeWxYOU9ZNE1ZMXpzWXJrUzlRUUlGRUNLcVlVNFIwd2kzK0c4?=
 =?utf-8?B?MmRBN1ZJVko0ZDBTK0ptRTMwSVRUbG1WS3IzUEVhQUg2c0xibks1VDJ2NGtv?=
 =?utf-8?B?VEI4aVlNYkkxT3B4bXJPWlVkVnRhUXFwaGh5YUVWQ0E3Wk9OVllNamRoZWNK?=
 =?utf-8?B?YjYzbGlsazhrYy8wRWJwL3J0bFpRMTFTM3VNV2JKQWlIVjBud3luakJ5dlJI?=
 =?utf-8?B?V3djei82Z3ZpWlFRQ2pqQzZRWTI5blBteXJkSHBWWVY4RithYnNCNXlOaXVG?=
 =?utf-8?B?Qlg0WGkvenloZVB6VmhXdGZhdHA2dHdBVFF0OGg2aG1pVSthNVJUTC9SWlNQ?=
 =?utf-8?B?TFk5RmhWYVBoWm11OGRCVWU5cjlKTTlFYnVZUTBiZks1SGYyQzBXelNhOWNw?=
 =?utf-8?B?QmpsYlJNT2ZpWVUzRGdhNGRDMzlxcWRGTTdkbEFhYkdsUkdSTktuT1RhYTNu?=
 =?utf-8?B?L0k1NWVHaDc5LzJzSDhOdkQ2TGdlRDVYcHExMzRWZ1k5d3ltMGxET3VZaUdw?=
 =?utf-8?B?VENtR0crTEsxa3BZQ2FBSzlIQXlGWGwxNzBucFBtVlNHWUNnYmVCeERhRE9p?=
 =?utf-8?B?dkZWOUFUczRTeU44aG1CamV0VzBad1V4NU90Nk9XRmp3V0E2SStMK1EwbDdw?=
 =?utf-8?B?aG41cktOMzFZYjNRNHdSam5PZXBEUlc3RVdSZ05oTFA4MXZXU1JHaG5UVGFx?=
 =?utf-8?B?Ly9abGlBR3NOUG5lMlRzQWNTQjArV1E2ZFc5cEI0Q3dGQmJROVFDcThHOUpt?=
 =?utf-8?B?bGFoM01EVmpuUW9EYVVVYTM3SGl5a29ESnNtekRrYWhON082SVR1UldCWHRE?=
 =?utf-8?B?QnRDL3JaZk5nSlRidCtNdEVhQzRIQmdJWmx5ZDBqYVhFNmR6NWJOQzN5bmt4?=
 =?utf-8?B?dGZnTkd3d21lcTE2SUFSR2ZSOFlvcVVHT3BTek96WG13ZlB5R0g1OC9vVmtW?=
 =?utf-8?B?MUI5RUNhUUpJSHpkSHpnbmliWnZneXhnNXAvSFdoTVNieDd1bFlCWnBaRXVD?=
 =?utf-8?B?aEVmTm5LOG9WdzBya08yVGp4eW5pNjIzMDloZXB3cms4RW5xTWdPdmVGQ0dT?=
 =?utf-8?B?b1BxbWRUSWRyc3FWS1M2YVRBd00zMXc2UTZTc1M1M3BWb3YxWkp1RnI0d293?=
 =?utf-8?B?NTRtS090TnV3amN0NzB6eUpqSlNDTlJRUlpkTklCbGIvc2M4aU4vUzNlMXVr?=
 =?utf-8?B?c0s3dXZoMThOZzNCbU9FQUNFbVVJUHRIN3hpNWFaY2UzbUpySW5YR0FJeWli?=
 =?utf-8?B?bmJ2enBDdHUva1ljY09zUFRFRzBmNkRTZnBrUTFaV3kxNVR0dU1SRE9Cb2F6?=
 =?utf-8?B?bmZrZkhzL3JGMUlSSnBCbDU1NjlJQmcwYU5XSmFsZklBRjQwRVZhaUNFaHFk?=
 =?utf-8?B?aTkzMWV3Vms0b0p6VC9jZVZONnlVclQ2VTBUN1VTVHVHNDR2NXlKUUdDd1F5?=
 =?utf-8?B?c2tOQTNzZDVYdlN3WFJPbFgxcHpqUk14UG1vMkdvVHdNaC9XUFVtdTVTTXBt?=
 =?utf-8?B?TlRsWlBZeEJKcUhjUFBSUm4vZUFoSXovUVRwbFZVR1NpMTNCeW5TbkFQWWNB?=
 =?utf-8?B?KzhFV3V5c3JNRmJhd1h0clJvUk16YTRwN21Dd3lyTnY3MVdZSXAzeGV1M3NG?=
 =?utf-8?B?RGlpbllnZkt5Yll6bGNLaFc1dll1QjMzSlVBK2d0YTlRbkVaK1lFTGY4NDYz?=
 =?utf-8?B?VFJKOGM1M2puZnp6d3NsTkhRWmZxSG9vNnRDOUw1V0gzTWY3WEtIK09zZ1ZL?=
 =?utf-8?B?MTB4NklWVkgzYVYxUVJRM1RoQ3NoVXpRV3dnbGN3SDRxUHo5UU9oZVZHSXlL?=
 =?utf-8?B?QUVCVTNJUm94VkdBNm5wN3lpNFRjRzRGaGh0ZFRoOHh1NEZFWXFha2VmbGU2?=
 =?utf-8?B?eWdDNGVMYTNmZWR2bld6cTMxL1NwMEdXOEZMQmZ2ckhlM1JrU21wZz09?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <5AC4413042FFB444933E4D215511979D@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ZW8KYxL3v5N9VbfLbx9fEzXpxHN3x/8WAXWlL67F+oIQmAIJMnBEaSGCH1yv8ANJft9Fn5VWbBT6UWdgYJWpKRXwq5y/RGh3J/S/hS8NXmJta8sOYWt9lQAbSoGAZmuTYBhrudogzgNrsgeFmFY4YIJIY5LZADQss/qNfQhWJAPwE1sQVv4BHv9RZ2/iwBWGMhanrBZDJ25eOQ+RCKCUkVm2wVhFG7ftCQER1wDuaQvttR1+2wicl51oR0kAgiu0RxaqH+WgCdQe36my7Eo0JY3I78v+yViU6YqgoEdzmV4UunwLK0FV2kcAw5D7vl8OAd7y6rD2zl18Hbp5xFwRZQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DS7PR11MB5990.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: efae5500-324b-46bd-93c0-08df5b7bedfc
X-MS-Exchange-CrossTenant-originalarrivaltime: 16 Dec 2026 13:53:14.1088 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: FePhjvvDbkHnR+wNUUPL+kYvkk/awOH+rsuNbyJgVrwPdftOze+36MTrtCwZ69WdnD03nEXwK6RVkcvfUUM0lw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4798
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

T24gV2VkLCAyMDI2LTEyLTE2IGF0IDE3OjEyICswNTMwLCBUYXVybywgUmlhbmEgd3JvdGU6DQo+
IA0KPiBPbiAxNi0xMi0yMDI2IDEyOjA3LCBTb2hhbSBQdXJrYWl0IHdyb3RlOg0KPiA+IEZldGNo
aW5nIGFuZCBoYW5kbGluZyB0aGUgb2ZmbGluZSBsaXN0IGFuZCBxdWV1ZSBzZXJ2ZXMgbm8gcHVy
cG9zZQ0KPiA+IHdoZW4NCj4gPiB0aGUgdnJhbSBwYWdlIG9mZmxpbmUgcG9saWN5IGlzIGRpc2Fi
bGVkLg0KPiA+IA0KPiA+IEZpeGVzOiA2ZDhhZDAyMTdmOWQgKCJkcm0veGUveGVfcmFzOiBBZGQg
c3VwcG9ydCB0byBxdWVyeSBwYWdlDQo+ID4gb2ZmbGluZSBxdWV1ZSBhbmQgbGlzdCIpDQo+IA0K
PiBVbm5lY2Vzc2FyeSBuZXcgbGluZQ0KPiANCj4gV2l0aCB0aGUgYWJvdmUgZml4DQoNCnJlbW92
ZWQgYW5kIHB1c2hlZCB0aGUgc2VyaWVzLiBUaGFua3MgZm9yIHRoZSBwYXRjaGVzIGFuZCByZXZp
ZXdzLg0KDQo+IFJldmlld2VkLWJ5OiBSaWFuYSBUYXVybyA8cmlhbmEudGF1cm9AaW50ZWwuY29t
Pg0KPiANCj4gPiANCj4gPiBTaWduZWQtb2ZmLWJ5OiBTb2hhbSBQdXJrYWl0IDxzb2hhbS5wdXJr
YWl0QGludGVsLmNvbT4NCj4gPiAtLS0NCj4gPiDCoCBkcml2ZXJzL2dwdS9kcm0veGUveGVfcmFz
LmMgfCAzICsrKw0KPiA+IMKgIDEgZmlsZSBjaGFuZ2VkLCAzIGluc2VydGlvbnMoKykNCj4gPiAN
Cj4gPiBkaWZmIC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX3Jhcy5jDQo+ID4gYi9kcml2
ZXJzL2dwdS9kcm0veGUveGVfcmFzLmMNCj4gPiBpbmRleCA5NTY4YzQxYjBhNjkuLjc3NjBhMGQ3
NzgwNCAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfcmFzLmMNCj4gPiAr
KysgYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfcmFzLmMNCj4gPiBAQCAtNDIzLDYgKzQyMyw5IEBA
IHN0YXRpYyB2b2lkIHByb2Nlc3Nfb2ZmbGluZV9wYWdlcyhzdHJ1Y3QNCj4gPiB4ZV9kZXZpY2Ug
KnhlLCB1MzIgY21kLCB2b2lkICpyZXEsIHNpemUNCj4gPiDCoMKgCXNpemVfdCBybGVuOw0KPiA+
IMKgwqAJaW50IHJldCwgaTsNCj4gPiDCoCANCj4gPiArCWlmICgheGVfcmFzX2dldF9lbmFibGVf
dnJhbV9wYWdlX29mZmxpbmUoeGUpKQ0KPiA+ICsJCXJldHVybjsNCj4gPiArDQo+ID4gwqDCoAls
aXN0X3JlcSA9IHJlcTsNCj4gPiDCoCANCj4gPiDCoMKgCXhlX3N5c2N0cmxfY3JlYXRlX2NvbW1h
bmQoJmNvbW1hbmQsIFhFX1NZU0NUUkxfR1JPVVBfR0ZTUCwNCj4gPiBjbWQsIHJlcSwgcmVxX3Np
emUsIHJlc3AsDQo=
