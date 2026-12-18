Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 003B7606A32D
	for <intel-xe@archiver.kernel.org>; Fri, 18 Dec 2026 22:21:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KAolKnxs
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B69E110EB41;
	Fri, 18 Dec 2026 22:21:04 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 0349510E396
 for <intel-xe@lists.freedesktop.org>; Fri, 18 Dec 2026 22:20:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797632458; x=1829168458;
 h=date:from:to:cc:subject:message-id:references:
 in-reply-to:mime-version;
 bh=OokhZkNMA1TKed24Mz65fQ169kV3Zn7SpkttIPpJb+I=;
 b=KAolKnxsh9I6svskiMogpswJahpvE+c21VdIoUX7nHMpg9qJkisp4llO
 2kECHHYwKeiwXu3lTKJ4OgtPNZD7oXyKwFQreC92h6Qfv8rSzHPcqzQ1B
 9exFDrMatENY3Igq8v6Ik1Qk4DuWKr/JYmsUTKSOi8JdZrXuwE3w0UNe/
 AYeevawGLKgld3pyDl9wkSrj0MvUbYAT7xFsBwNbsevEsSRyJgILJGzD3
 o242r4204Pizywl7U6/X9U0+q4Yhg2lrQ7ciS1bKstmUEKrMWDBzSJEeF
 N25eznHIl32jhxQlVJ1+Ew+Cxf+M4Gsn5HHkX8VCkjjZY9gjUxgjdadY1 Q==;
X-CSE-ConnectionGUID: 2OjU4L1zS4+2wXEEBSIFPA==
X-CSE-MsgGUID: X3dnfUXiQ36BIYWD1AmDGA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6744893"
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; 
   d="scan'208";a="6744893"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:20:57 -0800
X-CSE-ConnectionGUID: UUYyWbE8SemsdQ3ifNhuiQ==
X-CSE-MsgGUID: /n8DzfK5Qt+TPg8t7O4r0w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,114,1794902400"; d="scan'208";a="18219488"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 18 Dec 2026 14:20:57 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:20:57 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Fri, 18 Dec 2026 14:20:57 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.0) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Fri, 18 Dec 2026 14:20:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=alsGuSI60hZ8LBN+M/gZ920nheJVrxXEcB2OgqgkssaXUBvtoAe1nQYbPc1tRsC2O2xB+3fL+wXov9uWm3LqzPPtaj09Z6UCwEoPfs3yaQIV8NAN8U6hiVYnogghJGYY9MbmLRS8TRYgW3r25ZzOV21X41IIepkBO7os9/T11PN8FfFbgZQL5KYIlFNaOLMDpIZ4xPwWv+TlN21i85xy5XPMFXlBnlkKjE8q3YqqOcG9KF9mSKQWaMcf0P28rzNbVTbcb2Q6zUzTZ9lu27W6dGuxPq6HsIRYYuNm2tgZMwUst0q1pc9q+4UHEIPJ3eRjCjCEElxI4ctOVffYqw+dkw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OokhZkNMA1TKed24Mz65fQ169kV3Zn7SpkttIPpJb+I=;
 b=WvQQ3R+jeD03yEvEqGLxzUMumB5rqgYNclhfTD9KQuEeiCt1IamDpwdgpk0H9VwEttfaeVKSHFe7lVMbrHw/77tmSHvgKTyxgNOgem6pJBBfTpPW2HyP60bqQ5rzhus/aPHvY8C7TPEglkEb1X1hjiG6QqN6j8bRBNe5iGyltJ5X2U7Rjns/sTByLds7FLzxr+w9huiziy6GZ2e9lU0dyDS/hYPHjVuzD1uFbIAElx3aOASEApYDXiUd1vfNzLg6sVaCFVDUqBdO8+SFIX0DgVFjKJNenv4tnXxKmkekIvpctHiOasRl8IDExSvy8zKGCyNhNf/Aujohx7zSyPfx1g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7408.namprd11.prod.outlook.com (2603:10b6:8:136::15)
 by SA3PR11MB7609.namprd11.prod.outlook.com (2603:10b6:806:319::14) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.10; Fri, 18 Dec
 2026 22:20:54 +0000
Received: from DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057]) by DS0PR11MB7408.namprd11.prod.outlook.com
 ([fe80::53aa:3f7a:59cd:e057%6]) with mapi id 15.21.0731.005; Fri, 18 Dec 2026
 22:20:53 +0000
