Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4203606A332
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 18:15:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ls0h4B3C
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6481110E4BE;
	Thu,  3 Dec 2026 18:15:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 6D2DE10E809
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 18:14:58 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796321699; x=1827857699;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=R0/qqeCO7bFLLCrWrWQsOLvVvUaKncpw8Y95VFQJ5hA=;
 b=ls0h4B3CfaS6FvFaKLcKN3k7+Ed8SR1xR2T1b0WuH2LogY4XSTyVwkxS
 MGrgE+bxGd8vWSCONYwi1zdFqK+YA6yd2Sjj2SckR5o6MEFvCZmiXLSBT
 cS+buAm/I6sVgMMnJ0yWCTzDpebsK89JYdWj4/sF1nrj7DAtzns2fspgs
 FSvJg0cxuG1XtQGBezsT+TPz/bvarTDtvGbNltfDzgGCMXXaekzVKf8R8
 rOVxEWtQHItf4J1igraQI+0eyRGP29tKnptlTFkGvahV8dXJN78k8qCc3
 1e1mqbz+6IJ2eIapO0PaLqr/N+nh/PNmlhODT/uJVkE86DwJDRxCXzltF w==;
X-CSE-ConnectionGUID: ouaHb8vMRNWqmdZSTwHjNg==
X-CSE-MsgGUID: 6oNmJC+2QcqqprVAsU5z0A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5148552"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5148552"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:58 -0800
X-CSE-ConnectionGUID: vY6OK8XKRn69Ooyz6iJGgw==
X-CSE-MsgGUID: v9q1oheVSNOLm6JT1q7/7w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13877492"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:58 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:57 -0800
Received: from ORSEDG901.ED.cps.intel.com (10.7.248.11) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:14:57 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.54) by
 edgegateway.intel.com (134.134.137.111) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:56 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=uCVIcZKqnauvJG/GF0FdYfrjQ02P1ICKmxJG12sAip+YJybWkdUnr1ln0kRG+R9QLlhmzsVKPIQmYYPJZFly6pTct6LQjgbU8uRZr3S8onTjRJuJM6/tuTjB1v3K0BzGsjBRk5Cwhc0LUGdZfbfbjN43d+unKRS89Ae+n5oE64BbAJSrzHQDjlSapXafQKn3NzMMM/1MSZBb7wZWGTYzp42haEFSOXvsI/BPdmgtAJF57SVGcODoh5IlGFiLPGqRjwN/gRzBZOD1OgqQjC+kR8PdnE02tbiCJScyk3yQ9oytC2THv6d+/yZpIayZA9Grg1mo5EHrgSXICJ9pK+c8bw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=R0/qqeCO7bFLLCrWrWQsOLvVvUaKncpw8Y95VFQJ5hA=;
 b=O4q56wZZT8ZTbCG5UoM0oqIyXdY+DO3nf9RG//cC4/SHA+73ed2hw1PL4KEO6qWdmEIunTqb2i9VpN9xQvsdRaB7th7mLR40zBmKNG+W3fKXYOLOSNkKXC0fTrdFw2FVPH8rfoVn9c0OgJOe1Wungn46Si90lUfT+kiJ7b2XS2hurAfzaMzkG7Xy4MzY3mVOeXhf6PDYn1alo2Orz6hHZSARU/YTkrCw7cAIlUkn74bxtvIn05Ae9OlwXEo+LFUetIlF+HI5ceWRc0qp37wB+M9L9qk+6Miv7RysxZA0SSVVaQyIOv8YA+QT+ACuF9sTzz4u+9xb+bUZL0J0edPoCw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA1PR11MB7824.namprd11.prod.outlook.com (2603:10b6:208:3f9::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 18:14:37 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 18:14:37 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Varun Gupta <varun.gupta@intel.com>, Matt Atwood
 <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Tomasz Lis <tomasz.lis@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v2 5/5] drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV VF
Date: Thu,  3 Dec 2026 19:14:08 +0100
Message-Id: <20261203181408.362175-6-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203181408.362175-1-piotr.piorkowski@intel.com>
References: <20261203181408.362175-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB8PR04CA0028.eurprd04.prod.outlook.com
 (2603:10a6:10:110::38) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA1PR11MB7824:EE_
