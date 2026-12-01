Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CDC9D606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 05:32:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=nst0z7pa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 95B5110E825;
	Tue,  1 Dec 2026 05:32:40 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1FA7410E825
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 05:32:33 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796103154; x=1827639154;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=pne2iOGFL51YKlJ9HHZOfS05lZ1AlIfpGtsDZNoREuA=;
 b=nst0z7paHSqlNo3A8KoGAGEMvg5PGSw/+Vqi6J0h5Ps4+fYNyj95QAIa
 uAgJ3uCPeZc65E4G/I7sTxDR/vCXeWfDifAjOADCLrssruRJkU+lKP1dd
 fsOJj9z8amWiDnSSApEMl8uJPyIFOB9f/sj8OSrnjNsPKB4S1HeabHEcb
 UueQI2n8ychF+QxKO2XTfiZyuQYjpWUMHBDRCcFAMOIiHGiIhuQ0feuL/
 mqXgtZ5/H+0SJ+gcQEFcVJ1nXcjxRCsgAc+IY5z/DTnJxET7oyr4/RTcO
 +FUlVdciLerDhUYUOACrGHjK//PtXDy1PDAXiuY7y54onkhjXYbVcpJZA g==;
X-CSE-ConnectionGUID: 24YfPK4PRgCXCWYjFvQUiw==
X-CSE-MsgGUID: iP2LXDRaTMW+0k1y3sNOdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="4924583"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="4924583"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 21:32:34 -0800
X-CSE-ConnectionGUID: XabOuqkRSFa19VcoKpoeaQ==
X-CSE-MsgGUID: XEfHb88dTBO6j0CprXnDrg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; d="scan'208";a="13271200"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 21:32:33 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 21:32:33 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 30 Nov 2026 21:32:33 -0800
Received: from CY7PR03CU001.outbound.protection.outlook.com (40.93.198.21) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 30 Nov 2026 21:32:32 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=hxQPR2cUP+T0sL7dN1BWS6+Dy3en1mfUkSlW7iVrAmGJ1pAkGSdOBQLJ4GTZC+XI5Iz1CFON+CmRq7zjqiPzSJ5Bhvu0bHESfT+rqp7U0iBRITAQ+KfPoMyoT95gP5xAfVD09jhX1YyDh72XbLfHYQ+jx9fcv8LsXdaAK8Hj+wha85gu+V7UQ99dICbcSrTV2CDAcG3iutRzYJrCQs412oF1k+gAbitfUnoNGaviCN4xEytJkRGCYpQrVspWu/5k+1u56Wq1u471i625HIhOCA5ZjxkVSDYnF9Z+SMKv898znM1g0dmYY6Wh6HdS4GoQqq4nP9XdearL+UHA3bQdpw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=pne2iOGFL51YKlJ9HHZOfS05lZ1AlIfpGtsDZNoREuA=;
 b=l1tELenbUkIxxyZv884paJJhL5PwX6V4leVvcp0t5kku2RvZihMC5kGK1BH8qBia7hXq68FvTeVoaw/28NxbFrGfaSTGJv8ZZ4kYZ/RCAaBDujpLbsByrU6z0DGOY4mBqbxfrE2tXP1kdTDol+k0dvgnJI5oNEohhd4P4lL+i+vgm4adUi8MdWB6FbHp4REnoTRr/jXFoS5taWJtxxdWLNm2DXE7ihNZN9rDq+xWcCjF1zVHAPTt4tyMlZ07pvYFV/P6VqjU9mBbDhqsm6DSyNm8zrMk4XsZEd15+Iz/SUFuRo0j8Q8acVMSerZzM8MAwHUujlPqJrLfPXQb2DxHOA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by SJ5PPF0D0CDCDB9.namprd11.prod.outlook.com
 (2603:10b6:a0f:fc02::80a) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.662.11; Tue, 1 Dec
 2026 05:32:30 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%5]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 05:32:30 +0000