Date: Fri, 18 Dec 2026 14:20:51 -0800
From: Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>
To: Harish Chegondi <harish.chegondi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <matthew.d.roper@intel.com>,
 <sujaritha.sundaresan@intel.com>
Subject: Re: [PATCH 2/5] drm/xe/eu_stall: Don't clear the buffer address when
 disabling EU stall
Message-ID: <ayWxwxdB8N0wpYWE@soc-5CG1426VCC.clients.intel.com>
References: <cover.1797621892.git.harish.chegondi@intel.com>
 <72181cfa0f459a0f85086fb7ede1e93b1e1b84fe.1797621892.git.harish.chegondi@intel.com>
Content-Type: text/plain; charset=utf-8; format=flowed
Content-Disposition: inline
In-Reply-To: <72181cfa0f459a0f85086fb7ede1e93b1e1b84fe.1797621892.git.harish.chegondi@intel.com>
X-ClientProxiedBy: MW4PR04CA0160.namprd04.prod.outlook.com
 (2603:10b6:303:85::15) To DS0PR11MB7408.namprd11.prod.outlook.com
 (2603:10b6:8:136::15)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7408:EE_|SA3PR11MB7609:EE_
X-MS-Office365-Filtering-Correlation-Id: 071eb169-24a1-48b6-7b6e-08df5d552e0a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|261009223027099003|260925021911599003|260925022911599003|260925021311599003|261021121427099003|261009223327099003|261021123027099003|261009221227099003|261009221727099003|261102123227099003|261022105027099003|261028144727099003|261022075727099003|261026140227099003|261026121527099003|261009220027099003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: SQXnt7r74GKUhi0V/NOUhFIxEwjgTHG8liQYHevAD7MmyNx59jGhmxjUWVSxn3zmpbbBrxE6PJTyQ8Gne9GKNQxhkhupPJzX7FaAA4UKKHpNrSA+Vp7kut+8wG9ij2I+My/hB1Ucf8u25s6/U7QhOPJroW49JN6poVmsg80/IKDDnH2QMNvbiYp8TrOWmzeuB3R1Q4oxdNNpvBvMPwKUlJYM/y1RdvuWSmNwtIgyZBwnl4LlYr/iGlTl4mob82jnl33791MCMXWD47uP7KB1cExTyEVwt1zESky7byJk6jqrdXkIdYVMk0iiq8vHgDBswr40lpJnDXy9nO/4Cma4TXHw5+fSdPZn+1SW74nmtUHyn/8/o5wuAI2iku9u5Wj1F1KQzVE7blEl/vfV+Yx7aHtAfgnjY0RXxIb3/xXxONHonl31kFiuWYKLDBE6KkHywkJ4z0hEIY7L2AJ72d//Qg+x0uv4Z66L+a98Qobv9qpnQ2AdIHqGvpBBBkRcnjZbCOxGQsfm0Qvf/GIit6E33f3Zh+bqbh/IszEZjTP6pHd2qfAsttzgSnt7fg0/qUgowZDzizVWiQVf5FxjFmt5SuTAcEGjlDs3s651+uUuWIZY4czB4tQqrZppZk2Kf8RZyZpI7ayrt+AR6rRWE43pDVedeleG+XAIMAX2V6XGV2c=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7408.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(261009223027099003)(260925021911599003)(260925022911599003)(260925021311599003)(261021121427099003)(261009223327099003)(261021123027099003)(261009221227099003)(261009221727099003)(261102123227099003)(261022105027099003)(261028144727099003)(261022075727099003)(261026140227099003)(261026121527099003)(261009220027099003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YjRjbGx2STlDbTYzT1pYZDU3Q0ZMVHdIRDY5bFk4eVlkdlhkOElFWVRxUG0v?=
 =?utf-8?B?bmZMU290WVdmSHdpV2E2R1VkUlJ1RllHdG5iTExpRjk4Z0F1azdnWTBxbkJS?=
 =?utf-8?B?Y24rQThWOGJ0d0VHWlZuMjREZFhMZU02Y0NqWUhDaGQxQy96cHJuc3hRNGZk?=
 =?utf-8?B?T0w2TlRieWpTdy91SjMrQWhSMHBSNXBPZDJyOTR0UkNpcVR4aXVKZ3E1Y1RW?=
 =?utf-8?B?QytlUng0RkFRdnAwRHFVOUdrSG9MOUpVblhXWmFVaDhNQTdpbm4ycm8yTXEx?=
 =?utf-8?B?amhCVXFqbkp0RFUvNm5rUmpvMlVXSnVHL0taNi9tTU5JcFlZM3QxcWpGclR2?=
 =?utf-8?B?SHpUeGxzZ0Nad2RjeklJU0JDVHhabFY0MHhUcUFiaHBybXVxMnQ4OC9vVVFN?=
 =?utf-8?B?cktMb0FFb1ZnaVZWMnQvZElLWk8vMENWeGVsNTVoWGw1bTVaTk5YYmZLWkd2?=
 =?utf-8?B?aUFGUTgrdXNPaDZHYzQvRXdQQ2oyRkorc2JSQWRVZXRqN2puSllQcys0eEdp?=
 =?utf-8?B?aUc2OEdpVEVCVlg0YlVLbWhVME11S0d0WWltMnV6SVkwYkRHWllJQW1JaTFt?=
 =?utf-8?B?am15ZjAzUmQrOEFOVGVaR1dLT2tZZDRFUk9oc0xOYkMwU0pyWGRiSWJzMktS?=
 =?utf-8?B?eUFzcWtzbXdrclB6bVlUYnhaNTRpalpNNjdscjBGbTNZM3pIbjVvQld3cXpB?=
 =?utf-8?B?RWlmUUR5ejhGd2IwRXAzcStYT2NwdDAreW1ld2k1OG1yVmJkaEtEczdiZ2hG?=
 =?utf-8?B?TFlFYWowWEl3bjVUeGxPQlFjSlhHbStFUzFtK3JkQjIzeG1NdW9EdHcrbGx2?=
 =?utf-8?B?cVhYOUErUm9janFxRllkZXBhaUI4TkpIUWFvdXY1SlBaRGMyQlE0REYvS3ky?=
 =?utf-8?B?dXlObUdNaWxpSFFnVFdoQlVQZmtCL0NFNXRwaXpHMlpNc0NSUG4zU2VkYVRP?=
 =?utf-8?B?MUhJSU44L3JLVCt0eDRmbHdiMExZM3lnMHovKzNOSzAySDhHTUdEc09DZVFu?=
 =?utf-8?B?NE4rNTZ2NndSN2UrSHZqMVZoVC90TE5tOWtjakQwcjQxaWxBL0VSVjFlZVh3?=
 =?utf-8?B?bkxWazRsYTVqYXBDbU9LNXBKMDg3ZkUvNmZYMUdYYXU3VUsxN3dXUktrTWIy?=
 =?utf-8?B?Q1J1N3ZKWlBURVRBUDQrb3oxZFEzUUhmU1l2TWUwQlJsY2kyV0daclhVVXh6?=
 =?utf-8?B?aExzV1ZtRUpMR25OYTZCNE5uaWhnbkNqSml3aHlNM0tDZlhkMkM5Y1BmNXJ4?=
 =?utf-8?B?V253cHhRakc0VkE4V3g4RW9IdG5VcmhLNUdqYjBENGYxc2J5cEYyKzFQRnR5?=
 =?utf-8?B?OHYwZzRoanFlL3pUdGFzMi9tbU1Seit4RHJ1VHRMRjFVT3o1ODBnNjlCTHY2?=
 =?utf-8?B?RUVRdlhCTUV5Y2N3RU9XVzduazZPSExRSU9KRlY4QXZzK256eDkxNXVWQlY2?=
 =?utf-8?B?OStua3RiaXNLaW1BNlZQa2JwSEpacFY3RGFWQXNhTm1EdXBmTjg5OGdGMEJR?=
 =?utf-8?B?eGtVeGIvM0M5MUVhWHdGTVRydFJKYmpqTkRYdEh2R09UWERyZCtuQ3AxYlhr?=
 =?utf-8?B?d0JJTFBxVUhsNkFnLzNUK2RzYTMxd0dGaTB1ditWdHlnc3ZLWVBwR0tBMlVt?=
 =?utf-8?B?NklLSFF5bWJIWFRKYzdrRjFqYVdKWGJqM0VSMDVMbFBsaHlkY1pobkVGVkJq?=
 =?utf-8?B?L0l2eTNUK0MzbGdGTk80ZTA5RUZ0Tk92RHRoWjYvVkFDWnY0aUlkaEVKclF6?=
 =?utf-8?B?UzlVUDBuTTZEMTBXUi9lb1BQcWZkblluQnk2bVFjRzJyWi9KYTAyYkV4OVI0?=
 =?utf-8?B?anAzV2toK0VIbGtUY1cyWmNRUWw0STJPUUgwMjExUU5BdUQ2VGhKYm1lbnVV?=
 =?utf-8?B?RU9IR3VkY0ZXL1dxNjZKTFAxd25UQWRuRUVYSXRJdmtGeWhuZjdtdmtlTVhW?=
 =?utf-8?B?bEx3ZHB0RERMclFKakxxN0FQNGRCcHRnTGlmU3UyMTRYQlVLMkFrOS9UM0Vi?=
 =?utf-8?B?Wjd1WmNiRGZOa1BmUTRRUE5YaCtjcUJDNUJWQWNUQWZJV1JSeTVsU0RZVHF6?=
 =?utf-8?B?dlgvQjkwcG1kbDBIUVV0a3NBSFdEditMb0dpK3ByOERRWVdBNURCOHo5TFRV?=
 =?utf-8?B?Zlp3VnhiYWkyaEJqWGZCZ2xHdTF4d0QySVkrWEZPaFFTWlYwTzJzYWNXdG1S?=
 =?utf-8?B?VHJDV2JLWXZHaENqQ0VUdy9GaDY4TEZwdDhOcFFhbFhvREdpOTE0TGcxbjZE?=
 =?utf-8?B?dlF4U2xRUDc1eTNEeUR0SzFYL2xycll4emhLSm1jS3M2RXRZVmlOelhpWllh?=
 =?utf-8?B?RWZseVpJb2J2cGFGVWp4VGttSGdhQjNMWGFvV1ZQTWJlaVBSdjBMWm1KelVX?=
 =?utf-8?Q?wcBEh9Xkrdw65rzr1Hil4YYNugU1nllTKL/Kd?=
