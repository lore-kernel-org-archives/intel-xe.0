Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C1467606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 23:26:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NDad0jtw
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 82CD510F10A;
	Thu, 17 Dec 2026 23:26:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3C59410F10A
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 23:26:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797549985; x=1829085985;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=mNl9Z7lCqIr05xOW0ZFdUjZR5tdXyPAtjRqyUooxpqM=;
 b=NDad0jtwF+I39PYN14MKkC7KLxltHs6gcUGljT+83RK5Hu1dO7mrq5dQ
 XDb8yt7su47SUu3G6me2B4L+Yw+uLJo0tANQ59UyS2ZlGWIV9EUCNzydZ
 CeBFyq6RTfMqHm7hYvRBA/pbxzOh/dwKci6nf0XaY4BgpkyaFx+OMnhLC
 grmvz7Q81EGuDMb6yzzXKheP/hEFq9d/z/jxB+FNgJdlnSFz3pk3oa6UU
 1ToVhI/Sm/l+M+EZ5L/uS5gbCSc7Df4A32EPGDglfWIFLMAtSlsXZfWpv
 pRl9MF5zkEPviBI+9tIONJ5gTSxqFQTvHDLKxNDd9vqnoSngUsAtdyW4B g==;
X-CSE-ConnectionGUID: yyu5/2QHQ0631d6gLGYVXw==
X-CSE-MsgGUID: 0O1+sti7TgqBYTvOnvCXRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6558203"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6558203"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:26:25 -0800
X-CSE-ConnectionGUID: pBcjobNXTJ2Myho+iDB5BQ==
X-CSE-MsgGUID: 6q68hM6DT6q4ZB4XwgpoTQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="18073360"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 15:26:24 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:26:23 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 15:26:23 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.3) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 15:26:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Mr1izv4lGMUq4arJgxpCZloaTH1R4aC8apEXXA1hCc4wVkYiq9fpx5K9lHb+ixXXUVTmnmBFjjJzPUktOKMD0hItSniJ1E4vAH787KYneP69NwjcSykmiHXUXev+nNwmOWn9BJFSctyqlvGDVj/ZnO7gkGGnWZwjfkJFRqAyEwrkqyeoRJsxNZ4gCQKjKmkVxpc5/LmB7FERrTbytF1b2mnJDHb8KiVeeYQtHSOJrv2NdkNhNMl7JMuadNkiVSjCWmOSdk0ePjCrwTeHAw4Ugj6ISXteEgAxMAKol2YcMH6//ncpNjUXZ+YIyS2kC0zOdw0O9LhGnRLTs+lRC4ZpwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=mNl9Z7lCqIr05xOW0ZFdUjZR5tdXyPAtjRqyUooxpqM=;
 b=IY4OGf0THTsBD52UT9Bun8Fr4CWcq+ta45g+egqJbBnd7b0AM0Mq9SZSkIqHz9iYVPhnwGbSjhElwBNkj7METMdTkL74PU5PPYIyJYhMFVTMOU5HtUxLBUzszfSW5XA1jLUkLNKxM79o8QhMTHKG7Blw+LmfY5csjEl04rRXEMmcr3cD6fAWUAu2R12i31XE0bZMY6TENbfuRLT7XHEsFLPsnZI7HRqgZiTIfuiyqSvuk7py+lieUA+AUZEDcxg9o/tT8NzYrk61TtKzYD6RfiS48l6ldW1VynMMsntPJJ9b9adg2EuSRoU+az4vXS4JQ7Pr6iU7LBtJTESw/SF9dA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by LV0PR11MB793350.namprd11.prod.outlook.com (2603:10b6:408:602::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.16; Thu, 17 Dec
 2026 23:26:21 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0709.015; Thu, 17 Dec 2026
 23:26:21 +0000
Message-ID: <7835d8e5-e020-4c40-8a79-ff0601c58295@intel.com>
Date: Thu, 17 Dec 2026 15:26:19 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 07/15] drm/xe/vf: Query and register VF GuC log buffer
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261216133426.526063-17-satyanarayana.k.v.p@intel.com>
 <20261216133426.526063-24-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261216133426.526063-24-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BYAPR06CA0052.namprd06.prod.outlook.com
 (2603:10b6:a03:d4::43) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|LV0PR11MB793350:EE_
