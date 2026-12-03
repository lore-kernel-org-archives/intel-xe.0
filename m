Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AFD19606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 23:19:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=URcjERkR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 771E810EB3C;
	Thu,  3 Dec 2026 23:19:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A70BF10EB99
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 23:19:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796339957; x=1827875957;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=CPM0JIzLfhz4uWDFGfIn48U2nC+bj3tGrXw7j+Bn0rg=;
 b=URcjERkRNkwlWvqIISS8r8u1uxq4cCz4RPbkeTIB/1u2Nwe/fUmRcvWA
 2tzGeibU5LTHwvcQ/2WNKeAhZSsYJdpP11xXLOuFzILv5bmcQSmeZKlTg
 XMka2HmnWJR9Q/ziOrUPjOcgvQoqWxfO5/3LTX+VLeJGGzHID2no8yjC3
 9uTTWEOdFJKFrF321+oKjXnNVtQw6T4khNMfCwvU1TfJjqrugzhB47X3/
 xUDtxJz1mYm2CVQZRMdl83DyCvKaLWd93M9MlTiQNOF656ZQN4JQllAMK
 nKbdVHEw1IvoIZZuN7SraxRUXiAtH/dF8wADymMXEMMA+vhHY+Fo3rhZE g==;
X-CSE-ConnectionGUID: 0J6FLJqcSie2ioIFTBdsbw==
X-CSE-MsgGUID: 04ANsYQrS/OvVfjEltUdkQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5420039"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5420039"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:17 -0800
X-CSE-ConnectionGUID: Zavr4wVeSu6nE532hHDmTw==
X-CSE-MsgGUID: bjpdUoEpTaKz3ydMaFHaNw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14307189"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:19:17 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:15 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:19:15 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.40) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:19:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jp7ANiTxS+x3sV2qhmoELfxmv+jXEe9eq6C3ajDOjsJJ98dlOc4ZrQGpRUILsVDb8S0x8HYunK71QkRPLv2ggM/zH+rEhNmRzaFvJc785xqn+FemF0moCHmfj1uRMOnYhoFWXOq8/fwGzLzVKXzvdb2Uc9lmNRagFovDaEN1t+Vgh+5x+YjFsPTOYs4LfsyfwiYfK2djvVx7cMJc4nSzAiG2x/NSrxfqyrvrnxNza6Vz6p+wxEt2Op0+wwauM2IweZkeSiXokRfK0CDrQ3Huul7ExLLzydDRgAIMhw/0Srr4/F71hOgsMrhGirvWTIkD3fimLGrKgZjp8fAW3m2X3Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=CPM0JIzLfhz4uWDFGfIn48U2nC+bj3tGrXw7j+Bn0rg=;
 b=y7ZdxEVGXWDCHx8PASPZyFZHLx4p/WqmV08WAIdy8xqDppwKD1TXwF7M+2RIQnc+3+BmjbaCdChHtHuPEnaAy2uZd/0sfU0V5kN6xKLnGnAvkNI5BPsKjNtyE7bSF4J5pl6X1wINlB4BXkwsajy46OELzsygj5VykKrIV9XuzD2bvmWflCYDsjIkdnZIRAr/pSzzp3G3uGYujBkGxBPP4yPsSqnCVGxW9qbxI2bumG1umxJ21dH+OT2lVo7g0ApSSRlx14ZX8wlhoElhojNxl7Y/qZi73i9pKX7giKYJTAvtim/cdkR0rEUAPtwL+ma008ifqHN8sV6KES8wzhie9w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB5117.namprd11.prod.outlook.com (2603:10b6:a03:2d0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:19:12 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 23:19:11 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Varun Gupta <varun.gupta@intel.com>, Matt Atwood
 <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v3 4/5] drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV PF
Date: Fri,  4 Dec 2026 00:18:34 +0100
Message-Id: <20261203231835.437637-5-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203231835.437637-1-piotr.piorkowski@intel.com>
References: <20261203231835.437637-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0339.eurprd04.prod.outlook.com
 (2603:10a6:10:2b4::18) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB5117:EE_
