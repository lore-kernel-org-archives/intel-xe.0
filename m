Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28B3E606A330
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 06:37:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SaiUmIEC
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E321710EAB1;
	Tue,  8 Dec 2026 06:37:05 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1123010E526;
 Tue,  8 Dec 2026 06:36:59 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796711820; x=1828247820;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=jnmcSKU0bXWBCWAhnu02qdVDGZGJ3UKNjGvobvb5lgk=;
 b=SaiUmIEC+HmS77Wa2MfiTpirVjteNQ//Tum2QtmHuG7mhWucjuUWPVEe
 sMHQ8Qhdq2GyID94X704Mkz7wvrfA7wn5Equ8q1eMxSmr0FmlZZgNmVqV
 AzjgF+yz4FaZ4YJ3HTyfO2TF7xspZqVJpPg3zEibK3z4OjNWJzV493WRs
 eWg6v3wk2LuA8MTm+p5IB7te+pOjSX5hllHv5IaPz/5DY5wDrhLKMpej8
 0JMEmVyC4UlyCvfb1DxCjsO+SsmqXuRaRqNqNVmPE6esQEHYUJRxe3isR
 w1OVZyogIBvKVS4zhzGAOFVs2K6FpBqKupnBdFhHxHCxumlVKZnNf+ycY A==;
X-CSE-ConnectionGUID: 9Uf+Ey7wQeK9cniBkdKXWw==
X-CSE-MsgGUID: uzrjf8cIRru+hGAwJUF6aw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5652712"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5652712"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:37:00 -0800
X-CSE-ConnectionGUID: XAYiYRHLSnqHCnlsgA1PUA==
X-CSE-MsgGUID: PB9tu1GjSUWWcMEFIYg1Ig==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="14701936"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa004.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 22:36:59 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 22:36:58 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 22:36:58 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.30) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 22:36:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=Z9px+1FdkgMCAJ3+QLxO6QCd+SLcK6kXmW2UFrbIsPri73bquQdg0cGJyRFBwu+LIIXBC2nGzVoHHO9p6BcsrbmcQndpMf4i0Bjk/JvvJoX6aPsysxFxP0176qxHF1UJKOEWPRFtRBZjUhmFevdv0z4iNJEAMnxE9vKgjpECzKV/34Y4SPGqAIthgVy9hQSYp/2iK6deuD9Wu0/7ubgDrz7bpQgWry6kug9Cg51EIh59lGc3V/y3i08m9KUoqhbyEqLwHo8Y7MkdjyKS/QDz8JSIDFFL8s5cvGjXLDvIxqie1lLDjhvLzd+zsCGtO3+AdnfDJAGBtRtKGWqJcAD+pg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=jnmcSKU0bXWBCWAhnu02qdVDGZGJ3UKNjGvobvb5lgk=;
 b=wstBZZhysR3/kT89Jou0BXLZ4tZvhrLwsBkb0//TGrujRwgeiHCeaGplJRpVGFV71CXoO8gzX10l4MHpxpaqj4l/pAwQyIhilFugQufti9V2ETbLtAyxHzbze/eoYkuEGjO+DoeDKYv6J6zXfENeL+vCU/daY+96Ac9g3+Xp2YqhqNocW+lf6KySXHpkYWISt0638vtb3fm0qJQiKhXVZaZr5BHpW566WWzgWCdw+Sd1jJnkn2skaWF/WjWPSNSOd2aMLZJvm4kmDCDMoAKwi7EqyekKaQpFWnssu4JfU9V9KpcQX+zK7ZA52WQ4gnQUE5oiDATPdEgw8yGnn9RWkg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21) by PH0PR11MB5143.namprd11.prod.outlook.com
 (2603:10b6:510:3f::15) with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 06:36:48 +0000
Received: from LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460]) by LV2PR11MB148960.namprd11.prod.outlook.com
 ([fe80::9761:b20d:6f27:5460%5]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 06:36:48 +0000
Message-ID: <d4f2dfc8-debf-4b9a-a328-3104a79120cd@intel.com>
Date: Tue, 8 Dec 2026 12:06:40 +0530
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH v2 08/18] drm/i915/pipelock: Keep SSC, PSR and CMRR off on
 pipelock tiles
