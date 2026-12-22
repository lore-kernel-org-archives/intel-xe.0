Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D27BB606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 05:04:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OjM55eoG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 92FE410E3C5;
	Tue, 22 Dec 2026 05:04:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 48D4510E331
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 05:03:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797915839; x=1829451839;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=rnOMAPOPqf6s9e0DibmXOXy6Hd4AHpsHWKAY1r/ZbyY=;
 b=OjM55eoG1+EfAbMhdafLNbxl/J0MN8SJ98klL6y1g+Ckm53wAy5XKKOj
 nrT0vvMESNzUHM0Af8wzS1DWPThfe4gjrXtyna53RKcatAmn5T92b+Wov
 ztR710NwlHyfJSeBA7yp4DgNHchp+6PFD+9YBzfqBc8B9EIw4TqhWgVuJ
 0hxNH6QhwF+7Ig4gX4MZ14+JZlrHS6C2xyt+RNX0MjA0tWVDPDmWkIP97
 AzrBUefeXmxhwSM4YIqtZqYRvGRyOfEfXBx/QXXAa6T1pUbQiV6J7LnLk
 MH3PlVg2moUjOit5aeMLOtCysXoaVr+jClgT5nKZ7SUjRjXrwUtt+IYo8 w==;
X-CSE-ConnectionGUID: 2a0HgpqpSuiyCv6ixPyP4w==
X-CSE-MsgGUID: +W1eNCCBThCjA6EeBOUVYA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7150559"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7150559"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:03:58 -0800
X-CSE-ConnectionGUID: LsGAmJ6NRoqC6LO2OXDT4A==
X-CSE-MsgGUID: ceylTQhGSZ2gkAH+nHTeNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; d="scan'208";a="16078100"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 21 Dec 2026 21:03:56 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:03:25 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 21 Dec 2026 21:03:25 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.48) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 21 Dec 2026 21:03:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=RY+yFifE5Du30/7ivTv9t49xH/V5ZXBp/SANtjoH1ZXr2izJoFDWer4HRXDfCvuAX0W5/M6SvHkLsX1zVhLF97IOm9KSRLonJC0j4YC8i0+8k+LXgSE0nB3mrsAYEpOTWvGuYwo7TkCvCXydaU+RnvhtoPySL3AMyasbd4YUn+0R7d3n/t+1Py4hE4dNQos7yOLozyicWj0rn9P9JdAdnoS2kCRIfg6nv3RII8u0+rosU4ODKEyL8/LZ8G5cIi37qtZHTexApXgaiY1EjVWt/5s8Tukx4SWuEk26lclI8Bzf5XKWTGzZc59SeUXGsXIvrFD9t02YkJJufDodqA2KAA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rnOMAPOPqf6s9e0DibmXOXy6Hd4AHpsHWKAY1r/ZbyY=;
 b=rWKNYiyC4NWsAPAWHMPbM39ebs5YjyuiLZGChOXDy6ixuPqDK+mEJaOGzQHglwBri++n9b24MOKOBMpVmXURqEwmoYoSNApivwOLc0oNwbW+FXqR2V+Gu9f+MeXFjOwt+3pstA6FIc2WzLOC7xmQlZyogLfsAI+RKDchbQo0JBXCukm6tFw1KVt1eExUAGnG2uvCwVOSMRKwZdvvb4WlxNa6nwMTQOwBy5iS1JnUmDtPS1s3Z4upbqN65JpLWUuNq+BL+Qk109EuLDfyCtBadZxnmjxJudi0oENXUxqEeSM+0AM0N/lnrLAQ3fNKS8pBCFrgIf8++Cg1bO+Qo8RLWA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by LV1PR11MB8849.namprd11.prod.outlook.com
 (2603:10b6:408:2b3::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 05:03:22 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 05:03:22 +0000
Message-ID: <38c95628-483a-403c-8165-b8a9570e6001@intel.com>
Date: Tue, 22 Dec 2026 10:33:06 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 6/7] drm/xe: Add a Kconfig default preempt timeout for
 compute engines
To: Matthew Auld <matthew.auld@intel.com>, <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Matthew Brost
 <matthew.brost@intel.com>, Matt Roper <matthew.d.roper@intel.com>
