Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A7BEB606A336
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 17:46:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FVcfL3MG
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 5B4C9112D63;
	Thu, 10 Dec 2026 17:46:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 02F71112D5E
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 17:46:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796924779; x=1828460779;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=GH4z17Cl9W0T5I1onrfgKzquWKhDzdFoFdQwYMXI8AQ=;
 b=FVcfL3MGEKqk5lhvGfpHu6rG00wHG+yA0Xj076SsmWri76mpz+W9QsTq
 MAVYaEfOmDA7tuopOa6byX4p2dr+bspUXJLdj8mtYfoNvh2Z/gDR8lUye
 o6EYNptDdMoa5sZP6zoXf6sez6F+EPI3qAaeVgAZzFaqIsgvceSLwVOtD
 XGe13Ixa22wMdv1Yu/DrEHHQQSZg0owc6hBUyMettHF5jPAX4n6iGHHbw
 OjPbPqGLkKYvoFVtAZVy0akd5TzcmJBQ5V5cUiL/UGF6/8CIiWkul6hrl
 0yXzud6F5vzWWEDJPlo6uXU2hljqZdShkuuqshI4Y+ZnfFFe/7G3E4HUs g==;
X-CSE-ConnectionGUID: iXZxRpZqRBKQEoZ7CxW/cw==
X-CSE-MsgGUID: yVym37b5TVWyTTnSo6ec6g==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5852650"
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="5852650"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:46:19 -0800
X-CSE-ConnectionGUID: vWySEdojSqett75LBh+Hrg==
X-CSE-MsgGUID: 1Urn5hJOTPWfgubHoFI2sg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,90,1794902400"; 
   d="scan'208";a="17599928"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 09:46:18 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:46:17 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 10 Dec 2026 09:46:17 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.67) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 10 Dec 2026 09:46:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HWa77ed07r9jjAmhWec8IzLUt7ThT6NbKKSZgrSdNzR8iWVM67rLzV7N5xVItfi35KdKn4EYQQBBC+qcO0bsvFTttpUSqaGWTqX72hG25TSAd0h5CPcvQojcsDpJQWhxMq4/jvCL2my7wJ5OpncYlLkgRvbP/S7D0rMPpJ8IzfJHjIhZjLUf9RhrA1h4584wHkMCrawOK55Teinc92bHjdVppxqCmh2Xh2ydNuSbUhyh8i6SuoQ5RGn+X0rD0irrwruABgcQLvCsL0/Hv8ClagH0Vl54dU2GauU8T5yRaeT4PS59azMHLcHoSAlJDDg7ef7JKBfO6s2IQ8sE8PNndw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=GH4z17Cl9W0T5I1onrfgKzquWKhDzdFoFdQwYMXI8AQ=;
 b=QmNWQjOI2ZHftBx9DQSXm6UIQUKOzWsG/Di/THcalr8pTsjVD0uvSF+3K52N2IMRGP4NbXjv8dY8jYaFAbXTXA+Hj1sSrLNr8WJx8YwD0GZP8WjGQMDUP8kCl2SivolEMae+5GlqbtDZji8TmC+nGCrfvocsIlm8HktMHdInKEzxbQrJBF3YiSOpA3jY4AIw3BUNkGmxJu9AQoHESv1ulbVr+A6/Afs6cVLaf7jYq4VN3IaEy/YfCAaO+ybh3xgTcvFWgk5i/4G/5gsAiAtX0D2gDFUZvxu1F28o2nQsihZ/fi0d+Wp4Zsft/kEnpWQG7Ga5ONzhSSlxyjn82qnS0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by IA1PR11MB7753.namprd11.prod.outlook.com
 (2603:10b6:208:421::19) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Thu, 10 Dec
 2026 17:46:05 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%4]) with mapi id 15.21.0709.009; Thu, 10 Dec 2026
 17:46:01 +0000
Message-ID: <d06c01d7-716b-4c59-9f83-1b055768a560@intel.com>
Date: Thu, 10 Dec 2026 23:15:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 12/14] drm/xe/hwmon: Do not read the BMG energy where
 the PMT telemetry has none
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: "Michael J . Ruhl" <michael.j.ruhl@intel.com>
References: <20261209224247.164784-16-rodrigo.vivi@intel.com>
 <20261209224247.164784-28-rodrigo.vivi@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <20261209224247.164784-28-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0253.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::17) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|IA1PR11MB7753:EE_
