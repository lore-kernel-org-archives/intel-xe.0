Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE2B6606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 06:54:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ArioxR28
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6B8D810E26F;
	Thu,  3 Dec 2026 06:53:57 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 124C010E26F
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 06:53:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796280832; x=1827816832;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=JCtsX7HTEySy1bZvu6gfJK/sWcgFLFfLYc8IVGKM+bI=;
 b=ArioxR28jfWFE9rD+MYfHQjHRemnSKwh3nDD4s029g27N4+XZzWoPO8h
 sryFwvQog2g6ZGWznmJi8rO40TdSCJaOqnlO2/pxEjpl1TfFLNHoyomXK
 EEAtdtNRcUXqDDCp0lqA44iKwM3TlEGYe6canI/hAVqNbdT2gzExL6rlX
 xjU+E8uxrg0Fnz1BMmGxFWsdls0QXsqMdK8P3bfkHOynIC3Jezvwva4ag
 xyKWVRy72Bx4Opz3MzKKbMIKVxQJq31kkepsh2xP4CRFgcfWMlF3sSgU5
 6BmXxtQQJLOI9kfPRkkfNBEYE9sIb2NsVeyO7vOnCasIlWg0azXkIVe04 w==;
X-CSE-ConnectionGUID: Qx0qHqlXRNKlvBswS8QUsA==
X-CSE-MsgGUID: ATK3Kn+FQ/mqJAa+V076eQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5134878"
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; 
   d="scan'208";a="5134878"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:53:51 -0800
X-CSE-ConnectionGUID: K3zgUUiSSeiFo4dEwSMI+g==
X-CSE-MsgGUID: zHxM8iALTkau6J3NNKCFPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,248,1787036400"; d="scan'208";a="13977434"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 22:53:50 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:53:50 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 22:53:50 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.42) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 22:53:49 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=jb7X+kMJf6BXL/ORsnjEQ6dqNmluj2JM5vgCSWuushFMCGHoxt/nGS/aoVN/xjbPJ5Q37TVaRgKtWseXB3AaPilXPs8ozYxgNTtJb5z+nXR7zEw1q8Y3KBE03mq6xntthvPyhrP13ZYP/eW9JULCL8ztUE0kSE6j73vfotFNcyxZEEZ0aSc7M9mTi7TQFjNxwiuvnRs6ZMQRgeYft1Nb+UisKZMq7Z2k9L472n/hR72cfkCX8iAASTDeg/uLNzTDKngBxFk1tGMPMWcxhO8SDnHaeDKZi3nnnSR5hh8rYM3xl/9P4KjoWieYuMOQ3e7y0pNULCaupN6nmo0hDDnWpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=JCtsX7HTEySy1bZvu6gfJK/sWcgFLFfLYc8IVGKM+bI=;
 b=AkmDu23GMGVeCuNVlLwOZFrAWl8Z7PtmTlzr8WY2Y2E5IE8gdOr8oJx6IHfB0yS36JXi6DgjswVPGffItrV8CDP3sLfCFTKq/4huPbgKDHefNSUeB7f5YDnVui3K3f57RwgN1mvYUZ+9ZZ/RgKk5gvj7z7z+VztBQ++AT9nmTCU5oVSDsIow0+bGDhOUR00FH3/wDewhfx02F+7Tmj+KdaAPYgf0Ar7eKUzWrYkkE0cD71kAaPsKl+Y+8XuCyU5WuHIxqLskvtsoq5xF0V8WSoxc4wx2yoQHzjZ1wYRLRBe3mE3grs7J6r/fbnVoTzhEjJm60jKn6X6MogcSoCH+XQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by DS0PR11MB6352.namprd11.prod.outlook.com (2603:10b6:8:cb::5) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.662.13; Thu, 3 Dec 2026 06:53:45 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 06:53:45 +0000
Message-ID: <b56a2a4d-030f-4bbc-bded-fa9e834609f2@intel.com>
Date: Thu, 3 Dec 2026 12:23:35 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 2/4] drm/xe/ras: Downgrade repeated page removal
 message to debug
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-8-mallesh.koujalagi@intel.com>
 <d1aaa557-2b1e-4f84-b03a-63e905cdd948@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <d1aaa557-2b1e-4f84-b03a-63e905cdd948@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0339.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:21f::11) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|DS0PR11MB6352:EE_
