Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CAE4B606A684
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 19:15:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TYYb03Qn
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8521910EAE0;
	Thu,  3 Dec 2026 19:15:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2B54510EAE0
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 19:15:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796325311; x=1827861311;
 h=from:to:cc:subject:date:message-id:references:
 in-reply-to:content-id:content-transfer-encoding: mime-version;
 bh=245RUAS53s2KXcnCvA9Dc1/WHKjRsq/lUKGaE/80LpA=;
 b=TYYb03Qn/xTNVqeiBOo5MdhEPLelSbL0QoE8Pwm2b8ga+zJXREggsMuY
 Ykj8Dh1BCx0NkvqDpDdRrsBYvzzxWh9cfmd3W9NgYXQKUMHevIhAYA5Tw
 CUd0C4Gkw6C9IXL0puokGCcfNYNOxNGKZ34eiO9M6pzplkvFLSc8Cut7M
 phql7yrWrqygZ8CZwtZ37UF+tp8NeQ8432hWf1u0Bh5UgkAVrtx0tkTio
 34YxsepeIcQ+0rqto/i2vrxl+ZjkAJsdApH2/paEPhrcSW2crAsn1W8DK
 qfV7UAFZCA3XRSDikZCg2Yv5RoPkU2EIq7odzQMaYK86JHtr2TsKV/NT6 g==;
