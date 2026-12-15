Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CFDF7606A33C
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 13:12:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GynkUySE
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9603B10E181;
	Tue, 15 Dec 2026 13:12:28 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2E86C10E181;
 Tue, 15 Dec 2026 13:12:22 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797340342; x=1828876342;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=/u3yRx1n16NVMg1b2NnntPsx+/sqZMAKSHcIJLPDTGI=;
 b=GynkUySEQe8u+jH+Af4siQ6g2srHR7E65rgR7wgLT5ij+nftPsewbS1h
 6H1hb4BBG8skOcjulkHvM9KrFhlJPCokFTWPWDCpXo8692N1E32Q0m1k+
 GcWnL7za+IdmJvoQk3C8DDBjLxwKlGWNhepbjBtgs9UJaxbR6rPdYqIqX
 ypCrNeoP6HNgahs9aqh2kkvLMaWE3fCyBzv2ZWCs3BWPLkiz+2vK9m+cn
 rzV7xXr7TGWoLFRWMajY5x5ET8YG4PqGcBoKDehluG4/VYUx/sylfzk1i
 WKFebkKUYV6iPj9eyOXpskbOvdq93hQW55cEpr2hkPWjKNH2DlzG8EYiv A==;
X-CSE-ConnectionGUID: yH6S/BtcSrOA3t7L6p+TCA==
X-CSE-MsgGUID: oXVPPVDRRvqJZ2qfJIF7BA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6272525"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6272525"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 05:12:22 -0800
X-CSE-ConnectionGUID: c+Jj8gz0R/uyOq4YOyY8WQ==
X-CSE-MsgGUID: Zt3A1s97Tc2pvjEJ/2CbdQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; d="scan'208";a="16775824"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 15 Dec 2026 05:12:21 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:12:21 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 15 Dec 2026 05:12:21 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.33) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 15 Dec 2026 05:12:20 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WUArDmQ3m16n3LC3emPgkK+jIVBgmwBzLACQMzRg4K2UrmOhGZyLOK7zhA+vR9mJhB24qzdnVg6gibMEQHQoQNgh622Sjtfjvaqm5508n+CJw+HXOreWpNnNQCN4a5lBGSD3PwfJJuMx/qBe5H8/WzbCIXpj/6mNS+nElPWi7l8SA75T1fiXtYRZ7ESPQ4REG4x2bkCkdCz42BqqfImoV5+SGqTLje2qwH9qJNC1kjY0olzVMplwjA4ApbOQzJ6lQl0SJSLFQe0OLgMkpgOQjlIId+DOSJJi1wooXXEykT9jL+uV3Ewan7aBJ766OFlY6CEJC1CsUy26SNCIsEJ6Yg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=/u3yRx1n16NVMg1b2NnntPsx+/sqZMAKSHcIJLPDTGI=;
 b=LnlmioeUfQY3MvyrEBj/eOmdurt1hp1nQ3edqdQ4TyujCbY6U+PsMqCyQXBJgOnPrHt98P4UPMGRyM6IJ8YGHZFJenswHdnYS8gDoLVhA03Y10XEkS6fbb63BwjDI69w0fAenXu0EcWPSzqaYsoT3RyjSsB64vuKL1NfJyKBCvsn5W/LtSZw6tTPNlOIs8CuO4Xa5sXONkt0LdHoLPbaXFJfmmd3UxyyZv40pBCPXicppjMmR8unmC5pymmMR69KSvdo2zYnIJUhST2Kpbcsb67FxoE9p52go28mvbgyo6znDNeI+gUVUhw9jW85laLAIpub1xfymyHq+a8Bim1nAA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by SA3PR11MB9487.namprd11.prod.outlook.com
 (2603:10b6:806:47e::10) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Tue, 15 Dec
 2026 13:12:14 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0709.009; Tue, 15 Dec 2026
 13:12:14 +0000
Message-ID: <1a4ef274-59de-4b26-88d5-cdea43ed080c@intel.com>
Date: Tue, 15 Dec 2026 18:42:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 12/18] drm/i915/pipelock: Turn PSR, panel replay and
 LOBF off on pipelocked CRTCs
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261215032321.1614255-1-suraj.kandpal@intel.com>
 <20261215032321.1614255-13-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261215032321.1614255-13-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0070.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b7::10) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|SA3PR11MB9487:EE_
