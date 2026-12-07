Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 964FB606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 06:38:06 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=C85zwpKb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 581FD10E212;
	Mon,  7 Dec 2026 06:38:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8B4D910E2CB
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 06:37:54 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796625475; x=1828161475;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=0Pqtn3bRiI6zNttspwO5zIS8FUzo6WfbZBPXwJNkyCU=;
 b=C85zwpKbwTHTb8HTnEOh2tPVYPVWy7TxwSWOxwsdrCJMXJXSt/vKz/an
 /5P6glc7s8aAoPg2HFbhy7HeFVRJOSh0uLMrvLf9jvy6Ye1uQRlZHk3gS
 /LgUdBRWp+kYD+WpPjAdO2LJ4+Z20Wk8CtvlBkUF7Lp1s2z2+iQDyZbHD
 WZWTjdLU1pSaAykOT5AcjFru5nmtTPBkKRm14fiwNId+rxJZyz394VDMW
 /LNe8TYCCPy42o8FYFrLhiEj1N5umQ3M1+jR7r1xy1il/r1vxvMiCgnBh
 QscZmMLOjoWhLFAgSVA9/yhXG5RZbIPJ86UWeRVtRf/yL4IO0mLD8d+Tv g==;
X-CSE-ConnectionGUID: Xo0EvAdHRb2XVKoFMeVh9g==
X-CSE-MsgGUID: xsm2/CGBSe2DpL8+mFuKcA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5380341"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5380341"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 22:37:55 -0800
X-CSE-ConnectionGUID: 6+fbnC4aS3SVgbWdwHNXKQ==
X-CSE-MsgGUID: YV5tdSDlSkq3DfL/Y3TIwA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14830315"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 22:37:54 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 22:37:53 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 22:37:53 -0800
Received: from SN4PR2101CU001.outbound.protection.outlook.com (40.93.195.54)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 22:37:52 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=G+6NHm5xNBDgz0FAXqY1+rZjQq6vpLemw1OsVXbGP+Wl+Ctk72n4DRxBcuHD63o/I2JwDUV0JUEIEW4mikpX8/P41FBibG1vKBWmneKJGYlQnXxWzT0lYIm+w/msFmKBmrxf17vbvJsObidgOJqec/pkw1FnnBsjhOsB+OFWaZ42P9gJHZhOkmftM2pYmW9DvKNpkzTClBu2OWzRY3ftYm14MeW7YuhhehqQsUDzTNgcG+UTNv+FySz0OqTamIJClYDGdjnrh9+htYBx3GJFqDFAcF3tuo/dk4fRY/OBipMYOy4nZ+ykTwIBDlnuzbWuzKwNwsDhox/Lp5dyfth9+Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=0Pqtn3bRiI6zNttspwO5zIS8FUzo6WfbZBPXwJNkyCU=;
 b=LrH9aziCIUX2PHHSRp/uh+G08IdJEqbJvFOSXAhlW7elJLSTrpKSfl51fuEWWLeD9jFjxLP1hhGAfhINkVj3txIYvHuxag4W4TlbZZp0RmMMcWXWWs+Nb6xpDMHXFOUOscLJHuq0DlE/D44yYs1w6tJ/G11P0Pp68NW5QRNpAfAvbC/sMWn4X2LIPgZAX0suKRauDyEC2Jg1zwz0LV7GjJGurnZ3KtZHSJOuLL1S5qrqdH2TRBHSvJWtozeAwIn8+0oVrD+lgr8RcTzxtDLV7D2WP6Pr4YBNTTWZXeuXdMfEcgwR05LYAlalj+DG6v98buZC96y0HwKYqbwaoy+mWQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by IA1PR11MB9470.namprd11.prod.outlook.com (2603:10b6:208:5af::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 06:37:45 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 06:37:45 +0000
Message-ID: <6b3b4c9c-348e-45c2-8b43-940a544fbe45@intel.com>
Date: Mon, 7 Dec 2026 12:07:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] drm/xe/ras: Suppress reports for repeated DB-ECC
 errors
To: "Tauro, Riana" <riana.tauro@intel.com>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 "intel-xe@lists.freedesktop.org" <intel-xe@lists.freedesktop.org>
References: <20261204140748.2397546-5-mallesh.koujalagi@intel.com>
 <20261204140748.2397546-8-mallesh.koujalagi@intel.com>
 <65459afd-43c9-482a-bbb2-9d260485cb69@intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <65459afd-43c9-482a-bbb2-9d260485cb69@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0007.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:80::6) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|IA1PR11MB9470:EE_
