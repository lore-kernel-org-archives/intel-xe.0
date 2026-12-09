Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 14165606A680
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 19:01:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TGqID8QF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D53E8112579;
	Wed,  9 Dec 2026 19:01:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 188D4112576
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 19:01:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796842880; x=1828378880;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=a/LEb2nOkcjNRNOxQH9Cx7QgYMPEjT86bOsPpWIRUtw=;
 b=TGqID8QFxXG+gSq+w+2ySPiF6sGfBu00L+68feRcI6gTFxgOz3P5M5Ou
 g8PHBHeAzjx97JF+6gTNCsrH6CkBHr4nOWsC8i3/OHoOpdqt+Q4WsR1Q6
 1bBf2NAVioBAf2UCZS6U5hndlegkRi0tt07vRATNEoXBJD45o8mIvrWSI
 46XFmTfZMd/HViGV+avv1cy+d1Ua4axb57qoMfMcfk0R1jn2j8STAP/ln
 NMvxPOMP+stJG3Kau0EoSw0zm9BgtztZz8IRqJ8pRmuI2zRplDchsrC4b
 ZyN9VwVxJdYLFjvyVsqT9FefgL7ksFZo1hc3Xp57wP6DzUFlBS0Buu2jJ A==;
X-CSE-ConnectionGUID: WQq8oFPfTKCfpAdOWJ8bsA==
X-CSE-MsgGUID: pDd7OvCTSgCxPCZRcfZalA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5871031"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5871031"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 11:01:14 -0800
X-CSE-ConnectionGUID: Vqtl6juYQZ2OkKlVaV+BgA==
X-CSE-MsgGUID: CBXHOI2+S6amHzs4KA8CiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15259858"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 11:01:14 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:01:13 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 9 Dec 2026 11:01:13 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.43)
 by edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 9 Dec 2026 11:01:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=CTLtggyZHq4qnIZQQwK7tkCMoo++3NJ7w9CXHsbZDx6VLhZZtZY+J4WKNIjZrG9JdEti1Vw9IA6GGLlcMtmJSsyz1pa5JvyvdrSQKjrSulDQJHdBf445YUqEBCGonY1+6zj/Gjs6HLi6kUdEbYFSvo9pZm80BH9akEJxRdSUBtSntyQc7vmLni21vaGcvrdiCO85jtEnkJ7rhvYJurlyMy+BVol2rhh+sBJ75R+WCw7r1i6XhdHYsmaofdV4cHT2V0TzI2pTZ7E/5Unih/78K2bxYVA4zPVVErutOSPkZnMrq4kui0wzkO2NsD9EOHAeC/HbM5NyEqTRTeF2k6yvKA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=a/LEb2nOkcjNRNOxQH9Cx7QgYMPEjT86bOsPpWIRUtw=;
 b=nbmS0k6CfUtKLVzmcBLs4ojgGarc0TbV0tCQxld2iyQdhhuS1s/Oy4CQnkTQxeP9R3lR1+/F3GMBfaqSlDZ5TJ6+IBUGe4F+54CRlcxVQ96qNr97AYz6e2b2CFpKOWwlStGTU5rYH2HvvNmHl4CE00IiKWeUP0gTYzqr/grJySYmM9ivJvQMHKph8R40e3dGplZvLdykG4Dhf9jGqxy0bWWp2dZZl3cwoVPDG916q38R/xA5aINCED6k03Afc170g75gNvQbTMvbzfnxRdnKUJ83KyDpF7kMOde7/LJYVl4iBPr+qqHFl/YgpkETA6u3Z5G9R3iVA481HymMoeS+gQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by LV2PR11MB168872.namprd11.prod.outlook.com
 (2603:10b6:408:412::18) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Wed, 9 Dec
 2026 19:01:08 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0709.009; Wed, 9 Dec 2026
 19:01:07 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Ghimiray, Himal Prasad" <himal.prasad.ghimiray@intel.com>
CC: "Brost, Matthew" <matthew.brost@intel.com>
Subject: Re: [PATCH v2] drm/xe/guc: Restore TDR timeout when resubmitting jobs
 after GT reset
Thread-Topic: [PATCH v2] drm/xe/guc: Restore TDR timeout when resubmitting
 jobs after GT reset
