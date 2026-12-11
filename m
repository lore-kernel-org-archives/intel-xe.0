Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 181E2606A329
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 10:02:51 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U0eaybpo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D13DB1132B3;
	Fri, 11 Dec 2026 10:02:45 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id C68B61132B3
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 10:02:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796983360; x=1828519360;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=Gr+BJ/r6mBPL2bEmeKmhnwCoenh2BJhE8fqES4/zyww=;
 b=U0eaybpoT7pJgOMAMcFST+3IfZBDZ6td/qYtMx2j/ypg6Fjo1UBvp1wQ
 43C4/dF7v0YL8RDwJvp6/UuT5WGaVbgVSVPD92BTAno1/C5UB5dqNUjyg
 pHaL7Umv35Oq9j3VtmPmTjDrT+vKn+Urd5mTLmIzmnrBHnmwf2oz/qbvV
 oFceWwqpMfC5E1z3fIHtbSRx0RvqNHnxzzKQGKELRA7aCSwZPOvuasnyt
 jgdKVB4HlgnY6AptEWv2B+AfLCTk36P/YQvsrtN1+4tw/bVkgytxhCHzc
 zU49xa0b0BhvF7HuzYaFbiphHAD0UZ7JQqs3U43EQXokh6c2m6jOhivr/ w==;
X-CSE-ConnectionGUID: 5465qIy4TDaZnxa5Rlg8TQ==
X-CSE-MsgGUID: 5QCyftPtSi6Amei9J/LoMg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5917512"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5917512"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:02:11 -0800
X-CSE-ConnectionGUID: 9U61Jn9US/+hgNoS+eMhew==
X-CSE-MsgGUID: tgkIY3AYRAuY1RMvKCMbfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16010497"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa001.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 02:02:11 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 02:02:10 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 02:02:10 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.19) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 02:02:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IQdlA+Wd9WHB0zhfxzir0N3LQWyPqANWfQ7el0gQxAZprZYy4X5pf2hq5X+ofymq15YRTy6Y/r6+w5WrxvpX8ZfH5hY717HllEbE+qCZks6g47zvJIbDMKuupxzLXexG4FfEZM7uq0iOIyO3J28xrbSI5BtQb0gM+yBNK13eVsGBaOsx/BF7jGIeE0TXMYIOikY1EKQk0hwu2z1FZMp9w2gV+sF9bcNlxNA4yvEZPD/yO6udSLFAW5WE8QXplw4Xwz9XuUtTxZv2kehoS3+kPz7o7rKyXeclmkAa6OnjbKsK49Me20NC3/X498Z2MV7fWaM8JNBk5EYBXsqvIElkVQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Gr+BJ/r6mBPL2bEmeKmhnwCoenh2BJhE8fqES4/zyww=;
 b=UbtDe7FmPzxnbe3xal2qrmolR1tL1L/d1u7SgJimsRo/kZ6jJDRW1q/d7kGvE67UZfCANepBfdrkdDh3zCacWzm9oYtzFKyEQsU8aUo3k70f3cEdZt+Tw0U1kaY1m33BMD/dXtIqeTYoOWqQNd4YStxuO0Y6sd252oqOmVqHoOr3clQn5sX2US8Uc2fbpoHrFdy2AGLMz167THdqRHC5w7U78vNRKSFbINRyQtPkpzg44+Ze7K8oXfldciJ1nZpuTH+CsB8HzMa6p7h2mGhckaerprynfGghukoxZ9ht7TO6ns99L5wQP4WMQx2NbJ4dkkz9WWp23S1y6ZLmc7gQBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DS6PR11MB087165.namprd11.prod.outlook.com (2603:10b6:8:4c4::7)
 by SAWPR11MB9899.namprd11.prod.outlook.com (2603:10b6:806:54e::11)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 10:02:09 +0000
Received: from DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f]) by DS6PR11MB087165.namprd11.prod.outlook.com
 ([fe80::4223:7b03:1329:265f%6]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 10:02:09 +0000
Message-ID: <1c4191ae-7bad-4537-801b-1f5f4637bb1c@intel.com>
Date: Fri, 11 Dec 2026 15:31:59 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v8 1/2] drm/xe/ras: Wedge device if page offline list is
 full during offlining
To: "Mallesh, Koujalagi" <mallesh.koujalagi@intel.com>,
 <intel-xe@lists.freedesktop.org>, <riana.tauro@intel.com>,
 <anshuman.gupta@intel.com>, <aravind.iddamsetty@linux.intel.com>,
 <badal.nilawar@intel.com>, <raag.jadav@intel.com>, <rodrigo.vivi@intel.com>
