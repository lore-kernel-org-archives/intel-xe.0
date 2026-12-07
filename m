Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 308AA606A695
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:44 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Enp7kEeS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EDEAF10EEAC;
	Mon,  7 Dec 2026 14:37:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5ED5A10EEAC
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:37:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654253; x=1828190253;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=7W63/PI7qKWkGZWHiQGg6ob/l2EsBXbbty27JoDmqb4=;
 b=Enp7kEeS66PZEZmn8AzuopJWaya7WtEM9HLkwJm0xu+8cO+Z6BuxDik/
 y4jE8svYmBntSsdjyAKzPlP+rnmKlUsYXfwWdXmuhrqmVRd5MIqD0qz3J
 SSaQrbC000hNhmPHK4rqmdnZkmKK3P3bCzIe3o9jO2lLqDfdYHkTfRRah
 39E7iOP9KKc8i8ovOjWSQPtRB1mUoRyf3rNwIDpPPFh7wkcZI/skuW2Al
 97dg7POWKrui1gsAjo5PxYqWV8RvR79p8QZa8L7IIMZPA7qmYQVW6z7Ng
 3Yetdt+JC3FO3r2noFB9UULDNFhKsXxfkGfciPNc+Ko11XTkx8GUyiXFO Q==;
X-CSE-ConnectionGUID: 6PFE3fnGSt2VP9QadqyN8A==
X-CSE-MsgGUID: YzK5UKU3Tjihw17XkASj2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5469843"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5469843"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
 by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:32 -0800
X-CSE-ConnectionGUID: IvcF7lVfQ9GEqpReeL2tag==
X-CSE-MsgGUID: Vlqz83GzQBWtSHKhUDG6jQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14576395"
Received: from orsmsx901.amr.corp.intel.com ([10.22.229.23])
 by orviesa003.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:32 -0800
Received: from ORSMSX903.amr.corp.intel.com (10.22.229.25) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:31 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 06:37:31 -0800
Received: from PH8PR06CU001.outbound.protection.outlook.com (40.107.209.53) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:30 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ei19ob/0fIA1Vt683fZ3kYvxxV2ppRvWVubw0g9pY8yOICxCpyOBM2NhAyaav5s8hV4/Vgi7g6SLzp5CQQXH16ngdtYlv0mHdY/dSWX8sAD/GItFs68k1URXlg6cQxUH6AAdlttk2P98k7jWTVTmJ3NZRz2MRjXeBUf8C9vTWO123H/bFhqk3DmGgH9ecq2HmM0Jumr+zy03mEzhBR8SpZWez5a9yVUqS16ZwEFejKjNuNHPVayJs/ZewNw82C9q5HdOgMebJcplVsREgU/qJJ/kW4pvmVedTZv2WLdm0NTXfe06mkP1mruuojJgWos4UrUOcmFnxECWFTMp5NjTRw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=7W63/PI7qKWkGZWHiQGg6ob/l2EsBXbbty27JoDmqb4=;
 b=BU3LcbOaJoTa+XwUJJkZCT8mmiCr0uGqBSrlchCQ3AA21h4/Q6nlq6FWljQtZGclCvhhRA1nEG0kFAj8jK2xO5LnMR2H80cOpNwDm+zkqYsO36wLuUBsbtDofOKJ3pP+9Lk+6DU+pODXMjuXPV9VLuWsflIxF2leSXCcrKcxkmeqXeZsgn9hQj9/uW32iO4xzySVLZ9wTpxwmwGf4s4KUmryIHMccUVSBt0P1QGDpSgwO/crmbTeXKAZjPQ9QOxhUpCPgNyCYWQk4fL5kPghBDF8r4e1zp/ifJLsMjoBmZhJBrzGY7D5R+IdUOZWEr6WBJNJxLa+a3sYCXlf/MGS5w==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SA2PR11MB4890.namprd11.prod.outlook.com (2603:10b6:806:117::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:37:18 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:37:18 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v5 3/8] drm/xe: Define VRAM regions and pools
