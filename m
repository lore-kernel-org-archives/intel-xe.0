Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 46C8D606A31C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 11:41:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YcAF+nbr
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0773810E369;
	Mon, 30 Nov 2026 11:41:41 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 71BB810E369
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 11:41:34 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796038894; x=1827574894;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=G225IMfZ0KG0p+ciW6vpmIlLgUH6O0J9VJ1Bi8WzxCU=;
 b=YcAF+nbrEEDN723e7TrE7T8LiQ3sdV2t5YfKBix+o8nI0K0gw7sMt1Nx
 VFyM4m06gP4eVhgmMi+wRPUaEDwud6jJ4wcIwf2zTfCGYmovxBOU0xaLe
 7+MKyM7tB3zMqm6XRyzoLUFHixo6pxsWKZ2aELK/I1czuO3neh1EDFBtb
 vpbfn3sl2pJ3I+DYnWArrqDuj1W679yObb9lbpPT5BuUf6rv+tOHXamkf
 GqKOnbhvRNEhMpt8vqPZ/bAO8M/ccaAh41/zkFoc0mbwFwKiMk58H2eBy
 FXoeCI9nRGXVoBE8xPo4UM/p3qxRGBDmtZkMe7HM8d/O6tyBfDVSCFyZW w==;
X-CSE-ConnectionGUID: 9E7UK9KjTcej4AOlLclhdg==
X-CSE-MsgGUID: aYYvKTDPRBOpHk0La9owaA==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4961567"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4961567"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:41:33 -0800
X-CSE-ConnectionGUID: JEd89UcpQxuF5RliyfwhMA==
X-CSE-MsgGUID: mDSOv3HVQQm9eLpJnglYvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12943205"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 03:41:34 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:41:33 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 03:41:33 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.6) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 03:41:26 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=sFdfxUZnS6NaYb5FjPOwAVw4hpa7ZlYzPOsv0tjR5M+gDyZ7tdB2bhkadrjnh9EUfZfLIXaCoFtpMNcjaARE+LweRd0wYI8A0cOWNaMyhCLiEtp4KRCkbozLeSqWFgn/AcKqLf68e+suIjquj1PVLfDLdnUqSB9U+JfFMnt8glMBglugwJrCmJESZL+6+CZ43W30tN5/n2q0AV4j5+KY9HuN33NiK1/PROtlzrU7dwID/JwM/rG9MldQXJ37frTsGQdPPdC/Ifzxfg9cupSdkuWXIVLhyx8RwNrlOR1d1yfkF1of3n9TW9GUCmAdSp8dhVNKVv6pCzESTWfljIObPw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G225IMfZ0KG0p+ciW6vpmIlLgUH6O0J9VJ1Bi8WzxCU=;
 b=atQ4JnIgVnScw1qmR34ETice6Q4j2iW7RM6/q7B0TIuMJBsZIKyzxaoOEWpb7zmEotjxbE7bXJOxd4kZXsxadbzDQAtTjNvPyXOD4uikJqLQZtRfATL0HdBj/4XfNZAhyFur3Dm/3aDnm8czBoTyrvo2wp51O3kitp1GN+Xvv3um2UCCfJ0Jbrms2H6Z42xZrHLD3WFUAw69kRGnVlAFceVzB2umS5HETJEBl2HrpXsYBS1q2+sSh/uZ+cjkRcs36wQd3uPwI6joQMr1HezlGYZ84lb8ci0deW44FM7rAynppZjtfjssnEEEEkAStp05cbOKrUxW6a5wrICBAubhSg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by CYYPR11MB8431.namprd11.prod.outlook.com
 (2603:10b6:930:c7::17) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.13; Mon, 30 Nov
 2026 11:41:19 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0662.012; Mon, 30 Nov 2026
 11:41:19 +0000
Message-ID: <60ad663a-0a7a-42ac-9224-c7451d6271d1@intel.com>
Date: Mon, 30 Nov 2026 17:11:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v5 01/10] drm/xe/hwmon: Initialize fan-control backend and
 table cache