Message-ID: <2d1b877f-601f-44c6-856b-51abfde22ed9@intel.com>
Date: Tue, 1 Dec 2026 11:02:21 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v6 08/10] drm/xe/hwmon: Refresh fan data after late binding
To: Karthik Poosa <karthik.poosa@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <raag.jadav@intel.com>, <riana.tauro@intel.com>, <sk.anirban@intel.com>,
 <mallesh.koujalagi@intel.com>, <soham.purkait@intel.com>,
 <ravi.kishore.koppuravuri@intel.com>
References: <20261130185050.36979-1-karthik.poosa@intel.com>
 <20261130185050.36979-9-karthik.poosa@intel.com>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <20261130185050.36979-9-karthik.poosa@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0253.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:223::17) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|SJ5PPF0D0CDCDB9:EE_
X-MS-Office365-Filtering-Correlation-Id: d1f233ca-6dea-4e74-855d-08df4f6c7e2b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|10067099003|56012099006|11063799006|261021123027099003|261022075727099003|261022105027099003|261026140227099003|261022113327099003|261028144727099003|261021121427099003|261009223027099003|261026121527099003|261102123227099003|22082099003|18002099003|4143699003;
X-Microsoft-Antispam-Message-Info: eOe97I+sRw0ApsLbsVJspbktR/0gqDvMrCGo1X1aRMU1AD6lU09wVSNcVsOaIWLfZM4fDch+22Na5v5Sl4hnH6F8Vog5MVX9Axaw3XLiZZ2Qzep+NrcSEw1272fW0/cYBsvbB95sH01qAJXcaxU8k4LXqas1QfzYTyXQE5qSnnK1S5UggOAHxnESMgLiYQpNSAXvCVN8JkqNFwSzvdzzuZfe02ZkAyne0qwh04frldrShc5IHBGYsgYaEklGpq9fceahohRFBm7rsbUJfo5I2mpVNwzUU4xJ/auRFRBLC5ShNThiGOanaNwO6ntCODHEzL8Cv0GbnFML/HqNqkJkEoauBWjqtk65xu7PEyvnEY46n+S2OSn7iFq2m4sNW1JPNO70w/FSIbb/wasF+KnY7wrtwBTgixlaLLQ7MGO7HXVzuTxuzzN1gGkjSXtyCypTLtenamreXLxVKq9pCGC6iwf8b5k9OnBzUZwBar3vjyrRqWbHAk1I3rUmNuAkbsjNh4nHnt46elNbxVd+xvOAkE1Gmv6ZTuwafsqZyqj5dbPVb6COztY9k7urh8lXfuJ8cf29yJeA7Zhhu+cy1gU1FQ/n98jVf86nyyKeISAeOsVUAufTWhnL0QLMCWTIsQUv0spMB8Je+QCzkDbxvVJN22IbWpBxZ6LeEvvvZ8mL7/w=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(10067099003)(56012099006)(11063799006)(261021123027099003)(261022075727099003)(261022105027099003)(261026140227099003)(261022113327099003)(261028144727099003)(261021121427099003)(261009223027099003)(261026121527099003)(261102123227099003)(22082099003)(18002099003)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WkhQaGU0MEtneklORHRoSFRkSTdGM05vVDBrUzNPVkhmd1l5K21MWW1wYTV3?=
 =?utf-8?B?ODRDYVFtUmQ2aG43WThrbWQwa0pIZ212RDJ6TlNMSWdQYXAxdEdWd1JYOEsv?=
 =?utf-8?B?QnNGVnlQNFNEOXM4eVJuUnl0S3VHRDBER2ZDQ3FMNzVWRDhlb3pvb3N2b1NX?=
 =?utf-8?B?NlVMZXY3d01EQmdVVXM0QmVCY2ZReDBoZ3MwdFpxQnhraHZnUms4bmFNYTE5?=
 =?utf-8?B?YmN5MENnOGZzbExxd0FFNzhDWUJGd0N5UGo2cnd6MGwySFZSNWVRcjV4VlVU?=
 =?utf-8?B?UW4yZGtpWG5uRVk3R05oMmZ2K1NYNC8zYS9jOFYyK05XUmlKZ3c0b0FtMkND?=
 =?utf-8?B?cEgvYmVYMldhcUxJWjVXUTJaT2RHTE9qS016NEVWcm9SRWlqM243WTM1R1dX?=
 =?utf-8?B?UkRGa2k4TkZCZkFKaWNYYTBGMzlVQVI1UWg0K0tVaExuTFcyL01qOHpPd1dD?=
 =?utf-8?B?VFNLQ0JuWDNXOWdHbG11Wk5wZVJVc0k2RnFmUGVHeTZJNm5zOURRSjl2em1r?=
 =?utf-8?B?cEo0SEY1bGhxWkcrTXlvcDJVVEJ4aHp3R0F6aC9HOEtlWEI5LzNNa1ppQ3VN?=
 =?utf-8?B?aGJqKzJmU29uRUhnd1FxWkhwb0JFcitDSlhsUkZaR1MzMEROSHpNaHdraXF4?=
 =?utf-8?B?ZjQ5RWtxMWlHejQ1OUdvQkthdzJVbi9LaFUwbGZ2YXI2eXNDL1hnVno0eHA3?=
 =?utf-8?B?OTQwRG9rR2FGbGpQOGFwSVhCbHd5L2c4ZkJ0VVBMaXRqTFlxSGEva3duU3p4?=
 =?utf-8?B?dXFob0VoNDJhaDZYTW5SNXBrdEZsampXUTBielJZRHJUOEdIMTU0SXVpWWNN?=
 =?utf-8?B?WU0wTTNwb252ZGZSVGZZa25xbVdyOVhxeUFrTGhwUnk4eHNTRWYyendQSUox?=
 =?utf-8?B?L251cEJKVjlOQ0JPVTFtblNNdjU5cHR4blVScklRTTIrQnJuMy9NVmg1cndX?=
 =?utf-8?B?S0JZd1Q1RElMbUdZOWdXVi9CMG1vS2lTTFJ5RHN6Y3p3TEJBRElzOWpETitI?=
 =?utf-8?B?MHhFZUJNQ1ZVb2MrdjNENENiSUxJWjlSakJSelJCREtkaW1VVDdTRzlFV1BJ?=
 =?utf-8?B?dVQyRFhIRDllcmxSZ3BobTVCNEFJUnRSVTVBcXNadmwweVZSTnNpTEY4a0xG?=
 =?utf-8?B?eXUvcE00K3JLVEFnYWVPQjM0VzdnQnIyQ1BoQk94MkgxVTJhcExNZFlMRS9r?=
 =?utf-8?B?TFJ1anlMZ3d6Wm5RUm1KTjIxMUl2ZEJFQ0pHQ2M1UVRZQW42ZkJObFZpWnd2?=
 =?utf-8?B?Tm9xZ2g4SFJCSm9mNGxlcjFNUjhKa2NkQ1JsUnZzQndBMVNkdXBUVVlzazlB?=
 =?utf-8?B?M1dRTFh1anRtYUdVczFFMVk5UFJtbmtBMDV5eEFOUndhZWhtUVJ5RzBWRGkw?=
 =?utf-8?B?ZnZjTGZjNlJzVWI2ckRRNkNJVko0dTdDdTd2R3BWNEtSblNFL2tBaU5ZM0d0?=
 =?utf-8?B?VCs3eUsrSlE5YzJnR2FnUDBMUE1XOFMxZkVBZ0JURVBYa2VNZlBzYlFMd0ti?=
 =?utf-8?B?cHlGRktvYnYxLzI2VFFWT2EwS2MvMlRPWW1kMWYxams5TEk0QWRBZ3hvQ1FT?=
 =?utf-8?B?UmxhaVFuZXBxSFNXTWZMbW1LU3E5dUtjeC9Fd1RicWlkeExwU2tNNVB4MzA0?=
 =?utf-8?B?a2ZQYUtFTWYxZXVJWGlGY2pIRllsaWNjbnBGVDJEcmlUQit1bWg2TGhWVnFX?=
 =?utf-8?B?UFZ2cHQvaGFHdE1TZjY2K05xakJ2SWpnWDR3QWx1TEhXdEYwckxtN3pwVG5L?=
 =?utf-8?B?Vll1MHh1ME9id1BWc200ZzNOakVDRk9EYUdML0lBZWRpa1NJQVh4T1lzbWNO?=
 =?utf-8?B?NXh1UzZxY25ZcHgvT2IvUDc3eGxEN0U0blBlMWN6cS9sUU5WVG5YVitpZzRJ?=
 =?utf-8?B?cnZ4VVdKUXNEbitPdFdFZEtyNGVNK0pmdmNXdTJGZkdBTVlEQWZIUzhJTlA3?=
 =?utf-8?B?OEFYeXdSa0lYVmR2WUl4Yko5Z29HazdBZEdWQW45VzZNaXR1cmNLZDBzKzRG?=
 =?utf-8?B?UkNJUjV6RWNydVRpeGZHb1lFU3VlV2JmdjRrZ2ZTbnNkb3kwdGZMZVQ0RThu?=
 =?utf-8?B?aHljenRwbExRTFUvaW5GTzYxZDZBSHZpd0ZyaExBOEpReW85VzZ6Zk1LSkFv?=
 =?utf-8?B?aHBlby9jT1ZtL2hYNWlRMndiejI4WVQrVUtsc0FyU1ZROGVDNGRMYk02WFds?=
 =?utf-8?B?a095b0hOajZ2dDdSZjRnNXRYNUlnYm1DMGJiZm9CZ0xkU2NzUGZHbkp4VE5R?=
 =?utf-8?B?MWQ5OXl2VURFMHRRWC9YaUxvZjI2dGlycnA0bGUwbmJYQnl6TFNyRG9FbEVt?=
 =?utf-8?B?alNIQWdMQUw1VUg5SGRLY3VXVkRRZHhrZWxDbGVxY3lPd3pwM2J1UT09?=