X-MS-Office365-Filtering-Correlation-Id: 485841e1-35e2-4796-b2da-08df5c952896
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|4143699003|56012099006|11063799006|6133799003|260925021911599003|18002099003|22082099003|260925022911599003|261021123027099003|260925021311599003|261009223027099003|261022105027099003|261102123227099003|261026121527099003|261022075727099003|261026140227099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: /L9E8HjvBO7UOu3hGBj8cBzDnZBAPR9hw7g20Fc6TqFxpxOZoFmkZSdJ8plJkp3AwKk6SXeQyRlgqRp4oDU1MlN0tMh7H+EA/UzDcGWcLAZLkkqEcpxUmOIvpQGurtimCmiKD4rGhS5orh9A3IebKufy6LN0Fh/Ait6i4fIIPYZ8h7b1/Kau1AH2GMoQjc8Bpeh60GyTC9Vwdwc92HKnMcaMxvBB8Hss9u7qde6ZlVRZnVtei0945F6AaEvZZwcRAcnmiN93wAUFlYqpaHvLwSihThLQseGyQ9TY7udem98XE7Pd0WHRM/tibJOI6TX+6/W084ztpY/NHqc88l6GFsOu5WZF16Vr8DiLbrIOBtbnV3Umed2dv9yi+6UQOK1HxV9CXqg2hRk2PYIkZw6/q3ZiuMrckD0BUsTIPFytnPfG6ogaXHEXm1CgAWG+qWcznkeFzfTEi9F68RkBqCuNi5COiT5O/wiO7VK7jbRhIbl2yzBYB92xvmH9k9tpZUJRo8uTc3JIdrO4ut9aDezD+6EFCsPLVahiJSeokgR5J4vkTBaCc0pYuK7KsbLZFuD62imU1pt1p8a9f+QgQMUTVepvKL6KI6V1N8vmFR0+al37ioMYmbKGjq59rhayiOSRKAYXC4iC0aYisSEYzB/tUW3utwaDgLpOp7TlZfEmd8I=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(4143699003)(56012099006)(11063799006)(6133799003)(260925021911599003)(18002099003)(22082099003)(260925022911599003)(261021123027099003)(260925021311599003)(261009223027099003)(261022105027099003)(261102123227099003)(261026121527099003)(261022075727099003)(261026140227099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NDA0WkNubE1zejk2anZDT2hYa2RIeVZHNllRdUVvL3NwODBpQjJ4RWRCS1Zp?=
 =?utf-8?B?Q3RMU2FETkVwRGNIME16SFVreTNuOWQwSDFZcG1MN3RrdXdHb1BrVEViN1pE?=
 =?utf-8?B?S1dESDgwWjBvU1Y5MFUrdjVKc2RiaFo4R08zNjM5S1I5SFQvSDMzNVE4NzV2?=
 =?utf-8?B?enpLV1AvMEs0MVM4YndUU0JLaDI0dlVrbG9JUnFKTjMrcms0NWJXNmFia2Y1?=
 =?utf-8?B?QlZYbTJIOVEzSUEvNjBjV2VJRmNzV2E5aEJoTFUxY1c4NDRLTmhGWTU5bFdW?=
 =?utf-8?B?WDVQU2VtYzhvMG5NdnN5dlQrYzgvcEphV2pSaFp2TVZ1cG9TUldGNXNSNHor?=
 =?utf-8?B?UWh3bkN5dk9EU0hDUER1eXl6NlhIaklxU1U5OGtqSGlNSU43NUFsUW9yak1l?=
 =?utf-8?B?cEZyajYwRTR2S3RWYjdyZFJJVUY5WUZ5SHBOZkZNNzZ1UytkMnpsUzJXS1Vv?=
 =?utf-8?B?bGQ5Z1dmMGc1OEFmYlNESEpLbkRuVGg4ZnArc0YwVldCM2F3WFVtTUpkZXlJ?=
 =?utf-8?B?ZkZRWmhuM0l2emRZbkZxN0E4dW80VXIvOXRHVEdXSXdRRWg3MlkzelR1bGJq?=
 =?utf-8?B?WXBYQ2Vqb01zSHdydEl2TGdwemd4d2U3UGpaZVp0MW9qWm1BSHd1OE8ya3Az?=
 =?utf-8?B?b3B6SDF4aDhha1haRUJDNGV6WXVoV1graS91TGt5MnpoRUptaUtUTXFjT09a?=
 =?utf-8?B?TXluQkRmYkd2c1cwd2hUUnZFekRycDZ4bGpKQ0FFc1o2TTR3cFRTWEtiNlg2?=
 =?utf-8?B?Yko0TXF3UnVnVDI3SnQrTTM3WjVCeERHdVE4YmNtNXZRektzeVlxOCsxOFgz?=
 =?utf-8?B?eFlyOS9uNm0zWkRPVDYyNXgyVjZ2bUt4V3VXY3c3OWNyMENtOUdURFNqSVhk?=
 =?utf-8?B?ZmtWWGFCZEV4bVgyYWRORmxVK3NNQVV1VXAvQkNsenpta2w0ZWZ6Q05KYUMx?=
 =?utf-8?B?V24zaTVmWWFNbGNUQmRrRHhLRnpvNjZiZEVMcFFBQ3ZHbk45VUthRnlVdm5B?=
 =?utf-8?B?N01TUDdnZ3BMQnlvS2ZwMjRsR1Q2TjhrSzZ5UmFVY1NsMGhtUnBtK3RFNEdR?=
 =?utf-8?B?N25qNWF4aVB0TDh6SnloUjQ4Nm9hNU8zRzVXa0RickFaTmI3bGJJRkpvVy85?=
 =?utf-8?B?VXd5SWRRZU81cURpWWxMSFdjUkRyOThXYU10YzhZYS9zcmlRR0U1TnBUWmQx?=
 =?utf-8?B?enYvZ0NvZ0ZGbkJVbTBldEozQ3pHUmNTRHV6b0I5aDVlT0NoY3FSMkhjMnU2?=
 =?utf-8?B?VGExSjRPQWVJU25HSkkrQ3R5Z1k5Y2s5WjM5TUZvT1dsMHdYbVIwWWxPaG9y?=
 =?utf-8?B?Ymx3TXlsUzFXVkN0dFhtR0x5ZzRUMlZDY3daSVFtbnpmeTVYTlNVSDNoQlpQ?=
 =?utf-8?B?dFB0OXMwTkI0eHJHN1ZROHhYZ2dNLytnZWwxcWZ3aEFuUStjL1VUcDJpNjNL?=
 =?utf-8?B?MFFvNG9xWFQvNlJjbHJ1ZFBjU3RKcllyQS9ZUmVjdzhmT0hKc0NZdkNpUy9L?=
 =?utf-8?B?bWNHcU5oQllCMklBMUdnS1pyLzc3VXZMdkoyTndOTE9ZTzhnczBaZ2xUSUdx?=
 =?utf-8?B?bDhXT2lOblBuakNONUZGTTIvbS84QWtlakk5dWFTWGlnbFUzOUNXbExUajlE?=
 =?utf-8?B?R0F1SnNVc3BqQW9ZN1pYcU5lM2hJNXdpTy9Ld1ZTQTNpZ0hkTllEVVdMSnF6?=
 =?utf-8?B?YnpnR00wdGhWOElROGVRWnpxKzNDakUvVHkrQWVuVGRpa0N1SzdhRXdZYnpG?=
 =?utf-8?B?ZHUzQm44dVFIRjNGWEkzL1V1eEJIYlkzRDV6MVJqNlB3MTB6MEE1NitRQnhp?=
 =?utf-8?B?RTVURTlZcW8zSHlhWnpkMC9HcERjeXdPK0NLUXUySUo5ZTJHS1A5K01IdjBo?=
 =?utf-8?B?NkdOOFZCU3FlS2Vla3ZPSVJuaU5oRkM3RmRYRlkydE4wOHpaWTRDVE9Ed3Fq?=
 =?utf-8?B?eStwV2cxcW4rQkVqNlNNbGVhVFFUSmY1a28raWIxYkdFeUlQa3FoR0d2bnJN?=
 =?utf-8?B?c0xyWTd4SlBNK0J1K2dzejhxWXJZVGRMZjJiY1VRN2lCYTAxaEhBSWFDY1JR?=
 =?utf-8?B?bHFDVXlCaDFkdFliRExGL3VWOUtuQlRSQkpCeXNreXhEZzI5UlkxMzZZQUV5?=
 =?utf-8?B?Zmh0SG5FZUgyaFYxNG1xaDZZMjQyRzk2aGRUZERoeG9aQ0VOQ2xMUW8vU2o1?=
 =?utf-8?B?ektLVEFMM0dEb05iTkE1THFlTEgwWTFuUjRsc0JCYmV2c2lURE1DNExrWko0?=
 =?utf-8?B?cG1FRTQ5RWxCS3l4L0tRbjduSmUzVXRQVzJPTC9aU28zNXlGcHZ6RkdzbFh0?=
 =?utf-8?B?d0VlcjF1SE90Y01ORXQ0WGNnb21JMVg4TlRvcEQzSzdobVpNd3g0RzBXRU9l?=
 =?utf-8?Q?eQS6NwzYqht66m9U=3D?=
X-Exchange-RoutingPolicyChecked: jIuGf4oheFU+p54VnwgJciuNYxGX69lYtoER8lXPoc4I5qm6CgIH454wJamFfWiWt/li92W2jcjkD5HK4xM1J8VUEnCgQpbGakJxwqumZrwkFg4+0RP4xI7LzS1YxOahMtg7BseVl8gaRXeu3gkODMkC2ns0giJXGhNmYFAfUXdI0Y2/x0jkQhat4HPw/DVo7kN+BlS0omF6LTpFZyV0gstmozUcVvBWy/ODb1yy0Ibwwj8mXd9iHl0NhfshKWotBfTerBHyHrC6TSWc0AgMM0BWaVxIAhss6sORGXOYTC4DL7EfLU5l3t8wHe//+bpOP9upxfeqlWNbX341gzgxyA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 485841e1-35e2-4796-b2da-08df5c952896
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 23:26:21.2391 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: YcxARLmUrYP7n/mxsSXN7CesVUsJ+hAQHaBB9vKZmMxlsxwt2/A2R90U6VmjyohCKVC3hCePyNI7BNyUevrVkxJxXVUqHLKiTP+67Hsi8PA=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV0PR11MB793350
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/16/2026 5:34 AM, Satyanarayana K V P wrote:
> Query size of VF Guc log buffer to be allocated from GuC during VF
> initialization and allocate buffer for the same. A zero size
> indicates that the PF did not enable the feature and so skip
> allocation. Register the BO with GuC if allocated.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
>
> ---
> V1 -> V2:
> - Merge Query and register of VF GuC log into one commit, separating
> debug capture log registration.
> ---
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.c       | 35 ++++++++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_vf.h       |  2 +
>   drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h | 10 ++++
>   drivers/gpu/drm/xe/xe_guc.c               |  4 ++
>   drivers/gpu/drm/xe/xe_guc_log.c           | 69 ++++++++++++++++++++++-
>   drivers/gpu/drm/xe/xe_guc_log.h           |  2 +
>   drivers/gpu/drm/xe/xe_uc.c                |  5 ++
>   7 files changed, 126 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> index 1f816e33ac14..bed947bc8464 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
> @@ -1712,3 +1712,38 @@ bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt)
>   	xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
>   	return MAKE_GUC_VER_STRUCT(guc_version) >= MAKE_GUC_VER(1, 48, 0);
>   }
> +
> +/**
> + * xe_gt_sriov_vf_guc_log_buff_size() - Get the size of the GuC log buffer.
> + * @gt: the &xe_gt
> + * @size: the &size of the GuC log buffer
> + *
> + * With size is zero means either it is not supported or not enabled by PF.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size)
> +{
> +	int key = GUC_KLV_GLOBAL_CFG_GUC_LOG_BUFF_SIZE_KEY;
> +
> +	if (!xe_gt_sriov_vf_debug_log_supported(gt)) {
> +		*size = 0;
> +		return 0;
> +	}
> +
> +	return guc_action_query_single_klv32(&gt->uc.guc, key, size);
> +}
> +
> +/**
> + * xe_gt_sriov_vf_register_guc_log_buff() - Register GuC log buffer for VF
> + * @gt: the &xe_gt
> + * @addr: the address of the GuC log buffer
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr)
> +{
> +	return xe_guc_self_cfg64(&gt->uc.guc,
> +				 GUC_KLV_SELF_CFG_H2G_GUC_LOG_BUFF_ADDR_KEY,
> +				 addr);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> index 1f4518858678..f055f6d3d953 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.h
> @@ -45,5 +45,7 @@ int xe_gt_sriov_vf_wait_valid_ggtt(struct xe_gt *gt);
>   int xe_vf_migration_fixups_complete_count(struct xe_gt *gt);
>   
>   bool xe_gt_sriov_vf_debug_log_supported(struct xe_gt *gt);
> +int xe_gt_sriov_vf_guc_log_buff_size(struct xe_gt *gt, u32 *size);
> +int xe_gt_sriov_vf_register_guc_log_buff(struct xe_gt *gt, u64 addr);
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> index 466f0abd9c28..e7d7681669a6 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_types.h
> @@ -83,6 +83,14 @@ struct xe_gt_sriov_vf_migration {
>   	bool ggtt_need_fixes;
>   };
>   
> +/**
> + * struct xe_gt_sriov_vf_debug_log - VF debug log configuration.
> + */
> +struct xe_gt_sriov_vf_debug_log {
> +	/** @guc_log_enabled: whether GuC log is enabled or not. */
> +	bool guc_log_enabled;
> +};
> +
>   /**
>    * struct xe_gt_sriov_vf - GT level VF virtualization data.
>    */
> @@ -97,6 +105,8 @@ struct xe_gt_sriov_vf {
>   	struct xe_gt_sriov_vf_runtime runtime;
>   	/** @migration: migration data for the VF. */
>   	struct xe_gt_sriov_vf_migration migration;
> +	/** @debug_log: debug log configuration for the VF. */
> +	struct xe_gt_sriov_vf_debug_log debug_log;
>   };
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index 43076e9c5f89..ab5cbc8f8298 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -839,6 +839,10 @@ int xe_guc_init(struct xe_guc *guc)
>   		if (!xe_gt_sriov_vf_debug_log_supported(gt))
>   			xe_gt_warn(gt, "VF debug logging is only supported >= 1.48.0 compatibility version\n");
>   
> +		ret = xe_guc_log_init(&guc->log);
> +		if (ret)
> +			goto out;
> +

