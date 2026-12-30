Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 546AE606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 05:35:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i4VFk0yD
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1791410E19D;
	Wed, 30 Dec 2026 05:35:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9CABC10E0C6;
 Wed, 30 Dec 2026 05:35:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798608907; x=1830144907;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Z3sANLxCRmX+N0JyDd9fRWkZ7yRxjq8BFlxTh+EwWII=;
 b=i4VFk0yDeMv6iLYAG1gPmeXz2J3hz3XX55OECVGbRzsYDaUxchqBl102
 3/6bkHTD6pHkatyUUAjuMgUiVrKVKMp5KhETZfKH1xEaU5M3hn3hD5cw8
 KYF7WjpKwkUQVV+ZmXZ8gDBg0BVYQG1OLvHmfVyGXf3K+Sn3ijA2htcv+
 0auAgzN+mIVXpGz342dvMMI4drZfQAn6EhiuZnodIAMEl3Q3eNVtmCklN
 oBDiaCgDIIUd+Kt7T55a9Ef+rtZcVPq2wK5TY8zwwazjD4f0VfoO22flz
 FyvB3evs2GPML+INKrHs0ndYaIqdIdv7mD8+Ymdr0hvvty118vo2JAJYA A==;
X-CSE-ConnectionGUID: TCefUTpEQMGe1aaNeTdVAQ==
X-CSE-MsgGUID: AmWBAxP9Qims/q1ngZYCCg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7431636"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7431636"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 21:35:07 -0800
X-CSE-ConnectionGUID: RVj69Vt9RQCBelPT+hTWYg==
X-CSE-MsgGUID: sBlUpB+oRe+fIJbpXwIrmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="20938065"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 21:35:06 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 21:35:05 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 21:35:05 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.64) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 21:35:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rkq2yI8iMYOMvbJUIUCNmMROYCqWm7aLQAcl5IGnraWg9iF9K3al1XV+9wwaRZXLIKlWF/G4XcfnXB8wKCRWgz7SiANKLJHqBT9z97DxkrR7Fliw1vp5bQYW2/7TTOKmIGt1Tc7YJEHeKx9l3JhrCMqN/VlUdYZrHeN6yXTGrZ3PYZ/as2IPcm0atuo7y9mSzknAuRogKHTgLWokvNZ4jXVxJGtpEBhszfdi19DxO3+h4xi0bMJh7ULux5BDJYNN4xDtmJjv4+/RWqVTczd45Tzhtj5b5ic1+9zjOA+aeExS8y7iM5zJtJx01tDbxggevfZ2BG/lZS8jt14appd7Tg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Z3sANLxCRmX+N0JyDd9fRWkZ7yRxjq8BFlxTh+EwWII=;
 b=euCLIYfYwRuc/FOtRUCnuSavkWMDy858UuH02k/gEG+kGMOwbbq/9Ub4mKOgYjQirvZ6W4f799T3w7N8FJvs5PFHjkoTj/k97PBK3tf+7o8VeQHSP/C6KCtH/MygMMl2o7cev9T2SuGhcKmsbHfZVnoWrIbaUJ4WIwtiNSy1ovJVs9kHwu7M4kyJoFP+WfxNXWidvOZV56hbL1Zqrq879sFp39QE05YS35QiG3iso4xEhcG2i0eF/iHplFzBUjMYZ00up+bxJ0c13RGrNLo7830n/8OlEGn9BsbXTbixK7XpHE6JdBhr6aawrbp6ESOEdXutT1XaNhtX2AG6tDUDWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from PH3PPFE26A71A1E.namprd11.prod.outlook.com
 (2603:10b6:518:1::d58) by DS7PR11MB6126.namprd11.prod.outlook.com
 (2603:10b6:8:9e::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 05:34:56 +0000
Received: from PH3PPFE26A71A1E.namprd11.prod.outlook.com
 ([fe80::8040:11ce:a4e2:552a]) by PH3PPFE26A71A1E.namprd11.prod.outlook.com
 ([fe80::8040:11ce:a4e2:552a%8]) with mapi id 15.21.0755.013; Wed, 30 Dec 2026
 05:34:56 +0000
From: "Kandpal, Suraj" <suraj.kandpal@intel.com>
To: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH 1/2] drm/i915/hdcp: Clear hdcp2_encrypted when disabling
 an MST stream