X-Exchange-RoutingPolicyChecked: AMThyZsMQewVIxOb8mc+aHhmmS5HCaczufi+g6N6Riq3eNt61SVnBuauKhJwRvnYP5aUZWtKi+1qudY2TPFWH85GCMCv6Z9YdXsiIrZlYVyEWrRpPqdZQzqkJvG1DUIhGFb/Jgz0IqzG47i3qrfTacFwEsUoErKVLMddEgdDB2xQWIrP7MxBRke5i0LRlv0pfE7ajQaKfsM9qxw7yH0InsWW3uyFWnEN1XYvvBxIVrCc6bGBxPUeT39fy6Fz08l7bsl2p4YNUfYBG/3HGZu3nbdkXZiJKdgjxE97kHTXrY1kBoVXC1uBmIjLcTIOEJKN0yLPpnfQsIr9v9sgYGFm6g==
X-MS-Exchange-CrossTenant-Network-Message-Id: 071eb169-24a1-48b6-7b6e-08df5d552e0a
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7408.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 18 Dec 2026 22:20:53.8076 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: yTEcgSCsRjpyn3sDatyqzHe/0sO4oZAhlSQR9XnCCt47NUBhBlACafO4gQXq8JHGMlPFyjbzBKXZ2Ptj1XSoO2Ge7rGK1z4o+xVB36sgCOM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB7609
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
X-Spam-Status: No, score=-17.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Harish,

