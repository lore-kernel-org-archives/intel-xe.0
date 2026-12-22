Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C33D6606A31A
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 13:00:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VN0nZGJY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8C91110FAC7;
	Tue, 22 Dec 2026 13:00:21 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
 by gabe.freedesktop.org (Postfix) with ESMTPS id E0BD110FAC8;
 Tue, 22 Dec 2026 13:00:14 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797944415; x=1829480415;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=aLoFqlW0c88P1nhM7lq9TWeYt5Yu86E+189ziob4Z9Q=;
 b=VN0nZGJY4A4mXH3uvhc66f1+9lE2w3I0VtaGPwPPzavKpCcf1Uf9nSgw
 mOaFZ/5XHg1N3bZkTc6eLVooKsDlJEsoNykWEcNS3Pu1tbSYX/OqvFlxr
 8LquekN8YFj73UOU/2BYIsyK9VEtHD4+EbExy9oZ3SfFarp6okLl2cDjX
 TwslGOQE8Hofpc2QHfEja43JsuMND/ZmfrFqZ9o5IsXbS/qiW4HrxghwC
 uzUoV2BFl4GrE8N5qRx7Vu89P6whv0+OfMeAo9m3k5ic74XpQsOky6fbI
 E+On/POyd2q0wlfI3b19IGdjOvgGAci6kNBp4El7r2QcHy42mFPESP4nt w==;
X-CSE-ConnectionGUID: B5oF7BueQiW/Ghf9I9noow==
X-CSE-MsgGUID: NZfBfR7cSbSbp6+Qyle5oA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7075894"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7075894"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:00:14 -0800
X-CSE-ConnectionGUID: pIG3xmtaSK6kuhLT2elxkg==
X-CSE-MsgGUID: dM+mzzRYRkW6JsaUd9KIdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="18974125"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 05:00:14 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:00:13 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 05:00:13 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.24) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 05:00:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=iGeP3cUhMkU5UNmThMId4m9wtwF6cJSzluK3XH3OmwF8Vz1XlO9N37wnLHdx73OXL0iiKGXlqsG/2Dxu1W7pQsTeFOeZrNw4YD6Y2alqFPNYbp7NW7jgalGdVJbkozZ5pjXB9BHgj6cNrXOnkjgs3XednAGcBiK9aUNezH+21R8480A+B8Q/2u7pfTkgVcNoQO69zdP+Pm+/vCJ1Ho8J160Pvmw8nsByztyVuffDgdEaKb7Ca9++zvNHZmy+sNPuViKRVEsJsEChvYqxh3PcxwAplr8ku2MRo92iw4tXRyybQDBHEQxEfpYjRUqXAk9ufrepTDnjcgS4XUlip/HACQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=aLoFqlW0c88P1nhM7lq9TWeYt5Yu86E+189ziob4Z9Q=;
 b=lMcywexUCKtJxNdLJYm9A32Bzv+hZX5ke3gJ9faIIqU7KnZcIreKHA6YBxwrKqHzJvDO6w4FJnCA/zGYO3mx6qw7Q2oFtBBdzEqhJag8C7Qq7LUmjgs/JjicMzmR7NyE0NqZDMedJLyuNVMi7TFoHnpHHxbOIM8sq6zZ1p8dbDZJZFN2LiuvmFfjZvewxaNH5goKoSHZqCAXzlGpPA4ox02JHjSKyLe9NB8GSHDJoZcpK+MOB6++dqjgI/SJGUijG4YX9NBJikkgEHji6BbgWOvqYlHUZyVoR8pu40zjFdFr74zl/z5naLrXBGv95vVmiUPrKKrUP7c0cSzTOW5Ziw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB533224.namprd11.prod.outlook.com (2603:10b6:8:46b::19)
 by PH8PR11MB9771.namprd11.prod.outlook.com (2603:10b6:510:3a4::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.731.13; Tue, 22 Dec
 2026 13:00:11 +0000
Received: from DS6PR11MB533224.namprd11.prod.outlook.com
 ([fe80::42d2:2116:225d:d046]) by DS6PR11MB533224.namprd11.prod.outlook.com
 ([fe80::42d2:2116:225d:d046%6]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 13:00:11 +0000
Message-ID: <aa1642ab-7bfa-4fe7-b6e4-7869a6aab95e@intel.com>
Date: Tue, 22 Dec 2026 18:30:03 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 2/3] drm/i915/vrr: Introduce intel_vrr_can_use_vrr_tg()
To: Ville Syrjala <ville.syrjala@linux.intel.com>,
 <intel-gfx@lists.freedesktop.org>
CC: <intel-xe@lists.freedesktop.org>, Xizhe Tang <xizheTang2005@163.com>
References: <20260923164321.9230-1-ville.syrjala@linux.intel.com>
 <20260923164321.9230-2-ville.syrjala@linux.intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20260923164321.9230-2-ville.syrjala@linux.intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0084.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:ae::18) To DS6PR11MB533224.namprd11.prod.outlook.com
 (2603:10b6:8:46b::19)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB533224:EE_|PH8PR11MB9771:EE_