Thread-Topic: [PATCH 1/2] drm/i915/hdcp: Clear hdcp2_encrypted when disabling
 an MST stream
Thread-Index: AQHdh4fRLBEgfbN7x0S+edFZWx8zKLd0CUuAgAEmhNA=
Date: Wed, 30 Dec 2026 05:34:56 +0000
Message-ID: <PH3PPFE26A71A1E1E051028843B5E1D6969E320A@PH3PPFE26A71A1E.namprd11.prod.outlook.com>
References: <20261209024751.2995308-1-suraj.kandpal@intel.com>
 <20261209024751.2995308-2-suraj.kandpal@intel.com>
 <c31d01fe-1ee8-4cd0-a6ae-05e3d03ded81@intel.com>
In-Reply-To: <c31d01fe-1ee8-4cd0-a6ae-05e3d03ded81@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: PH3PPFE26A71A1E:EE_|DS7PR11MB6126:EE_
x-ms-office365-filtering-correlation-id: ac4f3abc-2406-4201-cea2-08df6636a37e
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|376014|261223233116899003|366016|23010399003|1800799024|11063799006|4143699003|56012099006|261009223027099003|38070700021|18002099003|22082099003|261022105027099003|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: 0nvnqQ4h5nZEGkEQASc2exk29Vp5dxCuvdteRY8aniyzmCHJ8HwzZIBTC7mnB76b7J9rjNUZFjJGmgLJS0SBf4izScYnyaunUPUcLU2qEN2nlz22lBOPkFFIJPJ/ZQpEH4LJITkbBUnnxW690HIoVky5OMdvvLZD/VEJwh5D1klghweiefQmmHUsO5oPRJIe/brz0/Zf/wjey3qiuEgFWNtpI9L2m8EPRPyLay9Yseci4G1LRJCwAhsjVfT2BbrJJFelWGTKEQfESWtBs6tU03exsqVzVLdwn6fKlWOKePCXD0SZP5CAGGkrCZVZ/piIonyfqy5E8sM4kNoGRo9GIoVxyRnzZyT2z+NI1yFHm7O4tGR302/CC7JVeGTkhG0QuhuRr+qrz7Y6HKD0c3v11w00Zsjrc/JIo2/iqldNHR0+z+x2jufKMrEUbH1i3uyTiuPL5NcVTilYgTX3qSb37L5THAPkcv76PUnz1pm85h61CN8QvKOafZiFqR/tqJ6i48vNtCneAUT9iGZjCejAeGbKCegrzEYL6VPt3FWZmWMjCdzTEGNpLxiGy2bL++v2KJt8EWNCvzJi6nwr156ZIqI+t8xsTkERSIZpPVmzFSrx6cl+S/r4xy+yFmM7XM60ozJgeRyuPCKzVUa7ZuKNtmkZNPO54qRkon1PcztwgBO/jsKb9XEmCMcPfU98XzhauzwbpJg4dCzk06WPcLbjqbD8UIDY2sJd1CZnOrmiWSM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH3PPFE26A71A1E.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(261223233116899003)(366016)(23010399003)(1800799024)(11063799006)(4143699003)(56012099006)(261009223027099003)(38070700021)(18002099003)(22082099003)(261022105027099003)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Skc0Q3JSb004RlEyTFowRDkybCtPWndGdmh0TmZQdnRDTndtclV6ZE1qQkhC?=
 =?utf-8?B?NytvRm83bHh2dEpUVkF5d0NCbDNEYWhWVVhuQU9RQTA1MFBNaVB6VWplSUdL?=
 =?utf-8?B?RjNwTXhsMkFRNnFPblAwRnZJRnMySHhidmNaYU0wVGNDQVZ3VkdmTW96cWc1?=
 =?utf-8?B?dldxRzRSbzcrUVN2bUs0bmhnL1NhTy95VUpqUStxWGpyZWhJZlhkODFlRDNh?=
 =?utf-8?B?bDhocDFQR29XaVlNRk5zanh5dlE0MVZEQXZBblVZMUpoS1JOVHVEcUt4RWIv?=
 =?utf-8?B?T3NxZElpc055UkNDSTlzN0oyWUQ2dnhJLzNoRXc0WUlpZ1I3ZDlaaUU3dGgz?=
 =?utf-8?B?SmxCa3FrS1FBMHVRcXplQmJDTGh5aTdOZkpEV1NOQUhpTEVzNWdGL3pmZzI0?=
 =?utf-8?B?ZmVPRTl5N2thVCtTMkZvem1xbmdLazA0UWFWbmJJKzYvRmZ2RkwxZmpnWFov?=
 =?utf-8?B?NjhhWXVJbktZdE1mNFNleDlBRXRTenczTXErWFRoWC84RGR2MmxRU1FKV2d1?=
 =?utf-8?B?YzNCNHZJcWU1OHVNa3FlKzdIelhYQWRwTjVrOVBlNEd1TDg4M2NPNC95cndn?=
 =?utf-8?B?SXRvdDNaaXJnbWtBRTkzZ0plc1U3Kys2bWRtZS9tYW4reWwzeXR5aWlKaHoz?=
 =?utf-8?B?eDhPTlhUOW1HT2dxdHIxZXMxdDhtWGp1aEx3WDh3U2tUaTlENHlQNFFIRE9h?=
 =?utf-8?B?YTJ0WUt5WHVNUjJJNnhiRnh1ZkIrODVSYzFZdVY0WVloWDVTTkNLMURyd0hE?=
 =?utf-8?B?WkJxSnNuN1FXcnN0dVFLTVdYU0UyL2hXRURkVFBXdmpmY2hoMmduYTAvcVhN?=
 =?utf-8?B?blBPMzVEblUydXJERWdlNFVRQWRTNkpneWNHZm9oTFdSL1FOc2pDZ3RqRThJ?=
 =?utf-8?B?dHhUaXorV2lveE8wK2k3MVROSjdFVTBDUmRoTjgxN0tDSEZROTFXam9rK0ZP?=
 =?utf-8?B?dkNpK293emZNcEs4QTFNSGFCVW40OUJTblA0TEI0T3pGcVpzMEE4M0xab05o?=
 =?utf-8?B?YzN1L0JYcUhXOVQwRG5sdU5MRXZobC9Oa1FBTm5WNVZpOVYwelpiTXBLaG84?=
 =?utf-8?B?Y0Y5RWVURkh0aEJad0FMWThpbWxyaUNraFZxUUY0U0xZN1VaMG1xTUF3aTVt?=
 =?utf-8?B?SFlHQTRsVGNzU08zSVBhV0hUYWpmSWNHTTFlRlZoYVI2YlIvVEhXUXpURStP?=
 =?utf-8?B?UEJhcEZVR3I4ZzRxWkk2S1dnNjNNNHpZMGxzVC9jQUxub1dJODZsRHVBS2U5?=
 =?utf-8?B?THhkQU1SMVFJWFdBV1U3ZmtmdzZGeXg1MkZramtFMmZWMVZzeVFTbHZwWmpr?=
 =?utf-8?B?T1dnRnV2OG9TMmN6N2JYTERvdnE3VmplbFo0bjI4WURRVlRkQk9hQ2hPNVI1?=
 =?utf-8?B?S202ZGpjWGIybnVNR05kaDRQNGt0VCtVYlNVSXF1djkvZjB2aGNsSnZNY0hU?=
 =?utf-8?B?ZjF3T2wrVEtuK3VzamlTN1RvY1MvcUNRNmVnSS8rdk5hbno4WDMzYUhxTTN1?=
 =?utf-8?B?dmJka0toRVI2VzMrMnpzZCsrRGFGYURDT3RDU0FRRHNzNGg0TTlHVHpsWHda?=
 =?utf-8?B?UnpQb21IMHhwMkdDcm9aODFOVTZGU1RyTGNNTFBxb0xjZFpIelh2SkdKTVJw?=
 =?utf-8?B?bGFsSGlPS3c0bXB0RWJKb1RrdnpPQWRsYno4bDdPbmpPQ3NERGczZVVjK1ZS?=
 =?utf-8?B?MlVUMWFqTkhZWW5aR3BSWFZhWTh4dnVpSHFvMHkwMCtKV3RmdjFLYlVkMjly?=
 =?utf-8?B?Q0VJV1p0TzVkMGNaUTErNDhVN0l0VVMxS1lFTHlpRThjTE81UG5La2hIc1dp?=
 =?utf-8?B?MFZDZW0vUTJPUmRlbVBRNDdCSVMzZjdrQlpjbUpPWE5TYVc0VFF6anBnd2ll?=
 =?utf-8?B?cHVkMFZDVmc5SlcvcWxHQTRKS1Q3SW5jdjNFaFRGVTVIazRXRVhodVM2TXMy?=
 =?utf-8?B?S3pHVFAvU0k2M0pxaTlwb2I4c3dTcE94RDFoemJxK3lKc1JCWmNzUlRkUnBs?=
 =?utf-8?B?cGIwQS9FTnNERmh3cDJLcmFkOXhnWU1FY1hmKzZYUmxnWGl6V1UxZ0JCUkZy?=
 =?utf-8?B?RDdzWTQ3NkU4a2d3SFlnS0RCZmNnWDhmQVcybEFZUk9KTHJwaUU4Z2M1Z0N3?=
 =?utf-8?B?NXRlWXlTQnBFWkRPZS9RTDRya3Zab1NkdzBIOVhWSzdNL1FKTDRxeDFBclVh?=
 =?utf-8?B?dmEwTkhudUIyTHd0Zk1qTXdKbVVFSkdjckVtK29VZjZPNjFUeWx0cHZMc0dJ?=
 =?utf-8?B?TEFtTGl6MjdYZ2ZEVDV5MGNJeUtaUS8yMjFWN3NPLzgrZ2JsTlZXdXBwTUZX?=
 =?utf-8?B?UlhkLzErU3BjL004YlN5QU9Ccmx4aVo1SHF3Smt1ZE5yL3pOL3ZSdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: SpysmCXNF3h+3rXRr0Bmy/ZMrCJed2urPNX/gWdVT53mPPK8jiLLQ6w//Le1iOfYmku/Noj46n2jhLeYSO7wk9nn6A0sDmKjAlP/gIAUlQO99u0J6mEMZ08fxchD14+33Ujzr/5gEwXTer73LpjrdEAc+HURkPsWluiwMaph5cle0o1hs1RbWdgHR8cD64qLISmsv3EqGBeH7PGeXdmypqnciy8ZOcd2dAHJdaqvmg2OwtikC1K2W7LZZwT5KuIVIdReHwa8bk0sSTiA74aCC1EtWGkImCWxE6k+NnBOfdE0nnXLt2ou5KR7XZFWA90w3MG30q57U+VFxdZFtptHsw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: PH3PPFE26A71A1E.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac4f3abc-2406-4201-cea2-08df6636a37e