To: "Purkait, Soham" <soham.purkait@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <riana.tauro@intel.com>,
 <sk.anirban@intel.com>, <mallesh.koujalagi@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261128055923.3316956-1-karthik.poosa@intel.com>
 <20261128055923.3316956-2-karthik.poosa@intel.com>
 <977e3fd2-4fc8-4930-a5cc-de13ae8b3d32@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <977e3fd2-4fc8-4930-a5cc-de13ae8b3d32@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5PR01CA0050.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1d6::10) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|CYYPR11MB8431:EE_
X-MS-Office365-Filtering-Correlation-Id: e8296e69-983a-4c2b-a49c-08df4ed6d9fb
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261026135527099003|261026130827099003|261022115727099003|261021130227099003|261021123027099003|261021121427099003|261021135927099003|261021133027099003|261022113327099003|261022105027099003|261022075727099003|261102123227099003|261009223027099003|22082099003|18002099003|4143699003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: nS6GWVIpZyVExxP/kf5KLN55TqWStEA71kf6JzslDPXNslOr/+aNhkD+HgGzmlq5tADVprXXSZVYY3d+ck7Bu/LBe72xsgioEGsLa2jPcBGOaNaaCtnBSbsN3n9w4VL/9F6YTNu4hBvU/YJN8rEqtXDiNsJhp8lxcryDxIt+UrVVsw0rOx+2M3lkVTfJdEFVHbXelyzDz6s9Y/W7K8hCfIqsQbIV4UNwXtP73CkhWiH+4fXVmt//zsjmBG3G9zAe+kjYW5SrEnua4nvRbpvm1nBw72eDuVB6BEErvn1URd54F4Os8EEnf6OH/1e1FPPIHFfU9g+PXWvkzBCzI4uT7PZDcG3PPlUUjWEgd2/0hDX6BQRfdlhP8htoDsilH5aSrO7mtHk99apwPSbeGzjelrAS2hMcROoedQTuebuQ1uqGzzqGvRKuLG3WwLQRUSoAFtcaL5xnCNnmmlSQzwvhhpfewKAb86893mtYwJXwaMO2UFXGb9D5EEXO1Dq6+MaEDoNCyB35w6k3CyAjTGOc8E1cvS0cl2x+KJE4ebyoLmc4yoMQ4DeRt1CfRQlZD/MA2IEm/CzIbcicrW1CSal11DKxC2OMLxOylebbCweYKqv5cHpy4750yn4ckxYNGoHla2/dN91QmIDUuFntRJP5B07+K4XmJecy7qkm0TqZe8g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261026135527099003)(261026130827099003)(261022115727099003)(261021130227099003)(261021123027099003)(261021121427099003)(261021135927099003)(261021133027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261102123227099003)(261009223027099003)(22082099003)(18002099003)(4143699003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SGwybHd0aXE3a2wzbU9xUUhuQW5NaWplR0FHb3JJVGRPWTVBdCtxZlNXcmJh?=
 =?utf-8?B?Rk00V0FQRTg4cGpFaGhzUkc3Z3VTMWFLaWdQS2hpbFJpMkRtNjFVSTdMcXRj?=
 =?utf-8?B?bUduQmxDK1IrMzdwUnVxR0FOS0hyckkzYmZhc0g0RjJNUGhYUE9XVmg2T2RR?=
 =?utf-8?B?ZytXZWdEMlhSZlRtMGVrVWozd05YZTltOExjNTNoNTUyTjI0Z0xYUDQ4U2tt?=
 =?utf-8?B?MElhSkJ0YURLNjB2c2JXL3NsUzRuQjhkaU1RUDVJdzMvR1pyOXlqS09RK1Y1?=
 =?utf-8?B?MVFEdEdGL0pjTnRTK0JHNU50VGJQZGxjbnR6Szl3cHF4NE9rSEdVUWtjWXQ2?=
 =?utf-8?B?TnlUL0NxdHpNZlROa0FYb25PcU56ZDRoa3F5aWZ0eVpUdkhjaEdYeDVHOEFt?=
 =?utf-8?B?MVd5eWJOa0p5a1NUK3JzVmNtQysvc05HekNrMGpDUlVvYXpPRkVIa2Zaa3E2?=
 =?utf-8?B?Tk4zZytsdkVzekpRTnFaRWV2TXZyZ2E2aDRmeDR6RysyNmp6ckRFQzgwTGJn?=
 =?utf-8?B?eEdES2oxUVI4eU9IQkw2dGRRZzlrKy9UUHVMV3ZuKzd5OUtMbXl4ekt5bEhm?=
 =?utf-8?B?Mm92T1VDUHlqU3JwN1NXQmU4VVJFZzhIZzhjT2EyU0tnNDlJdGxEbHB0em9j?=
 =?utf-8?B?bEhWR1Qvd2N0MGNIUTNhWVB2THVPZy9zN1o1UGNBWFluYzZuRFhCamRZTFFF?=
 =?utf-8?B?amxodk5na2RCVnhZaVgyKzhGK3RhWk9sZGZUU3BFSW5LbXV6U1VUbDFTTHVH?=
 =?utf-8?B?R3huZlpMRWpZTFhiOWtISVhqZEtRUVcxWHJXQi9JbStVT3lhWERPN2duYjlS?=
 =?utf-8?B?ajJ6WnpRS3JvMTRRc0doZm5xMU0wV3JGZUpJdTRQUUo3ZzRrWG95MGtPZFlj?=
 =?utf-8?B?SjRpUXhlMWRFMjBRNmZId1VuVzZRbU0yMk11OEhkNWM0Qk5lNjdIaFZ3RFd1?=
 =?utf-8?B?QTluSW82MEp1Y1VydXI2ZHZYaWlLUmUxdnhpREZIZmNVbUtoaGNraUxMMTYr?=
 =?utf-8?B?R3cvS0hpQng5RDl4ZHBRdkgvZW5QYzZpdlVacXJxZC9YcTJEWUxxR2hTSXFs?=
 =?utf-8?B?blEwSUI4eFZ4dWlyWVVzeVBMWXdWekdYTmU0ejJGbWhIcHNVQzdYL0l2TVpG?=
 =?utf-8?B?bm11Q2htRUZuVnFwUzhtNzZXd3BlZDJGNGpxR2N6QUF6VXdZU1hGTTBmMUNL?=
 =?utf-8?B?NFc5c0JHanU0SVR2eVlCZEZDQWlJK0FHeitwRjVZMitJMmdvSGxYUG5oRFRh?=
 =?utf-8?B?YnpvNE5LWkNRbXN3Q0o3ei9XNEJZZFdhWmNpU2ptQVhrZHNTd1M0cHg4Skxh?=
 =?utf-8?B?aXhhSlR2UnV2ZVRtbjRZWGUrZSt2eGdFT3kzVlZMWDVUUjNtdGxkR1p5aVB5?=
 =?utf-8?B?T3FtZmFNZWZNVTAxV2hsbWhBRUlYYStsdldabElManNWUFVKK3c4bEhQU1F3?=
 =?utf-8?B?d2ZBQXRLc1c3RFVCdjJrV3pDS0l0UlNYdTF4MERQWDFrdGtEV2FkcEZMc3VY?=
 =?utf-8?B?STZPUTh2NnM5ZWZ2R1BJb1AwNENCUFA0RVBsRFdFSUdDYmp4d3NQWUt0em1E?=
 =?utf-8?B?UzNENEczYWNwZmpUaGhBUXBSZThwc2UrM1hndlFzYXZpTnlQdjNuYlZleElQ?=
 =?utf-8?B?Mm1sQVBrTElqRVBqbzhSQzQ2YUNOU0xOMEFldGtOMk9ReFU0K2FmUTNXOEFo?=
 =?utf-8?B?UHVUSTZNZkVPZ0x3bDRPbnVkbDE3ckNOdGlidzNqVDBJT3lQaStudFk1Vi9K?=
 =?utf-8?B?Y1E3Vk1hTU9pSkFtUjhLUVBQMWxJOUxDeHluaVFLeFg5ZTRqTWN6WUdHV2lR?=
 =?utf-8?B?R3RmZXBQWjJJa2hvSDVkOEJsemwxZXJNVmtDSExqd0JsWFNpSFZxOFlaZnov?=
 =?utf-8?B?VkZjckZFU1ArNjNVSmpVN3VjMEYrcWQycjdmT1llSjVxOTUrSkZtVGhlR0tL?=
 =?utf-8?B?bzgyaExmQnpWenR4bTZVeXJrS2JjcThNa0U4SWxxeHl6V0NLMVA5aEdZbzZ5?=
 =?utf-8?B?ckdCZDY1eUdUMWxxWG1zSWJvbVZabnJzODhDNzI3b2hNd2hUL2xBMmxSL0k1?=
 =?utf-8?B?VjhZc1Rzd1Y5VDY0WkNhb0pMY25LZ2hXZWw1YkF2OEp3NzNxcEkrKzZKNjRz?=
 =?utf-8?B?REo1OXQxbWhvcStWcG5nMVd6WXREK2Z5RVdaaUQ2WmwyblFEbGpUaDJ2bE1i?=
 =?utf-8?B?SWJsS216YUo2bGdBbk9kVEtxcWdPakthV3dNTldtdVpadmcvT1hTRlZiQ3Rz?=
 =?utf-8?B?OExQeFhsTHBzUXRCVTUyOTk5eHRDNU5DTkNLMkR3RldjamNVMFN2TVRFdXdH?=
 =?utf-8?B?eDltUGRKcmkwLzhRemZmVjAvQTA3dEZuZ0xNSjFCb2RHeE5OT0RZUT09?=
