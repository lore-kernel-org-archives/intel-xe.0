Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7B4B606A322
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=O5cwEN/8
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8DD9310F1F6;
	Mon,  7 Dec 2026 10:47:32 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9592010F20D
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640447; x=1828176447;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=fK2E2DjeWgmDBf1BdaK5e99NUkgCuTYDpY6AEfEX0Bk=;
 b=O5cwEN/817qEMwHlcOJVdATwQ3ncq5MGG1POaROJek56JYzATSBCuwAg
 cB47Wl0EPvEKdihUkA9qFTXbXsv/NCN3iTTS026mYjk6foSSOLGrMy6Zu
 c8NWMcm9ZixXFLqW6mL/JbGe6YH+D/wOiTLuPoPIZ5PgT2LeW33WIDLdu
 z2lyy0MNcj2MMHy0TOsT1fJ3FEPs2rRdu+Cxr3S8rvUrWGhwOJ/tedlHk
 TcX0i9cFOuyOWSyu5sH8OyQuS6U6GzZSXCjaUmcLJDDd/cVhgsriVfsD0
 6XcMqFYjN0+UC0dmsrVj7BUDp9NPfKJhjC+XMwlrseRERhzEDBpfQ7uhI w==;
X-CSE-ConnectionGUID: 7VfwANvQSm+sORIIbKVCxw==
X-CSE-MsgGUID: wJLUJ+BhTmCCWWOUALZo5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5559900"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5559900"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
 by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:25 -0800
X-CSE-ConnectionGUID: fkqns5FFQTKaAz691duNmw==
X-CSE-MsgGUID: droKfqAOQkS7Qgg9OujH9Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14788674"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa008.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:24 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:23 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:47:23 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.26) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=tNZod8mrGbq+ylVus9kB654+4oyuFTBNnN2c0k3dD3bcRNpPtO8nQgV+gsmS5sosGEJJ4s6vz2ujYkOAuCQl+0PDbeXhqycYOS+RIQB/W2Z3+DYvHbBzBvnpDpo/fdvnNkrBVAoz8/5nh78dBoJ7y4040uswyR7e4iNdILDQMdSkjhXSzjcKgnLpIf2M5JyAnEa93Y3L7ND6VU+mK8GOAlvNbw1gFGvwaOJ3HTLrZKWAZtLvrkqeGpQ5oy9kQHwms8CecbcazoeB9d8cH3XkfWJVKxtwmQVKxkrSYXeRkfFWHEabskxiFKGLgGBFJKnovMzKFew7MoJmlUEsfs03Dw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=fK2E2DjeWgmDBf1BdaK5e99NUkgCuTYDpY6AEfEX0Bk=;
 b=IkErj8GIQAn0TDys7wSg3+KpddqmvSfncfK5QdltQQbq68N+1LVcIXjUURzaok78wZavv20xiM3eOXpi3ju6GE34Hb+nnzvfqm00sQhhiZeXBuDO64XC9bO0Waov129HQJczvq62NTk91mWnEyQ05t8QYr9fBkahswwaJ0XLfsrQwEKepgd/aZpTGSVsAU01Z35zdUxeA3m7sQ+uSYPwb64LQc8U4shF0Ga6xFZkSdSc1AMgSRv7Ecr0+cpixMBRPcwYuoPUes17Cj3mZXh6sYdWAA83wLD0m1kfvwVAQXAzbK4RoZkJE/0Lp9lSDfFWiLsODhlQn0cT2HMahR4Czw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:47:21 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:47:21 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 08/12] drm/xe/guc: Update KLV helpers with driver KLVs