X-MS-Exchange-CrossTenant-originalarrivaltime: 30 Dec 2026 05:34:56.7077 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: tmjAnNsSEi/FLjdX7kccJa4tA36l2lSHQEQOQKpCzAbLjFQ6r9JtXJQCd0mFrPKIhtrWBW4AuOWHAgPkHzavbQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB6126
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

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTmF1dGl5YWwsIEFua2l0
IEsgPGFua2l0LmsubmF1dGl5YWxAaW50ZWwuY29tPg0KPiBTZW50OiAyOSBEZWNlbWJlciAyMDI2
IDE3OjMwDQo+IFRvOiBLYW5kcGFsLCBTdXJhaiA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+OyBp
bnRlbC1nZnhAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOw0KPiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVz
a3RvcC5vcmcNCj4gU3ViamVjdDogUmU6IFtQQVRDSCAxLzJdIGRybS9pOTE1L2hkY3A6IENsZWFy
IGhkY3AyX2VuY3J5cHRlZCB3aGVuDQo+IGRpc2FibGluZyBhbiBNU1Qgc3RyZWFtDQo+IA0KPiAN
Cj4gT24gMTIvOS8yMDI2IDg6MTcgQU0sIFN1cmFqIEthbmRwYWwgd3JvdGU6DQo+ID4gV2hlbiBI
RENQIDIuMiBpcyBkaXNhYmxlZCBvbiBvbmUgTVNUIHN0cmVhbSB3aGlsZSBvdGhlciBzdHJlYW1z
IG9uIHRoZQ0KPiA+IHNhbWUgcG9ydCBhcmUgc3RpbGwgZW5jcnlwdGVkLCBfaW50ZWxfaGRjcDJf
ZGlzYWJsZSgpIG9ubHkgdHVybnMgb2ZmDQo+ID4gc3RyZWFtIGVuY3J5cHRpb24gYW5kIHJldHVy
bnMgZWFybHksIGtlZXBpbmcgdGhlIHBvcnQgYXV0aGVudGljYXRlZC4NCj4gPiBUaGF0IGVhcmx5
IHJldHVybiBhbHNvIHNraXBzIGNsZWFyaW5nIGNvbm5lY3Rvci0+aGRjcC5oZGNwMl9lbmNyeXB0
ZWQsDQo+ID4gc28gdGhlIGNvbm5lY3RvciBzdGlsbCBsb29rcyBlbmNyeXB0ZWQgYWZ0ZXIgaXRz
IHN0cmVhbSBlbmNyeXB0aW9uIGlzDQo+ID4gZ29uZS4NCj4gPiBJZiB0aGF0IGNvbm5lY3RvciBs
YXRlciBwZXJmb3JtcyBhIGZyZXNoIHBvcnQgYXV0aGVudGljYXRpb24sDQo+ID4gaGRjcDJfYXV0
aGVudGljYXRpb25fa2V5X2V4Y2hhbmdlKCkgcmVzZXRzIHNlcV9udW1fdiB0byAwIGFuZCB0aGUN
Cj4gPiByZXBlYXRlciBzZW5kcyBpdHMgZmlyc3QgUmVwZWF0ZXJBdXRoX1NlbmRfUmVjZWl2ZXJJ
RF9MaXN0IHdpdGgNCj4gPiBzZXFfbnVtX3YgPSAwLiBXaXRoIHRoZSBzdGFsZSBmbGFnIHNldCwN
Cj4gPiBoZGNwMl9hdXRoZW50aWNhdGVfcmVwZWF0ZXJfdG9wb2xvZ3koKSB0cmVhdHMgdGhpcyBh
cyBhIHNlcV9udW1fdg0KPiA+IHJlcGVhdCBhbmQgZXZlcnkgYXR0ZW1wdCBmYWlscy4gVHlwZSAw
IGNvbnRlbnQgdGhlbiBmYWxscyBiYWNrIHRvIEhEQ1ANCj4gPiAxLjQsIGJ1dCBUeXBlIDEgY29u
dGVudCBoYXMgbm8gZmFsbGJhY2sgYW5kIEhEQ1AgY2Fubm90IGJlIGVuYWJsZWQuDQo+ID4gQ2xl
YXIgaGRjcDJfZW5jcnlwdGVkIG9uIHRoZSBlYXJseS1yZXR1cm4gcGF0aCBhcyB3ZWxsLg0KPiA+
DQo+ID4gRml4ZXM6IDg5OWM4NzYyZjk4MSAoImRybS9pOTE1L2hkY3A6IENvbmZpZ3VyZSBIRENQ
Mi4yIE1TVCBzdGVyYW0NCj4gPiBlbmNyeXB0aW9uIHN0YXR1cyIpDQo+ID4gU2lnbmVkLW9mZi1i
eTogU3VyYWogS2FuZHBhbCA8c3VyYWoua2FuZHBhbEBpbnRlbC5jb20+DQo+IA0KPiBSZXZpZXdl
ZC1ieTogQW5raXQgTmF1dGl5YWwgPGFua2l0LmsubmF1dGl5YWxAaW50ZWwuY29tPg0KPiANCj4g
DQoNCg0KVGhhbmtzIGZvciB0aGUgcmV2aWV3cy4gU2VyaWVzIHB1c2hlZCB0byBkaW4uDQoNClJl
Z2FyZHMsDQpTdXJhaiBLYW5kcGFsDQoNCj4gPiAtLS0NCj4gPiAgIGRyaXZlcnMvZ3B1L2RybS9p
OTE1L2Rpc3BsYXkvaW50ZWxfaGRjcC5jIHwgMTAgKysrKysrKysrLQ0KPiA+ICAgMSBmaWxlIGNo
YW5nZWQsIDkgaW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQ0KPiA+DQo+ID4gZGlmZiAtLWdp
dCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfaGRjcC5jDQo+ID4gYi9kcml2
ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2hkY3AuYw0KPiA+IGluZGV4IDFlYjc0MDI0
M2JiYS4uN2FhNGY0MjRkNTQyIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfaGRjcC5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlz
cGxheS9pbnRlbF9oZGNwLmMNCj4gPiBAQCAtMjEzNiw4ICsyMTM2LDE2IEBAIF9pbnRlbF9oZGNw
Ml9kaXNhYmxlKHN0cnVjdCBpbnRlbF9jb25uZWN0b3INCj4gKmNvbm5lY3RvciwgYm9vbCBoZGNw
Ml9saW5rX3JlY292ZXJ5DQo+ID4gICAJCWRybV9kYmdfa21zKGRpc3BsYXktPmRybSwgIkhEQ1Ag
Mi4yIHRyYW5zY29kZXI6ICVzIHN0cmVhbQ0KPiBlbmNyeXB0aW9uIGRpc2FibGVkXG4iLA0KPiA+
ICAgCQkJICAgIHRyYW5zY29kZXJfbmFtZShoZGNwLT5zdHJlYW1fdHJhbnNjb2RlcikpOw0KPiA+
DQo+ID4gLQkJaWYgKGRpZ19wb3J0LT5oZGNwLm51bV9zdHJlYW1zID4gMCAmJiAhaGRjcDJfbGlu
a19yZWNvdmVyeSkNCj4gPiArCQkvKg0KPiA+ICsJCSAqIE90aGVyIHN0cmVhbXMgc3RpbGwga2Vl
cCB0aGUgcG9ydCBhdXRoZW50aWNhdGVkLCBidXQgdGhpcw0KPiA+ICsJCSAqIGNvbm5lY3Rvcidz
IHN0cmVhbSBpcyBubyBsb25nZXIgZW5jcnlwdGVkLiBDbGVhciB0aGUgZmxhZyBzbw0KPiA+ICsJ
CSAqIGEgbGF0ZXIgcG9ydCBhdXRoZW50aWNhdGlvbiBmcm9tIHRoaXMgY29ubmVjdG9yIGRvZXNu
J3QgdHJlYXQNCj4gPiArCQkgKiB0aGUgcmVwZWF0ZXIncyBmcmVzaCBzZXFfbnVtX3YgPSAwIGFz
IGEgcmVwZWF0Lg0KPiA+ICsJCSAqLw0KPiA+ICsJCWlmIChkaWdfcG9ydC0+aGRjcC5udW1fc3Ry
ZWFtcyA+IDAgJiYgIWhkY3AyX2xpbmtfcmVjb3ZlcnkpDQo+IHsNCj4gPiArCQkJY29ubmVjdG9y
LT5oZGNwLmhkY3AyX2VuY3J5cHRlZCA9IGZhbHNlOw0KPiA+ICAgCQkJcmV0dXJuIDA7DQo+ID4g
KwkJfQ0KPiA+ICAgCX0NCj4gPg0KPiA+ICAgCXJldCA9IGhkY3AyX2Rpc2FibGVfZW5jcnlwdGlv
bihjb25uZWN0b3IpOw0K
