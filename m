Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BBB0606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 06:35:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KVlG7OAo
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EEAA110EACD;
	Tue, 29 Dec 2026 06:35:07 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7072E10E6DF;
 Tue, 29 Dec 2026 06:35:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798526102; x=1830062102;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=alVH+iYSXOU0mGjHaPxG7mETR7JfO5S2MtCPXJiIB7s=;
 b=KVlG7OAoQq9msD9IaUrqah/GRcDUsfFmvGIhR4zh46lEyCAWDTmVNRSW
 L63FGHi8MjYUpEVepzcPlxuWJn/I/egrXBCd1rUmdbyJLRHwObnGu6EHh
 G1SClEnUcKtnaA8am5cN0HDtxeMTAdqTFPgyk2IHv3JIkvoWGrSuuHeZh
 hkGPngIlZphFSEChGMmQY76lNsKanHomP2scfd/77RC2J+M7amPEaPXKZ
 9tGyVia+ZcLvWey8BA+E5/swz87foDbRkbK3cO1R10uFu2vOGw/uEzfs9
 BTnIDyJy51Blbhe3dFj1OJ2/SpRCl/nrOxb8tedYAQAiTbuDj9DXyOf/E Q==;
X-CSE-ConnectionGUID: 97d8JyVKSB6x642BHw2epA==
X-CSE-MsgGUID: eAHrzkf3R8i2xOQ+fbgGwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7312282"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7312282"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:35:02 -0800
X-CSE-ConnectionGUID: 99AwKsUqRsWpswZ7uG1r5A==
X-CSE-MsgGUID: 1yimukpoSIa9iAk8QdZMLQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; d="scan'208";a="20682257"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 28 Dec 2026 22:35:01 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:35:00 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 28 Dec 2026 22:35:00 -0800
Received: from DM5PR21CU001.outbound.protection.outlook.com (52.101.62.14) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 28 Dec 2026 22:35:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GRwl53wQcNlU4nq9HBTkh5p4OcbPy1Ya5ICD/1z3/i1XrfrychVwr1E5fIf0K8bu39iTLu4ZR6IKIy1F5727WkB1gKfPBjqiF765CnMAAJ+PqIg2t+csjD8Y5SeNOSN3X9X8XoM3UY7w2dm0ubFKOOoDyf3IgSzj+qScO3hEZdhXZogUabF2c+onATTr5p4z6F9nFKro+eNNxqJbS09sLer+vlcnNlp4eBOXJyPUS6Rvqs+1wKfWgzc0tw0xOtWyryMZXnd3pYu7Y1cPnCZF/lSxod/lIrnI7C5VMPTPbBd/Bj5neAdKqYF/G5uE5xRacBq3CfgLvKw6RckIKCa+GQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=alVH+iYSXOU0mGjHaPxG7mETR7JfO5S2MtCPXJiIB7s=;
 b=gwnuANY3V+iADaLtsKqeiuurF/tRnhNSgT9ZBtq8KbC+lL0Rpd7jmWqhGDN48zQKgdaVTmp+MURZaos/WXxbjANAOrMmBTFix1KLEbODxJ9N0H6RblsnJ0alnEhss4d5VuDEf0rj9vizmWL72ZzMgBRvql5Lei0EJUUEZqTcwex1hwLegY30QbJre6zjCKzwwrnVcAOII/OPNuQOl6bt/Qa87zQ9Z5tyQoRg4iZMQfGSetpHnhX0CICusT/gmaUvLYhG35xJXFtFR2Xaf+pqZSWFVD4qG0l5k3IomRmV/7iwjBz3nvLkkXICIHOmqif0TfvARqKiVAWQyt7rFZvDmw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by CY8PR11MB6892.namprd11.prod.outlook.com
 (2603:10b6:930:5b::8) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.7; Tue, 29 Dec
 2026 06:34:58 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 06:34:58 +0000
