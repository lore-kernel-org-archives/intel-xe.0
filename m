Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2337F606A33D
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 16:22:55 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DOthAiTb
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id DFBC810FA96;
	Tue,  1 Dec 2026 16:22:49 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B7E6610FA97
 for <intel-xe@lists.freedesktop.org>; Tue,  1 Dec 2026 16:22:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796142163; x=1827678163;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=cIORwdmz7drW/OyQuW/bJpiBJKxILM/VrNZf+NMOgM0=;
 b=DOthAiTbVelvd/Hj5zTBxKb8b9WV8vxRV7Kx8Yn0fNdssBDMVp6K0bkY
 5cf4gq/wVs4Ii9e9ViLdSbP+EwO8FWJ9IyiOkyokNXlRhY/6gmYcDJfz/
 crXSMQDWsIG1rOLyqQE3HF/LRW5g2+MKYnCvEQFE21wbdOF4EVkVr6vAk
 lUQpXkdideAtHCT7LNlGuy3KvYkQ7sDJGDP+CxcOLDnlJGuIie01WMDEE
 xWWgKv6LLJl4+G8PfyRQMbWmzmVw3c1Q3hzrhBlBGwNqIFSczFtfdRLrs
 fAVW4rR8grslXVURVoXI8xKcPPsuL3WtQqlQJQWUWLTd0eKtmxWRMA5RN Q==;
X-CSE-ConnectionGUID: +4Sy6lE/QdGSAXTvKFIDkA==
X-CSE-MsgGUID: SfaMOTCtScuLK8lhtpv6yA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5128525"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5128525"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:43 -0800
X-CSE-ConnectionGUID: 2JtKceCXRoGd34eChOf/9Q==
X-CSE-MsgGUID: BxdOLubCT5W2HF1Sj1MWlg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; d="scan'208";a="13402465"
Received: from orsmsx902.amr.corp.intel.com ([10.22.229.24])
 by fmviesa005.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 01 Dec 2026 08:22:42 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX902.amr.corp.intel.com (10.22.229.24) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:41 -0800
Received: from ORSEDG903.ED.cps.intel.com (10.7.248.13) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 1 Dec 2026 08:22:41 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.36) by
 edgegateway.intel.com (134.134.137.113) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 1 Dec 2026 08:22:41 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=rb5PnbKX6vImiu3Le4BVps1y0MZ0jZK5E4lI08ME/cu85DDX21qKvgMzxHR9NmlETs91g0Neq6sUtevlmLK78PG9UTfGccEzVSlwRQyx7sWgLYViV12NBQB1IPDcTVdNl42aLt41DqaTbHW+pI+y2GxN5DuUbWdvr0DKGuGVC/QkEQnl3vwXGXPX3vtTt14JG4ZQxHG/Sb9b5B2yU9g3JLP/4Tx3SrApopYajPohsX/oEzutWbvmqRNPqjUG44Vrk+H0vW6uv7AU3IGHA/bEZWTggZeQ0qyspCzLgWAsvSpNlzRwcFUQ4ImM7azsAFELyVC0Vt/yjO/fBo3TmYTbOg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=cIORwdmz7drW/OyQuW/bJpiBJKxILM/VrNZf+NMOgM0=;
 b=QSE+xB7OELoSu7SlCFw73xMsf6iJjnSq2LyCQDFZIFfGpiPf63y2p4GduWXx45PO8mV3E3vPFgGJgnU4UK11czzMzVltXIJd0HqTtyYRp8PzxCnC886ebVXIVrU2+cJhEgO/5MCCf1UM9ZVjUazYqM/ff7kBJ7d441eCKvjT2XY4wOf3KnUCx0mpkgNhzMgEyzXanEmsUNtpqS3+ktW9xro5x16OFH/AnU3Bg1Z9w/cdah0gqdBrQ+3pJTPhgLwukot3o4CieG1C2CpycK8ffQaRs4jewFhBGXLg4qaJlGcGL8PeJbGG/SRbsHeWLbOzxMwHPzwZulT7p4in09SmfQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by CO1PR11MB5041.namprd11.prod.outlook.com (2603:10b6:303:90::16)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.10; Tue, 1 Dec
 2026 16:22:32 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Tue, 1 Dec 2026
 16:22:30 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