X-MS-Office365-Filtering-Correlation-Id: 5fc4fd5a-c22c-4dc3-82f6-08df5193d6de
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: XCvWYUVNv5zo7gfRnl9HUU2C3oNXrrTXpHv9NAuGLCREWXQ9NiZ2Jg9odkCCOTVICeYcTiY5GTp23fT34JYCl8nG9gyFx1XvY+sygp7bmLpeqSb6sIGJYrUg/2UKYbf7PWpZqIAIBfiHc4HLt4DwRqB//ukc1ptN+HQAUakHZdk6Lvft8ZbmdIlIeKAy8WbK+2PZJR/IE9owTRP+NaAJAtXc5b8dThkefQY6FT/KZ6cOacWHferOuVOFHc9k98RC8SSuCp751FMDTWrd0NYvGsIMSfGtpLr+onbzHLdNc7l4loq+GgGdVesKrASJsUOjTGqJoSvMMmsKjkZW0S6aDC4u60OUwKLASpgq7Yv1ITYdm5fEShB1SZ32P6cII3k5p6UxF4Ly9q0Vxj0Ssm0h/e8YdMVLocflGX7jVtVoF7+Solzhx3nOh0D3tEfRkAjnOsS7Week0ujkwIEiIGBICA85eesrRZ+GfOdUp49M8LeysbJsTK5fm1Uw6pq/YgkV1OyUGLMWy/s6lT2hYyRfXNGS/YOJuIE6P0Ln/cVWS8+DPFbO2UURw1orCSGvFduDvkj2OYyuIcBzpu0+6jq5aR2a/T4UkYoEXxa4k52l7T2c7EFnO8GOmxo/ecyYB/vcR62t3zTKqDz9DZL6qGcsYsqIRH5RmrU4EXerPSCqwMY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cDlSVUZvM3lPMTRLTFVlSStYVkUybXh5UFJsVlBnRFc4MmdZdTNRanh5SnUz?=
 =?utf-8?B?UUNXUy9SK3g5SXdzeVJlTGd6amdndHZlM2FZUVZxREJTWEM4N1VPejlLd0dp?=
 =?utf-8?B?Y3NCZGdKMldFSFVDWURSUnZhWWh4SlZxbk5XdU5KRVhoTEF0anhrWFE0U2lp?=
 =?utf-8?B?dU96UklYUVV0NzVkOG9WZDBlbDczRlVIWXF6cWlUd2YwSlZtaUZISzFKTzVN?=
 =?utf-8?B?allqVWFRcGU3UnZQT2U1VkwwRDdnOXRlWHZWcVNualVpZFVncEthTnJ2aUlD?=
 =?utf-8?B?dDEvcHlEK3JNeTBlWkd5S0lNb3Uzcm4zN0xwdDVxdFdwM0tiTTVxL2FpbStk?=
 =?utf-8?B?QjM2MUxIdXN5UVY4Z0V0czFFMFZ0Y2NpVzhFY0x5cDRrVHR2WU1qaDVuRXZP?=
 =?utf-8?B?ZU9DZ2JReWdFaGhVZ3lRK09HNW5iVllib204SmRaSnN6a0V3YmVQS2NqM01V?=
 =?utf-8?B?TUxwVEsrRUpYd3VRNTB0Ynd3SFk2ZVh1TitYOVJucGlDaVBIdmhsK3h4czU1?=
 =?utf-8?B?SlRlT2J6cGZHM2lnSlBWOWtmVjZ3eEh0OEpzaTdZR29oSU9HWnMrWWFCUXhI?=
 =?utf-8?B?NjRZWUN6UTRxdFBwd0dYMEdQME4ybktGVHlBSE5tS0JmcHNkVGV6dmU2L0d2?=
 =?utf-8?B?SGdZQ09EajBEak1nNm5OWmdRbldzZitIQ3k3blVqV25jZkgycm41ZktsdWFN?=
 =?utf-8?B?S3VjaERPOWxKZnFPZFk3Y3IvRVFvZnYrcnFURWtMZEhhWXdYVHZtcm5zVGlT?=
 =?utf-8?B?bVowSkdqZWlwczZMa0ZWckltQnlkbmNSM2V1MWpGdEtEUEozaCtFZTduWFVO?=
 =?utf-8?B?d2MxOVE4QWZyb053MnMrZ3VMRjVaTnZRMmxaZjFvK2V1Wnl1MEVDQm92a1Ns?=
 =?utf-8?B?N3JtQ2lBMmtHcjNXbTcwdlFVSkEydE9VTWU2WGt6OStINWpwVjVvamFkWHgr?=
 =?utf-8?B?eVNrOGdsTjkwOHdXdDZvb2Z0K1BHdEdJOWpDTFNtamgweTdMWDZTNThWY3dI?=
 =?utf-8?B?UU9iR01nL2xzVjZ1U0dvRFhjVUlBclI1cnhheWNkZVNLM0kwaU1JNnlpY2JU?=
 =?utf-8?B?eUF3U1BuQWtSZ1h3aENMT2JFMUhZamd2QkZsNVZpamdNUW02azU3UHJGdmQr?=
 =?utf-8?B?UFlqdS9yb1Bjd09HcXE3dXlVMURzUHBBQ1JpK0loTk1mSWpKYVU0UWlmOHZx?=
 =?utf-8?B?UXVkRCtJU0ErSVZpZWMyZXpoTDJBUFBMbFdjQ2RVcVYzd3pYeno2SmZiZ1dZ?=
 =?utf-8?B?NEduRDJqYU9VZDM0eGZ2QXpKN1BFYVdjNXdjbnRWM1A0MmY4ZERhVzFkU3RB?=
 =?utf-8?B?N1NWaU5qWVZoOGZUZWJObVRxOWhYUStRVlpIUjdaVWtCYTZYVU4wS09rci90?=
 =?utf-8?B?dUFJTjJTY0JkT1psY1E0OXN5dEt2aFo1NGdYUkhSa2FBTWNBOVZFYm04NE13?=
 =?utf-8?B?MTBhQTNiWkgrUy96Qnd6NE5tdkQ3cDIycm9GdExYYytiZzF4MG13S0Z2NSt5?=
 =?utf-8?B?TDFZZnBpclFnR2VQQXVBYXc1ZzFWYXRab2w3QXkvTVpGOUpCa2dUeE5sa1RY?=
 =?utf-8?B?ZW5rRWd3aGYzSCt5dmxZNVVUdkVWcm1kdEloUjQzNUdWdWo2SFVVNFJiQzM1?=
 =?utf-8?B?VU9NK1JGWTlEWGRXMVN1UlpZMEtaQ08wek96YXA3TXhXRkFYbDhsMkNVaHpa?=
 =?utf-8?B?ekVrQWMyckJPYW5vSHhLdEZGYVdiU2E4UVdteGlWWXBvVGZ1Um5VLzhWZzRQ?=
 =?utf-8?B?S1hHS2FUU3JJTnpYYVI5ZzdzOWtYTFJoc2llQ0hNenNNMEIwYWpMN1U5bmYx?=
 =?utf-8?B?MFRTb1lTY2UxdFVGUmRLYzhzcHNWYVdFUk9UcnhzTEFCQjJFc1l5SzlSMExk?=
 =?utf-8?B?R2J0ek9Uejc4V3JUTGdxbXJQVkI0c01Wb2cvaXVIYWdpU1lDdGhSSzBWd0V5?=
 =?utf-8?B?WjRhR1QyQUtmdVhZemFid1JlVEx6andXSWhNMjNydlBiNzdkNllsMytmbHRP?=
 =?utf-8?B?ZitJUzNCNjh4NjUrb0tLL3gvbGpXalRod1FBaWJvam5oQjM5MzZ6V21NYWZP?=
 =?utf-8?B?Q28vRU1DK015bzFRWENwU2dKSjYwSHR2eHhsMllHclgxNnZENkhlVWhNMWdS?=
 =?utf-8?B?SGtWQTlvaENnRG51TzBSWHYxL2NlNjFPdlRydWlIODJXeTltbDFMQVNKTWFZ?=
 =?utf-8?B?VHNjSFZ3Rkxma1JKZXlUcXhqTVlvOUxUa0VtQnRjOC9QZU9EbTduZGQySEhs?=
 =?utf-8?B?R0hpVzJyZ2dWOWZHcm5WRFNiMHlINkx0bzNYWmN4bHVIbURsZkwrUHV0N2V0?=
 =?utf-8?B?TlhLNTliY1RKZTVDUFFTY3Q1RjBERXBKZThsdEp4OExjMDEyc2tXL2lnOTNx?=
 =?utf-8?Q?shLYbEiW4/TW7BJQ=3D?=
