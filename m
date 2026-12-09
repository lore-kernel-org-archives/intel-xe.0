Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8E25C606A336
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 07:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GNq6vXQZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 55C2F10E110;
	Wed,  9 Dec 2026 07:43:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8E9BB10E110
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 07:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796802209; x=1828338209;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=lYeV3Mt6a+kgQiqW51+OHcilzGXLCi8BsB5cklQqYe4=;
 b=GNq6vXQZJBkjBhwbQWm2L36bkp9GpvEa7OiKWY39/toZqCy0DpDdW0Mn
 sAui7KGb73W2h8JPjmv29fk9Vbz5JsnwIiecp2AudC5fLZwdWVENy53Eq
 HlNoFYwEPoZwUcln73RqKZV/4LygPH4ilR6qlgTQ2RB1uqLU+MrVMqwey
 uFpWNFBbDpG+3anKS+tf+nwcdaasVZs4Z0i4Edw9iwMQSJIVPsSzpR2h6
 LNYZGeJvS66xdiIPP32SkEbX1qjisqBPVgSlARyi9hSXjHHic44mmNW09
 2unDANwxHXAO7dT5Okq7hEXetM1dieiCkLmWJVAkgtNNHf0Jf7fMFZqwB A==;
X-CSE-ConnectionGUID: +AIzeUyYS3qf//KbtQn05Q==
X-CSE-MsgGUID: mdTBvk0GTD+F7gHQaOgLSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5630218"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5630218"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:43:28 -0800
X-CSE-ConnectionGUID: 5jtKtQ3aSai+gEkiKnEZTQ==
X-CSE-MsgGUID: eSN9Ufx3Q9yWK8BWvKq2pQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15336418"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 23:43:28 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:43:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 23:43:27 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.61) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 23:43:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=l9kLnSdDthI+t/mO11pmOLEKEEOK8LhYtTZdOh5eQ4vRIsNHz5sIwHRXMaH598jYbDgtNRrU3NzuEy2ks15NzxTpr3i9cBU2WXxLAxjfQBceSKWZysytcZL4qU93Y/7x7sODW92ZSa/hzZJMW0xMqDzNPiZcDRYj9E4/+ZMKMxfUMLhQL8DH0VSvfzI1aUkna/UuWL2tWe92iu1CXmoW6TRHWICuriUKqHZItuKKWbOiiaHOJzIYhI+ZhVa1FZjHx0zIRlqixoPcxUSa03q4Zmiw3Rr1AxZnXXqCcx2lP8koUAlD8xRBOayLjHCkdvJT2n4iEHFmxCDBUT8wA2cgug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=lYeV3Mt6a+kgQiqW51+OHcilzGXLCi8BsB5cklQqYe4=;
 b=quFuj0+xHq2e9ExbLcAEUgIPw7moOmfyOO7ouqeOeG67aeKDqcrc9TZH7SnFHJushac3AEfXwSQhCyE0gUAW+0LQeNg80an/P0+coLbzoS+JP/QSvFQys8QX3FDDmTGCAUYewz2Xs9aBF7OJIqZ4OBwW3tDcIit+dK0UwhDTnZpCD0qTyssh/3YCeyABcGEb09VIxJu96EcrpVkcn9tUWqHID8axofZkvr42xizWUc0jGAdWwwKTeX0fqxGV7wrD2wcdd4k4IGfUQpe1raWVJRnonhUXh5NTEG/s7vmh6qkk8TV/4RXJ40kNrErVOPolQx5kc2AuPujvKbQsuXkcog==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from CO1PR11MB4835.namprd11.prod.outlook.com (2603:10b6:303:9e::22)
 by SJ0PR11MB4991.namprd11.prod.outlook.com (2603:10b6:a03:2df::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 07:43:19 +0000
Received: from CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225]) by CO1PR11MB4835.namprd11.prod.outlook.com
 ([fe80::d051:d948:c209:9225%6]) with mapi id 15.21.0688.009; Wed, 9 Dec 2026
 07:43:18 +0000
From: "Tian, Kevin" <kevin.tian@intel.com>
To: =?utf-8?B?VXdlIEtsZWluZS1Lw7ZuaWc=?= <u.kleine-koenig@baylibre.com>,
 Danilo Krummrich <dakr@kernel.org>, Greg Kroah-Hartman
 <gregkh@linuxfoundation.org>, Alex Williamson <alex@shazbot.org>
