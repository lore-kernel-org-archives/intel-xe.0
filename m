Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2CF606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 08:55:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nylb9d1m
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 60DD010E0A0;
	Tue, 22 Dec 2026 08:55:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B4F7B10E36C
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 08:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797929718; x=1829465718;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=HAprq401MHr73nu82Jm5T/+93ghpAJGOoIj3mmLM95A=;
 b=nylb9d1mvdOWV2va7cclPM+GXEM5uqphz9JC4Oyv8mAkwBh1KmJ5NefX
 LqzvcbtF5EOp8mRn2vGI2OnYG3t9XhT0xyIHANWvNhAUjipVUD/ZQQQhq
 IOm6qagA4NHXOjMM8IVWKp+Bv7fFiwSR3WiqYfFDZhZ9q89or87XQ+Mwj
 wx1wbWeL4dC8LUC3bEV71MDlvklhIC5S7nY865crUqWu9YNFHGWpDb87t
 kg5tL+vsnTaXZ0sn+CKGxnfHcux40qiBn4sfUMZPpLxUu43KSRpOg2nqS
 ZUiy9mcnwJ+ZpN5KbM/uBgSAc64xWpqbCX7r8PFi9xqso/ehpi16WUoKd w==;
X-CSE-ConnectionGUID: zP4mz77wRumIcaqci0zEsw==
X-CSE-MsgGUID: KVFcQyX1SomGa0lDlFOTWQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6949006"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6949006"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:55:18 -0800
X-CSE-ConnectionGUID: hnr+QZjqQTibevP3l+72ig==
X-CSE-MsgGUID: FHjgVo51SPeonyQGWfhcJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18902743"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 00:55:17 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:55:17 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 00:55:16 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.5) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 00:55:16 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=URYIIVACsKE1eXFsw7Whw0dR2v5AznhuD9Uk/G7tce7hp7DmPKNczb2FgQ4Y6Ry89ti6qto8teUNA5Y2C0eayqFpeulmDQVIQCA0PtbeneNBdEoXWKEpOGJflkDWVN3pw2GdwOb9F188irOrK5J+G8KRezwu9b7C2XOYGYFS5fkXjZ9cE6ww7RuxS3XEuowTrwxOpJupcmuFngQv6iSzWs+H/g6hJvvXMAxsUoXP27gEEMimB1TN0uirPxwJyZftGQHPT96husZZR1JeD3TLB52vPoue7P7fRLeN78yUfNYDXQAYcyXQfJH5kKqDB75koduoOgl+oUsIHHDD5axggQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=HAprq401MHr73nu82Jm5T/+93ghpAJGOoIj3mmLM95A=;
 b=S2jXdOtQeROHpCi/5QvufRts8W7eJ/QCevFa7e9caABwctVb0/G+41rMMASRShyZCKb7bjM7SjaCl4kHFuoBqAZzLrark3ho1x71NJ+oQ6W9YzwHRWUAU/fVC5BRbuDtD6/KQOC9NGsVAaJ9/r+wG/PIRQPFnNmaRrNIBfhb22xmhy6YdagcTESgLVTumE0Io8hzV4q3DvuO1EEKKWeSFEaVzPq4Fi/TyXWtxmYFMQT0dCiIL14pqOXcq+MuqG5qIRxFCtqkJgeBREyfN//nwWPwir0XfM9dam+3gyLqXNYb98xjxjYU7n/mWi3lxQVbvUQSlmjUN1cjsAV2qQupJg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a) by LV3PR11MB8696.namprd11.prod.outlook.com
 (2603:10b6:408:216::14) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 08:55:08 +0000
