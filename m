Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 84102606A687
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 08:40:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIIiqkMW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 48CEA10E514;
	Tue,  8 Dec 2026 08:40:22 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 47C0010E514;
 Tue,  8 Dec 2026 08:40:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796719217; x=1828255217;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=5RrKmtNhdQQw45opXFR9G9S3yl/3VM+Ip3HJSKIN3EM=;
 b=NIIiqkMWJJWaMuyiRxlg+1zDhiJjUmwP1el6tuTfmbc+E8RIOrX56d4k
 2Fzr2dnEvYjcexZJGloISDr2fiHdGeNC59D3pyyvqzBMbvd8uKawzKhlC
 K/8vU52PU5brEgdd51pyov7xGVduSLsUtFDOtZAE8KWmv6W3oR6X+49pF
 lnzc1uATvRUE4dAAJfx9o1aE7dXhNKAdyUKuN1sv+lUtaP9dyzNZpv9zF
 AFP6Nw7QeQ5Kv7SsGtaqnIcQpvMRYWwlxPNoBO71mRZjvo4fC05NZJJfj
 4UuRFmYVqYFmhoMr9yHevfYzCJI47Uk5kylLGJKzNLekJpaPp+3hiGAqj w==;
X-CSE-ConnectionGUID: QJ75IFfQRk27WP1OxwgCZw==
X-CSE-MsgGUID: ML7zX21ZSimFnQV3OpZNHQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="408246"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="408246"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:40:16 -0800
X-CSE-ConnectionGUID: 0+chIhxhSsmbcG8iRpYlLA==
X-CSE-MsgGUID: e4k4RiEPSVK0msyHUAgFQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15520391"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 00:40:16 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 00:40:15 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 00:40:15 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.59)
 by edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 00:40:14 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=wfFxNbjXekHMiOGfUbk8yoqkL1/46ZzXXp8R3BwSuMquXjHIn6Y7Wg5EPvmznjD/BiNzRux5fhCqS2SXM6jccrQcMI71MfYKVrfuqHujrJ5Q9aiNQGhrf8L90qmFXZGahMERfC9uCPLrHwFOrwZmBtgh8Uc5AkpRMDZcbtw1+5yhP4HpPRaNfjYnUwU8dQnRDdnikOhZwkknImvp10UhiKeqTec3A7rT+mZ5oHIqpuHzKNmZqIBYr9/Fd+JhWV2HuV3itEDjd6a99cfwq/KagxRh1r51UedJX/yUvYik1gs45s27PZoFbYKgH41j+P6kBd6PjOIzjuq6CnJ1WzrdUA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=eRM+6vjl7dSq26+Plg3CHY034GP3wEVHNxXuOguunpM=;
 b=xefFLR7aRLa1eOA1jtELdXTcC9htLhamGKIZSMGzXHaI0epWCXVPM1LXuderWB4h/Q5EpS+33USlFvaQpZJTSt7T3HOvB0euTe5KFUeHLFLG3OIT4qB5hCOorQV+KrtP8NIa/qQxhkxAqcH71FMXgaSaH0HLOEgLFCg45GmeIJtiIedscEHO+NeHMd8ltWNk80Dpcbhgu4S5K0ROL9w61pJY1q/3mRjmSnUfb07XP/tnHWgrVmz6vVPhW3q8xg+rpLrmvlT19eDjJGTfYN5nkjj5bYnKWgeqV3GBNcDKwNNfiiQnM+a6R6o/SiQGH+8MY5SqgiEzqjCHyCWTMRPrcA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by IA3PPF884B2C11A.namprd11.prod.outlook.com
 (2603:10b6:20f:fc04::ca) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 8 Dec
 2026 08:40:13 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 08:40:13 +0000
