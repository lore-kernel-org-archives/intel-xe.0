Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A81EC606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 13:01:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RJTb5hiT
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6A15B10FAC6;
	Tue, 22 Dec 2026 13:01:33 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9079310FAC6
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 13:01:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797944487; x=1829480487;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=9c6/7JS6DEJxvwELoGMQRZvK8o4oRMsFVkXQleGKYhg=;
 b=RJTb5hiT9pDaDaqN11Fs3aEHOutTtEuf7UvCXAZzwBTtToW8EjBEeDlg
 PqqCcqIzwIQldOp9tLOQpUEY87Lh6hAcFNYlpRgdMIhUz5UXNaTZvZi7k
 l+w2rMut7rnijMLQ7mtK/AdHuByFbvdRgb1sjCjh+l6qJiF30DUAVTfeU
 seNSK66eoHzCmhZ83727HmYhtvQz8x21Q4v6IfdF6HLT3ONmh7x6jO/Lt
 w62Ektqo9TP3WB53s+uzpGRYpdHijW4Z2vxLxwvR3o1j3TqMRbYnv60DO
 oRj5VvNMJrmi1Vclo4PdaJJpZpmr62dVtfAm5qDQvvP/uvxyqSD35Hbm4 A==;
X-CSE-ConnectionGUID: z4Nm+uxXQ7a3C7wYNQ3oqg==
X-CSE-MsgGUID: h6UKVBTVSNeHJFo2muCYNA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7076093"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7076093"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:01:27 -0800
X-CSE-ConnectionGUID: du70I3EeTvC53v/TeMhE5g==
X-CSE-MsgGUID: Sz5i3zvCT1mcP/X+4sUP7Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18974569"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:01:28 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:01:26 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 05:01:26 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.71) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:01:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rLNx228zESdrZ9bwT/5Voir/wPJWHiuye+98OasqMpJYLQtMachHAvoCR6RMLd00xF7mXCDPEu6ehWQvtwDpILIM38WAeuSFGbinJdnOleDWyefr+9dn1PcyTwWj/JMuMfAaUFmrN/AAl8udedZ6bB/QHjoMnA5Bl6stgX8PnKWTP4mq0+bP6q6gylhLfpWO/Kr9WpUV6cw9btLfJp1kpTkmAwNGn3UKjRI1Oh/O/Mme+BAkMyAw6SToVkXcmrUq1mUFXn+gGpaRGYNzPw1PPS1yZP4TKmdbDiO803vZUiFcMGqpmmDLV/38jRUn0rh8Ump/v5tURlERJKFAmn9aqA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=9c6/7JS6DEJxvwELoGMQRZvK8o4oRMsFVkXQleGKYhg=;
 b=yxMauu9+VNiAJOAC2hABeUE0owm0qNfe4eUMtw1Reyj0rJBFMTmK1pxKFaUbU1zOt6ISSY1u3VK3MU/DATJuytYlC9ITwSh6xKCS9dba/5T8r9OY82BwJAErgtZQz+6DaH1RO6uDJN/SuKBQSH2/l8+11X/WyNjTPj+ZR7ODzyjLxaq0t0T+dFluYODNllbF0nmddpwyePEuBkhLG3QYpX6xhEuFUfBN8BGYhZqgKjaiW8ao9mLcI1io6EkkQLDsynbi9q8gYlQQb5xk2rbNF/dklSQLj6f8Z9Dkb7tnJibTMIl7OhahSD4yVayeyrbyeWzHHN+y4sQ+W1R7bMaMIg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by FT1PR11MB875833.namprd11.prod.outlook.com (2603:10b6:170:37::24)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 13:01:22 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 13:01:22 +0000
Date: Tue, 22 Dec 2026 14:01:17 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <himal.prasad.ghimiray@intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, Matthew Brost
 <matthew.brost@intel.com>
Subject: Re: [PATCH 5/6] drm/xe/pf: Restore decayed soft-offlined pages in VF
 LMEM
Message-ID: <20261222130117.o2c6vx5igzwjzhh3@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
 <20261221100005.980988-13-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <20261221100005.980988-13-tejas.upadhyay@intel.com>
