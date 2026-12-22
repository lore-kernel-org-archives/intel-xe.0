Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9777B606A334
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 06:17:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Xf8K3FYk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 57DFF10E30A;
	Tue, 22 Dec 2026 06:17:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A2F510E30A
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 06:17:21 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797920242; x=1829456242;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=TQOD3a/c/DuPHfszLwQ0cjbJbyxD5pA1M/CdbYfUEZw=;
 b=Xf8K3FYk08B48ioSZzEhbhWJGslIWwYFYCUBv/hg/WE5vM3MzFlUfGzZ
 duaF1VhJBTLmRawoLF4jG1YXN14hH0okWxbb6knRLvG8NlkUNUU558zGD
 NBRW8B1stUOxOUOsqZdKt7RQ20t88kNLjkvC8HmUYyywd7C2IhWoC/b8Z
 6y8DP5y0DkTd8xkLkRQDeADvZ/+thExcWm8224cjq/nnDHfe4OF2XH+rl
 1rr2zG/CIr3/LIvlCCe0IfRFVR8GkxJGxnu0VCRjKi1aVFw/UWfEnX6P3
 puaQlWq+yx+DN1OqQP6mdH37pNgXieTK8UURbBh8xEyovLGGT1eh4p0H6 g==;
X-CSE-ConnectionGUID: LvarAO3NRRWqRVCNQee4cg==
X-CSE-MsgGUID: +LXroVK/QNe2SSIfQQp/gA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6883021"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6883021"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:17:21 -0800
X-CSE-ConnectionGUID: AJYVcGSIR96pxY58PXMNkw==
X-CSE-MsgGUID: jRaGzFx5RYiZjLHGcwUvDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="19004184"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 22:16:56 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:16:55 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 22:16:55 -0800
Received: from SJ2PR03CU001.outbound.protection.outlook.com (52.101.43.59) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 22:16:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jJUE1O4MGrgBypW214len3d/FkHnAjl1JKHwwYueX+LRqstkp06iYps9RHG1Ka54sRjpW/wK9cPXG0M94IxOEX8p2n1xVgjqhL5V+FvY/ZEmmr8UOcDQg+z2nl8pvolrjw/TXk3hSrMYapm7N6x0P3KG5scjHOhNZLEKvB5/QlydeUEPoc7jTzw8URZvr4rsDK1FBsBkFWA4k4NJ9iggCbtNJlb6Rgc9nLFJThwNs4huYrY3UvvWY6Z7awhEV1HAQxJKvXyB5zF5m+28Gndz26mxlaHhO6RAl1Kpb+Keh4a2Bo6hRobbGCM2sGUVPNRSRcqXeyVlN7KMV6h6Rwr3Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=TQOD3a/c/DuPHfszLwQ0cjbJbyxD5pA1M/CdbYfUEZw=;
 b=H62SdQXVvDPlSI6blPu3CeSm0fBzLQPfMW9+HnHD+8xy6s1AiSxE1ZHgjjj6us2qiyaKYLMpnxoKcAaXl9u+FXlllJI4FFx5dwSQodzSdnejLfO5CEKE0bKBpTaNfDKD1P1apN3AwBSRY76pPXEJPmnjgtgGeyzRpqAWj5/U2j9mW8IGx321LPRtPmD8C137OJPOSyo3Xjr86yZJuKCDut4opPa+vJP/lf+VcIuCF4gRwAonlLfXqfjEBFfxoXcRLYLgGGylyxI1dIUa3dO6BB4CNx8tqnmFINAaNXnyRN8fb7K7S82awmYGht/0Ytc/FY25CfV5L7TlpA2lmvBINg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f1e) by IA3PR11MB455208.namprd11.prod.outlook.com
 (2603:10b6:208:54b::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 06:16:54 +0000
Received: from DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d]) by DM3PPF4C5964328.namprd11.prod.outlook.com
 ([fe80::c95e:8f4a:9d93:c91d%8]) with mapi id 15.21.0755.012; Tue, 22 Dec 2026
 06:16:54 +0000