X-MS-Office365-Filtering-Correlation-Id: 2b0a2ecc-a52b-4f61-9645-08df51694aa3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|22082099003|18002099003|10067099003|260925021311599003|56012099006|260925021911599003|260925022911599003|261028144727099003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261026121527099003|261021123027099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: JKWA2uzjDd1RYdHSGi7pSDtp5nfZcs58NzZL6vkooxSFQbpAGY1WCOb4DuvTm+DC1TfyjGpfLpmp08ZbsR3+yo4yiaEFoFsWJ6uHqZM3nt93DqwstDdIl2keQzeaI7LOrYFfwuJPBTexxT+ZH/SngWbIPUxvo0O5srVcgzYfcqtIuGJqW6g8u4L9FleqvPjqZWgPGWS7j3A0fT5S9oyldLsQHivfpmlTIUklyD6NA1jG2SlcrKn3uZQG5F69ssZqY+p2cGYkoAv89CaMqZk72YwJkt9RNVVGt6V12GasxaXmQH7mfyVBH48pi+ucPwKfxsR42yzwBvtx1CFTZFlwrmZSlZH3BL8o3uGQ9w5CotLOPonB0puN3KCN/4rOJTEPXdLRTyGO3HjsQtH/ZInEAOb56id07b6vu/qCbwNZ+TZGhxWqqjqI1d0xlEkvO0OsSng/RxNtc7ZJQxp/PwcVSbRKzEl3iVUY1xDtkbExD8cyG07KwOzUwwBbcd5PPNV/mPknYVplyYDg3CTCeU8iu50L2qHONoRTVfLH1x2pMUX7yzw3it/YF75Vk2QhHf/MmLlwchY9rXPKT5d4GtvS4i2+g+ea5QFmACkTXrZ8LTHvkiwEF2B1roAuAjPY1fdmieXOaSY1QJvT2EfAm7CfRzzlbG47mIbfjX6FJ4q+E6g=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(260925021311599003)(56012099006)(260925021911599003)(260925022911599003)(261028144727099003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261026121527099003)(261021123027099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?RFVzTXI5eXFmdUJxMFpta0hycWUyU3RjeEcxT2RCOTZwZTI1dlRFUFg3aVpv?=
 =?utf-8?B?OG5WV1FJUGpxbXZGOFUvbUJTMFBmT0VpZ01XNHYzNUphWXVJMk9oOGtQeXIw?=
 =?utf-8?B?UVBvOFNBRjFrRnY5djdSbGxCd216cDRCUVFOdW52dFBpUmF2enowVy84a0NN?=
 =?utf-8?B?bmZDRTFnS0tFY0REN0F5ZDcwR0poWjFGR1gvdnlBTnhNS1RCQnRKbEtFTjY5?=
 =?utf-8?B?czlhN2I1VXAwY1dsSktvdUlQak95T3JzNVJtbGlvb25iUW9zeU42S1B2dlpD?=
 =?utf-8?B?aXhlc1FFbWNZajNGMldOZHloRFZWRWhMNFZzVEpReHo4d1B4dnJRZkVTSm12?=
 =?utf-8?B?QXlzanR5TW5nK3MxNlZmZHc4cllhaGEzNVUyQlZXbEtoUWRsb0xjOUU3d0xj?=
 =?utf-8?B?dVFxMUJJUkw1YUZ6RXp2TzEycjRMZ2pQNVQ4akgwZmxFVjhBOGViZ0dVZ2dk?=
 =?utf-8?B?dHJ5MDR6d01XVlRKV0Vrb1pRN3FUWDlaSTZNaWRreXBxempOZ0xWR1JLY0xx?=
 =?utf-8?B?NE9QVnpjbEdOdEtCbHRUWDJ2UitBNm1QcU1KYzVIRzR3MWdyUk9yRWZXSmty?=
 =?utf-8?B?b2N3M1dPL0FkNEZnMThXNUpaTmlnQUdHeUU2dXN3LytUWEd2aldSMjNaeXg5?=
 =?utf-8?B?ZVRNTThDQXprMWV4TGpYYVhPemVBU0FpOUE3ZE5nY01YN3NWdmM3bGsvYnYw?=
 =?utf-8?B?cS9kL0txTmpRVFdKNnFQOXZTYVNUTDZBd2dNWTBMOWlwWkIydXo2eHBxL0s0?=
 =?utf-8?B?ZHQwSkdCaGdPQmY5QW9HU2JodXpxQ2tHdTlVV3pLQlRiUnN5L2xKU284NWVY?=
 =?utf-8?B?T1pyZmFmR1JCVVU2NEtUbEszZEdBRHE1MDZnSkt6KzhLZ0hlUUtCZC9XbTVP?=
 =?utf-8?B?YVd6MHlkQys3djEzOS8yZTdUdjlab2Q1TkpaUXZTREZITDBTWjNwTWdVR3BE?=
 =?utf-8?B?aE5NTmkwSW50TFVNdHh6UDZESE04MkxwTGJjS2drbDgwOHAxTWVCYWxiMkFQ?=
 =?utf-8?B?WnJsaDVyQUNnZ3ZxT1Y1WmJGMlY4UGNYV3BDMDd2SlVwczJKOS96cHo2WnFw?=
 =?utf-8?B?OVI3Mmd5SjFsUWZCWnYycGJ0VW1KSjhoL2doZGNUNXFKSWZLczBCd0JmM0hH?=
 =?utf-8?B?OFMwT2tlWHpuVENmdnBXT0d0bUxkQXd6cThOcVovSTJpTzhYMmx3MnhLTi8v?=
 =?utf-8?B?MFQvN1hNWFdIa3ltN1dnTVlISzNydnBDRlducVh2bVNPZjlZWndhRFJDb0dU?=
 =?utf-8?B?aEdLNW1FZTQ4dTVQcncyeWdFOUpiZ2NRN0JrVzI5Z3dqcVlWWkd0UkZYREZB?=
 =?utf-8?B?VkM3UHV0dzk1SGZNTG9uK2l0QXc2NXdVbndGekRCbHovYzhIcUdSUFd0OGkw?=
 =?utf-8?B?ajNCSml0SWNrMEdkMnVYME1VODZnelptdXhEeWZkYlJwcmxSYkwwcjJhNzdl?=
 =?utf-8?B?ZDgwNkVRaHRpU0FodWd6SkZ0VHE3UkM5My9OTzhxUng4Uk0rUzAwbDlGSVJt?=
 =?utf-8?B?VDZCek1PV0RQUDBLYy9QeUtsdXVQTWdCMG5HdzRvKzY2eVRBVytzZGgxb1E0?=
 =?utf-8?B?RU14UGdka2V1Q1krTERXSHVqVkx6UEIzeC8waVJZV0s2OHpHL1lma25RVDFu?=
 =?utf-8?B?NENUaG9tUGdkUmVlRzVMeVlnN3JhWXcyVVhNaGE0S2NudnZSWHlnK2VDWlMv?=
 =?utf-8?B?ZGVORVdXOFdjMStERnJTSHV5dGhFVTB6T0VCcWJzdGQvcU5jcVVMNzBUYUxt?=
 =?utf-8?B?c0pEaUk0K0R1VHplUXBvRmhNYTJwRG0yelA5T0dyYmcvdi8wK004YlVad0Rq?=
 =?utf-8?B?d1Jkb0dJVHRFREM4eGtBOUpyRUNVMWZIcWlzemNyNkpma3IxYjZyZXd3Y2pB?=
 =?utf-8?B?d2lQbW56S2lFbDlmZ2h3WVgxTzhDR29WSXhxS2ZMdk5zZFowd2dhcFJYMWFB?=
 =?utf-8?B?YUF0YjJRTDJ6MWZUQmdhUFllUStyUE1DLzNvRUxxWHpTeUttRE9xbTcwUmJv?=
 =?utf-8?B?UWtIVDFTZTZyNWZ1SERobmhscG51YjhlWXVLLzEvYmNsMHNDK01rOVQ4UHFX?=
 =?utf-8?B?VjhvV21aZHlSY2VzdXNZQXNTT0Y3eTBLTExTVFhvb3N1U3BZamJvekM0aDl0?=
 =?utf-8?B?c295S0NPakVQV1QzOUNkU3JEYlM3ZUYzMFlXZTB4NEhkYkJHWkFKaytYaktt?=
 =?utf-8?B?dWFzZ1dQMTNZMWErOURYcVZ0VTJ4ekE5TzNRckg4QlY1VnlBMTNmVXh4WHNS?=
 =?utf-8?B?azNTV2phT3ZseFQyQkxkZ0NPRUhqcldZaldVTElkKzZSUkcwN2FZSWcvK2d5?=
 =?utf-8?B?UkttVTFRa2JmYU9tOHJRdmtyZE1sY2c4WTNKbUprMDE5OERiSm0zWWdCaGhi?=
 =?utf-8?Q?HM7By8C7Jl9zfhDo=3D?=
X-Exchange-RoutingPolicyChecked: gGcELrGcytS+qEyXcrnjl9jy198IUAwfzCgOXVFuNFF9hOVVW6a9oaPbCTiSWOmva98LrgVbliJbzYVDwx3YRkFrVCWZCUrdx1mEyORcZSbv6Z22laZOyAH3tHslUS6cSPqV4x8cCQTL2hdgic6er8eYegav9i+RbPeNyCEiHlySjIdlamuPidqc/LcoLXKXQ1+zWLSiXSk7FAk5eHDRhqKuwLlFy2ebnntfU9DVWN0ZNeQMAfiIKpH4IOuKUqsNDrZkQdrzbNJbrUBpdQzjS6zP8uaZ2jh2ezBxqiGWQ80UMpchecRSdHsCjPt854ZfSuNcbcHvUe8PzGQq/bAgtw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 2b0a2ecc-a52b-4f61-9645-08df51694aa3
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:14:37.7457 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 4objgdNyKIy2bYjgOX9cSrk7BKEmlVO9QiwJs4KWcJ517beXhfQ/CteiDp7i2fpYMHYA3BdIFfJdT0Vgm2FRR3DAlB7npaFPHrfEHVnqOL4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA1PR11MB7824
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

From: Varun Gupta <varun.gupta@intel.com>

The PF assigns the low-4MB GGTT PTEs matching a VF GGTT range to the VF
together with the range, but it is the VF that has to back them with its
own dummy page for Wa_14028597154.

When the WA is active, map the VF dummy page into the low-4MB PTEs
matching the VF GGTT range at probe, on resume and in
xe_ggtt_shift_nodes(), even if the GGTT base did not change, as these
PTEs are not migrated with the VF. Read them back and fail the probe if
they were not written. Also fail the probe if the VF GGTT range is not
4MB aligned, starts below 4MB or is smaller than 8MB. Keep the top 4MB
chunk of the VF GGTT range out of the usable range.

Let xe_ggtt_shift_nodes() return an error, without moving the nodes, so
the post-migration recovery fails if the low-4MB PTEs of the new GGTT
range can't be mapped.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Tomasz Lis <tomasz.lis@intel.com>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ggtt.c        | 123 ++++++++++++++++++++++++----
 drivers/gpu/drm/xe/xe_ggtt.h        |   2 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c |  12 ++-
 3 files changed, 116 insertions(+), 21 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index 64b81c0c48a3..4cf0ee203cd9 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -497,10 +497,16 @@ static void ggtt_init_generic(struct xe_ggtt *ggtt, u64 start, u64 size)
 {
 	struct xe_device *xe = tile_to_xe(ggtt->tile);
 
-	if (!IS_SRIOV_PF(xe))
-		ggtt_init_native(ggtt, start, size);
-	else
+	if (IS_SRIOV_PF(xe))
 		ggtt_init_shared(ggtt, start, size);
+	else if (IS_SRIOV_VF(xe) && ggtt_needs_low_4m_wa(ggtt))
+		/*
+		 * Wa_14028597154: keep the top 4MB chunk of the VF GGTT range
+		 * out of the usable range.
+		 */
+		ggtt_init_ranges(ggtt, start, size, size - SZ_4M, 0);
+	else
+		ggtt_init_native(ggtt, start, size);
 
 	xe_tile_info(ggtt->tile, "GGTT usable %#llx-%#llx = %lluK\n",
 		     ggtt->start, ggtt->start + ggtt->size - 1,
@@ -563,6 +569,20 @@ int xe_ggtt_init_early(struct xe_ggtt *ggtt)
 	else
 		ggtt->pt_ops = &xelp_pt_ops;
 
+	/*
+	 * Wa_14028597154: the PF provisions VF GGTT ranges 4MB aligned, above
+	 * 4MB and of at least 8MB. Refuse any other range, as the WA can't be
+	 * applied to it.
+	 */
+	if (IS_SRIOV_VF(xe) && ggtt_needs_low_4m_wa(ggtt) &&
+	    (ggtt_start < SZ_4M || ggtt_size < SZ_8M ||
+	     !IS_ALIGNED(ggtt_start | ggtt_size, SZ_4M))) {
+		xe_log_err_fatal(ggtt->tile, GGTT, -ERANGE,
+				 "GGTT %#llx-%#llx unusable for Wa_14028597154\n",
+				 ggtt_start, ggtt_start + ggtt_size - 1);
+		return -ERANGE;
+	}
+
 	ggtt->wq = alloc_workqueue("xe-ggtt-wq", WQ_MEM_RECLAIM | WQ_PERCPU, 0);
 	if (!ggtt->wq)
 		return -ENOMEM;
@@ -581,6 +601,14 @@ ALLOW_ERROR_INJECTION(xe_ggtt_init_early, ERRNO); /* See xe_pci_probe() */
 static void xe_ggtt_invalidate(struct xe_ggtt *ggtt);
 static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt);
 
+static u64 ggtt_get_low_4m_pte(struct xe_ggtt *ggtt, u64 addr)
+{
+	xe_tile_assert(ggtt->tile, addr >= XE_PAGE_SIZE && addr < SZ_4M);
+	xe_tile_assert(ggtt->tile, !(addr & XE_PTE_MASK));
+
+	return readq(&ggtt->gsm[addr >> XE_PTE_SHIFT]);
+}
+
 /*
  * Return the low-4MB PTEs of the VF chunks in [start, start + size) to the PF
  * dummy page. Chunks not assigned to a VF are left alone, so releasing a PF
@@ -662,8 +690,40 @@ static u64 ggtt_low_4m_hole_start(struct xe_ggtt *ggtt, u64 hole_start)
 	return hole_start + SZ_4M;
 }
 
+/*
+ * Map the VF dummy page into the low-4MB PTEs matching the whole VF GGTT
+ * range from @start. The VF can only modify them if the PF has assigned them
+ * to it, so read them back to verify the mapping.
+ */
+static int ggtt_vf_map_low_4m_locked(struct xe_ggtt *ggtt, u64 start)
+{
+	u64 mask = XE_PAGE_ADDR_MASK(XE_PTE_SHIFT) | XE_PAGE_PRESENT;
+	u64 end = start + ggtt->full_size;
+	u64 va;
+
+	xe_tile_assert(ggtt->tile, IS_SRIOV_VF(tile_to_xe(ggtt->tile)));
+	xe_tile_assert(ggtt->tile, ggtt->low_4m_pte);
+	lockdep_assert_held(&ggtt->lock);
+
+	if (start < SZ_4M || !IS_ALIGNED(start | ggtt->full_size, SZ_4M))
+		return -ERANGE;
+
+	for (va = start; va < end; va += SZ_4M)
+		ggtt_set_low_4m_pte(ggtt, va >> 10, ggtt->low_4m_pte);
+
+	for (va = start; va < end; va += SZ_4M) {
+		u64 pte = ggtt_get_low_4m_pte(ggtt, va >> 10);
+
+		if ((pte & mask) != (ggtt->low_4m_pte & mask))
+			return -EPERM;
+	}
+
+	return 0;
+}
+
 static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 {
+	struct xe_device *xe = tile_to_xe(ggtt->tile);
 	u64 low_start = max_t(u64, ALIGN_DOWN(ggtt->start, SZ_4M) >> 10,
 			      XE_PAGE_SIZE);
 	u64 low_end = min_t(u64,
@@ -676,6 +736,14 @@ static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 	if (!ggtt->low_4m_pte)
 		return;
 
+	/* A VF only owns the low-4MB PTEs matching its own GGTT range */
+	if (IS_SRIOV_VF(xe)) {
+		if (ggtt_vf_map_low_4m_locked(ggtt, ggtt->start))
+			xe_tile_err(ggtt->tile,
+				    "Failed to restore low-4MB GGTT PTEs for Wa_14028597154\n");
+		return;
+	}
+
 	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE) {
 		if (test_bit(addr >> XE_PTE_SHIFT, ggtt->vf_chunks))
 			continue;
@@ -694,16 +762,9 @@ static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
 	struct xe_device *xe = tile_to_xe(tile);
 	u16 pat_index = xe_cache_pat_idx(xe, XE_CACHE_WB);
 	struct xe_bo *bo;
+	int err = 0;
 	u64 pte;
 
-	/*
-	 * TODO: SR-IOV VF support for Wa_14028597154 is deferred to a follow-up
-	 * (requires PF 4MB-aligned VF GGTT provisioning, low-4MB VFID PTE
-	 * assignment, and VF dummy-page mapping).
-	 */
-	if (IS_SRIOV_VF(xe))
-		return 0;
-
 	if (!ggtt_needs_low_4m_wa(ggtt))
 		return 0;
 
@@ -716,7 +777,19 @@ static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
 
 	scoped_guard(mutex, &ggtt->lock) {
 		ggtt->low_4m_pte = pte;
-		ggtt_restore_low_4m_locked(ggtt);
+		if (IS_SRIOV_VF(xe))
+			err = ggtt_vf_map_low_4m_locked(ggtt, ggtt->start);
+		else
+			ggtt_restore_low_4m_locked(ggtt);
+	}
+
+	/* The PF has to assign the low-4MB PTEs together with the VF range */
+	if (err) {
+		xe_log_err_fatal(tile, GGTT, err,
+				 "Low-4MB GGTT range %#llx-%#llx not writable, required by Wa_14028597154\n",
+				 ggtt->start >> 10,
+				 ((ggtt->start + ggtt->full_size) >> 10) - 1);
+		return err;
 	}
 
 	return 0;
@@ -945,23 +1018,41 @@ static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt)
  * Ensure that all struct &xe_ggtt_node are moved to the @new_start base address
  * by changing the base offset of the GGTT.
  *
- * This function may be called multiple times during recovery, but if
- * @new_start is unchanged from the current base, it's a noop.
+ * This function may be called multiple times during recovery. If @new_start
+ * is unchanged from the current base, the nodes stay where they are.
+ *
+ * When Wa_14028597154 is applied, the low-4MB PTEs matching the VF GGTT range
+ * are mapped to the VF dummy page again on every call, even if the base is
+ * unchanged, as they are not migrated with the VF.
  *
  * @new_start should be a value between the WOPCM size and #GUC_GGTT_TOP. VFs
  * don't have access to the WOPCM size so we can't test against that.
+ *
+ * Return: 0 on success or a negative error code if @new_start is unusable for
+ * Wa_14028597154 or the low-4MB PTEs can't be mapped.
  */
-void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_start)
+int xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_start)
 {
+	int err;
+
 	guard(mutex)(&ggtt->lock);
 
-	xe_tile_assert(ggtt->tile, new_start + ggtt->size <= GUC_GGTT_TOP);
+	xe_tile_assert(ggtt->tile, new_start + ggtt->full_size <= GUC_GGTT_TOP);
 #ifdef CONFIG_PCI_IOV
 	xe_tile_assert(ggtt->tile, ggtt->shareable_size == 0);
 #endif
 
+	/* Don't move the nodes to a range unusable for Wa_14028597154 */
+	if (ggtt->low_4m_pte) {
+		err = ggtt_vf_map_low_4m_locked(ggtt, new_start);
+		if (err)
+			return err;
+	}
+
 	/* pairs with READ_ONCE in xe_ggtt_node_addr() */
 	WRITE_ONCE(ggtt->start, new_start);
+
+	return 0;
 }
 
 static int ggtt_insert_node_in_range_locked(struct xe_ggtt_node *node, u32 size,
diff --git a/drivers/gpu/drm/xe/xe_ggtt.h b/drivers/gpu/drm/xe/xe_ggtt.h
index 7b5221d6f733..22cf19d2b8eb 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.h
+++ b/drivers/gpu/drm/xe/xe_ggtt.h
@@ -20,7 +20,7 @@ int xe_ggtt_init(struct xe_ggtt *ggtt);
 void xe_ggtt_resume(struct xe_ggtt *ggtt);
 bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt);
 
-void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
+int xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
 u64 xe_ggtt_start(struct xe_ggtt *ggtt);
 u64 xe_ggtt_size(struct xe_ggtt *ggtt);
 
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
index 60f1b29358f9..1a5395486327 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf.c
@@ -531,12 +531,16 @@ static int vf_get_ggtt_info(struct xe_gt *gt)
 	/*
 	 * This function can be called repeatedly from post migration fixups,
 	 * at which point we inform the GGTT of the new base address.
-	 * xe_ggtt_shift_nodes() may be called multiple times for each migration,
-	 * but will be a noop if the base is unchanged.
+	 * xe_ggtt_shift_nodes() may be called multiple times for each migration.
+	 * The nodes stay in place if the base is unchanged, but the low-4MB PTEs
+	 * of Wa_14028597154 are mapped again, as they are not migrated.
 	 */
-	xe_ggtt_shift_nodes(tile->mem.ggtt, start);
+	err = xe_ggtt_shift_nodes(tile->mem.ggtt, start);
+	if (err)
+		xe_gt_sriov_err(gt, "Failed to apply Wa_14028597154 to GGTT %#llx-%#llx (%pe)\n",
+				start, start + size - 1, ERR_PTR(err));
 
-	return 0;
+	return err;
 }
 
 static int vf_get_lmem_info(struct xe_gt *gt)
-- 
2.34.1