Message-ID: <d621b94e-5e20-468e-b839-610f30d6a03b@intel.com>
Date: Tue, 8 Dec 2026 14:10:05 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 07/18] drm/i915/display: Read out and verify pipelock
 state
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-8-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-8-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: MA5P287CA0238.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1b1::11) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|IA3PPF884B2C11A:EE_
X-MS-Office365-Filtering-Correlation-Id: 36106bec-0137-47af-079f-08df5506e025
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261102123227099003|261028144727099003|261022105027099003|261022075727099003|261021123027099003|261026121527099003|261026140227099003|261021121427099003|261009223027099003|11063799006|4143699003|6133799003;
X-Microsoft-Antispam-Message-Info: SjXDrrHh8HdeeLabQ2HA3sJLuwJT3FRCWQz/xnl/0nMYCabRFlG3HcYYqMLjt5P0AIVNY5i3xwDDY6PYDURcG1nhbtvUCF0wpBSmcWOFR5PjsTXAlSzuFDkaNBPnmtehI1J1nrg1W0hgG698HlGmtrzYePBL0Gria05EZc7kxs0Eoe78EcT1WZk/LmyL4y5vYQXY6DcoFZmy64ozzPt7rfcnUIlPqoBl16NbQrB/aAuUMEr2dfMay14AFS3wn975SelT+gKL8BOY51ZW1Y0UJ+jBxRw6WnssLD/XJYJHEVwRKZeWLIGdI4uNTPbl3pJKHNu2O4Iead7RBnz+wFWI/b6aLTaEJ6knpI+Knu50I7NlipbNj/KmFB/bGUZLZNvQ0iBGktPQ+aKFzhgdtxlxDQLBruaxewBqMPohUXvVvO0rRdWTXh6bmeZBdYucf7wf0cDDrucyfOj7fhnNerfwdBY/2zb9xZPS1k7GpBNudtlYwr33736dBaSIBuynSY+WQUOhcb/KabhKmW21IiqoTyf+Yibipp3eGvkYrxrFyCVGYy4tv9M6mAxyakxkBXJ4OyugFH2R0GxggF/KUvo4DmXAdPIX5xf8CMx06rDRlm9rn8X6JQDN3onRNZcGDEyZlH9yzyoEwwtfVkErqEGeIfkw0y14HozxiFH1qkh+sao=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261028144727099003)(261022105027099003)(261022075727099003)(261021123027099003)(261026121527099003)(261026140227099003)(261021121427099003)(261009223027099003)(11063799006)(4143699003)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Yk4xVGxHV09uU1hOVG15YjhmZk4yZmhidkJRNzcxNzQrQWZObnIyZVNKWVhY?=
 =?utf-8?B?QSsvWlJHUHIvNlZWZGZjSW54Z0psQmplM3hWZ3krdmNYYzZ3S3QyN2tld0RS?=
 =?utf-8?B?MGtYNFV6MitPaTc1YjQ3bUxVUUdoQWF5akJNV2VkZGl5TDRHYWF2VnlSdk1C?=
 =?utf-8?B?NTljQWROQ3o1dHhWQzRSM0JRdlU5dzEwU2pWZmlyOWRIUVY4UExmYkFEQWht?=
 =?utf-8?B?VmRKRGcrYWg1UDRXQ2huTndLczZQZzBKUTAxSWJSbDN4eFVFS0NBSFVvakJE?=
 =?utf-8?B?Tk1aNmFxMWVjMlQ0SVoweXdGRHdkbWhHRjNNdHNnWUhpQTIrQjVxYW0yUnNU?=
 =?utf-8?B?UmhPMGkzdk0wazU4YzhRWEt4Q0NBdU11elQ5aUgrbmludHM3cEprYk9pNU9n?=
 =?utf-8?B?YUlKZFlnQWNOQmRNRmRiTlFxdjBTRTdFek1PMWx1bnVmS2FYUFBiUmg3aXRs?=
 =?utf-8?B?L2VJQmZvN3RpdXdRR1Nycnl6b3NQdDNLOXh2ZENGRWRpclNWZ2VGL2pQU2Z6?=
 =?utf-8?B?NEg3TjJqcnVpOTNnclJWYk15SFhDYWlHUHdTdUh3Z01rMkw3Nm9xT0hqZTJ3?=
 =?utf-8?B?UkMwdkNNK2tDblByaXVHOXpDVG5wT1U3TWRTUElmTUxuZDN0bU5xdXVaVTRL?=
 =?utf-8?B?RDBVMm53Wlpja3JmcDhhUmE2WjRlNmpkd0xjUjNxU0d5QkduTWllamJHaWJw?=
 =?utf-8?B?YVcxUlJxb2NXUmZoOFh2aFBxL1h4ZGdFY1pRNU9BMmx5bHkvVnJocUVMYS92?=
 =?utf-8?B?Yk9JS2phZC83Rk14MENzVnZUT1pWVlozOFM3OE4xTFZQTjAxVlZBR013OEhv?=
 =?utf-8?B?cTIrVlQwbHB4ZWovUituelpRTkNIbjNwK1VOZnRoRHU0L1F5Zi9aWms3K0RO?=
 =?utf-8?B?dXZMd0FScDFtcWllViszN2E5V2YyZmp4TDE3U3UzWWhLbDVrbHFSd1N6WDFK?=
 =?utf-8?B?ZHpoQkJtKzNWa1psbDdCZWlVQU9qbXRjK0FsKy81N0VCL3poanRZaWpWOE10?=
 =?utf-8?B?WHdwOFJydTdOV3FWUnl1RWNhTVVEckZJOXoxVzFyei92NGRWei82Y1JjYmRL?=
 =?utf-8?B?UUM4ekIwS1V3NlV3U0xrdGlNVTNSZ3ZWdktyZVN1blBSZGk1VURQUmdlN3FZ?=
 =?utf-8?B?TDNrOEE2ZnltSGFmMzZhdTFJSFU4ZW11TlZrSXVuc3BvSlZ3TTVOSGlaZm5R?=
 =?utf-8?B?c0RNekYzMStkRVM2MENxVzFRaVZHWDZLSEZsbjM5U296cGlKVVlmTElhbmxZ?=
 =?utf-8?B?cndpMFpFc2tKdmNrUFFwdVE5Mmt1NUNSTjVjS1dpL3R1MUFaalZQQlkwTlZh?=
 =?utf-8?B?Tnlick1KbkdFK05iVUREcGFaUUgrZVlScmVCS0hTYjcxdjkzelJSeE9FYkF5?=
 =?utf-8?B?Y2FmUG0zdC81UE15a245N0lwbXRHanVsYjlscy90NTZBYmJlWDlXeDlTVGlC?=
 =?utf-8?B?REExcU9SdWtleis0SmhOUlA1QnNHRHZ0WjlHRXY5Rm5YNmJLNytSekZOZ2kz?=
 =?utf-8?B?TFRsTEt2TmJUN0NRRkc5eUN1YmFVRjgzd3ovYlVFSVdTS3dxaWpSQkxwTmxD?=
 =?utf-8?B?YlR5THozeDhyL1RMRmUrMjVManM0NGxiTFduVTNXWFFlb2YrN1lNNGpsUjhy?=
 =?utf-8?B?d2RPVmpSclNOem1IV3p2eUJMNG1EcHZPRkpsL0ZmUHg0Y2VMMzdLL0ErU0hL?=
 =?utf-8?B?SGNIU2l5RFlUYncvZTBHc24xUk8rSWFGRVdZc0xOeEYrWmQzZ2FLeEw1MG9H?=
 =?utf-8?B?bnlJeEpXTW9jOGIvYUJpSXJUeU4vM2RybE1xcG92bU1HUlJYOGJDZ3FoYnNX?=
 =?utf-8?B?QitmVU01UUNTNzl5SmgwK1dEZ1lCS1I4VW1XQzM4MitwQ3hFQjFmTFBMTE9z?=
 =?utf-8?B?OFUrUGprajlDMWNhSkJLQ1NrYTNTWG5MZTNPOFhhcE0rYkllWVZCckhIei8w?=
 =?utf-8?B?WGdMTlpvMmlnN2s2eUFlSGpIK0xIMHZSMzZVQmJEMVR6cVFkMUorT2RHbklx?=
 =?utf-8?B?aS80QWo3ZVNyVVkrekFjMnd5SHJMTDBMaDhFNUZpWWltMDVMZFNVdUVTRitn?=
 =?utf-8?B?dE9BdVhRZkhhZ2lKaGF1UHJSbEo2UWZWUjN6K3k5RzZQRUVwRCtwY0E3THdt?=
 =?utf-8?B?ZkFrMjRHMUhPUEpSU090ZDFwYWVNU2VLdU0raXNRdWRYd1BNamJiSEhvTlVU?=
 =?utf-8?B?MEdvd1BoQ1dxSGJVL2wxUEZCNHV1SEZNZEpoYWRXZ0E3VFZPQ0JRSm44MlZx?=
 =?utf-8?B?ZVd6aitSVThmVkg3Z2l6TWdQVEYrdmREam9aSGNZQTdBVmdsWDY3bFBDUUh2?=
 =?utf-8?B?dlJ0dEl0WnRyOS9vMDV6S2IxOWJTNGg3NVpCRVh5bmQzWndtMXVTMCtSU0hL?=
 =?utf-8?Q?A6tQ8tlLTi18lgng=3D?=