CC: Gary Guo <gary@garyguo.net>, Nipun Gupta <nipun.gupta@amd.com>, "Nikhil
 Agarwal" <nikhil.agarwal@amd.com>, Ioana Ciornei <ioana.ciornei@nxp.com>,
 Longfang Liu <liulongfang@huawei.com>, Jason Gunthorpe <jgg@ziepe.ca>, Yishai
 Hadas <yishaih@nvidia.com>, Shameer Kolothum <skolothumtho@nvidia.com>,
 Julian Ruess <julianr@linux.ibm.com>, "Ankit Agrawal" <ankita@nvidia.com>,
 Brett Creeley <brett.creeley@amd.com>, "Cabiddu, Giovanni"
 <giovanni.cabiddu@intel.com>, "Winiarski, Michal"
 <michal.winiarski@intel.com>, Eric Auger <eric.auger@redhat.com>, "Mostafa
 Saleh" <smostafa@google.com>, Pranjal Shrivastava <praan@google.com>, "Yuan
 Yao" <yaoyuan0329os@gmail.com>, Simon Song <xinmengs@nvidia.com>,
 "kvm@vger.kernel.org" <kvm@vger.kernel.org>, qat-linux <qat-linux@intel.com>, 
 "virtualization@lists.linux.dev" <virtualization@lists.linux.dev>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, Yuan Yao
 <yaoyuan@linux.alibaba.com>
Subject: RE: [PATCH v3 07/11] vfio: Allow untainted use of driver_override
Thread-Topic: [PATCH v3 07/11] vfio: Allow untainted use of driver_override
Thread-Index: AQHdg9z6QWug3610BUSkviC7zg6LcbdUWhpg
Date: Wed, 9 Dec 2026 07:43:18 +0000
Message-ID: <CO1PR11MB483527758EDA235D8C885E0B8C552@CO1PR11MB4835.namprd11.prod.outlook.com>
References: <cover.1796376468.git.u.kleine-koenig@baylibre.com>
 <bdd6d1b83efc62fc44ae0ff2924c9f3af91d0926.1796376468.git.u.kleine-koenig@baylibre.com>