Thread-Index: AQHdglLvuJ0k6slRaEamGaB2bA12ObdVGqMA
Date: Wed, 9 Dec 2026 19:01:07 +0000
Message-ID: <0523fcae70a905da939cba39d556c0090a4122c1.camel@intel.com>
References: <20261202115201.3232012-2-himal.prasad.ghimiray@intel.com>
In-Reply-To: <20261202115201.3232012-2-himal.prasad.ghimiray@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|LV2PR11MB168872:EE_
x-ms-office365-filtering-correlation-id: 0c107429-2630-4df6-75b6-08df5626c823
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|366016|23010399003|376014|1800799024|22082099003|18002099003|38070700021|56012099006|10067099003|261022075727099003|261022105027099003|261026140227099003|261026121527099003|261021121427099003|261028144727099003|261021123027099003|261102123227099003|261009223027099003|11063799006;
x-microsoft-antispam-message-info: +q8Pb1fvcdy9jtJa4DsDLPos8D1x6LmpBrQlhFQiruIvZF4hIu2V4KEZBt8Ee8GwW5NHtWgbvptV+gkAeIQbngQhFHjEVQZ+rsb+c74UlHeeBzn7xQv9p5HA99GDyP+fl7vwV7TfhXD08IkvyyC7958xqYOXGRecy2sQEuXxAIbd78RaJFfiykdX7c0RTcG3nmirPL+Ln6M5F8OAw4ti956QTAAUvUro9cTqQjCD8kD98DLOuh3YxTqlrkC5hCQbgdQeig4B61gaEZ6wBwvOFt42xu+1ek/wsvyEqaHe9ziZtQyyqJJPxXrRS7KkYjW2fUo5lkxpy8TovRxGQf7qbRVo+bnuqRgEEDEpGVm+QOou1zLmprcCjM2MivFlnzYVIRZHHWBRSaB6dzQMrRw8SXswJTYTe8uLhu5JsCt8gpVFCGkTyS8uJKGZibhf2eDfGhxVgbX6limUaUwnoKftbXV8QU00knO9pRtXZp4wmGf+cxboHjZeaNlvavKKKrvQwdry5WSkMxEWdC48pkqoeuyG1KHRpBnMC0nXtn7hVRCdHiQBWZyEgA3GymSr90qFbS/CLqd6nj7Ez63w18DkIwMhsb7BICqXNr7hYDEb2vbVGX88ShrwrnjILG9vOfOK+6LHZOuSpUO6gv2WXwAcJ24F/8lhjrFZUO1Ar4o90weu59KCsNT6yFK97ppn1tcQypFZHcG7zs4pLoqmzqyYPUpR9BmXPEoa82RxGW5/9UM=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(376014)(1800799024)(22082099003)(18002099003)(38070700021)(56012099006)(10067099003)(261022075727099003)(261022105027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261028144727099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?d0FmSERUVE4yb3BrYXlPcVh5YXVDaC96SSsyUzRaeUdTUEFublhoVDF0V3J5?=
 =?utf-8?B?c0k0WFNneXZPMitlUFBNeUxrb20ranArR01zWmRQTXpnTFZwZUQ3ZHloZU1k?=
 =?utf-8?B?ZHlqS0FMT3BXWHVLN0d5Vy9IQ3g5VzYxWlF0RnlkSXIrUEtTZVdWYzRtbFhG?=
 =?utf-8?B?SlVJOTZmVDdTN2tkcnZuajl3N24wN1ZQaTBQUytjYnprNTFIeWFQMm1zSVFt?=
 =?utf-8?B?YXlKOW1WVUVndis5VHpwTk41MkRtTnpNNXJWazVJWE1xT2pLakJ1aWdtMjdw?=
 =?utf-8?B?TG5LbkZHSmp5MEhPdThiTHFJamhiT0dHT0JjYnpXT1Brb1J2b2RLZ0NvNlJs?=
 =?utf-8?B?cFdzelVzTWFNY25mRDBnSXBkSHVrR2s4bHhsYnBMTUhydFBpWEhKRWZCUTJr?=
 =?utf-8?B?c1l5RnNDS1ZsSW9aSUtCNFBtcDB4OUM2dHRlTE5ZQlBrSU1lVWJpMWdjcmlW?=
 =?utf-8?B?cXlmdlU1aXJLM1VDbWFjM3kwdDI1NDlRUHIvNGVkeFFKaE5nTldQb2ZEUWox?=
 =?utf-8?B?Q2tsSTNIZjZwbkV1YjBRakZKSlRNc0haWG5KY3JpUkxFU3kxbUs2RXVVcEJH?=
 =?utf-8?B?cUl2WHZNRWoyUSswZ1VsVXhXbkRrWFdjTjFQT0pDYlFZZUtlREY4SUFxMkta?=
 =?utf-8?B?UE1raHNxUjZ4bnBncXBhN3ZLZmlkdjRzb2R6eTlZakxObitrTFJYSlRxWDM1?=
 =?utf-8?B?T1JvQXd0b1JXb1d5ZkZyMzcvQU5mdmlMYTZPUnZDb1VIaEtibmxRY1R5L2Iy?=
 =?utf-8?B?U3U4TVAxRDJkME1Mb2laM2J2RTdoM2trOGpRd0xBT0RqcjlyV0tnamRVdWNh?=
 =?utf-8?B?a0NUcFJDVWp4Qys2c2ZIR2tSMlFHTWp4ZHpNMnpTNVFJYWFuOE9rTlg3eHRC?=
 =?utf-8?B?S1lIYkRIR1pBeXYzNkFWTDJIREkyV29VOFlMVmUwbGRzZ1IybWg2U1c4Ykkx?=
 =?utf-8?B?V0ZJekdnZ1NTcWxMVXFrK0tyT2tmTTE1dWpkNG1IYkRSTXhQTHZZNXNoTTd6?=
 =?utf-8?B?YjdaL1ZCSHM1Z0lPYnI4ZXl6c1N0M1hTNHZ5Z2NYWGprdk5CQms1czEyVHE3?=
 =?utf-8?B?QlZpVXVUemprL09FR0FpekFOM21yOTFSSFFZK1A1YzkwYVJDcDFmWFZCbG93?=
 =?utf-8?B?Q24yQ0VpVGV1VGdHQURhbGhIY1ZzV3RBR1lRVjJ4Q1ExQjBIbnE2a1lDVHRa?=
 =?utf-8?B?aDlHZGhlNlBDK2xaRjUvbWFTeHNNSGFEd2JuSFpybFhUUFhPQUwvOW0rbzA2?=
 =?utf-8?B?V1FWQndFM3poNERuMDRjNitJelB2eXNMYXQ1ZFdONEdGZE5QK0hHeHZWaDdI?=
 =?utf-8?B?c1J2akRTZzY0RG5Kd0tQV1hHL3lBVUp2c2tqSHFlQWhjNHE3NW1taHNMN2hR?=
 =?utf-8?B?aDVhNHpRSW1HOC9oN1NyWHRHRXQ1eDZiaWNEd2tPdGJIdWFOMFpOai80K09n?=
 =?utf-8?B?cWRGRGtyTGgrR015dzIrSkVKaUN0U1RiMVZVbHBzVThaQ0FET3htRytUSGo5?=
 =?utf-8?B?UlJSZlh2bC90RG8wYW1BNUdnRTlsaDRHdlIyT212YTVVUi9VeFZHR3pRanRR?=
 =?utf-8?B?Z0F4NURIMEFEdjQ1dEU4dFBVL3RpdjIyNjBrRmNxV0FSYWxiaVR1NXNGdVl4?=
 =?utf-8?B?S0RQQjZiaWd3UkZpUGxFLzNwaUR4b1ZudGUvWDJkUkI5ejl6SlVvWitIYk1J?=
 =?utf-8?B?d004SHVGdUFNM0lEOENLenJIL0ZhekZxODFvYURqTHpaaW5BYStWSmVicHJu?=
 =?utf-8?B?SWtydG8reWtLMkpzQ0oxM3p6ZmtYTWtWemF4UGpGZXY1NU5WTElZS2dsTHlo?=
 =?utf-8?B?Y1Zidm1vYVpLamIyR3pqZ0tRUDZEUnZMYW1WeGdPd0hDc04xQkhTTUR1Qy9L?=
 =?utf-8?B?bXZRTEh5OEpXSmZWNHltcjdRYm5BZU4xZUxNOVR1NlJQckJMV3o5OXljdVFT?=
 =?utf-8?B?VjRpanFTQ2FvK1dzYjgrNkJIV29VMHl4bGgvcE9laEs0V0toQ1h0KzF6bTNu?=
 =?utf-8?B?OVY4NFo5QVBVaFRMTkFGVGZOTXVxZ3dLaERxTmp0dXc0WHFkZGhISEhuVlpp?=
 =?utf-8?B?U1FkTG1TMXUvMEQ0ME00YmNIei8ySHMzSDl0RThyQjdoVnMweWhOK3V2RUE4?=
 =?utf-8?B?VUpoVHBNWEkwRFFNTi83QzJhUVlsaVVzeThKd1pHQzRaMDN3SEhXdjFCK1JH?=
 =?utf-8?B?c0lIdDFmQnZNQ2hoamozeEdvUllycEllaEsvZ3VlQy82cVlyYTV0VGp5OU5l?=
 =?utf-8?B?Z1haQ251UWhaK0NxVng2VS9oaEdMRVNLWTJQcXFrU1FGOEFLWGhxdlpHZmpS?=
 =?utf-8?B?L1MrL253Q01VNTBiVXd6anFGbEcvU3pkS2l5Ri92ZDZGV2FLWVB1RHpvWEgx?=
 =?utf-8?Q?KChFGRtaaH21tqU4=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <A719211E8DC54441940CC4FA2C6D45AC@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: H9pmTr9JNSp1kcQT7/r7uYd7BpdbMa314k+hKLv1QtNtXsNbOA7MIL6qH62WyoDm2sIi3hsl1+A9l21bYqsXRVUMACTyN4yh7X0QlV1JsimT5BSOzS5QEqHtfHIiE5zIQVlnR1YHSIgAvBfPi8/pd86NaTbbXXoGBtTlixFUbFl9lPJgTnhJ1OfEAqaIxX1NEJU4qMxtA9uOgXk7EY0bk8rE/ICXwgjdiL7rdyvHMsP8hQ4XudeenUzkKh5P6LexjZfqSo5NW9Geq1dZoRRKqaHfSBOPuh/aZYLVupKAg7Z//UKtZqugJMUIkwTORUQXrNZRDV4dpQ4/dmU4wQ1L9w==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c107429-2630-4df6-75b6-08df5626c823
X-MS-Exchange-CrossTenant-originalarrivaltime: 09 Dec 2026 19:01:07.6118 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: /md9c09rRWJ+ggI+oaTnGdivCT0uquSrAEfm+854oQhlYXSONcl5S13LXkIYFfZAS4Li7NVUgVXUFHfcrx4k3QVj4aEfTUmGGclo0BWjDTE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV2PR11MB168872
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gV2VkLCAyMDI2LTEyLTAyIGF0IDE3OjIyICswNTMwLCBIaW1hbCBQcmFzYWQgR2hpbWlyYXkg
d3JvdGU6DQo+IHhlX3NjaGVkX3Rkcl9xdWV1ZV9pbW0oKSBwZXJtYW5lbnRseSB6ZXJvZXMgdGhl
IHNjaGVkdWxlciB0aW1lb3V0Lg0KPiBLZXJuZWwgcXVldWVzIHN1cnZpdmUgYSBHVCByZXNldCBh
bmQgaGF2ZSB0aGVpciBqb2JzIHJlcGxheWVkLCBidXQNCj4gdGhlDQo+IHRpbWVvdXQgaXMgbmV2
ZXIgcmVzdG9yZWQsIHNvIHRoZSBURFIgZmlyZXMgb24gdGhlIHJlcGxheWVkIGpvYg0KPiBpbW1l
ZGlhdGVseSBhbmQgYnVybnMgaXRzIHJldHJ5IGJ1ZGdldCwgZXZlbnR1YWxseSB3ZWRnaW5nIHRo
ZQ0KPiBkZXZpY2UuDQo+IA0KPiBSZWNvbXB1dGUgdGhlIHRpbWVvdXQgZnJvbSB0aGUgcXVldWUn
cyBzY2hlZF9wcm9wcyBiZWZvcmUNCj4gcmVzdWJtaXR0aW5nDQo+IGpvYnMgb24ga2VybmVsIHF1
ZXVlcy4gT3RoZXIgcXVldWVzIHRoYXQgaGFkIHRoZWlyIHRpbWVvdXQgemVyb2VkIGFyZQ0KPiBi
YW5uZWQgb3Iga2lsbGVkIGFuZCBhcmUgbm90IHJlc3VibWl0dGVkLCBzbyBsZWF2ZSB0aGVtIHVu
dG91Y2hlZC4NCj4gDQo+IHYyOg0KPiAtIGF2b2lkIHhlX3NjaGVkX3JlaW5pdCgpLCB3aGljaCBp
cyBub3QgYXZhaWxhYmxlIG9uIHN0YWJsZSBrZXJuZWxzDQo+IChSYWFnKQ0KPiAtIFJlc3RyaWN0
IHRoZSByZXN0b3JlIHRvIGtlcm5lbCBxdWV1ZXMgc28gaXQgY2Fubm90IGNsb2JiZXIgdGhlDQo+
IMKgIGltbWVkaWF0ZSBURFIgb2YgYSBjb25jdXJyZW50IHVzZXJzcGFjZSBraWxsIChTYXNoaWtv
KQ0KPiANCj4gRml4ZXM6IGRkMDhlYmY2YzM1MiAoImRybS94ZTogSW50cm9kdWNlIGEgbmV3IERS
TSBkcml2ZXIgZm9yIEludGVsDQo+IEdQVXMiKQ0KPiBSZXZpZXdlZC1ieTogTWF0dGhldyBCcm9z
dCA8bWF0dGhldy5icm9zdEBpbnRlbC5jb20+KCN2MSkNCg0KUmV2aWV3ZWQtYnk6IFN0dWFydCBT
dW1tZXJzIDxzdHVhcnQuc3VtbWVyc0BpbnRlbC5jb20+DQoNCk1hdHQgeW91IGhhZCByZXZpZXdl
ZCB0aGUgcmVpbml0IGNhc2UsIGFsdGhvdWdoIHRoZSBzYXNoaWtvIGZlZWRiYWNrDQp0aGVyZSBJ
TU8gbWFrZXMgc2Vuc2UgdGhhdCB3ZSBzaG91bGQgcmVzdHJpY3QgdGhhdCB0byBrZXJuZWwgY29u
dGV4dHMNCnRvIGF2b2lkIGEgcmFjZSBpbiBleGVjIHF1ZXVlIGtpbGxpbmcuDQoNCkFuZCBvdGhl
ciB0aGFuIHRoZSBvdGhlciBmZWVkYmFjayBhYm91dCBiYWNrcG9ydGluZyB0byBzdGFibGUga2Vy
bmVscywNCnRoZSByZWluaXQgY29kZSBhbHNvIHRhbGtzIGFib3V0IGRvaW5nIGEgbGl0dGxlIG1v
cmUgdGhhbiBqdXN0IGJyaW5naW5nDQp0aGUgdGltZW91dCBiYWNrLi4uIHdlIG1pZ2h0IHdhbnQg
dG8gZG8gdGhhdCBoZXJlIHRvbywgYnV0IGl0IGRvZXMgbWFrZQ0KdGhhdCBhIGxpdHRsZSBtb3Jl
IHJpc2t5IHdoaWxlIHdlIGNsb3NlIG9uIGV4YWN0bHkgdGhhdCBsb29rcyBsaWtlIGluDQp0aGUg
ZHJtIGxheWVyLiBJTU8gd2Ugc2hvdWxkIGJlIG1vcmUgdGFyZ2V0ZWQgaGVyZSBsaWtlIHlvdSdy
ZSBkb2luZyBpbg0KdGhpcyBwYXRjaCBmb3Igbm93LiBXZSBjYW4gYWx3YXlzIG1vdmUgdGhpcyB0
byBkcm0gaWYgd2UgZGVjaWRlIG9uDQpzb21ldGhpbmcgdGFyZ2V0ZWQgdGhlcmUgYXMgd2VsbC4N
Cg0KVGhhbmtzLA0KU3R1YXJ0DQoNCj4gU2lnbmVkLW9mZi1ieTogSGltYWwgUHJhc2FkIEdoaW1p
cmF5DQo+IDxoaW1hbC5wcmFzYWQuZ2hpbWlyYXlAaW50ZWwuY29tPg0KPiAtLS0NCj4gwqBkcml2
ZXJzL2dwdS9kcm0veGUveGVfZ3VjX3N1Ym1pdC5jIHwgMTIgKysrKysrKysrKy0tDQo+IMKgMSBm
aWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pDQo+IA0KPiBkaWZm
IC0tZ2l0IGEvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d1Y19zdWJtaXQuYw0KPiBiL2RyaXZlcnMv
Z3B1L2RybS94ZS94ZV9ndWNfc3VibWl0LmMNCj4gaW5kZXggM2I4YzBlODRkNjMyLi5iMjk1ODRi
OGNjMTEgMTAwNjQ0DQo+IC0tLSBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9ndWNfc3VibWl0LmMN
Cj4gKysrIGIvZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d1Y19zdWJtaXQuYw0KPiBAQCAtMjE1Miw2
ICsyMTUyLDEyIEBAIHN0YXRpYyBjb25zdCBzdHJ1Y3QgeGVfc2NoZWRfYmFja2VuZF9vcHMNCj4g
eGVfc2NoZWRfb3BzID0gew0KPiDCoMKgwqDCoMKgwqDCoMKgLnByb2Nlc3NfbXNnID0gZ3VjX2V4
ZWNfcXVldWVfcHJvY2Vzc19tc2csDQo+IMKgfTsNCj4gwqANCj4gK3N0YXRpYyBsb25nIGd1Y19l
eGVjX3F1ZXVlX2pvYl90aW1lb3V0KHN0cnVjdCB4ZV9leGVjX3F1ZXVlICpxKQ0KPiArew0KPiAr
wqDCoMKgwqDCoMKgwqByZXR1cm4gKHEtPnZtICYmIHhlX3ZtX2luX2xyX21vZGUocS0+dm0pKSA/
DQo+IE1BWF9TQ0hFRFVMRV9USU1FT1VUIDoNCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoG1zZWNzX3RvX2ppZmZpZXMocS0+c2NoZWRfcHJvcHMuam9iX3RpbWVvdXRfbXMpOw0KPiAr
fQ0KPiArDQo+IMKgc3RhdGljIGludCBndWNfZXhlY19xdWV1ZV9pbml0KHN0cnVjdCB4ZV9leGVj
X3F1ZXVlICpxKQ0KPiDCoHsNCj4gwqDCoMKgwqDCoMKgwqDCoHN0cnVjdCB4ZV9ncHVfc2NoZWR1
bGVyICpzY2hlZDsNCj4gQEAgLTIxNzksOCArMjE4NSw3IEBAIHN0YXRpYyBpbnQgZ3VjX2V4ZWNf
cXVldWVfaW5pdChzdHJ1Y3QNCj4geGVfZXhlY19xdWV1ZSAqcSkNCj4gwqDCoMKgwqDCoMKgwqDC
oGZvciAoaSA9IDA7IGkgPCBNQVhfU1RBVElDX01TR19UWVBFOyArK2kpDQo+IMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgSU5JVF9MSVNUX0hFQUQoJmdlLT5zdGF0aWNfbXNnc1tpXS5s
aW5rKTsNCj4gwqANCj4gLcKgwqDCoMKgwqDCoMKgdGltZW91dCA9IChxLT52bSAmJiB4ZV92bV9p
bl9scl9tb2RlKHEtPnZtKSkgPw0KPiBNQVhfU0NIRURVTEVfVElNRU9VVCA6DQo+IC3CoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoCBtc2Vjc190b19qaWZmaWVzKHEtPnNjaGVkX3Byb3Bz
LmpvYl90aW1lb3V0X21zKTsNCj4gK8KgwqDCoMKgwqDCoMKgdGltZW91dCA9IGd1Y19leGVjX3F1
ZXVlX2pvYl90aW1lb3V0KHEpOw0KPiDCoA0KPiDCoMKgwqDCoMKgwqDCoMKgZXJyID0gYWxsb2Nf
Z3VjX2lkKGd1YywgcSk7DQo+IMKgwqDCoMKgwqDCoMKgwqBpZiAoZXJyKQ0KPiBAQCAtMzE1Nyw2
ICszMTYyLDkgQEAgc3RhdGljIHZvaWQgZ3VjX2V4ZWNfcXVldWVfc3RhcnQoc3RydWN0DQo+IHhl
X2V4ZWNfcXVldWUgKnEpDQo+IMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgDQo+IHhlX2xyY19yaW5nX2hlYWQocS0+bHJjW2ldKSk7DQo+IMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoH0NCj4gwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgwqDCoMKgwqB9DQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAvKiBP
bmx5IGtlcm5lbCBxdWV1ZXMgc3Vydml2ZSBhIFREUiB3aXRoIGEgemVyb2VkDQo+IHRpbWVvdXQg
Ki8NCj4gK8KgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoGlmIChxLT5mbGFncyAmIEVYRUNf
UVVFVUVfRkxBR19LRVJORUwpDQo+ICvCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoMKgc2NoZWQtPmJhc2UudGltZW91dCA9DQo+IGd1Y19leGVjX3F1ZXVlX2pvYl90
aW1lb3V0KHEpOw0KPiDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoHhlX3NjaGVkX3Jl
c3VibWl0X2pvYnMoc2NoZWQpOw0KPiDCoMKgwqDCoMKgwqDCoMKgfQ0KPiDCoA0KDQo=
