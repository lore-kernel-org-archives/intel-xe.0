Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A14CA606A31F
	for <intel-xe@archiver.kernel.org>; Tue, 29 Dec 2026 14:44:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=j1NBLZ7L
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 61B7C10E561;
	Tue, 29 Dec 2026 14:44:24 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 27F5F10E561
 for <intel-xe@lists.freedesktop.org>; Tue, 29 Dec 2026 14:44:18 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798555458; x=1830091458;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=Fo53hoCad1O9SZqjafzoK95WtUOwM4u7gCrIaf4WGmU=;
 b=j1NBLZ7LglQklENbdiyXfiGBapU4vflILYZ7e3NBoUVt8bSvLkHXHRie
 qWPutvVzkNJjJ+uqKEzpOn6vlfSCY2UYMP8yQxsw1VGli702WrBSpJOgQ
 qDojTvjz9PGlIyE3yCcmk2tz+zno22WFOf4r1qspQkrJuDEd4ed+r57jo
 bNI40aeLzF0JDQk5Op0TIS1YvGPlTsDjN4ek7zNQZKFYSEGaHHAUY8CT2
 KWUEJdLAibmohv7rEnI/L5dvfG5yfm7MZGitfObQWyCCEWuUXrInZZReE
 B9C71VHoWNGHlVRi/3EFj0gNMmxbVabKx9eq1wruGxXBA4XZbKpUyNiWw w==;
X-CSE-ConnectionGUID: +huatIwVRYiCTbilHw5TLw==
X-CSE-MsgGUID: A4JzmzLdR3uBN8hy7YaOwg==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="1157371"
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; 
   d="scan'208";a="1157371"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:44:17 -0800
