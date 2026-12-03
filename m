Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BBADF606A33C
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 17:15:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=d2VCvVqb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 87FB810E7B3;
	Thu,  3 Dec 2026 17:15:23 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6766110E7B3
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 17:15:16 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796318116; x=1827854116;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=2P4clupGaXBEiCkEb5EKKA2QawbG4BAcL2USnFADaQM=;
 b=d2VCvVqbKKkvMBv0BkOeAsNAhHO7nbJ5CDTSZZ0L0BAQl5iNoE0QJC5p
 TV/uDBFglj70TQjhxovZaOBmoHMpAYmNqoK6cYiXteEKjMmfpv0LswNk1
 YTifialoN7xlygjAwoib7kUKEuB2hQKf4mzMzlrXLREnXxx1OWIFbLg1r
 kNuIrBtHzO/1gsjqWxuImC0/G9EayaDiWwBkUQQYj/Ww9hpMnAjc0hcxa
 rxjoeGAB9fePkKbotkF7glaAQQZsh7PhooQ8ypYG9eY0zljJhk5Cizm0H
 +Iy7x/GkSJ5RXgE3evVpahEwHPp6Gc4BvnZZP97ruSrf9KtFTloclYDRz w==;
X-CSE-ConnectionGUID: 7DW80b4BRpCvWnEP4AiRZg==
X-CSE-MsgGUID: G+SyI7XFQAa+1besOsg2Ag==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5261197"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5261197"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:15:14 -0800
X-CSE-ConnectionGUID: 87GtI6WgTjS7f+CzJgWmKA==
X-CSE-MsgGUID: cF2J9b4DTOS8tE0zWO9p3A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13722238"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 09:15:14 -0800
Received: from FMSMSX903.amr.corp.intel.com (10.18.126.92) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:15:13 -0800
Received: from fmsedg902.ED.cps.intel.com (10.1.192.144) by
 FMSMSX903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 09:15:13 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.43) by
 edgegateway.intel.com (192.55.55.82) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 09:15:13 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rMig4wcIBn0E3NBaGUAIJ7dTrMLmdCTBmFBd6bv57HVWWcxXu5kQuK8/lsYFUSpXH9D2kn+cr894givmMEwHhWIDF+FwpaXyfwXZw4Mhk2qhQj9yF8LuznQO9D1iB3gm1JSl5MmoPEFtDLz19pfUhDzpbfysyPfXLuQYnEDlpdOO56Zcjl5JR5Sl084KuYy3S7rzcvBfIaTsHHM/Ef4znjB60hcdh8Wwy7AfrSCLdtUDN6qwAaGRVFj1PLgZ/davfICfOMFS4TsGId+ILBlaPUDRNMc1ErVkGkYxF4D1DMZ3mDfH7w6ruVX2BTYz/pPl2Yd/Qa6nbtOkidmesYPckg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=2P4clupGaXBEiCkEb5EKKA2QawbG4BAcL2USnFADaQM=;
 b=HwUY3b1Ecp0v+MC1HpilK0+gUKdQ6ZSvr4rd0Jo0t8gKwKyAnMJLNHHgWQ45JH6dYr7Fp6yP9qCgZxI4Sm9TFeE2zDSgjiCeZaiEzZXSE350B0psFJ1RS8FKgAvE5RWc3to3A0I710kQmP4iF9KBBaYUg1V2zDZSI5maMMe/qCrO85WnYxSd76m+BMSUVL0SDwkYrih4gzHOeehnj/mzxVXd1yKYJOF105xlGituunvECOba3NzSk7ig3gl2ksCqdHw805mIMuZAuQGTa4NWr3MtIGTbY21QS020DKcTN8fqvDyxJlFa+6zyGSsDpQZix/KQfmNDSoPYCYAykDArEQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB9276.namprd11.prod.outlook.com (2603:10b6:208:572::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 17:14:33 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 17:14:33 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matt
 Atwood" <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: [PATCH v1 2/5] drm/xe/ggtt: Align shareable GGTT nodes by GGTT address
Date: Thu,  3 Dec 2026 18:13:52 +0100
Message-Id: <20261203171355.335807-3-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203171355.335807-1-piotr.piorkowski@intel.com>
References: <20261203171355.335807-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0073.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:3c2::11) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB9276:EE_
X-MS-Office365-Filtering-Correlation-Id: a092a36c-ad83-4e26-8eb5-08df5160e639
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|376014|1800799024|23010399003|11063799006|261009223027099003|18002099003|22082099003|10067099003|56012099006|261102123227099003|261026140227099003|261028144727099003|261026121527099003|261022105027099003|261021121427099003|261021123027099003|261022075727099003;
X-Microsoft-Antispam-Message-Info: YHnUrihZWGyiLmeaEyIisg0BbpmyceE+RXkw2EKAzxdcnfso6MhwsFG1db4K4dQEW5CI8CcypZqICFudpryHd6nsZdYhmF+qR9ZzvuJM5WZiJOrKVIhD/OcVBYuyrsUW/bgcrUGCc0BS2tO2f3zZZMi/M7/Kl/SiVMybDRZ9KVEQpd6hz/DpHVpVLTNHMJmDgBOyomk8VTJYVk79EUbTDC1ThSCnpdGHfiDyKHFor6cJbgXfTgrEyEOep4IlW0SJRHv5AwbGsnSYIuCYG8C+/8HwPrNwx0ga0VkYMyPtonJFEtBvfpgQbYag/eX1l1yvvg1vUuxDYknKPi3D9eiuO+ydb6eQv8drpCXSMAXz87CAm4oaMc8d/Yzqem1s5UdMc214hnMtxzQCwpu2S14qgr3uQfwb1PtV6Uxem6K5zwWMWYOOahVHTwgAIsxx1ylHzNv/CWyPRnLykfOwR8fFOGdVF31CTBkhIKiB5MxOjN0FmY7+/r0tNJ/B6OMfffYEDGTaBCnfeQc2Rg8aTLkLltyCuvsJU4vo6/BWoBPssyAaXhdI1iHx1Yvywpj0r9yAQ2pvMSHBmH7HEvP8RafQex6/xXP1lEDo4nN7UnoI23N/KmyL1vVot8FTOSIovUKvWiADM/5codzruRFwxSAtKfDuOEkTJ+IBJLc7k3x5Yw4=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(376014)(1800799024)(23010399003)(11063799006)(261009223027099003)(18002099003)(22082099003)(10067099003)(56012099006)(261102123227099003)(261026140227099003)(261028144727099003)(261026121527099003)(261022105027099003)(261021121427099003)(261021123027099003)(261022075727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VENtSnBkR0M3Vlhpc2szd3hseWJEWDNCS0VCd01kRCtzeHhDMjU3WE54K3B0?=
 =?utf-8?B?aFRLOCtmbHFQZmNPTllZdnhaaWZKcEZUdk0ycHQzTVlORGNPbklOVi9GQ3Nu?=
 =?utf-8?B?QnpVOGRDWTkvWkpiRUdaWHJJN0dmak1nUmJkOHNTcTluQWFPNWhrMnFLWm5Q?=
 =?utf-8?B?VFhOTkYzclJSVisxREpZc25SY1NRdDBhOEFDSDYzZnFGQzhFZFdXc3lGeSta?=
 =?utf-8?B?dElJdEc5T09CR3F0ZUhybTJocnNlYlJWTllGYmFWL2lDelhFTGtCbGp4UEN5?=
 =?utf-8?B?blpDZkZPeDBXTmQ0RTB6YlF2cnhwWEI4WjNxRStnWnJFZlFaWWdrdmszVEEz?=
 =?utf-8?B?bkVtNjdDNGlzcjNRTkVVZExVMEh1cHZYTXFlRlEyY3FDU2pneHZ4THBqVDAy?=
 =?utf-8?B?MzFJd1lTRFBkVE1QMVUxVHJNMWZvVnVicnBWVEFpQURCYitCK1dNMWJyNXpG?=
 =?utf-8?B?U2daaVIxc0ZQUU5TbStxMWMrancxTHNoNEQ5Y09jSlJvV3VhWmtkQndxajQ4?=
 =?utf-8?B?aU1jWEFCSkJqWitkRXp0NzJ4VWh4YlVlZGZ4UVNwOERvN0NIajFFeVkzY1B3?=
 =?utf-8?B?ZUhrUE9ic241eVJJUnhVemNqQ1JNV2lLT0VNbldQeE9xdng0Y2lxeGJNTExo?=
 =?utf-8?B?ZlJUYlluMzdZa0dDakpTQk5TSkpqRWZLKzdwbFpFRlFSR2lDcEZCTHVjaWY1?=
 =?utf-8?B?dkIxZHNNNkJmWEhDUTZHT3RwOW5LaEdDZTNoRGdoQTlOeFk4eTZJNVU5eWR0?=
 =?utf-8?B?Z1J3Y3BIWEY3MDhoT1BUZEtzeWJvNkNsRUdXejRYOElHYnd1SW8xNnZZa2M1?=
 =?utf-8?B?NEs4bUlPZ2FzRUcxUlBjK3ZqUUNQNFFJaVJoZ2tsS3J2MXhYOGRIZFpGazVQ?=
 =?utf-8?B?SzdCTVIycmg2QUU0R0tTMHRWYTRSVFVEc05sWitXWm9lbk1QeWl0K3N4eFlw?=
 =?utf-8?B?YmZ5clRrS2E1cTRlZTJWSWhHVXArdG9BR1JMamVMM1hnaG5BZ0kzaWx2Tmhi?=
 =?utf-8?B?MGpQNGRFU09zd1pzb3BEVEVMVmI3dnY5VEdkNGErTGdWOVc4VnpYQTVLbjlO?=
 =?utf-8?B?eEtjM0xqWkVTUmI1N0hwNFh2MVd0dU9lWHpYWG80S2N3NjZtRG82Q0xTUllv?=
 =?utf-8?B?UnZ4S3hZWVhRbjBabjZuV3drY3hRSDJsTVlQalZwdHhydm5TbGNmVDNpUnpK?=
 =?utf-8?B?aDlJZ0EweFQ3bEVROSthSXVNcUlCUU5IL2N2SEhzMG15b080bkhUcjh1VjYz?=
 =?utf-8?B?RWxpcnArZ2pIeXpGLzNUSW9FRFgxVWlKa1dIbDNBSzNDVG40NEJ3YXRpYXFx?=
 =?utf-8?B?cWRuZ2p6YkFQcDVCNGJVQTBITUZVQktTdXFWRVJjaDhUVmJvTEI1MDVMdDF4?=
 =?utf-8?B?UVB6VEZ5aDRBZUtiaEx0YjN4SnU2ZEpJRXBwelZpZ0FNalVaUXcwQ2JWZkJ6?=
 =?utf-8?B?ZzlTZDhxblRKTDV1cjRETjRiMGQyZXpWbnYwSUl4bDI3cnVyN0IvdnJodFFE?=
 =?utf-8?B?RC9BWU4yd24xVlBPWjcvOHF6OGhjbm1MRFFURGV4cnB1VVJGb3ZhZm1ab2ZQ?=
 =?utf-8?B?YXZSbDZ4aGRrZTFPV1J4dDYwelU2QjlrM2g0cjltaURyWHdTVll2QzFQMlZa?=
 =?utf-8?B?VlpibUx2YS92QUYrYmJNd1hjMTkwcXFycWd2ZFpKL2RpT1V6S3NCb2NuaXhB?=
 =?utf-8?B?MjRML08rMGk4dG1yRzFKN29TQ2VJSzhiTWJJeUZweDdlZGxtVkozTzVQZGZo?=
 =?utf-8?B?d1dTVStxaUZoOGxCVndkYXoyWFY4dlRpdm9IbEFrTi9XN0lCdFh3MTY0MmEw?=
 =?utf-8?B?L0lpVk1vclozMGt5WSt5eDRsSHlLVXhNelZkalJyRkhGdjZESnRKYm8zRXUr?=
 =?utf-8?B?MFN5SVlRd0k1QlpWWU1IdndYbm1nR0Y3ajBvakJwNVhWeUQrVjFJZ1dRb1kz?=
 =?utf-8?B?aWtwL0RLU1BEajY3ZDlSSXZxcmZidEFSeGtueW9CaVNhVmg0Q1pURVNrenpi?=
 =?utf-8?B?dHZsNXJIempmU3lkdW9Dc0w3aUNwUWV3eWdVckJacGRkK2ZaOWxOTERta2cw?=
 =?utf-8?B?clk2ZU1vVGlUSW1FdytWM1NQL2dweXQ1ZWpTZzl6d1BJalMxejI3Z1FGbzJ6?=
 =?utf-8?B?aEhxeDlvT0RmcGZTcUNFUWtvU2JCRVUwOW1LT3Z0RVFOWjFMbVZaSVJ6Y2l6?=
 =?utf-8?B?bCtXY1VVU21sR253eXgreElTSy9UT3NVNkQ0MEpsN2E4NkhKM3NrOER2SURF?=
 =?utf-8?B?QUZWYUJhRkFKQjEvMFhzbXlyVkVhY2xUd1o5OFJJaWk5VzNSVkpUU0pyOVlC?=
 =?utf-8?B?ODUyZS9Ra2dVWFYxckJQbjF5Qlhzak1IWWhVOFgwSWdlQkJXQTBLNW1YYzJM?=
 =?utf-8?Q?p7aVPlViOT82GZGo=3D?=
X-Exchange-RoutingPolicyChecked: pCrLJKFCEU2W3cPoju6UASfZNQcIRGaQyMTmacmn2xzv13QxRR/5ncpRfB+uD9MxxVNQvh739a+bmxjAbBRR0RrhcrLZmbYx6mCiXsckw0/htYtG73t3WRx6Rmn0uMV4hvTg1wCvvjJMO3eZuER1XCkAbvoUj1jhZvZKo39VQO1RwfbKt2rHLLFgjh63PmNt/8vk6x/pd6nk9ey/YXG1B7X6mxhF+i17+oUC3xMG9CjBTfSmtvHBLqxLH58feNE7qAifLSCGZITbFihofWH5m+x3NwCN8Eu99YYciXKkCZ2Yi0uV7swncVCQwgoVY/vx7mYiQU6VFt32nvLXivv5JQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: a092a36c-ad83-4e26-8eb5-08df5160e639
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 17:14:33.2398 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: U8QeM2GHhdvmx0uU/0d6mXeOeRRRIstQUMgEZWB91J/dRTJBh7QAJAHu+3fdn1rg/A91a3xgQ6ChfzxNL2Ljx8Vi6VtcU0Ar/uXGu0kOAYo=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB9276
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
X-Spam-Status: No, score=-18.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

drm_mm offsets of the GGTT start at ggtt->start (the WOPCM size), so the
alignment passed to drm_mm is applied to the offset from ggtt->start, not
to the GGTT address. The GGTT address is only aligned when ggtt->start
is, which is not guaranteed as the WOPCM size differs between platforms.

The GGTT range provisioned to a VF is programmed in the hardware by its
GGTT address, so any alignment requirement for it applies to the GGTT
address and not to the drm_mm offset.

Make xe_ggtt_insert_node_shareable() align the GGTT address of the node.
If ggtt->start is not aligned to the requested alignment, look for the
highest suitable address in the holes of the shareable range and reserve
the node there.

Also align by GGTT address in xe_ggtt_largest_hole() and
xe_ggtt_print_holes(), so the VF provisioning estimates match what can
actually be allocated. While at it, drop the max() with ggtt->start
there, a leftover from when drm_mm used GGTT addresses, which made both
skip the first ggtt->start bytes of the lowest hole.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ggtt.c | 96 ++++++++++++++++++++++++++++++------
 1 file changed, 82 insertions(+), 14 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index c24b7814c3ab..f3836a04eefd 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -939,13 +939,66 @@ struct xe_ggtt_node *xe_ggtt_insert_node(struct xe_ggtt *ggtt, u32 size, u32 ali
 }
 
 #ifdef CONFIG_PCI_IOV
+/*
+ * drm_mm aligns offsets from ggtt->start, but the GGTT address of a VF range
+ * is what has to be aligned. If ggtt->start is not aligned to @align, look for
+ * the highest offset with an aligned GGTT address in the holes of the
+ * shareable range directly.
+ */
+static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size,
+					     u64 align)
+{
+	struct xe_ggtt *ggtt = node->ggtt;
+	u64 range_start = ggtt_shareable_offset(ggtt);
+	u64 range_end = ggtt->full_size;
+	u64 hole_start, hole_end, best = U64_MAX;
+	struct drm_mm_node *entry;
+
+	lockdep_assert_held(&ggtt->lock);
+
+	if (align <= 1 || IS_ALIGNED(ggtt->start, align))
+		return ggtt_insert_node_in_range_locked(node, size, align, range_start,
+							ggtt->shareable_size,
+							DRM_MM_INSERT_HIGH);
+
+	xe_tile_assert(ggtt->tile, is_power_of_2(align));
+
+	if (!size)
+		return -EINVAL;
+
+	drm_mm_for_each_hole(entry, &ggtt->mm, hole_start, hole_end) {
+		u64 lo = max(hole_start, range_start);
+		u64 hi = min(hole_end, range_end);
+		u64 addr;
+
+		if (hi <= lo || hi - lo < size)
+			continue;
+
+		addr = ALIGN_DOWN(ggtt->start + hi - size, align);
+		if (addr < ggtt->start + lo)
+			continue;
+
+		if (best == U64_MAX || addr - ggtt->start > best)
+			best = addr - ggtt->start;
+	}
+
+	if (best == U64_MAX)
+		return -ENOSPC;
+
+	node->base.start = best;
+	node->base.size = size;
+
+	return drm_mm_reserve_node(&ggtt->mm, &node->base);
+}
+
 /**
  * xe_ggtt_insert_node_shareable() - Insert a new node in the shareable GGTT range
  * @ggtt: the &xe_ggtt into which the node should be inserted.
  * @size: size of the node
- * @align: alignment constrain of the node
+ * @align: alignment constraint of the node
  *
- * Allocations always start from the top (DRM_MM_INSERT_HIGH).
+ * Allocations always start from the top (DRM_MM_INSERT_HIGH). @align applies
+ * to the GGTT address of the node, not to its offset from the GGTT start.
  *
  * Return: &xe_ggtt_node on success or an ERR_PTR on failure.
  */
