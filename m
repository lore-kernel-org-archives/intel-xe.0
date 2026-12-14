Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DFD3D606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 14:17:22 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=J80Jygp8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id AA45710E6F5;
	Mon, 14 Dec 2026 14:17:17 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id AFE3810F643
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 14:17:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797257832; x=1828793832;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=nCOPUYBTSn/tfJGSy1S1xXpVB9Bug+NKX+h3tUKKn3w=;
 b=J80Jygp8cHEktZ8zjxrYO1d2o1q5sYp/E7LPJ6CkR2KCFfIFcglKKi7A
 Vbf7tNHfumJsv7hnhmVeYilSrfscKa9kozqLule17Yf+DVkMQYKtnGfQj
 gArWii69ts23Ki1HNvmUPTtx0etfEq8DflSuKkj6yRSKIwo++mb5xJH4Y
 Rs78Yxd2lRlDAoQPjhMoVusy1ib2+D5wWYATs/ZOITw/r46wJ3EhZMgz3
 v+HNG/K+TUCG1Pa/ukVK6MbFE6sHha8XRotSpY/C3LzDEErCBdIUYmEZd
 wI6SEjhlFjbLUUgUjbSwh9V1zlaSGINeb3AHvfCjzhk++OoNNWIEFdEnp Q==;
X-CSE-ConnectionGUID: 6jGyPCGdRKSqefimjH+H7w==
X-CSE-MsgGUID: SO0I5xh1QGi9wN6wP4EUhA==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6157918"
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; 
   d="scan'208";a="6157918"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:16:50 -0800
X-CSE-ConnectionGUID: h8k7FN9yRQOfaxJHNZ+LfQ==
X-CSE-MsgGUID: J6yGT9UEQHKiii/Wap7nxA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,100,1794902400"; d="scan'208";a="16743410"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 06:16:49 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:16:48 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 06:16:48 -0800
Received: from PH0PR06CU001.outbound.protection.outlook.com (40.107.208.33) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 06:16:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=pCDhsfJlzjn5gBf1nXnfFEapECiZOOPfrOr07lHmCjCKG5mbf5nsMPjZKCEtP6lm47/wJIC871fQSD2GH6OjIf1xGSftYDc+dYMytUVMk4KprLoyS6HVGGkMX8RCFtJk8VTsDRuNN4e5hKrGWyjYOAAyLOksZjCnjTH62G/7Ll7ODaD6c1nI4bAggVyaHM85c1+EUGqC5qOwWB78Mt2hv581AiTv6ArmylecaqufSUFBzmCnYvIQ/l2W5aPy0GDWf7eCn2yETxU+e5A73cpFApBr7tQsfzKsHgmtq0OvHctBZklw9sPjIiquuAynYmesneLJEK8P1Bzzd93XjeU37g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=nCOPUYBTSn/tfJGSy1S1xXpVB9Bug+NKX+h3tUKKn3w=;
 b=VR/MBOg8v9GhUl8hPSSnrueML/IpS9XecZQwBwfhcsH0B2UZoYirFhfVvcYgYdbwczo+Sa4hf9pXOWKtyxXZ0WJOgscnLmiUZpWrqGTf9gj0ZDpaHEjet6qUucg3H94JMVhxYEk0MSB2LyIVRBOy9u+Fqps4wMsaDOAvu+5QOPzGSsv+xt8DNLKLSZRpYnCFt7SRMFHfYq+JfIH11M1zXWObkej9hgn4OGqiHlWElQAH6YmtDWmg8yWUS1ILvAAMPD0+PZSY/+UlrnQ/OsNNU0AYCg69KbnShGhZqD4z2kFdq2wqCCkqiCEqRU30W66xr7ULnqUXJcCskctBfgIypw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS0PR11MB7958.namprd11.prod.outlook.com (2603:10b6:8:f9::19) by
 BL4PR11MB8872.namprd11.prod.outlook.com (2603:10b6:208:5a8::16) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 14:16:43 +0000
Received: from DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99]) by DS0PR11MB7958.namprd11.prod.outlook.com
 ([fe80::8cb2:cffc:b684:9a99%6]) with mapi id 15.21.0709.009; Mon, 14 Dec 2026
 14:16:43 +0000
Message-ID: <7ef9dd4b-4a28-40f7-b7c8-53597717607c@intel.com>
Date: Mon, 14 Dec 2026 19:46:33 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] drm/xe/ras: Add RAS config command to downgrade AER
 uncorrectable internal error
