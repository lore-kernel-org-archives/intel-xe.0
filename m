Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 854F9606A695
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:24:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=djbERa+Y
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4B9B810E7E1;
	Tue, 29 Dec 2026 06:24:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 313F910EA28;
 Tue, 29 Dec 2026 06:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798525443; x=1830061443;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=BSzwH8tsKL886yaInEsXkW69tiMlpvoz6qxcw+zmCqI=;
 b=djbERa+YJjRDXmhrthsWIKSI2nlPVWwvI7U/droGphKOqb5RoPsZ5DqC
 J2876CVBBoJN0kzSfXNvqNaoMb8Tv+PWaEtb06EqxNUeNW9S8uRPWGdFF
 9VFebJfcoZUQHGa4gvPJotjodIY1h7j3JiJdPrNDjfjZyZ6mXMKMmOUQx
 Pn6/hTEBQ4zJWLLR291gWja1jRaE84pcdQdwP5OxZLBQOw1E8RQW68ByS
 wHCwdZw2rZe0U2tw1s1qVGxVT2dkSFN/HLiQ6hrAeB//2fRuvMqSTdtLt
 P6IbrX1KBM7Mj8C4KK88wBsmoD1vEQTtbtaAfXjU+80qUEM7xqhtDcGPy Q==;
X-CSE-ConnectionGUID: cak9GdE1Tv+ypWQl23G74w==
X-CSE-MsgGUID: pXmQNRkHRNyjtWCi4/CfLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7455480"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7455480"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:24:02 -0800
X-CSE-ConnectionGUID: TV7olPhSSIOkTLoMnhAXcQ==
X-CSE-MsgGUID: Ezno64m4TxWrZSvMhf4XVQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20917071"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:24:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:24:01 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:24:01 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.54) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:24:01 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=QnRzv4uJs3qt0njDlFvV4024RZU6A/vTcLARRMJUEFHNmORU1ePFtFZ0utnXq/H8um1n/upZ1CAknVNYcSZ+Nm9bKzkfHLM8G1G/rAPVXea69DJJRDpgsh0ENOKQeopMlTxdLC7eQYfuJjDj/0F6hqBOnbX9mMaIMGpCx1lljJaQq6YiJNTfCqHwjbjjBFTS6hiYpZLZHu2BIZJakO0rraG1xrypnQsvp6XZVApkvmkt4d8vcZfRXmdFEQPpKFWIQ5WMqYRsDo/DgVmS8QMNMl30RGcjQLO3aLZywSu7H31Rm+ML7E19imzQqn7Qf78q4NO40pWO1UnAU5iZyNjxyg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=BSzwH8tsKL886yaInEsXkW69tiMlpvoz6qxcw+zmCqI=;
 b=gZVUmIWN3p8Lc6vFMGifQDaGvN/vgcq3wOTOXGa18oSfNIbArmMBD4dMrLFjDlKxqnQI+mBWmUiSi1YawFaBSzKPpZR84jhPt5WWUdEI8VYr7VZ7MhQP+6mXtxp5ZyDdWV3CWi3T28/TW2L/cdiPOBOHPG05Ng6xEA4r/szr3Up3Llwnjtz8CKakpyHa5EzcxICTxrPg2F3Ye9whNpiypAOhqG7A7PXQr0wRL9mts1UU/oXOXEjU6/3r+p5p+zDgUNuC43kIrzfcO9J1tOmuwHRlZlrKBvB7aMEX+g8oFyLUlsFMZEBbF1cKnXRshENh4uacIlDtYdHVN54DixRh0A==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by SN7PR11MB8065.namprd11.prod.outlook.com
 (2603:10b6:806:2de::21) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 29 Dec
 2026 06:23:58 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:23:58 +0000