Subject: [PATCH v1 1/4] drm/xe/pf: Share SR-IOV config unit helpers
Date: Tue,  1 Dec 2026 17:22:16 +0100
Message-Id: <20261201162219.22723-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261201162219.22723-1-piotr.piorkowski@intel.com>
References: <20261201162219.22723-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VI1PR0202CA0035.eurprd02.prod.outlook.com
 (2603:10a6:803:14::48) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|CO1PR11MB5041:EE_
X-MS-Office365-Filtering-Correlation-Id: 97b7eefc-a674-4778-1045-08df4fc74c20
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|1800799024|366016|23010399003|22082099003|10067099003|56012099006|261028144727099003|261102123227099003|261026121527099003|261021123027099003|261021121427099003|261026140227099003|261022105027099003|261022075727099003|261009223027099003|11063799006|18002099003;
X-Microsoft-Antispam-Message-Info: RXdCnw4RAdzz+B4hlZIpp+Ndv+wHj/Y6Qfo/O1PS8B4BgfleUR8sHAjwZ9+4hv7meSWAxvSHa/hl6OD/1mMYKK4uIKes4zDCxIPaaLU4aSPsrulyHb0xQOlnPfXQP2fWIN3i7Dog5yisqhdvNFv2Se1glEmPyrT2YITgKkicJIhx2fcis9kNbRf3JdLQ1kqmJDPk4RXTt5wSDzoqViit5d4YvomLpoMVGytD2Sa0MROTk1Hmo2QO0YRWg6xTEnIF4yTs38XlyBGDtp1hbCUxs+ZeQ1nj+QywTNXxqWcQsgRaPx4N5QzCB5bG5Alg8QVr+sDVpwN24G3b28zBe1Vztd+Y0tgC0CKIAi0SrlFjyr8XzRRsLfOr6TErql0s+HuBhKDqNhLhqKS91wewOFMF8I1hEPAPyYozEhCKx2F9msg6BypOggSohJCO8ED/SV+T5v4RCdRWoA35VP3FqGM0MVm9OHzTGZ7vIuaCJ2gVXB7Nf5ii98gXI6iM5jB7ZmiFdckUMb5GSZo2CefIcsC9wON/dEAzKTirnlLUqU1ekU4K5IbHv3M2IZJq5mGc5bouUUEPPdr5d9TRNdt5pmZFROzyF96mScSnHavSLXuZqnh5MgKesQeHkK1AvL9Zx4l7lMbEielUcY/Zk5ReMEat9Y6wSBQ5WbXwe2WBn1hl8JQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(1800799024)(366016)(23010399003)(22082099003)(10067099003)(56012099006)(261028144727099003)(261102123227099003)(261026121527099003)(261021123027099003)(261021121427099003)(261026140227099003)(261022105027099003)(261022075727099003)(261009223027099003)(11063799006)(18002099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VXc4YUJNS1doOFVURUNxMkM5U0NhWVh5NTl6d0tlZ21DRmhuaExMOGpQbU1D?=
 =?utf-8?B?ZS9SVVpxdC9uenJOWiswT3oycTdFSFJMLytUWnJndnBra0FUNDIwRXljWVlp?=
 =?utf-8?B?Mzk5eE1GcnIxOHZzMmpCeFVFdXNyL0tSV0NuMU84dVVtYlZnNHNRMk5tVXJF?=
 =?utf-8?B?OWIzSHJEWTk3cGpFTHFEQWpQTGVwSEJ1NC9wSU5Ja1BLcGpCVGNTcCt2OHNy?=
 =?utf-8?B?THBFYTVjK21Xc1BidWtNejk2Um9hckRUUEprWStkdkRDMGNlZWpDeGdILzV4?=
 =?utf-8?B?QXVIZllneTkycVBJRmxaZWF3VEE4V3kvVE9SSml1N0dzNndVc0x4NUxQRU9o?=
 =?utf-8?B?SjdZaUxkU1JEck8xclQ4Smx5dzlXV094WjZEQXpCMU1DQUQzSnNGOEFxaWZl?=
 =?utf-8?B?VGtaUVk4QnFoZHBBdjlsNGhzNzhvM2lmcDVKeHNnblNOVlJnY28xbHltMSt2?=
 =?utf-8?B?SWVmeW5TN2FxRlBIZzdtaVFuem9KWjNNd3pXeklUMG1WazMxMUVMR2pMYk0y?=
 =?utf-8?B?TmgrcXpNdFg1Z1dzRmtxK2crNFczTThhcys5OWpzRytveUZzM2tzZkdoNzM1?=
 =?utf-8?B?YW1XZ2NvaUhsanRXUjAzU3diSGczS1Brc1lzRU0yeHpCejc4NUZLV3R1MUZC?=
 =?utf-8?B?TkVoU0hnUk9GUDhiYVJYcW4rTGRtNGtmUHNvZ2U3M1c0cThzdjdMZnRKTkpF?=
 =?utf-8?B?MmlhU2ZXRG1YaU8wc013WTM1aDBiZGFWWENoNld0OU9nNXB2MEpsTzVkMys0?=
 =?utf-8?B?alhZKzcxQUF1L3NYWXkzMUdPTk9zTmJlbEhPTC9ORzVLdEluRDU1L0RrSy9X?=
 =?utf-8?B?emY2QUNoZHZjb1k1bkhDeklVbGZyL05kZnNjM1hzSUxpTU03djBCMTNzY3gr?=
 =?utf-8?B?SSs3bHp4MExMSWUvcFlWZThVZG9BUjQxWm03cjY0Zi9raHpGWWRmV2dYaVdG?=
 =?utf-8?B?bUJKNGJCMVZZRjNZZWcwWGtKMHcwOHVFYkRzVjNIQUdTTDVHQzN6a0ZmdFR3?=
 =?utf-8?B?V1hydkI4U1pZelZpOEtPVzZBV012T1NSaHZQeWhzN1JNaXlCRGlWZ21wZko5?=
 =?utf-8?B?ckpBU0Z2ZzZHMDhzcXkyczEzdnpZWDVqUzdLTGNDa2JkSGVxcVZnY1VQYmV2?=
 =?utf-8?B?QTRQbjBDR2JuajNSSkdHeXpCb0dZZ1c5WmVUOGY4bUYzU0Y0bmdQa3ZhemJE?=
 =?utf-8?B?SVhpMHVENUxOUGpGR0NMUzVZSktjRmhNY01WVnJFOFBMS0pnRTQzUFE2LytH?=
 =?utf-8?B?c0tKTXlTdlZ2b1M2ZFNWVEx2Q2V6Mm5ibTRTb3RWRHRpNndNcHFyTnZrR2xs?=
 =?utf-8?B?RmlkOE5MQ3lROWZLYUNnTCswdHh4MFNmUDFjdXFGa2NXUXZndUNNY0E2bEdI?=
 =?utf-8?B?VGpNL0ZPbTBhQ2l0QXlFR0pUSHhiZmVLaFdSd2ppL2N0OUpjc01QM2xmSjd2?=
 =?utf-8?B?Y1Q4N2grN2tnUXdUbWd0MXVzaW5BangrTlFxd3FwNVJ6c1JPdm5aQUplOGIw?=
 =?utf-8?B?dk80UTFmam1WSHNXNk9hdnhJbHBvQk9vMVQrdEhuUnp0UHlmQWEwdGlEZXZS?=
 =?utf-8?B?SkRqcWFSU00zKzgzZWlMVmFGMnhpdlExVXFoV21Gb1BWa3BrVWtjQ0hRV1hV?=
 =?utf-8?B?am9pWTh3bWJzRi80N3Q4VkcwdmU3aUpNK2dLNnZPNTI1WXViTVkzRG40L3Iz?=
 =?utf-8?B?NmFEeHV3aHhtaHE3M2wzSEhhMTBUK3U5Q0REWENHU0tsT1BEWXRlZmlrNXZV?=
 =?utf-8?B?TzFjaDJqamNidi8xNTY2bEFDWDBGL0J4WHNLU1FJbXNnMXdQSENtekpsd2tX?=
 =?utf-8?B?NmhxZjBJTTFKVFkrQUl2ajc1MGxhcUtqb3ZMOHkyRnNleWVRbU1xUmFHcXN1?=
 =?utf-8?B?cDVzNXZQelFralpLVkpnTkdTUmxjR1Nvem0vQVdUdjVyNjJGTHBmckl5cGhj?=
 =?utf-8?B?d2gvWFlROUlsbFJWQXUxclZuS2ozV09QVUlmUitFUlZNSTNTYndZRkU2a0p0?=
 =?utf-8?B?SjRBZ1dLTWhVZU9pYWlCRjBEWk4zQlU4a3VnbUxmR2k1Y2N4d3YxVUVSZHNv?=
 =?utf-8?B?MWNDVVJuUkZHaG9WQ25iSGdNQVlBQWY4aHNoaGVidmkxNFVOd0ZRdVVBY2l2?=
 =?utf-8?B?K01WNW9DQ1FPM1lHcmNBdCtJaWRmTUQ1ZXM1U0lJOWR5QitXRjVaS3NrNVFC?=
 =?utf-8?B?TCt2eE96Q0dJRy9Vcm9lRU5DbVdTd1d4MG90RWJVR1I3azZPSTB5bzFVUG9G?=
 =?utf-8?B?aW5NdHFkQmxTYzBxd0dhS09xQnFCaEpEQnpwcis1bno0d3BNVDlKV0VzS25x?=
 =?utf-8?B?RjZBSkhLUHYxMFVlVVAzMlFMOVBQMkJYRjZCSXV2bDdMaEN3Z01teHV2MXdk?=
 =?utf-8?Q?uqs0Ju9fJmBMgg7U=3D?=
X-Exchange-RoutingPolicyChecked: csz1lFi7xkWQhyP+iF9sOQiVGv59T0bWXxv4Z0XATGBxiK+bf1LjRZo0cZhEndkiSQb1vNWooCQorirC2RRzmQzGYPRgEE0uIJNS+FFlgfmUQcyNgjuFm6OjeDFUWXixs8Oe2MgxznVFXgUcEDCf309tvez8kOLEsSIjBGUhBIw6gIL7EpQ6oljv9172p17yJsHe8A66dXLg2ygBmzgXp71rI1f3rxaIe4uMx/DGWshxYrqXTrPgPNrDUhYhvpJvd4PJMmoEPRcyibnquDSnR6jdRhlyXodZakuCnt8blDynY7wSVbDyxTqWLjvehlB4vKBynPSmJsaAueSfIm77MQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 97b7eefc-a674-4778-1045-08df4fc74c20
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 01 Dec 2026 16:22:30.5337 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: dmY/7TkA4yYweznpbIaH3xBk1gglA5FE7ZJUhtlZY1kmouAJrAoXN0EXk78uPbj0+MiIu8NayCG71QAIXo7TLMtzQjt5uv9BnxfLSk39vp0=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: CO1PR11MB5041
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

The helpers that return the unit or description printed next to the
execution quantum, preemption timeout and scheduling priority values
are private to the GT config code. We will need them also to print
the VGPU profiles, so move them to the PF helpers header instead of
duplicating them.

Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c | 35 ++++++--------------
 drivers/gpu/drm/xe/xe_sriov_pf_helpers.h   | 37 ++++++++++++++++++++++
 2 files changed, 46 insertions(+), 26 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index ee8054cca1839..4935936fff946 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -31,6 +31,7 @@
 #include "xe_lmtt.h"
 #include "xe_migrate.h"
 #include "xe_sriov.h"
+#include "xe_sriov_pf_helpers.h"
 #include "xe_ttm_vram_mgr.h"
 #include "xe_vram_types.h"
 
@@ -2141,11 +2142,6 @@ int xe_gt_sriov_pf_config_set_fair_locked(struct xe_gt *gt, unsigned int vfid,
 	return result;
 }
 
-static const char *exec_quantum_unit(u32 exec_quantum)
-{
-	return exec_quantum ? "ms" : "(infinity)";
-}
-
 static int pf_provision_exec_quantum(struct xe_gt *gt, unsigned int vfid,
 				     u32 exec_quantum)
 {
@@ -2203,7 +2199,7 @@ int xe_gt_sriov_pf_config_set_exec_quantum_locked(struct xe_gt *gt, unsigned int
 
 	return pf_config_set_u32_done(gt, vfid, exec_quantum,
 				      pf_get_exec_quantum(gt, vfid),
-				      "execution quantum", exec_quantum_unit, err);
+				      "execution quantum", xe_sriov_pf_exec_quantum_unit, err);
 }
 
 /**
@@ -2273,7 +2269,7 @@ static int pf_bulk_set_exec_quantum(struct xe_gt *gt, u32 exec_quantum,
 
 	return pf_config_bulk_set_u32_done(gt, first_vf, num_vfs, exec_quantum,
 					   pf_get_exec_quantum, "execution quantum",
-					   exec_quantum_unit, n, err);
+					   xe_sriov_pf_exec_quantum_unit, n, err);
 }
 
 /**
@@ -2352,7 +2348,7 @@ int xe_gt_sriov_pf_config_set_groups_exec_quantums(struct xe_gt *gt, unsigned in
 	return pf_groups_cfg_set_u32_done(gt, vfid, exec_quantums, count,
 					  pf_get_groups_exec_quantums,
 					  "execution quantum",
-					  exec_quantum_unit, err);
+					  xe_sriov_pf_exec_quantum_unit, err);
 }
 
 /**
@@ -2374,11 +2370,6 @@ void xe_gt_sriov_pf_config_get_groups_exec_quantums(struct xe_gt *gt, unsigned i
 	pf_get_groups_exec_quantums(gt, vfid, exec_quantums, count);
 }
 
-static const char *preempt_timeout_unit(u32 preempt_timeout)
-{
-	return preempt_timeout ? "us" : "(infinity)";
-}
-
 static int pf_provision_preempt_timeout(struct xe_gt *gt, unsigned int vfid,
 					u32 preempt_timeout)
 {
@@ -2436,7 +2427,7 @@ int xe_gt_sriov_pf_config_set_preempt_timeout_locked(struct xe_gt *gt, unsigned
 
 	return pf_config_set_u32_done(gt, vfid, preempt_timeout,
 				      pf_get_preempt_timeout(gt, vfid),
-				      "preemption timeout", preempt_timeout_unit, err);
+				      "preemption timeout", xe_sriov_pf_preempt_timeout_unit, err);
 }
 
 /**
@@ -2505,7 +2496,7 @@ static int pf_bulk_set_preempt_timeout(struct xe_gt *gt, u32 preempt_timeout,
 
 	return pf_config_bulk_set_u32_done(gt, first_vf, num_vfs, preempt_timeout,
 					   pf_get_preempt_timeout, "preemption timeout",
-					   preempt_timeout_unit, n, err);
+					   xe_sriov_pf_preempt_timeout_unit, n, err);
 }
 
 /**
@@ -2585,7 +2576,7 @@ int xe_gt_sriov_pf_config_set_groups_preempt_timeouts(struct xe_gt *gt, unsigned
 	return pf_groups_cfg_set_u32_done(gt, vfid, preempt_timeouts, count,
 					  pf_get_groups_preempt_timeouts,
 					  "preempt_timeout",
-					  preempt_timeout_unit, err);
+					  xe_sriov_pf_preempt_timeout_unit, err);
 }
 
 /**
@@ -2607,14 +2598,6 @@ void xe_gt_sriov_pf_config_get_groups_preempt_timeouts(struct xe_gt *gt, unsigne
 	pf_get_groups_preempt_timeouts(gt, vfid, preempt_timeouts, count);
 }
 
-static const char *sched_priority_unit(u32 priority)
-{
-	return priority == GUC_SCHED_PRIORITY_LOW ? "(low)" :
-		priority == GUC_SCHED_PRIORITY_NORMAL ? "(normal)" :
-		priority == GUC_SCHED_PRIORITY_HIGH ? "(high)" :
-		"(?)";
-}
-
 static int pf_provision_sched_priority(struct xe_gt *gt, unsigned int vfid, u32 priority)
 {
 	struct xe_gt_sriov_config *config = pf_pick_vf_config(gt, vfid);
@@ -2656,7 +2639,7 @@ int xe_gt_sriov_pf_config_set_sched_priority_locked(struct xe_gt *gt, unsigned i
 
 	return pf_config_set_u32_done(gt, vfid, priority,
 				      pf_get_sched_priority(gt, vfid),
-				      "scheduling priority", sched_priority_unit, err);
+				      "scheduling priority", xe_sriov_pf_sched_priority_unit, err);
 }
 
 /**
@@ -2722,7 +2705,7 @@ void xe_gt_sriov_pf_config_force_sched_priority_locked(struct xe_gt *gt, u32 pri
 
 	pf_config_bulk_set_u32_done(gt, PFID, 1 + total_vfs, priority,
 				    pf_get_sched_priority, "scheduling priority",
-				    sched_priority_unit, n, 0);
+				    xe_sriov_pf_sched_priority_unit, n, 0);
 }
 
 static void pf_reset_config_sched(struct xe_gt *gt, struct xe_gt_sriov_config *config)
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h b/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
index 19f6f8331c8df..edee89cd823fa 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_helpers.h
@@ -6,6 +6,7 @@
 #ifndef _XE_SRIOV_PF_HELPERS_H_
 #define _XE_SRIOV_PF_HELPERS_H_
 
+#include "abi/guc_klvs_abi.h"
 #include "xe_assert.h"
 #include "xe_device.h"
 #include "xe_device_types.h"
@@ -61,6 +62,42 @@ static inline bool xe_sriov_pf_admin_only(const struct xe_device *xe)
 	return xe_device_is_admin_only(xe);
 }
 
+/**
+ * xe_sriov_pf_exec_quantum_unit() - Get the unit of the execution quantum.
+ * @exec_quantum: the execution quantum value
+ *
+ * Return: the unit to be printed after the execution quantum value.
+ */
+static inline const char *xe_sriov_pf_exec_quantum_unit(u32 exec_quantum)
+{
+	return exec_quantum ? "ms" : "(infinity)";
+}
+
+/**
+ * xe_sriov_pf_preempt_timeout_unit() - Get the unit of the preemption timeout.
+ * @preempt_timeout: the preemption timeout value
+ *
+ * Return: the unit to be printed after the preemption timeout value.
+ */
+static inline const char *xe_sriov_pf_preempt_timeout_unit(u32 preempt_timeout)
+{
+	return preempt_timeout ? "us" : "(infinity)";
+}
+
+/**
+ * xe_sriov_pf_sched_priority_unit() - Get the description of the scheduling priority.
+ * @priority: the scheduling priority value
+ *
+ * Return: the description to be printed after the scheduling priority value.
+ */
+static inline const char *xe_sriov_pf_sched_priority_unit(u32 priority)
+{
+	return priority == GUC_SCHED_PRIORITY_LOW ? "(low)" :
+		priority == GUC_SCHED_PRIORITY_NORMAL ? "(normal)" :
+		priority == GUC_SCHED_PRIORITY_HIGH ? "(high)" :
+		"(?)";
+}
+
 static inline struct mutex *xe_sriov_pf_master_mutex(struct xe_device *xe)
 {
 	xe_assert(xe, IS_SRIOV_PF(xe));
-- 
2.34.1