Could we just move the existing xe_guc_log_init() call to before the if 
(IS_SRIOV_VF) statement? AFAICS the query for the guc log size goes 
through mmio, so it should be fine to have it before the ct_init

>   		return 0;
>   	}
>   
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 80d80393b05d..44898ad139a4 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -19,6 +19,7 @@
>   #include "xe_devcoredump.h"
>   #include "xe_force_wake.h"
>   #include "xe_gt_printk.h"
> +#include "xe_gt_sriov_printk.h"
>   #include "xe_gt_types.h"
>   #include "xe_guc.h"
>   #include "xe_map.h"
> @@ -812,14 +813,61 @@ void xe_guc_log_print_lfd(struct xe_guc_log *log, struct drm_printer *p)
>   	xe_guc_log_snapshot_free(snapshot);
>   }
>   
> +/**
> + * xe_guc_log_vf_supported() - Check if VF GuC log is supported

In other places you've used "supported" to indicate that the GuC was new 
enough. Maybe use "enabled" here?

> + * @log: &log
> + *
> + * Returns: true if VF GuC log is enabled, false otherwise.
> + */
> +bool xe_guc_log_vf_supported(struct xe_guc_log *log)
> +{
> +	struct xe_gt *gt = log_to_gt(log);
> +
> +	if (!IS_SRIOV_VF(gt_to_xe(gt)))
> +		return false;
> +
> +	return gt->sriov.vf.debug_log.guc_log_enabled;
> +}
> +
> +static size_t guc_log_size(struct xe_gt *gt)
> +{
> +	u32 size = GUC_LOG_SIZE;
> +	int err;
> +
> +	if (!IS_SRIOV_VF(gt_to_xe(gt)))
> +		return size;
> +
> +	gt->sriov.vf.debug_log.guc_log_enabled = false;
> +	err = xe_gt_sriov_vf_guc_log_buff_size(gt, &size);
> +	if (err) {
> +		xe_gt_err(gt, "Failed to query Guc log size!\n");
> +		size = 0;
> +		goto out;
> +	}
> +
> +	if (!size) {
> +		xe_gt_warn(gt, "VF GuC log not enabled by PF\n");

This is the expected behavior, so it shouldn't be a warn

> +		goto out;
> +	}
> +
> +	gt->sriov.vf.debug_log.guc_log_enabled = true;
> +	xe_gt_sriov_info(gt, "VF Guc log size is %u\n", size);

nit: might be worth converting the size to KB for logging

> +out:
> +	return size;
> +}
> +
>   int xe_guc_log_init(struct xe_guc_log *log)
>   {
>   	struct xe_device *xe = log_to_xe(log);
>   	struct xe_gt *gt = log_to_gt(log);
>   	struct xe_tile *tile = gt_to_tile(gt);
> +	size_t size = guc_log_size(gt);
>   	struct xe_bo *bo;
>   
> -	bo = xe_managed_bo_create_pin_map(xe, tile, GUC_LOG_SIZE,
> +	if (!size)
> +		return 0;
> +
> +	bo = xe_managed_bo_create_pin_map(xe, tile, size,
>   					  XE_BO_FLAG_SYSTEM |
>   					  XE_BO_FLAG_GGTT |
>   					  XE_BO_FLAG_GGTT_INVALIDATE |
> @@ -871,3 +919,22 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log, enum guc_log_type typ
>   
>   	return overflow;
>   }
> +
> +/**
> + * xe_guc_log_init_vf() - Initialize the GuC log for a VF.

With this name this function sounds like a VF version of 
xe_guc_log_init, but it is instead something different. This function 
does not initialize the log, but it does instead register it with the 
GuC, so I'd rename it to something like xe_guc_log_vf_register()

Daniele

> + * @log: The log object.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_guc_log_init_vf(struct xe_guc_log *log)
> +{
> +	struct xe_gt *gt = log_to_gt(log);
> +	struct xe_bo *bo = log->bo;
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +
> +	if (!xe_guc_log_vf_supported(log))
> +		return 0;
> +
> +	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
> +}
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
> index bb6415271e5f..48114580c18f 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log.h
> @@ -81,4 +81,6 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
>   				   enum guc_log_type type,
>   				   unsigned int full_cnt);
>   
> +bool xe_guc_log_vf_supported(struct xe_guc_log *log);
> +int xe_guc_log_init_vf(struct xe_guc_log *log);
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_uc.c b/drivers/gpu/drm/xe/xe_uc.c
> index ff13f6e6ccb6..78500aa7a5f8 100644
> --- a/drivers/gpu/drm/xe/xe_uc.c
> +++ b/drivers/gpu/drm/xe/xe_uc.c
> @@ -15,6 +15,7 @@
>   #include "xe_gt_sriov_vf.h"
>   #include "xe_guc.h"
>   #include "xe_guc_ct.h"
> +#include "xe_guc_log.h"
>   #include "xe_guc_pc.h"
>   #include "xe_guc_rc.h"
>   #include "xe_guc_engine_activity.h"
> @@ -298,6 +299,10 @@ static int vf_uc_load_hw(struct xe_uc *uc)
>   	if (err)
>   		return err;
>   
> +	err = xe_guc_log_init_vf(&uc->guc.log);
> +	if (err)
> +		return err;
> +
>   	return 0;
>   }
>   