Received: from DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962]) by DS4PPF691668CDD.namprd11.prod.outlook.com
 ([fe80::9432:74c1:faa4:e962%8]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 08:55:07 +0000
Message-ID: <faaa67fe-a67d-437f-a35b-01fbc2257fa5@intel.com>
Date: Tue, 22 Dec 2026 14:25:01 +0530
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?Re=3A_=E2=9C=97_Xe=2ECI=2EFULL=3A_failure_for_series_star?=
 =?UTF-8?Q?ting_with_=5Bv2=2C1/2=5D_drm/xe/svm=3A_Use_drm=5Fdbg_for_get=5Fpa?=
 =?UTF-8?Q?ges_retry_exhaustion?=
To: <intel-xe@lists.freedesktop.org>
References: <20261222050306.1674758-3-himal.prasad.ghimiray@intel.com>
 <179792424889.47009.13167859712469672357@4e37c511c3a2>
Content-Language: en-US
From: Himal prasad Ghimiray <himal.prasad.ghimiray@intel.com>
In-Reply-To: <179792424889.47009.13167859712469672357@4e37c511c3a2>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0060.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d3::9) To DS4PPF691668CDD.namprd11.prod.outlook.com
 (2603:10b6:f:fc02::2a)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS4PPF691668CDD:EE_|LV3PR11MB8696:EE_
