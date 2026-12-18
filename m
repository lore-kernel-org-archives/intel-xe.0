Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECFC9606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 12:12:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hBMDswcx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B354610E38B;
	Fri, 18 Dec 2026 12:12:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 18CCB10E38B;
 Fri, 18 Dec 2026 12:12:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797595967; x=1829131967;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=5TdHjzgN57aU7bsCZDqsTjrsKWbpCQrvCCTodSqX+GI=;
 b=hBMDswcxnzHpReugx99qgZzHn5/YEAUjUluwsbwmUbHAgEMbCA5mGCOO
 +vmQNofIbfqOA3SW448s6yq+W3ko2nNk3bcJ+vNNr1Jbj2dWTRt9gIckr
 zQ8WolwSl0m2BMTf0S7NJq7YeechaBCz74Uf1Zh5LOZyz7XMsJR43wWJG
 wDdc4odC8SnCTthZ8uOlof2mOSdjlFYVc21AbyxPP1zx5GdK910pRDsbp
 qO2GuhO09ZfnSkyKWBN9i79/cTUDD/UwIuNKH48uDKh7gHMXVqRxv0lqL
 l/OJ/Ropc4Z4VAv35qQDMUcTSWgEuaJuMD/b+zf5qItmKU3uqBCL0Hqzt w==;
X-CSE-ConnectionGUID: urCu4Db7SWqBJtf1/2k5Fw==
X-CSE-MsgGUID: 5Tx6kW/rT0aSIUwhoIPqHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6636707"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6636707"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:12:47 -0800
X-CSE-ConnectionGUID: RitYvNfqQ0SRa5ZzgKhq0A==
X-CSE-MsgGUID: 1VDe8LLxRRyL+ij+i1fUFQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18010292"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 04:12:42 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:12:41 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 04:12:41 -0800
Received: from BN8PR05CU002.outbound.protection.outlook.com (52.101.57.18) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 04:12:40 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pC4VLv+ojWcbuhDm1ksq1n6kr0QTqDc1hG/yrd2/QihZ1QysjEuVlujwYWQWl11bfHLzquD8ReYCbKk9CiXtp0N3KfBMw9hQDcGeYKWc35Gkv4hVyQwhq2ybeDvUG4M+qBJ33CE/etIEF1OZFHB6Fs9J008/xtIu5vH/lBFJbhvBLlufKjZmb5u1V5gKA9BlpbOK1JzKG0jeXaevy8lVyGYLOcIzd3wYZi1Yyv9JXF832GTuRyY6RNRC1uKL2rM4o5Cx0H7FGseO9Kr64xSWoUwQSWlD3wne/zMZYvRrzkmdqV+88sdQPhA8anpb+avyMHWtTvTloDDJ8tOdY6ca2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=5TdHjzgN57aU7bsCZDqsTjrsKWbpCQrvCCTodSqX+GI=;
 b=N5zntaJn6OnWx1yP81cg2wyMk0+XhSKoIS9+0F3wlHqWmj1ELfv4odVSzni7TdtAwLuLefpUzsUuVUJIkPcVFd0UEukrSl8F+lTYUgOFPwWbxwkfgIFvga0h9gvCIXkzOxrKxWSg+VeFXmNij4eLL+GKx1Aj/hAqYJof0TNf2im7LXSuutaorxi138bJckncWGfThs7EGEyu6zV+JopenULnbCOZBrJu5xDJD3xx3eU4ZsqmmG+TYKmShsVfJAerNRuJdRzwTWuHV3lielBR6ZRGVvNBvrIHpDQV/HG33H88UmIfDclXa0y7u4T44DtB5YlamJZlwmFuunVCzwSQGw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM4PR11MB6019.namprd11.prod.outlook.com (2603:10b6:8:60::5) by
 MN7PR11MB993112.namprd11.prod.outlook.com (2603:10b6:208:5f5::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.11; Fri, 18 Dec
 2026 12:12:37 +0000
Received: from DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762]) by DM4PR11MB6019.namprd11.prod.outlook.com
 ([fe80::9086:5e0b:ad24:762%5]) with mapi id 15.21.0731.009; Fri, 18 Dec 2026
 12:12:37 +0000
