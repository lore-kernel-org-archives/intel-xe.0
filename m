Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E597C606A321
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gEVNlB/W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7EEC10E4CA;
	Mon,  7 Dec 2026 10:47:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C239310F1FF
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640467; x=1828176467;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=1iX3Zex92WV8529oZ8uRSuAu1eZTqVGR7O8/EGhWVbA=;
 b=gEVNlB/WMWp8jj9XhnaWstngaJH7u3ZoBR2rMhlpyAXuqEb6y6QlKrRx
 yqL30Q7Gc29chQOcpvDpF2xGKMWXGX0GeDMBVBrs9m2NzBXszwIJs8/3Z
 HuysEgF2hn/nwtq7pv+LxAWkmt/+Os++7/5wgjhlwvsKSfKc8CnCAi6oH
 4Qgx2vKuto/TekGZoK1hSVmT4r7PsT05pMnA7SG9yZ5Ba93jRyFyoKGVr
 43pqu5zEHY3kDWZK6w7cHi72n/DwE2+ONc9+Y2HUhWFi8gTGJsLLYCUKD
 VbgLEbjNfwXZM9dhYaPgVRFvOlxLhRO2uySMcFN+jmtYoTJQBAlYGy1z+ g==;
X-CSE-ConnectionGUID: Y03v/iDgReq7IAzB0q39VQ==
X-CSE-MsgGUID: KdiowpxNS8O+KXdf9dEJFA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5470608"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5470608"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:47 -0800
X-CSE-ConnectionGUID: GkmRhLC1SniS2FkXNfhf1A==
X-CSE-MsgGUID: qKsxP4uZQZaT6btYUBspNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14964489"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:46 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:45 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:47:45 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.10) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:45 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=k3SHWTzjS4unDb0zNVU5Nd+KWYdwP3vutZ9jUrv9i+b9+HRaqyKLGScsWObL7w6Ut+98GX3pvADiQHGGx0+90TxEKyH7QszGpUxNcze1JYHCBaPB6T96goSSroHi9hBheTWr2y0ipQTNDbLourqgzwOsQz1IHHBPHT5OyosM5glBA41WDuugz+EErkIKbXX6Fb9STotCBSdJk33CffX32B5YXclDrPJFdcbNw3v8cMZsDwOa/L/wN1FVOszOxgi0WEukKa1rlwYQ4vMIVluLv0I40g7Ik62gno991QSxHANXlPiqhGDOJm3RM/k3loc98GN6jKwDDGga1B/Yt4+ThA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=1iX3Zex92WV8529oZ8uRSuAu1eZTqVGR7O8/EGhWVbA=;
 b=xde5OOWLiM0f87/JSjypyo5iSJ9ZQaQJj4CdnBdySawQdd+4+9/AZ7vjc4Na5hGKyLRn6PNqiX7u1ks/TQ+b0XIvsiEyAphZleywRPbxlqrrFNMKKN0gEUuG3kkhqGUlOwxEUoj7fEIuXOlpLHKhb60Ev5CJlkTm4j+uTTUvaAUTLFCW4uCz34xe4CLkoN9jLypWDvJ/fLsk2KjX0089ro8Jbc0/4yHudnEfPV0aOo78ulnOQTPpmqUE4JKQ6CVbNloYg47DoNXUzzx1lgFfJFh8xsZp9CUNJ7aceyjJAWAsGi8mPAWb70F0mMJD2+EQbRt13yjsZaM65qy+aSjZ7g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB6794.namprd11.prod.outlook.com (2603:10b6:510:1b8::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.13; Mon, 7 Dec
 2026 10:47:42 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:47:42 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Rodrigo
 Vivi" <rodrigo.vivi@intel.com>
Subject: [PATCH v1 12/12] drm/xe/kunit: Test VGPU profiles import
Date: Mon,  7 Dec 2026 11:46:26 +0100
Message-Id: <20261207104626.649886-13-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL0P290CA0001.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::15) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB6794:EE_
X-MS-Office365-Filtering-Correlation-Id: 55276547-44f7-4fa8-1fa1-08df544f84f1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|10067099003|56012099006|261009223327099003|261009221227099003|261009223027099003|261009221727099003|261009220027099003|261021123027099003|261102123227099003|261021133027099003|261021130227099003|261022075727099003|261021135927099003|261022113327099003|261022115727099003|261022105027099003|261028144727099003|261026135527099003|261026121527099003|261026130827099003|261026140227099003|261021121427099003|22082099003|18002099003|5023799004|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: UIAzKSY8xLnNPVP6VpAGvwYpbIDH8/VPAIXLe0Cn0RSUsxyW4Qy8/F21D4HEK8bKySWZu8la/rQjt+fhB6JYxubIjngYB2ELKlbK/rkRIZ9qR2+piiRfVLpY9cEf/9uCu84UD+CFcTilWGFGspErnXxjoSSC0pdJejt5wV8B9f9JQyu3COlzfrRikEb7wk3/ZDiDrAhS30zg4AJY8fX8AviRF1A90EGOuvIXnQQcevuEK3pb2Bp9I16nQ56HHq1jwa8EWjZmW89Ooh2xSqwJwnw2x5xXK30V8NECfhJxuUjNWxopbdx4hsqOQ0msGaf4PXA3Nz9rF6V3kmlTgI1fQk/JBvzTcbhyPtR2ZORUJ+favoSzM0R3Rimma35PkezVmBtwJNFb0lsvqt0no4MTNSmGZ+yLvSlaP43NgrM939SPat58ffockojlF+9jgyGtamyY2JNMsCoLj0D4LJ0uCuavlX4jxNVmFXYs0gHo7AxxiYsOcR/DA3UJsG3g6WKC5/IqwslDUHOpuhw4yFY3QI7FbtTeidrb/btNGhL10qbKAcLdJrrtcFnoLrzd3EK1dRlXd+Ht6de4G1A/QQ4RVTzYdzmN7C7RKgqXysYmRmyV3SDEvSX2kXmTKoYQzcn2xlN75obQpPCqcyYLVaWgQc+T5Spt0x+I8fJh6zmlG24=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(10067099003)(56012099006)(261009223327099003)(261009221227099003)(261009223027099003)(261009221727099003)(261009220027099003)(261021123027099003)(261102123227099003)(261021133027099003)(261021130227099003)(261022075727099003)(261021135927099003)(261022113327099003)(261022115727099003)(261022105027099003)(261028144727099003)(261026135527099003)(261026121527099003)(261026130827099003)(261026140227099003)(261021121427099003)(22082099003)(18002099003)(5023799004)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Ym5MUXFjbGtPMzR4R09LZ0hDOTZMSVlHSjNPUWtpZ3VyYSt4MW0rdDFVVDZM?=
 =?utf-8?B?Z3NwTzRtRDY3RGpGTXhuZE83bHpGZnM5MmlzbFA2bEFZRXFHSmlJcXFkOFl6?=
 =?utf-8?B?anA0THV2dTVFYkpCNFhpbzIrZWNIY0UvYjd6QVVicXo3OXNyOUhLMDFSM0hs?=
 =?utf-8?B?MW1NUFM1RHg3dHBEL3lNdlpWbXdQV0lIUDFreXdQbm5WaHR6VnNqMDltaStS?=
 =?utf-8?B?WnMwZkorN2lWWTFJaU92RWl2YXh6RTFmUHZ0WXFwU2NDU1dCUXJxZ2xhQUlj?=
 =?utf-8?B?Tk9HN2FveXRXSHhlZllvRmdsaERvb25MUFJ0UjZoaGlZYjg2MEhrQXM5Nk5q?=
 =?utf-8?B?WUViL3UrOG9Pc1R6czJwL3dwVVJXc3prZXRSc3h1RTBEc25FUklHd0tKYW5z?=
 =?utf-8?B?T1NOMXljaFNQYkpHVUZHaTJHeXRhZjMrMnZ5SU9yanZCanFjZDQ4eWg3cmVR?=
 =?utf-8?B?U0hCOExqY2laK1RadnFQbU14VXJ5VW1yTG5mZng5WHo1M3dKNUJMa0crT0dI?=
 =?utf-8?B?VjliSDlqdjBHMjdlR2E1TUJpTGxvWkcxUFBidEtJcVp3SExvbkNrM2lBUU41?=
 =?utf-8?B?QnNacTRpc0pFTFNMVHoxODUwdmtINmZBZ1FUZm05WGNSTm1OV1pBZ2lQV1hJ?=
 =?utf-8?B?akgrRDJoSXVUeUdzWjRyRVBidCtVWHZGakIxWDJaTXpyWlh0VXZKcHZ6dHpi?=
 =?utf-8?B?MU05a29PNFpHWU45ZkYrRWhZdnVaOFZKV21rM3FjR2l3Zm52RGVoZGxZYnVl?=
 =?utf-8?B?eGdBeXhWbk1pQXYvQmNzTDcxNEZJNzVwRXNYZG9ER1g1UzlUQnY2MWE1ZXVi?=
 =?utf-8?B?QnJjZndnNzNNVmU3YjdGYWlMTXhNa0NUTlJDRlh3ajZRc3ZoN0F6dGw2cVdk?=
 =?utf-8?B?MHJsZmloNERBdUgvN29FZEFHaVlhd2pmeEJ6RXM3TEdKOVB1VStlaklLWkdU?=
 =?utf-8?B?K1ExQlVyUm9jWklQWmNRbEtxdlB2b1NPWDBvRjlTbDgwdnJRNUVrRWVVWTZp?=
 =?utf-8?B?blV0cldPT01XVXhPelpnSlY0NlRBUUZKRzdld2NaSGk0MURReVo5a3N5L3Yw?=
 =?utf-8?B?Y0VZYTE2NWk2aFFudGNzMlUzMUNVeVVqaE1qVGFyd0Z0Z2I5ZEVJbTliUmxQ?=
 =?utf-8?B?RFNGc3BIZEh0bEZwRUZYNjRMT2FCT045Wk93V3BONTJKVVVkZUcrSjNlTmhW?=
 =?utf-8?B?enlrSXpYUE5kU0tLZ00yOW5ITEExOVk4YU45N0VWZ1JJc0VnWEhqU09pQTN0?=
 =?utf-8?B?L0tYTG9wcEQxNUIvRnFwcnlxdDgrZGFMTmFhcUV5LzE0OTlyZ3NIVVhyUTcw?=
 =?utf-8?B?SmZKSDFtS08zSkZ4ck4zTCtrY3NUM00wUlhCQThNaEpPT3NsRmNiV1R1RHdD?=
 =?utf-8?B?bzZ5eXIzRWRadzlzT3dzRER4ZDVkdCtLdjN0UXYra01uemxrOUNxNW1SaFA2?=
 =?utf-8?B?Uk1HR1RuRGlqNldaNkNkMVExNE1RVHZva3F4d1FLYkJ4Um82RUVjeXQ5djEv?=
 =?utf-8?B?dE01N2lBSzB3a01RUTVmbHVqQk9HUFk0dm5JKzUxNWZJOGlxa0lFalBWTW83?=
 =?utf-8?B?LzcyYWVSRGQ0aFR6RUJJNFNWNUd2MVpZRmdDVVh0Ly9WMEFQTjJwNDhvMGUy?=
 =?utf-8?B?Tk9MZ04wMEh1VUhhdGluU3ExRGJQN2xEU2VCTUdnK3NGWU9taEtIQTdTdzFX?=
 =?utf-8?B?b1U2ZnJHWjVzWGJSenBqRE5SQlRmQVB6RUczWTFLTXY3WHViQnYrSkM1V2Yw?=
 =?utf-8?B?N2YvTXRhUGhrVnp0Wk95cEg5WCtNTWpFZ2diZlE3NDkrRWZTNWk1b0NCSGFp?=
 =?utf-8?B?NzNFYVRNSVhuN3gvaGZxcU9MRDdoY05Oc3E3Z2hteC9MUUwrcXV2YTZ5Uk9l?=
 =?utf-8?B?NGcxNkJjaTJlWkd2allaUHg1MWNoUjNld00xTVZ2NFFhQUtudEZ4SXZJUzhQ?=
 =?utf-8?B?MlBobWxqVDQySytuQXFiWjBHQzF1eUd0U0c2RzFGZnBTWVl4VGxwOUZHRWlB?=
 =?utf-8?B?VFZiZXZnWUZ3dGFWdWFsOWN1YVJYRVVTclRWN0sxOTBDR0JDczlzRDBkYkZX?=
 =?utf-8?B?ME50TERuY1h6d1hGcGsvQUQ4dms4aFViRUk2WVpvMlI2bS9oV3NKQldWTDN1?=
 =?utf-8?B?T1JpODNIT1pXWVNGVC91aXVXOVF4MXVHR0lad1NDeWtDdERDQU51TzdORDM1?=
 =?utf-8?B?TnJnSlBlMGZablNKQ3huNjhpcDR6T1BuWnQ2cFB0NkRFVDBmMHg5TDNOUTU0?=
 =?utf-8?B?V0lsc2RHN0pWNUFEZDZJa3p3RU9aa205VEJMUUw5eDMwcGNsYld6ak5lVTlW?=
 =?utf-8?B?V1Q4RWtUNk9Ob3RJRDNpSzhaS21qVGJ0MXJkL01VWWtBMmt0blY0R1B4N3Fl?=
 =?utf-8?Q?DGYXNViPTvienSaQ=3D?=