In-Reply-To: <bdd6d1b83efc62fc44ae0ff2924c9f3af91d0926.1796376468.git.u.kleine-koenig@baylibre.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: CO1PR11MB4835:EE_|SJ0PR11MB4991:EE_
x-ms-office365-filtering-correlation-id: 1c025d92-b241-4ef3-a332-08df55c817a6
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|7416014|1800799024|376014|38070700021|56012099006|10067099003|261022075727099003|261026140227099003|261022105027099003|261028144727099003|22082099003|18002099003|11063799006|4143699003|3023799007;
x-microsoft-antispam-message-info: yWkHZcag25W2uFHxuw452nD4sKl0XdwEuXCY+4u+hGvvmDRHESoZzNhrp737jpTydfUFiyLaks7rx0Xq+iNO1Sv4nV/NbjbV48TI7F31dWieaHzbtUlmbYOB1PC+kTrR2Y4OXChFap3waq5n8qyeVJ//m3A0zq0eT5+Wv9jYZJl75yFe1WaUb+io9uuS3EKEOu01UlZHSeglgmchQtjfeNdLlEJ3ZpBP/GWAXV+3IadeBwHcUMbzVhLCn8dcMA+0/CdRGIUrNGjVNHypZijhFCEc31jxe/nqySZjuZvy6dQeQy3lkoXJ6Zt++E2WEFC2c3lVeB1PLbDRba8chBrqZCuIyXL+MpJaThgx7wPU3CZqRC5OyVUNjChix6bfndVS4Njt8LkVBlqK1vB0+xAG4cwLhJgQC1G5ADEMhdFr74kmyYZdfw27pBtulBlbUzyHdlpksH5RzA/LET1rlLystHj/y56F6h3ichTsi7IgRqGTAJU6QN2q9ulSxtV8Dc1VcVxNdyUPxCHOmrcUtKTf9a0POocFemFBC6QKZhuIiagU/+pUOQoDcpzK6yvtZ4bG7xFD1xZAP2/MQ7m5TdhMuf+r0a/9H+3HpMgC1rjPyU1ytvNtWetl3ZYqGNqxa8HD7twwNTx2/gYkOuLj3LyWowLRGo8FDQptzuWFSGhBHZmMX6sa5ocJN6NUo9kVnxY5jVjRTgqWDzTlt71AAMQSemI7zuJ8U01DDJFQ6AGAzDE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4835.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(7416014)(1800799024)(376014)(38070700021)(56012099006)(10067099003)(261022075727099003)(261026140227099003)(261022105027099003)(261028144727099003)(22082099003)(18002099003)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?eHpnT244TGYraXBWd3JTaEtkNGpvdGFXTTdJeDBYVTFPRUdHaTJPQ3I3UWk3?=
 =?utf-8?B?S2xlcUlWWTd0MFV5VU9GRlRNZzU3dlVUS2FkZHFLTDhSWHRjK0lITFZJM2wy?=
 =?utf-8?B?YjlnN1FWS08xMUlEdmtFcjQ0U2lvQXhaNEV0Z2daZFViaDN1VEthNldqT05P?=
 =?utf-8?B?UlpON0JGRlJFZllEMU02Q0ZoMUd0bDlHNHF4QklJWW1pQmprcUgrTllhaTQr?=
 =?utf-8?B?Z3VZZkYrNDJBUFN6ZEdEczhBcjd5VVBMbm5BRVl2Z2pCK2c0bTZNOVZ3OWZC?=
 =?utf-8?B?bjRPUWtPRFEyeUdRTXhTNTMrRlBWUWgzM1Q3ZlJ6QVJjcXV6R01ZdUNud0Z0?=
 =?utf-8?B?bk0zeVdacjlWQ1pGRVExUlRaZkk2blNUNVNITFFNN245ckNGbnpKbkF5ZXBW?=
 =?utf-8?B?Z09rZ2hIczUrNldxSmdySmxpWS84TzExQUN5KzlINXcySjRsOEZLaUlNdlpO?=
 =?utf-8?B?S2Zab1dTN2NpSWJoSm5vaml5V1c3S2F3TjBQd2NRYmxEd3MzVFZDemsvNzlU?=
 =?utf-8?B?YlJtaGNoYmt1Q0NZdEZsUS8vU1JDaGJxTERZTGVNN2JYeGJPQVc0aFBrem9D?=
 =?utf-8?B?akFCTTBqM001T0tTdlJnS25LV0VLRzdta3REU21Ia0xoRk16UVdibkNtVjNS?=
 =?utf-8?B?RVZXbndIbFdYSW85blhGYnZPZ3FSMk5oUUY4di9RbDVOQ2YvMmJib0JDWllv?=
 =?utf-8?B?NTdwMkxyb3BGRHAxYU1FZjd3eDJtR1BOYkJucmpLcElTY0NMZ1M4SERqRDJQ?=
 =?utf-8?B?SUVUakh1NXhMeGFqbDN3THBCM3lnQVFzbVR3SStZSytVWHBSVWFkZ1FGZTdV?=
 =?utf-8?B?eE52N2UrajlYYmlubzBDcXFyTVFSclZCelE0bTdjOVZqMWduMktJSUxNQkdy?=
 =?utf-8?B?Mm9TTVRqSXlPUFV2YmFON3FjaGdRTjBaODlmSEhjcjNRY2gwRm9CRGdlRWtp?=
 =?utf-8?B?VEk2dWZ6OW5PaEQ2dTdHSmFoRG4wbVNMcExXeWliV0lYVjU2Z2NNUDA2b3Y2?=
 =?utf-8?B?MVRDL3NyZHNKZGJvRDRDYkJ1aERFVnlJclVpNExrSnBTaXBFV1RIUU15N3Ir?=
 =?utf-8?B?K0xYTytnVjlLay81QWNmOFc2YzR1WjlsdEp1MmJBbWlIV09PVXQxMnAreGpS?=
 =?utf-8?B?ajV3b09iS3BmZXpXNkRLalNlaFR2ZXZ3VkJEOFM2N212S3QzWEYxS1JEUXZY?=
 =?utf-8?B?VFo0eUhPdW8wcmRZSmhSRG0zSloxdzg0ZXVkek9NbHRveHdES3RxbWtQWC9M?=
 =?utf-8?B?UTVrRXBVd0kzTTJKcCtNKzBReG95d0s2bFhYVDlQWk80OUx4akM2UzhtTjh4?=
 =?utf-8?B?cE5PMGNmMnlGeXF4c3BYU01scGFZZ2l1Z2JOZVM0V1pBUEQydVltWjJ1UDBo?=
 =?utf-8?B?OHBoeXorcWlEdkRKK1grSC9RRkt6N0dNSWt1SE50VXN6ejlEa2thOHQ3MHJs?=
 =?utf-8?B?N1RrUVovNnVpU2FBaFdNV1BBb1VWdXJLdVV2S2JsZmdBcVE5Q3BGWWVRTStF?=
 =?utf-8?B?REhEc2lnMHlKVW1uRkgrTVpudzJORXF3d09tMEVCNTFlUXkvU3dVdWFlZEJr?=
 =?utf-8?B?V2NTaDRsSGtiUUNzOUZvc1VEYTI5dyt5UmgyZmJhbUcvb3AwdHgrRTY5SnFu?=
 =?utf-8?B?bjB4NDQ2bkpnOXVUanExZzhDcTN1UXdOeDQ5QnFDN2t0U3FZaW5XeUQyeUE3?=
 =?utf-8?B?NUVPOVRsT21FWGp4emx1UmZQdXlCWEUwZ0R1dkpLM3Jad3U5VUJUTzVHR2w0?=
 =?utf-8?B?T2tGbDBZYldvZS9tQ0IyWHZweEpXM1BrWlZJUXhFZU9wZ0RqdHFIaUJSVFN4?=
 =?utf-8?B?MnV0RHdkTndLTDhnNDdwVWN0SllWdUdPTzRxR0laWmdaOFVjWHRsU1NMK2ZE?=
 =?utf-8?B?Vk1lS29lUTM5aE0yRGhZRFE0bngxNDRUQm1KN1dDTnUydnhOejZVWTIyc21Q?=
 =?utf-8?B?RVZIWEYxcGhxclQ3aC9DUk5FbGI1eWtDNnJQa0Rka3o1TDZlcUd6Q3VGQ1RT?=
 =?utf-8?B?SzFvSW9uZG0wVzdEc0hqcEZ1R3VFU3F6RWpSSkhPKzhkYkRhTlJlMjRUZ2l4?=
 =?utf-8?B?b2RGNG1WanNnajBqUCtuNkIxSWs5MEVTaVBPWnBSUXZnZE9ZV3VVb1NRZ1dw?=
 =?utf-8?B?TmdhdzBsdzNkakpZTFRiR012UDBYN1Bxd0FBbjhza3FDa0xCMXlMemVua1ZT?=
 =?utf-8?B?K1NIeTI4YnozclQyN1pLSnBJMTZHQnR0OFduajdZaHpjdWEwd3drWG5TamJz?=
 =?utf-8?B?NFZVUGFTc21ISXFvYnAxTi9HNk5ydFhMOVFwaE5LeWxUc25jVzV1eHZEelhk?=
 =?utf-8?B?K3ZEamNwTkI5cEZZMkdoVjJQSXhLNUt6ZFVweDNIc2dhUTlxOEZKUT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: G/mHMrfpz7kWidbWZPVDt1RXDAhXkikEraQ1WwZ7nXlDvs1HCcegCdd1yVUuY25nvKC+q6KVzgFG9HYP5N/v8ExDzXb5eeo1BTnWhK6WckNIre71NxYPs4W3jrBShBMuZWuw3zALVxnQf68jxi27Du112U5HvC8JpwiBWKBiA+KrSX474J+SpiX4snHGpcqQQzWefDwdNXY3M1bFtLijFJzr6EF0uWVhisfIAyF1WNkYS/0a3sja/8T8BelloDjxFgJoo5o6PrZB5RcSnJXc1mAaNvB0a0Xned3yU+b6cixQK+uttzhbRaH87hNKcfq8BZ5nsZwKFOqnl7AqDAk6jg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4835.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c025d92-b241-4ef3-a332-08df55c817a6
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 07:43:18.7273 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: NpZBdokmZSPMkmGla/Fi5UiIlM6HkgSlKpd33iq+AsKecv2QiVN1hLDfYZNnNrOqCuBXcJznX+Mgdf91NePmsA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB4991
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
X-Spam-Status: No, score=-11.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiBGcm9tOiBVd2UgS2xlaW5lLUvDtm5pZyA8dS5rbGVpbmUta29lbmlnQGJheWxpYnJlLmNvbT4N
Cj4gU2VudDogRnJpZGF5LCBEZWNlbWJlciA0LCAyMDI2IDY6NDcgUE0NCj4gDQo+IEZyb206IEFs
ZXggV2lsbGlhbXNvbiA8YWxleEBzaGF6Ym90Lm9yZz4NCj4gDQo+IERyaXZlciBvdmVycmlkZXMg
YXJlIHRoZSBzdGFuZGFyZCBtZWNoYW5pc20gZm9yIGJpbmRpbmcgdmZpbyBkcml2ZXJzDQo+IHRv
IGRldmljZXMuICBXaXRoIHRoZSBpbnRyb2R1Y3Rpb24gb2YgdGhlIHN1cHBvcnRfZHJpdmVyX292
ZXJyaWRlIGZsYWcNCj4gaW4gdGhlIGNvcmUgZHJpdmVyIHN0cnVjdCwgaXQncyBub3cgcmVxdWly
ZWQgZm9yIGRyaXZlcnMgdG8gZGVjbGFyZQ0KPiB0aGVtc2VsdmVzIGFzIGRyaXZlcl9vdmVycmlk
ZSBjb21wYXRpYmxlLCBvdGhlcndpc2UgZHJpdmVyX292ZXJyaWRlDQo+IGJpbmRpbmdzIHdpbGwg
YmUgZGVuaWVkIG9yIGdlbmVyYXRlIGEga2VybmVsIHRhaW50Lg0KPiANCj4gU2V0IHRoZSBzdXBw
b3J0X2RyaXZlcl9vdmVycmlkZSBmbGFnIG9uIHRoZSBkcml2ZXIgc3RydWN0IGFjcm9zcyBhbGwN
Cj4gdmZpbyBkcml2ZXJzLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQWxleCBXaWxsaWFtc29uIDxh
bGV4QHNoYXpib3Qub3JnPg0KPiBSZXZpZXdlZC1ieTogQnJldHQgQ3JlZWxleSA8YnJldHQuY3Jl
ZWxleUBhbWQuY29tPg0KPiBSZXZpZXdlZC1ieTogTW9zdGFmYSBTYWxlaCA8c21vc3RhZmFAZ29v
Z2xlLmNvbT4NCj4gUmV2aWV3ZWQtYnk6IEFua2l0IEFncmF3YWwgPGFua2l0YUBudmlkaWEuY29t
Pg0KPiBSZXZpZXdlZC1ieTogWXVhbiBZYW8gPHlhb3l1YW4wMzI5b3NAZ21haWwuY29tPg0KPiBS
ZXZpZXdlZC1ieTogUHJhbmphbCBTaHJpdmFzdGF2YSA8cHJhYW5AZ29vZ2xlLmNvbT4NCj4gUmV2
aWV3ZWQtYnk6IExvbmdmYW5nIExpdSA8bGl1bG9uZ2ZhbmdAaHVhd2VpLmNvbT4NCj4gUmV2aWV3
ZWQtYnk6IElvYW5hIENpb3JuZWkgPGlvYW5hLmNpb3JuZWlAbnhwLmNvbT4gIyBmb3IgdmZpby1m
c2wtbWMNCj4gUmV2aWV3ZWQtYnk6IFl1YW4gWWFvIDx5YW95dWFuQGxpbnV4LmFsaWJhYmEuY29t
Pg0KPiBTaWduZWQtb2ZmLWJ5OiBVd2UgS2xlaW5lLUvDtm5pZyA8dS5rbGVpbmUta29lbmlnQGJh
eWxpYnJlLmNvbT4NCg0KUmV2aWV3ZWQtYnk6IEtldmluIFRpYW4gPGtldmluLnRpYW5AaW50ZWwu
Y29tPg0K
