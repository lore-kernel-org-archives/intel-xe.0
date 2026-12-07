Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F3299606A321
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EtemeaF0
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BA41110F206;
	Mon,  7 Dec 2026 10:47:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0295310F21D
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640460; x=1828176460;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=UPDgwuQSQFcfJEP+I5xmc+nCwF5kHoz1E2g2D4R63y8=;
 b=EtemeaF0fNkeuD7Om6eQ9FsbaQmvV8uDqyGJIXPz6xEW1dl2i0gwf2UL
 nbiQGo6jQ1+hQCa51n6hamLdh02o12iM0/sCO7Yf5SblPc+X1EXWJq7AU
 vBJBnMaJyjH9UY1CS7KVPy3xm3Kh7asgsoYWuGAsotsJWa8XQOPxWVzKN
 OdNYTCyb8avOzRo/CmeTFtkHZkvNivZvQxrEFmNJJy72ctpy1zl16PHn4
 C3GAt1NvYEYQ3PPTaBCTeck92tZM+vgcRSWex+m+u6kaK0V1t0HKGFUPI
 6qoU7cAvPlpGxKwxQZKW7Npy7OvX5P9tnGkdV8mNj7DNt4AMCCPSYaNP6 w==;
X-CSE-ConnectionGUID: HTyteq14TFK5LhjEhUmyjA==
X-CSE-MsgGUID: WE4rhZRbREaserSzllQN2Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5565273"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5565273"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:40 -0800
X-CSE-ConnectionGUID: 3psWCgCAR5O7PGb7tpng2g==
X-CSE-MsgGUID: +dNhj8ePRuaWlLi+eziNhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15255918"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:39 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:39 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:47:39 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.15) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:38 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=usG0Ox41tE7t+P3MmzJJPjyR62pw//tAaUr5Ui4GA0jsM2YBI8F2oGciz7z5hh1B/2rLhctGnjI4MjxFCZm6o2UI5dRWgsuqLbRfEBuPKb50pjiU9JpJUSc5flgrq7eIiGPOcnZcEc1PgTP6wy3ZEBOseobESITltAZ8Y4H8eREvxEmOFM16gNOqfS2A7NOkNOouQTC1DJ3zl7geKci0aNbLY6TmdeHkQXweJ3JdcZkoghvl+VHpYQo0o1CAcDw4lCZ2nsu8FzxVVCIfAbsUMQbWo7wDNdWVbJjQYP3YS22WAmF9lz1Bnb2njJY2Ga6Wlk3JngLDFOuraIF3VAtwFA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=UPDgwuQSQFcfJEP+I5xmc+nCwF5kHoz1E2g2D4R63y8=;
 b=NvbQQhy5K2wmP/pfCI+5TEFv0nU2HhPsVrMYdZC3sQHx8cslqPOOvXcfNL1rSv/OfmZLs3W8589rg0mkSAcuAlQ8KTaYF1e4A013mtLIvVgVLMn62hW6AgRKk4bKmZxkbA7La5FJFHaZyJFoWKLXZy8QT0frLMuk920SS6vxDbnkFonY5IUgSdvUFEV2bQO/q+QMiQI2LpBYJH+leJheQBmTV/d3iusIwohOmOwwUbiRY9tW0Uj4Hcr66QhQ4X+G5MAl4MntNf7+XZjte+D9HnNxfWksuWE/pjVSPA8TvMts/yzxrNLLAsbRDf9mKcfMAPm+UHWbzmbqS5VjNsuJ8g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB6794.namprd11.prod.outlook.com (2603:10b6:510:1b8::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 10:47:36 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:47:36 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 11/12] drm/xe/pf: Allow to select VGPU profile using debugfs
