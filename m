Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4197606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 08:23:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Mh9QG4pk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 67DF910EA12;
	Tue, 22 Dec 2026 08:23:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 748B710E990;
 Tue, 22 Dec 2026 08:23:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797927818; x=1829463818;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Mms12uP+9mKY2rUc8LFi1Tirnj+dy6XfuLmkfg+PUcs=;
 b=Mh9QG4pkNJseUIopFytinLAGfVP2gTfBmPVP01sIp2gb7lV9bjirAjrB
 DoOeJ9G1voEnBoXi5M7A+ItmxIOUUB1aBjnVVKyZbxpWKToPzyreIWVHx
 5PZyB59Z+q4o8jxITbMDwa0tmXqXN5tL0GviNaENA2JLycdkoIcpTv/sj
 as+npu4Thh9n20ZYTA4fXZoom/CpUe6ng8mfJm/FHhYmrnjSWlWcQ0/Xq
 t/JhcxU1jWa3vCYDhmNTLNNR/aA37YlJowX4bQJJoes+u5NixFLZjauV6
 TpP6NkKeIYewMAjbzEWFrcwEXVAevicd1b7iSdQ/vM0wHCASyUzuRnJ96 g==;
X-CSE-ConnectionGUID: 4DqwWPVJR6qjWQi0s3JzVA==
X-CSE-MsgGUID: /ivcxMhcRQm4Q4Drb9/BVw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="226860"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="226860"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:23:38 -0800
X-CSE-ConnectionGUID: pr8tRtOsQraHslrEtgArxQ==
X-CSE-MsgGUID: 35jb2akwSSaiXkWivDF1XQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="15819154"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:23:38 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:23:37 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 00:23:37 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.45) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:23:36 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BRHdYEZ5QiQlBjc5W4oFBTIgyW+P7cZ/Uq9izKQsbFK8ETC1kzGyNtQQeMzK494JvIIGurmaVPjEc9M6GfH0YQpIGXWk7ELm+I22PJG4XJwXXETxYnRKSCc+tJWrIpajbkvApSPziHJwNpza3hJv94StWjxmSiUpzws3zt2dau0iGDGGiy1Dyv87W/iUE2iaU10w5cTXYJNGJaK/OAgsvFJrBnxstNYqgRidJMidGSoYsMLCbmIAXicHKHbzAuZFTRjz0Rje48XjJYEmzEPoM2ueGg2dvZPph/q4ZmOV1z4Tlo0pO7GPHsXeVRqhjQIPOxuNponekggEFpYe8d0LDg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Mms12uP+9mKY2rUc8LFi1Tirnj+dy6XfuLmkfg+PUcs=;
 b=Vx0ntuV4kzTuAGnQL2JQp3jndA1sIgguWeIsr4vOiRO/FlHGxJKAr45p7vEuKuOtRxG9swGDMPreUtrcniiXYId36Lz+DBnHamFQcQ2NauxFHTzPvjxjXZeZsQoC1Z2iwiuwC5+Uobivp1uUV0/Obi8ZJ9M6cAKsr6NKsz+2tq7wN9Yl05RI3kEoaCMRsYrtpt8iZ79r47ZHSLgecQz3ZATENvjwUIwhg/Sxo/MlER99qBEucyuYK5YAtieZDEYf0PQp2S5a245bn1rxDY5wMBeM63DNn8PYnGQeYqpHeRQNnjpDs2nru5lk8ACTlGYmp57QUcnYNgrfqgFfYP3tmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by DS7PR11MB7806.namprd11.prod.outlook.com (2603:10b6:8:db::15) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:23:28 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%4]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 08:23:28 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: "Hogander, Jouni" <jouni.hogander@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
CC: "ville.syrjala@linux.intel.com" <ville.syrjala@linux.intel.com>
Subject: RE: [PATCH v6 4/5] drm/i915/display: Leave the PSR frame change to
 the joiner primary
Thread-Topic: [PATCH v6 4/5] drm/i915/display: Leave the PSR frame change to
 the joiner primary