X-Exchange-RoutingPolicyChecked: lgkNY1yqyak8VCrP1cySmHix7rNHG0Y6LigOS4+Us/eKjMReoYXWHGuLUAYZFl1qlUnkP8r/W0jCFiVF9/u9WI6AvNfIqIVkIzqS1G+cn1mU/hK17cfvj9qyooNMSj7zwsu9XamUDNMrcp2SOniLDsO3HW2xD4YLyfiAgB7df3CHLNKNh2i1KprOuaG52dX8hWzxQy1OBoJsSk31Y9TSdqCMB2ykU72NLDtMJnuXO3WKOwuta9b1yhTXoOGtzCvIZx5xk/TzjvBhGNf4Zrfotwr+pY2rHt89hUFAJesykEHipYq17Nk8JnGaIOjGGN1kTcMKJNJejPTCAWj1bo5NcQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5fc4fd5a-c22c-4dc3-82f6-08df5193d6de
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:19:11.8434 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: zueQrMA+gUu/L8vTKAQoiYJ5KC7byaKFdPpv9pRShoQwaNNTN0qcksdJxmznt4L+cF5Y0ejdez7ZZFTP0/jbF2FkqR2KM1yE3WJN6mXR8qs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5117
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Varun Gupta <varun.gupta@intel.com>

