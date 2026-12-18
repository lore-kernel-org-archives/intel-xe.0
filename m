Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6102606A332
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 17:43:40 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OKdbNAgc
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A29710E77C;
	Fri, 18 Dec 2026 17:43:35 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E18E910E77C
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 17:43:29 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797615810; x=1829151810;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=8ez6qKE45ZYFF25+bB5TxfgcdnA0skquBFNnJfuYzG8=;
 b=OKdbNAgcLAONWpOlu3Za2q3f2uXeyS7+j0aTDVIOocFFMOhmUIjk9wCq
 zZNZmPSp1lAm8xxBBOGOgkQEsafiqKvtcW07by15C6BDOF2JlBqVPwgOs
 biIUHh27MaiG1lp7dVenxG/Zaal0WTrGmFd1fNOgp+8+n7NOLssp1W5GT
 KnTO1N9Q/cNXeerkG2YYqTIeDjEqkOLpUydqgCU9kqKwiRu7MCm5nUM/L
 MTewlXEbntUI2lBo/gD/gp1U3K1HULH2hsEjB/4H7qf+TDspexv045dkB
 U+RkQv/VmNLB4AhFy6SNKyoQ9fb+ibGyJbOh3kRUgnJD6vQEVOqdAFBXP g==;
X-CSE-ConnectionGUID: lT5zwKszSH6d7MlxuR45Lw==
X-CSE-MsgGUID: VJlc7OYDRk2BGMghVqOPLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6776643"
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; 
   d="scan'208";a="6776643"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:43:29 -0800
X-CSE-ConnectionGUID: 2vrhxG0LThadLETpDuYATQ==
X-CSE-MsgGUID: QfCRQGSPQneUpbdPR4VXQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,113,1794902400"; d="scan'208";a="20045603"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 09:43:29 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 09:43:28 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 09:43:28 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.58) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 09:43:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Xufupm+a7nLLXLioVcHS+F2+N8tnol4IYQ4B8wmY0rkRaYhOk644bDZGsIQcxqv/pxTDWp+wjddGAFIDUQ6vzWwY2EYcaEIaPPywbElyZ6Dl2Bin4FVuh7rSuBfH8oehhr15o2BINYsgLBOLLnkgsG/fFzEACC8v7ILxDbdvRe47TbqqPXs8bo3oWqJ42EzFYfgM1UiLfZsaV6LinzpcL+y4q3LUwy8hKTawEnxRG7ftMdn/3n3yjcpujnS1RKXGB7g9ZsbZksYTdqleggOxT9ICohB4dttfTxpi4kDkSsnScmhwiIU4YKsrYj/R0eW4rQwcg05o637WC5Jygg1LKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8ez6qKE45ZYFF25+bB5TxfgcdnA0skquBFNnJfuYzG8=;
 b=M35xVA1id5IMFg43l9IBftM8eOqm/BBxDALZvR+uf4jWepL3L+pgvZ8A1ARXx3fKonH11BA/qSucTpnJE8qjMR9EjKUqcC8y+Tc7eqVWN3BG2X5sGJfIAZGyHcZY+u+5Sj+7pY9PYic8vgL+KhY3LaXV7kKa2IKGeuP1No8hIS1XiITvaHmRUYfmvgbRTl7u8o6uMh+kcXBCJNpLqFbsn/TiQDOOfqz8Dm3nMQikGlijIGweT/UBC4Ksb6B+8hIAjnVUN+cGDk4gVBTHJofvBHnK7dAAVt4jpg8nJKpQsxIYktK3QTdxvXr/RB5/+FocZpSZwk+frr57TZM6UDQ2PQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by BL3PR11MB6531.namprd11.prod.outlook.com
 (2603:10b6:208:38e::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Fri, 18 Dec
 2026 17:43:17 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%3]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 17:43:17 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "Roper, Matthew D" <matthew.d.roper@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Yang, 
 Fei" <fei.yang@intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Brost,
 Matthew" <matthew.brost@intel.com>, "Sousa, Gustavo"
 <gustavo.sousa@intel.com>, "Ceraolo Spurio, Daniele"
 <daniele.ceraolospurio@intel.com>, "Nerlige Ramappa, Umesh"
 <umesh.nerlige.ramappa@intel.com>, "Lin, Shuicheng" <shuicheng.lin@intel.com>