Date: Mon,  7 Dec 2026 15:36:55 +0100
Message-Id: <20261207143700.833625-4-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207143700.833625-1-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0282.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SA2PR11MB4890:EE_
X-MS-Office365-Filtering-Correlation-Id: 93285ab3-1f36-4f0d-f5d7-08df546f986b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|22082099003|18002099003|261102123227099003|10067099003|56012099006|261026121527099003|261026140227099003|261022105027099003|261028144727099003|261021121427099003|261021123027099003|261009223027099003|5023799004|11063799006|6133799003|3023799007;
X-Microsoft-Antispam-Message-Info: KQIlwqyK+FZVfVlZZhrGucsx7fRm0XNgVtLuN76bU77bP3d8LKS1NHjHc1p+xSHzEJRmfcrhumWuk0wckjZMXb2bnK2mmXmtYm0xMavGCsuw6FwwvJkIEEGjEp+4G6sUOJVKXj4dKRBBEcvMYdIksBXoOOvte8pxhgAH6z1h6/qVzUddAIHmlCSbCgW4i0SBBEFbmlmD3thdM43lIquLAFQehqLrGqnE0YfQtrbcEqjX80rlsh8gdR42XVZoES3Z1v5muaKQOBWjxFs2+NcQ/nSRm/np3uOPslO4+4tAMd5l11Kgcms/4ahEnoITd5v1dB4wIh75ohQLxy1HOLK7kcLtDYsfwRKqJjCDKFymoF61f3B7OLo1DWXMrhy5FboNrOB2ESsv0ndhd/1nFyXzl4Ri2nGVVYxijiZh7JxPaCuNlaU5JU/uCi6hA/6De6q7ibC2+fqjcuXDwN9+mPHIut88t+3gMSdRgwtg3DI91d4tJO+jvZLrKQr4QuemGnqlfs5LfbtVPV9a8aQprX7JH7UVo0eeR4POBoMw7CSeUlZ9qk4Ws4i5yf6/p0npd0k8k1+PxjZQ4VcTPM4BXM201G1nHksxvf18yCW7caHHwP+1yAu441GkvQpU3zuCiPBALeT+++l7q+dGsmbHrQZL2USH2w2jfYZtezfFrGvQ7QY=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(22082099003)(18002099003)(261102123227099003)(10067099003)(56012099006)(261026121527099003)(261026140227099003)(261022105027099003)(261028144727099003)(261021121427099003)(261021123027099003)(261009223027099003)(5023799004)(11063799006)(6133799003)(3023799007);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?djhvY3ErSWtlNlg1U2pOb09kUFFFV2h3QVQ0Rmp2d0hmOWtIdEF6LzRKRTJY?=
 =?utf-8?B?UHVacURibDhUR0JPbnJsZ0FTbFJPdW4yZjV0cktWSVY2anl1VnZGZ1kxNWZY?=
 =?utf-8?B?UThldEhiZnlvZGQrZUxVMHhJLzRraE9UbWRMS3dnT0ZGQTVHUmVTSjM5cXdi?=
 =?utf-8?B?NWlobTdlNVBmOWlKVmpOV0ZXSVRUUklEVmp3cUFXVUtZNnNFaDZkenpQZno0?=
 =?utf-8?B?bzJBWGVveFlLM1FBWUQ1eGtTVVhQT3ZKc3hUUm90VE5nenJ5WHBNZlZzZnkz?=
 =?utf-8?B?SDN0cTNrdXhDZ0txbFpNMHVkZzRoM0QvZ2JpM1Qwcm1aSGdCbFJPN2F6UzVw?=
 =?utf-8?B?RDZ6K1g3QnJTajJkWTh6d1JUd3pOeTBXU3J0bUdWbEVPeUxsV0huNVA0NzVL?=
 =?utf-8?B?dVFzTjBrcVVGQWg2UmFmSWo5NW5lK1dBSDNhUnJ1SFk5K3FiT08xNUh3SFg4?=
 =?utf-8?B?RkFmcVRKTjBVaXlYcTRjNndqTC9hZE9SbkNuRys4Qm1jMzlxT0o4T2Z1b08z?=
 =?utf-8?B?aFNmWkJGL0tEOFlIa2FGTyszcEVCZWtQcCtKRUJVSGNiZTV3NUlBYlZoWmQv?=
 =?utf-8?B?aHByWERGYUNjaTZRTkxxMHg1emNqdWFpT2FZRWJkVUVvUXpqR1F5Q1RBQ1Fs?=
 =?utf-8?B?alJlUm9qZ2hSZXJwbjRnRjdtMzZjdHorTzJJZ3d6MjU3RUhyMkNOc3F0c1VK?=
 =?utf-8?B?MUZtejU4NnpLQXlQR3FWazhkTVRQcTFUN3BjcEFSSktUTStMV3cxVG50TjF4?=
 =?utf-8?B?cExYaHhGVVg3WWVndlZlQ2ZobTdMK0ZZYXdrS2Q3eGZKR2s0UkRSNkFRZENL?=
 =?utf-8?B?YktzSjFCWUJpUmNTMGVRWEVPVVJkcnlJbGU5UFJiZ2pwTDJKSGhkUWZuY2kr?=
 =?utf-8?B?NEE0ZkwrNE9hTm15SEJKSnhqMkY2d3hadThwTUZhYWZjeXdxbkpwTmFRZ1dE?=
 =?utf-8?B?YVNFUGgvWUZBOGdLQ0t0R3QwM2c5NmZMN1RnZjZXQjh5L2pWdFphd3h1bVRJ?=
 =?utf-8?B?UFN1eWhNSzVuVGRpcXZ1NnAxamNzLyt3M0x0UmhkN2t5RFY0aU5jekEwL09v?=
 =?utf-8?B?NCtrbFN6R0s5M3RQSW0xeEdFR3F0Ull5UG5lVFNXdDNqazBNd3h0WktUb050?=
 =?utf-8?B?ZHBKK1htNGh1d2VjaXFORVlCbTRaeEp3bnNjZDlXNms3dmhYTnBjRXU4TS9u?=
 =?utf-8?B?NGtzUUdNbWdWMHhsamxKbiswOUdBOVN6dlQxa1dCOWVVbzZ0dVZ4ekx2cnlY?=
 =?utf-8?B?RjhIUWorb3JKL3l4TGRndUx5eUpmN2Y5KzZBREkxbmJ5aHZ3RzR4enBhNlVz?=
 =?utf-8?B?WGwzSkpUVGw0V2lxVFZSemVwcG8xOWZtRlRkaGpQL3VCcFE0K01uTW9DY1pM?=
 =?utf-8?B?TEoyWkdIUytZZGFXaWZ6eE5PaEpQa2IwbkZSVnlVSlJCTFkrUURuWWt4aDgv?=
 =?utf-8?B?d2NTYlNuVDVnUXNaZkxFRGRPc3RoNmZvbGRlWmNpY2p1NGI3cXF6ZDduVngr?=
 =?utf-8?B?N2pNNlZpOEhpcEFtdVJZZHU5WlA1aWhHMkFDQUpBVkE5Z3VqajR2bjZjVUg3?=
 =?utf-8?B?YkhDa3lyVHJXZXZZdVh2MmU1VUwxejRkSzc3QzM5VlNFUlQ2UzVpWUNJbnov?=
 =?utf-8?B?OG1UU3lma2hTY3VBb1IxeitzcHVoZExMSjFLNmdVMUtjaDl1K3JIWDJ1UGJL?=
 =?utf-8?B?R0JQZWg3Zmt2b3VmcXlkaXFTZ04vWnRlZVJLZEQ3SnllSTc0bERZMEZJcTVy?=
 =?utf-8?B?dVJka3BZK1BMUVkrT3c2Q0l3UGpod2tpWU5GcXNsWGtUM1pjYTVOMG5tMzFQ?=
 =?utf-8?B?TDVWVFBDWmdsRmNzNmM2WENrVkZQZmUzN2EwUnpwaXZRN2ZXNnlJUWxZSTBI?=
 =?utf-8?B?bEI3ejJuNFlSZjUyN2daZmY4bVJ5K2ZNZTRrdjBYL3d1bUJYRUkxSFlKZG02?=
 =?utf-8?B?YkVFWSt5SUlGV2ZCVzYvQ0JiR0YvZVF4bkhCMGk3S3JXTEJvbXdnd3dOdk5Y?=
 =?utf-8?B?cXRSYit3YitRcnJUZWlGenUzNjMxUEk3NHVEZjUyVi92VGtKZHhva3pJTkNs?=
 =?utf-8?B?WW9OMzNlenlwTVFxZ1NmRVB4SUp4aWlqYXZBSzJVUG9vcjgvUXBUSlBpN29R?=
 =?utf-8?B?UzhoTDl5MDdoWnFmZXBhQnBhWkZKM1RDWG5WbjluRDlTM00xcXR2d3NUemla?=
 =?utf-8?B?c1c2M04wWjc3dC9GK0VPcEU5SVRFelUzdjM0QXJiZWVmcDVwZTg3cXdWU012?=
 =?utf-8?B?aXpSTFFmNmJWODhQWXdsUWkzalFDQWRTSlQ4NXJlT2FvTWxNU3NMdlljSjlJ?=
 =?utf-8?B?VmdEckFLSmdqaHBPSy8yRm5meWZLZ3hKZ2RWd3krTkxCdmxJSWI2aGRZLzJR?=
 =?utf-8?Q?6kSyhFQ1UqckvuYE=3D?=
