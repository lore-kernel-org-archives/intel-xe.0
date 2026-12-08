Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8EA9E606A32D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:08:18 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N38LZ7mb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 52FC410E059;
	Tue,  8 Dec 2026 12:08:13 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5853010E6CF;
 Tue,  8 Dec 2026 12:08:07 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731688; x=1828267688;
 h=from:to:subject:date:message-id:references:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=aBiJeZ4/DBBEh/Y1lj/aKbPNGhoJMeAVmAsWOY1EUQ8=;
 b=N38LZ7mbDT+gP7lC3VvbQ3SPEFyyyJXQPVUTClLuMx20CnaAYhhV/1Y2
 UVbR4swEJZq6v9DRyBK5cRbNZWuc5Sa7XQD/sT19GqLbSKecqMFrWZVBs
 FlTbiGs535Wz+RDnB2F4N2HU5WrvOAZJQs/7WawkBJ697fuGU2s0xSB5u
 vWIIwi4tyQzCMFhfHulG/iAvzh1QAwoyTN/QwXaMF50K/LqZJPmzd7Yxl
 JiAYjBhNAck2exVHNlVJkgdfmbsgjNQDK61Wfcfp7KOgJuTT1U2zWop4W
 2uLO6CbCtxXyH0oCoI+3f2Q+aGfnzuWTNoC6ifdQUFQcuqOtPetdhUN0h A==;
X-CSE-ConnectionGUID: Smkn+StVRY2kpFhqKLQkLA==
X-CSE-MsgGUID: 4TKcMZtxT1WgraXP2GraWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5596707"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5596707"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:08:08 -0800
X-CSE-ConnectionGUID: rcBBvu+vQ0uyTgAiUVyqYw==
X-CSE-MsgGUID: HTwLKyznTPCVB9IZc2ZWWg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14905914"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:08:07 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:08:06 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:08:06 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.44) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:08:06 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Dt7WZSCIvACTmzgbT7A+k9auIms1lX1rJLOiUiMWw3KJltQBn8mgAQtPrFi4bTt9ItALl9Vq9sP4mV3Gqj55PK0dnBKBEbIGTdlS6ln2VoCRA8RtLGcYUN909kMkDuhzattneMvqK8Uy/Tcp5ZtZjNTUSjoQz9kKEEVs5r7619jsGDMmQ9FjFyDjdEmllnfbMU82zJ7nmjRrHy5UyuKqeYsX/gP+Iy5YXkbXaEIf98RdIV0OJDHy0RGEXrMXHMcRbbmOFRqqzK1DF8BRXkx5BBAfl1SnOkE9euxYZjF8tNegVtHJuohxa0SpNPxjQOoXIm0tOr5cdRh6xUsVSLyrqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aBiJeZ4/DBBEh/Y1lj/aKbPNGhoJMeAVmAsWOY1EUQ8=;
 b=gjYdmutQeLgxR6Dz/vupHaOnQY1j1kL4wTEgebKQeYwNl6Jag9QnasRp33fdPDXWeaoUupTospASBPG6kZ0agchZ1NUFOd0MAGagws7wF+HXEuWITu5FXjdiiDOGb25JxaSXQFQsjudDym/IFC/Yi7bc9qNePFmYlHCsLs968XP124PkLIT1K+MpHXY/F9WsMn+tJI/Ecs/MH8FLTBeYpuHrpsv4qIEcpiikZcokoyFJxN6Qx3gE5cpKiNa0F2S7H3Fdjws7fu5jwdqtGZijcazoqwTHY2C8ZyGI2lLypWb6HqQR75jfdBxE4/JfskVOn1/Nel23DtupRrSBARoaHw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by IA1PR11MB7175.namprd11.prod.outlook.com (2603:10b6:208:419::5)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:08:03 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:08:03 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Deak, Imre" <imre.deak@intel.com>, "intel-gfx@lists.freedesktop.org"
 <intel-gfx@lists.freedesktop.org>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
Subject: RE: [PATCH v2 02/13] drm/i915/hotplug: Set detector enable bits
 without a clear mask
Thread-Topic: [PATCH v2 02/13] drm/i915/hotplug: Set detector enable bits
 without a clear mask
Thread-Index: AQHdhoC4XVPuvjLEV0KBafUuJMLB/7dTDHCA
Date: Tue, 8 Dec 2026 12:08:02 +0000
Message-ID: <MW4PR11MB657089E33BA9D661CADF24F7EF562@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261207192418.1584765-1-imre.deak@intel.com>
 <20261207192418.1584765-3-imre.deak@intel.com>