Wa_14028597154 requires the low-4MB GGTT PTE matching each 4MB chunk of
GGTT (addr >> 10), plus the following page, to be backed by a dummy page
of the function owning that chunk. With SR-IOV this also applies to the
GGTT ranges of the VFs.

When the WA is active, provision VF GGTT ranges 4MB aligned and in whole
4MB chunks. Make them at least 8MB, as the VF keeps the top 4MB of its
range unused, and don't estimate a fair VF GGTT size below 8MB.

Hand the low-4MB PTEs matching a VF range to the VF together with the
range, as VFID-only PTEs like the range itself. On release, restore the
PF dummy page in them and invalidate the GGTT TLBs.

Keep the 4MB chunk right below a VF range free of PF allocations. Place
PF BOs at least 4MB below the lowest VF chunk, and place a VF range only
where the chunk below is free or owned by another VF. Track the
VF-owned chunks, so PF resume leaves their low-4MB PTEs alone.

The VF side of the WA is added in a follow-up patch.

v2:
 - Fix build without CONFIG_PCI_IOV (CI)

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
---
 drivers/gpu/drm/xe/xe_ggtt.c               | 159 +++++++++++++++++++--
 drivers/gpu/drm/xe/xe_ggtt.h               |   1 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c |  19 ++-
 3 files changed, 164 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index f3836a04eefd1..64b81c0c48a38 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -6,6 +6,7 @@
 #include "xe_ggtt.h"
 
 #include <kunit/visibility.h>
+#include <linux/bitmap.h>
 #include <linux/error-injection.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/sizes.h>
@@ -72,6 +73,8 @@
 #define XE_GGTT_FLAGS_64K	BIT(0)
 #define XE_GGTT_FLAGS_ONLINE	BIT(1)
 
