Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77693606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 09:27:35 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mStyJPJC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3D85810F894;
	Tue,  8 Dec 2026 09:27:30 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5814310E57A;
 Tue,  8 Dec 2026 09:27:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796722044; x=1828258044;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=Jueo9Wq562ghO4gcHwBKYIl28bV7AsCXjIKCVcBlVFw=;
 b=mStyJPJCvDfmCpb0jTpfQj04vsKOLB/ZyMulImo+j9e5/Xwvak5y0AjU
 T7cLiipnsKfM6bDtCyrEsK3xjJzP46Ls5dRdBXzpRYC/QzoGDs1clmBVA
 WjhdyybFTeFE+gVE/QY3UwFtIsekMntTVs6uxZHwvM1XqgyIa/myACv8S
 z/T9rMIOvB1ZPxv+/dcddVj7OQigrvLfSS4MPe5hvhOcJHTjY769gMlmu
 IWUU8LCOArVBqswI2nkpG+FSzuuLxc5YbgFP5XiW7GzSjS7AKJ/dDGpj0
 AUeEwy2RET5cmCB8iTokl4SH5odHZuBUN7ox27qlISVyPbp8krnmJwJAq w==;
X-CSE-ConnectionGUID: DXDxEipWToaGZft8ku05/w==
X-CSE-MsgGUID: eGW5Y/OuRNWWoFlatmvI5w==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5675327"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5675327"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:27:24 -0800
X-CSE-ConnectionGUID: ZEglG9LDSqGEnzLmPHN2dw==
X-CSE-MsgGUID: v44vgWDTQIOisz40/4SJLw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14874460"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 01:27:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:27:23 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 01:27:23 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.48) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 01:27:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=GoDBmQlAuVs7TM7BARydwzGLItBuWcDPvB5WxpKOrQtrxG8NKaGxybOPriYtelgm3o8NiYBMfg8i5kt+v6vFdVeTUFpcTdavzyKWJhaXo+36MVcQkSfSFvXGv/idDLJMqvrLiqt5DOAA+IKDGh+QqS6xIQIFMKp0MyfFMb78me9Sm2h9fkBXwxBM00N77o/d5LOCR/EVBWDaSSpEPIUCqpyFkc+grUsgmyDp3peay2WrzM5SiB7e5XvoE0yCGwn9HSYOeN1Z3mpCtrec8o8UsqkVhKIFQ7GjYcCFy9w1Uc5vIW8Mv1yiuIPaDuTH9+keXAufA1+DZQgv0KHv77OK1Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=Jueo9Wq562ghO4gcHwBKYIl28bV7AsCXjIKCVcBlVFw=;
 b=Jk+vW1mYyeHJGPRwnPMVHFOBzMYUZoBGLkIrfOpmYT1WNE3n8+sQpK34+Elx+F20kwlfsqEuk9SheK1nYuTZ575PN+TDMMbRhdkLotMy+f5eqHM98AwCjjE0vj9Hvu1GvqbEU8IvqiMzo6VYvsd/CgoBkgvweg632+Xy0HdjnfyTJm8HP99Buki9HfoTozjtf+T+TSuo/sSiOeuR91IjrrxecW7HX5g0SMPdPpX/r9B7MLwHQRrQIVnipPzd8RoYHwpaka5KEtPO4xTkeFvVoAskt86INmKAysjzAphDc8C9dWmSNKYpsRaJAtGXS4O5XClpCB562a14meBrLMM2vg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA1PR11MB7726.namprd11.prod.outlook.com
 (2603:10b6:208:3f4::20) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 09:27:15 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 09:27:15 +0000
