Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 277C7606A68B
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 12:22:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=In6V/VIk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DE47E10E513;
	Tue, 22 Dec 2026 12:22:29 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F82310E513
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 12:22:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797942144; x=1829478144;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=nrJXbqCvKjID9MMtgE317KMHer12zMYvAo7En9hs8u4=;
 b=In6V/VIkMVrN5Zc84oK/VkJW1xbpKwGuwwgzI3+O5W2owCHfoWZhRuwe
 P3WLlALcQdEqDDc0ipWhxa0yVXGpnV75hHvZPv24X7JvbhiSKu8xS9ehB
 dVrwFo+GqsKdsPORk1/MN4Etoq1AHiJzuADgNdAI2UB7Q/DclDDZtXXTe
 1TDd2irPYstrf3MMVX42IvBBkh8auUaOQqBo+EyMBRHE04KgBQCZIz9A5
 XzNQT8A1EmM1kBsJoiVuFyKSnxq04bc3uLZnddEfZo0CDjbPlOGZCsWKP
 voqgIDuceXderVjf2bpcfbp5tUHCrnNht+wNP8EYNPMExkMS6gzJXOQ+2 A==;
X-CSE-ConnectionGUID: QnLMLrwKQ66wAIOBdoapww==
X-CSE-MsgGUID: GDxFc3bITmKElMPsiw1cXQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6903786"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6903786"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 04:22:23 -0800
X-CSE-ConnectionGUID: idqbD/48Qf2utSgpenbT0w==
X-CSE-MsgGUID: 6yVKEgaYRQWGvBOCL+sjsA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18806474"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 04:22:23 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:22:22 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 04:22:22 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.8) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 04:22:21 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=cW1PaYWN4tWXu8MBfCCyd44Dm66kDZzVPLyyTx3wCHgKgazs/3WvG6/IFhiZfSm4ANcjLaDOBiWl72a2GYOqVifCegT/FHeUdfCLHOeN3zvIly5pn4x6p4onpaI+5NzrabVs0/xPiA0K+/zkqwTe1NIUfbu5S0THzm5c9Q+7iwURZ3MJcC2seD1aUwZ/Xsb4JA8jEvW46NuXNWUgNZsC8uCM9sxX6/ZiXOhEgVTAcGjLWyo2MZQKe1lMSjXxVk87RN7PtoSKJmRGO8XFzzCvf+Ye21TdIfI1CvhG5iZbDDwhaytdAENPTQ8IO5KMzZsyisX79vxfjRr4AnOa4heDJQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nrJXbqCvKjID9MMtgE317KMHer12zMYvAo7En9hs8u4=;
 b=GbGleVJQT565cF4Osxkf2N4Y7ODe1EaUNHuHn1KBOj5Pv1uQdUeGW0P4cfhKVbV44DEimFhf7WF9k7TKQ5ECXcm8Ipngkt9kvrIzEhO+F5uea86x3HHrparQHJ3Zhtazhham6ViFEjEr7nsEGS0bCvvkHmd4PB7n0f+J0COimg2Noq5rhM/goRLzPgy9r1p3EkAgjlarAdAuNk84636Vq5mS/JN05I98qrnz5wXfT8tWK1Tm6wsGt3JumYyrlPGdcsKH++pay9vzMwhjxoKtNsImTnv7cW59j8LhG04OmfKl2t/JkgEfISu52YaLhaZAJWIW3f7tK6kl9Ck1nMoTcQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by SA3PR11MB894536.namprd11.prod.outlook.com (2603:10b6:806:532::22)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 12:22:19 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%6]) with mapi id 15.21.0731.011; Tue, 22 Dec 2026
 12:22:19 +0000
