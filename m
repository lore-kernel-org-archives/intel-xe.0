Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF7D9606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 05:55:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mUI7Q11I
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B2A3710E0BD;
	Mon,  7 Dec 2026 05:55:54 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1E89210E0BD
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 05:55:48 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796622950; x=1828158950;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=yN2v2SO2SJEmDqMo0Igdqxn9wxAn0L0Nv/jgGyQnALs=;
 b=mUI7Q11IeOdg2y/i0ppzhTg3b5l79oXIPTPm4BHHNAt9DwoaTThGXyR5
 8I+/5tZhEe3C1zFpoWQAQd5F/5YBomE3d21hRCPXD/amJek/v+jQb2z1P
 1iJEOjs0RwQl/fnh0p3jVhE+aIV4DiVcAXqWwjzl22e4FzGL189HQzoD8
 vrEcHocYaR+gteXsehCafBf59OoSka9Te8L4RePefud8fNej4kZf6hqTh
 q2svmDeMCE3k0M5chJi+tWfmxI5EbJkM/9cN98AGYB8ilG5EgwWcfQJQd
 yyEt+A+eK3EaBnRPWFco9MkY47WsPpNrh9hgs5ZRoDXDyGDsfTc8N1P42 A==;
X-CSE-ConnectionGUID: RriYLPUnS9udvGM4FhkKkw==
X-CSE-MsgGUID: jQ5YTfWwQ8SHmPWreqlW1A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="271962"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="271962"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 21:55:48 -0800
X-CSE-ConnectionGUID: JLpgmetuTGWNwm/nsc7TfQ==
X-CSE-MsgGUID: oGHGFtU2Qh+2f4yp/1wYkA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14600052"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 06 Dec 2026 21:55:47 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 21:55:47 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Sun, 6 Dec 2026 21:55:47 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.64) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Sun, 6 Dec 2026 21:55:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=LdHItNv+u06ecd0zb7stFr8CImZGj1Rdr4kgu3zJeZWoDTedYjBzel1g3NyVz26mF1X90QYUCO03GLcxAp7bplWv5hBAr+8dHzJEbF5GAVmVKliNO3+JPS4IpnmWt87iJQo1Vubk9cku053S15xr6qfObGPj4IIe4SaIQ8N0BurYE2h28tL+08vRhQzgUSnWAcjT9ELG8Ei97aPKq3kX4gTXsWVN2weF23dee5p9BnjE6KbZB40XGr5UOSg8HZWmqelayF262WzhFdYUmzPZhHiKE4DG/liA5R7B29PurCg7jUt4RXQX5n1AEN3HAAbJfJmx8utW6gDaOPGdEk0S6Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uLG95qzGCYq2cs3ROMmsIol2Y52ecCYi3ZBTEtrQOpA=;
 b=JjLU6vmExhTZccx3IT0AhMglGfvBLQyEYvZUsDP92teYC43L1MmS+Eqxq4ZIM4f8OVJshovjigk72Yel6jidheaClv8GZ67kGEOLZHtr0K82mkRNJutXJ7fVpejMl7Sunz0AKVWYhPmWFrnf6x3TwC3qwNCe+gyqJtNWW6qRo9b7iKw7zWh1mD39HvydmQm0G9Wcrl2qjFsNizCEc8OGtACxImDsQtDbHLJIxLW5gcBDhqStBKQ91xOsuz8ZzycNCdtDau9IpsYlws/tJC/4WHo49PTILa4uWiodOk5ThI8lAbiBE+Mr8uYMBmdNJ9bBfT9az4hmRfjXGzxePkvYsQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 SJ2PR11MB8401.namprd11.prod.outlook.com (2603:10b6:a03:539::19) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 05:55:37 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%4]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 05:55:37 +0000
Message-ID: <65459afd-43c9-482a-bbb2-9d260485cb69@intel.com>
Date: Mon, 7 Dec 2026 11:25:30 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v3 3/3] drm/xe/ras: Suppress reports for repeated DB-ECC
 errors
To: Mallesh Koujalagi <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <badal.nilawar@intel.com>, <karthik.poosa@intel.com>, <sk.anirban@intel.com>, 
 <raag.jadav@intel.com>, <himal.prasad.ghimiray@intel.com>,
 <tejas.upadhyay@intel.com>, <aravind.iddamsetty@linux.intel.com>