X-MS-Office365-Filtering-Correlation-Id: af2bcb9b-1032-4ee7-441d-08df510a2ca6
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|261026140227099003|5023799004|56012099006|261009223027099003|10067099003|11063799006|261028144727099003|261022075727099003|261102123227099003|261022105027099003|261021121427099003|18002099003|22082099003|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: Xvc/p56hyu29weKDgJU5OM4FpOu5CiKQRgifn1fNZhr6RcmWmvYsa3BEicqMn0908rwYLXZToRePv5hs4iAYuoxLqB/E1To9mpKYSPIPD3gAdTE7/6t/E/ZmfnnnvN25RT3O8s3vQfr35HAOupIUvmI4O0PKR2LyxNG0Az0cN0k44axlPP5DUzQ01AycLCL+RdRB9DLur7k11fWAZwe3YZlm2vE2tewttaDkt+WSelr7jvnyI7H33g8BtzR2Nm7gvgJKT0csuV08oUFbCUCuxnZa28Z17KXXmjjgBRGMkKbz8f6KHHL+H6jfPjL6d08s7pE1aMy3bLLwLorVzKLo8N7Dekhh7sFeYdeHxEPoH2V8RMKXevevbWGqtjmIrNiXTwTSSGkYEqiqewmzbOzJ/FrlFk1Vw8SLJy1JZKQGudAUrh+Zr+TiVnrat0eUWgdM6rIG4/xzbpApeyIjIYaMGsFNH+vLhLswR7uEkvvFZyA3JM+Tg6o5R9GJ/VIgWg1acwNVeDPbNRdYHqeePG4uuyDWR9mbZnd4B0xWvJbzcIGBG5dVe1qRZcR9xujeX/3sLYO6Dby/OXO8YyLpajJVWjYqz0MWgUubxkIO0q+R19Z67abrNapEMzi/uzAe614wc9JXQv7i/WOmPkC+HS3d32irNUHnxV1sHNvMNTtS8Ow=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(261026140227099003)(5023799004)(56012099006)(261009223027099003)(10067099003)(11063799006)(261028144727099003)(261022075727099003)(261102123227099003)(261022105027099003)(261021121427099003)(18002099003)(22082099003)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cStLMDVnL0hvVUg5aHlyR1AxL3VYd2lkWTdGc0N5TEdpOE10aGQ4cjJEUjlY?=
 =?utf-8?B?NWlHRk5uM3U5VlJOUnNDbmZzMDRwTlZHWWtWSTVxYS95Mmt6ZFBjTnc4U1J3?=
 =?utf-8?B?aG05SysyaVdvekN4N3QwQ250Tk4rQkRoc2ZWa2Y3ckFFOW15YmRQRkkvVHpi?=
 =?utf-8?B?UGFmcUFmSVNJdksvNnF6eW5VbFVQMlF3MjVhS3N5VEJjRlg5ODJwS0s0ZkRH?=
 =?utf-8?B?cWorcko5Q3RTY3ppaTJpOVZsUklLZWZSR1BER0xmTU9zblJ1ai83d2YyZklK?=
 =?utf-8?B?TUZ3U2trZlkxZm45VWh4NUlPRUJCaGtEdGxEMEVlRVVlQmU2NG80aWpzUGdM?=
 =?utf-8?B?ODFHdGp2eSs5WWN0R0tjT3JMMFloOCtRSlRrM01TYjJNNHltZEtiUUJDdFox?=
 =?utf-8?B?YncvSzdVeVloblV2Qm1SL3hqRzB5SXRUVXRFUXhKbmk1Z3FwbVRDZWN0RXVG?=
 =?utf-8?B?VWsrc3F2Mmx0SmxyR0pTNU5LSU5PYmh3Nlp6V2h2VktaSEdVeTV4Smp3alVy?=
 =?utf-8?B?VXdvZTB3Q0NDOXBGQjVBT3NmTG15TTJ1SGN3Z003T3dNdGJSR2tIQmJ0NjEr?=
 =?utf-8?B?K3dkYmxpTG5HVGttcHJGNUIzTG5VQkdUc3AyZXluOVUraFdZVFdzUmZpTFgz?=
 =?utf-8?B?OFhWSml3SXdsdVpFMEg1TkE0cGZ4Y3kwUFI4STYrczc1VklHcGJCZG9ud1p1?=
 =?utf-8?B?ZnVveks0cGZXeEdXZVVQT2tBbHJlNTJSek9Zd3pQcUwvbHI1YWRsRXROcWJF?=
 =?utf-8?B?SGhVbFdQRU42aTBXRmNRNlpLRDBCYk5vK2pQWGVpZGEzejdJdnJ1SW5mc3Jm?=
 =?utf-8?B?bngvalZ1dmVFem9rN281UE5kTmJCMS90cG5SNGpFVUppRUZsdmN6cDdRaFNh?=
 =?utf-8?B?dWxmT3p6VjRBcGJwNXBrNmQwMU12NmdDTjN5RW5DWHc1aGs0ODErcnNiV1Rl?=
 =?utf-8?B?dFNXYkoreUYxWGZLVWpDb3pyTGZFVm5hcmY2blJocDNCOFliUjFEWlVtWElK?=
 =?utf-8?B?QUp4M3QxQkg1WTFrbXVKTzRzQ1RFblN0elZWc3V2b21xZ2ovM3BPRXhFaWt2?=
 =?utf-8?B?Njc4NW1qQ2x6Yk9Rd2s4eWhDUUl0Y093dVpPRzZYSkpBSzc2VmFMZll1Uy9F?=
 =?utf-8?B?NXNwWURQS25kRENMbUY0am0yZnUyM1cyUlVoN2FKc0l4NzFlQlFnR21mUHhQ?=
 =?utf-8?B?UHVlRVA0ZThLdHRBamZDQXgyd2xpd0hXMXBNNHFjQktFcEE4Q3VTRTdxdXpH?=
 =?utf-8?B?N1ZMb0JNQjAvRkkzMXAwazhGKytSVGZQNEM3UUZxbkcxNWlJSFRhK2R0Umkw?=
 =?utf-8?B?dmJZcVRuRVAvcGNsNHFDa0dISTdmejFqc3EzVmVGZTBzbHVRZUpEUGpqVXov?=
 =?utf-8?B?dEhYSlovd1htSWJsbE9jTm1qZW9nUzlTSjV1bEdWVGJXV0hKb2dUT1gzNU8x?=
 =?utf-8?B?bmxJSms3UzEwSG9rLzJvV0prUWV1VDdWREZsVytNUUZ4ZFdWOEUzVTg4TkxX?=
 =?utf-8?B?NFBWR1ZwUmJjc0lNSEdhY3Y2a0JWV1pwRXpzSEp5K1hLcVhOanlacmRIeXBy?=
 =?utf-8?B?QVIrT3lyRkI1RnU0ZkxYZ0dSdWpWNVY3R1pST0hGSWFiZ1NRSUIwam14NndL?=
 =?utf-8?B?RzVhcHRmQUhLZGxxblVJb2lwUkdrSEdqdk41aFVUNWN0czlwOWZ1aUVCV3VP?=
 =?utf-8?B?SFl5SUdudjM3anh4UXFRN21Mai8vTTA4cktUdkhEWWVUZ2J5VDRYeFZJSUpv?=
 =?utf-8?B?WVdPWkc3Kyt1b0Y3V3ZqOWttTjl6ajk0Z083T0NJL2hsQmsxam1iTmRUbXE2?=
 =?utf-8?B?bXljYWp5K1p1NkJPclNaSnBWN3RQcWJKM1lBeTRKNXluYUw1dWRwVlBOUVdJ?=
 =?utf-8?B?WCswTjBIYTdPVVl5WnZucWVGaGRYWnhRV2hHOGdmSTloWElpTUdIWmMybVNE?=
 =?utf-8?B?RGxhM25pWUZ6S1A4RksxNmErZG4vQ0FJZk5rVFl3bktLYkoxWjNuSUtrUVQ0?=
 =?utf-8?B?TWZiQUd2ZmR6NlRmV2FaRmdkQkM2cFQvMi9tb3JNNmhnWC9zTllUSFdyMTdH?=
 =?utf-8?B?QUxxUmtPRUNVZERVTytid3Y4bU5NdjRRK0hhMTY4U2ZJdVlvNWwyakZ4TUNR?=
 =?utf-8?B?dHFGUHQwSmdLR1VweTE2Q09wSEZXbHdmbFdqblpFbTNKZnU4ZThzb1ljcmM3?=
 =?utf-8?B?b0dyK1dFcjdvTGNWR3VGUC9XRHhVbC9SM3NGVFg3L04zeFZ5bkdSZ0s5V2JN?=
 =?utf-8?B?aVdYMFAyV1k4TmUzUnpUZXNsNVFJS1pJMkI2by9DdEovK2pxbXNUTWQvQ2h4?=
 =?utf-8?B?K0JiTmdVYWRkNWJsZW5WdVhac2VSWHg1RWRVci9oOTA1UjIwbHlwUWhkQU5H?=
 =?utf-8?Q?TYYrQnjbxD6eLOmw=3D?=
