Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2C5A3606A31D
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:05:07 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gabVNQaf
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D8C9510E3A7;
	Fri, 11 Dec 2026 12:05:01 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6A0C810E3A7
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 12:04:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796990695; x=1828526695;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=tLbghHqwN8LxSifknggroq5Sl2wwqly2TP0Su2QiIO8=;
 b=gabVNQafiturAO+cZkGiM9o09hihvOnq0vczEhqZimiVSEoVm5KEKWEf
 lLoerqWoGXwYLHdTBVMzzB/pwZyA0kJlxq+ziHpgJo39S1n7rZQewEu8u
 4LGCckdkHmxicGhcmpkzoHbxnpQGDsgQ1qQgIwB8EMtIAnEVtFQB5q14s
 kTZ5Y+aJCDXWB+FDVOfjfDrfbT/CUwdPA1cuS9FItmSB5TJYpPuH53V6Y
 F/DXSmhHo/5MN4YXYIcCOEgA/L53iN8hdCsWf9qPnYyWlVQNIzg5DBdaU
 FCB3ZPZ6v3C3SZWSs7fHRENBKEHL9DbMSYE4ahkrCaOGnlIyderE+emG1 w==;
X-CSE-ConnectionGUID: uhOdMotSScW8iSjdntK0uw==
X-CSE-MsgGUID: 7Uw3lv3uT6OMmrZMJgN3MA==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5915764"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5915764"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:04:54 -0800
X-CSE-ConnectionGUID: 3+Qr9DwtTny6EkSaFXJ/WA==
X-CSE-MsgGUID: MwjDlccfQ6G94/H71Dey+Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15752158"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:04:54 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:04:54 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:04:54 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.6) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:04:53 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=J/snEzUYcu3Q2jj9YdUPetRPZ3GC7NPIuwFcfadzIFCxQgOf0GEhbiggAxK6ePwJW9GUv4RAsJ3wStX0eEr0DY0nJE1v/lQrp8Jh6A9PJyxomGnrs3i87L7QuWQMkEUwe5OcvZvmKgUW+oEd0fEBb4LKvZgFddlw8BhQUuJxmrT6et6SccAjKXyX/sUZMoUclNXo0e1+toUboHcpHjKR5ZFRaDLGHAR3GCLMuhsoNrxBHl8wZbXjgAm8oQlWl3VhnTFSUjUeiEvoUMRTAgFFQP//Hf1OWogemMimEoVCmNYd1kpjWybCJa0j2z3N3bKjP+PS0tcaGZ4HJvKi6zu12A==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=tLbghHqwN8LxSifknggroq5Sl2wwqly2TP0Su2QiIO8=;
 b=DSxMveQgdO9hLVxUL6i+bUvFzrod4H8veortk2dy5DTtGquaI/xFY0edPjeVnZiCfCaL3pzi18HCwIfYSrY/qbnhkDLaYDNzB0z3HQNcA1JoqX4MqnIJUqNLJ3kTZv94nts6bJhDkkrIOMy/Q10Yt4PJI0itzEnWeHk+fl2XXyCCODlodQMfs9BewB5hBAi4MqjXbj+YqR9atKhQJpX+oCLHpHPPtWznStLq1FsXt62bpxs6t+5C3FxPxPYhpAvjkDgEn7mGPi07lN4jrEqpm5oeUlG2O8dM8CF5N8TPYntF9EVyEW+wD/0nh/M51RTv4ta8194MyFxnhn+piii5ug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by MW3PR11MB4556.namprd11.prod.outlook.com (2603:10b6:303:5b::21)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:04:50 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:04:49 +0000
Date: Fri, 11 Dec 2026 13:04:46 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Rodrigo Vivi <rodrigo.vivi@intel.com>
CC: <intel-xe@lists.freedesktop.org>, Karthik Poosa <karthik.poosa@intel.com>, 
 Badal Nilawar <badal.nilawar@intel.com>
