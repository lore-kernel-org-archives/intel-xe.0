Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EBC67606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 24 Dec 2026 19:16:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RtbyGL3m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8923F10EBFA;
	Thu, 24 Dec 2026 19:16:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 50B6710EBFA
 for <intel-xe@lists.freedesktop.org>; Thu, 24 Dec 2026 19:16:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798139785; x=1829675785;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=7+pTJSOutUpPjNTMALoRG3tEvIqOgDbL8AnoNCJpjQs=;
 b=RtbyGL3mYi9IdBfB/JqtKVQOfq53QZ/JuF0EMIoO0ElPdseFZjhx1l4p
 5F75RCOF0MeYlalxb+AU4x4Y7gsNOaGw7KGaGepWWWVrNUUohDYA3wTxH
 0FpOyHwYhvB9+0FpAs1314TwIDaYO4yOAfwlBJHuAKn+pYcuv4hkN/rT3
 3tB9TIva6GZ5Mr2P3mgjuJu1xDKI31JV4B/vOaAQfTaqqaHOM/DrgWwuy
 EUgQ96KLg/mq0CFYm+wO48vT3Lc7jvmutZlbQOnRQ0kXznVs4OtQ7dYr2
 zxxmiFcpsEsWNd4JiabBKNiMZm/pudTZy79+82N17cZfi4TaFMmCO3U8u w==;
X-CSE-ConnectionGUID: jkS6L1lRRwOfHcVE8IROYQ==
X-CSE-MsgGUID: 3ok/ZODvQT+5ohfMbnXo1Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7287209"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7287209"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:16:24 -0800
X-CSE-ConnectionGUID: VLRKEjEQR4OYLw+/pyKXug==
X-CSE-MsgGUID: YcufBCRlS1ihsk5T+RmiBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; d="scan'208";a="16419785"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 24 Dec 2026 11:16:23 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:16:23 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 24 Dec 2026 11:16:23 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.38) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 24 Dec 2026 11:16:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GlXY8TJrIGdCXhD9KiPqXbcn70DAJRlc9pmLhCMW+36S5hnmItreRaQEZBnbVzuaC1HvBmnAJ22UMpfuzLf0GTp6VbV4ZkGApp7leCUC9Qb7zPHesknbpBp394/M4dod+RbMEZrMFwzZzPDLGrQ683/t6SijHBp5aq2rTr7QVnn7h/lp/LZ21371mzY+yEZVFLSU1XY213VD8gZYLtJ0NUOjrYCiuPVI4XzquHCuHaJEU4M3lnKD925kG2VpkYtzrZGgLchwjmTKKoVNaGE/NxD9mugbq8XfQ7mBBa8xgr5wu0jvRXTYuvMc9/iAQ514Oq//0nUnuwA+S+Tp9jbdxg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7+pTJSOutUpPjNTMALoRG3tEvIqOgDbL8AnoNCJpjQs=;
 b=ScdXsJHVVXbYkUPGNZr4vvY9NhqL0Af5QsUhtQ/BK0oZShzpSMYa230kgkmC4VkYfIwFe3/DrBzO0FFM+lX1bQSVk6YghgnldcA+LPsJJLu6lTy0a7KocshR27cC8vvgkcMxsIBKz2xTdqIT7ftCVAJuBkeKRXzydjP/MZBZl4ThiRRPF1tUo38VD0cBAzheiktIQNutCNa88vfj+VRh6PCIxgOW04BmZVKALYCcUyyWUHqLtXg+bfnPUZh63LSgdQgDgrtVK8nPsV30f7ZbJ2kMZgbipbLlbxUxFbMq8cVhpfqp5UOSOk/B4RSXHZbrmShwfBo+KMPS+cm+PFMGFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from LVWPR11MB9883.namprd11.prod.outlook.com (2603:10b6:408:3c0::11)
 by CY8PR11MB6938.namprd11.prod.outlook.com (2603:10b6:930:5a::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Thu, 24 Dec
 2026 19:16:20 +0000
Received: from LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e]) by LVWPR11MB9883.namprd11.prod.outlook.com
 ([fe80::310:e83f:69b8:e11e%5]) with mapi id 15.21.0755.012; Thu, 24 Dec 2026
 19:16:20 +0000