X-MS-Office365-Filtering-Correlation-Id: b333439d-d834-498d-f269-08df5aad092d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261022113327099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|56012099006|261028144727099003|261102123227099003|11063799006|4143699003|10067099003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: MVmICzA9xPRAx1n3gqbIEE9IujgneOR8x3uB35HEPJrmWNFjkUKknifT86SV3g5b3re0VqJ3Y9XeCq4tEL3q5X1yQo0h3/lj1UYsZtn7MMrIWxJZgYEQD3wQ/XQvSpC+t8Ym6ZCz6PwEGVzFDPGQcssoc8icGUHYxC1/azeuTWx96nD2OxMZAsVtDP2iDjr/N1lhaEtVyXHaoYlySEbtesW0lGEPEkYzQJ0m0pA2fGGRdUZsDrEZP31VfjW8A0PudHi0/ArrBhx+C2DlybgemQSBq1+hCCrk+3tpM7+7hsWQN8H+bF3JSyrOW9XDDqXQuEtzIXdneQEiHtoUPNA5MQrNZMQYXdiHPs1Yhz5fDmiJsfD7rjwu5BmEeZ+KT5stZNONkxNOQC3T7bUtozhbfRCMMFamduq9tTjzBkDD4HuWpG8jseH5ETwLFhHY9s2j/mjfedUoLIRWWsuGHK6SsRsTBORO7u6rBV1erCyeBldTtLnABrgyQgGb4m1KpBmA+JbGm6Y2e6fYUaBIU9t8xG9QyniFaKNXrqe6hN2c1kiw86J+r3z2k99YiJYmxyM0lLp8dzNSyVV77FXMuYZrASycTQNLKpECgNl4QqJUfsZsIX6X39sPMojL6R0wRVUFYL2m1eA+uxrOZsnvXnu4gg==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261022113327099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(56012099006)(261028144727099003)(261102123227099003)(11063799006)(4143699003)(10067099003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?anNiU1BiVGtmcG5yOENxVEpNaXNKbjBjemluSzdObllxb01tWjFQVVRoeFVs?=
 =?utf-8?B?ckh4dHF5algvdUhNclI3K2Vpa1Z0a1BPaE8yTlNyQ01jOHJneDJCSE5QTjd6?=
 =?utf-8?B?ekVxSGNybCs4MEN5cFg5enhSVEs1VTJCTGliQXdWZHg5Vm1oRFlQYUpWL2VK?=
 =?utf-8?B?ZG95V1JucHo0TGY5WmZud1l6dXZsVGJqWHpkQms5MVhSaC9NQ2hDQ0lCdGRP?=
 =?utf-8?B?Q3htZTh4RTJFZCtLVHRZYnNQK3V6aXNxbmcwOWEyOGkweGNHWURyV1RLZ21a?=
 =?utf-8?B?ek01NjVrMlRON0YvZVY0bWt2Ry9qNCtFbmI5STBVNXFjMnlVUUc1ckFmMkw2?=
 =?utf-8?B?d0REWjJqTDIwNTZnTkZtZmNzeDVnQ3RuQ3ZUTndDbXVFL2NGdVhqb0t4RUpF?=
 =?utf-8?B?Y1N4cFhJTGtFdHIxOFhLbUlYaTU1U0dldHY3aUVpRzl0dzgxTEFDRFo5MjNF?=
 =?utf-8?B?UzRFYUdYNy8vbUdkT0wvWDNienU1eUtzTStkelhDM1VZSnE5N21xeGt2S2tX?=
 =?utf-8?B?NWhpdVgyZDFTNmZ5OG9aZ0xWZ1h1U0l4NmZGU25ac0ZsRXN3WXdDeldCdnov?=
 =?utf-8?B?ZUVtWFRwRW1keVVMOVdwL3ZyMVdCcDA0dUVZN2QrS2xQMFVsM0VacWJKOUJo?=
 =?utf-8?B?a2k3eUdHNnB0Q2dFYUZtaENIY283a1ZsWFZab1lrVElXVzVqK05xSUd6cEpO?=
 =?utf-8?B?VlRBSkhCdkpabnlZRWE4ZjU3bGRjWUNYSnEvNmFuSERWa1B2ajNrL1pGVnps?=
 =?utf-8?B?RTFHVlcwL1BlNWJhMmFDSnBPRy9DcVhoWTlOa0g4N2VVbVI0TGFtZ2pQcWVm?=
 =?utf-8?B?azdBRExXUUIwL2RRM2lVNzFoMEgzUENkOWo1bEkwaG5ydCs4SjRFc3dhbEc3?=
 =?utf-8?B?VUZKemh5Q2FNN2pNM0ExTXlyY2dlc0NEOXdSdWV4U25abGNmTnl5blFBZFRx?=
 =?utf-8?B?RzhPTzFxTDBtUG5RSzRxdndRK2JGaTduRkVaL0lUQ3RoY2xjOHZ5Uzg2K0xx?=
 =?utf-8?B?WlE2RTlvSHpyRCtCdmJzR3dycGFjU0dHR0R4Y05rYUpaUWNoUkNmNkFiWUFF?=
 =?utf-8?B?SW9LT1o5NE5zMjNuT3NhRXVwSGN1cmdtTnlKYzZ4aWdCZGxraUVCT2ZGdjRr?=
 =?utf-8?B?VFlnb2orMUwvVEZJYkxmK05pa3IyZSsrTlI3ZUtlOThTZE5qeDE2NUErQzR5?=
 =?utf-8?B?eWlqMUlHSDZqYVQvaDI4Rk0wY2hKZzhrN2Z0OGcyNUUxMUJsZjl2dFhqSXdB?=
 =?utf-8?B?TWhCRjlyblQwcWNPUTVFQXhCdWUwREpkZWk2cnlWYkhWT3ZHcHpKVytSeHhH?=
 =?utf-8?B?S2NPdEVBS2krVi9JclFMUUxpTDFnM3g4VVhRYmFYbWpUQVZCeGVUQ3ZOR3hv?=
 =?utf-8?B?NVRnUTAxS051QUpEV1EzRzdJZUQwQXBUQjdtVEdkUlZxQkw4ZU5oclROSTVB?=
 =?utf-8?B?RUpxNitlaTU5ZExnVmpWTG9KMVF1UWg1UmhKbURhN2tJZkt1cFlyaUFPYkVD?=
 =?utf-8?B?YUhzNmlyRVRDNDBuOFVDVjJmSTlOMEdGUEFiU2xFNUtJVEZKOEpuajdOYkxY?=
 =?utf-8?B?WVMyampJUUhzTDhXV2NwOWhKN2Mxczg4NlN0ZE9KODJna2RNdllYaHVaUDRZ?=
 =?utf-8?B?bi94S0NoU3NBdmw5TU82WlFmZTFXWmN5N0R1ZHlJOE1uTHd0b3NweER0M0F6?=
 =?utf-8?B?cFV5d3dZY1g0K201d3RlL1hORkgwL1c1RVJNTVRpbzVmTGwzT0lSdTZ4V01B?=
 =?utf-8?B?YUlaMU5GOGRsN3N1VlpMdGJwKzVmREtxc3R5d1pINnBya3hzdXBFWEhqNjkx?=
 =?utf-8?B?dHR0ODhwMUgvV1k2eEZmTkJWc0Eydm5GWk9mMDd0QVlSUEJLU1U1KzFqVEFo?=
 =?utf-8?B?OUJBY0hMS2tQSnBoMjNOa0cxUWhWZE1ZUDNpcGE0Nkptb3FmTEVrSktkR0hl?=
 =?utf-8?B?bjltUnJxYnIzUzVKQUoxWjYxT0ZTNHhEMFc0Unk3MndLNXVXdHMvVEVkcmVD?=
 =?utf-8?B?VTM0VlhXL2plMXpmUU9qVUZRZWRUTGFwb3hCSVBFN3RqQkgrNUdKNGZXV3d6?=
 =?utf-8?B?TWd4eDFPMFFzb2RyR243RDFuVzdwV3dGZW9YREd2bXE3Mnh5VVdWUUNzRWJU?=
 =?utf-8?B?ODdicElSSS9JUkM2MEdOTWJ6UnprV1JwS2VESFB4dk4rUW9nek8zbk9tSlJW?=
 =?utf-8?B?NVdTNGxTcURsUzdZcVFtSGtoaVIzb3BlWW1YbUlQUW9GMlhZM05QNWJobGl4?=
 =?utf-8?B?TGZOSkNqWDkzT3VPSW5FZ2VLa1hoa01SZG1tM2dlSGlFZWkwRTJWWG9XT0JH?=
 =?utf-8?B?dllTQWJjWks1aWNiY3F5NWpWaW0wWjd0R2dsM28yUDdmSUhwM3J0b3Nxc1c4?=
 =?utf-8?Q?gIJR2CU2b2C9xiDs=3D?=
X-Exchange-RoutingPolicyChecked: V/u7MmZX/6ycQWwcj0ApXToPZWXzJK5kxj3JfBBJTwzujwYb9N/rhplMsJlLj4Iz6HfBhIYr0FvAou33f8WXIXG3xwbpz5jCd7YIu0xdWiCw6u6H33zPYEm1aE76jhDo5ULuWWqqMuhH0H6MoQIqn9RaKSLdkZ6XlAHl6h2dBbk59kWeI92Ma1tmuGugWbhExU+ZnOqmvSnLVUYaGVvisBBuo13L+UoGbnENV6IZIwCbHp1hEr5x4efQVP60O1uWtbWRkjJ/HI8podHt+NCf76DIql5bLiUN++AnUBocqGnhOb8fOOYExMSho0J60Y7VO3Xc3adQEMnx/e9zofJM4Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: b333439d-d834-498d-f269-08df5aad092d
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 13:12:14.2973 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: lb3eBxNVOBpDLhuLX7F6HSK3S5t0SY3h1zDacTlxkrTac05UXnIKgbCMJd7IvmLKPxwptazsAd1YBbAISoDaMO0FXcDKu28L2+TUlklpWoU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB9487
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
X-Spam-Status: No, score=-19.1 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/15/2026 8:53 AM, Suraj Kandpal wrote:
> PSR, panel replay and LOBF can't be used on a pipelocked transcoder.
> Whether a CRTC is in a pipelock group is only known in the late
> config, so turn them off in their late config when it is.
>
> Bspec: 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

LGTM.

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
> v9 -> v10:
> - Drop the VSC SDP recompute and the sink panel replay change, they aren't specific to pipelock (Ankit)
>
> v8 -> v9:
> - New patch, split out of "Compute pipelock groups for DP tiled displays" (Ankit)
>
>   drivers/gpu/drm/i915/display/intel_alpm.c     |  2 ++
>   drivers/gpu/drm/i915/display/intel_pipelock.c |  8 ++++++++
>   drivers/gpu/drm/i915/display/intel_pipelock.h |  2 ++
>   drivers/gpu/drm/i915/display/intel_psr.c      | 11 +++++++++++
>   4 files changed, 23 insertions(+)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_alpm.c b/drivers/gpu/drm/i915/display/intel_alpm.c
> index 897b24c7fafd..01a8e52f9bb0 100644
> --- a/drivers/gpu/drm/i915/display/intel_alpm.c
> +++ b/drivers/gpu/drm/i915/display/intel_alpm.c
> @@ -14,6 +14,7 @@
>   #include "intel_display_utils.h"
>   #include "intel_dp.h"
>   #include "intel_dp_aux.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_psr_regs.h"
>   #include "intel_vrr.h"
> @@ -293,6 +294,7 @@ void intel_alpm_lobf_compute_config_late(struct intel_dp *intel_dp,
>   		return;
>   
>   	if (crtc_state->has_psr ||
> +	    intel_pipelock_enabled(crtc_state) ||
>   	    !intel_vrr_is_fixed_rr(crtc_state) ||
>   	    !intel_alpm_lobf_is_window1_sufficient(crtc_state)) {
>   		crtc_state->has_lobf = false;
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> index 41bbd96ecbe0..4f8facffc060 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -3,6 +3,7 @@
>    * Copyright © 2026 Intel Corporation
>    */
>   
> +#include "intel_display.h"
>   #include "intel_display_core.h"
>   #include "intel_display_types.h"
>   #include "intel_pipelock.h"
> @@ -67,3 +68,10 @@ bool intel_pipelock_connector_possible(const struct intel_connector *connector)
>   		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
>   		!connector->mst.dp;
>   }
> +
> +bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +
> +	return HAS_PIPELOCK(display) && intel_crtc_in_sync_group(crtc_state);
> +}
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
> index b08b10f8da34..ac930dac1bde 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.h
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
> @@ -9,7 +9,9 @@
>   #include <linux/types.h>
>   
>   struct intel_connector;
> +struct intel_crtc_state;
>   
>   bool intel_pipelock_connector_possible(const struct intel_connector *connector);
> +bool intel_pipelock_enabled(const struct intel_crtc_state *crtc_state);
>   
>   #endif /* __INTEL_PIPELOCK_H__ */
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
> index 6c68d63a2c55..dd660cee387a 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -51,6 +51,7 @@
>   #include "intel_dsb.h"
>   #include "intel_frontbuffer.h"
>   #include "intel_hdmi.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_psr_regs.h"
>   #include "intel_quirks.h"
> @@ -4727,6 +4728,16 @@ void intel_psr_compute_config_late(struct intel_dp *intel_dp,
>   	int vblank = intel_crtc_vblank_length(crtc_state);
>   	int wake_lines;
>   
> +	if (intel_pipelock_enabled(crtc_state) &&
> +	    (crtc_state->has_psr || crtc_state->has_panel_replay)) {
> +		drm_dbg_kms(display->drm, "PSR condition failed: Tiled display with pipelock\n");
> +		crtc_state->has_psr = false;
> +		crtc_state->has_panel_replay = false;
> +		crtc_state->has_sel_update = false;
> +		crtc_state->enable_psr2_su_region_et = false;
> +		crtc_state->enable_psr2_sel_fetch = false;
> +	}
> +
>   	if (intel_psr_needs_alpm_aux_less(intel_dp, crtc_state))
>   		wake_lines = crtc_state->alpm_state.aux_less_wake_lines;
>   	else if (intel_psr_needs_alpm(intel_dp, crtc_state))