X-Exchange-RoutingPolicyChecked: nH+hmwCVwvItpsh6+8SHU5QvmmCRaLxveWplkcuTMeM0VySzxNjJoh2bCDzh4lKZkG0pE1dFjBAF5vAptg0sBcwpjYEclqmMc60T7ZCIzhA0ldXefVdyX0czCcdF9iSXy6mzp/Do5CRXsOl0OCxwfmHri8UI/fqWgXcCD0FLAbZjhzihWsxD1tB4TK6ROi7t83K2z/pa6QZSdtVvI9Lgnn2WAnJI2VPe9YkAGmgD4HuE6B2trMu4RXNvgmsw3c4WPyulbkETAcOqcc3oLrwuBQmij7avsoEFLxy3Xco/Jp07ZsxqUgFykY1MK/DXFXCVUgEwi7JYtPJxVr946+X+yA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 55276547-44f7-4fa8-1fa1-08df544f84f1
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:47:42.2562 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 3kGREvM/YmoPZf9lpuwrxCSw5K89Fx/1iB2eaaZcJo7kfvbBjMhT+jCZOEW4+s15+kgcbkjk2jhYru01CpuMyvIeVal41YInrhPg88JcXAw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6794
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

The VGPU profiles blob is an ABI between the driver and the tools
generating it. Add tests for its decoding and validation: the blob
format version, concatenated blobs, unknown, duplicated and missing
KLVs, zero values, filtering by the PCI device ID, the all or nothing
import, replacing and deleting profiles, and the limits of the blob
and profiles.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 .../drm/xe/tests/xe_sriov_pf_profiles_kunit.c | 960 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     |   4 +
 2 files changed, 964 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c b/drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c
