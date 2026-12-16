Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1311A606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 10:17:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AH8g7xRm
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CE62C10E938;
	Wed, 16 Dec 2026 10:17:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2430F10E938
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 10:17:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797416233; x=1828952233;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=k1sBfvP2jFlFfzsSUDO1sFwGHoSCJn9qPDcccLkqLV8=;
 b=AH8g7xRmlgTaS1fLbzsBTmSwdIXQ0eGmfN/fS5cp+9xjRut49J7XSY1B
 +7jYbKpeei4jbmjljYQWernQmTWbcWYzLdBTmaO2jKOI2d1wi/io6HY6u
 y6CdfUcPoMa4s5k24K15K0UD24ndFxC2GHWnoJm3q1faY7pj65DTSGuOD
 pNwrxea2zOgkFZdf4J4t8EqVuxE5LnxgM1BtW2av2gesCTh2ozLm7jGhk
 uBElY2PLt8Su5o6sFFBN+12UAOY4ItBz7dhOM6AUpQC/g0Zq3jQg4mTON
 LlVh5BaHmNaQWXvMZcw1QhiPZbxqVlVLr5YY1IZqRxF6PG3gM0MZV51Z5 w==;
X-CSE-ConnectionGUID: fJwUxw3OTJ6CvS0vNPiHBQ==
X-CSE-MsgGUID: Y9fRT/UhSDSaz42tPEeiSg==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="152430"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="152430"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:17:12 -0800
X-CSE-ConnectionGUID: 0gHgP0xPSTS+43xPoXK3oQ==
X-CSE-MsgGUID: SlkSkvkBT0y/u+I3Ss+9jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; d="scan'208";a="17417168"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 16 Dec 2026 02:17:12 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:17:11 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 16 Dec 2026 02:17:11 -0800
Received: from CY3PR05CU001.outbound.protection.outlook.com (40.93.201.57) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 16 Dec 2026 02:17:10 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=fAVNgh+iyMRVpnOYMLDqeou9f1YLFd+xifwql5x06hQHtHlKMU4eb1g771zYBgcWOVUYbna+GI2A/rpx4QVIPtRwy/Qo8wlXV7osn/eAiEwqZrPDV4O7qw54tWFOhozD/UP0O5tfztvyFBxLRPxD/RPFjZif7XyClQJpaI5woXwihSEiBbB8BnmVb21bjoA8Q0l0KNwk7hnxV6JjaTqoT6l2ElwWaLfkM5G/WX5CbZK3s0d+mUzrt8XqywGHlWAkNJ67n5I1HkcEiygOcPV0nxYnb/Lu6/LNhdwu7Act3OcrthpGQjbpZAcuYqysYGmHnveSSbaMRQiqLERKgjKZag==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=KejpwXS/dmPe7zDNa84LUyBqQSDmXYSyGV5CEkPaZKk=;
 b=ixJiWjCLD2fDMLHvn2DYHwU8VWnVp8VQn1TrcUHFko+w0Dlraz8Lp14fdXGnkkUbYw0Q9bzfyNRmJDdv9IOeRx9vCG3fO7xb45nstYJ73E9iJ1gdCRW4IxGN/qCD0oV9fVqRxogetUxBeU4npmWAUEX/ZJ22qHZtIBzh9odWe31fwK7gqJt/l+0QowQQReSJbPXN02GhADqmW+W1XqRVQb3u2CYhIOj9Sa/sDzlAjWNCdxNvf3cu+O5ENXTyMQbKXGl+I7905YhTLtA68UTTTCx5zfgF7enC18nIhIIcYd3jyvSzaJjiKcMZoV6PU0xE2Z/VuwKcl/TkCzLufExSuA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV0PR11MB9792.namprd11.prod.outlook.com (2603:10b6:408:385::5)
 by LV3PR11MB8580.namprd11.prod.outlook.com (2603:10b6:408:1ae::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.10; Wed, 16 Dec
 2026 10:17:02 +0000
Received: from LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8]) by LV0PR11MB9792.namprd11.prod.outlook.com
 ([fe80::1b1f:d9a8:ce76:e9d8%6]) with mapi id 15.21.0709.005; Wed, 16 Dec 2026
 10:17:02 +0000
