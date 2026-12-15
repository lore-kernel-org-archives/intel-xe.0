Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5184E606A31D
	for <intel-xe@archiver.kernel.org>; Tue, 15 Dec 2026 06:40:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UZ9il0cy
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C9B010E1BF;
	Tue, 15 Dec 2026 06:40:43 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6898110E1BF
 for <intel-xe@lists.freedesktop.org>; Tue, 15 Dec 2026 06:40:36 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797316836; x=1828852836;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Az99Kuewk7W93pzSYkyUl4/++ypLl+Y8Euvgqs7fRTg=;
 b=UZ9il0cyikZvY9pjgj0xBDYCE5kGaxe2NsS8abWAjRwr8JpAH1H02daG
 lFex/MmeCvUATmEB8eb77P4hGc4IUN21D5wZX1Ttr33X2S69q/RMGdbfk
 jgUkIlgjlBuVePKDtI1OKmr0tfN/wiJb/eqvsqM/oDP6mrbeSXx3M3ERr
 VnAvOmax25VYfWp5w7NjrMGU8WUgkLH9XyAptKTGjiq1xmueUjT9Fx8ED
 2d+d+tkU/9vLHyL2+2wcR0IgB31MhW0z/L7CvhU4Smbgieu2FYYXCnF6U
 ypsGLecGSHT39MBdrbLWeaPkInayGpKbnbOuWDN5PfJMWjIDOpPQ1uIlm g==;
X-CSE-ConnectionGUID: 5iM0kGNvS4WkFvgjri6UnA==
X-CSE-MsgGUID: VWMq1wHZSEK+QmFL610NiA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6286342"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6286342"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 22:40:36 -0800
X-CSE-ConnectionGUID: KfeJJEkeQou7VpEdOE09kA==
X-CSE-MsgGUID: UjJQTwgCQ46ZOkpEDCKeKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; d="scan'208";a="16672213"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 22:40:36 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 22:40:35 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 22:40:35 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.38) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 22:40:35 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=qm+DyT+Qy/o1Ak0PAq6qw2UKQ8BiEpnFUknrLYXqxWmtn5XFdQP/m2csYlyeKwLUPPfJ5lNKynkvDo4acs3zOd+n5itrB1G0OSziimuZUodxHnuohTQFVTWAmGPNE3M/TfyBgbY0QjPAqXlU9QP8X7xTQ8bmAhjDz/ggWf25BFAzW4rk6/5CC66b2DnF/TDRmwyanXqZ6Ot7H13PDOgicfWQYy+621A6fLwEoGdo6GhkIKuB9sFjReuDUybYuj+FYWN8hhTnkN7/owwAwcubmN1+kTqSp/BOLC8j91w+FR80nh+txUfGQqxxGhKfIVUyyucZUUOVpW7ICXLwjZd13Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Az99Kuewk7W93pzSYkyUl4/++ypLl+Y8Euvgqs7fRTg=;
 b=TtB2sN8i3RX20025Vlg3rugnL9hJrFXSIYmMuD+IGscAW42Upi4ppttk3Ulc2fJ19Opc5zBT+WHcxF52Q2onDUwAmU/gV6U/wbtvchjmdHYjluoZw+qwPmehccJHY/bTjYt0rvUMfk2WathP/xu8xXkcJFg4Ywpj6IEJy4Zw1judfufhOW2uQPpYzSrlOWa1i34Ci4DmXGKwvggNjoqgVSe5YqpQPi893qvg9n8infafTwma8PwZJ0PxQ462Vg9keFQVw6VuB09vCgQjx/PCg8KVw9G4n1Xb4mz3FoI209Ailv8YbCl20zPuw5o3EreSm0s1EQVMKfVtCG+OYBTaVg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by SN7PR11MB6993.namprd11.prod.outlook.com (2603:10b6:806:2ac::18)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 15 Dec
 2026 06:40:32 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0709.015; Tue, 15 Dec 2026
 06:40:32 +0000