On Fri, Dec 18, 2026 at 11:29:25AM -0800, Harish Chegondi wrote:
>Do not clear the EU stall data buffer base address when disabling
>EU stall sampling. There can be memory writes to the EU stall buffer
>in progress when EU stall is disabled. Clearing the buffer address in
>the register can cause any in progress memory writes to error.
>
>Instead clear the buffer address and size during close(). This would
>require forcewake and PM runtime to be released after the base address
>is cleared in close(). Similarly, acquire the forcewake and PM runtime
>in open() instead of when enabling EU stall sampling.
>
>Signed-off-by: Harish Chegondi <harish.chegondi@intel.com>

Both comments from Sashiko are applicable, please address them.

>---
> drivers/gpu/drm/xe/xe_eu_stall.c | 44 ++++++++++++++++++++++----------
> 1 file changed, 30 insertions(+), 14 deletions(-)
>
>diff --git a/drivers/gpu/drm/xe/xe_eu_stall.c b/drivers/gpu/drm/xe/xe_eu_stall.c
>index c918fe3851c4..7cb5ed51c95f 100644
>--- a/drivers/gpu/drm/xe/xe_eu_stall.c
>+++ b/drivers/gpu/drm/xe/xe_eu_stall.c
>@@ -694,15 +694,6 @@ static int xe_eu_stall_stream_enable(struct xe_eu_stall_data_stream *stream)
> 	u16 group, instance;
> 	int xecore, ret = 0;
>
>-	/* Take runtime pm ref and forcewake to disable RC6 */
>-	xe_pm_runtime_get(gt_to_xe(gt));
>-	stream->fw_ref = xe_force_wake_get(gt_to_fw(gt), XE_FW_RENDER);
>-	if (!xe_force_wake_ref_has_domain(stream->fw_ref, XE_FW_RENDER)) {
>-		xe_gt_err(gt, "Failed to get RENDER forcewake\n");
>-		xe_pm_runtime_put(gt_to_xe(gt));
>-		return -ETIMEDOUT;
>-	}
>-
> 	if (XE_GT_WA(gt, 14027054324)) {
> 		/* Request the firmware to apply the workaround and wait for an ACK */
> 		xe_mmio_write32(&gt->mmio, SWF_SCRATCHPAD(0), REQ_EUSTALL_ENABLE);
>@@ -812,6 +803,16 @@ static int xe_eu_stall_stream_init(struct xe_eu_stall_data_stream *stream,
> 		vaddr_offset = xecore * stream->per_xecore_buf_size;
> 		xecore_buf->vaddr = stream->bo->vmap.vaddr + vaddr_offset;
> 	}
>+
>+	/* Take runtime pm ref and forcewake to disable RC6 */
>+	xe_pm_runtime_get(gt_to_xe(gt));
>+	stream->fw_ref = xe_force_wake_get(gt_to_fw(gt), XE_FW_RENDER);
>+	if (!xe_force_wake_ref_has_domain(stream->fw_ref, XE_FW_RENDER)) {
>+		xe_gt_err(gt, "Failed to get RENDER forcewake\n");
>+		xe_pm_runtime_put(gt_to_xe(gt));
>+		xe_eu_stall_data_buf_destroy(stream);
>+		return -ETIMEDOUT;
>+	}
> 	return 0;
> }
>
>@@ -871,7 +872,7 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
>
> 	stream->enabled = false;
>
>-	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
>+	xe_gt_mcr_multicast_rmw(gt, XEHPC_EUSTALL_BASE, XEHPC_EUSTALL_BASE_ENABLE_SAMPLING, 0);
>
> 	cancel_delayed_work_sync(&stream->buf_poll_work);
>
>@@ -887,9 +888,23 @@ static int xe_eu_stall_disable_locked(struct xe_eu_stall_data_stream *stream)
> 			xe_gt_err(gt, "Timeout polling for EU stall disable ACK from firmware\n");
> 	}
>
>+	return ret;
>+}
>+
>+static int xe_eu_stall_stream_cleanup(struct xe_eu_stall_data_stream *stream)

