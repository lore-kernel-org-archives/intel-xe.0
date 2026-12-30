Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2454D606A31F
	for <intel-xe@archiver.kernel.org>; Wed, 30 Dec 2026 09:04:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SysvWJIx
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DA36810E0BC;
	Wed, 30 Dec 2026 09:04:19 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.12])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 9413510E0BC
 for <intel-xe@lists.freedesktop.org>; Wed, 30 Dec 2026 09:04:13 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1798621453; x=1830157453;
 h=date:from:to:cc:subject:message-id:references:
 content-transfer-encoding:in-reply-to:mime-version;
 bh=hyHJ9UrjBQ7gwZCwe/OSvPeZMfOQZlFyIt31LMbntNA=;
 b=SysvWJIxqfglm7CzvL6EESq5QVf1Iv+2ujtMFGQq1uvQA6NaRC5JSOpS
 Sy8FUXHlkHJaBP96IWXclyjvDgLmEU9ZTGz57WEYifJhK0K2OmK0V7C+4
 gM4N5wLudECGN8o0NtAXgQEnTJO0Mp7VXTUOBw0K5TV1btXkQm5uk0lD/
 QzFBUnt9A8WUA+dVBC/I3VpOOzz/DIw75EaWRJXk4kyXDJ47spbQsJDsV
 XhN3Agv24fsVCtzJ6vZJXybMJlj/dqqmvjdrraBj1iZzOwJqSOM298Riy
 mrD30KkeBPSgwl9UHkghKgC+r7dFL+Wvw1I/gYpOyFH82n/tkB9VyrmHf w==;
X-CSE-ConnectionGUID: Xn6KRv2fRdi9lNoEboJVug==
X-CSE-MsgGUID: +EqO+FQHTHGBMOv8kScA6g==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7462735"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7462735"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
 by fmvoesa106.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:04:13 -0800
X-CSE-ConnectionGUID: peBG5lgnS9OqIJbZPW5NCQ==
X-CSE-MsgGUID: rEQMGyCTTpuDsrlMC9ztYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; d="scan'208";a="20979851"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa007.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Dec 2026 01:04:07 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:04:05 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Wed, 30 Dec 2026 01:04:05 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.28) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Wed, 30 Dec 2026 01:04:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=YYBLOzzBzVkzuolxj/SetdUuKh1Ac424/VlnQPN6QTpgOttShZ8mDZcee8oTih1KNsnri6tgOmteoCaJDpapE+6TZHb8NUL9hlLxyuE71CR5/saYTC9Hk3Rvr9XOz7AyNqTalheEWrgeqDwa40vcnFjMHyf+HY67KNd5TvnUtunjZ3pHdMZGk+Plq81qvxl5zq1MsIhd0HgKu/GxTT4TEdYfLB0X/PgBzOJps+dFfWuBYvN3t758MDqieKBoF5yqRqNI63ziTG9dEiJ8hAz/ekHY+6EGpAZdJCzOFA4FJrJ0XnYr8NYG+4b2GyEBZepfKOaufyeboG5vxCauzE1naw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=hyHJ9UrjBQ7gwZCwe/OSvPeZMfOQZlFyIt31LMbntNA=;
 b=zJof/TGNWdknLUlzJi0l66SEI8XM1MaN9GXsapVnY85nQQeTyiLYc/c9n7vomxptg4TnuDS+QsBIfGdVbgYFELaCEyz+SzPTiZ5XDwSskd8PMVUYmfsMBKEjCSYh04rLBaVjZ/zCvbS3oZrr9TymdSlT+Pd5Vo/8yCIcY/4/uqdscYnQWQUAwCBvxcGErgc9183p78CAagQNI6S3x6l7v7REkDKWHlhW/71pjtCRjQ6Go7+5JxcEcmHZ+QW6HYUvB2W7qvIuIUNoqSmCJ5VZzzJbTmg2zHZrSCnrDVMUQleydhV0qFni/zoCI1GQ4DDWgJsiGHOIw3//zO85dP/dfg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by DS0PR11MB8050.namprd11.prod.outlook.com (2603:10b6:8:117::5) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.779.8; Wed, 30 Dec
 2026 09:04:00 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%7]) with mapi id 15.21.0779.004; Wed, 30 Dec 2026
 09:04:00 +0000
