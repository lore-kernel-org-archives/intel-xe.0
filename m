Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF7DB606A338
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:30 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=joGo/rW1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A2E4210F8E1;
	Tue,  8 Dec 2026 10:08:25 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 703EC10F8E1
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:08:19 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724500; x=1828260500;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=8w6rPKOZQunFGYmlp0dhzmj7ssA2y9czG2DkmGm3CrY=;
 b=joGo/rW1euxqYIYP5cioSgFpfBLzEYvd+iMV4Q6DYVx3+dHt9PffFFVG
 oNOLzqPOpLcXBgz2lJv/wEhmc4/TQqYwDyfPnmGuMJyc6T3wkZsA1ETOa
 +FMuP66SP589sUwzj/Pi2mZ08I5HvWYd5ci1EE152otz+I8pf7wwKgG+3
 7rj0k4GahMd+goNT/qrzB9qLuzQ7qIcIKF/mq55z5vizyaZbr9n1PHq67
 cnJsvw29d8qUaV72p23DoPz2vwxCQL+n3Kn/jmYNexHwBJ3Zt7JvLiHsV
 COAjLdpOmx0cKnC4nfcQ16l0VJDqv0yFoW1LkjoqMM+cIgI90/L/eC9QC A==;
X-CSE-ConnectionGUID: poICeLWxQXGI4w6EG69bOA==
X-CSE-MsgGUID: /SkRyezRReS0joQJk9YRrQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5739324"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5739324"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:19 -0800
X-CSE-ConnectionGUID: gBZtJNDWR36LMmg5vLk/yQ==
X-CSE-MsgGUID: iXteoAG3TxK++W3e8C9A9w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6406420"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:20 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:08:18 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.8) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=HsdpwCE5ugvspHY3EBzrfpROVYTtkFXOp3L6C/7hLEMtDrtLgMWa1v6LcmgDJYmNuQniBbaQuvdAESuP+hIFOHjIH6Yh4CyLoWKbr8K2yhex1pQFdmzs5eTsrmzxWsNb5JxDZTr74282r3HGuk0Mqw+2eptklcsUT58XbHm+Wg/Hw+iLzue2xcFWijhXakUXsRVOT0UY0fu795AE9Es8NnrWQOLjLGg/XByHAkKBEjYjx13WJIBTLSXkrucnys0RqruQTeK+P0Xk6UovFaVK0faiKsiYocaPVbUqCcR9jsQenAFCnlJ5yqZ3qD5P0phKhuaXolxi1ght8ajPZVgVAQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=8w6rPKOZQunFGYmlp0dhzmj7ssA2y9czG2DkmGm3CrY=;
 b=pEVS11HigaN91OB5FuK/Gvi6LXPqbfnUvunCI2ERqG9Osq4idDZjDcjzfgso+XY/Wq4vB+y55NkAFKa830shzQ/ARmRdNOrq9rIYyHeW11FVog7sKRraJAfgRWZnsuiUwdX0iuyaA0Mf7KJXLLKMzYCsym0xBMGt999bZB6hfWp94fo86Bo9WHIN6snrQ9/e0kBUdoKv1R0yPDm2iCARvMeWaI6Ftsh9bleI1RmfIGMcrpHdg+oHPCfdlIip69RtBdEM9+05pguXsWnI3T5jf5dDWC5jQR4vCgUkcM24giVMOU9rtIubuXELLN0BSAse8llkZ6nPdNiMX+cj+Zq00g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:08:16 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:08:16 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Rodrigo
 Vivi" <rodrigo.vivi@intel.com>
