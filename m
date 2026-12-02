Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2EAA4606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  2 Dec 2026 13:48:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZGf3NfA8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E6A371121F8;
	Wed,  2 Dec 2026 13:48:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 358271121F8
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 13:48:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796219291; x=1827755291;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=ZUHFceYiRXvusI2THdb9hAF3QOJ/T73jZVsiFiptX8U=;
 b=ZGf3NfA8TWA7DRDXuK6X52pHQaSG8c19b5nXAjgKx4ehMFkN7uhLD7eR
 KxCGdWQGqwT6XNZLJ9YBcwaFtf0VM7RIqIVVzxpVQtCwlDpCHZ8lFGBJt
 0eZwNKPbR/Ue1hzJhB+pNO7yIPL0ZKavWMu5bOsx6Hh7NTqAXVfPVEUwy
 /0XFFDwR/LTSofZBumOaRv2HHVfxnprqVHtkO5qv8ZwWXCDDpyofomBcY
 W6JV+YVjhFB+olxNhO0PUjWCTQwXcJ567dzgSfueJ/OZ+M/rvX5+Yxu2o
 nz6JOUkzAZcHd/QDWHZ7zrapJo1GXejclDbw8j80o2wGLDjVZlhaCuGbE g==;
X-CSE-ConnectionGUID: rc5C8HMDQ7uVEQs2beDqtg==
X-CSE-MsgGUID: nGHE14K3QnaUmzmOWM5aPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5057219"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5057219"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:48:11 -0800
X-CSE-ConnectionGUID: +Te4anAlRXCAhLs49I2kbw==
X-CSE-MsgGUID: /IPhyyvpQs+nkTvj0l9ddQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; d="scan'208";a="13467595"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 02 Dec 2026 05:48:11 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:48:10 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Wed, 2 Dec 2026 05:48:10 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.18) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Wed, 2 Dec 2026 05:48:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pFoGWvlzAhVq+pocod5XinF6y753W8IVj58Xu8JNAAL3uugkqn02pCxW3gZvGTEgJhopg3DAEwK4OwYUg+eZ9GpOT4uhPCsTaUeWm8/iDeShYa9Hl9B+wTtxx22mq7edxevSsrZKE7BocWRXhLz2tK5PoJV6k7XfyQTxF04HXX/SAntWBe5TBcQq+7vzqHhyFZADQRx+JE55PLgC44IEM8pVxak8XY0Z15OMoCt+dUXh57InsOd8wADGdtsTtr+INGHtqJK5rivf7seBkLou3os2sJ3iRcX+k5JdCbnZE+QhJ2LPuhFE2QDDl6HtFOfFXzkjP0LlHsOXzF3pMIX6ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=ZUHFceYiRXvusI2THdb9hAF3QOJ/T73jZVsiFiptX8U=;
 b=DS3R5a+iZvjcpS/wDd8KJvmugqIquqwOBtC4mhBN0x8KK14mpgy0HbkPE+FMvPXTE2FszSsSBK9RIXbLR3HbQz44Nc0XX7bjDhNdpwuNUQE3oSNh+/no2UeZkyVDui2ptHh6VATzypPcpspXaNLL+qkdI29RKtHuNj+7jrKkpb3WRi5r63H+xsFo/SbcQ4zpHp2+CnVV8FCbe/IHIKghOVDwdgIOJPuv9aLSLgYQCA0GyjvHLdz0ekWyJEO63OFsOJmvuGo4hh2sC3SW/ZrHoPH+SNf0J1g97M8JD54zdxSiGAhCWx5OhrdetnBTMSQHM6CVEnXStjlDYlbRvXoBmQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from IA0PR11MB7862.namprd11.prod.outlook.com (2603:10b6:208:3dc::8)
 by DM4PR11MB6095.namprd11.prod.outlook.com (2603:10b6:8:aa::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Wed, 2 Dec
 2026 13:48:02 +0000
Received: from IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f]) by IA0PR11MB7862.namprd11.prod.outlook.com
 ([fe80::3b4e:43a6:6e22:22f%5]) with mapi id 15.21.0688.009; Wed, 2 Dec 2026
 13:48:02 +0000