X-MS-Office365-Filtering-Correlation-Id: 597e64ad-6d20-4841-8afe-08df602b831d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|376014|366016|1800799024|56012099006|261021123027099003|261021121427099003|261009223027099003|10067099003|260925022911599003|4143699003|11063799006|260925021911599003|260925021311599003|261022075727099003|261102123227099003|261026121527099003|18002099003|22082099003;
X-Microsoft-Antispam-Message-Info: gywBMJ+UTEeP9IlQpAZuht7gCnQF3CWgaE5bc5R3YwhgwKiPqztIWJ4ORRryO3iZSP+a24t3QGNMDQ0Fw3dF0/NFD9e3h9RScMMuJoAlRzgC4GL/zgpUjky13VVzbx6EXZe9ZGj6YlgLTXQJe9SMOStgiD58KXsImojSBtnIX0/LT5VH/xEeoPeNldJ75MqGbahH439+uS60CUuBsU+c/BuCBniDCRO0U1c/MksCg0TerH7BolNtuNLFW4I0AVOW//W755F/yUie0XEz3QSme3oZZHuCB0djFZSw2lOmg1rq4IacfXqt9+SyYE7Ii4feR6m1RWxgDIdNS7BgTDBI8a1gHcBbJIm7MNhVd6E5vJewVBGjI5Xk3QnTEaEb1Yy7akIFpI+yrxecl5Z9Qnbxy7jl2G8eh1OjDXq546sucx4NO73tMz56TFrR8JFsjcSIvWkxCYTlgwY84VdH08BK5EoP3DFEhmFhSgdqjDhsCvpFVtXIoB7kA7aZQ2kwHxcEErFjeCR4ZQiir+egRjnROEEAb2eADa9Jib2rIQ6TXmRfCWXekfWr8Uo2fREX6YTeVBMoRibMkLzh+KFi5gc1D15E97W0RaNDkAqWyDaEI/M=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB533224.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(376014)(366016)(1800799024)(56012099006)(261021123027099003)(261021121427099003)(261009223027099003)(10067099003)(260925022911599003)(4143699003)(11063799006)(260925021911599003)(260925021311599003)(261022075727099003)(261102123227099003)(261026121527099003)(18002099003)(22082099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RWdFZEFMaU5JRzFMMVhEa1JWbEtYOGJXTVJtR0p6cit2YkVnRVlLR0ZOMDVn?=
 =?utf-8?B?OEJKRGNHUk4wY3hRY2luYVE0OE5tTXJORFdtSFJyLzFJZWk5a3ZpNkd3N1c4?=
 =?utf-8?B?L3hkTHJXNzRBeFp6bGtqNW5JbEFrMWtwMnVOVWNmVVBISFRpWlQ2REREWlQr?=
 =?utf-8?B?cnN3blpXbDJBVEFJSWxMZlYzMXpVRktOS0trMXpySXN3YUpINW5kZEJLZDd2?=
 =?utf-8?B?RWNkRmtBaGx0NmtNQVFHRUZuYlpYNFdOWCt6WnhiU0xFWFNiOXJUNkorWW9T?=
 =?utf-8?B?YnpKQ05QazVEbmswQStCdGJyZVVPRlEwVjI4MjRIQjNIL0ViZGJ0ckhBZVN6?=
 =?utf-8?B?cTRJQitLNXRieFMzT05IVEI1d1haTmlvSzE4aWZyYktDUDJEMjZlUHpzMlh3?=
 =?utf-8?B?elkyUk9sWUpDUFB3NVV3SERXUWs2Vyt0N1g4QmdySjBnRUdicUxaTThROTd4?=
 =?utf-8?B?RUt6MlFwNWlUdndkVHNBTEl2bWhVSm10YURkWmxQYVY4WEJrcS9aWG0xZnVy?=
 =?utf-8?B?dHVBQU43Y3F4NDlYQ2E0ZjJtMjJxditRL1NBTHBNOURJY1Y2V25OVXVuUXBM?=
 =?utf-8?B?aHo4YURJOFRyV1NaWDBXMGNtV2VEbW1mRGdTQWNGN2txTWNBcXNScWpZVGZN?=
 =?utf-8?B?OUN6ZTNSZ1ducjBzTElGam1FbUtxR0l1ejUwYTNjZWp5NVAvczJSNWpubjhD?=
 =?utf-8?B?bng4OXBCanhMTytXM3hmOW1GREZXMXZuUWpBbU5CM3VZZHVsa1VNV3NGRFoy?=
 =?utf-8?B?c3c0VFNSYlplWmp5K1k3UGZjNlVrZWNzbzI3RTN2ZUdtSXNXTGZ4d1hSTXdF?=
 =?utf-8?B?RHNmUzVEcHZyTmo1d245Ni9RTVFqaDBGY1FKekJFWWFsTHRaM2NIcm5kMGFX?=
 =?utf-8?B?a3VFUmNHbEhFSGkyN1hKZmxjbHlwbWVTRTNxSCtLTWc1NCtUV1JRKzJzbXI4?=
 =?utf-8?B?MVo5SnBXdWpUUnNteCsvZW04QUhrc0gyYVp1WEFmb2FIbkZ0dU1uR1ZtQ0tP?=
 =?utf-8?B?MTFWUmxxMmxza2lYblhvUm5STUZRTHRldVZEeEx2R1lGM08zcFpyMHY4VXlU?=
 =?utf-8?B?U0lhTTJYbWRYSHZYTlBEbUlFTFJzb3U0eVV6WTVzRWpNWDRBMWNXY0RlNm5C?=
 =?utf-8?B?MmtlWVhZd29rOWYvZE1CWWE5OWhOY0YzWTBuTHJra0tVMGk0bXphNWNUcTVz?=
 =?utf-8?B?a2c3UExjbFpnQkJrTU0xQU4zS1ZvUHo5SS9WeTJhZGZobE1RbGNXZThPMDU3?=
 =?utf-8?B?N2Z1RE5QcEZGS2pOanFuZDk1T28wQXMyYVVzaWdGeUs1YmRrTWw4NHA5QWdG?=
 =?utf-8?B?TDJpUndSZkFtZXZBTDUrdk1SWTErT3VPT3lQbmg0a3BtTG40YjhXRUZXa1ZK?=
 =?utf-8?B?aWpQQlpsSndYSy9hRmRKVHNIZ2hDZGpMVlA5aWprZ0xkNENsWGViU0ptQTZN?=
 =?utf-8?B?OHZWNEFkUFh1cmJGYzJOc241MEJkMHVHT2FEZUdvWGk3Yk9lREN1SXdVeFh2?=
 =?utf-8?B?eEpzNGVtRTJnL3h5Nldib1hycmN0QUk4NUN2NlhSaUxGMHJiQzYzeG5EbWR0?=
 =?utf-8?B?ZHVYSmlwdFN4bkVMdURoZ2hPKzdEMjFRTGNMckZNMnFpWm04cmVOdG9oa2tU?=
 =?utf-8?B?eDJ1SmV2Y0JwYmZVbWQvYlBVZmo4Z3c2Z0xjaDFjRlZxTFQxUFhjTStFdmhv?=
 =?utf-8?B?ZnJlV1Z4a1NiWEFsN0NTWDFWQTRsUHdWbWRRTFVTVnhoa0lERWFEWGRibDRm?=
 =?utf-8?B?RUc5emlaemZpK2lUNTNOakllVnhPdC9OOTcwNVhIOHJmZjRlZC8vRFZxL3ZO?=
 =?utf-8?B?alQ3ZWk3VktzMzdLTmFRWHFXNmdpUGpWTGhRUmlQc1I2eGo3MS9kU3FlS3pC?=
 =?utf-8?B?cjcvZE5TNVBXWGRyTnV5MnhJaHcyaE5KZkIzZUNkUkZBSzVDVEJDM1hSelBG?=
 =?utf-8?B?YnhWL21DZUFpVE1Wb0lxamhBR0pqR1pYdkF4Tm5TWDJGRXM4M2JyemlFem90?=
 =?utf-8?B?dFNQSnFrL3dxQkt0dUQ5dllxbk0wcGMwbE4vYkFmSjdzTGQyOVFTd3NFT3BV?=
 =?utf-8?B?bjdkRk81TXhZMzc2ZkhXUzZ5SzFBOUpOeTZ5aWFGUUk3b1pnU0l4UnF6UXQr?=
 =?utf-8?B?TDlzc2IyS2FCVmFWTGpiclhpSjFKREcvL21rWDAyYXp6dnNtdzVlVGJtMjk1?=
 =?utf-8?B?NlVXd284alhkN3RMTHNJQnVrSHJJYnZtQUc4cjdHV21BUVNETVFlNFROWEly?=
 =?utf-8?B?RXBqazBNZ0RtUWdtUlpDMGI1M3A0NEhjWDJtSHlKMERQZjdCUXRJTzQ2eWwx?=
 =?utf-8?B?dVREWFFQbHIwYk45UzFaK3c5MVlyRHo2NG5sTWQ5THNVY3ZGcHcyMkNuN3pV?=
 =?utf-8?Q?iT4lAz64orR9tKOE=3D?=