Subject: [PATCH v2 12/12] drm/xe/kunit: Test VGPU profiles import
Date: Tue,  8 Dec 2026 11:07:15 +0100
Message-Id: <20261208100715.967706-13-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB9PR01CA0004.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:1d8::9) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 722c7731-4a65-41d7-aca3-08df55132d42
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|6133799003|261009221227099003|261009220027099003|261009223027099003|261009223327099003|261009221727099003|18002099003|22082099003|56012099006|261021135927099003|261021123027099003|261022113327099003|261021133027099003|261022105027099003|261021130227099003|261022115727099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026135527099003|261026121527099003|261026130827099003|10067099003;
X-Microsoft-Antispam-Message-Info: oLwW7wwAc7ddCOy1FO6iLNLMSgqqjHIXtMXo006c277FVXeEI3ZD1RJs9omGzRMYgL8dGf3PLin653z+KYlQmw5sCq3nCYtL8qrmLeuy0t32SNg+FPUq9/spmEYQgyf/ZLIAXEuSwwrPduFj7Vc+PGWhfD/t99jx39Y5NXGS7pyRcYM+CxQV7IEQrohxLKNoJzQPOUycfWr3hdJdUO+CdO8W7oxZYCBlqX99XI4sWavbs8tpvLX8HnIyarHVSrmwgd+DfVYNfAUowwa4FK+G9Hj1CHjvE590+FYE+rrJZDMk2snkMIFc3+8ThmPFHuKwnaotZaiQICeXRYOYeKbe/IX2yd6lpl+zYgopbNKoGADqYAD7FoHs5vbMOSxVKG82HFqq6S06Rr6iWh5xSECMoJJQXGw+EOy2MjwFBAcUx0AJ/nNiO8jLAvX4yK+0sU3acOIHxWZO0B4QrdYN/0OWM8LMMPRtiahde7JdP/eftA3NmTY4tbXyKvUr7fe49VZf1VZW38CVgFbAPiEFSa49j0jqvbWXu+G4Oh+vab56x16U7LgZdh/fzn2VRZ8sMwArQgpQWrCKv0ESUVII0MPk8Af/ilHdG8QJT+p1GVBDXBs/LkQxf2vpQaLGfw73emEF+MKhkordzij5Au7CIzobJyw79hM8H0atn69zIPnvrcg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009221227099003)(261009220027099003)(261009223027099003)(261009223327099003)(261009221727099003)(18002099003)(22082099003)(56012099006)(261021135927099003)(261021123027099003)(261022113327099003)(261021133027099003)(261022105027099003)(261021130227099003)(261022115727099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026135527099003)(261026121527099003)(261026130827099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?OW8ySHpKUWVVSmtRTkszakNZNkdxbWgxRW9UYXE5Z25QVEMwZFZxanhaZ3FT?=
 =?utf-8?B?ZFVCbmtIZTBwRHFxbU1PTVlFL2dGdEtIZWowL1NsQXBuWUZqYlN3bmhCc0xC?=
 =?utf-8?B?aVJadlQvOXlxTmZrMUF0ZnRoeWgzaW04NkxMOTdVTE9UUzlqbVI0MTlQcVN0?=
 =?utf-8?B?YlZTeXdpM0NVclFxS3Fjek84cnRzdkFnc2F5RUNTNEZ1SnlqWlNubWFBdXpF?=
 =?utf-8?B?R0dJNDBkN1l5OHY2aklLK0trSFFlaEhUOFcwdTJia2ZKdFJiVlVNWXluYnpC?=
 =?utf-8?B?cGZEK2MxVkpzTHRDeTBaZ1YrREtIUnR0QjlUaU01SjZMK29KNVF0bWV6Yk80?=
 =?utf-8?B?UGVXNGNGSjhwT2pKU3Vxd1Ntd1ZCUUpMZHpWd0dKOFI5YUFlNDFDMXp5SEpy?=
 =?utf-8?B?ekpIb3kyWXhKeU1ESGU0M0VkY3p4QzNSQ2t4enlqUTUxMUNzd2lIN1Y1Z0Vi?=
 =?utf-8?B?OTlWaHQ0WVRHN1NKOHpOL2M5cTJ6K1dQejIvdEFSZ09rK00yQjJxaWhJZHhy?=
 =?utf-8?B?OGxldHJSVXVhdUVPQUZBSlB2bUY4ZzlwRWZmU09MT1BFWUZpdkprb290eEk4?=
 =?utf-8?B?eEN3YWkxc0NEMVo1SkFHdFIyNGNPdFU2NGlUeDA4YkM3V1dLMDl0dVNNeS9T?=
 =?utf-8?B?amFlY0dIVkxQQWh0UjBIUEZkb0I1TzhyTlhaUURkNDdRQmYzSWR3RzhqS051?=
 =?utf-8?B?VjI3cVE1aUplN29PaHkvbjV2bWxCZjE1TytvdzZrTTc4M0IxVG9qMVRmZEZp?=
 =?utf-8?B?UDJMVFVhL09kSktacDQyYnQrR2pYV2JVWUNNK3JCcnJ0NVphdGppQ0d6cnFX?=
 =?utf-8?B?M3lvODEzTE92K1Njc1pwZnVmbEJhN3ppbXowdDlvWi9qUjdxSWFFOUxiMmsw?=
 =?utf-8?B?TCtpZzBLWlhvT1NibVhEYm5kZkZGUmdyZG5XNFVrWDFaZjFFU1ZCak9NbXIv?=
 =?utf-8?B?b25CNkhsU2YyL09RSzBDU0tOUllBNVZYdExMVWtyZTlpU0ZDeUZhR2ZrbXVs?=
 =?utf-8?B?QlVXWHhmQzcxVy8rR1gvOHpDUUZKaVlQcFhDOU96bWhzUmRYTWpKWFRJaE1O?=
 =?utf-8?B?WVh4MEkxdzhad0xVT3BXVlB1dXdCa3BKR1pFUzl0WXlHZ28wSm45emlodWdr?=
 =?utf-8?B?RlNpSWV2QzBjQXA3MVNlYnJvKzE2alNGTTJTZFVUVU9xWUtSSUFyV1RGSkV0?=
 =?utf-8?B?YUZIN2tET1lITjlJaStLUk9lbEVGZ1JBeGNEVVFBMjV2cnc1TDNUcFV6cit0?=
 =?utf-8?B?K0o2MitldWR3ZFRXeEVEb2xDbUduVnFybUQ0M3JDNkxrTldNbitPRnRqTEUr?=
 =?utf-8?B?cllTWHBBWS9wUGFhb1BxMTlVRnhhcjAwb2c0bVJrZGwwYzROakdOOWhEU1g2?=
 =?utf-8?B?cEM4eEJ6bjJHRDUybWUwYzljR0dseXJjL2JGejJOS3BnL2FuMlJuMk1sZzVG?=
 =?utf-8?B?allGOUZBSlRxVzBRRHJqd085OW9nQXV2Z3pJL0cvMVZVZzFWeDFCWCtvMkl0?=
 =?utf-8?B?eXJ5N0g4QVBkMmFaak5qY3dCbVZrOFQwdm53Ui9QekI4d3BJdEYwb1czcnha?=
 =?utf-8?B?MTJlSEFFQjZCOGcza3JuSTEvaEh3SDlNZ05lMnhyQzZFUk1GVXRrS0ZjdC8w?=
 =?utf-8?B?ZFhFbkxnTWtCd1k3QjFYYjJjSVZjRTJFY0VTTklJajNwVzl5RzJUcC9mbUNv?=
 =?utf-8?B?bDFiWnFpNms4Y1ExNGZZTHF3dlE1T2w0MlNubG9ldmgrUDBBV0EvQzJ3Ykc3?=
 =?utf-8?B?Y1duRkVPZzl2RDhPSmRDYURxaTdyWFhoYjk4alN1bFprKzNLM0o4K09IZzBB?=
 =?utf-8?B?MDZYT0wrSkwxU1lmUTBpNS91eGZIRGx0ZWNRU0NqNUFQMk1MbDQ1V0FWbWht?=
 =?utf-8?B?NC8wbFh4TllaUW5GVnFpZXpzQzNNQndDUURQbnZTMGE2SldaNk5IeDBETENW?=
 =?utf-8?B?NGtEVHZNTUZ6cGFTTEpSM2EzRVFrdndhTXcxcDRyZzIzRHVqd2FLTU1GVzFo?=
 =?utf-8?B?ZlRqVmZnbDRuZU5VRjlWS3dqNDg2KzVOVkF6K3ZrWWdxcUZJbXNlRWVPVnRo?=
 =?utf-8?B?Q3dzVVc5WVpsTEtKaDRRbVJ3WjhCSnJ2UHlQQkFBQmp0SWYxQ2ZleVhLTGNu?=
 =?utf-8?B?elVFSURRb2h3WmdBaDdSdlZDY0xXTFdOeFJIZ0twZDBVQmF0ZVJFWUE0NXRV?=
 =?utf-8?B?YnM3U0tGRmRVenVCMS96UHUyK0U2Vlh6SmVYRVpOOW1wemlicmdpZVBkQWFN?=
 =?utf-8?B?V1dUSnV1N2czSmhmTEE1akJMM2VDSWVrZSsvUWhFNXNqT1VxZnVEVmRXSDkw?=
 =?utf-8?B?aWRIZnBRWHhQNXh3blRibmhaTkdud3FtVWRWVmhCWkJha09HeEdUQ1VSdGJt?=
 =?utf-8?Q?8hNohqqQXZqDm2dk=3D?=
X-Exchange-RoutingPolicyChecked: QwAB9N4nM6o2u6AnzTwHv8UWK0ehd8/7ATJHtylwnBGUWKKMUVqchWM2Gxkng4AFR0AkzE58D6zDhZ7/MkHfxXlZp6PxHMGSoEDlkK8qzNq/7gMjLYtsCaKVvNAG4Oc9hs5wU53Vnvth1ij9fpI8tNpNiv+X6GRhsyFZjM9qxmsceJe3jTxqbwGDHx7j1HwWPM1rSCIBmteGHpGiCS8nOxHhS0uAItIzpqv0beCkKjhP276Ysbj1gTSYQqOx0A3Ai6EctHeie8xf5QbIm1zcmQunXSqFJBnGxxG151HkJxgJtmwP8yrxNiOb05E4i5gAdgQBgUf27NSyNEbkz5Imjg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 722c7731-4a65-41d7-aca3-08df55132d42
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:08:16.5841 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: fEzXeXuLssdxzwW0HphKqHaOVaJ2dUDnNIkRj7AadJyH+kM4lKJpa7JyIcytsa1r65FsFkFaZiCnscMVjLS22TVWu15XNxPIGJdAG/3Rcqc=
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

The VGPU profiles blob is an ABI between the driver and the tools
generating it. Add tests for its decoding and validation: the blob
format version, concatenated blobs, unknown, duplicated and missing
KLVs, zero values, filtering by the PCI device ID, the all or nothing
import, replacing and deleting profiles, and the limits of the blob
and profiles.

v2: - check that profiles over the max_vfs limit are still validated
    - check that too long description is rejected (Sashiko)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 .../drm/xe/tests/xe_sriov_pf_profiles_kunit.c | 968 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c     |   4 +
 2 files changed, 972 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c b/drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c
new file mode 100644
index 0000000000000..9ef017bde2a28
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_sriov_pf_profiles_kunit.c
@@ -0,0 +1,968 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include "xe_kunit_helpers.h"
+#include "xe_pci_test.h"
+
+#define TEST_DEVID		0xe211
+#define TEST_OTHER_DEVID	0xe212
+#define TEST_MAX_VFS		63
+#define TEST_UNKNOWN_KEY	0xf0ffu
+
+struct test_blob {
+	unsigned int n;
+	u32 dw[];
+};
+
+#define TEST_BLOB_MAX_DWORDS	(XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE / sizeof(u32) + 1)
+
+KUNIT_DEFINE_ACTION_WRAPPER(kvfree_wrapper, kvfree, const void *);
+
+static struct test_blob *new_blob(struct kunit *test)
+{
+	struct test_blob *b;
+
+	/* more than 64 KiB, don't require physically contiguous memory */
+	b = kvzalloc(struct_size(b, dw, TEST_BLOB_MAX_DWORDS), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, b);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, kvfree_wrapper, b), 0);
+	return b;
+}
+
+static void put_klv(struct test_blob *b, u16 key, u16 len, const u32 *value)
+{
+	if (WARN_ON(b->n + GUC_KLV_LEN_MIN + len > TEST_BLOB_MAX_DWORDS))
+		return;
+
+	b->dw[b->n++] = PREP_GUC_KLV(key, len);
+	memcpy(&b->dw[b->n], value, len * sizeof(u32));
+	b->n += len;
+}
+
+static void put_u32(struct test_blob *b, u16 key, u32 value)
+{
+	put_klv(b, key, 1, &value);
+}
+
+static void put_u64(struct test_blob *b, u16 key, u64 value)
+{
+	u32 dw[] = { lower_32_bits(value), upper_32_bits(value) };
+
+	put_klv(b, key, ARRAY_SIZE(dw), dw);
+}
+
+static void put_string(struct test_blob *b, u16 key, const char *str)
+{
+	u16 len = DIV_ROUND_UP(strlen(str) + 1, sizeof(u32));
+
+	if (WARN_ON(b->n + GUC_KLV_LEN_MIN + len > TEST_BLOB_MAX_DWORDS))
+		return;
+
+	/* the blob could be reused, so clear the NUL terminator and padding */
+	b->dw[b->n++] = PREP_GUC_KLV(key, len);
+	memset(&b->dw[b->n], 0, len * sizeof(u32));
+	memcpy(&b->dw[b->n], str, strlen(str));
+	b->n += len;
+}
+
+static unsigned int begin_group(struct test_blob *b)
+{
+	/* on overflow, return the index that end_group() will ignore */
+	if (WARN_ON(b->n + GUC_KLV_LEN_MIN > TEST_BLOB_MAX_DWORDS))
+		return TEST_BLOB_MAX_DWORDS;
+
+	return b->n++;
+}
+
+static void end_group(struct test_blob *b, unsigned int at, u16 key)
+{
+	if (at < TEST_BLOB_MAX_DWORDS)
+		b->dw[at] = PREP_GUC_KLV(key, b->n - at - 1);
+}
+
+static void put_version(struct test_blob *b, u16 major, u16 minor)
+{
+	put_u32(b, XE_KLV_VGPU_BLOB_VERSION_KEY,
+		FIELD_PREP(XE_KLV_VGPU_BLOB_VERSION_MAJOR, major) |
+		FIELD_PREP(XE_KLV_VGPU_BLOB_VERSION_MINOR, minor));
+}
+
+struct test_profile {
+	const char *name;
+	const char *desc;
+	const u32 *devids;
+	unsigned int num_devids;
+	u32 num_vfs;
+	u32 pf_priority;
+	u32 vf_priority;
+	bool unknown_key;
+	u16 dup_key;
+	u16 dup_pf_key;
+	u16 dup_vf_key;
+	u16 skip_key;
+	u16 skip_pf_key;
+	u16 skip_vf_key;
+	u16 zero_pf_key;
+	u16 zero_vf_key;
+};
+
+static const u32 test_devids[] = { TEST_OTHER_DEVID, TEST_DEVID };
+static const u32 test_other_devids[] = { TEST_OTHER_DEVID };
+
+#define TEST_PROFILE(_name) ((struct test_profile) {		\
+	.name = (_name),					\
+	.desc = "Test profile",					\
+	.devids = test_devids,					\
+	.num_devids = ARRAY_SIZE(test_devids),			\
+	.num_vfs = 4,						\
+	.pf_priority = GUC_SCHED_PRIORITY_NORMAL,		\
+	.vf_priority = GUC_SCHED_PRIORITY_LOW,			\
+})
+
+static void put_duplicate(struct test_blob *b, u16 key)
+{
+	unsigned int group;
+
+	switch (key) {
+	case XE_KLV_VGPU_NAME_ID_KEY:
+	case XE_KLV_VGPU_DESCRIPTION_KEY:
+		put_string(b, key, "VGPU_2");
+		break;
+	case XE_KLV_VGPU_DEVIDS_KEY:
+		put_klv(b, key, ARRAY_SIZE(test_devids), test_devids);
+		break;
+	case XE_KLV_VGPU_PF_CONFIG_KEY:
+	case XE_KLV_VGPU_VF_CONFIG_KEY:
+		group = begin_group(b);
+		end_group(b, group, key);
+		break;
+	case GUC_KLV_VF_CFG_GGTT_SIZE_KEY:
+	case GUC_KLV_VF_CFG_LMEM_SIZE_KEY:
+		put_u64(b, key, SZ_64M);
+		break;
+	default:
+		put_u32(b, key, 1);
+		break;
+	}
+}
+
+static void put_config(struct test_blob *b, u16 key, u64 value, u16 skip_key, u16 zero_key)
+{
+	if (key == skip_key)
+		return;
+	if (key == zero_key)
+		value = 0;
+
+	if (key == GUC_KLV_VF_CFG_GGTT_SIZE_KEY || key == GUC_KLV_VF_CFG_LMEM_SIZE_KEY)
+		put_u64(b, key, value);
+	else
+		put_u32(b, key, value);
+}
+
+static void put_pf_config(struct test_blob *b, const struct test_profile *tp, u16 key, u64 value)
+{
+	put_config(b, key, value, tp->skip_pf_key, tp->zero_pf_key);
+}
+
+static void put_vf_config(struct test_blob *b, const struct test_profile *tp, u16 key, u64 value)
+{
+	put_config(b, key, value, tp->skip_vf_key, tp->zero_vf_key);
+}
+
+static void put_profile(struct test_blob *b, const struct test_profile *tp)
+{
+	unsigned int profile, config;
+
+	profile = begin_group(b);
+
+	if (tp->name)
+		put_string(b, XE_KLV_VGPU_NAME_ID_KEY, tp->name);
+	if (tp->num_devids)
+		put_klv(b, XE_KLV_VGPU_DEVIDS_KEY, tp->num_devids, tp->devids);
+	if (tp->skip_key != XE_KLV_VGPU_NUM_VFS_KEY)
+		put_u32(b, XE_KLV_VGPU_NUM_VFS_KEY, tp->num_vfs);
+	if (tp->desc)
+		put_string(b, XE_KLV_VGPU_DESCRIPTION_KEY, tp->desc);
+
+	config = begin_group(b);
+	put_pf_config(b, tp, GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY, 10);
+	put_pf_config(b, tp, GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY, 20000);
+	put_pf_config(b, tp, GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY, tp->pf_priority);
+	if (tp->dup_pf_key)
+		put_duplicate(b, tp->dup_pf_key);
+	end_group(b, config, XE_KLV_VGPU_PF_CONFIG_KEY);
+
+	config = begin_group(b);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY, 5);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY, 10000);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY, tp->vf_priority);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_GGTT_SIZE_KEY, SZ_64M);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_LMEM_SIZE_KEY, SZ_1G);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY, 1024);
+	put_vf_config(b, tp, GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY, 16);
+	if (tp->dup_vf_key)
+		put_duplicate(b, tp->dup_vf_key);
+	end_group(b, config, XE_KLV_VGPU_VF_CONFIG_KEY);
+
+	if (tp->unknown_key)
+		put_u32(b, TEST_UNKNOWN_KEY, 0);
+	if (tp->dup_key)
+		put_duplicate(b, tp->dup_key);
+
+	end_group(b, profile, XE_KLV_VGPU_PROFILE_KEY);
+}
+
+static int import_blob(struct xe_device *xe, const struct test_blob *b)
+{
+	return xe_sriov_pf_profiles_import(xe, b->dw, b->n * sizeof(u32));
+}
+
+static int replace_blob(struct xe_device *xe, const struct test_blob *b)
+{
+	return xe_sriov_pf_profiles_replace(xe, b->dw, b->n * sizeof(u32));
+}
+
+static int import_one(struct kunit *test, const struct test_profile *tp)
+{
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, tp);
+	return import_blob(test->priv, b);
+}
+
+static int replace_one(struct kunit *test, const struct test_profile *tp)
+{
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, tp);
+	return replace_blob(test->priv, b);
+}
+
+static unsigned int num_profiles(struct xe_device *xe)
+{
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+	return pf_num_profiles(xe);
+}
+
+static const struct xe_vgpu_profile *test_find(struct xe_device *xe, const char *name)
+{
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+	return xe_sriov_pf_profiles_find_locked(xe, name);
+}
+
+static int pf_profiles_test_init(struct kunit *test)
+{
+	struct xe_pci_fake_data fake = {
+		.sriov_mode = XE_SRIOV_MODE_PF,
+		.platform = XE_BATTLEMAGE, /* any random DGFX platform with SR-IOV */
+		.subplatform = XE_SUBPLATFORM_NONE,
+		.graphics_verx100 = 2001,
+	};
+	struct xe_device *xe;
+
+	test->priv = &fake;
+	xe_kunit_helper_xe_device_test_init(test);
+
+	xe = test->priv;
+	KUNIT_ASSERT_TRUE(test, IS_SRIOV_PF(xe));
+	KUNIT_ASSERT_TRUE(test, IS_DGFX(xe));
+
+	xe->info.devid = TEST_DEVID;
+	xe->sriov.pf.device_total_vfs = TEST_MAX_VFS;
+	xe->sriov.pf.driver_max_vfs = TEST_MAX_VFS;
+	KUNIT_ASSERT_EQ(test, xe_sriov_init(xe), 0);
+	KUNIT_ASSERT_EQ(test, num_profiles(xe), 0);
+
+	return 0;
+}
+
+static void import_valid(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	const struct xe_vgpu_profile *profile;
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+
+	profile = test_find(xe, "VGPU_1");
+	KUNIT_ASSERT_NOT_NULL(test, profile);
+	KUNIT_EXPECT_STREQ(test, profile->desc, "Test profile");
+	KUNIT_EXPECT_EQ(test, profile->num_vfs, 4);
+	KUNIT_EXPECT_EQ(test, profile->num_devids, ARRAY_SIZE(test_devids));
+	KUNIT_EXPECT_EQ(test, profile->devids[1], TEST_DEVID);
+	KUNIT_EXPECT_EQ(test, profile->pf.eq, 10);
+	KUNIT_EXPECT_EQ(test, profile->pf.pt, 20000);
+	KUNIT_EXPECT_EQ(test, profile->pf.priority, GUC_SCHED_PRIORITY_NORMAL);
+	KUNIT_EXPECT_EQ(test, profile->vf.eq, 5);
+	KUNIT_EXPECT_EQ(test, profile->vf.pt, 10000);
+	KUNIT_EXPECT_EQ(test, profile->vf.priority, GUC_SCHED_PRIORITY_LOW);
+	KUNIT_EXPECT_EQ(test, profile->vf.ggtt_size, SZ_64M);
+	KUNIT_EXPECT_EQ(test, profile->vf.vram_size, SZ_1G);
+	KUNIT_EXPECT_EQ(test, profile->vf.num_ctxs, 1024);
+	KUNIT_EXPECT_EQ(test, profile->vf.num_dbs, 16);
+}
+
+static void import_without_version(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EPROTO);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_version_not_first(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EPROTO);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_concatenated(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_2");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	tp.unknown_key = true;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR + 1);
+	put_profile(b, &tp);
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 2);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 2);
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_1"));
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_2"));
+}
+
+static void import_concatenated_is_atomic(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_version(b, VGPU_BLOB_VERSION_MAJOR + 1, 0);
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EPROTONOSUPPORT);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+
+	b->n = 0;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EEXIST);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_unsupported_major(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR + 1, 0);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EPROTONOSUPPORT);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_newer_minor(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	tp.unknown_key = true;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR + 1);
+	put_u32(b, TEST_UNKNOWN_KEY, 0);
+	put_profile(b, &tp);
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 1);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void import_other_device(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+	struct xe_device *xe = test->priv;
+
+	tp.devids = test_other_devids;
+	tp.num_devids = ARRAY_SIZE(test_other_devids);
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 0);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_same_name_other_device(struct kunit *test)
+{
+	struct test_profile other = TEST_PROFILE("VGPU_1");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	other.devids = test_other_devids;
+	other.num_devids = ARRAY_SIZE(test_other_devids);
+	other.num_vfs = 2;
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &other);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 1);
+	KUNIT_ASSERT_NOT_NULL(test, test_find(xe, "VGPU_1"));
+	KUNIT_EXPECT_EQ(test, test_find(xe, "VGPU_1")->num_vfs, 4);
+}
+
+static void import_duplicate_is_atomic(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), -EEXIST);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void import_already_imported(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_EXPECT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), -EEXIST);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void import_duplicate_keys(struct kunit *test)
+{
+	static const u16 keys[] = {
+		XE_KLV_VGPU_NAME_ID_KEY,
+		XE_KLV_VGPU_DESCRIPTION_KEY,
+		XE_KLV_VGPU_DEVIDS_KEY,
+		XE_KLV_VGPU_NUM_VFS_KEY,
+		XE_KLV_VGPU_PF_CONFIG_KEY,
+		XE_KLV_VGPU_VF_CONFIG_KEY,
+	};
+	static const u16 pf_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+		GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY,
+	};
+	static const u16 vf_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+		GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY,
+		GUC_KLV_VF_CFG_GGTT_SIZE_KEY,
+		GUC_KLV_VF_CFG_LMEM_SIZE_KEY,
+		GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY,
+		GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY,
+	};
+	struct xe_device *xe = test->priv;
+	struct test_profile tp;
+	unsigned int n;
+
+	for (n = 0; n < ARRAY_SIZE(keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.dup_key = keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, import_one(test, &tp), -EUCLEAN, "key %#x", keys[n]);
+	}
+
+	for (n = 0; n < ARRAY_SIZE(pf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.dup_pf_key = pf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, import_one(test, &tp), -EUCLEAN,
+				    "PF key %#x", pf_keys[n]);
+	}
+
+	for (n = 0; n < ARRAY_SIZE(vf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.dup_vf_key = vf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, import_one(test, &tp), -EUCLEAN,
+				    "VF key %#x", vf_keys[n]);
+	}
+
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+
+	/* unknown KLVs are ignored, even if duplicated */
+	tp = TEST_PROFILE("VGPU_1");
+	tp.unknown_key = true;
+	tp.dup_key = TEST_UNKNOWN_KEY;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_missing_keys(struct kunit *test)
+{
+	static const u16 required_pf_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+	};
+	static const u16 required_vf_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+		GUC_KLV_VF_CFG_GGTT_SIZE_KEY,
+		GUC_KLV_VF_CFG_LMEM_SIZE_KEY, /* required on DGFX */
+		GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY,
+	};
+	static const u16 optional_vf_keys[] = {
+		GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY,
+		GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY,
+	};
+	struct xe_device *xe = test->priv;
+	struct test_profile tp;
+	unsigned int n;
+
+	tp = TEST_PROFILE("VGPU_1");
+	tp.skip_key = XE_KLV_VGPU_NUM_VFS_KEY;
+	KUNIT_EXPECT_EQ(test, replace_one(test, &tp), -ENOKEY);
+
+	for (n = 0; n < ARRAY_SIZE(required_pf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.skip_pf_key = required_pf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), -ENOKEY,
+				    "PF key %#x", required_pf_keys[n]);
+	}
+
+	for (n = 0; n < ARRAY_SIZE(required_vf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.skip_vf_key = required_vf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), -ENOKEY,
+				    "VF key %#x", required_vf_keys[n]);
+	}
+
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+
+	tp = TEST_PROFILE("VGPU_1");
+	tp.skip_pf_key = GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY;
+	KUNIT_EXPECT_EQ(test, replace_one(test, &tp), 1);
+
+	for (n = 0; n < ARRAY_SIZE(optional_vf_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.skip_vf_key = optional_vf_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), 1,
+				    "VF key %#x", optional_vf_keys[n]);
+	}
+
+	tp = TEST_PROFILE("VGPU_1");
+	tp.desc = NULL;
+	KUNIT_EXPECT_EQ(test, replace_one(test, &tp), 1);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void import_zero_values(struct kunit *test)
+{
+	static const u16 sched_keys[] = {
+		GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY,
+		GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY,
+	};
+	static const u16 size_keys[] = {
+		GUC_KLV_VF_CFG_GGTT_SIZE_KEY,
+		GUC_KLV_VF_CFG_LMEM_SIZE_KEY, /* required on DGFX */
+		GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY,
+	};
+	struct test_profile tp;
+	unsigned int n;
+
+	for (n = 0; n < ARRAY_SIZE(size_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.zero_vf_key = size_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), -ERANGE,
+				    "VF key %#x", size_keys[n]);
+	}
+
+	/* zero EQ and PT mean infinity */
+	for (n = 0; n < ARRAY_SIZE(sched_keys); n++) {
+		tp = TEST_PROFILE("VGPU_1");
+		tp.zero_pf_key = sched_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), 1,
+				    "PF key %#x", sched_keys[n]);
+
+		tp = TEST_PROFILE("VGPU_1");
+		tp.zero_vf_key = sched_keys[n];
+		KUNIT_EXPECT_EQ_MSG(test, replace_one(test, &tp), 1,
+				    "VF key %#x", sched_keys[n]);
+	}
+}
+
+static void import_invalid_num_vfs(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+
+	tp.num_vfs = 0;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ERANGE);
+
+	tp.num_vfs = TEST_MAX_VFS + 1;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ERANGE);
+
+	tp.num_vfs = TEST_MAX_VFS;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_over_max_vfs(struct kunit *test)
+{
+	struct test_profile over = TEST_PROFILE("VGPU_8");
+	struct test_profile invalid = TEST_PROFILE("VGPU_X");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	/* like limited using max_vfs */
+	xe->sriov.pf.driver_max_vfs = 4;
+	over.num_vfs = 8;
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_4"));
+	put_profile(b, &over);
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 1);
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_4"));
+	KUNIT_EXPECT_NULL(test, test_find(xe, "VGPU_8"));
+
+	/* still more than the device supports */
+	invalid.num_vfs = TEST_MAX_VFS + 1;
+	KUNIT_EXPECT_EQ(test, import_one(test, &invalid), -ERANGE);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+
+	/* still validated, even if over the limit */
+	over.name = "VGPU_4";
+	KUNIT_EXPECT_EQ(test, import_one(test, &over), -EEXIST);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void import_invalid_pf_priority(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+
+	tp.pf_priority = GUC_SCHED_PRIORITY_HIGH + 1;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ERANGE);
+
+	tp.pf_priority = GUC_SCHED_PRIORITY_HIGH;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_invalid_vf_priority(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+
+	tp.vf_priority = GUC_SCHED_PRIORITY_HIGH;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ERANGE);
+
+	tp.vf_priority = GUC_SCHED_PRIORITY_NORMAL;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_invalid_name(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE(NULL);
+
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENOKEY);
+
+	tp.name = "auto";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EROFS);
+
+	tp.name = "profile";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EROFS);
+
+	tp.name = "custom";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EROFS);
+
+	tp.name = "VGPU_\xc0";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENOTNAM);
+
+	tp.name = "VGPU-1";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENOTNAM);
+
+	tp.name = "VGPU_NAME_16CHAR";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENAMETOOLONG);
+
+	tp.name = "VGPU_NAME_15CHR";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_invalid_description(struct kunit *test)
+{
+	const size_t maxlen = sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_LEN;
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+	char *desc;
+
+	tp.desc = "tab\tseparated";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EILSEQ);
+
+	tp.desc = "non\xa0space";
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EILSEQ);
+
+	tp.desc = NULL;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+	tp.name = "VGPU_2";
+
+	desc = kunit_kzalloc(test, maxlen + 1, GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, desc);
+
+	memset(desc, 'x', maxlen);
+	tp.desc = desc;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -E2BIG);
+
+	desc[maxlen - 1] = '\0';
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_invalid_devids(struct kunit *test)
+{
+	static const u32 mbz_devids[] = { BIT(16) | TEST_DEVID };
+	struct test_profile tp = TEST_PROFILE("VGPU_1");
+	u32 *devids;
+	unsigned int n;
+
+	tp.num_devids = 0;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -ENOKEY);
+
+	tp.devids = mbz_devids;
+	tp.num_devids = ARRAY_SIZE(mbz_devids);
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -EPROTO);
+
+	devids = kunit_kcalloc(test, XE_KLV_VGPU_DEVIDS_MAX_LEN + 1, sizeof(u32), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, devids);
+	for (n = 0; n <= XE_KLV_VGPU_DEVIDS_MAX_LEN; n++)
+		devids[n] = TEST_DEVID;
+
+	tp.devids = devids;
+	tp.num_devids = XE_KLV_VGPU_DEVIDS_MAX_LEN + 1;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), -E2BIG);
+
+	tp.num_devids = XE_KLV_VGPU_DEVIDS_MAX_LEN;
+	KUNIT_EXPECT_EQ(test, import_one(test, &tp), 1);
+}
+
+static void import_too_many_profiles(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+	char name[XE_SRIOV_PF_PROFILE_NAME_SIZE];
+	unsigned int n;
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	for (n = 0; n < VGPU_PROFILES_MAX; n++) {
+		snprintf(name, sizeof(name), "VGPU_%u", n);
+		put_profile(b, &TEST_PROFILE(name));
+	}
+	KUNIT_ASSERT_EQ(test, import_blob(xe, b), VGPU_PROFILES_MAX);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), VGPU_PROFILES_MAX);
+
+	KUNIT_EXPECT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_MORE")), -ENOSPC);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), VGPU_PROFILES_MAX);
+}
+
+static void import_invalid_blob_size(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_1"));
+
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_import(xe, b->dw, b->n * sizeof(u32) - 1),
+			-EINVAL);
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_import(xe, b->dw,
+							  XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE +
+							  sizeof(u32)),
+			-EFBIG);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static void replace_profiles(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_2")), 1);
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	put_profile(b, &TEST_PROFILE("VGPU_3"));
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), 2);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 2);
+	KUNIT_EXPECT_NULL(test, test_find(xe, "VGPU_1"));
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_2"));
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_3"));
+}
+
+static void replace_invalid_keeps_profiles(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_2");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+
+	tp.num_vfs = 0;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &tp);
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -ERANGE);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_1"));
+
+	b->n = 0;
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -EPROTO);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void replace_other_device_keeps_profiles(struct kunit *test)
+{
+	struct test_profile tp = TEST_PROFILE("VGPU_2");
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+
+	tp.devids = test_other_devids;
+	tp.num_devids = ARRAY_SIZE(test_other_devids);
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &tp);
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -ENOENT);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+	KUNIT_EXPECT_NOT_NULL(test, test_find(xe, "VGPU_1"));
+
+	/* the blob with just a version is not empty either */
+	b->n = 0;
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -ENOENT);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+}
+
+static void replace_empty_deletes_all(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_2")), 1);
+
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), 0);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+
+	/* but empty blob can't be imported */
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_import(xe, NULL, 0), -EPROTO);
+}
+
+static void replace_frees_space(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+	char name[XE_SRIOV_PF_PROFILE_NAME_SIZE];
+	unsigned int n;
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	for (n = 0; n < VGPU_PROFILES_MAX; n++) {
+		snprintf(name, sizeof(name), "VGPU_%u", n);
+		put_profile(b, &TEST_PROFILE(name));
+	}
+	KUNIT_ASSERT_EQ(test, import_blob(xe, b), VGPU_PROFILES_MAX);
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), VGPU_PROFILES_MAX);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), VGPU_PROFILES_MAX);
+}
+
+static void reset_provision_profile(void *arg)
+{
+	struct xe_device *xe = arg;
+
+	xe->sriov.pf.provision.profile = NULL;
+}
+
+static void replace_busy(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+	struct test_blob *b = new_blob(test);
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_EXPECT_FALSE(test, xe_sriov_pf_profiles_in_use(xe));
+
+	/* pretend that VFs are provisioned using the profile */
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, reset_provision_profile, xe), 0);
+	xe->sriov.pf.provision.profile = test_find(xe, "VGPU_1");
+	KUNIT_ASSERT_NOT_NULL(test, xe->sriov.pf.provision.profile);
+	KUNIT_EXPECT_TRUE(test, xe_sriov_pf_profiles_in_use(xe));
+
+	put_version(b, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+	put_profile(b, &TEST_PROFILE("VGPU_2"));
+	KUNIT_EXPECT_EQ(test, replace_blob(xe, b), -EBUSY);
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), -EBUSY);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 1);
+
+	/* adding new profiles is still possible */
+	KUNIT_EXPECT_EQ(test, import_blob(xe, b), 1);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 2);
+}
+
+static void replace_held(struct kunit *test)
+{
+	struct xe_device *xe = test->priv;
+
+	KUNIT_ASSERT_EQ(test, import_one(test, &TEST_PROFILE("VGPU_1")), 1);
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_hold(xe, "VGPU_2"), -EINVAL);
+	KUNIT_EXPECT_FALSE(test, xe_sriov_pf_profiles_in_use(xe));
+
+	KUNIT_ASSERT_EQ(test, xe_sriov_pf_profiles_hold(xe, "VGPU_1"), 0);
+	KUNIT_ASSERT_EQ(test, xe_sriov_pf_profiles_hold(xe, "VGPU_1"), 0);
+	KUNIT_EXPECT_TRUE(test, xe_sriov_pf_profiles_in_use(xe));
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), -EBUSY);
+
+	xe_sriov_pf_profiles_release(xe);
+	KUNIT_EXPECT_TRUE(test, xe_sriov_pf_profiles_in_use(xe));
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), -EBUSY);
+
+	xe_sriov_pf_profiles_release(xe);
+	KUNIT_EXPECT_FALSE(test, xe_sriov_pf_profiles_in_use(xe));
+	KUNIT_EXPECT_EQ(test, xe_sriov_pf_profiles_replace(xe, NULL, 0), 0);
+	KUNIT_EXPECT_EQ(test, num_profiles(xe), 0);
+}
+
+static struct kunit_case pf_profiles_test_cases[] = {
+	KUNIT_CASE(import_valid),
+	KUNIT_CASE(import_without_version),
+	KUNIT_CASE(import_version_not_first),
+	KUNIT_CASE(import_concatenated),
+	KUNIT_CASE(import_concatenated_is_atomic),
+	KUNIT_CASE(import_unsupported_major),
+	KUNIT_CASE(import_newer_minor),
+	KUNIT_CASE(import_other_device),
+	KUNIT_CASE(import_same_name_other_device),
+	KUNIT_CASE(import_duplicate_is_atomic),
+	KUNIT_CASE(import_already_imported),
+	KUNIT_CASE(import_duplicate_keys),
+	KUNIT_CASE(import_missing_keys),
+	KUNIT_CASE(import_zero_values),
+	KUNIT_CASE(import_invalid_num_vfs),
+	KUNIT_CASE(import_over_max_vfs),
+	KUNIT_CASE(import_invalid_pf_priority),
+	KUNIT_CASE(import_invalid_vf_priority),
+	KUNIT_CASE(import_invalid_name),
+	KUNIT_CASE(import_invalid_description),
+	KUNIT_CASE(import_invalid_devids),
+	KUNIT_CASE(import_too_many_profiles),
+	KUNIT_CASE(import_invalid_blob_size),
+	KUNIT_CASE(replace_profiles),
+	KUNIT_CASE(replace_invalid_keeps_profiles),
+	KUNIT_CASE(replace_other_device_keeps_profiles),
+	KUNIT_CASE(replace_empty_deletes_all),
+	KUNIT_CASE(replace_frees_space),
+	KUNIT_CASE(replace_busy),
+	KUNIT_CASE(replace_held),
+	{}
+};
+
+static struct kunit_suite pf_profiles_suite = {
+	.name = "pf_profiles",
+	.test_cases = pf_profiles_test_cases,
+	.init = pf_profiles_test_init,
+};
+
+kunit_test_suite(pf_profiles_suite);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
index bc582f15ab885..ed47e5087c1b3 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
@@ -910,3 +910,7 @@ void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p)
 		vgpu_profile_print(profile, p);
 	}
 }
+
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_sriov_pf_profiles_kunit.c"
+#endif
-- 
2.34.1