Date: Wed, 30 Dec 2026 10:03:56 +0100
From: Piotr =?utf-8?Q?Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
To: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
CC: <intel-xe@lists.freedesktop.org>, =?utf-8?Q?Micha=C5=82?= Winiarski
 <michal.winiarski@intel.com>, Daniele Ceraolo Spurio
 <daniele.ceraolospurio@intel.com>
Subject: Re: [RFC v3 05/11] drm/xe/guc: Request GuC log snapshots from VFs
Message-ID: <20261230090356.4khxpnyzplma77lq@intel.com>
References: <20261229112745.3342836-13-satyanarayana.k.v.p@intel.com>
 <20261229112745.3342836-18-satyanarayana.k.v.p@intel.com>
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <20261229112745.3342836-18-satyanarayana.k.v.p@intel.com>
X-ClientProxiedBy: DB9PR06CA0023.eurprd06.prod.outlook.com
 (2603:10a6:10:1db::28) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|DS0PR11MB8050:EE_
X-MS-Office365-Filtering-Correlation-Id: fc7734ef-7e55-458c-ae23-08df6653d7cf
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|261223233116899003|22082099003|18002099003|10067099003|261022075727099003|261022105027099003|261026121527099003|261028144727099003|261026140227099003|261021121427099003|261021123027099003|261102123227099003|261009223027099003|6133799003|11063799006|4143699003|56012099006|3023799007;
X-Microsoft-Antispam-Message-Info: xIOK126ztco2GzUxI/dRphGnEZG/q2ffdEGuTpNoRNZ+3diSrRefYcswEKi840htKGBGNytxOeKl9h8E6AIJ/KOhfbrtLNVte60ubrsP2HCcJ2C9sJArI4l0D0NQ6h4yRI5mL/fsBt7oio8czmZY274FEZAPc/SS4FkS/GUJNX162SCJ/DKbTkXD1gtKNuinL7C2wVzO3y9NoYvGbPKmdKhslfi6jBFTMCPjFURjJDCu6j6a7u8Ye2QJqgIWyUwVkavcr6/O85EgGdh7RkLSQ2xFqw7k3FOJpIGt0MjMttqu6kYdD2krP+Wv0Gjf+i2hc0vDIxdbiAFt/5UNkUSCJ8jX1J+xvsdJDGU32gDMwEC0bCxwqkUMBiFigxLxOdIe8eZrfWxUTal26+B4uC0D4QmYCrs9UuFWmLhrZW5NDKPmRPQr0kxo7r+kORQTV+vCDQ36m62HBkwkEJwjS0AtWWZRiPQR6A6CrEHjg4BfwZt7GdV08wSKDhL/y/XkRGdZ8uQKRhERy+jUAj19ElfrRlCT5CGnodwYRFJt3rj/KLNdmH2YcO3MBmFUzO/qV/HoOWXJhnanP12HEWANXUx1oOxk44N+hCyqACwZAzlGXbWMIKke6OzP2R/T4T3iut0ydWQNGEFoH7A5EbSW0dq9zGpFnQtGLivkL+ENDbCSD/k=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(261223233116899003)(22082099003)(18002099003)(10067099003)(261022075727099003)(261022105027099003)(261026121527099003)(261028144727099003)(261026140227099003)(261021121427099003)(261021123027099003)(261102123227099003)(261009223027099003)(6133799003)(11063799006)(4143699003)(56012099006)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?MlZobFo3ZFVnb2V2MEFacTNFU3V0cWcwQlNqN2RyNVR1SXNvY29rc3lhcEpK?=
 =?utf-8?B?UFIvNm8vNitzOThRYVhKWWpzUUpGN2FDWkZpQzROdEhUTXYrMHovS29FV0dT?=
 =?utf-8?B?cmE2YTd0TFhER3pySFlHSVMxSHdNajhRRE50ZUs1TUxwMGNuVUJRV0VsTUVT?=
 =?utf-8?B?RVRwQkxyMVZQekNzTGI2UmRMSWxWK3Z2WHJOMXdBYmxBTWxTZW5EazRXTzdn?=
 =?utf-8?B?ZE9ybW9qSmlkazBTUVhqRGVxREhLMmswMmNCZDdCekdnU2ZJcjZpZmFKSjBS?=
 =?utf-8?B?VllBNFd4eVkvL1BoY2xsb0hYaTQwVnYrK2wvZGVZOEFsZTR5OFJidXd5MHpU?=
 =?utf-8?B?TmJNZGhUbXR5WDZ2MHNqeXZRbXlGeWFSSENIRlVJTDBhVmdYSi80a2lzM1F0?=
 =?utf-8?B?bFV2bkFSSFJWc0QzUXVPazFTTXdyeFhmMW0yakhtRW95RldpdDh6NzF5dlBT?=
 =?utf-8?B?UGFmMGFQWU0zdmZkWmdXcmpKZnVacVRrcERhM2t6UDVwWUoxVlhMazdBZjRz?=
 =?utf-8?B?cW1kT2x2YWo5NThkZm8wa3MvbVVUMkZranl5NlJ1dUlTa01EZk9Lb2RSak55?=
 =?utf-8?B?SWwyZ01CbjU0Z0V2bGd3Z21QSEtRSmpRTUJoMitvMWorNnBqWmtxMTBxTk1a?=
 =?utf-8?B?VnpFOHRzazc0SzZhcEs1UTYvU08veHF0R2oydnhhWEQ3a1ZHb1RMQjhsUlAr?=
 =?utf-8?B?TVU3ekIxQXFTTUpKYk55bEU0VnF1YTdqbFRVdnZQWnpCQkkwaGE3YjBpZkYx?=
 =?utf-8?B?RUFCMVFpa3M3S3RQOVh4TTJCMTNhaTdQNWNwTGFpZG5SOTIrQnkxWm9NaTFR?=
 =?utf-8?B?SjhPSk9mdm81R2thR1lGdGxOWUc4ZU94VzlxV3MwZTVoR3VVYUVGc2grRWs0?=
 =?utf-8?B?a203SXdTM25oU0NLMlI5ay9sWEhyRDFFdUdmdXEwWEpaeDV2elBxdXNpRjlJ?=
 =?utf-8?B?SmQrUTkvS0pGdW4zamp5NnlmeUxVMUVob1RsT05hTVlmUEVKMmhJVmZqdWIv?=
 =?utf-8?B?TFdIQjRWS014T2Fybm9rNWozTnRWQ0xMTDMrbEk1RXRXdzZkZUFPWFo0cFZs?=
 =?utf-8?B?MVE3VWNPSFlnMTNIamtWZHpvTlRmUmsrV3psaVBCZ2Nsaktyc3F6c1Z4R3JZ?=
 =?utf-8?B?dksyY1RjaGM5SWRvcCszT3gyLzNqbmdQU2xETFlaMW5haEZKTVRwVzl0OVdp?=
 =?utf-8?B?UEpzTHBNQUhscnV5V1VZZUN0UEMxU0xLZ09zd0J5eHg3c25Nbm9mQjFCeWhy?=
 =?utf-8?B?L2VvTXFaQUlWN0VyL2VYUGtDckxDMEo4RmdIMmV2Sk1hdEY5OXpvc1h3Y0x4?=
 =?utf-8?B?Q2Uzd2Fjd2E5MEFVclJCYmo2ZGMzWXBQczVXTUhYMEFwb1RFaVlOSEFaY3Jh?=
 =?utf-8?B?MXBQUjVPU3Z2SjZUZmFoSmVNcUpYRWNDbVk5VUJlaDNZVEJPeEh3QWc4ZUti?=
 =?utf-8?B?Q3lnMzhqSjVrallJOXFpdzNpYmVpOWVDTGYzQ1Q3cFRBeGxwU0o5ck9aeERJ?=
 =?utf-8?B?ZHFjSDRlcCtlM1o4WGRjalB6U1h6cVpBNlZtYTdyZ0llNlF4a3d1UUxFeUd5?=
 =?utf-8?B?OVpzdVo4Wk5WRUs4MzN1V3ZQbHZpcUNxQUtueG0wVXVKUmpwcFk3cU1ZOGV2?=
 =?utf-8?B?cVp1OUVYb3pTTkpuT0JMMFBLNGN4cTlKMSs0V1BwNmVZZmwxTFJYbVh2a2lt?=
 =?utf-8?B?dmVpMUhFT0VzN0k1OEpRN0x5WDh5S0R6YmRQMlg0WnFLNnc2ejF0OWE2Ky84?=
 =?utf-8?B?ZzRRQnBaQnVhQXNLa3ZaKzBXWXczbUhvL0N4aHlTRkZobnU5YjBzditpVlpY?=
 =?utf-8?B?S1RUYnFIaTB0cTRPaTl3RmN3aWxHcGVOcnp2VmNaRFZFdjlFUlB1L1dVQnQv?=
 =?utf-8?B?dUM2NktHTmVGRzY2WGZXME9MYkVkZkNtSng4aXF6WHJTQVpCUTdRWUhUa2pm?=
 =?utf-8?B?M0xIN1EreTVvS0dGNFNCUWZpSitLMVlOei9UUzJsY0h6QVdDTTQ5eWlRMHgy?=
 =?utf-8?B?bWZxWmZoOXZ2R2JiNDFFMno4NGR0T051aVJsTGtqcWlEQjdQY25meFRhQStO?=
 =?utf-8?B?UGlNcWtiZUpoR1hCNmVuNDd6ZmszaFBYakJmWjFzVnRKbkpaMzk3T3FlVUNC?=
 =?utf-8?B?a3J1YXNqZDE4MmZpelArdmpqZCswWlJXdHZlOUo4YmlpUGdrT2NlSHVRQU0r?=
 =?utf-8?B?anAyL3JkQjA3MENWUTZYcG5tdXQydm9wZHQ3N1BxcnN2TWpKU25WdzN1M0hU?=
 =?utf-8?B?Ny9wYXpZQ1RvMkJmQ25BWDRja0NRdjNHL0w3c1d6aVhCUHc0RXBsVFh4Q0Y4?=
 =?utf-8?B?am9VZkFORWNwdFBvL20xSXRGWGpwYXk4QjJqY3cyMFFUeDVSWmFRSHduOGdq?=
 =?utf-8?Q?1hoWdHO3qxOGjYrg=3D?=