@@ -963,10 +1016,7 @@ struct xe_ggtt_node *xe_ggtt_insert_node_shareable(struct xe_ggtt *ggtt, u32 siz
 
 	guard(mutex)(&ggtt->lock);
 
-	ret = ggtt_insert_node_in_range_locked(node, size, align,
-					       ggtt_shareable_offset(ggtt),
-					       ggtt->shareable_size,
-					       DRM_MM_INSERT_HIGH);
+	ret = ggtt_insert_node_shareable_locked(node, size, align);
 	if (ret) {
 		ggtt_node_fini(node);
 		return ERR_PTR(ret);
@@ -1224,6 +1274,30 @@ void xe_ggtt_remove_bo(struct xe_ggtt *ggtt, struct xe_bo *bo)
 			    bo->flags & XE_BO_FLAG_GGTT_INVALIDATE);
 }
 
+/*
+ * Shrink a hole, given as drm_mm offsets, to aligned boundaries. Align the
+ * GGTT addresses rather than the drm_mm offsets.
+ */
+static bool ggtt_align_hole(struct xe_ggtt *ggtt, u64 alignment,
+			    u64 *hole_start, u64 *hole_end)
+{
+	u64 start = ggtt->start + *hole_start;
+	u64 end = ggtt->start + *hole_end;
+
+	if (alignment > 1) {
+		xe_tile_assert(ggtt->tile, is_power_of_2(alignment));
+		start = ALIGN(start, alignment);
+		end = ALIGN_DOWN(end, alignment);
+	}
+
+	if (start >= end)
+		return false;
+
+	*hole_start = start - ggtt->start;
+	*hole_end = end - ggtt->start;
+	return true;
+}
+
 /**
  * xe_ggtt_largest_hole - Largest GGTT hole
  * @ggtt: the &xe_ggtt that will be inspected
@@ -1241,10 +1315,7 @@ u64 xe_ggtt_largest_hole(struct xe_ggtt *ggtt, u64 alignment, u64 *spare)
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
-		hole_start = max(hole_start, ggtt->start);
-		hole_start = ALIGN(hole_start, alignment);
-		hole_end = ALIGN_DOWN(hole_end, alignment);
-		if (hole_start >= hole_end)
+		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
 		if (spare)
@@ -1416,10 +1487,7 @@ u64 xe_ggtt_print_holes(struct xe_ggtt *ggtt, u64 alignment, struct drm_printer
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
-		hole_start = max(hole_start, ggtt->start);
-		hole_start = ALIGN(hole_start, alignment);
-		hole_end = ALIGN_DOWN(hole_end, alignment);
-		if (hole_start >= hole_end)
+		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
 		total += hole_size;
-- 
2.34.1