Message-ID: <c7c2767d-1576-422c-9dec-2c5a2a26872b@intel.com>
Date: Tue, 22 Dec 2026 17:52:09 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v4 1/2] drm/xe/hwmon: Expose platform VR and composite
 temperature
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <soham.purkait@intel.com>, <riana.tauro@intel.com>,
 <mallesh.koujalagi@intel.com>, <ravi.kishore.koppuravuri@intel.com>,
 <sk.anirban@intel.com>
References: <20261221095252.2775507-1-karthik.poosa@intel.com>
 <20261221095252.2775507-2-karthik.poosa@intel.com>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <20261221095252.2775507-2-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0274.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:21d::10) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|SA3PR11MB894536:EE_
X-MS-Office365-Filtering-Correlation-Id: 333c7c31-1f21-40ec-4205-08df602638ff
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|56012099006|261021121427099003|261009223027099003|10067099003|4143699003|11063799006|261028144727099003|261022113327099003|261022105027099003|261102123227099003|261026121527099003|261026140227099003|6133799003|22082099003|18002099003;
X-Microsoft-Antispam-Message-Info: l1tyQkVDhjx1khynV1FLIPjSMd2v8BYaTvC/w7PU05v4Q2+hQWc7N6gF06jfTaNdwHCKELc9thiRwIFWsMK969lBiwRUT6BoAgzb3rgz06pF4OuesikveXgVM/gyedbDJy7uD3QZ2A6Af1aZ1QpEgXR56q+dahW/PHQ7zcyBIVLjGelbrY0bLztaurN9vQgiXzArMsFFZqve0Tb0dIGmrsGx9oN11u8aCXp5Ndf8YXhZ320AJ4o1ybSIPlIX++baKxvPQn0NVmnXC9f6/n8e4eklpjv7FtSVnh4w/z5nS8u6WU5BxiP4yUf+Zr4CKQf2RfUOwHxotKRchQ1fdw/wvBZe8j4euyBN8lZvAAOGw05PTJj1Y+TlMoTrQHF1cPT9JlqH8E40hzzkSZMrtLQK8WHT4c9EObahhBlHgl1IpNCo4DtNZ70HnZQoxUmHGiL6ztr5Kjb+lkrKC5+a7G5VxrW86XXxnNcWnr1AUIS1ZymE1tF4cINwb1HD4Limi+r04v9TYAhWxlTlYvHP8bc1VJh93FOwr4lulgLfdnr58OMMaAOC5kGGwJiBx4AhDNsQ+e5UlgmiiVMmIsQWnq+hhJTEqfOaVMZDmBKFRx2CqnpaqPea+X4MVlvQoJR05QNqxQkompkg2+Nrtyzgv4HI08HJKVBZnVx5apLrCTaHdsc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(56012099006)(261021121427099003)(261009223027099003)(10067099003)(4143699003)(11063799006)(261028144727099003)(261022113327099003)(261022105027099003)(261102123227099003)(261026121527099003)(261026140227099003)(6133799003)(22082099003)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?V0NINGNMZTFXYnpta2xlTVRQTG9MWVVxUnBDRmNrQjZZbkN0TnphZU5FL1or?=
 =?utf-8?B?N3VyZkFxVkx4Q0MrUEdLV2ppa0RWdlZCWDBCdW9mQVVrTFgxVTRwN3VuMVBT?=
 =?utf-8?B?ZnZVOEJRcUczNFhhNC81anZJOHRDb2JBMTl2S1ZXRnBlU1BBTkVmSUZjNmgz?=
 =?utf-8?B?bEJBZWRNMUk2WEZ6MTg0V0tHZUFBQXhheVZ4dnVOTWV4LzdEdHB6OTZIalZH?=
 =?utf-8?B?RUxJQVZaaVVyTU81QktJOWZxMzdlQUQ2VzJjdVBJVnA2UktuNVl2cHYwSUtp?=
 =?utf-8?B?YlRVdGp3TENYck1KN3ZBczlnODJjSklHNzhZWXZ6eUhTYmZDK2FjUWpSQlM4?=
 =?utf-8?B?bmplMGpJMkhkUUR3LzdWZUtHU2JiT001c1NQYS94YzdNa3dkTVBVNXVyUzdZ?=
 =?utf-8?B?VjlNL3padStMM0ROQ2VDY1UrcGx6TitOWXltYnEwcEo5SmQ5a3lLV2NjWGpr?=
 =?utf-8?B?SzBUWW1hQmJBb0R1U1BLbXRjRlNhcWxST0ZEa1lyMnlUL2pTdmtpRU1lcmcx?=
 =?utf-8?B?TVF6aHlFWGFVZHRYaE0yV3libkZOdUpUc2hPbllFb2xZcmZSNUp0TFNiS2lW?=
 =?utf-8?B?TEhDcytBb2tFdHhHRnNNR05ON20xTzk3UDdPQmFMRkY5SGJlYTNpWG9nV1RE?=
 =?utf-8?B?U1pGMjdTU2huak1HYmNlYmdTbkVuSmQyM3lNakFaeXJzUmdjd0JjU0p4SmVp?=
 =?utf-8?B?SVlHRXBxWmhGWFdIakJ1dFFJR3BoazNhWDJoVHh5cDVsUEFpMVdnN3F5bnI1?=
 =?utf-8?B?eExKY2tyMVRsMTh3cTVEeFRsdEhNWlZPZjNmR3MrVGpwd080eEtVQUlmQThH?=
 =?utf-8?B?d3VnajJpMVdBWGxGN0dZSkFPbjIyaXpDRUxrSzVRVlB5Q1g0V09WR05pSjZN?=
 =?utf-8?B?UmpOZjY3dG5VZzRwRjNZcTQxMmhLVFk3ZXI4WGFYV0d5TUxHaXVHQXVLdTVs?=
 =?utf-8?B?emRTZ2RheXRUTktnb3hPZ0o5UkpLWHlCU01RMG9HcmwrSlNUWi9FN1VIZ2ZC?=
 =?utf-8?B?UHRKRjRnZGFEOGN0eFM1Mnd3U0dMdWM0RWMvYW9pd0ZOL25IUjFyZzdxMG1n?=
 =?utf-8?B?WklNd1hYUkc4L0Jaem02bnFBUHQ5L29NRXpKa1pJOXpiZFpDVWVsOFNNNWVO?=
 =?utf-8?B?UGhabWpSc0FDUjdyNHpObm9MSnIyU3FjbkhSNjE2VDJyZ2FGRklZekVCUUwz?=
 =?utf-8?B?UWZ0ZFFSV3dtZ2lHVXZ0aElhaitEN2RTRm9rTGRUM2U2RmtZMnVLYkloT0py?=
 =?utf-8?B?d2ZheHZEMldNaTBXdkFNbXRhSmNWek1DZHUrakZ3am9rVWRRWkVjWVQ5ZzJj?=
 =?utf-8?B?ZU9LZTRlbENFZUxpeEhrSGUxdmwvTDRYaE5ob0FHbkQ4UWltd204SVoyTE5P?=
 =?utf-8?B?Tzl1Z0RZMTJnbDJ5L0pyajhkVjhWdWNzbm9MQ01ocmpSdGMzcUlVdXZ1TTZ4?=
 =?utf-8?B?RFRIb3UvMG1Fb1hyOUIrZlRnZEViVzVRN1lIZTc3TFdEZEFSMEJpdElGcVRl?=
 =?utf-8?B?NHRaUElhRHVWVFdjYi80M0tCUTE3T1NscGdvQ0FFUEVHWERkcW5rcXNod0ZM?=
 =?utf-8?B?SXUyeGZSZ2YrMUlHaTlheURPdndtbDgxbEhJTWRSVkhvL1NYR3dTUHQrRGNS?=
 =?utf-8?B?QkZPNDNMemNBY256eStSNlIwWDI2bEZXV0ZhdDArRkQ1STdGWDBDRTdCUHUr?=
 =?utf-8?B?Rk5VQThyTklUWEZRVkx5T3VzdkJPcU5uakEzUTVDK1lid0FzbytlMlpDRnlu?=
 =?utf-8?B?cW9JaUFxUDlxdE1ETTgwdUdoSXN6OFBOSW9UUGgyRXRuNlFwbkx2c3V5bkNh?=
 =?utf-8?B?QkhaTG1JSWU3SDhhMEY5dHVTeU9XSHJXSnBvQzc1RDVmdmU3SkNkRGtHSXVu?=
 =?utf-8?B?WCtzcEU0Y1I5WlRYRURxL0lRbkVWYzROdXBqQ3ZkTWtldE5xbmRSUm90R01C?=
 =?utf-8?B?SHZpOWQybmJhY3NZVjZGOCszSWE5ZmYxNE9ZVk9ISHE4VnlCODRyN1NRcmw3?=
 =?utf-8?B?RHJNb0FYSkx2Q0NUNi9kZVExOHA1dW9VZThLMGh4S0JPT041b0tJc0h4RFdS?=
 =?utf-8?B?MjQyaGRDbXJ4MUM3U2RGMG4yMnZUdVpOMG5nbzIwcVFSS0FuMVlBcUtzd25m?=
 =?utf-8?B?R0lhb3I1dmFNU29McTJETG93T3RHVHphVytwb21iaEhlVVVVbFdNUFhWbEM5?=
 =?utf-8?B?QUNyYjJ5U1dxZ1Z6VVo5MEkrbDBiNXNtYTZCTVBXTWZ0MVRPUyt4RjA5RzRB?=
 =?utf-8?B?bzBvRnJLanFmSnZwRDBxTXAyS0xkblc4eW1kcjI0MytEclVSemdiT01XK014?=
 =?utf-8?B?Snp3YkxRcWk3MmJLTUlUUXpLZm5qN3BQN1I3d1VrZkcxdWM4YmRpZz09?=