X-Exchange-RoutingPolicyChecked: cHwbv+VazKPW0BadgEZHTB+osxsSJ1ojPzK2QNJ26Kb5WDH1VDTCjmA6l0njxFay/jPOCOq4NzZe3OEOdCuS2CvqKWXJ1BbIaiC8dVyM3edV2PfK+nP7mPOunycSU2UsTq/9uMPAAvZML7gcPhiP8XeaIX4CyzqAUUqhmjF8GDsUTW+vWVvwmjFZtQWRfmED6itQgDKG75Wf0MBsZYOn3Lf9JrFiqXBuJ4Q5jR1lTTuxhRk04pL+KV8lnZG4MF9ogVTAClrGYTDV4Ty4WaqemIOOCB2e9D696cwxN/G/FnRjq8Yb68WsjE4SMOTlzZAJlLbp6rc68LYFdH103l9Lig==
X-MS-Exchange-CrossTenant-Network-Message-Id: e8296e69-983a-4c2b-a49c-08df4ed6d9fb
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Nov 2026 11:41:19.7984 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1W9BY1g2q71iemB+5rJk13+D4ell+wx3hIHKuB/64wt9slA0xwi1avm/JE+7dg37rFNq4/wkfw2t7eU2pGFsrQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CYYPR11MB8431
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


