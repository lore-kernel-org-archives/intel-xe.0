Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E3C2606A31D
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:07:49 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Rq34LYAa
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3736710F8E1;
	Tue,  8 Dec 2026 10:07:44 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1F09810F8E1
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:07:38 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724458; x=1828260458;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=dVdT1hoRspT/iVF1xr7l10mXZVtq8OKEpwjKn0QQ5cA=;
 b=Rq34LYAa54WkY6DqdvRos3oO8mm7wCBh1ZeBhXw0QCPkD2MJ5IZS8tJ6
 l8wDuhV2ZURJVIZiCgMLnG8GhC0ex3Ckc6v6+w7zKEia6b7XeQuNoZOC3
 +RtW2nmRnf9846Hjmiiop8YZb8JpznAT4wQNh64+mOquy2CoRbPAffT2O
 qCul8E0PQL9MLg0EGhqDx9K35Ltz6AxBJSz7uPf76WuYbJ96Aha23+hnY
 RV/M4gK4fxZSmBhA7k+2B22U5jSJ63cJFwQ1/KYRy+aSkH+/j3Gi//4zn
 I4Ao30eKYUueNOWUqsd3EgynVpUpV1rt7CSRn3qQ4mrbdDUUsk2yp7w+i g==;
X-CSE-ConnectionGUID: 0Pt4cuapR1a65D2h3LyMxw==
X-CSE-MsgGUID: 5qgoEVeeQJ2TdD1FiAtPww==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5540915"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5540915"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:38 -0800
X-CSE-ConnectionGUID: rUBaNY7SQzqzEqeJalUjGg==
X-CSE-MsgGUID: UKh1MPZlSkCXeq6CNFruHw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15187589"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:07:37 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:37 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:07:37 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.29) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:07:37 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OJApeRWfr7sPt1mcILX5voU9Hdxf5fi8DY12A44+QRcSplqF5M5Pt4PwisiCjB6WNzgIDqHEwXxVfNHCMrQnF1snQ71PWhYEHKPKR2QwhHeftJ4nFYEp2uUVQkC+f+3ZnciZVrs3l9Smv4g4pqJcprraBkT2gyuPwBMNI8U0G84qIrW5jhWrrSveyIjIqULnRhK/fhkWYhX0B5i2NZ1KI2JqPhTFPQ5Gmv2L7IAjNlFN+xTRsfkzIUAUIWhuDb5YEThZHRB6JsdvheBttue4JDjZy9biN+g+NdqdwD+6wCzjgud89WEwb6cKITw8zUphqDxSRJ+UEnzXYjDmlg3/8g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=dVdT1hoRspT/iVF1xr7l10mXZVtq8OKEpwjKn0QQ5cA=;
 b=t+J49nxYjpiXlntiRpEPPTos72gUbAuXU+ppRZmGxSuwTg0XkwKwuEwQEEqsrzAYw1bexq+cnCFwW8vmRPZ0jb2tQn8CfvPxFXvGGFIUERyD/qmo28iaF7u5ZAyEdbCsmYy7vEmhjfHTQ3bkRavBAiD9ocy/R6fyfU40CDbxeU+/Dkns0oFuugZt91YBInmgMnsON7oljt5rt4b5+pmWMS08ZQKodAR2zTUCqDL8QzMbkM9zTgdvuZuhlQJSxW0rFM60+8Gtk01Ev0zg7hklY+3K3v0RS3GljpbgYV0lkqDw/+f+mGAT4brs/i2A78PDhfwNMFUmuGlWvAPybKBSxA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:07:35 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:07:35 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 02/12] drm/xe/pf: Show VGPU profiles details in debugfs