X-Exchange-RoutingPolicyChecked: Y/jBiiBhKAi0fj0zHrvG9WxUXChCoPa/1qhXeozvpdA+j7Glh9Oj3FmpOj+Oro1+8Q03UXk4JsSPrfQGIoBEdYoJ5xoJHXg6buSzUhNHCqwcGjcIySpmDJelwCiKTTTWeSKQj49uqdgGh5beJteWLNjFLpuJ6cmF3KywWcM8e/QJ7CRnjrEAvkxBtwxbNbve4Xp5e4ykIRk8RnbcvOjUm2b2mNogI+7wkOAsb+BjShBnr6h2fZiUQFNbgVV3vubCpDtreBTLpvueD8odZY8RJEQO83i1yRmF/5GC/wNBPec+MjU2J4+vXs9wYe0VJcazVMB9efPiHOa6w52iggu+dA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 36106bec-0137-47af-079f-08df5506e025
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 08:40:13.1708 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: NJdui0bB3w0crbk1z6Fl7zmjIQd1xOInwy1XZITl9WlfzPLNpwiu46e2L5GoiJ/GL4pJrjJvcBR+2e+rTwGkbaLQhQugMNsJ72FFcwmZsKU=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PPF884B2C11A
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
> Read back the pipelock secondary config from TRANS_DDI_FUNC_CTL2 and
> add it to the state checker and the crtc state dump.
>
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
>   .../drm/i915/display/intel_crtc_state_dump.c  |  5 +++++
>   drivers/gpu/drm/i915/display/intel_ddi.c      | 20 ++++++++++++++++++-
>   drivers/gpu/drm/i915/display/intel_display.c  |  2 ++
>   3 files changed, 26 insertions(+), 1 deletion(-)
>
> diff --git a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> index 89103a298bae..e52fc317ad25 100644
> --- a/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> +++ b/drivers/gpu/drm/i915/display/intel_crtc_state_dump.c
> @@ -217,6 +217,11 @@ void intel_crtc_state_dump(const struct intel_crtc_state *pipe_config,
>   		   transcoder_name(pipe_config->sync_primary_transcoder),
>   		   pipe_config->sync_secondaries_mask);
>   
> +	if (HAS_PIPELOCK(display))
> +		drm_printf(&p, "pipelock: tg start delay: %u, per frame sync: %s\n",
> +			   pipe_config->pipelock.tg_start_delay,
> +			   str_yes_no(pipe_config->pipelock.per_frame_sync));
> +
>   	drm_printf(&p, "joiner: %s, pipes: 0x%x\n",
>   		   intel_crtc_is_joiner_secondary(pipe_config) ? "secondary" :
>   		   intel_crtc_is_joiner_primary(pipe_config) ? "primary" : "no",
> diff --git a/drivers/gpu/drm/i915/display/intel_ddi.c b/drivers/gpu/drm/i915/display/intel_ddi.c
> index fe18d9737f91..54c4f90cdfea 100644
> --- a/drivers/gpu/drm/i915/display/intel_ddi.c
> +++ b/drivers/gpu/drm/i915/display/intel_ddi.c
> @@ -3981,7 +3981,16 @@ static enum transcoder bdw_transcoder_master_readout(struct intel_display *displ
>   {
>   	u32 master_select;
>   
> -	if (DISPLAY_VER(display) >= 11) {
> +	if (HAS_PIPELOCK(display)) {
> +		u32 ctl2 = intel_de_read(display,
> +					 TRANS_DDI_FUNC_CTL2(display, cpu_transcoder));
> +
> +		if ((ctl2 & GENLOCK_ENABLE) == 0 ||
> +		    (ctl2 & GENLOCK_MODE_MASK) != GENLOCK_MODE_LOCAL_SECONDARY)
> +			return INVALID_TRANSCODER;
> +
> +		master_select = REG_FIELD_GET(PORT_SYNC_MODE_MASTER_SELECT_MASK, ctl2);
> +	} else if (DISPLAY_VER(display) >= 11) {
>   		u32 ctl2 = intel_de_read(display,
>   					 TRANS_DDI_FUNC_CTL2(display, cpu_transcoder));
>   
> @@ -4015,6 +4024,15 @@ static void bdw_get_trans_port_sync_config(struct intel_crtc_state *crtc_state)
>   	crtc_state->sync_primary_transcoder =
>   		bdw_transcoder_master_readout(display, crtc_state->cpu_transcoder);
>   
> +	if (HAS_PIPELOCK(display) &&
> +	    crtc_state->sync_primary_transcoder != INVALID_TRANSCODER) {
> +		u32 ctl2 = intel_de_read(display,
> +					 TRANS_DDI_FUNC_CTL2(display, crtc_state->cpu_transcoder));
> +
> +		crtc_state->pipelock.tg_start_delay = REG_FIELD_GET(TG_START_DELAY_MASK, ctl2);
> +		crtc_state->pipelock.per_frame_sync = ctl2 & PIPELOCK_PER_FRAME_SYNC;
> +	}
> +
>   	for_each_cpu_transcoder_masked(display, cpu_transcoder, transcoders) {
>   		enum intel_display_power_domain power_domain;
>   		struct ref_tracker *trans_wakeref;
> diff --git a/drivers/gpu/drm/i915/display/intel_display.c b/drivers/gpu/drm/i915/display/intel_display.c
> index c5d8d1178dd6..3ce4d6c3d764 100644
> --- a/drivers/gpu/drm/i915/display/intel_display.c
> +++ b/drivers/gpu/drm/i915/display/intel_display.c
> @@ -5627,6 +5627,8 @@ intel_pipe_config_compare(const struct intel_crtc_state *current_config,
>   
>   	PIPE_CONF_CHECK_X(sync_secondaries_mask);
>   	PIPE_CONF_CHECK_I(sync_primary_transcoder);
> +	PIPE_CONF_CHECK_I(pipelock.tg_start_delay);
> +	PIPE_CONF_CHECK_BOOL(pipelock.per_frame_sync);

Can we add pipelock.enable to track Genlock Enable, and read it back 
directly from TRANS_DDI_FUNC_CTL2 bit 31?


We only enable it for pipelock secondaries, with Genlock Mode = Local 
Secondary.


Reading the enable bit back independently of the mode means that any 
other Genlock use, like a transcoder left in Primary or Remote Secondary 
mode, gets flagged by the state checker instead of reading back as not 
synced.


If multichip genlock is ever supported, the same field can be reused for it.


Regards,

Ankit


>   	PIPE_CONF_CHECK_X(joiner_pipes);
>   
>   	PIPE_CONF_CHECK_BOOL(dsc.config.block_pred_enable);
