Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8B6606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 18:26:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FY3NMRs5
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1E43D10E0DB;
	Thu,  3 Dec 2026 18:26:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1031710E7D4
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 18:26:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796322387; x=1827858387;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Tj5TQzChEuSSBl3TvDoJEiHb+5FWXk9+JC6FwtBNhXQ=;
 b=FY3NMRs5BPDR0DX+iawJhMFuOnVjQI1lxTqeZl29n5QuijLaipitBziK
 oeJblxEvVU4vYcCIAqE/JXqJRj95aY0+SJlhdfEjbyvsbGA8u4pJ3CQG3
 3nE9AGIAXTRm2M8xYDI2d6XbD3Rc0KMzyxQUFKmHkzFfuS55vymvtoYNh
 yx+Pfb0Hpu5dlXb+kY5iMGq892LLe/cwITcE+DEhJqeZZk79pUUeUBsFq
 dgc6iRDcUgvrrIn/nC+oebldo6xlO0zKySQv4FFyqC4TyRjQrecCs9Bq1
 8k6VBlbEymycH8zCOW4bhLjAzHxbL0s1axUKAQPt0MHEwVjN4ApJ97lZ9 w==;
X-CSE-ConnectionGUID: UB8VdiJxT4KxNRxAv1qBDA==
X-CSE-MsgGUID: RlEGMPa/SeWrFRQes4DAWA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5267432"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5267432"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:26:26 -0800
X-CSE-ConnectionGUID: WcUuFQ3WToGrlA0pWzit+A==
X-CSE-MsgGUID: BMnM31hoTYKWwBdF8cbVAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13795024"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:26:26 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:26:25 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:26:25 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.62) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:26:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tcazcciF7SrL+3CgUJtt33zIcmPKAwn6+5PEI+yWr1xdGdW77JIE2Ox0muGhV3pQKT76QvkyoFZ/1By2rhaVQdYhBgvE1FbhxFojqq7zINyrNwq/76xe8UXgAFO2fobOE+UsPM8vS3N1JQ7LIltI+eV7PblIXu444hdwy1VF6GyS5Bz/fKdHvjOdhN7AYH1dfeKQLzprJ+4ziUnCrKoax+JuioTOVqxbyLmSwSX2WpzzF2pqUmlU/iaoZNTw55fijj065GdEBfJL+tfATePnGDaBC0MqOin7KjylyzHGNwAZyxiKxXXuCdxAg8LI81QBy+1iRTtQcRVCb4NhuznSpA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Tj5TQzChEuSSBl3TvDoJEiHb+5FWXk9+JC6FwtBNhXQ=;
 b=lqsWx3m7MLW2y8rWirT4QfeZP/35fwE/EPTfNA9JTPR0vjJMUbBjk74X4ovQIT1ZjhJcwKTwvO5govpaYcv9vQxCCJR6zS5wf57Fl5AoIo8Bc3BZVNcObOC4WFdO2gYP9rUtjeoGfjHf8oLH1tco5fETwj/F61PLE1CumjZSCMmwQd4cNxf+qs1nr1tWPr9LTZG3qqiDAhYaBFvaXoEbZsW8bB0KqwGJKc+w/MTpuFbac7AvCzEijki+ARsqwxwkk9Qsd3UYxpIqMh34NVwvzqyH0Suon87y8+oxIrBH1PO/rYpRaXY4STleJV0YI/SOijlhpYYEqQHPiXEdtutOZQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8) by BL3PR11MB6507.namprd11.prod.outlook.com
 (2603:10b6:208:38e::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 18:26:15 +0000
Received: from LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f]) by LV2PR11MB183078.namprd11.prod.outlook.com
 ([fe80::74b6:e45c:3f37:ff0f%4]) with mapi id 15.21.0688.011; Thu, 3 Dec 2026
 18:26:15 +0000
Message-ID: <100ec818-1e82-42d6-98bb-4c2c2733c3cb@intel.com>
Date: Thu, 3 Dec 2026 10:26:13 -0800
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?Q?Re=3A_=E2=9C=97_Xe=2ECI=2EBAT=3A_failure_for_series_start?=
 =?UTF-8?Q?ing_with_=5Bv7=2C1/2=5D_drm/xe=3A_Disallow_freq_changes_while_mer?=
 =?UTF-8?Q?t_cap_is_active?=