Message-ID: <5146eeb8-3154-46af-8e4f-e53e7a15a9ac@intel.com>
Date: Wed, 16 Dec 2026 15:46:53 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2] drm/xe/ras: Improve error log messages
To: "Tauro, Riana" <riana.tauro@intel.com>, Mallesh Koujalagi
 <mallesh.koujalagi@intel.com>, <intel-xe@lists.freedesktop.org>
CC: <rodrigo.vivi@intel.com>, <anshuman.gupta@intel.com>,
 <karthik.poosa@intel.com>, <sk.anirban@intel.com>, <raag.jadav@intel.com>
References: <20261215122230.2580833-2-mallesh.koujalagi@intel.com>
 <2fa7cdfe-02c8-4157-85b1-1b1341de26a6@intel.com>
 <6946e09a-5a3a-45eb-97d8-3b4bbd5210cb@intel.com>
 <b71f51a4-15c2-45b1-bf73-2fd1a74bb921@intel.com>
Content-Language: en-US
From: "Nilawar, Badal" <badal.nilawar@intel.com>
In-Reply-To: <b71f51a4-15c2-45b1-bf73-2fd1a74bb921@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA5P287CA0145.INDP287.PROD.OUTLOOK.COM
 (2603:1096:a01:1d7::15) To LV0PR11MB9792.namprd11.prod.outlook.com
 (2603:10b6:408:385::5)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV0PR11MB9792:EE_|LV3PR11MB8580:EE_
