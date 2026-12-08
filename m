Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29FBB606A333
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 12:09:20 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=FG4lX9+1
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id E27C610FA28;
	Tue,  8 Dec 2026 12:09:14 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 607A910FA28
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 12:09:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796731750; x=1828267750;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=djtNNxtqogmYOqvoVB7Z3C2nUO4p6/ltMR0r7UU1DIY=;
 b=FG4lX9+1IsanVnmmjNTp21xZ0xfHgy1Ql+X+i9m0lrlmeg0Gk/msV0R0
 4SgsIrQ2urDrBReAWGZdNjr6rYGZSEPuJmJ5EwIb+cf9F4ZK/Sp4yEjrC
 vQ5ZnVSNtLNEuDkAjbnZDztoNICuL8HK9kEmL0PfaQqBB19iDTtrJgGhC
 b6QXnT3gzOD+kP24UfbmKItlzv7OhLh+0REevJvdW7cH8evS/oEDW9gWM
 z6Rpt3I99w1BtO3S3G6jElq5n4fvHRK3OZC4//b7uYez3tBBKt3OLJPUS
 CJTU3cJkUjF3I/8HRMfs0pROUpXZqn6XV6BYp/6E3NZAtuOLFMw+KQ+wU w==;
X-CSE-ConnectionGUID: e29y0YLxTM6Vrzkrm8zZKQ==
X-CSE-MsgGUID: pI+GYpGiQmetrG61sPKuPQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5692761"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5692761"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:09 -0800
X-CSE-ConnectionGUID: I/PVzFQ5T8C/bgBiwUCkjQ==
X-CSE-MsgGUID: 7yPyCejiQZSmRiAqPPNRRQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6437586"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 04:09:09 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:08:56 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 04:08:56 -0800
Received: from BYAPR05CU005.outbound.protection.outlook.com (52.101.85.61) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 04:08:55 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=i8B+1sTnymcmD2SyvpdGtuKq5FYznHTzM0+1UGFShzW6jqAdNQV+djynNBWxBjngvzUYsj5Got4pPR9PFnsvbqJwWn3fwCK27ggQ8MA/rr0mKjNP5MBPGiT2uc5xT4KquHC0mrAiuYuBg9xN02lugaI0pLRN4It5J+mJugIc5q1THRHsqfoy/YJlmo4f2T/hZF8LWr8OCWdyZUAsH0if6gm6rnNTqOKXiV7UWhccF987dWo3V19dC1m5pSLH78yIod9Xstz4Pmc/qm1muR/oe0GnKL/hA9u8U9ZIYY1xn/uh1nfEx8dK/DRVthV7I1vLpWRT48wEIKT1oqf/ldxmgg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=djtNNxtqogmYOqvoVB7Z3C2nUO4p6/ltMR0r7UU1DIY=;
 b=eZd1Ird4lTDDw15IOVeoMYNIxOmhESGltgp3pwADVs0exdkgfDTkj9rXOKB8Q73IwLSTIKaJfMhRwGOzSWflUH9E5Dl9YM0b1j+deNxkmFI1I3VGr0OdCWtpWkbBC5SSgLqVMoKhoqRSz4XQ512kspxl07b0aSXxoXCW0x22nn2WbfTkuSMC+l/1/U2s2IkevFrwLWFy6SQI7NJqBnJmtUoB0UdVhhc6ChlCOORN4Empkyglzw/dm2fXxIyWcdWRhINZRX2KPbSdvFLsUEtMdi0FCWHsqRcN0eJ4Vt2HQZLQMSth+JPo+wb9+9vgYZH8hSAoAL+lukJu4RFneNN0dg==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by PH0PR11MB5949.namprd11.prod.outlook.com (2603:10b6:510:144::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 12:08:52 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 12:08:52 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v6 1/8] drm/xe/ttm: Treat zero lpfn as unbounded in
 intersects/compatible
