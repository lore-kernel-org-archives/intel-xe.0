Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0EFF606A333
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 10:18:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mr51yQkY
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A48A510EDFD;
	Tue, 22 Dec 2026 10:18:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8F8FF10EDFD
 for <intel-xe@lists.freedesktop.org>; Tue, 22 Dec 2026 10:18:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797934680; x=1829470680;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=PG6QtMSz+5Obl1jQykN/hInMNFM0lc6GrWj1cjkxA0s=;
 b=mr51yQkYd+I88c1tLeWukZFFiymTlhYaDVpiCwNn/ik9fefzH7mSgYCm
 EOZDAIjWV2DCQSPp3M1uu+irg9jFpkeGBlrF2awTt61xEblI13SvfWFsR
 HajCy6LkzFMa+ZKxrcsn6jKqTJAvz4R7rlpTp7AfLpDI6AVOPX6t4Xcma
 A4zgEtvaLlqkr1GBIMXWgbym/QVruaqA5ph96Uak5d6RiZ1N7IxzYqBas
 jsPDWNCoBGr5UDwUFNTdmSvwVe3UJx+YguhzsZsWulOOIqWfywuLG7G9h
 DpJYshmjSNS0VC5rFBXQpWPPSzaCGA7rV7aBwwcjpDnnl9sgX5ljG0r2t A==;
