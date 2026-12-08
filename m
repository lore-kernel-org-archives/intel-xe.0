Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C6EEA606A32F
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BTjVFPbF
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85C4610F8F8;
	Tue,  8 Dec 2026 10:08:03 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B161510F8F8
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:07:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724478; x=1828260478;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=G2L8kRJ5doZnCK8p0hWSLU2Z6paadJ0WRXTd1qcfyBI=;
 b=BTjVFPbFOrFdTIbfyHwv/XI+kwwB8pDq/I8LUGBD34uyuobUWXU3ydgy
 ZCnJ8Y8qhRGNyebhjTlkesCwVT7xPKBK5zGaYmgz7oQUkRrdMTxe0JCw6
 nMJv8xCEsg3N2UY2JB+3Ji1+uPCOUEiyVMVbtBSPVIp/s2wxYGre6Lamf
 1leL7ul16e/Z4JUV5vB+/KjAHZaU5hukpQOSu1uOKHCvHfbmD0Zwrm3Sj
 ca/mmV2aAjLB7c8ckbXhOKJaFyfJEqWkw7DfGx7Z4AIt06Ws3VVvfHRyS
 7Q8JIg7RB0w9KRvgcsQVvGRRUnZLhReEKheiqeKgYD2YXnNq0mQYBniRt Q==;
X-CSE-ConnectionGUID: irYoTZ95S+qUvwQethswIA==
X-CSE-MsgGUID: ADw8BwjiRTWlL9nMTL+lIQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5669023"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5669023"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:57 -0800
X-CSE-ConnectionGUID: aLNe/L2DTFO8ekROXyiGTA==
X-CSE-MsgGUID: FGVnmxqxSqaurUXIkCR7Fg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15235330"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa002.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:57 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:57 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:07:57 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.39) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=gTjwA+yY5uQGEUfaNu0yhxz8xGQc48Dp8rZEwsg7ew/c7mWI1Llmc4EzruHcL5Y50yZJDUI/ME6F/VAhcf+TW/O4mBgCF6sho6ToEsFueQrcP2ajwik5X1iJM2whD3ss2lmfjmQGampswwdQS0otYLAvFFAkevcwJcmF5FsBhqI3Cd5fG2dx2Wa7spyKHSx9g205qwE4THBeP1cOYAZ1P82fo0vMao7BrMeesdzW8hwpwrSaUp5y9SrIjD3UJYeuZ5c8ZqP7h+Pu2fsV+dw5wBWPpxqhC4Djh+JD0R/7d2bBn5evMo/cGQzZuP7nZqdeFCfoqL6Wc+Tj4OfweshkZQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G2L8kRJ5doZnCK8p0hWSLU2Z6paadJ0WRXTd1qcfyBI=;
 b=JZxdzj6NltjT0SmdOAe3gV5lvSMX1aoLam5qgiTvBMjt++xrt9ecZA7eFwonNCfh8RsKmgBgQlJXzQ1mjqr+aWYhkWteKqolv7LBF2m/rKXBZGP3PJtOZR+NS8IKahVsRC+SfRA1K07+aeX9O/APMfdy/ve2pXoJigW3vQxowpCRtN/QIt4HUQrnMwA1nxXZnU19WNClxpTz10e4ELb/f2yUO/cye0lqt1wCRsCKlTlqgrah73yvv5Bm7G+LkrV6HeD9DhUt2QNCcB1GW4Mp5gMMnFAmCWrD4sRxRul4O+TIKpQ3oiIEdtsgFfygcgWgMJNHvkNdQUkWleAlXLf+qg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:07:55 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:55 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 07/12] drm/xe/pf: Define VGPU profile KLVs