Date: Mon,  7 Dec 2026 11:46:25 +0100
Message-Id: <20261207104626.649886-12-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0012.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::12) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB6794:EE_
X-MS-Office365-Filtering-Correlation-Id: a4e646ef-c4e9-4303-0deb-08df544f8154
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261009223027099003|261102123227099003|261022105027099003|261028144727099003|261026121527099003|261026140227099003|261021121427099003|22082099003|18002099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: IyTlN4OkURg0crMXiSJqHwnMqhjZLnopjveELS7wY+BiWhwZXc+uf4sIF0hAIXTFYUZalHVmfRk8k4sclsERyvhIjoJXiJJM/fNI2C27uCdJw97enYFMcJ2ZqHrOK9VSP5QKi6RZVs6ZisF7UqA5hh0NHeIH+Zk9G1hog9WckS9dO23SQKMuiUVzd8T2hhuGYCAXFO9uDjE3m9n14ZokQaITuE//UmWAAAGDEioUhkN8NS0AiMkowwVJnxgot4Qryl/SNl0iycKWjY/Tdrodhs0WwzFjzq21g6IQlKJlSZ7TCIjbuHXLpAZ8TqdYtow8UTPiGCvfcPUqNSI5lIIc7wjgElL4dG0oxIPlfZdVdqdDHZ6mhQgwUJ9jQQbr1WY503zDhl4uJGp82GwB7k6o2yM8C1ZapL3A+swwNCGXT9ZNRaN/DY4Zp1KKslEVTvhcJjXWrApTag+exOdxaNPbnLFm1ce2j8keamcVE72MXL27HS2HkZ9eKqPVXNXClBpesqvvWvpyDtKrg1el4JriiAvhW4eq5J5qSbUvAZs5yfPFa4eVj5I9HuxwIctPEnslDQCQyyT06EWYLPaBg6UVUF3c9s+In73s4OKE6Tj1VuP14WMPPLA3tfPWfc75HV32+21wtceHVDQXfPaKHJaeWZQ8vHR9S+X+DTPOT8X74X4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261009223027099003)(261102123227099003)(261022105027099003)(261028144727099003)(261026121527099003)(261026140227099003)(261021121427099003)(22082099003)(18002099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dHVtSWJBTXZWMVhoZlpXR1pEc3ZGYnFlTHg0eFQ4UWVEbnRibURpUDE3QXRY?=
 =?utf-8?B?L2RMTUc0TjZSeDJpN0ZoZjRTWm1HY1NJeUhUSTFqOW5KRlVFRzFCc1VJaWJl?=
 =?utf-8?B?NC9tNHlsU3Q2VlFSd2w0R1c4NW56bjJpaWdmQlZZdm5CSEpvUGJvcE5wSjFj?=
 =?utf-8?B?cmRLSnlobVAvRlR2RXd5R0RxTC9wVi9yYjNlU0xkMkNEbFFYQ0s4cmlhdGVY?=
 =?utf-8?B?RHp2QzFiaWlSNnowc1Q1WUlOTVZ2RUVoSklDbG5IWG9JcDNLMGc0Tlh3R1h2?=
 =?utf-8?B?LzJOZEVSUkFYVk9XLzhySzBjWWlnMGpJbFQ5RUp5M2Rvd0J3VHNMb1ZmZ2JU?=
 =?utf-8?B?UElYNWZ2cjJHZlJTK1hpL2NvdTBzbWxwUGlmb0ZNSHhwU1ErTHNuM0dac0Vo?=
 =?utf-8?B?MGRDYlV2Tk5oUVNaVGJ2ZjFuS3FDYmxycXB3a0tuVHl0MFVkeVA4RjZHcXEv?=
 =?utf-8?B?YWExMzYvQ1JWOFhvN2NWNVkrZU5TRWN5VzRYVThRZWVCcUZVWFdPT3JtYzZT?=
 =?utf-8?B?NFR3dmc0d0JEa2hJR01hNjBDLzBIbVhQZjA1aDgrSkEwMzZCMEZZdDVGOU9F?=
 =?utf-8?B?ZUw4Z1MvSGQrLzFmYS9sZlRVMnphbmtTN3dQMm12MkNsUUVEQlVyaUNYYkdC?=
 =?utf-8?B?SFFsejFGZ1hYR3JtOExBY29vdlF4RWNFeWZLR05WS2ttdkFESnRiSEc2YVNX?=
 =?utf-8?B?LzRaMXhqKzRFRDBYKzNzRnJ0SUZsNWQwejJ0bFUwdDZHZEtLbXNHbW9RUDFr?=
 =?utf-8?B?b29taVVzWWdvYU5CaEllRXlOZm9mZEhWSkh3NFMveVdzZVB3NUlwQWFxMmJF?=
 =?utf-8?B?UVpoYStEUllaVndyalVzSVpWb25nWlFwZk5sdnVlUmI1aC9rZEJjeUJGd1lO?=
 =?utf-8?B?RFVJRjBJR1daQXVJemVhRTlyUVJZdlRxQk41R2FWMVltaStybTZ2RVRLWVNy?=
 =?utf-8?B?dkp3ZDdYVkZLSlliMHcwMitlZWhnNnhBQmxzYUNWVHBSbThxMXc1RHZPNEZB?=
 =?utf-8?B?UWQvRzdqOWNpZjhZSUU4NmUyYnp1cUM1cVNHbEhzZmJFQ2UySmQzYzl3MlYx?=
 =?utf-8?B?Y1VkVTVDdjdROEN2OWZkNG80VFI0cVZGTGFwREQyem9VWlU5SnpnTXhsa1RF?=
 =?utf-8?B?UU9jc2lsTlRHbjF6R1ZUTlg3Qk96cUN6NGJySm01R05QUjZlUTlQcWNvaXRz?=
 =?utf-8?B?ZFl5SW9wRURZZm9DZG1RRWtEZzRwSUphaGRra1IyVE5TUXlaK0pwc2l4ZmtV?=
 =?utf-8?B?WjdjN1RyN1djeFBwc1MyblNiVTArYmtVakppSmtUSnNQV2hPekc4c3VBTDdj?=
 =?utf-8?B?M283WGwzU2JmTVBpeUhQdWFUOGorR0hGZU8veHpRbHRwL1FsUCt6ekJLOW0x?=
 =?utf-8?B?eVE5TzgwRE9JekxMeEZTaVkwQ2hlWlZaeUl2TW5FWmdieTVzSmtCY0VZK3lt?=
 =?utf-8?B?Rk1pT0g2elZRRTFYbnlrTWhHM0N4MjJqN1JacmNRUWdOVzBqVmxMZi9XMXlq?=
 =?utf-8?B?dHJZelRxdDdLZ09iOXNxZm9HTzZpcGc4cEVINGVuWUhhMW8veGNqWno1ZGxk?=
 =?utf-8?B?NjJXL3lWbGNBSUh5Rk1PNFBSaU0vRTFBQ0VBUUZrWG5ONE0rbzVhckM3M25i?=
 =?utf-8?B?SU1ka0l4N3N0UkU1amRrcld3dzFvSUdyQXFMN2NzdDVlbEhQaHpVYnpZd1pT?=
 =?utf-8?B?NFc5d3grZmxYTjZXMklYZXp4YW9zZklyb2JSdVU3NThXZHJLdjUrSmhvbXVt?=
 =?utf-8?B?bDdIeThDekRQUWpKRk1CQW83S3IyZ0FYNTlPdGpOaEQyekpTeld5RXdOaThh?=
 =?utf-8?B?N1k1VGxLVm1RV3pjK21kZUIvdDJua28wVmxBY3VveGcyQWpWeE1VVk9RL1E0?=
 =?utf-8?B?M3BXVmJMcTlibVVvMnF3T203MHROZkVXcWxMV05icnVzUStob0l5dDQ4Wlgr?=
 =?utf-8?B?RngrVkNsTWRlYmFBSklxUk9meHVKRTl3bVowVytpSldmKzZncWZydTFicTNk?=
 =?utf-8?B?SHR0SDBaNFN3MzFtQ2dzOXRXM1o4eU51d0x1MXg2U3VmbDRUTXA2RVFJdTJQ?=
 =?utf-8?B?SVlZZDZyYWtWR3oyY0RLTGJoKzBGVWd1M2ZubDFDL29JcVFMUEczUnZ5c2hi?=
 =?utf-8?B?Y1VwYUFja0gyTm10b2hURWNMbkgvMk9peWp1QTJVRHQydU1EQjIvQ2lXVGJQ?=
 =?utf-8?B?NC9oQ0ZLTXVxMXNmRnFKS3plYkdNTFJFVkJENkcrTEUxUm9Sa3BBVDZiemFa?=
 =?utf-8?B?dElwSWgxRGkzeGRDdWxjVHJMakNGM2krbXdvdGV6RXNFQzU0SE1mSDdONFlB?=
 =?utf-8?B?RHVVTVVVNjZOOWpQb2NLZGxLR1R3SzZOZTZ4Zk92NTJWcEdZTHpLRjBVRC9r?=
 =?utf-8?Q?JAtvM99CrLpi5b94=3D?=