X-MS-Office365-Filtering-Correlation-Id: 1589834c-8b88-43d4-2101-08df60094722
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|1800799024|366016|22082099003|18002099003|261022113327099003|261026135527099003|261028144727099003|10067099003|261021121427099003|261009223327099003|261021133027099003|261021135927099003|261009221727099003|261009221227099003|261021123027099003|261021130227099003|261009223027099003|261022105027099003|261009220027099003|261022115727099003|261022075727099003|261026130827099003|261026121527099003|261102123227099003|261026140227099003|6133799003|56012099006|4143699003|11063799006|5023799004|13003099007;
X-Microsoft-Antispam-Message-Info: qIVAz6gOvKTQYxB0eohKmGmorkPZRB54J1NHMSpgcOi3eifp3PS0uUZ5ksmYoTA1GiQKn1ql3f2Fgo0DeSarldgtCoEGSX/0LQGLWEMfopaw/SNDZ0cOX+Y2pS+J90IqmmtfJgWHJmrJq21wh/jJbkkl6FVVkv61EKLQvIj/kDuaI7LHc/FY5yyN684LuRKE6wDRFip86IYBdtjtlohn+JRIthMvQR+UWGdWcjPjxNIAWWId3pTJgAsaX1igkgu2yGMm65sg2vEteAJ5w6FX04t/cOtMLLC25wDIpGCKlVmPufZHFClGrqUwoVSdQv2C8Whg8beavr5XszAthFtI+z/3y5bCky5Ss7371Yxak950mU+dGvr24R+CG+mmaHWfsQPXQnV7XNx5LAo/OudHwBIgHVIHBfj2A5UuSkr6K1I37JlVBxdHL5jwyia62jvyICP/Kk+OApJ4OfIJghf2z8lxSMCrD2UU/7e2TMdeHDfvA1H3/g3b0xrIBPfIcli3zZU6VCdNkBTnAgzeTwD4y4ljKzwC0MU7i+CTbt0ITAwX0hnZEM9E+mWwpnvgr6uzKQEnXq6Z06VqWC6d1QCf9JXoT9zN+GJadEBsJHr7WGE=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS4PPF691668CDD.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(1800799024)(366016)(22082099003)(18002099003)(261022113327099003)(261026135527099003)(261028144727099003)(10067099003)(261021121427099003)(261009223327099003)(261021133027099003)(261021135927099003)(261009221727099003)(261009221227099003)(261021123027099003)(261021130227099003)(261009223027099003)(261022105027099003)(261009220027099003)(261022115727099003)(261022075727099003)(261026130827099003)(261026121527099003)(261102123227099003)(261026140227099003)(6133799003)(56012099006)(4143699003)(11063799006)(5023799004)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?U1NMZlp4OE5XRHlxRnFxM0FkdFg4WTRzSmFVRDd3bzhNN0lBRmU2aGlMRVNK?=
 =?utf-8?B?VVN0MWhQOWZuY2JCblZzSDdpd2RvalpMTS93RE5rU0F0QWlNQkt6T01mZ0Fm?=
 =?utf-8?B?WjdITmwvdkpXK2ZIVnFaMTFGK1lSYUVDRnZHRjR3QmdrUzA0Ui9qTk5yNFQy?=
 =?utf-8?B?cnhITlFHM29DeVdtNElSTWRIamhpbWJJTmNjL05TLzBPeHMrLzZnZUREVVRN?=
 =?utf-8?B?MjVCMEJvaXUyWHFxY0VQSllDQWdRaEFpUmcxT0FidW9kUzRYRkV4Sng4QWFi?=
 =?utf-8?B?RUlMT0E4ZWF0MmZ1em1xdGFiS1hVZDRIZkl5SlYrRkJjdlZhbjBXekw5eTZ6?=
 =?utf-8?B?WDJsNFVBT3ZWMGh3Y2RMVDBsSXJIMFpjUVFERmhIanY0bVdMa0FpVVg0NmVk?=
 =?utf-8?B?UEVFS0FxZ3pQNEdRRSt6WEpDOWJobmhNcHhvYWNEbGI2eFlEVlpLd05aZitV?=
 =?utf-8?B?d1pxQjE5U3Q0OUQybk5SaVpPVU5yNjNTY1JBbzBUOENVekVXK1RnTlpqVWh5?=
 =?utf-8?B?S0gyOENPVUdRN0pkZzc4MXJTc3QwVTNxdzJWWlB0SmRrMmUxMW5NOExwNXA1?=
 =?utf-8?B?ZmdISzYvZUZlOXZCSHNLSWtpMk5VN0xpdGErTWFKWW5qZjN6T25KZFRMM0k2?=
 =?utf-8?B?eHZjS05Rc3VvZURyd20wVkg4eVdzQmROZHo5VFllYTVxT3lpMHdEQVFaaCth?=
 =?utf-8?B?R09mR1pSOGwrdlo0WGRXV0ZMcWJYdXBUNUhLVW14azBYTnBnTERaRGl4RzBr?=
 =?utf-8?B?Y25Pa2lhRUJEVjdzTVZ6dkJaMXdDamdMSGtySE9aaDNZTVhHUG1lcmhPT1Yx?=
 =?utf-8?B?OExCcFcrZnVIWkRTcEU5Qi95QUdOeHVpM2QySmk3SzNnYkwyajQ1cnlVamdK?=
 =?utf-8?B?Z2FRN3V3RDI4VEpyckVGWkdhenVzTXF1U0hXN0g1dHIzOWhyT2RDd0F3MS9i?=
 =?utf-8?B?VE5QU3ZMRmo3Ri9zcTV4MEtoclRZY1JWL2NvS05aRlkwbThkZEFpRmxmVXI3?=
 =?utf-8?B?ck1QdEsrRXVMRTN6SHpQSmc4UXpCOUVIUkZnck5VRm95czc3NmE1WmlZb1pv?=
 =?utf-8?B?bzVWT1RvVTcwdlRlSU9xWDZIVkhuL3dhL3FmWDB3YnFBMVlpRW5KOWk2VXZj?=
 =?utf-8?B?MVlkVFhwZmNSVVhDZU02NmhoWFgwci9najkydnZ6ZytPVitHVmQzdEdvK2sv?=
 =?utf-8?B?eElQUC9zUjNCTWNzamZLMXprVnp3OTR4RlBFRDBRaWI3U1NWb1cwNWp2Sk9V?=
 =?utf-8?B?N2NQUmdxWEpjL1prVUFMbXZmcmZyTFNiWkw1S2huZlFoY0QzVVdNL2s3NlFK?=
 =?utf-8?B?dnUwWVZSaHBtdFpRaU85SURDVURKMTAxRTFFaWQ2aFlpbXV0bWltclpNNzVp?=
 =?utf-8?B?bzhXSCt2cTdwa2dGdUZ0a1RnTVl4dzRzVFg5T3lrOGhtMlJmWmdmbWl6TFFL?=
 =?utf-8?B?Q1pLbjJnVzYzcTVDdXg1NDVNZ2pZQ2RjVnhzR2hkWkwyNStENlptZDBWQ2Vs?=
 =?utf-8?B?R1FDdXNVRU9aRmdSZU9DbkJKc1ROY1lJTzg3eFZqUGEydXFEVHAxZE1KUzg5?=
 =?utf-8?B?dkx1dGUzamFSa2M1QXJYaXRTaCtjN2JuSk0yWFdtOUpPSHNzc1lSWGRBcC9u?=
 =?utf-8?B?UFZzWkxVVHlZZGc4S21NRXg5bzNUVXZGTEU2ZUR1ZGJtVExrSm8yY1E3VGZy?=
 =?utf-8?B?ajY4eGFDTkxCRWhtUlRCUSt1QmI0anNrdTZ2UnJ4S3FzYWV3TXlHMnpJWExk?=
 =?utf-8?B?TlJJaFlBNEdDY0JXU3BLdE9LL1V4cVcvVDlmUDdzVGMzZWNMRXAvUTZhQlpE?=
 =?utf-8?B?Z0xMNU9pU0xoOWVmQ21pNFdXR3N4M29KNVFqUlpHVEdsKzQ1SW5RNERQanpQ?=
 =?utf-8?B?dktieFM0UG1pK3NBMFIvTGRkUm56ZUZCNVVCd0JONGhINmc5UHJFdlNXQlBV?=
 =?utf-8?B?aW9mYWVkaEhRY0RVV1BCK2ZNd3hQSy91UEFkNktGNkY1VEdxTnZDeHZTeWRz?=
 =?utf-8?B?MC9ndzFJaTB4TFlmZDk3a3ZCL0JiUklMdGVmdElDMzBtZldEN0JRUmpJdlhG?=
 =?utf-8?B?bWUrUDdiYXFDSGRDRXhhZDJWMjZqWW1WWTJPd1huQ2R4QWVDZXZ1VHlFVGR2?=
 =?utf-8?B?WE8raGZLZ0d3aHJNc052a2wyRG5uWUZ3ZU9jZ0xsMVE1TldmM3V4UVFzTE5x?=
 =?utf-8?B?ZWk2YXcvMUFtdzFOTWpBUVJwQjF1eVR1MDV5dVZ0b0tRbjczKzdqV1BtSCtO?=
 =?utf-8?B?bzhYVGJBTkwwamU2NDh1ZWovM0VycnFoZVN1aGJ3U0dXNzBMd1BUWkdGRTNG?=
 =?utf-8?B?dlVxOElEM3ZGRU9vSUhZSTlxZkYyTU5NYVlpOTV0dG91K3VpcVdia2ozRjNM?=
 =?utf-8?Q?8e+J1Pdh++uh3Lms=3D?=