This does not return anything, so it can be a void function and the ret 
below can be removed.

>+{
>+	struct xe_gt *gt = stream->gt;
>+	int ret = 0;
>+
>+	xe_eu_stall_disable_locked(stream);
>+	xe_gt_mcr_multicast_write(gt, XEHPC_EUSTALL_BASE, 0);
>+
> 	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
> 	xe_pm_runtime_put(gt_to_xe(gt));
>
>+	xe_eu_stall_data_buf_destroy(stream);
>+	xe_eu_stall_stream_free(stream);
>+
> 	return ret;
> }
>
>@@ -923,16 +938,15 @@ static int xe_eu_stall_stream_close(struct inode *inode, struct file *file)
> {
> 	struct xe_eu_stall_data_stream *stream = file->private_data;
> 	struct xe_gt *gt = stream->gt;
>+	int ret;
>
> 	mutex_lock(&gt->eu_stall->stream_lock);
>-	xe_eu_stall_disable_locked(stream);
>-	xe_eu_stall_data_buf_destroy(stream);
>-	xe_eu_stall_stream_free(stream);
>+	ret = xe_eu_stall_stream_cleanup(stream);

void return above

> 	mutex_unlock(&gt->eu_stall->stream_lock);
>
> 	drm_dev_put(&gt->tile->xe->drm);
>
>-	return 0;
>+	return ret;

return 0 is good enough, unless you were planning to check something in 
xe_eu_stall_stream_cleanup()

Rest LGTM,

Regards,
Umesh

> }
>
> static const struct file_operations fops_eu_stall = {
>@@ -989,6 +1003,8 @@ static int xe_eu_stall_stream_open_locked(struct drm_device *dev,
>
> err_destroy:
> 	xe_eu_stall_data_buf_destroy(stream);
>+	xe_force_wake_put(gt_to_fw(gt), stream->fw_ref);
>+	xe_pm_runtime_put(gt_to_xe(gt));
> err_free:
> 	xe_eu_stall_stream_free(stream);
> 	return ret;
>-- 
>2.43.0
>
