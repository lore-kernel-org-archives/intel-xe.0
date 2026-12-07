Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81BF3606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 22:19:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J3BsaNbZ
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 46D0210F6E3;
	Mon,  7 Dec 2026 22:19:18 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6A5610F6E3
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 22:19:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796681952; x=1828217952;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=2tarqbtkswxhBMSUCmqOMA23c++HypVJiLvsWpZzPKA=;
 b=J3BsaNbZ9zdCcgwW3Bp9nPfwXLU0FblhASkt0GyKIU7uJwHNABeceuEy
 3EoFRBwXcjtkVD0QW36j0ORjuN5mtyOT7C0A6Nv4g/Boxn9/rQ3wa5WJy
 pS31z71D6JSp4nbH9N4U26oe7/j7WzABK9xPG0RNXVChSnEZNuaJuvwa7
 bL2gX/w+NTSea3hQhkxbi3AyvgjYEfnYe0h44z5PVMhcqigfiJd9Rrg6W
 NvKSjcF6gGFRr7cON6UGz4Z6OSkxzfSznRU6GqGx2TTbxOs6z44Wx2UUb
 0QhFanPyJAEO9QShWRk1/DyjQK3qx+IkB2ryFQRXGMwQeLzDKJ0mwGM6p Q==;
X-CSE-ConnectionGUID: qnX6eXojQV6bzCmSsCfKLg==
X-CSE-MsgGUID: JCBxlpV0R3iR319BlVdQvw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5518226"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5518226"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:19:12 -0800
X-CSE-ConnectionGUID: 29BOMwAQR5y0Vfa4uftYBQ==
X-CSE-MsgGUID: RBC/ua/ARm+96M+1whB4mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14674795"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 14:19:11 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:19:10 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 14:19:10 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 14:19:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YtJ/kcM0YuymPfMMRy5rNtBxgKH6WJ5NxxjKLPIUUWwTXvI9ssYjQxK6KNERy8L6NcBo+JwC1XR2x5ucCJxgiwlZc97k1kzXWUv/SKh7az/bA+86jJ42dlzvQO9bTayc9aquNrxgpdlHT6pz/znWvFn74PG3W9yvEbV1zh8GpSaxxxh+gnw9+mxd/w5INmc2VB5WveTboEU4wKBKezSxMcFIipXK2HkXeItivTY6CXQGg2eND6xMt5MDgVwtLzf6I+Wxf3UVu1md0WaITTdDsthfS7rPB6ZK7fggDo/H6ZfauLk12ndO80KPechEr1YuwrWeIKV0UQWoZmAqN/6tAg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2tarqbtkswxhBMSUCmqOMA23c++HypVJiLvsWpZzPKA=;
 b=zGPdc2vTlIKWkMZAjciRPVtNyt0Eniqa4MwCttQzjyJn2liB+SjjEHhL0FlvuLYyCSL52kDcUEi1o72nVc+I7TVOhTJZonJSEUoBmd9UGRdpactUDKlYZFE5HwewvoN9Nguj1ooNffBH9gDQ1k0uuwnWqw1/vYOGHJIvD6pxCRuSfMSd1t4iFJndk9vAgOevfOeaE6Br5Efny3KLjtYAkLfS+AEEfuiwA/kDro7WQWItluQGFwD98Pb9BAcIg/f2i5cei4Ju4oiksFrqEO69fSC0Jj2F6pIcFgrjuIXcs1LzAkqr5qaLUA+2pgp7f+W8fir+Dh3dgm6GZpK0I50YuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by BL1PR11MB5240.namprd11.prod.outlook.com (2603:10b6:208:30a::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 22:19:08 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%7]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 22:19:08 +0000
Message-ID: <afde92be-5599-4461-b3a6-f8a9dd22e545@intel.com>
Date: Mon, 7 Dec 2026 14:19:05 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC 02/11] drm/xe/vf: Enable VF debug logging only on supported
 GUC versions
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261204144712.3520695-13-satyanarayana.k.v.p@intel.com>
 <20261204144712.3520695-15-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261204144712.3520695-15-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: SJ0PR03CA0297.namprd03.prod.outlook.com
 (2603:10b6:a03:39e::32) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|BL1PR11MB5240:EE_