Subject: Re: [PATCH] drm/xe/hwmon: Remove registration_lock
Message-ID: <20261211120446.6nwj5xb4x66n6dkp@intel.com>
References: <20261211042053.2691151-2-rodrigo.vivi@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261211042053.2691151-2-rodrigo.vivi@intel.com>
X-ClientProxiedBy: LO4P123CA0650.GBRP123.PROD.OUTLOOK.COM
 (2603:10a6:600:296::20) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|MW3PR11MB4556:EE_
X-MS-Office365-Filtering-Correlation-Id: 8090478b-38f6-4355-fc26-08df577ef4df
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|261102123227099003|18002099003|10067099003|56012099006|261028144727099003|261026140227099003|261026121527099003|261022105027099003|261022113327099003|261021121427099003|261009223027099003|261009220027099003|261021123027099003|261009221727099003|261009223327099003|261009221227099003|11063799006;
X-Microsoft-Antispam-Message-Info: faBZWUOxx4o6eTWQXSYGZjKu5dJbRt0LL5FTJrBQC33l8tTq5BNlilTOWg7dr2q1f4gj1EzXqXMsQHLFwQRGt/mwGCInqWOiXpphu7ZAEdB1x0A5BoV/K/ccn5L7j7AMX4lR5+xm7YOdYIz87OPH41ERVhEmHMVsaRGWdlHArfN4jNwBfNwNLhAJWKz18iyXuLqCSzhVPHaWTCXqqMVvk6AnaD8Q3AU2vH6fVvGTSHZzlSUzdFSs3MNawR6zJBA9lgdJUIuo8Aclp7Ft0ocCpjXk3y5VngVnaBAw4GPKD40JSuzC5TsjvdzJw9QYqGTlsJtH5OY9wCkf62I+4aoQqSWGeZpEwQeNUOhgAwJI+k6mYwBNTPn6GVJ6T3u/nXHrW4y086yUNrZdMwRMKh4QwV5J+urkGuEigJ1/szTz7oL6CL4wbl7PKhl8NOoEPbTYzpc+DLAjj2xdLj3nqenJTdHiUViT8jTMNZDms9c6UqZtOyVQZw3nC1ob9eODNddgvfH0/1DNa3ZuNPTjDKlyUN+7rtRGrXE+SArwDKsI76t8p5sDdYuCE88BK7IB5R1irVoOD/67D3mvxDlVUP6LZ8j8n5aymI60UVOg1EVfs3Hri/FnVhuNb1RTDngZ6PnwANF+BAsuTFiYbKwbsN8Y8AlnoRtaE1dYbO0ukfOirSc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(261102123227099003)(18002099003)(10067099003)(56012099006)(261028144727099003)(261026140227099003)(261026121527099003)(261022105027099003)(261022113327099003)(261021121427099003)(261009223027099003)(261009220027099003)(261021123027099003)(261009221727099003)(261009223327099003)(261009221227099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MExlRytLdmlLQ1ZRNXkvNXN2bzgvUFZVNklQYVZDU3VFK0srKzNzNXZBMmg3?=
 =?utf-8?B?YlF1Z0J1bndMRDFxdWtsN3F5TWFRY2N3VUpZbU1GNFpFNEdBVjVvazdqNUhP?=
 =?utf-8?B?QmszSjlIZjBQQVlhc0Z3NE9HOENkY3Z0M0xVSi93NmZhK1l4bFZsMnpPUXpu?=
 =?utf-8?B?Y1prME50TTJtcFlWMVhYdXlVYnlKK3JiZDdlQUc0M1oyQWVXQ2JlWUh2OXB4?=
 =?utf-8?B?VEsxSDd2OS9xTXAyL3Z2SWUwQ2poVFo3cTNKYWxEOG10RWtTWjFSQ0RFd3dN?=
 =?utf-8?B?U29uWlFMZTUxWEt5VkpCMjhRM3RjQnVDWmExUkx5ZmZYTDFQSHpjYWFnZFlK?=
 =?utf-8?B?NVVoK2pjUFpSYjBLM1I2MkRWMTNWMXZselgrZDB5UmtoaytwM0c0MHozRklC?=
 =?utf-8?B?Z3VhMm1aUEhDZkV4ZzlXNzFNcXFNNTEyN2c2bHYwOFBXUDU0ZUMxVXpqcWQ5?=
 =?utf-8?B?aGo0K3BHYXJGTHRVWUFSMFF3SUdFMXBqQXJRYVNNOXhuV1pyS2N6dExRQ2V5?=
 =?utf-8?B?cE9hc1RRS2oraHpuVi9BNWN2QTJRV3VrdGdRMHJHVVVkNC81OGZ2ZUZsN2Ur?=
 =?utf-8?B?Znp0VjNOQnNEbXA0VHFERHBRRlJBTWFCeUxFbmxvNVp2UGpoNm5sS3RCZFVB?=
 =?utf-8?B?eldvc0hCOHJGVnQ2MXhMaW8wclZGM3pZRENIWUU5eUVGU3BRbG92ZlpubVpx?=
 =?utf-8?B?b0lsdytPN3pBK2NHSDBEazVUWWxrRWVKdjVmMWorQTVoaE8xV3Z5S3BWNWl6?=
 =?utf-8?B?QjZRcnJabHJFa0VVL2pRSHpFSEZ1KzJjMys5Nmh6U0FmNGZvOFlldzRpTVcz?=
 =?utf-8?B?RzYxM3BKakNPYkR2blBVZjJDcHBUZ1dsL255OVJZNE9MalZoMDAzOUZScW93?=
 =?utf-8?B?ai9uUENtL2drTzdvVHJsQ0xBbFFPRGFJVkZaS1Q3V05rOG5TUlVNM1h5ZC8x?=
 =?utf-8?B?N0kvT3lJN01lTnRVR0pGbXFxVlVUQWpibmx0ZVpUYXJETFBXTmwxSmg5b0NQ?=
 =?utf-8?B?L2ljR3lLZEROQjI2d1czc0YvaW9MbncxWWMwY1FVdWNDc0RaTi9FNkRCSS9h?=
 =?utf-8?B?SHJweVZsWEd0VmgvZE1jZUZRbnduRHBWaElsOHhxZDhqd3R4NjA1MW91ZWFM?=
 =?utf-8?B?cTVxeXEyUDJrTlpnU2hGSjdRcmF6b3k1aVh1QlVoeDVKdU93bmVXOHVzZzNj?=
 =?utf-8?B?cUcvRUFGNnk5bWhrcTZFUlVjTStwaFZKdzlha2tZK0RwLzFuZjdmdk1aeHZW?=
 =?utf-8?B?WDlDQWNVc1ZkTGtnZ3piOGx2ZzllZ2k2ZlN2RkxnMXp4c1FxNmhoVStKbnVX?=
 =?utf-8?B?Z24zM202NHdMd2Q2RW1TQ1ltdlAzYnVYNHN3K2tVaW8xSjFJYmh6UEwvZ1M4?=
 =?utf-8?B?b090THRtUDBaUGlXM1lXOWlVcFZJZ29uVERlVlZuU2lqaldyR1c0c2ZQRjFa?=
 =?utf-8?B?VWtWVTg2RUxrZ2FyUHpTQ0VHKzkzQ29vbkdPL2MwM2dPc2VoSURsOFBoUExK?=
 =?utf-8?B?QkU3TTFpajhSd1RuRUtvUTRvUHB6OTR5eS9SaVRZNHZpcE1Hc3FXMEM3cjlj?=
 =?utf-8?B?MEExQXJnMTdoZmhoUEd3OGNTcW5VV2VWdWdJYXdseVg3WFV4eElDRmdsbHJy?=
 =?utf-8?B?K29Yak1DNm1oeWJkcnpIZ3UxK1YvRUJ3c1hzRHg2cWdGN0VqWXJydEV2STIr?=
 =?utf-8?B?SHE2YzY1QlA5R0FHUCtYV0QrS2RmZW5qeGtrekZka2ZsYVM0Y1VvUkE1VGhE?=
 =?utf-8?B?bkZNYit0SXFCOGNzZFNEVFFvckVHNVBaWkVOUkRLOENWMmxITzJvaGtFQmtu?=
 =?utf-8?B?R1V1RFNKVDdURXRBSkhicnkvQ1VrVFpmMnZpTi9Mb1I1MitRTkFaMitueko4?=
 =?utf-8?B?T1B3aERDeThjbnp1NGVxSFR4RTRlVFRTTHNvRXpyTW1qSDhVcmZ0aVBreVRZ?=
 =?utf-8?B?ci9NK2ZQdi94MDVsdXpJUkZwTHY5dnRJbjFkSGxrd01oc3hjTlBYK3JURDNC?=
 =?utf-8?B?TUdoL2h6bnVTRkFSdGdza2twbUpYQkdRVm0yVENndmZmRWkxOU9ualUwZUVS?=
 =?utf-8?B?Y3laUDJTQnpVM0ZhSE5lS0ZxbjVVYXcvVG9wdkJ3ZVRqNEllbVo2Wmt2TGdK?=
 =?utf-8?B?amxTZWZKb1MyaUJubnNUdEVPSlFRTUM1TmxWODBLSStNSDFHRmNHaGhxY3Zy?=
 =?utf-8?B?U3Z4QThDMEVpMGRKSitWUmhPdTBPeW4vTzNjNmorUVVWVzlNRTcydXNWMnh3?=
 =?utf-8?B?L3NJQ2ExWUZWbHJhVzJVUTN0cUZlV2JHZm5xUEpHNExPcEpscVFIa2lYdHpp?=
 =?utf-8?B?Q2NiSmZSMEtnd2phTkMzd256RmVTeUlWMlZyay9LVVVqMXNjNENWSjhJRmhG?=
 =?utf-8?Q?noHzjzTB6CnlhvvY=3D?=
X-Exchange-RoutingPolicyChecked: BqveghMF45iB5hJfTaCSxgjV/CnA4EeYY9t5JEgEXlpxhccuKMt11y1ynhmtF6esgUkDx+A1JOVGIbVgbUMdJvjD8/4L0p8JxKcC6s/vsstgd9hBe60i5SNSEiuMyhzE6iUIBhmYspReLOL+vfrf5VTsiBn9gULVSzWKmaHSRLmus75sTSApvCdMXlCTIY2S9bIA26lZ7KNZ71Ld+lkZ5NiiSOdNorn97uA8bFKLHjpKRtI5XLqDDQ4T8U2l0bxa3xNM40gzcvogAh+FeTnUvzhdVzwJsjuNtGS3/F+4sCQ9HDSSdhl4EzYeiHT9e4wRNCJaCDrZIg7p7uGp1t7tAQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 8090478b-38f6-4355-fc26-08df577ef4df
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:04:49.8261 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TKj/v6LHE1efAkR8jCEve2rFgUiPMt+71X/7uk/LLYXWPK1BDEPtNba447+vg3u59HHelNsfq1ncYjI6vAOM09GvptI6XWPoHHq/o9yINCs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: MW3PR11MB4556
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Rodrigo Vivi <rodrigo.vivi@intel.com> wrote on czw [2026-gru-10 23:20:54 -0500]:
> registration_lock protects code, not data. It is held across the whole
> registration, which allocates memory and creates the sysfs files, and it
> is taken from runtime suspend, so lockdep reports it on BMG, in CI on
> xe_oa and xe_pm tests:
> 
>   kernfs_iattr_rwsem --> hwmon->registration_lock --> kernfs_rwsem
> 
> and on a B580 with xe_pm d3hot-basic-exec:
> 
>   hwmon->registration_lock --> fs_reclaim --> xe_rpm_nod3cold_map
> 
> The only data it guards is the state of the late binding work:
> fan_refresh_pending and fan_worker_poll_count, and whether the work can
> still run after the unregister. That state does not need a lock, the
> work owns it:
> 
> - The probe sets it before queuing the work.
> - xe_hwmon_suspend() cancels the work before setting it, and
>   xe_hwmon_resume() and xe_hwmon_suspend_abort() only run after
>   xe_hwmon_suspend().
> - xe_hwmon_unregister() disables the work with
>   disable_delayed_work_sync(), so a running update finishes, and it
>   cannot be queued again, without checking xe->hwmon.
> 
> The fan data is still protected by hwmon_lock.
> 
> Fixes: 558c61e8b049 ("drm/xe/hwmon: Refresh fan data after late binding")
> Cc: Karthik Poosa <karthik.poosa@intel.com>
> Cc: Badal Nilawar <badal.nilawar@intel.com>
> Signed-off-by: Rodrigo Vivi <rodrigo.vivi@intel.com>
> ---
>  drivers/gpu/drm/xe/xe_hwmon.c | 56 +++++++++--------------------------
>  1 file changed, 14 insertions(+), 42 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index 152699801e05..e9ba837bec84 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -364,8 +364,6 @@ struct xe_hwmon {
>  	struct device *hwmon_dev;
>  	/** @xe: Xe device */
>  	struct xe_device *xe;
> -	/** @registration_lock: serialize registration with late binding updates */
> -	struct mutex registration_lock;
>  	/** @hwmon_lock: lock for rw attributes*/
>  	struct mutex hwmon_lock;
>  	/** @scl_shift_power: pkg power unit */
> @@ -390,7 +388,12 @@ struct xe_hwmon {
>  	struct xe_hwmon_thermal_info temp;
>  	/** @tjmax_fan_control_state: saved TjMax fan-control state */
>  	enum xe_tjmax_fan_control_state tjmax_fan_control_state;
> -	/** @fan_post_lb_work: polls for fan firmware provisioning */
> +	/**
> +	 * @fan_post_lb_work: polls for fan firmware provisioning. It owns
> +	 * @fan_worker_poll_count and @fan_refresh_pending: the probe and the PM
> +	 * callbacks only touch them while the work is not queued nor running,
> +	 * and xe_hwmon_unregister() disables it.
> +	 */
>  	struct delayed_work fan_post_lb_work;
>  	/** @fan_worker_poll_count: polls since the fan firmware check was queued */
>  	u8 fan_worker_poll_count;
> @@ -3029,12 +3032,6 @@ int xe_hwmon_register(struct xe_device *xe)
>  	if (ret)
>  		return ret;
>  
> -	ret = drmm_mutex_init(&xe->drm, &hwmon->registration_lock);
> -	if (ret)
> -		return ret;
> -
> -	guard(mutex)(&hwmon->registration_lock);
> -
>  	/* There's only one instance of hwmon per device */
>  	hwmon->xe = xe;
>  	WRITE_ONCE(xe->hwmon, hwmon);
> @@ -3089,20 +3086,11 @@ void xe_hwmon_unregister(struct xe_device *xe)
>  	if (!hwmon)
>  		return;
>  
> -	/* An in-flight late binding update finishes before xe->hwmon is cleared. */
> -	mutex_lock(&hwmon->registration_lock);
> -	if (READ_ONCE(xe->hwmon) != hwmon) {
> -		mutex_unlock(&hwmon->registration_lock);
> -		return;
> -	}
>  	WRITE_ONCE(xe->hwmon, NULL);
> -	mutex_unlock(&hwmon->registration_lock);
> -	cancel_delayed_work_sync(&hwmon->fan_post_lb_work);
>  
> -	/*
> -	 * Sysfs callbacks may wait on hwmon_lock held by a late-bind update
> -	 * that needs registration_lock.
> -	 */
> +	/* Wait for a late binding update, and do not let it run again. */
> +	disable_delayed_work_sync(&hwmon->fan_post_lb_work);
> +
>  	hwmon_device_unregister(hwmon->hwmon_dev);
>  }
>  
> @@ -3123,9 +3111,7 @@ void xe_hwmon_suspend(struct xe_device *xe, bool runtime)
>  
>  	cancel_delayed_work_sync(&hwmon->fan_post_lb_work);
>  
> -	scoped_guard(mutex, &hwmon->registration_lock) {
> -		hwmon->fan_refresh_pending = !runtime || xe->d3cold.allowed;
> -	}
> +	hwmon->fan_refresh_pending = !runtime || xe->d3cold.allowed;
>  
>  	/* Runtime suspend keeps the fan tables unless the device enters d3cold. */
>  	if (runtime && !xe->d3cold.allowed) {
> @@ -3181,16 +3167,14 @@ static void restart_fan_refresh(struct xe_hwmon *hwmon)
>  {
>  	struct xe_device *xe = hwmon->xe;
>  
> -	mutex_lock(&hwmon->registration_lock);
> -	if (READ_ONCE(xe->hwmon) == hwmon &&
> -	    hwmon->fan_refresh_pending &&
> +	/* Called after xe_hwmon_suspend(), with the work cancelled. */
> +	if (hwmon->fan_refresh_pending &&
>  	    (xe->info.late_bind_mask & BIT(XE_LB_FW_FAN_CONTROL))) {
>  		hwmon->fan_worker_poll_count = 0;
>  		xe_dbg(xe, "restart fan firmware provisioning checks\n");
>  		mod_delayed_work(system_dfl_wq, &hwmon->fan_post_lb_work,
>  				 XE_FAN_WORKER_POLL_INTERVAL);
>  	}
> -	mutex_unlock(&hwmon->registration_lock);
>  }
>  
>  /**
> @@ -3272,13 +3256,8 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
>  
>  static void xe_hwmon_refresh_fan_data(struct xe_hwmon *hwmon)
>  {
> -	struct xe_device *xe = hwmon->xe;
>  	int fan;
>  
> -	guard(mutex)(&hwmon->registration_lock);
> -	if (READ_ONCE(xe->hwmon) != hwmon)
> -		return;
> -
>  	guard(mutex)(&hwmon->hwmon_lock);
>  
>  	if (xe_hwmon_read_fan_control_info(hwmon))
> @@ -3329,35 +3308,28 @@ static void fan_post_lb_worker(struct work_struct *work)
>  
>  	if (!(status & V1_FAN_SUPPORTED)) {
>  		xe_dbg(xe, "fan firmware does not support fan control (status=%#x)\n", status);
> -		mutex_lock(&hwmon->registration_lock);
>  		hwmon->fan_refresh_pending = false;
> -		mutex_unlock(&hwmon->registration_lock);
>  		goto out;
>  	}
>  
>  	if (status & V1_FAN_PROVISIONED) {
>  		xe_dbg(xe, "fan firmware provisioned (status=%#x); refreshing fan data\n", status);
> -		mutex_lock(&hwmon->registration_lock);
>  		hwmon->fan_refresh_pending = false;
> -		mutex_unlock(&hwmon->registration_lock);
>  		xe_hwmon_refresh_fan_data(hwmon);
>  		goto out;
>  	}
>  
>  	retry_reason = "fan firmware not provisioned yet";
>  retry:
> -	mutex_lock(&hwmon->registration_lock);
> -	if (READ_ONCE(xe->hwmon) == hwmon &&
> -	    ++hwmon->fan_worker_poll_count < XE_FAN_WORKER_POLL_RETRIES) {
> +	if (++hwmon->fan_worker_poll_count < XE_FAN_WORKER_POLL_RETRIES) {
>  		xe_dbg(xe, "retry fan firmware provisioning check: %s (ret=%d, status=%#x, poll %u/%u)\n",
>  		       retry_reason, ret, status, hwmon->fan_worker_poll_count,
>  		       XE_FAN_WORKER_POLL_RETRIES);
>  		mod_delayed_work(system_dfl_wq, &hwmon->fan_post_lb_work,
>  				 XE_FAN_WORKER_POLL_INTERVAL);
> -	} else if (READ_ONCE(xe->hwmon) == hwmon) {
> +	} else {
>  		xe_dbg(xe, "timed out waiting for fan firmware provisioning\n");
>  	}
> -	mutex_unlock(&hwmon->registration_lock);
>  out:
>  	if (active)
>  		xe_pm_runtime_put(xe);
Nit: it seems to me that the comment above
 > hwmon = drmm_kzalloc(&xe->drm, sizeof(*hwmon), GFP_KERNEL); 

"drmm keeps this state alive until late binding work is gone at device release."

is now outdated, since xe_hwmon_unregister() already waits for and disables 
fan_post_lb_work via disable_delayed_work_sync().
but still
LGTM:
Reviewed-by: Piotr Piórkowski <piotr.piorkowski@intel.com>

> -- 
> 2.56.0
> 

-- 
