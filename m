Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4330606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:42:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fdMX8VAg
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 85F9C10E7BD;
	Tue,  1 Dec 2026 16:42:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id CB34B10E942
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:42:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796143332; x=1827679332;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=sGS72jC5JEdl3TjfrvwDK222ABvTXcigw+fLwUaUxwc=;
 b=fdMX8VAg8lx55DrvxIlKNPOCpvJS5/oI3r4O4+3sr+BZ+18brBRGrmef
 EABjqgJkmhTAdBVIrnFPGQ3Dnru2Y6jNWjbaD6PWf7uIU18cCDMC/H+Yt
 +3/2P2jcqG9z3DxnMON4hVoz7dpI58TYOXsKqeFAF/i+l4wPvBmr9lASe
 mw4iiVqfJicnogctUFUZ4m5/ILGj3GB5sbCkxL1KoHWtMetz73m0lFjJp
 CedxtUFnoToZsn1zHaSzJyfN61x4uOi8x/P1aASW3SKFvkSmgDzN8z4nL
 H9ROjrvlER36TIOuxldQMU6YXaE8YsjuHyaY2f3K2LkIBjY4OCnxHsf2o g==;
X-CSE-ConnectionGUID: GHBIgdFvQHeRE/rhY3U2cw==
X-CSE-MsgGUID: cYEETM6eRRqSrhmPw0lBCQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4919938"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4919938"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:42:11 -0800
X-CSE-ConnectionGUID: dngAKbakRbKw09VTfUVbTQ==
X-CSE-MsgGUID: jWadig5HR+2DooBoLLRp/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13132929"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:42:11 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:42:10 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:42:10 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.38) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:42:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=MKLQJzzV4RtGUZXAy+2B72RNqLABgkNCGuNab++UeFmg/Zd+W3fjvdvgKXnVlcVeQEC3lzTi1KHIUyJaP/WeWVjy7Uu0sT3hEyh05MYtifCBOFnqqEAt3ovp7NCw3ZVYY4blvYveyHOUKuke+L1PjCWcjxAmQcXAWewEyFiBl4aTpYnVMkAP6jcZZOSP2M3bdK7ZONT3Fqp5xOT8a1js8CadqvJnndncUX/nn9Ir/x5ALcVXiJ8lDtATvhzuzayz2qgNEe9RDlJjooEfjvOIns80G+r9V1PgMrZExGBDSMo27+axow85cPbAGy4LVvIqhLZtChZNjKwA4cimOizpaQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=sGS72jC5JEdl3TjfrvwDK222ABvTXcigw+fLwUaUxwc=;
 b=fyafYlCtLsmtgr9yNxJJTb+wlcCVlBObl8dWDNCQlKUmFhmKB8i155SPdRKuFavHpgwdvHhYTxEPL4+x+CMk+O/JTHZKZzm7O3IW9QR76Oo4Uwj//bQL8HoYJXV+FrYN4SjI4xP8/X+KkX9Lqrgmgz7E6IAgGRmxbejBaFDBEq91N43uAKOf8GPUI8wYe91rqEefFbY+26r2CIb14xuWtHaP1qR4gP/vLEuYysww0kBHKUuPVT1sB7T2sNT33QnxXSSurXKnPX49ioaZWh1Ar9ak1xRBUvpRYbbV8Dxd6GM8Qpw2n76zGnq5xh4L8cVvsE07n7Wt8pach8Pau6TF+g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23) by CH3PR11MB7762.namprd11.prod.outlook.com
 (2603:10b6:610:151::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:41:16 +0000
Received: from FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65]) by FT1PR11MB960200.namprd11.prod.outlook.com
 ([fe80::cfb1:f811:62bb:fa65%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:41:13 +0000
Message-ID: <4c61f46b-ccce-4ec0-b115-0c845c724b88@intel.com>
Date: Tue, 1 Dec 2026 22:11:04 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 08/10] drm/xe/hwmon: Refresh fan data after late binding
To: "Nilawar, Badal" <badal.nilawar@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <riana.tauro@intel.com>, <sk.anirban@intel.com>,
 <mallesh.koujalagi@intel.com>, <soham.purkait@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-9-karthik.poosa@intel.com>
 <2d1b877f-601f-44c6-856b-51abfde22ed9@intel.com>
Content-Language: en-US
From: "Poosa, Karthik" <karthik.poosa@intel.com>
In-Reply-To: <2d1b877f-601f-44c6-856b-51abfde22ed9@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0225.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b4::14) To FT1PR11MB960200.namprd11.prod.outlook.com
 (2603:10b6:170:25::23)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: FT1PR11MB960200:EE_|CH3PR11MB7762:EE_