From: "Upadhyay, Tejas" <tejas.upadhyay@intel.com>
To: "Laguna, Lukasz" <lukasz.laguna@intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
CC: "Piorkowski, Piotr" <piotr.piorkowski@intel.com>
Subject: RE: [PATCH v4 11/13] drm/xe/guc: Don't reply to failed relay events
Thread-Topic: [PATCH v4 11/13] drm/xe/guc: Don't reply to failed relay events
Thread-Index: AQHdkYhbKLpWB3RHOUWcJvx2oD71QLdolOfw
Date: Tue, 22 Dec 2026 06:16:54 +0000
Message-ID: <DM3PPF4C59643288E1BF758752016D74D148158A@DM3PPF4C5964328.namprd11.prod.outlook.com>
References: <20261221201453.691515-1-lukasz.laguna@intel.com>
 <20261221201453.691515-12-lukasz.laguna@intel.com>
In-Reply-To: <20261221201453.691515-12-lukasz.laguna@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPF4C5964328:EE_|IA3PR11MB455208:EE_
x-ms-office365-filtering-correlation-id: 1c3ee901-9ac2-43fe-0176-08df5ff32cad
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261102123227099003|261009223027099003|10067099003|4143699003|11063799006|56012099006|261021121427099003|261022105027099003|261026121527099003|261026140227099003|261028144727099003|6133799003|38070700021|18002099003|22082099003;
x-microsoft-antispam-message-info: Zdu33lLcmBYaPdEj1vlL6SC1U6pvzC8TLjHV4vpxq8bWVhqaLXRKosIQuvkZkqgZkV8gxex7towefrZytje7cFI0heR+WzZ3beC2ydOvZ4r72rsULGvYz+sL7nSuVjMD8xTW8v6Kej+QHMbGGoKpZqZd1Ed979Me4H+X9VDnb1Q2fv33DfGRFFXAiu5py5FHd8i8e5CZiJtvUU8it6ikTozry59dEet/+H7FdwPYmjl6ohWz12mOUxbGwoxgegDwblSlJ4pZQTCpULo1neq4UbQ4WUhOOKPot8hws2XLaAHVBM6F++Egn+F88YyG5xfvZF7vVsxQONH0Los7FJKpKWnhgniDsYi51q7Ro3JkZFC7fNL+H1UC9QAtPZGoRS9vf3dbSBVPRByIiqYBcQ7I11bEnXrzxMmVSDFTXTIBSCaKUWJNTkCelchp47K9kfOXD3sfAGocj4LOUxefPneHTPwKV/kH6f9Js8EK8MG5aFBJALKOQ1rN7wIfLmm64nydFJIvkBktUzsRoCzNKWKEn8GlbmGZuVFeRvPHOaK+cCyN/KhNn32thoczKUWWn3MqeRm/Tl7ZHlqb9JSZs+dXZfhvrWkyfu832XHGgy2lCLCDcDbDz6Y5DtLqw+focXxUvhykfcedCQKgIBO08N9nO1YU3tERoxvHryyD1+e2JEBg51brgJeEiRts/DxpoL9rnHnE6vfKyZx6lIn0vbmgc3+onsdyzMFmYRcn6qvrYjg=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPF4C5964328.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261102123227099003)(261009223027099003)(10067099003)(4143699003)(11063799006)(56012099006)(261021121427099003)(261022105027099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(38070700021)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?Wm1kVFdKZi9FbTZXMnZEN3liQmh0STdseHVnRWUzYUVMU2RZQnp6eTc1dGJx?=
 =?utf-8?B?enkvYzRoVXFmbjMxcG1ycXhXZGdXQWpyRlFxTVI0U0xpZGtud1lXcVczeGF1?=
 =?utf-8?B?RHU1anllYTlPL3ZnNHNyRVgvcStBSiswZklpL0QvVktOcGF4K2JwM2o1cU5m?=
 =?utf-8?B?VUVtQkE3VlFXMU9BM05Ib0U5K3BKQ1g2NUlmQWZ6YUx4QjVtZzJ1SzdYaHp5?=
 =?utf-8?B?c1hsM3Y5alR3cWdvRWFIUVU2S3psZXkwdWRvWjVVSTVaOUlEVHEyUUdqSEVz?=
 =?utf-8?B?QU9hMHJKaHI3azVYYU94R3AzODUvR21YTm9kVllWODhoZTFqZzJ4SDBLU1ly?=
 =?utf-8?B?MW9PaTQ1bjh2Tkl2eXhzU2pZNjAzMnMyakg3OU51UVpYYXlCZ2ExVWJvc3pj?=
 =?utf-8?B?c1psY21xajZ0Z09UUlg3UGI0bTlQR0IrTjRNZE9hRk1iT3BzSlQ2TWEvSWFu?=
 =?utf-8?B?Rk1tUXVpUU9sR3c0cEVaam05Ums4SXc2T3lTNE0vSnptdlZEakxGM1c0YU5w?=
 =?utf-8?B?WU5QSFY1dU9sc0RmVzhPc1pGTXA0ZDYwWG5HUW9WamJZU250ZS9aQkhKOHJw?=
 =?utf-8?B?UDNSWmRLbWMwdExtNlE1WXVKQmdwTmFsVGdCUXhicStocEFqbHVJQmFva0Rs?=
 =?utf-8?B?bVJoUzBKUHMzK3BocFNXSDlCem5DNDFKUFVrLzNIamRiNmJyOWtiaXJxQlFk?=
 =?utf-8?B?N3BtdnJpc1doZ1NWSW5oQ2greGhEbWROc3Y0SEg4Qkg0MU1SckEyOStIUFcw?=
 =?utf-8?B?MzNlZTAzejVPa2NRQ2dMUW5ISXJqUVJaN0xTOW4rT2d4clE1OUdaY2FYWXJS?=
 =?utf-8?B?N1ZBWDNkTlV5dnZNMUFjUjkwckNwdlZValJZZXNSNElnSFZaNnNwbDNNbWFK?=
 =?utf-8?B?UzZ1ZXRzZHNta2IyV3NkcEo1SFdGOWJKM2ZybG9JNVZTZ1JCS3ZUNXdTL1cz?=
 =?utf-8?B?RFEwZFgyREZkbVYyUGJjeDVEaFdoZnZmd2hXcnpUdUNaQWlodm1xQlJSdEJB?=
 =?utf-8?B?djNtTHlmNGlROFJaNmFYVjBnSHQzbC9vb2ZjY1NoTGFDb0Y4R1hhVEtoVlg4?=
 =?utf-8?B?eG9jMm93S21jMURlM3dudDVJcWppZGJtbzhqaS9ZbTEvektIcC9ENzVHZWZ1?=
 =?utf-8?B?ZTROTEZwd014dHZ1M1lNN2Z1c3RMKytBb2kvaWZTR0ZPQXFUSGQrY1kwMElW?=
 =?utf-8?B?WXZsSjhCMS9FelFlc0VzeXpEUUFGN0ZYNnd4OXArQXJicTBESjhFWENHdlBV?=
 =?utf-8?B?ZkU0aTRKMlVFMHFSaVlMZmxFWFlzcGFZTU5VbFNPazBBMS8zWEFqQlR2ZkV2?=
 =?utf-8?B?L0tYek1RRDRIQ1ZpU29rSlkwaVRTUVNZdkQxdG5UMmNMb3JBSXFybENCTnQr?=
 =?utf-8?B?QVFkb1h2ZWlrbHFrczQybDBXcXpqQXEwUmtiM094RVJzTytZak1teFdlZ1dC?=
 =?utf-8?B?TkR0akRXN0JPbWZyQVpIMTRob3dkb2tHbWhBVmVaNDRJbXhZZkg5bzBYemcy?=
 =?utf-8?B?UUlDVm90TlhoT2VFRU0wVjhYVlczY0lvMXAzYm8wWC9EbjFBSW5CUTFaZCtk?=
 =?utf-8?B?QThwVUNoMForRDFlY21zdkwxTW51WUhYNmdjaXp1dGVJSHBPRUl2WmczSUpo?=
 =?utf-8?B?TXQ3dy9GL2lmUGlOZkk2T1Qyem1IRVVUM3QyRDNvOWtjTVUzZGRlRU04UklB?=
 =?utf-8?B?Z2Z6OW5hSXByd3RVM3Rscm9kRHVjb0c1dW9HdHc2ZGc2b0JxVGJOY3g5UGNP?=
 =?utf-8?B?bDAvdHFYLzJCVjlvdVNyUloyZmt2MXgzR01iZi9od3JRWEtqZTVJU3RpWEVI?=
 =?utf-8?B?YklTUEtnNk53d204M2Q3V0syKzd4cyt2M3BXTzNjT1l6aVVQN2YyRnZERUVw?=
 =?utf-8?B?SWVPMitId3grTnNsQWJZUm1hUk9IdXBFOVpNQ1VFSjZlazhvVzVtUXZqRUxD?=
 =?utf-8?B?YlJrcHlsMHpqdW9aQ0RkTURGMW55SkpkbGgzWGgwRzcwZGVTT0lCd1BudGo2?=
 =?utf-8?B?QzFLU3ZVSjVPVldLTzJsUXZaMS80ZlNJcG1XdS9Kdk50YUY3VmdxZUxvT0NW?=
 =?utf-8?B?WFZkWUhjYVB4dE9MdXUxeTJkVEx1YnRiZnY5ZGxPRDJCQzN2T1kvdkUvUXhF?=
 =?utf-8?B?b2wveloxcUFyd0lBblJpS2tFRXQ3MGJiM0o3aXZwRndPamhiWHNMRFFZNDBt?=
 =?utf-8?B?T3I0MGRhU0ppU3BQWm9yOWNJeWVhemNQeCtZb09ZdDNqdzhHUlF0ZFdmNDRp?=
 =?utf-8?B?WTdqL3hVa2dqU2owOW9ZOXRPNWk3WnJFdVpNZWh4N0haQUREWXpVcmtTQ21z?=
 =?utf-8?B?MTJXL00zbFR1dldpUEl5eWZCWnI5TUtjMDBya2xZWXpLR1UwMU9Rdz09?=
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: pQsWSxyHdALc/Ss1U9YPETnBEPy3unp2YKvAL3lnefasPCuoboKgEBHvKlIluE2PU2pTi1Q3hVRajKPPedctX2QuSGZevTQmNqnTDXYNEWX+ci/PDFNxB7ljV3kmcvghXXrVJ1DfKpDitxZVHqrAGI4oAzI8Y8FATDB81CQXBFU8bstTaqdR7ZkQLGEaLWWGpI1/fKumvOYRI68PuiBjntkPDGK4SPwObdCEwTZFo3I82CZvuibx+EXoahbRSg+fB2T/t6Of5EAc+Xiun/m76NNKUH1w2Y3doN8We1gC1ZlYbZeNE7ttIsJX9WnnE8SyQRkrkw9SIJqrlqBM9x5Whg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPF4C5964328.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 1c3ee901-9ac2-43fe-0176-08df5ff32cad
X-MS-Exchange-CrossTenant-originalarrivaltime: 22 Dec 2026 06:16:54.0978 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: bImygEFkhMszEf455yIyHa2NewGWojOdwAGd7CxtbS3zo7nGgc8Qh+a0XiiAJHID70tKyjbAgOBCnXNc4wxbsr0MsAga/lDen7BBdNnIkXI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB455208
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

DQoNCj4gLS0tLS1PcmlnaW5hbCBNZXNzYWdlLS0tLS0NCj4gRnJvbTogTGFndW5hLCBMdWthc3og
PGx1a2Fzei5sYWd1bmFAaW50ZWwuY29tPg0KPiBTZW50OiAyMiBEZWNlbWJlciAyMDI2IDAxOjQ1
DQo+IFRvOiBpbnRlbC14ZUBsaXN0cy5mcmVlZGVza3RvcC5vcmcNCj4gQ2M6IFBpb3Jrb3dza2ks
IFBpb3RyIDxwaW90ci5waW9ya293c2tpQGludGVsLmNvbT47IFVwYWRoeWF5LCBUZWphcw0KPiA8
dGVqYXMudXBhZGh5YXlAaW50ZWwuY29tPjsgTGFndW5hLCBMdWthc3ogPGx1a2Fzei5sYWd1bmFA
aW50ZWwuY29tPg0KPiBTdWJqZWN0OiBbUEFUQ0ggdjQgMTEvMTNdIGRybS94ZS9ndWM6IERvbid0
IHJlcGx5IHRvIGZhaWxlZCByZWxheSBldmVudHMNCj4gDQo+IFdoZW4gaGFuZGxpbmcgb2YgYW4g
aW5jb21pbmcgcmVsYXkgYWN0aW9uIGZhaWxzLCBhbiBlcnJvciByZXBseSBpcyBzZW50IGJhY2sg
dG8NCj4gdGhlIHNlbmRlciwgcmVnYXJkbGVzcyBvZiB0aGUgYWN0aW9uIHR5cGUuIEhvd2V2ZXIs
IHRoZSBIWEcgRmFpbHVyZSBtZXNzYWdlIGlzDQo+IG9ubHkgZGVmaW5lZCBhcyBhIHJlcGx5IHRv
IGEgcmVxdWVzdCwgYW5kIGFuIGV2ZW50IGRvZXNuJ3QgaW52b2x2ZSBhbnkNCj4gY29uZmlybWF0
aW9uLiBUaGUgc2VuZGVyIGRvZXNuJ3Qga2VlcCB0cmFjayBvZiBzZW50IGV2ZW50cywgc28gaXQg
ZmFpbHMgdG8gbWF0Y2gNCj4gdGhlIGVycm9yIHJlcGx5IHRvIGFueSBwZW5kaW5nIHRyYW5zYWN0
aW9uIGFuZCByZXBvcnRzIGEgRzJIIHByb2Nlc3NpbmcNCj4gZmFpbHVyZS4NCj4gDQo+IERvbid0
IHNlbmQgdGhlIGVycm9yIHJlcGx5IGlmIHRoZSBmYWlsZWQgYWN0aW9uIGlzIGFuIGV2ZW50Lg0K
PiANCj4gU2lnbmVkLW9mZi1ieTogTHVrYXN6IExhZ3VuYSA8bHVrYXN6LmxhZ3VuYUBpbnRlbC5j
b20+DQo+IFJldmlld2VkLWJ5OiBQaW90ciBQacOzcmtvd3NraSA8cGlvdHIucGlvcmtvd3NraUBp
bnRlbC5jb20+DQoNClJldmlld2VkLWJ5OiBUZWphcyBVcGFkaHlheSA8dGVqYXMudXBhZGh5YXlA
aW50ZWwuY29tPg0KDQpUZWphcw0KPiAtLS0NCj4gIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9ndWNf
cmVsYXkuYyB8IDUgKysrKysNCj4gIDEgZmlsZSBjaGFuZ2VkLCA1IGluc2VydGlvbnMoKykNCj4g
DQo+IGRpZmYgLS1naXQgYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfZ3VjX3JlbGF5LmMNCj4gYi9k
cml2ZXJzL2dwdS9kcm0veGUveGVfZ3VjX3JlbGF5LmMNCj4gaW5kZXggMTQ1YmJiMzBiNDFiLi45
OWZhZmYyODU2YjUgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9ndWNfcmVs
YXkuYw0KPiArKysgYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfZ3VjX3JlbGF5LmMNCj4gQEAgLTc1
Nyw2ICs3NTcsMTEgQEAgc3RhdGljIHZvaWQgcmVsYXlfcHJvY2Vzc19pbmNvbWluZ19hY3Rpb24o
c3RydWN0DQo+IHhlX2d1Y19yZWxheSAqcmVsYXkpDQo+ICAJCQkgICAgIGd1Y19oeGdfdHlwZV90
b19zdHJpbmcodHlwZSksIHR4bi0+cmlkLCB0eG4tDQo+ID5yZW1vdGUsDQo+ICAJCQkgICAgIEVS
Ul9QVFIocmV0KSwgNCAqIHR4bi0+cmVxdWVzdF9sZW4sIHR4bi0NCj4gPnJlcXVlc3RfYnVmICsg
dHhuLT5vZmZzZXQpOw0KPiANCj4gKwkJaWYgKHR5cGUgPT0gR1VDX0hYR19UWVBFX0VWRU5UKSB7
DQo+ICsJCQlyZWxheV9yZWxlYXNlX3RyYW5zYWN0aW9uKHJlbGF5LCB0eG4pOw0KPiArCQkJcmV0
dXJuOw0KPiArCQl9DQo+ICsNCj4gIAkJdHhuLT5yZXNwb25zZV9sZW4gPSBwcmVwYXJlX2Vycm9y
X3JlcGx5KHR4bi0+cmVzcG9uc2VfYnVmICsNCj4gdHhuLT5vZmZzZXQsDQo+ICAJCQkJCQkJdHhu
LT5yZW1vdGUgPw0KPiANCj4gCXNhbml0aXplX3JlbGF5X2Vycm9yKGVycm9yKSA6IGVycm9yLA0K
PiAtLQ0KPiAyLjQzLjANCg0K
