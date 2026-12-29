Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1016606A330
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 12:01:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UVey1lQo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 9354B10F5AD;
	Tue, 29 Dec 2026 12:01:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id D375F10F59D;
 Tue, 29 Dec 2026 12:01:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798545670; x=1830081670;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=qEAPXO79WBEdDRC9Wc8yvhRr06v4Q0DPuW2qvN6491U=;
 b=UVey1lQofjzkHIz7jZwstJTGdOxGZhKgOvNsVrZbIalNbfMxJrwpjPrG
 Okjx5+qxOV7WTVtiYDCrYdaQLBvjWBoWrsQHQ/bKWje7MJqXy6WwE2Rho
 jA5CEZdzCjwtJesgKGWMpCT1DfuHZNwv88A7rj37hFxXXnuttbWnIne4/
 P5eRma7Ahw0eTV1v1Fn1uo3X7za8BZj4yRJHoDqjRz19htwyl99RmXUC6
 +FJVKeyUB/dF6xQvI65Rglx2KaCi4BA58+dF04KhRpeAeE8DNYC7PETAW
 vWuhAMwcIjWp4VAc0rXQkxi89olMe1sNAHKtokO9BtwKH4oUbbmrJI464 g==;
X-CSE-ConnectionGUID: 6+0vReyLThqK6v6PbmgZwA==
X-CSE-MsgGUID: Ry7bPyyCTRq9VxhZd9eT6g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7389461"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7389461"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 04:01:09 -0800
X-CSE-ConnectionGUID: 4/708lGDS+aDpgritZkXKw==
X-CSE-MsgGUID: 91aLCfLARuKdxIdCDrmGDg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="18257719"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 04:01:09 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 04:01:09 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 04:01:09 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.25) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 04:01:08 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Vgm3af9xAqS3QWmJveZpx43dmfjNBoWKIhvJH++JksAAIxlzsGjI7i3PgKtqHZEjIL/YNzlI+XRY7Z4jK7QCg2auwwHmGtjgiZarucRZZ8NjY/Ib9pNdgs/uf7htjgMKTSSnp8bejDYr1TrnM5cGGDX6Y/6a5eOoRjtQTNwZfsfWaGPvN7dD9pOPa51wCPUdm0rmxopb49Ba8Mb1Z4wws5Ne5nXjzriyYoAom+uzP7At9QZ9zQC9kbevLA8Z+qanoKWES8TzP4vTLX/lQz2eGdgysDgTkPsX6qwtZju0cnDzXB8lkXlnx6pn1n4R0unEpP9LgcpPkzcjhgAGShBj8Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=qEAPXO79WBEdDRC9Wc8yvhRr06v4Q0DPuW2qvN6491U=;
 b=N1o8L24CcpeQQhGwqog9s+w0PFDA3aGove0/jq4K9XVU+mlLFVo/UA09zv5mjtr6GLFEB0Zh3D39ennqF3DD7U6Gn8Ji9Hh/QHLAa0ltsMic89QSh0FkF0SnC+1kIt8k5oW+F04ziZgfSm2AU7rRdfHiYNzrftWb6hrd4WN7mNZ5FToJrZNf9ZY9wi7ErjfIOxZKgbwVcaGZNo/Zst10rgGki1beBinD9qI9GThHhC3JLeg0KA9Pqfu5nID1LNOtdGYuB3AHyCe/RV/qhS1x8X9ugUgKsA6y6rwntD3w7HhTR4Maig1TW1L19JrinKBw/kn9Tj4oxO2acwqJHOjT3w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by LVXPR11MB9731.namprd11.prod.outlook.com
 (2603:10b6:408:386::6) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.14; Tue, 29 Dec
 2026 12:01:05 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 12:01:05 +0000
Message-ID: <597dc8bc-c0b0-4319-8492-c1a935e7fd25@intel.com>
Date: Tue, 29 Dec 2026 17:30:59 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/2] drm/i915/hdcp: Clear hdcp_encrypted when disabling an
 MST stream
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261209024751.2995308-1-suraj.kandpal@intel.com>
 <20261209024751.2995308-3-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261209024751.2995308-3-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0109.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b5::14) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|LVXPR11MB9731:EE_