In-Reply-To: <20261207192418.1584765-3-imre.deak@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|IA1PR11MB7175:EE_
x-ms-office365-filtering-correlation-id: 7435f754-8601-4a51-c94b-08df5523e8e9
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|38070700021|10067099003|261102123227099003|56012099006|261022075727099003|261009223027099003|261021121427099003|261021123027099003|11063799006|4143699003;
x-microsoft-antispam-message-info: 1wrCR+Lkf0C5M0WQj4kcN5JzOuJJxWwAy4FRXFZa5YwG+rW85gekIsOruvAxGLqvkhfB4GQMK3V23w1v/1N/n//z9u0iqigfvMvp6Iq8yzl6utOZHawI7SOYeBNJH+VgGx4JObgAM5Byrg7HMOgT3xguv5Wfj4Lnx3mrb/smhsPE+1NBp85bH6+dynUQ0hkc8RqxsFANpasf1zGqUU9VMT6Khcfn0BBQOPX3HdW4cBXhDgBSy2XJmPi5y3Uwj5mbyyIyvk4R5pXgIT9q0PLbGOB7bRkH8fEw3fBVOvD94BuVU6IRYVxtZoFgQij0N2bQSSxwnwnmT6dVCYEJOdKIPFh24Yo8EuIK6GLF7j6mi4whBJXNPXhfoik3CnbqXXPrJH8aIC+Op2zBJBQlJ/bY6Ei3Tc32au8BOqYGNT94DziNoc5500/K+0MtmRv2tfiLaiT7aqjp6mH03KarrUTzYcVcxKrNLnwuBop7gZsCPghV1bOWygggg8QuGbIcRyBRtLyI0ztmzyI740A9gyuy+xC4gvFyqPvAeOT38p9E9kFBJUVUx30CrffEOrngsnqIs2hmI1NqchEqao7VIQKZFngP/HLkXChvQIa5JIC34qkggYtulhhrAgJ/9FqzLUbxJO5Wj7s40mvBFXV221sAw1SP7/nMYOdkqeifAgAVmIr/k8zfA2OVwl9cHBZNOTx+Fme4ec0zonzXMd+MhLxljFi3//Rxgd0sMr6/7xUWXSg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(261102123227099003)(56012099006)(261022075727099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?MU5VdGV6SjA1QWh0YnduNkZQSWNmVytUMG83aXltcW9JRlFZZ09jTTZxMVhL?=
 =?utf-8?B?S0tYUTNYZW9IaW9SaGIzdnJmdjBOS25MdERhK2hvNmhFVmhWTWJMN0JOK1JL?=
 =?utf-8?B?QUJQK2wxRHQ3S2FtTnZxQkoramZ0ZlpJdkluVEVwQlc2ZXo2dkp3dWVNVFVJ?=
 =?utf-8?B?dnhyY0FRWmg0aEl4eHhuVUlFSnppUjF4ajVyR2JrYUhSTGl5S3V3SExYWjhZ?=
 =?utf-8?B?enlmYnhXRXplTUJEeXkyYVFlZzlYdlV1U3dVOGNEV2JuejQ1TnBlUGZZZ0pX?=
 =?utf-8?B?VmlWQkVCNGgweG9WQ3BTQ1E3RFZJeVVNSjdqUk11N0ovTjE5UW9YWW9VNGx4?=
 =?utf-8?B?L0lmMHV5c1MxTzFNdnpWMVlvdHFHTnVVK29rd2lGcTZHRkZBOEthT3p4Q2lR?=
 =?utf-8?B?aHNrWDFmTTJoWUJIaFVuc3doWEdwRGNnbUh6SlZpb1daZ0taTHVHQi9VN1F1?=
 =?utf-8?B?MjFrQVlTZDdXZXl2SHB3dFRXTVFQMEhFMU9CTzM2VnlmVDhLMitwMU1McFBH?=
 =?utf-8?B?VGI3bzVnZVJ0elJtSXM0bDlIK0RyUnRidTNacU02TTJ0QjVGQk9HQi9Ka0NS?=
 =?utf-8?B?VEVGU1JnM094ZE9FNWs1ZEFPWWNtb3RVZDU1YWhEUUZrQzZvbDJlT3FSZlpD?=
 =?utf-8?B?dkRzN2NpMm5oNVM2VElwcVpTald2MSsva3prQ1JCUXJCdnlFekpDRWFNY05P?=
 =?utf-8?B?ZzByQnIvMzk0bHk5OEtSV29ka2lrRDNpeGlZY2x1TldXWHlRZytLY2FFMjdX?=
 =?utf-8?B?NGpBYnhvcEtWbmZXY3lieVNhMlNyQWxyR2pHVWlib3Q4ZEVJa0RFamVSbCtj?=
 =?utf-8?B?YjF1d1F6WWN4WUszS2FYWHk5c1M2VVphc09lN25yNTNGNVQ0aGgrVU5pVlU2?=
 =?utf-8?B?UUdVTFJhWDBCNWhTV3kxZmdkcmk2Rk9ZSlRDQm9pQzc4M1lsOXpWeUF1ZTdF?=
 =?utf-8?B?NTUrT3NCVFJLQmVBRHlHWDhVMzdJejZjekNWdWxUWGF2WlB5NEp1YXdvM0xZ?=
 =?utf-8?B?TGMvMDZjcWQzbU50MTlsdGVLSHBIa1FpRDhldHdkdWlRZnl2SUxxWFQyN0Ev?=
 =?utf-8?B?cTFsSTA4Z0xUUlUzS1ZpaXpyNkxYMzJRYUFHbVdCT21pV0NPTFJoZU1jaUZm?=
 =?utf-8?B?UmtsZi9PK2NJdzRQN2pDQWJMd0c0Q0YwTjRtZlBHdXVYdEdXZHlscjJtUTg0?=
 =?utf-8?B?U1VrYVBlVmhhc2xOR1RHZ3dPZVpwV1E5Z0c0aTVxRlk5bEJPY0FrN3pWejhY?=
 =?utf-8?B?alFadnZRTjBxclVGWFEwNEJyNzArc1JpYWI5U3hBU3dxdjFtblp3YWRxaEpY?=
 =?utf-8?B?YkZCNEJSZExPR1pTUzd3SEl0aHdLUHdnd3JETVBTK1IvaVkrMEozRUkyQjJa?=
 =?utf-8?B?MVhrNHpQcVYzejR0Ry9ZWDd6WWo2dmYxaWQwaTVhK3pMajQrd24ybGZaYXFG?=
 =?utf-8?B?aTVIUE5zQlQ2UC9Rci90TnpBbEtLYTViYTkxNENINjg1cnd0OHp1VERPTGRX?=
 =?utf-8?B?NUh2RjJPdlFpM3BYUyt2TXhxQ0doR3pYWldDbUVZQjZMVk9BOTloZHZKZ1Vx?=
 =?utf-8?B?S29IbzdkVkNLRm9ZQnVRcWdmSUR4VVJ5Z3VpR2ZmM1Zqa0dGZXE3bnVjaVNk?=
 =?utf-8?B?RVZROWxrOFlMN3NIcUgzR0JycnBYckpiVWVZYWtJM0pYbDV6eHJuSjEvWVVH?=
 =?utf-8?B?bjN6dEE5S1NHWGlaYUh2OUhNRDZpY0JselZDc0JCYkhGNXIzY0hZYnU3TGVQ?=
 =?utf-8?B?NTFTSDk3cTI5dmlGK0FxYmtDU0k4TEdOVzZ1L3Y5ZkxzbGtLS2VMa210Smcz?=
 =?utf-8?B?ZE4wdnQ2dktKcisxaHJxOFpmWTdaZnJhRTVWOXlQVVdzcVZtWFI0d2ZTTHho?=
 =?utf-8?B?Y01INlo3MFY3SEtuODRDMlNCbVpCRmpzVEtWeXV3VkJ0LzV6d0dNME85RGVy?=
 =?utf-8?B?U3ZxWUZKYXNETDBNRm5XcEZOVkI2ci9qcHgvV2prME5FUnBmVEhTNU9PejZP?=
 =?utf-8?B?dWRTaDIxcmRQeXhuWUhzMWhIWTFaZENlcU1tVHNqeFJJUlZ6Nlo2MjNUN3dW?=
 =?utf-8?B?Ukp2amYrNG13TFpVNUFhUEM1dmNTQmRybDFUMnN2ZFJrVzBlZXd0c1NLVkdp?=
 =?utf-8?B?NHYvZG9Hem5YaUJCb3krYXJZY2ZsOWRCNCtwbTVqV3dld1phUUYxMHRabU90?=
 =?utf-8?B?aGZjdGxJQWpEMGtDWlV4aU15aU4vSUp0MGEwRlNzN3VZRVFlMTVrTlNxUjl1?=
 =?utf-8?B?YnI4dHo5blI3WjNJU1E2NDBwcTcwYWNydUNwTU9maXB4cjJ6M2pEQ1M4YXFO?=
 =?utf-8?B?QnhJWnJJNS9jSW9TbzZDT1lnMTVNNVhZL0FtWXcvL0FzdkpDbkU5QT09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: Pe9qWeSWyMS1dYdHU9wXid9/R4GD4OG15Sa8WHlVC0BerwRRy1G+nBF0cTRfAN5/XNxHgCMB2x8+qLmG/HUkRZxOgz8NSMcFuZ2VUrBFJMD5RbSzrwR9Qj2R1FT0p9VrlTx5u5Xg5lpH7fSFTLOhzjI1jeKYPA0C8d7MOF8Jnt6Aj5XWgeBS3CotfYiXhNGzT2+2PVHAua36hNp1hA+UukCQfM2oNrosWUZPudAZfMM1H3FXqaszIZIi6OKmCKogpo2NHYihGkioM/UVaNWuQzD9iyMYonNBbgaXOC29p+OEjLY6HKyT7p8M2DZKO244DfSiOjDWRIUQq62V1qDMrQ==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 7435f754-8601-4a51-c94b-08df5523e8e9
