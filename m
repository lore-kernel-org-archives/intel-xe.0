Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E79E1606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 15:26:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Y631BE+D
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B3D7910FB84;
	Tue,  8 Dec 2026 15:26:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CF10A10FB84
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 15:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796743561; x=1828279561;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=VNjDeX3ZI/3MXlte/yc+N0Wm/swmmhNMYZaKw9n6UbI=;
 b=Y631BE+DLK1xMYGcPijDx7q9iitqDL7Cqhm2IUZQ9eXEpxF2aom1rI0y
 ARwAbMSYpqafmPX+XO5jlY7QrfZ51M7xzGksa0RPTQQWQnTqk1+DN8vmk
 WZagw4VIxcwDKSfeFZXuyq8c8rWxYDTvl1wkeugY4aC7i7kxz5+JF/6su
 QtQEggXKkKq7Fo+J6JPfPr29Q3rtiRrz5Ii3s8Mujzm/qY86hgJRT/6hB
 zv5OcAiNTt3G3c4Uz2+fSStFOrsA4MHh0W3iQaGp2XPC11MfVgVEkfYLl
 /E1GC+UlhWiTMBe7NGtVIYDVblnZWEKy1WGFbVfDXMarMpoaDOKOF1Vhq w==;
X-CSE-ConnectionGUID: UoAAJakhR7SeDLi7HJB0RA==
X-CSE-MsgGUID: FOvdehM8Q2CUfmiuLPpWuA==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5735206"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5735206"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
 by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 07:26:01 -0800
X-CSE-ConnectionGUID: Oit8xmRnTxiSiBCUELIRuA==
X-CSE-MsgGUID: U0bPR73rSE6dUUBNkNlSwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="16615282"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa012.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 07:26:01 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 07:26:00 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 07:26:00 -0800
Received: from PH7PR06CU001.outbound.protection.outlook.com (52.101.201.22) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 07:25:59 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gAddy/WmksoBIKpOuA8q6XvZkrJgljgUWdD/ZEpClVqsWbqE8FolcNYJOm5x7iNVfCz/H9rXwSzwY5npE8KHMQWO1ogRbi1/Zoj0S6UFSqxrXsFA7/7W7WhRWDn3MYNeTGGQAGdFnmKKsoR6JDKy+N4eCLyWVz+Wgmg3xu5TsBMuffYdemGIJ/SKoyYsqLZxU1J3nKx57yUSfndeW+KXEpQA3Sy2crGz3l5j9xJnSK/epNYk1nnE+lQkKlxFjZV4BPLOh/mF3zkzFOmIgE0K0uPylsF3YqbNDNeqs412T0XntzNRFd50c75UnmPNSsojF1JBNu8mlgzww3WOwW7HWA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=VNjDeX3ZI/3MXlte/yc+N0Wm/swmmhNMYZaKw9n6UbI=;
 b=UnA+sJEpsCGyWPsqdaFTJPLlBdAoeqgLv0ETb04fXKa3ptPJ7MgX4v6G2C86VFVUUCQmBuQ/4NhvqwYDMws6xHmBVjwGXHlZ01lOYwACRoYKFOlAkTWjAbz2/uFMXqiQQr1tup4vBEucbSUcDbAl4qW8/6N0JxHUvF1lAgVEC9w48v9tdAaJZfCPK5rbpiHgVFa42Wzi733w38dtTlYXvaNb04Ltbm/vUKlAyVZZOZUiZC8gaUNfPMiNdcs8+ZR9cNwyFPG/Xj+OwE+MRDZibRlP8JZ7K5XVvcwYSc8hvLqiP5pSI5Y6OnTAnawmZXn/sgq0l1EDokK829uQ0Dclmg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by IA3PR11MB9228.namprd11.prod.outlook.com (2603:10b6:208:57a::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 15:25:53 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 15:25:53 +0000
Message-ID: <ab4fd643-7a2c-48c2-8d5a-0c57e4b28b94@intel.com>
Date: Tue, 8 Dec 2026 20:55:44 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5] drm/xe/ras: Wedge device if page offline list is full
 during offlining
To: "Tauro, Riana" <riana.tauro@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261208082208.2312206-2-soham.purkait@intel.com>
 <430c194c-a509-4470-8b36-22b701ef47f6@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <430c194c-a509-4470-8b36-22b701ef47f6@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0282.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:221::15) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|IA3PR11MB9228:EE_