Thread-Index: AQHdkTj27GjHqR5p0keSlZZhjBr6zrdnfAiAgAE8ffA=
Date: Tue, 22 Dec 2026 08:23:28 +0000
Message-ID: <MW4PR11MB65702FB293404D9F6E4C7475EF58A@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261221104915.289330-1-mika.kahola@intel.com>
 <20261221104915.289330-5-mika.kahola@intel.com>
 <791ab3d91ecfde69a30766f0d0e617f0dd66e39a.camel@intel.com>
In-Reply-To: <791ab3d91ecfde69a30766f0d0e617f0dd66e39a.camel@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|DS7PR11MB7806:EE_
x-ms-office365-filtering-correlation-id: b8250df9-74ec-4702-0321-08df6004db21
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|10067099003|18002099003|22082099003|261022105027099003|261026140227099003|261009223027099003|261026121527099003|261021121427099003|5023799004|4143699003|11063799006|56012099006|261028144727099003|38070700021|261102123227099003;
x-microsoft-antispam-message-info: V97cF/GhUzG98uZyb/lcHlPG2O1rC9gYvH3jyKD1s/RGWgSoYYuZ1ySb/iWFJH2MQhb9dpd0Ht8B5Wm0KW7hkP1rYiwsDl3LaUY0wYkMF+ERQNfoT5yrY8jlMYiyczn1HaL/fE2yOdhnbw66crnlVaviO+pYXt+xiy3ubaomi9+oPUYeFNu76e5UMBlVk8axQEGuhLltpVweKOSPR3KCkiv9QlylBxC5hGUQrnkPTJxrzYU0J0uindPo2iragKa4xhBgGz3LJAqOxelDuUuRB9hyWjodokTctgvE8A6oacFS6V/LbXZ7ff30uJHczAyvl2fEaSZEl6tIxa2kik+0PF1QemfTZ4jsRdmTmhMJYQghk92OXmxSJzsBkLtBSl3IqyAZmWPEpCJkAMPiEpK2ZZQpFiS415riA8AcaYS3HYJnqaJ+k1yOEM3nLxlhDVPPO8TZDTA4k5/qv75bV+2HTc17hWtfB6TUNgViIeMh+rBifIq9he4HaxmLUNJRoxEaMUxs29uRU6aqqm6EHzV8ZZSU5uEYuaWk7MX/+WyN5uDOD74wFNLfnmTZ/aq8uJOqdOIenNE9gERcFZlwuci8lgiPV8qOpN1WX9uwD85r4tonZJhgWBAHjIxTqv4lzCZLj3L2fwBSp+Yr4fXsWmoa+I/c4ORc4Gc/1ruwWkMtorOZWa5LauHZqRSZi8bpaO6lFdYtt6v1IzEpEJFXxO7wu0CiVwySDmzqcAKYKfPRZfc=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(10067099003)(18002099003)(22082099003)(261022105027099003)(261026140227099003)(261009223027099003)(261026121527099003)(261021121427099003)(5023799004)(4143699003)(11063799006)(56012099006)(261028144727099003)(38070700021)(261102123227099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?QVBZV29ER1NCdUVGMURQQjBCbWpRYWJPUDVpQ3BnUExnOEc5bGtOOUsyZGJH?=
 =?utf-8?B?SnFOU29WdlpVQ1F5cXBMZ0xMSURRM3RiM01LcVdacWQ5enMyYjJzdFRIWEI4?=
 =?utf-8?B?M0FEbEYwZUtuMkxDci9NaDJub0U0Y1lqY3hqS3NaU2NXV28ySWJKT01WMURL?=
 =?utf-8?B?QmEwSnZlZU5SV1B5T2plTmFzeVlIZVg4ZE8wMnFKdUZEUlh1MU9tUExjclRR?=
 =?utf-8?B?c0Q1eVQ0S0VPUjRxVnI3VXVnMGlKNzZQSjZ2N21ONTFuYlYrK1FmNWMyZFpm?=
 =?utf-8?B?ajIyZUFDQ255VGt3Tm5NaHJaN2pTZmpDL0ZNTlZCWXVSMnNYOXZxU0V5SCta?=
 =?utf-8?B?NWdtdEdjNTFUaDB0bTgxRXZRNzJlUFE3cXV1MUl0ejFkUHF1aE1Mc3J1c3Ra?=
 =?utf-8?B?ck00eXk1T2JEZXNPai9FMCtKby83OXNtU0lOeFY1cDBxZWNmdXVscEVzbHdq?=
 =?utf-8?B?U1BIRkdBQjhXakNQRzh4ckNnUW1NV3h4TFFucEpFV1VQNGZwVzBhWGsyVHpP?=
 =?utf-8?B?c3RVS0RZZnJiWnNydFY0QnRaalhBdW9Cd29nb2t3azEvWDl3NjJJWG1mcXVU?=
 =?utf-8?B?d2I4NG02NnlPdVlpbzJYMk5pTnkzckVHamxSeGJjTzI4RGZKaEdVOWVqQnpJ?=
 =?utf-8?B?cGNmOXZ0am9hc2xjbnhaWEJRcVh1QVY2eDVJSG1YOC84aXhuUWVmUWZTdjdl?=
 =?utf-8?B?S0ZxaVJ1bHBRVkpadG5qZUVmczk5OTZ3YlhGZWs2UWVySDkrV0tYTHVjMmll?=
 =?utf-8?B?MGd6VVJiZ1JkQnFwRmJhaGgrRTRwYWRQZkh0WE5nZk9JaytDRkcwcDExcm1p?=
 =?utf-8?B?Z1BST1hsOUJ2NWJLTW11dUVreTI5bkkwMnJqUXljditWS3Z6T1Q0T2hDRGtF?=
 =?utf-8?B?SHFqY2ZvYjRuYnlYT0duMUNjaEhmblN5cC9RVnFFbkhZTVZKbHFUVHVvemND?=
 =?utf-8?B?dmdEOVBUYlp3WUxQNEl5Y1B1TldYRG1yN2JZc0x3Ymp6ZDlhZlg2eVF1TUps?=
 =?utf-8?B?b0RiZVdkUkJURkMzN2c0MjZpWWc1QnlNcWs0TlU0VW1mS2xuUThFcld0azcx?=
 =?utf-8?B?Q3U0NmhieUw2cjRwSzhJT1dmdzlYY21iZEd2VGVuYUtqYkRia1dWU21jTUMv?=
 =?utf-8?B?UHhTZStScHJQVWlBTU03OVRwU3RnakQ5dXdOeGFFaVFHbEg3OFVTZUlId2M3?=
 =?utf-8?B?SGhZS3A2bFpWTlovTjYxSVNTbUEvVTd4MkNOK1U3cCs0RmRXWTUrMTZ2a096?=
 =?utf-8?B?SmpyNElZakNHNnE3VHZzbmdQOVp4V09VTFFzZXFpMXdRckNlTW1WbzhQc1ph?=
 =?utf-8?B?UmpEaE5hRHdZRjFHNmUvZDlhbHZoMnREL1RIazZRUjJZcEk0a1lWRkFGMnRM?=
 =?utf-8?B?MUs4L05ia0NwTGdxakFXN0dHMzljZHl0R1U2YjlrVTYvWDArdHBRWDAxNklZ?=
 =?utf-8?B?S2tHQmxJVkFib2FOU0hQYy9rUDBMbEFLd0llR2RlMnFRekhwSFhHN004bTZH?=
 =?utf-8?B?Q3NURlB5ck9ybUx0YW13THY5TUhCbWNzbUVmUmgvMVhaanh1VGpsTS85RGUz?=
 =?utf-8?B?SDlsbEplcHFndllrVnVTSmZuQnZOcytZRzJ6NXNMWnJodmNkQjdqeTlHbG5S?=
 =?utf-8?B?TUYxbHpySlZ1NDFlaFA4WWdsOCtiOGpLeTFpV0UwK2VjTGswRW1kbjZaQ3Y3?=
 =?utf-8?B?VDZCanpscTc2WnZ3andlNVFOUTBLbityNmEwUHdEejMya1hxVEdtKytBTkJD?=
 =?utf-8?B?N0RBWngwWWRQRXVkcHIrSnFJbkdoaEF2aXEvL2xSdVFPd0QyOVVKYXJ2VUJs?=
 =?utf-8?B?SUMzVlFZYUJpZ04zY0ZHSEJ0MFZ3cTI1bEhHTjhnNEdMQVpIMVhESHY0TmZD?=
 =?utf-8?B?a29waWMzVXlsOW9oUEYyVG1tcDBmVGluTEQ4a3lkTjQ3VGh5dnYwcUVOcnQw?=
 =?utf-8?B?WHI2MjJYVnEyUURlSlErOWhyVG9mZ1lEUVZFaG5jSTJNNjB1M0kyWTNEWDJR?=
 =?utf-8?B?VVY4UWN0UW5FMWFkZjcrWW8zbWl5RkxkQnBOR1QzdWIzMGdjSDFJSzN5WHdL?=
 =?utf-8?B?QjBYUW12TEtYd29wRjB5OFlYOCtsYkgxRUVrNCt1aEZJV3Rua1JCcHJnTHJG?=
 =?utf-8?B?dHpvK0czbk1pc284Y0dYTXVadXJpazRNN1g2K2tmQjByazN4ZkJkSm5wbTFO?=
 =?utf-8?B?U2dYdVA0ZUZuNXVHemFIMVhIdFRNU2NHMmlwK2o4N3FvMHJIUjFibjBJSVIy?=
 =?utf-8?B?a202M0ZzZHRJV3VjRjdYNUVwY21pbFRmejB0b2dab25XSGxnZGw0Rm9hUlhX?=
 =?utf-8?Q?TDRBr5+CgG4h03kb/i?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: nMk0hTTmmI4WA/IVs4IbBecErAk8cZfOb0OQpsqUiOwk41gHHW2SrfXSJw+JAKzuGD6sJHBR+zEUfW20C/pvXZrXfCfN8tmsrcnZ9N53/fqnKFhDohK7aRdoZwRygmj9ClyxLB5OTrx0aw2iYvEFTWoz+XJzNHnW5bCMLpY/L9l2asi10NQNeGfaFS2A/tjridzQnWE8ddr5PRBfaNleh2u4MwheKrCjrsyw6hmXBhJdSF0myugCxTG3RQJPm3cyTJ6S1/4Fl00dTtOoMI4SGDTRKrTlOXfa90KksYSaq0nXkUkk2dCDkENqqRZbWForkBCCxX1p6OHpZXl7nHrd6A==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: b8250df9-74ec-4702-0321-08df6004db21
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 08:23:28.2046 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: 8pomAiE9NVkrvkUBL+L9HRrPN1mHTq9QIImLAd+qaSxK3YfJg01VbwyjNd33mHjF0yHu6AXZfBTxkeVQWShFUg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS7PR11MB7806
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

PiAtLS0tLU9yaWdpbmFsIE1lc3NhZ2UtLS0tLQ0KPiBGcm9tOiBIb2dhbmRlciwgSm91bmkgPGpv
dW5pLmhvZ2FuZGVyQGludGVsLmNvbT4NCj4gU2VudDogTW9uZGF5LCAyMSBEZWNlbWJlciAyMDI2
IDE1LjI5DQo+IFRvOiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmc7IEthaG9sYSwgTWlr
YSA8bWlrYS5rYWhvbGFAaW50ZWwuY29tPjsgaW50ZWwtZ2Z4QGxpc3RzLmZyZWVkZXNrdG9wLm9y
Zw0KPiBDYzogdmlsbGUuc3lyamFsYUBsaW51eC5pbnRlbC5jb20NCj4gU3ViamVjdDogUmU6IFtQ
QVRDSCB2NiA0LzVdIGRybS9pOTE1L2Rpc3BsYXk6IExlYXZlIHRoZSBQU1IgZnJhbWUgY2hhbmdl
IHRvIHRoZSBqb2luZXIgcHJpbWFyeQ0KPiANCj4gT24gTW9uLCAyMDI2LTEyLTIxIGF0IDEwOjQ5
ICswMDAwLCBNaWthIEthaG9sYSB3cm90ZToNCj4gPiBXaXRoIFBTUjIgb24gam9pbmVkIHBpcGVz
IHRoZSBzZWNvbmRhcnkncyBEU0IgYWxzbyBzZW5kcyB0aGUgdHJhbnMNCj4gPiBwdXNoDQo+ID4g
YW5kIHBvbGxzIHRoZSBQU1IyIHN0YXR1cyBvZiB0aGUgcHJpbWFyeSdzIHRyYW5zY29kZXIuIFRo
ZSBwb2xsIGdldHMNCj4gPiBubw0KPiA+IHJlc3BvbnNlOg0KPiA+DQo+ID4gwqBbQ1JUQzozNTQ6
cGlwZSBCXSBEU0IgMCByZXNwb25zZSB0aW1lb3V0DQo+ID4NCj4gPiBCb3RoIGFyZSBwZXIgdHJh
bnNjb2RlciBhbmQgdGhlIHByaW1hcnkgYWxyZWFkeSBkb2VzIHRoZW0uIFNraXAgdGhlbQ0KPiA+
IG9uIHRoZSBzZWNvbmRhcnkuIERvIGl0IGluIGludGVsX3Zycl9zZW5kX3B1c2goKSBhbmQNCj4g
PiBpbnRlbF9wc3Jfd2FpdF9mb3JfaWRsZV9kc2IoKSBzbyB0aGF0IHRoZSBjb2xvciBEU0IgYW5k
IHRoZSBNTUlPDQo+ID4gY29tbWl0DQo+ID4gYXJlIGNvdmVyZWQgdG9vLiBUaGUgY29sb3IgRFNC
IG9mIHRoZSBzZWNvbmRhcnkgZmFpbHMgdGhlIHNhbWUgd2F5Og0KPiA+DQo+ID4gwqBbQ1JUQzoz
NTQ6cGlwZSBCXSBEU0IgMSByZXNwb25zZSB0aW1lb3V0DQo+ID4NCj4gPiBpbnRlbF92cnJfc2Vu
ZF9wdXNoKCkgc2VuZHMgdGhlIFZSUiBwdXNoIHRvbywgc28gdGhhdCBpcyBhbHNvIGxlZnQgdG8N
Cj4gPiB0aGUgcHJpbWFyeS4gVlJSIGlzIG5vdCBlbmFibGVkIHdpdGggam9pbmVyLCBzbyBub3Ro
aW5nIGNoYW5nZXMgZm9yDQo+ID4gaXQNCj4gPiB0b2RheS4NCj4gPg0KPiA+IFRoZSBEU0JzIG9m
IHRoZSBqb2luZWQgcGlwZXMgYXJlIG5vdCBzeW5jaHJvbmlzZWQgd2l0aCBlYWNoIG90aGVyLCBz
bw0KPiA+IG5vdGhpbmcgZ3VhcmFudGVlcyB0aGF0IHRoZSBzZWNvbmRhcnkgaGFzIGFybWVkIGl0
cyB1cGRhdGUgYmVmb3JlIHRoZQ0KPiA+IHByaW1hcnkgcHVzaGVzLiBUaGF0IGlzIG5vdCBjaGFu
Z2VkIGhlcmUuDQo+ID4NCj4gPiB2MjogVXNlIGludGVsX2NydGNfaXNfam9pbmVyX3NlY29uZGFy
eSgpIChWaWxsZSkNCj4gPiDCoMKgwqAgQ2hlY2sgaW5zaWRlIGludGVsX3Zycl9zZW5kX3B1c2go
KSBhbmQNCj4gPiDCoMKgwqAgaW50ZWxfcHNyX3dhaXRfZm9yX2lkbGVfZHNiKCkgKFNhc2hpa28p
DQo+ID4gdjM6IEFkZCB0aGUgRml4ZXMgdGFnIChTYXNoaWtvKQ0KPiA+IMKgwqDCoCBOb3RlIHRo
YXQgdGhlIERTQnMgYXJlIG5vdCBzeW5jaHJvbmlzZWQgKFNhc2hpa28pDQo+ID4NCj4gPiBGaXhl
czogODJhMjczODAyZTI5ICgiZHJtL2k5MTUvcHNyOiBBbGxvdyBQYW5lbCBSZXBsYXkgYW5kIFBT
UjIgd2l0aA0KPiA+IGpvaW5lciIpDQo+ID4gU2lnbmVkLW9mZi1ieTogTWlrYSBLYWhvbGEgPG1p
a2Eua2Fob2xhQGludGVsLmNvbT4NCj4gPiAtLS0NCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfcHNyLmMgfCA0ICsrKysNCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfdnJyLmMgfCA1ICsrKysrDQo+ID4gwqAyIGZpbGVzIGNoYW5nZWQsIDkg
aW5zZXJ0aW9ucygrKQ0KPiA+DQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1
L2Rpc3BsYXkvaW50ZWxfcHNyLmMNCj4gPiBiL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkv
aW50ZWxfcHNyLmMNCj4gPiBpbmRleCA2YzY4ZDYzYTJjNTUuLjM3Y2E4ZGFlMWIyYiAxMDA2NDQN
Cj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jDQo+ID4g
KysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF9wc3IuYw0KPiA+IEBAIC0z
NTE1LDYgKzM1MTUsMTAgQEAgdm9pZCBpbnRlbF9wc3Jfd2FpdF9mb3JfaWRsZV9kc2Ioc3RydWN0
DQo+ID4gaW50ZWxfZHNiICpkc2IsDQo+ID4gwqAJaWYgKCFuZXdfY3J0Y19zdGF0ZS0+aGFzX3Bz
ciB8fCBuZXdfY3J0Y19zdGF0ZS0NCj4gPiA+aGFzX3BhbmVsX3JlcGxheSkNCj4gPiDCoAkJcmV0
dXJuOw0KPiA+DQo+ID4gKwkvKiBUaGUgam9pbmVkIHBpcGVzIGRyaXZlIG9uZSB0cmFuc2NvZGVy
LCBzbyB3YWl0IG9uY2UgZnJvbQ0KPiA+IHRoZSBwcmltYXJ5LiAqLw0KPiA+ICsJaWYgKGludGVs
X2NydGNfaXNfam9pbmVyX3NlY29uZGFyeShuZXdfY3J0Y19zdGF0ZSkpDQo+ID4gKwkJcmV0dXJu
Ow0KPiA+ICsNCj4gDQo+IFlvdSBuZWVkIHNhbWUgY2hhbmdlIGluIGludGVsX3Bzcl93YWl0X2Zv
cl9pZGxlIGFzIHdlbGwuDQoNClJpZ2h0LiBJIHdpbGwgYWRkIHRoaXMgY2hlY2sgdG8gaW50ZWxf
cHNyX3dhaXRfZm9yX2lkbGUoKSBhcyB3ZWxsLg0KDQo+IA0KPiA+IMKgCWlmIChuZXdfY3J0Y19z
dGF0ZS0+aGFzX3NlbF91cGRhdGUpDQo+ID4gwqAJCV9wc3IyX3JlYWR5X2Zvcl9waXBlX3VwZGF0
ZV9sb2NrZWQobmV3X2NydGNfc3RhdGUsDQo+ID4gZHNiKTsNCj4gPiDCoAllbHNlDQo+ID4gZGlm
ZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfdnJyLmMNCj4gPiBi
L2RyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfdnJyLmMNCj4gPiBpbmRleCBlNTkz
NDViZDFkMzMuLjM0OWJkMzIyMDE4NiAxMDA2NDQNCj4gPiAtLS0gYS9kcml2ZXJzL2dwdS9kcm0v
aTkxNS9kaXNwbGF5L2ludGVsX3Zyci5jDQo+ID4gKysrIGIvZHJpdmVycy9ncHUvZHJtL2k5MTUv
ZGlzcGxheS9pbnRlbF92cnIuYw0KPiA+IEBAIC0xOSw2ICsxOSw3IEBADQo+ID4gwqAjaW5jbHVk
ZSAiaW50ZWxfZGUuaCINCj4gPiDCoCNpbmNsdWRlICJpbnRlbF9kaXAuaCINCj4gPiDCoCNpbmNs
dWRlICJpbnRlbF9kaXBfcmVncy5oIg0KPiA+ICsjaW5jbHVkZSAiaW50ZWxfZGlzcGxheS5oIg0K
PiA+IMKgI2luY2x1ZGUgImludGVsX2Rpc3BsYXlfbGltaXRzLmgiDQo+ID4gwqAjaW5jbHVkZSAi
aW50ZWxfZGlzcGxheV9yZWdzLmgiDQo+ID4gwqAjaW5jbHVkZSAiaW50ZWxfZGlzcGxheV90eXBl
cy5oIg0KPiA+IEBAIC03NzMsNiArNzc0LDEwIEBAIHZvaWQgaW50ZWxfdnJyX3NlbmRfcHVzaChz
dHJ1Y3QgaW50ZWxfZHNiICpkc2IsDQo+ID4gwqAJaWYgKCFjcnRjX3N0YXRlLT52cnIuZW5hYmxl
ICYmDQo+ID4gIWludGVsX3Bzcl91c2VfdHJhbnNfcHVzaChjcnRjX3N0YXRlKSkNCj4gPiDCoAkJ
cmV0dXJuOw0KPiA+DQo+ID4gKwkvKiBUaGUgam9pbmVkIHBpcGVzIGRyaXZlIG9uZSB0cmFuc2Nv
ZGVyLCBzbyBwdXNoIG9uY2UgZnJvbQ0KPiA+IHRoZSBwcmltYXJ5LiAqLw0KPiA+ICsJaWYgKGlu
dGVsX2NydGNfaXNfam9pbmVyX3NlY29uZGFyeShjcnRjX3N0YXRlKSkNCj4gPiArCQlyZXR1cm47
DQo+ID4gKw0KPiANCj4gRG8gd2UgbmVlZCB0aGlzIGNoYW5nZSBhcyB0aGUgcHJlY2VkaW5nIHBh
dGNoIGlzIGRpc2FibGluZyBQU1IgdHJhbnMNCj4gcHVzaCB1c2FnZSBpZiBqb2luZXIgaXMgaW4g
dXNlLiBBbHNvIFZSUiBpcyBjdXJyZW50bHkgZGlzYWJsZWQgaW4NCj4gam9pbmVkIHBpcGVzIGNh
c2UuDQoNCllvdSdyZSByaWdodC4gVGhpcyBpcyBub3QgcmVhbGx5IG5lZWRlZC4gVGhpcyB3YXMg
YSBsZWZ0IG92ZXIgZnJvbSBwcmV2aW91cyBzZXJpZXMgdGhhdCBJIGZvcmdvdCB0byByZW1vdmUu
DQoNClRoYW5rcyENCg0KLU1pa2EtDQoNCj4gDQo+IEJSLA0KPiBKb3VuaSBIw7ZnYW5kZXINCj4g
DQo+ID4gwqAJaWYgKGRzYikNCj4gPiDCoAkJaW50ZWxfZHNiX25vbnBvc3Rfc3RhcnQoZHNiKTsN
Cj4gPg0K
