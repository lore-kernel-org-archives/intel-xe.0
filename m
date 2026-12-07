Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05D58606A681
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 14:37:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i8SEC2jS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id BE34510EDF1;
	Mon,  7 Dec 2026 14:37:53 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A0A6710EDF1
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 14:37:47 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796654267; x=1828190267;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=uMjESH6f3KKF39oCPzWaRiGchTe/0FISixooxbF67aA=;
 b=i8SEC2jSNkWGUwg2MNdqM/aP5YRkMFeq2VXPgcKCxOhSupDWETkr+8PP
 cZK3w5crHt95NU/HPL1V329NrjKO3w96lMqJVrBf+Krc53ZBCtQA3arWo
 ZBQXL3eSLGfplRVIyh6FglqZJmBm0P1kFFNr65fSQ6oBBN2zaIN75ey+K
 /n+WbQPxtt8NaAry5YMNmqAtih5BpGEUbg5yILPl41ObFColHYh7tgiLz
 sgYfF9DcTwglhaOK3rccqloXItx1ho9IL/FKgejSyL5D339HutnRq2M0a
 Wm7bT4tLQMJy/Th59Fzidk8DYPz9+MggLoOXmPMhVIU91H1G5kxCeFbJO Q==;
X-CSE-ConnectionGUID: obci1TLxQDuovferiFK49g==
X-CSE-MsgGUID: xVx3MJGmRAuL6sVDdjim4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5588791"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5588791"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
 by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:47 -0800
X-CSE-ConnectionGUID: AJTjf/MuRmS+CevfSU6vrQ==
X-CSE-MsgGUID: ySe/YokZSKS7/Zcy93TFsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14727313"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by orviesa002.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 06:37:47 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:46 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 06:37:46 -0800
Received: from CH4PR04CU002.outbound.protection.outlook.com (40.107.201.20) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 06:37:46 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=UC3jxJfvydpTIsqZYl7tjKGSnbdTpnhXvUMaEIdCkjhlI2VHt31j/sgXR/laQNrRzuHD3RUF0SWUI9P5Otuoh7HPuU1yiKMlwYCYplWpsrrcaVfDiohhvlvP2GzxIP+3Ph6nPMR8qxQxEhX7uPYn5u/ngiCDLnwPJ1BiceSIEVemv/6XBhw2Xp2RJEkc6Kk2IruGZA9MToDQGtAFjo0el6jRHub19gE0/IPetNXPI/uhIkpFo67nJ5K4NdRzSD/RTrf9Ods/5ygh1ghRWXAESy0b3NCe4XWVxOBYdBgELYWalUQuX8zvpCSiYC2lsIKVSEsadj+t2Idy5VY66eX86Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=uMjESH6f3KKF39oCPzWaRiGchTe/0FISixooxbF67aA=;
 b=JrQxsvpJVxBTbjtIUmTJNi+0ALt3EUcPt93CwvzjPgKVvBAwMl16lmmRy7jRG3uyMSad/+mzyESC0QXzpzWQSvEuQPZyPznLwJh5G1u44yEchriS/2Ui1leExPd0FoWwR6Pe9kb6pxjKJjb4+ydCZL8s+DLMt4ozP1cd5lHhBR6mKL5ftaVSyMn0bvuBL4CzOR3JkiS+XHb6Ze0hqDYPlgx4xotOFVf+9oMG6r+EZHpUTLSl7yhX6a2Fcr3gzLUX8QmUwluNkXkgDmf/ajgCy144Hsjs0l8uPb8KRwa44/oi1+h/ar7szE6O8QpLKjXPRZqd7/uT2PZfHJ+V1BU4aA==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB8920.namprd11.prod.outlook.com (2603:10b6:208:578::15)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 14:37:36 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 14:37:36 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matthew
 Auld" <matthew.auld@intel.com>, Matthew Brost <matthew.brost@intel.com>