To: Rodrigo Vivi <rodrigo.vivi@intel.com>, <intel-xe@lists.freedesktop.org>
References: <20261202180655.2231347-3-vinay.belgaumkar@intel.com>
 <179623849574.28200.1455114511892600582@8b00d9f022d5>
 <axDbZw2fV6bfc9VU@intel.com>
Content-Language: en-US
From: "Belgaumkar, Vinay" <vinay.belgaumkar@intel.com>
In-Reply-To: <axDbZw2fV6bfc9VU@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: PH7PR17CA0057.namprd17.prod.outlook.com
 (2603:10b6:510:325::6) To LV2PR11MB183078.namprd11.prod.outlook.com
 (2603:10b6:408:417::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB183078:EE_|BL3PR11MB6507:EE_
X-MS-Office365-Filtering-Correlation-Id: 77710a7c-ee6d-47ad-aa24-08df516aea59
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|22082099003|10067099003|261026140227099003|56012099006|261102123227099003|261028144727099003|261022075727099003|261022115727099003|261022105027099003|261022113327099003|261021135927099003|261021133027099003|261021130227099003|261021121427099003|261021123027099003|261026121527099003|261026130827099003|261026135527099003|261009223027099003|5023799004|4143699003|11063799006|13003099007;
X-Microsoft-Antispam-Message-Info: sBBe4FvMY6IZhcI+IEQiQw7IjMgTk+OVUnvHEDdLmeCjht5VQ8Ymw/OuewsJxfIqHMzZ9sj2L78nkQPuR+3LisSwsb4RH+YAjMmp2aH71zE2cmxHBfum0PJDZ8+jA0psKAS3wZ4ghpo3rfiKrVHGoMAVGRbRSaTHocpuCa/sEZED/Fmvhuddt12upmziClE2esq+9pZI89MhAtDvTMjn/oLyjQAe26LCUiO9dcoIkDxRX5X+SsirPDsUlDMVsVoAWvQE4uDQfk/1YizIZI2ozTCa6+wvYZ/1WLBrMAX4rhVZ7JgaEYbWqhFpraFS57HMgnI4e+6Tlkq5gq94X4SzyZQS6vjHT9BGnl7WfBy/I3CVO83X8MMrBaRRxwd0VywrHz+xwO7+cCrDEXVDtq4RCukdV0n27YauyAmQCQBpLDJKp32kIdeVgOtl+osVL2GqUwyJLm14VvT77TEkngX3koM79uVfD9KxhYtw9NaJmazTDcJGA5nxTD25XZgUCTc3Je7qtAO2zQQxdDNMHbG4UzCZN/IZvf7pUsPbrBK1TiuflslAtS1LN9JHj/Cl7oR0WQ9zKFy4nPM9lpKieF2IINHgSMyMhB713+7k0hi6sJT31dJa23qNSzITl1o+leBr
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB183078.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261026140227099003)(56012099006)(261102123227099003)(261028144727099003)(261022075727099003)(261022115727099003)(261022105027099003)(261022113327099003)(261021135927099003)(261021133027099003)(261021130227099003)(261021121427099003)(261021123027099003)(261026121527099003)(261026130827099003)(261026135527099003)(261009223027099003)(5023799004)(4143699003)(11063799006)(13003099007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?ZyszWlduVTRrVzdrMkdLSFlhYlQzczlqNWNXMW9XdDZzVFBiWWpBMEJOdmpG?=
 =?utf-8?B?cXI4Zy96V0R4V0lVdkhQUHNqRUpHZUNGL1lNdVoxTGdBbFFyRkgxREJDVldl?=
 =?utf-8?B?QVduV3pzdDQrRGVBMys4VzBuc2NvRXVXRlpYN25ZWVFmMXU3SjF2K0FFKzkz?=
 =?utf-8?B?MTcwYkNGc3cvMlZ4SWc1QUk1SUNmU3luU0VBTzVkNHdQMDIyOUVTK3pEOTRV?=
 =?utf-8?B?a2F0d2NBTytkalk4Z05vQXFYWWlSWFB3R2Q0TG1OSThxaXlWeWVZQktmckFr?=
 =?utf-8?B?dzZSZEhIblFmZHlYekJWandmRUFPa0xoek5rS2VQdVU4SVp0RTZWaFhveE5w?=
 =?utf-8?B?cnBvbmxGS2YrN1V4eDdTLzFZZThPZUh6S0dyNGtjWXBoZEs4akgrOWxhdGJs?=
 =?utf-8?B?eHJBQ3E0dWVRWDQ0NlNLeDY4UEZBVjYvQUhvdmQvSEc5aCt1S0NLM1g2RCtP?=
 =?utf-8?B?ODRhYzV0blZkSVFVSG1GSXQ4TnZ4YzQ3Z29NeGV1bWJDSk54Y1pneUdVaEt2?=
 =?utf-8?B?YVV4OUpaaTNZdjlnVkg1V3hqT3hGdlltbWp4dlR1S0xibVltYllkekg3eDJM?=
 =?utf-8?B?eWxvWnAxdFdmVGFJczVHUm1leDFoNFIzTmE4UkRUQlRGNTNpZW40bkF0UnpL?=
 =?utf-8?B?Um16enUyUjltQmpyTU55YTVxTnVWT2ZFRU9SdFdCWXJjNHZ2cTVneFBKUk9j?=
 =?utf-8?B?SWdDL0kyR00rUU5sbTl6SzZZZ3kwK1FRMGNSUWpYcVpVc2YwNy94cEU5aUkz?=
 =?utf-8?B?RUNRdVdya2FtT3JxaFVaNmQ1Um1Pd1U1bTVJam5zZG9DcWFhY2NtWXZPNTlY?=
 =?utf-8?B?S1JSTG5nNVZDOGR4MVk3Z3VtOWUyL1Fza2UzUTJSemNvTmN6bzUyKzA0eWsv?=
 =?utf-8?B?WUlGK0o0WlRKVXFzV29LMXVtRjdoUjQyUGowbVZOWkp6djdqSzZXdDZIZlM0?=
 =?utf-8?B?Tnd6NWlETUhKZk8xVlc0STdXa3ZacFhHNHlvOXluZysrR2ZIUE83R2UzdjNX?=
 =?utf-8?B?M0IzN2dhNCtmeXViQW1DNzN2MzBJeithSGdaamRSbmhkMHAxVGlHYStZSFhN?=
 =?utf-8?B?OVJzN29JSTdBYTltTGhJRXhxS3FvSlVqMVJqOFdjLy9VSXBKS2tOaWEwNktD?=
 =?utf-8?B?dlBZbzRaTWo1bk5OLzEvT1BVK3AxRGc5L05JZ0tmRTNZYlNUMmE5NHgxODYy?=
 =?utf-8?B?T3Y3OWxFNnJoTlJ2YmsvS3pTZEdqbEpkN1FPTGtTVEFsR1cxNk5NUSs4VGhM?=
 =?utf-8?B?RUxxZThSZTZTdVh4ZnVmcmF5RFk0dGUyT0ZzdFl4VTkyVG5RczU4VUMxUEtn?=
 =?utf-8?B?aDdLVE54YTl6UkU2S0R6Y3FDby9EVDc2cWVxdFMyTG5XanJ5WGFBbTZLTkU4?=
 =?utf-8?B?b3Noemk1RVJwTUJvRTRrcGo1QWZSSU9MSVRZdTJha3ZhcWhITENlazVGY1BI?=
 =?utf-8?B?TjNiWTZ3RE1iTyttSkx4UVVvRys5bGxRcFZLWXhjeWZRdG81WnJKVGNwN3RD?=
 =?utf-8?B?bFFzbFJYTnR2S05RNXo5WGdxWkhMNmEwNVl5SGNsK08xSm1TdExvZFdzMngy?=
 =?utf-8?B?QWNycUtZWUpMM3hUT3kvRkY5bEFKK01SUGRCcXFtbFBkK2hDNlNHdzc2ZS9S?=
 =?utf-8?B?VTliYVhIRURVMVl1UnFhb3VuRkZBa2Z2YXBhS3MwSy9zUFVMSVA0WmVTOG5s?=
 =?utf-8?B?a3lzMFRtUmw2dHFibXZ2VEVGcmhSNk5rN3pKWEVVbmtmd3VMTTQrZXlHMSs3?=
 =?utf-8?B?R3Z5enhONjhlZ3dDYkRDZHUvU2FaZm5NM0VsMmthZlVybUVLbTMwY01uQjRw?=
 =?utf-8?B?Zkg4a2pMdUdyVjVRallDaU5RVE4yRDBoc05JT0VpWUIwQ3BQMytIQ243TkxL?=
 =?utf-8?B?ZTJSTExhNUxvRDNiRDRqVVpOQ1A2Yi9jbmRLN1FqMk0wcTZoeHlmTlpzVWpm?=
 =?utf-8?B?TUJBUVVlc2N6b0FXNGdWL2xNUkRuYTZJL2lCWXlFcVl3SUpYU1JpVVZsKzBn?=
 =?utf-8?B?T2R5Q1c2RkZQSUZNQWtpWFd3SDN6cXVhWi9hdWMrTG10WFpBNzF1enZGUVFN?=
 =?utf-8?B?VTdjeHlOREY4ZitWRWhsSVRoZ0Ivd0FvUkd3R3JjbG1wWnpjeHRnSXpGRmVF?=
 =?utf-8?B?dFZpdU5ndURndithZnMrTzNCZkZ3b3F0bFhmS29Hd1dudE5WLzZRbGwyUnJW?=
 =?utf-8?B?SlFvaGFNOEZOSjh2NTM2ZWlRL1NrVkZsTUgveG5QcE41ejBYMkp0ZGRtNzN6?=
 =?utf-8?B?RWFVajZoR2dkQnlxSzVDbWRPMXdZZSswRkQrbHNGcTE1NzZLbU5nL0dvMlFE?=
 =?utf-8?B?TG1YcWwraVNseWsyOVVlakhNS0NPMytKcUltMS93MTVwYVZNbStrZnRiSWcr?=
 =?utf-8?Q?HrTXgJJDABi5j3pc=3D?=
X-Exchange-RoutingPolicyChecked: XHOcmgT3JybXkHaxOtzWNUsKr7jsji3LIIpVRjmEeowevnCJeBqpUg2WaHCZ/vNZYlZB3tGML5K/Wb9Hn5c8UTaRDSCP+hJUTfZ5fJHJCrI9vKSowpc//KLv8sMwhaSwixsFTHilqW9P+d+w/JOfTQkFpk1IXhioxqapyYAfnV08lN+47cq/nZWeRm7TrRBkM04Aj1XaIAbKdmr/UtTuUg5M74+CIEVRWCqZ/qXpET9a07i3+bTUt0cbZmWOnI648wOAMxGGW5y5mZHqmVjMdB4gt0MCDN0j4pKEynmwXZ91L2GffB4nkdvC7xJgbDIvpaSCjQjVKkWnCXZECRLlPw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 77710a7c-ee6d-47ad-aa24-08df516aea59
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB183078.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:26:15.5244 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: cDXGwCt5TUnbI2JHLi6L5IEQPoQ7o2PwY9W/WM0RKO4JeFf7ycA6BZuMF+9+zblCN6LDSMkgt2PW0lGDe2ERQfeidVGGUWpM1bSqCvr8HZg=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL3PR11MB6507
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


On 12/2/2026 7:00 PM, Rodrigo Vivi wrote:
> On Wed, Dec 02, 2026 at 07:08:15PM -0000, Patchwork wrote:
>> Patch Details
>>                                                                                  
>> Series:  series starting with [v7,1/2] drm/xe: Disallow freq changes while mert
>>           cap is active
>> URL:     [1]https://patchwork.freedesktop.org/series/180339/
>> State:   failure
>> Details: [2]https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/index.html
>>                                                                                  
>>   CI Bug Log - changes from xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4_BAT
>>                               -> xe-pw-180339v1_BAT
>>                                                                                  
>> Summary
>>                                                                                  
>> FAILURE
>>                                                                                  
>> Serious unknown changes coming with xe-pw-180339v1_BAT absolutely need to be
>> verified manually.
>>                                                                                  
>> If you think the reported changes have nothing to do with the changes
>> introduced in xe-pw-180339v1_BAT, please notify your bug team
>> (I915-ci-infra@lists.freedesktop.org) to allow them
>> to document this new failure mode, which will reduce false positives in CI.
>>                                                                                  
>> Participating hosts (12 -> 12)
>>                                                                                  
>> No changes in participating hosts
>>                                                                                  
>> Possible new issues
>>                                                                                  
>> Here are the unknown changes that may have been introduced in
>> xe-pw-180339v1_BAT:
>>                                                                                  
>>    IGT changes
>>                                                                                  
>>      Possible regressions
>>                                                                                  
>>    • igt@xe_gt_freq@freq_basic_api:
>>                                                                                  
>>         • bat-adlp-7: [3]PASS -> [4]FAIL +2 other tests fail
>>         • bat-atsm-2: [5]PASS -> [6]FAIL +1 other test fail
>>         • bat-wcl-2: [7]PASS -> [8]FAIL +1 other test fail
>>         • bat-nvls-1: [9]PASS -> [10]FAIL +1 other test fail
>>         • bat-lnl-2: [11]PASS -> [12]FAIL +1 other test fail
>>         • bat-ptl-2: [13]PASS -> [14]FAIL +1 other test fail
>>         • bat-wcl-1: [15]PASS -> [16]FAIL +1 other test fail
>>    • igt@xe_gt_freq@freq_fixed_idle:
>>                                                                                  
>>         • bat-ptl-1: [17]PASS -> [18]FAIL +1 other test fail
>>         • bat-lnl-1: [19]PASS -> [20]FAIL +1 other test fail
> This is a regression that we should try to avoid...
I have a IGT patch in review to fix this. Basically, disables efficient 
freq before the test - https://patchwork.freedesktop.org/series/178451/
>
> What about keeping the automatic ignore when min < RPe, and adding the
> knob on top?
>
>          ignore = knob || min < RPe
>
> Then nothing changes for current users, and the knob still allows
> running below RPe without touching min_freq.
The aim (and request) for this patch was to remove any coupling between 
set_min_freq and ignore_eff_freq. The only place where that coupling is 
relied upon seems to be in our IGT tests for now.
>
> Maybe also follow i915's slpc_ignore_eff_freq naming (1 = always
> ignore, 0 = default), since use_rpe=1 wouldn't really force RPe anymore.