X-ClientProxiedBy: TLZP290CA0009.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:9::18) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|FT1PR11MB875833:EE_
X-MS-Office365-Filtering-Correlation-Id: 214a5ba1-74b2-430f-879b-08df602bada4
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|6133799003|22082099003|18002099003|10067099003|261009220027099003|261021123027099003|261009223327099003|261009221227099003|261009221727099003|261009223027099003|261021121427099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261022105027099003|11063799006|56012099006|4143699003;
X-Microsoft-Antispam-Message-Info: W8REvxRvOHX9AVtIACDg+iVmYhoGbwCLjjG80zCX1hC7Ld6tkkLXNXRHPLF5e4foc9ZfPh5N/mZ3caLURD0/bMLOzYHACDWwBrjYeQW4UvkII60tvWckBa7ggXqeh/KPaXdVz9lCZiDiRcmyEng2z1Td7Ri0hGIDSvsnkVQcK/HTrtVjrCmMt1M4K6ill2FTgwcbKCCAaCz944MfGk3mxOTwy/9PHCecNZZrw3fa372od936Zm2hK9l/M72lRxx9FXoYr+vJ8Eliy2xOthCZmWPuxsTC1kvCbJ7X21dMoJeKjZcoZ5ePo59UtosdFnyngrWA1XX+ebJhIXfsd2WCqAB4CHTnnpJ6ypDL96jQEDJBwIjfuY4MeoLY/a61KwPCmK5jXK22twjJWuZoL3FxH6IjWvUgDD6/ShXktPha24QC3utr52vJ50zSNQOlSTgmm5hzPmFI29qtPxeuqD26B9xzZiVzPgDD7l28YOn5IOaTbv/jpC0nOX5LPKnHWbRcPabQukmC4ZwXNbZZRXGgGEjOfKpv0YQbzJebfe8uNvbOcIQDfUazgpeFf/BTaHZ6WKtz0nUKEBvt7FFybrIEMCnB5MQWRKPH5dRpGdOFt9pifWemqUkXbZYC6iCMz7KUSOka90stMluNGc8ADvpei4IMiQuRcEW2qFhwHbSisXs=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(6133799003)(22082099003)(18002099003)(10067099003)(261009220027099003)(261021123027099003)(261009223327099003)(261009221227099003)(261009221727099003)(261009223027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261022105027099003)(11063799006)(56012099006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SzB5NkRqN2ZydXFwUm94a2FVZENUOFFZS3VHRHVzTFd6RHVDaWpCUGo4N2lP?=
 =?utf-8?B?NldwVGdDM2h1dDlHcFBOSnNWdFROMWQvMFBmbkVNN0w0RU9WSWVJZDZDZTNm?=
 =?utf-8?B?aXJqalFlYW9pSVlTVGw1MHhaK2Z3cnhCZ3NsZ2ZxbXhzQU1iWFczd2xSdTA4?=
 =?utf-8?B?Nnp0MExBN0w3OEd3VFVIZmdid3JpS3pvMFRJekpqUlFKQjhDNnNTT1gvczVh?=
 =?utf-8?B?YWsxYVU5L2dnbnRPWCt6am9qOVFjYkk5TGJselhmd1dtS2lrSUdsR3I2YUl4?=
 =?utf-8?B?cm1VRzNFY1dvVVlDYmphcmlwdGhwNW14dGVyQnViQ1FqV1ZoZjIzQUlEdTZT?=
 =?utf-8?B?WVlwOGVGZEZ6TDAvU2lRN1JBSTExUUl0a0RybEpUVDBFYWxOT24wSHYvakRT?=
 =?utf-8?B?VzhwaERVbmFPMzdGU1BIbWVlenk3S1NERTZoNTUxbFJiaFk5MVJiRVdwUi9J?=
 =?utf-8?B?clZJNGRQeENYZFYwQ0dFbWlaMXFxY0NCYlkyWktCaEN3dkp5V1BUTWJiV1VV?=
 =?utf-8?B?TzBPelZNTGR4eHdPVno4eUVZUFRTRWJhdWVManhuaW95YVlLanQ5K0Z5MGFI?=
 =?utf-8?B?bklJc3kxS2I4ZEhKbGxaWVBVVy9vZ3kyYlZvcElaaXdWSVJtS3BOZGNlTlR1?=
 =?utf-8?B?R1BLbjIrcmZuQUVGOXdWSUdydHhJUkNmNGRneEY3NFAyMnMyc05yeFE3cnFC?=
 =?utf-8?B?WVkrM2kyWkhmaTl5RmpjMW1JVjVxNDQrOG4zS0RnUFZrczU0d3hQOG1GVW5D?=
 =?utf-8?B?ZGxMME1VTzVyNk9HVHNmSFA4c2tuZUxUaWZ6d2tZNmlKTDVuOVNCVEdyelBV?=
 =?utf-8?B?ZHQvZklKUTFIc3Z3MTNzV2R6M1hXMWVQYW10TmlCWERLb3RkRWlTTFFjYWxK?=
 =?utf-8?B?VktCMnhEUC9OZzdMbnBlYWZqNjBzTHRoaVkzU2xFc1ZjOXY5UXVOZXMvbkMz?=
 =?utf-8?B?Y2dFLzMzMm5oQWd4V1p4S3VmekU5TlVDRnNTYklSV0F6dXBDYm1jV20wdGdi?=
 =?utf-8?B?V20yVjl1WFhta1I1dUJSeUJUcVU5TGVJUEVwMld0Q1lwcDFnd1lnWkdSeTJs?=
 =?utf-8?B?L1J1Y3VlaGtVbkttdUYzWHdaSnpwS2tKeCtwdTQ3WHpXQmNuWXB5QWptejZs?=
 =?utf-8?B?UXNKcTl2eEMvQXVoWnZNMGlhZTg5aWsxNmR6TGdXNkYrbDhrS3BEY0R0dXhz?=
 =?utf-8?B?V3BTNjE1SksyYXBCd1BneEpwWlBIaldicTZCUjVORlY1QVp6a1FxQ3Q5bnZa?=
 =?utf-8?B?eElMNk9GdXlhY0Uwa1htN2p0OWpBTlRlbzRLYm55Qyt6cDZxa05TVkJBMDFN?=
 =?utf-8?B?aXhJZHRVU24rWlJyYVRROFA4QWlGYVFXZUYrSjBFYXR2QnNrKy95QVIwS1dS?=
 =?utf-8?B?SUZjbUZydXYvRHVCeXVVZlJVbVBncW0wTjFPN2M0eFRnN3NxcEdxSkNPa2lq?=
 =?utf-8?B?TUVWYVFybTRuWlJuUjZQOTZKMDZZRm5JTy9rZjFlaDdsR1N0ZDkvYmNCWG5G?=
 =?utf-8?B?QXdNb1o4czl6aGN1ZDVhOHdCSmtFT2wvVDBvZ0hSSGFPdHBSU1I3ditZVm8x?=
 =?utf-8?B?eVNQTFJOL2FYcWFzOFpCRXI2YThBVVpuaHJCZHRyem1tZDJaOXkzMnpKS21C?=
 =?utf-8?B?ZEJRdmo3SFhXd3JSMmtTaExkdFBwNXZCZkYxMi9CSmhlZ01pdnl3NGkrYmdi?=
 =?utf-8?B?OTFJWnZHTzNmQVMrUURNWnlPN21qb2pIYzF4SWhkU3Z3SzFFSFNjTlVnL0x5?=
 =?utf-8?B?OGJvaUk1WkJsMWFCSnp6dE8zUUhxOElhaE05YjZxeW5taVdzVERKQlducTlV?=
 =?utf-8?B?SFpWeG5wMGJNU1lHV1JmQm11UTFyeEM2SFhoLzFFNFRhbzBVUVNJdk1sM1g3?=
 =?utf-8?B?dFZ2Slh5MVQ1cWJSaVRQZ3oyd3ZESGNNdnZSUGo3bDVaelZuWE5vSmM1RFNS?=
 =?utf-8?B?VHpCVmtSYU84VE8zSmZDSlBFRHd6WVFNUkFRYW1takh5cGgzVzBpK3p0bitS?=
 =?utf-8?B?S3g4YUFSeWZNRHhUR2syczVvWkRZcmpIeFcyVWJQWURUSTV1ZTNVOEV0NmhE?=
 =?utf-8?B?blBjQVRzeUdxVVE0eFRZQ1daemJCSnZPcC9IVnIxaUY4aXJUSGIxL1oyNzRG?=
 =?utf-8?B?RHFGMy8zZlF5eEdMQVRhNHR4cHg1cUl1RWJBZGJySStVMGw1RURhQTFMeFZI?=
 =?utf-8?B?YTVUY0tmVjVRZ2hBSnUyYWt0dDA5azNhV2RZNk1PeGoxc2VkSnZZZ3grNmdF?=
 =?utf-8?B?b2JQVzFWR25VaVVGTVNtaTBZZTVzOUR0bXJtY053MndTTm0zYUVISG9aci9Y?=
 =?utf-8?B?amJwMjIxQTdIcUJXVmxjQk0vS1M5QmZtVVB5VTJjSGFYdE9Lamtta2VEOXVS?=
 =?utf-8?Q?++9j7Djtodp6AFv8=3D?=
X-Exchange-RoutingPolicyChecked: ZEAMX2r5Q9WX+wSUyz0NeFnYlvA/8Vg1xMAGJyU8/IaRce5EESVSsTqKMw9JFS0Y3ubSfjFnLcAvub7J5wS+L/OKtnwGEpqiO4SzGBE77N+WMqYjrJNS8Rk34p+BgAISp+h4pg39t5PEEgAhahucfImjWMv/39gvsUII2gIwu/Ohhg6HwJfCkOnB8uqZnOllzmxuJPJrlZ1XfCPXvxFZRXmLKb2WNO0VqhE9DDOVLqWKhGNUWF0nZecrskMX2R8w/jO0iZH+1vo04ovreGAFZU9zqGm7uev3+QFgXUpflull6weXBSEpV2PEuY+BVBCAcEsSpCrWkFoisbhZa9xcXw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 214a5ba1-74b2-430f-879b-08df602bada4
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:01:22.4305 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: xq9p+ogZNaSKa+nkVm/A2s6Msynh83gDzDJMHtth6G6m4Z+3/kqbqM5ymUTAEghaTOEeVY5i34lHIC2imP342n3kOqw6feSX9S/xPNjcwWg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB875833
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tejas Upadhyay <tejas.upadhyay@intel.com> wrote on pon [2026-gru-21 15:30:10 +0530]:
> PF-owned soft-offlined pages are reinstated once they are not reported
> again within the bad page decay interval, but VF-owned bad pages stay
> retired in the VF forever.
> 
> Apply the same policy to the bad pages tracked for VFs. Record when a
> page was reported, mark a page reported again, or loaded from the
> firmware permanent list, as permanent, and run a decay worker that sends
> PF2VF_OFFLINE_PAGE with the RESTORE flag for expired soft-offlined pages.
> 
> Once the restore request was sent to the VF through the GuC relay, the
> PF drops the page if it is still eligible for restore, without waiting
> for the VF to act on it. The reply, its absence, or a failure reply
> doesn't change the PF tracking and is only logged. If the request
> couldn't be sent, including when the VF isn't running, the page is kept
> and retried on the next decay check. Permanent pages are never restored
> and the firmware permanent list isn't touched.
> 
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 156 ++++++++++++++++--
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |   6 +-
>  .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |   4 +
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   2 +
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |  12 +-
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.h          |   1 +
>  6 files changed, 162 insertions(+), 19 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> index 3ba129532be2..e5f4341f365b 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> @@ -21,6 +21,8 @@
>  #include "xe_pm.h"
>  #include "xe_res_cursor.h"
>  #include "xe_sriov_pf_service.h"
> +#include "xe_ttm_vram_mgr.h"
> +#include "xe_vram_types.h"
>  
>  static const char *status_to_string(u32 status)
>  {
> @@ -31,6 +33,8 @@ static const char *status_to_string(u32 status)
>  		return "pending";
>  	case GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED:
>  		return "failed";
> +	case GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED:
> +		return "restored";
>  	default:
>  		return "<invalid>";
>  	}
> @@ -41,6 +45,22 @@ static struct list_head *pf_bad_pages_list(struct xe_gt *gt, unsigned int vfid)
>  	return &gt->sriov.pf.vfs[vfid].bad_pages.list;
>  }
>  
> +static struct xe_ttm_vram_mgr *pf_vram_mgr(struct xe_gt *gt)
> +{
> +	return &gt_to_tile(gt)->mem.vram->ttm;
> +}
> +
> +static unsigned long pf_decay_interval(struct xe_gt *gt)
> +{
> +	return READ_ONCE(pf_vram_mgr(gt)->decay_interval_jiffies);
> +}
> +
> +static void pf_arm_decay(struct xe_gt *gt)
> +{
> +	queue_delayed_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_pages_decay,
> +			   xe_ttm_vram_decay_gc_period(pf_vram_mgr(gt)));
> +}
> +
>  static struct xe_gt_sriov_pf_bad_page *pf_find_bad_page(struct xe_gt *gt, unsigned int vfid,
>  							u32 vf_pfn)
>  {
> @@ -80,6 +100,7 @@ static int pf_lmem_offset(struct xe_bo *bo, u64 addr, u64 *offset)
>  static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
>  			   struct xe_gt_sriov_pf_bad_page *new)
>  {
> +	struct xe_gt_sriov_pf_bad_page *page;
>  	unsigned int vfid;
>  	u64 offset;
>  	int err;
> @@ -96,13 +117,16 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
>  
>  	new->vf_pfn = offset >> XE_PTE_SHIFT;
>  
> -	if (pf_find_bad_page(gt, vfid, new->vf_pfn)) {
> +	page = pf_find_bad_page(gt, vfid, new->vf_pfn);
> +	if (page) {
> +		page->permanent = true;
>  		xe_gt_sriov_notice(gt, "VF%u bad page %#x reported again\n", vfid, new->vf_pfn);
>  		return -EEXIST;
>  	}
>  
>  	list_add_tail(&new->link, pf_bad_pages_list(gt, vfid));
>  	new->status = GUC_RELAY_OFFLINE_PAGE_STATUS_RETIRED;
> +	new->last_seen = jiffies;
>  	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);
>  
>  	return 0;
> @@ -113,9 +137,12 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
>   * @gt: the primary &xe_gt of the tile
>   * @bo: the referenced VF LMEM &xe_bo containing the bad page
>   * @addr: bad page address, relative to the tile's VRAM region
> + * @permanent: the page is already known to be permanently bad
>   *
>   * The PF never purges or reserves VF LMEM, it only records the page and
> - * reports it to the owning VF, which retires the page on its own.
> + * reports it to the owning VF, which retires the page on its own. Unless
> + * @permanent, the page is restored to the VF if it is not reported again
> + * within the soft-offline decay interval.
>   *
>   * This function can only be called on PF.
>   *
> @@ -123,7 +150,8 @@ static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
>   * was already recorded, -ENOENT if @bo no longer backs any VF LMEM, or a
>   * negative error code on failure.
>   */
> -int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
> +int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
> +				 bool permanent)
>  {
>  	struct xe_gt_sriov_pf_bad_page *new;
>  	int err;
> @@ -134,6 +162,7 @@ int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
>  	new = kzalloc_obj(*new);
>  	if (!new)
>  		return -ENOMEM;
> +	new->permanent = permanent;
>  
>  	scoped_guard(mutex, xe_gt_sriov_pf_master_mutex(gt))
>  		err = pf_add_bad_page(gt, bo, addr, new);
> @@ -144,6 +173,8 @@ int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
>  	}
>  
>  	queue_work(gt_to_xe(gt)->sriov.wq, &gt->sriov.pf.workers.bad_pages);
> +	if (!permanent && pf_decay_interval(gt))
> +		pf_arm_decay(gt);
>  
>  	return 0;
>  }
> @@ -207,35 +238,38 @@ int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
>  }
>  
>  /* Return: page status reported by the VF or a negative error code on failure. */
> -static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn)
> +static int pf_send_offline_page(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn, u32 flags,
> +				bool *sent)
>  {
>  	u32 request[PF2VF_OFFLINE_PAGE_REQUEST_MSG_LEN];
>  	u32 response[PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN];
>  	u32 status;
>  	int ret;
>  
> +	if (sent)
> +		*sent = false;
> +
>  	/* VF is not running or doesn't support it, it will query us at init */
>  	if (!xe_sriov_pf_service_is_negotiated(gt_to_xe(gt), vfid, 1, 1))
> -		return -ENODEV;
> +		return -ENOLINK;
>  
>  	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
>  		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
>  		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
>  				GUC_RELAY_ACTION_PF2VF_OFFLINE_PAGE) |
> -		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS,
> -				PF2VF_OFFLINE_PAGE_FLAG_RESERVE);
> +		     FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_0_FLAGS, flags);
>  	request[1] = FIELD_PREP(PF2VF_OFFLINE_PAGE_REQUEST_MSG_1_VF_PFN, vf_pfn);
>  
> -	ret = xe_guc_relay_send_to_vf(&gt->uc.guc.relay, vfid,
> -				      request, ARRAY_SIZE(request),
> -				      response, ARRAY_SIZE(response));
> +	ret = xe_guc_relay_send_to_vf_sent(&gt->uc.guc.relay, vfid,
> +					   request, ARRAY_SIZE(request),
> +					   response, ARRAY_SIZE(response), sent);
>  	if (ret < 0)
>  		return ret;
>  	if (ret != PF2VF_OFFLINE_PAGE_RESPONSE_MSG_LEN)
>  		return -EPROTO;
>  
>  	status = FIELD_GET(PF2VF_OFFLINE_PAGE_RESPONSE_MSG_0_STATUS, response[0]);
> -	if (status > GUC_RELAY_OFFLINE_PAGE_STATUS_FAILED)
> +	if (status > GUC_RELAY_OFFLINE_PAGE_STATUS_RESTORED)
>  		return -EPROTO;