References: <20261204140748.2397546-5-mallesh.koujalagi@intel.com>
 <20261204140748.2397546-8-mallesh.koujalagi@intel.com>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261204140748.2397546-8-mallesh.koujalagi@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0019.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:179::13) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|SJ2PR11MB8401:EE_
X-MS-Office365-Filtering-Correlation-Id: ae034f00-862a-47b5-c1ce-08df5426b6ec
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|366016|376014|11063799006|4143699003|6133799003|261009223027099003|261009221227099003|22082099003|18002099003|56012099006|10067099003|261028144727099003|261102123227099003|261022105027099003|261026121527099003|261026140227099003|261021123027099003|261021121427099003;
X-Microsoft-Antispam-Message-Info: 1eWqGCwa4nC1qyYxd8+AYhus+pv5X1fMrT7EYyB2vfolPQdviO8eDr/+LL7WZDFPzPb8qJoQ3FDo3CS2+dZQX09tfaUX1WbaDeHsOB7SZl6HVMt35vYxh82EA2D09K4Ka6KuJF9bx6zbdjdxSmqWUEwHRftLrvhEFcoESjpB6GTIomX8e1SFz41Rp5bcWJssmM4xDbKMXasOW5SUYgsqUszqD++0dytcZnHUUGqFE5KP9aym1ENd1h7gnCf2C0Ka88veUfUuwXN45R5WNz+FpWbywZbm6ddboP4jGpJnbQ7RE0rMfJI0NRUxukZR5S6eyxRJ5hZrL9JRYGUyFEHJ3t2PJ+ERaVOGaJlGrhvIx02n0qVVupkyQJuQ8x9SX6F60Ki/ccaI8kg2f4W4chQkeFNXbr9Lr8Uyks9jCH/P9lBg5L/GdTVpt9jVkFb+Rc6DA961wzcNbujJXLsoANrssoaVI6qi+PkNP8jSyoTYZ2KTh3dvHwL8hEVlfBeHRoyzdCGaM9Wi1wTfKM6+XP/d01DnoGRtpashGGBMv1MSWTAC3uZQtga61HVk5wFD16dQM/UqDOEfnCI4JCscxWqxW/2UOlxHhHSFnQ1LuqnCvV1sJItLluxP7+Jp5Fb/62TdnRGEsevFxupFaWRQsI41pMLOU+a5HQuFSKGoU6OeoqU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(366016)(376014)(11063799006)(4143699003)(6133799003)(261009223027099003)(261009221227099003)(22082099003)(18002099003)(56012099006)(10067099003)(261028144727099003)(261102123227099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021123027099003)(261021121427099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?THBqWERHYVFVRjdZa2F2QURQQjYwa1Y3WlpRVlpoamFpb0l3bmYyK3hYNktn?=
 =?utf-8?B?R1dYSGlqU0pNOTZiT0RCemlRaUN2dFMxWUpTd1VvdERvSXI2YURrRUUwMW9S?=
 =?utf-8?B?QTlRS0FhRzJsS05pRU84UjBaRUpRbUl2ODFwbXArTzIxTnZOWUlmZTl2Z25h?=
 =?utf-8?B?OGEyemJaUVBpYncvZTc3U1p6UnVlMFV0d2hnaWtaWEROUlpNdFVySjFFSFoy?=
 =?utf-8?B?b1BLQk42eHFmV09mKzI2OWZGcDFIbmZNQ0dtQU11Nko0OVcvOW5YWnZDd2ov?=
 =?utf-8?B?WCtUSnhHaUdyTzFwNDRXUWE3NVIxV1NhTDc1WEoxUjhWNmMzbWcrWGZHZVJw?=
 =?utf-8?B?RTREU1kxQld5NEV2S0I4V282YmhxdHJtbytLdm1BMnhzK1gxVHRJK0VRMGVM?=
 =?utf-8?B?ZmMwSlhER2lGOWxyV3VlTkpwNFJCYUxNY2NNM05UdTlBdjhvRitVRThxRUFt?=
 =?utf-8?B?Ym5WSGRObVo0L1p3Q1F1QmdkRjdvVVM0OWpsTHJlQmtLYTFWeldSZUU5VWV2?=
 =?utf-8?B?QlVkeU1DRkRaMTVkM2l4N2loa0RVUDZkNjFJN09RS3BZbTlGMzRUY3Qra3JS?=
 =?utf-8?B?Z1hvS2t1bnhzWUZNMjlvZDJMV1JxRHhwM29CTGlHOXdQUWZiQnpHRS95NW1q?=
 =?utf-8?B?elAvYWJQZElKaFljbHVLcVFWNEVMMEFKQ1FERVhHNk9BOFhXQzE4akpsNkRN?=
 =?utf-8?B?QnVKaW9Sb1NPTDBkRk9McFBVdXdZemJaMGwyQ2tlK1daalpsVEJlMXIrV0pr?=
 =?utf-8?B?SnZDN284SjNJakt4VXd6UHN2dGVUZnBVUnVJTXpob2g1Q3dJcXQ3MWJkL1p6?=
 =?utf-8?B?aFpoalJ1Y2xNcDhzQ0pmcVpmMVo0bXZoWFBTUER1QmFpWHZ4VW81TnVwY2lI?=
 =?utf-8?B?VzlkMEgzWnAzR1Fqejc4amhMSDJIYTl6ZzdyazdYdE1WUDBlaUFZcm50U2Rr?=
 =?utf-8?B?WDZMeE5zUkxTTzBJblcvdnFyaHBkbC9NS3dvRHRSQ0s1aXp3RG01aUZvVG1O?=
 =?utf-8?B?U2hBU01GMmFPcFhac2p4am5mblEzQW1Cb0VhYTFNKzY3WnZsbGRiM3RUZTk1?=
 =?utf-8?B?NGx4QnlyUTZIQjIrNnI5NkJuMTFQcXdDR1o4dXBqU1lJaWVONjNiY3RLeFNL?=
 =?utf-8?B?aFVRWmNSR2NYeG0wcmlCWk5RandINGI1RjMzNU5GTTloNTBIYmlEbEM2Wkx4?=
 =?utf-8?B?a3NOSjN6RGZpaWJ3a29HaVdUTGhyNHpNTDdUWnBybzVZSi9GQ1k5Q3RheHo5?=
 =?utf-8?B?eWZ5U0UwRCsrUkY1RGFKSEFXWS9va2tuUGtJQ3VadGY1UGRtRmxlaC9IZlk1?=
 =?utf-8?B?aDQ1QWtkeWdpWWVDYlJVYlVPaU5pYzhaNTV2UkZ6akl3UVZvcjByNXhYS2NV?=
 =?utf-8?B?TVFPbmxab2w2UTE0ampFSjZjSjQ5UkpSNFcwM0lWZTlEbTRNaUtvNmtTRzRr?=
 =?utf-8?B?SEFvZlFVMkZzZFcwUUFqLzMzWm1raDMrWkhSSEluYUcvMk5QQmx6RmFaZDU3?=
 =?utf-8?B?N2MzanNQNUNqZmNDMFNUSE1MWG1QR3Y5ZHVUUlI3d1VnS0I3ZmxoMTR6RUlJ?=
 =?utf-8?B?RU5tbEx5SWN2aTJDZjVTa004WmRGUW5kVTZyd1NBdkwza1FXMmFCRURHMHJ6?=
 =?utf-8?B?Nm9IZWdJSEgwSFlHVDgrRjB5VWNUdllZbHVHSHhDRHJtTFNDRjVmSDVva041?=
 =?utf-8?B?UkkrT21tYzQrMUpScFU1OS9vNTBWam5NaXlENHlyTU1OZ0ZsSittV0FlTHF1?=
 =?utf-8?B?YXdVbVRhYWIwK2RiOC9UL2pZZ05WbFFTblVtWUxSNWR4UWpKKzNxNVJqeGkr?=
 =?utf-8?B?UWdkMEhzTGNaV2k3dkYyaE1adUJKbFZ5ZVNtU2QzL21zZ3JuRlgvYUtNN1Nm?=
 =?utf-8?B?cC9KVjVMY2hJSEJ6ZTNnbUZJTnpsNUxDdkZnRWlMQXVZOE8yS0gvL0krVGZs?=
 =?utf-8?B?dUZ3RWU5SEJWZE1OVCt0UTZiUGdVd0ZLQ096QVMydXYyQVFpcmxRdFZKdUtN?=
 =?utf-8?B?dzdnVUNSaUFLZitUM3I2RXdHb1RoeDA3cGxMdzFyc2kyY1lYN2xOWTI2RFls?=
 =?utf-8?B?SEVtWHpKMi9Fem5wWkZzeGt5clZSMjM5NTlTdmVwazlWcDg0ZGk5djRyY1ZX?=
 =?utf-8?B?ZURhQlhjVmNiLzRzMzNaREwwN043TFdGTDhMSFJ5ci8vZWxSemE4WHRmNkxT?=
 =?utf-8?B?WkRCTmJwRHBMUDcxcHBHR3lLUXc1WTdhMllCdHBlTTN2SnVLZkFlRGppK2sr?=
 =?utf-8?B?ZjZFOFJYcHQzWnJlQ0lVdGx4MGNnQjVUbFQwV3Z2ekdYSXhDckhMOWlWVU9J?=
 =?utf-8?B?aE5pekg0MGhLT1FVWVk4MzNLcFMzT3dTN0JIa3IvdHJzTWN4ZDVxZz09?=
X-Exchange-RoutingPolicyChecked: eHir24qXqlX99foAKwr7qs8kSbh91AmLUcHIE3phwFvema3nID2hNdfFoJOeuOnmrSIyep6tHPPTvdoUDjSPDRIh3fw4UJ9bwUIfB5f9MeheQLR0kBN52qqMe2By6ZcMJ5Jf3zq80qYsRW8fyIZqMRB5CA/pgOdHV/Y6zs36GvK21QLNDNjJLHY+gEJlSTdSPhLVpGOXhuIz8YjEd1i3ws3u7/ouh6J1GSUkpqSbwQsuX2J6UjuohCYI6IrouBps9gTAFE+kCPbDxhBUp7ZkKJ7RXGVbfOHa+MGwZM7hPXwu+Kc92lM3U2Ni7SvkEJ+Cr1AM3gJSqn3SchTUutgP0Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: ae034f00-862a-47b5-c1ce-08df5426b6ec
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 05:55:36.9615 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: jHx02Bigj0GRszapYZVIwlsDo4LWEq/jSRm5jXOGyB6a0RVEe3MJSTz8qbbwE4Uoz+AI05ya6DSQIlmr7IHD8A==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ2PR11MB8401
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


On 04-12-2026 19:37, Mallesh Koujalagi wrote:
> Repeated DB-ECC errors can be reported for pages that have already been
> hard-offlined. Such errors are not actionable, but they still generate
> log messages, error events, and CPER records.
>
> Skip reporting when a repeated error on a hard-offlined page is handled
> successfully. Continue reporting error handling fails.
>
> Cc: Raag Jadav <raag.jadav@intel.com>
> Cc: Riana Tauro <riana.tauro@intel.com>
> Cc: Himal Prasad Ghimiray <himal.prasad.ghimiray@intel.com>
> Cc: Tejas Upadhyay <tejas.upadhyay@intel.com>
> Suggested-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
> ---
> v2:
> - Let the memory handler decide whether to skip the reports and send the
>    event after the handler. (Rodrigo)
> - Remove info log from xe_ras_process_errors(). (Riana)
>
> v3:
> - Set quiet flag in handle_page_offline(). (Riana)
> - Change xe_info to xe_dbg.
> - Handle DRM-RAS event properly. (Sashiko)
> ---
>   drivers/gpu/drm/xe/xe_ras.c | 70 ++++++++++++++++++++++++-------------
>   1 file changed, 45 insertions(+), 25 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
> index df1e3901b4e0..b91ea158879a 100644
> --- a/drivers/gpu/drm/xe/xe_ras.c
> +++ b/drivers/gpu/drm/xe/xe_ras.c
> @@ -301,7 +301,7 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>   	}
>   
>   	if (action == XE_RAS_PAGE_ACTION_OFFLINE) {
> -		xe_info(xe, "[RAS]: Page address 0x%llx offlined\n", page_address);
> +		xe_dbg(xe, "[RAS]: Page address 0x%llx offlined\n", page_address);
>   		ret = xa_err(xa_store(&state->offlined_pages,
>   				      page_address >> XE_PTE_SHIFT,
>   				      XE_RAS_PAGE_OFFLINED, GFP_KERNEL));
> @@ -312,13 +312,14 @@ static int send_page_offline_cmd(struct xe_device *xe, u64 page_address,
>   		xe_dbg(xe, "[RAS]: Page address 0x%llx already offlined, removed from queue\n",
>   		       page_address);
>   	} else {
> -		xe_info(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
> +		xe_dbg(xe, "[RAS]: Page address 0x%llx removed from queue\n", page_address);
>   	}
>   
>   	return 0;
>   }
>   
> -static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw)
> +static int handle_page_offline(struct xe_device *xe, u64 page_address, bool notify_fw,
> +			       bool *quiet)
>   {
>   	enum xe_ras_page_action action;
>   	u64 addr;
> @@ -364,10 +365,12 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>   	case -EEXIST:
>   		xe_dbg(xe, "[RAS]: Repeated error on already soft-offlined page address 0x%llx\n",
>   		       page_address);
> -		if (page_is_hard_offlined(xe, page_address))
> +		if (page_is_hard_offlined(xe, page_address)) {
>   			action = XE_RAS_PAGE_ACTION_REMOVE;
> -		else
> +			*quiet = true;
> +		} else {
>   			action = XE_RAS_PAGE_ACTION_OFFLINE;
> +		}
>   		break;
>   	case -ENOMEM:
>   	default:
> @@ -379,8 +382,10 @@ static int handle_page_offline(struct xe_device *xe, u64 page_address, bool noti
>    notify:
>   	if (notify_fw) {
>   		ret = send_page_offline_cmd(xe, page_address, action);
> -		if (ret)
> +		if (ret) {
> +			*quiet = false;
>   			return ret;
> +		}
>   	}
>   
>   	return 0;
> @@ -451,7 +456,9 @@ static void process_offline_pages(struct xe_device *xe, u32 cmd, void *req, size
>   				((struct xe_ras_offline_list_response *)resp)->max_entries;
>   
>   		for (i = 0; i < common->pages_returned && i < XE_RAS_NUM_PAGES; i++) {
> -			handle_page_offline(xe, common->page_addresses[i], notify_fw);
> +			bool quiet = false;
> +
> +			handle_page_offline(xe, common->page_addresses[i], notify_fw, &quiet);
>   			/* The pages are already offlined by firmware */
>   			if (!notify_fw) {
>   				index = common->page_addresses[i] >> XE_PTE_SHIFT;
> @@ -569,6 +576,18 @@ static void ras_send_error_event(struct xe_device *xe, u8 severity, u8 component
>   	xe_drm_ras_event(xe, drm_component, drm_severity, value);
>   }
>   
> +static void ras_send_error_event_once(struct xe_device *xe, struct xe_ras_error_class *counter,
> +				      u8 *sent)
> +{
> +	u8 component = counter->common.component;
> +
> +	if (*sent & BIT(component))
> +		return;
> +
> +	*sent |= BIT(component);
> +	ras_send_error_event(xe, counter->common.severity, component);
> +}
> +
>   static inline bool is_local_sw_error(u8 uncorr_type, u8 fault_code)
>   {
>   	return uncorr_type == LOCAL_UNCORR_ERROR &&
> @@ -609,7 +628,8 @@ static void punit_error_handler(struct xe_device *xe)
>   	xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_COLD_RESET);
>   }
>   
> -static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
> +static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_array *arr,
> +				     u8 *sent)
>   {
>   	struct xe_ras_soc_error *info = (void *)arr->details;
>   	struct xe_ras_soc_error_source *source = &info->source;
> @@ -631,6 +651,7 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
>   		if (csc_error->hec_fw_error) {
>   			xe_log_comp_fatal(xe, SOC_INTERNAL, &arr->counter, sizeof(arr->counter),
>   					  "CSC error detected: 0x%08x\n", csc_error->hec_fw_error);
> +			ras_send_error_event_once(xe, &arr->counter, sent);
>   			xe_survivability_mode_runtime_enable(xe);
>   			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
>   		}
> @@ -641,6 +662,7 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
>   			xe_log_comp_fatal(xe, SOC_INTERNAL, &arr->counter, sizeof(arr->counter),
>   					  "PUNIT error detected: 0x%08x\n",
>   					  ieh_error->global_error_status);
> +			ras_send_error_event_once(xe, &arr->counter, sent);
>   			punit_error_handler(xe);
>   			return XE_RAS_RECOVERY_ACTION_DISCONNECT;
>   		}
> @@ -654,7 +676,8 @@ static u8 handle_soc_internal_errors(struct xe_device *xe, struct xe_ras_error_a
>   	return XE_RAS_RECOVERY_ACTION_RESET;
>   }
>   
> -static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr)
> +static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_array *arr,
> +				      bool *quiet, u8 *sent)
>   {
>   	struct xe_ras_memory_error *info = (void *)arr->details;
>   	u8 cper_sev = ras_sev_to_cper_sev(arr->counter.common.severity);
> @@ -694,16 +717,18 @@ static u8 handle_device_memory_errors(struct xe_device *xe, struct xe_ras_error_
>   			break;
>   		}
>   
> -		ret = handle_page_offline(xe, info->sw_address, true);
> -		xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> -			    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> -			    "Double-bit ECC error detected at sw address 0x%llx\n",
> -			    info->sw_address);
> +		ret = handle_page_offline(xe, info->sw_address, true, quiet);
> +		if (!*quiet)
> +			xe_log_comp(xe, ret ? cper_sev : CPER_SEV_INFORMATIONAL,
> +				    DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
> +				    "Double-bit ECC error detected at sw address 0x%llx\n",
> +				    info->sw_address);
>   		/*
>   		 * Wedge the device with a bus reset for errors that require SBR to recover.
>   		 * TODO: Trigger SBR using pci_reset_bus
>   		 */
>   		if (ret) {
> +			ras_send_error_event_once(xe, &arr->counter, sent);
>   			xe_wedge_declare(xe, DRM_WEDGE_RECOVERY_BUS_RESET);
>   			return XE_RAS_RECOVERY_ACTION_RESET;
>   		}
> @@ -892,6 +917,7 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   			struct xe_ras_error_array *arr = &response.arr[i];
>   			enum xe_ras_recovery_action action;
>   			u8 component, severity;
> +			bool quiet = false;
>   
>   			component = arr->counter.common.component;
>   			severity = arr->counter.common.severity;
> @@ -899,24 +925,15 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   			if (!ras_counter_is_valid(xe, &arr->counter))
>   				continue;
>   
> -			xe_info(xe, "[RAS]: %s %s detected\n", comp_to_str(component),
> -				sev_to_str(severity));
> -
> -			/* Send event once per component */
> -			if (!(sent & BIT(component))) {
> -				sent |= BIT(component);
> -				ras_send_error_event(xe, severity, component);
> -			}
> -
>   			switch (component) {
>   			case XE_RAS_COMP_CORE_COMPUTE:
>   				action = handle_core_compute_errors(xe, arr);
>   				break;
>   			case XE_RAS_COMP_SOC_INTERNAL:
> -				action = handle_soc_internal_errors(xe, arr);
> +				action = handle_soc_internal_errors(xe, arr, &sent);

No.. Please keep it consistent.

Why can't we keep it at the start and add a check in the starting for 
hard_page_offline?

if (!is_page_hard_offline(xe, arr))
             //send event

Riana

>   				break;
>   			case XE_RAS_COMP_DEVICE_MEMORY:
> -				action = handle_device_memory_errors(xe, arr);
> +				action = handle_device_memory_errors(xe, arr, &quiet, &sent);
>   				break;
>   			case XE_RAS_COMP_FABRIC:
>   				xe_log_comp(xe, ras_sev_to_cper_sev(severity), FABRIC,
> @@ -929,6 +946,9 @@ enum xe_ras_recovery_action xe_ras_process_errors(struct xe_device *xe)
>   				break;
>   			}
>   
> +			if (!quiet)
> +				ras_send_error_event_once(xe, &arr->counter, &sent);
> +
>   			/* Process and log all errors and then trigger highest recovery action */
>   			if (action > final_action)
>   				final_action = action;