new file mode 100644
index 0000000000000..dd419bb2998dd
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c
@@ -0,0 +1,960 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include "xe_kunit_helpers.h"
+#include "xe_pci_test.h"
+
+#define TEST_DEVID		0xe211
+#define TEST_OTHER_DEVID	0xe212
+#define TEST_MAX_VFS		63
+#define TEST_UNKNOWN_KEY	0xf0ffu
+
+struct test_blob {
+	unsigned int n;
+	u32 dw[];
+};
+
+#define TEST_BLOB_MAX_DWORDS	(XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE / sizeof(u32) + 1)
+
+KUNIT_DEFINE_ACTION_WRAPPER(kvfree_wrapper, kvfree, const void *);
+
+static struct test_blob *new_blob(struct kunit *test)
+{
+	struct test_blob *b;
+
+	/* more than 64 KiB, don't require physically contiguous memory */
+	b = kvzalloc(struct_size(b, dw, TEST_BLOB_MAX_DWORDS), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, b);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, kvfree_wrapper, b), 0);
+	return b;
+}
+
+static void put_klv(struct test_blob *b, u16 key, u16 len, const u32 *value)
+{
+	if (WARN_ON(b->n + GUC_KLV_LEN_MIN + len > TEST_BLOB_MAX_DWORDS))
+		return;
+
+	b->dw[b->n++] = PREP_GUC_KLV(key, len);
+	memcpy(&b->dw[b->n], value, len * sizeof(u32));
+	b->n += len;
+}
+
+static void put_u32(struct test_blob *b, u16 key, u32 value)
+{
+	put_klv(b, key, 1, &value);
+}
+
+static void put_u64(struct test_blob *b, u16 key, u64 value)
+{
+	u32 dw[] = { lower_32_bits(value), upper_32_bits(value) };
+
+	put_klv(b, key, ARRAY_SIZE(dw), dw);
+}
+
+static void put_string(struct test_blob *b, u16 key, const char *str)
+{
+	u16 len = DIV_ROUND_UP(strlen(str) + 1, sizeof(u32));
+
+	if (WARN_ON(b->n + GUC_KLV_LEN_MIN + len > TEST_BLOB_MAX_DWORDS))
+		return;
+
+	/* the blob could be reused, so clear the NUL terminator and padding */
+	b->dw[b->n++] = PREP_GUC_KLV(key, len);
+	memset(&b->dw[b->n], 0, len * sizeof(u32));
+	memcpy(&b->dw[b->n], str, strlen(str));
+	b->n += len;
+}
+
+static unsigned int begin_group(struct test_blob *b)
+{
+	/* on overflow, return the index that end_group() will ignore */
+	if (WARN_ON(b->n + GUC_KLV_LEN_MIN > TEST_BLOB_MAX_DWORDS))
+		return TEST_BLOB_MAX_DWORDS;
+
+	return b->n++;
+}
+
+static void end_group(struct test_blob *b, unsigned int at, u16 key)
+{
+	if (at < TEST_BLOB_MAX_DWORDS)
+		b->dw[at] = PREP_GUC_KLV(key, b->n - at - 1);
+}
+
+static void put_version(struct test_blob *b, u16 major, u16 minor)
+{
+	put_u32(b, XE_KLV_VGPU_BLOB_VERSION_KEY,
+		FIELD_PREP(XE_KLV_VGPU_BLOB_VERSION_MAJOR, major) |
+		FIELD_PREP(XE_KLV_VGPU_BLOB_VERSION_MINOR, minor));
+}
+
+struct test_profile {
+	const char *name;
+	const char *desc;
+	const u32 *devids;
+	unsigned int num_devids;
+	u32 num_vfs;
+	u32 pf_priority;
+	u32 vf_priority;
+	bool unknown_key;
+	u16 dup_key;
+	u16 dup_pf_key;
+	u16 dup_vf_key;
+	u16 skip_key;
+	u16 skip_pf_key;
+	u16 skip_vf_key;
+	u16 zero_pf_key;
+	u16 zero_vf_key;
+};
+
+static const u32 test_devids[] = { TEST_OTHER_DEVID, TEST_DEVID };
+static const u32 test_other_devids[] = { TEST_OTHER_DEVID };
+
+#define TEST_PROFILE(_name) ((struct test_profile) {		\
+	.name = (_name),					\
+	.desc = "Test profile",					\
+	.devids = test_devids,					\
+	.num_devids = ARRAY_SIZE(test_devids),			\
+	.num_vfs = 4,						\
+	.pf_priority = GUC_SCHED_PRIORITY_NORMAL,		\
+	.vf_priority = GUC_SCHED_PRIORITY_LOW,			\
+})
+
+static void put_duplicate(struct test_blob *b, u16 key)
+{
+	unsigned int group;
+
+	switch (key) {
+	case XE_KLV_VGPU_NAME_ID_KEY:
+	case XE_KLV_VGPU_DESCRIPTION_KEY:
+		put_string(b, key, "VGPU_2");
+		break;
+	case XE_KLV_VGPU_DEVIDS_KEY:
+		put_klv(b, key, ARRAY_SIZE(test_devids), test_devids);
+		break;
+	case XE_KLV_VGPU_PF_CONFIG_KEY:
+	case XE_KLV_VGPU_VF_CONFIG_KEY:
+		group = begin_group(b);
+		end_group(b, group, key);
+		break;
+	case GUC_KLV_VF_CFG_GGTT_SIZE_KEY:
+	case GUC_KLV_VF_CFG_LMEM_SIZE_KEY:
+		put_u64(b, key, SZ_64M);
+		break;
+	default:
+		put_u32(b, key, 1);
+		break;
+	}
+}
+
+static void put_config(struct test_blob *b, u16 key, u64 value, u16 skip_key, u16 zero_key)
+{
+	if (key == skip_key)
+		return;
+	if (key == zero_key)
+		value = 0;
+
+	if (key == GUC_KLV_VF_CFG_GGTT_SIZE_KEY || key == GUC_KLV_VF_CFG_LMEM_SIZE_KEY)
+		put_u64(b, key, value);
+	else
+		put_u32(b, key, value);
+}
+
+static void put_pf_config(struct test_blob *b, const struct test_profile *tp, u16 key, u64 value)
+{
+	put_config(b, key, value, tp->skip_pf_key, tp->zero_pf_key);
+}
+
+static void put_vf_config(struct test_blob *b, const struct test_profile *tp, u16 key, u64 value)
+{
+	put_config(b, key, value, tp->skip_vf_key, tp->zero_vf_key);
+}
+
+static void put_profile(struct test_blob *b, const struct test_profile *tp)
+{
+	unsigned int profile, config;
+
+	profile = begin_group(b);
+
+	if (tp->name)
+		put_string(b, XE_KLV_VGPU_NAME_ID_KEY, tp->name);
+	if (tp->num_devids)
+		put_klv(b, XE_KLV_VGPU_DEVIDS_KEY, tp->num_devids, tp->devids);
+	if (tp->skip_key != XE_KLV_VGPU_NUM_VFS_KEY)
+		put_u32(b, XE_KLV_VGPU_NUM_VFS_KEY, tp->num_vfs);
+	if (tp->desc)
+		put_string(b, XE_KLV_VGPU_DESCRIPTION_KEY, tp->desc);
+
+	config = begin_group(b);
+	put_pf_config(b, tp, GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY, 10);
+	put_pf_config(b, tp, GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY, 20000);
+	put_pf_config(b, tp, GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY, tp->pf_priority);
+	if (tp->dup_pf_key)
+		put_duplicate(b, tp->dup_pf_key);
+	end_group(b, config, XE_KLV_VGPU_PF_CONFIG_KEY);
+
+	config = begin_group(b);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY, 5);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY, 10000);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY, tp->vf_priority);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_GGTT_SIZE_KEY, SZ_64M);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_LMEM_SIZE_KEY, SZ_1G);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY, 1024);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY, 16);
+	if (tp->dup_vf_key)
+		put_duplicate(b, tp->dup_vf_key);
+	end_group(b, config, XE_KLV_VGPU_VF_CONFIG_KEY);
+
+	if (tp->unknown_key)
+		put_u32(b, TEST_UNKNOWN_KEY, 0);
+	if (tp->dup_key)
+		put_duplicate(b, tp->dup_key);
+
+	end_group(b, profile, XE_KLV_VGPU_PROFILE_KEY);
+}
+
+static int import_blob(struct xe_device *xe, const struct test_blob *b)
+{
+	return xe_sriov_pf_profiles_import(xe, b->dw, b->n * sizeof(u32));
+}
+
+static int replace_blob(struct xe_device *xe, const struct test_blob *b)
+{
+	return xe_sriov_pf_profiles_replace(xe, b->dw, b->n * sizeof(u32));
+}
+
+static int import_one(struct kunit *test, const struct test_profile *tp)
+{
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, tp);
+	return import_blob(test->priv, b);
+}
+
+static int replace_one(struct kunit *test, const struct test_profile *tp)
+{
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, tp);
+	return replace_blob(test->priv, b);
+}
+
+static unsigned int num_profiles(struct xe_device *xe)
+{
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+	return pf_num_profiles(xe);
+}
+
+static const struct xe_vgpu_profile *test_find(struct xe_device *xe, const char *name)
+{
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+	return xe_sriov_pf_profiles_find_locked(xe, name);
+}
+
+static int pf_profiles_test_init(struct kunit *test)
+{
+	struct xe_pci_fake_data fake = {
+		.sriov_mode = XE_SRIOV_MODE_PF,
+		.platform = XE_BATTLEMAGE, /* any random DGFX platform with SR-IOV */
+		.subplatform = XE_SUBPLATFORM_NONE,
+		.graphics_verx100 = 2001,
+	};
+	struct xe_device *xe;
+
+	test->priv = &fake;
+	xe_kunit_helper_xe_device_test_init(test);
+
+	xe = test->priv;
+	KUNIT_ASSERT_TRUE(test, IS_SRIOV_PF(xe));
+	KUNIT_ASSERT_TRUE(test, IS_DGFX(xe));
+
+	xe->info.devid = TEST_DEVID;
+	xe->sriov.pf.device_total_vfs = TEST_MAX_VFS;
+	xe->sriov.pf.driver_max_vfs = TEST_MAX_VFS;
+	KUNIT_ASSERT_EQ(test, xe_sriov_init(xe), 0);
+	KUNIT_ASSERT_EQ(test, num_profiles(xe), 0);
+
+	return 0;
+}
+
+static void import_valid(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	const struct xe_vgpu_profile *profile;
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+
+	profile = test_find(xe, "VGPU_1");
+	KUNIT_ASSERT_NOT_NULL(test, profile);
+	KUNIT_EXPECT_STREQ(test, profile->desc, "Test profile");
+	KUNIT_EXPECT_EQ(test, profile->num_vfs, 4);
+	KUNIT_EXPECT_EQ(test, profile->num_devids, ARRAY_SIZE(test_devids));
+	KUNIT_EXPECT_EQ(test, profile->devids[1], TEST_DEVID);
+	KUNIT_EXPECT_EQ(test, profile->pf.eq, 10);
+	KUNIT_EXPECT_EQ(test, profile->pf.pt, 20000);
+	KUNIT_EXPECT_EQ(test, profile->pf.priority, GUC_SCHED_PRIORITY_NORMAL);
+	KUNIT_EXPECT_EQ(test, profile->vf.eq, 5);
+	KUNIT_EXPECT_EQ(test, profile->vf.pt, 10000);
+	KUNIT_EXPECT_EQ(test, profile->vf.priority, GUC_SCHED_PRIORITY_LOW);
+	KUNIT_EXPECT_EQ(test, profile->vf.ggtt_size, SZ_64M);
+	KUNIT_EXPECT_EQ(test, profile->vf.vram_size, SZ_1G);
+	KUNIT_EXPECT_EQ(test, profile->vf.num_ctxs, 1024);
+	KUNIT_EXPECT_EQ(test, profile->vf.num_dbs, 16);
+}
+
+static void import_without_version(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EPROTO);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_version_not_first(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EPROTO);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_concatenated(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_2");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	tp.unknown_key = true;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR + 1);
+	put_profile(b, &tp);
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 2);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 2);
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_1"));
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_2"));
+}
+
+static void import_concatenated_is_atomic(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_version(b, VGPU_BLOB_VERSION_MAJOR + 1, 0);
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EPROTONOSUPPORT);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+
+	b->n = 0;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EEXIST);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_unsupported_major(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR + 1, 0);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EPROTONOSUPPORT);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_newer_minor(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	tp.unknown_key = true;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR + 1);
+	put_u32(b, TEST_UNKNOWN_KEY, 0);
+	put_profile(b, &tp);
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 1);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void import_other_device(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+	struct xe_device *xe = test->priv;
+
+	tp.devids = test_other_devids;
+	tp.num_devids = ARRAY_SIZE(test_other_devids);
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 0);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_same_name_other_device(struct kunit *test)
+{
+	struct test_profile other = TEST_PROFILE("VGPU_1");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	other.devids = test_other_devids;
+	other.num_devids = ARRAY_SIZE(test_other_devids);
+	other.num_vfs = 2;
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &other);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 1);
+	KUNIT_ASSERT_NOT_NULL(test, test_find(xe, "VGPU_1"));
+	KUNIT_EXPECT_EQ(test, test_find(xe, "VGPU_1")->num_vfs, 4);
+}
+
+static void import_duplicate_is_atomic(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EEXIST);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_already_imported(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_EXPECT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), -EEXIST);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void import_duplicate_keys(struct kunit *test)
+{
+	static const u16 keys[] = {
+		XE_KLV_VGPU_NAME_ID_KEY,
+		XE_KLV_VGPU_DESCRIPTION_KEY,
+		XE_KLV_VGPU_DEVIDS_KEY,
+		XE_KLV_VGPU_NUM_VFS_KEY,
+		XE_KLV_VGPU_PF_CONFIG_KEY,
+		XE_KLV_VGPU_VF_CONFIG_KEY,
+	};
+	static const u16 pf_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+		GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY,
+	};
+	static const u16 vf_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+		GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY,
+		GUC_KLV_VF_CFG_GGTT_SIZE_KEY,
+		GUC_KLV_VF_CFG_LMEM_SIZE_KEY,
+		GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY,
+		GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY,
+	};
+	struct xe_device *xe = test->priv;
+	struct test_profile tp;
+	unsigned int n;
+
+	for (n = 0; n < ARRAY_SIZE(keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.dup_key = keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, import_one(test, &tp), -EUCLEAN, "key %#x", keys[n]);
+	}
+
+	for (n = 0; n < ARRAY_SIZE(pf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.dup_pf_key = pf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, import_one(test, &tp), -EUCLEAN,
+				    "PF key %#x", pf_keys[n]);
+	}
+
+	for (n = 0; n < ARRAY_SIZE(vf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.dup_vf_key = vf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, import_one(test, &tp), -EUCLEAN,
+				    "VF key %#x", vf_keys[n]);
+	}
+
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+
+	/* unknown KLVs are ignored, even if duplicated */
+	tp = TEST_PROFILE("VGPU_1");
+	tp.unknown_key = true;
+	tp.dup_key = TEST_UNKNOWN_KEY;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_missing_keys(struct kunit *test)
+{
+	static const u16 required_pf_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+	};
+	static const u16 required_vf_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+		GUC_KLV_VF_CFG_GGTT_SIZE_KEY,
+		GUC_KLV_VF_CFG_LMEM_SIZE_KEY, /* required on DGFX */
+		GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY,
+	};
+	static const u16 optional_vf_keys[] = {
+		GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY,
+		GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY,
+	};
+	struct xe_device *xe = test->priv;
+	struct test_profile tp;
+	unsigned int n;
+
+	tp = TEST_PROFILE("VGPU_1");
+	tp.skip_key = XE_KLV_VGPU_NUM_VFS_KEY;
+	KUNIT_EXPECT_EQ(test, replace_one(test, &tp), -ENOKEY);
+
+	for (n = 0; n < ARRAY_SIZE(required_pf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.skip_pf_key = required_pf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), -ENOKEY,
+				    "PF key %#x", required_pf_keys[n]);
+	}
+
+	for (n = 0; n < ARRAY_SIZE(required_vf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.skip_vf_key = required_vf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), -ENOKEY,
+				    "VF key %#x", required_vf_keys[n]);
+	}
+
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+
+	tp = TEST_PROFILE("VGPU_1");
+	tp.skip_pf_key = GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY;
+	KUNIT_EXPECT_EQ(test, replace_one(test, &tp), 1);
+
+	for (n = 0; n < ARRAY_SIZE(optional_vf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.skip_vf_key = optional_vf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), 1,
+				    "VF key %#x", optional_vf_keys[n]);
+	}
+
+	tp = TEST_PROFILE("VGPU_1");
+	tp.desc = NULL;
+	KUNIT_EXPECT_EQ(test, replace_one(test, &tp), 1);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void import_zero_values(struct kunit *test)
+{
+	static const u16 sched_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+	};
+	static const u16 size_keys[] = {
+		GUC_KLV_VF_CFG_GGTT_SIZE_KEY,
+		GUC_KLV_VF_CFG_LMEM_SIZE_KEY, /* required on DGFX */
+		GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY,
+	};
+	struct test_profile tp;
+	unsigned int n;
+
+	for (n = 0; n < ARRAY_SIZE(size_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.zero_vf_key = size_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), -ERANGE,
+				    "VF key %#x", size_keys[n]);
+	}
+
+	/* zero EQ and PT mean infinity */
+	for (n = 0; n < ARRAY_SIZE(sched_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.zero_pf_key = sched_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), 1,
+				    "PF key %#x", sched_keys[n]);
+
+		tp = TEST_PROFILE("VGPU_1");
+		tp.zero_vf_key = sched_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), 1,
+				    "VF key %#x", sched_keys[n]);
+	}
+}
+
+static void import_invalid_num_vfs(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+
+	tp.num_vfs = 0;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ERANGE);
+
+	tp.num_vfs = TEST_MAX_VFS + 1;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ERANGE);
+
+	tp.num_vfs = TEST_MAX_VFS;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_over_max_vfs(struct kunit *test)
+{
+	struct test_profile over = TEST_PROFILE("VGPU_8");
+	struct test_profile invalid = TEST_PROFILE("VGPU_X");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	/* like limited using max_vfs */
+	xe->sriov.pf.driver_max_vfs = 4;
+	over.num_vfs = 8;
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_4"));
+	put_profile(b, &over);
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 1);
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_4"));
+	KUNIT_EXPECT_NULL(test, test_find(xe, "VGPU_8"));
+
+	/* still more than the device supports */
+	invalid.num_vfs = TEST_MAX_VFS + 1;
+	KUNIT_EXPECT_EQ(test, import_one(test, &invalid), -ERANGE);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void import_invalid_pf_priority(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+
+	tp.pf_priority = GUC_SCHED_PRIORITY_HIGH + 1;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ERANGE);
+
+	tp.pf_priority = GUC_SCHED_PRIORITY_HIGH;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_invalid_vf_priority(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+
+	tp.vf_priority = GUC_SCHED_PRIORITY_HIGH;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ERANGE);
+
+	tp.vf_priority = GUC_SCHED_PRIORITY_NORMAL;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_invalid_name(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE(NULL);
+
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENOKEY);
+
+	tp.name = "auto";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EROFS);
+
+	tp.name = "profile";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EROFS);
+
+	tp.name = "custom";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EROFS);
+
+	tp.name = "VGPU_\xc0";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENOTNAM);
+
+	tp.name = "VGPU-1";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENOTNAM);
+
+	tp.name = "VGPU_NAME_16CHAR";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENAMETOOLONG);
+
+	tp.name = "VGPU_NAME_15CHR";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_invalid_description(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+	char *desc;
+
+	tp.desc = "tab\tseparated";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EILSEQ);
+
+	tp.desc = "non\xa0space";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EILSEQ);
+
+	tp.desc = NULL;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+	tp.name = "VGPU_2";
+
+	desc = kunit_kzalloc(test, sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_LEN, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, desc);
+
+	memset(desc, 'x', sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_LEN);
+	desc[sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_LEN - 1] = '\0';
+	tp.desc = desc;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_invalid_devids(struct kunit *test)
+{
+	static const u32 mbz_devids[] = { BIT(16) | TEST_DEVID };
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+	u32 *devids;
+	unsigned int n;
+
+	tp.num_devids = 0;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENOKEY);
+
+	tp.devids = mbz_devids;
+	tp.num_devids = ARRAY_SIZE(mbz_devids);
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EPROTO);
+
+	devids = kunit_kcalloc(test, XE_KLV_VGPU_DEVIDS_MAX_LEN + 1, sizeof(u32), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, devids);
+	for (n = 0; n <= XE_KLV_VGPU_DEVIDS_MAX_LEN; n++)
+		devids[n] = TEST_DEVID;
+
+	tp.devids = devids;
+	tp.num_devids = XE_KLV_VGPU_DEVIDS_MAX_LEN + 1;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -E2BIG);
+
+	tp.num_devids = XE_KLV_VGPU_DEVIDS_MAX_LEN;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_too_many_profiles(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+	char name[XE_SRIOV_PF_PROFILE_NAME_SIZE];
+	unsigned int n;
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	for (n = 0; n < VGPU_PROFILES_MAX; n++) {
+		snprintf(name, sizeof(name), "VGPU_%u", n);
+		put_profile(b, &TEST_PROFILE(name));
+	}
+	KUNIT_ASSERT_EQ(test, import_blob(xe, b), VGPU_PROFILES_MAX);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), VGPU_PROFILES_MAX);
+
+	KUNIT_EXPECT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_MORE")), -ENOSPC);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), VGPU_PROFILES_MAX);
+}
+
+static void import_invalid_blob_size(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_import(xe, b->dw, b->n * sizeof(u32) - 1),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_import(xe, b->dw,
+							  XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE +
+							  sizeof(u32)),
+			-EFBIG);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void replace_profiles(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_2")), 1);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	put_profile(b, &TEST_PROFILE("VGPU_3"));
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), 2);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 2);
+	KUNIT_EXPECT_NULL(test, test_find(xe, "VGPU_1"));
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_2"));
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_3"));
+}
+
+static void replace_invalid_keeps_profiles(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_2");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+
+	tp.num_vfs = 0;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &tp);
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -ERANGE);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_1"));
+
+	b->n = 0;
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -EPROTO);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void replace_other_device_keeps_profiles(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_2");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+
+	tp.devids = test_other_devids;
+	tp.num_devids = ARRAY_SIZE(test_other_devids);
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &tp);
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -ENOENT);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_1"));
+
+	/* the blob with just a version is not empty either */
+	b->n = 0;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -ENOENT);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void replace_empty_deletes_all(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_2")), 1);
+
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), 0);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+
+	/* but empty blob can't be imported */
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_import(xe, NULL, 0), -EPROTO);
+}
+
+static void replace_frees_space(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+	char name[XE_SRIOV_PF_PROFILE_NAME_SIZE];
+	unsigned int n;
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	for (n = 0; n < VGPU_PROFILES_MAX; n++) {
+		snprintf(name, sizeof(name), "VGPU_%u", n);
+		put_profile(b, &TEST_PROFILE(name));
+	}
+	KUNIT_ASSERT_EQ(test, import_blob(xe, b), VGPU_PROFILES_MAX);
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), VGPU_PROFILES_MAX);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), VGPU_PROFILES_MAX);
+}
+
+static void reset_provision_profile(void *arg)
+{
+	struct xe_device *xe = arg;
+
+	xe->sriov.pf.provision.profile = NULL;
+}
+
+static void replace_busy(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_EXPECT_FALSE(test, xe_sriov_pf_profiles_in_use(xe));
+
+	/* pretend that VFs are provisioned using the profile */
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, reset_provision_profile, xe), 0);
+	xe->sriov.pf.provision.profile = test_find(xe, "VGPU_1");
+	KUNIT_ASSERT_NOT_NULL(test, xe->sriov.pf.provision.profile);
+	KUNIT_EXPECT_TRUE(test, xe_sriov_pf_profiles_in_use(xe));
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -EBUSY);
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), -EBUSY);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+
+	/* adding new profiles is still possible */
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 1);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 2);
+}
+
+static void replace_held(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_hold(xe, "VGPU_2"), -EINVAL);
+	KUNIT_EXPECT_FALSE(test, xe_sriov_pf_profiles_in_use(xe));
+
+	KUNIT_ASSERT_EQ(test, xe_sriov_pf_profiles_hold(xe, "VGPU_1"), 0);
+	KUNIT_ASSERT_EQ(test, xe_sriov_pf_profiles_hold(xe, "VGPU_1"), 0);
+	KUNIT_EXPECT_TRUE(test, xe_sriov_pf_profiles_in_use(xe));
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), -EBUSY);
+
+	xe_sriov_pf_profiles_release(xe);
+	KUNIT_EXPECT_TRUE(test, xe_sriov_pf_profiles_in_use(xe));
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), -EBUSY);
+
+	xe_sriov_pf_profiles_release(xe);
+	KUNIT_EXPECT_FALSE(test, xe_sriov_pf_profiles_in_use(xe));
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), 0);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static struct kunit_case pf_profiles_test_cases[] = {
+	KUNIT_CASE(import_valid),
+	KUNIT_CASE(import_without_version),
+	KUNIT_CASE(import_version_not_first),
+	KUNIT_CASE(import_concatenated),
+	KUNIT_CASE(import_concatenated_is_atomic),
+	KUNIT_CASE(import_unsupported_major),
+	KUNIT_CASE(import_newer_minor),
+	KUNIT_CASE(import_other_device),
+	KUNIT_CASE(import_same_name_other_device),
+	KUNIT_CASE(import_duplicate_is_atomic),
+	KUNIT_CASE(import_already_imported),
+	KUNIT_CASE(import_duplicate_keys),
+	KUNIT_CASE(import_missing_keys),
+	KUNIT_CASE(import_zero_values),
+	KUNIT_CASE(import_invalid_num_vfs),
+	KUNIT_CASE(import_over_max_vfs),
+	KUNIT_CASE(import_invalid_pf_priority),
+	KUNIT_CASE(import_invalid_vf_priority),
+	KUNIT_CASE(import_invalid_name),
+	KUNIT_CASE(import_invalid_description),
+	KUNIT_CASE(import_invalid_devids),
+	KUNIT_CASE(import_too_many_profiles),
+	KUNIT_CASE(import_invalid_blob_size),
+	KUNIT_CASE(replace_profiles),
+	KUNIT_CASE(replace_invalid_keeps_profiles),
+	KUNIT_CASE(replace_other_device_keeps_profiles),
+	KUNIT_CASE(replace_empty_deletes_all),
+	KUNIT_CASE(replace_frees_space),
+	KUNIT_CASE(replace_busy),
+	KUNIT_CASE(replace_held),
+	{}
+};
+
+static struct kunit_suite pf_profiles_suite = {
+	.name = "pf_profiles",
+	.test_cases = pf_profiles_test_cases,
+	.init = pf_profiles_test_init,
+};
+
+kunit_test_suite(pf_profiles_suite);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
index 6e53ab827e3d0..e88893990d54b 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
@@ -911,3 +911,7 @@ void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p)
 		vgpu_profile_print(profile, p);
 	}
 }
+
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_sriov_pf_profiles_kunit.c"
+#endif
-- 
2.34.1