Wouldn't this allow a VF to reply with STATUS_RESTORED to a RESERVE
request (which pf_mark_notified() would then store into page->status), or
with RETIRED / PENDING to a RESTORE request? Maybe we should check the
allowed status values depending on whether flags is RESERVE or RESTORE?


>  
>  	return status;
> @@ -279,8 +313,8 @@ static void pf_notify_vf(struct xe_gt *gt, unsigned int vfid)
>  	int ret;
>  
>  	while (pf_next_to_notify(gt, vfid, &vf_pfn)) {
> -		ret = pf_send_offline_page(gt, vfid, vf_pfn);
> -		if (ret < 0 && ret != -ENODEV) {
> +		ret = pf_send_offline_page(gt, vfid, vf_pfn, PF2VF_OFFLINE_PAGE_FLAG_RESERVE, NULL);
> +		if (ret < 0 && ret != -ENOLINK) {
>  			/* retried on the next bad page, or queried by the VF at its next init */
>  			xe_gt_sriov_dbg(gt, "Failed to notify VF%u about bad page %#x (%pe)\n",
>  					vfid, vf_pfn, ERR_PTR(ret));
> @@ -305,6 +339,98 @@ static void pf_bad_pages_notify_func(struct work_struct *w)
>  		pf_notify_vf(gt, n);
>  }
>  
> +static bool pf_next_to_restore(struct xe_gt *gt, unsigned int vfid, unsigned long decay,
> +			       u32 *vf_pfn, unsigned long *last_seen)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
> +		if (page->permanent || time_before(jiffies, page->last_seen + decay))
> +			continue;
> +		*vf_pfn = page->vf_pfn;
> +		*last_seen = page->last_seen;
> +		return true;
> +	}
> +
> +	return false;
> +}
> +
> +static void pf_forget_restored(struct xe_gt *gt, unsigned int vfid, u32 vf_pfn,
> +			       unsigned long last_seen)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	/* the page may have been reported again or the VF LMEM reprovisioned */
> +	page = pf_find_bad_page(gt, vfid, vf_pfn);
> +	if (!page || page->permanent || page->last_seen != last_seen)
> +		return;
> +
> +	list_del(&page->link);
> +	kfree(page);
> +}
> +
> +static bool pf_has_soft_pages(struct xe_gt *gt, unsigned int vfid)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link)
> +		if (!page->permanent)
> +			return true;
> +
> +	return false;
> +}
> +
> +static void pf_restore_vf(struct xe_gt *gt, unsigned int vfid, unsigned long decay)
> +{
> +	unsigned long last_seen;
> +	u32 vf_pfn;
> +	bool sent;
> +	int ret;
> +
> +	while (pf_next_to_restore(gt, vfid, decay, &vf_pfn, &last_seen)) {
> +		/* the reply, or its absence, doesn't change the PF tracking */
> +		ret = pf_send_offline_page(gt, vfid, vf_pfn, PF2VF_OFFLINE_PAGE_FLAG_RESTORE,
> +					   &sent);
> +		if (!sent) {
> +			xe_gt_sriov_dbg(gt, "Failed to send restore of VF%u bad page %#x (%pe)\n",
> +					vfid, vf_pfn, ERR_PTR(ret));
> +			return;
> +		}
> +
> +		pf_forget_restored(gt, vfid, vf_pfn, last_seen);


What happens here when the VF is not running (or is on ABI 1.0), so
pf_send_offline_page() returns -ENOLINK with sent = false?

If we keep the expired page on the list, the decay worker will keep
re-arming itself forever and waking the device up. Also, since no VF is
holding a reservation for that page anyway (and if a VF starts later, we
shouldn't report an already decayed page to it), maybe we should just
call pf_forget_restored() on -ENOLINK?

One more thing: since both the notify worker and the decay worker can run
in parallel on sriov.wq, could they race on the same page (e.g. RESTORE
finishing before a delayed RESERVE is sent, or VF LMEM getting
reprovisioned while master_mutex is dropped around the send)?

Thanks,
Piotr


> +		xe_gt_sriov_info(gt, "VF%u bad page %#x decayed, restore %s\n", vfid, vf_pfn,
> +				 ret < 0 ? "not acknowledged" : status_to_string(ret));
> +	}
> +}
> +
> +static void pf_bad_pages_decay_func(struct work_struct *w)
> +{
> +	struct xe_gt *gt = container_of(to_delayed_work(w), typeof(*gt),
> +					sriov.pf.workers.bad_pages_decay);
> +	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
> +	unsigned long decay = pf_decay_interval(gt);
> +	bool rearm = false;
> +
> +	if (!decay)
> +		return;
> +
> +	guard(xe_pm_runtime)(gt_to_xe(gt));
> +
> +	for (n = 1; n <= totalvfs; n++) {
> +		pf_restore_vf(gt, n, decay);
> +		rearm |= pf_has_soft_pages(gt, n);
> +	}
> +
> +	if (rearm)
> +		pf_arm_decay(gt);
> +}
> +
>  /**
>   * xe_gt_sriov_pf_bad_pages_process_done() - Handle VF2PF_PAGE_OFFLINE_DONE.
>   * @gt: the &xe_gt that received the event
> @@ -391,12 +517,13 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
>  		INIT_LIST_HEAD(pf_bad_pages_list(gt, n));
>  
>  	INIT_WORK(&gt->sriov.pf.workers.bad_pages, pf_bad_pages_notify_func);
> +	INIT_DELAYED_WORK(&gt->sriov.pf.workers.bad_pages_decay, pf_bad_pages_decay_func);
>  
>  	return drmm_add_action_or_reset(&gt_to_xe(gt)->drm, pf_bad_pages_fini, gt);
>  }
>  
>  /**
> - * xe_gt_sriov_pf_bad_pages_stop() - Stop notifying VFs about new bad pages.
> + * xe_gt_sriov_pf_bad_pages_stop() - Stop notifying VFs about bad pages.
>   * @gt: the &xe_gt
>   *
>   * This function can only be called on PF.
> @@ -404,4 +531,5 @@ int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
>  void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt)
>  {
>  	disable_work_sync(&gt->sriov.pf.workers.bad_pages);
> +	disable_delayed_work_sync(&gt->sriov.pf.workers.bad_pages_decay);
>  }
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> index b811d2feb40b..26bc97fede8e 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> @@ -15,14 +15,16 @@ struct xe_gt;
>  #ifdef CONFIG_PCI_IOV
>  int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
>  void xe_gt_sriov_pf_bad_pages_stop(struct xe_gt *gt);
> -int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr);
> +int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
> +				 bool permanent);
>  void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid);
>  int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
>  				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
>  int xe_gt_sriov_pf_bad_pages_process_done(struct xe_gt *gt, u32 origin,
>  					  const u32 *msg, u32 msg_len);
>  #else
> -static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
> +static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
> +					       bool permanent)
>  {
>  	return -ENODEV;
>  }
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> index 10cb4ce5aa39..7c711d3d9ee4 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> @@ -22,8 +22,12 @@ struct xe_gt_sriov_pf_bad_page {
>  	u32 vf_pfn;
>  	/** @status: last status reported by the VF (see GUC_RELAY_OFFLINE_PAGE_STATUS) */
>  	u32 status;
> +	/** @last_seen: jiffies of the report that recorded the page */
> +	unsigned long last_seen;
>  	/** @notified: the VF was notified or will learn about the page at its init */
>  	bool notified;
> +	/** @permanent: reported again or permanently bad, never restored by decay */
> +	bool permanent;
>  };
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> index 49fcad439ff2..e0cde645f4ec 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> @@ -47,6 +47,8 @@ struct xe_gt_sriov_pf_workers {
>  	struct work_struct restart;
>  	/** @bad_pages: worker that notifies VFs about new bad pages in their LMEM */
>  	struct work_struct bad_pages;
> +	/** @bad_pages_decay: worker that restores expired soft-offlined VF pages */
> +	struct delayed_work bad_pages_decay;
>  };
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index ea596d5ecabf..3a485de8f60d 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -255,7 +255,6 @@ static void xe_ttm_vram_release_queued_page(struct xe_ttm_vram_mgr *mgr,
>   *
>   * Called with @mgr->lock held.
>   */
> -static unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr);
>  
>  static void xe_ttm_vram_retry_queued_pages(struct xe_ttm_vram_mgr *mgr)
>  {
> @@ -388,7 +387,13 @@ static const struct ttm_resource_manager_func xe_ttm_vram_mgr_func = {
>  	.debug	= xe_ttm_vram_mgr_debug
>  };
>  
> -static unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr)
> +/**
> + * xe_ttm_vram_decay_gc_period() - Polling period for soft-offline decay.
> + * @mgr: the &xe_ttm_vram_mgr providing the decay interval
> + *
> + * Return: period in jiffies between checks for expired soft-offlined pages.
> + */
> +unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr)
>  {
>  	unsigned long decay = mgr->decay_interval_jiffies;
>  	unsigned long period = decay / 8;
> @@ -1017,7 +1022,8 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>  
>  	/* Deferred put outside lock to avoid recursive deadlock */
>  	if (vf_pbo) {
> -		ret = xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo, addr);
> +		ret = xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo, addr,
> +						   permanent);
>  		xe_bo_put(vf_pbo);
>  		return ret;
>  	}
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> index f78261c07d64..20020389784d 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.h
> @@ -36,6 +36,7 @@ int xe_ttm_vram_handle_addr_fault(struct xe_device *xe, u64 addr, bool permanent
>  int xe_ttm_vram_restore_page(struct xe_device *xe, u64 addr);
>  int xe_ttm_vram_inject_fault(struct xe_device *xe);
>  int xe_ttm_vram_get_retired_pages(struct xe_device *xe, struct drm_ras_retired_pages *list);
> +unsigned long xe_ttm_vram_decay_gc_period(struct xe_ttm_vram_mgr *mgr);
>  
>  static inline struct xe_ttm_vram_mgr_resource *
>  to_xe_ttm_vram_mgr_resource(struct ttm_resource *res)
> -- 
> 2.52.0
> 

-- 