Date: Tue,  8 Dec 2026 11:07:05 +0100
Message-Id: <20261208100715.967706-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DU2PR04CA0308.eurprd04.prod.outlook.com
 (2603:10a6:10:2b5::13) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: c8ff8ca7-bbf7-4677-d930-08df551314ed
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|11063799006|261009223027099003|18002099003|22082099003|56012099006|261022105027099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: ZlDd2mTHxxaI6bTFDWuT8lS4yq+xqOWV+oSshrq+zn6OtXebWM03v/bNTIH/D5ZKwRrLSZ4iXpvWsBVRuQuPoOgV02RZYTd7VV1L/TH2QyOAI+gDrYi4c/2ATIQYALenuHVNQZgQVjvTI1rVY1xCikI5D33pUMze8gcJKeuEJ/e8AVFnL4NdTxyO3VfurHeVEDHfIdcEuAMzeHtvpaisOPKMY+B8VySC++tCKN1FQc0qXALNRWW42Np25z76fQhD4YQrBA9JoiyYfcFQfsH8wd+AAVRMLmu/r86E87trem5y0eUebfn2PYC4O218HQAPC1GyWeDQ3YAefUMGBEhtNP8+Cs6u8+PX96N+cH1scP1AP+yuRKqKIpFqjeZ/MFAz0bc7KCSrd966XR4JEcGxPOKx09QwmvpQOt7rr7zoAYbhKElcDE7U42gavBLscwuz4L8utpIucaRn7/eHclDkXh8Nhlgy0sxrCg9d/9CEIbOkko3DD1NL3k8JOWtc9l33sXLXKALk1PvgGvgk5lSMXikXff4ybyx61K/DylDlrMF7ZdWxHAsC19ZWdIJP7l6b0KcJ1Og8teHF+OKvl9EVIB1tBoikTif36ZR2dMifHvcbNHj5r8z72hjiDla3QNYnhHM2xCvAGGCDkxRJub0+Xh6p+u0extgkcedxvL2kGok=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(261022105027099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eGFsRmNNVUZZWU05T3hzVUFNN1JHcVV4QzhoM0IycEZvTzlFWGpkWGNaaUhm?=
 =?utf-8?B?WnNzb2JzVUd5MkpGSDFBUWppaTRPZ3pyMmR0NStRaXpldk1lV2RZM2xoNGo4?=
 =?utf-8?B?c1hSdXh1anpaYUxHV2dVbm1Famx5NC82QzcrZytCMmxZa2tQNHVKcDYvY3Z0?=
 =?utf-8?B?K2dSOUhmUGYrQlBtcjhNVXE3MFBxQXpGdE05bWJ5bTBtelhQS3ZRMk53RThX?=
 =?utf-8?B?Ly9hTXZ5STlpT1BPaytSbmxJeVRUMll0OS93SStsakZ4eU9DMzdqUXV4Z0Zn?=
 =?utf-8?B?NTQwYmt5cENpZWptMG4xZTRDZG1FY2hOMmV4MmQwSlljSTlUNmkxTFVGZ3JT?=
 =?utf-8?B?QjFzdStTSysrZkhZZVVUNDRuem9ZQUVQajZSazF2K2lDK2dIanB1VTZIOE9x?=
 =?utf-8?B?NHZpV2MrYmtpb3FtOURuNm9nL21HNWxZbjlnem90N0JhcjhmWStaN0JocUdL?=
 =?utf-8?B?bG9GOXdUWHJvVVE4b2hlcFZocTlEaElMK3ZKUXRPVUNYeXpWOEVTaE42RjQv?=
 =?utf-8?B?cndBOXhidjNOSEl6a1BsTzFQZzJDR0FPVDh3b3JMQ3NVNnd3U0lSbDA3VHVp?=
 =?utf-8?B?dFZNMmUxSENrMzc2M2VUK01MdFptVEg3UXJCbVFzRDJya1lUN24weTRkcFVD?=
 =?utf-8?B?SXpiNGloKzNObVdRK2RBVTJZbmFGVVV5cCtwMW85K2tsemVQL3NqTnNiTVNX?=
 =?utf-8?B?b2dGM1ZXVUhFdWRPOGVMNHZ2MndZblBZbHpUMjQ1L29GN3R3bCtzVXVJcHE2?=
 =?utf-8?B?MThVSXVFM1BqZ2F2YlFIempRbElSM0RwODJmYU1KbWV5bnNmYk15aUxIQmkz?=
 =?utf-8?B?MHpsV2NWcHpRRGJsampMRmtyNEJEM3RwTE1INGlkcjJpRmswL2ovSkx1dlA1?=
 =?utf-8?B?V0ZMZnVYZ1EzR0llVXJTa0dIQTRGTWZKejd6Uko4UjNyaTc1T2djdER5ZHhH?=
 =?utf-8?B?WWtMcFA3V1RuRGEzZFZQdGFTMWo2WVg1S3hVbHZiTVBFQUtFOW5uTllXT04z?=
 =?utf-8?B?dkl6SmdFa0tqa2lPbFFoTzNnY3hteWlnb2FBUEVKUTRvUUE5UEhENVhGNVJM?=
 =?utf-8?B?eXBoTStCaWcreTN4Qms1ck1NWlBUQ1Uzd3BFYUl4R1EzMUxEY3p6ZVhmeGlQ?=
 =?utf-8?B?dE0xV0Y0MFNaUDNpNmRJemptMHFlelJBbDVkODlyKzVQNnQvZXBUL285V3cy?=
 =?utf-8?B?SURTQWZjMmhyZmRhK0F2WVEySjVwTnk2YWlydDVUSHJsdm1iV1RzU0pTL1JW?=
 =?utf-8?B?RG0vSytmdnVQMVdoZ0hOdTZiUTUxZzFZRzVKWHhUck56SnRJMW43NjU5aUla?=
 =?utf-8?B?d3JqTkphOWdpNmNzTXZVVElna3prZEkzdWdlNGdBTWpmQzM2VjBvTlFWK3dS?=
 =?utf-8?B?Rnh3UGExeVZnMGJDQk1lWWl6aFY3bVBCSzRGb1cyOU45YS92ZmNFYkFhbFBE?=
 =?utf-8?B?c3Y0bmNNR1dTb0tjTGltYnpady9WOEtxdUZjOXBFVHNuanRJVytnd3BJQ2Zm?=
 =?utf-8?B?bzZUSmZ1czBCUm5OdDkxQTJWWW1SWmNVZ1R3SGZ4R0x0UndWSEVGUmt3T2N0?=
 =?utf-8?B?Y3VIOFQ5YlNSM055RG0vcVQxaHFMK3gzSWRUMG5kM0Z4ci80bDQ5bERBT0lU?=
 =?utf-8?B?T2xBcUpLZS85eklLTVdSV3c2L3lYQnhnaUM2RmpkTUtCNXRLUk1qRU00OWJQ?=
 =?utf-8?B?ekN4dEpWZ0FHNUxuRmhHYnp4RUplRDFNNnVWR2FHbjZMMWxSWmhnOVJ6SitF?=
 =?utf-8?B?YTNzTzUrRzNmSEFQazVqaitHS1A5MzNjNXJPcWh6OGZaNzhkdVZ5cVFpY2lI?=
 =?utf-8?B?akhWTUQ1VWtZVm1JZUZxRmZFQ0lBMDh0WUdpaDJsRERrVFdPdDF2TS9GbVBs?=
 =?utf-8?B?MlVBT0lmOVF6cjA4Mm9pT3h5d3Brc25nbEdEMTZ6MFNjbzNiSndpTnh0MmxR?=
 =?utf-8?B?RFhNU3ZQMjBrcGtSbVJUUnZ4U3o4d2x6NnA0SkZLR3FaRVBYUmw0MWNtN2po?=
 =?utf-8?B?L1RPNXNzTEhmUTNmekNScC9rMkpjSCsvbFRaOC84NDNURUxSblRCZGlQaTJn?=
 =?utf-8?B?K3JNNjNQZEFYMU9VM0g0cWRreTEzaitRV2h3N0V6UUJPL3hyemhOMHR5eU9P?=
 =?utf-8?B?WVhGdEZPRUh3ZU52ZVdBUERMTWthNWZRMjdBVCtuVHhWV2VQUlFBMGNQOGxi?=
 =?utf-8?B?a3VwMUluTWg3b3FFcWdkWnljMW5rTEFwYzZWUjZWclR2TUd4L0xYME82cFM2?=
 =?utf-8?B?WURZcDlPdW1YVjB1WGhUVVRKbmJDelQrME11SkxQbXRDME5RM1BTRkE3aFh6?=
 =?utf-8?B?LzFlMDkyaU45cjlWUjdGdnc0V1VIajZmV2tJTzVhYmg5MjRuK1NOeUROU3NT?=
 =?utf-8?Q?OA7E8JAQ+aMM+zpc=3D?=
X-Exchange-RoutingPolicyChecked: JNuFG+EXi9CeEcS1Ms8mCrr2EhsN1TkwPXTrB5qLJ/5NeIM/XnGx7BoUQYgfq6nErNbnCok1vHhi14Q0+IJlkGDWwtW8hhbPPj4FtqqkQyvF9Y5jm7hEy13EAFzUx8ivdEDOcAdTc9upMo9fmX6xwuWfLVgiLpObY+/PESzgaN2EvRgp5R09gf5mOzxY16qFwiPELst52TjRPVSXSncKhFPaMzXW0lVTkAPK4Fwb6pGvgloeJmPSsVuq3edASyV5/X5rxrGTynSce2Fe6WkQ7i3heSl1yp09Au8/qp5MQLjut401FY4q8qvx4WcCVvInKJsHTVXQpqh5KVXbRwCswA==
X-MS-Exchange-CrossTenant-Network-Message-Id: c8ff8ca7-bbf7-4677-d930-08df551314ed
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:07:35.4855 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: sSlFk1HEr2T68f5ku+CwUezkCG/56Vjhx7OlKKdl24gJ9tgN38EZN2PBcimTLkaXTv3/JHlvOUX7sBVu+YRfBBbEt0JDKqgEEVtUixEsLis=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB452602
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
X-Spam-Status: No, score=-19.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

Add debugfs file with details of all currently available VGPU
profiles.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c | 19 +++++++++++++++++++
 1 file changed, 19 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
index 81b377830d6d6..e9a295e6e85a3 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
@@ -14,6 +14,7 @@
 #include "xe_sriov_pf_debugfs.h"
 #include "xe_sriov_pf_helpers.h"
 #include "xe_sriov_pf_migration.h"
+#include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_service.h"
 #include "xe_tile_sriov_pf_debugfs.h"
@@ -125,12 +126,30 @@ static const struct file_operations lockdown_vfs_enabling_fops = {
 	.release	= lockdown_vfs_enabling_release,
 };
 
+/*
+ *      /sys/kernel/debug/dri/BDF/
+ *      ├── sriov
+ *      :   ├── profiles_info		[ro] text
+ */
+
+static int profiles_info_show(struct seq_file *s, void *unused)
+{
+	struct drm_printer p = drm_seq_file_printer(s);
+	struct xe_device *xe = s->private;
+
+	xe_sriov_pf_profiles_print(xe, &p);
+	return 0;
+}
+
+DEFINE_SHOW_ATTRIBUTE(profiles_info);
+
 static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 {
 	debugfs_create_file("restore_auto_provisioning", 0200, dent, xe,
 			    &restore_auto_provisioning_fops);
 	debugfs_create_file("lockdown_vfs_enabling", 0400, dent, xe,
 			    &lockdown_vfs_enabling_fops);
+	debugfs_create_file("profiles_info", 0400, dent, xe, &profiles_info_fops);
 }
 
 static int simple_show(struct seq_file *m, void *data)
-- 
2.34.1