Message-ID: <de4cec7d-94f9-4ce1-9769-8b42ff416893@intel.com>
Date: Tue, 8 Dec 2026 14:57:07 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 09/18] drm/i915/pipelock: Document pipelock
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-10-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-10-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0117.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d0::9) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA1PR11MB7726:EE_
X-MS-Office365-Filtering-Correlation-Id: e31a5347-2587-4946-f04e-08df550d7277
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261022113327099003|261026121527099003|261026140227099003|261022075727099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|11063799006|4143699003|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: UCTgD0arqTnQzEjhlmM/M0kg2PE+V10VIwaMgMiFM0ORnie+WXuNIluC8zAGMpUM0IFaFh6oku6g+Z9bgAMBKRU/oiyqIoGvLszjvvg1i1B26IK3bDGBym+bLRwwrU9JnfMjY4W3jiz4S0IxNNHObw5SN+d/hCkoOMtKK1y+sLeBGc/fVHhri0OpZ/2IyCu9ebDqe6TTANGBbdq3/8T+lzzx+n/J2FkeWwVvpITf4VS7NlxU1xR9nlc9TcsqAva4eoRaBm7OqVbH9SvCNvghN7LSnSbMJ7pnWFMiAjkRlHG4SKdk2slhrelJi0KUMO3yP5PpExRVIcacWaKIb8hajhl0iHFxQWeqRTXrW/+viP20yMjrOcGln+Hd3nCMGNdKUiBI+8JYQgd8Hp3livQQJ17Fs8wzf81cdATXIe6MhMvG9wA7759J3J6MOE/Q3Ii5bgg9NaVnhjJhHk1PCYJR7Nr7GYuw6DTrK88CW0x6Sy6bcuPApPWRz0jo7kUT9XDmkDoR+BSraYAX3CsseftKxub/L3aivu57vHmDeFtdEmyA1YdhZcLujNzGrOX3DRdpsZe5ToJj4EBMw2KHRpQrcEdPcRVpXbMXWieI38LYSZG0Fsr8giaNzTml72Fm8RqFZIuy+zO4lj97A8sxEfvY0iXmGJV6YZ+b6I+SL0Ygeg4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261022113327099003)(261026121527099003)(261026140227099003)(261022075727099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006)(4143699003)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UGcxTmtzTURZeUlpWk41d28yejlWcnFobkttK09DRkZMWnJzY29sNGRYUC8x?=
 =?utf-8?B?Q2tKV25xZHltVTVtNnR0Wk1vYVJJUXVJL1BXK2lGcTY1dHdWcGYzM2o5OGh6?=
 =?utf-8?B?ckdGQkhnaVNqUkxUc1NlU1ZabDVmNlFWVUxCQ29qTFREZkNmaXlTY0FqV1FJ?=
 =?utf-8?B?TGxIaUsvcTVpLyt5NVQ0UzBwUDZTZWpwZFFZRmRUbWk5S0JvbjRUR0NWOEth?=
 =?utf-8?B?blRBNE1xdUJkOU9saGUvc3ZnNUdTcFpaZTUrTGRBVUhwT2FJTUhPL0NUaElN?=
 =?utf-8?B?ZXdLV1lrblVkenFUWWZaaFZ5UEhaWkhLdjdsek1ROStGaDJpTU1IMk9YM0Ru?=
 =?utf-8?B?WDBQVHA2a2ZiUmZiQldlSnNLTFZhZXczMjU4cDhPeHZqWGlxVFNjOSt4M2E5?=
 =?utf-8?B?RGZNUDBubU5BelhtUFJ0ajZPaE1BNVFHeVlyQi9SZXBZeFhHQ0RjcWdGMWlt?=
 =?utf-8?B?REVPZGdHblpmQ0wrcmhtajA3S3JZS09HTDdFVUlsN1FLM0FIN1RWM29OakZU?=
 =?utf-8?B?OFg2dEljeENOVWVTcFkzeXNhblpMbXBod2VaS3NRbWpodFcvU1U1NmpOM0xs?=
 =?utf-8?B?WjNvTkFEOGQwUldHOFNUc2k1dllYbUVHNVBuZUQ4OGthTTRIUUNoamlWS2lK?=
 =?utf-8?B?K3BpdThrWXJrTUZCQU5HbW1RQmkwaUEwS3A5cS93dk1wbWZwTnUvTElGcEoz?=
 =?utf-8?B?TCtnQ0VYNTZjQWZLVUpjU3kzTjd6T0RqZ3doZTEyc0VtQ2VGMjJxNld0c3I5?=
 =?utf-8?B?WmxWMGZOSnFneHloaDJLVFdCSmtFekQvYXhURUxJaE9FeTBGbEd4c2Z0U0V3?=
 =?utf-8?B?eExCYmthbEFFN204Z2lyNzVzYW9QZi9pYjNKSzdmQW93WmRDdm43MXlOQWpY?=
 =?utf-8?B?R3BtVmQvcXc1VGdIZURKbjhWczZsbmRyRURVRmZCTUxXQ3owbVY5bU96REtC?=
 =?utf-8?B?OVJBMmtYcUdVcU11TTY5UGtnTzVzQzVTOGJxTWw0OVNYRDArWnc3YnJ2ZlNr?=
 =?utf-8?B?Y3RsOUYzSUpDVjJqKys4aWNiOVMzd2lXaEJoS1BKaHQ4U295S01YdkY2clB1?=
 =?utf-8?B?dzJuRzg5R2l5NzlvZnA1RUY1Y082aHI2RjdjQzZBRStBUzcvblFudjBPOGxQ?=
 =?utf-8?B?YjdaMytyblprUlVIWjh6RkVtS0hqVTFXci9xTWxNVndMYjNGdkExZXJNNTYr?=
 =?utf-8?B?NVNkbDlBbWxlUHZZdUN0eCtzWlFrcEE3N0hPWHZoaHdtTHl3YmtYVkxqVnlu?=
 =?utf-8?B?K3lGb3hkalMwNlRiVTdVZkhsN1VtaENpN3RGM3lPaWpQa2lIS1RRbHJMTXR6?=
 =?utf-8?B?ZFo5L3NPNWtxbktLVk8xZlVWYW83anIvKzNzYUVLL0c5emt5OHpDVTNINHRo?=
 =?utf-8?B?YnlUSUUzYkhCZXZLZ3B6VWVuMHF2dkNuc2hyRUhIVzV0RHNmdUpOdEwrMzBk?=
 =?utf-8?B?U0sycFU1QXcwUnFLSVEvQ01tc2h3WTR1OVY5ejZEeG92SWo2ZHRrZ1hiaHJ4?=
 =?utf-8?B?RTg4VmR6eVZNNklHRzB2cWFoc2RMQ2x4RU5QcVdRUEZqVUxsVC82VFJQWFFS?=
 =?utf-8?B?ZmpQT0E2b21pcjBhL3lRQXRGem9nSjFzaE96d0Nkbkg0eFpQL0RsR05PQk9T?=
 =?utf-8?B?bjZxTEZodHdZRzAzb0ZqUTF1c1FUOHkwWU8xQUliT1Y5UXVlcU85NFBjaDlT?=
 =?utf-8?B?UkoxUDU3UFJvQ0FxcW4yYnZVakoydW8yeDZzc25HeDR1bUc0NmFXemdpRzU0?=
 =?utf-8?B?aXQvdEgvRkVQZUd1YUx2cUQxRDBDcDBSK05Fc0JLKzFwTk5DU3Y1MGRFREIz?=
 =?utf-8?B?Nm80d2k3S3RvTWN2Qnp6V2VMaUJaUXZsdEV0T0VXT0dRMVlEdnlwOHQwVEdy?=
 =?utf-8?B?RURrQU1UWnRGTHZFclpFSU13M3crdFppKzB2UGJXdmlSRS9QSHlpZFpERTlC?=
 =?utf-8?B?QmtscFhCN3oyaVAySmpITWpuODJIQnM1T1dwZTI3OXhJdGRjMWx4SWRSd1BO?=
 =?utf-8?B?N3BMZTRhcFg1cEpWc3BKMVoxUlF3eU9yMlliT2s3Uk01WUlEeVpINm5ZOXlG?=
 =?utf-8?B?RGhQeWtjRlVpNDBlU3ZnSWRUb2cxdmN5bjJUNjJ4Yk5KMFpvZnpGQzJmaHJD?=
 =?utf-8?B?cXR6NkNXREkrNDNsQUN0M3I2d3VNYk9oeW94VVg1QkZGeVQ0K1pxU25KdlZh?=
 =?utf-8?B?RE5FU041T0k5NVBJcEdKdU9LdmJGVGhGZzg1bzNtMnJwa0pzRE9qNkdjV3Vt?=
 =?utf-8?B?Y2dRamN4bXZPMXVBc0xzeWN2TU45LzhET0E1Qmx0TlFvK3ptQmhCeDBuMjJM?=
 =?utf-8?B?SWVESkl1M0krZVNOVE1pNkVGTDZ2blNkWDdFSzlzQmoxcyt2bVhYUXNKanlR?=
 =?utf-8?Q?+O9W1kzKabQemY98=3D?=