X-Exchange-RoutingPolicyChecked: Ge99Wm/7SJVYLb+yD2pSUzeqwNtp2wdj33dASJbr4YQqX8FKb6oUThCiAf0EQqfzxk49wpqDTjYN+81z89abSF0tMMn6vVKy/UGoEsHdRjSKV6ka5/C294+u4Mu782Ny/9TRf4VFTmgy8BbMRmSjSpJsGFU4VBd8fng+3qLrsmTPbmiB+NkVi0Y455ICaOH2PPNFk+VjsNeHMR+OS00Knzz4rp/RP5hePhqbp5ELAH52JiN6WwiDofQdO/BrTQ79n+Ar5jNDN28eZm1O4Apkq+BLv7oG4oPPOCQd+CYA5SWGxil7hWCjguOcOwHCnxXogQYQ0xUqcg3rDWf+Ayt3fQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 93285ab3-1f36-4f0d-f5d7-08df546f986b
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:37:18.7061 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 1nOKTAK7Hqg82HRu7XFYC/HuZHIzHjuQzMEmilYuJCox+37kMvferHYIaosxa8R92GUeVIl5m24bGl9Awyhmk5ej7MdeX9OjYGiYGKqi92Y=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA2PR11MB4890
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

struct xe_vram_region currently describes both the physical VRAM range
(DPA, BAR mapping, TTM manager) and the target that BO allocation paths
ask for. Allocations carry no intended use, so there is no way to keep
part of a tile's VRAM for kernel-only allocations such as page tables
and LRCs, or for VRAM provisioned to VFs.