Subject: Re: [PATCH 1/7] drm/xe: Drop redundant CONFIG_CONFIGFS_FS check from
 xe_configfs_debug.h
Thread-Topic: [PATCH 1/7] drm/xe: Drop redundant CONFIG_CONFIGFS_FS check from
 xe_configfs_debug.h
Thread-Index: AQHdjb0cJ3UPHeUcHkit20ydsMuIJLdh3KkAgAE2YgA=
Date: Fri, 18 Dec 2026 17:43:17 +0000
Message-ID: <3ab1609b626852155889f837663b31841d4539ac.camel@intel.com>
References: <20261217002505.916684-9-stuart.summers@intel.com>
 <20261217002505.916684-10-stuart.summers@intel.com>
 <20261217231222.GA6083@mdroper-desk1>
In-Reply-To: <20261217231222.GA6083@mdroper-desk1>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|BL3PR11MB6531:EE_
x-ms-office365-filtering-correlation-id: dff68f02-f337-47a0-5be8-08df5d2e6653
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|4143699003|56012099006|11063799006|38070700021|18002099003|22082099003|261009223027099003|261102123227099003|261021123027099003|261021121427099003|10067099003;
x-microsoft-antispam-message-info: h3Cy2t8Hc5Ln54ez1Tpa+nSOymwn/EZ2M8SPji050J4qvv3JF6zBoHHhhCmk5EAc7/u/DtOydW0lmOqoNVNhpRIiSyaOGwqO5RcI9BxSZgY5YU5Mocrm56nmo7Wgez/uP1TBBTvTo6NZep5XrnFGJzr0P5d2k8uI4gLKN1phOJpZn5Oa7IhR117miVJ8DyQOEhjVGuoULNdtjtN9xxp6YYGknAQOOzhlAq77T1JyCtS7FJnsYCLrZsH4BzME94qHoVhxBUISPA4AYVZUAMBQ1JKMNNmdYrDP9E6GYcOZpKuEvmurnwwO5QEY2NnnPcMeixVozDabWv+sGvf78UHOELpR0raFEOiKXZOu3eQ9Vl7KhwkSPh2u9UL+hHzok1W+Ce+zJn+3gaOO0w+nIzZg/Lz8LgpoFYIpD81KLSpJ68PqNwaybjlOB/99RV9hyAzACKzn99WSt4DX388rcqNvZDPvTQyz9b4mbKpsE+/Tw5rOqOZLjSdf0S8D2lL9DViGRz101UFyzDgDwhBPXLYHZYflhQmtARCbXjf945HXexO0yUg/cq8wR1XiC007R6V/c8IhjUMQHpLsTE/DpNgFQ/kVmg3x7LHLw/vpcludBhIW+VlfElKN2XzX0P6i1BcgySP6OFhJ14Y91rOzh8pnDw9mtdVyyzZ1Dheq0Dlos+hfyRukDX6IUVK9ZJ5fpHWOcn/IzE68Juj0XfFhwHa00AmobAjJDvYg0A15zu/MhpE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(4143699003)(56012099006)(11063799006)(38070700021)(18002099003)(22082099003)(261009223027099003)(261102123227099003)(261021123027099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?NGhWMllwSTdSYnduTGovM2FaeEFTRmdsd1RBVnFvVVUwUCt5NjZYSCtyR01H?=
 =?utf-8?B?MkoyRnc5VzRwdjYyMkZ4aWdsanMyNG8xOFRsNVk1N09PTDNmMUxqQzQ4Vi9M?=
 =?utf-8?B?VHVJcFVNdklYWnh3bDBteEcrUFNGYWgyakJTL2s4cC83UnBwSlJuREU3OC9W?=
 =?utf-8?B?bkx1eHJxVGhCZU5vUm5tM2JRa3lsYjRZNVhMc25MelBrMmdZU1orTGprSGoz?=
 =?utf-8?B?U3ZQLzE0UTI4WTQ4cTJnL1lYQTlmWTZqMlhYMHdGY0V4NHhObkJSVGZvWElJ?=
 =?utf-8?B?SVJlVEFGR0tTZENNZ2twN0hkL1pXWm5HZFE4bUJiUjltVEp1Qy9ZcjFpbnFI?=
 =?utf-8?B?ajRoMERJcGc1czV4Ulg1djdjZkNUYnFuZmsxTjl6aWoySEZMdkY2ek14WC81?=
 =?utf-8?B?RXQvYjFtL3R2NkcxSElNZklSNDlEOVA2bytCdVQzZzdKblEydWdubEpDQ3hX?=
 =?utf-8?B?ek1oZGF2ZTF0L3prdVZiSFJiVkVYRUNnZHpjVERYczJSbmVjNEFLbWIzS010?=
 =?utf-8?B?L3hibmpJY0gzWjd3czRvazA0UjFYY1VSSUFxa1lCSVZrc0VXaU9CMjN6V0NN?=
 =?utf-8?B?L0NhVGI3UzIwbWNzZDFKb1RHTUM0T3JxRWVUR0g0OFhrY0FyejZnanRKWGx2?=
 =?utf-8?B?bDhON29uVHlvOEFpWEtrSDJDS1IvaTIyam10cG93VDZpYythUUxpcWsrSVMw?=
 =?utf-8?B?ZGJvdmFZZkEybzV4YWREU1h3ZU05Q2FFTE5JS01IY2ZEdW9wZnJmS0FUNmNu?=
 =?utf-8?B?TEt2bXhobkZkWndEK1VaODFnenZWU3I0NytycmJOK01sRWY4aFJETG1EbDJh?=
 =?utf-8?B?MUdXclEyL0xoMFk0UXZzVFRTSkJRQkRlMnYxSlNta1ZtdnY0cWFRN1JyVmxB?=
 =?utf-8?B?YUQyNWtXUEtXa3JKbmk1UitTZE1VWGs4Zmx1UXJ6bUtkZXl1S2RIckcrZTMr?=
 =?utf-8?B?dEh2aHZrT0JFTnhCN3NOV1NYSnpyMkNlbFNhTW5GYkwwajhPWTlqUmdIbHAy?=
 =?utf-8?B?Z1VjTmluTmtGZHpHU1J2dTNvTXZ0cWFIVlpQclc2bkxQMWZZZ3lTSHN5T0dR?=
 =?utf-8?B?b2VmTWthbVhtUTZQVnlTQ0JNajI0WWdTQUhkcmZ0QUozUVhBdnlBYitVZ0Iv?=
 =?utf-8?B?ZVRMUllYQ1FyKzdkbTBqTjlWNEJaSWdwaFcxMTVLajJIWWNOTmRsYU51eDh6?=
 =?utf-8?B?N0p3S05mSWQrQ2hrMHJWMVIrVmN1dzR2UU10RHdROW9hUklQK0o3WjN5OVM4?=
 =?utf-8?B?Z0V1YzZnOG9aWHBIeEJUUEJmcjVWVE1IUjdLbXVWVkZ6OVF3S2JVUUZnZTNj?=
 =?utf-8?B?NDljRHVvM1dlNVhEeVpQek8rcHdTdnBZbWVDZ0E4bEZSbytpVGtpNHNYWnA4?=
 =?utf-8?B?MjhBVUxYLzcvNk9HOFIzcnpXWTh1RTFNOG1HQlluYlVPOHJ6Ri9ORnV2bUc4?=
 =?utf-8?B?ZFlxUnBlSUZtRXo0emJQdTJ0bHI4NzBwMk9Tam44QUFGL0s3L0dkSnR4ZWtN?=
 =?utf-8?B?dm81aDlvbVVsQWNsWFNRMHJJd1lwUUVPcGNJcFovcjJ2T1cxL1NHYzVKdzdk?=
 =?utf-8?B?OHJ4cHBSWi9KMUxxR3JVTEdoN0hJYnFxM3pQLzFWcWtHRFoyTVYzbHVBWERG?=
 =?utf-8?B?ODhKcVNvdjVtczI4RmpsUnp0Y1NQbjJqUVc5cHJoRkJDZ2RIUlQ0Z0xMR24w?=
 =?utf-8?B?UE1uSVdzWXNEWUhOeElSTW90dWpOamtEbWRGdWhOSFBYQkNlY3d1STc4QjVI?=
 =?utf-8?B?c3pqcmpwTXpCYzgzMzJpY2s1eEZzRGN0SjBUOWxXdVQ0a1o1QmNoeURoeFpJ?=
 =?utf-8?B?U1ZmUWpHZkxQTnROWnpZY054QkRZb0YyaUR0VmlEWkxNbFdFK2xVazZ5K0wy?=
 =?utf-8?B?WXlBSE1CTlFCUzNqVXh6NmVOVkRYNHlFUnpsUWV1WGIySWc2WUFJNzJ1aWo1?=
 =?utf-8?B?NFFyZUdRMUdlK1IrNzdPN3VKWE56RW5WSmRXbkxSOGQ1V0dnOWFQdWxnM0oz?=
 =?utf-8?B?ODFHQzdyNXpoZVQyMENYcFpzTUFqTUFkQ3o0WitQbEpERTByMUdBbVFlSnpN?=
 =?utf-8?B?KzlMYy9HeUNIaHVCQzMyVlhqcFRlNkRWZUE3Rjl6V0ExK0l1bFVlejFPem9L?=
 =?utf-8?B?ZHJUbWRKVDFNbkloL0dRYVVIYWJwUC90K2RLVDM3azNCQWNLbGNGaUU0eWp3?=
 =?utf-8?B?aXNzYjBRaDMxNGFRUFJkQzhZVFJ3dlg1aVptMnBkQjg2RUl2UldqMjRCbjJi?=
 =?utf-8?B?YURDV1dWdVl0MU81VmFtRTNXdCt2UXlOTEJLVHdnbDZtNVhRTHNjYUovMnBV?=
 =?utf-8?B?d1l5OW54TjdIb0FjcERyY243WlNUem9ENWM2bS9PcXdSR1oxN2VEYjA1Z3Nl?=
 =?utf-8?Q?qyAPlJL26e93isng=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <34771D7711505344A3284545983AD8D3@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: n9zx1C1I2HtLkR7lFUq0uguisO/mVjQpqp1E+OwuMyLZN600VGtllUtCBlHgjZNV7tIuhh8Myrme78WrX/+cmYpP9moT+S31sJ6hT00Evt2xQvkZQnWiPrnmbk6lScats/BPHAXkI7KaPLTa2lZs9ihQFvAFw6oLLqOFVrN/qXBrlTacPBO8dJaD8ipY9yCMxyMjh0gy3OB23XGWlWjyhG5C+u8Co6d+f8D2OtfINGSc2Lx5bym4CgmDA7597xGQtjZSSTYKo01pqQLOW2kDxzFZAfxeZl0YS6uNq2vKDFVsRQkSkLIPy8S/8OD6Mn7e8SlhZP5aCJYtlhVI8PVB6g==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: dff68f02-f337-47a0-5be8-08df5d2e6653
X-MS-Exchange-CrossTenant-originalarrivaltime: 18 Dec 2026 17:43:17.6284 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: oJHx45RRzgPjUIrT1QQoNY+lLVX3a9bLCHbMKnZ0jwBx9wKzc9q4EaUi8uxyeik6kzGx6CanoHshrqCxXtzCO6xUqb3X6RNmzr0Mnlsov04=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6531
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

T24gVGh1LCAyMDI2LTEyLTE3IGF0IDE1OjEyIC0wODAwLCBNYXR0IFJvcGVyIHdyb3RlOg0KPiBP
biBUaHUsIERlYyAxNywgMjAyNiBhdCAxMjoyNTowNUFNICswMDAwLCBTdHVhcnQgU3VtbWVycyB3
cm90ZToNCj4gPiBEUk1fWEUgc2VsZWN0cyBDT05GSUdGU19GUywgc28gY2hlY2tpbmcgQ09ORklH
X0RSTV9YRV9ERUJVRyBhbG9uZQ0KPiA+IGlzDQo+ID4gc3VmZmljaWVudC4NCj4gPiANCj4gPiBG
aXhlczogNzk0M2Y4NGJkZmNmICgiZHJtL3hlOiBBZGQgYSBuZXcgZGVidWcgZm9jdXNlZCBjb25m
aWdmcw0KPiA+IGdyb3VwIikNCj4gPiBTaWduZWQtb2ZmLWJ5OiBTdHVhcnQgU3VtbWVycyA8c3R1
YXJ0LnN1bW1lcnNAaW50ZWwuY29tPg0KPiANCj4gUmV2aWV3ZWQtYnk6IE1hdHQgUm9wZXIgPG1h
dHRoZXcuZC5yb3BlckBpbnRlbC5jb20+DQoNClRoYW5rcyBmb3IgdGhlIHJldmlldyENCg0KPiAN
Cj4gPiAtLS0NCj4gPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdmc19kZWJ1Zy5oIHwg
MiArLQ0KPiA+IMKgMSBmaWxlIGNoYW5nZWQsIDEgaW5zZXJ0aW9uKCspLCAxIGRlbGV0aW9uKC0p
DQo+ID4gDQo+ID4gZGlmZiAtLWdpdCBhL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9jb25maWdmc19k
ZWJ1Zy5oDQo+ID4gYi9kcml2ZXJzL2dwdS9kcm0veGUveGVfY29uZmlnZnNfZGVidWcuaA0KPiA+
IGluZGV4IDVmOTM4NDUwYWVkMi4uNzYzNmJkMDE4N2QzIDEwMDY0NA0KPiA+IC0tLSBhL2RyaXZl
cnMvZ3B1L2RybS94ZS94ZV9jb25maWdmc19kZWJ1Zy5oDQo+ID4gKysrIGIvZHJpdmVycy9ncHUv
ZHJtL3hlL3hlX2NvbmZpZ2ZzX2RlYnVnLmgNCj4gPiBAQCAtNSw3ICs1LDcgQEANCj4gPiDCoCNp
Zm5kZWYgX1hFX0NPTkZJR0ZTX0RFQlVHX0hfDQo+ID4gwqAjZGVmaW5lIF9YRV9DT05GSUdGU19E
RUJVR19IXw0KPiA+IMKgDQo+ID4gLSNpZiBJU19FTkFCTEVEKENPTkZJR19EUk1fWEVfREVCVUcp
ICYmDQo+ID4gSVNfRU5BQkxFRChDT05GSUdfQ09ORklHRlNfRlMpDQo+ID4gKyNpZiBJU19FTkFC
TEVEKENPTkZJR19EUk1fWEVfREVCVUcpDQo+ID4gwqBzdHJ1Y3QgY29uZmlnX2l0ZW1fdHlwZTsN
Cj4gPiDCoGV4dGVybiBjb25zdCBzdHJ1Y3QgY29uZmlnX2l0ZW1fdHlwZSB4ZV9jb25maWdmc19k
ZWJ1Z190eXBlOw0KPiA+IMKgI2VuZGlmDQo+ID4gLS0gDQo+ID4gMi40My4wDQo+ID4gDQo+IA0K
DQo=