X-Exchange-RoutingPolicyChecked: Vss3dDJOEP4WiKvq9edp9L4N6wfGxMqhV7QDWq2Jgvn70We7ZtxIfVo5EZu8c7AKOpPj70Ou6JtTC0EO9h5tdbDDRvteqDaRHLeL7B56HAD/53k/BqnJJ1w6heCNNU8IWT7yderNl/f8FgIix46L8rQ7HhPV9u5GOKXikAZsXZm2k5TGOiitZplDsKadVCpfVTZ1EZhoyzQOvrIdXHL0pbhkH5QVChFmeF/+ALAYQ2TA6R3ChOjsUUy9eXsH28AobopBRDPsiuDcY3JjYTRyltPnCG6oMCE47HzzF8NwRFOQvZEHp7WpmVd+jIEHEZk4HBcV8y7wapp4ksmObWCAXA==
X-MS-Exchange-CrossTenant-Network-Message-Id: e31a5347-2587-4946-f04e-08df550d7277
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 09:27:15.6513 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: nFgTekleDTW/Vvpn9wkvvKaM1y7QQRlxB4/pM5k4AIZRMQpV+MawK5GhgGD0olHYfivwKAktO5n2wpvzOrJidhBWw6JQQZXucaqD0W2rZZY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7726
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


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> Add a DOC comment to intel_pipelock.c describing what pipelock is, the
> terms used for it, and how the driver sets up a pipelock group, and add
> it to the display documentation.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
>   Documentation/gpu/intel-display/index.rst     |  1 +
>   Documentation/gpu/intel-display/pipelock.rst  |  8 ++++
>   drivers/gpu/drm/i915/display/intel_pipelock.c | 46 +++++++++++++++++++
>   3 files changed, 55 insertions(+)
>   create mode 100644 Documentation/gpu/intel-display/pipelock.rst
>
> diff --git a/Documentation/gpu/intel-display/index.rst b/Documentation/gpu/intel-display/index.rst
> index e81f49bf20df..7fcff798548a 100644
> --- a/Documentation/gpu/intel-display/index.rst
> +++ b/Documentation/gpu/intel-display/index.rst
> @@ -40,6 +40,7 @@ driver. The display driver isn't an independent driver in that sense.
>      hotplug
>      dp-link-training
>      dp-link-capabilities
> +   pipelock
>      plane
>      psr
>      snps-phy
> diff --git a/Documentation/gpu/intel-display/pipelock.rst b/Documentation/gpu/intel-display/pipelock.rst
> new file mode 100644
> index 000000000000..309cffbe6984
> --- /dev/null
> +++ b/Documentation/gpu/intel-display/pipelock.rst
> @@ -0,0 +1,8 @@
> +.. SPDX-License-Identifier: MIT
> +.. Copyright © 2026 Intel Corporation
> +
> +Transcoder Pipelock
> +===================
> +
> +.. kernel-doc:: drivers/gpu/drm/i915/display/intel_pipelock.c
> +   :doc: Transcoder Pipelock
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> index 67c643b6626c..765061638bc6 100644
> --- a/drivers/gpu/drm/i915/display/intel_pipelock.c
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -7,6 +7,52 @@
>   #include "intel_display_types.h"
>   #include "intel_pipelock.h"
>   
> +/**
> + * DOC: Transcoder Pipelock
> + *
> + * Pipelock is a local variant of Genlock. It locks the timing generators (TG)
> + * of several transcoders in the same display engine together, so that they
> + * run at the same frequency and phase. The driver uses it to keep the tiles
> + * of a tiled display in sync, in place of transcoder port sync, which is
> + * defeatured from Xe3 onwards. Pipelock is used on platforms where
> + * HAS_PIPELOCK() is true, older platforms keep using port sync.
> + *
> + * One transcoder in a group is the primary, the others are secondaries. The
> + * TG of every running transcoder sends out a frame sync event every frame,
> + * at the start of its set context latency (SCL) window, or at the start of
> + * the VRR guardband if there is no SCL window. A secondary is set up in
> + * TRANS_DDI_FUNC_CTL2 as a local genlock secondary of its primary. Once it
> + * sees a frame sync from the primary, it starts its own TG after a
> + * programmable start delay. It either syncs just once, at modeset, or on
> + * every frame, which also allows a variable refresh rate. The primary needs
> + * no programming.
> + *
> + * The driver reuses the port sync primary/secondary state of the CRTCs for
> + * the pipelock group. A group is only formed from DP SST tiles that can be
> + * locked together:

We are using this only for DP SST for now, but general rule is that 
heterogeneous interfaces cannot be pipelocked.

perhaps we can mention both that the group must be homogeneous and that 
the driver is currently using it for DP SST tiles.

In any case the doc LGTM.


Reviewed-by: Ankit Nautiyal <ankit.k.nautiyal@intel.com>


> + *
> + * - The transcoders must have the same timings, link configuration, PLL
> + *   state, bpp, SCL, VRR timings and SDPs. The VRR guardband must match too,
> + *   so the guardband of each tile is raised to the largest one in its group.
> + *
> + * - Spread spectrum clocking (SSC), PSR, panel replay, content match refresh
> + *   rate (CMRR) and DC balance can't be used on pipelocked transcoders. They
> + *   are computed before the group is known, so they are kept off for every
> + *   DP SST tile on platforms with pipelock.
> + *
> + * - DP to HDMI protocol converters retime the signal, so they can't be
> + *   locked.
> + *
> + * - Syncing every frame needs the start delay to fit in a line. If it
> + *   doesn't, the tiles only sync once, which requires a fixed refresh rate.
> + *
> + * A secondary raises no vblank interrupts until it has synced, so the
> + * primary is enabled first and the secondaries after it. On disable the
> + * secondaries still go first. A link training fallback on one tile is
> + * applied to all the tiles of the group, so that they keep the same link
> + * configuration.
> + */
> +
>   bool intel_pipelock_connector_possible(const struct intel_connector *connector)
>   {
>   	struct intel_display *display = to_intel_display(connector);