+#define XE_GGTT_NUM_4M_CHUNKS	(SZ_4G / SZ_4M)
+
 /**
  * struct xe_ggtt_node - A node in GGTT.
  *
@@ -132,6 +135,8 @@ struct xe_ggtt {
 	struct xe_bo *scratch;
 	/** @low_4m_pte: PTE backing GGTT [4K, 4M), 0 if unused */
 	u64 low_4m_pte;
+	/** @vf_chunks: Bitmap of 4MB GGTT chunks assigned to VFs */
+	DECLARE_BITMAP(vf_chunks, XE_GGTT_NUM_4M_CHUNKS);
 	/** @lock: Mutex lock to protect GGTT data */
 	struct mutex lock;
 	/**
@@ -480,6 +485,14 @@ static void ggtt_init_shared(struct xe_ggtt *ggtt, u64 start, u64 size)
 	ggtt_init_ranges(ggtt, start, size, size, size);
 }
 
+static bool ggtt_needs_low_4m_wa(struct xe_ggtt *ggtt)
+{
+	struct xe_tile *tile = ggtt->tile;
+
+	return tile->primary_gt && XE_GT_WA(tile->primary_gt, 14028597154) &&
+	       xe_gt_has_multi_queue(tile->primary_gt);
+}
+
 static void ggtt_init_generic(struct xe_ggtt *ggtt, u64 start, u64 size)
 {
 	struct xe_device *xe = tile_to_xe(ggtt->tile);
@@ -568,6 +581,87 @@ ALLOW_ERROR_INJECTION(xe_ggtt_init_early, ERRNO); /* See xe_pci_probe() */
 static void xe_ggtt_invalidate(struct xe_ggtt *ggtt);
 static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt);
 