Date: Mon,  7 Dec 2026 11:46:22 +0100
Message-Id: <20261207104626.649886-9-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TL2P290CA0018.ISRP290.PROD.OUTLOOK.COM
 (2603:1096:950:3::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: 101d90c3-b3bb-4e8d-a205-08df544f78bf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: 3fA9e61g4qpF+/EfrDS7P4oCIDZd8LwB3rABIj4Iox6zxdE7GIDonCpjZlEqStWRxuHRIaLga8iRu8MK8yvfYqVsTFk+yfVPT4D2doHHun0mp2MvDOyx78fJlX89r/CvCpj4wKoxux76G7dBpFLu9BEvVHkKzkSF8Eo2NzIiqWzJVHv/RyT8gXNVuex5+8N2yO0HksMOyAEC4JbxvL/TJPzXBYwU7jy0fLcI611XBjDhOvG+yBWQoUtNQl9tYtkgkaxQ3bYVTblu+1Qn12WhmZGM0kDEZuxEVLZE9UJczwWudXQDGcFbIbCeTAa264AW0RaLCvYcZLG8a/sY27BZPcq0Jvgf7cDwaX52O5ImZJTm2SVWqQfdDOHp8zb/lyt/BfbxInMuxhszePjojTAe5WA1LAeLULKKpbT6oWmpMEBGPhFt4Fhe1BjtSCuLtbRcBLlvEz4Z8i7V7XGo39PvQo+UxgUIsYpez7zcH3yyqNxV7pizANksTJyHsd74TloEGNnj6BEMExtDZeZFGPiDznjUmdvc7e4tOqF1JOx7E6i2SpS1GOf8m8dXWVN1yQeIHYpUQ+KCpCKr9kNHGdGP2lJ8vRJ9EU3j/qMaRVWWBfE17BxLRe+fanKhcTn/YozGxRfeOYC3Z2uTa2X37hKS0vr9X3aNGoAm/AnzAz3sNaY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?YWxTNHYzcUFGRlVZTzFiZEtBSUhLK1Z5UVR3Z3FlMitkL3J3Nks1M2p0cWxL?=
 =?utf-8?B?UTlEY0tnQ3ZHd0V1RDVyNkErQVQ1a1NCQndSMWUxRCsydUFIdFF1a2NOWGlt?=
 =?utf-8?B?b2hyWjVyMjNpOFpuc1JrTCtQUDZKWCtlQ2VZNXVNaXFyTnczazREWW9CL1BX?=
 =?utf-8?B?Tm1KWjQ0SG9CSkkzcmNpMTRZbW5WL0dxalgzWWZscXdQZGtJZFUzTm93VVRN?=
 =?utf-8?B?QUxGb3REWlBwYW1QNm9MNHVsZ1JuN25TSmRkZnFGbDFDRXRQMkF3N3FVdTIr?=
 =?utf-8?B?Nm9WY3NpZXVIdVM0emVKTzNNWndUbWhaZU13OStBekl5Y1NxeHNnTGZxeDJ4?=
 =?utf-8?B?eDBPM2V0bXNjNEYrNUNmVC94eGZzUEZzd1lIRExCL1U0TEc3MVM4QnVmbmdh?=
 =?utf-8?B?RlBUNjNwZzF1R2dKaVRtYitweW9jYVAySW40RkFUUE1DdVBLN2lVSGN3ZHRU?=
 =?utf-8?B?SnNvM0tpQ3ZJNFRad3RzeUEwTkkwdkllWXRrbUtMWEhrSXVuZ1N2cUVCTDZB?=
 =?utf-8?B?NnNxRms5NGZIZWF1N3U4Y0VYTFhoUEZ0RXBpYWxRSFBNRG52cWZGM1JPZXlY?=
 =?utf-8?B?VllFZmFvaUFlRXRDamt0YmdFa3cxUklPVmRNa3NiM3I5YUxHM2tWK1o4TzZD?=
 =?utf-8?B?a3JveCthSFp2b1FySGpIMGdkRTB4dG13MkJKOUo3MU5Lbi9HcHRSSWZBc0Ex?=
 =?utf-8?B?ZElMMUJIMHBpNlFwbHpQbndSNDZTOFA2cnJjWm5STWY2WlYyNkpNNWRnWXVv?=
 =?utf-8?B?ZEhLcDZreGIwWmhOSlJhRnBsYWdMYWlkMmtQclJvdTZmRXlCVHNXeE1qZHBm?=
 =?utf-8?B?MHlnOWZuT3BnNlJWbEpiUmFEbDFPMHRxVFhGUzdGaEJvaVlGQ0FwbWd4VC9i?=
 =?utf-8?B?U0hCZlMwYktUcDI5MERycE5uVkRLZlFrbFdRTHlrOU41MGhoekxIRUFaeHBG?=
 =?utf-8?B?dkxQU29majViZzM3TSttOWI2c2VpVERybERxYVp6SldyZFI3MkFMeVJMZnVJ?=
 =?utf-8?B?azMxNTd2RHFXOGd1cVk4aytPYkRRSGM2S3hsSGtRV0hnQTVoMnpyZ2J4MmdP?=
 =?utf-8?B?OG90UHc3ViszaVMwaDJoSlZmcWI2ZDRHMEcwQjUyaEJHcFVtOUhyd2wxTE1H?=
 =?utf-8?B?QVdqaUZ6UjlBMFdYQ0g1ODFtVGJvUnNKZmEzUCs0Y1RTMXFVUUNDZWV6R2g3?=
 =?utf-8?B?MjE2RFJaekhEQ0Z1N25oaVlVUDFqSWJWbkhhVXoycTdqMWVMOHQ0YVlzaXEx?=
 =?utf-8?B?aGZKTDA5UVQzU0pGL3JnL0hVUUR6RkdYWUdpNGk3S1J5THZBUytqYVpBSVE0?=
 =?utf-8?B?bVk1VUU2UFZlb0UxWTJuRFpCZWJRSlZ2aWxMTzhYSUQ3SFl2VXQzZ2N3Z1k1?=
 =?utf-8?B?dnN3RUxDRURzeDVvUjZzV0k3Z1Q4REQxR1A0TFNXVmI3OWU0eDlDR3hQbjAx?=
 =?utf-8?B?R0FUN0tSZHQwR284Tm5MWjYwcUJpZkw1bWNuUkZhcEVWd3NsdUNZcFF2YlND?=
 =?utf-8?B?Zm9qaHhMZkljdkIzd01oQnYrcW1BRWVsc0xOSEowWjRmaXFVOTkvV1ZJdSt1?=
 =?utf-8?B?K1F4UEk0d2JpZGhHMFh0SGJxSHp1ZGFkZmRrWFV2YTZkbVRSSHBMbDB3Z09j?=
 =?utf-8?B?d1BnOFBTWkkxRDh6bUc4TXBkWWJTMEFjVWkzNFFENnFFTy9aM3VSM2pwS1NC?=
 =?utf-8?B?UTYxekM4MWxyQ3UzcnlCSmQyL2xkQnp4TG50V1NvZCtuTjluUjBpOW43c2or?=
 =?utf-8?B?cDJpYUFZL2lsRFM2N09uMHBjTEFFNE5qZXNDakRYakEwUmFzTEJFWnZ1OEha?=
 =?utf-8?B?VUdoVGZHK0VwNHNMdHV0L29LTVd1ejRlYUhTRzFsVlR5QnlKcVNReEs4TnQy?=
 =?utf-8?B?ZGlWRmlQNmFOT1pybE9Md3J1OStRLzFhZHF3eVZzcFBuN0lkWElUZm9rd1pR?=
 =?utf-8?B?L0VvVTZ5cGJCNE9SQ09oUEF0QjdPelRZYVo1cmxQRFEycWIxYkp4VVd3emFa?=
 =?utf-8?B?TXIrZm9OMXpKV2FIUkIzUDErM3Y5aXp5MDBCaW5JOG5mY1E5UTZFcFRmd3lz?=
 =?utf-8?B?c2JrQmoraVpRNVJ4Y0lVYm5xK0ZYSmRxZ1ppV3pjd285TDhqM2xjZGgxckc3?=
 =?utf-8?B?QkhwNE5tUXRIbkYvM3VpWk9rdmREdnRQeTU1VG5WT1FPcjY4QVkvQ01PZWI5?=
 =?utf-8?B?TEk1ZUNrd095cmV4TWNGd2xQdElON2ptVjlDb2lBc3kwWjdSOEE5Wmdab0Ix?=
 =?utf-8?B?ZHM1V044b3V5NFlTSXdLUmo3WjArVUJSbDlJd0tuOXpWQ2VrVU0vK1NUcnVJ?=
 =?utf-8?B?a1FncEppNUlEY2pkMHdiN2JER3lQakRKSUQvazhLNVhRODF6cmd5MUVxRFNx?=
 =?utf-8?Q?vML6PStLuQ7nTTzY=3D?=
X-Exchange-RoutingPolicyChecked: NvJJKvs1/XmyDa2d/KoukQGIN6pWGjHsBH7dIrCrRgoeaunFLuDkp+eGmlRpD8XWAP7PBN6JYeghlAba6OwfiTiNFzSrVmg2y1s035gTaiRgZxWZkNFCcbl97iZ52tL3WuhRw0++8zBj7qo/nIE8viaqL4ke6O6dVy8JgKTsSUMKPBGXCZtFYnzwFYFHnz7OlHiLv4Q6jjhgy167L9yap65XX/yAFLzOaegRqctFxh+gBgQkOykaenWjI4PQIE94ZvZErDLvk4QrIcNLYO6FCHbdfPVIO31dReMsyvfBdq0axzCCxOLekE3XBpi6TJvGD+dNodrWvYFTGAIAO0lZNw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 101d90c3-b3bb-4e8d-a205-08df544f78bf
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:47:21.5958 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hsS5xmhUfwoT3PvLb1rkte9nnW9DuaGIMH/TVjNCx3dkXBwEfeWOuJKTMmb1ssLsYLO8mTpZy3EaXJoQXkNPPAzn8ldohnimlNJr7Qmtits=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: LV8PR11MB8698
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

Add recently added KLVs to the xe_guc_klv_key_to_string() helper.
Also treat the VGPU profile KLVs as group keys, so their content is
printed recursively. Since printed KLVs may come from the user, limit
the depth of such recursion to not exhaust the kernel stack.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 .../drm/xe/tests/xe_guc_klv_helpers_kunit.c   | 19 ++++
 drivers/gpu/drm/xe/xe_guc_klv_helpers.c       | 90 ++++++++++++++-----
 2 files changed, 86 insertions(+), 23 deletions(-)

diff --git a/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c b/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c
index 4f7c81c9ebb8d..35ac759792d4d 100644
--- a/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c
+++ b/drivers/gpu/drm/xe/tests/xe_guc_klv_helpers_kunit.c
@@ -707,8 +707,27 @@ static void test_print(struct kunit *test)
 	xe_guc_klv_print(klvs, ARRAY_SIZE(klvs), &p);
 }
 