X-Exchange-RoutingPolicyChecked: KKcI6FesdjUgjPti1ltc+U7It6a4QRZlEssy+YJYs8GxNxBxTDx/FZYG9N+w1pgmVm9W0v1ouROsbhYn8k/T5hESqh6i0d0fsUI1HJ653/gZT3PumSmIMbn7GlKOPc4pQklrf+sRQEZBfhLMZxAKI1PNeb/YB90bmOod+HiIdoanLpT/I9L3ivnN/QWCaILq8mdW51GKGlao4/voQ1S46+WVMNb16baTf7N3UrqbjzmAIt8ZLPKXNP2UOE958Oc472UuIR5DFZow1mltd5/rgQ7/cKvcFRPzGmlpoYd4CdtglgN1XwWnqsVbCLTRTSgdvjeInkaom7Rs3l5wg7Bp6A==
X-MS-Exchange-CrossTenant-Network-Message-Id: 1589834c-8b88-43d4-2101-08df60094722
X-MS-Exchange-CrossTenant-AuthSource: DS4PPF691668CDD.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 08:55:07.8198 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: tS+UdNPqMXueA19Q8T+NNxPQ8atnZx8EBk+uy9BApPiT8GGPRSXVm4MrijroXvWDI2rFjvuZqkz4Xlzg6tKDUWGJ6fSOePygqrKnrB77ZzA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8696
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
X-Spam-Status: No, score=-8.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 22-12-2026 12:54, Patchwork wrote:
> Project List - Patchwork *Patch Details*
> *Series:* 	series starting with [v2,1/2] drm/xe/svm: Use drm_dbg for
> get_pages retry exhaustion
> *URL:* 	https://patchwork.freedesktop.org/series/182401/
> *State:* 	failure
> *Details:*
> https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/index.html
>
>
>   CI Bug Log - changes from
>   xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68_FULL ->
>   xe-pw-182401v1_FULL
>
>
>     Summary
>
> *FAILURE*
>
> Serious unknown changes coming with xe-pw-182401v1_FULL absolutely need to be
> verified manually.
>
> If you think the reported changes have nothing to do with the changes
> introduced in xe-pw-182401v1_FULL, please notify your bug team
> (I915-ci-infra@lists.freedesktop.org) to allow them
> to document this new failure mode, which will reduce false positives in CI.
>
>
>     Participating hosts (3 -> 3)
>
> No changes in participating hosts
>
>
>     Possible new issues
>
> Here are the unknown changes that may have been introduced in
> xe-pw-182401v1_FULL:
>
>
>       IGT changes
>
>
>         Possible regressions
>
>  *
>
>     igt@xe_exec_system_allocator@threads-many-stride-free:
>
>       o shard-lnl: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-lnl-3/igt@xe_exec_system_allocator@threads-many-stride-free.html>
>         -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-2/igt@xe_exec_system_allocator@threads-many-stride-free.html>
>         +1 other test fail
>  *
>
>     igt@xe_exec_system_allocator@threads-many-stride-free-race:
>
>       o shard-ptl: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-4/igt@xe_exec_system_allocator@threads-many-stride-free-race.html>
>         -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-6/igt@xe_exec_system_allocator@threads-many-stride-free-race.html>
>  *
>
>     igt@xe_exec_system_allocator@threads-shared-alloc-many-stride-malloc-race:
>
>       o shard-bmg: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-bmg-5/igt@xe_exec_system_allocator@threads-shared-alloc-many-stride-malloc-race.html>
>         -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-5/igt@xe_exec_system_allocator@threads-shared-alloc-many-stride-malloc-race.html>
>