X-MS-Office365-Filtering-Correlation-Id: 9ce05774-eb29-4c78-01b3-08df56e5743f
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|5023799004|11063799006|4143699003|22082099003|18002099003|10067099003|56012099006|261022105027099003|261102123227099003|261021121427099003|261009223027099003|261026121527099003|261021123027099003|261026140227099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: JjnoeuigR4rQrc3XwfJcnAbNaA7YspC8v5mzWwE9KSE6E7djUqgXhl296VIIlb/OnMecZEGegtrT5Ysk4XKkuilDSJ26RH0DMHoG1dqUbzQAaAvvPJe0Q9mXeQQihUkCL9KlHt+477/0qWrcTNSSfJCe+ixMhH/Q/0w+RCvtkAvmpXar2DeLez0nRUP3V05yEfdzBaadCTILK1OHhNHRg627nG7+PyhF4FF+d8BvQS+5ypO5LvdbYaAlFeQYJ8p9fe7mibFWRgfUkeaT500+AC4vM2Ad5qSrE21cYDOeGBXRb0e4VoG1PJNuWMygIZj72nznpS6e1D12wUyzvfheOdeTJuQMQ1p3cA6lTWYjZiPnTnsYUVl6M41X//Hibo6EoMverYtMmSUG/GaI4CpHe6z9Kp5APoyn/pgJvEvRiGSewo91Hrz1selihiLdi9wZBjUbXtFxWnjcr/3PuFzgUzM2G2GPNpI5vAY/ccYi21C/E2g2tsV/N7ZVJ34w/0OXQGWftckvYJRwWCDJqd9xnjLGimEoZaj5u0Rit97ckdkTItmTBxdjiQA4xdJxs+EBHizexmwZOKmk1Wg3feleCL+i2ODfvUqKzz+vnS+rPK5PlbXZGOGI6ySdPjFXgPHXMiBxc3+Cmw3zTwCpnGzxIVD/H2GLtoaVpuE4ixJSM5o=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(5023799004)(11063799006)(4143699003)(22082099003)(18002099003)(10067099003)(56012099006)(261022105027099003)(261102123227099003)(261021121427099003)(261009223027099003)(261026121527099003)(261021123027099003)(261026140227099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Znk0S2lQT1NaNXRDZzNMZUgvV1V5clhIaGdqeG1jL0NqN3B2WGNwd3ljanAz?=
 =?utf-8?B?WnJ6M3MvV2lobGVOOHVmU29JRGlHZFFNNlZ6elVJRFJNNlhSU3d2dmZuOXNR?=
 =?utf-8?B?OGZXYUFTbGdCQzEraHRCb2hIbzUwOUxXendJaWRPczZqZHVySEZlcHIrV0li?=
 =?utf-8?B?LzgzeHp2UThXMWc4K09NZTcrVmM1S3RFRjltdFA5T0djdFNYUFEyVjJ5VSty?=
 =?utf-8?B?QWtKWFlnNXFLdzdXc0h3Z1BoT0Q2SVN0Uk9BbGdPR3lzTnVFWUlucU5YcG8x?=
 =?utf-8?B?NjRPUm0yRmNzbVdEbXZsSGhDU0ZsQXhhSzFieGI2azlvbU1FRitVck1KSnNw?=
 =?utf-8?B?T0xZK1dGcW1WODdveGk3NXZ3UUhaVXlTbUNVMmhoSW15UTdkWktEUUROWnlQ?=
 =?utf-8?B?aERkSzRBdmV0T3ZWZE9zallzaXBIUWlJT1l6aWdVV2lMQ0FTazdhQ1F1L2l6?=
 =?utf-8?B?UEQxV3poSlBUTjhtZUh6aURpUjBvYmVtZzZQeWZoNmtkbDRRaGlNWEVDZWFw?=
 =?utf-8?B?RDh6bERaQkFHaVR3TCtsMWEyVWpjYVl2OWc1RmZUaSt5cE1wYklWK0IvN1JH?=
 =?utf-8?B?Vk5wd0NFbm5xd3NjZklxaDVaMXZYSmwvSmZaL2V5TnZNRlh3ZEdsaGRvazFh?=
 =?utf-8?B?RENDWDBOOW5TSnFrdWlRU01uTmg0d3QrNmRPeDNYWHVUNWdpWXNSd0IreXJv?=
 =?utf-8?B?ZjRZbjYvNmQ3aTIvdkVsY2Z6N1ZncDlCRUFueFArSzhCaFkrWjBETEVmaWJC?=
 =?utf-8?B?czRKSXlkTVJPa2dtRFJ6VjdsMnlxdlNJWTlrL2d2WUliNW0wZU1KS2dDU0pr?=
 =?utf-8?B?NXV4SXZpa04vUkhaSFFwWFFXaVRLWkhkVWxVQnU3Z3NDN0R0SDhGZXgxY2xL?=
 =?utf-8?B?KzJiOEhpL1FsRXNrVElMUFRnZnNUWnFUMTFQRDBGYTk1Z3lFeWgwSnp0dVcr?=
 =?utf-8?B?ZnNZRGs1NWwwZnFtZ3padkcyeDdiWEh4WS9zeXphMElscThFc1lRMWJzNzNT?=
 =?utf-8?B?UjA4VTFSZTN6M01FaUtjcjhna0NOazNjc2tlbHp2TVBVUWFZZHVhaUJZTTY2?=
 =?utf-8?B?VVA3U2I1bEV3eXFXZ0NMd1FPbmJHRzE5NXU5WVlnU0RGcjQ2NXhlSmY0elBw?=
 =?utf-8?B?NHNkUnB5WEpHanpDcWpUT1YwQ3FuV2NvcXFCYWF4VnB2T2dnTjl3YllibCtR?=
 =?utf-8?B?aTJQMXMycGo3aWtPV3dEYk55eGpuVjU3a29pTER6d1lwY1d3dWxQbWdONXdz?=
 =?utf-8?B?dmkyZmlCR0c0REVRZFhiVm0zM0NTYzNCNEQ0VStYZllYMUFIUU1DQVd3UVpt?=
 =?utf-8?B?NEJDK2lNbHk4YlhLZmlIcmFkUTJpc1RjdmMxNnhVcTM0UGV3dGRkRVRNQmdM?=
 =?utf-8?B?Y1BJaU12WTdHdUdSNEhsdVYwMDFWb2RrY0lrK3VSN3I1T2Npc3pmS3k3d0pa?=
 =?utf-8?B?WUVCaTFsVHBmandiWEtxcDBYNnd1a051dERqQUc2UjU5Z0lNbFZIRWhaV3pC?=
 =?utf-8?B?aTJvM0dkSEpiZFpOUjJPSHhhdVF0b1FSaHp0QXRNQmNmZ295MGhEbW8zMXN1?=
 =?utf-8?B?bGpGMHIzSVFzMithQWFvYXlPRDZoeml3Zjc3K3g1Z1pQRXk2R3ZJYzVtcXF4?=
 =?utf-8?B?V2djR3hTV2UvS2VHbW42aldIYVVERWZsQlBiTFBYVndPQW5UcUdCMmE2V2Fw?=
 =?utf-8?B?N2taUWVoaE1tcUhUemJYWFVLMndiRzYwS3JLZXI2RlR4dlNydUFFd3dMdmVz?=
 =?utf-8?B?Nnh5OW0wdk5jd1JDb0RHTklJRXRDdVZabnZRejFwQjRPbkZ4OWVoV2N3ektH?=
 =?utf-8?B?YTNtc2JBdjhSVjMvQU1sZXdwU3FvaVN4NXBTYzFjWWNFL0lvaGdadFNoMmJ6?=
 =?utf-8?B?cmdjMjdETWVWQ2FxeGR2cEFWM1ZLakVxK3FxeDhUd3kxMk5OVS9mUStrK0w0?=
 =?utf-8?B?cVd4YU5GOWlsUTdobVh1WDlXMTRTMXZSOGpKdGYrUENiakg3Zm9wZ0x5UlFZ?=
 =?utf-8?B?SHBhbFhGOHFoZ3JIdXgzd2M5RUhSUXhkUDZ6eERLRVRIVlNydytZTDArdnpk?=
 =?utf-8?B?ZllubldxY0swMThxNDcyU0RxNGNhd2Q5ZXhreElFUkJWWk50ZnZ6U2gxcXpl?=
 =?utf-8?B?ZzJneVp5R1JNOHZsUG40NW5VTmhJVm93N0xNT0taanVRQng1VGlrREs1ckZT?=
 =?utf-8?B?Sy8zd3ZaY0UrMlpkd0E0QTRVdVh3RFhzUk5mdURMWXd5aHhZVWh1bkVma3g5?=
 =?utf-8?B?a0lieG90SWZwaHlaeUE4WEJqeVpURzJybTVDeU1RQ2RoNkM3cy84TGt4Skor?=
 =?utf-8?B?dk40TGRGdkRJK1ByWmFnUytqM2xlaGg5T3g1cWpDQmhrNnJ1dUNadz09?=