X-MS-Office365-Filtering-Correlation-Id: c88963c3-eaf8-4ab0-677e-08df4fc9e931
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|376014|366016|23010399003|4143699003|18002099003|22082099003|56012099006|10067099003|11063799006|261022075727099003|261028144727099003|261022113327099003|261022105027099003|261026121527099003|261026140227099003|261021121427099003|261102123227099003|261021123027099003|261009223027099003;
X-Microsoft-Antispam-Message-Info: 8QW6aY3iVfnAnAPUJmdmRMQLYSO09DozlopZKLeBIF0yOuZk9eWHFyrmqVShf1wHG8KSX5TzIMDPg6VUfbodR86E9+NusmdMEOkBIGZ2drWrRUNMt5Um7oTjOHQtXTYlU3JAANeFONn//ny0ustsW3g2BjTCTiXJtdUytyiiu2T41wgV3RE6EuGxveivQpRI6UWVZqVPw92vvwRYAOs9VKj3TgYrJhBoI2wPRsRwuAF8D827TuqlhkZHPZ61phxKPBa5R8j0hlPHE+dBCAg2jDtouyusVtuDFPQY7JSBX06HeEXhQXcX9w7lU90yCwob+F4o9LT9xjyC/NFQJZu0IgP8ACjRAZmh9mHH6bB9j8sg52jSzND/2qg2pM+hKviHQtQj8QpkPZvAOWvBEtAvg1y2R2+uvK2Tyenpm5oaS74Wst1NpBYsIfLgDR32coUIKNR4wYnL/mxA9sChjmK6A9smDtujhV8XcnL1qMuXPbx1xFeioPZS+QCKt7SRp8olqS3C0ar/hvyZ/tIHWiZ8EjAJoidFHlTeffKrT3nFAatRw1U+0GX7Hd3pw8/WTyb1Wc1gylMzOmBClXPzwipCwjSCQd947fp1aIHXwgFCXSgHLx8QrmSfpZvLxhH368fOM3nrOudnl7aCx0OkVqTtJbFhn2cipomH58P7kpXGuMo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:FT1PR11MB960200.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(376014)(366016)(23010399003)(4143699003)(18002099003)(22082099003)(56012099006)(10067099003)(11063799006)(261022075727099003)(261028144727099003)(261022113327099003)(261022105027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261102123227099003)(261021123027099003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?TVNjeE5IUnBzbXpDc0phcERUcWdXTysrYWZjNlRpTCtVcDZoNWtqOXIraGxy?=
 =?utf-8?B?d3NVRzVZSjJoK0R5MnA0a050SU1Vc2pJN0NmMSthc3YxcDhKQzF4QXJ6eTdB?=
 =?utf-8?B?TDc4RUd3UXVnRjZScko4WEg4cFRMNXZwZHVPQTBKNFhMeFdUdllibXBsaEgw?=
 =?utf-8?B?bzRhWkNTUk1CQTQ3elpBdWE5aVJUc2p2TlZhb0lpMDFXRHFZN05NZG1pcGRy?=
 =?utf-8?B?dUtUUmFyLytnY0hNT0JVc0tBTzgybThxQjlqUVY1RTlWZjlKSzhQMGMvQzh2?=
 =?utf-8?B?bkJGV3JGTHAwam9oNklGWWd6TFhyakZnNnNpV3d6aE9VelJOVUovNzc3ZlBK?=
 =?utf-8?B?NmRCM0NQdnpSSjdOSlZUaEpMcGhZbjhWOHpNNUdhZzI0R0V5Vk1BZEhFblVx?=
 =?utf-8?B?L216b21KOTFhZStTS0tmemhEUEtPekZEVkVtcXRNRXdnc0xmUFA0RndXeHVx?=
 =?utf-8?B?alpDNFNLTUR3OGVsbzc2d3RMSGkwVThheStLNUZrV0FCYWNwTnI0YTh1UWk5?=
 =?utf-8?B?QWx2ZW5RS1dDcVRjY09UdUQ0bjJ4aFcvQXg4VHVNeTRFcDZjYUV3aEM2RkZH?=
 =?utf-8?B?Nmo5RTdRU3BDeTFHV25VTUNOdTQ2TjQxUlpJVlNjejNTZ0Z3bmNSUXRHdmZT?=
 =?utf-8?B?NnFBVjVqTTkxeE9wMEJOU21qendtWE0wNEVnaTRCUWVUWmdUY0FMa2Q4b2JO?=
 =?utf-8?B?UXRkanNZeksydnJGbm90V1Yva1NHdWt1RFY0ZDdqNC9yZXZDNXVpdG41TGlp?=
 =?utf-8?B?Zlk5ZnYvcW5mWFd6VFEzREhTdzVsREhEUXVjRDNSL083Qm02MjJIdzVjdGlH?=
 =?utf-8?B?bmx2bGRidjhvVEtwZWNIaDNQb2dmTHJFS1gwWDFyVTNqSE1UaGNvNGNPak1B?=
 =?utf-8?B?d2RtMlUyckUzeUdSMlYvdjZXWW1URHpxL2pveEh4WDByOXB4T2xCMXRWNFNn?=
 =?utf-8?B?MHFEUEpCeXdyeHlPSGIxdzJveFZUMGkvWnlSUW9RcXVqZTFmNzFmbEdrbFl6?=
 =?utf-8?B?RUc5bUNEN2w1cVlnd1R5aXNJV1YrR1Npd3pqVEpqekRkNk56TGRIVU8vY2du?=
 =?utf-8?B?NjJ3c2EzVC9UNnEyQ1lGLzUzbWFiRitGTEp5UEtoZ2VwRFgvMFprKzVXTUlB?=
 =?utf-8?B?Z205WHFlSVBQcEVYWG00clhKN2xidDJCcUV1SG9TZURxbkU5SW9rNkdRTDh3?=
 =?utf-8?B?enBNN2o4UVVZMm96Q09CalVxakpTak1ONnM0R2R5T2h3ck1mcGpBQXRjLzZa?=
 =?utf-8?B?UkkwRG4wR3paa0VUVVI5TnN4TkxJTWQxQU5RU1kwdzJ2Skl3dXExcTlRdEIr?=
 =?utf-8?B?STg0TnErdUF5MDFVODNyVnFQMEZVOFJ2WUJlTklKdjJndkhPbnZ5ejRHZW5Z?=
 =?utf-8?B?WjZFcTRnY3N2STJhUGdENHloZWxDYzZLWmFaL2hTc0U1bjgrQXkvbzN2RXAw?=
 =?utf-8?B?TmxiVmFqREgxVXgwb0t6S0Mvc0tnSVpFOXhZa3N2c2dvMTRlTDJ1TnpCT1RE?=
 =?utf-8?B?eE1qaGJzaGpHcEFtVkhOY0J4U0k1WmpORFJBcTNLZnNPMU1IcHhrWkhHcW5v?=
 =?utf-8?B?MTgzV0ZLZVRCYlUrbGNDM3Y5dEFaVTl3SGJ5clhhY0Y3TDNCcUt2THhBS2dS?=
 =?utf-8?B?OGduWWIzTGdiY1RqTWlseWRmZmRpbHJIQkxFQ2V4R09BT0dZbHFLeVpNQ0Mv?=
 =?utf-8?B?NWxEdmMwOUpPSGZ2SytRTmlIVmw4UjlXQ1BHZlVMcWRIWmJDcUNOZk1tQStW?=
 =?utf-8?B?MGpOQ3ptVFhQL3FjNFM0cnNhc0pNcjV6UjVzcFF1VEpYQUl3NE1IZEh3YURZ?=
 =?utf-8?B?VGdmNVZnUjZMUjJhVlQ2Q3UxZ2VxM0pxbjRwcFhIM2tReDArN2lSZEtYTFkx?=
 =?utf-8?B?VVhjRStRakpGM0hMaWd3RTJYZk1LOGxmRWV3YjdKQzZWTGo2aTNQTlkvSWRi?=
 =?utf-8?B?NjlwbGNVOEhZUGxMNC9HUXlJWGpCc2RXNy9QSC9MTHJOOVAzN1ZIMmR2YUkw?=
 =?utf-8?B?ZE1xOEpvbWxmTHBRVWRNMTlMQm1UZFgwMk5qU0ZEMCtUeHRyLzN2Q0R4N2dl?=
 =?utf-8?B?QnpRdk0vWUZYV1ZQeFpCdTRvKytVbGpZK0ppWGdJelFUU28wWmNNRHdNY3RB?=
 =?utf-8?B?MGpRUjk5OW5LeFBXTXNVeGRvdU9wd0RZMFUxR3Nvd2pqYU83ejEzT3pxZlRv?=
 =?utf-8?B?ZzU0allYdi9IL1ZQUXZpZ1hFUks5cHVPRTZQME9CUm1kejdObUtEbW5oTnZU?=
 =?utf-8?B?Yng0dmF3cFlGdFF4UlV3aXR5N2RiZXJKalJFMUZKRUdzZDVVNnNNT0xncGo5?=
 =?utf-8?B?WG1uejV3Ynp5RHJZbGwrdGxCREVHN1JNd1pPUXZuRVNLMFNxbEtJdz09?=