To: Suraj Kandpal <suraj.kandpal@intel.com>,
 <intel-gfx@lists.freedesktop.org>, <intel-xe@lists.freedesktop.org>
CC: <uma.shankar@intel.com>, <chaitanya.kumar.borah@intel.com>,
 <jani.nikula@intel.com>
References: <20261127060924.1648295-1-suraj.kandpal@intel.com>
 <20261127060924.1648295-9-suraj.kandpal@intel.com>
Content-Language: en-US
From: "Nautiyal, Ankit K" <ankit.k.nautiyal@intel.com>
In-Reply-To: <20261127060924.1648295-9-suraj.kandpal@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: MA0PR01CA0122.INDPRD01.PROD.OUTLOOK.COM
 (2603:1096:a01:11d::16) To LV2PR11MB148960.namprd11.prod.outlook.com
 (2603:10b6:408:40f::21)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: LV2PR11MB148960:EE_|PH0PR11MB5143:EE_
X-MS-Office365-Filtering-Correlation-Id: 90c62216-d558-4229-f7b6-08df54f5a26d
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|18002099003|22082099003|10067099003|56012099006|261026140227099003|261021123027099003|261028144727099003|261022113327099003|261022105027099003|261022075727099003|261021121427099003|261026121527099003|261102123227099003|261009221227099003|261009223027099003|4143699003|11063799006;
X-Microsoft-Antispam-Message-Info: S7Dp/m1bVbQTtu778JZyIJFtP1UX1uUVOy5eaqc+mxG9BcmwJW6OK7Qr7Ft2QZHv4X4kSes5fyybudqTxp4WJeT44jk4PYsxAeILJaD06WEgHvctQc2kSpcAsTe4CHglsjoTQOmOBWXsGK6mQPlXdhJxt/CbPGx1cXJorHxX0Bp9Sq+bD35Q18VdXDFQlVi8aqN3Ci+1OoA2Y/vjxnMg1sH4X0EO8POVwA/vkT50OF3mDd+ZT0viJu245sum5bLSyHH8w9iiQOZ3MDLBkDRznYF+mEUPYZqIHaxjqSaRoaWaTbK8uHZ0VicJfA88T/SSqDUIa1Odwm0ciy8ZfL7nnZCnGTjA6IOITBi86FRQ4mRo0vwy3kqZxGxoaaF361GXbX8zaR6mim+x4bl/lqZNdkze7fteqOD/eDptmmDhi4D3GfXEVvn0qe5VdHPZc4wbxKUEjaq6x3p01Rcj7eeLvcqOnA//oqppYyZZh9kg94Z9zNdxGQviaVCP1EAfai2R4LN+tuKo4bA3NPjgg3JDyxIXBV7tdO9JKU3c1n3yK0scEYfL28jTAQlUsDmemf9boqfziJql+TWMNRBJhZQQjqTJhC8E9Q4vq8EM7GMh+cWs9LShM+4d1AD8XLFXSupmDEzX1zArbRr+4nkGLFZ5GCUN2J9nL/4xdHqijTgip+g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:LV2PR11MB148960.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(18002099003)(22082099003)(10067099003)(56012099006)(261026140227099003)(261021123027099003)(261028144727099003)(261022113327099003)(261022105027099003)(261022075727099003)(261021121427099003)(261026121527099003)(261102123227099003)(261009221227099003)(261009223027099003)(4143699003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?L1ZjTTkrNVBLVXlURGJ3bXdweEUxUkcvUnFqN3J0a3o3ejlCa21kajluNzNP?=
 =?utf-8?B?VUJ5NGl3WHNxbHVYUDNNOWJMcjVLeEM1alRjTTJ3dGNXZ2xPZXErUS9wWTdS?=
 =?utf-8?B?eDIrZEhocW9mc0xnTXhhMm1ZaGZZZW42emxDSDh2SFBNdGtYU04waSthT0xk?=
 =?utf-8?B?NnZYWWZxTU4zUTMzM0JLRG4wbm5NTEJOcVRBQWw1cTh0Vy9zaEgxaXNuN1Bn?=
 =?utf-8?B?RS8ycUV4dWNHdFI3d2NROXF4a3Jub2xFdk0rV05meUFZTFlaRVhrV0xvTWdj?=
 =?utf-8?B?ZGFSWTdDUjNUcm9RNVBlKzh0dGo1RzdKNDRRVnlVYXlXNnNQUEdKTnN3WVFt?=
 =?utf-8?B?L25PZjJhZ1hqUVY0dDBWeEpmYlFLTXNEL1RWUENOVnZjTnJPb3BwTGZtKzJ1?=
 =?utf-8?B?NU9MMjdJWHNCTUJRQ0JUdlUrTG5XTnVZQjZ2S3R1MzBBT2lnYTg5bzVyRmlP?=
 =?utf-8?B?eWJuYmNDLzBRUUpiYVZ1Vnh3dkdvelRTaUVnTnhoV2FmRHBQY2tMTEZsaHZV?=
 =?utf-8?B?bjF6VURDVEp0WXZwanFTYlJrU0JyV3p2b0hTR205NStMc1NqdUgyaUE1TWpo?=
 =?utf-8?B?Q294TXVCcEFXSy9HNDNaRWlQRHc5YytIUE9IY28rTTNocTc2aUVhZy9IUzM5?=
 =?utf-8?B?emJBbkRXelMzTGtwTVFXSlNOUUYxaHdyNGhqSVZxdmVML3BnNG51ZzhlT0F1?=
 =?utf-8?B?S3RBaDgvdUJFUmt5MTVWM0c3TldUWTcxUXhKRi93V0lLTk5ERERjdlNBOXJN?=
 =?utf-8?B?TXRiWk00VEtNekxTU21hNVNpTnhTcU54d2llTk1uWFQvK3hjYURzSnBFbVNr?=
 =?utf-8?B?MzFVU2FKTGVsTHEwdHRFa0RCU2dYb203akJNTytZQ3RPMFpLWmFQUUVEWmNO?=
 =?utf-8?B?cnJNWTE1NTZFTFBoUVk1Ris2SFMzcUFwUHI0K05ad0VnU2xKd3FydC9FYk4x?=
 =?utf-8?B?L1pWcEZPQysxRnFtWW9zUk1BVmRTTGo1SDBRU0Mwb3dGbHFXYWNvYWxSU2ln?=
 =?utf-8?B?V245cnE0bDU4c0owZ1ZyZngzUFZFQnJTcUowVDRRbHVvS0hEbUhLeXlRYlRJ?=
 =?utf-8?B?SmJpanFIYzVyWmQyZGt2R2dxM2dYRDhsazl5TklmdGYwbDFrM3ZwZU5FMGJm?=
 =?utf-8?B?V1JxNzIwNUxKNEh6U0tEaitSQUVFbnRoRERhekxJUHVIYWo4aW9xM2l1MCto?=
 =?utf-8?B?NW1UWlg2cUlJWXhGOGJGTi9pWGFhbkNUaXNUOVd0d3RCRC91N09JRm1waE1M?=
 =?utf-8?B?Vnl4NTN0T1hwRGtzeUwzdmM0MTN2UEVLeGYyK1A5Uk9oak5yWWhEa05MYnc3?=
 =?utf-8?B?N1pkbmRQTkRrMTk0OHM1TVlaQXQ5WGhuQlp1NnFmbzNWTU9hTDd6cFU3U2xD?=
 =?utf-8?B?bVlBUG51cFlXQksrMG01MktRSzRWQk5jSGFSWEwxQ2lSdFdqTS8wUXBKeVVR?=
 =?utf-8?B?SCtQRDVxRVJDaC9KUGFnNTNMR2JlZ1RQMzFYYTlRdXYvRXVOWlVFRzBsaUl1?=
 =?utf-8?B?NjRNa045ajhXUFdMb09DOVNTVXJBRzZzZis1TmZveldNNDZaUStYVXVSRjM3?=
 =?utf-8?B?ckhOQm0wZ2ozZXYzR0lxMThjUmlRaDdzak5qbWRkODVmRW5JODhYL0NicURS?=
 =?utf-8?B?aE94TmFyd2l2REk3L2lFZTQxZHNyZURuRHlOOWw2eXMvMEpxb1YvVzZxbFZO?=
 =?utf-8?B?Y1dyRldCdENBeWFFNTVCc3N5NURIUzVlZ29SdnB5amszVzB0TG55V3FNSWo0?=
 =?utf-8?B?bWlTYm5kUktCN2F3cjhUNlBBVDZ0OFBuNXdZRzF2Z2lMcldqLzV4Y05pMHdy?=
 =?utf-8?B?Y1JWa2RWMkh5NEFxdXpFLy9Dc3F5bTBtWXp6YUNqVExzbHR3azViMzRoTVFP?=
 =?utf-8?B?VDlucURDNWpBeWZyOW1aZW5ZaVNkRkxxenRqZklkVUgwSFNiYUM2bmdLWVlP?=
 =?utf-8?B?MzdySmJCSUVoeHVya1AvUVpQVHJOc1VQRUxIdUcvc05ROEMxYUVUaTB4KzdB?=
 =?utf-8?B?NWJxZFZDUGRubTZ1U2FtcjdWaklONGo2TnV1dnJNMTM4MWNkTllLMjVXV0JF?=
 =?utf-8?B?Y29SbjI0M1RiV25CdXhXRnhjTTI5Sy9ZclZuRnc4QklpWXd2Y08zamljSWwx?=
 =?utf-8?B?SWhlVWE2cytoWUlWM1Zwbk5QQkxsVWpZaDZLck9pZ3BaTVFzSW9KRVRZcVJI?=
 =?utf-8?B?WWV2TmhqR3RTZ1lZR2tqUjlQZ293R0pnL0EzbnlQYmE1VytxU1l6OVR1ekZj?=
 =?utf-8?B?S3AwdktJZDBhdnVFTXV4dkNpaDErZUxRcUd6emt3S2k4VzJUN1hUc3E0UVdP?=
 =?utf-8?B?c2VXVU0xMHVMSkV0U0EyQS9ySnNDbnJaajlLa1ZEMnFEVFl6TFZwYnpLeFUv?=
 =?utf-8?Q?drrhgL8IWuw+VDYc=3D?=