X-CSE-ConnectionGUID: OvawMkrNSzCaDBMf76ow1A==
X-CSE-MsgGUID: tqYjEgk0SGKfIJCtKcADxg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5203869"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5203869"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 11:15:09 -0800
X-CSE-ConnectionGUID: TCAbU1/GSaGrkcsH9iMJAw==
X-CSE-MsgGUID: dbeuAc/tTJyt85SHiZevcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14058212"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 11:15:09 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 11:15:08 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 11:15:08 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.63) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 11:15:07 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Y+POKdCisAsMxUwBV9irqstTvrAFPp7451abB8E6tW4b/azfXlBhWmWV24QoY0ihEPSzgfqRDxCcaE2GzkZ/hRtKjGXfPwD5MZF1apitw4Hr/YXygEsEfITixiYADG3Tl5kpCMefaGL0q7ADmB+VTRZDur0Gq7CGbUbc9V5JI8SlY+3buS70nVyE/9qkKvXgpig3vB5bJZ2jwCIbHzWyoYRXv6i2lL/SH1aK6Orq5Z3AIwukzvumWiDhhbDmglZciynvx/oAM+XkEYn4n8f1qdfROsNIGuXY5GfqLwJsik3/+LDTRUmIc8s7NhdL4HPephSaYTKP6SZFedJANv4NTg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=245RUAS53s2KXcnCvA9Dc1/WHKjRsq/lUKGaE/80LpA=;
 b=oXGeIKhP+bG4UZVYcQ/YUCBwJ07LrZHdOXxILnRONzIe9bjMypAkXQqV52vAXvPUPkrMPMKga33U8OQGST7HLHlB0Fd2UlEmoUM1Ec6S0/DvSNta5GPJyehiS8ON6r2R1qcbLDd3z9Sp8ugA3myl4DfBu/PQ1oJJijAOx07FCT86yVZCHBM7qSaUzGuaATVSqwk8SQlPOzCsEmZmlZilKvJOV1CWlb2qXDAxV7pFsPItpYAQ4s+U/3SZYhYOy4AfEqfz/60uSgII0aZ0aOepAN2yNejUxRWU3bv1CyN7Q6rqKNfqD1nlMpBSCMH/W8cgpUa7dS7sx1Pde1rXPVyG/A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 (2603:10b6:170:10a::16) by DM4PR11MB7351.namprd11.prod.outlook.com
 (2603:10b6:8:104::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Thu, 3 Dec
 2026 19:14:59 +0000
Received: from AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b]) by AT6PR11MB072844.namprd11.prod.outlook.com
 ([fe80::520a:561:ace1:e64b%6]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 19:14:59 +0000
From: "Summers, Stuart" <stuart.summers@intel.com>
To: "Summers, Stuart" <stuart.summers@intel.com>
CC: "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>, "Yang, 
 Fei" <fei.yang@intel.com>, "Vivi, Rodrigo" <rodrigo.vivi@intel.com>, "Roper,
 Matthew D" <matthew.d.roper@intel.com>, "Vijay, Anoop C"
 <anoop.c.vijay@intel.com>, "Tauro, Riana" <riana.tauro@intel.com>,
 "thomas.hellstrom@linux.intel.com" <thomas.hellstrom@linux.intel.com>, "Teres
 Alexis, Alan Previn" <alan.previn.teres.alexis@intel.com>
Subject: Re: [PATCH 0/2] Work around 52-bit limitation in CRI media
Thread-Topic: [PATCH 0/2] Work around 52-bit limitation in CRI media
Thread-Index: AQHdg1naGXmvoOuAZE6cBaFqLEsRX7dLrneA
Date: Thu, 3 Dec 2026 19:14:59 +0000
Message-ID: <0d804083f477f2d85ff16270ab8157ab2466c2e8.camel@intel.com>
References: <20261203190926.249488-4-stuart.summers@intel.com>
In-Reply-To: <20261203190926.249488-4-stuart.summers@intel.com>
Accept-Language: en-US
Content-Language: en-US
X-MS-Has-Attach: 
X-MS-TNEF-Correlator: 
user-agent: Evolution 3.44.4-0ubuntu2 
authentication-results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
x-ms-publictraffictype: Email
x-ms-traffictypediagnostic: AT6PR11MB072844:EE_|DM4PR11MB7351:EE_
x-ms-office365-filtering-correlation-id: 97742b8f-bda1-488a-6aa8-08df5171b962
x-ms-exchange-senderadcheck: 1
x-ms-exchange-antispam-relay: 0
x-microsoft-antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|261026140227099003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026121527099003|38070700021|261021123027099003|56012099006|11063799006|10067099003|261009223027099003|18002099003|22082099003|6133799003;
x-microsoft-antispam-message-info: fLjpkReN1a45q0DR9nYvuvTex1251LuBmoRT6OgABr8LiADHqBRX/CzTuOZjhBCFYVE0kzRFRcffPMkgBDgf2+92/nwRgfgzNIGxW7J0BsH0mk7JIs8O/VtskKt7g4QxMHoNu8/QHnVXEvfg7cFeNSLnilPoDEBOO5iU+vq7fqO3WBL9ysoEOWVZkVQ5BFs1bupW+nDrqi+7eChx8/IM4TaGgzlkWGlHs7Rt37rkJuqUw8OyLrMCLxGGJYaZhN1odabvac6RX7TuIYuImZhVTkNeSE3re01u1NaJ1+eS+H3g4B34WoiX9MMp39Swa1XZnVTxqluAAfJ+Un2RUXfh2CbaQNDestGEla69DqoMRvwQolWT/d7O3LUo6Vmmzq9RElHF/xozGT9/DmbkETHYE0T57aOyIF5Fog7a/JpXvrsU6ByV2rgDKEltZEvJnkhao9u5aACpv87coVXa7qf5aE9ymZDKZftNlgoIWrXxmEnMSeFBA9dt65BIBMxpddPqV5vTosmnt4fwawseJdc9iwZkyRCxzovkyz9xONa1QfIaotNbVNqLogkmZl6WRWIHROgCPKkSW0uD9aUrETYDtvIPHy2Y7OWuUSjrrbe75gUjef9kgBj3VNaGg9IcZrnJWv311x4no4Ocyx/RIMjap0lfu5JS600sBvsetUDhENA=
x-forefront-antispam-report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:AT6PR11MB072844.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(261026140227099003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026121527099003)(38070700021)(261021123027099003)(56012099006)(11063799006)(10067099003)(261009223027099003)(18002099003)(22082099003)(6133799003);
 DIR:OUT; SFP:1101; 
x-ms-exchange-antispam-messagedata-chunkcount: 1
x-ms-exchange-antispam-messagedata-0: =?utf-8?B?ejM1bGVibTVyT2crRHcyL2VRMVR5YlQ2MWg2d0prbTZBTi93ZE5WMzR2aWpy?=
 =?utf-8?B?R1lQTEZnQ2h6VFF2R0NENG5SM2U4OVlNSWxWN3dNQlFuOXo5Z05XZmNJS0Jx?=
 =?utf-8?B?Vmk1ZHI5NWlLQzI5Mkk0ZlRXeFpURU9seTQ1L1Y5LytaUmw2SkNaY0JqVSt3?=
 =?utf-8?B?UVY2OUV6UTdkd0luSkY1NWhIQmJoaEZ0SXFwcjhWVGNXQW9CaUtoRmpFVFNn?=
 =?utf-8?B?VjJkYm51TXo1NWZBeXlKTTBnd0V6cERMT3hSNzduVWFybDVhd0w3alZ4QzRt?=
 =?utf-8?B?Y1VnZmwrRjBucnEyZmgzdllIZC93TE1uNlVSMVdQV3FTMDlrd1p4S1hxWFZQ?=
 =?utf-8?B?MXp6cGtpY3NYRndBMkZWR0FSRkV5TXhSZWhlWE5qam1WMDh6SlVYSmRNZkx1?=
 =?utf-8?B?OGRMZC9oTnM2YkZxYldYUDdhbms4M0ZFaDZVSzFTTGFVN0FVZHJVMEpLdUhx?=
 =?utf-8?B?WGJDazVjNVU2WWhDQkJENWZ3RlNzQXl0aEszUGlLNFNEQ0NvMU1vN1ZBKzZ6?=
 =?utf-8?B?Wk15OHIrdFRoZDY3RzgzZnZNRWVIUnlwUHBXVnVzaDY1NDY0bGNCdnhiT1Ja?=
 =?utf-8?B?Rnphd0E1Wk5Ec0lnSDF4eER6QkJ6SW1TL0crNlQveFUyZ3FLZEZYWi9RTnVl?=
 =?utf-8?B?NHVmcXhPMlZTenFtdGJxRHNYYmVlNEl0S0ZxK0U0VG0yQWJxUTNiUGhROVIw?=
 =?utf-8?B?ZzhLSE5BUWlxcnlMdTl3ZnhJOVg0V3JmbDdldGczWS95dFVuaUdreDVtbXFz?=
 =?utf-8?B?R3VpdFVYV2VENmx1aXJMaXRZYzlVdXdPcGNNN092aHlnNnpYdlZ5NjVIaVh2?=
 =?utf-8?B?ZEZyWlIrT2tZUHVBWFJITTlKQjVvNHU1cFl4WlFzNHl2TVFOV2JTZkJRb2xl?=
 =?utf-8?B?Q1VhcklMQjBqUkpKeC96eS9KSVhaNkNuOHVDZnNSdllUUEx1K21aTGJUU2Y1?=
 =?utf-8?B?N2I5d2J1L0tpQ3pOZGNVQW9kdE5RWjF3QW5td2Z3ekd3a1MvWkFDKzE3UWpm?=
 =?utf-8?B?UFcrb0dBbVowaUdDYXVleGFGZ3I0S2psWE02Z0p2S1RTckJvTUJyV2k0b2Qw?=
 =?utf-8?B?L1M5UTlxSEgwaGU3dHFVME5ZaWgzM3k5bVlITjljbUtJQ3ZlampDZ1hqZ1dT?=
 =?utf-8?B?ME54V2J4SzlnSjFDWm1xa09PTytlbC9FbE90SXhqSy91YldUMlNlZjdwcStk?=
 =?utf-8?B?eitFMS9DajlMcEsyclp6UStJNUlOMjFXYitSVFBTTTJ5Umd5U2lVR2RBcCtw?=
 =?utf-8?B?eWNLN29IWEYwSXl6OUMxdzl3SWlOUVM1YTFSK0RpalAvd3VYaVZmbCtQa1Fy?=
 =?utf-8?B?WWF5NTIxT1lsdDlmclVOM3ZBTzZzcFY0WFh2b2Rzems0NHgyOVZIamk0ekRH?=
 =?utf-8?B?eEM4UWNoRjNrbTg3bzBLNXA4cUF0N0FZa2JreGlJS2hRMDNLeWRlVTR4aFpT?=
 =?utf-8?B?Q0EvZmJySFQxQVdpMWZrbngyTENVQ1FhSytYUUpKV2xUUCs0WnY1MGFvZlYw?=
 =?utf-8?B?ZHFMZHNQRWZBekpZR0VwNWhZVjBtcC9rR1BEbVd5Ym4yUDZNS2ZMVjJ5RFRK?=
 =?utf-8?B?WmN0Q01jSkEvZE5pOHNOZTVQYVI5bWE0bkxuNm1zQWw1SkNDOG1STlZPTDc3?=
 =?utf-8?B?djIvQ2htaTlsc0RhcWtYeDIwdXBEdm50OGhsYlkzaWg5VFprMVhDKzZleGpX?=
 =?utf-8?B?Y3ZPM3NPZ0dMVFEybWFsMFQremRBNzc3RDBaWDlSbFRKTmxScDNRNG02N0dw?=
 =?utf-8?B?VTYxZWRIK1MvMDRqcEo0UnUyTEkxVUR4MGYyRXVmWmtsQ1RhbVhJMTVTSUE1?=
 =?utf-8?B?Yit1TUhnMUdjaE05S3pBNUhhRnFjOEFzUUk0TjBuVER5b0QvM2UrVHduVmNW?=
 =?utf-8?B?dFdONUNTbnJZOVcxTysyVG5ZUHJjeGFaYUpQUHljd0RlMHFiRGdVWW53YWk4?=
 =?utf-8?B?RXgySHI2aDhNQXJSWjZzYUQzbnhRQjgxSVdLenRUVkRsYk81WnYwZzhQK3lI?=
 =?utf-8?B?MGc2eEFyQkhwVG9TbmVlWlZaaDlQdWZQQW9adXhOZkNuVWFkNEFzN3JhTDdj?=
 =?utf-8?B?cWhJelh4NHFZZzVrK1BCTFY4NUl2YWJtWGhhZ0FvVnJEdkVSMXo4enJiNWky?=
 =?utf-8?B?VTRTeFNtZVhwYWx5T3VxdUhjcURqOFh4aTdUK0NqRjF0Z25nVkZvRGg1RzYv?=
 =?utf-8?B?aGU5NGcyYk05eHhWbVNHOUp0K3JFZkRDTHdOYklHUDFYelN0cHViU0JmR2cw?=
 =?utf-8?B?cjZVKzg5V1FDQzlTMURJcGg0VW5vWExRTURkVGFZWjhjNmJNVXYvMllST3BC?=
 =?utf-8?B?T0EzZU1hdXdQWEl5anNsbWx3ckViZHRuSVNGbjFXdVkweUNLeU5mNXAzSE1S?=
 =?utf-8?Q?tT87SubSRlZ6+qYg=3D?=
Content-Type: text/plain; charset="utf-8"
Content-ID: <907AA30D4F514344940E522791AFAE96@namprd11.prod.outlook.com>
Content-Transfer-Encoding: base64
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Exchange-RoutingPolicyChecked: ZZdBL5Dd1rnMTHOhP6L4IGYihZ9IMI2BDMkTeGlj+zC3It+hg5IyTkVDdRdRinzBvi7oX1Prf6FmTpX5Hr9q8qjrwQCMkEkEHrCmveO9FnKvRX9lCAnr+zwb5VvWjOqv91Hn2B1IJuOsClpGQfjbCGnALTDaJ0SpCByuwRDQRS8ItsMWiYEroGkdRLkmolsTePQzr05+19Ch8nYyTVMYHqhZxB4j5nj3kvjvfhIMjN/Z/GyIastPMj0EvSM9ggyxe0zmfm/Uvcpl7Z7G4zEyhrkFd1mDmL64ud6pz8+20f4hGLm80+dY7T/iqiS/NA7JUo0ZV7qLlLp/fk4BW7UKww==
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-AuthSource: AT6PR11MB072844.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-Network-Message-Id: 97742b8f-bda1-488a-6aa8-08df5171b962
X-MS-Exchange-CrossTenant-originalarrivaltime: 03 Dec 2026 19:14:59.3223 (UTC)
X-MS-Exchange-CrossTenant-fromentityheader: Hosted
X-MS-Exchange-CrossTenant-id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-mailboxtype: HOSTED
X-MS-Exchange-CrossTenant-userprincipalname: EULzvLlnYuOP8xhdRhcgBUND9Ben+rCoIUdzjxeEVJHllDslPtQtnIjTclWxZtEf+89GHHwdjWiGsHEdHCWEDMYE4NjXp0HQ2ODNznioebg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB7351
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
X-Spam-Status: No, score=-10.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

T24gVGh1LCAyMDI2LTEyLTAzIGF0IDE5OjA5ICswMDAwLCBTdHVhcnQgU3VtbWVycyB3cm90ZToN
Cj4gSW5kaXZpZHVhbCBjb21taXRzIGhhdmUgdGhlIGRldGFpbCBvZiB0aGUgd29ya2Fyb3VuZC4g
RXNzZW50aWFsbHkNCj4gd2UgYXJlIG5vdyBkaXNhYmxpbmcgbWVkaWEgYnkgZGVmYXVsdCB0byBn
aXZlIGEgbW9yZSBjb25zaXN0ZW50DQo+IHVzZXIgZXhwZXJpZW5jZSBmb3IgQ1JJIGdpdmVuIHRo
YXQgbWVkaWEgY2FuIG9ubHkgYmUgdXNlZCBpbg0KPiBzcGVjaWZpYyBjb25maWd1cmF0aW9ucy4g
VG8gZW5hYmxlLCB0aGVyZSBpcyBjZXJ0YWluIGNyaXRlcmlhDQo+IHRoYXQgbXVzdCBiZSBtZXQs
IGJ1dCBlc3NlbnRpYWxseSB0aGlzIG1lYW5zIGhvc3QgYWRkcmVzc2VzIGFib3ZlDQo+IDQ2IGJp
dHMgbXVzdCBiZSB0cmFuc2xhdGVkIGRvd24gdG8gd2l0aGluIDQ2IGJpdHMgYmVmb3JlIGJlaW5n
DQo+IHNlbnQgaW50byB0aGUgbWVkaWEgSVAuIElmIHRoZSBLTUQgY2Fubm90IGd1YXJhbnRlZSB0
aGlzLCBtZWRpYQ0KPiBpcyBkaXNhYmxlZC4NCj4gDQo+IEkgaGFkIHN1Ym1pdHRlZCBhIHZlcnNp
b24gb2YgdGhpcyBzZXJpZXMgYWxyZWFkeSB3aGljaCBoYWQNCj4gc29tZSBleHRyYSBwcmVsaW1p
bmlhcnkgcGF0Y2hlcyAod2hpY2ggaGF2ZSBub3cgYmVlbiBtZXJnZWQpDQo+IGFuZCBzb21lIHBh
dGNoZXMgSSB3YXMgdXNpbmcgZm9yIGRlYnVnLiBGb3Igc29tZSByZWFzb24gcGF0Y2h3b3Jrcw0K
PiBpc24ndCB3b3JraW5nIGZvciBtZS4gVGhpcyBzZXJpZXMganVzdCB0YWtlcyB0aGUgbW9zdCBj
cml0aWNhbA0KPiBwYXRjaGVzIGZvciB0aGUgd29ya2Fyb3VuZC4gVGhlIGZvci1kZWJ1ZyBwYXRj
aGVzIGZyb20gdGhhdA0KPiBvdGhlciBzZXJpZXMgSSdsbCBzdWJtaXQgYW5kIHJldmlldyBzZXBh
cmF0ZWx5Lg0KPiANCj4gSSB0ZXN0ZWQgdGhpcyBvbiBhIFhlb24gYmFzZWQgQ1JJIHRoYXQgd2Fz
IHNlZWluZyB0aGUgb3JpZ2luYWwNCj4gaXNzdWUgYW5kIGNvbmZpcm1lZCB0aGlzIGlzIG5vIGxv
bmdlciBwcmVzZW50IHdpdGggdGhlIHdvcmthcm91bmQNCj4gYW5kIHRoZSBhcHByb3ByaWF0ZSBj
aGFuZ2VzIGluIHRoZSBJRldJLg0KDQpPayBwYXRjaHdvcmtzIGlzIGZpbmFsbHkgbG9hZGluZyBm
b3IgbWUuLi4NCg0KaHR0cHM6Ly9wYXRjaHdvcmsuZnJlZWRlc2t0b3Aub3JnL3Nlcmllcy8xNzkx
NzMvDQogLSB0aGlzIHdhcyBteSBvcmlnaW5hbCBzZXJpZXMgZm9yIHRoaXMganVzdCB0byBnZXQg
dGVzdGluZyBpbg0KDQpodHRwczovL3BhdGNod29yay5mcmVlZGVza3RvcC5vcmcvc2VyaWVzLzE4
MDExMC8NCiAtIHRoZXNlIHdlcmUgc29tZSBwcmVsaW1pbmFyeSByZWZhY3RvcmluZyBwYXRjaGVz
IG5lZWRlZCBmb3IgdGhpcw0KDQpUaGFua3MsDQpTdHVhcnQNCg0KPiANCj4gU3R1YXJ0IFN1bW1l
cnMgKDIpOg0KPiDCoCBkcm0veGU6IEFkZCBlbmFibGVfbWVkaWEgbW9kdWxlIHBhcmFtZXRlcg0K
PiDCoCBkcm0veGU6IFdvcmsgYXJvdW5kIG1lZGlhIDUyLWJpdCBsaW1pdGF0aW9uIG9uIENSSQ0K
PiANCj4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfY29uZmlnZnMuY8KgwqDCoMKgwqDCoMKgwqDC
oMKgwqDCoMKgIHzCoMKgIDMgKw0KPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9kZWZhdWx0cy5o
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgwqAgMSArDQo+IMKgZHJpdmVycy9ncHUvZHJt
L3hlL3hlX2RldmljZS5jwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzCoCAyNCArKysN
Cj4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfZGV2aWNlLmjCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqAgfMKgwqAgMSArDQo+IMKgZHJpdmVycy9ncHUvZHJtL3hlL3hlX2RldmljZV90eXBl
cy5owqDCoMKgwqDCoMKgwqDCoMKgIHzCoMKgIDIgKw0KPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94
ZV9kZXZpY2Vfd2Ffb29iLnJ1bGVzwqDCoMKgwqAgfMKgwqAgMSArDQo+IMKgZHJpdmVycy9ncHUv
ZHJtL3hlL3hlX21vZHVsZS5jwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgIHzCoMKgIDcg
Kw0KPiDCoGRyaXZlcnMvZ3B1L2RybS94ZS94ZV9tb2R1bGUuaMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoMKgwqDCoCB8wqDCoCAxICsNCj4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfcGNpLmPCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqAgfMKgIDcxICsrKysrKystDQo+IMKgZHJp
dmVycy9ncHUvZHJtL3hlL3hlX3BtLmPCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKg
wqDCoCB8wqDCoCA0ICsNCj4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfc3lzY3RybC5jwqDCoMKg
wqDCoMKgwqDCoMKgwqDCoMKgwqDCoCB8IDE2Ng0KPiArKysrKysrKysrKysrKysrKysNCj4gwqBk
cml2ZXJzL2dwdS9kcm0veGUveGVfc3lzY3RybC5owqDCoMKgwqDCoMKgwqDCoMKgwqDCoMKgwqDC
oCB8wqDCoCAyICsNCj4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfc3lzY3RybF9tYWlsYm94X3R5
cGVzLmggfMKgIDM0ICsrKysNCj4gwqBkcml2ZXJzL2dwdS9kcm0veGUveGVfc3lzY3RybF90eXBl
cy5owqDCoMKgwqDCoMKgwqDCoCB8wqDCoCA2ICsNCj4gwqAxNCBmaWxlcyBjaGFuZ2VkLCAzMjAg
aW5zZXJ0aW9ucygrKSwgMyBkZWxldGlvbnMoLSkNCj4gDQoNCg==
