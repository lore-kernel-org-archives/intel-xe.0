Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD78F606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:50:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KxWVJuEN
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8CD8010FA65;
	Tue,  8 Dec 2026 12:50:34 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A6F2D10FA65
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:50:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796734228; x=1828270228;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=EVnyK76qhtKa8V+lEyIyJzhMS69hCBH411DUZ6D4rhI=;
 b=KxWVJuEN1jswmOZAhEHIYyNTGK61owqCT32jUTLXts8ALiTKSD/ALjjU
 gQUCsFcuK0WsUGbatR9/iyd1/jp01CRLTAcB6/9pXL+zZGLS8e1GgmsR3
 PLPQBexuMVgdGdS0B07SO3/tFGGzoA0JMh4JmegvbfKv44dLfquoqB82y
 UFanwPaLOoEJa4fkOGOCtT7ZDwfLa97k0JQk6Taoc+oz/tupLHmUEcJGM
 6WqQYDZ1CwUkyWmGwMqqzgtp6bt7gpJdnVKSUGqLCbIMIVhkkDNdRbSFV
 lBJY4S0LkISq8mVVZyl3+vOAYSTo5ALPuz3V/LB/LXQ1fcuMZ5ADOjvX6 w==;
X-CSE-ConnectionGUID: yFP+rV/cS1S7exVQXCn1zA==
X-CSE-MsgGUID: 1Mkf1kDpSDS/vKMMlAXCQg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5541613"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5541613"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:50:28 -0800
X-CSE-ConnectionGUID: 7fiQh3S0TT6sXzZBw/yNpA==
X-CSE-MsgGUID: WtQxhF8qQKiQbTZOOB3wcw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15012228"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:50:29 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:50:28 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:50:27 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.38) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:50:27 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ixwa0kSwYaN3iAshKOnmFzA+BOX9FPW1Bq1YNWIJayaWF0zOxJnSDVbeNxgTnX7Gpq36Wnzz4F7pV+zDjy71YKPirJqvsOwoTjuB0yppKl8m4+YRTcgNWmc7ZnxC7DVX8i+pXGIInbDqzilrgKJe52L194n+QvCagdOL7J7SmPHaGtoq/yYYv82Jia3RIltvsulSsB6NvQF7hcdkLw0GbGoEQKFkwxhfH4CV2w69LqvzzL1CgCDiB9VS5nNZVUxpEbKTY3uu/QsU0pVlW9j5/zd/eDnzVTLhVG1/EdaLpP3S294m9+NsUO0BcpsxJp8V/RMh6R4mO9VuMmEsth9wnw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EVnyK76qhtKa8V+lEyIyJzhMS69hCBH411DUZ6D4rhI=;
 b=SZkx1LhPvQn7LVKHit5OwsqNz6138e3DsdFCwyJ1eeyQmathQPgHNghdHunm7d8pFDIMx7/eiezLDCIlfnNVBMDJ+tbGrDa22R0xPQug+Htof8tqHfKvI32PXfwx51PBTgx214L9D95OOCx3aabuFZxeb7cKAuBaRRjlrYDiCDCTdnx1M/x8Yl9XVNn8xvlExp70l53smxILMQIKfi/Nz/qrkqBcZJcQ7IQlRNcmieAuxzdvpERInOgw3VkuY8SsMY5w0FkvMe9/3x+aIB5JPfIfXU/KospL/dhGLlxqL9NoH4uDCFgdfd7UI0Oi0NRQ2yxHAYzYsyc9ZruypoHPJw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by PH8PR11MB6998.namprd11.prod.outlook.com
 (2603:10b6:510:222::22) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:50:24 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:50:24 +0000
Message-ID: <a2307ac4-8a85-4508-ac06-a94b0c761b82@intel.com>
Date: Tue, 8 Dec 2026 18:20:16 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 04/15] drm/xe/pcode: Use xe_pmt_read() for the pcode
 version
To: "Ruhl, Michael J" <michael.j.ruhl@intel.com>, "Vivi, Rodrigo"
 <rodrigo.vivi@intel.com>, "intel-xe@lists.freedesktop.org"
 <intel-xe@lists.freedesktop.org>
CC: "Gupta, Anshuman" <anshuman.gupta@intel.com>
References: <20261203201003.2301159-17-rodrigo.vivi@intel.com>
 <20261203201003.2301159-21-rodrigo.vivi@intel.com>
 <CH3PR11MB046149A60DB1957EF35B1870E2C14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <CH3PR11MB046149A60DB1957EF35B1870E2C14B2@CH3PR11MB046149.namprd11.prod.outlook.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0147.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1b9::16) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|PH8PR11MB6998:EE_