Date: Tue,  8 Dec 2026 13:08:31 +0100
Message-Id: <20261208120838.1094716-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
References: <20261208120838.1094716-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI5PEPF0000090C.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:808:1::92b) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|PH0PR11MB5949:EE_
X-MS-Office365-Filtering-Correlation-Id: 958458c8-587c-4fe5-89a9-08df552405f8
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|10067099003|261102123227099003|56012099006|261022105027099003|261026140227099003|261028144727099003|261009223027099003|261021121427099003|261021123027099003|11063799006;
X-Microsoft-Antispam-Message-Info: CNs/u0aMLQk/cIdGm3G8FD3lRfRGOxwxCh0aw2rztOt7CfGRqGrSN6uNE7/ZBgbudI1LudUVoOK06b/VY2TgEzv4GsxiGrcy6hjwzmds7UjPTUeOW3YWVpP+5ubdCrQHBNDLEuAjtPqa0YBH8b30gYEIPpnecaqXx266MsPlyJTAeXu2VzcMS9jDFcZ9kOTO+rtdPwmkOdWV1p5JbWbZwlhFmN9RXHLtuEABOP6MKZr0/VCT1SfZ6ZXBZUVia3uSt8ZqNCevSqIq6Tnq8zXI5RcIEp2Hh2WJIFe/0ne61yXHIzuN8NYWcHRU3HEq5Q8LWC3/djhC9bN6oxKx/sq7cvb+kLtVqW2I+XBkMLNU9VuhVj+oyiJtmMuprqHfxpM5ILiV2mgHtzf/+/b+V0Giz1ZiKDK+CPynBxlP1SEGXhiPGN4yq1YETBKpVKn6edolhMPJVMabiD5IZAw2mZhq7Ez5eJF/CmfARbtPqJhHz5UjTwupdYv4U07PhYIKpgP+M9mBx7+Zu5OcHhv7QRq16C80OxD2kRJlfQ1xZtc6gQLXkqMPk4+YRq5yy/xIYTfWYBToa0oAMisIBjpXrPnj/LgktJJ7KpWoxnE5soxoIkjjJ6lDJraGV+0idrfcVBw0qB/ZeV6s4RLDH1rVMDhsKMZlVPlWq76/cFV7UdVDNf0=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(10067099003)(261102123227099003)(56012099006)(261022105027099003)(261026140227099003)(261028144727099003)(261009223027099003)(261021121427099003)(261021123027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UFN6MlFuOUpzcHFYekxVeU5OUXNEUHRiVGJHZWJPSUU2MjlWd3pFbXpsamN4?=
 =?utf-8?B?VWRBM3pHQ2JDOGk1U25URUJMOTA2a2xMVGdQWDVVYmhaWUtpZ05rOFRKQ3pt?=
 =?utf-8?B?enlZRzViSDF3Y081MW93bXQ1aWZQOXBQN2lWWUpBQndxTnFSWS9EL1BIQVd4?=
 =?utf-8?B?VEsxcENtZGYyQm43aXRlc2xUWVpNZE5LbWJBTVdGVDRQTHlDZG1yUmR3NzB0?=
 =?utf-8?B?Y3NUeVBkUWNZU0VYVW9PT3pvQWVkOHUxREx5Uk1kTm1UVEhvend4VDZDbkh1?=
 =?utf-8?B?ZmxRdnZBbURZRzgvK2ZvUFU3ZURGYWRxZ2tJMkxDbE9OY0VoOGYyWE8zcUNN?=
 =?utf-8?B?YTZFVUR5S0JUWm9oUXJTNEtGSklOUzJpbHRhRXNvY1lNeWlic2VscU5Ib1FM?=
 =?utf-8?B?UTNqZllHa0tXeGxxRDJsMSthYXNXS3pyWXRQU2tIMWozR3ZHRlhwTFZwaXBx?=
 =?utf-8?B?QzNYSHR2RWl1SVlLdEI2VWFGQVErNFdZNVk2azRZa0w5OHo5VFh6bHFqVXNZ?=
 =?utf-8?B?Z2R2UTVBaE8xRXZTTjZ1Wk44L1BqRzBWcTcwbTRXZjBUc3pHcmM2RnVrM3pp?=
 =?utf-8?B?NUVNSDVQbEF2TDROdFBObHAvNW5Gcld1VS9aeFFBc1JZcmt6d0hvRUJxVEFh?=
 =?utf-8?B?UjJ4bjh6SnlMZ0dBQlM0bEJZNFJkS3h0djhQM2g1WGJmcVdpOFpkOFhWY1RR?=
 =?utf-8?B?Z0dlbEl3M3B2cVdiWnl2N2pCWDBuRzY2UGU2K0prOHpNM08wNEliV3FXWjZO?=
 =?utf-8?B?SHY0M0RodnlyNFZscWFjWG81S3B4Y3RRQTJpd3N2eTZDR3FOUTdReHhxRmJ0?=
 =?utf-8?B?aU45N0NxV211SW0ybEtuM2xnMWNjZFpUY3d0clFVUkptYkFKS1pucHFLaUlK?=
 =?utf-8?B?YUFCNjNNM3NVQmsrVi9pVVVnRjBSUmdpTnFMUWJ2YkdnNHA4azgwWWFkT2Rm?=
 =?utf-8?B?N1h3dldENmsxaWNkYndKZ2ZSVkFHMzgzb2lZYUxtUENpMlBSL3grOXBHd2VM?=
 =?utf-8?B?WkpKeVVPT1BDL09DaDY1SXBId29HdTd1WXFqbTBtd3E0aUJOMnlXVUVDRUE2?=
 =?utf-8?B?Y1NkVXk4ZUJBdzlpZGE2QVRzRXoyVzVuc3FkZVNGNXp0NEp5MFM5WG1yQzRQ?=
 =?utf-8?B?ZnpLdHJrTElSZlFmY2VNeGVhWGc3bDhKSWNUL3FlenJjTElNSGR5Mlh1NFZw?=
 =?utf-8?B?bGhrSGJuU2RiY2NJLzlQNWYyL0x5Ni9VWU1FczZKRkFOVnZrRFhQQU5BS05L?=
 =?utf-8?B?clZCWERueUdsYmNCaStXRE5yY0xGOXh3TS9BNEpYcVZmbDc0SUV4Qm9pZ0tG?=
 =?utf-8?B?U0VzSUwvS25MRHZkZXZyQ0kxeEc2MXhLa0Q3a0tzZGpSRDhHL0pocXdydytk?=
 =?utf-8?B?dk1rRnQwT24yNkVKUVRkZ0lHVURhTmp2bHJLb2h2TEU1dGhVZEVKUzJ1L1FE?=
 =?utf-8?B?bnFoNE5jSExNeVh3WEZlWGdZU2dkY0ttcjA1WnlKS2RjYU5CVUVnUkorSTdq?=
 =?utf-8?B?bElXaDdyV0ZVdEZMWDI4SFN6OWRpRVBIV0tZUEE4L1p0MWtrV1ZEUVlqaVBa?=
 =?utf-8?B?Ry9aZDJwWVpRUmhLOGtZYTJWRnJiV1Y0QWhsUkNkVlFIcmNUNy95ZVM3T01o?=
 =?utf-8?B?QkFhQldXNkUxdE84eDlCaVl3K0pLRENRVThhVVJySmZoOHRmTU1NOHBkcU81?=
 =?utf-8?B?dmExaWlCb2hmSHE3eEV3dE1IbDhNTFdDTnFrbnAyT2xxRHJJL1pKNUJLRjN0?=
 =?utf-8?B?L2ZLZE9seS9hM3Nxazl4Qk9zeTVDTldJZlJVdUIxKytwS1BDbENiQmRsUVdS?=
 =?utf-8?B?eHdOM2Z0WVFsQjBlMWk1aUVIZFFVdHlyR0FLQjlleEgvSTVzSktTZFNWTENi?=
 =?utf-8?B?Y2lpdmdaWStXM0ZnT0FiSHZ2eGxYcWNmS3NuRU9IOGhWdXIzcVc1ODUrSk1O?=
 =?utf-8?B?a01FNDJUdlBKUXRUM003MENRSTA1cHNqYzZXN0lnYUVTU3pIeXpab2ticDNM?=
 =?utf-8?B?eDYvUlJzTEh1ejRWOEFvWWNQK2ZXZ1RJS1pzSDV2ZnN2blREZm0wckhIVWlP?=
 =?utf-8?B?bkJxaHFmbzJEQ3h5OW1FWVVTTXZSMUhMYStqNGtnUXlFUlp0bmdseStQYVFv?=
 =?utf-8?B?djhuZ2lqbjVIR25BeW54QWQ4RUJJTEQxZDlkZHQwcERBbi9kbnp5Q1BtU1kv?=
 =?utf-8?B?T3BXR3gwZkJ0Znd6Z1ZDeXIxaVozZEkyeEk3Rnl3c29iei9yRW54aVkvSDFi?=
 =?utf-8?B?K3VnVDVvMDFFODgwZlpIL2s0REw0S3JIdnpMbS8zVkRKT1pEdEZ1YWFaLzlH?=
 =?utf-8?B?R0tvdXdNc0pYTXBubThyV1EzZkpFTC9icHJjb1ZrOHVMNi9nRnR3YWNzOEp4?=
 =?utf-8?Q?SSkSOpz2+/mINUr4=3D?=
X-Exchange-RoutingPolicyChecked: cu2QvDimFZV01aOqmXnEHLC1z6Z5D2DCEBimj8DXczTC1+rF0uG8XZaRSTPsruU03XCfQXRDlCKVGPv+KpmTST5AE7WKphy6xJZbmNUalDpSgpBEOFciF02LJllwh5aiarSOZIO3liRkNJoBEvR+1WafZXZU7c4R7rrTGHatA2ZP8VeDqBKzSUmKrce8yPPn7BHhvE99Q6NPKo8E7aA6RMRTfbt+gvKJVBfx+eeUPh5/nJ0y8jtLo75Qeii+lQxYFZun/BBHZ/e7Tx0bxJE2DzvPoV4aK7Kj6Vsd/M2T4cUmzZAoWuEYG1Wa9zvDqjIgrg+cCx1SXaNG48fXUlM5Ng==
X-MS-Exchange-CrossTenant-Network-Message-Id: 958458c8-587c-4fe5-89a9-08df552405f8
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 12:08:51.8764 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: GtzXpWd7EM3QrVfWi+8Mf7jjJfNg1H+NWo96gVKTD2fbEjXkWgfYx2tH+DukHi6DyvY2r67XeQdb2WKtDPq2vd0F4fRCaveBLcK54NpZ9Wc=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: PH0PR11MB5949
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

TTM defines a zero lpfn as no upper limit. xe_ttm_vram_mgr_new() already
follows that, but xe_ttm_vram_mgr_intersects() and
xe_ttm_vram_mgr_compatible() only special-case fpfn == 0 && lpfn == 0.
With a non-zero fpfn and a zero lpfn they compare the blocks against
lpfn == 0 literally, so intersects() never reports an overlap and
compatible() never reports a match.

Clamp a zero lpfn to the end of the manager before walking the blocks.

No current caller passes such a placement, so there is no functional
change.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c | 12 ++++++++++--
 1 file changed, 10 insertions(+), 2 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index c3d2bccaa695b..848bbc10d1e20 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -304,6 +304,7 @@ static bool xe_ttm_vram_mgr_intersects(struct ttm_resource_manager *man,
 		to_xe_ttm_vram_mgr_resource(res);
 	struct gpu_buddy *mm = &mgr->mm;
 	struct gpu_buddy_block *block;
+	unsigned long place_lpfn;
 
 	if (!place->fpfn && !place->lpfn)
 		return true;
@@ -311,13 +312,16 @@ static bool xe_ttm_vram_mgr_intersects(struct ttm_resource_manager *man,
 	if (!place->fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
 		return vres->used_visible_size > 0;
 
+	/* A zero lpfn means no upper limit */
+	place_lpfn = place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
+
 	list_for_each_entry(block, &vres->blocks, link) {
 		unsigned long fpfn =
 			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
 		unsigned long lpfn = fpfn +
 			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
 
-		if (place->fpfn < lpfn && place->lpfn > fpfn)
+		if (place->fpfn < lpfn && place_lpfn > fpfn)
 			return true;
 	}
 
@@ -334,6 +338,7 @@ static bool xe_ttm_vram_mgr_compatible(struct ttm_resource_manager *man,
 		to_xe_ttm_vram_mgr_resource(res);
 	struct gpu_buddy *mm = &mgr->mm;
 	struct gpu_buddy_block *block;
+	unsigned long place_lpfn;
 
 	if (!place->fpfn && !place->lpfn)
 		return true;
@@ -341,13 +346,16 @@ static bool xe_ttm_vram_mgr_compatible(struct ttm_resource_manager *man,
 	if (!place->fpfn && place->lpfn == mgr->visible_size >> PAGE_SHIFT)
 		return vres->used_visible_size == size;
 
+	/* A zero lpfn means no upper limit */
+	place_lpfn = place->lpfn ? place->lpfn : man->size >> PAGE_SHIFT;
+
 	list_for_each_entry(block, &vres->blocks, link) {
 		unsigned long fpfn =
 			gpu_buddy_block_offset(block) >> PAGE_SHIFT;
 		unsigned long lpfn = fpfn +
 			(gpu_buddy_block_size(mm, block) >> PAGE_SHIFT);
 
-		if (fpfn < place->fpfn || lpfn > place->lpfn)
+		if (fpfn < place->fpfn || lpfn > place_lpfn)
 			return false;
 	}
 
-- 
2.34.1

