Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AC806606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 19:18:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JSWmE8BV
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 68C7C112260;
	Tue, 15 Dec 2026 19:18:15 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 897AC11221C
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 19:18:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797362289; x=1828898289;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=rUaniHfKNDIIMJBST2iZRB+uQs4F5nkNEX97huPnzQM=;
 b=JSWmE8BV/ziIpC4YnNVKmwcAcE+uAUwvf304QCcj+NJlPMZ8OTLj3fW8
 Vc+dK48gWDa0EYKfNYIxAebOOA2QPgsj5gHFKzRlx82vbqzezT+TinVqQ
 knx5WxaJItCWF5xHPr5GRWPAhoq5jhqAmgG1qhEowV6kA7vJW749BoSBn
 C6y1WsMp8SFYOKrf6Drn71TlLhxYBpJ93JSpkxl8N4/37JrIviCsN0kos
 q1G0u0m/eLx6bgGNY1ZNkFWLT2tiwQLGNVAHy5faPsU7MreX7CJghhcKM
 DfWQWOQs0FHmCMx3LUGw4WSSDTlp9lYE6xWeF5Ig+vhWGgX32RbWxm5AI g==;
X-CSE-ConnectionGUID: rTcBNXHzS3aGHn8Z66ZszQ==
X-CSE-MsgGUID: cF6MGJjhQGy7S2p0mmYMJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1197855"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="1197855"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:18:09 -0800
X-CSE-ConnectionGUID: MoA8oE19TJ+eV465vR3MLA==
X-CSE-MsgGUID: DZ6l0JfNSwKCL9J7YeWdXg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="18741298"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 11:18:09 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 11:18:08 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 11:18:08 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.3) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 11:18:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=m/hOzsLDdcAlWv2PHmTi6gNGmEo2FtpFgxE0O3TsebBfaCC3X3nQFpejLZNWTTUDXdFQv6P+T4YkEj+UDsHOEHzhCelkf3CrJ92ZFhTArDB53imLP986RvR26jhNZlB99WoYL/lgPoRCmPGofA3FM0LU5tY9mKS9na7DCGyxLwYVaj4prmTyLpLiAINAt2OvsNFpvdqBVveJE+MSsuStUCWj9Wpxu87rmu+CDBedhYiN+MeCiXYAnFhjzquLenKtkNpDj9byG/hqeyqxkc6OCFYPSSwobxs46qS5pqp+gZiXCLIKl+qY2vx5TsG0+ywnrCtwcaAqxI6kRZeEO6SOZg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rUaniHfKNDIIMJBST2iZRB+uQs4F5nkNEX97huPnzQM=;
 b=RTmYLm81gal+I5WgChVjg3CbjY8GwBigURxhNYVjdz1NESn6P+xMOSFXNVLSn3y7G4q0m04103aFPAnbcxDYoQB7sSNrLidgrb2rq7D/HbTEV0oRmHXqOwCyehm3YPyoQRIx1cDNGPaX0s0fSjM5opK3vU8+ktAiPRNrOBhO9v93TLLnr0WLqNnwwqp5giVpXJRGyPWzkvjdbN1oJHKBlGelariOiDHzXL44QONtwbRRvhr8/bvfO3HYXg0QUq7FNPOK8KeG6a7t4aSecMMTRymC82vnI9pVTNTM07cefUgPplzYXofmy4kgufdRDkO97SI1ffE396gdkf1D0pqGsA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from DM3PPFD7E67F036.namprd11.prod.outlook.com
 (2603:10b6:f:fc00::f54) by IA0PR11MB7211.namprd11.prod.outlook.com
 (2603:10b6:208:43f::5) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Tue, 15 Dec
 2026 19:17:55 +0000
Received: from DM3PPFD7E67F036.namprd11.prod.outlook.com
 ([fe80::2cde:8d68:a880:6ac1]) by DM3PPFD7E67F036.namprd11.prod.outlook.com
 ([fe80::2cde:8d68:a880:6ac1%5]) with mapi id 15.21.0709.014; Tue, 15 Dec 2026
 19:17:55 +0000
From: "Taylor, Clinton A" <clinton.a.taylor@intel.com>
To: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>,
 "Vivekanandan, Balasubramani" <balasubramani.vivekanandan@intel.com>
CC: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
Subject: Re: [PATCH v2 1/3] drm/xe/guc_pc: Make pc_get_max_freq return u32
Thread-Topic: [PATCH v2 1/3] drm/xe/guc_pc: Make pc_get_max_freq return u32
Thread-Index: AQHdi6QkIAWsNQwjn0ajJRTtKlymSbdeeqEA
Date: Tue, 15 Dec 2026 19:17:55 +0000
Message-ID: <0e0f860aa66ea34a5711a309dd7a154be3e90ed1.camel@intel.com>
References: <20261214083146.2454582-5-balasubramani.vivekanandan@intel.com>
 <20261214083146.2454582-6-balasubramani.vivekanandan@intel.com>