Message-ID: <585030bd-ec3a-494e-b72e-caa08fdce0f0@intel.com>
Date: Tue, 15 Dec 2026 12:10:23 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v10 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <riana.tauro@intel.com>, <anshuman.gupta@intel.com>,
 <aravind.iddamsetty@linux.intel.com>, <badal.nilawar@intel.com>,
 <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261215060014.534352-4-soham.purkait@intel.com>
 <20261215060014.534352-5-soham.purkait@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <20261215060014.534352-5-soham.purkait@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0076.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d8::10) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|SN7PR11MB6993:EE_
X-MS-Office365-Filtering-Correlation-Id: 751d9791-c703-45e4-60ad-08df5a7650dd
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|22082099003|18002099003|10067099003|56012099006|261028144727099003|261102123227099003|261026140227099003|261022105027099003|261026121527099003|261021121427099003|261009223027099003|6133799003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: FVXy1hVos9RShTtODY7c2lHSI0dEqY93CROyV5Q5ZL7f47Q1MU6nwMyIKz0M9VwXG6GiykBOchXY0jArXhRvBaObkMo6MxFpXgY5adMbZpGUFW4hPaW/Q62vw7KcCwvwm+nTei1rTwV4xBN/GKWTjWyTHiokSoA5NPrMLOJ4kNFoacmHn1fLwvGzeRzcrjk0n3t/Yc30/Qb/RLnHQbAsCKb99qDTcmQCi1/srpN2ppTOoJrYtCDQGAjMX234hmHGqUT3DrSgAIpcGdwHDGfVmAXSwAC6vVsmrd5uG800FkSXEtvx/UWgmGeFJR38PParFuUHcp96FRDMPa3pOGh0xPUbr18xI7K1tGY3E2WFLjBAtYnefKQ61C9SIpIPnp1nRzS3+7OIpqpJ/CDIQCBi+cMnsczflHN88bxrhf4Vkix+03gMZD5Z6Cj8QPRb7ZWGGBW4yCM+h3gEm8O4iEU5MOsUA0r6nv5ASRJqak6I5Cb2BF5nCfm5P+XwjJlhpoORernY9emw8hToE7zf5yBD3rkQmfz+uAN54qxnIGMe5TPA2nMGLr3N+CLjMj1r9TMDsw2Vpj50Dor99kE1CfYS2z2sV1JA/i87MPdN2zSBkA6D7rd1W/W5fFuPwugKq4S6rvEgEHF/B9fWdw0RXUa5BuJMlxf8kefdSIFyGQtuZjg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(22082099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026140227099003)(261022105027099003)(261026121527099003)(261021121427099003)(261009223027099003)(6133799003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?N2dHUEpBR1ExcFBjRG9FN2VtYmRPN2cxQ1JqOTB2VndFTnc4azFrUm8zYlRQ?=
 =?utf-8?B?elhKNVloM0NRb1cxdTZRVW1iSERWdlZVUVBERFhjcmthcW43WTdWTWY0Um5M?=
 =?utf-8?B?UFFqRm1hRm56c0dVOVdCbWhKY2lCMytmVE00dTB3QU4xa0J0U1kzTlA1aVlH?=
 =?utf-8?B?bXg3UUg1VGFvZ1RIZ01aaWY3TDh6bXpaNUpVd0lOSjB4YTRhNTRNSjZVN29L?=
 =?utf-8?B?RjcxRjVxYjRpS242UW1ndnFHZ2p1dVp2R2tMbFloZ2JGZ1h6UzA4M0pJR3ht?=
 =?utf-8?B?QldJeHFkVmJ6ZjlwZjJvckY0MGVqL2VTaVFuZlhYZEhzZXpocnFKSFUyYlYw?=
 =?utf-8?B?QmlRVlhPSzVlZmtrSjBTTERNZTZjQ2FOWXM4RkRZdXpOZTZGWnlPWUpHaWha?=
 =?utf-8?B?c2Z6NllNbzAwZlZBRHFjRUtPQTh2clpwMmR5Q0N3cFpCalpUUXFtc1FXNitJ?=
 =?utf-8?B?Ry9HbVJqMTR4MjJPdUhHZEdINFpDM2x0TENmTDI2WWdYeDRBaTJqbmlOUVZW?=
 =?utf-8?B?Q043YlpndUhLS2tUTE14ZnplZUwvaDB3czVIZmd2U0JzdTB5MWt2OW5qcTBv?=
 =?utf-8?B?ajR2MEZSNThVbEQ5NXBUQjJ5OUo5dWxvaHQyalZoOENnOFlZUEErOU9wNFpE?=
 =?utf-8?B?YzZYa3EyNjJhbGU3QStRNEkyUEo3ZEJ4TlBzQU1JWjZOQ2c0QU93eFBQRTZU?=
 =?utf-8?B?cCswc2FQbFNVeFV2OGJ6eHB4WUlWbkZZUk9QcXM2RzMrcHRSbTdWYzhBNi9y?=
 =?utf-8?B?RGg1Rm1RWHJXSGhpZHJhaCtRMGJtTDRpTEFtUlhMQWxpK2hsc2R6YmQxRHA2?=
 =?utf-8?B?Rm55eHVibHBSZzZ3d3VLeDliczFKais3a3BQNDgxMzJJeUMySUpsYjk2Nld4?=
 =?utf-8?B?T1hLdjltUTNXUU9jTVp2SHMwd1g0WmdueDFYM0FDWFBrR3MrS0FpUWZkMkZu?=
 =?utf-8?B?Wit4Um1ydFZ4eGhhSlJrMzlsL2NwamJRME1yWWJySUI5aGc2aUppZ0J0Nk9y?=
 =?utf-8?B?QXc0VE0xamhYdmVENmJ3SE5uN1ZrZjN1N2lSQmhWZldYVVEyL0FRQ0Eyck5M?=
 =?utf-8?B?VWxyTGlSbkVBV3BSZjg0N0Z3eGdEU0s2V29hZmVLVUZMRXVDdG15SVRGekFJ?=
 =?utf-8?B?aTBmVVVvc1J5YlAxd1F6bzVTdHRQMmhNa1ZyV3RmLzc5M3RsWGVrckZybFNW?=
 =?utf-8?B?cTZldkJ5WGRjRlBmaExJNTJ3cnVja3k1VXNoZGVobVd6R0tlZE41MGh6S3RD?=
 =?utf-8?B?aHp0RUo2MURWUGY1ZDNVdnRVOU1RMFNiOEhmbWtReXNaVDRzOTlHVVdyV0RQ?=
 =?utf-8?B?b0UzbHpXU2IrSXZTWjc0S1VTTkd1MWhzU05vOHpKMG9Yd29HK2JqcElkcFp0?=
 =?utf-8?B?NmtyZGZUdkxrd3ZIMzJkZzBaWkdaS1o0ZFRZQXRtbWxjeC8yOExJZE55eWUv?=
 =?utf-8?B?aU5XS2J6NDJ3Vkp5N3NFM2IyOTJ4bEoyNjJUVDFIZE8zVmttOXp3SHRINWd4?=
 =?utf-8?B?YnMvQnNlMDZreUJOZWthaW5vNWk3SHNEekJIRkY4SWpGQjBzRWswdW5MdUNn?=
 =?utf-8?B?cmlBVTBjU2hEbWxXbXp4MUtDTTZxMkV0YVE5eE9aM2NEYnV4OXN0V1RPQVNp?=
 =?utf-8?B?YnRnd042M2FLMzJmYmh2R1hMeUJwTEpKRnhiZG44Yzh6V2dUTnlLbFJPb3RT?=
 =?utf-8?B?ODdncmFhdy9qWXpvWTRpWXVQbkpTMkVpR3k4V3NldkZOT1FzZzdPTHhmMWE1?=
 =?utf-8?B?amw0UGgvQk9JQ2puRjd3RDNuankzWTQrL25jUCtrRzRidmVDMEpZMkRlVmRz?=
 =?utf-8?B?cFQydXB3L0VYNFpKK1JiMlZ4N3JiTG8yam5sY0lIYkVMcHZHS2ViRmhLNXpu?=
 =?utf-8?B?QVpkOUNkZDdvU2FKNHFCaWNlUnY4WC9QbkdFMG5weWRYUTdBaVl6UjZyY3Yw?=
 =?utf-8?B?NkZkWHAzSkVQL0xNcGFGZGN1UU1WalAyQU1hQnNvck1XUmRBNVlYVGltTzZk?=
 =?utf-8?B?cUFyQnYxUGtMQzFTZ0w3Y2hlWlpFRFJzUWUyUkZZR01TdHF5M2hwbnJoaWt0?=
 =?utf-8?B?cEVFMGJMR01QNFZvVi9iei9NZlZxVGF5eGgwbkN3c1pjUTZyc25HNE5wZTh0?=
 =?utf-8?B?WmNWQXhFbnhJR3lsb2E3elp5QVB1VVBqZFFwRDdrZG9OaGFxNTUvdnlQSTZF?=
 =?utf-8?B?RFovWHgxTjhxVjVmVnVjV2ZBMWpOK3VVeDFFaE1vZ3dhSmFwSzVDQm93dits?=
 =?utf-8?B?OTZ6UzlqalUxUEJjZDFFcnF6cFZEUDNOQ2tlTFU2RUtFZVF0N2tVSXZFTk5l?=
 =?utf-8?B?cDlhT0VFcVU0QUk2YXM2cVU5TFAxUW0wL25ENEg0Sk95aGY1ZXd3NGN6ZXNX?=
 =?utf-8?Q?vsDEW97wEIQoQ4Ko=3D?=
X-Exchange-RoutingPolicyChecked: YYMSsplL+72+romXuRUJHlCM0kO+XXVmy1K3QpWwMePpP+9X9Pj5SB0LoA+1CX809pOVSBYSKoeKZwVORjb2KSrY6TgcTZdoJqYCljXwBj5Ltb9EoFSi2tTK7YpxsI0z+41+JM53DME4imYDvpHqN5g3PXUTDkSomqV94+2lG2BWKR50aZihJcA7/KskUe9T6OFHMuQU8/hJg5MCtscYnMiqtsv/ITZZerIxQmpxPx98eTxrvq5wRN1yWvwMJM4ygmONjOshfkXT6Qzces01c7U0c5vjOW8ga9itx2a+xyhi3bygohgLIp+bclTFx9C9Cxj57NLdZNGyRcJgLX3UAw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 751d9791-c703-45e4-60ad-08df5a7650dd
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 15 Dec 2026 06:40:32.0594 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: g9L1unAnsaoar6GwKp/zPXbh/51CEvUffBb6R38QagZ4KhuzttcJQTmkIw514fdg2xfeN39nNnO7Wa88al9AeMBvbuXjnXGr1R64g4XDqW8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB6993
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


On 15-12-2026 11:30 am, Soham Purkait wrote:
> When a page offline request is sent to the firmware, it response with
> INSUFFICIENT_RESOURCES if its offline list in flash is full and cannot hold
> any more pages.
>
> Wedge the device with an unknown recovery method in this case, as
> manual intervention is required.
>
> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
> ---
> v1:
>   - Add consistent dmesg. (Riana)
> v2:
>   - Rebased.
>   - Use INSUFFICIENT_RESOURCES(0x05) as responce.
> v3:
>   - Handle Wedge in handle_device_memory_errors. (Rodrigo)
> v4:
>   - Use sw sigid (SYSCTRL).
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
>   1 file changed, 8 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index 4c0ac21a114a..9568c41b0a69 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -709,6 +709,14 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   		}
>   
>   		ret = handle_page_offline(xe, info->sw_address, true, &arr->counter);
> +		/*
> +		 * Wedge the device with UNKNOWN method in case of page offline list full.
> +		 */
> +		if (ret == -ENOSPC) {
> +			xe_log_err(xe, SYSCTRL, ret, "page offline list is full\n");

Looks good!

Reviewed-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>

> +			xe_wedge_declare(xe, 0);
> +			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
> +		}
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