X-CSE-ConnectionGUID: LgtwhBz9RQS4k7PuxytGGA==
X-CSE-MsgGUID: 7B4c6Hx7TIiBN+cFNVSCZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,134,1794902400"; d="scan'208";a="17283144"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 29 Dec 2026 06:44:18 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:44:17 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Tue, 29 Dec 2026 06:44:17 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.12) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Tue, 29 Dec 2026 06:44:17 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=AjemM0xrtNsdARkhz6zlTkkatIUCVh8RChPUcKpO1ael+FSC+jVwzDrMbeZNTGcewN6wKwxImx5kMAvy75BS1gEIaEz2VdCygEgwwoXyTGhjQiaeOpBwnxJ7YENf9OJ3BD0N8T4hEQzMFP/nE7L3KcsENozOp4Dxue48JVxWq5jk9DhY9Hb1hX75COIRt3Eqv4T/Jf9kMQpFdPYcGxzrp5sf9GSTYbCDKjU+8WSh6oWDmmwp1N1xR1t8nK/m7sBO4NY9kUr/njY5N3GoSr3+b8424GFF3RaupWjSCouf7Ydgm61ByKPagMopCWv1Munz0vFacOkFlovYiBYJAb0Sng==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=rTXkQFz4Y8y0QBoJQkXx2gVdY7u6NE5X7s6S5VnoIBk=;
 b=Yb+qJhJ2CcA+WjCSR30VZ3wfP03b6aFnNeZPRYVPWec1O2Rjvzr0flub+aq4GUOP6aRDC09ZZaOC+X0LPadXnLKpYSfNyReyfMKi/DdhdRPi+IylMRk4X0by3KAW1T3PqORAPA2DuD6swhYhthT10ewfSDtUkgf6SGYynp+mkZB3yTzlbJ3PUBc7s2hSLX/i6fZxVsQ54rB6l7tEozyMP53KkupdyV8LIVLmAtRtw/oDBj4HFcdLkjGKZk7trARc6KzqC4zIP2Rbs7vW/k4JrVh+rgXP3wb98DvRMUnQdLae9cVFcnBnxASQ69JkfBDOWX3TAbRe0sDQBbLsX45EjA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by FT1PR11MB671131.namprd11.prod.outlook.com (2603:10b6:170:2f::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Tue, 29 Dec
 2026 14:44:12 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Tue, 29 Dec 2026
 14:44:12 +0000
Date: Tue, 29 Dec 2026 15:44:05 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>
Subject: Re: [RFC v3 03/11] drm/xe/pf: Add sysfs controls for VF GuC log access
Message-ID: <20261229144405.rewxqppd2zymgoxa@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-16-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-16-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: TL0P290CA0002.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:5::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|FT1PR11MB671131:EE_
X-MS-Office365-Filtering-Correlation-Id: 387a04a5-1601-424a-919f-08df65ba3410
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|261223233116899003|18002099003|22082099003|10067099003|261022105027099003|261022075727099003|261021123027099003|261021121427099003|261009223027099003|261102123227099003|261026121527099003|261026140227099003|261028144727099003|6133799003|4143699003|11063799006|56012099006;
X-Microsoft-Antispam-Message-Info: okJ7dUqd1Jiy75SKryUopgfZAE3Bxrs00U0CwMUNWEyqLDSZv3elRWwXC4frQZLVC4ln7iELPqS4r4ojow1CDgfB0xyJanOKQqNEL0/Db3QuLphn9KkNHMxfbg9xLsfzbw0ZRielpKwnYjOb354BE1FLDKqNNETUSryJLVRWX+jKNoh4HvDXHRbzFwqENmurif9YulHKD1XbHbyaA00US3dummgM2b0b/3kK5gnqIB5RTTaESs/r1lnhA7hiQoMnrO1dq4Mma5NBnOKyuETY+MgfI0XnbnVYsfUnliW5kod4W2hffW5v3Izsmrc5D7aebgjZV55teu+e1HGGjocYtcaqhV7iFNthjBGdx/HCM0QzMHLhBp/VFGQaBV68XMHodsy0hrut/oYdFDpV41JfTsRbzT0TE12Hs4fE0Jm31ahM4r6xshYecT+ZXYKOIxQYB3naJEK/QbitlDAUcHsqgTMZnccT1jxTXEu2GzJOdosrzH63x3zm2tZ8NZS2zTMhkGsms87s/gerBuf56r96UBaoLI2wztC2r4OwynTvcqmIkcYWh0CKCsUhVXoeqwIN3KBJvKVoI6txdaRtaPjrg+CJVW71pDRjr5WiC7Er+J2yYNZxyfOsqjPJ1IkBywadRQZlIsmebWFrhxxfleHQtvm/q8iiN5ANUoTAu87WS6s=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(261223233116899003)(18002099003)(22082099003)(10067099003)(261022105027099003)(261022075727099003)(261021123027099003)(261021121427099003)(261009223027099003)(261102123227099003)(261026121527099003)(261026140227099003)(261028144727099003)(6133799003)(4143699003)(11063799006)(56012099006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?bWpNeU1jemdkaldUdkcvU3JtdWh1elcyVnFXcmNOcTVDUnNrTkVTdHdadjUz?=
 =?utf-8?B?MVN3RG5aMVhiYk15WDdrdjA2NzYwOStwNytzWElLS2tjMjE1cGhGc1ZNN3Nx?=
 =?utf-8?B?T1ozR08xMEFaY2JvRW85T0Qza1hkMmhnTFR1bkNJdXJ5R3ZFalFhQUdRRWZB?=
 =?utf-8?B?a0dQRExOdnZBS2tsNktWbVVwNFYybWpxdU5nVEt1cXZ6dEE1NVRnRForMTBo?=
 =?utf-8?B?d3VnOGFYd2pjUy9ZT1ZvbEtVdW9ROTNMNmJxL29UUnFuRDlScE9CajNVaU1D?=
 =?utf-8?B?cjMybjJPNHhkODgzakVVdXE3dkU2dnJzSFh1cldBVmpNUEZzam1aVmhCQkJw?=
 =?utf-8?B?OHoxK0xVTzZCTTdYdWtvdHE0NnUwWFhWam1CNWoybDlHVGR1VGs0WHFwOC92?=
 =?utf-8?B?c3ZjenU4LzF4NEpWVFlYeVlVZyt0VWdYYmo5azZEMVpwS3A3Y1FIOUxwV3Yw?=
 =?utf-8?B?VmFKMDlOaTgwYkNZSnBya0FSWHR5ZyswQ1lYSnZmV3ZkNFhVcWhscjZ0cEU0?=
 =?utf-8?B?Sit2ZW9XeTNSem5qUWQzYXh2Tlpkd2NsR3VGMHpvb2VoUDJEbDFzL0JRRXFG?=
 =?utf-8?B?TkdyWitBcmpOYjFLR1B2OG5NbGs2Ui96SUQ2Z09CMEdWanp2WE11NjBBZVJC?=
 =?utf-8?B?dGxuMXNCTWR4WEM0dGJSYSs0MysvZ1lTTzVvbU9PQ0pvS1Z5M2NqYmtWZlhi?=
 =?utf-8?B?K0psUXVRbXRCUTVsWW95dmFYdWJyb3JIQXVwbGhJbEI5TDR6dTFhWnNpdGpI?=
 =?utf-8?B?SmI4UEVrMFV0TTlsK0UrNEtlaDJiQi9nM3JhQnZWZ0ROUDlLTnZvZ1lNM0pS?=
 =?utf-8?B?SmtGN0RuT3l2VGsrampzWTlmTmZlb2dRMUVJN29rWGVOV3Q0UjFmdXg2UFFx?=
 =?utf-8?B?eUMxRFdNUTd2bmNJOTVMczZhRjNLbGw5ci92eEpVaUg1WGtVNFBTRmpiUW1k?=
 =?utf-8?B?akNVbkNGK2ZuTHZZWGRHTmM1SVhNZ3lWeGhRclpkYzdHZzF2ZW9uSmlOSWc3?=
 =?utf-8?B?emF4VzRNclhFZmczc0Q1aFI1YWFsT0hteXlUUGRjMjRteGNWZEdnR1l3VU1y?=
 =?utf-8?B?YW1DbXp0QnhnakIzQi9aY2xCbWplSDMyTlN4c1N4a3VtRjlodmZKSWNwdHFq?=
 =?utf-8?B?MlViczFYaUVPblZHYlNSTDFkZHkwY0tXS1JyaWM4djBPRmtaYUhmKzV2Q2lp?=
 =?utf-8?B?RkxZSWFCZlRERS95WUdXRzYvR2RyUllpN3U1bHdWWTB0TXZkMmtFK3JQcXBF?=
 =?utf-8?B?QlpGWjRXb0hpdE5uUURBODZvaE1xeHNHd1crZm9RVzR2S1NWaXF5aEQ1TVRw?=
 =?utf-8?B?SGhkMXIrT2tLblpncVhOb0JOVVloRDhZMGRSd2dPR0ozYkJtRWdZb0NFQlF1?=
 =?utf-8?B?U3NMUUllYkZ0WHAxRHIzZlpPU2dBYlMwMk51ejk2NXMzSkUrT3Y1cnVFeTdp?=
 =?utf-8?B?TGl5VmdneEFwMUxqK3JaOE9wK1ViQ3JMTHFYNHZuZWtsWmhhc0pzS0xnYmYx?=
 =?utf-8?B?YVBOdEE0TEJFNUQrTEllOW53RUJJK3pzVzA1eElXR0xBUTloSm5RMmRmVm90?=
 =?utf-8?B?TTkrb3Z6VzJJSTRlMWRQZkxydkdCQzVDd2JibXJGZGM4MHpOQWdvQzFUZklE?=
 =?utf-8?B?WUNkT0RURHovS1NodmQwenQxZnpUNUNrbC9nZjlXUFVNejI0U2N4REYrWnRF?=
 =?utf-8?B?c29weFZ2bHdyTGQyY1gxZFNGMUFvVVhoRVlUU3RrRVBjd2tkeEJHWlF5clEy?=
 =?utf-8?B?bWYyb2p4N3prL0lpMFd5MW5wRG1sQ1FCWkxvekdoRFR0eCtQZjV1ZjNLcWtT?=
 =?utf-8?B?cENuOGx0d2FrRlBaQTQ4clNwOUp2b1VjalhlS3hxbUl2WlRVNUM3ZERhRTBs?=
 =?utf-8?B?MEVad0FDQm9OeHhPM2VWMVdGQkJpT2lJZkp4MDJrOHloQjFIL0gvdjNEL2JE?=
 =?utf-8?B?cURGK1IrTjhsNDV0Yjd6UlU5MjBFS2doVUVPOVBaL3hqNVNoVWNJdHNZKzlJ?=
 =?utf-8?B?SFZCSFA4WE9oSThGUzdKZWhXZjlkU3pHUUxDNlFTM2cvVHZwanB3YXB3UENl?=
 =?utf-8?B?K3o0QXNDOU5sUWtFc2tLSTdiOTNBOEhrcE51MXdIKzVPeTFZaTRDRmV2NVVL?=
 =?utf-8?B?UHlXOXMxY0xqVFViT3RML1oxUDBFbDltZlVJT1dCaFpjenp4bUVFY2dTbnZV?=
 =?utf-8?B?bERBM0EyTnBJMGxNekZIOXFUZHNoeTBzcmRvUFZ1bVFTQW45U01mR0dFMkpk?=
 =?utf-8?B?VjYyLzNGSTRvV1g2NzZ3QnVxM1IwYXZUWWtYZDFuT09hb0U2anU4bFpNWkZH?=
 =?utf-8?B?R3o5aGozWVRleDEybnYxT0NWeVg5SHVIWmhHY3U0ZmpYc0k4bCthOEp5a0hN?=
 =?utf-8?Q?xD2pNjQr9NRpWQH4=3D?=
X-Exchange-RoutingPolicyChecked: nggw86Di3Cu+Qnm4dEw3jaDZOpb0aEghcbNL+en7yvio5VvazMw2dilOCGJYzUFccyfqYIyEMnWd3XL5n1Y1Vki2rttnqU4iZjTL7OtH033P71d7RarnG7WRQGXCfGT2VUey37D7FWHlb/7hVoPkPnDlqpXLRn/It+HfRDW+AJpwg3NVThadimfJ41s0aLZ0lIAMhT/QJvrAEmAsxz8zAHgS4kxyPwpVlvmy5+u3UP4TrnlP0xEIuf/T23VV0FHfQgoMJUfOREVrxw9g4VhWttZEFmUW5s+MOApUTVVlAnyj7OwltowQfhBMzGDvbXeNkreqQk5dOL+9oCGSMxvN4Q==
X-MS-Exchange-CrossTenant-Network-Message-Id: 387a04a5-1601-424a-919f-08df65ba3410
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 29 Dec 2026 14:44:12.3805 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: iCm/F+Ffc8ErQtd9qMcd8ILs1cpD/n7kYHJ8mLhFpIogktZi1P/hAX6cf6T6KHq0YBMkQwbjlXuqMlEi3qfqq+2eP4KhsE2nc1NlpmMqeDE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: FT1PR11MB671131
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
X-Spam-Status: No, score=-17.2 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:49 +0530]:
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
>  .../ABI/testing/sysfs-driver-intel-xe-sriov   | 34 +++++++
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    | 75 ++++++++++++++-
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h    |  4 +
>  .../gpu/drm/xe/xe_gt_sriov_pf_config_types.h  |  2 +
>  drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h   |  7 ++
>  drivers/gpu/drm/xe/xe_sriov_pf_provision.c    | 92 +++++++++++++++++++
>  drivers/gpu/drm/xe/xe_sriov_pf_provision.h    |  4 +
>  drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c        | 30 ++++++
>  8 files changed, 247 insertions(+), 1 deletion(-)
> 
> diff --git a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> index 1d6eaff6882f..6a5430d411d0 100644
> --- a/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> +++ b/Documentation/ABI/testing/sysfs-driver-intel-xe-sriov
> @@ -160,6 +160,40 @@ Description:
>  			-EIO if FW refuses to change the provisioning.
>  
>  
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/.bulk_profile/vf_debug_log
> +What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/profile/vf_debug_log
> +Date:		January 2027
> +KernelVersion:	7.5
> +Contact:	intel-xe@lists.freedesktop.org
> +Description:
> +		These attributes control whether a VF can access its own GuC log.
> +		They are visible only when all GTs support VF GuC logging.
> +
> +		This could give a VF access to information about other VFs and that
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
>  What:		/sys/bus/pci/drivers/xe/.../sriov_admin/vf<n>/stop
>  Date:		October 2025
>  KernelVersion:	6.19
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> index 2841fb96ecfb..bf9273bde93c 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
> @@ -370,6 +370,13 @@ static u32 encode_config(struct xe_gt *gt, u32 *cfg, const struct xe_gt_sriov_co
>  	MAKE_XE_GUC_KLV_THRESHOLDS_SET(encode_threshold_config);
>  #undef encode_threshold_config
>  
> +	if (xe_gt_sriov_pf_debug_log_supported(gt)) {
> +		if (config->debug_log) {
> +			cfg[n++] = PREP_GUC_KLV_TAG(VF_CFG_GUC_LOG_ENABLE);
> +			cfg[n++] = 1;
> +		}
> +	}
> +
>  	return n;
>  }
>  
> @@ -2886,6 +2893,63 @@ int xe_gt_sriov_pf_config_set_fair_sched_locked(struct xe_gt *gt, unsigned int n
>  	return result;
>  }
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

This is a user input error, not a driver error - please don't log it at
err level (IGT negative sysfs tests will trip on dmesg-err). Other
provisioning paths use xe_sriov_dbg() and -EBUSY when VFs are enabled
(see pf_reset_provisioning()); please be consistent, including the ABI doc.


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
>  static int pf_provision_threshold(struct xe_gt *gt, unsigned int vfid,
>  				  enum xe_guc_klv_threshold_index index, u32 value)
>  {
> @@ -2993,6 +3057,7 @@ static void pf_release_vf_config(struct xe_gt *gt, unsigned int vfid)
>  	pf_release_config_dbs(gt, config);
>  	pf_reset_config_sched(gt, config);
>  	pf_reset_config_thresholds(gt, config);
> +	pf_reset_debug_log(gt, vfid);
>  }
>  
>  /**
> @@ -3181,7 +3246,8 @@ static int pf_validate_vf_config(struct xe_gt *gt, unsigned int vfid)
>  	}
>  
>  	/* also check optional EQ/PT/PRIO */
> -	valid_any = valid_any || pf_non_default_sched(gt, vfid);
> +	valid_any = valid_any || pf_non_default_sched(gt, vfid) ||
> +		xe_gt_sriov_pf_config_get_debug_log_locked(gt, vfid);
>  
>  	return valid_all ? 0 : valid_any ? -ENOKEY : -ENODATA;
>  }
> @@ -3281,6 +3347,13 @@ static int pf_restore_vf_config_klv(struct xe_gt *gt, unsigned int vfid,
>  			return -EBADMSG;
>  		return pf_provision_preempt_timeout(gt, vfid, value[0]);
>  
> +	case GUC_KLV_VF_CFG_GUC_LOG_ENABLE_KEY:
> +		if (len != GUC_KLV_VF_CFG_GUC_LOG_ENABLE_LEN || value[0] > 1)
> +			return -EBADMSG;
> +		if (!xe_gt_sriov_pf_debug_log_supported(gt))
> +			return -EKEYREJECTED;
> +		return xe_gt_sriov_pf_config_set_debug_log_locked(gt, vfid, value[0]);
> +
>  	/* auto-generate case statements */
>  #define define_threshold_key_to_provision_case(TAG, NAME, VER...)			\
>  	case MAKE_GUC_KLV_VF_CFG_THRESHOLD_KEY(TAG):					\
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> index 1e9d8c65531b..c037aaf79531 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.h
> @@ -87,6 +87,10 @@ u32 xe_gt_sriov_pf_config_get_sched_priority(struct xe_gt *gt, unsigned int vfid
>  int xe_gt_sriov_pf_config_set_sched_priority(struct xe_gt *gt, unsigned int vfid, u32 priority);
>  int xe_gt_sriov_pf_config_set_sched_priority_locked(struct xe_gt *gt, unsigned int vfid,
>  						    u32 priority);
> +
> +int xe_gt_sriov_pf_config_set_debug_log_locked(struct xe_gt *gt, unsigned int vfid, bool enable);
> +bool xe_gt_sriov_pf_config_get_debug_log_locked(struct xe_gt *gt, unsigned int vfid);
> +
>  void xe_gt_sriov_pf_config_force_sched_priority_locked(struct xe_gt *gt, u32 priority);
>  
>  u32 xe_gt_sriov_pf_config_get_threshold(struct xe_gt *gt, unsigned int vfid,
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> index 75a48d0fa859..642a37d52084 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config_types.h
> @@ -38,6 +38,8 @@ struct xe_gt_sriov_config {
>  	u32 sched_priority;
>  	/** @thresholds: GuC thresholds for adverse events notifications. */
>  	u32 thresholds[XE_GUC_KLV_NUM_THRESHOLDS];
> +	/** @debug_log: Whether GuC log access is enabled for this VF. */
> +	bool debug_log;
>  };
>  
>  /**
> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> index 6af219d93c3b..b705465e6c0c 100644
> --- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_helpers.h
> @@ -7,6 +7,7 @@
>  #define _XE_GT_SRIOV_PF_HELPERS_H_
>  
>  #include "xe_gt_types.h"
> +#include "xe_guc.h"
>  #include "xe_sriov_pf_helpers.h"
>  
>  /**
> @@ -32,4 +33,10 @@ static inline struct mutex *xe_gt_sriov_pf_master_mutex(struct xe_gt *gt)
>  	return xe_sriov_pf_master_mutex(gt_to_xe(gt));
>  }
>  
> +static inline bool xe_gt_sriov_pf_debug_log_supported(struct xe_gt *gt)
> +{
> +	return GRAPHICS_VER(gt_to_xe(gt)) >= 35 &&
> +		GUC_FIRMWARE_VER_AT_LEAST(&gt->uc.guc, 70, 85, 0);
> +}
> +

This helper is reused for error capture in patch 6, so the name is
misleading


>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> index f83a428d0480..90c38f8a2615 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
> @@ -886,3 +886,95 @@ int xe_sriov_pf_provision_query_vf_vram(struct xe_device *xe, unsigned int vfid,
>  	*size = total;
>  	return 0;
>  }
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
>  int xe_sriov_pf_provision_set_mode(struct xe_device *xe, enum xe_sriov_provisioning_mode mode);
>  int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active);
>  
> +int xe_sriov_pf_provision_bulk_apply_debug_log(struct xe_device *xe, u32 enable);
> +int xe_sriov_pf_provision_apply_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 enable);
> +int xe_sriov_pf_provision_query_vf_debug_log(struct xe_device *xe, unsigned int vfid, u32 *enable);
> +
>  /**
>   * xe_sriov_pf_provision_set_custom_mode() - Change VFs provision mode to custom.
>   * @xe: the PF &xe_device
> diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> index ffc3447fc8d7..9494a5547907 100644
> --- a/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> +++ b/drivers/gpu/drm/xe/xe_sriov_pf_sysfs.c
> @@ -10,6 +10,7 @@
>  
>  #include "xe_assert.h"
>  #include "xe_device.h"
> +#include "xe_gt_sriov_pf_helpers.h"
>  #include "xe_pci_sriov.h"
>  #include "xe_pm.h"
>  #include "xe_sriov.h"
> @@ -46,6 +47,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>   *     │   ├── exec_quantum_ms
>   *     │   ├── preempt_timeout_us
>   *     │   ├── sched_priority
> + *     │   ├── vf_debug_log
>   *     │   └── vram_quota
>   *     ├── pf/
>   *     │   ├── ...
> @@ -62,6 +64,7 @@ static int emit_choice(char *buf, int choice, const char * const *array, size_t
>   *     │       ├── exec_quantum_ms
>   *     │       ├── preempt_timeout_us
>   *     │       ├── sched_priority
> + *     │       ├── vf_debug_log
>   *     │       └── vram_quota
>   *     ├── vf2/
>   *     :
> @@ -136,6 +139,7 @@ static XE_SRIOV_DEV_ATTR_WO(NAME)
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(exec_quantum_ms, eq, u32);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(preempt_timeout_us, pt, u32);
>  DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vram_quota, vram, u64);
> +DEFINE_SIMPLE_BULK_PROVISIONING_SRIOV_DEV_ATTR_WO(vf_debug_log, debug_log, u32);

sysfs is ABI: "profile/vf_debug_log" next to "profile/error_capture"
(patch 6) - the "vf_" prefix is redundant inside vf<n>/profile/ and the two
names are inconsistent. Maybe "guc_log" + "error_capture", or
"debug_log" + "debug_capture"? Please settle this before merge.

>  
>  static const char * const sched_priority_names[] = {
>  	[GUC_SCHED_PRIORITY_LOW] = "low",
> @@ -181,11 +185,27 @@ static ssize_t xe_sriov_dev_attr_sched_priority_store(struct xe_device *xe,
>  
>  static XE_SRIOV_DEV_ATTR_WO(sched_priority);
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
>  static struct attribute *bulk_profile_dev_attrs[] = {
>  	&xe_sriov_dev_attr_exec_quantum_ms.attr,
>  	&xe_sriov_dev_attr_preempt_timeout_us.attr,
>  	&xe_sriov_dev_attr_sched_priority.attr,
>  	&xe_sriov_dev_attr_vram_quota.attr,
> +	&xe_sriov_dev_attr_vf_debug_log.attr,
>  	NULL
>  };
>  
> @@ -198,6 +218,10 @@ static umode_t profile_dev_attr_is_visible(struct kobject *kobj,
>  	    !xe_device_has_lmtt(vkobj->xe))
>  		return 0;
>  
> +	if (attr == &xe_sriov_dev_attr_vf_debug_log.attr &&
> +	    !vf_debug_log_supported(vkobj->xe))
> +		return 0;
> +
>  	return attr->mode;
>  }
>  
> @@ -247,6 +271,7 @@ static XE_SRIOV_VF_ATTR(NAME)
>  DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(exec_quantum_ms, eq, u32, "%u\n");
>  DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(preempt_timeout_us, pt, u32, "%u\n");
>  DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vram_quota, vram, u64, "%llu\n");
> +DEFINE_SIMPLE_PROVISIONING_SRIOV_VF_ATTR(vf_debug_log, debug_log, u32, "%u\n");
>  
>  static ssize_t xe_sriov_vf_attr_sched_priority_show(struct xe_device *xe, unsigned int vfid,
>  						    char *buf)
> @@ -294,6 +319,7 @@ static struct attribute *profile_vf_attrs[] = {
>  	&xe_sriov_vf_attr_preempt_timeout_us.attr,
>  	&xe_sriov_vf_attr_sched_priority.attr,
>  	&xe_sriov_vf_attr_vram_quota.attr,
> +	&xe_sriov_vf_attr_vf_debug_log.attr,
>  	NULL
>  };
>  
> @@ -313,6 +339,10 @@ static umode_t profile_vf_attr_is_visible(struct kobject *kobj,
>  			return attr->mode & 0444;
>  	}
>  
> +	if (attr == &xe_sriov_vf_attr_vf_debug_log.attr &&
> +	    (vkobj->vfid == PFID || !vf_debug_log_supported(vkobj->xe)))
> +		return 0;
> +
>  	return attr->mode;
>  }
>  
General: both features are unusable with VGPU profiles.
xe_sriov_pf_provision_profile() calls pf_reset_provisioning() (which
releases the VF configs and thus clears debug_log/engine_error_capture) and
pf_enable_profile() immediately enables the VFs, after which the attributes
return -EACCES. Is that intended? If yes, document it; if not, the flags
should survive the profile reset.

Thanks,
Piotr


> -- 
> 2.53.0
> 

-- 