X-MS-Office365-Filtering-Correlation-Id: 0e57ff8e-569f-4e5a-adf3-08df553f8c3b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|22082099003|18002099003|261102123227099003|261028144727099003|261022105027099003|10067099003|56012099006|261026140227099003|261026121527099003|261021121427099003|261022075727099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: o0OP5NTec3fBhpw6rb/xOf52z5ydFEHDScWVvfPnRS7R9DguMKBZiLasCEKYfEvilTVqTsHhuPcwGNcyM7xli36qd7tjuyW2yEvmX/Exy/D/Nk0gOjnasyGdJabDeXrcY6Ve3HV+GdK6hrNibjcmHFPwvioAhPqRUuZqoHuhlqtJCY3MtDCojsQz2eBEDukBAIkkBZg2dFWu+l+bRLV4pvufh6h69hlrJpaT9Sz0ksZ19WcJoFBz5bXKjegwtzVk/JCAY1noaRROY+RFexqDr80TF/WKORAjD3D6EIWJFGoIt4LrzCy4KlFLsdgleY3MC5CCZUYTudvFh7n4QROH1uhNplDyCn/BVjdFDDcKgcYGogvrpQkifiEe0v6lMF7fa8g/H5VEROMRTwv5r1jAgoQW5NXxufWCKaIbSWnRX1UKQKBjdVyehJ8rGxltRf8NOlbXS9wg3ZNRMtU6aJf8CSwvePZR/fIF9Svzj+0Wzvz9rGuhAwNumwetCox0Q8YIRWtvIOdRo0KMdmdzLrnnjFvUs9AQhz5DcRhW9+NMZ8+/DziJEBL8S3rm4FpVA/J4+F50JvKFTG0Da1jlo3K+nK3LGwbwEW1XHb2AIZfMtntUPJ0NKqdkxLnww8iU2lugV3RL1frdYVFVS3pJLGkO4Dg64v/9rw7HBf1MNXwnUYw=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(261102123227099003)(261028144727099003)(261022105027099003)(10067099003)(56012099006)(261026140227099003)(261026121527099003)(261021121427099003)(261022075727099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YkRKRnFPNmtsU2NFZERCeFp3SVRISFl3Z3pPZ1oyWjJrRGhON3pJckxXUHpr?=
 =?utf-8?B?WU1OVFF0MUxPZThVRW41ZEJyUkEvS2JzdWM3N2RXVU5vWW9PaUtBNFJxK0Vl?=
 =?utf-8?B?VU9KWU00bGpSM2NWc0dtNUM3ampzbGpxK3Zobmc2VTNRSlU1bU1kWmNFais4?=
 =?utf-8?B?Z0pITFpucDMvWldwY3RUYU1OaUFyUWdINFRSTk9leG96Y2JIT294VXEyak9h?=
 =?utf-8?B?ckhpV05Ccks1TWNvWm5HODBndmRUcDk1a3hRRTJDdGJNUnJlTG5pM2EyRTV5?=
 =?utf-8?B?WUR4YzNlNFNoSENKYjEzUWk5VmdjL0lwbEpWN1VnV3EzaSt3d1hHQnJPQWpO?=
 =?utf-8?B?MUljUWR6YUx4VW84dVFrNFdCaUlHQ1R6aGI5MW5kN1NkdU9ONGdMT2hFVW56?=
 =?utf-8?B?VTRkeEJKSjFQZ0tzRUJiQlhHWjlPejV6YUxDNW9hVnlMSEEvZmpad3YwTVBk?=
 =?utf-8?B?Y1FVV3dqVy9WN2ZxUXY3MGdzdXdjV3RUb3JvTGpRUTZaWlRQZVNzVXVHTDRt?=
 =?utf-8?B?UVlQL3c0eDF2Q2pCQVJ6VlQ5MGdRbUVlQTFCWEk2T1d3bGtJSENkT3c3RFdm?=
 =?utf-8?B?V1crSHZoQWhxS3BQMExvQUxmNkJGanlHUXJpa0NwZE1JL0oveGp0T3QyY2F6?=
 =?utf-8?B?LzZETC9NcnphT0NlY094a2huTHY0cExkMTJNUEJidEhwSk5CVUhOZEJDTDQ2?=
 =?utf-8?B?WGJkdmR0RzE3eVNjWmFqV2FFQ25laWR4ZkJva3BCWER3SDZ3Z25LcU9mMWow?=
 =?utf-8?B?dGU4M2dOMTVDeTR0V3ZzZW9ldXhPdmJwaWNDL2FNTkhVNmxiQngrRHZhcWtu?=
 =?utf-8?B?d3M0eXpwVjF0Y1c0emQ0WG8vV1RER2RTaXFNMnA2c0pRWE8vNTRLeXVZL1Vz?=
 =?utf-8?B?djRSOXlOWEVIU2VUT01DVnR0dDRVQUR1K1ZXR09FWUx1cTJFUzViQS9oYlFH?=
 =?utf-8?B?WWtkeTFSb0xPRnNTMTJEUFpBWkQ5Nkw3QjFTQXN5WTNWSXVOYVIxNlRoUGE1?=
 =?utf-8?B?ZXYydTFxeC9vOFRhK09zcFNQUVF2RlYrRDlBUk5DUGZyKzQzRnRWYjQ5TGs2?=
 =?utf-8?B?MEQyS0QxdEw1MXJUMW9hZVJSU0xFaDEydlBjL1cwMzlyNG1ZQ2I4dGxJbk43?=
 =?utf-8?B?VlBuU0xmQ2xLVGV5UUxnL1JzRGJ0RXRObTcrMExmNENtNXdjU0xVQ1duMnlZ?=
 =?utf-8?B?QVZOZjQxUFp1eGY2a1lENVQ4RGVDWUlBamNCTk1mbXFiREVVVDc1dS9EK1pz?=
 =?utf-8?B?RzJ0dS9QUFdURitSMHBKMk42R09zUGF4aE1IYWxtZmlYYjUwcGhSK0lTeUx5?=
 =?utf-8?B?MS9MSWVMUDI1MzVWN1UvUktmV1hzT0VOTnlTaTN6aHUra0VQeEFpMmMyaVhT?=
 =?utf-8?B?d2Z0OHpxT2JSY3JtYWZ0N25yOVZHeFV0VVF0UGZCZFV4TTdXQ2JxWXFOb2kw?=
 =?utf-8?B?cU5xU1RCQlNzeGxhOU9Uc3h4bjhGbWY2bndwNEhoRlZmQ2ROdDVlNDZBamRm?=
 =?utf-8?B?QlphbTI5dTVzZS9HTXVucFdPUHZlemYyWk5GV1NHeVJCcFhYZG85UGNONWMx?=
 =?utf-8?B?SjlRMkYyN1VEZndpOVRQeVpLelVwc0l3SE4wMlBsOElSWkwzamhNNGRFZkRN?=
 =?utf-8?B?MUlRKzZGTTAxYlFSMHV5VjBWTWsvb2lBOStGYWRDcVhkbDZGdm9rZ280ZVkr?=
 =?utf-8?B?YUhXcC9zTDlCY082OHI3M1Jyam9senpwQW5rTFBlS1I4dUpDUE5EMmJTdHdL?=
 =?utf-8?B?OEVScUJCc2I2ZHpwdlJHTUFoQzR6ejRsUUFnOEVYaE9JRTF6U3VzNGFPRlQw?=
 =?utf-8?B?R1lKOC9TNEZvSHA0TTIrV3FDQUFXcXFid3dqRVpEYXFyVXZVTnAvbGxNSHYz?=
 =?utf-8?B?OTE0OGdPKzFFV3o2My93T2pUWWdJc01Db2RIVFdwTldGdHhPaFR5RVFVUm5u?=
 =?utf-8?B?REFuSWxaSXoydU5KaUxyYUEwKzhwa1MvS0NrSFg1NTZxZUJTZTU5S0JZWlpl?=
 =?utf-8?B?QUZmUFM5Q3RZczlNRG44UThmWjVSbGRyckltWDJLSkdpZjlqRTk4YlMvdHhB?=
 =?utf-8?B?MVpjNGhrZXkwWTlGMTZaRHpjYVJibWFNcFVHSWZacW9WKzA3a1dRclE5c1NB?=
 =?utf-8?B?ZlhoMWlvbkwwV3BIZ2hiTEl3SkN6VGxQdmJ6cXNLY1lhOFVZZTNSMXhFUGQ0?=
 =?utf-8?B?ZnVSUnV4QW9QM282WndtV2d5enhzbHJRUDgzTzROKzN0aGlML2wzak9pRzFJ?=
 =?utf-8?B?QitnbjliZDNlSFhHQSs2aGlVa1F0Zk1ib2picmQ3enFXdDVCSFZOS1ZTVUFI?=
 =?utf-8?B?ZTJjbVBUb1JreVYyQTRFblRFWnNiWm5tU2kzd1pqTXhxd3NCczhVdGhMbzhQ?=
 =?utf-8?Q?NprNLmOXpsLPZAZs=3D?=
X-Exchange-RoutingPolicyChecked: G/ngYxYy6lEVJFfO1JRnl/N4slK+htxS2XbN8tYko1cesRycPkK55Lxtix+uXOPNP8PFVpOoKYlvg1X0k6kB+r2XgtCGiFoHKUvuTVwJseO7NyLKBJo4Y1vcDiiyDIhpPn6Z8XvQ65Es23lTByFtPmx3FhsWkzk/gSnI+7od/f298I0+7EFuwOauxjLACb05OkUwHygsSxexFSrdb+2cIctKRElRkmAGHVr9X9JzT6hwkwTUNiwy2RsTicxET6333GM7LG1oLEgHu3kxiH3CuwP8qV/ocQxrqZ6gIkOL5nV8rfNOJw39NNG3IOND0tkU8r8PvCqC33ltkLJ2ZGATzQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 0e57ff8e-569f-4e5a-adf3-08df553f8c3b
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 15:25:53.5717 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cJvKwSESfpd/CFMdkB1aDu0ie3fdhaLCwNQpVJE4b5kxPyjqLbugQ5dt+6QxS/GysUCQ/dvNYFr1+H486Qfy8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9228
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Riana,
On 08-12-2026 14:25, Tauro, Riana wrote:
>
> On 08-12-2026 13:52, Soham Purkait wrote:
>> When a page offline request is sent to the firmware, it response with
>> INSUFFICIENT_RESOURCES if its offline list in flash is full and 
>> cannot hold
>> any more pages.
>>
>> Wedge the device with an unknown recovery method incase of
>> INSUFFICIENT_RESOURCES in runtime, as manual intervention is
>> required and report page offline list is full if total pages
>> is equal to max pages at probe.
>>
>> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
>> ---
>> v1:
>>   - Add consistent dmesg. (Riana)
>> v2:
>>   - Only report if page offline list
>>     is full at probe. (Rodrigo)
>>   - Use INSUFFICIENT_RESOURCES(0x05) as responce.
>> v3:
>>   - Handle Wedge in handle_device_memory_errors. (Rodrigo)
>> v4:
>>   - Add CPER logs. (Riana)
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 11 +++++++++++
>>   1 file changed, 11 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index dfe6ff34126c..04b54f88c8a7 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -469,6 +469,9 @@ static void process_offline_pages(struct 
>> xe_device *xe, u32 cmd, void *req, size
>>               return;
>>           }
>
> There is no return code handling for status code in 
> send_page_offline_cmd .
> That would also return -ENOSPC.
>
> That is the reason i asked in v3 to check total pages before 
> processing and breaking out.
Since we are relying on the wedge during only page offline, Should it be 
good to  handle this return code and breakout instead of checking 
the  total pages ?

Soham
>
> Riana
>
>
>>       } while (common->additional_data);
>> +
>> +    if (list_req && state->max_pages && total_pages >= 
>> state->max_pages)
>> +        xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is 
>> full\n");
>>   }
>>     /*
>> @@ -692,6 +695,14 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>                   DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>>                   "Double-bit ECC error detected at sw address 
>> 0x%llx\n",
>>                   info->sw_address);
>> +        /*
>> +         * Wedge the device with UNKNOWN method in case of page 
>> offline list full.
>> +         */
>> +        if (ret == -ENOSPC) {
>> +            xe_log_err(xe, DEVICE_MEMORY, ret, "page offline list is 
>> full\n");
>> +            xe_wedge_declare(xe, 0);
>> +            return XE_RAS_RECOVERY_ACTION_DISCONNECT;
>> +        }
>>           /*
>>            * Wedge the device with a bus reset for errors that 
>> require SBR to recover.
>>            * TODO: Trigger SBR using pci_reset_bus