Date: Tue,  8 Dec 2026 11:07:10 +0100
Message-Id: <20261208100715.967706-8-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0003.eurprd04.prod.outlook.com
 (2603:10a6:10:3b::8) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 5dc9a23e-9ee9-4f4b-200a-08df551320d9
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: HCMWG7NyrymKx3i/hxH9TzTKMj+RDHh80Bu2nQMm5YmHUPs/DXj28cwSv5nwPgdF1KfstxEx46ZobQjEbkgJsJVz3z/dWYg6m3KbduX2WatuqcFV7yPxCG9Ytg470OdqWYWbsVsVKkS+4PZ4QafQrKAOeF9xAO8iJvVl0zENDtdYxVE71S8tGwWMVRc4dd4ShnB5NBhdowAm532YDz15KgHa34anot9D1dh1RKnLSjaUbMR5CJG3dNTADKafz44+rAQ3fzh3z1IGeyjW+PwMOFFso8ORByR21VprAwHTbiYY9OPgAwZWtTw/O2Dlv851SmeorKE5b+g5qVPxeruBEWH6xZyYGcGBulqgzyGdvvKq5qlS1WJ3skD0YEPSvTLXPU53vRNVANTdi8DDYktFW+Fys1jQknxt/6FXBptM33UsyiyajqThJSJFb6s23ts7eofYb47FnuwRm5zIRK6tjG037uksxr9pdyhSX71mBvHxWaRa4b0nwCDVPXC1Yqzdzdcd6/mbOajM6c4iQNj/dssEG0zWifsJVMre7cWsqSGvBxnrJOD0i1KHB22YOGCwYF3/H0rXdZVy9JzhgEacpx2D4wSiREXZvCX3rSFW2/DrUmm/rSVeg6dpP+bwC/7yq7kDvll2E0MhzjYg4hWIatKjURsk4yvC5qSb9MaOBsc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?aXNvZ2piWi9FcElOUTJhdTV3ZzBaN0ZvcTBoVkw1a1orUDV6RngrYnNOUXow?=
 =?utf-8?B?d1huUUI0eFNoRFVaeVlOMVJTdG13Smo2dmQ3aTFrN0NnVjRJcTdNcWVSc0d3?=
 =?utf-8?B?eCs5UHRFSzhQR0ROYVZtTGVaM096UWJqSVZqVWZLaWwxYnVNU0NETE50QURO?=
 =?utf-8?B?ZjdWNWpZV0VSTWNTZmI0S3dVNU9zdnpCbzJKdXk5NEJHNkpxakpIeVhMQ0s2?=
 =?utf-8?B?UFBqMllORnJBNXRIZDVUTGgycUhCZUNoTWNDZ3NPeXJFdWo1VW5Sd1JRYm9Y?=
 =?utf-8?B?bkVsZ1BDWkQ2eEIyK0cxc3pxOWpiSHI3VGZncCtYbjJoRlMzbnlTK2tibWZk?=
 =?utf-8?B?WCtaZzRmVGhsVHFLUVREWGpzSldIeFpFZzRyOU8rTytpVW1jbG5TZU1oK3pM?=
 =?utf-8?B?YlhOemNURlBuRHQ0bG1acWovTGVBVWpGcEdwUk9MVGlSOEpqY1JHazB1U0NE?=
 =?utf-8?B?bFNVdzBiM0FsdFBzSDRta1lyMUE3S3BzMmRsaFlNKzkzQlB5QWxCUWVzTnlZ?=
 =?utf-8?B?ekRaSDdpVTZiMjNrOWNHMTllcTk3MDQyVmtPVVFmSEVhZjRPQ1J4ZFN0VGQr?=
 =?utf-8?B?eW1vTDlBdlpXUjlkZVVRaEVIRlJWMFRLTHJzbVJvSjdMV2NnWXAxdzgvQ2p4?=
 =?utf-8?B?WXpLbzFNeVh0K05ybHh2cTZ2bFBsSSttOEtsYzlDZm1hMWdGWGVnUWxhQkpQ?=
 =?utf-8?B?QVdQdTZBUVJkS2hSbHlBcjVCQ1dEZWUxaGVPWE1kMStqZVFTQmZGVE0zc3FX?=
 =?utf-8?B?dHE2aWx1ZXE0ZjVDWk1tdGVEL2lLQTExcC9JUmxzREVCNkVLRWdqd0lVVDg1?=
 =?utf-8?B?RTNFYVR4Y2hlYVRua2x1b013aEJNYVVGUm92VUdQQU1QSUlhWEhqNHZXUzBl?=
 =?utf-8?B?Y2JraExNdVhqMHhGdmRrZERUbGs4M1laOEo1MVZ6SHZqNzBRSFVLVTFuSlR6?=
 =?utf-8?B?Z2Rzak9yNjg3d2p1VmdxMFoyZWIvN3JZQVBMalR0WExsUjgrckFnRHZzSTNJ?=
 =?utf-8?B?S0hXUXgyUVZscTM1UUlnaEgzelNUQlNFNjZ1cXp5am8zRW5GYWJwanFpUUtn?=
 =?utf-8?B?NjlIaERKU3B6Q0h2Y2tLcTRlUFNxUzlkRm5tZDIrL09HaFpCVlR5QmE5U1F3?=
 =?utf-8?B?bUUzMjVSbWVJeDdGLzM5SEMxNit3cWpsMDg2S3NkOURtYmNSemNiNWcyY3d4?=
 =?utf-8?B?VGdzdW5Ocjl6aHZVWUd1bzd2VEJDdzB4YzZHa25UQnhCT3pVS3pkemF2Zk1X?=
 =?utf-8?B?R1Bqd3VLS1pmY3ZHdXZtODZrOEtvZGUrR0pWRFloK29qTFc3U0ZabFM5Qnc5?=
 =?utf-8?B?Yno0K0prd0ord0l6N1NNY3JlSUpOd1pyN3JGNWZsc2R1RU1kQmMzaSsxeVdJ?=
 =?utf-8?B?S0ZPVFpJNE9kVm01ZkZZV25PVktYMTVJU2c2RVZEK0xxbERsRjRGZDY1bjJP?=
 =?utf-8?B?a29mOTh3RFo2dFlOUGR3amlwWUNoV0o2SEhmM1Z1bEFZRGlCaWI1RzFBQmQ0?=
 =?utf-8?B?dmVBUUI2dzJHdlMyYUZJU0IzYkw4RUdvN0NzZ2ZDbTJZVWVPNzJmQzhzNDN0?=
 =?utf-8?B?QjFEcEI4aWs5MWZRT0dUenYyNy8zOUxNRG9CU0FDcDA1YnJSdDJIQzMydWpi?=
 =?utf-8?B?ajR5NDNKaXo2Y2hqcGZIbThXbzN2WGw2dkNFMGxlL1p1NnhKMk8yV05UVVdr?=
 =?utf-8?B?bFlldVFUOWxDU3Q3WTBSYnZxeDRPTVRsOTZvTWNLRExqd2UyN0swYVRBUGpV?=
 =?utf-8?B?RlVkOUo1ZlM0TXpJMnh6VkJyWmpOS0tveW1FZkxJKzhRM2RxdE5adG1MUkVk?=
 =?utf-8?B?Z21xcXFKUjhJN2s4NjIxdDdlb2NwQmdKSjlVeEY4OFU3MEtpdVI4K01tUlp5?=
 =?utf-8?B?UTF3UFNWV1NVZTJITnlIUm05alo2c0Via1RiNXhxUTFPRng2d0VpT2ZoK1Zp?=
 =?utf-8?B?OC9pM0pubTVmL3l2M1ROaTRSbXdiYk90bjRsOUwzdGNaV0lLR3VVb3F4bjNk?=
 =?utf-8?B?L3I2dlIyc1dqdHl2ZGpZa2taVmIwOTFOZTFQUkVsRVh4YUpGdlhnUDQxdUZL?=
 =?utf-8?B?SWFnNS9uWThmSmJRR0tWbW1ubzVGSnpTRVpkT05OVFhxejNwaDJETmlrbm1H?=
 =?utf-8?B?NnlTUk43Szl1RUpiSDNXSHhRRm5qY25vSWpraTBXRTc3L1M1bGNPYUNyYmp6?=
 =?utf-8?B?ODZ1eDdKNVVlVHFOUXNVenlCMi8xSEZ0TGRNQmNpMjZHM1BKMFNEd1RRSU1u?=
 =?utf-8?B?NzZKNEY1OXh5ekVqayt6eitJOEVoa21BbHFJdllXUkQwblVoRmVjT2hsWEQx?=
 =?utf-8?B?Ni9BTUxPY0lNRWhnNy90Q0ErV2ZBSTdMZ3o0VE8wUVF2bVE2Y2NVUS8weGg4?=
 =?utf-8?Q?MBrnxuyrjjluRdY4=3D?=
