Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 82468606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 23:19:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cBF0tB4K
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4225410E1AA;
	Thu,  3 Dec 2026 23:18:58 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C1D210EB69
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 23:18:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796339932; x=1827875932;
 h=from:to:cc:subject:date:message-id:
 content-transfer-encoding:mime-version;
 bh=T6s392+lUdhtdnUOpAbO5lJ36XnvXZhOj0uZO/zmSH8=;
 b=cBF0tB4KWTw1YlsMxi4HAyK4CWaWkV2MpF1xTbzysw8GqZW6cxLQz9zq
 0t/EuoeAuA5DDHPXg9vv8liyVtZyt6NmXLzrtKylGZeSWPDJi7shZgUGx
 D10sHEZRglPGkjkEvFOpsN1LRX6Vma9OGVbxfxJ67xqxsrBLQPyxpEKzV
 1TU3bQIdGWz8ysmo77YcvsiNXTElTciLgiyQgNlbd+LALbqQhKQ06bOZR
 SpdkhODc/QZA8mO64jLUU99eJg72gUjZf2Gw/urfDDggzNpkEjqcObZUK
 9LqN/cgN0m1s7PaGHl5vNLNnKEl7OZo71dnbNodyms51AV5bYcl1hqqHm g==;
X-CSE-ConnectionGUID: oE3Nbqq8TRSIg7Nfs3o3gQ==
X-CSE-MsgGUID: QUKVUKAGTVStuXgMumO5Yg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5419982"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5419982"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:18:51 -0800
X-CSE-ConnectionGUID: 6KUmtZQaTIyjMuRpfOmOjg==
X-CSE-MsgGUID: kbeUfB3wTEGg8O4UC4rTUA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14307133"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa009.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 15:18:52 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:18:50 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 15:18:50 -0800
Received: from MW6PR02CU001.outbound.protection.outlook.com (52.101.48.55) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 15:18:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=bjMWVaac0HrLg5nwwon4SHCNEkVw9x+jACVrVu34xc1RQ9SFmZP9v9+coHIa2xGVMBvMuZrgRV2WDWvIUpnmEcLUnI4ruEPj7vxdq0kooolbYOT7EUxtSg4N5/WgEDbNVirKLP2Ug6DwtdXLzrv5VZFjqQ4XpLUXYPM4TbPGHwrpHWRe0Xs1KMCLh3AaucpEdYIoKB+uJmYDHPMqVSo28IT54sxTy6ACswTyoHjDZXl4ebhP/b05gcrmZV1+MnUx9ccQhrW3xAY++UCfdYZEXue0nFjFY5XOmLTZpyhGN0Lv+s+fXE0nWRw5fUF3PxfNGpbxQIGHzDT3RX38Nlf9sA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=T6s392+lUdhtdnUOpAbO5lJ36XnvXZhOj0uZO/zmSH8=;
 b=DNqf96KBB4BgDV/W900k7/L9e0q9ZjsSgwjnEuKYZNlDxeZwqV8VPXEXMeaDN/neO7xZM60MtbpcQRrXoIt6nPynkEuN+r6q+2nVuHKFNVJ3riQsOL7+gNf8ABcUf7PlNY/3P5Furov4OKojhSefy8A5OF2QwZu+dSkyheVVFD+nscX5yWBdDbsIR2G43WRbSpUbo6ALCrICAwfJwtXWEo5EqOPrJ9w7ZuE3bIhn3hMv7zFWU6CioevXRfQuRDJi6Q72cV042htBJMv+LdNUnwDCrohbJ/gkxJbsPC9TvO1KlFXX8t84o+izzvVkw7QqKX3BWsYp76kUTR4XAi0YDg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB5117.namprd11.prod.outlook.com (2603:10b6:a03:2d0::14)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.12; Thu, 3 Dec
 2026 23:18:46 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 23:18:46 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v3 0/5] Apply Wa_14028597154 to SR-IOV VF
Date: Fri,  4 Dec 2026 00:18:30 +0100
Message-Id: <20261203231835.437637-1-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: WA2PEPF000008C3.POLP291.PROD.OUTLOOK.COM
 (2603:10a6:1d8::692) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB5117:EE_