X-Exchange-RoutingPolicyChecked: obZUfN+7cm8v+BykjjnTzMfDPJirLBEcNX0/VgUqA8IUx7SqzxW1+DutaEHSuzdqQDPqIRSA8VoRBwx8hFDo6q4Ws8hAHLBOxwAThUma61+gdvAyBZglJh5XwXchBjbcbF/qU3bEOIykLaJljJ+5xBumZIl9pRZMXRVIhwe9CCIN75AtCgaXm52jNiWTVfYtF4gfjcZR+cEVtFet4mIA29fVuqz9wnTM2EU3Bazdy5rSV3ut3dmLW6QQGBDlAl0dUG72tdAZhCo6YoRtG6223td1sUkyT4uIxNUps59FB3ASsqB5zn4t8XmelPCMz3B/YcZl8c521UT8DAPZxfBEOg==
X-MS-Exchange-CrossTenant-Network-Message-Id: c88963c3-eaf8-4ab0-677e-08df4fc9e931
X-MS-Exchange-CrossTenant-AuthSource: FT1PR11MB960200.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:41:13.2765 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: vAh8pBWFfmArJ66nBM0AD+Bl5NjNAWZe6/aK7LPUTIzXtNDLHn7GVmXbEJh0uzB7qGbTTh9aXBE3fcxboeZX8Q==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB7762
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