X-Exchange-RoutingPolicyChecked: BpAA5kO5x4QxCeKnh7w8WM/tQPRiq2yvrhHXqj7ID4X3R2uJ4s60CvTI5cMZwqEZ1qHrJg1AKvHA1uBhQHT7Cw5xeXquE+pug3dfVjSuAwv/RZKCP2p4Z3ckLDXsjHvK+DdJuN8I24BOCPc27oPhh5E11ns1xsrKULAKOuLofhufsXYOUXQgEAf7BfgqN87JO+0uTI9bf+fpk3b1F6beKUCcNr8XQnTbpumkL3SnGOgG1vV8hbUObg9Gb+KHrWR/ZfyOVD1e3JFON9wpZuaU67q76/kqUgvnsvjaGuuew8+VDQ+praGdbwmHmQOk4+hbjAMHkPe6Nlz+6Ylb6lFAGw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 5dc9a23e-9ee9-4f4b-200a-08df551320d9
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:07:55.5399 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U/RQIUpw1U8IvYLZh5X+2LX7f/dVQONnhOn6tH4eUbwgj3RtWwof753/KEL1iBZkl5pRXifLpZvKPEbX8+i77FAZi34wWu+tJ18LURVQYT4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB452602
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

The VGPU profile defines set of configuration settings for the PF
and VFs. We want to store those settings as the stream of KLVs as
most of these settings are already defined as GuC VF config KLVs.