X-MS-Office365-Filtering-Correlation-Id: b20fc1a4-2059-4cc0-b4f7-08df5b5dba0c
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|376014|1800799024|18002099003|22082099003|10067099003|261022113327099003|261021135927099003|261022075727099003|261021121427099003|261021123027099003|261022115727099003|261021133027099003|261022105027099003|261026121527099003|261021130227099003|261026135527099003|261026130827099003|261102123227099003|261028144727099003|261026140227099003|56012099006|11063799006|4143699003|261009223027099003;
X-Microsoft-Antispam-Message-Info: /cy3BsZQtEbTs+nEtmgbxPX08qn6duCwnf+juIZMivRhJP+bEvn/JoD6R0mearZdFhNpHVD92/hJ4w/fABPFG1/g2tI1IJOVLOLNKVhNFGIxzyE/NXmUp6RDw03NvrgQVhcVLznq9/kn1AcTIvMI2GAZtJmugZTGR4qTQ4t7UbcByA2s4bS4tvfguYEHGJtybbHTxYTGUsPKtnSzlL89k16jWi4IRhgrEDr6HsNHh15jwBaOnwf5IIeTd8w3GnGC4GvzpLkhADmuyc15qN9/+GTPiOxVybFjtVob/CuAhmo0rAeL89ZN31388vCqspnySv5UY5rNvcZN9tzPncMZy9dRjhSI82yJU1h9YwVxCR18EuBTsX1dXZ1y6wkm09QfI58vR5RxuHpanrOsBAJ++SzYbft+IDeQQtlE/k8Wb59707KKz2tIQoKpsdeO2LVZ57+I1Llkai0BHer2IiRX/VmpKjSYPzAkeyu8WykX2bk4FnL7I+sJxB+05yZvQOXCNhnMKVjauPeu0OVNt9INr2vOYESpQXFOhq3TJ5dnKmYR/o6pKq0KIvsRgEVIynGLx+OK4XcpMaeXiK0w92Dzg60wWTs6ZUl7re9/GKMnaUh12cpamb7TMYkAyVSnyfRjp4jCEYLdS21A2mC/4kV5lfZ4yR3q2VTVHEUFciMtQ74=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV0PR11MB9792.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(376014)(1800799024)(18002099003)(22082099003)(10067099003)(261022113327099003)(261021135927099003)(261022075727099003)(261021121427099003)(261021123027099003)(261022115727099003)(261021133027099003)(261022105027099003)(261026121527099003)(261021130227099003)(261026135527099003)(261026130827099003)(261102123227099003)(261028144727099003)(261026140227099003)(56012099006)(11063799006)(4143699003)(261009223027099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?Y3NYZlRZTUp0akxkQzk5YmVnRkNITHp5akkvajRESnRFN21QcHhEcjYzM1Er?=
 =?utf-8?B?NEdyZEF1UHFyQVlYcFRQbjRsd3FxTmVkV2NOT3lzU3A5MXI2dEFXWjdJYy9E?=
 =?utf-8?B?bEtjaFZ1VnRJUDM1YjFrOWVQLy9VRmVnbC9ZSm10WWhETXJuc2dtaWwyYVFS?=
 =?utf-8?B?VjFzeFVYN1BYK0lwZFhuNnY5bW43cXlVMkJFRDFCT2M2bEQ4Q3pHaUlxdFA1?=
 =?utf-8?B?YmpXNVlEYVFzMVNFSzNhTlZzN2MyakJRRkVPVE1BWDJFUnpnZDdvVzc5L2pi?=
 =?utf-8?B?cGRrcHljdlgvaWNNbk5YdDlQTkN2YjRmakhWU2cwUEFBK3U3a0dLcnU1bWFP?=
 =?utf-8?B?c1hmTDlZTWxSTDBFRjJHYmxSTEZ6UkVtUjJzZ0RRZlhldUVYL1NZWmdIQXA2?=
 =?utf-8?B?anRkZlZtaU0wakxkTVZtTjhML2xKUE1ZQ3crUys2eE5vaTAzb1N6TW1POUJY?=
 =?utf-8?B?TGhEd1lCTVNhTVV3enBpbUhaRHo1dEFGbUJQY0FtN0FqcFdSVERMZ01xQ0gy?=
 =?utf-8?B?N0V5TndLczE5a3lXODZ5cC9KNzlTTHV0UjE0WWVYOW5LeXY4WDlCb0dGN1Nr?=
 =?utf-8?B?YWJmQ3hhU2FzZHpQUE5DVE5JcFhpY2lkeVhsRDlxMFhIYzBpOXppcGo2a3hr?=
 =?utf-8?B?clFMMk1DdzJFVTRiNXEyYnhlemJBUVRONG1meUR2YnRndi9IQXdtYm0yMDU3?=
 =?utf-8?B?TlNrYVg0L0kzL2hWTEUxVVBVS1NFS0xOWTNURTJVcE05d01sNVFWbHFPWGhr?=
 =?utf-8?B?c0VtejhOZHlNY3ZiVlZDZjBUL1ZLRmpqOFAyeGozMm9OSmJpcXhDQzl1Mk8x?=
 =?utf-8?B?M3ZINGxPZlVaaHlrL2JVVnh4TTNiZlFPbXh1NSt0V3U0a0ZHTU5GaEtoY2s0?=
 =?utf-8?B?Tm5uUFN3SkZlTHZKNEdaYlV4UHM1VGpSU3ZZZjk3SFlFZ2JjdUo1Y0ZHbW9F?=
 =?utf-8?B?aG1NYzBvTnNaUmFaZDREOEdRWURxU2tseGVGdjBtUDM5NHZvZEJIYnYyU2FI?=
 =?utf-8?B?cFhtTHFuMmtGYVkrZm5XQk9YSUFqTkNWaWFIVDN1YWdUWHdOaXpCMXAzVEEw?=
 =?utf-8?B?dlQzOWhzTHZ1SFIvM3VhcWZXcWhBanlkUFpGTk1Dd3N6cVF5Z2syZ3lKM044?=
 =?utf-8?B?elNwV1I2Q2l0YVlkQ2h1WDNLTVgvUTZVVWgzTFlTb2VxY0ZsL2k5V2tkWDk1?=
 =?utf-8?B?c251ekpZOGN0NmNuZHlrdDBOMngveXowVVJpTjhqbFh0NE1HTE9RcjdnOGg5?=
 =?utf-8?B?TGYrTUpwT243Mjd4MHVMeW1GT2RPeFR5K0YyKysvbkFqbXV6cUx4RGVRWjB5?=
 =?utf-8?B?b0ZJRXdkbWxmSmJQRXFrSERVR3NWS1h3dXFMb3lWc0Q2RnVOZVJ2T3M5WWdT?=
 =?utf-8?B?MDBCZnZXQWs3cXRrY1hERjVnRVNDYWRpVnV6eUxIVzBucDVFRndGR1cwanlQ?=
 =?utf-8?B?SFFGSmNmeEduM3JXRTYvRVg3d3JMS0JDN1lxemRqZjJWRUZPN0c0VUdhZ1d2?=
 =?utf-8?B?WjRYOXpiUTlMa0Q4K3hXa0xBUFpxRmcydjBlS3NVTFN0MW5mOEZVZGxOTmp4?=
 =?utf-8?B?OFN1bys3N3R2MEFlV3R3ekIyZ01oZ21zeVdJR3JrOVlXY3I5a2x5bGZJZ21G?=
 =?utf-8?B?Y1pPMktMNm9jQnJKS3hkMnBCVFZZSVlscXE0bUtpc3IxeFdwRVRzZW1FeTA3?=
 =?utf-8?B?Vk5yeGowNmlGSTRNYlFIWDhXNVVvejhuM2hGcUZGYUYyMUlTcVI5Z05NeGhS?=
 =?utf-8?B?Tm0xT0g5SG94S2JGa1N0eVpkanQvRTlUYk53QVRuZHFiM1IvOXZrUDZlWExy?=
 =?utf-8?B?WnVOODNCS290QlVrWTlwcDFSdHg4VldxNVFnbmhldDlBLzZrdW9xREVmSmx3?=
 =?utf-8?B?dUhGaXBXTHNLNkdWT1pGdEJraWt3SlNYMlRzVE1hZVRHck0zaE8vYkJ0MG1q?=
 =?utf-8?B?elFmV2JlV0JPQkR6cDFEdFFQcXpMdS9XQ2kwZVZqZ3pEQU8wVGk1Sm1oWUdI?=
 =?utf-8?B?MXVSZGdrWk5BZlpRQU1ORkdaQk53V212cDJTeVpXeTBMZVI1N0dNUDlob3dq?=
 =?utf-8?B?R0tOcDNLUXh6VUdndUFsQmNZWjZienlOQ2ZqamJydExJck1ROW5FalR0amVO?=
 =?utf-8?B?RHJCWmlwTFlGd0hUcjdIck9ZZmwrSjFHV2Racm8xZXRIclpUVFpGRUZZYkxK?=
 =?utf-8?B?ak5WQ3g0S2ZKTmoxZ29CaHZxTnNPWDdYQWNxaXVzSmFNRFlrZm9vYVhvU1lj?=
 =?utf-8?B?UHJjOUhQb2h2VldIS2g5aXA4Z3RJQ2h4VXNwaFkxUmY5MjVTMXBkYkgvWVFS?=
 =?utf-8?B?eW9KVWE3ME0vT2J5WHdmSngvYzZsQVRaUGVvaHA0OWdsWGFlc2cwdz09?=
X-Exchange-RoutingPolicyChecked: QON+4szCjnQ8+07UOvJj6B7k1wi00jIf9CDZmS+fsfg7h2lyL21ILO7C7ql9S7mdlFhBdz5HXJSzfySu/I9vne6JFlzuZP/kEd9ABT8gihZ91FICch4L+RopzWlY/DGM5WUO11s5BhPgpBn2Dx6sWG/XYca6dPtp60YYnjTOsn6t9GZwxgfTdWjf2ScWeP6WMWPszg/pdNKVgrUhDLyFR1Nm++paA3ANf5/UmDvwTheFeszzBjj9LwIfEgdvlbeSuog1Rutu22S6zv47LW6cntkvVInMMODSWj5v9wY6cmUzPTeAy6uKtCPjVwqauUc4xvfA3imHmNeK0x47mDuq2w==
X-MS-Exchange-CrossTenant-Network-Message-Id: b20fc1a4-2059-4cc0-b4f7-08df5b5dba0c
X-MS-Exchange-CrossTenant-AuthSource: LV0PR11MB9792.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 16 Dec 2026 10:17:02.2172 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5BNuFJMQXTO9V1AneDuwBRQCGn/KvWYshp5fgdAaWFDhYjjLwcY0QMEgFt8lNN3pIU30e44j83AY4KdNx7GOHw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV3PR11MB8580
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
X-Spam-Status: No, score=-19.0 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 16-12-2026 11:53, Tauro, Riana wrote:
>
> On 16-12-2026 11:34, Nilawar, Badal wrote:
>>
>> On 16-12-2026 10:55, Tauro, Riana wrote:
>>>
>>> On 15-12-2026 17:52, Mallesh Koujalagi wrote:
>>>> Currently, "Unknown" is logged for generic SoC internal and
>>>> device memory errors that do not require special handling, which is
>>>> misleading.
>>>>
>>>> Remove "Unknown" from these messages and include the error category
>>>> for device memory errors to help with debugging.
>>>>
>>>> Fixes: 2dd54f5f3745 ("drm/xe/xe_ras: Report device memory errors 
>>>> using SIGID")
>>>> Fixes: 896311319968 ("drm/xe/xe_ras: Report soc internal errors 
>>>> using SIGID")
>>
>> Why fixes: tags here? Change is not fixing any issue, it is just 
>> logging improvement.
>
> These are generic errors with a common handling in xe kmd. It 
> shouldn't be printed as
> unknown. Should have a generic print as firmware reports them as 
> belonging to soc
> internal or device memory error class

I'm fine with removing "Unknown". Since this is a logging-only change, I 
don't think the Fixes: tags are necessary, but I won't insist.

Thanks,
Badal

>
>>
>> Thanks,
>> Badal
>>
>>>> Cc: Riana Tauro <riana.tauro@intel.com>
>>>> Signed-off-by: Mallesh Koujalagi <mallesh.koujalagi@intel.com>
>>>
>>> LGTM
>>>
>>> Reviewed-by: Riana Tauro <riana.tauro@intel.com>
>>>
>>>> ---
>>>> v2:
>>>> - Update commit message. (Sashiko, Riana)
>>>> ---
>>>>   drivers/gpu/drm/xe/xe_ras.c | 4 ++--
>>>>   1 file changed, 2 insertions(+), 2 deletions(-)
>>>>
>>>> diff --git a/drivers/gpu/drm/xe/xe_ras.c b/drivers/gpu/drm/xe/xe_ras.c
>>>> index 4c0ac21a114a..f5249b4cd976 100644
>>>> --- a/drivers/gpu/drm/xe/xe_ras.c
>>>> +++ b/drivers/gpu/drm/xe/xe_ras.c
>>>> @@ -664,7 +664,7 @@ static u8 handle_soc_internal_errors(struct 
>>>> xe_device *xe, struct xe_ras_error_a
>>>>       memcpy(&raw_source, source, sizeof(raw_source));
>>>>       xe_log_comp(xe, 
>>>> ras_sev_to_cper_sev(arr->counter.common.severity), SOC_INTERNAL,
>>>>               &arr->counter, sizeof(arr->counter),
>>>> -            "Unknown error detected: 0x%08x\n", raw_source);
>>>> +            "error detected: 0x%08x\n", raw_source);
>>>>       return XE_RAS_RECOVERY_ACTION_RESET;
>>>>   }
>>>>   @@ -720,7 +720,7 @@ static u8 handle_device_memory_errors(struct 
>>>> xe_device *xe, struct xe_ras_error_
>>>>           break;
>>>>       default:
>>>>           xe_log_comp(xe, cper_sev, DEVICE_MEMORY, &arr->counter, 
>>>> sizeof(arr->counter),
>>>> -                "Unknown error detected\n");
>>>> +                "error detected: 0x%08x\n", info->category);
>>>>           return XE_RAS_RECOVERY_ACTION_RESET;
>>>>       }