Message-ID: <6730a01b-e2fb-447e-9d90-fed35d7fac8d@intel.com>
Date: Wed, 2 Dec 2026 19:17:51 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v1 1/4] drm/xe/ras: Add helper to check hard-offlined pages
To: Raag Jadav <raag.jadav@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <rodrigo.vivi@intel.com>,
 <anshuman.gupta@intel.com>, <badal.nilawar@intel.com>,
 <riana.tauro@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>,
 <himal.prasad.ghimiray@intel.com>, <tejas.upadhyay@intel.com>,
 <aravind.iddamsetty@linux.intel.com>
References: <20261202115714.2320298-6-mallesh.koujalagi@intel.com>
 <20261202115714.2320298-7-mallesh.koujalagi@intel.com>
 <axAaPPhnhjHtkLzA@black.igk.intel.com>
Content-Language: en-US
From: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>
In-Reply-To: <axAaPPhnhjHtkLzA@black.igk.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA0PR01CA0029.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:b8::11) To IA0PR11MB7862.namprd11.prod.outlook.com
 (2603:10b6:208:3dc::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: IA0PR11MB7862:EE_|DM4PR11MB6095:EE_
X-MS-Office365-Filtering-Correlation-Id: d42fc352-8fdd-488c-7b77-08df507ae231
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|5023799004|4143699003|18002099003|3023799007|22082099003|10067099003|56012099006|261022075727099003|261102123227099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 0ey5Ezo6JY9YPJRyfflUFNNGPI3xwwKislDUJc8n4gqhw0ra0jJztkIJULz4l0HBp23cRxR0KG7YlsUiFQblo4mo0St3zWNmNL61kSP1sP2yGk8mSIWoYgBuPPGmslIDMJEJ4m6okH7D+t2eqSwMJ0eLfdvXUCwIhF8dcJ/lCkhXaikYy7jVL50GP3YRUPa+yQI2gt+7wdkhC2uWLbn2F8HQSMCxGzZYrvR6NsQ2Yldy64KCnfDDoumiD78DR/zsUv5jIPAKZIwuepkGf0F3854JJ7kq6bVp9Frm5KVVQL7otr4IrUVdkutjCNhNGcSNAtrLY0qBB9UXXjxzIlWHC09Xtin4lTbzLpJGnFyFT7MOGSpqOS5vUxCwt+tj+CF/batOUb6ueD5ohN+dqcJvVxxKKgV8HON0upiglzYkCksG1bK0UPrzOr/lr5k8DyM2P3sQ8K4YEkzBt2T2+5HOuHa1y0MXOfoQjpx4/wlNp6lmG51svK5MQ3zu+rp8Vwgq4BVj3nKMfpZ2dcGPbmenOZ0N11FBHWbe6ILRzO5mOndipkBT6552SfUdS+YVzGBUHT5gSJGu40oxfDf6Kh13VvQVRpn4aYR8eaVsEElwg5OXSa8D4gbdTc7SyZ5/0rAUQOz205jYHkEXNtUhacH0jaWD8NDod3K2KGkXNFe3eqY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:IA0PR11MB7862.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(5023799004)(4143699003)(18002099003)(3023799007)(22082099003)(10067099003)(56012099006)(261022075727099003)(261102123227099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cnFwMFFyTlBMSTlidHZpamdvQlZNUGlIc2puZHFIckQ1MVlKbitqR1pML0FY?=
 =?utf-8?B?S05oYjh2NXYrNFF2dEhBQUJ6di9NSU5qOTBXSmxWa2xkYTJobERLL005WmM3?=
 =?utf-8?B?eXlVVjMvWVhiTyswbXB5bk14MnlLTVZmYklEV0RvcktQRU1nQXIxSkNkVHh3?=
 =?utf-8?B?R1hpMGVJMUFXT3ZVeE5TOG5FSXJTaXBIQkpjckhwejBMb1F1R3h6K09IcFhw?=
 =?utf-8?B?OXJrQ252SDlEUUJMZEROaGJGK1h5SlNsS3o2Y080dmNZdW5rWThwVGlUTzl3?=
 =?utf-8?B?RFF2NEZndjljc1BXV09rV0R0M1hPZXRKTXNxUzJhZGtnYXphUzhDNjlxbHpC?=
 =?utf-8?B?SHZpOEZOU3J3a2p3akQrR1lwUGdRejRNM25GdGdaNGVHZGR0cjhGNFdoeWJY?=
 =?utf-8?B?YllpSzZnMGI2N0p4NHM4cS9KS1FNVlkxazhaTGVGMkZuSFRYaDFwRk5GcHRT?=
 =?utf-8?B?RzJhRGlvaHZsbjZWa3F2dWxCMWw1WStITUJqWHRRTXFaeW1JbWdoWFI2OHhK?=
 =?utf-8?B?LzRkbml6cStoK3FQMlZVeGZ4dWhJVHM3ejhzK01DQ1M1N1NpN2dVM3h0SVcx?=
 =?utf-8?B?N0JqOU0yS3BGKy9GOTJlYnozVGNLUlN4N0YxTkpsc3kxUkdRWHJEY2dYeTBy?=
 =?utf-8?B?dmRWNzUyeWlyU2xqd1dkMnJZS0YvRkRONCtpRkk0M0EvTk40aWgvYzlnOGtk?=
 =?utf-8?B?SGpmN0VpWEN1RWZydkxDenVJVDh3cVhaSEVCSWNiNmRrSUdpUDdzc3c3VDBD?=
 =?utf-8?B?T3lzVzFZZkpiT1cyNHVzT0p4NFBCTFpESzNhS3JjWmhBZzFMUGdBd1pKMVVq?=
 =?utf-8?B?WWdPckxDMVJhMjY3d0FQc1dqZ0JRZllOR1dHTXVzSW9zc01aK2Iwa2VwMFFS?=
 =?utf-8?B?cFk0REMyOVprUjdXc3ZoSG4xZ1g1cjc3ZHUxNWQzWndsWGVDeFJlTGxxenZE?=
 =?utf-8?B?ZzJZWnkzQ1BvN0RwUWNoUC9jeEJnM2JlYVZFSmRjU2p5TFdNdFB6YVFPZHNX?=
 =?utf-8?B?ZldkaVpLdmdKSjB2NUdxemI1MCtDR2U4NVkxeU40cFY0ay9YN3VncW9CTEtu?=
 =?utf-8?B?dndhOEFtR05NdnkrOVlHdXh2ME9YTlpFVHhHczdpK24vbVVXOXB6QXlhL3VW?=
 =?utf-8?B?R3Z0QldKRTh5UCtRdEJSeENWK0FadlREYisyWDRsWVBCb1RWSUZ5OGhTRmJj?=
 =?utf-8?B?ZC92bnhKM0RBdFNsNjAvMGROTDRvNnpyb01SeVJxSUM2VHQ5enBKZzJEMFBj?=
 =?utf-8?B?aWJZdjBYZEtIMW1wcVpLZkcwa3MwUFZHNXFNak44MGtIQ3RYdHh6Ykppd2RX?=
 =?utf-8?B?Nk9uZ3d3VENmUFdsOENWZ2dCamxBYWNpV2ZyUm9LM2hLai9OdThqYkwxK3hH?=
 =?utf-8?B?dDNlaFh0UkJvYVZqVUJHQUZNOGpMZFJuSlRmK1hGY3k0LzBaczArVVZrbVE5?=
 =?utf-8?B?ZlkxNEl3WnVJQitZRmRBbjR3Z0U3dG82S3Y4YWpWMkhSVzh2NWVRaWR1ZFR5?=
 =?utf-8?B?U2I3azFMMjhlTlJwOGFBU1RqWHpPMzNMYk1VTE5pVGhsVkUvL29hNm9leWlZ?=
 =?utf-8?B?VSt4aG1BSktKYmxVMWFIMER1MGFacURsNDhiWEpUMEVUSzNLcUFrZGR0ejhv?=
 =?utf-8?B?NGtLajl4a3hqY0xTK091TWJaSjJGajBCbnIzcjZSY1dibytOOVUxQWhrYkJk?=
 =?utf-8?B?ZlhoSEtNL2JVTzBNUFl2bHl0NmtnSU00dG42MGFMT3AyOUFLcmljSGpLcFE2?=
 =?utf-8?B?VVpzT0o2Z29jTnZEM1dWM2pZU0FRT2pybGR3dnZ0OFR0M1h4WUpvUGlCVlpl?=
 =?utf-8?B?Nk4yRUs2UnBWZ241cTQ4cFpRQTBGVnRUMUtiRlB1Rzlpd3lLV1pON01jZ3h6?=
 =?utf-8?B?NTF1MU9pTzQvbC9oaGZLd3lwbkkrVEhYcTlOaTZuM29lUGVDWDFDNlJrcVpK?=
 =?utf-8?B?Q2hYaksxNVVoVHhCSVNpbXRKSit1aktTWkNjWk1mWnRuUjkvdm5YRnZYOEps?=
 =?utf-8?B?T1IrTEpoR0FyYTNlQUVWZEIwaGFBVE5HRDgzeFpRZVgxeU1GbG1zR3RMMDJ0?=
 =?utf-8?B?SXJ2YkExZE9obUhqb1QwT2RnRHE1UXZCZmVDZ2dhZTJwVytpOHVtZlpQMmd3?=
 =?utf-8?B?WDdRL2xSaG1nYnJHd0FIVW15THhzcmN1L1RjWWVtOVN2R3VFQ1dVaVp5c21y?=
 =?utf-8?B?L01Mb21RaStxM2krVExwY3g1WFJBaGFST1lBU2UvdzVGd3JmR3NXcTlOc056?=
 =?utf-8?B?dlRmMnBEc2dZb2w2Zlp1SjFRWXJTdlplRm5CTFlyZllId0gzeDJ2WHY5b1RL?=
 =?utf-8?B?cGV1ekxWTlUvRlpDcnk4NjNtT3VNRWNyV1NoNWdtUFA0QVlFelNIMmZ4NVpR?=
 =?utf-8?Q?VOFcM2FwQ8skgNpU=3D?=
X-Exchange-RoutingPolicyChecked: B101FaRC42eGwSm4SkYgruIiEYyx96pPyBQwWVOnSMFIXvQJtkeIixXN+je5PFOoBoEUIZODD/gsgd2oiN4CqjYiXGPH8AI7jKehWC/icft9tQevGx8LWZQVP8qe/kVA+EAdEdj3JOPzET+FEpJfkN1Ku3JHUtHTtpDE7U6qRnpudYJqG5ML43AElap8oQtPCGBbvlUmb6ylg+fnS+LxcY+/eddMUNeR+EqtAxYwK+HCYK/SXS+O295Jj16DPZZwd030ALnFeVlr3i0y2YBXnVspi9fSrbVjCxmjS8hGIW00VesJOaFMuXOw38Qs7tkcaThfO+fNKx2e86MKtSPdoQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d42fc352-8fdd-488c-7b77-08df507ae231
X-MS-Exchange-CrossTenant-AuthSource: IA0PR11MB7862.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 02 Dec 2026 13:48:02.5266 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 6vq4GkdIOMi6dEF595JU15kI7Chs6m6jh09kGnlu6iJgr+JD2ZOvrB1Du7kBB65cJFDQMlOFaV+k2pnbjVOE4ctpDyOTufhC8YDNybEF4rg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DM4PR11MB6095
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
X-Spam-Status: No, score=-7.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 02-12-2026 06:46 pm, Raag Jadav wrote:
> On Wed, Dec 02, 2026 at 05:27:16PM +0530, Mallesh Koujalagi wrote:
>> From: Aravind Iddamsetty <aravind.iddamsetty@linux.intel.com>
>>
>> Introduce page_is_hard_offlined() to encapsulate the lookup of
>> hard-offlined pages in the offlined_pages xarray.
>>
>> Cc: Raag Jadav <raag.jadav@intel.com>
> Not sure why I'm here? I know nothing about this feature :)

Hmm, Welcome to the club, you are now an honorary page-offline expert! :)

If you are curious, 1st patch is basically an xarray lookup wrapped in a 
helper.


Thanks,

-/Mallesh

>
> Raag