X-MS-Office365-Filtering-Correlation-Id: 425b5d78-a01f-4b35-5fc7-08df5193c7a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|1800799024|376014|23010399003|18002099003|10067099003|56012099006|260925021911599003|260925021311599003|260925022911599003|261026121527099003|261026140227099003|261022105027099003|261022075727099003|261028144727099003|261021123027099003|261021121427099003|261102123227099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: brHSyAK46qs5BrctFHE4eA7xENUl9iqNZWKoksNOz5G4vzCUpnc5IqCd6JEdI0wuCcIOrdudz8qLvYpiAf88FE2mDiNqMx/VCkXS11MIWGls+CBnjn0uvnJL/VhQlxnHv4iuinNlYpL0C9xgb0AUiLHTjbScznAo+MEmbVl+CUZT9b5wFl9/IDzQivC4dPnlU68YXT7Z2ia2fptjWJ4SQfHLlQPcEFwrD5mO+7dW0vQfM9WqjX50jmhO4qou3gQDN4iPhYn1yF+WBPmBtwRfKvzZozlaRyw2iFiMhKjY0pWXkQ+N5XEgqfF9ElVAGhOzT4ezQ8HAGK3Av9mOoe9jksIf2VVrwD5eMrltjxRhLjal64xPd45vsn+7kmfrHJqxdjZo/u7pYy6bw9ICiVirGp8DCRAt07NksvCRApLKSWWmtX5cTO1wweF461JKd7DiVkmQAAfLIrze16ywEXTWlE4kZEYC1+J+TCin8+V4R2WmoeFOMKaNBlxG0Q/5XPgT98/tnLWgsYRF1zmmT3X+HPm5PVudVSGudaDuUxZjft8TphY9RR5ZXyFAg0QtMOSLtX+DnCAalG1/zQXmIj6wMkOKUwnwjl4JEiGkmNiJUxtB+hifjt/zpkK6cIj7HawwnXOpOn9c6oClct/9oJ9xzP90t1XIV9q5AE2b/6BF1nU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(1800799024)(376014)(23010399003)(18002099003)(10067099003)(56012099006)(260925021911599003)(260925021311599003)(260925022911599003)(261026121527099003)(261026140227099003)(261022105027099003)(261022075727099003)(261028144727099003)(261021123027099003)(261021121427099003)(261102123227099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?dFBuQVY3S1ZjbldwSEQ3UHYwRDV3Y1JjRHFxUDNZVVZNTGRDRy9VbU1xYmkw?=
 =?utf-8?B?SUFVMVpqaVNOVU0xM2RFMzFQSCt2Sm83QS9JMjlRZHB3OFp4eUIvMWNTU01L?=
 =?utf-8?B?YXBSUnZpektDMDV6cnF0Uzh4RVJVZFNsVnprdDF6OGhHN1RaZDdWRVRXaFda?=
 =?utf-8?B?YXM1MlNMbmdWeWh2bEFMeUVxbzJ6Q05maHhIWEdHbWN5N0I4a1hDa0M1ZXZ4?=
 =?utf-8?B?Mmc1SDRCRlYrS2dXS3VSSlRKMVhvTm9MK2lOVGNxbWRTWnFvZnhad3hwakwy?=
 =?utf-8?B?L205WnBkWU1FYXplUWthSlFXUW03UUpVK1dxc0RhRlZScnNpVjg4SlZ2N1BR?=
 =?utf-8?B?SGVCMHl4U1BIZEJGS0VvcFVTNHpreTVxcjFiUWtLdThzVmNYWTY5TThkWHpl?=
 =?utf-8?B?bnczTmp4R1pHbEN4dENobUQxTzM4M3B1NUpINHN4WTVVU25EUXFkMlB0MHpu?=
 =?utf-8?B?eGFZM1lBUmZBMDFKVVR3Vkx2Sjl2OUN1NG51djBmVDlYajNtS2Y3VWFPV1Bz?=
 =?utf-8?B?UU5QUGx3Ty81a01nWFJtTFlWdExkWi9xNzdiQ21FOFBJNldKLyt6TFVmY0h6?=
 =?utf-8?B?VXYxczdtOGNOMHFzRkJweGlMM1ExdXhIeWY5cTZvSVNnOUVZbERJK0xWT3J1?=
 =?utf-8?B?QUlhbThoTHNPMEhkcWVTWUlWRTRWOHZzN2FaczlYU01RTkxSQ0RXWGZ4UU1K?=
 =?utf-8?B?d2lmeG5Xb0NrZU9jZDQwckZod2NDVUNvbEhRUXhtdG9JZlhod2xPdUdOWkVB?=
 =?utf-8?B?MnJ1SzNFbi9ZMnNUWi9FbHZTOTVqbk1MNDdybVZuMWlRTktvVDZXbTFPMkRE?=
 =?utf-8?B?WXo0ZXFoZzYxeTBWa20xdVJmelpoeGJKOGVBSVFYM1JVK0VFQUxmSGVGZUly?=
 =?utf-8?B?cDB4T04vR2YwajFEaDVlUHcyak8vK2xHSlNkSHZmdEFjRk1WWFh4eGJibGMx?=
 =?utf-8?B?YTVxTVczaDBxOUNIbnREYzByRW1ncytBTmRSbm9OSWcrcGZOT0RLWXN0WTVq?=
 =?utf-8?B?YjRTYnpRSGJGVnlva3QzQ3p4a3lxQ0IweEREYXh6QTAyWTBJMzVlcDVWZEFP?=
 =?utf-8?B?SDcyUDRjSDBhaTVNeWtodHprZEpVaU5hejRMUmlGbTZHVkJUK1NsaHRXSDVz?=
 =?utf-8?B?TmxOZUpPZmFxK3BWR1hzaTFMa0djcFdzbTV4UEpNYXRqY3pDamFxaU55ejBK?=
 =?utf-8?B?SC83WVIvWVVCaWhIaXNHK3BhZ0huY2dBWndoajFhOHBvdzFpUlVZSTVYRXRt?=
 =?utf-8?B?NXRnNXBFQnlOSU81dkdtanBPL2V6ajZUQzBicFZiSERxcFhnTGdySTJFWWZy?=
 =?utf-8?B?SXErZHV5NDhwcjhpWlF4bVViKy9NMFVuVlMyU1hwZFpQajlsZkZKb0FnMzcv?=
 =?utf-8?B?Sm9tSEY1RVBycXNBb29uUE91SWNVOEl0cnBZOWIzRWc2blhLdFVWcnlJbEcz?=
 =?utf-8?B?U1pRc0tGOEpiQzFtbS8rMVowZEpobkxlN2dYMEFWcHlEb0RsTEF6Y0VkM3ZT?=
 =?utf-8?B?T1ZLOHJ1MUZnMU8rcVpYaEV2cDJINWJxVGZhS2NZNVhkcGQ0SE1Wd1hxNXdo?=
 =?utf-8?B?Snk0bUVWeVBnaEJDdEJ1M204TFRHTXV6SUdrbFBtMXVHamdjU0xwTzFXQ0JP?=
 =?utf-8?B?QlJuM3NldFJ6SW1LWVdIQlhCbzlBRENVdmpCbmFmeGVrYnBmSjByRlFoRk1r?=
 =?utf-8?B?akozVERuL0xrdXdXRkJFMG1EN3BxL245aCtPcEw2VXBqK3krS0pPem9UdVhN?=
 =?utf-8?B?UGszK1d6V25aR2pjWWhxSUtOQ3J5MXpMQWZJM2s1Rms2bHNUdHFSZklNMVBv?=
 =?utf-8?B?eExEcXhNNStycEV3V2EvK3haZ2dCaWUvaXRiMDVZZFF5M25MOWw0b0gzRXFl?=
 =?utf-8?B?RDhCUC8wSm5xVHg1TFlKeWlyYnA2c3d1TWUyaHREUEY2K3FQdmJqZjlKK0Ns?=
 =?utf-8?B?QmFCM29aNHNYMDhzRnM5NXR3b3hWWCtBMXZTUnc0U3c5UkIzQVRUYWsyYkgx?=
 =?utf-8?B?Q1Q5S2JSNkFHOGJTaWNIQUxadnpDNk5tUEZTZWJTVDk4UTRwU0xOTzBBVis0?=
 =?utf-8?B?a0w1ZHU4N3lRc2RhUWFpcmhoM0FFaWZKeTNMTDJWTXdzYTd4SmpjNE5PWER0?=
 =?utf-8?B?MUpZYVNPQStSWWhUbGRZdkYrM3ZlS1VuN0lDRjAwYitwbDJJa05ySGMreXVv?=
 =?utf-8?B?QXE1NCtBWEtpcG0vb28ybnVjS3M4MVMrelpDcnc2Qmh0SndCRmlhYWNBbWUw?=
 =?utf-8?B?L2NpMUg3N3Z5SmZQOGkzV2ZGM3lUQVNQSVR6QXpWWUV1M2FsUGZIYnl5SGJi?=
 =?utf-8?B?YWhBK25xVklyOU01U1MxeXZ4cDFxTGN5K1ZnVzFidk8xYzlnNFhxNWlDOTVm?=
 =?utf-8?Q?lRIh9fxRgI4hqq1A=3D?=
X-Exchange-RoutingPolicyChecked: V+1G2c7G1bXtHNy4JUBktKRoPtiUJAYIsGh8iaelb4n1mWApo/BiZ8DftSrqndhtH/D1iXR3Jn+PNHIoI8HmfQ+V3wyO95TeoVgzIpsTH5sXzfl3WAI+pbK1JC7Kdem6cDI+D9lYWy3RRTgLXVuv5fdXfXcI45QXXUUkKb0gfL8IeQZBb98czgDXy66gqO3Le5nkM/1+Lk+VDfcW4V+Sx0xneMh0rM0i0/aRxHzV1MTR3w+8fVLCMkTbBxzoaTgupNi+avz5qZRV1P0c5ENo2S8Tt2wpcWU62KiAyKDAZRthN3f3KR+G0CThA4Xjm6SLDLz//IHFWk+QXZFsMnHSfg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 425b5d78-a01f-4b35-5fc7-08df5193c7a3
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 23:18:46.3764 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: eWf6V94WJnA1WnnyfpsBWZDRU3jC1GACg7Ns502Af8cBEFHGfi+acCpFh2flW4tSpd1ZclCLpuMhKzmym4ZP4NQSD8MPtfItR3vDs4DGvrs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB5117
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Wa_14028597154 requires the low-4MB GGTT PTE matching each 4MB chunk of
GGTT (addr >> 10), plus the following page, to be backed by a dummy page
of the function owning that chunk. The WA is currently applied only on
native, this series extends it to SR-IOV PF and VF.

Patch 1 makes the probe fail if multi-queue is disabled via configfs on
an SR-IOV PF. The GuC is shared with the VFs and the PF has to prepare
the VF resources needed by multi-queue, so multi-queue can only be
disabled after SR-IOV is disabled (sriov/max_vfs=0).

Patches 2-3 make the shareable GGTT allocations align the GGTT address
instead of the drm_mm offset, which differ by ggtt->start (the WOPCM
size), and add a KUnit test for it. This is needed to provision VF GGTT
ranges with an alignment that ggtt->start does not satisfy.

Patch 4 is the PF side. When the WA is active, VF GGTT ranges are
provisioned 4MB aligned, in whole 4MB chunks and of at least 8MB. The
matching low-4MB PTEs are assigned to the VF together with its range
and returned to the PF dummy page on release. The 4MB chunk below a VF
range is kept free of PF allocations.

Patch 5 is the VF side. The VF maps its own dummy page into the low-4MB
PTEs matching its GGTT range at probe, on resume and after migration,
verifies that the PTEs were written and fails the probe if they were not
or if the provisioned range can't be used with the WA.

v2 -> v3:
 - Replace "drm/xe: Don't allow disabling multi-queue on PF" with
   "drm/xe/vf: Don't use multi-queue if it is disabled in GuC". Instead
   of failing the PF probe, the VF queries the multi-queue status from
   the GuC and doesn't use multi-queue if the PF has disabled it.
 - Add xe_gt_disable_multi_queue() and use it for configfs too.
 - VF: don't fail the probe if Wa_14028597154 can't be applied, don't
   use multi-queue on the VF instead. This covers a GGTT range that is
   not 4MB aligned, starts below 4MB or is smaller than 8MB, low-4MB
   PTEs that are not writable, and the GuC part of the WA not being
   enabled by the PF (queried from the GuC).
 - VF: map the low-4MB PTEs before the scratch page is set up, so the
   scratch setup sees the final multi-queue state.
 - VF: wait for the GSM writes to land before reading back the low-4MB
   PTEs.
 - VF: log an error if the low-4MB PTEs can't be mapped after migration.
 - Move the VF GGTT range setup to a helper and reword comments and
   commit message (Tomasz)
v1 -> v2:
 - Fix build without CONFIG_PCI_IOV in the PF patch (CI)

Piotr Piórkowski (3):
  drm/xe/vf: Don't use multi-queue if it is disabled in GuC
  drm/xe/ggtt: Align shareable GGTT nodes by GGTT address
  drm/xe/tests: Test shareable GGTT alignment by GGTT address

Varun Gupta (2):
  drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV PF
  drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV VF

 drivers/gpu/drm/xe/tests/xe_ggtt_kunit.c   |  24 ++
 drivers/gpu/drm/xe/xe_ggtt.c               | 428 ++++++++++++++++++---
 drivers/gpu/drm/xe/xe_ggtt.h               |   3 +-
 drivers/gpu/drm/xe/xe_gt.h                 |  10 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c |  19 +-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.c        |  75 +++-
 drivers/gpu/drm/xe/xe_gt_sriov_vf.h        |   1 +
 drivers/gpu/drm/xe/xe_guc.c                |   2 +
 drivers/gpu/drm/xe/xe_pci.c                |   2 +-
 9 files changed, 515 insertions(+), 49 deletions(-)

-- 
2.34.1