From: "Teres Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
CC: "Filipchuk, Julia" <julia.filipchuk@intel.com>
Subject: Re: [PATCH v5 3/7] drm/xe/uc: Add FW file fallback support
Thread-Topic: [PATCH v5 3/7] drm/xe/uc: Add FW file fallback support
Thread-Index: AQHdkzHvRzVF4mgTAkK2s03mDx2G+LdskB6A
Date: Thu, 24 Dec 2026 19:16:20 +0000
Message-ID: <c639d1a5302acf8a7d715e657439826f709d70cb.camel@intel.com>
References: <20261223230344.241619-9-daniele.ceraolospurio@intel.com>
 <20261223230344.241619-12-daniele.ceraolospurio@intel.com>
In-Reply-To: <20261223230344.241619-12-daniele.ceraolospurio@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.52.3-0ubuntu1.1 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: LVWPR11MB9883:EE_|CY8PR11MB6938:EE_
x-ms-office365-filtering-correlation-id: 48a2e490-2ee4-4c04-1fd1-08df61f2645e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|261223233116899003|366016|376014|1800799024|56012099006|11063799006|4143699003|261009223027099003|3023799007|38070700021|22082099003|18002099003|261026140227099003|261026121527099003|261022105027099003|261021121427099003|261028144727099003|261021123027099003|261102123227099003|10067099003;
x-microsoft-antispam-message-info: TGsr07czK5KYB3RNE99nX24tEQ4k6F5DhzjCQqtZ4XXpki4Lf7D7ewFUVjv/2M6HUVH2XzwgzExEyRwlKmQv9EUdPnNHNeK0SsJhIWnhcIJZ1z7+WjNecYX3LKzPf+Rvt4U+GXvIUw3re5JtljFh07wwXP2r/mid6MIp7imukc/b3BXlhNBYlGElZjbWwOlLmSQheTyGRk2vor2OTY+fvtTsodb3UGasSS5QedvD6OMNrnMXfBYrkwNuISGiAK/rXZCv7I4HgUppR7vHLpqxqm/Uu20M8yMv56I2rBgxJbeph4BsBrj6YwP5xhlvb7OcrB0P04K0Z0lyrf/k9e8lldPTJzZ1Tj+i5ou9+t/uz2bZWdnhctylo7tcGKxdCtGQXYuOTjZc+gAu2fzYEiHuiG+i8yANmCvE42NH3QgI8GzyWIDXE5Ig+HyDTL7dC6tr+4cZ1Gg/3d8j0sIWakt26iTcePP+w90lpaCDP4I/pU/5sXalWBijIXwpuo0uQxXw43u3gud5X+DZxn95lWw4mn89T2vHQWB8hzCublG/bV01P/iV2jlEVOhjFTaSuSgBucMfOnWW59+PiKNMxOK07ktYniDQ/ma+kmAV2a3bwH7YaMWA7902upInCGSuumH5IJzBW2MfFWyNvdGDaO7gMbiWnYbrrFcMcrnXS7WC9FPKyfglkMKa5GLC765oGuIo4m65/hMRAM1/LxTiZflO+uqUFkfMObsTutUZiNyX/VM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LVWPR11MB9883.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(261223233116899003)(366016)(376014)(1800799024)(56012099006)(11063799006)(4143699003)(261009223027099003)(3023799007)(38070700021)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261022105027099003)(261021121427099003)(261028144727099003)(261021123027099003)(261102123227099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?VUtTTER5UEgwa2FrNE9mZUlwTTVFNEZZNjhpNThkY1pVcDZRWXZZZXFDOGxo?=
 =?utf-8?B?NHhmdVZLUXhRbXFkRkFSOHNqcFdhZ0lab2V4MTdyNzNTcUR5cUl4RGJoaW9y?=
 =?utf-8?B?VmEya293K1pQaWpQVVJrMlNlalcvOVdJZEhPZWduOGZtcy9KYUxvaXlneGJX?=
 =?utf-8?B?MnRIdmRlWUtDVTUxL20zV1MvUWx0bW1IUm90Ynp6S3pmNHg2dkRZKzJWUVAw?=
 =?utf-8?B?NFp2NFNja21kQ0VpV2doUElWL3MxajhTOXhnZVpTR0xiUkZFeHVvTGVoWmFV?=
 =?utf-8?B?ZkgwaXV4S2Q4Y0djRmRYRzZNL3g3U1FrM3VURmxXZWZnYTZHbTFDM281Si9p?=
 =?utf-8?B?cWFiVlZNeUlybmhSbW1DQ1E1ejlwdytpZDlIMXRKaGFBQVN6ZnF4K3Q4Tmwr?=
 =?utf-8?B?K1VvT1pIZllYRjJqSnZDTGNBd2YrWlk5LzI2UVRydENLSEc5b0hVYjAyUlpQ?=
 =?utf-8?B?c3ZGa2s5c1cyYzVORGhyQjV5UVJxaldqSkpJSnA3WlZBMVlxZC95eTdpR2pq?=
 =?utf-8?B?SGlGcTZ4bVRYblBZdlBqTHRidTJmM2ZFemN3bWRBRGJtbEJNS1RrSkJWcmdC?=
 =?utf-8?B?SDNEZFdzeFQvcyt2MWFrbWEzRHJXei8vcW9wODl0bTBwR2FUajMyMEJLaVQr?=
 =?utf-8?B?V1JLaWY5YjYwWjVoYmZHYzhTbUtpdHgybkl2dHhGVGRELytGRUpoTXl2aXZT?=
 =?utf-8?B?eHFHV0V0eVBCaHN4d3FoUmZtSWNOdFkxZHRvN0xxZXhnQ2Q5TXZuZ0xES09k?=
 =?utf-8?B?UGIwcnlRMlpwYjl6YzFCTTMvTXhyeklUL1N6NU1YNVJGTXYxQllFN0I5SmNk?=
 =?utf-8?B?enFyY1dVeE1RNGdjTTFjSEtLeUFqZlJGVTJaR0pTZEd4NlNjdUFNUWFady9l?=
 =?utf-8?B?MmYrdjB3QS9Jb0NEdkxrRHExWHFvYkRuTnBGODVrayt3cW9VUlduY2VteTZG?=
 =?utf-8?B?bmlXWm1tTWh5Mk44N0ZhTEg0RFh6TUtERGg1cnExUkxDWTNZSlJVbnZ3SmhY?=
 =?utf-8?B?ZnlSUk1rcTYvRzBPajZEMmc2WWgvelBzRld5RnVLSDFmZkxITXN0NDllZUht?=
 =?utf-8?B?UE1telJnZXpyRmlCMUlGdFo0bjl6Q0lCbE5RSFFPcm9iY2NHUTdXcUlYbkZj?=
 =?utf-8?B?SW5tUjJQa1htcXNhQ09XWlk0ekJodndIZ3lhL3NSdlh0bW0vTlFQWVZWSUFz?=
 =?utf-8?B?TXY0NWk1QjZaOW5ZVEVQM001c3VQN2NDdlBNbnpkOGtXQlBROHpDa1lQaFBR?=
 =?utf-8?B?NlRMcjNGREp0OU1ITjFwOG5zUzdhY1hqYXlHS0ZhYWxvMDJ2dmFnL09Rd1Ry?=
 =?utf-8?B?WVpUM2g1ellERzVqRUVBOGxkTU5ZTllmVzg4WXBnK2JVUlJWeE1rR3JROFI4?=
 =?utf-8?B?TzlFUkNxbmdrbGxlYUsxYy9JdmwyVllIL21SL2lOSXV2UmdMZWJ3bkJpa1hj?=
 =?utf-8?B?MDFGTnMvdkxXMm9RNFpXZmpkKzRiSWlkU0pDNHh4UUlERVdKY3BCVmw1ZGVl?=
 =?utf-8?B?SENDYXZoNk9SWnBvNzQ5Vk5NTDBTa0JxcDZBN29wREtMMW1SZXRxTVhreElo?=
 =?utf-8?B?VUkxUFpBTExWREptR0lQQ0tkR2Q5SFdNSUdwSHIxTzJVZDJLR05ob3Z1QmIz?=
 =?utf-8?B?STQ2aWtXcTR1aFdtY1NqeDlyWXNLeE0rZURwQ21Md3kvZjRaSUtsM25oeHNp?=
 =?utf-8?B?bEEwZ1c3S3VpdnJsREt0OWJLUEV1Y05aL2sxSGRPODducVg2ZDNBSjVVWGRS?=
 =?utf-8?B?Z3EvRHM3b0RWSmttQnYycWxub1ZtbUl0Ti9BVWlwTzlHanVJMXFFTWNzL1Js?=
 =?utf-8?B?RDlETmFJdmpJRUowVnJBT1RUUG1VUXgrclZuSzVxMEQzcG9qams3S2NCellH?=
 =?utf-8?B?ZXA0cnhCWDREcXhuRFBXSTA2Z0VKMVltNklZdmhNYzA4bkhWRjFpSGtERHI5?=
 =?utf-8?B?V0RZV24yUUxlcS9YRWttL2dDL2RxaGpibEUwWFR2MEpjMEVaTlJxMThzN3J3?=
 =?utf-8?B?YWYrWDlHTURBamMxN09rbU9SQWVhNWErcVFBV3N6SEZQNHBZOUJidmVjTXhQ?=
 =?utf-8?B?Z2dyWVliOFc1NjZKeXlJSDRhREZDMnpxeWdFRlZPUERsMG4yRHhyZWVGb3Nr?=
 =?utf-8?B?TThZRGN1R24yKzNRdkFZNVhDOVIrYlhtdW56aU5nMkltMHRobE5hTkJCRWhs?=
 =?utf-8?B?a0RYN091ai9EeHdUZ0ZlaDROakVMcnJjcC85SmFOc3B2MlpjN2JVS1hvd0xS?=
 =?utf-8?B?M2Z0OWFlZFRDNVY2SzZLUDlqcTBxK2ZVaTVJeTdXbTVmb0pWVkFaM3pJYmVG?=
 =?utf-8?B?clNsTWhncTBrWXAzTkNXZ1YvMTNhVWZocWxtSFRHZTltUnFZaStBL2lmMWll?=
 =?utf-8?Q?S+EABUosWg8s0TdF69gqAF5tcbTxs0rIwjQ/h?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <936672FF43EC9543B1CA36A9C80982A2@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Z0G4fXzHyAftAO07gq/X3wCOcjzMZEhxB9vw56g2jH0SZbREvIt6QOmDLgNguX/6FtXDcyvtBPzWLJSNCebWYBZlnTtHypuuXxO/I09nJNV4Dy56Y+lmm+qClmEbPnB8WxZkI01LQ12ppBbwzPfgfGmNCMOMx3+KRELHsIEaP2YFpk46WjoIwCQR81ve3q1MiEFXqDRJs6a7BOof2NOM5u9Ihkj5mJDBvYy048IxGGRXqayoKbl7ZcmEwAMyrxSS1cN34+Pa++NfmENP0qKb3+ITD4T9oEpFFkEswcZYHkI8OcAY1rdr7hu6R0EdXC9jzqkiodA6Ed6pWWRu1gVR0w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: LVWPR11MB9883.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 48a2e490-2ee4-4c04-1fd1-08df61f2645e
X-MS-Exchange-CrossTenant-originalarrivaltime: 24 Dec 2026 19:16:20.2894 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: njcjimXEpzoYgWAIZL7wf/si2i0N8F+FWgVXSoinb0r2/wSJjPGl3QKjUPZcXwtC0IzWueXFyZMRBHxUSzv7SjMs4ATz1GrehBqDKvsAJapg1GyAAkml9i1HgDkuk17s
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6938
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
X-Spam-Status: No, score=-17.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTIzIGF0IDIzOjAzICswMDAwLCBEYW5pZWxlIENlcmFvbG8gU3B1cmlv
IHdyb3RlOg0KPiBUaGUgR1NDIHRlYW0gaXMgc3BsaXR0aW5nIHRoZWlyIFBUTCByZWxlYXNlIHRv
IGhhdmUgYSBkZWRpY2F0ZWQgZm9yayBmb3INCj4gV0NMLiBTaW5jZSB3ZSBjdXJyZW50bHkgc2hp
cCBXQ0wgd2l0aCB0aGUgUFRMIEdTQyByZWxlYXNlLCB3ZSBuZWVkIHRvDQo+IHN1cHBvcnQgYm90
aCBiaW5hcmllcywgd2l0aCBhIHByZWZlcmVuY2UgZm9yIHRoZSBXQ0wgb25lLg0KPiBUbyBkbyBz
bywgd2UgbmVlZCBzdXBwb3J0IGZvciBmYWxsaW5nIGJhY2sgdG8gYW4gb2xkZXIgZW50cnkgaW4g
dGhlDQo+IGJpbmFyeSBsaXN0LiBUaGlzIGNvbXBsaWNhdGVzIHRoZSB2ZXJzaW9uIHRyYWNraW5n
IGEgYml0LCBiZWNhdXNlIG5vdyB3ZQ0KPiBoYXZlIGEgbWFpbiB3YW50ZWQgdmVyc2lvbiAodGhl
IG9uZSBvZiB0aGUgbmV3ZXIgYmluYXJ5KSwgYnV0IGFsc28NCj4gbWluaW1hbCB2ZXJzaW9ucyB0
byBjaGVjayBhZ2FpbnN0IGZvciB0aGUgZmFsbGJhY2sgYmluYXJ5OyBmb3IgZXhhbXBsZSwNCj4g
aWYgd2UgZmVsbCBiYWNrIGZyb20gR3VDIHY3MSB0byBHdUMgdjcwLCB0aGUgd2FudGVkIHZlcnNp
b24gd291bGQgYmUNCj4gdjcxIGJ1dCB0aGUgb25lIHdlIHdhbnQgdG8gY29tcGFyZSBhZ2FpbnN0
IGZvciB0aGUgZmFsbC1iYWNrIGJpbmFyeSBpcw0KPiB2NzAuIFRvIHRyYWNrIGJvdGggb2YgdGhv
c2UsIGEgbmV3ICJjb21wYXJpc29uIiB2ZXJzaW9uIGhhcyBiZWVuIGFkZGVkLA0KPiB3aGljaCBp
cyB1c2VkIGp1c3QgdG8gY2hlY2sgYWdhaW5zdCB3aGF0J3MgaW4gdGhlIGZldGNoZWQgYmluYXJ5
Lg0KPiANCj4gU2lnbmVkLW9mZi1ieTogRGFuaWVsZSBDZXJhb2xvIFNwdXJpbyA8ZGFuaWVsZS5j
ZXJhb2xvc3B1cmlvQGludGVsLmNvbT4NCj4gQ2M6IEFsYW4gUHJldmluIDxhbGFuLnByZXZpbi50
ZXJlcy5hbGV4aXNAaW50ZWwuY29tPg0KPiBDYzogSnVsaWEgRmlsaXBjaHVrIDxqdWxpYS5maWxp
cGNodWtAaW50ZWwuY29tPg0KPiAtLS0NCj4gdjI6IE1ha2Ugc3VyZSB0aGUgd2FudGVkX3BhdGgg
d29ya3MgY2xlYW5seSB3aXRoIFZGcyBhbmQgb3ZlcnJpZGVzDQo+IChTYXNoaWtvKSwgbWFrZSBw
cmludHMgY2xlYW5lciBpbiBjYXNlIG9mIGZhbGxiYWNrDQo+IHYzOiBDbGVhciBHU0Mgd2FudGVk
X3BhdGggb24gVkYsIGFsd2F5cyBwcmludCBmdy0+cGF0aCB3aGVuIHRoZSBGVyBpcw0KPiBub3Qg
Zm91bmQsIGFsd2F5cyBwcmludCBmYWxsYmFjayBwYXRoIChTYXNoaWtvKQ0KPiAtLS0NCj4gIGRy
aXZlcnMvZ3B1L2RybS94ZS94ZV91Y19mdy5jICAgICAgIHwgODUgKysrKysrKysrKysrKysrKysr
KysrKysrLS0tLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV91Y19md190eXBlcy5oIHwgIDkg
KysrDQo+ICAyIGZpbGVzIGNoYW5nZWQsIDgwIGluc2VydGlvbnMoKyksIDE0IGRlbGV0aW9ucygt
KQ0KPiANCj4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV91Y19mdy5jIGIvZHJp
dmVycy9ncHUvZHJtL3hlL3hlX3VjX2Z3LmMNCj4gaW5kZXggNjRiMWU1MWMwMmFiLi4wZjUxOWFj
ZWQ5OWEgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV91Y19mdy5jDQo+ICsr
KyBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV91Y19mdy5jDQo+IEBAIC0yMzMsNyArMjMzLDcgQEAg
dm9pZCB4ZV91Y19md19jaGFuZ2Vfc3RhdHVzKHN0cnVjdCB4ZV91Y19mdyAqdWNfZncsIGVudW0g
eGVfdWNfZndfc3RhdHVzIHN0YXR1cykNCj4gIH0NCj4gICNlbmRpZg0KPiAgDQo+IC1zdGF0aWMg
dm9pZA0KPiArc3RhdGljIGJvb2wNCj4gIHVjX2Z3X2F1dG9fc2VsZWN0KHN0cnVjdCB4ZV9kZXZp
Y2UgKnhlLCBzdHJ1Y3QgeGVfdWNfZncgKnVjX2Z3KQ0KPiAgew0KPiAgCXN0YXRpYyBjb25zdCBz
dHJ1Y3QgdWNfZndfZW50cnkgZW50cmllc19ndWNbXSA9IHsNCj4gQEAgLTI3NCwxMiArMjc0LDMx
IEBAIHVjX2Z3X2F1dG9fc2VsZWN0KHN0cnVjdCB4ZV9kZXZpY2UgKnhlLCBzdHJ1Y3QgeGVfdWNf
ZncgKnVjX2Z3KQ0KPiAgCQkgICAgZW50cmllc1tpXS5ndF90eXBlICE9IGd0LT5pbmZvLnR5cGUp
DQo+ICAJCQljb250aW51ZTsNCj4gIA0KPiArCQlpZiAodWNfZnctPnBhdGgpIHsNCj4gKwkJCS8q
DQo+ICsJCQkgKiBDb250aW51aW5nIGFuIGVhcmxpZXIgc2VhcmNoIGFmdGVyIGEgZm91bmQgYmxv
Yg0KPiArCQkJICogZmFpbGVkIHRvIGxvYWQuIE9uY2UgdGhlIHByZXZpb3VzbHkgY2hvc2VuIHBh
dGggaGFzDQphbGFuOiBuaXQ/IDogc2hvdWxkIHRoaXMgY29tbWVudCBiZSAiLi4uIGFmdGVyIHBy
aW9yIGJsb2IgcGF0aCB3YXMgbm90IGZvdW5kIj8NCihpbnN0ZWFkIG9mIGZvdW5kIGFuZCBmYWls
ZWQgdG8gbG9hZD8pDQo+ICsJCQkgKiBiZWVuIGZvdW5kLCBjbGVhciBpdCBvdXQgYW5kIGxldCB0
aGUgc2VhcmNoIGNvbnRpbnVlDQo+ICsJCQkgKiBmcm9tIHRoZXJlLg0KPiArCQkJICovDQo+IA0K
YWxhbjpbc25pcF0NCg0KPiBAQCAtMTA0Niw4ICsxMDk4LDEzIEBAIHZvaWQgeGVfdWNfZndfcHJp
bnQoc3RydWN0IHhlX3VjX2Z3ICp1Y19mdywgc3RydWN0IGRybV9wcmludGVyICpwKQ0KPiAgew0K
PiAgCWludCBpOw0KPiAgDQo+IC0JZHJtX3ByaW50ZihwLCAiJXMgZmlybXdhcmU6ICVzXG4iLA0K
PiAtCQkgICB4ZV91Y19md190eXBlX3JlcHIodWNfZnctPnR5cGUpLCB1Y19mdy0+cGF0aCk7DQo+
ICsJaWYgKHVjX2Z3LT5wYXRoICE9IHVjX2Z3LT53YW50ZWRfcGF0aCAmJiAheGVfdWNfZndfaXNf
b3ZlcnJpZGRlbih1Y19mdykpDQo+ICsJCWRybV9wcmludGYocCwgIiVzIGZpcm13YXJlOiAlcyBb
d2FudGVkICVzXVxuIiwNCj4gKwkJCSAgIHhlX3VjX2Z3X3R5cGVfcmVwcih1Y19mdy0+dHlwZSks
IHVjX2Z3LT5wYXRoLCB1Y19mdy0+d2FudGVkX3BhdGgpOw0KPiArCWVsc2UNCj4gKwkJZHJtX3By
aW50ZihwLCAiJXMgZmlybXdhcmU6ICVzXG4iLA0KPiArCQkJICAgeGVfdWNfZndfdHlwZV9yZXBy
KHVjX2Z3LT50eXBlKSwgdWNfZnctPnBhdGgpOw0KYWxhbjogbG93OiBJIGZlZWwgbGlrZSBwcmV2
aW91c2x5IHdoZW4gaXRzIHVzZXItb3ZlcmlkZGVuLXBhdGggd2Ugc3RpbGwgZ2V0IGJvdGggdGhl
IGN1cnJlbnQgdnMNCndhbnRlZCBwYXRocyBidXQgYWZ0ZXIgdGhpcyBjaGFuZ2UsIHdlIG5ldmVy
IGdldCB0aGF0IGNvbXBhcmlzb24gaWYgaXRzIHVzZXItb3ZlcnJpZGVuLg0KUGVyaGFwcyB3ZSBj
YW4ganVzdCBhZGQgYSBzdHJpbmcgYWZ0ZXIgdWNfZnctPnBhdGggOg0KeGVfdWNfZndfaXNfb3Zl
cnJpZGRlbih1Y19mdyk/ICJ1c2VyLXBhdGgiIDogImRlZmF1bHQtcGF0aCINCg0KPiArDQo+ICAJ
ZHJtX3ByaW50ZihwLCAiXHRzdGF0dXM6ICVzXG4iLA0KPiAgCQkgICB4ZV91Y19md19zdGF0dXNf
cmVwcih1Y19mdy0+c3RhdHVzKSk7DQo+ICANCj4gDQoNCmFsYW46W3NuaXBdDQoNCmFsYW46IGV2
ZXJ5dGhpbmcgZWxzZSBsb29rcyBnb29kLi4gc2luY2UgaSBvbmx5IGhhZCBuaXRzOg0KUmV2aWV3
ZWQtYnk6IEFsYW4gUHJldmluIDxhbGFuLnByZXZpbi50ZXJlcy5hbGV4aXNAaW50ZWwuY29tPg0K
DQo=