X-MS-Exchange-CrossTenant-originalarrivaltime: 08 Dec 2026 12:08:02.9684 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: lnm8aJxThCAsESyZn8VbKHgFafxc2qWf3cvlkHYprRMl2T7fLnKrNruYffbDO+V9rrb1GGojAGroyRi/FlrMgw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7175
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
X-Spam-Status: No, score=-16.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBJbnRlbC14ZSA8aW50ZWwteGUt
Ym91bmNlc0BsaXN0cy5mcmVlZGVza3RvcC5vcmc+IE9uIEJlaGFsZiBPZiBJbXJlIERlYWsNCj4g
U2VudDogTW9uZGF5LCA3IERlY2VtYmVyIDIwMjYgMjEuMjQNCj4gVG86IGludGVsLWdmeEBsaXN0
cy5mcmVlZGVza3RvcC5vcmc7IGludGVsLXhlQGxpc3RzLmZyZWVkZXNrdG9wLm9yZw0KPiBTdWJq
ZWN0OiBbUEFUQ0ggdjIgMDIvMTNdIGRybS9pOTE1L2hvdHBsdWc6IFNldCBkZXRlY3RvciBlbmFi
bGUgYml0cyB3aXRob3V0IGEgY2xlYXIgbWFzaw0KPiANCj4gVGhlIE1UUCBEREkgYW5kIFRDIEhQ
RCBkZXRlY3Rpb24gZW5hYmxlIGZpZWxkcyBhcmUgc2luZ2xlIGJpdHMsIHNvIHNldA0KPiB0aGVt
IHdpdGhvdXQgY2xlYXJpbmcgdGhlbSBmaXJzdC4gVGhpcyBzaW1wbGlmaWVzIGEgZm9sbG93LXVw
IGNoYW5nZQ0KPiB0aGF0IHJlbWFwcyBhbiBlbmNvZGVyJ3MgbG9naWNhbCBIUEQgcGluIHRvIGEg
aGFyZHdhcmUgcGluLg0KPiANCg0KUmV2aWV3ZWQtYnk6IE1pa2EgS2Fob2xhIDxtaWthLmthaG9s
YUBpbnRlbC5jb20+DQoNCj4gU2lnbmVkLW9mZi1ieTogSW1yZSBEZWFrIDxpbXJlLmRlYWtAaW50
ZWwuY29tPg0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfaG90
cGx1Z19pcnEuYyB8IDEyICsrKysrKy0tLS0tLQ0KPiAgMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0
aW9ucygrKSwgNiBkZWxldGlvbnMoLSkNCj4gDQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2hvdHBsdWdfaXJxLmMgYi9kcml2ZXJzL2dwdS9kcm0vaTkx
NS9kaXNwbGF5L2ludGVsX2hvdHBsdWdfaXJxLmMNCj4gaW5kZXggY2UwYzhmNTYxMDZhOS4uODFh
YWYzOGYxYjEzMCAxMDA2NDQNCj4gLS0tIGEvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9p
bnRlbF9ob3RwbHVnX2lycS5jDQo+ICsrKyBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkv
aW50ZWxfaG90cGx1Z19pcnEuYw0KPiBAQCAtMTAwNywxMCArMTAwNywxMCBAQCBzdGF0aWMgdm9p
ZCBtdHBfZGRpX2hwZF9kZXRlY3Rpb25fc2V0dXAoc3RydWN0IGludGVsX2Rpc3BsYXkgKmRpc3Bs
YXkpDQo+ICBzdGF0aWMgdm9pZCBtdHBfZGRpX2hwZF9lbmFibGVfZGV0ZWN0aW9uKHN0cnVjdCBp
bnRlbF9lbmNvZGVyICplbmNvZGVyKQ0KPiAgew0KPiAgCXN0cnVjdCBpbnRlbF9kaXNwbGF5ICpk
aXNwbGF5ID0gdG9faW50ZWxfZGlzcGxheShlbmNvZGVyKTsNCj4gKwl1MzIgZW5hYmxlcyA9IG10
cF9kZGlfaG90cGx1Z19lbmFibGVzKGVuY29kZXIpOw0KPiANCj4gLQlpbnRlbF9kZV9ybXcoZGlz
cGxheSwgU0hPVFBMVUdfQ1RMX0RESSwNCj4gLQkJICAgICBtdHBfZGRpX2hvdHBsdWdfbWFzayhl
bmNvZGVyLT5ocGRfcGluKSwNCj4gLQkJICAgICBtdHBfZGRpX2hvdHBsdWdfZW5hYmxlcyhlbmNv
ZGVyKSk7DQo+ICsJLyogT25seSBzZXQgdGhlIGVuYWJsZSBiaXQ7IG5vIGNsZWFyIG1hc2sgaXMg
bmVlZGVkLiAqLw0KPiArCWludGVsX2RlX3JtdyhkaXNwbGF5LCBTSE9UUExVR19DVExfRERJLCAw
LCBlbmFibGVzKTsNCj4gIH0NCj4gDQo+ICBzdGF0aWMgdm9pZCBtdHBfdGNfaHBkX2RldGVjdGlv
bl9zZXR1cChzdHJ1Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSkNCj4gQEAgLTEwMjMsMTAgKzEw
MjMsMTAgQEAgc3RhdGljIHZvaWQgbXRwX3RjX2hwZF9kZXRlY3Rpb25fc2V0dXAoc3RydWN0IGlu
dGVsX2Rpc3BsYXkgKmRpc3BsYXkpDQo+ICBzdGF0aWMgdm9pZCBtdHBfdGNfaHBkX2VuYWJsZV9k
ZXRlY3Rpb24oc3RydWN0IGludGVsX2VuY29kZXIgKmVuY29kZXIpDQo+ICB7DQo+ICAJc3RydWN0
IGludGVsX2Rpc3BsYXkgKmRpc3BsYXkgPSB0b19pbnRlbF9kaXNwbGF5KGVuY29kZXIpOw0KPiAr
CXUzMiBlbmFibGVzID0gbXRwX3RjX2hvdHBsdWdfZW5hYmxlcyhlbmNvZGVyKTsNCj4gDQo+IC0J
aW50ZWxfZGVfcm13KGRpc3BsYXksIFNIT1RQTFVHX0NUTF9UQywNCj4gLQkJICAgICBtdHBfdGNf
aG90cGx1Z19tYXNrKGVuY29kZXItPmhwZF9waW4pLA0KPiAtCQkgICAgIG10cF90Y19ob3RwbHVn
X2VuYWJsZXMoZW5jb2RlcikpOw0KPiArCS8qIE9ubHkgc2V0IHRoZSBlbmFibGUgYml0OyBubyBj
bGVhciBtYXNrIGlzIG5lZWRlZC4gKi8NCj4gKwlpbnRlbF9kZV9ybXcoZGlzcGxheSwgU0hPVFBM
VUdfQ1RMX1RDLCAwLCBlbmFibGVzKTsNCj4gIH0NCj4gDQo+ICBzdGF0aWMgdm9pZCBtdHBfaHBk
X2ludmVydChzdHJ1Y3QgaW50ZWxfZGlzcGxheSAqZGlzcGxheSkNCj4gLS0NCj4gMi40OS4xDQoN
Cg==