+static void test_print_nested(struct kunit *test)
+{
+	struct drm_printer p = drm_kunit_printer();
+	const unsigned int depth = 1000;
+	unsigned int n;
+	u32 *klvs;
+
+	klvs = kunit_kcalloc(test, depth, sizeof(u32), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, klvs);
+
+	/* deeply nested groups must not exhaust the stack */
+	for (n = 0; n < depth; n++)
+		klvs[n] = PREP_GUC_KLV(TEST_GROUP_KEY, depth - n - 1);
+
+	kunit_activate_static_stub(test, is_group_key, fake_is_group_key);
+	xe_guc_klv_print(klvs, depth, &p);
+}
+
 static struct kunit_case guc_klv_helpers_test_cases[] = {
 	KUNIT_CASE(test_count),
+	KUNIT_CASE(test_print_nested),
 	KUNIT_CASE(test_encode_u32),
 	KUNIT_CASE(test_encode_u64),
 	KUNIT_CASE(test_encode_string),
diff --git a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
index dafb5b74e4509..055ff12206458 100644
--- a/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
+++ b/drivers/gpu/drm/xe/xe_guc_klv_helpers.c
@@ -17,7 +17,15 @@
 static bool is_group_key(u16 key)
 {
 	KUNIT_STATIC_STUB_REDIRECT(is_group_key, key);
-	return false;
+
+	switch (key) {
+	case XE_KLV_VGPU_PROFILE_KEY:
+	case XE_KLV_VGPU_PF_CONFIG_KEY:
+	case XE_KLV_VGPU_VF_CONFIG_KEY:
+		return true;
+	default:
+		return false;
+	}
 }
 
 static bool is_reserved_key(u16 key)
@@ -92,6 +100,24 @@ const char *xe_guc_klv_key_to_string(u16 key)
 	case MIGRATION_KLV_DEVICE_REVID_KEY:
 		return "migration_revid";
 
+	/* VGPU profile KLVs */
+	case XE_KLV_VGPU_PROFILE_KEY:
+		return "vgpu_profile";
+	case XE_KLV_VGPU_NAME_ID_KEY:
+		return "vgpu_name_id";
+	case XE_KLV_VGPU_NUM_VFS_KEY:
+		return "vgpu_num_vfs";
+	case XE_KLV_VGPU_DESCRIPTION_KEY:
+		return "vgpu_description";
+	case XE_KLV_VGPU_PF_CONFIG_KEY:
+		return "vgpu_pf_config";
+	case XE_KLV_VGPU_VF_CONFIG_KEY:
+		return "vgpu_vf_config";
+	case XE_KLV_VGPU_BLOB_VERSION_KEY:
+		return "vgpu_blob_version";
+	case XE_KLV_VGPU_DEVIDS_KEY:
+		return "vgpu_devids";
+
 	default:
 		if (is_reserved_key(key))
 			return "(reserved)";
@@ -99,27 +125,25 @@ const char *xe_guc_klv_key_to_string(u16 key)
 	}
 }
 