X-Exchange-RoutingPolicyChecked: OeltgPeqxZ1UgA1+8lg3gCzclBQ+is/Bye46KNTmTNBzHovd+bSNNUIpR7/F47XLxd8/yqPY81S6+xOtYgkYV6qORni3Zf735usRDbdU5V85i5N2eUmYnX2m9IRt5H+koDKQ1QcaXlPDrXq3tPObMdkJUCX4qJLxzrKtpyecRdNsh9+AmKX/JqkidEUFGDcD5YvG3LWsdEdoUQN4RSJ1fInKPbzYKCNSR2KUb+z606oBbfOC3TnrcoSy1r9rXyt9TZ2roPkPgC5iwcntkq0Ad9GH2tv5U/ULHwzF8KgmuhnMI2DKIq9BBasHB3bJ14YPYA0GZZEGhDCH5U0WX2ZkCQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: d1f233ca-6dea-4e74-855d-08df4f6c7e2b
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 05:32:30.2546 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: mIdOaM1lKOyW/lqlHkeaLC4F/55coMTHhw7Bxm3lM9eyKe8haJmHz331JjIYfYg71Ep4fWZyF7qN5294BPfgWQ==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ5PPF0D0CDCDB9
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


On 01-12-2026 00:20, Karthik Poosa wrote:
> Refresh cached stock fan tables and maximum RPM for registered fans after
> fan-control firmware loads. The stock table can change with the late
> bound firmware; keep the previous one if a complete table cannot be
> read, and likewise keep the previous maximum RPM if its read fails.
> Re-program the user table of fans in manual or full-speed mode.
>
> Serialize the refresh with hwmon registration and teardown. Flush
> late binding work before releasing hwmon state, and protect fanN_max reads
> against concurrent max_rps updates.
>
> Signed-off-by: Karthik Poosa <karthik.poosa@intel.com>
> ---
>
> v2:
>   - Compare lbfw->id with XE_LB_FW_FAN_CONTROL. (Soham)
>   - Use xe already in scope. (Soham)
>   - Spell out "late binding" in warnings. (Soham)
>   - Start fans enabled after late binding in automatic mode.
>
> v3:
>   - Serialize the refresh with hwmon registration and teardown. Flush
>     late binding work before releasing hwmon state, and protect
>     fanN_max reads against concurrent max_rps updates.
>
> v4:
>   - Keep the previous stock table if the refresh does not read a
>     complete one.
>   - Re-program user tables of fans in manual or full-speed mode after
>     late binding.
>   - Unregister the hwmon device outside registration_lock, so sysfs
>     callbacks resuming the device cannot deadlock with late binding work.
>   - Keep the previous max RPM if the refresh read fails.
>
> v5:
>   - Fix xe_hwmon_fan_late_binding_update() kernel-doc; it does not read
>     the number of fans. (sashiko)
>   - Drop a v2 note that does not belong to this patch. (sashiko)
>   - Use "late binding" consistently and rename
>     xe_hwmon_fan_update_post_lb() to xe_hwmon_fan_late_binding_update().
>     (Soham)
>   - Use guards for hwmon_lock. (Soham)
>
>   drivers/gpu/drm/xe/xe_hwmon.c        | 99 +++++++++++++++++++++++++---
>   drivers/gpu/drm/xe/xe_hwmon.h        |  2 +
>   drivers/gpu/drm/xe/xe_late_bind_fw.c |  3 +
>   3 files changed, 96 insertions(+), 8 deletions(-)
>
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.c b/drivers/gpu/drm/xe/xe_hwmon.c
> index ea342f12a756..4ee51cfc9283 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.c
> +++ b/drivers/gpu/drm/xe/xe_hwmon.c
> @@ -16,6 +16,7 @@
>   #include "regs/xe_pcode_regs.h"
>   #include "xe_device.h"
>   #include "xe_hwmon.h"
> +#include "xe_late_bind_fw.h"
>   #include "xe_log.h"
>   #include "xe_mmio.h"
>   #include "xe_pcode.h"
> @@ -257,6 +258,8 @@ struct xe_hwmon {
>   	struct device *hwmon_dev;
>   	/** @xe: Xe device */
>   	struct xe_device *xe;
> +	/** @registration_lock: serialize registration with late binding updates */
> +	struct mutex registration_lock;
>   	/** @hwmon_lock: lock for rw attributes*/
>   	struct mutex hwmon_lock;
>   	/** @scl_shift_power: pkg power unit */
> @@ -291,6 +294,13 @@ struct xe_hwmon {
>   	const struct attribute_group *groups[3];
>   };
>   
> +static void xe_hwmon_flush_late_bind(void *arg)
> +{
> +	struct xe_device *xe = arg;
> +
> +	xe_late_bind_pm_suspend(&xe->late_bind);
> +}
> +
>   static inline int prepare_power_limit_param2(const struct xe_hwmon *hwmon, int channel)
>   {
>   	if (hwmon->read_power_limit_from_pcode[channel]) {
> @@ -1735,16 +1745,17 @@ static int xe_hwmon_read_fan_control_info(struct xe_hwmon *hwmon)
>   		struct fan_control_point stock_fcp[MAX_FAN_CONTROL_POINTS];
>   		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
>   		u32 stock_fcp_count = 0;
> +		u32 max_rps = 0;
>   
>   		if (!IS_FAN_ENABLED(hwmon, fan))
>   			continue;
>   
>   		ret = xe_hwmon_pcode_read_fan_control(hwmon, FSC_READ_MAX_FAN_RPS, fan,
> -						      &fi->max_rps);
> +						      &max_rps);
>   		if (ret) {
> -			fi->max_rps = 0;
>   			xe_warn(hwmon->xe, "failed to read fan %d max RPS, ret=%d\n", fan, ret);
>   		} else {
> +			fi->max_rps = max_rps;
>   			xe_dbg(hwmon->xe, "fan %d max RPS %u\n", fan, fi->max_rps);
>   		}
>   
> @@ -2409,7 +2420,9 @@ xe_hwmon_fan_read(struct xe_hwmon *hwmon, u32 attr, int channel, long *val)
>   	case hwmon_fan_input:
>   		return xe_hwmon_fan_input_read(hwmon, channel, val);
>   	case hwmon_fan_max:
> -		*val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
> +		scoped_guard(mutex, &hwmon->hwmon_lock) {
> +			*val = mul_u32_u32(hwmon->fi[channel].max_rps, 60);
> +		}
>   		return 0;
>   	default:
>   		return -EOPNOTSUPP;
> @@ -2874,9 +2887,21 @@ int xe_hwmon_register(struct xe_device *xe)
>   	if (ret)
>   		return ret;
>   
> +	ret = devm_mutex_init(dev, &hwmon->registration_lock);
> +	if (ret)
> +		return ret;
> +
> +	/* Flush late binding work before devm releases the hwmon state it may use. */
> +	ret = devm_add_action_or_reset(dev, xe_hwmon_flush_late_bind, xe);
Why is this needed here? I would prefer hwmon not to manage the lifetime 
or synchronization of late-binding work.
> +	if (ret)
> +		return ret;
> +
> +	guard(mutex)(&hwmon->registration_lock);
> +
>   	/* There's only one instance of hwmon per device */
>   	hwmon->xe = xe;
> -	xe->hwmon = hwmon;
> +	/* Pair with the acquire load in xe_hwmon_fan_late_binding_update(). */
> +	smp_store_release(&xe->hwmon, hwmon);
>   
>   	ret = xe_hwmon_get_preregistration_info(hwmon);
>   	if (ret)
> @@ -2903,7 +2928,7 @@ int xe_hwmon_register(struct xe_device *xe)
>   	return 0;
>   
>   err_null_hwmon:
> -	xe->hwmon = NULL;
> +	WRITE_ONCE(xe->hwmon, NULL);
>   	return ret;
>   }
>   
> @@ -2916,11 +2941,25 @@ int xe_hwmon_register(struct xe_device *xe)
>    */
>   void xe_hwmon_unregister(struct xe_device *xe)
>   {
> -	if (!xe->hwmon)
> +	struct xe_hwmon *hwmon;
> +
> +	/* Stop updates before unregistering hwmon or unplugging the device. */
> +	xe_late_bind_pm_suspend(&xe->late_bind);
> +
> +	hwmon = READ_ONCE(xe->hwmon);
> +	if (!hwmon)
>   		return;
>   
> -	hwmon_device_unregister(xe->hwmon->hwmon_dev);
> -	xe->hwmon = NULL;
> +	mutex_lock(&hwmon->registration_lock);
> +	if (READ_ONCE(xe->hwmon) != hwmon) {
> +		mutex_unlock(&hwmon->registration_lock);
> +		return;
> +	}
> +	WRITE_ONCE(xe->hwmon, NULL);
> +	mutex_unlock(&hwmon->registration_lock);
> +
> +	/* Sysfs callbacks may resume and wait on late binding work that takes registration_lock. */
> +	hwmon_device_unregister(hwmon->hwmon_dev);
>   }
>   
>   /**
> @@ -3021,4 +3060,48 @@ void xe_hwmon_resume(struct xe_device *xe, bool runtime)
>   	mutex_unlock(&hwmon->hwmon_lock);
>   }
>   
> +/**
> + * xe_hwmon_fan_late_binding_update - Update fan info after late binding
> + * @xe: xe device instance
> + *
> + * Re-read the maximum fan speed and stock fan tables after late binding, and
> + * re-program the user table of fans in manual or full-speed mode.
> + */
> +void xe_hwmon_fan_late_binding_update(struct xe_device *xe)
> +{
> +	/* Pair with the release store in xe_hwmon_register(). */
> +	struct xe_hwmon *hwmon = smp_load_acquire(&xe->hwmon);
> +	int fan;
> +
> +	if (!hwmon || !xe->info.has_fan_control)
> +		return;
> +
> +	guard(mutex)(&hwmon->registration_lock);
> +	if (READ_ONCE(xe->hwmon) != hwmon)
> +		return;
> +
> +	guard(mutex)(&hwmon->hwmon_lock);
> +
> +	if (xe_hwmon_read_fan_control_info(hwmon))
> +		xe_warn(hwmon->xe, "failed to read stock fan tables after late binding\n");
> +
> +	for (fan = 0; fan < FAN_MAX; fan++) {
> +		struct xe_hwmon_fan_info *fi = &hwmon->fi[fan];
> +		int ret;
> +
> +		if (!IS_FAN_ENABLED(hwmon, fan) ||
> +		    (fi->pwm_enable_mode != XE_FAN_PWM_MANUAL_USER_TABLE &&
> +		     fi->pwm_enable_mode != XE_FAN_PWM_FULL_SPEED))
> +			continue;
> +
> +		ret = xe_hwmon_activate_user_fan_table(hwmon, fan,
> +						       fi->pwm_enable_mode == XE_FAN_PWM_FULL_SPEED,
> +						       USER_FAN_TABLE);
> +		if (ret)
> +			xe_warn(hwmon->xe,
> +				"failed to restore fan %d user table after late binding, ret=%d\n",
> +				fan, ret);
> +	}
> +}
> +
>   MODULE_IMPORT_NS("INTEL_PMT_TELEMETRY");
> diff --git a/drivers/gpu/drm/xe/xe_hwmon.h b/drivers/gpu/drm/xe/xe_hwmon.h
> index 50874b6b6527..ceb3cbe93a5d 100644
> --- a/drivers/gpu/drm/xe/xe_hwmon.h
> +++ b/drivers/gpu/drm/xe/xe_hwmon.h
> @@ -15,11 +15,13 @@ int xe_hwmon_register(struct xe_device *xe);
>   void xe_hwmon_unregister(struct xe_device *xe);
>   void xe_hwmon_suspend(struct xe_device *xe, bool runtime);
>   void xe_hwmon_resume(struct xe_device *xe, bool runtime);
> +void xe_hwmon_fan_late_binding_update(struct xe_device *xe);
>   #else
>   static inline int xe_hwmon_register(struct xe_device *xe) { return 0; };
>   static inline void xe_hwmon_unregister(struct xe_device *xe) { }
>   static inline void xe_hwmon_suspend(struct xe_device *xe, bool runtime) {}
>   static inline void xe_hwmon_resume(struct xe_device *xe, bool runtime) {}
> +static inline void xe_hwmon_fan_late_binding_update(struct xe_device *xe) {}
>   #endif
>   
>   #endif /* _XE_HWMON_H_ */
> diff --git a/drivers/gpu/drm/xe/xe_late_bind_fw.c b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> index ad39383a7e41..b76c18f91849 100644
> --- a/drivers/gpu/drm/xe/xe_late_bind_fw.c
> +++ b/drivers/gpu/drm/xe/xe_late_bind_fw.c
> @@ -14,6 +14,7 @@
>   
>   #include "xe_configfs.h"
>   #include "xe_device.h"
> +#include "xe_hwmon.h"
>   #include "xe_late_bind_fw.h"
>   #include "xe_pcode.h"
>   #include "xe_pcode_api.h"
> @@ -298,6 +299,8 @@ static void xe_late_bind_work(struct work_struct *work)
>   	if (!ret) {
>   		drm_dbg(&xe->drm, "Load %s firmware successful\n",
>   			fw_id_to_name[lbfw->id]);
> +		if (lbfw->id == XE_LB_FW_FAN_CONTROL)
> +			xe_hwmon_fan_late_binding_update(xe);

Instead of directly calling hwmon here, how about hwmon sync (in another 
worker) with LB and then update the table.

Thanks,
Badal

>   		goto out;
>   	}
>   
