Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 610A9606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q2wBcsg6
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 218E410E4CA;
	Mon,  7 Dec 2026 10:46:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF43D10E4CA
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:46:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640411; x=1828176411;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=dVdT1hoRspT/iVF1xr7l10mXZVtq8OKEpwjKn0QQ5cA=;
 b=Q2wBcsg6XAatL/YsQ2tIf5yNV/vP+mZb8mdI3Oh3+NGTg6F/St3KocTf
 elmZUQOyWRL1hEh0iKRFUZLg9B1VBFzxFYJ99rX3TahmqD5GTuCE8DzeS
 xkEnvzMS/Ahp1CRyKbAu9JlCwoOCvZB7Jr6pjGJIooatAdMC0bST4Gaz8
 vYmwgNQzRr+iMiZW6PyzrFz0q9fEWuOJo9cxaGJ/fZOsGr9il93D1HI42
 S+0Jgrya0PGJLWAZoerQ20F4gBIupbnGEpvTqsraNiOHELHw+x3ksUl11
 HsEUZgvQsYSEoapMFITG6CiAsb27iHnoLyN9Nz4usrjTd4gIoeAl8XDxI A==;
X-CSE-ConnectionGUID: poDSumC3QomZEKEnlSOPlA==
X-CSE-MsgGUID: OhjBY9FxTNOa+hLqYtKMGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5565220"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5565220"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:46:50 -0800
X-CSE-ConnectionGUID: JoghCDecR9O90PdY15ctjA==
X-CSE-MsgGUID: L3CW1IvtTRm4RKEp4x9mbA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15255719"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:46:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:46:50 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:46:50 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.32) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:46:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=kKloR3BDgKMKQ44PpmbF1HcU00yKO6HXXUtCktOTuxqRcxx2eWYjwaI0lQSqiDz4ihR6Cd06+bFf/PgFWwuu/b3GtIjyUfk+zn2oARG+KvHJNHAOtrMLSRvDQRx/Omo75omHGiUEYbSNxKpzM0mO+uW8iyt0TtWFr3Unc7iYV77FqKYmaBvOtaItqwtmyByUmJuWIuTPaClGeudu0l1kYYLNRvr+3sj0Vm8MvbBzKTr5753wEx+xDMljFH6QAkeJduWARMSbk3SKMPDtWhLE681NJxas/juFkKVZzeEm95e02uxHhpALDPD5p7bvF9EKm4/658MwZ2BvvtyFxWUAUQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dVdT1hoRspT/iVF1xr7l10mXZVtq8OKEpwjKn0QQ5cA=;
 b=biIURzXDnhmcMooLsmO1YfvAiLQhurixQArDYh9s5QLZduqe9ytAYrCPH5qRPst7MPILZEKVRkmzlrqZFhBuygnntBn272VtSVB9dXO7KmnqGqjj+Pd9iJPMttOy68WJAy10UyZ0AxITzV1o7GunqIWj1drzwcjqVxOrN19m/TM2jjwYtVkcQNYryicguZvRRtxYMHarZkulxT/bL4f9rEoruJdHAZhMyqI3a+03jidS5+0hKMV3ahB6cRI2cJ5ZcwshpVoRR92Tm4NXrmlRGO034llZjTgMTPDxCrrznQKGnUM2Ngue9q1ttzO/3aeJLLvvAy8PbZ5cEupE1woEEg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:46:47 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:46:47 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 02/12] drm/xe/pf: Show VGPU profiles details in debugfs