Add struct xe_vram_pool, a stateless allocation handle that ties an
intended use (general or kernel-only) to the region and manager zone
backing it. The split of a region stays in the manager zones only.

Also add enum xe_vram_binding to tell the device-level aggregate region
from the tile0 region, as both use id 0, and add a DOC section
describing how regions, zones and pools relate. Hook it up in xe_mm.rst.

v5:
 - Make the pool a small handle, drop the pool array from the region and
   keep the split in the manager zones only (Matthew Auld).
 - Reword the documentation (Matthew Auld).
 - Drop the claim that a pool can be backed by a region of its own, BO
   placement does not support that.
 - Include the DOC section in xe_mm.rst.

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 Documentation/gpu/xe/xe_mm.rst     |   6 ++
 drivers/gpu/drm/xe/xe_vram_types.h | 139 ++++++++++++++++++++++++++++-
 2 files changed, 144 insertions(+), 1 deletion(-)

diff --git a/Documentation/gpu/xe/xe_mm.rst b/Documentation/gpu/xe/xe_mm.rst
index 95864a4502dd9..0a1b83486d92f 100644
--- a/Documentation/gpu/xe/xe_mm.rst
+++ b/Documentation/gpu/xe/xe_mm.rst
@@ -22,6 +22,12 @@ GGTT Internal API
 .. kernel-doc:: drivers/gpu/drm/xe/xe_ggtt.c
    :internal:
 