The failures are not caused by patch series, but are exposed due to logging
and https://patchwork.freedesktop.org/series/182010/ where
we made retries bounded to 3 times instead of infinite. 


>  *
>
>
>         Warnings
>
>  *
>
>     igt@xe_exec_system_allocator@threads-many-stride-free-nomemset:
>
>       o shard-ptl: DMESG-FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-1/igt@xe_exec_system_allocator@threads-many-stride-free-nomemset.html>
>         (Intel XE#10000
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/10000>) ->
>         FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-8/igt@xe_exec_system_allocator@threads-many-stride-free-nomemset.html>
>         +2 other tests fail
>  *
>
>     igt@xe_exec_system_allocator@threads-many-stride-free-race-nomemset:
>
>       o shard-bmg: DMESG-FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-bmg-9/igt@xe_exec_system_allocator@threads-many-stride-free-race-nomemset.html>
>         (Intel XE#10000
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/10000>) ->
>         FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-4/igt@xe_exec_system_allocator@threads-many-stride-free-race-nomemset.html>
>         +1 other test fail
>       o shard-lnl: DMESG-FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-lnl-2/igt@xe_exec_system_allocator@threads-many-stride-free-race-nomemset.html>
>         (Intel XE#10000
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/10000>) ->
>         FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-8/igt@xe_exec_system_allocator@threads-many-stride-free-race-nomemset.html>
>
>
>     Known issues
>
> Here are the changes found in xe-pw-182401v1_FULL that come from known
> issues:
>
>
>       IGT changes
>
>
>         Issues hit
>
>  *
>
>     igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-1/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0.html>
>         (Intel XE#5808
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5808>)
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-8/igt@kms_big_fb@yf-tiled-max-hw-stride-64bpp-rotate-0.html>
>         (Intel XE#1124
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1124>)
>  *
>
>     igt@kms_ccs@random-ccs-data-4-tiled-mtl-rc-ccs:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_ccs@random-ccs-data-4-tiled-mtl-rc-ccs.html>
>         (Intel XE#2887
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2887>)
>  *
>
>     igt@kms_chamelium_color@degamma:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_chamelium_color@degamma.html>
>         (Intel XE#2325
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2325> /
>         Intel XE#7358
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7358>)
>  *
>
>     igt@kms_chamelium_color_pipeline@plane-lut1d-pre-ctm3x4:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_chamelium_color_pipeline@plane-lut1d-pre-ctm3x4.html>
>         (Intel XE#7358
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7358>)
>  *
>
>     igt@kms_chamelium_hpd@hdmi-hpd-for-each-pipe:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_chamelium_hpd@hdmi-hpd-for-each-pipe.html>
>         (Intel XE#2252
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2252>)
>  *
>
>     igt@kms_content_protection@atomic@pipe-a-dp-2:
>
>       o shard-bmg: NOTRUN -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-8/igt@kms_content_protection@atomic@pipe-a-dp-2.html>
>         (Intel XE#1178
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1178> /
>         Intel XE#3304
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/3304> /
>         Intel XE#7374
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7374>)
>  *
>
>     igt@kms_content_protection@dp-mst-type-0-suspend-resume:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_content_protection@dp-mst-type-0-suspend-resume.html>
>         (Intel XE#6974
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6974>)
>  *
>
>     igt@kms_content_protection@legacy-hdcp14@pipe-a-dp-1:
>
>       o shard-bmg: NOTRUN -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-7/igt@kms_content_protection@legacy-hdcp14@pipe-a-dp-1.html>
>         (Intel XE#3304
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/3304> /
>         Intel XE#7374
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7374>)
>  *
>
>     igt@kms_content_protection@suspend-resume@pipe-a-dp-1:
>
>       o shard-bmg: NOTRUN -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-7/igt@kms_content_protection@suspend-resume@pipe-a-dp-1.html>
>         (Intel XE#3304
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/3304>)
>  *
>
>     igt@kms_feature_discovery@dsc:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_feature_discovery@dsc.html>
>         (Intel XE#8586
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8586>)
>  *
>
>     igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-downscaling:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-1/igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-downscaling.html>
>         (Intel XE#7178
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7178>)
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-8/igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-downscaling.html>
>         (Intel XE#1397
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1397> /
>         Intel XE#1745
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1745> /
>         Intel XE#7385
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7385> /
>         Intel XE#9144
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9144>)
>  *
>
>     igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-downscaling@pipe-a-default-mode:
>
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-8/igt@kms_flip_scaled_crc@flip-64bpp-xtile-to-32bpp-xtile-downscaling@pipe-a-default-mode.html>
>         (Intel XE#1397
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1397> /
>         Intel XE#7385
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7385> /
>         Intel XE#9144
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9144>)
>  *
>
>     igt@kms_frontbuffer_tracking@drrs-1p-offscreen-pri-indfb-draw-blt:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_frontbuffer_tracking@drrs-1p-offscreen-pri-indfb-draw-blt.html>
>         (Intel XE#2311
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2311>) +4
>         other tests skip
>  *
>
>     igt@kms_frontbuffer_tracking@drrs-argb161616f-draw-mmap-wc:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_frontbuffer_tracking@drrs-argb161616f-draw-mmap-wc.html>
>         (Intel XE#7061
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7061> /
>         Intel XE#7356
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7356>)
>  *
>
>     igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-pri-indfb-draw-render:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-1/igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-pri-indfb-draw-render.html>
>         (Intel XE#6312
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312>)
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-8/igt@kms_frontbuffer_tracking@drrshdr-1p-primscrn-pri-indfb-draw-render.html>
>         (Intel XE#6312
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6312>)
>  *
>
>     igt@kms_frontbuffer_tracking@fbc-2p-primscrn-pri-shrfb-draw-render:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_frontbuffer_tracking@fbc-2p-primscrn-pri-shrfb-draw-render.html>
>         (Intel XE#4141
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/4141>)
>  *
>
>     igt@kms_frontbuffer_tracking@fbcdrrshdr-2p-primscrn-cur-indfb-move:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-1/igt@kms_frontbuffer_tracking@fbcdrrshdr-2p-primscrn-cur-indfb-move.html>
>         (Intel XE#5812
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5812>)
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-8/igt@kms_frontbuffer_tracking@fbcdrrshdr-2p-primscrn-cur-indfb-move.html>
>         (Intel XE#7905
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7905>)
>  *
>
>     igt@kms_frontbuffer_tracking@psrhdr-rgb565-draw-render:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_frontbuffer_tracking@psrhdr-rgb565-draw-render.html>
>         (Intel XE#2313
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2313>) +2
>         other tests skip
>  *
>
>     igt@kms_hdr@static-toggle-suspend@pipe-a-dp-1-xrgb2101010:
>
>       o shard-bmg: NOTRUN -> DMESG-WARN
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-7/igt@kms_hdr@static-toggle-suspend@pipe-a-dp-1-xrgb2101010.html>
>         (Intel XE#9906
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9906>) +2
>         other tests dmesg-warn
>  *
>
>     igt@kms_plane@pixel-format-4-tiled-modifier@pipe-a-plane-5:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-1/igt@kms_plane@pixel-format-4-tiled-modifier@pipe-a-plane-5.html>
>         (Intel XE#8303
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8303>) +1
>         other test skip
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-8/igt@kms_plane@pixel-format-4-tiled-modifier@pipe-a-plane-5.html>
>         (Intel XE#8303
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8303>) +1
>         other test skip
>  *
>
>     igt@kms_psr@psr2-cursor-plane-move:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_psr@psr2-cursor-plane-move.html>
>         (Intel XE#2234
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2234> /
>         Intel XE#2850
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2850>) +1
>         other test skip
>  *
>
>     igt@kms_sharpness_filter@filter-suspend:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@kms_sharpness_filter@filter-suspend.html>
>         (Intel XE#6503
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6503>)
>  *
>
>     igt@kms_vrr@flipline@pipe-a-edp-1:
>
>       o shard-ptl: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-3/igt@kms_vrr@flipline@pipe-a-edp-1.html>
>         -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-8/igt@kms_vrr@flipline@pipe-a-edp-1.html>
>         (Intel XE#4227
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/4227> /
>         Intel XE#7397
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7397>) +1
>         other test fail
>  *
>
>     igt@xe_exec_basic@multigpu-once-userptr-rebind:
>
>       o shard-ptl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-1/igt@xe_exec_basic@multigpu-once-userptr-rebind.html>
>         (Intel XE#5575
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5575> /
>         Intel XE#7484
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7484>)
>       o shard-lnl: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-8/igt@xe_exec_basic@multigpu-once-userptr-rebind.html>
>         (Intel XE#1392
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/1392>)
>  *
>
>     igt@xe_exec_fault_mode@atomic-many:
>
>       o shard-bmg: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-bmg-5/igt@xe_exec_fault_mode@atomic-many.html>
>         -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-5/igt@xe_exec_fault_mode@atomic-many.html>
>         (Intel XE#8578
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8578>)
>  *
>
>     igt@xe_exec_fault_mode@many-multi-queue-userptr-invalidate-prefetch:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@xe_exec_fault_mode@many-multi-queue-userptr-invalidate-prefetch.html>
>         (Intel XE#8374
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8374>)
>  *
>
>     igt@xe_exec_multi_queue@two-queues-close-fd-smem:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@xe_exec_multi_queue@two-queues-close-fd-smem.html>
>         (Intel XE#8364
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8364>)
>  *
>
>     igt@xe_exec_reset@gt-stress-reset-bo-invalidation:
>
>       o shard-ptl: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-7/igt@xe_exec_reset@gt-stress-reset-bo-invalidation.html>
>         -> DMESG-WARN
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-1/igt@xe_exec_reset@gt-stress-reset-bo-invalidation.html>
>         (Intel XE#8652
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8652>)
>  *
>
>     igt@xe_exec_threads@threads-multi-queue-mixed-fd-userptr-rebind:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@xe_exec_threads@threads-multi-queue-mixed-fd-userptr-rebind.html>
>         (Intel XE#8378
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/8378>)
>  *
>
>     igt@xe_pm@s4-basic-exec:
>
>       o shard-ptl: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-1/igt@xe_pm@s4-basic-exec.html>
>         -> DMESG-WARN
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-4/igt@xe_pm@s4-basic-exec.html>
>         (Intel XE#9391
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9391>)
>  *
>
>     igt@xe_pm@s4-vm-bind-prefetch:
>
>       o shard-ptl: PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-5/igt@xe_pm@s4-vm-bind-prefetch.html>
>         -> ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-5/igt@xe_pm@s4-vm-bind-prefetch.html>
>         (Intel XE#9362
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362>) +1
>         other test abort
>  *
>
>     igt@xe_query@multigpu-query-invalid-uc-fw-version-mbz:
>
>       o shard-bmg: NOTRUN -> SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@xe_query@multigpu-query-invalid-uc-fw-version-mbz.html>
>         (Intel XE#944
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/944>)
>  *
>
>     igt@xe_sriov_flr@flr-each-isolation:
>
>       o shard-bmg: NOTRUN -> FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-10/igt@xe_sriov_flr@flr-each-isolation.html>
>         (Intel XE#6569
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6569>)
>
>
>         Possible fixes
>
>  *
>
>     igt@kms_async_flips@alternate-sync-async-flip:
>
>       o shard-ptl: FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-6/igt@kms_async_flips@alternate-sync-async-flip.html>
>         (Intel XE#6078
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6078>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-4/igt@kms_async_flips@alternate-sync-async-flip.html>
>         +1 other test pass
>  *
>
>     igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip:
>
>       o shard-bmg: DMESG-FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-bmg-5/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip.html>
>         (Intel XE#7774
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7774>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-8/igt@kms_big_fb@4-tiled-max-hw-stride-32bpp-rotate-0-hflip.html>
>  *
>
>     igt@kms_flip@flip-vs-expired-vblank@c-edp1:
>
>       o shard-lnl: FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-lnl-5/igt@kms_flip@flip-vs-expired-vblank@c-edp1.html>
>         (Intel XE#301
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/301> / Intel
>         XE#3149
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/3149>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-3/igt@kms_flip@flip-vs-expired-vblank@c-edp1.html>
>         +1 other test pass
>  *
>
>     igt@kms_vrr@flip-basic-fastset:
>
>       o shard-ptl: FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-5/igt@kms_vrr@flip-basic-fastset.html>
>         (Intel XE#4227
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/4227> /
>         Intel XE#7397
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7397>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-5/igt@kms_vrr@flip-basic-fastset.html>
>  *
>
>     igt@kms_vrr@flip-basic-fastset@pipe-a-edp-1:
>
>       o shard-ptl: FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-5/igt@kms_vrr@flip-basic-fastset@pipe-a-edp-1.html>
>         (Intel XE#6293
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/6293> /
>         Intel XE#7397
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7397>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-5/igt@kms_vrr@flip-basic-fastset@pipe-a-edp-1.html>
>  *
>
>     igt@xe_exec_system_allocator@threads-many-stride-free-nomemset:
>
>       o shard-lnl: DMESG-FAIL
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-lnl-2/igt@xe_exec_system_allocator@threads-many-stride-free-nomemset.html>
>         (Intel XE#10000
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/10000>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-5/igt@xe_exec_system_allocator@threads-many-stride-free-nomemset.html>
>  *
>
>     igt@xe_pm@s4-mocs:
>
>       o shard-ptl: ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-ptl-3/igt@xe_pm@s4-mocs.html>
>         (Intel XE#9362
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-ptl-1/igt@xe_pm@s4-mocs.html>
>       o shard-lnl: ABORT
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-lnl-5/igt@xe_pm@s4-mocs.html>
>         (Intel XE#9362
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/9362>) ->
>         PASS
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-lnl-8/igt@xe_pm@s4-mocs.html>
>
>
>         Warnings
>
>   * igt@kms_tiled_display@basic-test-pattern-with-chamelium:
>       o shard-bmg: SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68/shard-bmg-1/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html>
>         (Intel XE#2509
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2509> /
>         Intel XE#7437
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/7437>) ->
>         SKIP
>         <https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-182401v1/shard-bmg-7/igt@kms_tiled_display@basic-test-pattern-with-chamelium.html>
>         (Intel XE#2426
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/2426> /
>         Intel XE#5848
>         <https://gitlab.freedesktop.org/drm/xe/kernel/issues/5848>)
>
>
>     Build changes
>
>   * Linux: xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68 -> xe-pw-182401v1
>
> IGT_9258: 9258
> xe-6431-108aaa5c40bbf3013d66d236928d84ce164abc68:
> 108aaa5c40bbf3013d66d236928d84ce164abc68
> xe-pw-182401v1: 182401v1
>