In-Reply-To: <20261214083146.2454582-6-balasubramani.vivekanandan@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.56.2-9 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: DM3PPFD7E67F036:EE_|IA0PR11MB7211:EE_
x-ms-office365-filtering-correlation-id: c765272b-51ca-46f1-4069-08df5ae01f53
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|10067099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|11063799006|38070700021|4143699003|56012099006|18002099003|22082099003;
x-microsoft-antispam-message-info: jx4mQs+IDEJKNsaasddehlpEMSLzHnfVWWrWugVQmuyzi/xE4ai0ouuRTai907O6/3E2UHaHgKZUDtIsqLQKXjbTVreOg0ZixcLBEmjro797eQE6NFjcH/XCKwhm0lfIfDiMhNjJl/CiyMXgf2ZotcfJHQPJ7T7bNGo7xJIwXVycl4Oemcv00AZrpkuDvBofVzt1Vhs1J9/V5icp/ledulj1mqahjuNXzVMvmOj7W5RTIbdcJLc5Xuue+nxRa0so8ZdlW/vHSl3NzLiSg7PbxRFhxObz+Rug30Wa0dGHoxA12AW7EgO+FjKRl7X0R7OZiyK4wXTJ67UrDXw9D8Ux2snv46yMmYq2H8PcYkkqQI6hOfeMmnx9/HKrWUnn5u/EIaVTi96qZthC+jcEVNoHwtARIg9a4HWKgThkkXNnJ/uAyUjZ2bGC362IsCYNm6EAZdV2wblRNEvLTH/FdRz3O9TfhNoqgWOWrrM+Yrjuka1LKHrv8nNUVxzZsSbUxIbiyUhcnU4nA18GZe98eKCmQEjFymuE9rvkfFtmwqiG68iypn5VNIGG/3tF4QraaM9TKhLXApsvprs6U0MtnYZppAFCAiRJ167EOThGEEfjr+w/Syn+JLl+pH60ITA+3m8BHyAFRWRlfhHZUoDXcs1JWRiWABKwdyo7tuLgaDPmof4MgfO3ACCzaOetwvjz8HQjMr8XD2rdEugzeSdQnToe8w0MZbdA0XVkw6pzjwEPBoE=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM3PPFD7E67F036.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(10067099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(11063799006)(38070700021)(4143699003)(56012099006)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?K2VGN1pFb0JHS2VIaTIrcXNQN2p2TlU3RmFZZ1Z6YzhxaDh5QnY1VWJGaEFt?=
 =?utf-8?B?SXoyTDF5VjVzd2RhODlpd2V1VDZOaWtIZFh4K3VWNlBKK1NVdWZMTk4rS2lK?=
 =?utf-8?B?a2FNb3dlSm51cUVObHZNaTJia2d6b3VlcXFiUnFFTnlJOWhTK3NlUE15U1Ez?=
 =?utf-8?B?NlVpOFlJakxKMXdNSmVSbjBVVEFmVTNMbDhDR3IrMFp5MG02YzdQZVExWXdk?=
 =?utf-8?B?NDk3OVl1bEJyMTlVcGtxMk5CbXlTNE5ralRUVXFMTmlmdTJBQ1ZWNXplN01Y?=
 =?utf-8?B?VU5XNkd3YzlBem9iL1ROUXpkQWx6dVBsZGg0SXdSdHd5NDRNNCt6cmpCdGxV?=
 =?utf-8?B?Njc0OEZ5ZEJuZjRkRFBNQ3hyTDlkNWRxa2J4cmp0R0JKeDI1bnQwbW9lMFh1?=
 =?utf-8?B?eHN5OFZrV1NxL1dUTDRwWW9jMVVvM0RXOC9MaGRrd1dLU0tQRUpzSitjQ2ph?=
 =?utf-8?B?RjhIQ0pSUHFBMm9vSi90Nmt1c3ZKVHBjdzRxMjYzbW96ZVNvalFWbWdxMmhk?=
 =?utf-8?B?clhJS0xKOHI3cm9LRC9MWmtOa3kyVnozcUg4RDNmTFlNaFpwOE9BbEVSclVW?=
 =?utf-8?B?Vm1xTXdnVHcyaEZHd29nSW9Td2FUdnFQMzNuYW9tMzhJekQvdzBrMlRGRHc4?=
 =?utf-8?B?bTNEL0R0S244K2Jsd3YwL21nQmFhNUIzWEpiZ3FGaHFzTEFITmVKQkFiRnpM?=
 =?utf-8?B?NFB0NWtxbmd4eHcvNXdtV2tZNHV0Y25Xemp4aSs1NXpsdVdGaSsvdDBBaER3?=
 =?utf-8?B?QldHS3lhM0hvdmpKUDlGOG5YcHc3SCsvL3AxUDZPaGMxamY2N0FxeEhYRDZU?=
 =?utf-8?B?MVhYM2hNWktZNXFEeGl5dkRIK2pFQnAvdGZxOWVmT0NXbWM4ckRtZzJTdWYz?=
 =?utf-8?B?WGt4eDFvTTMzcnhYeHV6b2hCdXFZQnhRVmcrL2RVK0c0bzBQUjBUMlRQODBs?=
 =?utf-8?B?bUlPZ2NsTWhmWE5OVENVRlUrTHBYVi9QQWlEMXhwNTQrSVZ4QUV6WTE4bDcv?=
 =?utf-8?B?bTE0SWRxZHRGOVZ3amhnaklWTHdsdWNtdldGRENlYXBEc0VyVjZYVUhlOXFa?=
 =?utf-8?B?Y2RTZTlDaFhjNzVueHU1RzZDaytzUS90em1paTNWQ09Pbi9NM3k1NE1hOGJK?=
 =?utf-8?B?ODBxT1RnTjVYR09RM3Z6SDJYRERJcnBnU1hCTDBsMlBraGR4WEZub0JOb3FW?=
 =?utf-8?B?a0ZNdW5wMm0rQ2NqQk03TnAyK3B2RjR3WXpRREZadi85STVXSkQyb2hSUmI2?=
 =?utf-8?B?dUVvbXBRMHIxbDU5Tk5ibjRDWWM5WG5nY3hrMlpHM0ZJcUs4eVUzaG1vN0Zp?=
 =?utf-8?B?SlcvUmVLUWlYQ3VvQVI2bHdBQ1AvbVd3NFNveHRmc0FXUmxMRnJwSjF4OG5Q?=
 =?utf-8?B?d3VJeG8ydmJMU1FUM3E0ZFhiYTdhSTh2MjlHRUgvWHFsY3hJL1Bvd1VTUjRS?=
 =?utf-8?B?M3ZmV0pLaERQVHJzLzhQS2Jqb3hDVXNvNVR6M2NrZHNkRXMxMlFxaktUeW1x?=
 =?utf-8?B?N0wrMG1SbkRTNjZVZktUeGEzc1o2bDVoVUlUZXQrMnJnRlB0Z1FyU3h2UElh?=
 =?utf-8?B?RXNvMWNzcHIxdmQxS3k5MEt5THJzSGMvdWNObEl0dWZDQ2xkUTV2enYyT0VH?=
 =?utf-8?B?QjNJVC9teUI1dEZXS09zQWdabGRjaE5waHF1K1pmamZVRkxKdnY1UUFGMlZ2?=
 =?utf-8?B?WXRpWnpidUVqNTJnZVdEU1FuQ0x0ZnV0WTFHK1JlQVAzUXZsbEsxdDRTajFI?=
 =?utf-8?B?U1krVXg0YXlvVnhwZXlrajl4dU1XT014enlNQU54MDhaRFBab1JDbFhwdlo0?=
 =?utf-8?B?YjBWYTdmd1pGb3gvZnY3OGJKOFY2anp2eXo4QmQxWlRPQUN5L1VJUjZISksw?=
 =?utf-8?B?OUdBV0RRbFcxcnR3eFZFcmVqZEhCMHYxNHVTS3d0WVh2MDNGZUpvM2k0VG81?=
 =?utf-8?B?bHNJTklXQ0t0MDk3dGNTeCtMdmdwVFV6dDNTNk40ZC9LUlQ0RFhCMmswb1NF?=
 =?utf-8?B?b2I5M2htOGNRazBOWk5za0huMm0yU2cvYURPL2NzK29JUmttS0NnN01SVWVQ?=
 =?utf-8?B?MHJ4VkliR204NG5Gd2F3cXFqK3QwVlBSdENtbE9BK0tuWU9ycHgzdWhlMzdD?=
 =?utf-8?B?OGZ1bHB4ekZNaUdaQllEcytOQkZZc0t4c29KYUFnSXZnYVEwYUJncXhaMmZ6?=
 =?utf-8?B?dzhKYXFVVjJvMGk2RENKNGxxdTR5NVQ4Rlc5YWp6c1I1VnA0VE9lcmw2MmE0?=
 =?utf-8?B?TzZ6RjZvK1NOQ0ZZejE4NlBXeWFjQnlrbVhlbFpEYkdKYkgzMU9CM21JTkxX?=
 =?utf-8?B?RFB1bWlOVDBEcDQrbHhrblZmMGdQeDBTbEVyelFUeWxJTkR1WWVEcWswUUNB?=
 =?utf-8?Q?kjuEAzTBjCfY/FPo=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <0A8A73B8A7071D4CA92D737B886095FB@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: YTtXKowNvDeRA8ewOg96En6sgZYCk9e7LEb3XoNmZtZghdkL3AVcGsyxGtZ5PXdtnW6tHwRmd26tMrgM8Zzf0pOmHyC9ULj4sSUr8UPK2ObsYOosFwLFIA8yhQ2YHhbTtMUQpTpz6FRBZJj96ATtKqDOSBf92Gd+v0hTvKdI70X2U3fVAGsDWRNlBUL0FkoGvWBOvHquqzSzbavnmS0p4lcjAIvaTNVZVwyOcmezMhL41IqoNRF7/NHK2xv9MplfUhfrYLPAePPxgNTVYKpINRJ1jIOayvbBw0kISXfyyr6UT3KXufPNzn2u6Rsrj6Tgmspiy5CaGwAUhHiO/AbPBg==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: DM3PPFD7E67F036.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: c765272b-51ca-46f1-4069-08df5ae01f53
X-MS-Exchange-CrossTenant-originalarrivaltime: 15 Dec 2026 19:17:55.4036 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: HRzj5JQDwaa5a5bhjx6NozCXdX9TefQaVO2qtWZPPV/IlUCzBIDJ2zz7mzTQkt/WGl/bquTIYnBbmJHmvMwaRqKXhbcsOPjrCkzPX1pHoEE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA0PR11MB7211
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
X-Spam-Status: No, score=-17.6 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

UmV2aWV3ZWQtYnk6IENsaW50IFRheWxvciA8Q2xpbnRvbi5BLlRheWxvckBpbnRlbC5jb20+DQoN
Ci1DbGludA0KDQoNCk9uIE1vbiwgMjAyNi0xMi0xNCBhdCAxNDowMSArMDUzMCwgQmFsYXN1YnJh
bWFuaSBWaXZla2FuYW5kYW4gd3JvdGU6DQo+IHBjX2dldF9tYXhfZnJlcSBpcyBhY3R1YWxseSBy
ZXR1cm5pbmcgdTMyIGJ1dCB0aGUgZnVuY3Rpb24gZGVmaW5pdGlvbg0KPiBoYXMgcmV0dXJuIHR5
cGUgc2V0IHRvIGludC4NCj4gRml4IHRoZSBmdW5jdGlvbiBzaWduYXR1cmUgdG8gbWF0Y2ggdGhl
IHJldHVybiB0eXBlLg0KPiANCj4gU2lnbmVkLW9mZi1ieTogQmFsYXN1YnJhbWFuaSBWaXZla2Fu
YW5kYW4NCj4gPGJhbGFzdWJyYW1hbmkudml2ZWthbmFuZGFuQGludGVsLmNvbT4NCj4gLS0tDQo+
IMKgZHJpdmVycy9ncHUvZHJtL3hlL3hlX2d1Y19wYy5jIHwgMiArLQ0KPiDCoDEgZmlsZSBjaGFu
Z2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQ0KPiANCj4gZGlmZiAtLWdpdCBhL2Ry
aXZlcnMvZ3B1L2RybS94ZS94ZV9ndWNfcGMuYw0KPiBiL2RyaXZlcnMvZ3B1L2RybS94ZS94ZV9n
dWNfcGMuYw0KPiBpbmRleCA5NTU4ZDcxOTZhNTFhLi5mNmM3N2ZhODM5NWEyIDEwMDY0NA0KPiAt
LS0gYS9kcml2ZXJzL2dwdS9kcm0veGUveGVfZ3VjX3BjLmMNCj4gKysrIGIvZHJpdmVycy9ncHUv
ZHJtL3hlL3hlX2d1Y19wYy5jDQo+IEBAIC0zNjUsNyArMzY1LDcgQEAgc3RhdGljIGludCBwY19z
ZXRfbWluX2ZyZXEoc3RydWN0IHhlX2d1Y19wYyAqcGMsDQo+IHUzMiBmcmVxKQ0KPiDCoAkJCQnC
oMKgIGZyZXEpOw0KPiDCoH0NCj4gwqANCj4gLXN0YXRpYyBpbnQgcGNfZ2V0X21heF9mcmVxKHN0
cnVjdCB4ZV9ndWNfcGMgKnBjKQ0KPiArc3RhdGljIHUzMiBwY19nZXRfbWF4X2ZyZXEoc3RydWN0
IHhlX2d1Y19wYyAqcGMpDQo+IMKgew0KPiDCoAl1MzIgZnJlcTsNCj4gwqANCg==