Subject: [PATCH v5 7/8] drm/xe/kunit: Test zoned VRAM manager
Date: Mon,  7 Dec 2026 15:36:59 +0100
Message-Id: <20261207143700.833625-8-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207143700.833625-1-piotr.piorkowski@intel.com>
References: <20261207143700.833625-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0200.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b6::10) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB8920:EE_
X-MS-Office365-Filtering-Correlation-Id: f759f516-3f32-4e6f-1c11-08df546fa262
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|1800799024|366016|376014|23010399003|18002099003|22082099003|10067099003|261102123227099003|56012099006|261026121527099003|261026140227099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261009223027099003|261021121427099003|11063799006|6133799003;
X-Microsoft-Antispam-Message-Info: M593EuMa0hlmirVzoZ5rFBc45RGeGwH+WhQUP0OUQiTbdX6CDayKTbyk7KPFv13gAYgzUEtrhwSnXRoTshPO2Xe99ixqxUQwI5VTL0lmIjK8v3SSRd/nchn9qks5HgdxfIvVBdBrd96RSjcMkjwuZdTO+iiG81+8fNjih/59pWm8mdeR9hcJTJqYMLyYR0Vf4TSK2WHsWSOLlsP/lcKhIOEp3r4ZHq1f78Cu8CuFrP9adCTnKfRC9MjynENv/Z5usuPz7yQNgDAUAr2BwHM0Qnlh6mA1obNF7deF1X6Iu+D/aWbOLY2Oh+snc7v6ykieqxevm8BMCW961cxRYU5HLLb1ng9xQ+2RKKX95QUExMBmQIJXjyYkmqrgTWjvyXgPi2Mas8s7dxfDylBgMSd5/gvtMmnztbBbp2yDpzeiXa3RNL/guqui2fPfl8oAHccVUAAd2oAykg6+ucj+bddAQ8LL7aWa1WlrRJrbazawGewBKIHC+Gg3N1KVcbwobN9Rn0bkDsqPik3OUSIwSmMt2hobSrB6FYeaytS92SRNIeE4BzYEWUtywpjeqY9lG3AsT6eFChvnPS0scYnFxkOKHtM+g1n2b7yjhHW/gP5vLpdsF6WDRoDbQhF+J2YL0OPaoH6wIYiNPWKyRhr/3dkDHHorS5AfyEZOFML9Ea1Sv10=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(1800799024)(366016)(376014)(23010399003)(18002099003)(22082099003)(10067099003)(261102123227099003)(56012099006)(261026121527099003)(261026140227099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261009223027099003)(261021121427099003)(11063799006)(6133799003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?cWZsYjdyYzY2QlhNaUdibDk4WFpSMzFwZEJTVTVYOERSeXdoQW56VXd1Ym5K?=
 =?utf-8?B?TDdDRytqdHNzVEJ4a2ZWQTdJSFd1dnIwR1FFZ2pUSFNYUFZGakJCU1R0ZmRV?=
 =?utf-8?B?dXZmRjY3SWlLMzJkTUVGZEY5bjV3Tk5DN3lkZVZyQzhESGsvZ25iUHUvVHdO?=
 =?utf-8?B?LzhYaS9QOWVGYzljSzl5VURiZE1kVzlTaGVyMTBraWwyelFZNHBBdnhHODd5?=
 =?utf-8?B?MEpYeU5BaG0rVG1OUEVCeks1bXRhaHFqNjE0YVFlWnpqRlozTno1TDlzL2Q3?=
 =?utf-8?B?U3lmYkpmY2dQRmJkaGp4UjQxL0lYRzIyaEdPaEtrV3pyTHhKbVVWYkpCd1Bt?=
 =?utf-8?B?WWpZK1ZaTmJ4ZTRYTDM1cmVYNHU5c3RyRlhjVEZ5b3J1bTF3cmdmOHNSU0pu?=
 =?utf-8?B?eXBVODB2ZXVEU2FjTWNXTThJc1k2RjZTUUFHSm1jbFcvNms3WCt6US9Ibk0w?=
 =?utf-8?B?YVpjTWRJallWWXdpZkpDVWd6OTZURCtNd1V4MmhZZWQvN0RWN1M1bXIvMFlE?=
 =?utf-8?B?TmZnZkFUbTRlbXpnbDRmdUZSSUdTRHpDbFN3bnpxZzh5ZS9KQlJxRys2Z2xu?=
 =?utf-8?B?MytraWJVdzR2UDRDdnordnkyKy95L0JzT3Z0dnkrWlJqM0ZCMFBlUW1od1FG?=
 =?utf-8?B?WWJTVHR2SFJSbGRnNHlrSU52QzVBYS8vK2ZrMmdKd2NvT3p1WFlqcUkwUUg2?=
 =?utf-8?B?eE5IVjBtcWYxNnJZSzB1c0pvOGVwWDRNcGxDdUJQQkxqMmZLbWxMTHZhMGZ3?=
 =?utf-8?B?bnlJSVIwTUE2aXN4eW4wQkJFamZ2YW1oVTdTdi9tNyt6Y1NZeHV0bkp0QnJy?=
 =?utf-8?B?L25lTGQrc3ZpTFlMRmpzRHhJTk5qdlY4WUlCZldmUXhxNitGazNTT0N5eTNt?=
 =?utf-8?B?T3BYRDRVRk13Tys1VXMwYXJxS1ZBTFZhQWlpSUZ4QXpKWlUwNkFSOFV0SmI5?=
 =?utf-8?B?TWZHeUlwME10SmdZOFltc3IvS3J0QlRvWnpHNkN4ZVdNTEFhbmNxRnZLdUcx?=
 =?utf-8?B?MUtQWjdHRnlGenVxemQrc3FaeXRvQWxuMHJwTGw4amlCRTROTGM0Rm8zNDNN?=
 =?utf-8?B?MGk3TnVOc1l0SUd3RmE2T0YwS200UUgzNnc5MHk3NWZMVWZjVGFEbHJxUWlv?=
 =?utf-8?B?Rjd6OEpXVVBZVzBCdXhFRmgrakVLa013U0NQd1UrU0N3OEdER2g4elk3NDJT?=
 =?utf-8?B?L1l3WExNNkI1aFlNZFZ4Yk9tckpFb3dRMjRjUkZBUG5BSzFHTGVLU2RUZDhG?=
 =?utf-8?B?Z2FBZWx5VnRCWTBnS0FnYXhMODBsTTA4TTZPRkVlY0YvZnZGWE5jT3hJSFVC?=
 =?utf-8?B?OGd0eWFoUG1XcnQ3TWdOQU1sQm1VaDlJTmpLV1JoOWhKVWhIY2hTTnBFSmVl?=
 =?utf-8?B?NmtSREhhcGsxRWVzellFcFBWRFdORkZqSW91a1lzbUQ5K2s4WWNOdVhSWmp2?=
 =?utf-8?B?TGFWYmJ1RGF1UTFqSUJHMGxWUDhjcERQeFl6SlJYTW9EQWJjTXpnTnVUZDJ5?=
 =?utf-8?B?aitBRVoyT1k2eitlZEdtZHNjZ2ZLZXY2b2J5QzdEL0ZPVlN2UUdxUEdtbXMr?=
 =?utf-8?B?dU9yWmFxQTUydFdHMng2UEVvNVl6TC9UWlptMnMwN2I2d3oxNmpvaHc0b3Q2?=
 =?utf-8?B?djNoay9uQSs2bEdBTjNQalNzcW95TVptelVJcndSRXcvMURnRlptMkZOM2Fs?=
 =?utf-8?B?bzVTOHlHWHNkOG05TmtTRmtlaytMbThMV1pyTVorVi9VTm10azRLWTRNWnJ6?=
 =?utf-8?B?eDNlK0lUc08rZTl0U1ZHWXFNekx6Yi8rY28zTFUvU245K1A1dWxDczVjM055?=
 =?utf-8?B?b2hpWjlIa0orZk50V2s0WTVVaXJmdHZxM2FkSXdhTTRycUhsRy9MNDlaUHJ4?=
 =?utf-8?B?SThtL1ROR0h3RDJzRzBZblcwemQ2STBoVE5DMzZOV3l4VW1HUmdPcHlWa2xF?=
 =?utf-8?B?WUNCNDVOUTY4WHZmNkdJNVlnVjZZSkhpMzU0bzJWSmZiMU9XU3JqR2hHaHdD?=
 =?utf-8?B?S2xjUHhoYUdDT0gvUFU1TXlSb2cvaVdJdjhKNHducE02Z0Q2Z0dJQ0JMUis2?=
 =?utf-8?B?UHE3NHhxWUxadDVZdWNvVUNwU0xrTFRxTmlzU0NoS01MdUplMURiQnlNNnRK?=
 =?utf-8?B?VVNNOWlUd3FqUFhYM3JLK2ZCcFllUC8vUHBadzJHM0VzVTI0c1JmWVlRQ0pm?=
 =?utf-8?B?Z3hIVmltYW5pTWYvT3RzK3RNN25YUDFsZTdZdEhRZFVkZ29GSThZQ00rZGhW?=
 =?utf-8?B?NU80MXQ3WXZXd01LWWtwdStGREF4V2g3Rkd4WWx5QVNsQ3kzYnBXRjB1djZD?=
 =?utf-8?B?YWQzVGs5cWJ1cU9iUUNKMmk0c1RQT1NvUUhCSmtJMHJJTkNqZUVuVTdVa0dL?=
 =?utf-8?Q?7GG4yZrmzKooWw28=3D?=
X-Exchange-RoutingPolicyChecked: msrysC/Jk7Nu9chdLy3fi98FvVd7LmuuEnKKdQbLnDXHtCzVj7vJTjV+nR+PoWyovLFe95PYYGC4JWBz/M1tMRlPjpNUa1PIkxyDhexTHeDxiNGdks0LPH0DN2RdNPA80Rt6YkYGffXIKPDzcT+0wuIM2mlJgFO3pmjzTq4QLIUnCVmssGyeNREzawhi/5WZJ7+JX3fiVWGdpMclxDYxBh1o3bnHy8EYfzBH9P7rWOrqL7Hi/mmrhhaCly6Wr8vBZmS4Ayor/TpgZuom8utzByGs/xJuOQCfnYpYj7LszmZyu3sOMpz+bz2b/HdDNxDqCIjbIHiODUZR0dDiCdEnaw==
X-MS-Exchange-CrossTenant-Network-Message-Id: f759f516-3f32-4e6f-1c11-08df546fa262
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 14:37:35.5184 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: BWrOfCLcezSv0PeVvupwQ9Gacw3RStUbOC6y/y+yU8qsCqzfFZ+LqorZ5/Rn0cyRo/3l4LNJy2eWVrpbgLfrIBcoduJwFmzgpkn+w6Sfej4=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB8920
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

Add KUnit coverage for the zone handling in xe_ttm_vram_mgr: carving
zones out of a region (including invalid sizes and alignment), picking
the zone for a placement range, address to zone lookup, per-pool total
and CPU visible usage across the small BAR boundary, and intersects() and
compatible() for places inside, outside and across the zone of a
resource, including places without an upper limit and resources that
are only partly CPU visible.

v2:
 - Guard the test include with IS_BUILTIN() instead of IS_ENABLED(), so
   that the suite is not built into xe.ko when the KUnit tests are
   modular (Sashiko).
v5:
 - Follow the move of the zone layout to the VRAM manager, and test
   adding zones (Matthew Auld).
 - Release the buddy allocators and the lock with KUnit actions, so that
   a failed assertion does not leak them.
 - Rename the test file to tests/xe_ttm_vram_mgr_kunit.c.
 - Test intersects() and compatible().

Cc: Matthew Auld <matthew.auld@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 .../gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c  | 315 ++++++++++++++++++
 drivers/gpu/drm/xe/xe_ttm_vram_mgr.c          |   4 +
 2 files changed, 319 insertions(+)
 create mode 100644 drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c

diff --git a/drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c b/drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c
new file mode 100644
index 0000000000000..396576d31b002
--- /dev/null
+++ b/drivers/gpu/drm/xe/tests/xe_ttm_vram_mgr_kunit.c
@@ -0,0 +1,315 @@
+// SPDX-License-Identifier: GPL-2.0 AND MIT
+/*
+ * Copyright © 2026 Intel Corporation
+ */
+
+#include <kunit/test.h>
+
+#include "xe_vram_types.h"
+
+/*
+ * A region of size bytes with a kernel zone of kernel_size bytes carved out
+ * of its bottom: zones[1] is [0, kernel_size), zones[0] is [kernel_size, size).
+ */
+static struct xe_vram_region *split_region(struct kunit *test, u64 kernel_size, u64 size)
+{
+	struct xe_vram_region *vram;
+
+	vram = kunit_kzalloc(test, sizeof(*vram), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	vram->usable_size = size;
+
+	xe_ttm_vram_mgr_setup_zones(&vram->ttm, size);
+	KUNIT_ASSERT_PTR_EQ(test, xe_ttm_vram_mgr_add_zone(&vram->ttm, kernel_size),
+			    &vram->ttm.zones[1]);
+
+	return vram;
+}
+
+static void add_zone(struct kunit *test)
+{
+	struct xe_vram_region *vram = split_region(test, SZ_128M, SZ_1G);
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
+
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 2u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, (u64)SZ_128M);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[1].size, (u64)SZ_128M);
+
+	/* All zones are in use */
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_2M));
+}
+
+static void add_zone_invalid(struct kunit *test)
+{
+	struct xe_vram_region *vram;
+	struct xe_ttm_vram_mgr *mgr;
+
+	vram = kunit_kzalloc(test, sizeof(*vram), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vram);
+	mgr = &vram->ttm;
+
+	/* A manager without zones, e.g. of the device aggregate */
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_2M));
+
+	xe_ttm_vram_mgr_setup_zones(mgr, SZ_64M);
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, 0));
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_1M));
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_add_zone(mgr, SZ_64M));
+	KUNIT_EXPECT_EQ(test, mgr->num_zones, 1u);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].offset, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->zones[0].size, (u64)SZ_64M);
+}
+
+static void select_zone(struct kunit *test)
+{
+	struct xe_ttm_vram_mgr *mgr = &split_region(test, SZ_128M, SZ_1G)->ttm;
+	struct xe_ttm_vram_mgr_zone *zone;
+	bool exact = false;
+
+	/* The ranges a pool places in cover a whole zone */
+	zone = xe_ttm_vram_mgr_select_zone(mgr, 0, SZ_128M, &exact);
+	KUNIT_EXPECT_PTR_EQ(test, zone, &mgr->zones[1]);
+	KUNIT_EXPECT_TRUE(test, exact);
+
+	zone = xe_ttm_vram_mgr_select_zone(mgr, SZ_128M, SZ_1G, &exact);
+	KUNIT_EXPECT_PTR_EQ(test, zone, &mgr->zones[0]);
+	KUNIT_EXPECT_TRUE(test, exact);
+
+	/* A smaller range still works, but needs a range allocation */
+	zone = xe_ttm_vram_mgr_select_zone(mgr, SZ_256M, SZ_512M, &exact);
+	KUNIT_EXPECT_PTR_EQ(test, zone, &mgr->zones[0]);
+	KUNIT_EXPECT_FALSE(test, exact);
+
+	/* A range can never cross a zone boundary */
+	zone = xe_ttm_vram_mgr_select_zone(mgr, 0, SZ_256M, &exact);
+	KUNIT_EXPECT_NULL(test, zone);
+	zone = xe_ttm_vram_mgr_select_zone(mgr, 0, SZ_2G, &exact);
+	KUNIT_EXPECT_NULL(test, zone);
+}
+
+static void addr_to_zone(struct kunit *test)
+{
+	struct xe_ttm_vram_mgr *mgr = &split_region(test, SZ_128M, SZ_1G)->ttm;
+
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, 0), &mgr->zones[1]);
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_128M - PAGE_SIZE),
+			    &mgr->zones[1]);
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_128M), &mgr->zones[0]);
+	KUNIT_EXPECT_PTR_EQ(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_1G - PAGE_SIZE),
+			    &mgr->zones[0]);
+	KUNIT_EXPECT_NULL(test, xe_ttm_vram_mgr_addr_to_zone(mgr, SZ_1G));
+}
+
+KUNIT_DEFINE_ACTION_WRAPPER(mutex_destroy_action, mutex_destroy, struct mutex *);
+KUNIT_DEFINE_ACTION_WRAPPER(buddy_fini_action, gpu_buddy_fini, struct gpu_buddy *);
+
+/*
+ * Initialize the lock and the buddy allocators of a region set up by
+ * split_region(), with only the bottom visible_size bytes CPU visible.
+ */
+static void init_zones(struct kunit *test, struct xe_ttm_vram_mgr *mgr, u64 visible_size)
+{
+	unsigned int i;
+
+	mutex_init(&mgr->lock);
+	KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, mutex_destroy_action,
+							&mgr->lock), 0);
+	mgr->manager.size = mgr->zones[0].offset + mgr->zones[0].size;
+	mgr->visible_size = visible_size;
+	mgr->visible_avail = visible_size;
+	for (i = 0; i < mgr->num_zones; ++i) {
+		KUNIT_ASSERT_EQ(test, gpu_buddy_init(&mgr->zones[i].mm,
+						     mgr->zones[i].size,
+						     PAGE_SIZE), 0);
+		KUNIT_ASSERT_EQ(test, kunit_add_action_or_reset(test, buddy_fini_action,
+								&mgr->zones[i].mm), 0);
+		gpu_buddy_driver_set_lock(&mgr->zones[i].mm, &mgr->lock);
+	}
+}
+
+static void pool_usage(struct kunit *test)
+{
+	struct xe_vram_region *vram = split_region(test, SZ_128M, SZ_1G);
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
+	struct xe_vram_pool general = {
+		.region = vram,
+		.zone = &mgr->zones[0],
+		.purpose = XE_VRAM_POOL_GENERAL,
+	};
+	struct xe_vram_pool kernel = {
+		.region = vram,
+		.zone = &mgr->zones[1],
+		.purpose = XE_VRAM_POOL_KERNEL,
+	};
+	LIST_HEAD(kernel_blocks);
+	LIST_HEAD(general_blocks);
+	u64 kernel_visible = 0;
+	u64 general_visible = 0;
+	u64 used, used_visible;
+	u64 size, visible_size;
+	int err;
+
+	/* Only the bottom 256M are CPU visible */
+	init_zones(test, mgr, SZ_256M);
+
+	xe_ttm_vram_get_pool_sizes(&general, &size, &visible_size);
+	KUNIT_EXPECT_EQ(test, size, (u64)(SZ_1G - SZ_128M));
+	KUNIT_EXPECT_EQ(test, visible_size, (u64)(SZ_256M - SZ_128M));
+	xe_ttm_vram_get_pool_sizes(&kernel, &size, &visible_size);
+	KUNIT_EXPECT_EQ(test, size, (u64)SZ_128M);
+	KUNIT_EXPECT_EQ(test, visible_size, (u64)SZ_128M);
+
+	mutex_lock(&mgr->lock);
+	err = xe_ttm_vram_buddy_alloc(mgr, kernel.zone, 0, SZ_128M, SZ_8M,
+				      PAGE_SIZE, &kernel_blocks,
+				      GPU_BUDDY_RANGE_ALLOCATION, NULL,
+				      &kernel_visible);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	/* Crosses the end of the CPU visible range */
+	err = xe_ttm_vram_buddy_alloc(mgr, general.zone, SZ_256M - SZ_4M,
+				      SZ_256M + SZ_4M, SZ_8M, PAGE_SIZE,
+				      &general_blocks,
+				      GPU_BUDDY_RANGE_ALLOCATION, NULL,
+				      &general_visible);
+	KUNIT_EXPECT_EQ(test, err, 0);
+	mutex_unlock(&mgr->lock);
+
+	KUNIT_EXPECT_EQ(test, kernel_visible, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, general_visible, (u64)SZ_4M);
+	KUNIT_EXPECT_EQ(test, mgr->visible_avail, (u64)(SZ_256M - SZ_8M - SZ_4M));
+
+	/* Each pool only counts the VRAM allocated from its own zone */
+	xe_ttm_vram_get_pool_used(&general, &used, &used_visible);
+	KUNIT_EXPECT_EQ(test, used, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, used_visible, (u64)SZ_4M);
+	xe_ttm_vram_get_pool_used(&kernel, &used, &used_visible);
+	KUNIT_EXPECT_EQ(test, used, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, used_visible, (u64)SZ_8M);
+	KUNIT_EXPECT_EQ(test, xe_ttm_vram_get_pool_avail(&kernel),
+			(u64)(SZ_128M - SZ_8M));
+
+	mutex_lock(&mgr->lock);
+	xe_ttm_vram_buddy_free(mgr, kernel.zone, &kernel_blocks, kernel_visible);
+	xe_ttm_vram_buddy_free(mgr, general.zone, &general_blocks, general_visible);
+	mutex_unlock(&mgr->lock);
+
+	xe_ttm_vram_get_pool_used(&general, &used, &used_visible);
+	KUNIT_EXPECT_EQ(test, used, 0ull);
+	KUNIT_EXPECT_EQ(test, used_visible, 0ull);
+	KUNIT_EXPECT_EQ(test, mgr->visible_avail, (u64)SZ_256M);
+}
+
+struct place_case {
+	u64 start, end;
+	bool intersects, compatible;
+};
+
+/*
+ * Allocate size bytes of the general zone of a region set up by
+ * split_region() and init_zones() at offset start, and check how
+ * intersects() and compatible() see the resource for each place.
+ */
+static void check_places(struct kunit *test, struct xe_ttm_vram_mgr *mgr,
+			 u64 start, u64 size, const struct place_case *cases,
+			 unsigned int count)
+{
+	struct xe_ttm_vram_mgr_resource *vres;
+	unsigned int i;
+	int err;
+
+	vres = kunit_kzalloc(test, sizeof(*vres), GFP_KERNEL);
+	KUNIT_ASSERT_NOT_NULL(test, vres);
+	INIT_LIST_HEAD(&vres->blocks);
+	vres->zone = &mgr->zones[0];
+
+	mutex_lock(&mgr->lock);
+	err = xe_ttm_vram_buddy_alloc(mgr, vres->zone, start, start + size, size,
+				      PAGE_SIZE, &vres->blocks,
+				      GPU_BUDDY_RANGE_ALLOCATION, NULL,
+				      &vres->used_visible_size);
+	mutex_unlock(&mgr->lock);
+	KUNIT_ASSERT_EQ(test, err, 0);
+
+	for (i = 0; i < count; i++) {
+		struct ttm_place place = {
+			.fpfn = cases[i].start >> PAGE_SHIFT,
+			.lpfn = cases[i].end >> PAGE_SHIFT,
+		};
+
+		KUNIT_EXPECT_EQ_MSG(test,
+				    xe_ttm_vram_mgr_intersects(&mgr->manager, &vres->base,
+							       &place, size),
+				    cases[i].intersects,
+				    "resource 0x%llx, place [0x%llx, 0x%llx)",
+				    start, cases[i].start, cases[i].end);
+		KUNIT_EXPECT_EQ_MSG(test,
+				    xe_ttm_vram_mgr_compatible(&mgr->manager, &vres->base,
+							       &place, size),
+				    cases[i].compatible,
+				    "resource 0x%llx, place [0x%llx, 0x%llx)",
+				    start, cases[i].start, cases[i].end);
+	}
+
+	mutex_lock(&mgr->lock);
+	xe_ttm_vram_buddy_free(mgr, vres->zone, &vres->blocks, vres->used_visible_size);
+	mutex_unlock(&mgr->lock);
+}
+
+static void intersects_compatible(struct kunit *test)
+{
+	/* 8M of the general zone, above the CPU visible range */
+	static const struct place_case above_visible[] = {
+		/* Anywhere */
+		{ 0, 0, true, true },
+		/* A zero end means no upper limit */
+		{ SZ_256M, 0, true, true },
+		{ SZ_512M + SZ_256M, 0, false, false },
+		/* The kernel zone */
+		{ 0, SZ_128M, false, false },
+		/* The whole general zone */
+		{ SZ_128M, SZ_1G, true, true },
+		/* The CPU visible range, also limited to the general zone */
+		{ 0, SZ_256M, false, false },
+		{ SZ_128M, SZ_256M, false, false },
+		/* Parts of the general zone */
+		{ SZ_512M - SZ_4M, SZ_512M + SZ_4M, true, false },
+		{ SZ_512M - SZ_4M, SZ_512M + SZ_16M, true, true },
+		{ SZ_512M + SZ_256M, SZ_1G, false, false },
+	};
+	/* 8M of the general zone, across the end of the CPU visible range */
+	static const struct place_case across_visible[] = {
+		{ 0, 0, true, true },
+		{ SZ_256M, 0, true, false },
+		{ SZ_128M, SZ_1G, true, true },
+		{ 0, SZ_256M, true, false },
+		{ SZ_128M, SZ_256M, true, false },
+		{ SZ_512M, SZ_1G, false, false },
+	};
+	struct xe_vram_region *vram = split_region(test, SZ_128M, SZ_1G);
+	struct xe_ttm_vram_mgr *mgr = &vram->ttm;
+
+	init_zones(test, mgr, SZ_256M);
+
+	check_places(test, mgr, SZ_512M, SZ_8M, above_visible, ARRAY_SIZE(above_visible));
+	check_places(test, mgr, SZ_256M - SZ_4M, SZ_8M, across_visible,
+		     ARRAY_SIZE(across_visible));
+}
+
+static struct kunit_case xe_ttm_vram_mgr_tests[] = {
+	KUNIT_CASE(add_zone),
+	KUNIT_CASE(add_zone_invalid),
+	KUNIT_CASE(select_zone),
+	KUNIT_CASE(addr_to_zone),
+	KUNIT_CASE(pool_usage),
+	KUNIT_CASE(intersects_compatible),
+	{}
+};
+
+static struct kunit_suite xe_ttm_vram_mgr_test_suite = {
+	.name = "xe_ttm_vram_mgr",
+	.test_cases = xe_ttm_vram_mgr_tests,
+};
+
+kunit_test_suite(xe_ttm_vram_mgr_test_suite);
diff --git a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
index e9824eae1f5b1..8ffa3dae74a7a 100644
--- a/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
+++ b/drivers/gpu/drm/xe/xe_ttm_vram_mgr.c
@@ -1440,3 +1440,7 @@ void xe_ttm_vram_debugfs_init(struct xe_device *xe, struct dentry *root)
 		return;
 	debugfs_create_file("vram_bad_pages", 0444, root, xe, &vram_bad_pages_fops);
 }
+
+#if IS_BUILTIN(CONFIG_DRM_XE_KUNIT_TEST)
+#include "tests/xe_ttm_vram_mgr_kunit.c"
+#endif
-- 
2.34.1