X-CSE-ConnectionGUID: 5SeMr1noSNuy4g6spcT2pQ==
X-CSE-MsgGUID: UL+9UMOqSxCH0/tCQv83Hw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7174554"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="7174554"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:18:00 -0800
X-CSE-ConnectionGUID: je35MKJMRm+BCBaK5rmXRA==
X-CSE-MsgGUID: aWUk56rASaupfUGKdaRWSQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; d="scan'208";a="16775654"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 22 Dec 2026 02:18:01 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:17:59 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 22 Dec 2026 02:17:59 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.60) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 22 Dec 2026 02:17:58 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AZ3pI55UkF4x1V1FdJ1JD713pNZYGL7ItXAlzD5GRfBbzNJrpFEZs+9Rr6wl6BZ11VPkwTKOsuc9pfRF1LmSTwImf9UqjczhYXGqo7T4r9KI2hfCNS2A3YDK/txPxw8e0ArOw8nSnB4lfBSOAYhLLS841QpRUXexcZ/AV3XphZbpX/LE5uqVK/ObPg7RbdtxvWl9wmOG+OdcTPOyV4Yy4eNnasJyx/eIDqlwoPxbsaNwnolxNq918t2q8PDmpm8n4Sc/PKICLbXa8lKear3VCH842NeWuHyPGjFyjveOAUif6iY3/9sW/dWPQjaUTUGGHRBl5qsnfFDo6FmS8hHwgQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=PG6QtMSz+5Obl1jQykN/hInMNFM0lc6GrWj1cjkxA0s=;
 b=J2zWS8EBCweH7LurzV6U2UNH7eU4+gsehnECPzpaXB4tTZqeARjND0v1T5kOxzLTa/1iW39yPudGtJ6mMRVSFKF2qKokyMzqZqcYbzx7EJWoGC9IA7QtXMuGWwwlypHX++dwzsk2Am4rzY9xTO9a4VMdM2nbMweCSahzTZEht1hH6ou1uBCIXQuw75ETo6DWHp1diosANJa5TuHBpieE5y7xTjtqOLNhD0UxAOxegU5Xn/QPt0GdjMVs4ttw4D0L09dXr+0GGKyVTYhUGBo5LSDFfcHCwY5E4D3dTQfZoPrpD5iPKm8PcmI0GHjFv346iVLSg6FN9dUxFZ3LP0yfSQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CH3PR11MB046149.namprd11.prod.outlook.com (2603:10b6:610:367::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.755.12; Tue, 22 Dec
 2026 10:17:56 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0731.009; Tue, 22 Dec 2026
 10:17:55 +0000
Date: Tue, 22 Dec 2026 11:17:51 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Tejas Upadhyay <tejas.upadhyay@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <himal.prasad.ghimiray@intel.com>,
 Lukasz Laguna <lukasz.laguna@intel.com>, Matthew Brost
 <matthew.brost@intel.com>
Subject: Re: [PATCH 1/6] drm/xe/pf: Track bad pages in VF LMEM
Message-ID: <20261222101751.sygflddzrlfc3yrp@intel.com>
References: <20261221100005.980988-8-tejas.upadhyay@intel.com>
 <20261221100005.980988-9-tejas.upadhyay@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261221100005.980988-9-tejas.upadhyay@intel.com>
X-ClientProxiedBy: VI1PR07CA0301.eurprd07.prod.outlook.com
 (2603:10a6:800:130::29) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CH3PR11MB046149:EE_
X-MS-Office365-Filtering-Correlation-Id: b5575be9-f8d7-4719-01d2-08df6014d817
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|260925022911599003|260925021911599003|260925021311599003|261022113327099003|261021123027099003|261021121427099003|261022105027099003|261026140227099003|261026121527099003|261009223027099003|261009221227099003|261028144727099003|261102123227099003|6133799003|56012099006|11063799006|4143699003;
X-Microsoft-Antispam-Message-Info: fP3g2ZWxVAti0Mm5WEqlICX6kkblrppXCKgtQR3Ze02yXLt3KwH7fvi0KFQVkD57zEHTMpSajogr3PJNt/sgzYbDnfVYfi6F/sU3urWpX+J23qhhxd5KIOLhpz/N+Ugk2hUMc657HjWfayHx3OceR0CiQCfVdKbWeACIWhWKVSyrZ10eNkDEuiNSVqKLKIOCmIDnkkN5c6sGILWvaNFHgIH1wFoaoKykFy8JoITblTcI4aIoDhrCuK22ihS3nkYbnafv6c0jfO8bl+IbCDMVJTTn6tPuYqJiNFCFMZBIrUr3yZB/7ndjGaWu5F1JVcJe2zQo39AG7oTkvsPDZdjBNIEg/VFtlHNQWX9H3sCnkB/7JN1afZPcfpT4m4LV0L0vqGTfgrd8qJDo9QU/IaeCsnqaV8iN4NPt5C5d1fwmJnbWXtWnvxMC/rLSwgeLWZdhK2Z3JF+A5QPt/d1H+cDwqV1NHv4QGF1EOvRgwXQrFjwZGPJXHsA8nU0UY84Za4HlfLeGB/IheqbDzZtX7KF3IJRswEt/QlCNII+HusbsTqH3InRw0nYW7tCgQUwFHZnaphTRJ9vyTHxyU+Fw/gY8+ibvQldh97bTTxQFx+CQxpmPyIvxbSElC32hMQyeuTBD2ODbAfpRIG3K7vUTg5ADg0RRDAka7MClg8e8D6tVgj8=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(260925022911599003)(260925021911599003)(260925021311599003)(261022113327099003)(261021123027099003)(261021121427099003)(261022105027099003)(261026140227099003)(261026121527099003)(261009223027099003)(261009221227099003)(261028144727099003)(261102123227099003)(6133799003)(56012099006)(11063799006)(4143699003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VHRjcEZUU3AxYVdGOHR3dW1lR0d0OW10MWx1elQ5K0pDWnR6VzcxejZIdDFm?=
 =?utf-8?B?cjhUMlB6WVBiTW4zOHRuMkJxemxsRVhrVXZvMTJUWmg5b2o4eUN1VFozaFJH?=
 =?utf-8?B?UU1TbERUdk1wcG9Gd3BpNEhnRVY0TnVFKzlDNTY0Rng4SWhvTXphc1BucVVP?=
 =?utf-8?B?aWNreDUvYm5mQlBZSFdiYnZXTlBxTUZKOHdydkxmUVg3WUNmdXp0ZEl2KzZ0?=
 =?utf-8?B?ZlBQRGFUTDZNTkpIa3pUNGVKTEVwZGpleE9xTHJwZHVLRkhQd2ZZcHhVMWdy?=
 =?utf-8?B?NUJLdjVWbzRNc0l5TmtXR0k1T2FIbW84N2F0dUozaUEvbkwxUFFCNGpVL2Fu?=
 =?utf-8?B?K2JWWVhyemltUXhXMCtRZno0Nys0dlVrYUV4alVYZDdsUzZPMnB1b2FPaFk4?=
 =?utf-8?B?SitneDZlZ3pGQ0FubVRJa3dWY0d4ZU5pK1h1SCtueWtkaUZpSC9PRXFodHpZ?=
 =?utf-8?B?UzFrTEQxeHFmL3AzVDUxYS9YcTAyZyszOU1CLzdnMEI4TFhqU2ZhTjJUNVBW?=
 =?utf-8?B?bjRaOHduQysycUEwbjR6N0Vjb1FmK3MwbmR2c09PaVoxN0tMYnRLTk53MlJ0?=
 =?utf-8?B?SGdIdFNZMmVpaWhGU21RMERQVUUrM3lzazFGNmVoRFdUS1EvaHJOMU56U3l1?=
 =?utf-8?B?ZFgyOE9lY2pRdTk4Y1M1TEhQenovOVVSM3B6VDFlOWp1RVJrSWJISFBKQ2RQ?=
 =?utf-8?B?SGl4VHFuaHhrTUVLK2U4dU9oTUhndW5BVlhxSjJaOThYai9BUzJ3Z2EyTHM4?=
 =?utf-8?B?NEZiK2NvQjJJRWNxL2hKbGxjWmRjR01DQ3ZRM3F3c1ZFQUtYRW9IYVhpblZV?=
 =?utf-8?B?ZkZzcFp4OFJmVjNqVFhuejFncWhnSE54anQ2NDcrTGFqTEFybHN5Z0l0aUJK?=
 =?utf-8?B?L296UFhIWmhUOGs5TFpzZG5DOXlLSmRvTE9iMmNJWU1wZXNjd04vb0FuTUZW?=
 =?utf-8?B?WTRSL3FxK05GTG5uR21KWHU1a204RG1iNnY4VjcwTG12WnFWWUYybldiVDhZ?=
 =?utf-8?B?R1lQUGI0T0w2SjRaY0liaXJzWGZHakRLcndsbmVhUUtNUTBIbHErZC9rZ094?=
 =?utf-8?B?RGlZTmhBV3ZuYlU1SXNWSnRuUVR5N0piNkE2RHBqTm9vUkZESVM3RXhRTnFG?=
 =?utf-8?B?WVFXOUVoWnFZcUJ2V0lwdGRoMGh1YXl3U0Q3b0JtNnh0R2lBVVNEcUxhRG5P?=
 =?utf-8?B?cFU5dXB3aFE2dDNzZ3V5VDcyc3ppaUU2b1pRdUs2S3hpd2M5b1RXY0szZVoy?=
 =?utf-8?B?RGFWdzArUVlpNFlZSTMxTFdTM2ZzQ2lJMzh1K3ZjOVJtRU8rNWwyK3JwMlZH?=
 =?utf-8?B?Uk1QQ3hxc0lWdkh0b1NPTi9NVEsvR0xERnhOSyt6TWVNM01sK2s0emk0NERO?=
 =?utf-8?B?RFdLRlBKWjFZajZwWTR6VFNmVkppbmg0L3dReFpNQlVhY2Y0TGQ5VlpvMnJJ?=
 =?utf-8?B?ZWg0dk43ZUFzMDZwdExiZjdRZG13anpoV2NreDNBYmpQcXdzcGEzdm1NVDM1?=
 =?utf-8?B?SFJseGMyRzVuc1dnbHo1RlY2RUs5TmxMUEpnemphdjQxNG9xckVwWW1saTBJ?=
 =?utf-8?B?WEhtSDVuWVR2UkUzMEpEU2ozaTk0bXE3bjVTdXZrUnI0d3AyU1VHVHlNTGhz?=
 =?utf-8?B?eUxXelhvbzZiZ0hGVDlyU01RZUdSYk0wZTFSUnFZQjZoeFZqSjVnaU13SnVW?=
 =?utf-8?B?ZlpnUnRBTzJWVDlYYmcxeWl2Z2hXQ2U5NTd4VHpFYzFENmJ5Q0NIQzZnRHQ3?=
 =?utf-8?B?WjFzejA0ajBYb0FHM0FwcnRSVHplWCt5cFk1RWpobDlZY0pURUx4WnNyWlpH?=
 =?utf-8?B?QmR1WE8yQXBUYjQ1MVpFUHR1blhwRXUvNVRuMWVzTnl2ekhxUmthUFRDa0lV?=
 =?utf-8?B?Y01MbmYwaWR6aURrYmpGNGFOWWJyMHZobW9vaVZEMlBQQVlpZHVZZzdrUmYv?=
 =?utf-8?B?djlVdjNTS1IxRExOdlVWU2VoT3lHUFRtMEZSUE5xYW5LUnNKSHdFRFpPMngr?=
 =?utf-8?B?SGgyZi95QmR5aGNjbk96c2tBNkNkK0ZEZHVnSkpib0c0MW9yajBKZVFlSzJF?=
 =?utf-8?B?L1h6dWtleG9aa0t1aHNVQnZVeUpoTmR6WnFuQlB5dnM3VUxIbERnQW5CRDlY?=
 =?utf-8?B?ZE1XVVkrQVJFV3dmcEpsOWZMZDVuNWppWkJva1JGMWZnRW1CUDNqR1VwSWZD?=
 =?utf-8?B?SXA3Q3JQRDBBYmhEZ20vdEZjY3ozaWZJMnoxSk9RQXc4RWd1N0h6TmorRldx?=
 =?utf-8?B?eVJubnRjTmw2aDNzeUJEcW1nY21kK3Q5QWpJT0ErWDA2Q2xsdnBvb3lQT2dq?=
 =?utf-8?B?YnRmZ0twUmZjUUNnN2lnNm12eGtoR2lNWXpwR256SytYbWg2MTl3VHhlbkUw?=
 =?utf-8?Q?ldWr39Vkv8qxM3zs=3D?=
X-Exchange-RoutingPolicyChecked: idfCT8y3ZQPwAwmXjPDc8yU1R1kkFQpSPBjyYZIE7A4D3MD/kP5PxO2fcwm9bkYWXgtJ5zXPlAr7k3S+J/by2CRnTSDILrtIc3UajZ1LfuOM5JHEpNObmf1dIZr3QgIdorFlLTWz4OnyHhUr9yoIJ311NtT7CtSLdUSFkSS42uSJ1tsxclWJPxQU8NoY05zy2Dfi/0iLARtaBVO5Gf4d07Xl9GZhe7abljh3GwlXf0vmMrFbN9VKme6szpnWK8p7Gx+XfLiR3jr3dn5X4GyBpnfdGUjvtJ814BUGKAzsRXTKjyqEMT3LODY+5z9C/IcaP08V81iNz/Th5RRbPyEfaA==
X-MS-Exchange-CrossTenant-Network-Message-Id: b5575be9-f8d7-4719-01d2-08df6014d817
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 22 Dec 2026 10:17:55.2851 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: /27B0uPKlPSO/+ZDq7rVsnQsL37iWNBfLkZlWLXJYdF6fpyNPGZOcEcC5Zznk6AousFo5UYLwo6VjhdBJDeiuVX77S/SwwpaVwmMYqMiM0M=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CH3PR11MB046149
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
X-Spam-Status: No, score=-16.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Tejas Upadhyay <tejas.upadhyay@intel.com> wrote on pon [2026-gru-21 15:30:06 +0530]:
> When a bad VRAM page belongs to the LMEM object provisioned to a VF, the
> PF must not purge that object nor reserve the page in its own VRAM
> manager: the range is no longer PF-managed memory and the VF is the one
> that has to retire the page in its own VRAM manager.
> 
> Detect such pages in the reservation path and, instead of purging, keep
> a per-VF record of the VF PFN. The VF PFN is the 0-based offset, in 4K
> units, within the VF's LMEM on that tile, which is what the VF needs to
> compute its own address of the page, regardless of its PAGE_SIZE.
> 
> The records are protected by the PF master mutex, which also serializes
> them with the LMEM (re)provisioning. Since VF PFNs are only meaningful
> for the LMEM object they were computed for, drop them when that object
> is released.
> 
> A repeated report of an already recorded page is reported back as
> -EEXIST, so the existing RAS flow promotes it to a permanent offline in
> firmware, like for PF-owned pages.
> 
> Expose the recorded pages through
> xe_gt_sriov_pf_config_query_lmem_bad_pages() so they can be returned to
> the VF on VF2PF_QUERY_BAD_PAGES.
> 
> Signed-off-by: Tejas Upadhyay <tejas.upadhyay@intel.com>
> ---
>  drivers/gpu/drm/xe/Makefile                   |   1 +
>  drivers/gpu/drm/xe/xe_gt_sriov_pf.c           |   5 +
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c | 211 ++++++++++++++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h |  28 +++
>  .../drm/xe/xe_gt_sriov_pf_bad_pages_types.h   |  33 +++
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |  49 ++++
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |   3 +
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h     |   4 +
>  drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |  17 ++
>  9 files changed, 351 insertions(+)
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
>  create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> 
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index a0533d1c4583..6194f45e707a 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -186,6 +186,7 @@ xe-y += \
>  
>  xe-$(CONFIG_PCI_IOV) += \
>  	xe_gt_sriov_pf.o \
> +	xe_gt_sriov_pf_bad_pages.o \
>  	xe_gt_sriov_pf_config.o \
>  	xe_gt_sriov_pf_control.o \
>  	xe_gt_sriov_pf_migration.o \
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> index 7868056841b3..4652cb51d8df 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf.c
> @@ -10,6 +10,7 @@
>  
>  #include "xe_gt.h"
>  #include "xe_gt_sriov_pf.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
>  #include "xe_gt_sriov_pf_config.h"
>  #include "xe_gt_sriov_pf_control.h"
>  #include "xe_gt_sriov_pf_helpers.h"
> @@ -88,6 +89,10 @@ int xe_gt_sriov_pf_init_early(struct xe_gt *gt)
>  	if (err)
>  		return err;
>  
> +	err = xe_gt_sriov_pf_bad_pages_init(gt);
> +	if (err)
> +		return err;
> +
>  	pf_init_workers(gt);
>  
>  	return 0;
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> new file mode 100644
> index 000000000000..1fc0212ab803
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.c
> @@ -0,0 +1,211 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include <linux/slab.h>
> +
> +#include <drm/drm_managed.h>
> +
> +#include "xe_bo.h"
> +#include "xe_device.h"
> +#include "xe_gt.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
> +#include "xe_gt_sriov_pf_config.h"
> +#include "xe_gt_sriov_pf_helpers.h"
> +#include "xe_gt_sriov_printk.h"
> +#include "xe_res_cursor.h"
> +
> +static struct list_head *pf_bad_pages_list(struct xe_gt *gt, unsigned int vfid)
> +{
> +	return &gt->sriov.pf.vfs[vfid].bad_pages.list;
> +}
> +
> +static struct xe_gt_sriov_pf_bad_page *pf_find_bad_page(struct xe_gt *gt, unsigned int vfid,
> +							u32 vf_pfn)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +
> +	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link)
> +		if (page->vf_pfn == vf_pfn)
> +			return page;
> +
> +	return NULL;
> +}
> +
> +/* @addr is relative to the tile's VRAM region, like the BO's buddy blocks. */
> +static int pf_lmem_offset(struct xe_bo *bo, u64 addr, u64 *offset)
> +{
> +	struct xe_res_cursor cur;
> +	u64 base = 0;
> +
> +	xe_res_first(bo->ttm.resource, 0, xe_bo_size(bo), &cur);
> +	while (cur.remaining) {
> +		u64 start = xe_res_dma(&cur);
> +
> +		if (addr >= start && addr < start + cur.size) {
> +			*offset = base + addr - start;
> +			return 0;
> +		}
> +
> +		base += cur.size;
> +		xe_res_next(&cur, cur.size);
> +	}
> +
> +	return -ENXIO;
> +}
> +
> +static int pf_add_bad_page(struct xe_gt *gt, struct xe_bo *bo, u64 addr,
> +			   struct xe_gt_sriov_pf_bad_page *new)
> +{
> +	unsigned int vfid;
> +	u64 offset;
> +	int err;
> +
> +	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	vfid = xe_gt_sriov_pf_config_find_lmem_owner(gt, bo);
> +	if (!vfid)
> +		return -ENOENT;
> +
> +	err = pf_lmem_offset(bo, addr, &offset);
> +	if (err)
> +		return err;
> +
> +	new->vf_pfn = offset >> XE_PTE_SHIFT;
> +
> +	if (pf_find_bad_page(gt, vfid, new->vf_pfn)) {
> +		xe_gt_sriov_notice(gt, "VF%u bad page %#x reported again\n", vfid, new->vf_pfn);
> +		return -EEXIST;
> +	}
> +
> +	list_add_tail(&new->link, pf_bad_pages_list(gt, vfid));
> +	xe_gt_sriov_notice(gt, "VF%u bad page %#x at %#llx\n", vfid, new->vf_pfn, addr);
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_add() - Track a bad page in the VF's LMEM.
> + * @gt: the primary &xe_gt of the tile
> + * @bo: the referenced VF LMEM &xe_bo containing the bad page
> + * @addr: bad page address, relative to the tile's VRAM region
> + *
> + * The PF never purges or reserves VF LMEM, it only records the page and
> + * reports it to the owning VF, which retires the page on its own.
> + *
> + * This function can only be called on PF.
> + *
> + * Return: 0 if the page was recorded for the first time, -EEXIST if the page
> + * was already recorded, -ENOENT if @bo no longer backs any VF LMEM, or a
> + * negative error code on failure.
> + */
> +int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
> +{
> +	struct xe_gt_sriov_pf_bad_page *new;
> +	int err;
> +
> +	xe_gt_assert(gt, IS_SRIOV_PF(gt_to_xe(gt)));
> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
> +
> +	new = kzalloc_obj(*new);
> +	if (!new)
> +		return -ENOMEM;
> +
> +	scoped_guard(mutex, xe_gt_sriov_pf_master_mutex(gt))
> +		err = pf_add_bad_page(gt, bo, addr, new);
> +
> +	if (err)
> +		kfree(new);
> +
> +	return err;
> +}
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_release() - Forget bad pages of the released VF LMEM.
> + * @gt: the primary &xe_gt of the tile
> + * @vfid: the VF identifier
> + *
> + * The VF PFNs are only valid for the LMEM object they were computed for.
> + *
> + * This function can only be called on PF with the master mutex held.
> + */
> +void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page, *next;
> +
> +	lockdep_assert_held(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	list_for_each_entry_safe(page, next, pf_bad_pages_list(gt, vfid), link) {
> +		list_del(&page->link);
> +		kfree(page);
> +	}
> +}
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_query() - Get bad pages in the VF's LMEM.
> + * @gt: the primary &xe_gt of the tile
> + * @vfid: the VF identifier
> + * @start: index of the first requested entry
> + * @limit: maximum number of entries to copy
> + * @pfns: placeholder for VF-relative PFNs (in 4K units)
> + * @remaining: placeholder for the number of entries left after this batch
> + *
> + * This function can only be called on PF.
> + *
> + * Return: number of copied entries or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
> +				   u32 start, u32 limit, u32 *pfns, u32 *remaining)
> +{
> +	struct xe_gt_sriov_pf_bad_page *page;
> +	u32 count = 0, index = 0, left = 0;
> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	list_for_each_entry(page, pf_bad_pages_list(gt, vfid), link) {
> +		if (index++ < start)
> +			continue;
> +		if (count < limit)
> +			pfns[count++] = page->vf_pfn;
> +		else
> +			left++;
> +	}
> +
> +	if (start > index)
> +		return -ERANGE;
> +
> +	*remaining = left;
> +	return count;
> +}
> +
> +static void pf_bad_pages_fini(struct drm_device *drm, void *arg)
> +{
> +	struct xe_gt *gt = arg;
> +	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
> +
> +	guard(mutex)(xe_gt_sriov_pf_master_mutex(gt));
> +
> +	for (n = 1; n <= totalvfs; n++)
> +		xe_gt_sriov_pf_bad_pages_release(gt, n);
> +}
> +
> +/**
> + * xe_gt_sriov_pf_bad_pages_init() - Initialize PF data for VF-owned bad pages.
> + * @gt: the &xe_gt
> + *
> + * This function can only be called on PF.
> + *
> + * Return: 0 on success or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt)
> +{
> +	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
> +
> +	for (n = 1; n <= totalvfs; n++)
> +		INIT_LIST_HEAD(pf_bad_pages_list(gt, n));
> +
> +	return drmm_add_action_or_reset(&gt_to_xe(gt)->drm, pf_bad_pages_fini, gt);
> +}
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> new file mode 100644
> index 000000000000..56cfe6c8194a
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages.h
> @@ -0,0 +1,28 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_PF_BAD_PAGES_H_
> +#define _XE_GT_SRIOV_PF_BAD_PAGES_H_
> +
> +#include <linux/errno.h>
> +#include <linux/types.h>
> +
> +struct xe_bo;
> +struct xe_gt;
> +
> +#ifdef CONFIG_PCI_IOV
> +int xe_gt_sriov_pf_bad_pages_init(struct xe_gt *gt);
> +int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr);
> +void xe_gt_sriov_pf_bad_pages_release(struct xe_gt *gt, unsigned int vfid);
> +int xe_gt_sriov_pf_bad_pages_query(struct xe_gt *gt, unsigned int vfid,
> +				   u32 start, u32 limit, u32 *pfns, u32 *remaining);
> +#else
> +static inline int xe_gt_sriov_pf_bad_pages_add(struct xe_gt *gt, struct xe_bo *bo, u64 addr)
> +{
> +	return -ENODEV;
> +}
> +#endif
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> new file mode 100644
> index 000000000000..e799e0e99ef3
> --- /dev/null
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_bad_pages_types.h
> @@ -0,0 +1,33 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef _XE_GT_SRIOV_PF_BAD_PAGES_TYPES_H_
> +#define _XE_GT_SRIOV_PF_BAD_PAGES_TYPES_H_
> +
> +#include <linux/list.h>
> +#include <linux/types.h>
> +
> +/**
> + * struct xe_gt_sriov_pf_bad_page - VF-owned bad page tracked by the PF.
> + *
> + * The PF only does accounting for these pages, it never reserves them in
> + * its own VRAM manager. Retirement is done by the VF owning the page.
> + */
> +struct xe_gt_sriov_pf_bad_page {
> +	/** @link: link into &xe_gt_sriov_pf_bad_pages.list */
> +	struct list_head link;
> +	/** @vf_pfn: 4K page number within the VF's LMEM on this tile */
> +	u32 vf_pfn;
> +};
> +
> +/**
> + * struct xe_gt_sriov_pf_bad_pages - Per-VF bad pages in the VF's LMEM.
> + */
> +struct xe_gt_sriov_pf_bad_pages {
> +	/** @list: list of &xe_gt_sriov_pf_bad_page, protected by the PF master mutex */
> +	struct list_head list;
> +};
> +
> +#endif
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index 2841fb96ecfb..0b3c536a7375 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -16,6 +16,7 @@
>  #include "xe_device.h"
>  #include "xe_ggtt.h"
>  #include "xe_gt.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
>  #include "xe_gt_sriov_pf_config.h"
>  #include "xe_gt_sriov_pf_helpers.h"
>  #include "xe_gt_sriov_pf_policy.h"
> @@ -1737,6 +1738,7 @@ static int pf_provision_vf_lmem(struct xe_gt *gt, unsigned int vfid, u64 size)
>  		if (xe_device_has_lmtt(xe))
>  			pf_reset_vf_lmtt(xe, vfid);
>  		pf_release_vf_config_lmem(gt, config);
> +		xe_gt_sriov_pf_bad_pages_release(gt, vfid);
>  	}
>  	xe_gt_assert(gt, !config->lmem_obj);
>  
> @@ -1954,6 +1956,51 @@ struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int
>  	return xe_bo_get(pf_get_vf_config_lmem_obj(gt, vfid));
>  }
>  
> +/**
> + * xe_gt_sriov_pf_config_find_lmem_owner() - Find the VF whose LMEM is backed by a BO.
> + * @gt: the primary &xe_gt of the tile
> + * @bo: the &xe_bo to look for
> + *
> + * This function can only be called on PF.
> + * Without the master mutex held the result is only a hint.
> + *
> + * Return: VF identifier, or 0 if @bo doesn't back the LMEM of any VF.
> + */
> +unsigned int xe_gt_sriov_pf_config_find_lmem_owner(struct xe_gt *gt, struct xe_bo *bo)
> +{
> +	unsigned int n, totalvfs = xe_gt_sriov_pf_get_totalvfs(gt);
> +
> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
> +
> +	for (n = 1; n <= totalvfs; n++)
> +		if (READ_ONCE(pf_pick_vf_config(gt, n)->lmem_obj) == bo)
> +			return n;
> +
> +	return 0;
> +}
> +
> +/**
> + * xe_gt_sriov_pf_config_query_lmem_bad_pages() - Get bad pages in VF's LMEM.
> + * @gt: the primary &xe_gt of the tile
> + * @vfid: the VF identifier (can't be PF)
> + * @start: index of the first requested entry
> + * @limit: maximum number of entries to copy
> + * @pfns: placeholder for VF-relative PFNs (0-based within the VF's LMEM)
> + * @remaining: placeholder for the number of entries left after this batch
> + *
> + * This function can only be called on PF.
> + *
> + * Return: number of copied entries or a negative error code on failure.
> + */
> +int xe_gt_sriov_pf_config_query_lmem_bad_pages(struct xe_gt *gt, unsigned int vfid,
> +					       u32 start, u32 limit, u32 *pfns, u32 *remaining)
> +{
> +	xe_gt_assert(gt, vfid);
> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
> +
> +	return xe_gt_sriov_pf_bad_pages_query(gt, vfid, start, limit, pfns, remaining);
> +}
> +
>  static u64 pf_query_free_lmem(struct xe_gt *gt)
>  {
>  	struct xe_tile *tile = gt->tile;
> @@ -2987,6 +3034,8 @@ static void pf_release_vf_config(struct xe_gt *gt, unsigned int vfid)
>  			released = pf_release_vf_config_lmem(gt, config);
>  			if (released && xe_device_has_lmtt(xe))
>  				pf_update_vf_lmtt(xe, vfid);
> +			if (released)
> +				xe_gt_sriov_pf_bad_pages_release(gt, vfid);
>  		}
>  	}
>  	pf_release_config_ctxs(gt, config);
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> index 1e9d8c65531b..4f090ac11afc 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> @@ -50,6 +50,9 @@ int xe_gt_sriov_pf_config_set_lmem_locked(struct xe_gt *gt, unsigned int vfid, u
>  int xe_gt_sriov_pf_config_bulk_set_lmem_locked(struct xe_gt *gt, unsigned int vfid,
>  					       unsigned int num_vfs, u64 size);
>  struct xe_bo *xe_gt_sriov_pf_config_get_lmem_obj(struct xe_gt *gt, unsigned int vfid);
> +unsigned int xe_gt_sriov_pf_config_find_lmem_owner(struct xe_gt *gt, struct xe_bo *bo);
> +int xe_gt_sriov_pf_config_query_lmem_bad_pages(struct xe_gt *gt, unsigned int vfid,
> +					       u32 start, u32 limit, u32 *pfns, u32 *remaining);
>  
>  u32 xe_gt_sriov_pf_config_get_exec_quantum(struct xe_gt *gt, unsigned int vfid);
>  int xe_gt_sriov_pf_config_set_exec_quantum(struct xe_gt *gt, unsigned int vfid, u32 exec_quantum);
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> index 6296483c44ec..a0b0e7f9a6ef 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_types.h
> @@ -8,6 +8,7 @@
>  
>  #include <linux/types.h>
>  
> +#include "xe_gt_sriov_pf_bad_pages_types.h"
>  #include "xe_gt_sriov_pf_config_types.h"
>  #include "xe_gt_sriov_pf_control_types.h"
>  #include "xe_gt_sriov_pf_migration_types.h"
> @@ -33,6 +34,9 @@ struct xe_gt_sriov_metadata {
>  
>  	/** @migration: per-VF migration data. */
>  	struct xe_gt_sriov_migration_data migration;
> +
> +	/** @bad_pages: per-VF bad pages in the VF's LMEM. */
> +	struct xe_gt_sriov_pf_bad_pages bad_pages;
>  };


What happens to these bad pages after VF LMEM is released (for
example when VFs are disabled or reprovisioned)?

While the VF owns the LMEM BO, PF only tracks the bad pages on the per-VF
list and never reserves them in its own VRAM manager. When we release
config->lmem_obj here and drop the per-VF list, all pages from that BO go
back to the PF buddy allocator as normal free memory - including pages
that are physically broken (even permanent ones). Then PF itself, or a
newly provisioned VF, can allocate that faulty page again because nobody
tracks it anymore.

Shouldn't PF hand these bad pages over to its own VRAM manager before
releasing config->lmem_obj, so they get reserved on the PF side as soon
as the BO is freed?

And one more race around config->lmem_obj lifetime: in
pf_provision_vf_lmem(), the BO is created first and assigned to
config->lmem_obj only afterwards. If a page fault hits that BO right
after allocation, before config->lmem_obj is set,
xe_gt_sriov_pf_config_find_lmem_owner() will return 0. Then
xe_ttm_vram_reserve_page_at_addr() will treat it as a purgeable BO
(because VF LMEM BOs carry XE_BO_FLAG_PINNED_LATE_RESTORE) and purge it
underneath pf_provision_vf_lmem(). Maybe marking the BO with a dedicated
flag at creation time would avoid this window?

Thanks
Piotr
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> index 0a4e151054eb..ea596d5ecabf 100644
> --- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> +++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
> @@ -21,6 +21,8 @@
>  #include "xe_configfs.h"
>  #include "xe_device.h"
>  #include "xe_exec_queue.h"
> +#include "xe_gt_sriov_pf_bad_pages.h"
> +#include "xe_gt_sriov_pf_config.h"
>  #include "xe_lrc.h"
>  #include "xe_mmio.h"
>  #include "xe_pm.h"
> @@ -932,6 +934,7 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>  {
>  	struct xe_ttm_vram_offline_resource *nentry;
>  	struct xe_bo *pbo_to_put = NULL;
> +	struct xe_bo *vf_pbo = NULL;
>  	struct xe_bo *pbo = NULL;
>  	struct gpu_buddy_block *block;
>  	u64 size = PAGE_SIZE;
> @@ -960,6 +963,14 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>  		if (block) {
>  			pbo = xe_ttm_vram_block_owner_get(xe, block);
>  
> +			/* VF LMEM is retired by the VF, PF never purges or reserves it */
> +			if (pbo && IS_SRIOV_PF(xe) && pbo->tile &&
> +			    xe_gt_sriov_pf_config_find_lmem_owner(pbo->tile->primary_gt, pbo)) {
> +				kfree(nentry);
> +				vf_pbo = pbo;
> +				break;
> +			}
> +
>  			/*
>  			 * Critical kernel BO? Best-effort check without resv lock;
>  			 * worst case a concurrent pin causes reset path unnecessarily.
> @@ -1005,6 +1016,12 @@ static int xe_ttm_vram_reserve_page_at_addr(struct xe_device *xe, u64 addr,
>  	}
>  
>  	/* Deferred put outside lock to avoid recursive deadlock */
> +	if (vf_pbo) {
> +		ret = xe_gt_sriov_pf_bad_pages_add(vf_pbo->tile->primary_gt, vf_pbo, addr);
> +		xe_bo_put(vf_pbo);
> +		return ret;
> +	}
> +
>  	if (pbo_to_put) {
>  		xe_bo_put(pbo_to_put);
>  		/* -EIO tells the caller that the device needs a reset */
> -- 
> 2.52.0
> 

-- 