X-Exchange-RoutingPolicyChecked: aOoAv+JnX2B30sRtSdwZNC2hBbDfEnr/QDIlmnJmYLnUn+vY2GVYh8PX906t3dD8BDPHMc5wdCZg1Gt0P8WKVMvgycy9Eq5xhvg3scP9AgcQSMEyeIzqS9QciBIOn3/vUHdwT4duoIpx5FoSfXmlhZ1SOle03vsjU5JVnevwiBSB2q5FsGzgbTUNk+QPVON7dY/Vo3spckMW+GabpBftwCp0w1597aPZ1v/q7abjizl7O7kNnG8SP/T6h1LUCdNPnaS/cfYWXxDEd40gi4EeBkdXnU4bs31UQpF04o1aBuCKGwbtt2WL9b2lPkvsDsVwxRCxfehRnsa8m1V4oJUUxQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 90c62216-d558-4229-f7b6-08df54f5a26d
X-MS-Exchange-CrossTenant-AuthSource: LV2PR11MB148960.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 06:36:48.1249 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dLIlg1QVlpiCurIiSvNq8UqWAYAJTAbWx265cW9S9VoApOzKPeUaU7y+8aGH4SajbEMEMuoEXqCBk1MxBmj6vEqgf1hrFatybeYLSiTRbwo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5143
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 11/27/2026 11:39 AM, Suraj Kandpal wrote:
> A few features can't be used on a pipelocked transcoder:
>
> - SSC, as every port has its own PLL and the PLLs have to match
> - PSR and panel replay, which pipelock doesn't support
> - CMRR and DC balance, which mess with the vtotal before the
>    secondary has locked
>
> The PLL and these features are computed before we know which tiles end
> up in a sync group, so keep them off for any DP SST tile on platforms
> with pipelock. Tiled monitors don't use them in practice anyway.
> Add intel_pipelock.[ch] for the pipelock specific code, starting with
> the check for such connectors.
>
> Bspec: 73521
> Signed-off-by: Suraj Kandpal <suraj.kandpal@intel.com>
> ---
> v1 -> v2:
> - Add the pipelock documentation in a new patch (Jani)
>
>   drivers/gpu/drm/i915/Makefile                 |  1 +
>   drivers/gpu/drm/i915/display/intel_lt_phy.c   |  4 ++++
>   drivers/gpu/drm/i915/display/intel_pipelock.c | 17 +++++++++++++++++
>   drivers/gpu/drm/i915/display/intel_pipelock.h | 15 +++++++++++++++
>   drivers/gpu/drm/i915/display/intel_psr.c      |  7 +++++++
>   drivers/gpu/drm/i915/display/intel_vrr.c      |  8 ++++++--
>   drivers/gpu/drm/xe/Makefile                   |  1 +
>   7 files changed, 51 insertions(+), 2 deletions(-)
>   create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.c
>   create mode 100644 drivers/gpu/drm/i915/display/intel_pipelock.h
>
> diff --git a/drivers/gpu/drm/i915/Makefile b/drivers/gpu/drm/i915/Makefile
> index ba7eecfffdca..a61642c3e71b 100644
> --- a/drivers/gpu/drm/i915/Makefile
> +++ b/drivers/gpu/drm/i915/Makefile
> @@ -305,6 +305,7 @@ i915-y += \
>   	display/intel_pch.o \
>   	display/intel_pch_display.o \
>   	display/intel_pch_refclk.o \
> +	display/intel_pipelock.o \
>   	display/intel_plane.o \
>   	display/intel_pmdemand.o \
>   	display/intel_psr.o \
> diff --git a/drivers/gpu/drm/i915/display/intel_lt_phy.c b/drivers/gpu/drm/i915/display/intel_lt_phy.c
> index 86492651b01d..35fa701eb9be 100644
> --- a/drivers/gpu/drm/i915/display/intel_lt_phy.c
> +++ b/drivers/gpu/drm/i915/display/intel_lt_phy.c
> @@ -20,6 +20,7 @@
>   #include "intel_lt_phy.h"
>   #include "intel_lt_phy_regs.h"
>   #include "intel_panel.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_tc.h"
>   
> @@ -1338,6 +1339,9 @@ intel_lt_phy_pll_is_ssc_enabled(struct intel_crtc_state *crtc_state,
>   		if (intel_panel_use_ssc(display)) {
>   			struct intel_dp *intel_dp = enc_to_intel_dp(encoder);
>   
> +			if (intel_pipelock_connector_possible(intel_dp->attached_connector))
> +				return false;
> +
>   			return (intel_dp->dpcd[DP_MAX_DOWNSPREAD] & DP_MAX_DOWNSPREAD_0_5);
>   		}
>   	}
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.c b/drivers/gpu/drm/i915/display/intel_pipelock.c
> new file mode 100644
> index 000000000000..67c643b6626c
> --- /dev/null
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.c
> @@ -0,0 +1,17 @@
> +// SPDX-License-Identifier: MIT
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#include "intel_display_core.h"
> +#include "intel_display_types.h"
> +#include "intel_pipelock.h"
> +
> +bool intel_pipelock_connector_possible(const struct intel_connector *connector)
> +{
> +	struct intel_display *display = to_intel_display(connector);
> +
> +	return HAS_PIPELOCK(display) && connector->base.has_tile &&
> +		connector->base.connector_type == DRM_MODE_CONNECTOR_DisplayPort &&
> +		!connector->mst.dp;
> +}
> diff --git a/drivers/gpu/drm/i915/display/intel_pipelock.h b/drivers/gpu/drm/i915/display/intel_pipelock.h
> new file mode 100644
> index 000000000000..b08b10f8da34
> --- /dev/null
> +++ b/drivers/gpu/drm/i915/display/intel_pipelock.h
> @@ -0,0 +1,15 @@
> +/* SPDX-License-Identifier: MIT */
> +/*
> + * Copyright © 2026 Intel Corporation
> + */
> +
> +#ifndef __INTEL_PIPELOCK_H__
> +#define __INTEL_PIPELOCK_H__
> +
> +#include <linux/types.h>
> +
> +struct intel_connector;
> +
> +bool intel_pipelock_connector_possible(const struct intel_connector *connector);
> +
> +#endif /* __INTEL_PIPELOCK_H__ */
> diff --git a/drivers/gpu/drm/i915/display/intel_psr.c b/drivers/gpu/drm/i915/display/intel_psr.c
> index 438cb1502c26..a0e65b24b65a 100644
> --- a/drivers/gpu/drm/i915/display/intel_psr.c
> +++ b/drivers/gpu/drm/i915/display/intel_psr.c
> @@ -51,6 +51,7 @@
>   #include "intel_dsb.h"
>   #include "intel_frontbuffer.h"
>   #include "intel_hdmi.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_psr_regs.h"
>   #include "intel_quirks.h"
> @@ -1897,6 +1898,12 @@ void intel_psr_compute_config(struct intel_dp *intel_dp,
>   		return;
>   	}
>   
> +	if (intel_pipelock_connector_possible(connector)) {
> +		drm_dbg_kms(display->drm,
> +			    "PSR condition failed: Tiled display with pipelock\n");


I think this should be in psr_compute_config_late() and only apply for 
cases where intel_crtc_in_sync_group() is true.

we can reset : has_panel_replay and has_psr, has_sel_update etc.

Similarly reset has_lobf in intel_alpm_lobf_compute_config_late() for 
tiled display.

> +		return;
> +	}
> +
>   	/* Only used for state verification. */
>   	crtc_state->panel_replay_dsc_support = connector->dp.panel_replay_caps.dsc_support;
>   	crtc_state->has_panel_replay = _panel_replay_compute_config(crtc_state, conn_state);
> diff --git a/drivers/gpu/drm/i915/display/intel_vrr.c b/drivers/gpu/drm/i915/display/intel_vrr.c
> index e59345bd1d33..47603c141298 100644
> --- a/drivers/gpu/drm/i915/display/intel_vrr.c
> +++ b/drivers/gpu/drm/i915/display/intel_vrr.c
> @@ -25,6 +25,7 @@
>   #include "intel_dmc.h"
>   #include "intel_dmc_regs.h"
>   #include "intel_dp.h"
> +#include "intel_pipelock.h"
>   #include "intel_psr.h"
>   #include "intel_vrr.h"
>   #include "intel_vrr_regs.h"
> @@ -483,6 +484,7 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
>   	struct intel_connector *connector =
>   		to_intel_connector(conn_state->connector);
>   	struct drm_display_mode *adjusted_mode = &crtc_state->hw.adjusted_mode;
> +	bool pipelock = intel_pipelock_connector_possible(connector);
>   	int vmin, vmax;
>   
>   	if (!HAS_VRR(display))
> @@ -523,7 +525,8 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
>   		 * the fixed refresh rate path. It is generic across transcoders
>   		 * and gated on platform support and a valid debugfs ratio.
>   		 */
> -		intel_vrr_cmrr_compute_config(crtc_state);
> +		if (!pipelock)
> +			intel_vrr_cmrr_compute_config(crtc_state);