On 30-11-2026 15:19, Purkait, Soham wrote:
> Hi Karthik,
>
> On 28-11-2026 11:29, Karthik Poosa wrote:
>> Initialize Xe hwmon fan-control support by detecting enabled fans,
>> reading stock fan control points and min PWM.
>>
>> FSC_READ_NUM_FANS returns a bitmask of enabled fans, so use it as a mask
>> when exposing fanN_input.
>>
>> v2:
>>   - Avoid user table initialization during probe. (Badal)
>>   - Move unused code to appropriate patches.
>>   - Use xe helpers for dmesg logs.
>>
>> v3:
>>   - Rebase.
>>   - Refine a few debug log messages and comments.
>>   - Update xe_hwmon_read_fan_control_info() to return on any stock table
>>     read failures.
>>   - Avoid returning when num_fans is 0 in
>>     xe_hwmon_get_preregistration_info(), ensuring thermal mailbox
>>     initialization is not skipped.
>>   - Remove XE_PCODE_FAN_CONTROL_TIMEOUT_MS which is unnecessary as 
>> default
>>     timeout itself is now 10ms.
>>   - Use xe_pcode_read() instead of xe_pcode_read_timeout().
>>   - Rename fan_control_point_count to point_count in struct fan_table.
>>   - Resolve kernel-doc warnings.
>>   - Add valid check for stock table fan point count.
>>   - Use the fan-enable bitmap reported by FSC_READ_NUM_FANS when 
>> enumerating
>>     fans. This avoids assuming contiguous fan indices and allows 
>> masks with
>>     gaps to be represented correctly in the hwmon interface.
>>
>> v4:
>>   - Clamp unsupported fan masks and oversized stock tables instead of
>>     failing initialization. (Soham)
>>   - On stock table read failure, mark that fan's table empty and 
>> continue
>>     with the remaining fans; fan_input stays visible. (Soham)
>>   - Clear fan enable mask and min PWM on pcode read failure. (Soham)
>>   - Fix FCP_INDEX() type safety and clean up macro usage. (Soham)
>>   - Use xe_hwmon_pcode_read_fan_control() for fan mailbox reads. (Soham)
>>   - Fix kernel-doc for fan_table_type and nested fan_table members.
>>   - Skip min PWM read for fans without a stock table.
>>   - Make xe_hwmon_get_fan_enable_mask() return void.
>>
>> v5:
>>   - Remove min_pwm as it is no longer supported by the hardware.
>>   - Change xe_hwmon_get_fan_enable_mask() return type from void to int.
>>   - Copy the stock table to the fan info only if all points are read
>>     successfully.
>>
>> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
>> ---
>>   drivers/gpu/drm/xe/xe_hwmon.c     | 162 +++++++++++++++++++++++++++---
>>   drivers/gpu/drm/xe/xe_pcode_api.h |   4 +
>>   2 files changed, 151 insertions(+), 15 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c 
>> b/drivers/gpu/drm/xe/xe_hwmon.c
>> index 717845b7e6a1..503f18625338 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
>> @@ -22,6 +22,7 @@
>>   #include "xe_pcode_api.h"
>>   #include "xe_sriov.h"
>>   #include "xe_pm.h"
>> +#include "xe_printk.h"
>>   #include "xe_vsec.h"
>>   #include "regs/xe_pmt.h"
> Maintain the alphabetical order.
ok