+VRAM
+====
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_vram_types.h
+   :doc: VRAM regions, pools and zones
+
 Pagetable building
 ==================
 
diff --git a/drivers/gpu/drm/xe/xe_vram_types.h b/drivers/gpu/drm/xe/xe_vram_types.h
index 646e3c12ae9f7..4e64db4aedd7a 100644
--- a/drivers/gpu/drm/xe/xe_vram_types.h
+++ b/drivers/gpu/drm/xe/xe_vram_types.h
@@ -15,6 +15,141 @@
 struct xe_device;
 struct xe_migrate;
 
+/**
+ * enum xe_vram_binding - VRAM region binding types
+ * @XE_VRAM_BINDING_NONE: no binding assigned, default value of a zeroed region
+ * @XE_VRAM_BINDING_DEVICE: device-level region aggregating all tile VRAM regions
+ * @XE_VRAM_BINDING_TILE: VRAM region bound to a tile
+ */
+enum xe_vram_binding {
+	XE_VRAM_BINDING_NONE = 0,
+	XE_VRAM_BINDING_DEVICE,
+	XE_VRAM_BINDING_TILE,
+};
+
+/**
+ * enum xe_vram_pool_purpose - Intended use of a VRAM pool
+ * @XE_VRAM_POOL_GENERAL: general use, available to userspace
+ * @XE_VRAM_POOL_KERNEL: kernel only, never exposed to userspace
+ */
+enum xe_vram_pool_purpose {
+	XE_VRAM_POOL_GENERAL = 0,
+	XE_VRAM_POOL_KERNEL,
+};
+
+/**
+ * DOC: VRAM regions, pools and zones
+ *
+ * VRAM is described by three objects:
+ *
+ * - struct xe_vram_region: a physically contiguous range of VRAM with its
+ *   DPA range, BAR mapping and TTM resource manager.
+ * - struct xe_ttm_vram_mgr_zone: a non-overlapping part of a region, backed
+ *   by a separate buddy allocator.
+ * - struct xe_vram_pool: the handle used to allocate VRAM. It carries the
+ *   intended use (general or kernel-only) and points to the region and zone
+ *   backing it, so allocation paths never deal with regions or zones
+ *   directly.
+ *
+ * Regions
+ * -------
+ *
+ * A VRAM region is the physical representation of a piece of VRAM. It holds
+ * the hardware properties of that memory: its DPA range, the part mapped
+ * through the VRAM BAR and its usable size. It also owns the TTM placement
+ * and resource manager, so TTM sees every region as a separate memory type.
+ *
+ * Each tile has at least one VRAM region. A region is identified by the
+ * (binding, id) pair. For tile regions the id is the tile id, which the uAPI
+ * relies on.
+ *
+ * The device-level aggregate region only sums up the tile regions for
+ * reporting. It has no resource manager and no zones, and nothing is ever
+ * allocated from it::
+ *
+ *         xe_vram_region "device" (VRAM region id 0, binding DEVICE)
+ *         ,-------------------------------------------------------------.
+ *         | ttm:   unused, no resource manager                          |
+ *         | zones: none, nothing is allocated from this region          |
+ *         | size:  total VRAM of all tiles                              |
+ *         `-------------------------------------------------------------'
+ *
+ * Zones
+ * -----
+ *
+ * The VRAM manager of a region holds its zone layout. An allocation is
+ * always served by a single zone and never crosses a zone boundary.
+ *
+ * By default a tile region has a single zone, zones[0], spanning the whole
+ * usable range. zones[0] always backs the general pool. Before the manager
+ * is initialized, a dedicated zone can be carved out of the bottom of the
+ * region. It takes the next free index, and zones[0] is shrunk from the
+ * bottom by the same size.
+ *
+ * The VRAM BAR maps a region from its bottom, so on small BAR only the
+ * bottom of the region is CPU visible. A zone is a single range, and only
+ * zones[0] may cross the end of the CPU visible range. A dedicated zone
+ * therefore has to fit in the CPU visible range, leaving some of it to
+ * zones[0].
+ *
+ * Example of a region split for a CPU visible kernel pool and of a region
+ * with the default layout::
+ *
+ *         xe_vram_region "tile0" (VRAM region id 0, binding TILE)
+ *         ,-------------------------------------------------------------.
+ *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
+ *         | .---------------------------------------------------------. |
+ *         | |  zones[1]                 |  zones[0]                   | |
+ *         | |  offset 0                 |  offset zone_size           | |
+ *         | |  size   zone_size         |  size   usable - zone_size  | |
+ *         | |  own buddy allocator      |  own buddy allocator        | |
+ *         | `---------------------------------------------------------' |
+ *         `-------------------------------------------------------------'
+ *                  ^                               ^
+ *                  |                               |
+ *             kernel pool                     general pool
+ *
+ *         xe_vram_region "tile1" (VRAM region id 1, binding TILE)
+ *         ,-------------------------------------------------------------.
+ *         | ttm: struct xe_ttm_vram_mgr (one manager)                   |
+ *         | .---------------------------------------------------------. |
+ *         | |  zones[0]                                               | |
+ *         | |  offset 0                                               | |
+ *         | |  size   whole usable range                              | |
+ *         | |  own buddy allocator                                    | |
+ *         | `---------------------------------------------------------' |
+ *         `-------------------------------------------------------------'
+ *                                     ^
+ *                                     |
+ *                                general pool
+ *
+ * Pools
+ * -----
+ *
+ * BO placement takes the pools from the tile (&xe_tile.mem.vram and
+ * &xe_tile.mem.kernel_vram) and turns them into a TTM placement restricted
+ * to the pool's zone.
+ *
+ * A full zone never spills into another zone or another region, otherwise
+ * the reservation would be meaningless. Until a dedicated kernel zone is
+ * carved out, &xe_tile.mem.kernel_vram simply points to the general pool.
+ */
+
+/**
+ * struct xe_vram_pool - VRAM allocation handle
+ *
+ * Stateless handle tying an intended use to the VRAM region and zone that
+ * back it. See the DOC above.
+ */
+struct xe_vram_pool {
+	/** @region: VRAM region serving this pool */
+	struct xe_vram_region *region;
+	/** @zone: zone of the @region manager serving this pool */
+	struct xe_ttm_vram_mgr_zone *zone;
+	/** @purpose: what allocations from this pool are for */
+	enum xe_vram_pool_purpose purpose;
+};
+
 /**
  * struct xe_vram_region - memory region structure
  * This is used to describe a memory region in xe
@@ -26,9 +161,11 @@ struct xe_vram_region {
 	/**
 	 * @id: VRAM region instance id
 	 *
-	 * The value should be unique for VRAM region.
+	 * The pair (@binding, @id) must uniquely identify a VRAM region.
 	 */
 	u8 id;
+	/** @binding: VRAM region instance binding */
+	enum xe_vram_binding binding;
 	/** @io_start: IO start address of this VRAM instance */
 	resource_size_t io_start;
 	/**
-- 
2.34.1

