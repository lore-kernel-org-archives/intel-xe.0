Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2774606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:28:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HO/ul9dY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AB60810F893;
	Tue,  8 Dec 2026 09:28:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7309010F882;
 Tue,  8 Dec 2026 09:28:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796722086; x=1828258086;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Q4gr+0g0c/SVrQgLWQrlrfEW9G43p0a+CmqAwkrEmUQ=;
 b=HO/ul9dYaChJUsq2RK9YDfE7duInPyzMrYGgal01jULdsC2+QJldVBMT
 mAc7jBsUJ4n7r/Wu5CMClGWeDn3PNHWte1MMMcSzwZCsgcTN6CELegZel
 mHg6wqmE7un5l+2QFVOJSZ9tv01wo6PaayjiKLzDtv1NrAg5CvN9hJt6h
 n1HLQTcPe3xyXNwz5as27CVC3xhS+T4EE4ln7Xi4qMNOIo2GSM8iqGmkr
 2po2HPw6+Vt0ypZyo0eyIcvVoBgh699/bFWSXRSTUKF6QpI+2jyG1ZOX8
 RgnP0U6q8OkY8fkp+H3UzMPUTMNaXgaLo8drNqHiZl9hu5v8jcri2J8xC w==;
X-CSE-ConnectionGUID: x3x1y7n5Toy7lmMlwQprew==
X-CSE-MsgGUID: dFLocnmkSg+xxNvZVitRCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5556612"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5556612"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:28:06 -0800
X-CSE-ConnectionGUID: NvMsrqlISnuDu36j1y71aw==
X-CSE-MsgGUID: Lzm3TCHTTa+/+C9OEpTkQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15230534"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:28:06 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:28:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:28:05 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.9) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:28:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QKh6aU3rZPEziRjPUApIf26+FVHz8YCgIotbwVMYDdbO2BibaWCy5la2zDcDBSeZm+zNV4BuLeve411lrjCiHqORVCsw8pbIuJErxvNrvytW0NRbTrldLqo6CAtVDwvhndPyVy2Xmqam+M0QHMPfLLXDTybz6f5CnIs77vguqoWu5EIIibivMiDGSp8XXSTNxjDZ8mJI1jtAdq9i3bk0RKs1mwwfFyzg3eeeqDDe0hRF9IuqZG9Fw5tKkCY50QZVHlFqlWjQ08900/QhXBJgzjXNB64Ty8PrLlipPGD0c8DPF6DbPhHSIzpTqLCb4lePuM1is8NIJsy5o5L5qWY5ZA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Q4gr+0g0c/SVrQgLWQrlrfEW9G43p0a+CmqAwkrEmUQ=;
 b=MGHZTjkePQSuTgpjLXvvc/m15S9SlkfWse1rexe9n7sz2TgOvOLQbY8BxhCI3ff1JS2Y8TQvQvm1SdHE8wqFsn1Kmg/UwIRlfigS6/IREzGGT2Jgk/J8LNP5dLvs/q3CDLJ1IXiMfipIEfirQilbiHejlym7taKrrmar491W1QNIFKNRI4KXAhN7tnVagxv/1/tLnzqqVMCvfTWHv09IIho5NenVXy7xUPm9mflO0YemY7DIsUQQgioT4sjFotV5qqN1L4UifZuXan4RdxjSlWrKyks1mjYScmb3733cJkY5Zj33QSNQf4F9akpj3Bh+L4VdSkDNPlb3DIC5fnhTww==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA1PR11MB7726.namprd11.prod.outlook.com
 (2603:10b6:208:3f4::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:27:58 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:27:58 +0000
Message-ID: <218ae2f1-f951-48ed-a448-f23b203c225c@intel.com>
Date: Tue, 8 Dec 2026 14:57:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/18] drm/i915/display: Add HAS_PORT_SYNC()
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-11-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-11-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0118.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d0::11) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA1PR11MB7726:EE_
X-MS-Office365-Filtering-Correlation-Id: bf06fa7a-b800-4d8b-f66c-08df550d8c12
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|260925022911599003|260925021311599003|260925021911599003|261009223027099003|261021121427099003|261021123027099003|11063799006|4143699003|3023799007;
X-Microsoft-Antispam-Message-Info: k3UMnH57QEreDOfxWXeljAy0/uLlNna0P2fNijIo3Wv3cH9Z9pM8Stz8Nj5J0z4hrhHSP/7ZwRbVojJkgF/7DUycH7bBgKB84K5O+N3Hf8y6lUtpv7OiNkGwmHDtCY+RkqhuFP4KJbbnoSxum2AsgUz5z5uwhpM8shosYI92H/jIddH4P6FlSyKWqU1Oh01R2qe0G/CX/Vd45kWtCLZ4/YLOOqKRoiosPbJZs/KJ5+nnhCD7MD3MABBzaqut8991AuXcz96ije7d4Svi3CBtc7DlULxPqayTyCC0Oc9RnoT463WM7Q9KPkSCKIvJAqmEw4nCdnkRhibyHwwuvKXjbQ8AUtcDcWpwbcoypwgS8mfXagCfqvDA2LQu5uYfJL71p0m4SK4cgQpQplRSBoJphTzQpRJN1Z7yglHpJgTjzxyCH/goOPFG/TJPnynJqwOsEidUdiYTUGKJpWf4cX7p5TQgsHJtGHRPUO4aaHD4b0lpupDAuW5Ljx/2dbpkn2H0qbUCRNGHzEMdnNk7Bz0/7QItxbB67/ZksLip+CZkYlCUwsFYFy/Yf6RpI2KZKgYeAz/5igkQZVzjsuVQUm2YWsLPHW/fN9ZCZWSHS4SePWMjka6kSIhEcLgRQiIdtNf6IoY9MjySRDqQgdBJ1PGlG/z7auVXBIeJ+24Do4Zvr58=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(260925022911599003)(260925021311599003)(260925021911599003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OHdRMUFocTFsUDdOQzFETk8yWHNjNEoyaU5DOUl6SlZrZFVhWWFUcmU2eE5y?=
 =?utf-8?B?empBb1M1dlh6VDJuTUtQOHB1VVZrNjY4bDl0NDlFQThGMXdBVWpRV2NPZyt5?=
 =?utf-8?B?MzN4TXRCcnQwTDhmQXRHR3R6N1FZM250RVNBakpFMXk2L2piejdWWEN5S1Rz?=
 =?utf-8?B?VUJkT29mTGdOMXp5ZkVOTGlsSVJhMFk4R2FzYzBqNHI0bE9mQUVvYk5RMEpz?=
 =?utf-8?B?OCt1TlVTcC9pcDQ1eTc4KzBtNjBWdDFHTGwvNlkxemdDVjV5eGZqb3prUzBM?=
 =?utf-8?B?TUJZaWRjRmFQMkJIZEg2cTl1SzBTZmxxbWtrT0wzWGtlTHRIdjgxdXNGSU1J?=
 =?utf-8?B?aXE5VVIzRlFJRXlZOWt4KzNRWFo5d3ZrMkk5cmZKOEdSaGRVcmJrbkN5bUhJ?=
 =?utf-8?B?MDN6YnlBVXVsYlQ4VS9rdEh6UnJjTGVEbkhuUkxpY0RrNWNRTHY3eVRNdDNF?=
 =?utf-8?B?MFpBRVcyUWFvaktrcFltbUlsSXRlSjQ5OE11c0lQaW52b215UStlcnExazFB?=
 =?utf-8?B?NFF5OXFNRi8yMEV6b2N5VDlsT2JsdE9OYW1HYkhJYmNUa0tKK0Y2SWcreGFQ?=
 =?utf-8?B?WVdSczk4Z0lSRXFVUkFNTk9vZ0w3aXdTek1DK1FCYm9yNkV2SGNkWHNjUDNH?=
 =?utf-8?B?WU56ZnRBQnp0OUFYbFo1TzQ5Tm5GZ2tqUEE1ZnN4QjU4bHVBb1IwRDdOdXFo?=
 =?utf-8?B?UUI4WVVpRnhmN3lRZFVIT0o0cDF5Z2JkNjZ5WkZZcUZqL0dJK29UWU1jN0NI?=
 =?utf-8?B?KzhxcElpLzB1OTR4R1V1a0hQdGZ3MWJSdklBNXBNM0ZUSS85NmlzQWNzbTJi?=
 =?utf-8?B?Y0ZMZEZZakVWbk9mMDE1QllpQlpkdDZ1TlNsRXBWNjlmUjZySTRWRGQvaUht?=
 =?utf-8?B?QlN6QXRRTUVJNkhOOTlPb05rS3ExbkhYdWVrSXhTTTVWOEhBa2FZbkRXTVVX?=
 =?utf-8?B?ZjF3eXdkQXdVYjBhVzRIcTVLdU04MEZBY2RZMm16alVHVHBDNHh1T1c2Nlp6?=
 =?utf-8?B?b0NidEhqRGxqVGNxUThJcVZUWFo3cUoxTkZONXQxc3ZSZVhWbjNKQmhndlRV?=
 =?utf-8?B?d2tOaldwSXpPd29YR3UyUWx4YlhNWEMvZXZIZHNGblRWQlV3RXRCRUlpTHA4?=
 =?utf-8?B?c2VVUXhLaUVhY2hXcXJZUUxvVFN4aktGYkxjYjJ2VDJQUS9IS3FwK0tNcmpm?=
 =?utf-8?B?TzUwUElDcjNDSm5vdXpWMFhac0hLOVRYcWJEb0U5V3BhNFhyL3FSVnozOGVk?=
 =?utf-8?B?QUVDUkgwSWU2dXlRV0JKVmNvQ0FneUlxUFB0WUtyUEFWSGk4TDFRaS9rTVE5?=
 =?utf-8?B?ZE1ka1NQbzVSbEttVkxBOGxQK1VuY213MjRMV05ONjJUUi9yNklsSlM4ZENq?=
 =?utf-8?B?QWJQZUtacDVQMXdkTWpTUFlON2EzeXNDTEh1eWJWQVJVODdRWjZvaXBiQ1Nw?=
 =?utf-8?B?SEt6QzhSUjBGWmJVZXNIM1ZYY3o5aU1PZ29KWGZrMjM5UTNZL2RtNndFSEQr?=
 =?utf-8?B?RjhnVjdMSXJiRmU1b2NhaFhMdEV3RkR1LzJ3L2RRK09hN1EyYUlsZXRJN0Ix?=
 =?utf-8?B?ZG90dFFNQjVpQklNUUVteUZvbzRxdFdhUHpud3pISUdPeEtRdVhJaHpncWhY?=
 =?utf-8?B?dnladnhGTlRuL0h5R3pBSUh3ZDdIQ2ppL1YrYk90NW93WUZqamtRRmdSeVBr?=
 =?utf-8?B?Yk9ZUnJYdncyR3NIaG1vZExldjkyM1J5UUNjT3hwSE9Sb2ZNNi84TGphdDl5?=
 =?utf-8?B?Mnp6L3FMQnpwU0JwZThVemNTQ3hPOVhUV2t1U3BieGN6UW9nK3I0b0JINzA2?=
 =?utf-8?B?QlRHZ05oa0k2b1oxWmg1YzFTRkFuN0oxSFAxek14WjZBY0g4YVR4blFTcTJq?=
 =?utf-8?B?UXdlQnNLS0VIOFppZmFYRFJlV0J6VWFsc1Z0QldjL0srNkFTeHpqN08valVj?=
 =?utf-8?B?M1c1TUN5bkJrWTh1WThWRE9ocDJtWFVmTzRhZ2h4YVBKeHloZDlWZ25KaUNC?=
 =?utf-8?B?SXJGcnU4WWg1Q0tBOStBNlVFQ1l2SFRLUmR3SU4vZ0g1dFdBTGxZblJDeWxV?=
 =?utf-8?B?b28ycWZCd0piYjVobkdVOHErR3dnaG1vZFBWS3d4Q2xQUHpMaUJrSjVoaGNU?=
 =?utf-8?B?Qk5KYm5uaFVUM1k3Q3B0MjBSWUdyN3hJY3plOXVIeVBHY1BZcTdnbGhWYW44?=
 =?utf-8?B?K1YzM1M2Q0ZuZXBTTFBBZWpSOXhnWjdIc2dPY1ZKbmE5UWVtK0E0NStlazVL?=
 =?utf-8?B?anR6YmZuTmtmQVdKbkRYd3E4VGZTQU10USsvK0w0MEUyaUExQ21aTVoydDFJ?=
 =?utf-8?B?bGxmMEtBVFM4a3RZa0hIT2tMRnJoQ0RUZFVkSkhOS0JLek96cXRadGRQVWVF?=
 =?utf-8?Q?fvJIzCA0MpdPJfQ8=3D?=
X-Exchange-RoutingPolicyChecked: UfUAqfxWNkngvWigJg8zqgvHFQ0935XLGveU/Vnz5gRliVqC/tAYUiO3HxwRgxDuFn9ddkeuDGsEnZtSLwwPOwpWJbAMnqlTs04EVFDnBTpgRW0RfiXGo0lP0AAWIrls+sef9Rjk1OUOISRRrAUxKpF+koxWzKhffg0U/BxNxJmTD/2ELwodV1shLMQUsiHif4pf69h23XxTrjHudAYg35lSQuhCH/X7vr1FF3d9gFJ1tanQKL3XuaeWq+rg3pp4Y8EoRNVKO2mes9KYTkp0BqKVmVVZdRw0G0IsmfuNBFqmi0BvrajyOOjAg05OXzXEjcXuDkaxpZ2K9bs3FbfGNQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: bf06fa7a-b800-4d8b-f66c-08df550d8c12
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:27:58.5928 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dwVU1plXDdN531RfaQYH7BSounPjKD9P+XHLqDvl7DeTyHp7sGzrQHpEPrN9kbtH1QjsCaENToWkssN9+JjTPV3JkyFT/RM7EmIeVm5tqdY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7726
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> Add a macro for the platforms that use transcoder port sync, instead of
> open coding the display version range where the port sync group is
> computed. Pipelock is going to need its own check next to it.
>
> No functional change.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   drivers/gpu/drm/i915/display/intel_ddi.c            | 2 +-
>   drivers/gpu/drm/i915/display/intel_display_device.h | 1 +
>   2 files changed, 2 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index 54c4f90cdfea..aae78c99beaf 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -4670,7 +4670,7 @@ intel_ddi_port_sync_transcoders(const struct intel_crtc_state *ref_crtc_state,
>   	 * From, xe3lpd onwards we have defeatured this with reference to
>   	 * Wa_16024710867
>   	 */
> -	if (!IS_DISPLAY_VER(display, 9, 30))
> +	if (!HAS_PORT_SYNC(display))
>   		return 0;
>   
>   	if (!intel_crtc_has_type(ref_crtc_state, INTEL_OUTPUT_DP))
> diff --git a/drivers/gpu/drm/i915/display/intel_display_device.h b/drivers/gpu/drm/i915/display/intel_display_device.h
> index c6a5409e2db0..769a634f5a7e 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_device.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_device.h
> @@ -196,6 +196,7 @@ struct intel_display_platforms {
>   #define HAS_PIPELOCK(__display)		(DISPLAY_VER(__display) >= 35)
>   #define HAS_PIXEL_NORMALIZER(__display)	(DISPLAY_VER(__display) >= 35)
>   #define HAS_PMDEMAND(__display)		(DISPLAY_VER(__display) >= 14)
> +#define HAS_PORT_SYNC(__display)	(IS_DISPLAY_VER(__display, 9, 30))
>   #define HAS_PSR(__display)		(DISPLAY_INFO(__display)->has_psr)
>   #define HAS_PSR_HW_TRACKING(__display)	(DISPLAY_INFO(__display)->has_psr_hw_tracking)
>   #define HAS_PSR2_SEL_FETCH(__display)	(DISPLAY_VER(__display) >= 12)