On 01-12-2026 11:02, Nilawar, Badal wrote:
>
> On 01-12-2026 00:20, Karthik Poosa wrote:
>> Refresh cached stock fan tables and maximum RPM for registered fans 
>> after
>> fan-control firmware loads. The stock table can change with the late
>> bound firmware; keep the previous one if a complete table cannot be
>> read, and likewise keep the previous maximum RPM if its read fails.
>> Re-program the user table of fans in manual or full-speed mode.
>>
>> Serialize the refresh with hwmon registration and teardown. Flush
>> late binding work before releasing hwmon state, and protect fanN_max 
>> reads
>> against concurrent max_rps updates.
>>
>> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
>> ---
>>
>> v2:
>>   - Compare lbfw->id with XE_LB_FW_FAN_CONTROL. (Soham)
>>   - Use xe already in scope. (Soham)
>>   - Spell out "late binding" in warnings. (Soham)
>>   - Start fans enabled after late binding in automatic mode.
>>
>> v3:
>>   - Serialize the refresh with hwmon registration and teardown. Flush
>>     late binding work before releasing hwmon state, and protect
>>     fanN_max reads against concurrent max_rps updates.
>>
>> v4:
>>   - Keep the previous stock table if the refresh does not read a
>>     complete one.
>>   - Re-program user tables of fans in manual or full-speed mode after
>>     late binding.
>>   - Unregister the hwmon device outside registration_lock, so sysfs
>>     callbacks resuming the device cannot deadlock with late binding 
>> work.
>>   - Keep the previous max RPM if the refresh read fails.
>>
>> v5:
>>   - Fix xe_hwmon_fan_late_binding_update() kernel-doc; it does not read
>>     the number of fans. (sashiko)
>>   - Drop a v2 note that does not belong to this patch. (sashiko)
>>   - Use "late binding" consistently and rename
>>     xe_hwmon_fan_update_post_lb() to xe_hwmon_fan_late_binding_update().
>>     (Soham)
>>   - Use guards for hwmon_lock. (Soham)
>>
>>   drivers/gpu/drm/xe/xe_hwmon.c        | 99 +++++++++++++++++++++++++---
>>   drivers/gpu/drm/xe/xe_hwmon.h        |  2 +
>>   drivers/gpu/drm/xe/xe_late_bind_fw.c |  3 +
>>   3 files changed, 96 insertions(+), 8 deletions(-)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c 
>> b/drivers/gpu/drm/xe/xe_hwmon.c
>> index ea342f12a756..4ee51cfc9283 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.c
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
>> @@ -16,6 +16,7 @@
>>   #include "regs/xe_pcode_regs.h"
>>   #include "xe_device.h"
>>   #include "xe_hwmon.h"
>> +#include "xe_late_bind_fw.h"
>>   #include "xe_log.h"
>>   #include "xe_mmio.h"
>>   #include "xe_pcode.h"
>> @@ -257,6 +258,8 @@ struct xe_hwmon {
>>       struct device *hwmon_dev;
>>       /** @xe: Xe device */
>>       struct xe_device *xe;
>> +    /** @registration_lock: serialize registration with late binding 
>> updates */
>> +    struct mutex registration_lock;
>>       /** @hwmon_lock: lock for rw attributes*/
>>       struct mutex hwmon_lock;
>>       /** @scl_shift_power: pkg power unit */
>> @@ -291,6 +294,13 @@ struct xe_hwmon {
>>       const struct attribute_group *groups[3];
>>   };
>>   +static void xe_hwmon_flush_late_bind(void *arg)
>> +{
>> +    struct xe_device *xe = arg;
>> +
>> +    xe_late_bind_pm_suspend(&xe->late_bind);
>> +}
>> +
>>   static inline int prepare_power_limit_param2(const struct xe_hwmon 
>> *hwmon, int channel)
>>   {
>>       if (hwmon->read_power_limit_from_pcode[channel]) {
>> @@ -1735,16 +1745,17 @@ static int 
>> xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
>>           struct fan_control_point stock_fcp[MAX_FAN_CONTROL_POINTS];
>>           struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>>           u32 stock_fcp_count = 0;
>> +        u32 max_rps = 0;
>>             if (!IS_FAN_ENABLED(hwmon, fan))
>>               continue;
>>             ret = xe_hwmon_pcode_read_fan_control(hwmon, 
>> FSC_READ_MAX_FAN_RPS, fan,
>> -                              &fi->max_rps);
>> +                              &max_rps);
>>           if (ret) {
>> -            fi->max_rps = 0;
>>               xe_warn(hwmon->xe, "failed to read fan %d max RPS, 
>> ret=%d\n", fan, ret);
>>           } else {
>> +            fi->max_rps = max_rps;
>>               xe_dbg(hwmon->xe, "fan %d max RPS %u\n", fan, 
>> fi->max_rps);
>>           }
>>   @@ -2409,7 +2420,9 @@ xe_hwmon_fan_read(struct xe_hwmon *hwmon, u32 
>> attr, int channel, long *val)
>>       case hwmon_fan_input:
>>           return xe_hwmon_fan_input_read(hwmon, channel, val);
>>       case hwmon_fan_max:
>> -        *val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
>> +        scoped_guard(mutex, &hwmon->hwmon_lock) {
>> +            *val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
>> +        }
>>           return 0;
>>       default:
>>           return -EOPNOTSUPP;
>> @@ -2874,9 +2887,21 @@ int xe_hwmon_register(struct xe_device *xe)
>>       if (ret)
>>           return ret;
>>   +    ret = devm_mutex_init(dev, &hwmon->registration_lock);
>> +    if (ret)
>> +        return ret;
>> +
>> +    /* Flush late binding work before devm releases the hwmon state 
>> it may use. */
>> +    ret = devm_add_action_or_reset(dev, xe_hwmon_flush_late_bind, xe);
> Why is this needed here? I would prefer hwmon not to manage the 
> lifetime or synchronization of late-binding work.

This was needed only because hwmon state was devm-managed.

With devm reverse cleanup, the late-bind worker could still use hwmon 
after that state was released.

Instead of this, we can use drmm-managed state, so it remains valid 
until final DRM release.

>> +    if (ret)
>> +        return ret;
>> +
>> +    guard(mutex)(&hwmon->registration_lock);
>> +
>>       /* There's only one instance of hwmon per device */
>>       hwmon->xe = xe;
>> -    xe->hwmon = hwmon;
>> +    /* Pair with the acquire load in 
>> xe_hwmon_fan_late_binding_update(). */
>> +    smp_store_release(&xe->hwmon, hwmon);
>>         ret = xe_hwmon_get_preregistration_info(hwmon);
>>       if (ret)
>> @@ -2903,7 +2928,7 @@ int xe_hwmon_register(struct xe_device *xe)
>>       return 0;
>>     err_null_hwmon:
>> -    xe->hwmon = NULL;
>> +    WRITE_ONCE(xe->hwmon, NULL);
>>       return ret;
>>   }
>>   @@ -2916,11 +2941,25 @@ int xe_hwmon_register(struct xe_device *xe)
>>    */
>>   void xe_hwmon_unregister(struct xe_device *xe)
>>   {
>> -    if (!xe->hwmon)
>> +    struct xe_hwmon *hwmon;
>> +
>> +    /* Stop updates before unregistering hwmon or unplugging the 
>> device. */
>> +    xe_late_bind_pm_suspend(&xe->late_bind);
>> +
>> +    hwmon = READ_ONCE(xe->hwmon);
>> +    if (!hwmon)
>>           return;
>>   -    hwmon_device_unregister(xe->hwmon->hwmon_dev);
>> -    xe->hwmon = NULL;
>> +    mutex_lock(&hwmon->registration_lock);
>> +    if (READ_ONCE(xe->hwmon) != hwmon) {
>> +        mutex_unlock(&hwmon->registration_lock);
>> +        return;
>> +    }
>> +    WRITE_ONCE(xe->hwmon, NULL);
>> +    mutex_unlock(&hwmon->registration_lock);
>> +
>> +    /* Sysfs callbacks may resume and wait on late binding work that 
>> takes registration_lock. */
>> +    hwmon_device_unregister(hwmon->hwmon_dev);
>>   }
>>     /**
>> @@ -3021,4 +3060,48 @@ void xe_hwmon_resume(struct xe_device *xe, 
>> bool runtime)
>>       mutex_unlock(&hwmon->hwmon_lock);
>>   }
>>   +/**
>> + * xe_hwmon_fan_late_binding_update - Update fan info after late 
>> binding
>> + * @xe: xe device instance
>> + *
>> + * Re-read the maximum fan speed and stock fan tables after late 
>> binding, and
>> + * re-program the user table of fans in manual or full-speed mode.
>> + */
>> +void xe_hwmon_fan_late_binding_update(struct xe_device *xe)
>> +{
>> +    /* Pair with the release store in xe_hwmon_register(). */
>> +    struct xe_hwmon *hwmon = smp_load_acquire(&xe->hwmon);
>> +    int fan;
>> +
>> +    if (!hwmon || !xe->info.has_fan_control)
>> +        return;
>> +
>> +    guard(mutex)(&hwmon->registration_lock);
>> +    if (READ_ONCE(xe->hwmon) != hwmon)
>> +        return;
>> +
>> +    guard(mutex)(&hwmon->hwmon_lock);
>> +
>> +    if (xe_hwmon_read_fan_control_info(hwmon))
>> +        xe_warn(hwmon->xe, "failed to read stock fan tables after 
>> late binding\n");
>> +
>> +    for (fan = 0; fan < FAN_MAX; fan++) {
>> +        struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>> +        int ret;
>> +
>> +        if (!IS_FAN_ENABLED(hwmon, fan) ||
>> +            (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
>> +             fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED))
>> +            continue;
>> +
>> +        ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
>> +                               fi->pwm_enable_mode == 
>> XE_FAN_PWM_FULL_SPEED,
>> +                               USER_FAN_TABLE);
>> +        if (ret)
>> +            xe_warn(hwmon->xe,
>> +                "failed to restore fan %d user table after late 
>> binding, ret=%d\n",
>> +                fan, ret);
>> +    }
>> +}
>> +
>>   MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
>> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h 
>> b/drivers/gpu/drm/xe/xe_hwmon.h
>> index 50874b6b6527..ceb3cbe93a5d 100644
>> --- a/drivers/gpu/drm/xe/xe_hwmon.h
>> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
>> @@ -15,11 +15,13 @@ int xe_hwmon_register(struct xe_device *xe);
>>   void xe_hwmon_unregister(struct xe_device *xe);
>>   void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
>>   void xe_hwmon_resume(struct xe_device *xe, bool runtime);
>> +void xe_hwmon_fan_late_binding_update(struct xe_device *xe);
>>   #else
>>   static inline int xe_hwmon_register(struct xe_device *xe) { return 
>> 0; };
>>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
>>   static inline void xe_hwmon_suspend(struct xe_device *xe, bool 
>> runtime) {}
>>   static inline void xe_hwmon_resume(struct xe_device *xe, bool 
>> runtime) {}
>> +static inline void xe_hwmon_fan_late_binding_update(struct xe_device 
>> *xe) {}
>>   #endif
>>     #endif /* _XE_HWMON_H_ */
>> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c 
>> b/drivers/gpu/drm/xe/xe_late_bind_fw.c
>> index ad39383a7e41..b76c18f91849 100644
>> --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
>> +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
>> @@ -14,6 +14,7 @@
>>     #include "xe_configfs.h"
>>   #include "xe_device.h"
>> +#include "xe_hwmon.h"
>>   #include "xe_late_bind_fw.h"
>>   #include "xe_pcode.h"
>>   #include "xe_pcode_api.h"
>> @@ -298,6 +299,8 @@ static void xe_late_bind_work(struct work_struct 
>> *work)
>>       if (!ret) {
>>           drm_dbg(&xe->drm, "Load %s firmware successful\n",
>>               fw_id_to_name[lbfw->id]);
>> +        if (lbfw->id == XE_LB_FW_FAN_CONTROL)
>> +            xe_hwmon_fan_late_binding_update(xe);
>
> Instead of directly calling hwmon here, how about hwmon sync (in 
> another worker) with LB and then update the table.
>
> Thanks,
> Badal
I don't think another worker is needed here, any issues with this 
implementation.
>
>>           goto out;
>>       }