Message-ID: <29f59058-f3d5-4981-9cb0-33e66fcc8d01@intel.com>
Date: Tue, 29 Dec 2026 12:04:50 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 15/16] drm/i915/display: Enable Wa_14027342164 on Xe3p
To: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
References: <20261214093829.2227331-1-chaitanya.kumar.borah@intel.com>
 <20261214093829.2227331-16-chaitanya.kumar.borah@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261214093829.2227331-16-chaitanya.kumar.borah@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5PR01CA0162.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:1cf::17) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|CY8PR11MB6892:EE_
X-MS-Office365-Filtering-Correlation-Id: 9a2f9c24-c518-401f-cd62-08df6575dbc1
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|261223233116899003|23010399003|1800799024|366016|376014|22082099003|18002099003|10067099003|260925022911599003|260925021311599003|260925021911599003|261026121527099003|261028144727099003|261009223027099003|261102123227099003|261021121427099003|261022105027099003|261022075727099003|261026140227099003|261021123027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: 0nnef1cekTlsGpZiKUJkXBR5Vrn4qFnrsXgrOkz7l05Xk8dcRWWjInULJjMHIEN8NsI40ECbM0IFUStCS7VwgtZaltDa699bg4C+tS/ru1f2uFfYDmuC03g+Z7dXbr4gYZEPYkxtV9nBAvN+MUiJEgCi6GOYtXjhHm0KbuKQWemtwlTcU4L5anxQI6+MgwUhrK2RoPbtnL1vVrQN0NbA2S/oYMVifJ7I8uhKmbYs6wpwvyaVWb7qi8B/pqRRk8/JHndf+q0xi0KMKxirWnnyrRVW7gCH1/r8IN1kcKcxDECirCGzaEPkMCQfHMYza5C0YjvNTRhgs1tfHaaKQzUnb6MRQyscvl1ZnNp4F//dpLFzWXDARuwGS9yVH+u4wBwNjdLF/tZ4S01fd1fOnc5DU16grgokImpJe6smewmo9dh9Af4TWcYsdQMHrNDv0oqyaCqs6TEAGdb8M5g8YmybuxPIwnBo9EKyJbDkFfo/InHVGoWOdWV1gywnRSf9AD3dtrWA+3+vN3djm/xE9x6RkfDgj2gdqUrDy3neMJwLTasxw1EZX6uT/tGGOu7zFIpK1N+3teWBgat0Ow/C2ZkLa8dO2oCps2PIXV8i3BEWS8t05EUMeUB8Jn2HAd0wMgebUQo9T8C+kflD8/rcg2PjsQ==
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(261223233116899003)(23010399003)(1800799024)(366016)(376014)(22082099003)(18002099003)(10067099003)(260925022911599003)(260925021311599003)(260925021911599003)(261026121527099003)(261028144727099003)(261009223027099003)(261102123227099003)(261021121427099003)(261022105027099003)(261022075727099003)(261026140227099003)(261021123027099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MDdFREwxUVM2ZFJFTFYxS3FmbjhSWmtSYjdxRXBUZ0VMM1FJMlV6czRjbzZS?=
 =?utf-8?B?TjNxVS9leE5GTlFkMVVmQnNMQ0lZSnM4MzBISDQ3V21jNDlWOTl2VzBnY2Q2?=
 =?utf-8?B?R1JoUmNXQ0o3TWF0eWFtZ0YyYzZScnJ2MitJb245c3pyam9NWFZzcjlBcVpS?=
 =?utf-8?B?OFhrTXVOTCtVaHVhaVc4ckwySlFFZTFaaElqU2NETHBOQmI3THE5OFlRRTdo?=
 =?utf-8?B?alk3MVdHdHJKcWt2QWdZWTBHOVNxZVRWeFpnVkZUakFkUGVRSGlwOE40SDZl?=
 =?utf-8?B?YkJKaCtxMm9UNlI1TFZITEdHcmd5Z0c3cjRMbHU3TlhXUm9TL2UzME1oWjg3?=
 =?utf-8?B?ZzF2dWJuRTZlSVBkTy94VSt1L2VnKysxTlpmajdPZEJVcjlZV2hUY0hZekZv?=
 =?utf-8?B?WUhOdG4xV09wbUlOTlJKeVZVUGtJalI1MVJMeVZGd2VjRjFlL0hpSDhBaCtx?=
 =?utf-8?B?ZEdaelQ5eElyU2Z0M091SGFvZEhxbkdjUmtDRnJLRzRWNTY5bkR5b1VUYnZn?=
 =?utf-8?B?dVQ3TXpFVzZtT3lSK044aisxVm1qZ25nNVBNUlVYS2RkTG5veWdTM0crdVNx?=
 =?utf-8?B?c3lKZkU5UVZwbjdRL0hVaFMrWVEwM0RWMkFIOXVzT0czakxIVTY3S0FDYUlV?=
 =?utf-8?B?K3NvNVhLNXcxY2dCZUdpK1JSYjBPYWp0L25Xa2U4SGVOQUUremFOL3REZnRu?=
 =?utf-8?B?UWJHRm4vM1JDZzhzNVpOaFk4RDYyM3hxMVZXMTFNbEV1dkI1T2FTMHNxRC9v?=
 =?utf-8?B?Y1JkY3RVNGsxbFdoaUxOMFMzYXZubzlxQkNTYTF6YUphU1lmbkNnMGQrTkZo?=
 =?utf-8?B?TEJ2QWw2cWNpWjU1SEFuNDZlSmN1amtLZ3JWRmVmSFppQ0VjYWJpazlhdVlm?=
 =?utf-8?B?Z2s2d05VUEIvMHlyQ3FIeGl1UW9LbVMrbVlKaTZtenBCbEVlNGcxZDNBUFhv?=
 =?utf-8?B?bFdGWjMxOGIrL0xpZmkrY2JMK0h3VmxrODV0ZFZ1b3kvb1NvVnFMRGUwbTFI?=
 =?utf-8?B?Z3hoZ1RseGcvQW1McnlZNGpOMm9JNlZHOEpoZW1JdHhXbEo0R3BQUU1DbkVs?=
 =?utf-8?B?WmlQZWNEaHVlZThqSnl5MzRRbEVVTW9iL3h1WEVGYjkyVElGT2Y0TFVEWUpI?=
 =?utf-8?B?UTA3c1I0OXE3NllsaHU1TjVNWnpaUGlsY2pHb2NjYjZEckJ0REQ1MnJpNEhm?=
 =?utf-8?B?UUdpSU93Umo1TC85bkM3RFFMaGNQWThyUDlBWWZlckhFRGRlN3dlNCtPRkZp?=
 =?utf-8?B?cHZ3cjdZTWtpR1gzQ21ZblpyODc4bjRudiszRzFFTUF4bkl6ay9TTTkwclFT?=
 =?utf-8?B?N3lTTjJVTVFVNGh2cVhJVjV2TWk0ak5GVUZwcFlZSGl0d3JqMGJVb2lxamQz?=
 =?utf-8?B?ajhqSWhaOUsxZHVoS3ViWTdJdjcxa0x5N0hIQmNIYlNvTkhReUVNd29WVTVM?=
 =?utf-8?B?N3NwMjNRVlRHaWJQMUdkNlBaRFZIbzM2OENKaStSWGJsQkxvZ1VESmpHaW1J?=
 =?utf-8?B?WWlZbldGUUI1T1Rwako0aXA3KzVhVWljUWV1aDN2RW05bWJDOFdqTjFEM0k4?=
 =?utf-8?B?bmQvQ1Rlb3JjcUN3WjNsbWtZSEdqdi9DOU5MVGU5WER5ajJTbnZaVnpmUTVB?=
 =?utf-8?B?b0ZVUTkvdzRMRS9VYy9iYW1FTDVtWVM5M0RkL3JscUE2TEtxNmZVVmJrQ2ha?=
 =?utf-8?B?WUh1L2pVTklvV3gvTENSSFJZMkdMeGhGQWc2RW9kM0gyT0l4cU01RFJNZytI?=
 =?utf-8?B?VzUwZlc5VVQ2dlNBdW5vd3pRSGVPTktCb3lvUWZoWHVzNFI1TWp5WkxnM3BY?=
 =?utf-8?B?WjFDdGExQWt1NWx0Q3hzVHM5by9GRGdmQjNKWHRycnpnU1RzMlBSNWI3Y21j?=
 =?utf-8?B?NHBBMTFuN0ZhQUtCOUMwOHh2SXNLUzJmdUEvdEY2NnBaOTl1Y2hvMVVtNzJa?=
 =?utf-8?B?L0FvVjhuMjdSeW05dFNKcWV6QzU1bW1ZWU9aZ3BraTc0dTNpT1lsMjhDNXo2?=
 =?utf-8?B?SUJaSnVXQnlXUitZZGY1Tk5rcUl1VkptNzZXTElXTVRsV25nMTJsdmpUWk13?=
 =?utf-8?B?UWo1dmlvemc2UnpPUUg5S1ltdFNmUDc2M0pVaXY3NmdSYVg4dnBrSlVSQllG?=
 =?utf-8?B?ekFYQU12Unh4UE8vdjZodGM0TzVyQkhwR3djd1djRG44Q1Z6aWNQMjA1Qk91?=
 =?utf-8?B?SUFHTmNNOHpySThLbzN2ME9UTVpRZkt5eE13SkVvUXNjdkJ2TDFPU2o5Y0M5?=
 =?utf-8?B?aThubFJ0eUVHZVJKbE84THhLZTViL3kwOFU1RmRwaXlzckVNdkplSktJWWJ1?=
 =?utf-8?B?dkx1UHAycnpoK2dHdjQraTd6RDVvSC9DM1Rsdkc1MDBDNUE5NVY5YlBzL0JJ?=
 =?utf-8?Q?jdRSZ9YLAZRRvexI=3D?=
X-Exchange-RoutingPolicyChecked: hkY7yqrX/MBxZNAUxrJBciCQKRffrJQA9c8KwxT4JAcM8C+Z4WABIsHWUQ6K3dYky8u7MjYiss6g8eQ/lfKxr+FLfMA+AmOb39Ql+O2d/EFoLP2RIsqURSZsgDveytWShW7IMrIPYFsFE5pS6dGnX7dReydOTnsI632ITNzznctgHJcjULi0IcOv5/uDiEN9dJnmRrXJ5+Hxak9d1uN11Rl4oalPEE7vEGFrndG8sM1cqsNQTJe7Jq+FufjuTBwWkYBKpZRSmiqt6K+ASi2skOabpWtWuwt0OCiqdouiSn8l96wWMtMA4BEbkgWTMRCz3j6/INmLbrbmynshsJJZkw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 9a2f9c24-c518-401f-cd62-08df6575dbc1
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 06:34:58.2968 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: QJJ3ujZI7NyUVRE0wfpS4GH9tEhYsLJWxPPGsZKmsWdFEo4hWvOgTGcQit08wvooDpGCLNeSi5OYVAlXrWADfjyr6iz5N1Nuqdr3+dQdXD8=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CY8PR11MB6892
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
X-Spam-Status: No, score=-18.7 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 3:08 PM, Chaitanya Kumar Borah wrote:
> Enable the MSA placement Data M/N workaround on Xe3p for 8b/10b SST
> streams with audio.
>
> Exclude eDP from the WA. The WA doesn't account for eDP specifics today:
> the link configuration may be fixed, with DSC the compressed bpp isn't
> lowered and with MSO the link is split into segments. eDP panels
> generally don't support audio, so excluding eDP shouldn't leave any
> affected configurations unhandled. Bspec doesn't exclude eDP, so this is
> a deliberate deviation.
>
> While at it, group the cases of the WAs applying to the same display
> version 35 condition under a single return statement.
>
> Bspec: 68922
> Signed-off-by: Chaitanya Kumar Borah <chaitanya.kumar.borah@intel.com>

Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> ---
>   .../gpu/drm/i915/display/intel_display_wa.c   |  2 +-
>   .../gpu/drm/i915/display/intel_display_wa.h   |  1 +
>   drivers/gpu/drm/i915/display/intel_dp.c       | 19 +++++++++++++++++--
>   3 files changed, 19 insertions(+), 3 deletions(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_display_wa.c b/drivers/gpu/drm/i915/display/intel_display_wa.c
> index cc0b28d524f6..6bffb55ec682 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_wa.c
> +++ b/drivers/gpu/drm/i915/display/intel_display_wa.c
> @@ -114,8 +114,8 @@ bool __intel_display_wa(struct intel_display *display, enum intel_display_wa wa,
>   	case INTEL_DISPLAY_WA_14022081154:
>   		return DISPLAY_VER(display) == 30;
>   	case INTEL_DISPLAY_WA_14025769978:
> -		return DISPLAY_VER(display) == 35;
>   	case INTEL_DISPLAY_WA_14026643300:
> +	case INTEL_DISPLAY_WA_14027342164:
>   		return DISPLAY_VER(display) == 35;
>   	case INTEL_DISPLAY_WA_15013987218:
>   		return DISPLAY_VER(display) == 20;
> diff --git a/drivers/gpu/drm/i915/display/intel_display_wa.h b/drivers/gpu/drm/i915/display/intel_display_wa.h
> index 2086c7da710d..378468517a38 100644
> --- a/drivers/gpu/drm/i915/display/intel_display_wa.h
> +++ b/drivers/gpu/drm/i915/display/intel_display_wa.h
> @@ -38,6 +38,7 @@ enum intel_display_wa {
>   	INTEL_DISPLAY_WA_14022081154,
>   	INTEL_DISPLAY_WA_14025769978,
>   	INTEL_DISPLAY_WA_14026643300,
> +	INTEL_DISPLAY_WA_14027342164,
>   	INTEL_DISPLAY_WA_15013987218,
>   	INTEL_DISPLAY_WA_15018326506,
>   	INTEL_DISPLAY_WA_16011181250,
> diff --git a/drivers/gpu/drm/i915/display/intel_dp.c b/drivers/gpu/drm/i915/display/intel_dp.c
> index 639420569927..1a9a4dec0e95 100644
> --- a/drivers/gpu/drm/i915/display/intel_dp.c
> +++ b/drivers/gpu/drm/i915/display/intel_dp.c
> @@ -1866,8 +1866,23 @@ int intel_dp_msa_wa_compute_m_n(const struct intel_crtc_state *crtc_state,
>   static bool intel_dp_msa_wa_needed(struct intel_dp *intel_dp, bool is_mst,
>   				   int link_rate)
>   {
> -	/* Wa_14027342164: Enabled by a follow-up change. */
> -	return false;
> +	struct intel_display *display = to_intel_display(intel_dp);
> +
> +	if (!intel_display_wa(display, INTEL_DISPLAY_WA_14027342164))
> +		return false;
> +
> +	/*
> +	 * The WA doesn't account for eDP specifics today: the link
> +	 * configuration may be fixed, with DSC the compressed bpp isn't
> +	 * lowered and with MSO the link is split into segments. eDP panels
> +	 * generally don't support audio, so excluding eDP shouldn't leave any
> +	 * affected configurations unhandled.
> +	 */
> +	if (intel_dp_is_edp(intel_dp))
> +		return false;
> +
> +	/* The WA applies only to 8b/10b SST */
> +	return !is_mst && !drm_dp_is_uhbr_rate(link_rate);
>   }
>   
>   static bool intel_dp_msa_wa_link_config_valid(struct intel_dp *intel_dp,
