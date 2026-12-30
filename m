Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22FC1606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 00:36:14 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lwi85R5G
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8B65310E43C;
	Wed, 30 Dec 2026 00:36:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1746F10E32E
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 00:36:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798590962; x=1830126962;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=EzhpLsBF2QkSHSmsB1jI/9fkr4mVH6M6hdAnOLT6V8Q=;
 b=lwi85R5Gav0gGVZNBctx1/jdX8TWKw/TJYwvPgttS4b6trzoF1NoCu45
 HlY8RJpGgJeZJKJaqpadKzWHWTcGbuwMb0CuVT/OV5JONNTd6dk9dqSaG
 XmC1NpybkRlJQyZs/bofDW0GfXwK/tudiH4uDBNqvxxS/zb2dPLuzrc2j
 +g97ODFnGAPNxEzbPSmiiNft6W1LJl9wDVZ6rJ3PiidpSQYXyrHGxxtGD
 W39hMYuhcThUe1tI8JAezfdy3Q8CL1hZXnqtNKjy6jfTu32SGXOKTZTwC
 /+0qXp+XGyRl4awK8REhpNxXSChiv2JAAVBi53mS0kPshWLZ0LyuIDn4v w==;
X-CSE-ConnectionGUID: OEQC9HsvQMmVhmTfEDNevQ==
X-CSE-MsgGUID: BqcAOUaKSqebTFS3ArXpbg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7529149"
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; 
   d="scan'208";a="7529149"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 16:36:02 -0800
X-CSE-ConnectionGUID: 4KxncCpwQ1+vf5l67eQhlQ==
X-CSE-MsgGUID: RQuX9wB3QwWttEPg2NL+4w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,135,1794902400"; d="scan'208";a="20875557"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 16:36:01 -0800
Received: from ORSMSX902.amr.corp.intel.com (10.22.229.24) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 16:36:00 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 16:36:00 -0800
Received: from CO1PR03CU002.outbound.protection.outlook.com (52.101.46.54) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 16:36:00 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=vl3hS9qBnI+QI+49tAp3oTIyTZ1VvchJn8MlQ0oekRPAsMKTCgjSAoc/NXy1jVz5fa+hHu/AAZFv+qz7Ew8uS7vxXOqd4blL5Pa3mca1wZ6um2csfMhGgxIx1lttumksvA8Kf6/L3gjuz71JJTlQJ9FNebF8V/mRwCl3czG3O8ecIFJi9LAgnz0i3iQr8q0iM7TAzpNo00yjcC/szSm4nBJL50qMe6ZFP5iIkN5wm320keJc4aD52UpTDC3LXrqcssUFCIIRn5DIYrpqInzciuN1cXMDtYrqaibmTbqhaLxWS0/OZWFKkSAfo5/txcilR/3AlwI+tIE2tgM/SNqIeg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=EzhpLsBF2QkSHSmsB1jI/9fkr4mVH6M6hdAnOLT6V8Q=;
 b=tNqiA5STL5XamJZQhitCVRgIXbCsfffeU5BCIxVpLYXSVe1r5eaVCwm9dzlsjCOa7uc1KhHLyOJqCQyVAFQXirr8Lg8gizijdfzibkIRcJjyl04NjOERqQNwWyDNDi6GYsD85iDIJtNIWM9NXH/ef2NDqC2OmF0iHMGQFs2rormvxTVYDWSpr8eV/T5Z6SS7fadIr794BCvHvZsXtp47vvQ79Iw5v8Co1fHQD5XVSZGpzHxeIsruUgUBveRMW0T6/sjewQiSJToPZnHC7rhoMF9USFUIzC5HkljDAT1+zr8gm9mIKmWdEmHDHq6F6Wm8KJqbUBqpCZC3Qa7HUjSeFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from CO1PR11MB4979.namprd11.prod.outlook.com (2603:10b6:303:99::16)
 by IA1PR11MB7918.namprd11.prod.outlook.com (2603:10b6:208:3ff::8)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 00:35:55 +0000