X-Exchange-RoutingPolicyChecked: FZA6VvCaB7Zzf096RgQy1H0p3zYlwunE0aBQ8lnaGRHkhbG8YyEPKzf95qgwcR2qOIk4+kqy/JormWKscLfyhR4nvyx7ToN/ZVAWeML/h3SWO1NANaujKD2oH6FT24JSAiE2YEYhWJdI5ZuUpjJecqr0QiFIjRGEYWdN5E/P08X74ROhw14uxSyBjN1tDBVQdRpIScgmDkqmRpMET9y7AIp/agv972mqkmS01PPc65Oq+VT8cQfJiNObQMkl1Z2fkoVdOpU9+CZguKtxJipx6FXFKzO39WU6xwfXTkdML2TFb3oDCcBQaT+TnHwxRnF9KkkhC9ll8QBhpUjLb0RKWQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: af2bcb9b-1032-4ee7-441d-08df510a2ca6
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 06:53:45.5123 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: qWQcg1p2Ham73whTFOOyy3Iy5UrxYkSLnSGtwenumEp4k3k4GzXCF7Z1MlmPww2bPdkFUSbT1tR9K1ZDsuk6/LpW7K7tDelxufr/9QcPJNw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB6352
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
X-Spam-Status: No, score=-17.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 03-12-2026 10:57 am, Tauro, Riana wrote:
>
> On 02-12-2026 17:27, Mallesh Koujalagi wrote:
>> Repeated errors on pages already hard-offlined by firmware only trigger
>> removal from the offline queue. Log these events at debug level to
>> avoid unnecessary dmesg noise.
>>
>> Keep info-level logging for other page removals.
>>
>> Cc: Raag Jadav <raag.jadav@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 3 +++
>>   1 file changed, 3 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index 6bce682c32d0..fa23325fb691 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -307,6 +307,9 @@ static int send_page_offline_cmd(struct xe_device 
>> *xe, u64 page_address,
>>           if (ret)
>>               xe_err(xe, "[RAS]: Failed to store offlined page 
>> 0x%llx: %d\n",
>>                      page_address, ret);
>> +    } else if (page_is_hard_offlined(xe, page_address)) {
>> +        xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, 
>> removed from queue\n",
>> +               page_address);
>
> What is the issue with info log?  Without any logs, it will be tough 
> to debug any issues here

The message is not removed, only changed from info to debug level, so it 
is still available when we debug.

The reason to reduce noise in dmesg, since Firmware can repeatedly 
report an already hard-offlined page.

and each repeat emit another info message to dmesg which is not required 
(not carry any additional info, unnecessary noise).


Thanks,

-/Mallesh

>
> Riana
>
>>       } else {
>>           xe_info(xe, "[RAS]: Page address 0x%llx removed from 
>> queue\n", page_address);
>>       }
