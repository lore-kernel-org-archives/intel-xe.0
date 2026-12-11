Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B0886606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:43:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=N+mF/5jW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7682A113357;
	Fri, 11 Dec 2026 12:43:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 62CEC113149;
 Fri, 11 Dec 2026 12:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796993009; x=1828529009;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=wqaZGLWzraBQ6L7NM+rxpdJrFFe11MdcCcqbak4ycXo=;
 b=N+mF/5jWrkAtfWDXYtgtaggBoiM7roNBFbjMpgKvVIDDVMHOsJ5+nzo8
 frMzYVZtL1Gn4UuDb1YcIWtUlaYw3HpT/Qh0NjANXtREsioiGANSAa2CA
 mGB0Qr+Uuuosx2h2Xog+jxDJsp9PjchyGm2MPqfZYWBGuRgyMla2eZVx5
 GrgcLPb+MJlZ/ZKUvSAhMepz9qaAg9+meT+NIC/N+NmtMj1x51+QPnW/x
 rydpMzWa3Ghhag1TmnxPWtTuWkXg7rHJEA86lAQwNOueIPBcLFSPircTD
 ZuNs6CM4y2YAK+dvYsLg+pfTN9L6aMMCUjLQ3gN6mti+es1OXEj/S/b7v A==;
X-CSE-ConnectionGUID: jkq+KtmvT8GUWz3AZVfWZA==
X-CSE-MsgGUID: aidGDUZdRuKexGAfr4VprA==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="5918702"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="5918702"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:43:28 -0800
X-CSE-ConnectionGUID: 6BeHGbn8RPqkrpA62+So4w==
X-CSE-MsgGUID: nzNsw8imREmmW6nrvdQA8Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="16407856"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:43:28 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:43:27 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:43:27 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.64) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:43:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gpmyCYGRl4MziIeFtBSdTms7ty8NsE58LtKT10ndByw+CezAuxY7hY8BQG0Kaedh4RSKpZ2ZXWU8ttv7rHSEumHw22Y10V1wuzKVbEmTNnfM5fvd0au6cxEettO80kZ2mSc43suuGIxWtlgzAp+PDgsdhWrEYQ42iQGK+NOYXpKszvH0fokOt+gSXszgvjXdfL1KdRnKy15i3Q11DqyQgXRVGl5FbvNfOuIXWZXr3yGKkbhPusA+G8O/z4asnVtMXEbGC4spEX57pOKhfpbdEm3AWT1ilLrxQtB+eexcQfBVcSAnmPa7y5MVQBv2fYAtJmqACPvDXo7bqjhkC0chpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=wqaZGLWzraBQ6L7NM+rxpdJrFFe11MdcCcqbak4ycXo=;
 b=phskkjt381Ddxnj/khzaoe4Fy0Gn5HHdFTUFSimhqu/OhcA2CaezV94EW07TOxHDV0AKS6iPRovwUEL4wP8hmo8p3sFe6LRX3FbRftQHVZPsGYqsuygdbMzFIJHIL+sirXI34dx0cVU0wNVDwIMsM2cSk3FvYwn0U8xNsumkP7NMnLRp4a5+3WFrpmKtTkfRdVJDqbz+ZLOBqTTfcQdQXHdMB6EqEIzvaMXFx3JQc+Qy/mRq6bIZLQj4d2kX+wh5vqR4+87RZ9JMbfWK4d9wvxOGiMVrhB/HgQUKLAIdqj5YntbU+erFdtzUuSLAxga1VEiBCScuFIFUMPuy+JXxlA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from MW4PR11MB6570.namprd11.prod.outlook.com (2603:10b6:303:1e3::6)
 by CH3PR11MB016496.namprd11.prod.outlook.com (2603:10b6:610:362::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:43:25 +0000
Received: from MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1]) by MW4PR11MB6570.namprd11.prod.outlook.com
 ([fe80::63e8:6dc8:402b:36d1%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:43:25 +0000
From: "Kahola, Mika" <mika.kahola@intel.com>
To: =?utf-8?B?VmlsbGUgU3lyasOkbMOk?= <ville.syrjala@linux.intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "intel-gfx@lists.freedesktop.org" <intel-gfx@lists.freedesktop.org>
Subject: RE: [PATCH v4 0/4] drm/i915/display: Fix DSB timeouts with PSR2 and
 joiner
Thread-Topic: [PATCH v4 0/4] drm/i915/display: Fix DSB timeouts with PSR2 and
 joiner
Thread-Index: AQHdh+zLdoBq9Ax7uEKBbQJfa6mxuLdU/uaAgALLDtA=
Date: Fri, 11 Dec 2026 12:43:25 +0000
Message-ID: <MW4PR11MB6570059FC0F67CD1B36C53C2EF532@MW4PR11MB6570.namprd11.prod.outlook.com>
References: <20261207145541.1667401-1-mika.kahola@intel.com>
 <cover.1796827660.git.mika.kahola@intel.com> <axmXk0xDLlNKntt9@intel.com>
In-Reply-To: <axmXk0xDLlNKntt9@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: MW4PR11MB6570:EE_|CH3PR11MB016496:EE_
x-ms-office365-filtering-correlation-id: 6a15169f-7443-4558-eb8a-08df57845920
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|22082099003|18002099003|38070700021|10067099003|56012099006|261102123227099003|261028144727099003|261026140227099003|261022105027099003|261021123027099003|261021121427099003|261009223027099003|4143699003|11063799006;
x-microsoft-antispam-message-info: pXX0SzMyWfQOKoV0ux6LE650hTjJ4sQaU2xhvJUuPsxNHex0VANZRMaS2BEz3mmfJPId+gk7kmaKhGKy8RxTaqsXET82ewqJ4qHkkmyqMkT9LcogM+2GSGkDezTzRW1LEMV+S1aW0OR0CIi4v9GCRoL/+CjIOip+96Fo83T/I+zXtxgJ0fhWMfIQC9NZbE3l3nh1YenGryWQKHboNYvpFpNxFliri5pGYKKGR9RhoMtf+nFI36/jprvEybwemyuD3+cKzLOgDySq/5ETG7HixvbAFoAQM9AYVqNq2pOUjkotzRTb6vc+g6e0iSnauBY0OYjCHLQnS7Dqvr7zNnIHd489GzvicEC1a+yDCdFFOfkR2mM1O0d1wwqgYCVRqoE4HIl/7J2Z/ugLZ42ZnQm2gI5yRp+tVSEyvw52z2gPu0lBLCCaJFnNqKLalMXKMEI9LhBZqkQnPOFM5K2F0ZOMEzfW2SDRMAGQybmVn7tD7cUVnI8qvm2t6bbR06aSIjrGIeO/kNuFY4yzfX4YCai/cL/TW8SovgQafGVfd9OcyBJ3LYIH6YJy3vOTwwUxzHsTa7cRSMhLy8DP49vFq9a51JmM4o2mWwIpmQXnoqql8q+WlcSKPMh8EsH+qJIsFrhlWyKFgFzjLRLA+PWceX5cC+Ts/E9xGcxVv71ID9Ut4jOFXI9KOT0XJ1N9wTETm9OA
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:MW4PR11MB6570.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(22082099003)(18002099003)(38070700021)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261026140227099003)(261022105027099003)(261021123027099003)(261021121427099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?dkU1Qm9lWStOQ2JOaVBzNTJiajRidEt5TUlHdXNWUGxYd25qN3FpTEZhdTky?=
 =?utf-8?B?U284VFlaOHBsT1JKVmwyODhnaVNSN2Z5VFZhVDJjRWRxLzBsVGk1UnE1bUpB?=
 =?utf-8?B?eXFYcVBjOVdMdmltV3JhNElrU3lSdlFiMHh5eFhENlhDYmhINEZJSUVHVER4?=
 =?utf-8?B?V2RxZnAzbFdIOE1sTzN1d2xnYkxRU0VtbGUyNXRNamswYXFxUDJHV1NmRWdO?=
 =?utf-8?B?V1hvZlJidE11UmtYS3ArSVNkYUU4YjZCVERUdnRiRyswckRoQUpzeE9hYWVN?=
 =?utf-8?B?RDRMbmlMTXBEUjA2NThUOGZhYkRlR0pQeFFLbWhxTk9mUFl3TW5ZZDhuNTJX?=
 =?utf-8?B?d2MzdmFlWng5L01UUnoyQVFnWnl4dEo1S3hzcUx1YlZOZVMwd3pKeGRMMXVZ?=
 =?utf-8?B?bnhGbGxUb2RzdHBUOTV5SzY4NU5FckpMTnpxV2RPT2tzT2c2d0Y0aVVPNGhB?=
 =?utf-8?B?bk9tOXBCdklOZXRnR2ZlbGlGRVZNMUpPUGw4U1IrWnhRODZwSW1KTE5UREhy?=
 =?utf-8?B?WFNIdStRaUZmaDFIR2diVC9GMFJNaXVLVGYvOGFjblhhcUFMaEZNb2ljSitX?=
 =?utf-8?B?L3JMNFN2dXVzV3QxSUtDaWh1R2dxVmlEU1ZiRUhOM3BnQWo2YmNqRGZpTlZm?=
 =?utf-8?B?NWZBa1JVelBaaldvbkhkQk0zRy9xVmQwRUdiRyt3TW5HdUpCblo4TVZhTmtG?=
 =?utf-8?B?ZWdjTDM3N3RObEQ3ZFNKRmI3cExHSHpBNTdmUkRrbWJnbG5tOTkvMnZrNVNj?=
 =?utf-8?B?RnVtekd0ZzVadkNlbHNnVVFmcjFJQ3VpTDMxNlZHUGtGd1J3Ris3SHFaQjcy?=
 =?utf-8?B?c0pjMHdCUkt4VXB3SlNlZm45NmQ3d1RzaVhaYzBmWTFnSGR0MFlkZEw0VnZV?=
 =?utf-8?B?Rm5OaXhxVHpSeUFjWVR0RUd6MW8rKzlXU3l5eVBuN2xQZTNWdmxHZkZRbUQw?=
 =?utf-8?B?eHNadkdxc2xsYzh6K3ZJRVNUMGxBd0ZUbEloV05FUGw5RnNlajIyWFplczVs?=
 =?utf-8?B?cUJQQ0k4RUtUT1d0MzAvMFNSalNqWFpnTjVtc3lNVWZ0Q0JKb202d3hDR1J6?=
 =?utf-8?B?K2tIZ0xNTlRBSFk2ZU5Hd0Vkdk1YVlBCejRGeUlRN24zTERMY2JCWVVaZiti?=
 =?utf-8?B?TXdIL2wrdDVhbGw1S2N3dnN4WGZOYkRqVktzOUZPcXBaOVUxdHRXTUo3YmZ3?=
 =?utf-8?B?RnY5Rmp4SitmNkpUeWhmYTR0MlNCenlSUWtIbjVzTllCdkF0bUkxZCtFWlQ4?=
 =?utf-8?B?VS8wZitzWGhmM0piZlBETERwWVlVbnlaK0NEQUVBMU1keXpxblNzNjJyeDlV?=
 =?utf-8?B?QzJ4UHBxY0Q0ZWtjNE0vUHJzaFFvZ3hKemJOOGErT3VFOWI1MXBwQWRFaUJm?=
 =?utf-8?B?SzFMY0pJN1BFeExqRmZxaVd4VEZINXgwK2tCclF6R3VlS3l0NU9WelEwU1dv?=
 =?utf-8?B?Z2s1Z1pLN3VWdTlPdEdXR2hTMWxkZ0E5eWgwbERWZXpONlpQTDM5cWt1MjRn?=
 =?utf-8?B?NHltY3ovMUo3dnExdGhFMzNEUm9wU1g3OExCRXhhSjdrWXJyWk1vVVcvdnY4?=
 =?utf-8?B?akpKTlJhMlRtRlVZS0llUmk1QWhxUGtpeDlTS09aR3Ftak1jMVlYMzc5MUk2?=
 =?utf-8?B?SXRVSG8vR0hZKzRBUUVLUlZ3citpSjlEZ2tLNUdhOHUySUM3RDNGalBrZWdW?=
 =?utf-8?B?UjY3RmI1SkNzNXYrYlpUZ0xQT0JwWWJWek12Y1dCNmFVaFJqS1pCUmROQUc1?=
 =?utf-8?B?YjdxWFQ0MGJXNlMzbWZVNHpnSUo2Qi81MjNVMFRUanJEbkl1TFRlc1VXNVpX?=
 =?utf-8?B?dGM1MnZpOVg5T3l2Sy81RFZuR2FFUmIwM2pMUU9GR3F0bHhiUzNLQ1RwY1d3?=
 =?utf-8?B?dk9DVkc0ejhtQjBKeHZ1SytyMDNQRUo5SG9DbU5uY2t6K2lkQzc2UG9OUWJm?=
 =?utf-8?B?VW42Mmw1cWNIZlpXclZQUnZDSGdNSmpoaDhYVzJqbjRsMHova3hNQ1NJRTd6?=
 =?utf-8?B?Z2trSmVDaVIycGpuRzFXSlJxNEtKY2VnS2tRWDc0WUg1NDE3MnhzUmR3L1Bo?=
 =?utf-8?B?YTdsK3h1cmhQUmJqU3ZzM2cwM1VUMjl3QXNJWEJ1ai9oUHVCZmVOSEovVnZr?=
 =?utf-8?B?Q1RaVzdTN1J0Qm9Zd1B2dC8rRGZ0eTM5WlpraEE0bEJuK0RnY3dFL1g0Vk1V?=
 =?utf-8?B?Slc2dnBHUHNsTCsrUThidkt6RkExc25zcmhsWmNZb2F3WjZMZDkzQUhGQjdI?=
 =?utf-8?B?MDZMaVp2WFlqS3E3ZmZkbzZYYkd4TzZiWllXVkxqRVZnb2hLdGlpUkhOdFU1?=
 =?utf-8?B?NHMreXpsZzZaYjYvdTA5WUhTcHhOR0hybjUwTUppcWU0UDlySFREdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: itXwb6Z7E78VacDlh336SbkZQUBjT5Pc8nlV/Qb3ytbzriG3NkLV96aEn8ifP7rVJ3Rk8RS7XGOfXesTYv9HEVlfFHW1KFwdI0krnBIkxz78gaCgOD4upD6tkbKRF3oROfG9PEzaQAdCeRh28negvp4wOw2cXoST/iomtbBgrbImD9oWRYMnSdERUCItiiZ6xjZOB11u/KbEsxwrtjpJqTAf+K5uAK7u5gXROUCqdqQMOOJzT3Ruiinc6JMakA7LWDjgd8XONis2jeF3J0/hClH8ltV5Te0HGvLdTp672wSzAGJ3tgBnz5p1fICOKZ6SCox/tR0PiwI1ixkfGE9Xjw==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: MW4PR11MB6570.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 6a15169f-7443-4558-eb8a-08df57845920
X-MS-Exchange-CrossTenant-originalarrivaltime: 11 Dec 2026 12:43:25.2365 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oUMQU+HPvtPRjIaJN0brFOK2PQL+o/Ls/Zq1s/hMAn/oISd41slKNdR/jj+dE0wb/6R9a0nR41+1RCH4iDcIJA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB016496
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
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogVmlsbGUgU3lyasOkbMOk
IDx2aWxsZS5zeXJqYWxhQGxpbnV4LmludGVsLmNvbT4NCj4gU2VudDogV2VkbmVzZGF5LCA5IERl
Y2VtYmVyIDIwMjYgMjAuMDINCj4gVG86IEthaG9sYSwgTWlrYSA8bWlrYS5rYWhvbGFAaW50ZWwu
Y29tPg0KPiBDYzogaW50ZWwteGVAbGlzdHMuZnJlZWRlc2t0b3Aub3JnOyBpbnRlbC1nZnhAbGlz
dHMuZnJlZWRlc2t0b3Aub3JnDQo+IFN1YmplY3Q6IFJlOiBbUEFUQ0ggdjQgMC80XSBkcm0vaTkx
NS9kaXNwbGF5OiBGaXggRFNCIHRpbWVvdXRzIHdpdGggUFNSMiBhbmQgam9pbmVyDQo+IA0KPiBP
biBXZWQsIERlYyAwOSwgMjAyNiBhdCAwMjo1MTowNFBNICswMDAwLCBNaWthIEthaG9sYSB3cm90
ZToNCj4gPiBUaGlzIGlzIGFuIHVwZGF0ZWQgdmVyc2lvbiBvZiBbMV0gd2l0aCB0aGUgZm9sbG93
aW5nIGNoYW5nZXM6DQo+ID4NCj4gPiAtIFBhdGNoIDEgaXMgbmV3LiBUaGUgZmluYWwgd2F0ZXJt
YXJrcyBhcmUgbm93IHJlY29tcHV0ZWQgZm9yIHRoZQ0KPiA+ICAgcGlwZXMgdGhhdCB0aGUgZGRi
IGFsbG9jYXRpb24gYWRkcyB0byB0aGUgYXRvbWljIHN0YXRlLiBQYXRjaCAyIGFkZHMNCj4gPiAg
IHRoZSBqb2luZWQgcGlwZXMgYXQgdGhhdCBwb2ludCBhcyB3ZWxsLCBzbyB0aGV5IG5lZWQgaXQg
dG9vDQo+ID4gICAoU2FzaGlrbykuDQo+ID4NCj4gPiAtIFBhdGNoIDQgKHBhdGNoIDMgaW4gdjMp
IG5vIGxvbmdlciBsaW1pdHMgdGhlIGRlZmVycmVkIHZibGFuayB3YWl0IHRvDQo+ID4gICB0aGUg
UFNSIHRyYW5zIHB1c2guIFdpdGhvdXQgdGhhdCwgbm9uLVBTUiBhbmQgcHJlLVhlMiBqb2luZWQg
cGlwZXMNCj4gPiAgIHdlcmUgc3RpbGwgY29tbWl0dGVkIGEgZnJhbWUgYXBhcnQgKFNhc2hpa28p
Lg0KPiA+DQo+ID4gLSBSZWJhc2VkIG9uIHRoZSBjdXJyZW50IGRybS10aXAuDQo+ID4NCj4gPiBQ
YXRjaGVzIDIgYW5kIDMgKHBhdGNoZXMgMSBhbmQgMiBpbiB2MykgYXJlIHVuY2hhbmdlZC4NCj4g
DQo+IFRoZSBjb21taXQgb3JkZXIgc3R1ZmYgbG9va3Mgc3VwZXIgc2tldGNoeSwgYW5kIEkgdGhp
bmsgc2FzaGlrbw0KPiBhbHNvIHBpY2tlZCB0aGF0IHVwLiBJIHRoaW5rIHdlIG5lZWQgdG8ga2Vl
cCB0aGUgcHVzaCtqb2luZXIgY29tYm8NCj4gZGlzYWJsZWQgZm9yIG5vdy4NCg0KVGhlc2UgcGF0
Y2hlcyBoYWQgZmV3IGxpbmVzIGRpZmZlcmVuY2Ugd2hpY2ggc2hvdWxkIGhhdmUgYmVlbiBzcXVh
c2hlZCB0b2dldGhlci4NCg0KWW91J3JlIHByb2JhYmx5IHJpZ2h0LiBXZSBjb3VsZCBkZWVwIGRp
c2FibGVkIHRoZSBwdXNoK2pvaW5lciBjb21ibyBmb3Igbm93Lg0KPiANCj4gPg0KPiA+IFsxXSBo
dHRwczovL2xvcmUua2VybmVsLm9yZy9pbnRlbC14ZS8yMDI2MTIwNzE0NTU0MS4xNjY3NDAxLTEt
bWlrYS5rYWhvbGFAaW50ZWwuY29tLw0KPiA+DQo+ID4gTWlrYSBLYWhvbGEgKDQpOg0KPiA+ICAg
ZHJtL2k5MTUvd206IFJlY29tcHV0ZSB0aGUgZmluYWwgd2F0ZXJtYXJrcyBmb3IgcGlwZXMgYWRk
ZWQgYnkgdGhlIGRkYg0KPiA+ICAgICBjb2RlDQo+ID4gICBkcm0vaTkxNS93bTogS2VlcCBqb2lu
ZWQgcGlwZXMgdG9nZXRoZXIgd2hlbiB0aGUgZGRiIGNoYW5nZXMNCj4gPiAgIGRybS9pOTE1L2Rp
c3BsYXk6IExlYXZlIHRoZSBQU1IgZnJhbWUgY2hhbmdlIHRvIHRoZSBqb2luZXIgcHJpbWFyeQ0K
PiA+ICAgZHJtL2k5MTUvZGlzcGxheTogV2FpdCBmb3IgdGhlIGRkYiB1cGRhdGUgYWZ0ZXIgdGhl
IGpvaW5lciBwcmltYXJ5DQo+ID4gICAgIGNvbW1pdHMNCj4gPg0KPiA+ICBkcml2ZXJzL2dwdS9k
cm0vaTkxNS9kaXNwbGF5L2ludGVsX2Rpc3BsYXkuYyB8IDc4ICsrKysrKysrKysrKysrKysrLS0t
DQo+ID4gIGRyaXZlcnMvZ3B1L2RybS9pOTE1L2Rpc3BsYXkvaW50ZWxfZGlzcGxheS5oIHwgIDEg
Kw0KPiA+ICBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L2ludGVsX3Bzci5jICAgICB8ICA0
ICsNCj4gPiAgZHJpdmVycy9ncHUvZHJtL2k5MTUvZGlzcGxheS9pbnRlbF92cnIuYyAgICAgfCAg
NSArKw0KPiA+ICBkcml2ZXJzL2dwdS9kcm0vaTkxNS9kaXNwbGF5L3NrbF93YXRlcm1hcmsuYyB8
IDE2ICsrKy0NCj4gPiAgNSBmaWxlcyBjaGFuZ2VkLCA5MSBpbnNlcnRpb25zKCspLCAxMyBkZWxl
dGlvbnMoLSkNCj4gPg0KPiA+IC0tDQo+ID4gMi40My4wDQo+IA0KPiAtLQ0KPiBWaWxsZSBTeXJq
w6Rsw6QNCj4gSW50ZWwNCg==