X-Exchange-RoutingPolicyChecked: nEbVV4F3ReFq4UjfvKBEOi0TSJDrUJO6xoGY5NiLrjX6CaFQ2LFqe8l0fGgR5A3IpUPhpN0RTyhIMgQVywp5ZQ+Zrsgrppx+8urzZ0hrFMTowOTCqMOXacxoeGdM3LtKphdMQ5IcixJkVjoFEER8ku7/GwTeNxkk/bmHDhU2UpOLaVu9kcBdc+ibMs8jH0lnan6iC9TLbd1bcSaSt/vLX8LKjrEOlWueQusNKgI7z/Cp9SWQrI1ZxGlSY8ayNha/jrQ2rUPnW505SmWxrY+kKdvqyUKlPKQTq24HIfRo/g2xjqCCD0x98SIUCN7J/2gWb0mkf3KEcXON/IZWqvtoGw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 597e64ad-6d20-4841-8afe-08df602b831d
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB533224.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 13:00:11.2870 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: ixiQf99fZpXS+RECcZ0XvcPAanLarTTfUIXJKPSMbVz3OvyT/LY4j3rAzrKyiEQ2mUTrjdefubSVYINScBywLS8lviTNWP3hJk9Hu3wZkwM=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH8PR11MB9771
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
X-Spam-Status: No, score=-18.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 9/23/2026 10:13 PM, Ville Syrjala wrote:
> From: Ville Syrjälä <ville.syrjala@linux.intel.com>
>
> Supposedly Wa_14015401596 is only relevant when using the VRR
> timing generator. intel_vrr_possible() can return true even if
> we can never use the VRR TG (eg. when always_use_vrr_tg()==false,
> and we're outside the VRR range). So we're currently enabling
> the workaround even when not strictly needed.
>
> Introduce a new helper intel_vrr_can_use_vrr_tg() which will
> actually tell us whether the VRR TG might get used (now or later).


LGTM.

This also seems to close issue: 
https://gitlab.freedesktop.org/drm/i915/kernel/-/work_items/18071

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


Regards,

Ankit


>
> Cc: Xizhe Tang <xizheTang2005@163.com>
> Cc: Ankit Nautiyal <ankit.k.nautiyal@intel.com>
> Signed-off-by: Ville Syrjälä <ville.syrjala@linux.intel.com>
> ---
>   drivers/gpu/drm/i915/display/intel_psr.c | 2 +-
>   drivers/gpu/drm/i915/display/intel_vrr.c | 8 ++++++++
>   drivers/gpu/drm/i915/display/intel_vrr.h | 1 +
>   3 files changed, 10 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
> index f1d48b69a18f..08abaa2277b0 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -1373,7 +1373,7 @@ int _intel_psr_min_set_context_latency(const struct intel_crtc_state *crtc_state
>   		return 0;
>   
>   	/* Wa_14015401596 */
> -	if (intel_vrr_possible(crtc_state) && IS_DISPLAY_VER(display, 13, 14))
> +	if (intel_vrr_can_use_vrr_tg(crtc_state) && IS_DISPLAY_VER(display, 13, 14))
>   		return 1;
>   
>   	/* Rest is for SRD_STATUS needed on LunarLake and onwards */
> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
> index d43a06907d18..bb2bfa8e76e2 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -839,6 +839,14 @@ bool intel_vrr_always_use_vrr_tg(struct intel_display *display)
>   	return false;
>   }
>   
> +bool intel_vrr_can_use_vrr_tg(const struct intel_crtc_state *crtc_state)
> +{
> +	struct intel_display *display = to_intel_display(crtc_state);
> +
> +	return intel_vrr_always_use_vrr_tg(display) ||
> +		crtc_state->vrr.in_range;
> +}
> +
>   static int intel_vrr_hw_vmin(const struct intel_crtc_state *crtc_state)
>   {
>   	struct intel_display *display = to_intel_display(crtc_state);
> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.h b/drivers/gpu/drm/i915/display/intel_vrr.h
> index 19c7990be1b2..f04e81593d99 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.h
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.h
> @@ -48,6 +48,7 @@ void intel_vrr_set_fixed_rr_timings(const struct intel_crtc_state *crtc_state,
>   void intel_vrr_dcb_reset(const struct intel_crtc_state *old_crtc_state,
>   			 struct intel_crtc *crtc);
>   bool intel_vrr_always_use_vrr_tg(struct intel_display *display);
> +bool intel_vrr_can_use_vrr_tg(const struct intel_crtc_state *crtc_state);
>   int intel_vrr_safe_window_start(const struct intel_crtc_state *crtc_state);
>   int intel_vrr_vmin_safe_window_end(const struct intel_crtc_state *crtc_state);
>   