From: "Hogander, Jouni" <jouni.hogander@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
CC: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
Subject: Re: [PATCH] drm/i915/dp: Compute VSC SDP late
Thread-Topic: [PATCH] drm/i915/dp: Compute VSC SDP late
Thread-Index: AQHdje+7eVFHpYu4uUaJcrYdKwH9Q7ditkAA
Date: Fri, 18 Dec 2026 12:12:37 +0000
Message-ID: <b1f4cf464ea7e63b49277ded02c8943888e80736.camel@intel.com>
References: <20261217061212.3699388-1-ankit.k.nautiyal@intel.com>
In-Reply-To: <20261217061212.3699388-1-ankit.k.nautiyal@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM4PR11MB6019:EE_|MN7PR11MB993112:EE_
x-ms-office365-filtering-correlation-id: ac070d32-b1d2-4db6-0644-08df5d00348f
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|56012099006|11063799006|38070700021|22082099003|18002099003|261022075727099003|261026121527099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|10067099003;
x-microsoft-antispam-message-info: gXHxCp1P+4vZ4bmihBK8jyW/K2VsjsMMm2XiHhnGEeYQGih4rfhkH4vSRVcSxKyt8SfV0XdFEGKpvh/pRhAwxgKlIrwYjoScRAKo3XC3Gat62/g6hotU5yd3tXU5vP09k8Rgw8S+B+7c3cgMUvQcpwl1mPkXQUS8RCtaqzjHpRgWEWR5d6r3uNDqRqs7uBNunYPcd+nwNbfoNRVBRc2kRRFxBWUvzpXgcVyvIlUg9XJv3pT/NS8QT38v/KCeT3BdfBmx69QteCa8iFFZjEeKuTd8mv4fv7KxC1w2nOoId5YlyKLeyxgpQtssQ0X+wAB/+ZcZTnHW4hPbx7mO1bHCemvtueSH6oiqO0/ifI3P1ygppxFs91838beH30hA0IgnjXuhsY/WiGzFUU8+vBU4OZPU5HVcGykkq9jA33MoHSbLnpv0F+i8ioyteFeWLZgMz1N9Mt7TuwDX0ndatEhLlPUmtDYgxFmi4d4EcbdCjuOh7krAr2RbRCCezdwYnNJUacU0SlpJ2crIay4l3jiEGWhDEMyGcoV5XRgPUPS2cBRdrrLSSXQy1fZKsWop49BgOufy7Ek3T/hi9GNDl824Fsh+p+QpPeuNFiBLOJ72tGAWrlseFqVg8OFfiWQIdRAYSNLQaL2gerLjLRe+4DitIHetD8IfjL4W4ek2/SwXhlIG1J/XQIs4Siq37bZRD/kJ0Q9a8wyBuUY6Wi0+7TDRIsZJW/AoR46vDMlgcCiNsZY=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6019.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(56012099006)(11063799006)(38070700021)(22082099003)(18002099003)(261022075727099003)(261026121527099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?YStOakJNWjM3UWxmV0IrRnJRTk5zTXo2cC9HcllxeWVaUlRhYk5TS0REWUFB?=
 =?utf-8?B?YWhvNzdjcVZrYnJ3eWJZZ0p6bzduL3lIWUJHZ3ZzaHpaUWJoRjhXSlpyQ3dM?=
 =?utf-8?B?UXNMYXQ1eVFlSzdtRklYNFMySStyVC9xSkY3N3F3MVdBY005UXZIZ3dJd0lF?=
 =?utf-8?B?bVl1RkxJcjJZcW9uaUVRaWFyZ2RWemI5amloRjY1RytaRlBkN1JJOUJZK0tv?=
 =?utf-8?B?QzBCbVNzaUtLK0xnb1dFdGNDalkrYjhVc09BMkxwOGx2VnBjRDNzdnhkRW91?=
 =?utf-8?B?dG9VdEVwREw0ZVBpRTdJNHBPZEVIWWlhVk5MWnI0UjFidFM5TzY0ekp3emJw?=
 =?utf-8?B?cHNWa1JxcFpramhTenlXZVBJVEZuL0xTdkppbzVRQkZaVDZBTjlnVmIvbTYr?=
 =?utf-8?B?R2tHYzM3M3F5clVjSW9WMjlHaUV2dUZ0WllDVzVPWXE0V0xyWk9TZGxLU2Nr?=
 =?utf-8?B?SndnbVNVR25XVjlITVFhOVhSQW5ZWi9WWDg3NStCK0lwRWJzK0xMSUFaRXFP?=
 =?utf-8?B?VkVoQ3Fhb2ovL0YwSWZ6YzBBcEEyNGFLUWM2OE5hbFY1YlZaRUZNY2MxaGtw?=
 =?utf-8?B?dHJuWmp2ZEUvbktOSkdaaWpDZ2dacUljeTVzVXV4VW9qVEdyYkdUb0ZieHZH?=
 =?utf-8?B?M1ltTmtWNUxQMWhINEpPUTR2RnNwVWp1ZWVYUUZwOXUwelBvMUYwcDJmYUpD?=
 =?utf-8?B?bVQxRUVCY055RnZQTjdaMGNvbnZTaXdrZnoybnVLVmFuYjJwbG93dFpZOEpJ?=
 =?utf-8?B?b1VuTnBMckxXMnB2cjN1QVVXMk4xMVR2SEZWQkFZSlE3SE5pQUJQRDB1bWpF?=
 =?utf-8?B?WVlUNGpUekl1dm9Ma01WNVRMd2hmQ3B4QWpZSjVQbWJFV0pUeno5SWsvbXlu?=
 =?utf-8?B?emZFTjY3alNITGVNV1M5ajBrVSsxb2pJd0VhT3g2TEk4dXhLSUsxSGNlSFZz?=
 =?utf-8?B?UlRjRFJ1ZnRzNTZvT25kZlQrcStQci9EWHFCVFB3VUhKQnNmd0FwZGZ4RnBl?=
 =?utf-8?B?Q1FKdGJRNnRlaDFSeEJnNjZ2bTU3WFI3anBVbkNYaDMwSEZCeHlCRTBBNHlM?=
 =?utf-8?B?aGk4bVo2WjRQMWx2Tk1HRDRGdjdnOC9nYVVLem0xS2FrWmlKUGhJSjFNN04z?=
 =?utf-8?B?aW1naG9sTTlmUWZybFZadTFKcTd2dEUvb01pVEg3aXo1NHFCSXVVb0JjSmFx?=
 =?utf-8?B?ZWMvaWZZYzJFbnF3RlU1cDhqbnRIRFFlOUtBOXlrM09EQmFPeGlQYkVscEk5?=
 =?utf-8?B?RXRaREMwUnNVN2JsV3Z2Ymh3WG91ZkNzemlsaHJKWnBMNHBScVJYSU5SUGd6?=
 =?utf-8?B?M0pZc0FwbFNGSlRoNWVVMjh3ODhqVmlhNDFuUk8yQnhLNGZtWnBrdTRWdHJo?=
 =?utf-8?B?OWZkbVVKOUx2WERoSTFudGZEUFFnamFtSk5xMGwwTzRqc01ISmVwbzZMaXFa?=
 =?utf-8?B?SHp5ZmUwNlBaY1VvRHVJUWk2d09pVmpZQm9FYnR5ODJncGxXclZmS3dPMllK?=
 =?utf-8?B?ZmN6a1dkc1hpY2M3TllHbDNJTGIwc2VGQm5IUlA0NUFsRy9kMUE4V2twWU92?=
 =?utf-8?B?eFBTMXk4YVFDVTNBVGxQOFR6UDhoMlR1eTNZWFVqOXEzYVFMU2lJVUt3OFJT?=
 =?utf-8?B?dktNR0J2OWF3bHpMbjFjNlhGS3UwZFdnWXd1ZW5nb0lmQmZ5S1NWWmo4bHNH?=
 =?utf-8?B?WGtHMWNzZjU5RnNUK1N5Q0t1Q3FjZ2xuWmNub2s0eDFmY1lOY21uWFh3QVd2?=
 =?utf-8?B?MFBvWGZqS3BJNkhCOG1waVRwWVNsUDk1QlN1a1hmNHlnd0hzenJIaUF2Rmph?=
 =?utf-8?B?dXE4OXZqRGhYQXVJbGFLdHVwL3NiWVp3ajZ4Z3IxNUkyU2x2b09HZE1FVlI5?=
 =?utf-8?B?Rnk1OHFJeHZQNkNjaW94MTdNczVYRUF1MEtjY2poN2JMaUlsNHVQazF0OGJu?=
 =?utf-8?B?SzlIQWQxc1BOVnlIQjczZHVuOXdxaUd6ZFVadVJUSWxla1N1NkJ3QWFpTFVl?=
 =?utf-8?B?SUFFU05nZE00VlliNTRDblVnREJERnRjaTd6d1Q5TEVCMUhQelhLcjN5aW5o?=
 =?utf-8?B?VzJtRUlyUWFHaXZjY1IyK3V0MHZhOGxmelZzSWo1STk2Tjc4bm1YNFg1S1Mx?=
 =?utf-8?B?N2M2M3puZXR4M0pmYTBtaHc1VURuclNKanFLb2RpZHk2cmxSM0NVKzBlWW8y?=
 =?utf-8?B?OG0ydXFpdzA5VnpLd3M1dDNNc1RrQnlFL3pyWnN6aTZjenZrL0tqN1dFRWpu?=
 =?utf-8?B?aVhlSnUrQUlCTU9OWEVjM1c1Ui96cGZhbDVsUXdNb1JPRGV1UnpoUm11bmF5?=
 =?utf-8?B?M1FkZnBLcDkrUU5zd05TQmtVclFuTmNUTmYvZzZtNnBLSUdJemE3NGhVUFZG?=
 =?utf-8?Q?oV7qfFb/i+JtIPaM=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <4ED944B18634F943BA1196239AFD2E73@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: IG3LYNXpactLBUGo8NQbBWQ+x6DOEdrwLCFbJslqHgtQN5/pPjsLGEFQrjJJvKyPy6dhrn92LXw/+mp9+lFzpBLSUX+DSUgkn/DfGTQybJ9au4csU1sYPCKx6V18gRSI5me8yccFaT25EaoYoVr7wIJdZoyPmMRXI/xLl/XNtLhHIu30PtYl8Mdl/b0jrtQXGU1YdLp12uCBtjHnZP/Qg/0eXnGQ/EOFBFS3Dgsd0bxAVhIBZy8U5u+sS5bPeQ5F59JQAHXJS4NJfI/WeagA1vvmH70y034+iKuofq14VXQHR36F0EGArT/hk8HfOROSox67eCKS/0keE8n1G7X9eg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM4PR11MB6019.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: ac070d32-b1d2-4db6-0644-08df5d00348f
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 12:12:37.2804 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: QM6uaJDh/qKHbR3GsYu/nQChQwkNSgIv7IoqGaXZ/e64uasNF17ER8FfPp2kEjpgPrXgayGDxy0yc/TQBumITpabH3rSJMe9fC8wN2KcuyQ=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MN7PR11MB993112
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDExOjQyICswNTMwLCBBbmtpdCBOYXV0aXlhbCB3cm90ZToN
Cj4gVGhlIFZTQyBTRFAgaGFzIGZpZWxkcyB0aGF0IGRlcGVuZCBvbiBQU1IgYW5kIFBhbmVsIFJl
cGxheSBiZWluZw0KPiBlbmFibGVkLiBTaW5jZSB0aGVzZSBjYW4gZ2V0IGRpc2FibGVkIGluDQo+
IGludGVsX3Bzcl9jb21wdXRlX2NvbmZpZ19sYXRlKCksDQo+IGR1ZSB0byBhbiBpbnN1ZmZpY2ll
bnQgZ3VhcmRiYW5kIG9yIHdha2UgbGluZXMsIHRoZSBWU0MgU0RQIGZpZWxkcw0KPiBjYW4NCj4g
YmVjb21lIHN0YWxlLg0KPiANCj4gSW5zdGVhZCBvZiBjb21wdXRpbmcgdGhlIFZTQyBTRFAgaW4g
dGhlIGNvbXB1dGVfY29uZmlnIHBoYXNlLCBjb21wdXRlDQo+IGl0DQo+IGluIHRoZSBjb21wdXRl
X2NvbmZpZ19sYXRlIHBoYXNlLCBhcyB0aGF0IGlzIHRoZSBwb2ludCB3aGVyZSB3ZSBhcmUNCj4g
YWN0dWFsbHkgc3VyZSBhYm91dCBQU1IvUFIgZW5hYmxlbWVudC4NCj4gDQo+IEFsc28sIHdoaWxl
IGNvbXB1dGluZyB0aGUgb3B0aW1pemVkIGd1YXJkYmFuZCwgYWx3YXlzIGFzc3VtZSB0aGF0IHRo
ZQ0KPiBWU0MgU0RQIHdpbGwgYmUgZW5hYmxlZC4gVGhpcyBkb2Vzbid0IGhhdmUgbXVjaCBpbXBh
Y3Qgb24gdGhlDQo+IGd1YXJkYmFuZA0KPiByZXF1aXJlbWVudCwgYXMgdGhlIEdNUCBTRFAsIHdo
aWNoIHdlIGFscmVhZHkgYXNzdW1lIHRvIGJlIGVuYWJsZWQsDQo+IHRha2VzIG1vcmUgbGluZXMg
dGhhbiB0aGUgVlNDIFNEUC4NCg0K4oCcdGFrZXMgYXQgbGVhc3QgYXMgbWFueSBsaW5lcyBhcyBW
U0MgU0RQIi4gKEluDQppbnRlbF9kcF9nZXRfbGluZXNfZm9yX2Ntbl9zZHBfdGwgdGhleSBhcmUg
c2FtZS4pDQoNCg0KQnNwZWM6IDY4OTIxDQoNCkNvbnNpZGVyIHRoZXNlLiBBbnl3YXlzIHlvdXIg
cGF0Y2ggaXMgKHcvd28pOg0KDQpSZXZpZXdlZC1ieTogSm91bmkgSMO2Z2FuZGVyIDxqb3VuaS5o
b2dhbmRlckBpbnRlbC5jb20+DQoNCj4gRml4ZXM6IDBkN2Y0ZTk5MjE3ZiAoImRybS9pOTE1L2Rp
c3BsYXk6IEludHJvZHVjZQ0KPiBkcC9wc3JfY29tcHV0ZV9jb25maWdfbGF0ZSgpIikNCj4gQ2M6
IEpvdW5pIEjDtmdhbmRlciA8am91bmkuaG9nYW5kZXJAaW50ZWwuY29tPg0KPiBTaWduZWQtb2Zm
LWJ5OiBBbmtpdCBOYXV0aXlhbCA8YW5raXQuay5uYXV0aXlhbEBpbnRlbC5jb20+DQo+IC0tLQ0K
PiDCoGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYyB8IDE2ICsrKysrKysr
KysrLS0tLS0NCj4gwqAxIGZpbGUgY2hhbmdlZCwgMTEgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlv
bnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2lu
dGVsX2RwLmMNCj4gYi9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4g
aW5kZXggYmM3ZDg2ZDgzY2M5Li5hYjZkZTcwYTQzOTAgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMv
Z3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZHAuYw0KPiArKysgYi9kcml2ZXJzL2dwdS9kcm0v
aTkxNS9kaXNwbGF5L2ludGVsX2RwLmMNCj4gQEAgLTM4ODQsNyArMzg4NCw2IEBAIGludGVsX2Rw
X2NvbXB1dGVfY29uZmlnKHN0cnVjdA0KPiBpbnRlbF9hdG9taWNfc3RhdGUgKnN0YXRlLA0KPiDC
oAlpbnRlbF9kcF9jb21wdXRlX2FzX3NkcChpbnRlbF9kcCwgcGlwZV9jb25maWcpOw0KPiDCoAlp
bnRlbF9hbHBtX2xvYmZfY29tcHV0ZV9jb25maWcoaW50ZWxfZHAsIHBpcGVfY29uZmlnLA0KPiBj
b25uX3N0YXRlKTsNCj4gwqAJaW50ZWxfZHBfZHJyc19jb21wdXRlX2NvbmZpZyhjb25uZWN0b3Is
IHBpcGVfY29uZmlnLA0KPiBsaW5rX2JwcF94MTYpOw0KPiAtCWludGVsX2RwX2NvbXB1dGVfdnNj
X3NkcChpbnRlbF9kcCwgcGlwZV9jb25maWcsIGNvbm5fc3RhdGUpOw0KPiDCoAlpbnRlbF9kcF9j
b21wdXRlX2hkcl9tZXRhZGF0YV9pbmZvZnJhbWVfc2RwKGludGVsX2RwLA0KPiBwaXBlX2NvbmZp
ZywgY29ubl9zdGF0ZSk7DQo+IMKgDQo+IMKgCXJldHVybiBpbnRlbF9kcF90dW5uZWxfYXRvbWlj
X2NvbXB1dGVfc3RyZWFtX2J3KHN0YXRlLA0KPiBpbnRlbF9kcCwgY29ubmVjdG9yLA0KPiBAQCAt
NzYzMywxMSArNzYzMiwxNyBAQCB2b2lkIGludGVsX2RwX21zdF9yZXN1bWUoc3RydWN0IGludGVs
X2Rpc3BsYXkNCj4gKmRpc3BsYXkpDQo+IMKgfQ0KPiDCoA0KPiDCoHN0YXRpYw0KPiAtaW50IGlu
dGVsX2RwX3NkcF9jb21wdXRlX2NvbmZpZ19sYXRlKHN0cnVjdCBpbnRlbF9jcnRjX3N0YXRlDQo+
ICpjcnRjX3N0YXRlKQ0KPiAraW50IGludGVsX2RwX3NkcF9jb21wdXRlX2NvbmZpZ19sYXRlKHN0
cnVjdCBpbnRlbF9kcCAqaW50ZWxfZHAsDQo+ICsJCQkJwqDCoMKgwqAgc3RydWN0IGludGVsX2Ny
dGNfc3RhdGUNCj4gKmNydGNfc3RhdGUsDQo+ICsJCQkJwqDCoMKgwqAgc3RydWN0IGRybV9jb25u
ZWN0b3Jfc3RhdGUNCj4gKmNvbm5fc3RhdGUpDQo+IMKgew0KPiDCoAlzdHJ1Y3QgaW50ZWxfZGlz
cGxheSAqZGlzcGxheSA9DQo+IHRvX2ludGVsX2Rpc3BsYXkoY3J0Y19zdGF0ZSk7DQo+IMKgCWlu
dCBndWFyZGJhbmQgPSBpbnRlbF9jcnRjX3ZibGFua19sZW5ndGgoY3J0Y19zdGF0ZSk7DQo+IC0J
aW50IG1pbl9zZHBfZ3VhcmRiYW5kID0NCj4gaW50ZWxfZHBfc2RwX21pbl9ndWFyZGJhbmQoY3J0
Y19zdGF0ZSwgZmFsc2UpOw0KPiArCWludCBtaW5fc2RwX2d1YXJkYmFuZDsNCj4gKw0KPiArCWlu
dGVsX2RwX2NvbXB1dGVfdnNjX3NkcChpbnRlbF9kcCwgY3J0Y19zdGF0ZSwgY29ubl9zdGF0ZSk7
DQo+ICsNCj4gKwltaW5fc2RwX2d1YXJkYmFuZCA9IGludGVsX2RwX3NkcF9taW5fZ3VhcmRiYW5k
KGNydGNfc3RhdGUsDQo+IGZhbHNlKTsNCj4gwqANCj4gwqAJaWYgKGd1YXJkYmFuZCA8IG1pbl9z
ZHBfZ3VhcmRiYW5kKSB7DQo+IMKgCQlkcm1fZGJnX2ttcyhkaXNwbGF5LT5kcm0sICJndWFyZGJh
bmQgJWQgPCBtaW4gc2RwDQo+IGd1YXJkYmFuZCAlZFxuIiwNCj4gQEAgLTc2NTksNyArNzY2NCw3
IEBAIGludCBpbnRlbF9kcF9jb21wdXRlX2NvbmZpZ19sYXRlKHN0cnVjdA0KPiBpbnRlbF9lbmNv
ZGVyICplbmNvZGVyLA0KPiDCoA0KPiDCoAlpbnRlbF9wc3JfY29tcHV0ZV9jb25maWdfbGF0ZShp
bnRlbF9kcCwgY3J0Y19zdGF0ZSk7DQo+IMKgDQo+IC0JcmV0ID0gaW50ZWxfZHBfc2RwX2NvbXB1
dGVfY29uZmlnX2xhdGUoY3J0Y19zdGF0ZSk7DQo+ICsJcmV0ID0gaW50ZWxfZHBfc2RwX2NvbXB1
dGVfY29uZmlnX2xhdGUoaW50ZWxfZHAsIGNydGNfc3RhdGUsDQo+IGNvbm5fc3RhdGUpOw0KPiDC
oAlpZiAocmV0KQ0KPiDCoAkJcmV0dXJuIHJldDsNCj4gwqANCj4gQEAgLTc3NTksNyArNzc2NCw4
IEBAIGludCBpbnRlbF9kcF9zZHBfbWluX2d1YXJkYmFuZChjb25zdCBzdHJ1Y3QNCj4gaW50ZWxf
Y3J0Y19zdGF0ZSAqY3J0Y19zdGF0ZSwNCj4gwqAJCXNkcF9ndWFyZGJhbmQgPSBtYXgoc2RwX2d1
YXJkYmFuZCwNCj4gwqAJCQkJwqDCoMKgDQo+IGludGVsX2RwX2dldF9saW5lc19mb3Jfc2RwKGNy
dGNfc3RhdGUsIERQX1NEUF9BREFQVElWRV9TWU5DKSk7DQo+IMKgDQo+IC0JaWYgKGNydGNfc3Rh
dGUtPmluZm9mcmFtZXMuZW5hYmxlICYNCj4gKwlpZiAoYXNzdW1lX2FsbF9lbmFibGVkIHx8DQo+
ICsJwqDCoMKgIGNydGNfc3RhdGUtPmluZm9mcmFtZXMuZW5hYmxlICYNCj4gwqAJwqDCoMKgIGlu
dGVsX2hkbWlfaW5mb2ZyYW1lX2VuYWJsZShEUF9TRFBfVlNDKSkNCj4gwqAJCXNkcF9ndWFyZGJh
bmQgPSBtYXgoc2RwX2d1YXJkYmFuZCwNCj4gwqAJCQkJwqDCoMKgDQo+IGludGVsX2RwX2dldF9s
aW5lc19mb3Jfc2RwKGNydGNfc3RhdGUsIERQX1NEUF9WU0MpKTsNCg==