DC balance is off by default and CMRR is debugfs only for now, so this 
is probably fine for them for now.

We can add a TODO to handle them in intel_ddi_compute_config_late(), 
once the sync group is known instead of disabling these altogether for 
the tiled display.


Regards,

Ankit


>   		intel_vrr_compute_fixed_rr_timings(crtc_state);
>   	}
>   
> @@ -536,7 +539,8 @@ intel_vrr_compute_config(struct intel_crtc_state *crtc_state,
>   			 crtc_state->hw.adjusted_mode.crtc_vsync_end);
>   	}
>   
> -	intel_vrr_dc_balance_compute_config(crtc_state);
> +	if (!pipelock)
> +		intel_vrr_dc_balance_compute_config(crtc_state);
>   }
>   
>   static int
> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
> index 31955c9277b2..11cd0699b5e0 100644
> --- a/drivers/gpu/drm/xe/Makefile
> +++ b/drivers/gpu/drm/xe/Makefile
> @@ -329,6 +329,7 @@ xe-$(CONFIG_DRM_XE_DISPLAY) += \
>   	i915-display/intel_parent.o \
>   	i915-display/intel_pch.o \
>   	i915-display/intel_pfit.o \
> +	i915-display/intel_pipelock.o \
>   	i915-display/intel_plane.o \
>   	i915-display/intel_pmdemand.o \
>   	i915-display/intel_pps.o \