X-Exchange-RoutingPolicyChecked: oXKdIxGJzQTHjf3BEkmffANOMmKLfmkU+SH2AO55ttGulV7U1LVdyEXUJneZcAlU79vrcH0PIuzfWhheLZNwYLYbxX4rWfBRaV+otwhEOObZ4nb+PVe9+Qz4IB1IsuaSmy8BiNsZFyLlNeoX5i2C9G9DB+xksXlV7xf2/MB85J86uVvxpCWoHkI1bqQkyKdvQhJSvxLBw+rgTHG0WGt+SXPQGrYIdnc3JsLROX5rn5d6ZvY09fwT9v1LQ64fH9tGXvp2ZuBqFe1oWJDWCoAGzvBwtYgF1NeFsodrV2QS0TAJwtRk6ELt0kys3Y2lOLQgtnAEbVfzP7BiGHumRC3rsw==
X-MS-Exchange-CrossTenant-Network-Message-Id: fc7734ef-7e55-458c-ae23-08df6653d7cf
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 30 Dec 2026 09:04:00.1459 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: K+vYGkC7sLnqIr+UPsvAJlKUjH6xQ1VrFB3ZYykoC7vmJ+Sizzd81crYxNrdd0TGHi5BtcobewyIX8yk7itOSZf976+1PqXNOV1inuwWTvw=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB8050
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