X-MS-Office365-Filtering-Correlation-Id: a85e541a-cd7d-40aa-deeb-08df54b01cb0
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|18002099003|22082099003|10067099003|56012099006|261022075727099003|261021135927099003|261102123227099003|261021121427099003|261026121527099003|261009223027099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: 0tfauto075CDnInZDfVNawdC58Il/st/fvBwx0j58N2QzrinHaYfPHgb3JOoTxhZAogBai/iPQhhZ1XHkfAzVOXtd9twKK2yfGDMOWlm+po8qtiTYMefr6fovb7FQv65JlSVuOhne1eaqntD423H9V6LqOQPRnJxNFKYvJg5mcCcRYpUS/s+4/bhcEk3JhfOpOQYsjrl/X4UPCL9NsZjmig8v6P8sP4FzAsS7LmWgnPlbKUlZ4f8dmS1B0Yi7IqIOdKaSGGtmox7XUktOaWwlGJeRb7c0/c+WwrdeqUjHwcm9ToQUYDK68lQu2QruPnnkQZL6aU7QUHkVrTiXZyWqZoPYVAKzdreSfWfwJPG7qTZlWfJz5n21vC43mH3mO1xhMkK/YuL8h5YGm418dnUq1S0LZ7BnO+3hKLrFSEUyuMMyOIwTSu7RlhBO7ki8c4b9/eX9aB1WV+3QSzWmmShan0EK4V8v7ciSDxsNlMQFFaWeFewRA98N+HSytAbMiJqoRx2kgNgcT7rUDSdYqyYF5Jt1QaQRXvIeEDRm7Zv4WhPKHcVQsL0fCuaKiNubPy9Jb2U4lwi0t1iejNDztzW/JCwOpMoKQRUwZACqm9/eLvm5FRF0hOzjo5vYRtosFCtKqsyCMsgDI1xI1LXr0yGgpMIDOVGomCoLoPGyg7iaPs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261022075727099003)(261021135927099003)(261102123227099003)(261021121427099003)(261026121527099003)(261009223027099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QjJFUWtTcjVVNjdvM0R3a21aTzhzaVQraDFvSHptTkNNdjk5d0hpSVlXdmtz?=
 =?utf-8?B?aUg3ZThOaHMzZWFlMTZPaU41TE1QSTVyTUk1S0p1S1I3Rm9PUGZBVFNxZ2hH?=
 =?utf-8?B?VlJrM3JGNVgzUUpWdnFDb1haQTJDa0pDN3Fic2J3My9CNElmUWdNeUtHQktw?=
 =?utf-8?B?RTJkV2NZM0FYVkhWWTd1ZVorcnlTMGg0cGRTcnFlU3RGWk01TUZLdXZsdlFs?=
 =?utf-8?B?M3FKNEJ2N1BFRHhRQjM1cmtGeFJyWHZlRWtVVVNuR0Q3aXdGZjBhMnBORXJT?=
 =?utf-8?B?K2g1ZUJNMFlmWGZhbjNCUldwdFlxQTRuaEFZREFSdUtHOXVGY2N2bXJRZExG?=
 =?utf-8?B?S3I4SzJBRmplbzAyRzJWZDZsTWFZYVV3Z3dNT1lUbW5UQmhXWmZqZ0owUWFv?=
 =?utf-8?B?MnJ3RC9VTHpQNDNRYk1hMFhySEtqejM0bmVOMDk5NGNQS3dyNFB5L0Rabzh5?=
 =?utf-8?B?SVlKSjJOcVFFVWNMTklsUUJaZEFRUDN0c0REMmpRS1ZISE8yYmw2KzlqUVRu?=
 =?utf-8?B?ZG5jN0xjSSt1dXRoZENMTjVTR3hrcmpmUk0yUm4wSDZiSENnaFU1YXh3MkZv?=
 =?utf-8?B?MEVSY3BRakROM2twOFJOc1VZcDMzaUtWOUIrbWZTUk1Lb25sY0xWQlpvVkY1?=
 =?utf-8?B?c0twNkd4VndUZW9DTWtIOUFIc2MxU0lhYmYwTG5WMXZrSHdJMGZxakVsRm1p?=
 =?utf-8?B?QTBJL3BOcFFBVlVzUEl4OHJVK2dVRjRpS0tObEZlSUUxZWhpUy9uUU9wS28w?=
 =?utf-8?B?MmhxRmJWSzdldjh6eFFGOXJpRndpcjFUSXJxS0paRXJRMTEzQ2czdTRXT3hM?=
 =?utf-8?B?a2w2VnJ6VkZhbXlXTE5KL0ZIa092NUtOOG1xRzFMekdZMnNDY2lmZ3lvbXpm?=
 =?utf-8?B?R2VuaXNEaDFKT2NlNk9BMWJQNjA4UUl6VFNWRUdjVVVxWmRNU21xOXdCK1Jn?=
 =?utf-8?B?Q2RKcnRCbE5WVExiTVFjTkJFQ0RvWUJBc1ZrMGxYU2ZiMzBBeXZ0SWM3eUhU?=
 =?utf-8?B?QUlwMk1JbU5tcjBwdFpEYlJEM2Nhc29XOENmeTJ6ZFBGMS9tMXlHY3lPT1hw?=
 =?utf-8?B?L1NxdXc1MkNuZ2ltekpQRjRoRWNEdkRHSFdudzdmTmFNZGlCdXhwL0VaZGZT?=
 =?utf-8?B?WEhHeElmbm1tcm1KOTVTUXA1Q3BqSlRtOTV2aXE3TTA3dHpGUDhqdkxGQkJD?=
 =?utf-8?B?eEI0WVVYZlRoSE1PMmEyT2hiZGJpOWJxK1VZNGFwaTRrUUsvSG5KcjRQZ1h5?=
 =?utf-8?B?Z1hGcDNRRDAxTzJCMU93aVlabHY5RnA4NUlhNy9yaDNwWjFuYjhHYWpaWThC?=
 =?utf-8?B?MHIrUThuUWdTTWsvNnNWUzRiV1F1cllFUUVRSG1MUGhYQmVCNjI5WmlLM2x5?=
 =?utf-8?B?N21ubXV3YzFVdElEMmZQRzZMeHU3eG43YlhqMWNvUGJrN0ZtN1V6Z3I1YXFz?=
 =?utf-8?B?aU5hb0diQm0wMVdBUFRoK29DOHd6ZFIzUjJmdERrVThaaWtLcDBUcUpTL0tx?=
 =?utf-8?B?MHBUUTZOYnQ4Mm52L1dqUXlvejVNT0RqdHJBTjRxaEJuSXp1VzIraU5XTUpG?=
 =?utf-8?B?TlBVOFlOL01hTzloZER5bk81NXgzWU5WTi9zU1MyVVlrY1ZmR2J0Uyt4QnFQ?=
 =?utf-8?B?amdGUDk3Nzd2WnZGTGZadm1DejhBZmZHZFVySmZyQ1Rsd05TelpTSUpJaC82?=
 =?utf-8?B?clhpdmQ4ZWIyOGs5OExJc0U2VVcvbFlOTm9sdWVobmZZM29jaFVrVllHaHpI?=
 =?utf-8?B?Z0JXMERHbGEvY3lWcnhPRTFkWVJiTHNqVEI0bC9yL0syOXBNZW9ocFA4L0ps?=
 =?utf-8?B?aU5kc3lCRWJublV1VXg3RVFLRUVROHFCNTZOK2tTNE5lZ0NyNE1OT1M2Qlho?=
 =?utf-8?B?dDJTeEplSUZ5UloyZEtWNCtRZDdJRlE5ekVQbjZBMjJUbm1yS2pkZlNwbFBn?=
 =?utf-8?B?aTRXMXk1S0FScVBxTmE4c0tGby9GaFNmNGdsaFgzZ0VrSnRTcHdRS1ZjZGVN?=
 =?utf-8?B?SEhyQzhNb3dlTVJtb1l0b0hlak9zYm5iZnErWklKNGxwR3A0cTlrVEZQTTRi?=
 =?utf-8?B?TnlyYTFCd0RaOS9ydjN5cW9yUEk0d1IwbFJzdVgvWDZtcGpCanZ5aWt0Mm5k?=
 =?utf-8?B?NFFyTllEWlRVQmVaQlZmcHZPYUR1eW01NVpKdEdzQWRsUGllWDNJcWhaNkVt?=
 =?utf-8?B?QlBCRVlKV2hkak16UVY3NjgvcVdiU3NzUkpKM2M1OXQ3dnJJbVhrc09CZ0JJ?=
 =?utf-8?B?M1E3N3B4VlNSWHFuN0wyem9rSkU4TmFEbWwrbVh3RzNpN0lORWZUSlo4S0c1?=
 =?utf-8?B?MUdNcW5ZZllwOTRaeWNrekpVeTMxQXp4Z3NhS0JYa2ZDQTlwT0pNYWFVU3lU?=
 =?utf-8?Q?+tiBhsyL6NFal3LY=3D?=
X-Exchange-RoutingPolicyChecked: jhDHGcAk4CMD9UlxzcqCmfNn/diwXgDnWSXwOJcdxXRVtR+sJww0xNrf7s4PWcnEV1MpLaolkAH0dAPKs2vxX0W4gbKGBYTj/T1/cT7gZYtaXh53Y7aDw852eUIGXTJ9sVuDPjN6DLf9tRaaR5SJz6yrbBQHETvbwXFn4o516RbG6oMKJDsU9YS5DKy8di4KKSeLG3SzafhIcQpKJdT7+0Y9mOZBiAaBTXldomWX15mxe508CisraesI+u98TdLqIJNS0iR5/KSfW0LkZHHxO6Ff6xdFqLQ4msnuoRTFer2XUD/xthZTOgQZe4xjtDOleSyBcLZjNHL80m6TrDXkHg==
X-MS-Exchange-CrossTenant-Network-Message-Id: a85e541a-cd7d-40aa-deeb-08df54b01cb0
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 22:19:08.4249 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5nvQAdoZ5S/o220cSWQKF84vMRgW5w3cGYvNZynX3kBeAnPE76kMRACilu1OXeosRvIjImY1c8Zx5vZVuY8nEDft2D2BT5XLJieFj4RgvQE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL1PR11MB5240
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1



On 12/4/2026 6:47 AM, Satyanarayana K V P wrote:
> VF debug logging is supported starting with GuC 70.84.0 (compatibility
> version 1.47.0). Gate the feature on the GuC firmware version and keep it
> disabled on older or unsupported versions.
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_guc.c            |  3 +++
>   drivers/gpu/drm/xe/xe_sriov_vf.c       | 31 ++++++++++++++++++++++++++
>   drivers/gpu/drm/xe/xe_sriov_vf.h       |  2 ++
>   drivers/gpu/drm/xe/xe_sriov_vf_types.h |  9 ++++++++
>   4 files changed, 45 insertions(+)
>
> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
> index fe3381602a82..b0d8cc35de62 100644
> --- a/drivers/gpu/drm/xe/xe_guc.c
> +++ b/drivers/gpu/drm/xe/xe_guc.c
> @@ -47,6 +47,7 @@
>   #include "xe_sleep.h"
>   #include "xe_sriov.h"
>   #include "xe_sriov_pf_migration.h"
> +#include "xe_sriov_vf.h"
>   #include "xe_tile.h"
>   #include "xe_uc.h"
>   #include "xe_uc_fw.h"
> @@ -830,6 +831,8 @@ int xe_guc_init(struct xe_guc *guc)
>   		if (ret)
>   			goto out;
>   
> +		xe_sriov_vf_debug_log_init_early(xe);
> +
>   		ret = xe_guc_ct_init(&guc->ct);
>   		if (ret)
>   			goto out;
> diff --git a/drivers/gpu/drm/xe/xe_sriov_vf.c b/drivers/gpu/drm/xe/xe_sriov_vf.c
> index 29894bd081c0..f2e519327f76 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_vf.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_vf.c
> @@ -216,6 +216,37 @@ static void vf_migration_init_early(struct xe_device *xe)
>   
>   }
>   
> +/**
> + * xe_sriov_vf_debug_log_supported - Report whether SR-IOV VF debug logging
> + * is supported or not.
> + * @xe: the &xe_device to check
> + *
> + * Returns: true if VF debug logging is supported, false otherwise.
> + */
> +bool xe_sriov_vf_debug_log_supported(struct xe_device *xe)
> +{
> +	xe_assert(xe, IS_SRIOV_VF(xe));
> +	return !xe->sriov.vf.debug.disabled;
> +}
> +
> +/**
> + * xe_sriov_vf_debug_log_init_early - Detects VF debug logging support
> + * @xe: the &xe_device instance.
> + */
> +void xe_sriov_vf_debug_log_init_early(struct xe_device *xe)
> +{
> +	struct xe_gt *gt = xe_root_mmio_gt(xe);

It is technically possible for primary and media GT to run different GuC 
version, so this should be a per-gt check.

> +	struct xe_uc_fw_version guc_version;
> +
> +	xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
> +	if (MAKE_GUC_VER_STRUCT(guc_version) < MAKE_GUC_VER(1, 47, 0)) {
> +		xe_sriov_notice(xe, "requires GuC ABI >= 1.47.0, but only %u.%u.%u found",
> +				guc_version.major, guc_version.minor, guc_version.patch);

I don't think this should be a notice-level message. VF has no control 
over which GuC version is being executed, so using a relatively high 
verbosity to signal that the GuC is too old is not going to help.

> +		xe->sriov.vf.debug.disabled = true;

xe_sriov_vf_debug_log_supported() seems to only be used in a couple of 
places, so do we really need to stash this? We usually only stash info 
that the GuC returns from a query so that we can avoid the H2G, which 
isn't the case here. Can't we just have:

bool xe_sriov_vf_debug_log_supported(struct xe_gt *gt)
{
         struct xe_uc_fw_version guc_version;

         xe_gt_sriov_vf_guc_versions(gt, NULL, &guc_version);
         return MAKE_GUC_VER_STRUCT(guc_version) >= MAKE_GUC_VER(...));
}

Daniele

> +		return;
> +	}
> +}
> +
>   /**
>    * xe_sriov_vf_init_early - Initialize SR-IOV VF specific data.
>    * @xe: the &xe_device to initialize
> diff --git a/drivers/gpu/drm/xe/xe_sriov_vf.h b/drivers/gpu/drm/xe/xe_sriov_vf.h
> index e967d4166a43..284929d942ad 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_vf.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_vf.h
> @@ -12,9 +12,11 @@ struct dentry;
>   struct xe_device;
>   
>   void xe_sriov_vf_init_early(struct xe_device *xe);
> +void xe_sriov_vf_debug_log_init_early(struct xe_device *xe);
>   int xe_sriov_vf_init_late(struct xe_device *xe);
>   bool xe_sriov_vf_migration_supported(struct xe_device *xe);
>   void xe_sriov_vf_migration_disable(struct xe_device *xe, const char *fmt, ...);
>   void xe_sriov_vf_debugfs_register(struct xe_device *xe, struct dentry *root);
> +bool xe_sriov_vf_debug_log_supported(struct xe_device *xe);
>   
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_sriov_vf_types.h b/drivers/gpu/drm/xe/xe_sriov_vf_types.h
> index d5f72d667817..da802abd3000 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_vf_types.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_vf_types.h
> @@ -40,6 +40,15 @@ struct xe_device_vf {
>   		bool disabled;
>   	} migration;
>   
> +	/** @debug: VF debug log capture support */
> +	struct {
> +		/**
> +		 * @debug.disabled : flag indicating if debug logging support
> +		 * was turned off due to missing prerequisites
> +		 */
> +		bool disabled;
> +	} debug;
> +
>   	/** @ccs: VF CCS state data */
>   	struct xe_sriov_vf_ccs ccs;
>   };