Date: Mon,  7 Dec 2026 11:46:16 +0100
Message-Id: <20261207104626.649886-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:2::19) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: 0c6c3aba-1175-4008-c04e-08df544f6474
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: /B/MTXjRAC3taicrCDkkOJwhZNQ3qyVLkG48RNFdNBv0plgxa2PwnCgGGv04NCmsT3IAZOIL4jE5B0Kcuvr1s6bEkgVk7R9c4cDEdW6YH45LN3Z3S2ZLuWeIDlRa0l36HNM/53Bhg4VQDkSfDkU2qb9FXuWLGX4FhjthlqWBWoOOR8Pjx9ocbpCo1RFvxzSHP7MOBir6jvGl9S0OkI3Ia0rnc5LDOidr1yo5PkrqtmG3jDUGffZJPOvwx/qBELaOoBy72l6GXkJKMzmyrS2C1J0qU9muelbxXYomZ4y/LCqKmTYvOmN1MpoBv2lqknd7JThVy3l+r8DpJxip3RJvfuDknPyqKF6YrXCJkP7JkB7mVHChBZskxPqOdyYt5HEK2xucKfBgzMLi2jA63qEdR+M7uU4yYD9M6/ki8H4QPg8hPyS0HH9VgebIuJi7QFTiasMjUHwAuRdLq1RWRAZNt0losoLjJZTFjg18FfctA/OaCM56QjDS9KDXOJVEfV/ZlqygRit3W5UKKbpX9hIY4uHJbof39tfdsapySJx/bfRuc0+yQb1OIxB0QWLYS4YDeI3jtLoCgFJ6+snlY3c0kj+9QuexUOgkA6jtd9C5DpOKCvkmoW+A3D5EqiztmAUclIP8VYgzXotrPK8LGkca72sRfS4Z++2qfa4lMtdU8rc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261022105027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WTFOV1A3VmVSQ2hNZWdnazhRMlNPT2tkeENLK1RaemUrdEl6ZWFrQzY0UVlk?=
 =?utf-8?B?YjVSU0RqTDRmQ3ZlaytrTjZsc09Ea3loNDdxdlU3OW9saHBFOHh2ZkxON2VN?=
 =?utf-8?B?Rzl0ODFwVE1LdFMzSnc5T0VGdEZrQzJ0Sm5oQ1NqYVVBLzVTNkFTWWJhMDJJ?=
 =?utf-8?B?U3U2ZGZ0c0dsSis5Z2g5ZkRaMURKOFJVUnFvVFhHZExQaU5kY1IzUENkMjBV?=
 =?utf-8?B?OE9PMnBwajhDbEZBcVZ2THJaUUFkTkthWms1REJWVWI2Y2VzZE9EWHNtTVdI?=
 =?utf-8?B?VWQ1NERQdWo2TkhyTXBOZTBGQTNsampRSXNiZGpPWThJNjZZd1I5TmM4eWRR?=
 =?utf-8?B?SUtGT1VWajJIR0xyL0wyNmIwdU9hUnlZUnBwUjdsdUorNVVtdmF4YTA5eEtG?=
 =?utf-8?B?WFN6a2lRZXNxMWRvamk1Q0RjZ0x6aUFRNmlRaHdUWUFKelVXNkk4enNQTExa?=
 =?utf-8?B?amdreXRqc2hrUFVEdll0TUZDd0QvNVpzNnpFdmFLdlFEbXJyUzZwYmx2L0xP?=
 =?utf-8?B?dUlCd3hpU2d6cGEwZ29wclV5aXpYSGtXNkw3WGVuSE5zcmluM3ZldmdId0pS?=
 =?utf-8?B?YjExTERjQy9JelVxV0JBTWM4UVE0bUEwbDFiZUxyZG9SbmRWNUdIUGRaNTVQ?=
 =?utf-8?B?TmEzenBROG51YkZwY2N3MnJyMFVIb0o3THFvR24rLy9MNGpmb0xPczhPa0dG?=
 =?utf-8?B?Vm5pbUU1TXlYb1Jsai9kQlFWR2F6TTNjVnZrcExqcmxLYUplVlFoL28vdmNq?=
 =?utf-8?B?ZHdLTmg2QTJrVzYwa1Q2RC9Vanc3QlVNY0dTU2FzOUNtTWVHNmNMbFBoaXVO?=
 =?utf-8?B?QkYvZEVwdXRjVWgwZzBQRXlxdm1OR1VTYmZjVkRHNFEvYmdjYlZ4OU9qcmRZ?=
 =?utf-8?B?V3Era0UyanNsMjNUUEtGeUo3K1VrRWViTkRIcmtLcFcvQThmaHBNSDZLTG9U?=
 =?utf-8?B?MHB5VSt2N2tzZXZPd1hNK2M4RDByNnNVd3B5U2poSkZTY2dTUFl5ZTM0VWdR?=
 =?utf-8?B?cG9GcTRUR1M4NG9mc3VEV2tCdVJTdFYyVU1DZk9TT0FiNkd5eHdMTDlMRXZz?=
 =?utf-8?B?bkhPWkJGTFVjbnZUVllYeEg4TDlMRmFSQUVhWW5ob1ZzS3lia2M0V0J0QTZ1?=
 =?utf-8?B?WWZUaWwvaUZ1MUl2S1Z2REtkWHQrNEZBNDR0L29yS3l4OVVuWTdvY3FyWEhF?=
 =?utf-8?B?SEdtZi9QMnlCMWFHbkhuZEYvZGUvSmp2MTBndWRrcXJoUjZlMEttdzA3ck5t?=
 =?utf-8?B?U21INXNCS3djKzdTclVRcysvMks5YlJXUzF1OGhXa1ZwWGxuZWlYWkRNNUpi?=
 =?utf-8?B?Z0pZVFozZnhUZm5vMmQ4a3F3dVRudzJjdGRGdG9IVSthMnpVUHllTm9sU3JH?=
 =?utf-8?B?NGh4cThKc0lTTjVOOW1YSWFrUHJ5Y3dwRkUxalBsMy9hUFM0WlZydmVjbjVC?=
 =?utf-8?B?VWxwTlRjcEUzb0xWZUoxN0F6SlJMams0STBUUWNhdHRlWW0yYkdTRG0rb203?=
 =?utf-8?B?TXhlN00xbnB1dzJRRUtqZkVaNHhETHBzRWZHQWR1djhvRWFXZlNlRnltQy9u?=
 =?utf-8?B?cW5Pa0tLeW1UTlRKaEVpWW91NlUwRit6OHpLcWt3ZjN4Wlpzck1YdVFTMG9M?=
 =?utf-8?B?WTU3UjljRTRGU2dhL21zMkl1cjl4ZDZYcEdyZGR6Vk5FQ25vdHJJRjNaclhm?=
 =?utf-8?B?bnNvN3o4TDU1THB4Zko5cVFya05GbzQ5eVluWVJHSGZ5S3JzSXBZK3JmSFFX?=
 =?utf-8?B?TjQrSHpib3ZrS2Vwd2VWdElvYklmZ0NlazZ0WUpNN1RYVVFTUHlQdlR6ZnNU?=
 =?utf-8?B?SlpjbnF0UERycFdtV210N3Jabkx0cmRjQUZOaXpnMmp1QTF2NXZOYW56ODNy?=
 =?utf-8?B?UjNwVFFVcFI3c2V3RUtaRzR2bUFyVVBUSDlYWEZrNlN6U2VPamdheDNuclhD?=
 =?utf-8?B?bXgzNkZBVExxYzI4U3pSaksrRXhxcnNNY2JFUjFGanNOZTYwQlRoY0FHVnJ4?=
 =?utf-8?B?K0NPZUtYZ2pSQlpmOHltUjRMWFUzZkU4M0NKYmFHcittejBLaGc0c0ZrcWtU?=
 =?utf-8?B?K0FBOCtLN0FkZjdLY21ldVlDbTVxUkUxV0U4dmtpVmhSYUJZaU1VZHZPeHp4?=
 =?utf-8?B?S2xuK216b1N5aHRWRFZTVFBFV2ZzeEdQYVQvd3BtSTJEb0pjUGdZeklrOVRr?=
 =?utf-8?B?MS9WMytDQTVMcTN5M2JGT0lJR1k1ZkkxSmFhUGY3UG9RdnBNSGd5RCswVnR4?=
 =?utf-8?B?bG14QjduR29wWUM3Ym9kS2VCVGdhcng3UUIwYlhPdktKbk4wWWIvanMyNFBP?=
 =?utf-8?B?aStWendoWWdkNmVSVWJWWlMyWHFldXlQWHo4T3ZjekZBQVJUdDZmMWsxY1FY?=
 =?utf-8?Q?LcuNbjPz9zuXr+xg=3D?=