Received: from CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc]) by CO1PR11MB4979.namprd11.prod.outlook.com
 ([fe80::ed0a:e4ab:fde6:edcc%3]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 00:35:55 +0000
Message-ID: <d6e163d3-666e-4e8d-9118-2132690aaae4@intel.com>
Date: Tue, 29 Dec 2026 16:35:54 -0800
User-Agent: Mozilla Thunderbird
Subject: Re: [RFC v3 03/11] drm/xe/pf: Add sysfs controls for VF GuC log access
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>,
 <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 =?UTF-8?Q?Micha=C5=82_Winiarski?= <michal.winiarski@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-16-satyanarayana.k.v.p@intel.com>
Content-Language: en-US
From: "Ceraolo Spurio, Daniele" <daniele.ceraolospurio@intel.com>
In-Reply-To: <20261229112745.3342836-16-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: BY1P220CA0033.NAMP220.PROD.OUTLOOK.COM
 (2603:10b6:a03:4ba::8) To CO1PR11MB4979.namprd11.prod.outlook.com
 (2603:10b6:303:99::16)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: CO1PR11MB4979:EE_|IA1PR11MB7918:EE_
X-MS-Office365-Filtering-Correlation-Id: cdca3f64-cbee-42a4-5f07-08df660cdd7a
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006;
X-Microsoft-Antispam-Message-Info: 9X4iaX4DeEm2hPJn0os1pjufDijqOrLcPSeZbElj4g+T32G0ct9TTFQwzPSiP0X0ovrJawe89U/OCiOJhTayi2vcQnV7CMd0aQCf3jkhgMsn3lg5y/xK0g3kKo62c0Se7yXeFpuvQgphSoEOGsWE+2zCR2n2o0G+ALY7izLB2z0Rk5TQBhNyO5b6jmDBuubuUwKf+Kp0vtdeGtZhn2ma/qv2p1FD+RPw7LrgTjJdBiSwbhmJivlSkKnKZBIePaABXtx4y5vcqP7EbEoZ4Kr7Q1AuOI+2tWBdJpK4I5dr5a2X0C+IGwn935JN6z/mJwZdoM55CXu9gArbl7a0DTkLLIdmQDmuEUSo6f5jH7aMUURwyFWcePP7hIor/WWwvYCqZWsMCfJ0zghV8f19w3yeY5r/O4yWiprGMsyZrcZfFT9lax+QXCEoxLacUVZsk9FVEsJnP1+m62Vh0d4cp450R43RLxieLX1YynzXstJsnrnAVRfUPpYr9YCm/fXrEoPjOIDZ+onCZH81ORzWjfR3CW7aekUYwxKv6cjEW+97f6C/uxqfO73DnWFsIyBe/f8CktzYxtPXeCY7OuCjBXHI9LDMoyORLKHlrO/lS2l1gM3FesJAvwPVnCRgA6tg3in4+PkuC2Ximd4H4/uw17D/PMqU9eJx8zaApI8GFBiGJi4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:CO1PR11MB4979.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MTNRNFZLSVRPa2pEM3FZdlZOYUpJaGo5OThHSWMvamJQZjFLZURxblI0SmU0?=
 =?utf-8?B?MUg0Mzh2clpyMXFFbkFhajVhaW1KU2dXUlNTUzFlVFUremhqNVFzeWhLSVpm?=
 =?utf-8?B?cTY2cjRueW83bjg3d3V3MjFlQ1Mva2QwTG02S1hlVTZVOWtQME5pT1RpL1E3?=
 =?utf-8?B?MndNaDI3bXdSMnQ1bXhndnVGUG5wV05rNzZiY0hvbnBycDdVeDVuSit4UTVr?=
 =?utf-8?B?ZEZFWU5ncHB2Z1Bpd1BoVUprS0NZNTUvOTM5T0l4aHR2UnlHcCt2cnRtZ1BH?=
 =?utf-8?B?RXpHeVliWW5FeE94aWw1NTZtSWpLVWxTbEhFc3RNSDlNdzJTZWJXYmFCUXBm?=
 =?utf-8?B?VUxEQ1lZUm1yR0k0Q2NxazNzdEhxR2w4aVdSbndtemltK2hHSjA3bE56V3hy?=
 =?utf-8?B?NmkvT3FabUtlL2lKblVaRTI2Qmh1US9EM2VMWHloRlBFV0hnckJwZGVJcmxi?=
 =?utf-8?B?VnNvNEpFUWtCY3dzL3VDV1F4cUNTbGZTeEtST0IydEN6ZXBvU0dDNEdVSk5H?=
 =?utf-8?B?ekVLMW1wYyt5a3N6S0Rka2hLYzdia255S1pCRWxpUEJzZEErSnFRNUZrSjBq?=
 =?utf-8?B?dE10YVMxM09Vc2ZELzJCVHVnSFlxcGJpYzNoVGN5Q0hSY0ZvUkZEZ0ppRjdy?=
 =?utf-8?B?VnNKeXN1NmIwSmY4TERIR1N2bEdMTVJqRGowY0JjdkpxT1RZTjBFTytwV3ls?=
 =?utf-8?B?QnJyZnZyWFl3MHJla3Fra2ROZDdZOUlyb29kZFp3SUkvTE1NWVlweUV6UlM5?=
 =?utf-8?B?ZERNSFdETXVxSm1GOVkwQ09NTmlsb05MMGxGZ1JKa0xvaTZodzhTd2REK0xo?=
 =?utf-8?B?WGlFK21Oa0ZtVXB3NGZpakNOalBXTHJjc1dYU2JlRUFYTXd4Y1NyOU5aMFJU?=
 =?utf-8?B?MW8veVJKaW9DckRCZWozeThWTjJVZWlOWURBbUJQK2NKVkYybjgxVG1LTU1I?=
 =?utf-8?B?NWJZUWpycGNKZzQyeGZqTEN5L1dTaXdzS1hENUhNODNSTUNObkpZODlKU1ZW?=
 =?utf-8?B?dlVWdTJjRUpySzBURmcvanh6TzRBMGRLanRXQk5zL0swZTA0UUVQbDBCRnhG?=
 =?utf-8?B?UFU4eTVOaUs1enRCcnNLbnBXYlJNNThSUXVXellwRlVLbTVpMmIvMnY1R0c3?=
 =?utf-8?B?YWhCeGZPZWhGakwyRVc3UURGTmkxQi9hRVBzelR1ZGQwVVRhMjZNSXluekZG?=
 =?utf-8?B?MUdRT0Z3SkFJSXZaYnNxOFp3R1N0aUcvbTJOREx5UVhDcHM5VGxlUEpqVmc4?=
 =?utf-8?B?SmJkTXBLdkJOejlIOEFoN0tiNVhEeHVWY2NJNE1FYnZTdHRnYmxMUjVXTXF6?=
 =?utf-8?B?YU9mekcwblNydzFtN01ET0E5VjZIN0dNSjNpYm02MVhJRE1zRC9BZFIxSGIr?=
 =?utf-8?B?ZExBSnhzUERRS2xHQkZtZ2pWZENzTTZJRERybmw1ZGwzSWFHQ3d1ZFE3LzZS?=
 =?utf-8?B?d2gwQ2F4NDNMNDlEUWtUcWVKcDhBcmxzUlBneG5WWDIwaG9JbGRuNGpYRUtx?=
 =?utf-8?B?MUFVYm5KV0RBdkZzVmx3T00rQXY2bjVoRmVUditneWh4akhybWhnZGV4eTU5?=
 =?utf-8?B?VnVoMnlCRmNkWjR5VVBSeTBQZmQrWm5jaTFYbTdKMjhzbi9SNWxSS3FvbDRM?=
 =?utf-8?B?VkJjV0xPNVlDWDdQcFhjaENxTytpbmNZN2VjdjVqYjFmM3ZLN2tSUFYwTzZG?=
 =?utf-8?B?akxWYnVEKzVTbm83UXBPZTZmaEdNOGY3QmthSEJ5QTcvM28wc2hOL3VtbXhz?=
 =?utf-8?B?RGlEbHQzRXRWbzA0WmxYUGE0TmZlZXpGMWRlcXMzdWJGY25jNENNY2NhK3Fr?=
 =?utf-8?B?RnJVRDA5aG5UK2NSNzhKdy9mQkdnQStZOHFxOURyYUhjcVlNdHdVdGlqMlVK?=
 =?utf-8?B?UWVyc2JqdW5ySmtHblZqUGtLVGE1Y01HbGQvamd1QkkwMlF6QnRuM2hMRjhx?=
 =?utf-8?B?ODlpSFdQUXlkOFQxTW5MdWl2QlFVczhGYkoxQWlaVXlEc1lEdVBteXFFbzc2?=
 =?utf-8?B?ZHhmNDFzbFlySzdnUW14ZlFFOEswSkx2d25sMFJWNWtlM3RwWFBTQW9UM2gy?=
 =?utf-8?B?M2RPQzJrdU15VmZ1clJ6QnF0L3FWeEVPbTdKWXhCSmdaMndsYzVvbjdpYVRv?=
 =?utf-8?B?WUh2eEdBb29ZRGhQQWNxR1IvTVNUZ1UxRUNZQ1cydGU5TTBwMktZTU1oRDUy?=
 =?utf-8?B?ZzZnaGFTZFpzYk5YNG40VFVXMG5QQ1VEL2JZNXV6WnVmVjg2UUtoQXZ0dUdV?=
 =?utf-8?B?MGlxWU1VelBzeEZBR2kwR2VLRk5IbWNvTGhUZFQyK1BEeHVmdHpIbmpTMUtL?=
 =?utf-8?B?ajRUNldBcFc2TDB4UEVTY1d0ZlJqMFQ5YnM0eDREbEtQcS8vdWt5cllQcmhH?=
 =?utf-8?Q?HRIOM8CnFrM4/W7Y=3D?=
X-Exchange-RoutingPolicyChecked: fcOw3Pz8KcCjDy2CxMl//0mInyBZm6m0yScANS0taHf+C3dfDajZWSFqDlALpoQ//cXVnxLGsdus2eiPjBBXLaRfG8UHjaLHsoxeAei1c6dwR7SeZZInm6xsdZ5wDqimJnQ8cwsr15ohrv6fO/2ob84LSuSO+iI78/HxL6FjX5NL++i4utYWfYmdIE1oLZtmZGKpkDl2Wb+HtPM6NlTVjo7Pd/2BfcOfpHQdHbp8hYS+W7rI8z79wQ9U1JysCmm+YnTOgYT49JOCqksIZ0noJG4E/kao/K1gPQPZFLrr0TMU90noo96NmuqKAzNiFZP6cot8eiY6WjCG/Y2MwofG/g==
X-MS-Exchange-CrossTenant-Network-Message-Id: cdca3f64-cbee-42a4-5f07-08df660cdd7a
X-MS-Exchange-CrossTenant-AuthSource: CO1PR11MB4979.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 00:35:55.3182 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fTwHOxi191Lpfah0GHM5RHb9wsMJIZwfC1dmTGXr5OQxI/I/pbdvTVB8KROGGq//DTsiMWRGSJb3MRRKo8fKhP4JEt+ow6QDOWprO88rdQI=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7918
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



On 12/29/2026 3:27 AM, Satyanarayana K V P wrote:
> Allow PF administrators to enable or disable GuC log access for
> individual VFs or all VFs through sriov_admin sysfs.
>
> The VF GuC log access can be configured with
> echo <0/1> | sudo tee
> /sys/class/drm/<card>/device/sriov_admin/<vf>/profile/vf_debug_log
>
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
> V2 -> V3:
> - Squashed 3 commits (Daniele, Sashiko)
> - Fixed review comments (Daniele, Sashiko).
>
> V1 -> V2:
> - Simplied helper function.
> ---
>   .../ABI/testing/sysfs-driver-intel-xe-sriov   | 34 +++++++
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 75 ++++++++++++++-
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  4 +
>   .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |  2 +
>   drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h   |  7 ++
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 92 +++++++++++++++++++
>   drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  4 +
>   drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        | 30 ++++++
>   8 files changed, 247 insertions(+), 1 deletion(-)
>
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> index 1d6eaff6882f..6a5430d411d0 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> @@ -160,6 +160,40 @@ Description:
>   			-EIO if FW refuses to change the provisioning.
>   
>   
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/vf_debug_log
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/vf_debug_log
> +Date:		January 2027
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		These attributes control whether a VF can access its own GuC log.

This is still incorrect, because the VF will be able to access the 
global GuC log. I see there is now extra text below that clarifies that, 
but IMO we should fix this statement as well.

> +		They are visible only when all GTs support VF GuC logging.
> +
> +		This could give a VF access to information about other VFs and that

typo: the "that" at the end of the line seems unneeded.

Daniele

> +		it should therefore only be used in controlled environments. Access
> +		is disabled by default. This setting does not enable debug state
> +		capture.
> +
> +		profile/vf_debug_log: (RW) unsigned integer
> +			Enable or disable GuC log access for this VF. Reads return
> +			0 or 1, or fail with -EUCLEAN if the GTs disagree. Non-zero
> +			inputs are treated as enable. This attribute is not available
> +			for the PF.
> +
> +		.bulk_profile/vf_debug_log: (WO) unsigned integer
> +			Enable or disable GuC log access for all VFs. Non-zero inputs
> +			are treated as enable.
> +
> +		Writes accept unsigned integer values and may fail with:
> +			-EACCES if VFs are already running.
> +			-EINVAL if the value is malformed,
> +			-EIO if FW refuses the change.
> +
> +		If a write fails, changes already applied to other GTs or VFs
> +		are not rolled back. Releasing the VF configuration disables
> +		log access.
> +
> +
>   What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/stop
>   Date:		October 2025
>   KernelVersion:	6.19
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index 2841fb96ecfb..bf9273bde93c 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -370,6 +370,13 @@ static u32 encode_config(struct xe_gt *gt, u32 *cfg, const struct xe_gt_sriov_co
>   	MAKE_XE_GUC_KLV_THRESHOLDS_SET(encode_threshold_config);
>   #undef encode_threshold_config
>   
> +	if (xe_gt_sriov_pf_debug_log_supported(gt)) {
> +		if (config->debug_log) {
> +			cfg[n++] = PREP_GUC_KLV_TAG(VF_CFG_GUC_LOG_ENABLE);
> +			cfg[n++] = 1;
> +		}
> +	}
> +
>   	return n;
>   }
>   
> @@ -2886,6 +2893,63 @@ int xe_gt_sriov_pf_config_set_fair_sched_locked(struct xe_gt *gt, unsigned int n
>   	return result;
>   }
>   
> +/**
> + * xe_gt_sriov_pf_config_set_debug_log_locked - Set GuC log access for a VF.
> + * @gt: the PF GT, with the master mutex held
> + * @vfid: the VF identifier (not PFID)
> + * @enable: whether to allow access
> + *
> + * If VFs are already enabled, debug_log can't be enabled or disabled.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable)
> +{
> +	struct xe_gt_sriov_config *config = pf_pick_vf_config(gt, vfid);
> +	struct xe_device *xe = gt_to_xe(gt);
> +	int err;
> +
> +	xe_gt_assert(gt, IS_SRIOV_PF(xe));
> +
> +	if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +		return -EOPNOTSUPP;
> +
> +	if (xe_sriov_pf_num_vfs(xe)) {
> +		xe_gt_sriov_err(gt, "VFs are already running. So, debug log can't be %s\n",
> +				str_enabled_disabled(enable));
> +		return -EACCES;
> +	}
> +
> +	err = pf_push_vf_cfg_u32(gt, vfid, GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY, enable);
> +	if (!err) {
> +		config->debug_log = enable;
> +		xe_gt_sriov_notice(gt, "VF%u: debug guc log feature %s\n", vfid,
> +				   str_enabled_disabled(enable));
> +	} else {
> +		xe_gt_sriov_err(gt, "VF%u: Failed to %s the debug GuC log feature\n", vfid,
> +				str_enable_disable(enable));
> +	}
> +
> +	return err;
> +}
> +
> +/**
> + * xe_gt_sriov_pf_config_get_debug_log_locked() - Get provisioned GuC log access for a VF.
> + * @gt: the PF GT, with the master mutex held
> + * @vfid: the VF identifier (not PFID)
> + *
> + * Return: true if GuC log access is enabled.
> + */
> +bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid)
> +{
> +	return pf_pick_vf_config(gt, vfid)->debug_log;
> +}
> +
> +static void pf_reset_debug_log(struct xe_gt *gt, unsigned int vfid)
> +{
> +	pf_pick_vf_config(gt, vfid)->debug_log = false;
> +}
> +
>   static int pf_provision_threshold(struct xe_gt *gt, unsigned int vfid,
>   				  enum xe_guc_klv_threshold_index index, u32 value)
>   {
> @@ -2993,6 +3057,7 @@ static void pf_release_vf_config(struct xe_gt *gt, unsigned int vfid)
>   	pf_release_config_dbs(gt, config);
>   	pf_reset_config_sched(gt, config);
>   	pf_reset_config_thresholds(gt, config);
> +	pf_reset_debug_log(gt, vfid);
>   }
>   
>   /**
> @@ -3181,7 +3246,8 @@ static int pf_validate_vf_config(struct xe_gt *gt, unsigned int vfid)
>   	}
>   
>   	/* also check optional EQ/PT/PRIO */
> -	valid_any = valid_any || pf_non_default_sched(gt, vfid);
> +	valid_any = valid_any || pf_non_default_sched(gt, vfid) ||
> +		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
>   
>   	return valid_all ? 0 : valid_any ? -ENOKEY : -ENODATA;
>   }
> @@ -3281,6 +3347,13 @@ static int pf_restore_vf_config_klv(struct xe_gt *gt, unsigned int vfid,
>   			return -EBADMSG;
>   		return pf_provision_preempt_timeout(gt, vfid, value[0]);
>   
> +	case GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY:
> +		if (len != GUC_KLV_VF_CFG_GUC_LOG_ENABLE_LEN || value[0] > 1)
> +			return -EBADMSG;
> +		if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +			return -EKEYREJECTED;
> +		return xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, value[0]);
> +
>   	/* auto-generate case statements */
>   #define define_threshold_key_to_provision_case(TAG, NAME, VER...)			\
>   	case MAKE_GUC_KLV_VF_CFG_THRESHOLD_KEY(TAG):					\
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> index 1e9d8c65531b..c037aaf79531 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> @@ -87,6 +87,10 @@ u32 xe_gt_sriov_pf_config_get_sched_priority(struct xe_gt *gt, unsigned int vfid
>   int xe_gt_sriov_pf_config_set_sched_priority(struct xe_gt *gt, unsigned int vfid, u32 priority);
>   int xe_gt_sriov_pf_config_set_sched_priority_locked(struct xe_gt *gt, unsigned int vfid,
>   						    u32 priority);
> +
> +int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable);
> +bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid);
> +
>   void xe_gt_sriov_pf_config_force_sched_priority_locked(struct xe_gt *gt, u32 priority);
>   
>   u32 xe_gt_sriov_pf_config_get_threshold(struct xe_gt *gt, unsigned int vfid,
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> index 75a48d0fa859..642a37d52084 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> @@ -38,6 +38,8 @@ struct xe_gt_sriov_config {
>   	u32 sched_priority;
>   	/** @thresholds: GuC thresholds for adverse events notifications. */
>   	u32 thresholds[XE_GUC_KLV_NUM_THRESHOLDS];
> +	/** @debug_log: Whether GuC log access is enabled for this VF. */
> +	bool debug_log;
>   };
>   
>   /**
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> index 6af219d93c3b..b705465e6c0c 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> @@ -7,6 +7,7 @@
>   #define _XE_GT_SRIOV_PF_HELPERS_H_
>   
>   #include "xe_gt_types.h"
> +#include "xe_guc.h"
>   #include "xe_sriov_pf_helpers.h"
>   
>   /**
> @@ -32,4 +33,10 @@ static inline struct mutex *xe_gt_sriov_pf_master_mutex(struct xe_gt *gt)
>   	return xe_sriov_pf_master_mutex(gt_to_xe(gt));
>   }
>   
> +static inline bool xe_gt_sriov_pf_debug_log_supported(struct xe_gt *gt)
> +{
> +	return GRAPHICS_VER(gt_to_xe(gt)) >= 35 &&
> +		GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 85, 0);
> +}
> +
>   #endif
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index f83a428d0480..90c38f8a2615 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -886,3 +886,95 @@ int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid,
>   	*size = total;
>   	return 0;
>   }
> +
> +static int pf_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, bool enable)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	int result = 0;
> +	int err;
> +
> +	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
> +
> +	for_each_gt(gt, xe, id) {
> +		err = xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, enable);
> +		result = result ?: err;
> +	}
> +
> +	return result;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_bulk_apply_debug_log() - Set GuC log access for all VFs.
> + * @xe: the PF device
> + * @enable: whether to allow access
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable)
> +{
> +	unsigned int totalvfs = xe_sriov_pf_get_totalvfs(xe);
> +	unsigned int n;
> +	int err;
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	for (n = 1; n <= totalvfs; n++) {
> +		err = pf_apply_vf_debug_log(xe, VFID(n), !!enable);
> +		if (err)
> +			return err;
> +	}
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_sriov_pf_provision_apply_vf_debug_log() - Set GuC log access for one VF.
> + * @xe: the PF device
> + * @vfid: the VF identifier
> + * @enable: whether to allow access
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe,
> +					     unsigned int vfid, u32 enable)
> +{
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	return pf_apply_vf_debug_log(xe, vfid, enable);
> +}
> +
> +/**
> + * xe_sriov_pf_provision_query_vf_debug_log() - Query a VF's provisioned
> + * GuC log access.
> + * @xe: the PF device
> + * @vfid: the VF identifier
> + * @enable: returns whether access is allowed on all GTs
> + *
> + * Return: 0 on success, -EUCLEAN if GTs disagree, or -ENODATA if there
> + * are no GTs.
> + */
> +int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe,
> +					     unsigned int vfid, u32 *enable)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	int count = 0;
> +	bool value;
> +
> +	xe_assert(xe, IS_SRIOV_PF(xe));
> +
> +	guard(mutex)(xe_sriov_pf_master_mutex(xe));
> +
> +	for_each_gt(gt, xe, id) {
> +		value = xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
> +		if (!count++)
> +			*enable = value;
> +		else if (value != *enable)
> +			return pf_report_unclean(gt, vfid, "GuC log access", value, *enable);
> +	}
> +
> +	return count ? 0 : -ENODATA;
> +}
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> index 5d59d2740454..8e08c02caba3 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.h
> @@ -36,6 +36,10 @@ int xe_sriov_pf_reprovision_default(struct xe_device *xe);
>   int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode);
>   int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active);
>   
> +int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable);
> +int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 enable);
> +int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 *enable);
> +
>   /**
>    * xe_sriov_pf_provision_set_custom_mode() - Change VFs provision mode to custom.
>    * @xe: the PF &xe_device
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> index ffc3447fc8d7..9494a5547907 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> @@ -10,6 +10,7 @@
>   
>   #include "xe_assert.h"
>   #include "xe_device.h"
> +#include "xe_gt_sriov_pf_helpers.h"
>   #include "xe_pci_sriov.h"
>   #include "xe_pm.h"
>   #include "xe_sriov.h"
> @@ -46,6 +47,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>    *     │   ├── exec_quantum_ms
>    *     │   ├── preempt_timeout_us
>    *     │   ├── sched_priority
> + *     │   ├── vf_debug_log
>    *     │   └── vram_quota
>    *     ├── pf/
>    *     │   ├── ...
> @@ -62,6 +64,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>    *     │       ├── exec_quantum_ms
>    *     │       ├── preempt_timeout_us
>    *     │       ├── sched_priority
> + *     │       ├── vf_debug_log
>    *     │       └── vram_quota
>    *     ├── vf2/
>    *     :
> @@ -136,6 +139,7 @@ static XE_SRIOV_DEV_ATTR_WO(NAME)
>   DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u32);
>   DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt, u32);
>   DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
> +DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_log, u32);
>   
>   static const char * const sched_priority_names[] = {
>   	[GUC_SCHED_PRIORITY_LOW] = "low",
> @@ -181,11 +185,27 @@ static ssize_t xe_sriov_dev_attr_sched_priority_store(struct xe_device *xe,
>   
>   static XE_SRIOV_DEV_ATTR_WO(sched_priority);
>   
> +static bool vf_debug_log_supported(struct xe_device *xe)
> +{
> +	struct xe_gt *gt;
> +	unsigned int id;
> +	bool found = false;
> +
> +	for_each_gt(gt, xe, id) {
> +		if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +			return false;
> +		found = true;
> +	}
> +
> +	return found;
> +}
> +
>   static struct attribute *bulk_profile_dev_attrs[] = {
>   	&xe_sriov_dev_attr_exec_quantum_ms.attr,
>   	&xe_sriov_dev_attr_preempt_timeout_us.attr,
>   	&xe_sriov_dev_attr_sched_priority.attr,
>   	&xe_sriov_dev_attr_vram_quota.attr,
> +	&xe_sriov_dev_attr_vf_debug_log.attr,
>   	NULL
>   };
>   
> @@ -198,6 +218,10 @@ static umode_t profile_dev_attr_is_visible(struct kobject *kobj,
>   	    !xe_device_has_lmtt(vkobj->xe))
>   		return 0;
>   
> +	if (attr == &xe_sriov_dev_attr_vf_debug_log.attr &&
> +	    !vf_debug_log_supported(vkobj->xe))
> +		return 0;
> +
>   	return attr->mode;
>   }
>   
> @@ -247,6 +271,7 @@ static XE_SRIOV_VF_ATTR(NAME)
>   DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(exec_quantum_ms, eq, u32, "%u\n");
>   DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(preempt_timeout_us, pt, u32, "%u\n");
>   DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vram_quota, vram, u64, "%llu\n");
> +DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vf_debug_log, debug_log, u32, "%u\n");
>   
>   static ssize_t xe_sriov_vf_attr_sched_priority_show(struct xe_device *xe, unsigned int vfid,
>   						    char *buf)
> @@ -294,6 +319,7 @@ static struct attribute *profile_vf_attrs[] = {
>   	&xe_sriov_vf_attr_preempt_timeout_us.attr,
>   	&xe_sriov_vf_attr_sched_priority.attr,
>   	&xe_sriov_vf_attr_vram_quota.attr,
> +	&xe_sriov_vf_attr_vf_debug_log.attr,
>   	NULL
>   };
>   
> @@ -313,6 +339,10 @@ static umode_t profile_vf_attr_is_visible(struct kobject *kobj,
>   			return attr->mode & 0444;
>   	}
>   
> +	if (attr == &xe_sriov_vf_attr_vf_debug_log.attr &&
> +	    (vkobj->vfid == PFID || !vf_debug_log_supported(vkobj->xe)))
> +		return 0;
> +
>   	return attr->mode;
>   }
>   