Satyanarayana K V P <satyanarayana.k.v.p@intel.com> wrote on wto [2026-gru-29 16:57:51 +0530]:
> Expose guc_log debugfs option for VF as well as GuC log can be captured
> from VF now. Guc log can be captured either by using CTB or by using MMIO
> when CTB is unavailable. Since we need to wait for GuC's response, there
> is a timeout of 2 seconds both in case of CTB and MMIO.
> 
> Signed-off-by: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
> Cc: Piotr Piórkowski <piotr.piorkowski@intel.com>
> Cc: Michał Winiarski <michal.winiarski@intel.com>
> Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
> ---
> V2 -> V3:
> - Fixed review comments (Daniele & Sashiko).
> 
> V1 -> V2:
> - Use the same guc_log option for both PF and VF (Daniele)
> ---
>  drivers/gpu/drm/xe/xe_guc_ct.c        |   3 +
>  drivers/gpu/drm/xe/xe_guc_debugfs.c   |   5 +-
>  drivers/gpu/drm/xe/xe_guc_log.c       | 207 +++++++++++++++++++++++++-
>  drivers/gpu/drm/xe/xe_guc_log.h       |   4 +-
>  drivers/gpu/drm/xe/xe_guc_log_types.h |   6 +
>  5 files changed, 217 insertions(+), 8 deletions(-)
> 
> diff --git a/drivers/gpu/drm/xe/xe_guc_ct.c b/drivers/gpu/drm/xe/xe_guc_ct.c
> index 121955ac4abf..7b0f49cc4229 100644
> --- a/drivers/gpu/drm/xe/xe_guc_ct.c
> +++ b/drivers/gpu/drm/xe/xe_guc_ct.c
> @@ -1891,6 +1891,9 @@ static int process_g2h_msg(struct xe_guc_ct *ct, u32 *msg, u32 len)
>  	case GUC_ACTION_GUC2PF_ADVERSE_EVENT:
>  		ret = xe_gt_sriov_pf_monitor_process_guc2pf(gt, hxg, hxg_len);
>  		break;
> +	case GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY:
> +		ret = xe_guc_log_vf_handler(&guc->log, payload, adj_len);
> +		break;
>  	case XE_GUC_ACTION_NOTIFY_CRASH_DUMP_POSTED:
>  		guc_handle_crash_dump_msg(ct);
>  		break;
> diff --git a/drivers/gpu/drm/xe/xe_guc_debugfs.c b/drivers/gpu/drm/xe/xe_guc_debugfs.c
> index 2f23119686d4..cf87ef6af748 100644
> --- a/drivers/gpu/drm/xe/xe_guc_debugfs.c
> +++ b/drivers/gpu/drm/xe/xe_guc_debugfs.c
> @@ -76,8 +76,7 @@ static int guc_debugfs_show(struct seq_file *m, void *data)
>  
>  static int guc_log(struct xe_guc *guc, struct drm_printer *p)
>  {
> -	xe_guc_log_print(&guc->log, p);
> -	return 0;
> +	return xe_guc_log_print(&guc->log, p);
>  }
>  
>  static int guc_log_lfd(struct xe_guc *guc, struct drm_printer *p)
> @@ -112,6 +111,7 @@ static int guc_pc(struct xe_guc *guc, struct drm_printer *p)
>  static const struct drm_info_list vf_safe_debugfs_list[] = {
>  	{ "guc_info", .show = guc_debugfs_show, .data = xe_guc_print_info },
>  	{ "guc_ctb", .show = guc_debugfs_show, .data = guc_ctb },
> +	{ "guc_log", .show = guc_debugfs_show, .data = guc_log },
>  };
>  
>  /* For GuC debugfs files that require the SLPC support */
> @@ -121,7 +121,6 @@ static const struct drm_info_list slpc_debugfs_list[] = {
>  
>  /* everything else should be added here */
>  static const struct drm_info_list pf_only_debugfs_list[] = {
> -	{ "guc_log", .show = guc_debugfs_show, .data = guc_log },
>  	{ "guc_log_lfd", .show = guc_debugfs_show, .data = guc_log_lfd },
>  	{ "guc_log_dmesg", .show = guc_debugfs_show, .data = guc_log_dmesg },
>  };
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.c b/drivers/gpu/drm/xe/xe_guc_log.c
> index 8bff2db9380e..b308c45c947e 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.c
> +++ b/drivers/gpu/drm/xe/xe_guc_log.c
> @@ -15,6 +15,7 @@
>  #include <linux/utsname.h>
>  #include <drm/drm_managed.h>
>  
> +#include "abi/guc_actions_sriov_abi.h"
>  #include "abi/guc_lfd_abi.h"
>  #include "regs/xe_guc_regs.h"
>  #include "xe_bo.h"
> @@ -24,6 +25,7 @@
>  #include "xe_gt_sriov_printk.h"
>  #include "xe_gt_types.h"
>  #include "xe_guc.h"
> +#include "xe_guc_ct.h"
>  #include "xe_map.h"
>  #include "xe_mmio.h"
>  #include "xe_module.h"
> @@ -206,11 +208,26 @@ struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log,
>  	struct xe_guc *guc = log_to_guc(log);
>  	struct xe_gt *gt = log_to_gt(log);
>  	size_t remain;
> -	int i;
> +	int i, err;
>  
>  	if (!log->bo)
>  		return NULL;
>  
> +	if (IS_SRIOV_VF(xe)) {
> +		/*
> +		 * We can't request log from GuC in atomic mode as we need to
> +		 * wait till GuC complestes the DMA of the GuC log for VFs.

typo: completes

> +		 */
> +		if (atomic)
> +			return NULL;
> +
> +		err = xe_guc_log_vf_request_snapshot(log);
> +		if (err) {
> +			xe_gt_err(gt, "Failed to capture VF GuC log with err %d\n", err);
> +			return NULL;
> +		}
> +	}
> +
>  	snapshot = xe_guc_log_snapshot_alloc(log, atomic);

It seem to me that the lock is released before we copy from log->bo. A second reader can
ask GuC for a new copy while we're still reading the buffer. IMO the lock
should cover both the request and the copy.


>  	if (!snapshot)
>  		return NULL;
> @@ -233,8 +250,15 @@ struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log,
>  
>  	snapshot->ktime = ktime_get_boottime_ns();
>  	snapshot->level = log->level;
> -	snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
> -	snapshot->ver_want = guc->fw.versions.wanted;
> +
> +	if (!IS_SRIOV_VF(xe)) {
> +		snapshot->ver_found = guc->fw.versions.found[XE_UC_FW_VER_RELEASE];
> +		snapshot->ver_want = guc->fw.versions.wanted;
> +	} else {
> +		snapshot->ver_found = gt->sriov.vf.guc_version;
> +		snapshot->ver_want = gt->sriov.vf.wanted_guc_version;

This is the VF ABI version (like 1.48), not the GuC FW version (like
70.85). But it is printed as "GuC version", and log tools expect the FW
version there. Can we print it with a different name, or not print it
on VF?

> +	}
> +
>  	snapshot->path = guc->fw.path;
>  
>  	return snapshot;
> @@ -797,22 +821,84 @@ void xe_guc_log_print_dmesg(struct xe_guc_log *log)
>  	drm_printf(&lp, "Done.\n");
>  }
>  
> +static size_t guc_log_vf_size(struct xe_guc_log *log)
> +{
> +	return xe_guc_log_vf_enabled(log) ? xe_bo_size(log->bo) : 0;
> +}
> +
> +static int guc_log_vf_print_buff_alloc(struct xe_guc_log *log, struct drm_printer *p)
> +{
> +	size_t size = guc_log_vf_size(log);
> +	struct seq_file *m;
> +	char *buf;
> +
> +	if (!IS_SRIOV_VF(log_to_xe(log)))
> +		return 0;
> +
> +	/*
> +	 * The GuC log for VF is supported only to print to a file. Printing to
> +	 * dmesg is not supported. So, return error if trying to capture GuC log
> +	 * to other than to a file.
> +	 */
> +	if (!size || p->printfn != __drm_printfn_seq_file) {
> +		drm_printf(p, "GuC log capture from VF is not supported\n");
> +		return -EOPNOTSUPP;
> +	}
> +
> +#if IS_ENABLED(CONFIG_DRM_XE_COMPRESS_DUMP)
> +	size = max(size, zstd_compress_bound(size));
> +#endif
> +	/* Account for 5:4 ASCII85 encoding expansion and log header lines */
> +	size = DIV_ROUND_UP(size, sizeof(u32)) * 5 + SZ_1K;
> +
> +	/*
> +	 * Check the remaining space before asking the GuC to copy the log.
> +	 * seq_file treats an exactly full buffer as overflow. Mark it as
> +	 * overflowed and return -EFBIG to skip capture on this pass rather
> +	 * than request a new snapshot each time seq_file grows the buffer.
> +	 */
> +	m = p->arg;
> +	if (seq_get_buf(m, &buf) <= size) {
> +		seq_commit(m, -1);

I don't really like this. Here we check what kind of printer we got,
then use it as a seq_file and change its buffer by hand. This is
debugfs stuff, and xe_guc_log.c should not know about it.
I understand why you do it: you don't want to ask GuC for a new copy
each time seq_file needs a bigger buffer. But can we move this to
xe_guc_debugfs.c? For example, a separate show() function for VF.

> +		return -EFBIG;
> +	}
> +
> +	return 0;
> +}
>  /**
>   * xe_guc_log_print - dump a copy of the GuC log to some useful location
>   * @log: GuC log structure
>   * @p: the printer object to output to
> + *
> + * Return: 0 on success, negative error code on failure.
>   */
> -void xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p)
> +int xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p)
>  {
>  	struct xe_guc_log_snapshot *snapshot;
>  	struct xe_gt *gt = log_to_gt(log);
> +	int err;
> +
> +	err = guc_log_vf_print_buff_alloc(log, p);
> +	if (err == -EOPNOTSUPP || err == -EFBIG) {
> +		/*
> +		 * Unsupported capture has already printed a message. On -EFBIG,
> +		 * return success so seq_file retries the overflowed buffer
> +		 * instead of passing the error to the reader.
> +		 */
> +		return 0;
> +	}
>  
>  	drm_printf(p, "**** GuC Log ****\n");
>  
>  	snapshot = xe_guc_log_snapshot_capture(log, false);
> +	if (!snapshot)
> +		drm_printf(p, "Failed to capture GuC log\n");
> +
>  	drm_printf(p, "CS reference clock: %u\n", gt->info.reference_clock);
>  	xe_guc_log_snapshot_print(snapshot, p, gt);
>  	xe_guc_log_snapshot_free(snapshot);
> +
> +	return err;
>  }
>  
>  /**
> @@ -877,10 +963,19 @@ int xe_guc_log_init(struct xe_guc_log *log)
>  	struct xe_tile *tile = gt_to_tile(gt);
>  	size_t size = xe_guc_log_size(log);
>  	struct xe_bo *bo;
> +	int err;
>  
>  	if (!size)
>  		return 0;
>  
> +	if (IS_SRIOV_VF(xe)) {
> +		err = drmm_mutex_init(&xe->drm, &log->vf_log_capture_lock);
> +		if (err)
> +			return err;
> +
> +		init_completion(&log->vf_log_ready);
> +	}
> +
>  	bo = xe_managed_bo_create_pin_map(xe, tile, size,
>  					  XE_BO_FLAG_SYSTEM |
>  					  XE_BO_FLAG_GGTT |
> @@ -953,6 +1048,110 @@ int xe_guc_log_vf_register(struct xe_guc_log *log)
>  	return xe_gt_sriov_vf_register_guc_log_buff(gt, xe_bo_ggtt_addr(bo));
>  }
>  
> +/**
> + * xe_guc_log_vf_handler - Handle GuC notifications for VF log messages
> + * @log: The log object.
> + * @msg: The message received from the GuC.
> + * @len: The length of the message.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len)
> +{
> +	xe_gt_assert(log_to_gt(log), IS_SRIOV_VF(log_to_xe(log)));
>
Please check len here (no payload expected, so -EPROTO if len != 0).

+
> +	if (xe_guc_log_vf_enabled(log))
> +		complete(&log->vf_log_ready);
> +
> +	return 0;
> +}
> +
> +static int guc_log_vf_request_snapshot_mmio_locked(struct xe_guc_log *log)
> +{
> +	struct xe_guc *guc = log_to_guc(log);
> +	struct xe_gt *gt = log_to_gt(log);
> +	int ret;
> +	u32 request[GUC_HXG_REQUEST_MSG_MIN_LEN] = {
> +		FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
> +		FIELD_PREP(GUC_HXG_MSG_0_TYPE,  GUC_HXG_TYPE_REQUEST) |
> +		FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
> +			   GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS_MMIO),
> +	};
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_dbg(gt, "Requesting GuC log using MMIO mode\n");
> +
> +	ret = xe_guc_mmio_send(guc, request, ARRAY_SIZE(request));
> +
> +	return ret > 0 ? -EPROTO : ret;
> +}
> +
> +#define GUC_LOG_VF_READY_TIMEOUT       (2 * HZ)
> +static int guc_log_vf_request_snapshot_ct_locked(struct xe_guc_log *log)
> +{
> +	struct xe_guc *guc = log_to_guc(log);
> +	struct xe_gt *gt = log_to_gt(log);
> +	int ret;
> +	u32 action[] = {
> +		GUC_ACTION_VF2GUC_REQUEST_GUC_LOGS,
> +	};
> +
> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
> +	xe_gt_dbg(gt, "Requesting GuC log using CTB mode\n");
> +
> +	reinit_completion(&log->vf_log_ready);
> +
> +	/*
> +	 * Send a CTB message to GuC to request the log snapshot and wait on
> +	 * the completion. Once GuC completes DMA copy, it will notify the VF with
> +	 * GUC_ACTION_GUC2VF_NOTIFY_GUC_LOG_READY notification. The completion will
> +	 * be signaled by the handler, which will signal that the log is ready to be
> +	 * processed.
> +	 */
> +	ret = xe_guc_ct_send_block(&guc->ct, action, ARRAY_SIZE(action));
> +	if (ret < 0) {
> +		xe_gt_err(gt, "Failed to request GuC log snapshot from GuC: %d\n", ret);
> +		return ret;
> +	}
> +
> +	ret = wait_for_completion_interruptible_timeout(&log->vf_log_ready,
> +							GUC_LOG_VF_READY_TIMEOUT);
> +	if (ret == -ERESTARTSYS) {
> +		xe_gt_warn(gt, "GuC log capture is interrupted!\n");
> +		return ret;

IIUC if the user hits Ctrl+C (or we time out), GuC still finishes the copy
and sends LOG_READY later. That late message can wake up the next
request before its data is ready. We need something like a "pending"
flag or a request counter. Also, Ctrl+C doesn't need a warning in dmesg.


> +	} else if (!ret) {
> +		xe_gt_err(gt, "Timed out waiting for GuC log capture!\n");
> +		return -ETIMEDOUT;
> +	}
> +	return 0;
> +}
> +
> +/**
> + * xe_guc_log_vf_request_snapshot - Request GuC log from the VF.
> + * @log: The log object.
> + *
> + * If CTB mode is enabled, it will use the CTB method; otherwise,
> + * it will use MMIO.
> + *
> + * Return: 0 on success, or a negative error code on failure.
> + */
> +int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log)
> +{
> +	struct xe_guc *guc = log_to_guc(log);
> +
> +	xe_gt_assert(guc_to_gt(guc), IS_SRIOV_VF(guc_to_xe(guc)));
> +
> +	if (!xe_guc_log_vf_enabled(log))
> +		return 0;
> +
> +	guard(mutex)(&log->vf_log_capture_lock);
> +
> +	if (xe_guc_ct_enabled(&guc->ct))
> +		return guc_log_vf_request_snapshot_ct_locked(log);
> +	else
> +		return guc_log_vf_request_snapshot_mmio_locked(log);

In MMIO mode we don't wait for LOG_READY at all, we just read the buffer
right after the MMIO reply, right?. Does GuC reply only after the copy is done?
If not, we may read a partial log.
Also, during migration recovery CT is off, so we go the MMIO way, but
the buffer isn't registered on the new GuC yet. What happens then?

Thanks,
Piotr

> +}
> +
>  #if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
>  #include "tests/xe_guc_log_kunit.c"
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_log.h b/drivers/gpu/drm/xe/xe_guc_log.h
> index 8d3d924b3429..51ccfa374910 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log.h
> @@ -56,7 +56,7 @@ struct xe_gt;
>  #define GUC_LOG_LEVEL_MAX GUC_VERBOSITY_TO_LOG_LEVEL(GUC_LOG_VERBOSITY_MAX)
>  
>  int xe_guc_log_init(struct xe_guc_log *log);
> -void xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p);
> +int xe_guc_log_print(struct xe_guc_log *log, struct drm_printer *p);
>  void xe_guc_log_print_lfd(struct xe_guc_log *log, struct drm_printer *p);
>  void xe_guc_log_print_dmesg(struct xe_guc_log *log);
>  struct xe_guc_log_snapshot *xe_guc_log_snapshot_capture(struct xe_guc_log *log, bool atomic);
> @@ -84,5 +84,7 @@ bool xe_guc_check_log_buf_overflow(struct xe_guc_log *log,
>  bool xe_guc_log_vf_enabled(struct xe_guc_log *log);
>  int xe_guc_log_vf_register(struct xe_guc_log *log);
>  size_t xe_guc_log_size(struct xe_guc_log *log);
> +int xe_guc_log_vf_handler(struct xe_guc_log *log, u32 *msg, u32 len);
> +int xe_guc_log_vf_request_snapshot(struct xe_guc_log *log);
>  
>  #endif
> diff --git a/drivers/gpu/drm/xe/xe_guc_log_types.h b/drivers/gpu/drm/xe/xe_guc_log_types.h
> index a38e9619c95d..cce96b35a7e0 100644
> --- a/drivers/gpu/drm/xe/xe_guc_log_types.h
> +++ b/drivers/gpu/drm/xe/xe_guc_log_types.h
> @@ -6,6 +6,8 @@
>  #ifndef _XE_GUC_LOG_TYPES_H_
>  #define _XE_GUC_LOG_TYPES_H_
>  
> +#include <linux/completion.h>
> +#include <linux/mutex.h>
>  #include <linux/types.h>
>  #include "abi/guc_log_abi.h"
>  
> @@ -72,6 +74,10 @@ struct xe_guc_log {
>  		u32 overflow;
>  		u32 flush;
>  	} stats[GUC_LOG_BUFFER_TYPE_MAX];
> +	/** @vf_log_capture_lock: serializes VF log requests. */
> +	struct mutex vf_log_capture_lock;
> +	/** @vf_log_ready: signalled when GuC notifies the VF that log is ready */
> +	struct completion vf_log_ready;
>  };
>  
>  #endif
> -- 
> 2.53.0
> 

-- 