X-Exchange-RoutingPolicyChecked: T3wAIkV4nZi7wHvLJKVjgNPIg17Z3VgLT6uyh9xGQqhCM1CQsqyH7cD88XTSRWFI0lt8VFDuLzg6y7rH/2WEtlk/A9/pIHT08Z/25I0hoU0j8tqmzAbkbW5OfXwpfD+u2H2FZeqYZFNqA8s+VFi+xejZfvL2Uv8XmX5p4z404nPkmZJunpYUq2i3fGXYgQpZY3BL5wp5BFxR1rlIfHVSAW/CPKSx9g5q3QdrFEqAomg/3GEYfLZSmEV6ozfBbZDUPm8BmO5ZOlVX2HbplV3hZwFqZ2YPxHl+5xBD9af0Na0pGrY4mdp1RFEZCL4osgZ/+0SMpfJduefzbVOVPrD0Tw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9ce05774-eb29-4c78-01b3-08df56e5743f
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 10 Dec 2026 17:46:01.0786 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: d3Kq/q9xmgulkHpGr64SjpkohvbPFkfOm+8nXWZT8LwGp2Qd5gOXej/Qo8mfXrSXfBHaX6rfmYaAxJHs78rdkw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7753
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

On 10-12-2026 04:13, Rodrigo Vivi wrote:
> The first BMG PUNIT telemetry, GUIDs 0x1e2f8200 and 0x1e2f8300, has no
> energy samples: where the energy is read, it has ADM_FREQUENCY and other
> ADM samples. The energy attributes are only hidden there because those
> samples happen to read as 0 at probe, and would show them otherwise.
>
> Leave the energy out of the definition of that telemetry, so the energy
> read returns -ENOENT there, and do not warn about it.
>
> Behavior change: on BMG with the first PUNIT telemetry, the energy
> attributes are never shown, instead of being shown if the ADM samples
> read as other than 0 at probe. Nothing changes on the other BMG GUIDs,
> where the energy is defined.
>
> v2 (Rodrigo+LLM):
>   - Log at debug level when the telemetry has no energy (Karthik).
>
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>   drivers/gpu/drm/xe/xe_hwmon.c | 6 +++++-
>   drivers/gpu/drm/xe/xe_vsec.c  | 3 ---
>   2 files changed, 5 insertions(+), 4 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 620e1c59c55b..062af6ba77bf 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -810,7 +810,11 @@ xe_hwmon_energy_get(struct xe_hwmon *hwmon, int channel, long *energy)
>   					 XE_PMT_ACCUM_PACKAGE_ENERGY :
>   					 XE_PMT_ACCUM_PSYS_ENERGY, &pmt_val);
>   		if (ret) {
> -			drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n", ret);
> +			if (ret == -ENOENT)
> +				drm_dbg(&hwmon->xe->drm, "PMT telemetry of the device has no energy\n");
> +			else
> +				drm_warn(&hwmon->xe->drm, "energy read from pmt failed, ret %d\n",
> +					 ret);
>   			*energy = 0;
>   			return ret;
>   		}
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index 5a0abda55061..613fa03fd617 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -812,9 +812,6 @@ struct xe_pmt_sample_def {
>   
>   /* BMG G21 and G31 PUNIT rev1: BMG/PUNIT/BMG_G{2,3}1/rev1/bmg_punit_aggregator.xml */
>   static const struct xe_pmt_sample_def bmg_punit_rev1[XE_PMT_SAMPLE_COUNT] = {
> -	/* Not in this revision, which has the ADM_* samples there */
> -	[XE_PMT_ACCUM_PACKAGE_ENERGY]		= XE_PMT_SAMPLE(6, 32, 0, 31),
> -	[XE_PMT_ACCUM_PSYS_ENERGY]		= XE_PMT_SAMPLE(6, 32, 32, 63),
>   	[XE_PMT_FAN1_PWM]			= XE_PMT_SAMPLE(11, 16, 0, 15),
>   	[XE_PMT_FAN2_PWM]			= XE_PMT_SAMPLE(11, 16, 16, 31),
>   	[XE_PMT_FAN3_PWM]			= XE_PMT_SAMPLE(11, 16, 32, 47),
I think we'll need fixes tag as mentioned by sashiko.
with that this is: Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