X-Exchange-RoutingPolicyChecked: On4uvJuZuZK+Jaxen8/zjoCVixyItg/Lp4Rh1aimIUPA4hp5FDinKuyFgB1PqFNYL5vQeQLtVfv4zcBOLd7S9jJVbfSBdu2VybWzQADLFIjVZMUSbg6+XunC6C7yGPh9Z1E/BN9vri5v0CMxasXk2TFLRzerqcYn9r2SmZaYj/UYgAj9gO4+HM6gEdZckRxHPhieOSs7vvbhC8kzkC1rDqhqQHiPSPeH5wUToOBul32swQs6YhPYJtswu2Gi4N9m3C3b5yuBr5WIVq9ppZLWunL4zMvwkDYRFjA28vZPQKUM0nUXCet6imO/K43VdD6nIKAi1PjQCBKoaHBVs/9uGA==
X-MS-Exchange-CrossTenant-Network-Message-Id: a4e646ef-c4e9-4303-0deb-08df544f8154
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:47:36.0191 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: WQoKf45tlR4H3/ANb1XBHkSkjTZcW/SBPu/L2+xmNLIAEl5khAYxcLvmQZhUM3DJwv9bs8W0ydZ4JJ+fzhkywP/eirzfS25+k7OgcxThlx0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6794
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