X-Exchange-RoutingPolicyChecked: J89gu8fMXWtij4y1kXaTJxCUCLLNfliJYjhVh7xkyNcnu1k1UnuDhYhlLDJj2CrrcRKXRj1HmYYhJUzESC4eWUwT4+CxRaDvkuoAHvieqqfRr/hNXA9IRpkrsaNAUNozZIDjm1J3ogJiAsi1AzSOz6gVcSyW0jJIdMCxXvGA30Ast6gal3RJUguDY5MuYxM8kM9ZswoOOPExK31WXGOsuCt6WXbFLorBOzsLMfju3f1Z6koF4e8Xf0WQwm3mL7ziSiJE4N9ECqjOsljNhUpABp6WAcJdOCnSZbCYtRD218SnUWT3ICAS7Z/wtxe7sj9VmpRhIuLxMqgjMXP0iHOvtA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0c6c3aba-1175-4008-c04e-08df544f6474
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:46:47.6240 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /VfPBkFn5pL1x6mMWKjulF6CRGG+Uv2k4XyXn43lU3/F4WVrnBBhKIjhYFymOcCbX+RznU9CbE1QM+BQF88POqKHOsefhpTY72GUZkrpb7g=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8698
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

Add debugfs file with details of all currently available VGPU
profiles.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
index 81b377830d6d6..e9a295e6e85a3 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
@@ -14,6 +14,7 @@
 #include "xe_sriov_pf_debugfs.h"
 #include "xe_sriov_pf_helpers.h"
 #include "xe_sriov_pf_migration.h"
+#include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_service.h"
 #include "xe_tile_sriov_pf_debugfs.h"
@@ -125,12 +126,30 @@ static const struct file_operations lockdown_vfs_enabling_fops = {
 	.release	= lockdown_vfs_enabling_release,
 };
 
+/*
+ *      /sys/kernel/debug/dri/BDF/
+ *      ├── sriov
+ *      :   ├── profiles_info		[ro] text
+ */
+
+static int profiles_info_show(struct seq_file *s, void *unused)
+{
+	struct drm_printer p = drm_seq_file_printer(s);
+	struct xe_device *xe = s->private;
+
+	xe_sriov_pf_profiles_print(xe, &p);
+	return 0;
+}
+
+DEFINE_SHOW_ATTRIBUTE(profiles_info);
+
 static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 {
 	debugfs_create_file("restore_auto_provisioning", 0200, dent, xe,
 			    &restore_auto_provisioning_fops);
 	debugfs_create_file("lockdown_vfs_enabling", 0400, dent, xe,
 			    &lockdown_vfs_enabling_fops);
+	debugfs_create_file("profiles_info", 0400, dent, xe, &profiles_info_fops);
 }
 
 static int simple_show(struct seq_file *m, void *data)
-- 
2.34.1

