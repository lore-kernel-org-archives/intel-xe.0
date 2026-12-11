Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8498B606A327
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 12:58:24 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iJgjv+YS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4DA9510E3E6;
	Fri, 11 Dec 2026 12:58:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5FBF810E3E6
 for <intel-xe@lists.freedesktop.org>; Fri, 11 Dec 2026 12:58:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796993894; x=1828529894;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=r3RPlv0UVPz7+6dhjfje8jrjiVgD1eSIolMlVbjFB0M=;
 b=iJgjv+YSTQ9FnJOpieKusU9vxPF88zCW7ma6EXX0UF6GJ/Zsh7yqfpd4
 EJEUEpynpQWXwQJ6rdOF1ees/oeEtmt4ir7fT69cRYVVuCc99DrKHk869
 kGoBjuKIt1Tf9m4M5Ip03WflWWZHU1+7NndA+n8wFHk4kbcAPZ5+FEFc4
 BWraq4nmLUKaU3+b3QHzhNhKeET6dsTUO8VzzlD847kjXWHi6EnT/KbeQ
 8VmK5R5gy7J6D7EwhWD9/WH5r0ULGL1+X4SB0EPkYEHGHHkrGdfUOKKb8
 8fYx+b5K3tx2WYuvQFngDDgzFSm6ER0iEoX7/kWPK1YTxR+q//xz6KFNT Q==;
X-CSE-ConnectionGUID: 9gYy9/rqQwybxY2+zcu9jg==
X-CSE-MsgGUID: s+F9qufpThWZGnIfo22vjQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6018516"
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="6018516"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:13 -0800
X-CSE-ConnectionGUID: UUW4nNbKRQuHKJjkU/4Www==
X-CSE-MsgGUID: b5Xx4q5lSZyBvHcirLqKUg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,93,1794902400"; 
   d="scan'208";a="15824667"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa006.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 04:58:13 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:12 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Fri, 11 Dec 2026 04:58:12 -0800
Received: from CH5PR02CU005.outbound.protection.outlook.com (40.107.200.23) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Fri, 11 Dec 2026 04:58:12 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=IytTsZhaA6YIt/uw+uRvF5gobbx6LFEO4QQAW59j8+N0s6uRcF5KDrLozy8SPJcdb4EPfpkW0YEfXWJgvkhx3HYi0usgukrylLB7vnwWAWbSE6f2VKA400Upgqv+CW/XpF20SY+QO+3QEtPDhwxwSZKJaGwpvjPCOcGKD1nw84MWb4r50WO1ywFTiwqJ5h0VqZNZGhleEE148xAuC8QQzmCC4f2ZGvfE8vBjckC1PP9T9gvaJsmhjVZEplM/1ZL/wVKL9MvEl1V4tZiEeOD1ineIGWFP+9ONIivILb3bLKg9Bk1oE2jwcKgfrFW8YrzHNWKrn9NTut8HXh7FMsuCcA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=r3RPlv0UVPz7+6dhjfje8jrjiVgD1eSIolMlVbjFB0M=;
 b=r//ZgfaTsk4knqKY/Xtvd/TPQQ8oG4Ohaq2sii5YgCTPmMdjBpIA8y6BCSIUobFrABqwDeFcIlD92LVwOzeUv18LyEuiTlttJJpa+0yh4DgKv979NPygzPlFSkmur6gk2uDd6qAmeEpQwr+RWl13eZOtWH7vSVJiy6C5XwylYr9ClJN+A6p1N/VGcEK2LXR5VqqvaYHbx0JzwpqXA/pg3HY/k+06Pa4DnZaH4925RLfBnyw3wtpu8JQ5ZuhaxfFJzrqRsJOCc5SbbG/dXPgtY0PNvK7qN+9ehAgb/VEzfL+hIPUpInL0oEGaIKhGvI5oHxQWbSo80QBhj0u0np/Rug==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH7PR11MB6953.namprd11.prod.outlook.com (2603:10b6:510:204::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Fri, 11 Dec
 2026 12:58:08 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Fri, 11 Dec 2026
 12:58:07 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v2 0/4] Split GuC doorbells manager into usable and shareable
 pools