X-MS-Office365-Filtering-Correlation-Id: 88895731-59e0-4284-dfca-08df542c99fa
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|23010399003|376014|11063799006|4143699003|6133799003|261009223027099003|261009221227099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261021123027099003|261026140227099003|261026121527099003|261021121427099003|261022105027099003;
X-Microsoft-Antispam-Message-Info: eHmyTrwBg+WuPTiuwHCjqEqCow7t2ogub23mo/EDXv44eyUL4RDItG0JO0R1wQoT3Rc973/WV7Vw9o51nmFabOY4XD3oUSy0byP9hBy/yrmtUF/jtOtH8nnOf9ZfguRt0MgfOyHC9kmn7j0ohEflqHwx94bmtl46NB12SOz5z9BJH/g1EoeRIPC+OBl2b+fC+1L2Ix44a/DsJuRxfaiuYuh9h/qnl5Du+EFTHl0eVMWphZ3JSIfkmnpzrSryiYzrZ7WFDwHS26qqeGZkf0rBDygEM0AJUcctyrr5ge4e0+DPq80a/mL9NsgWrHgvb4KCOuI0/VrJ4eR+l5cYQ5PhnPJkddd4ENfVkzfZXJcMJFpHdWO/qnqObJZe2rPIe4gdmeMdz+hDumTlvFrxc0lYpVhPv2GW36oFXMaCt7QRTiGFepLE6pihoWnOtKyPKqW8/VE2PhwQ6hDpJHBx6Wzc6BrahWWT1fLOQOn5bGqk1GGuVRnhG9lHDa52Zn/kfUGIMPhByjKaukPVhYc0Mn7hmh2sGUdOxnXztUkh+FdkRmrrbFCnjGYOutn8sHcUrAa1mvkBURJsCBzOgrtqK9AdzKmTZUNOwBhLJmMYeVmEjPGiTLi3qd/F4vAq/bz7nvwO
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(23010399003)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(261009221227099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261021121427099003)(261022105027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Wk5OVnprSnBoMTd0N1NXSVB5cDNzSGo5eDBmdG9PZUczRXNZOWo5eWhJUlZ3?=
 =?utf-8?B?QW1XRjM1L1JjVjJCNlJ6djNDVVhUM2w3Zkc0T25XVXVEWjdjazRWM3Z5WDhO?=
 =?utf-8?B?YlNhUW9lNDVPRXoxUktZVTRqenNNR25PdkRaZHpXOTBpSHNYZUhJQnRiNFIv?=
 =?utf-8?B?ajVwMFhwWmdUMk1vUWZPSms0NmZHSm9yRlFPa200SjNhSllOd0s5VG1QZ3F3?=
 =?utf-8?B?UXRNcFkzSk5TbEd0NlMrTVRUY1V0OEJBcmttVG5KRzVPSXVEQmQ5N3hrVjdR?=
 =?utf-8?B?WTJoQzBSTFJyNjZYMDVkMUNmTU56SzZreHFkaVhzYWVXMzIxZ1BFdEt1VW5q?=
 =?utf-8?B?KzBGeWVkT0ZrL2pvenZlOUc5eFdQdHlWaGFTL081VTVKNHkrUy85dXpmdktF?=
 =?utf-8?B?QklzME40K00zSDAxbm8vM2cvYjc1YkpaVG9md1N0bEpJS3ZpdUJ4Zk44a0pB?=
 =?utf-8?B?REdDdmlsalk5T0hOWnl3UEYxSjlUc2lBVVM1T2hIMllScGFuTlFTN0l4QkZC?=
 =?utf-8?B?K0pwY3F0cSs3c2E1VFBmeVRBMGhvQXpXdXFOQmN3VXM3SHROQm9TNk5FNm5J?=
 =?utf-8?B?QzB3VFBtU1lFdERPdUxvemNwem9XZWJEYTg2Ti9NNk93eHdxWWwvZENOUi9S?=
 =?utf-8?B?KzRNS0tIQmxTTFE0KzloR28vQjFUYjdTeUtqTVlnbEFlVXNFRS80d2F1QnJU?=
 =?utf-8?B?eFF2MjJWOWI1UExrWHRDQ1RQYlpIeFd1cldkYkk5RFJXOHNhN2llNzVRbkRF?=
 =?utf-8?B?OWJPdTNuREVNVjNicDhsb1hUM1pPUW1oRUdseFRkSUdjeFoxbnQwTW43NE9F?=
 =?utf-8?B?d2R4cmxnSmxEc3F3d3RRMFMzb0Vvd0p4a2R0Q3B5aWtNNmZYUlMvS1N4R3N4?=
 =?utf-8?B?RjNza1FQK3M1WmxSejFuaVhQODVCbCtlcmVZT3RBV2E4S1V4Tmg5djBTZjdP?=
 =?utf-8?B?eVFPdG9PRlQwd0NkRGlGd1RycklCVXNjcHUvUDFYc2R3QXMxMUI0a3c5ZVJV?=
 =?utf-8?B?RWxPaHBuWjdhR1UwMjkyc05KRlMrVE1XSnN2bnQ0UjJQTHlQQVRvLy93aXVV?=
 =?utf-8?B?TVl2UlJncERPc2NtbXNVZnFGN2dDTStrODdRVFJGYWo3SFY4ZUNha3FFemoz?=
 =?utf-8?B?cWtYU0Z3U0VCVk1tNjhkbmJnUlVvQ2Q3RVFwdHhWYnJYSjN3WlVJMm03R0Js?=
 =?utf-8?B?S0RNVm9tVklab1BkdDdRZ29kZ1oxc3lGS0lQSGtmVS9xUUkxVy93dk9jS0VK?=
 =?utf-8?B?QWFuc0l5K2U0MkZIdU8vU3l4dm9IdjJJeFpZU3gwZDY4RjBOaWRtWGZHYWRH?=
 =?utf-8?B?TW9GMGMwb0FocHZ2czM1VEM1eUZxRHQwbitoeVhnTVZ0ZHJ1YjROS0RkODNJ?=
 =?utf-8?B?aVZJVE0wN25OMnRQb1B1RE9xdW1LZUhQSVRLclJUM0tTYkZmS0U3aE1IMGpz?=
 =?utf-8?B?clU2Vy9pVmgxRGkxblBqWEIrVWk1SjFwdURXSElJdk5nVXFMWHloSUd0QnJl?=
 =?utf-8?B?ZkxVcytSWlU5RnNZenI4NGJhYXhNYlJ2M3lGWWxaNTVadG1jeU9KNC9MNXZO?=
 =?utf-8?B?UjlJOGJjQVdzVVpJcjcxcUsyd1ZyTGluZW5hYXF5TGJrRHV3L3BybGRHbk5L?=
 =?utf-8?B?QjhzNlkvblVmUEVhQ1k3L3NrOVUzVEUrT3dNT0YyQjg4eEc0azFGWU4rdFRB?=
 =?utf-8?B?RjU1V2FVa0loMEl4a2EwVzV3dE5uOFZMVHR5a2hsOXg2QnpxQStycmxXZ3Uy?=
 =?utf-8?B?d0MrWDltNGVZQ1o4VjR4amhVRi93UnFWaFJQTHp0UzkzclZra1lXbUNHVktL?=
 =?utf-8?B?MjZpeXlIb2JnTFFEbmJJWUdOSjFvQjdOSmVTb2Y4aEdudWdGYnhBU2x0L0th?=
 =?utf-8?B?bDRvQSsvcmt5MWdrR05XWDlkQUxwdkRTY3A5Qk5CVjMyblFvQUJ6cXB1ZW5t?=
 =?utf-8?B?WFVHTjRBcitDM2xLeHowYUtsTEFYK1hwQ05SbWduNXpweDRXZ2FqQ3FkNHNv?=
 =?utf-8?B?SFNKRWtkZXRtcVIrL3ZUM0VzRzlGSnJZYUdpZTFnNjFQYTY0SUgxdFhhT2Yy?=
 =?utf-8?B?Ky9qMUlSOXVJNGQzS1hrajlFS01wVWdMT2RCUVpKdmV5eENoeWdNK1E0cWNN?=
 =?utf-8?B?T3J4Z3pOb3lUaXljU204RFlsU0lCdVg2R2QwbWhvVU9yc0YrVVFsRHFGTFo1?=
 =?utf-8?B?WDhSVDFBaDd0czBXUTFnN25UUU8rUkc2U0ppSDB2bXFic1NwdHZqYVBTaW5y?=
 =?utf-8?B?dHBLYjBrYVQwbjBwc2QxY2pieGZBNEwrb0ZtTStLZGp3NlJuUUhEeDNrcWNK?=
 =?utf-8?B?SnVqNjdaSXBVRTZDdzFuUHRGSEl6WUVpR2szVTc2b3I0NXBlYXFCTm5lVG44?=
 =?utf-8?Q?p3/DkcbxprAWT1NA=3D?=
X-Exchange-RoutingPolicyChecked: FyVYTjuJPDW8EZVnnIwyJ7id26BDO/IPwSV2ltrRpa+d+3U7UF7HOQ2pHyGfBEpjgUpMgTEKT8UY2L/QWzo3kj7AqV95A6WZnlQyNF4DnGNrXobV/ZVvp/HThiSo14CVpOlAsbIHwWv2bMJQBaLUvT/JALYltd18b6AqttUYRXRXX4TPqOSBc5THbYw10pHkMr9BRXPfazMyfsldp7PvQ6soc8DWyskdKaVy9AhiKb8BlhaLDbnEiuql+JefrT96nyL2JJQooPr7tuWT3hVeSqVQEbmQSH/Gn4HYKx8P14stB4xxlzicMtNJvsKd8yn8Z78y86Y1yWGk0EcsZelEIQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 88895731-59e0-4284-dfca-08df542c99fa
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 06:37:45.2484 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 2MBtIuK3vTuQjY7jlRcnYQe5cfKyr35LnVazGCmlzjoE6JxTkSJJnUW0euuNglw49IIZNIe6rKCBPg8beNOmLE+VoEp2ogGaxLNpfLyqTeg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB9470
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


On 07-12-2026 11:25 am, Tauro, Riana wrote:
>
> On 04-12-2026 19:37, Mallesh Koujalagi wrote:
>> Repeated DB-ECC errors can be reported for pages that have already been
>> hard-offlined. Such errors are not actionable, but they still generate
>> log messages, error events, and CPER records.
>>
>> Skip reporting when a repeated error on a hard-offlined page is handled
>> successfully. Continue reporting error handling fails.
>>
>> Cc: Raag Jadav <raag.jadav@intel.com>
>> Cc: Riana Tauro <riana.tauro@intel.com>
>> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
>> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
>> Suggested-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>> ---
>> v2:
>> - Let the memory handler decide whether to skip the reports and send the
>>    event after the handler. (Rodrigo)
>> - Remove info log from xe_ras_process_errors(). (Riana)
>>
>> v3:
>> - Set quiet flag in handle_page_offline(). (Riana)
>> - Change xe_info to xe_dbg.
>> - Handle DRM-RAS event properly. (Sashiko)
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 70 ++++++++++++++++++++++++-------------
>>   1 file changed, 45 insertions(+), 25 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index df1e3901b4e0..b91ea158879a 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -301,7 +301,7 @@ static int send_page_offline_cmd(struct xe_device 
>> *xe, u64 page_address,
>>       }
>>         if (action == XE_RAS_PAGE_ACTION_OFFLINE) {
>> -        xe_info(xe, "[RAS]: Page address 0x%llx offlined\n", 
>> page_address);
>> +        xe_dbg(xe, "[RAS]: Page address 0x%llx offlined\n", 
>> page_address);
>>           ret = xa_err(xa_store(&state->offlined_pages,
>>                         page_address >> XE_PTE_SHIFT,
>>                         XE_RAS_PAGE_OFFLINED, GFP_KERNEL));
>> @@ -312,13 +312,14 @@ static int send_page_offline_cmd(struct 
>> xe_device *xe, u64 page_address,
>>           xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, 
>> removed from queue\n",
>>                  page_address);
>>       } else {
>> -        xe_info(xe, "[RAS]: Page address 0x%llx removed from 
>> queue\n", page_address);
>> +        xe_dbg(xe, "[RAS]: Page address 0x%llx removed from 
>> queue\n", page_address);
>>       }
>>         return 0;
>>   }
>>   -static int handle_page_offline(struct xe_device *xe, u64 
>> page_address, bool notify_fw)
>> +static int handle_page_offline(struct xe_device *xe, u64 
>> page_address, bool notify_fw,
>> +                   bool *quiet)
>>   {
>>       enum xe_ras_page_action action;
>>       u64 addr;
>> @@ -364,10 +365,12 @@ static int handle_page_offline(struct xe_device 
>> *xe, u64 page_address, bool noti
>>       case -EEXIST:
>>           xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined 
>> page address 0x%llx\n",
>>                  page_address);
>> -        if (page_is_hard_offlined(xe, page_address))
>> +        if (page_is_hard_offlined(xe, page_address)) {
>>               action = XE_RAS_PAGE_ACTION_REMOVE;
>> -        else
>> +            *quiet = true;
>> +        } else {
>>               action = XE_RAS_PAGE_ACTION_OFFLINE;
>> +        }
>>           break;
>>       case -ENOMEM:
>>       default:
>> @@ -379,8 +382,10 @@ static int handle_page_offline(struct xe_device 
>> *xe, u64 page_address, bool noti
>>    notify:
>>       if (notify_fw) {
>>           ret = send_page_offline_cmd(xe, page_address, action);
>> -        if (ret)
>> +        if (ret) {
>> +            *quiet = false;
>>               return ret;
>> +        }
>>       }
>>         return 0;
>> @@ -451,7 +456,9 @@ static void process_offline_pages(struct 
>> xe_device *xe, u32 cmd, void *req, size
>>                   ((struct xe_ras_offline_list_response 
>> *)resp)->max_entries;
>>             for (i = 0; i < common->pages_returned && i < 
>> XE_RAS_NUM_PAGES; i++) {
>> -            handle_page_offline(xe, common->page_addresses[i], 
>> notify_fw);
>> +            bool quiet = false;
>> +
>> +            handle_page_offline(xe, common->page_addresses[i], 
>> notify_fw, &quiet);
>>               /* The pages are already offlined by firmware */
>>               if (!notify_fw) {
>>                   index = common->page_addresses[i] >> XE_PTE_SHIFT;
>> @@ -569,6 +576,18 @@ static void ras_send_error_event(struct 
>> xe_device *xe, u8 severity, u8 component
>>       xe_drm_ras_event(xe, drm_component, drm_severity, value);
>>   }
>>   +static void ras_send_error_event_once(struct xe_device *xe, struct 
>> xe_ras_error_class *counter,
>> +                      u8 *sent)
>> +{
>> +    u8 component = counter->common.component;
>> +
>> +    if (*sent & BIT(component))
>> +        return;
>> +
>> +    *sent |= BIT(component);
>> +    ras_send_error_event(xe, counter->common.severity, component);
>> +}
>> +
>>   static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
>>   {
>>       return uncorr_type == LOCAL_UNCORR_ERROR &&
>> @@ -609,7 +628,8 @@ static void punit_error_handler(struct xe_device 
>> *xe)
>>       xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_COLD_RESET);
>>   }
>>   -static u8 handle_soc_internal_errors(struct xe_device *xe, struct 
>> xe_ras_error_array *arr)
>> +static u8 handle_soc_internal_errors(struct xe_device *xe, struct 
>> xe_ras_error_array *arr,
>> +                     u8 *sent)
>>   {
>>       struct xe_ras_soc_error *info = (void *)arr->details;
>>       struct xe_ras_soc_error_source *source = &info->source;
>> @@ -631,6 +651,7 @@ static u8 handle_soc_internal_errors(struct 
>> xe_device *xe, struct xe_ras_error_a
>>           if (csc_error->hec_fw_error) {
>>               xe_log_comp_fatal(xe, SOC_INTERNAL, &arr->counter, 
>> sizeof(arr->counter),
>>                         "CSC error detected: 0x%08x\n", 
>> csc_error->hec_fw_error);
>> +            ras_send_error_event_once(xe, &arr->counter, sent);
>>               xe_survivability_mode_runtime_enable(xe);
>>               return XE_RAS_RECOVERY_ACTION_DISCONNECT;
>>           }
>> @@ -641,6 +662,7 @@ static u8 handle_soc_internal_errors(struct 
>> xe_device *xe, struct xe_ras_error_a
>>               xe_log_comp_fatal(xe, SOC_INTERNAL, &arr->counter, 
>> sizeof(arr->counter),
>>                         "PUNIT error detected: 0x%08x\n",
>>                         ieh_error->global_error_status);
>> +            ras_send_error_event_once(xe, &arr->counter, sent);
>>               punit_error_handler(xe);
>>               return XE_RAS_RECOVERY_ACTION_DISCONNECT;
>>           }
>> @@ -654,7 +676,8 @@ static u8 handle_soc_internal_errors(struct 
>> xe_device *xe, struct xe_ras_error_a
>>       return XE_RAS_RECOVERY_ACTION_RESET;
>>   }
>>   -static u8 handle_device_memory_errors(struct xe_device *xe, struct 
>> xe_ras_error_array *arr)
>> +static u8 handle_device_memory_errors(struct xe_device *xe, struct 
>> xe_ras_error_array *arr,
>> +                      bool *quiet, u8 *sent)
>>   {
>>       struct xe_ras_memory_error *info = (void *)arr->details;
>>       u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
>> @@ -694,16 +717,18 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>               break;
>>           }
>>   -        ret = handle_page_offline(xe, info->sw_address, true);
>> -        xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
>> -                DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>> -                "Double-bit ECC error detected at sw address 0x%llx\n",
>> -                info->sw_address);
>> +        ret = handle_page_offline(xe, info->sw_address, true, quiet);
>> +        if (!*quiet)
>> +            xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
>> +                    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>> +                    "Double-bit ECC error detected at sw address 
>> 0x%llx\n",
>> +                    info->sw_address);
>>           /*
>>            * Wedge the device with a bus reset for errors that 
>> require SBR to recover.
>>            * TODO: Trigger SBR using pci_reset_bus
>>            */
>>           if (ret) {
>> +            ras_send_error_event_once(xe, &arr->counter, sent);
>>               xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET);
>>               return XE_RAS_RECOVERY_ACTION_RESET;
>>           }
>> @@ -892,6 +917,7 @@ enum xe_ras_recovery_action 
>> xe_ras_process_errors(struct xe_device *xe)
>>               struct xe_ras_error_array *arr = &response.arr[i];
>>               enum xe_ras_recovery_action action;
>>               u8 component, severity;
>> +            bool quiet = false;
>>                 component = arr->counter.common.component;
>>               severity = arr->counter.common.severity;
>> @@ -899,24 +925,15 @@ enum xe_ras_recovery_action 
>> xe_ras_process_errors(struct xe_device *xe)
>>               if (!ras_counter_is_valid(xe, &arr->counter))
>>                   continue;
>>   -            xe_info(xe, "[RAS]: %s %s detected\n", 
>> comp_to_str(component),
>> -                sev_to_str(severity));
>> -
>> -            /* Send event once per component */
>> -            if (!(sent & BIT(component))) {
>> -                sent |= BIT(component);
>> -                ras_send_error_event(xe, severity, component);
>> -            }
>> -
>>               switch (component) {
>>               case XE_RAS_COMP_CORE_COMPUTE:
>>                   action = handle_core_compute_errors(xe, arr);
>>                   break;
>>               case XE_RAS_COMP_SOC_INTERNAL:
>> -                action = handle_soc_internal_errors(xe, arr);
>> +                action = handle_soc_internal_errors(xe, arr, &sent);
>
> No.. Please keep it consistent.
Sure, will make it consistent..
>
> Why can't we keep it at the start and add a check in the starting for 
> hard_page_offline?
>
> if (!is_page_hard_offline(xe, arr))
>             //send event
>
hmm, already I did if for 
https://patchwork.freedesktop.org/patch/775459/?series=180294&rev=1

So now I'll make it like

+static bool is_page_hard_offline(struct xe_device *xe, const struct 
xe_ras_error_array *arr)
+{
+       const struct xe_ras_memory_error *info = (const void *)arr->details;
+
+       return arr->counter.common.component == XE_RAS_COMP_DEVICE_MEMORY &&
+              info->category == XE_RAS_MEMORY_DB_ECC &&
+              IS_ALIGNED(info->sw_address, XE_PAGE_SIZE) &&
+              page_is_hard_offlined(xe, info->sw_address);
+}

and use that directly in xe_ras_process_errors() function,

/* Send event once per component */
+ if (!(sent & BIT(component)) && !is_page_hard_offline(xe, arr)) {
         sent |= BIT(component);
         ras_send_error_event(xe, severity, component);
}

is it fine? Any other thoughts? let me know.

Thanks,

-/Mallesh

> Riana
>
>>                   break;
>>               case XE_RAS_COMP_DEVICE_MEMORY:
>> -                action = handle_device_memory_errors(xe, arr);
>> +                action = handle_device_memory_errors(xe, arr, 
>> &quiet, &sent);
>>                   break;
>>               case XE_RAS_COMP_FABRIC:
>>                   xe_log_comp(xe, ras_sev_to_cper_sev(severity), FABRIC,
>> @@ -929,6 +946,9 @@ enum xe_ras_recovery_action 
>> xe_ras_process_errors(struct xe_device *xe)
>>                   break;
>>               }
>>   +            if (!quiet)
>> +                ras_send_error_event_once(xe, &arr->counter, &sent);
>> +
>>               /* Process and log all errors and then trigger highest 
>> recovery action */
>>               if (action > final_action)
>>                   final_action = action;