References: <20261214112718.4100250-9-himal.prasad.ghimiray@intel.com>
 <20261214112718.4100250-15-himal.prasad.ghimiray@intel.com>
 <3459c5ff-5776-4f74-8ba4-6e6063f68099@intel.com>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <3459c5ff-5776-4f74-8ba4-6e6063f68099@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0361.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:219::7) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|LV1PR11MB8849:EE_
X-MS-Office365-Filtering-Correlation-Id: 191e2fba-05d5-49a4-5843-08df5fe8e6fd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|18002099003|10067099003|261022075727099003|261028144727099003|261009221227099003|261022105027099003|261009221727099003|261026140227099003|261009223027099003|261021123027099003|261009223327099003|261009220027099003|261102123227099003|261021121427099003|6133799003|56012099006|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: dr8LPeBcF9JXt8k7YR6UisO+8ibjJ9zCWPCOSSStPMqOCED7dJiN+nFIPNkDA1WADKhsASXg9Igv1h4bltho4p5GsDVBpMOrky4J1Kq/4J2ZFR0hHsv5VNCZCDPpfstdd8Za1yR+UoVrjSfY09e0qPK5PHo0KmbeQEiZWOI0+MDzldtTSYQrHj0eSPIZwo0iEfWCb0yKIoBlI/XsKKK6tv84Nm80nw497TAefyk0hfIodLc8o7mGdxpfFGic6Q8tqM63X61NYMkTaa6z8ANB84hO31KodmyQRa3jzfN1XY05Ha2OUpqUC4AXGHcVq4gydYu0l6naWlvKDssiRJq5z9F2lzrHmaiRXjp0o06d5LJGu4QkJ+ps0s9F0jlW+L4ccoQplMbJRS0OQokHaAYnRKQhCCKSefII5FdjNuB0YqkLmxep0KX/XEmgZHHtq9GAg5oxiy9f56CD4P7++g/By+hlR+l1TVTl6xyvi6fKmi9kezSDD1dwCf83s8Uqm2Vrs27XVWk8BaKRC4S5tiV6ug0shPFR2sbcWPYYMfmxjtSC8+ciCa0Bd12oC6Ld8ntZv3dskkhh3RedSuR0Ws06Cfzgl49gjhCj0J/6PRU/cOsuCbV3abcDtLfNzbw6LpAmYNy+dma/EhlMiEVxH8TdSr7+r/oXcT2H5H/50hVIuhI=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(18002099003)(10067099003)(261022075727099003)(261028144727099003)(261009221227099003)(261022105027099003)(261009221727099003)(261026140227099003)(261009223027099003)(261021123027099003)(261009223327099003)(261009220027099003)(261102123227099003)(261021121427099003)(6133799003)(56012099006)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dzA4dzZtL0NtZGljVGc0cFhlbTRQY3dtMTZQczYrS0FDLzhXdmhJYUw3b2Fv?=
 =?utf-8?B?MFZVVE90Y1VCWWloMFFEbWJuRTZxU1hKNEJza0VWcWo1V0syZ2FOcnpLSGVW?=
 =?utf-8?B?dVhFVVZ4VjVaRjlsZ3RidWR1MGNVbFIySG9jYjBMOG53ejJkWlF2ZG9iMzIy?=
 =?utf-8?B?cEpsWU95ZzJ0YU1BNmdoQ3RtSWRTakFiWG80QXI0djgxb2hGb1dxc3pmN25E?=
 =?utf-8?B?elpucW5aNUc1TnVmak9jcURjeC84ZTl0enpxVmJ3WjJRT1plMFBNRXVRNGdN?=
 =?utf-8?B?ZkhxM2lUd1BBOHhMbzlRRHFlNTVjQllZWkV4M2tLTEtJWW5tTGRib1dWd0l4?=
 =?utf-8?B?S2h2S3BkNWczM3pQRmVlbU9sanZtVVpvNGpSWkR4TEdVRmdZRUFEY2xBc2I5?=
 =?utf-8?B?clQwSFdnajZWZk9TZUtUQVJSZWQzeUlSTU16QVB5NWFDM0dyNC9UdFlTWHFZ?=
 =?utf-8?B?SmVvNFRpam53aThwVDdjUkt4K2J2Zmtrd0NONjRyUFhHdS9CYzRScTUrSk50?=
 =?utf-8?B?MXNaTkJMQ1VDQWQyY1FvSnhtaFZkb3hvUmtIQ1hmNFhEcmw3QmdxaVF1T3ZS?=
 =?utf-8?B?cnY1RXRxUW5PeGp6ZG1YZDVZN1BldTV1aTBkZ3VUYlF6dDE0RlhLc0FHWFdz?=
 =?utf-8?B?QVFRMVRuOHZBcDg3bTV0Szg5RGtyWGtQYi9zSHgxMFVUaGR0MFNsSnpGL2VU?=
 =?utf-8?B?bGdrNW45cWVWdVphbXBjaUJETkRUaDdVRGM1L3BqMThOZXF2T3lqTE5CNDZO?=
 =?utf-8?B?NFBrWS9QR1ZCOCtXWE52ZmZQczMrcTFvZjhGeVkrNEZNRWRneTJhRXA3cm8w?=
 =?utf-8?B?OEZYb2J1YXpDdlp3QW5yUVVKMDhtbThWMXNKK2FSQzBFUDNmYzlxU1RPSm1m?=
 =?utf-8?B?dFNyb0pvNEF6dDl0VzZXK3lua1VwNE5hcjJDRmFqZ0h2WWdIT1ZLM2hIdEFM?=
 =?utf-8?B?RUtaU0JiWXo3cE1XeUJKdGQ0U1lCMUM0cTVzanVDK29tRFlUM0xHaFVyUVhi?=
 =?utf-8?B?eCtIcHNiUWZsK3pWK3YxTm5OYTk0dk9pSEcybmpQOWJ0S2xJMENWenVkSjJw?=
 =?utf-8?B?R2tVSUoyUWdKYU1XK0dESWRmd2NoWkx3ZjdBU0JOckJlV2VUSWdEeC9BK3dl?=
 =?utf-8?B?d252b0JrMlJ2OHZkK0FzRnZsQXd5UE9vOXN5NDJVNkFpbnN5ZEc4Smo1T1o5?=
 =?utf-8?B?SUN3S1hldzA1d1plbGZ6UkVodk85cEJqKzM0YmFLUGxrOUlMZlhiRXdIaEg3?=
 =?utf-8?B?U2FPNXVKTFl6VkdTQUI3TTRvclNXelE1bXlkTGFlQ21xRGIxMDdTMUxwbG1Q?=
 =?utf-8?B?ODhsNGNVU0s0N1FORk42WG1PQnpnV0hIQWYvNWQxRGdvZ2M1Q2RocS8zcjVU?=
 =?utf-8?B?M2V4V3F2SUxWQ0E2UnJ0NklJdTlIVklBQXhWL1pIRGlWTTNZZ1FSQ2FTTWd4?=
 =?utf-8?B?V3hyNGtucEFPbUVnWDdjUlRDb3QxaFJJa29RR0M5STQwdlVUMmVXdHhmdWVN?=
 =?utf-8?B?RVpWcENoc1Nyc2RpdElybXU5aHljVDNHSE8zZ0gzejl2NnZYbXRvbmJab1Zv?=
 =?utf-8?B?QkNsVGZmNCtKbjVIaVl0WFZ1R3JBZXh6UVNkbkpjK3J2SUtTUlJ6NW1ia00y?=
 =?utf-8?B?NlVIK1JURlJCaGdLWjhuenJkbXliUU1zY3l5MDJ6bmxpdjFtbVdnTzJYMzVR?=
 =?utf-8?B?Wm9tZ3hiUWFqWVJKS3NMUlg5UExLSUhNNG1NdHUyWEk0ZU1BNi95Q2dvVUc1?=
 =?utf-8?B?MmVUaHpWaW1lRFpwZ2JCVFN2Qm9nUk1KZ0wwZEZFTGRDVUZMQU5iOHhtTTlE?=
 =?utf-8?B?aVM0bWxySE5nd25Kd1NDZU8wVWQvTVd5bUs1em02V3AwM3gyWFVNbVRtd1lm?=
 =?utf-8?B?ODIzWU1zZ1dlSitWUE4rNTV1bXJ3bzB3ejYwcjBnZDJ4bXNydTRGU3lJR1pi?=
 =?utf-8?B?MHl1NkhKTkYzMkl4N2V6U0s2YVRkZXJ2S2FKN2VZVXVWUmJpTTRURlFnWUlq?=
 =?utf-8?B?U0N0bmlFOWU4NzIzaGk1WEN0OTAwUTFWRyttcjdPajFJRXR1Q0NWVU94TTBL?=
 =?utf-8?B?czRMdDhUQ3pibzl3UWlqc0dWNnRIeTMrSWFEQk5kaDUyTlVQYnZTb3RxbHJF?=
 =?utf-8?B?Y0tKbEVsZHhyZWxtdFVkL2xNNHhkWkx2Vm15aFRGNWhmS0R4ZFREbkRoOUlB?=
 =?utf-8?B?TVpjNDBPRUdneFN4aHNSUXBPVlBOaVEvcEJBN2Zia1ZINnJLNXFiUTd6eGlp?=
 =?utf-8?B?U3JqSEdxUks5d29HdjFmZWVVSWJWWXR1aXJIaVo0dC80Y3YyajhEc3FIa2pN?=
 =?utf-8?B?dDA5U3BlT2hzeWw0R0xwc25TSkFhKzFhZlZ4Njd0a2t4TGw5QnF4cWhxZ01Q?=
 =?utf-8?Q?oBpj9hkWNUW+zhOQ=3D?=