+/*
+ * Return the low-4MB PTEs of the VF chunks in [start, start + size) to the PF
+ * dummy page. Chunks not assigned to a VF are left alone, so releasing a PF
+ * node does not touch the low 4MB.
+ */
+static void ggtt_release_low_4m_locked(struct xe_ggtt *ggtt, u64 start, u64 size)
+{
+	u64 va;
+
+	lockdep_assert_held(&ggtt->lock);
+	xe_tile_assert(ggtt->tile, ggtt->low_4m_pte);
+
+	for (va = ALIGN_DOWN(start, SZ_4M); va < start + size; va += SZ_4M)
+		if (__test_and_clear_bit(va / SZ_4M, ggtt->vf_chunks))
+			ggtt_set_low_4m_pte(ggtt, va >> 10, ggtt->low_4m_pte);
+}
+
+#ifdef CONFIG_PCI_IOV
+static u64 xe_encode_vfid_pte(u16 vfid)
+{
+	return FIELD_PREP(GGTT_PTE_VFID, vfid) | XE_PAGE_PRESENT;
+}
+
+/*
+ * Wa_14028597154: hand the low-4MB PTE matching every 4MB chunk of a VF range
+ * (va >> 10) to that VF, as a VFID-only PTE like in xe_ggtt_assign_locked().
+ */
+static void ggtt_assign_low_4m_locked(struct xe_ggtt *ggtt, u64 start, u64 size,
+				      u16 vfid)
+{
+	u64 pte = xe_encode_vfid_pte(vfid);
+	u64 va;
+
+	lockdep_assert_held(&ggtt->lock);
+	xe_tile_assert(ggtt->tile, ggtt->low_4m_pte);
+	xe_tile_assert(ggtt->tile, IS_ALIGNED(start, SZ_4M) && IS_ALIGNED(size, SZ_4M));
+
+	for (va = start; va < start + size; va += SZ_4M) {
+		ggtt_set_low_4m_pte(ggtt, va >> 10, pte);
+		__set_bit(va / SZ_4M, ggtt->vf_chunks);
+	}
+}
+
+/*
+ * Wa_14028597154: the 4MB chunk right below a VF range must not hold PF
+ * allocations. It has to be free, below the GGTT start, or owned by another
+ * VF.
+ */
+static bool ggtt_low_4m_room_below(struct xe_ggtt *ggtt, u64 addr, u64 hole_start)
+{
+	if (!ggtt->low_4m_pte || addr >= hole_start + SZ_4M)
+		return true;
+
+	if (hole_start == ggtt->start)
+		return true;
+
+	if (addr < SZ_4M)
+		return false;
+
+	return test_bit(addr / SZ_4M - 1, ggtt->vf_chunks);
+}
+#endif
+
+/*
+ * Return the lowest drm_mm offset in a hole that can hold a VF range. If the
+ * hole starts right above a node not owned by a VF, skip its first 4MB, see
+ * ggtt_low_4m_room_below().
+ */
+static u64 ggtt_low_4m_hole_start(struct xe_ggtt *ggtt, u64 hole_start)
+{
+	u64 addr = ggtt->start + hole_start;
+
+	if (!ggtt->low_4m_pte || !hole_start)
+		return hole_start;
+
+	if (IS_ALIGNED(addr, SZ_4M) && test_bit(addr / SZ_4M - 1, ggtt->vf_chunks))
+		return hole_start;
+
+	return hole_start + SZ_4M;
+}
+
 static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 {
 	u64 low_start = max_t(u64, ALIGN_DOWN(ggtt->start, SZ_4M) >> 10,
@@ -582,8 +676,11 @@ static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 	if (!ggtt->low_4m_pte)
 		return;
 
-	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE)
+	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE) {
+		if (test_bit(addr >> XE_PTE_SHIFT, ggtt->vf_chunks))
+			continue;
 		ggtt_set_low_4m_pte(ggtt, addr, ggtt->low_4m_pte);
+	}
 }
 
 /*
@@ -607,8 +704,7 @@ static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
 	if (IS_SRIOV_VF(xe))
 		return 0;
 
-	if (!tile->primary_gt || !XE_GT_WA(tile->primary_gt, 14028597154) ||
-	    !xe_gt_has_multi_queue(tile->primary_gt))
+	if (!ggtt_needs_low_4m_wa(ggtt))
 		return 0;
 
 	bo = xe_managed_bo_create_pin_map(xe, tile, XE_PAGE_SIZE, XE_BO_FLAG_SYSTEM);
@@ -640,6 +736,17 @@ void xe_ggtt_resume(struct xe_ggtt *ggtt)
 	ggtt_restore_low_4m_locked(ggtt);
 }
 
+/**
+ * xe_ggtt_has_low_4m_wa() - Check if the low-4MB GGTT mapping is applied
+ * @ggtt: the &xe_ggtt
+ *
+ * Return: true if the low-4MB GGTT mapping for Wa_14028597154 is in place.
+ */
+bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt)
+{
+	return ggtt->low_4m_pte;
+}
+
 static void xe_ggtt_initial_clear(struct xe_ggtt *ggtt)
 {
 	struct drm_mm_node *hole;
@@ -666,8 +773,13 @@ static void ggtt_node_remove(struct xe_ggtt_node *node)
 
 	mutex_lock(&ggtt->lock);
 	bound = ggtt->flags & XE_GGTT_FLAGS_ONLINE;
-	if (bound)
+	if (bound) {
 		xe_ggtt_clear(ggtt, xe_ggtt_node_addr(node), xe_ggtt_node_size(node));
+		/* Return a released VF range's low-4MB PTEs to the PF dummy page */
+		if (IS_SRIOV_PF(tile_to_xe(ggtt->tile)) && ggtt->low_4m_pte)
+			ggtt_release_low_4m_locked(ggtt, xe_ggtt_node_addr(node),
+						   xe_ggtt_node_size(node));
+	}
 	drm_mm_remove_node(&node->base);
 	node->base.size = 0;
 	if (bound && node->invalidate_on_remove) {
@@ -941,9 +1053,9 @@ struct xe_ggtt_node *xe_ggtt_insert_node(struct xe_ggtt *ggtt, u32 size, u32 ali
 #ifdef CONFIG_PCI_IOV
 /*
  * drm_mm aligns offsets from ggtt->start, but the GGTT address of a VF range
- * is what has to be aligned. If ggtt->start is not aligned to @align, look for
- * the highest offset with an aligned GGTT address in the holes of the
- * shareable range directly.
+ * is what has to be aligned. If ggtt->start is not aligned to @align, or the
+ * placement has to follow Wa_14028597154, look for the highest offset with an
+ * aligned GGTT address in the holes of the shareable range directly.
  */
 static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size,
 					     u64 align)
@@ -956,11 +1068,13 @@ static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size
 
 	lockdep_assert_held(&ggtt->lock);
 
-	if (align <= 1 || IS_ALIGNED(ggtt->start, align))
+	if ((align <= 1 || IS_ALIGNED(ggtt->start, align)) && !ggtt->low_4m_pte)
 		return ggtt_insert_node_in_range_locked(node, size, align, range_start,
 							ggtt->shareable_size,
 							DRM_MM_INSERT_HIGH);
 
+	/* Wa_14028597154: VF ranges are handed out in whole 4MB chunks */
+	align = max_t(u64, align, ggtt->low_4m_pte ? SZ_4M : 1);
 	xe_tile_assert(ggtt->tile, is_power_of_2(align));
 
 	if (!size)
@@ -978,6 +1092,10 @@ static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size
 		if (addr < ggtt->start + lo)
 			continue;
 
+		/* Wa_14028597154: keep PF allocations out of the chunk below */
+		if (!ggtt_low_4m_room_below(ggtt, addr, ggtt->start + hole_start))
+			continue;
+
 		if (best == U64_MAX || addr - ggtt->start > best)
 			best = addr - ggtt->start;
 	}
@@ -1198,6 +1316,21 @@ static int __xe_ggtt_insert_bo_at(struct xe_ggtt *ggtt, struct xe_bo *bo,
 
 	end = min(end, ggtt->size);
 
+	/*
+	 * Wa_14028597154: keep PF allocations at least 4MB below the lowest
+	 * VF-owned chunk.
+	 */
+	if (ggtt->low_4m_pte && IS_SRIOV_PF(tile_to_xe(ggtt->tile))) {
+		unsigned long first_vf = find_first_bit(ggtt->vf_chunks,
+							XE_GGTT_NUM_4M_CHUNKS);
+
+		if (first_vf < XE_GGTT_NUM_4M_CHUNKS) {
+			u64 limit = (u64)first_vf * SZ_4M - SZ_4M;
+
+			end = limit > ggtt->start ? min(end, limit - ggtt->start) : 0;
+		}
+	}
+
 	if (end < start + xe_bo_size(bo))
 		err = -ENOSPC;
 	else
@@ -1315,6 +1448,7 @@ u64 xe_ggtt_largest_hole(struct xe_ggtt *ggtt, u64 alignment, u64 *spare)
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
+		hole_start = ggtt_low_4m_hole_start(ggtt, hole_start);
 		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
@@ -1329,11 +1463,6 @@ u64 xe_ggtt_largest_hole(struct xe_ggtt *ggtt, u64 alignment, u64 *spare)
 }
 
 #ifdef CONFIG_PCI_IOV
-static u64 xe_encode_vfid_pte(u16 vfid)
-{
-	return FIELD_PREP(GGTT_PTE_VFID, vfid) | XE_PAGE_PRESENT;
-}
-
 static void xe_ggtt_assign_locked(const struct xe_ggtt_node *node, u16 vfid)
 {
 	struct xe_ggtt *ggtt = node->ggtt;
@@ -1344,6 +1473,9 @@ static void xe_ggtt_assign_locked(const struct xe_ggtt_node *node, u16 vfid)
 
 	lockdep_assert_held(&ggtt->lock);
 
+	if (ggtt->low_4m_pte)
+		ggtt_assign_low_4m_locked(ggtt, start, size, vfid);
+
 	while (start < end) {
 		ggtt->pt_ops->ggtt_set_pte(ggtt, start, pte);
 		start += XE_PAGE_SIZE;
@@ -1487,6 +1619,7 @@ u64 xe_ggtt_print_holes(struct xe_ggtt *ggtt, u64 alignment, struct drm_printer
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
+		hole_start = ggtt_low_4m_hole_start(ggtt, hole_start);
 		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
diff --git a/drivers/gpu/drm/xe/xe_ggtt.h b/drivers/gpu/drm/xe/xe_ggtt.h
index 78e68c2ca3ad4..7b5221d6f733d 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.h
+++ b/drivers/gpu/drm/xe/xe_ggtt.h
@@ -18,6 +18,7 @@ int xe_ggtt_init_early(struct xe_ggtt *ggtt);
 int xe_ggtt_init_kunit(struct xe_ggtt *ggtt, u32 reserved, u32 size);
 int xe_ggtt_init(struct xe_ggtt *ggtt);
 void xe_ggtt_resume(struct xe_ggtt *ggtt);
+bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt);
 
 void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
 u64 xe_ggtt_start(struct xe_ggtt *ggtt);
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 926f1e83bd79d..0b136b4616e7c 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -442,6 +442,10 @@ static u64 pf_get_ggtt_alignment(struct xe_gt *gt)
 {
 	struct xe_device *xe = gt_to_xe(gt);
 
+	/* Wa_14028597154: VF GGTT ranges must start on and span whole 4MB chunks */
+	if (xe_ggtt_has_low_4m_wa(gt_to_tile(gt)->mem.ggtt))
+		return SZ_4M;
+
 	return IS_DGFX(xe) && xe->info.vram_flags & XE_VRAM_FLAGS_NEED64K ? SZ_64K : SZ_4K;
 }
 
@@ -495,7 +499,9 @@ static int pf_distribute_config_ggtt(struct xe_tile *tile, unsigned int vfid, u6
 
 static void pf_release_vf_config_ggtt(struct xe_gt *gt, struct xe_gt_sriov_config *config)
 {
-	xe_ggtt_node_remove(config->ggtt_region, false);
+	/* Wa_14028597154: drop TLB entries for the VF's own low-4MB dummy page */
+	xe_ggtt_node_remove(config->ggtt_region,
+			    xe_ggtt_has_low_4m_wa(gt_to_tile(gt)->mem.ggtt));
 	config->ggtt_region = NULL;
 }
 
@@ -514,6 +520,10 @@ static int pf_provision_vf_ggtt(struct xe_gt *gt, unsigned int vfid, u64 size)
 
 	size = round_up(size, alignment);
 
+	/* Wa_14028597154: the VF keeps its top 4MB free, so give it at least 8MB */
+	if (size && xe_ggtt_has_low_4m_wa(ggtt))
+		size = max_t(u64, size, SZ_8M);
+
 	if (config->ggtt_region) {
 		err = pf_distribute_config_ggtt(tile, vfid, 0, 0);
 		if (unlikely(err))
@@ -545,7 +555,7 @@ static int pf_provision_vf_ggtt(struct xe_gt *gt, unsigned int vfid, u64 size)
 	config->ggtt_region = node;
 	return 0;
 err:
-	xe_ggtt_node_remove(node, false);
+	xe_ggtt_node_remove(node, xe_ggtt_has_low_4m_wa(ggtt));
 	return err;
 }
 
@@ -751,6 +761,11 @@ static u64 pf_estimate_fair_ggtt(struct xe_gt *gt, unsigned int num_vfs)
 
 	fair = div_u64(available, num_vfs);
 	fair = ALIGN_DOWN(fair, alignment);
+
+	/* Wa_14028597154: each VF needs at least 8MB, see pf_provision_vf_ggtt() */
+	if (fair < SZ_8M && xe_ggtt_has_low_4m_wa(gt_to_tile(gt)->mem.ggtt))
+		fair = 0;
+
 	xe_gt_sriov_dbg_verbose(gt, "GGTT available(%lluK) fair(%u x %lluK)\n",
 				available / SZ_1K, num_vfs, fair / SZ_1K);
 	return fair;
-- 
2.34.1