Since the VGPU profiles blob is an ABI between the driver and the
tools generating it, define also a blob format version, to be able
to detect incompatible changes, and a list of the PF PCI device IDs
for which a profile is applicable, so a single blob can describe
profiles for a whole family of devices.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h | 48 ++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h b/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
index 3b557e56892a5..c58ebb700f24d 100644
--- a/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
+++ b/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
@@ -11,12 +11,40 @@
 /**
  * DOC: Xe Driver KLVs
  *
- * The Xe driver uses the following keys from the `GuC Reserved KLVs`_ range:
+ * The Xe driver uses the following keys from the GuC Reserved KLVs range,
+ * starting from GUC_KLV_RESERVED_RANGE_START:
  *
  * _`MIGRATION_KLV_DEVICE_DEVID_KEY` :
  *      PCI device ID of the migrated VF.
  * _`MIGRATION_KLV_DEVICE_REVID_KEY` :
  *      PCI device revision ID of the migrated VF.
+ *
+ * _`XE_KLV_VGPU_PROFILE_KEY` :
+ *      Device VGPU profile KLV group key.
+ * _`XE_KLV_VGPU_NAME_ID_KEY` :
+ *      Device VGPU profile identifier string KLV key.
+ *      The name identifier shall be sequence of up to 15 digits, underscores,
+ *      lowercase and uppercase Latin letters (without the spaces).
+ * _`XE_KLV_VGPU_NUM_VFS_KEY` :
+ *      Number of VFs supported by the VGPU profile (at least 1), but not more
+ *      than the number of VFs supported by the device.
+ * _`XE_KLV_VGPU_DESCRIPTION_KEY` :
+ *      Device VGPU profile description string KLV key.
+ *      The description shall be up to 255 printable ASCII characters.
+ * _`XE_KLV_VGPU_PF_CONFIG_KEY` :
+ *      Physical Function (PF) VGPU configuration KLV group key.
+ * _`XE_KLV_VGPU_VF_CONFIG_KEY` :
+ *      Virtual Functions (VF) VGPU configuration KLV group key.
+ *      It contains the GuC VF configuration KLVs, where GUC_KLV_VF_CFG_GGTT_SIZE
+ *      is the GGTT size on each tile and GUC_KLV_VF_CFG_LMEM_SIZE is the total
+ *      VRAM size, split evenly between tiles.
+ * _`XE_KLV_VGPU_BLOB_VERSION_KEY` :
+ *      Version of the VGPU profiles blob format, with the major version in
+ *      bits 31:16 and the minor version in bits 15:0.
+ * _`XE_KLV_VGPU_DEVIDS_KEY` :
+ *      PCI device IDs of the PF for which the VGPU profile is applicable,
+ *      one per dword (1 to 64), with the device ID in bits 15:0 and bits
+ *      31:16 reserved (must be zero).
  */
 
 #define MIGRATION_KLV_DEVICE_DEVID_KEY		0xf001u
@@ -24,4 +52,22 @@
 #define MIGRATION_KLV_DEVICE_REVID_KEY		0xf002u
 #define MIGRATION_KLV_DEVICE_REVID_LEN		1u
 
+#define XE_KLV_VGPU_PROFILE_KEY			0xf0c0u
+#define XE_KLV_VGPU_NAME_ID_KEY			0xf0c1u
+#define XE_KLV_VGPU_NAME_ID_MAX_LEN		4u /* 4 dwords = max 15 chars + \0 */
+#define XE_KLV_VGPU_NUM_VFS_KEY			0xf0c2u
+#define XE_KLV_VGPU_NUM_VFS_LEN			1u
+#define XE_KLV_VGPU_DESCRIPTION_KEY		0xf0c3u
+#define XE_KLV_VGPU_DESCRIPTION_MAX_LEN		64u /* 64 dwords = max 255 chars + \0 */
+#define XE_KLV_VGPU_PF_CONFIG_KEY		0xf0c4u
+#define XE_KLV_VGPU_VF_CONFIG_KEY		0xf0c5u
+#define XE_KLV_VGPU_BLOB_VERSION_KEY		0xf0c6u
+#define XE_KLV_VGPU_BLOB_VERSION_LEN		1u
+#define   XE_KLV_VGPU_BLOB_VERSION_MAJOR	(0xffffu << 16)
+#define   XE_KLV_VGPU_BLOB_VERSION_MINOR	(0xffffu << 0)
+#define XE_KLV_VGPU_DEVIDS_KEY			0xf0c7u
+#define XE_KLV_VGPU_DEVIDS_MAX_LEN		64u
+#define   XE_KLV_VGPU_DEVIDS_DEVID		(0xffffu << 0)
+#define   XE_KLV_VGPU_DEVIDS_MBZ		(0xffffu << 16)
+
 #endif
-- 
2.34.1