Message-ID: <fa5c2a12-9ad9-436a-bea9-220fc52743b5@intel.com>
Date: Tue, 29 Dec 2026 11:53:51 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 10/16] drm/i915/dp: Account for the MSA WA in SST link
 config selection
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-11-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-11-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0122.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d0::14) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|SN7PR11MB8065:EE_
X-MS-Office365-Filtering-Correlation-Id: 333b55e8-09d9-4b14-c22f-08df65745250
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|261223233116899003|376014|1800799024|23010399003|18002099003|22082099003|261021121427099003|260925021911599003|260925021311599003|260925022911599003|261022105027099003|261022075727099003|261021123027099003|261026140227099003|261026121527099003|261102123227099003|261028144727099003|261009223027099003|6133799003|11063799006|4143699003|10067099003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: Xgb5lKOtqxu7qYmdh+TVomIKAdeIJrm5CRRLAj7VIkbD41PRr4nEU0ej2NIO+lyBtmeDQibkzkDyAGQ8WG4KnB2PEik0tfddxLKvhPQJhVpVbGPfgz6ycJ297vvoENhoV4dOL6eFLI+vrF9btCQd00bhWzs1oXsaZBl2Mo+U02FM5IWGWasn2zRGXyceB2VIbQeUDpSUXBO1HKJ+ps+D/NHuupNRSPFmb1uYoEsyyyunXhnOwUX6oe74ygBTtJG6lhpHO0UAbJQ+/wpKc5/orrR1ZyNokXsUs3JWE9tV5WuSsgU0V93cweksb59580wd9xLkWh2wtbhnYIW7nVhrGSM6ECUjkLGiUZYvT/ANrJOetTHHmNbn2r+D60MkBC80M/d7lna4aB1mPmcB+h47c5XsmuOC2YlwdMAG4ugIbUZ8DkfWL+A16TFQjytxrkkleu/Av1Zb1N0vN3vkBiD9NCQA8+6T8P6hIwnqRMk14z4LlJ05JTvhG9HgLLqIwNcu++8i0tGcD8zwjonTk+Tyimmn6Mrxa4BBo/3ctLOncqUnr63fXUdvXXF7/SmO+X62XaS0+KNwJ4XKajX85x8Y6AKj1cKz0BRCikrIC2VXPJCMzqEWla2qA2GGG7hp3Ix/HDcnuoc4rqZXBe78a7hL991k56rtNlR6CLbi6POD6EM=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(261223233116899003)(376014)(1800799024)(23010399003)(18002099003)(22082099003)(261021121427099003)(260925021911599003)(260925021311599003)(260925022911599003)(261022105027099003)(261022075727099003)(261021123027099003)(261026140227099003)(261026121527099003)(261102123227099003)(261028144727099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(10067099003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WkcwcmdxUCszYjRiVkM4bEh3MzAxWW1wOEJsUWdWV0FlQVZPdXB6Z3QvV0J2?=
 =?utf-8?B?YTEzUC8yQlM4MmtoNGs1cVdGeTFZRnhBOFFxV1hQdlNJdCtRK0ZtcVNSdmlW?=
 =?utf-8?B?SXdYNlhLclZTYi9GYXBjcmpqZmhpYTRkRmFTSmNUY2VVRkdxa3REQUgxNGV6?=
 =?utf-8?B?b04wMGpoWVRrVVpYc0dkM1ZoRFd4dEE5bUVFOEYreHVVa3ZuM09vQ0RsZ2Zp?=
 =?utf-8?B?Z2haN2pwRDdZZHBuVkYweHRtYzRyOFFkd3FDL2pob2NjMHRoSVhyNERvUlRU?=
 =?utf-8?B?OHlESkl3K3Bpd3J6cDNwMzg1NDZFYXVhR055NGY3NjVxRkxtUDJieE0yUTdl?=
 =?utf-8?B?SzVNUzlzTzBFQnBKc0ZwNWNTK0RseklueFN3elRpVGR1VlgzOWZ2QiswcTNQ?=
 =?utf-8?B?ei9SSDZTYlg1WkV1ckZ3U0gyL3hIUkN2cldXOUU0cjZLdUpzQzRUaCtsWWdv?=
 =?utf-8?B?UW94cUlRVTViYVh5OW5pdjlQN2xRREdNZ3NsTTBxL2hpNThqWG1DNGYwMjhw?=
 =?utf-8?B?UEo3SHoxNFBVM3pXdnc4aVFKV3R0emExMkF1VGxseTAvcWdZcnp0UXBqcWwz?=
 =?utf-8?B?Tmd4ZDZKWWUvZVd0emF4eXB1NlVJZlVwMklIanFTK1JiOWZxWGkwY2Z3dDlB?=
 =?utf-8?B?STcxUmNnSE5uUmNGSXlnRUM5cW93VGFyT3Q4S2RmS0d3VjBTaG54QzkwVlNj?=
 =?utf-8?B?TCtUOEJtQjVWcFo1NkhxZ0VQMUswSld0SERQY1lZcm1NVjEzeGt1enRNNGpK?=
 =?utf-8?B?VTRtZmNuNGpQQUQ3UjBTWG96L3c3Vis0REdiMDk2SXNxMjI2SVpkQ2FGUmlT?=
 =?utf-8?B?aXFDVjZuSVBFMXk1eHpiVnVxRkhOdXErVjd3RkZKL0pvWVJVUWRkVko2K3kr?=
 =?utf-8?B?SHhpb1pvTGh5YUhGNDF2VFJpeXhxbWM2dVBqZlRCK1o2VGQwVzBjZlhwa2k0?=
 =?utf-8?B?SGFzTW5CU2x5RDlNSkdpRldQVExPeFFrbEVjZEQyN0J0L0w1dWtWTndMMEs2?=
 =?utf-8?B?bGNCeXk5VG1CbzBIUUxPVDBKME56NmsxR1hhWG8wb0xscGpSNzhLdGJSYWlC?=
 =?utf-8?B?UThxekUyQlptYWRxN3RlR01kdlRza0tTVUhSRWFkM0pleTNmMXZTQ3YwemdK?=
 =?utf-8?B?Vit0cGlTekZXR1ZFWWp6aFNSdEFsTVRON1QrcUdDVWRkbC9UUTFsOGpYdm1U?=
 =?utf-8?B?dWpUL2JvRVdFRTg2dVArK2FFY25hd2VQTlE5N21reXI4RFBwRHJ6SEdDWEZM?=
 =?utf-8?B?UmxOVkJDMlhiTnBsblFicnNxZ1pTeDZyR3h3WldLQVk5eGpub3pOOWhuTXhD?=
 =?utf-8?B?QXlYZW5KMFB2aHd5NmVJZjE4NDVNOCtmbnpXMjZBT2dOSHBiMWxKR2VuRjdC?=
 =?utf-8?B?TmVBeFVnSDk5bmNhZUhFbStqT1hGL2RCTGFuUHo2YmFGMWhQYkdndzVXL05R?=
 =?utf-8?B?b0pMdml0UDFDczczNlkvM2lkSFV5amZMQk00c2FPOVNUTXppQVhVSjk1MVdF?=
 =?utf-8?B?bmtML3BlaGFqQ1BBdlg5dWlrUmg3ZmVKMDh0VkFaaDZRTUF4b3ZjdTFWTERP?=
 =?utf-8?B?V3RteXhtNEJEUWN5a0Jha21qbDMvRGJYUDd2S0xPOXZOL1h4cm5LVjRDZVY5?=
 =?utf-8?B?K0dhczhoWUFmRzlHb3JHbk0zRTBCZVloTTZ0K3Jsa0hhNDk0L0trdXF6SVdI?=
 =?utf-8?B?NUcvb01SVHIwU0JFUXNjVG5YNkdFZlI4THlSMUVmSEgrQUptQlY4UUdHOXZQ?=
 =?utf-8?B?UUJuWlNRM2FyWDBtMkh4S1JCMFpvZG15VE1LRHByREcrQWdZM21MVlJZOCtT?=
 =?utf-8?B?NzJCeWVLeVRBSjNMdFR1aHUwclB3elFBTGF2SEFBa3BtSnhNa2MzZGZRcTNh?=
 =?utf-8?B?SjluOWkra3ZtOTJEWjU1RkxMakN3OXROSU5sZEF1NWJlRFF1b0RyMzlZOWgz?=
 =?utf-8?B?R2ZqOTRFVjdvcWRLeHRuMklWMEwyZSsrRDdSdWlTU0ZGMFJpOFFOenl1QmN3?=
 =?utf-8?B?TmsxKzdLQnZzbUVqMVRyOE5GaUIyZnkwdFJMWUE3bU1jS25kRWpIa1VYYWpO?=
 =?utf-8?B?bzVHdjVLajBsWVJ5ajVXemQ1ZWxyWmEwNTQrR2srdGdPb2ZzRjkzajlHTG1r?=
 =?utf-8?B?ZXA5MGJDcnU4VTB5ZW1vb3dvS1ZIdkFoRlpYTUxmOHFJN25nS0dCdXBQUHhs?=
 =?utf-8?B?VDNEOUVPREg1S2dXU0dqTmRDZnhodmhxZ0F0Ym82L1Y4djRtNGt2UWFLNUU0?=
 =?utf-8?B?bStQajhSKzk3NmpSb01sVkEvNnJjNXdZbzlHa3RFVUQyek9pTVBKdFRKblVk?=
 =?utf-8?B?c3hsaFFzYlhzT3NmNms4YlgrZ2ptTEdrTW5GbzFvamhndDVEUW1ZeXpCRXlH?=
 =?utf-8?Q?ndTk349stKSVr/ok=3D?=
X-Exchange-RoutingPolicyChecked: opMWCigt8+FB9Vt8wgdlsjTBwt0gkvMQVpLUSIf8Zt0nV3xpCm5rMnPXnM1t71xq98vkC1wZDTnFvEz+1I9JKls5GQrqrFpyZ7dLGIPgNb8PLMFtQ+AeEyEQd9vpbFR6488BJ1xfgwZBI5c41eUJaaEtUx9A8wDyLmucWO191ze+SWz8MV/QC8oKS4y1xhyqGlEEk0eDu3DZF7MIcbbZDHxrioreGm+Ilx8SZ/Qm5wZ2nMZc6tTyRV5/g0pT9u8KYD+wQ7QIW/zAaUFUTvqf7O9X+233+oBY34GuIBZncMonesC9xY0UiayM7J4a0f0LWKhQiUqxyLw2HpZEHHG94w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 333b55e8-09d9-4b14-c22f-08df65745250
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:23:58.4411 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +nA41TOkBIXYk5lw93W8v8Fgu3v//EJJpjJgOeWhlvpGQ9iQZqVJluRRJfkooqeXZ8C7qdnZj5iH1Md7EruXBvYQ1e6+VjgDQR0j3vFzTxY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SN7PR11MB8065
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> Shifting the data end of line left for the MSA placement WA raises the
> Data M/N, which may exceed 1.0 for a link configuration that has
> otherwise enough bandwidth for the mode. Skip such link configurations
> while selecting the link configuration, for both the uncompressed and
> compressed cases.
>
> The WA also fails if a shift left is needed with an H. Active too small
> for the Audio Hblank Early programming. That doesn't depend on the link
> configuration, so no link configuration passes then.
>
> Add a helper determining whether the WA applies, returning false for now,
> the WA being enabled by a follow-up change.
>
> No functional changes.
>
> Bspec: 68922
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_dp.c | 44 ++++++++++++++++++++++++-
>   1 file changed, 43 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 6e6298bd1193..6cbb7af98521 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1859,6 +1859,36 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
>   					     crtc_state->fec_enable, m_n);
>   }
>   
> +/*
> + * The MSA placement WA applies only to 8b/10b SST streams. Callers must check
> + * separately that the stream has audio.
> + */
> +static bool intel_dp_msa_wa_needed(struct intel_dp *intel_dp, bool is_mst,
> +				   int link_rate)
> +{
> +	/* Wa_14027342164: Enabled by a follow-up change. */
> +	return false;
> +}
> +
> +static bool intel_dp_msa_wa_link_config_valid(struct intel_dp *intel_dp,
> +					      const struct intel_crtc_state *crtc_state,
> +					      const struct drm_connector_state *conn_state,
> +					      int link_rate, int lane_count,
> +					      int link_bpp_x16, bool dsc)
> +{
> +	struct intel_encoder *encoder = &dp_to_dig_port(intel_dp)->base;
> +	struct intel_link_m_n m_n = {};
> +
> +	if (!intel_dp_msa_wa_needed(intel_dp,
> +				    intel_crtc_has_type(crtc_state, INTEL_OUTPUT_DP_MST),
> +				    link_rate) ||
> +	    !intel_dp_has_audio(encoder, conn_state))
> +		return true;
> +
> +	return intel_dp_msa_wa_compute_m_n(crtc_state, link_rate, lane_count,
> +					   link_bpp_x16, dsc, &m_n) == 0;

Instead of the dummy m_n in the link config maybe split 
__intel_dp_msa_wa_compute_m_n():

- a core function that returns the Data M (or an error) and optionally 
the shift direction

- a _valid() helper for link config selection and 
intel_dp_msa_wa_compute_m_n() filling m_n only for compute_config.


Regards,

Ankit


> +}
> +
>   static int intel_dp_mso_pixel_clock(struct intel_dp *intel_dp, int pixel_clock)
>   {
>   	if (!intel_dp->mso_link_count)
> @@ -2365,7 +2395,12 @@ intel_dp_compute_link_config_wide(struct intel_dp *intel_dp,
>   								 link_config.rate,
>   								 link_config.lane_count);
>   
> -			if (mode_rate <= link_avail) {
> +			if (mode_rate <= link_avail &&
> +			    intel_dp_msa_wa_link_config_valid(intel_dp, pipe_config,
> +							      conn_state,
> +							      link_config.rate,
> +							      link_config.lane_count,
> +							      link_bpp_x16, false)) {
>   				pipe_config->lane_count = link_config.lane_count;
>   				pipe_config->pipe_bpp = bpp;
>   				pipe_config->port_clock = link_config.rate;
> @@ -2625,6 +2660,13 @@ static int dsc_compute_link_config(struct intel_atomic_state *state,
>   							     dsc_bpp_x16,
>   							     bw_overhead_flags))
>   				continue;
> +
> +			if (!intel_dp_msa_wa_link_config_valid(intel_dp, pipe_config,
> +							       conn_state,
> +							       link_config.rate,
> +							       link_config.lane_count,
> +							       dsc_bpp_x16, true))
> +				continue;
>   		}
>   
>   		err = 0;