X-Exchange-RoutingPolicyChecked: a2HUG0owjPhAlHckkN69UW3G0580uAHcOcoGWpw8aFFST803tPA3jvjV0u1ZTBN0QNDY1bHtVplk2oYshD6nHTXzmu0ZaY5hwzja7eLD66yp2BhWzibF+DAdcXoO380c711brTxMl7E5gUZlG/nr4Npc4eyaDF3CwN2bI1hM3lviMfjOAbDZUYbiZ4Wu9yUIUp4f7HV2u6nCj0NzROWdQgheJ+DUdnLlydPiaTE70O2Pmuj6yHwQmCwW0bloSr/LD7ZblVYL1KukLnmuUB0/a1/TJ004qR/AYo6t7MmHZIfCyj3x7H9hbr05jexuUsHm0uJPAzvWLiSxmppk05ZLOg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 333c7c31-1f21-40ec-4205-08df602638ff
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 12:22:19.2152 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cMUKPTzX92JWikBSo4Ue5Qm3HLal3nezypT1SHu2ACTd8KdPrBXJ4/LzDMxWCLUuEgjHL7FiNxf/GybT1jfc/Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB894536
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 21-12-2026 15:22, Karthik Poosa wrote:
> Expose temperatures of platform voltage regulators VR 0-3 and composite
> temperature, read from PMT telemetry, as temp86_input to temp90_input
> with labels vr_0 to vr_3 and composite.
> Channels are placed after the VRAM channels to keep the existing
> temperature channel numbering unchanged.
>
> Only input and label are exposed; critical and emergency limits are not.
>
> Supported only on CRI, not on VFs.
>
> Reviewed-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>
> v2:
>   - Add missing PMT sample offset of composite temperature. (Rodrigo)
>   - Change KernelVersion to 7.6 in hwmon documentation. (Rodrigo)
>   - Changed warning log to debug. (Rodrigo)
>   - Add a debug log for unsupported PMT temperature channels.
>
> v3: Rebase.
>
> v4:
>   - Remove a debug log. (Rodrigo)
>   - Improve grammar in Xe hwmon documentation. (Rodrigo)
>
>   .../ABI/testing/sysfs-driver-intel-xe-hwmon   | 19 +++++
>   drivers/gpu/drm/xe/xe_hwmon.c                 | 74 +++++++++++++++++++
>   drivers/gpu/drm/xe/xe_vsec.c                  |  5 ++
>   drivers/gpu/drm/xe/xe_vsec.h                  | 10 +++
>   4 files changed, 108 insertions(+)
>
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> index 81c0c8217d4a..255904586443 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-hwmon
> @@ -235,6 +235,25 @@ Description:	RO. VRAM channel temperature in millidegree Celsius.
>   
>   		Only supported for particular Intel Xe graphics platforms.
>   
> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_input
> +Date:		December 2026
> +KernelVersion:	7.6
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:	RO. Platform voltage regulator (VR 0-3) and composite
> +		temperature respectively in millidegree Celsius.
> +
> +		Only supported for particular Intel Xe graphics platforms.
> +
> +What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/temp[86-90]_label
> +Date:		December 2026
> +KernelVersion:	7.6
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:	RO. Labels of the platform voltage regulator and composite
> +		temperature channels: "vr_0", "vr_1", "vr_2", "vr_3" or
> +		"composite" for temp86 to temp90 respectively.
> +
> +		Only supported for particular Intel Xe graphics platforms.
> +
>   What:		/sys/bus/pci/drivers/xe/.../hwmon/hwmon<i>/fan1_input
>   Date:		March 2025
>   KernelVersion:	6.16
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 30b2cbe9ec7a..cba1e4e22b3a 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -58,6 +58,11 @@ enum xe_hwmon_channel {
>   	CHANNEL_VRAM_N,
>   	/* Compile-time upper bound; actual channel count is hwmon->temp.vram_count */
>   	CHANNEL_VRAM_N_MAX = CHANNEL_VRAM_N + MAX_VRAM_CHANNELS - 1,
> +	CHANNEL_VR_0,
> +	CHANNEL_VR_1,
> +	CHANNEL_VR_2,
> +	CHANNEL_VR_3,
> +	CHANNEL_COMPOSITE,
>   	CHANNEL_MAX,
>   };
>   
> @@ -1055,6 +1060,7 @@ static const u32 hwmon_temp_config[CHANNEL_MAX + 1] = {
>   					 HWMON_T_INPUT | HWMON_T_LABEL,
>   	[CHANNEL_VRAM_N ... CHANNEL_VRAM_N_MAX] = HWMON_T_CRIT | HWMON_T_EMERGENCY |
>   							 HWMON_T_INPUT | HWMON_T_LABEL,
> +	[CHANNEL_VR_0 ... CHANNEL_COMPOSITE] = HWMON_T_INPUT | HWMON_T_LABEL,
>   	[CHANNEL_MAX] = 0, /* hwmon config terminator */
>   };
>   
> @@ -1080,6 +1086,8 @@ static const struct hwmon_channel_info * const hwmon_info[] = {
>   	NULL
>   };
>   
> +static int xe_hwmon_temperature_decode(u32 reg_val, long *temperature);
> +
>   static int xe_hwmon_pcode_read_thermal_info(struct xe_hwmon *hwmon)
>   {
>   	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
> @@ -1171,6 +1179,57 @@ static u8 xe_hwmon_pcie_temp_index(const struct xe_hwmon *hwmon)
>   	return TEMP_INDEX_PCIE;
>   }
>   
> +/* Platform VR temperature from PMT in IEEE 754 format. */
> +static int get_pmt_temp(struct xe_hwmon *hwmon, int channel, long *val)
> +{
> +	enum xe_pmt_sample sample;
> +	u64 pmt_val;
> +	long temperature;
> +	int ret;
> +
> +	if (IS_SRIOV_VF(hwmon->xe) || hwmon->xe->info.platform != XE_CRESCENTISLAND)
> +		return -EOPNOTSUPP;
> +
> +	switch (channel) {
> +	case CHANNEL_VR_0:
> +		sample = XE_PMT_VR_TEMP_0;
> +		break;
> +	case CHANNEL_VR_1:
> +		sample = XE_PMT_VR_TEMP_1;
> +		break;
> +	case CHANNEL_VR_2:
> +		sample = XE_PMT_VR_TEMP_2;
> +		break;
> +	case CHANNEL_VR_3:
> +		sample = XE_PMT_VR_TEMP_3;
> +		break;
> +	case CHANNEL_COMPOSITE:
> +		sample = XE_PMT_COMPOSITE_TEMP;
> +		break;
> +	default:
> +		xe_dbg(hwmon->xe, "Unsupported temperature channel of PMT: %d\n", channel);
> +		return -EOPNOTSUPP;
> +	}
> +
> +	ret = xe_pmt_read_sample(hwmon->xe, sample, &pmt_val);
> +	if (ret) {
> +		xe_dbg(hwmon->xe, "PMT temp read failed: %d, channel %d\n", ret, channel);
> +		return ret;
> +	}
> +
> +	if (mmio_temp_valid(hwmon, (u32)pmt_val) &&
> +	    !xe_hwmon_temperature_decode((u32)pmt_val, &temperature)) {
> +		if (val)
> +			*val = temperature;
> +	} else {
> +		if (val)
> +			*val = 0;
> +		return -ENODATA;
> +	}
> +
> +	return 0;
> +}
> +
>   static int get_mc_temp(struct xe_hwmon *hwmon, long *val)
>   {
>   	struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
> @@ -2024,6 +2083,8 @@ static bool xe_hwmon_temp_probe(struct xe_hwmon *hwmon, int channel)
>   		return hwmon->temp.count && !get_mc_temp(hwmon, NULL);
>   	case CHANNEL_PCIE:
>   		return hwmon->temp.count && !get_pcie_temp(hwmon, NULL);
> +	case CHANNEL_VR_0...CHANNEL_COMPOSITE:
> +		return !get_pmt_temp(hwmon, channel, NULL);

This will block the probe until late binding is done. I think channel 
availability can be decided from the cri_punit table entries instead.

Thanks,
Badal

>   	default:
>   		return false;
>   	}
> @@ -2104,6 +2165,7 @@ xe_hwmon_temp_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>   		case CHANNEL_MCTRL:
>   		case CHANNEL_PCIE:
>   		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
> +		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
>   			return hwmon->temp.available[channel] ? 0444 : 0;
>   		default:
>   			return 0;
> @@ -2190,6 +2252,8 @@ xe_hwmon_temp_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>   			return get_mc_temp(hwmon, val);
>   		case CHANNEL_PCIE:
>   			return get_pcie_temp(hwmon, val);
> +		case CHANNEL_VR_0...CHANNEL_COMPOSITE:
> +			return get_pmt_temp(hwmon, channel, val);
>   		case CHANNEL_PKG:
>   		case CHANNEL_VRAM:
>   		case CHANNEL_VRAM_N...CHANNEL_VRAM_N_MAX:
> @@ -2888,6 +2952,16 @@ static int xe_hwmon_read_label(struct device *dev,
>   			*str = "mctrl";
>   		else if (channel == CHANNEL_PCIE)
>   			*str = "pcie";
> +		else if (channel == CHANNEL_VR_0)
> +			*str = "vr_0";
> +		else if (channel == CHANNEL_VR_1)
> +			*str = "vr_1";
> +		else if (channel == CHANNEL_VR_2)
> +			*str = "vr_2";
> +		else if (channel == CHANNEL_VR_3)
> +			*str = "vr_3";
> +		else if (channel == CHANNEL_COMPOSITE)
> +			*str = "composite";
>   		else if (in_range(channel, CHANNEL_VRAM_N, hwmon->temp.vram_count))
>   			*str = hwmon->temp.vram_label[channel - CHANNEL_VRAM_N];
>   		else
> diff --git a/drivers/gpu/drm/xe/xe_vsec.c b/drivers/gpu/drm/xe/xe_vsec.c
> index ae545d97fe06..c5c6e336de34 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.c
> +++ b/drivers/gpu/drm/xe/xe_vsec.c
> @@ -885,6 +885,11 @@ static const struct xe_pmt_sample_def cri_punit[XE_PMT_SAMPLE_COUNT] = {
>   	[XE_PMT_PCIE_LINK_L0_RESIDENCY]		= XE_PMT_SAMPLE(110, 64, 0, 63),
>   	[XE_PMT_PCIE_LINK_L1_RESIDENCY]		= XE_PMT_SAMPLE(111, 64, 0, 63),
>   	[XE_PMT_PCIE_LINK_L1_2_RESIDENCY]	= XE_PMT_SAMPLE(112, 64, 0, 63),
> +	[XE_PMT_VR_TEMP_0]			= XE_PMT_SAMPLE(28, 32, 0, 31),
> +	[XE_PMT_VR_TEMP_1]			= XE_PMT_SAMPLE(28, 32, 32, 63),
> +	[XE_PMT_VR_TEMP_2]			= XE_PMT_SAMPLE(29, 32, 0, 31),
> +	[XE_PMT_VR_TEMP_3]			= XE_PMT_SAMPLE(29, 32, 32, 63),
> +	[XE_PMT_COMPOSITE_TEMP]			= XE_PMT_SAMPLE(34, 32, 0, 31),
>   };
>   
>   static const struct {
> diff --git a/drivers/gpu/drm/xe/xe_vsec.h b/drivers/gpu/drm/xe/xe_vsec.h
> index bc37e5f0dbda..17b72441855e 100644
> --- a/drivers/gpu/drm/xe/xe_vsec.h
> +++ b/drivers/gpu/drm/xe/xe_vsec.h
> @@ -27,6 +27,11 @@ struct xe_device;
>    * @XE_PMT_PCIE_LINK_L0_RESIDENCY: PCIe link L0 residency
>    * @XE_PMT_PCIE_LINK_L1_RESIDENCY: PCIe link L1 residency
>    * @XE_PMT_PCIE_LINK_L1_2_RESIDENCY: PCIe link L1.2 residency
> + * @XE_PMT_VR_TEMP_0: VR temperature 0
> + * @XE_PMT_VR_TEMP_1: VR temperature 1
> + * @XE_PMT_VR_TEMP_2: VR temperature 2
> + * @XE_PMT_VR_TEMP_3: VR temperature 3
> + * @XE_PMT_COMPOSITE_TEMP: composite temperature
>    * @XE_PMT_SAMPLE_COUNT: number of samples
>    *
>    * Each sample is XE_PMT_ and its name in the PMT definition of the PUNIT
> @@ -49,6 +54,11 @@ enum xe_pmt_sample {
>   	XE_PMT_PCIE_LINK_L0_RESIDENCY,
>   	XE_PMT_PCIE_LINK_L1_RESIDENCY,
>   	XE_PMT_PCIE_LINK_L1_2_RESIDENCY,
> +	XE_PMT_VR_TEMP_0,
> +	XE_PMT_VR_TEMP_1,
> +	XE_PMT_VR_TEMP_2,
> +	XE_PMT_VR_TEMP_3,
> +	XE_PMT_COMPOSITE_TEMP,
>   	XE_PMT_SAMPLE_COUNT,
>   };
>   