-/**
- * xe_guc_klv_print_one() - Print single `GuC KLV`_.
- * @key: KLV key
- * @len: KLV length (in u32 dwords) of the KLV @value
- * @value: KLV value (as array of @len u32 dwords)
- * @p: the &drm_printer
- *
- * The buffer may contain more than one KLV.
- */
-void xe_guc_klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer *p)
+/* KLVs to print may come from the user, don't let nested groups exhaust the stack */
+#define KLV_PRINT_MAX_DEPTH	4
+
+static void klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p,
+		      unsigned int depth);
+
+static void klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer *p,
+			  unsigned int depth)
 {
 	const char *name = xe_guc_klv_key_to_string(key);
 
-	if (is_group_key(key)) {
+	if (is_group_key(key) && depth < KLV_PRINT_MAX_DEPTH) {
 		struct drm_printer gp = drm_line_printer(p, name, 0);
 
 		drm_printf(p, "{ key %#06x : group %u dwords } # %s\n",
 			   key, len, name);
 
 		/* print group recursively */
-		xe_guc_klv_print(value, len, &gp);
+		klv_print(value, len, &gp, depth + 1);
 		return;
 	}
 
@@ -143,15 +167,8 @@ void xe_guc_klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer
 	}
 }
 
-/**
- * xe_guc_klv_print - Print content of the buffer with `GuC KLV`_.
- * @klvs: the buffer with KLVs
- * @num_dwords: number of dwords (u32) available in the buffer
- * @p: the &drm_printer
- *
- * The buffer may contain more than one KLV.
- */
-void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
+static void klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p,
+		      unsigned int depth)
 {
 	while (num_dwords >= GUC_KLV_LEN_MIN) {
 		u32 key = FIELD_GET(GUC_KLV_0_KEY, klvs[0]);
@@ -168,7 +185,7 @@ void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
 			return;
 		}
 
-		xe_guc_klv_print_one(key, len, klvs, p);
+		klv_print_one(key, len, klvs, p, depth);
 
 		klvs += len;
 		num_dwords -= len;
@@ -178,6 +195,33 @@ void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
 	BUILD_BUG_ON(GUC_KLV_LEN_MIN > 1);
 }
 
+/**
+ * xe_guc_klv_print_one() - Print single `GuC KLV`_.
+ * @key: KLV key
+ * @len: KLV length (in u32 dwords) of the KLV @value
+ * @value: KLV value (as array of @len u32 dwords)
+ * @p: the &drm_printer
+ *
+ * The buffer may contain more than one KLV.
+ */
+void xe_guc_klv_print_one(u16 key, u16 len, const u32 *value, struct drm_printer *p)
+{
+	klv_print_one(key, len, value, p, 0);
+}
+
+/**
+ * xe_guc_klv_print - Print content of the buffer with `GuC KLV`_.
+ * @klvs: the buffer with KLVs
+ * @num_dwords: number of dwords (u32) available in the buffer
+ * @p: the &drm_printer
+ *
+ * The buffer may contain more than one KLV.
+ */
+void xe_guc_klv_print(const u32 *klvs, u32 num_dwords, struct drm_printer *p)
+{
+	klv_print(klvs, num_dwords, p, 0);
+}
+
 /**
  * xe_guc_klv_count - Count KLVs present in the buffer.
  * @klvs: the buffer with KLVs
-- 
2.34.1