X-MS-Office365-Filtering-Correlation-Id: fc5f3cc4-50ca-44cb-c4fc-08df5529d3ac
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|11063799006|4143699003|261009223027099003|261021123027099003|261021121427099003|22082099003|18002099003|56012099006|261102123227099003|261026140227099003|261022105027099003|261028144727099003|10067099003;
X-Microsoft-Antispam-Message-Info: zVouGi/evQsCiZGrc1y7loQOZt4N3loA3tYPhlLCTf4YgCVONKQXXlOGICo9uQbsGOOvlORmd45ImDB2uAFZUOXgmpZdXZ6Ly4rgWpc/YoeRnL7I6wxV0yj/SF56qz69eaZaKF4KWHAvOq79CyDh575SWreyO5thj0LbRbCjiGxaT1VIo8KEOXfeQkbZdp4hlh2U96y8ai/vu5OzoYQASdqRPdIp5qo30DBtA6PBnxTEJqh1uEf+ynALwpK4sE4NMQBwnlKV0xUA65b/xZeHOIDfzbMoIIUjJg05elOAW9LhNi1KsioGJ1Jm70wsOl4MhkmAeSDDJhWcEz066lAuzGARCsrszfgyCVTYj+YZpg86xub1jbE5eQQqhNzZD5apkKt5U68j9/4HtaKkAtthu8EiKhNJysUKpoMTtMGBtPq5UDHpY9ugHWOtdK9dsIKmjxMIIb9cVK5K/pUfkPRFD+1cjKv5mEAgwYI83ig2NcBb/57AeQw056TyZt1pD6SGvXvig/VXB5+Ns/74pnO6mT7bJbyhqJw8qpBpqX1KJKpf8MDIJljdy+DrYtyFmYy1jalrySiv6Hd9bFJ/rlxEKmdMl7exGnQWGFmc59EKlpLoAcZ76BTZVFw4WtvnxVWvEIJFGQYuJ8dgy2GZlKTSi1YvzHxWHemS4rOz98gVVhg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(11063799006)(4143699003)(261009223027099003)(261021123027099003)(261021121427099003)(22082099003)(18002099003)(56012099006)(261102123227099003)(261026140227099003)(261022105027099003)(261028144727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?NFpYZ1lJMGV1NGxBUVJhL2k1VGNBanNqLzMrSFk4VjV0UVBxenZ0MFVrYmlE?=
 =?utf-8?B?RjdCd1V6UFQvOHc1UWVjT0dHWW1acDZsYjUzTzVrZjFvSGNKRzU4bmdaY3lm?=
 =?utf-8?B?RDd5b21KdXJ2MGg0dzc0RlF4emJGaHlxNk14ZWorSDVBNlUrdkhYRE5CWGF0?=
 =?utf-8?B?TnhkdnFMRVhXQnBiZlM1dzQ4UmdFeVRRZkJSRFFaOG5abU5RZ3dBdldmaGlz?=
 =?utf-8?B?UXNRYmtXMU1OaUUrc3ZrcFZwdmRQeFBvU3FXQ1dKR2pyckdsMWtpZ2NxK3BL?=
 =?utf-8?B?blNzN29PTzFZU0hiQjQybk9OdkQybW1qc2dqdlZ6bkpNLzFidXpmd1FtMldo?=
 =?utf-8?B?aVJOWFUxd0NBaFJFQnFrem9MYkhraGFvMFE4V0tiQnQ0T3hvUm5id3I1UVZT?=
 =?utf-8?B?b0QydDZUYWQrRm1RTnlDT3VFVStPNVh6eGszVjAzM0I4dCtpT1dWTUJHQlQx?=
 =?utf-8?B?aTBGazdJcis0N3JXNGxsTkVDWkZtRTRwbyttUGJ6OWw5WFdwbkpmenJDc01R?=
 =?utf-8?B?d0NmZWZ5ZW9KTFdwN01VTy9FZk9FQWZQL3BRb3FtSGptTTQ2T0FOL2dqNWsw?=
 =?utf-8?B?cVY2R3NGRm43Z3VTem9qVEg1RGRqdHpUdzFUblZJQlZzUjBzajdrQnZLdUtH?=
 =?utf-8?B?N1lpMUpqMUxFTXRvU2hqWTBYL05laUdzRHJ1OTVVT2owaVpqdFVNWm9yd3Ra?=
 =?utf-8?B?WHo2N3JablRQV1hqQlNuQUErUE52Nk9CY29uelU0UUI5T0ZmZVBXeDRKRExC?=
 =?utf-8?B?ZEQ4Wit0bW9rOFpBbFR0cVV4WEJ0SWZBSWRhVlNTMDhCQ3N2MEF6c1dtN2g2?=
 =?utf-8?B?TStxSGp6b1dZZGlzQ3dXMFUwK05kNm9ITjExZlk2ZjNXZUxLWDlGQzN5dnFh?=
 =?utf-8?B?ekJJUFRIc3pJUDBsWUI5cjNHSFpEbTNvUDJZV0t1ZVlXS2lJNHRmU0xXUXdY?=
 =?utf-8?B?UE5FTGNMbllDeG1oT2xkZkU1Sm45S2ErQnhVRVJtR1dQeWN5TUlmaGtkd1RS?=
 =?utf-8?B?aEZ0Wm8zbVdlOEZuVDh4RjBCb3U1UDhrZmdQZUM0Z2M4djdCMW4xeGI2MVlu?=
 =?utf-8?B?VHBNbWcxdXVqdndRUHhXUXU4dHlUSmZqSjJpRmJtTWFnNC92NEhCU0plNlEx?=
 =?utf-8?B?RHp5cm03MGFhWkVPZDdueENWRXNFQndnSDl4Vnp3QzFrWXBmb0JjK25nSi9O?=
 =?utf-8?B?bGUxSGd5ODB0SEFoenBYSjVEQlRxbS9sajdZRWZvWUkrUFhiOG5Zcy9LdXBZ?=
 =?utf-8?B?QlQrYVZZUEo3STF0NFV6WTlpQ2dtWG0wRUg1VnNRYTR3d293QjFodi9TWGl6?=
 =?utf-8?B?ekxPTFZwVk50L0NCVGxQVDAzQ3QrQTRXcGk3M3YyYVA1SjBZUU4ybngwR1E4?=
 =?utf-8?B?czBFTVp0SE14d0JnSXU5M3RxSDgrZmZEWmZLbzFlQmVuYlZYUjNOa3hKZVlI?=
 =?utf-8?B?MUo0SFk4bUdTY0R6N1RZRlRiYVBhQ1czUDU2M1dyYStBWGF3a3F3RDJ4WGFr?=
 =?utf-8?B?RFNIVlQxV2tSNTF6VCt5aU9FZmI2MkRDQ01Mb1l4TmQrNStOOE5QdGZpc2xo?=
 =?utf-8?B?T2Z6Ty9jL3lnd25EUG1rb1ZWMzdheHhRU29oMi9nK3dnNkd6eG1ldlc4SnBj?=
 =?utf-8?B?Tk51bXNxdEs3NVdjTmVXNXRHNkNjQVo4dWh6WU8relZvZGpTeEdRcS90TFVr?=
 =?utf-8?B?akkxLzVsT01reXpoWWxvYUc4enh0NkJhUnAwZ0hHNnJBT1ZvV0pUQUlhck1M?=
 =?utf-8?B?ZndCL3VQTjdlSzU5YjJTVDRsbzdyYXFJRFF2REs0OXk3dUcyS1lFREUzV3Nt?=
 =?utf-8?B?R2ZJQ2t4RW1YVitDcUthdnVEVmtXd05IMmdpWFRjU2dKZUt2bHV6SHlVSzJO?=
 =?utf-8?B?dGcxY05Yd2Jld2JFRXhUZU9oYURkdEhSTEJZTWNMVWhVNVZUQWZQV0FCd2E5?=
 =?utf-8?B?SnVLNk1tVHhSQVg3NmNlY2FmQWlzTlNCUnJnY1FoRURNYnhiNC9OSVNJOThB?=
 =?utf-8?B?UDFiYkRoQm9kK2lwT1Zya3M0OGRWL2M2M3UrMDRyRXhmbjdmY016UkdSMmcv?=
 =?utf-8?B?MDR4Q3FyUDRzalBPRGE1RWxXUDBTcUpUMWxSVzdReVV4Ykh6a1lrdWJxZWpC?=
 =?utf-8?B?VFZ0UUxmV1o4TUpaNW1PQzRKUjRRemdrMDcwbFZ4WEdYQnNUZUMrQ3BFK0I1?=
 =?utf-8?B?MTZQZFJ2U2h1c09qY1Vpa1MzRGN2QmRjeDlqMUJpcHdiWU5qZzR5Zmp3VjdL?=
 =?utf-8?B?OTIyNTBzWnFRSjl5c2JUa2lEcTJVTzRHaHhpa0dMWkJHRnMxMUtQNGtSS2xo?=
 =?utf-8?B?cGZoWC9oNFlVYm94YlpCcXg5WS9oVlNUMlZvMlZkVmZiWm5leTFsUT09?=
X-Exchange-RoutingPolicyChecked: EBI0aG2LYxBfTuerlNfoSXT5MMqMhfK0NaHAlV5qWbFMoJM7Uz3ievTQrEjy0qkWvK1iGcVJ/UMOsr06xYuufC/g32HBBm7EeHlJ8+tcKWOCh6SM/+gdVKR4WgppVzzPeV68lZdxYkctmULSMmVFq52z0O9ee4oZQwqB76edtjlIpok7TwkGAi7+R86q5R/7daXNE2pVuG+CYBoulL/JjjMRCGKN9/tDjCTHgJWQt8ZWszuP43/Ss69hFJvGrwMKUhG9Dod+F1Nc+cr4auwguTwhQtGOIyq0KWOYVC+wrbyyV8FG+Re3WeECScVhaOJahe2QLUCzDDuLhz9VUTW88w==
X-MS-Exchange-CrossTenant-Network-Message-Id: fc5f3cc4-50ca-44cb-c4fc-08df5529d3ac
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:50:24.6184 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: j+sFCdcSfZEGfX8HUTqhXHk4flx+Iuh699KfPO8iCsalfyu1zQFaq2PO17H4f71w7YIGDUBDwcUA31Oz2bKbrA==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB6998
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
X-Spam-Status: No, score=-17.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 04-12-2026 03:28, Ruhl, Michael J wrote:
>
>> -----Original Message-----
>> From: Vivi, Rodrigo <rodrigo.vivi@intel.com>
>> Sent: Thursday, December 3, 2026 3:10 PM
>> To: intel-xe@lists.freedesktop.org
>> Cc: Gupta, Anshuman <anshuman.gupta@intel.com>; Poosa, Karthik
>> <karthik.poosa@intel.com>; Ruhl, Michael J <michael.j.ruhl@intel.com>; Vivi,
>> Rodrigo <rodrigo.vivi@intel.com>
>> Subject: [PATCH 04/15] drm/xe/pcode: Use xe_pmt_read() for the pcode
>> version
>>
>> Read the pcode version from the PUNIT telemetry with xe_pmt_read(),
>> instead of getting the GUID first with xe_vsec_get_guid() and then
>> calling xe_pmt_telem_read().
>>
>> No functional change.
> Reviewed-by: Michael J. Ruhl <michael.j.ruhl@intel.com>
>
>
>> Cc: Michael J. Ruhl <michael.j.ruhl@intel.com>
>> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
>> ---
>> drivers/gpu/drm/xe/xe_pcode.c | 11 ++---------
>> 1 file changed, 2 insertions(+), 9 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_pcode.c b/drivers/gpu/drm/xe/xe_pcode.c
>> index f465decbf946..7d4901780d7f 100644
>> --- a/drivers/gpu/drm/xe/xe_pcode.c
>> +++ b/drivers/gpu/drm/xe/xe_pcode.c
>> @@ -414,18 +414,11 @@ ALLOW_ERROR_INJECTION(xe_pcode_probe_early,
>> ERRNO); /* See xe_pci_probe */
>> int xe_get_pcode_version(struct xe_device *xe, struct xe_pcode_version
>> *version)
>> {
>> 	int ret = 0;
>> -	u32 guid;
>>
>> 	guard(xe_pm_runtime)(xe);
>>
>> -	ret = xe_vsec_get_guid(xe, &guid);
>> -	if (ret) {
>> -		xe_warn(xe, "PMT device is not available: %d\n", ret);
>> -		return ret;
>> -	}
>> -
>> -	ret = xe_pmt_telem_read(xe->drm.dev, guid,
>> -				(u64 *)version, PUNIT_VERSION_OFFSET,
>> sizeof(*version));
>> +	ret = xe_pmt_read(xe, XE_PMT_PUNIT, 0, PUNIT_VERSION_OFFSET,
>> +			  (u64 *)version, sizeof(*version));
>> 	if (ret != sizeof(*version)) {
>> 		xe_warn(xe, "pcode version read from PMT failed, ret %pe\n",
>> ERR_PTR(ret));
>> 		return ret;
>> --
>> 2.56.0
>
> Reviewed-by: Karthik Poosa <karthik.poosa@intel.com>
>