X-Exchange-RoutingPolicyChecked: oICouOK+6UenEWVe/Yp+oXIfAtM6I2ZxEfpAUCuavgT2SDVkp9t/uNYXWpwjMM6md0WzyVrNy3dxlUSV8jnLb1xpCqVWLvSTXIoxVQ5CTd/Ufe42RnQWaDK22GScbo4jVlnwLRW9ye4HDwEmtl1A2kZUBLF8Cio+lYS9VLaVQ59AHpiMeBY9z4DENf8jT2WyqLnfmqEb+u+pvhfRRf8e6VPKwCfieqCpuCCuUEHXdl8Kh4377Kbsvu4j2UDyL280qEFTy5qamo40R9I8KN4fLLPfyMsC9Q9jHMPxj72Rq4+OAzPNh3nh+dQUhbDV+7wg74+qYBxDYqBihHYPQsor4w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 191e2fba-05d5-49a4-5843-08df5fe8e6fd
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 05:03:22.3407 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 8sMa+9R+yHvsUqwh9aXG13RihqVsi84BmJnOS5Hzw4vnxH5xG7mbXQZ1GuTKP7pagLO+nc2F1miluKy9GhD/DpF4CCi978L0KI/gG8ZRmp4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV1PR11MB8849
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 21-12-2026 23:11, Matthew Auld wrote:
> On 14/12/2026 11:27, Himal Prasad Ghimiray wrote:
>> Compute contexts using thread-group preemption can only be preempted
>> once the thread groups already dispatched complete, so preemption
>> latency is the remaining run time of those thread groups. With the
>> 640ms default, well behaved compute work is reset whenever another
>> context needs the engine. The preemption granularity is selected by
>> userspace per context, so this is not specific to one platform.
>>
>> Add DRM_XE_PREEMPT_TIMEOUT_CCS, defaulting to 7.5s as recommended by
>> the compute side and matching i915's DRM_I915_PREEMPT_TIMEOUT_COMPUTE,
>> and use it as the initial preempt timeout of the compute engine class
>> on all platforms, and of the render engine class on GTs without CCS
>> where compute work runs on RCS.
>>
>> A compute job can sit unscheduled behind another context for up to
>> that preempt timeout, so default the compute job timeout to the preempt
>> timeout plus one second, but no less than 5s and no more than
>> DRM_XE_JOB_TIMEOUT_MAX, to keep it from being reported as hung (8.5s
>> with the defaults).
>>
>> Both can still be changed at runtime through the sysfs
>> preempt_timeout_us and job_timeout_ms knobs.
>>
>> v2:
>> - Also apply to RCS on GTs without CCS
>> - Add Kconfig range for DRM_XE_PREEMPT_TIMEOUT_CCS (Sashiko)
>> - Round up the derived job timeout using the margin define (Sashiko)
>> - Update Kconfig help texts (Sashiko)
>> - Use DIV_ROUND_UP_ULL() to avoid a 32-bit overflow (Sashiko)
>> - Mention the 5s job timeout floor (Sashiko)
>>
>> Signed-off-by: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> ---
>>   drivers/gpu/drm/xe/Kconfig.profile | 22 +++++++++++++++++++++-
>>   drivers/gpu/drm/xe/xe_hw_engine.c  | 19 +++++++++++++++++--
>>   drivers/gpu/drm/xe/xe_hw_engine.h  |  5 +++++
>>   3 files changed, 43 insertions(+), 3 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/Kconfig.profile b/drivers/gpu/drm/xe/Kconfig.profile
>> index dd3985e502b8..d4f9d0453333 100644
>> --- a/drivers/gpu/drm/xe/Kconfig.profile
>> +++ b/drivers/gpu/drm/xe/Kconfig.profile
>> @@ -16,7 +16,8 @@ config DRM_XE_JOB_TIMEOUT_MIN
>>   	  job_timeout_ms knob, regardless of privileges.
>>   
>>   	  Note: the job timeout default (5000 ms) is hardcoded in the driver
>> -	  and is not configurable here. Use the sysfs job_timeout_ms knob at
>> +	  and is not configurable here, except for engine classes using
>> +	  DRM_XE_PREEMPT_TIMEOUT_CCS. Use the sysfs job_timeout_ms knob at
>>   	  runtime to change the engine-class default.
>>   config DRM_XE_TIMESLICE_MAX
>>   	int "Hard upper limit for timeslice duration (us)"
>> @@ -52,6 +53,25 @@ config DRM_XE_PREEMPT_TIMEOUT
>>   
>>   	  The range userspace may write via sysfs is bounded by
>>   	  DRM_XE_PREEMPT_TIMEOUT_MIN and DRM_XE_PREEMPT_TIMEOUT_MAX.
>> +config DRM_XE_PREEMPT_TIMEOUT_CCS
>> +	int "Default preempt timeout for compute engines (us, jiffy granularity)"
>> +	default 7500000 # microseconds
>> +	range DRM_XE_PREEMPT_TIMEOUT_MIN DRM_XE_PREEMPT_TIMEOUT_MAX
>> +	help
>> +	  Initial preemption timeout (in microseconds) for the compute engine
>> +	  class, and for the render engine class on GTs without compute
>> +	  engines, used instead of DRM_XE_PREEMPT_TIMEOUT.
>> +
>> +	  Compute contexts using thread-group preemption can only be
>> +	  preempted once the dispatched thread groups complete, so a short
>> +	  timeout resets well behaved compute work under concurrency.
>> +
>> +	  The default job timeout of these engine classes is this value plus
>> +	  1s, but no less than 5000 ms and no more than DRM_XE_JOB_TIMEOUT_MAX.
>> +
>> +	  It can be changed at runtime via the sysfs preempt_timeout_us knob
>> +	  and must be within DRM_XE_PREEMPT_TIMEOUT_MIN and
>> +	  DRM_XE_PREEMPT_TIMEOUT_MAX.
>>   config DRM_XE_PREEMPT_TIMEOUT_MAX
>>   	int "Hard upper limit for preempt timeout (us)"
>>   	default 10000000 # microseconds
>> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.c b/drivers/gpu/drm/xe/xe_hw_engine.c
>> index 7f304b9fe0e1..17c16edbcb48 100644
>> --- a/drivers/gpu/drm/xe/xe_hw_engine.c
>> +++ b/drivers/gpu/drm/xe/xe_hw_engine.c
>> @@ -516,6 +516,7 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
>>   				 enum xe_hw_engine_id id)
>>   {
>>   	const struct engine_info *info;
>> +	bool compute;
>>   
>>   	if (WARN_ON(id >= ARRAY_SIZE(engine_infos) || !engine_infos[id].name))
>>   		return;
>> @@ -545,14 +546,26 @@ static void hw_engine_init_early(struct xe_gt *gt, struct xe_hw_engine *hwe,
>>   	hwe->engine_id = id;
>>   
>>   	hwe->eclass = &gt->eclass[hwe->class];
>> +	/* Without CCS, compute workloads run on RCS */
>> +	compute = hwe->class == XE_ENGINE_CLASS_COMPUTE ||
>> +		  (hwe->class == XE_ENGINE_CLASS_RENDER && !CCS_INSTANCES(gt));
>>   	if (!hwe->eclass->sched_props.job_timeout_ms) {
>> -		hwe->eclass->sched_props.job_timeout_ms = 5 * 1000;
>> +		/* A compute job may wait out another context's preempt timeout before running */
>> +		hwe->eclass->sched_props.job_timeout_ms =
>> +			compute ?
>> +			min_t(u32, XE_HW_ENGINE_JOB_TIMEOUT_MAX,
>> +			      max_t(u32, 5 * 1000,
>> +				    DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS, USEC_PER_MSEC) +
>> +				    XE_PREEMPT_TIMEOUT_MARGIN_MS)) :
>> +			5 * 1000;
> Maybe split this up a bit? I think easier to read:
>
> u32 job_timeout_ms = 5 * 1000;
>
> if (compute) {
>          /*
>           * A compute job may wait out another context's preempt
>           * timeout before running.
>           */
>          u32 preempt_ms =
>                  DIV_ROUND_UP_ULL(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS,
>                                   USEC_PER_MSEC);
>
>          job_timeout_ms = max(job_timeout_ms,
>                               preempt_ms + XE_PREEMPT_TIMEOUT_MARGIN_MS);
>          job_timeout_ms = min_t(u32, job_timeout_ms,
>                                 XE_HW_ENGINE_JOB_TIMEOUT_MAX);
> }
> hwe->eclass->sched_props.job_timeout_ms = job_timeout_ms;


Agreed, that reads much better. Will restructure it this way in next version.



>
>
>
>>   		hwe->eclass->sched_props.job_timeout_min = XE_HW_ENGINE_JOB_TIMEOUT_MIN;
>>   		hwe->eclass->sched_props.job_timeout_max = XE_HW_ENGINE_JOB_TIMEOUT_MAX;
>>   		hwe->eclass->sched_props.timeslice_us = 1 * 1000;
>>   		hwe->eclass->sched_props.timeslice_min = XE_HW_ENGINE_TIMESLICE_MIN;
>>   		hwe->eclass->sched_props.timeslice_max = XE_HW_ENGINE_TIMESLICE_MAX;
>> -		hwe->eclass->sched_props.preempt_timeout_us = XE_HW_ENGINE_PREEMPT_TIMEOUT;
>> +		hwe->eclass->sched_props.preempt_timeout_us =
>> +			compute ? XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS :
>> +			XE_HW_ENGINE_PREEMPT_TIMEOUT;
>>   		hwe->eclass->sched_props.preempt_timeout_min = XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN;
>>   		hwe->eclass->sched_props.preempt_timeout_max = XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX;
>>   
>> @@ -1027,6 +1040,8 @@ int xe_hw_engines_init_early(struct xe_gt *gt)
>>   
>>   	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT < XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN);
>>   	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT > XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX);
>> +	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS < XE_HW_ENGINE_PREEMPT_TIMEOUT_MIN);
>> +	BUILD_BUG_ON(XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS > XE_HW_ENGINE_PREEMPT_TIMEOUT_MAX);
>>   
>>   	for (i = 0; i < ARRAY_SIZE(gt->hw_engines); i++)
>>   		hw_engine_init_early(gt, &gt->hw_engines[i], i);
>> diff --git a/drivers/gpu/drm/xe/xe_hw_engine.h b/drivers/gpu/drm/xe/xe_hw_engine.h
>> index 33d787636654..b08194e08006 100644
>> --- a/drivers/gpu/drm/xe/xe_hw_engine.h
>> +++ b/drivers/gpu/drm/xe/xe_hw_engine.h
>> @@ -38,6 +38,11 @@ struct xe_exec_queue;
>>   #else
>>   #define XE_HW_ENGINE_PREEMPT_TIMEOUT (640 * 1000)
>>   #endif
>> +#ifdef CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS
>> +#define XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS CONFIG_DRM_XE_PREEMPT_TIMEOUT_CCS
>> +#else
>> +#define XE_HW_ENGINE_PREEMPT_TIMEOUT_CCS (7500 * 1000)
>> +#endif
>>   /* Slack for GuC to reset a non-yielding context and run the waiting job before its TDR fires */
>>   #define XE_PREEMPT_TIMEOUT_MARGIN_MS 1000
>>   #ifdef CONFIG_DRM_XE_PREEMPT_TIMEOUT_MIN