Ok, makes sense. Just thought ignore_eff_freq = false was confusing 
double negative, so was trying to shield the user from it.

Thanks,

Vinay.

>
>>                                                                                  
>> Known issues
>>                                                                                  
>> Here are the changes found in xe-pw-180339v1_BAT that come from known issues:
>>                                                                                  
>>    IGT changes
>>                                                                                  
>>      Possible fixes
>>                                                                                  
>>    • igt@core_hotunplug@unbind-rebind:
>>         • bat-bmg-1: [21]ABORT ([22]Intel XE#9841) -> [23]PASS
>>                                                                                  
>> Build changes
>>                                                                                  
>>    • Linux: xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4 -> xe-pw-180339v1
>>                                                                                  
>> IGT_9222: 9222
>> xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4:
>> a334437751e824069fca9dde813b6d0014f9a7a4
>> xe-pw-180339v1: 180339v1
>>
>> References
>>
>>     Visible links
>>     1. https://patchwork.freedesktop.org/series/180339/
>>     2. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/index.html
>>     3. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-adlp-7/igt@xe_gt_freq@freq_basic_api.html
>>     4. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-adlp-7/igt@xe_gt_freq@freq_basic_api.html
>>     5. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-atsm-2/igt@xe_gt_freq@freq_basic_api.html
>>     6. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-atsm-2/igt@xe_gt_freq@freq_basic_api.html
>>     7. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-wcl-2/igt@xe_gt_freq@freq_basic_api.html
>>     8. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-wcl-2/igt@xe_gt_freq@freq_basic_api.html
>>     9. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-nvls-1/igt@xe_gt_freq@freq_basic_api.html
>>    10. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-nvls-1/igt@xe_gt_freq@freq_basic_api.html
>>    11. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-lnl-2/igt@xe_gt_freq@freq_basic_api.html
>>    12. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-lnl-2/igt@xe_gt_freq@freq_basic_api.html
>>    13. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-ptl-2/igt@xe_gt_freq@freq_basic_api.html
>>    14. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-ptl-2/igt@xe_gt_freq@freq_basic_api.html
>>    15. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-wcl-1/igt@xe_gt_freq@freq_basic_api.html
>>    16. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-wcl-1/igt@xe_gt_freq@freq_basic_api.html
>>    17. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-ptl-1/igt@xe_gt_freq@freq_fixed_idle.html
>>    18. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-ptl-1/igt@xe_gt_freq@freq_fixed_idle.html
>>    19. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-lnl-1/igt@xe_gt_freq@freq_fixed_idle.html
>>    20. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-lnl-1/igt@xe_gt_freq@freq_fixed_idle.html
>>    21. https://intel-gfx-ci.01.org/tree/intel-xe/xe-6279-a334437751e824069fca9dde813b6d0014f9a7a4/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html
>>    22. https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841
>>    23. https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180339v1/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html