xe_printk.h will move above xe_sriov.h

>>   @@ -139,13 +140,51 @@ struct xe_hwmon_energy_info {
>>   };
>>     /**
>> - * struct xe_hwmon_fan_info - to cache previous fan reading
>> + * enum fan_table_type - fan table types tracked per fan
>> + */
>> +enum fan_table_type {
>> +    /** @STOCK_FAN_TABLE: firmware-provided fan table */
>> +    STOCK_FAN_TABLE,
>> +    /** @USER_FAN_TABLE: user fan table written through sysfs */
>> +    USER_FAN_TABLE,
>> +    /** @FAN_TABLE_MAX: number of fan tables tracked per fan */
>> +    FAN_TABLE_MAX,
>> +};
>> +
>> +/* Check if a fan is enabled based on the fan_enable_mask got from 
>> FSC_READ_NUM_FANS. */
>> +#define IS_FAN_ENABLED(hwmon, fan) ((hwmon)->fan_enable_mask & 
>> BIT(fan))
>> +
>> +/* Maximum number of fan control points supported by each fan. */
>> +#define MAX_FAN_CONTROL_POINTS    10
>> +
>> +/* Fan control point index: bit31 selects fan table type; bits30:0 
>> control point index. */
>> +#define FCP_INDEX(table_type, point_num) (((u32)(table_type) << 31) | \
> Should this be moved to xe_pcode_api.h ?
Not needed, these are fan control specific, not used outside this file.
No there pcode consumer use these.
>> +                        ((u32)(point_num) & GENMASK(30, 0)))
>> +
>> +/**
>> + * struct xe_hwmon_fan_info - cached fan telemetry and control state
>> + *
>> + * Each fan keeps the latest tachometer sampling state along with 
>> two fan
>> + * tables: the stock table discovered from firmware and the user 
>> table managed
>> + * by hwmon sysfs writes.
>>    */
>>   struct xe_hwmon_fan_info {
>>       /** @reg_val_prev: previous fan reg val */
>>       u32 reg_val_prev;
>>       /** @time_prev: previous timestamp */
>>       u64 time_prev;
>> +    /** @fan_table: fan control tables */
>> +    struct fan_table {
>> +        /** @fan_table.point_count: number of fan control points */
>> +        u8 point_count;
>> +        /** @fan_table.fcp: array of fan control points */
>> +        struct fan_control_point {
>> +            /** @fan_table.fcp.temp: temperature in degree celsius */
>> +            u8 temp;
>> +            /** @fan_table.fcp.speed: fan speed in percentage */
>> +            u8 speed;
>> +        } fcp[MAX_FAN_CONTROL_POINTS];
>> +    } fan_table[FAN_TABLE_MAX];
>>   };
>>     /**
>> @@ -194,6 +233,8 @@ struct xe_hwmon {
>>       int scl_shift_time;
>>       /** @ei: Energy info for energyN_input */
>>       struct xe_hwmon_energy_info ei[CHANNEL_MAX];
>> +    /** @fan_enable_mask: bitmask of available fans */
>> +    u32 fan_enable_mask;
>>       /** @fi: Fan info for fanN_input */
>>       struct xe_hwmon_fan_info fi[FAN_MAX];
>>       /** @read_power_limit_from_pcode: pcode accepted power limits 
>> write for the channel */
>> @@ -1084,17 +1125,106 @@ static int xe_hwmon_pcode_write_i1(const 
>> struct xe_hwmon *hwmon, u32 uval)
>>                     (uval & POWER_SETUP_I1_DATA_MASK));
>>   }
>>   -static int xe_hwmon_pcode_read_fan_control(const struct xe_hwmon 
>> *hwmon, u32 subcmd, u32 *uval)
>> +static int xe_hwmon_pcode_read_fan_control(const struct xe_hwmon 
>> *hwmon, u32 subcmd, u8 fan_num,
>> +                       u32 *uval)
>>   {
>>       struct xe_tile *root_tile = xe_device_get_root_tile(hwmon->xe);
>>   +    return xe_pcode_read(root_tile, PCODE_MBOX(FAN_SPEED_CONTROL, 
>> subcmd, fan_num),
>> +                     uval, NULL);
> The continuation line is not aligned with the open parenthesis.

okay, will fix this
BTW, checkpatch hasn't reported any error for this though.

>> +}
>> +
>> +static int xe_hwmon_get_fan_enable_mask(struct xe_hwmon *hwmon)
>> +{
>> +    int ret;
>> +
>>       /* Platforms that don't return correct value */
>> -    if (hwmon->xe->info.platform == XE_DG2 && subcmd == 
>> FSC_READ_NUM_FANS) {
>> -        *uval = 2;
>> +    if (hwmon->xe->info.platform == XE_DG2) {
>> +        hwmon->fan_enable_mask = GENMASK(1, 0);
>>           return 0;
>>       }
>>   -    return xe_pcode_read(root_tile, PCODE_MBOX(FAN_SPEED_CONTROL, 
>> subcmd, 0), uval, NULL);
>> +    ret = xe_hwmon_pcode_read_fan_control(hwmon, FSC_READ_NUM_FANS, 0,
>> +                          &hwmon->fan_enable_mask);
>> +    if (ret) {
>> +        hwmon->fan_enable_mask = 0;
>> +        xe_warn(hwmon->xe, "failed to read number of fans, 
>> ret=%d\n", ret);
>> +        return ret;
>> +    }
>> +
>> +    /* Check if fan mask exceeds FAN_MAX and log a warning if it 
>> does */
>> +    if (hwmon->fan_enable_mask & ~GENMASK(FAN_MAX - 1, 0)) {
>> +        xe_warn(hwmon->xe, "Fan enable mask exceeds %d supported 
>> fans, clamping\n",
>> +            FAN_MAX);
>> +        hwmon->fan_enable_mask &= GENMASK(FAN_MAX - 1, 0);
>> +    }
>> +
>> +    xe_info(hwmon->xe, "Number of fans detected: %u\n", 
>> hweight32(hwmon->fan_enable_mask));
>> +
>> +    return 0;
>> +}
>> +
>> +static int xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
>> +{
>> +    int err = 0;
>> +    int point;
>> +    int fan;
>> +    int ret;
>> +
>> +    for (fan = 0; fan < FAN_MAX; fan++) {
>> +        struct fan_control_point stock_fcp[MAX_FAN_CONTROL_POINTS];
>> +        struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>> +        u32 stock_fcp_count = 0;
>> +
>> +        if (!IS_FAN_ENABLED(hwmon, fan))
>> +            continue;
>> +
>> +        ret = xe_hwmon_pcode_read_fan_control(hwmon,
>> + FSC_READ_STOCK_FAN_CONTROL_POINTS,
>> +                              fan, &stock_fcp_count);
>> +        if (ret || !stock_fcp_count) {
>> +            xe_warn(hwmon->xe,
>> +                "fan %d stock table unavailable, ret=%d, point 
>> count=%u\n",
>> +                fan, ret, ret ? 0 : stock_fcp_count);
>> +            err = ret ?: -ENODATA;
> Can't either of err or ret be discarded ?
>
> Regards,
> Soham
I think we can.
>> +            continue;
>> +        }
>> +
>> +        if (stock_fcp_count > MAX_FAN_CONTROL_POINTS) {
>> +            xe_warn(hwmon->xe,
>> +                "fan %d stock table point count %u exceeds maximum 
>> %u, clamping\n",
>> +                fan, stock_fcp_count, MAX_FAN_CONTROL_POINTS);
>> +            stock_fcp_count = MAX_FAN_CONTROL_POINTS;
>> +        }
>> +
>> +        xe_dbg(hwmon->xe, "fan %d stock table point count is %u\n", 
>> fan, stock_fcp_count);
>> +
>> +        /* Cache the stock fan table for later use. */
>> +        for (point = 0; point < stock_fcp_count; point++) {
>> +            u32 fcp = FCP_INDEX(STOCK_FAN_TABLE, point);
>> +
>> +            ret = xe_hwmon_pcode_read_fan_control(hwmon, 
>> FSC_READ_FAN_TABLE, fan, &fcp);
>> +            if (ret) {
>> +                xe_warn(hwmon->xe, "failed to read fan %d stock 
>> point %d, ret=%d\n",
>> +                    fan, point, ret);
>> +                err = ret;
>> +                break;
>> +            }
>> +
>> +            stock_fcp[point].temp = 
>> REG_FIELD_GET(FAN_CONTROL_POINT_TEMP_MASK, fcp);
>> +            stock_fcp[point].speed = 
>> REG_FIELD_GET(FAN_CONTROL_POINT_SPEED_MASK, fcp);
>> +            xe_dbg(hwmon->xe, "fan %d stock point %d: temp %u C, 
>> speed %u %%\n",
>> +                   fan, point, stock_fcp[point].temp, 
>> stock_fcp[point].speed);
>> +        }
>> +
>> +        if (point < stock_fcp_count)
>> +            continue;
>> +
>> +        memcpy(fi->fan_table[STOCK_FAN_TABLE].fcp, stock_fcp,
>> +               stock_fcp_count * sizeof(stock_fcp[0]));
>> +        fi->fan_table[STOCK_FAN_TABLE].point_count = stock_fcp_count;
>> +    }
>> +    return err;
>>   }
>>     static int xe_hwmon_power_curr_crit_read(struct xe_hwmon *hwmon, 
>> int channel,
>> @@ -1632,17 +1762,12 @@ xe_hwmon_energy_read(struct xe_hwmon *hwmon, 
>> u32 attr, int channel, long *val)
>>   static umode_t
>>   xe_hwmon_fan_is_visible(struct xe_hwmon *hwmon, u32 attr, int channel)
>>   {
>> -    u32 uval = 0;
>> -
>>       if (!hwmon->xe->info.has_fan_control)
>>           return 0;
>>         switch (attr) {
>>       case hwmon_fan_input:
>> -        if (xe_hwmon_pcode_read_fan_control(hwmon, 
>> FSC_READ_NUM_FANS, &uval))
>> -            return 0;
>> -
>> -        return channel < uval ? 0444 : 0;
>> +        return IS_FAN_ENABLED(hwmon, channel) ? 0444 : 0;
>>       default:
>>           return 0;
>>       }
>> @@ -1876,11 +2001,18 @@ xe_hwmon_get_preregistration_info(struct 
>> xe_hwmon *hwmon)
>>           if (xe_hwmon_is_visible(hwmon, hwmon_energy, 
>> hwmon_energy_input, channel))
>>               xe_hwmon_energy_get(hwmon, channel, &energy);
>>   -    /* Initialize 'struct xe_hwmon_fan_info' with initial fan 
>> register reading. */
>> -    for (channel = 0; channel < FAN_MAX; channel++)
>> -        if (xe_hwmon_is_visible(hwmon, hwmon_fan, hwmon_fan_input, 
>> channel))
>> -            xe_hwmon_fan_input_read(hwmon, channel, &fan_speed);
>> +    if (hwmon->xe->info.has_fan_control) {
>> +        xe_hwmon_get_fan_enable_mask(hwmon);
>> +
>> +        /* Initialize 'struct xe_hwmon_fan_info' with initial fan 
>> register reading. */
>> +        for (channel = 0; channel < FAN_MAX; channel++)
>> +            if (IS_FAN_ENABLED(hwmon, channel))
>> +                xe_hwmon_fan_input_read(hwmon, channel, &fan_speed);
>>   +        /* Fan control tables initialization */
>> +        if (xe_hwmon_read_fan_control_info(hwmon))
>> +            xe_warn(hwmon->xe, "Fan control tables are not 
>> available\n");
>> +    }
>>       return xe_hwmon_init_temp_info(hwmon);
>>   }
>>   diff --git a/drivers/gpu/drm/xe/xe_pcode_api.h 
>> b/drivers/gpu/drm/xe/xe_pcode_api.h
>> index f05846931059..387885760205 100644
>> --- a/drivers/gpu/drm/xe/xe_pcode_api.h
>> +++ b/drivers/gpu/drm/xe/xe_pcode_api.h
>> @@ -87,6 +87,10 @@
>>     #define   FAN_SPEED_CONTROL            0x7D
>>   #define     FSC_READ_NUM_FANS            0x4
>> +#define     FSC_READ_STOCK_FAN_CONTROL_POINTS    0x5
>> +#define     FSC_READ_FAN_TABLE            0x7
>> +#define     FAN_CONTROL_POINT_TEMP_MASK        REG_GENMASK(7, 0)
>> +#define     FAN_CONTROL_POINT_SPEED_MASK    REG_GENMASK(15, 8)
>>     #define PCODE_SCRATCH(x)        XE_REG(0x138320 + ((x) * 4))
>>   /* PCODE_SCRATCH0 */