References: <20261211085131.2869788-4-soham.purkait@intel.com>
 <20261211085131.2869788-5-soham.purkait@intel.com>
 <0553cba4-e8b5-46b4-bbad-2b953dad2ec8@intel.com>
Content-Language: en-US
From: "Purkait, Soham" <soham.purkait@intel.com>
In-Reply-To: <0553cba4-e8b5-46b4-bbad-2b953dad2ec8@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0285.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:221::8) To DS6PR11MB087165.namprd11.prod.outlook.com
 (2603:10b6:8:4c4::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DS6PR11MB087165:EE_|SAWPR11MB9899:EE_
X-MS-Office365-Filtering-Correlation-Id: 3a43254b-4128-494e-273d-08df576dd180
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|11063799006|4143699003|6133799003|261009223027099003;
X-Microsoft-Antispam-Message-Info: GNmuScmc5ZS80wFIUvZqIU5CnbRJ4ReW5W9BlfTPY6PGX2o3S03n1+H9HDyHhREJpclj1W/nt0xoZiwLNEgYptD8PBqhMCUxC+uHGXNekY8vEiK5gC1Eb8/PcgH/CAygp4NL+RVjER5PbmdQJVbio5HIno4eCXqepJkun8qFkkX0BHz5RrwZJXhoCqIzx39kUuFZuDGcLY7SmhU8h3vGi5mktJPHKh396ZVWSLDSOjpRf7B4iXtrsU8h/BEWoqgAcuKV5SZvYiZy8YaNSKuMeK9d6ONrCD/ea6BaUqRv6w7J2nel37Rc2Sqi15tNCZy9Tz7cnsZYfftvJTzOXqitHPP6DwtbYV1IEVfR7jpM3l8PGdLyKk7jMSSfS3EeIuyqB695c8qt+d1H3bA9dVmVWpdSz92Q0HfZu+Ub73/+r7kNTmauDxUsLc+9LXMGcjt/AQDbIqyJK0GodnoT0hhBBDwXN0DoVLr1F8hsRR3ND+uHnAe/ZMeYvYzk/5hBedNHQTNjYpWbBbk1j8/Z4EbnJZfnJHqTwGnSd/9YOy3BiCfkZ3OPZeHAIUfsKZdiL8vyo6v7mDKfVPJD58yHND6cIoiYKJjVcdwYTwvl3d+99EBQCjvh2u7ZugrGlgIBLlk1TmznoCKiKv7Gr5RU+c+wlqWH19ZT+O9tRkYIOAu5CIo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DS6PR11MB087165.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(11063799006)(4143699003)(6133799003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SHExaUhKSzZxY09nSFNCS3pzZDJRQUZFbFhKSXB3TGkreFovY09BQlVGMmJI?=
 =?utf-8?B?MjM1OWxMdlphcWQ1Nm12S01RZ0lyeHNYZ0F1cmMvQXNnQmk0VE12UTZtMnZP?=
 =?utf-8?B?Z2NJd0MxOWpIUUltYzZrTndldlNyVUhnS2F6VWdrSTA5eDNLRWtMR2FhVHJX?=
 =?utf-8?B?bVhQRm0yV25sRmU4bXloYndxVXkzcmpPSTVLUnoyMldyN3U5SE1EWDBjMmpv?=
 =?utf-8?B?VTY1N0ZaNG1PcVRqTzRBRUMreHZQWnBsQzlJdGp6VzZkNjFydzN4Lzh3WXdU?=
 =?utf-8?B?bWdiQUdFckN6MjZKVGNtZzFJR0pzbTBCcjRxQ3NCNDlPcEZFbDFqZEhocDNZ?=
 =?utf-8?B?Nm1GZkR1MkNRWVFJT3VzdmZHcFdsbk56dGltTWZuNVNpY0lVSUFSVitRRjFE?=
 =?utf-8?B?T3FoU1Fmd1h3bjlVdStqRFh1TWpoK2ZhcVpNaUladWcweGQrZU94djZXTzJm?=
 =?utf-8?B?STdoWXNJZEs4Wnl5ODN3NGljQ2xLTUhYS3VmMUhjQlpRWE00dzZELzZrTGdh?=
 =?utf-8?B?ditTeUFlWUFxUStiRHhWTmJwa1ViZktCTFErdUVQVnZwZDRReEN0WllOQ3FM?=
 =?utf-8?B?Y1NuZU9SaDBzNC9EU2haOEtVZXgyK0dGWCtuU3BscTdFa3RFWjhQRFJmV3c0?=
 =?utf-8?B?YlBmbG82SFJ5bGREU29vZDREV3NWYTJhRUJkSlAxeFFoUG5lTjlKYlRGMEJO?=
 =?utf-8?B?UzM2NHpJVFk3c2JsbWIxUnZaMURZZFcxRmd0QzNqVzFReXErdFdzWWVaeFF4?=
 =?utf-8?B?WU41RENtWTlMTitjWThjWlkrNm0xNDkybTNvd1VvY2dPVlVIcHBZZXpwNXN3?=
 =?utf-8?B?bytMZ2NGNTg4Wkh0c2dteWsrZUg2U1I4enZXTXlRS2s1RUlrMjF3RUE2c3Vv?=
 =?utf-8?B?MVpZWWl0NG5hemk2ZEdYRzNNOG1tVkpYMmFRSmNvUHFkMU1GNVhZTHF4Ri9m?=
 =?utf-8?B?NVVqSnRHaU90UGF2MFFGREU1RG1LdWNQenA3NEQ3am5mOUxVeEorRHdjeTdY?=
 =?utf-8?B?Q010M2QwMDJ4dGNxK3hhNHZTZ0x2cElndG1DVC9qU3ZKTzM0Qm5oZ2NraUth?=
 =?utf-8?B?U0o5YjdwT1p0QVN4OEtkMk9ZZkc0SmxxMFZOdFpBNHVNZHQybGNBWFJJYmN0?=
 =?utf-8?B?WUJyOWtFOWV1eGZiNHR0MGpyRjBZS29GdEwwaWJWaW05eXB0OUFGb1BRMWts?=
 =?utf-8?B?ZVYrTkpwU2RwMnJYUFpLUVV1K2hQTWdxNWdjeWZnZ2hqRWJYMGZKQk9YOFl3?=
 =?utf-8?B?SHZEdHc4akJJREU3TllrN2FwK2svVjJTcXZqMlduay9UOGVCRHhUeTU5eHNL?=
 =?utf-8?B?UXJYS2VuUjZibXYxWnJUNDh2T1lQa1o0czc4dUxIM3V2U3ZlMURubHRMUEJv?=
 =?utf-8?B?L0VLY0ZLTkZVVU1HSVZLcGQxR0VkcWRTbTZncEN3d2o0RWErbi92VEo5SnVM?=
 =?utf-8?B?eUk2QndlWVloRlV1dVhuUVFFMjJKSmdWa2hKRnZ3VWlGUXFwL3VRYk53MzQ3?=
 =?utf-8?B?Y2Yrd3dDSEI1SnhMK3JXK3UvRVJaYldqc1lEWUtrWmpaQTVGZHE0SWphaWF6?=
 =?utf-8?B?YXFuRnlPZi9XVVhlbnczYlJiWDJjTWlPREFQRzBiTjRzeis1aFFJMk53djhS?=
 =?utf-8?B?eFp4eVo5VG91UlorVzc0bWZyV2tEblA5NlpNdlp5cTQ4akVBOS9sMXRHVkJB?=
 =?utf-8?B?eVdFb3BVMkZuV1NtOVdzemtmK3FGN2xtNWZTVEJidzg2YWFsbmFlK0xlTUxZ?=
 =?utf-8?B?T0RIRUJjaWE3NWZSSVNOUFBTOEV5OVcwQ3VieWpPalhibytHeVFGcmdkeUY5?=
 =?utf-8?B?b1N5aFc5aUxqVUF2eWVPWXF6S2drenl4UVd4a2FJVkNDUWdHN2UxU2d0YVVU?=
 =?utf-8?B?UFRFMnRlRStIT0d1eW1YVG5KMGRCN1l1RHBMcWdVRmRwSHRPTCs2STA4eWFv?=
 =?utf-8?B?OTVESTczUTZYTXJzMGxtai94V2NvK3V5cHF5NjllbVhmbTlZYWRqUXRiY3lH?=
 =?utf-8?B?TUNsbE5XNHB4LzNUN0ZZUVZLR1ozZDlZTnBQVldvUXBOdFFHa09GOWlOYWU2?=
 =?utf-8?B?WjFxV2ZSSFFyZUNEdkNLOEE4RjlEbTMxVWZ5UURpeFhTV2crMWFUaXE4VHpp?=
 =?utf-8?B?d2pBaXd2V1Z6KzAzZFhJbEVxcGJ3WnpPb2xEQ2NBdGttTS9ya2lHUXZqUkpM?=
 =?utf-8?B?ZXFUY0M4Ynk4RTRhQ1lobS81TFdxTU1LdTJpU3lxNlFva3NaWXU4ZnhEcVRa?=
 =?utf-8?B?enlrNWFBcVMvSUpsZ2ZYODlmWktwOFJEL2tyMlVjUnFwNUMxZU5IbTRhbXdw?=
 =?utf-8?B?d3Ztc0YrdWdYU3UxSjlKTWY0SVpHcXVSemZvSGhYeVAxRVFuYzZzQT09?=
X-Exchange-RoutingPolicyChecked: M6OyrQZHmlqb2ytNS2yA9YkhHQnp0wmLet/ryNkIh2PYWHTx81iGeq3P/6aIMxexU79c9Nyf9gWnV2+Z1dM1IRm8hdMjS/PhYh+pWI9+87hGKc/E6krJrwghVqavgsYBPV21wAFUWRTaiTLlND/oz3SlhhWQvS3htkNB1bzYrHMUlaKCEI48uN+2NfWt820lYnPE1rpH0srcMtXG5ZQgCdzCBTprMItYQ1Zvqph78ScIssikljTtkyt78FIyjavXHEHOLv797bg6H9yFTqVwdjEoBmUBc+xpbMNxearDqTZjiYAAtvl0jT3apDlxiXTq/jtEQ3QOjP7qduV0ZDAwQw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3a43254b-4128-494e-273d-08df576dd180
X-MS-Exchange-CrossTenant-AuthSource: DS6PR11MB087165.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 10:02:09.1023 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4j83sc66AtMCyQGEUn1X+vuRHBY5KvBZw1AIfQhqz6P7tx3uZfKS/Q5gjTAEMsLvWBCs+CnhCDZZSzHp0IKX0g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SAWPR11MB9899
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
X-Spam-Status: No, score=-18.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11-12-2026 14:48, Mallesh, Koujalagi wrote:
>
> On 11-12-2026 02:21 pm, Soham Purkait wrote:
>> When a page offline request is sent to the firmware, it response with
>> INSUFFICIENT_RESOURCES if its offline list in flash is full and 
>> cannot hold
>> any more pages.
>>
>> Wedge the device with an unknown recovery method in this case, as
>> manual intervention is required.
>>
>> Signed-off-by: Soham Purkait <soham.purkait@intel.com>
>> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
>> ---
>> v1:
>>   - Add consistent dmesg. (Riana)
>> v2:
>>   - Rebased.
>>   - Use INSUFFICIENT_RESOURCES(0x05) as responce.
>> v3:
>>   - Handle Wedge in handle_device_memory_errors. (Rodrigo)
>> v4:
>>   - Use sw sigid (SYSCTRL).
>> ---
>> ---
>>   drivers/gpu/drm/xe/xe_ras.c | 8 ++++++++
>>   1 file changed, 8 insertions(+)
>>
>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>> index 1f41481274f8..372bbc3ec08f 100644
>> --- a/drivers/gpu/drm/xe/xe_ras.c
>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>> @@ -692,6 +692,14 @@ static u8 handle_device_memory_errors(struct 
>> xe_device *xe, struct xe_ras_error_
>>                   DEVICE_MEMORY, &arr->counter, sizeof(arr->counter),
>>                   "Double-bit ECC error detected at sw address 
>> 0x%llx\n",
>>                   info->sw_address);
>> +        /*
>> +         * Wedge the device with UNKNOWN method in case of page 
>> offline list full.
>> +         */
>> +        if (ret == -ENOSPC) {
>> +            xe_log_err(xe, SYSCTRL, ret, "page offline list is 
>> full\n");
>
> hmm, if Hardware CPER is emitted here why we need to emit software 
> CPER as well?
This is to be consistent with the probe path as the same being used over 
there as well.
>
> In Hardware CPER, only we need to handle text message like
>
> const char *msg = (ret == -ENOSPC) ? "page offline list is full, sw 
> address failed 0x%llx\n": "Double-bit ECC error detected at sw address 
> 0x%llx\n"
>
> Any better solution welcome!
>
>> +            xe_wedge_declare(xe, 0);
> nit: Please pass DRM_WEDGE_RECOVERY_NONE.
Defined macros are for defined methods, which is the opposite of 'unknown'.
drm_dev_wedged_event() doc already explains this.

cc: raag.jadav@intel.com

Regards,
Soham

>> +            return XE_RAS_RECOVERY_ACTION_DISCONNECT;
>> +        }
>>           /*
>>            * Wedge the device with a bus reset for errors that 
>> require SBR to recover.
>>            * TODO: Trigger SBR using pci_reset_bus