Date: Fri, 11 Dec 2026 13:57:44 +0100
Message-Id: <20261211125748.1342035-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZP250CA0024.EURP250.PROD.OUTLOOK.COM
 (2603:10a6:10:5ba::26) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH7PR11MB6953:EE_
X-MS-Office365-Filtering-Correlation-Id: 6c72405f-cd78-4543-30d3-08df57866680
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|23010399003|376014|366016|18002099003|10067099003|261021123027099003|56012099006|261026121527099003|261026140227099003|261102123227099003|261021121427099003|261028144727099003|261022105027099003|261022075727099003|261009223027099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: vdGd/KgTiwT6ylC6om00xd7Lrtmvkq6DLXHzDaM7oVHi2nnmY2E/7PycO71QJwDYEMLosk6b0obld7svY4tF0xYk2Ex8nUNJT8S+sLrZHqpBsZoSfLqUbRFNdpB7DZr8vMFhLgRqgLQVSFCFmfM1O7LNeUzHyV48Odr5G27skgR78MWKIO4ELolayHyoiYbeCKY2pc+id46tAY8b3bUskjjXEK+9bUuQFi3YmIDiIIl1qFJDHu80RooGtIXuHA88i/Yl5woPeWfuNh6p8UQgsctE9gSdu8OMuWv1+7ef7hO63tzBFfGnkXp1LccV8SpTtw7nu3IfxHqdfYobowvlaCq3jhE45O9oC72GwIwEOiQLiQs3jQT7XUovrVl0HDENmE+Afp5B+lkMJBxb979Oo138K7OPIsnuRZJBp3sQvJDuYQh6whWWoMqKppWBuW6eDwS4tYL1Yt3TLN0jLzc2lmhEwRGMkhjCq/z2dZBPGDILw/QBm7QdCjvHSxyYwcDsHyCyGo8dlncVVxXW3EJYC9M9qDfO7OzDGGBZhYn7Ok20pKgRA2IczHAOpqWtRyybDPh9AK7rtNwhM61+4uCcu/g/vtk+gGTDOoyen1KmrgzeczXkcAx+mt1uuDowg8zmuIFmtD/CiSwmYd4lpjfk9mvXdsXvyIlE6u/6ju2ME8E=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(23010399003)(376014)(366016)(18002099003)(10067099003)(261021123027099003)(56012099006)(261026121527099003)(261026140227099003)(261102123227099003)(261021121427099003)(261028144727099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?QllORTBnVDZ3ZDhLZjd1cTRXYjZXMDRLMU9Cd0U3cEdVc2pYZGFZMjBVVDJT?=
 =?utf-8?B?U2tDSjdFUU5lQkRubGliUUdKaDBuRmw2dkVKTzlpSWdiQjN0ZnpnR0NGOUYr?=
 =?utf-8?B?M0x2Y1RQYk0vSGwwbzhERTEvdmozUkdTbkhoQmVpdHg0UmlaVUt5dTF5MDl2?=
 =?utf-8?B?UnVpRFJsUWpaZWJWanpyZ0VaTlp6NHQwcitGZHVQMFFzYVhhWHh6ajdEd0Uz?=
 =?utf-8?B?bFphdGFYRVNzOHNTWFhsenZDZHNyRVZzc0NaQUhtRDI0Ry95RS9aRmZpZWla?=
 =?utf-8?B?c3I0dXMwWng3a2ppN1l3Z0RSTjJkdWRlczNEV3BPU3dCaHFNUmt5dk9QTHN6?=
 =?utf-8?B?M3R4OEdsaVVCdWttY25UbXF3L280dFpvZ1lJc04wSFhhK0FlMlZZTTRWZW15?=
 =?utf-8?B?ZHRPMWxCNkp6M3Z1TUNoUU9qeUtDcjdMNVIvNEdNM0laSVY0bzBHQVJ4T1VT?=
 =?utf-8?B?bDlLYVRCNVpaaldZeldaQldDcGhiWlBFRXhxekRjVjZncFNVam02eHRjMDhT?=
 =?utf-8?B?eVdDeVdHVXlRQmdNL2dwT29kVEVoRmMxbDN0V0pMblFGWDNxcys1M21Gczgv?=
 =?utf-8?B?d3NoMnhnSlNoMkV4T1E1dDdmTXNhSVRoWWRmWTI3c1FvaXlaUFVJdzdOY2Zt?=
 =?utf-8?B?eWFBTUdidzJVZm83b1hyNmw1WVVGSUltNC9UNTRsbE5wOTRtY3B3bmdWeWhx?=
 =?utf-8?B?TFJYTDUydGFSbWNLVStrOGkvd2dnd1Brc3hIMVorN2ZCVGM4RlQ4aGhBV0F6?=
 =?utf-8?B?dnFSYUFieXByRGo5cUFUU2dLT1ljaUQzM0wvQ3BTT3hEblBNeVJxT1pRZG9a?=
 =?utf-8?B?UHo2QTBJTU1UWkZRVFUwWk1XbmdTL1JlVlFXQkhPNG9FN2ZIaTdha2JjZDZ2?=
 =?utf-8?B?TVBqNVhFM1hqVWJOblFCd2RlV3pFaDVUUHRwZUVVZTA3VDFSbFVGMEp5bVhU?=
 =?utf-8?B?d1AzcmFidW83d3F1ZC9SNDVXVitTaHRKM2E3QUJhVDVqcXF3engzZXhaSys0?=
 =?utf-8?B?dnNWdUNuTXNJeEJWVFdZeWRDV0JhZXhzcW5iTHpibWhUSlZHcGFGQjdrUGJQ?=
 =?utf-8?B?aG00NXJtYkhGY3Q1bXRGRlNReXp5c3A0T2w0Tk1VaEdhMWFxM3NmOHhkWTBh?=
 =?utf-8?B?MGY3bUVPaVNIYTh4Y2plSjJhWlI1N1VvVkZYQmttMHU4cHRaY09KY3J2TjF4?=
 =?utf-8?B?ZmJHaVEwUWZZSFptRUlPMWMvbnJJMmhKa21pWm5GaGgzaEpNMHViTE1mL1cr?=
 =?utf-8?B?WjltaHJ4emROUy9mank1RjRXU1lxT2RKR0V4UFN3UzFzOW4vWEVzM3ZHWVJP?=
 =?utf-8?B?Rzg1MktyNXRhTWpNT3kwZzg5OXhPQnFwdXc5VndlUnp5NEgvNXF3RVhicWhE?=
 =?utf-8?B?Ny92QnB6OXdWaFoxaGFmV054Q1AxOEM3c0lTYjQvQnZpaWdOMUoyNG9iM21S?=
 =?utf-8?B?MjdhK3BHVjArZGtMSEN4aEpLWUQ0V3BLUU82YU5VZ2RGeEFKQU5XeWVhMFpV?=
 =?utf-8?B?b3d3Vm1EWGhOMFoyeEV4Qkc5eXVWTEwrSlFIU085UEJGbzNUZ0F4cmpwQ09x?=
 =?utf-8?B?aFV6MlNGMTFibzQ0TjVvTm1VY2ErNE4wSGw4eTkwOTBYWFE4ZjByV0RlOFVX?=
 =?utf-8?B?aFNJNXljM21yZGhBMEdjWUh6Rm1aVkVIbE0wVE9PbTB2SWZOWG1BY3NqTlNh?=
 =?utf-8?B?OEZzNktMd0pPRGRVaDEveTYzSVZ3K0VWSytkN0RCR041NVdrUVpuSHlMS1Za?=
 =?utf-8?B?WGxFc3dkeHk1MllqSjRaVnUxT1M4SEQrclp2ODJiVFNob0pxSUJLNDMyOVBD?=
 =?utf-8?B?bVl6bk5FWHg2NklDS2VUSXBZNFpONUgvUlJ3b2pqNGg5Nms5NU5QWGNQNnVn?=
 =?utf-8?B?RGNUNDB2azFnMjBjeXNvcjBsbS92RHgxRVJzSHVPWDdEUUV4YWVhcVhaYmpv?=
 =?utf-8?B?RUlNaC9VcXFEMmxaRk5lclYydEJqb2dCQ0JqbWRmMVpNSk9tUEREazJYK085?=
 =?utf-8?B?ODVWejd3VVpwWXhYRTdlRlUrMjh5NDFIWVB3LzRNazNCTHFMN2lydGcydFUz?=
 =?utf-8?B?NDR3TnYzQS9rVFFkbW4yTTl6c29XRHdqZC9hczBnd0lGUkFrU09xcDNrdjF5?=
 =?utf-8?B?eGp6STlQbkNlLzVaV2h1Ky9BbWdEUjlvWlBTQnZ1ZFNCUFQvRzB4akQ4ZnlL?=
 =?utf-8?B?Q29FTXRwaE1wdVZIQm0vRlFsRTVZMXB1NUVqNWVudjFsbkdnRGJNRmh4NmZx?=
 =?utf-8?B?NEFqQ2xDNmJqUzJ5Q25BMTBPcEU1VThwUlZpNnZCSjBvRHhBOXMyK21VYVZM?=
 =?utf-8?B?QmZVZVRyRXBFbHRic1pEeWNyUTB1M1UrOGJXNnJMOXFjKzVBUXdtNGR3Vkw4?=
 =?utf-8?Q?sjiL/Bu1NwB6wO9c=3D?=
X-Exchange-RoutingPolicyChecked: UyWdi9ClpB0CyKsuHm4DuFQ4p7yC+pRv2w99RozyicM/EJ85hYwZDHcSw/Vcnk+bMkL85PNe0EHHlKRGGD0IjyInVXakcvebT9v5QY9pnPhLoxzKuXRQ/4Ry2wdwT6s//bos6s/lLiI87vQy5idPJs+w+x6uTD96mNe21364SazkpZtJAaVsk3pvUJEJW6emac2TrdLMAlhpsAFuzcCGtA04Oq01P3gZtG0NB9SzDarzN9y2AO9U8Fvj5U4iiQ2vVO6EzilaQIbbDScwrEfnzsucj7e9kmy9cnjdVbFRhY2+IeNmN38G1tRZNR2wmTXhml1RD7CWGiROWjudM9zYUA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 6c72405f-cd78-4543-30d3-08df57866680
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 11 Dec 2026 12:58:07.5040 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: se6CRpHFSmdcH1IVruJvJxtNBFTd/dsJrGwr2tRyfx32JWng5H/0MlAhcD+EpX7/bnuA+nVjDd7q2trtf6+YwA1+qEU+I1NxqyV6KXRfFLY=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH7PR11MB6953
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

The GuC doorbells manager currently treats all GuC doorbells as a single
pool, from which the PF reserves doorbells for VFs provisioning.

This series introduces explicit separation between doorbells available
for the native or PF driver and doorbells that can be shared with VFs,
in the same way as it was done for the GuC ID manager. The doorbells
manager gains support for independent usable and shareable pools,
dedicated allocation interfaces, pool-specific accounting and
validation, and extended test coverage.

To preserve existing behaviour, both pools continue to map onto the same
GuC doorbells space. PF VFs provisioning is updated to explicitly reserve
and release doorbells from the shareable pool, while doorbells manager
initialization is adapted to expose the correct ranges for native and PF
operating modes.

v1 -> v2:
 - Rename DBM KUnit pool size macros to describe disjoint and
   overlapping pools (Satya).
 - Rename test_bad_init() to test_init_out_of_range() (Satya).
 - Split DBM KUnit tests into a native suite and a PF suite, and check
   CONFIG_PCI_IOV only in the PF suite init (Satya).
 - Move test_init_shared() to the PF KUnit suite.

Piotr Piórkowski (4):
  drm/xe/guc: Split GuC doorbells manager into usable and shareable
    pools
  drm/xe/kunit: Extend GuC doorbells manager split-pool coverage
  drm/xe/guc: Initialize GuC doorbells manager according to device mode
  drm/xe/pf: Explicitly use shareable GuC doorbells for VFs provisioning

 .../xe/tests/xe_gt_sriov_pf_config_kunit.c    |   4 +
 drivers/gpu/drm/xe/tests/xe_guc_db_mgr_test.c | 802 ++++++++++++++++--
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c    |  25 +-
 drivers/gpu/drm/xe/xe_guc.c                   |  10 +-
 drivers/gpu/drm/xe/xe_guc_db_mgr.c            | 338 +++++---
 drivers/gpu/drm/xe/xe_guc_db_mgr.h            |  21 +-
 drivers/gpu/drm/xe/xe_guc_types.h             |   6 +-
 7 files changed, 1016 insertions(+), 190 deletions(-)

-- 
2.34.1