X-MS-Office365-Filtering-Correlation-Id: b4888eed-4c3a-43ba-7a7f-08df65a36a75
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|376014|366016|1800799024|23010399003|11063799006|56012099006|4143699003|261009223027099003|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261021121427099003|261022105027099003|261022075727099003|261021123027099003|10067099003;
X-Microsoft-Antispam-Message-Info: B0h27e0F+Eiox2CxwsGMKG1XPIaLIrF4zlTF6qOT9GDi/5/CKjGskvLqxuzN8bGEvVY9tQQbMcuNhVoaqkMAhvVkG1xlSOCmZC9ePwX9Q0e/Ubo/qm/Fbpnl/FTapbJ9IUeVFCgbSJjBi8i73vJg2FWQPk64FBxkob3Yi7G4iuTru1in9ul73aj/IsYQnJmZlefZpGXbgLXK4CbHX5ocfbZ6uJqyCo/Hp6HvfT+taRMUOcEzFWDUit+AcEmkSzmLc1NQxhwvPqsq+DVULAJMcRuTTGLWWOB5K4ffMCcQWlPgjHeaPyorVAl+EHa02FtNobA4DvEx5oQ/lzGOimQlGSeYRm800Fiov4O+3+RQAxVCQOQYGLSRp9n7wjGqGAqBpLN9glzmdM1KX0FbNS0EVEfsLwDU0SgVxKRlDnUuKWlDO8dw4Y5CPrPtaE9eKikQ7523Hj/cZ4OZioBCHpovqIDB1kQlLevfkHIGJICu/riwojQx9av7p616Skiyp8SHTHB1AoA8X2ivpj+8rkAd9JJ4/OZz4pG4mlvKCGiwX8Gh7tsapFePynRIz/tM/F7jOfDMZBzqoLrSFoCrjJh7PqgwFtv4WKapO2oQfyvEBrc+KFtNMgoF1IEaeSo8u7rhBemTWzXmAQwXAYfGbqr7FY34bwHNe0vUY4CVB2kmjt0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(376014)(366016)(1800799024)(23010399003)(11063799006)(56012099006)(4143699003)(261009223027099003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261021121427099003)(261022105027099003)(261022075727099003)(261021123027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bnM0UDFxRVpvSXgwMjFHNldQUW9BbTZGTDhGaXNuSGc4aE1ZV290TkdIR3Z5?=
 =?utf-8?B?UWRhZ3V1TFREdXRZWThPeFlkM1JoQlJDYlhSNzhZdEpzSWtNUDlYKzkzZHYv?=
 =?utf-8?B?NHBhSGQrRG5sck1FSFRtUy9OUjkrSWJRczNUNEw0YkxHT3VtV1FmbWFkU3Nt?=
 =?utf-8?B?dzZLZGFtY2VYRlAxUlFsckJFZkFHOC9CSmZ5YmZZOEVBU0RSYW5vdXlIV2Ri?=
 =?utf-8?B?d09ONTc0UmFiQ3JYS3JPRkZNRlFDWmlvTEFCMzBPWXNOL0Q3N0hKeTBRa3FR?=
 =?utf-8?B?SkpWemdnQUYybVV1SDdkQ1NVUjViQnBZYXJPSGM2YVREZGRNVFlWeTJGeGY1?=
 =?utf-8?B?NUNqbWUyb0lmMHRpOU1qWVR2NGxCcE5TdXM1V2ZYNEFTVEMzUDR0dU5DQ1Jx?=
 =?utf-8?B?eFFKTC95SXBMTlJ0c3NSc0VtQXJVTmNBbUNrZjI5VWMrSHk2VlAwYWZ1Tnc0?=
 =?utf-8?B?R1NBUnllUFlkL3BnN0tIaUV0Mnd3U0FyL3RyUGU5bEt2MkNwTWlhVk9vUXFC?=
 =?utf-8?B?NG92andMSUtjT0QxRnhYWmd0YUNzdkZtZzBKQlg0R0szdi90VEptWGYwMVpw?=
 =?utf-8?B?TFg0c29PbllPZDVDMEkvS3lFd1lOSzRnaStBQ0p0dWFqcE1KYWFEeW01Qnpr?=
 =?utf-8?B?VWp6dXZ3Qk9JSjU5VnRSUzEwdFRoSXpRRmJzOUVhaE1NUEtuSDh2dEpLNVJq?=
 =?utf-8?B?Y3hWY3dDY2dXMFFrbFNRaXZoT0tmZ054bHlvbUQ0U1M0TXd3T2h2K0tqMjlR?=
 =?utf-8?B?SDRVaXhZY0c4S2F4eERYWU92K1dpSTZyMnlCcGtBcEw2ZTMxNWhVTjFvcHhJ?=
 =?utf-8?B?Mm82Z0tmeXlOWHRpd042aFc2SUE4WnJtR2J0czZ2Nk9ZeE1NcjZhbHU0azlk?=
 =?utf-8?B?OUJxbHFvbklxOE5GaG01YzU2SkNzUGgwNmZkQ2JZdHFiZSt2U1Q5UDVYMUZB?=
 =?utf-8?B?cGNkUjdKZXZvc1hNME5DVUF1dkRHNlpqSFI4V1JEZlh1OVhkK0hRdnQ2cC9K?=
 =?utf-8?B?NTVmeGpabG5JS0R3dGRGVVpwSENncnpwVFBPMWN0Kys3ZVJyUnIvZHFtQVhz?=
 =?utf-8?B?cXlGeHR4a3VFeDlmanlScEN1QmVmYTBUWGhTVE94OFl2RlBSOVhFYnZ3em81?=
 =?utf-8?B?eCt2c3l2bkF3cUhyS1oxVnNkSkFZeW9lN0V4dk9McGJNd0ZzYXVWQjZQRTNz?=
 =?utf-8?B?RTkrV3ZnKzd2YzlKb3lvclQvY2l4bnlXM1pGaFlMbytpbXRkakxJWXEvZ1JD?=
 =?utf-8?B?Q1FjMVFTZTBuOWFMTVZnczY1QVdrMGNjdzVTNUpCenRGNVYvcllmYStZYVJD?=
 =?utf-8?B?bVZHS1ZBQXplSUFabTc4c3ErbHh4ZEFSOVlkeEt3RkV6TjBYa0ptb2toNXZY?=
 =?utf-8?B?SHNjMlB0Qk0rb3FvdXd3MmoxZ1NNdml0dVF0eWhMQnBLNWRrQzFTY0RMY0Vk?=
 =?utf-8?B?aGdTeUpDWG1IVStaUmpqT2p6cFJpNUNwdkNDZGpzQUNuZ0E2cE40MDRacHR0?=
 =?utf-8?B?T3ZjblNPdHQwb0IvbDd5N21nYnNPbDNtWElpY293QzFJUG5oSnFkc3pyekxy?=
 =?utf-8?B?S0V2SkxXbnhaRWZDdmVBcHY3TUdTbUt6NDhGeEcxNHlBeWZvcjVtQ1huSDZZ?=
 =?utf-8?B?ZFBDd2RoOE5VUitONUZxK29SZDFoNUQ3SXloWCtubmVkY05lZTdlT3AxMzA3?=
 =?utf-8?B?VmRzdW1MK3JvdDdFMS8zYVBXWGhsRllxVXhRb0l2emxuZGZjTjZsVDhxV2tj?=
 =?utf-8?B?WGtNa3IvQlFsb1kzV09WMVNicjN5bVhNeVh1Qnd6Z0IyRWFVbWlSMG5IZ0Qw?=
 =?utf-8?B?NHNtRzM2OVdFTW93SmhqMUc2ZEZPdWhiY3dReFZqUktlVGhqM21qb1N5VXRW?=
 =?utf-8?B?MXRSNEY2d245cUJ0UGVPTFpMMk9TSjMxeThTMUJHODZMbVBZb3M2eDVFUkVH?=
 =?utf-8?B?Y3U4Zk9lYlphdFJRVEJoQzFlc3dOeHhPaFZjQk05QTRLRkp0TkNpZnF4MmtO?=
 =?utf-8?B?Q3VXMzVXa2ZwUkV5Q2ZRREowUExwYVd0aitRS0JUYWkxczdBWHpkbllqa0VG?=
 =?utf-8?B?c3FSemFUY203TzE5UFp0T3JzcU4wOXg3Q1Z2QThSQzB4WGtFMzhKYmUrcFBF?=
 =?utf-8?B?S09wUms2STg1Y3gvU0Q1QmlhVWw4VWhKdHc5MEV4WjBuZUNwOHRqQnMzdUdq?=
 =?utf-8?B?WDZrcURuNnlRRVh0NlFYSTVPWFg2MnoyU3VVSXAxQlBZSWE4THZHTmY4UmNZ?=
 =?utf-8?B?amtjdnArSUlhT2MvMTBIc09LK1F0djV1KzNMWjYwL09CczdLQzN5S2Y3WmZ6?=
 =?utf-8?B?NTRNYmpjQU5VWUtvNStQVU12M2lkNHcvcW9CTHlIT3hBSmNjLzhOaUYvY0Jj?=
 =?utf-8?Q?4eafBxnH7faIO8S4=3D?=
X-Exchange-RoutingPolicyChecked: T5OkksYuYZ9qp/mMj1dASp/huF9Xr1RF3QPSA5Ql/rxr+YmmB477yQELQ0EbhSZAGe9U5nGg/ytoyQr1B5mMtWu9w5Be+9psYhQnQOpI1MtxuWGQlLYihOoGVyF9n3ntb/oq838J285tGr5mDryF5bMe/xjxdfheN+kw8O/J98WaOWCL4ofT3IcSYfEvbknI6R3D42H+ixWwD17lS99Xa0ayQ9ye+poiwScNWnbBtQs9taK0VegP27FEjh6i/ZngiF7X/5cx7je0ymgaY6s96e5rHtOB/l6RwA2BGG8rGRB3PBu8LihkHIYJiFUo/SI66iGg1skfTo2WiKo9uM52Xw==
X-MS-Exchange-CrossTenant-Network-Message-Id: b4888eed-4c3a-43ba-7a7f-08df65a36a75
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 12:01:05.3006 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: MqJCipJxFtSWUTRRq8wnQ4fRcujqkiC0wwnLdIsLW/ouz9OIoFn6fm7b0nx2asuQWaVOSd4H9VW/VXK9Xpr0Osef7XymR4kaH3xivweYm0Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LVXPR11MB9731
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/9/2026 8:17 AM, Suraj Kandpal wrote:
> When HDCP 1.4 is disabled on one MST stream while other streams on the
> same port are still encrypted, _intel_hdcp_disable() only turns off
> stream encryption and returns early, keeping the port encryption
> enabled for the other streams. That early return also skips clearing
> connector->hdcp.hdcp_encrypted, so the connector still looks HDCP 1.4
> encrypted after its stream encryption is gone. intel_hdcp_disable()
> can then run the HDCP 1.4 teardown again for a connector that is no
> longer encrypted.
> This is the HDCP 1.4 counterpart of the same issue in the HDCP 2.2
> disable path.
> Clear hdcp_encrypted on the early-return path, but only when the
> connector is no longer counted in num_streams, i.e. when it is not
> ENABLED. During link recovery, intel_hdcp_check_link() calls
> _intel_hdcp_disable() while the connector is still ENABLED and counted
> in num_streams, so the early return can be taken even when it is the
> only stream. Keep the flag in that case so the port is still torn down
> later if re-authentication fails.
>
> Fixes: 36e5e7042b20 ("drm/i915: Don't fully disable HDCP on a port if multiple pipes are using it")
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_hdcp.c | 12 +++++++++++-
>   1 file changed, 11 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_hdcp.c b/drivers/gpu/drm/i915/display/intel_hdcp.c
> index 7aa4f424d542..ac8321995f7b 100644
> --- a/drivers/gpu/drm/i915/display/intel_hdcp.c
> +++ b/drivers/gpu/drm/i915/display/intel_hdcp.c
> @@ -1014,8 +1014,18 @@ static int _intel_hdcp_disable(struct intel_connector *connector)
>   		 * don't disable it until it disabled HDCP encryption for
>   		 * all connectors in MST topology.
>   		 */
> -		if (dig_port->hdcp.num_streams > 0)
> +		if (dig_port->hdcp.num_streams > 0) {
> +			/*
> +			 * If this connector is no longer counted in num_streams,
> +			 * the remaining streams belong to other connectors and
> +			 * this connector's stream is no longer encrypted. During
> +			 * link recovery the connector is still ENABLED and keeps
> +			 * the flag so the port is torn down later if needed.
> +			 */
> +			if (hdcp->value != DRM_MODE_CONTENT_PROTECTION_ENABLED)
> +				hdcp->hdcp_encrypted = false;
>   			return 0;
> +		}
>   	}
>   
>   	hdcp->hdcp_encrypted = false;