With all pieces in place, we can now allow to view and select the
VGPU profiles using the debug/dri/BDF/sriov/provisioning_mode file.

When read, this file will display the current and available modes,
including predefined VGPU profile names. The currently active mode
will be enclosed in square brackets, like:

    [auto] custom VGPU_1 VGPU_2

Writes to this file will switch the mode or select the VGPU profile.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c | 82 ++++++++++++++++++++++++
 1 file changed, 82 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
index 1d59b5826b0ea..43bf7598c30a0 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
@@ -20,6 +20,23 @@
 #include "xe_sriov_printk.h"
 #include "xe_tile_sriov_pf_debugfs.h"
 
+static void emit_choice(struct drm_printer *p, int choice,
+			const char * const *array, unsigned int count)
+{
+	unsigned int n;
+
+	for (n = 0; n < count; n++) {
+		bool chosen = choice >= 0 && n == (unsigned int)choice;
+
+		drm_printf(p, "%s%s%s%s",
+			   n ? " " : "",
+			   chosen ? "[" : "",
+			   array[n],
+			   chosen ? "]" : "");
+	}
+	drm_puts(p, "\n");
+}
+
 /*
  *      /sys/kernel/debug/dri/BDF/
  *      ├── sriov		# d_inode->i_private = (xe_device*)
@@ -331,6 +348,70 @@ static const struct file_operations profiles_import_fops = {
 	.release	= profiles_import_release,
 };
 
+/*
+ *      /sys/kernel/debug/dri/BDF/
+ *      ├── sriov
+ *      :   ├── provisioning_mode	[auto] custom VGPU_1 VGPU_2
+ */
+
+static int provisioning_mode_show(struct seq_file *s, void *unused)
+{
+	struct drm_printer p = drm_seq_file_printer(s);
+	struct xe_device *xe = s->private;
+	const char **modes;
+	int count, active;
+
+	count = xe_sriov_pf_provision_query_modes(xe, &modes, &active);
+	if (count < 0)
+		return count;
+
+	emit_choice(&p, active, modes, count);
+	kfree(modes);
+	return 0;
+}
+
+static ssize_t provisioning_mode_write(struct file *file, const char __user *userbuf,
+				       size_t count, loff_t *ppos)
+{
+	struct dentry *dent = file_dentry(file);
+	struct xe_device *xe = extract_xe(dent);
+	char buf[XE_SRIOV_PF_PROFILE_NAME_SIZE + 1];
+	int ret;
+
+	if (*ppos)
+		return -ESPIPE;
+
+	/* don't let a truncated name match another profile */
+	if (count >= sizeof(buf))
+		return -EINVAL;
+
+	ret = simple_write_to_buffer(buf, sizeof(buf) - 1, ppos, userbuf, count);
+	if (ret < 0)
+		return ret;
+	if (ret != count)
+		return -EFAULT;
+	buf[ret] = '\0';
+
+	guard(xe_pm_runtime)(xe);
+
+	ret = xe_sriov_pf_wait_ready(xe);
+	if (ret)
+		return ret;
+
+	if (sysfs_streq("", buf))
+		ret = -EINVAL;
+	else if (sysfs_streq("auto", buf))
+		ret = xe_sriov_pf_provision_set_mode(xe, XE_SRIOV_PROVISIONING_MODE_AUTO);
+	else if (sysfs_streq("custom", buf))
+		ret = xe_sriov_pf_provision_set_custom_mode(xe);
+	else
+		ret = xe_sriov_pf_reconfigure(xe, buf);
+
+	return ret ?: count;
+}
+
+DEFINE_SHOW_STORE_ATTRIBUTE(provisioning_mode);
+
 static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 {
 	debugfs_create_file("restore_auto_provisioning", 0200, dent, xe,
@@ -340,6 +421,7 @@ static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 	debugfs_create_file("profiles_info", 0400, dent, xe, &profiles_info_fops);
 	/* the full debugfs proxy doesn't support the .flush, which does the import */
 	debugfs_create_file_unsafe("profiles_import", 0200, dent, xe, &profiles_import_fops);
+	debugfs_create_file("provisioning_mode", 0600, dent, xe, &provisioning_mode_fops);
 }
 
 static int simple_show(struct seq_file *m, void *data)
-- 
2.34.1