To: Bjorn Helgaas <helgaas@kernel.org>, Lukas Wunner <lukas@wunner.de>
CC: Soham Purkait <soham.purkait@intel.com>, <intel-xe@lists.freedesktop.org>, 
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261209203424.GA1667725@bhelgaas>
Content-Language: en-US
From: "Tauro, Riana" <riana.tauro@intel.com>
In-Reply-To: <20261209203424.GA1667725@bhelgaas>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0073.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ad::12) To DS0PR11MB7958.namprd11.prod.outlook.com
 (2603:10b6:8:f9::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS0PR11MB7958:EE_|BL4PR11MB8872:EE_
X-MS-Office365-Filtering-Correlation-Id: eae1e285-357f-4f27-cbf8-08df59ece0c1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|56012099006|11063799006|261009223027099003|6133799003|22082099003|18002099003|261026140227099003|261026121527099003|261102123227099003|261022105027099003|261021135927099003|261028144727099003|261021121427099003|10067099003;
X-Microsoft-Antispam-Message-Info: x4qJVPYPlTevWBevI95x3EX8tuigRxyu0Afs2zYJl0WMbzFq5CYTQG5D3QV68TrALHBqI6l0NaFaZDcj15teGRm4EoLz58Q22k4El2KOpKfvRrfPVbn1rAoKM1lct/wrZXBC/DLbdyuu2Dh7rLaGYZKyWsdfM+yPX2NdxYfw3ezbszKaBes0E4/lZz+mdAxQdYYqlMyqWiwV3COo2kTvDWZPk4ja7jndD9/XP1l38o7z3+e20iE+moDah5f9YKmycDQ0o8s+jm7rw4y+JH8mFop8vs5HXVbPBgXgDmuZWZ+phK53lX8b8DmIbleOmwEXZVymtRH09mwom15qIksUlt6kuuVPS7pUuRaf5Q71PgUr4LFFSMwX3oWZxixau8kQzlPAOq5C7ud5YdDshrmcdXI9Ylqt86JHueITr0YItQz5dlPJufR0c5lE7bCPkbe0waKrAf5LeAJMmyIRXuD+DPbUvKLl9r1XkBrjG0RPTIfSlmjJEXwVVpVs9ktfG6t/bv87ZRxkR2GgQGElEZcGxiWpb3+rPpC8AOJKJ/i8PW9ROdRZI0kf6lTK9Eg0rsNFS/BfhcXCTqef14Ve6DzGi2mUrMyxZhCvwCtGEJQUp/Jnq+fEJelXWBN0Zqqh+9jvaUsIj8Dd0PcTXh3TkFicMOi4M9S7M4uorQW73kVb6dc=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS0PR11MB7958.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(56012099006)(11063799006)(261009223027099003)(6133799003)(22082099003)(18002099003)(261026140227099003)(261026121527099003)(261102123227099003)(261022105027099003)(261021135927099003)(261028144727099003)(261021121427099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dXBscEhicDZvKy9jQVBUNVRpT1pKcGptYW1CK25iWkZmT1B2aDB3RzFhTCt5?=
 =?utf-8?B?K0ViOGZIUVIvSHNRKy84ckJmNTBrSHVMQStvRDVCcUMyVzNQM05jLzBGNnl3?=
 =?utf-8?B?TW45Z2R6RjE0Y05SeS92MUx2VGZ1YjJSOFpWOTFnRDIzNDROY1RsN2hCQnk0?=
 =?utf-8?B?bFhGeENabEpNRW9CN2xNdFpVMXY0VVZyek1OSjRsZE9kSGJwbU5EUEt0Vld0?=
 =?utf-8?B?aCszYTNuRWlka2xCQWVYeTM1MjQrd0Q5NHR0YmRVL3JJdGpJYytOZTcvbVNP?=
 =?utf-8?B?R2FITE1RYjFoMUJ3cFpIQkk5aUgvaWxmeWIzZ3I5VENaUlZRcDlGQjdEMU9E?=
 =?utf-8?B?MUZ1VHFmNkJldXB4VTkzR1NOK1NNd2JZaW9YMXFIcVNkYm1iS0s2bDMwUGMz?=
 =?utf-8?B?NzdaMXpPdEwzYWFxUDM5Z2Jvcng3bWlJY2ZGUm1rYU1pTERCWkViMlRESlJu?=
 =?utf-8?B?aHBNL0JjVEpqSTk2a1VJR1BXei9VZFArcWd2M2thVnowcEs4dzRJdzUyNi9n?=
 =?utf-8?B?dVNNZG1ESDhOamU1WUFKcmRua2FXM3NLdDJ2ZnFnV1MrNmRmOEVzQzJZUkEv?=
 =?utf-8?B?NGdCTVhlUEpkVTRyZVNWOENRbE1jY25pZnVPd2trQ2tOYUY4YTBoWWk0NGdX?=
 =?utf-8?B?V0o5RUNrRFR0aUtTUmpKZ1FsTlBMU2xFeFhuM21UWk83aUJPUWhyUlFVOUtJ?=
 =?utf-8?B?UnRPeDVaYUxwNE4waEFHdHVqaGRlYUV3Q0xTVXNRZFQ0NTlNRTE5bUJ4aks4?=
 =?utf-8?B?RGNUdmxsOVpLUXZpcGp6clZqZVJ6am42UDZmcXlLclZnZmlsMHo5bm1ZSllH?=
 =?utf-8?B?MmtGTm1oSjM0bU9pVnk4ZWhob1BLaUluUTJoYkhkVmh2eVk3ZzFtSXdPTDdZ?=
 =?utf-8?B?RDhBM2toczU3WGRqdVlmOHBaTnRnbGhyZVBQWTJQcnpNUDNxSlNORFpVb1Fa?=
 =?utf-8?B?b3pJc052VTB2MkFJY3RGQkRlZDAvalo3dktIeGpGbkpCY1Y4Z2FOQnJDclhC?=
 =?utf-8?B?eFdDdm95Z2ZWZVlYV21MK2o0NnR4RzRQOC94eDd6ZFkvU1VVTXhSeU1NTnlI?=
 =?utf-8?B?MEtwMjB4WGlXR3JqRlAvWnFlYk1peGxKVlpLaFdOdENQYzJoVU9sTllwV3pS?=
 =?utf-8?B?OXI2SXVoNTVtMXUwSzQ5VjhmMEZPNHpKdTNLSi9GWCtZbmZrcVJkQkJPdzcw?=
 =?utf-8?B?RndWNXZOUXlmdUJaMDRZQzJPZEcwWEozR241VDVCSGFCanExWHcwMDdnUjVQ?=
 =?utf-8?B?eDJPYnJrd0M0cjk2eDZ5WjAwRjc4NFhlWHM4dHBsRGF0bmZZUTY1bWxGSnJu?=
 =?utf-8?B?akFKWUtITTVoRUpCSjlaNFdkLzJHdXhKVWJvcDlMQXpPcGVmRWVjcE9EYk9V?=
 =?utf-8?B?dFBtRzgrOEpoU3AwN3JqaWdZYTB1cjVUdFdsaDVHU1RuKytlSjBHZDlVaVhp?=
 =?utf-8?B?ckJvc3Q3TjgrbHM2ZEFqUEpGTFQ3b0ErV3pTdnVPVno1RXUyb2ZteTZjWHBi?=
 =?utf-8?B?b3c3cXJvaGxTa0tyNjBiaEJ0VkQvZHE1bU4vaEtYMzdlSkxyVjVCSXlXa1Yz?=
 =?utf-8?B?WTlFMzJ2UlBZMGhiWlEwcmZsYVVzbnhZWXJTZGZ1WnFUT0VuNzR6bE5lNmZW?=
 =?utf-8?B?dWJ1OVFPZDlNTjNYWEgxaW5lcEp2aUwzVlRWODNWcGhlbzdSZWNuU0hvVjVH?=
 =?utf-8?B?LzZaUk1IKzdRd2l3aTJKalB1aWpmdGYyOXVGakVtSUU1a2JYaFFHcmh0bFR1?=
 =?utf-8?B?Uk1oM3NPU3F3Y1lPNEZtRFV6bWNUTEpHazFqWUc1QXZ2cVFOSUc4Y3pFQ1lB?=
 =?utf-8?B?YTlFU2JjVkR5QS9YMEk2aDNrb2RIdE1hS0g2ZEFqL3hUUllycmNrclltMzBO?=
 =?utf-8?B?clA4R0xvcDl5WnQ1VGpHajI5YjNVRHp3aC9kU1JWTVZGTTh4aWJadXQ0dUVB?=
 =?utf-8?B?NzMrdGE2c1BPOElLWGVHb2QwSXd6RXZsM0dKdE9aTTBpSnRZc25WUjUrcnhs?=
 =?utf-8?B?UTdoUlc3T2g3Y1ZrbCtPNmxZcU41SW95NENrSE1yVSt2YVJWYll3OUJMVW96?=
 =?utf-8?B?MEFaekhCR3V6cm5JNDAveGdvM1pYNGVaTVNGTUVEbVkyNE1sVjgvYUtpOVp6?=
 =?utf-8?B?dFZsVzNkeTNaVyszTmNxWmtOU0lYUmlVbzlTWmhkK1BPVFMyN3pjaDVHbE9F?=
 =?utf-8?B?dnZXa25LRFBJQlhYQ2ZjMllyRlVuV0h4dDdPa1g0ZThyQllBcE81UW1ZZWoz?=
 =?utf-8?B?MU0xbDJxQXp5SjBnSzFOVzVYeFBKRlFNTWJMSGYxNEtzWHB6VStPbk96c2hU?=
 =?utf-8?B?MDRmZDF3VEtTNDFTemg4S1VZYzUyQjdsS0VBN1MySmlOdnA5VU1qQT09?=
X-Exchange-RoutingPolicyChecked: Gyx+3ngBhTABcpBz6JjWlxYdPIYMLGpeW8bAJXO3wa0GaiSkcsGMl/U2/RQdw5rYsnBjmUJ4yHGVsQdGwMUzKKdcqEaW9dqP/5DKph2EG47VAPzWuM/HnNuoVTiiCBtgfmIp5BALZmah6234R5hJqlYohS60To1KC7k9TbH2sBD3UkJ1OcnQcGK8pCpTNitz7ewoUEg1Cn8eC8aNmdVxLugN/AYj+L11XvMRoeHAfZUwmUDhjrTX7mjEpeKy1TQVadC9kMlLmQTRfLkglpH1qSxNhLg/WDz/cnM2s7eUmn2ZBPGcUFnYhe7y1hxjtfN/zNcovaCTIb53dsh2IUwCGg==
X-MS-Exchange-CrossTenant-Network-Message-Id: eae1e285-357f-4f27-cbf8-08df59ece0c1
X-MS-Exchange-CrossTenant-AuthSource: DS0PR11MB7958.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 14:16:43.2027 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: +3BBZgMvOHnBFCCOFzZbUo9/+qHeB/sR46ZeWnehxlPNcKk+eFZ5BGUKlhDvNiTokwZoBjo1K5pCGRu6wogamg==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: BL4PR11MB8872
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 10-12-2026 02:04, Bjorn Helgaas wrote:
> On Wed, Dec 09, 2026 at 10:49:07AM +0100, Lukas Wunner wrote:
>> On Tue, Dec 08, 2026 at 12:18:21PM -0600, Bjorn Helgaas wrote:
>>> On Thu, Dec 03, 2026 at 11:14:51PM +0530, Soham Purkait wrote:
>>>> The OS does not have native control of AER when the platform
>>>> uses firmware first error handling or when native AER is
>>>> disabled (pcie_ports=compat).  In these cases the driver cannot
>>>> program the USP AER registers, so request the firmware to
>>>> downgrade the error instead.
>> ...
>>> In the "!pcie_aer_is_native()" case (e.g., firmware-first
>>> handling), does XE_SYSCTRL_CMD_RAS_CONFIG change the architected
>>> AER PCI_ERR_UNCOR_SEVER and PCI_ERR_UNCOR_MASK registers
>>> internally?  If we read them later with lspci, do we see them
>>> changed?  If so, it sounds like this breaks the _OSC-based BIOS
>>> expectation that it should be able to see and log all errors.
>> Platform firmware does see and log all errors, it's just that
>> Uncorrectable Internal Errors will have Non-Fatal severity instead
>> of Fatal (the default per spec).
>>
>> PCI Firmware Spec r3.3 sec 4.5.1 table 4-6 bit 3 says:
>>
>>     "If control of this feature was requested and denied or was not
>>      requested, firmware returns this bit set to 0, and the operating
>>      system must not modify the Advanced Error Reporting Capability
>>      or the other error enable/status bits listed above."
>>
>> Since the spec singles out the "operating system" as not being
>> allowed to modify the AER Extended Capability, a modification by
>> device firmware would seem fine.
>>
>> But perhaps one could argue that changing the severity is not
>> compliant with PCIe r7.1 sec 7.8.4.4, which says the severity
>> defaults to Fatal.
> The PCIe spec default is for Uncorrectable Internal Errors to be
> masked, in which case those errors wouldn't be recorded or reported at
> all, so the fact that 7d8c45885481 ("drm/xe/xe_ras: Initialize
> Uncorrectable AER Registers") *unmasked* them suggests that we must
> need those ERR_NONFATAL Messages, maybe to get to the
> xe_ras_process_errors() when the PCI core AER recovery calls
> xe_pci_error_mmio_enabled()?
>
> It would be nicer if internal errors could be reported via a device
> interrupt like SYSCTRL_IRQ, but maybe the hardware only supports
> reporting via ERR_* Messages.
>
> *This* patch uses ras_config() when the OS doesn't own AER.  Could we
> just use ras_config() unconditionally, regardless of who owns AER?

Yes, that can be done if configuring from firmware doesn't violate
the spec. The PCI Firmware spec says:

   "Additionally, after control is transferred to the operating system,
    firmware must not modify the Advanced Error Reporting Capability."

I suppose the "firmware" here is the platform firmware

