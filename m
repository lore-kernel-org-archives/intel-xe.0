Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C2CC606A333
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 18:15:04 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GTJh2Y7N
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3AB4810EA58;
	Thu,  3 Dec 2026 18:14:59 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 80BB610EA73
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 18:14:51 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796321692; x=1827857692;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=OEpYq5y3SToygjStoigjTuSbWJG5Lqf5be+xdxbjHI0=;
 b=GTJh2Y7NRhFGcUI2qeHF1vxdBvCtpSh2MM73A15wEYcwejIseaSg+4x0
 3Z4mOA3XOSQ69qUDMa1D8Afl8XGxMAA3iwf++xwDZahGQZhYPHxKvCd/o
 EfGU2akrS2ojY7/zPOwTclYqPU9864Ts4AnPdxcAM8PRoZweAARyXGkIz
 lRqQattDn2LqIsPRBNW7DkV0tSIpDwOzw9A81mFv31HlZBlMBHpbVvbOg
 cnoLNQmllAM3/PQvnwvFESuwgOMpXCzJoFjt/IeUXuqxBBbo3d1XIn1fU
 HahZ5TjOZRvjrynggfqWdES7ciS55/BsOOs/vy62+uVakV8UqD6PqI8mN Q==;
X-CSE-ConnectionGUID: YHSt+bDeRMWHwvuI0nloWQ==
X-CSE-MsgGUID: r/lBW+WbQ3SfO+ufOArHRg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5154990"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5154990"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
 by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:50 -0800
X-CSE-ConnectionGUID: bmPYwYPTTv23sQO5LOfeqA==
X-CSE-MsgGUID: 1qenRaheT0isavamU3Ib8A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14190883"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by fmviesa006.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:50 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:49 -0800
Received: from fmsedg903.ED.cps.intel.com (10.1.192.145) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:14:49 -0800
Received: from BL0PR03CU003.outbound.protection.outlook.com (52.101.53.35) by
 edgegateway.intel.com (192.55.55.83) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:48 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=ttmqWKqj8G524KnHUaPnM7odOY8ZMf+xXAi0unbL5fBzAP/1FBC4i5zjU8hn9j3NbJeWw0XPLPzO2Jrsjba0OhCeWGCFKpH3xZNcHNBZONw9Jx1T56DkoQxasQKgTYO4ZUT1DnBiFagY9R3APbQtoRTu8wyVjoRcqELElQV4Orx4vjvVsuwR1MoJYkTYjU1pN6dsVlJ76ivzC4NfP0PQjBZLTzgkFa33/QOXk1QLz8Joy8M81YV9QZl6C6IlSeWqlRxw72ic9noX/UYIakbmSS/auPcYMzqyh4fbLHmUYENcmlEtsjVJtjpJjQii/JMrPhwMBnj/pVWkIEflgAT87Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=OEpYq5y3SToygjStoigjTuSbWJG5Lqf5be+xdxbjHI0=;
 b=KJVBxmHL6RHNCZ1gRtS57bEqWkH9wXEcKlvqghrHnXqfuh5wLdLd63ndhGTEMKU41AAmC/RSZ5Sfx1wvz408HO4kbICVJhJFbfYpfach6ZS4H6/mICE+gHk9ttl++gjoc0cl8ekLeesTnbwStBG3tux79h++cff9DBBu1Br7Q8MXwCbFJd9rK1EGj0KCBJsIAM79i/GTCvpsJgqowqD/PdI8nZnNCNoAytWnPCD8T6ryTGxXl1xkDP5+ZiRZzABuLyscfzl6puttZNHQzQf9w9GuOvM5qDewOPBigS5ODWzLN+VvR/pn4MQ7CzgmolbvM8jmhw7geCWpxbfk3jOIBQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB6624.namprd11.prod.outlook.com (2603:10b6:a03:47a::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 18:14:34 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 18:14:34 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Varun Gupta <varun.gupta@intel.com>, Matt Atwood
 <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 4/5] drm/xe/xe3p_lpg: Apply Wa_14028597154 to SR-IOV PF
Date: Thu,  3 Dec 2026 19:14:07 +0100
Message-Id: <20261203181408.362175-5-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203181408.362175-1-piotr.piorkowski@intel.com>
References: <20261203181408.362175-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB8PR04CA0016.eurprd04.prod.outlook.com
 (2603:10a6:10:110::26) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB6624:EE_
X-MS-Office365-Filtering-Correlation-Id: 77501820-14e5-4dbe-57b4-08df51694810
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|56012099006|10067099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261022075727099003|261022105027099003|261021123027099003|261021121427099003|261026121527099003|261026140227099003|261028144727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: ql55n0EjssBHSo0onkUdsBQXWz8eXpvsu21f3xKfx991nni98A06+uBT84rzGtFZ5IeD0VSt3QxW1nwJ0wsqIisSe6Ws9PCP+o2HQOAHPBs/Dyf6B+LIJQJVtQ2OS3HdgIqb2jTiA4uMH0z3hoCEIs67y3L2YJVZu+TYz4+6KD4BFH3U95MkhpzNT+LmgHNOyFXBg5ddoag7Rt090MioKFSOe64nY5RrCTFOCphrTEAExC1PJCssaRikL7IWxs+43u/P4MzOHBXy/SR9pq+CmFykKS//5Bl3MSK7M8sysYflZmbe7G/H/7IdXaHTiB0p3314gEHMiK4zk2R8ntz29xcVlw37c5WA0ZBPk4NVCx+RSV21tcZhRwfJ4Na7qSoYoJWCHhboqm/Mqvo3rL0AsXTEkyNaAouQrqME3aXf6yFzySLbaynS13wumueNnwDXRZgga1Y6pzYJPcgsKmrGAVAdIOvYthgrq0y959zbU9OWhJzcWqBpuRF7igx6FuC+GRb87YiaSIMSIoW576xGlNFZTjdrqt7BN2SOsXXwJ30C8bda8mhEbg15noMx0Wg30cdjremtk/pofFp8Upnt76Y9R8Fr7UUu8Q8g8u+VwCq+8CyK1yNeTH9boTq4/ZLl4zq2B8OeTgDbuId5t6DvcdDfvV9hqyM22D/B+KI2rts=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261022075727099003)(261022105027099003)(261021123027099003)(261021121427099003)(261026121527099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?SjFiWGZobzUreGVhcTNGc3FYWnhiNkh5OVZXbW9NY1VwVkk1SURMai9WemRQ?=
 =?utf-8?B?Yk1VOUViMnNqc1hJb3BZN0M0Vm5EVXZla3RuUmtRVWF0RE5SWTVOeTBET2hP?=
 =?utf-8?B?Y0VNL2YzK2tZcHhQZEFKb1QxSElpY3ladWgzNENTbUVsQmNLOXAwV3g5UkdO?=
 =?utf-8?B?NWJZUjFDUE1EOEZiV1Q3LzNIWVZzU2VSSXNhMmp2TVdXb3VkdXBwd0hveTVV?=
 =?utf-8?B?VWJ6YmdZeXlUUlB0b2diUzNYZ3FhZzZGTSsrSEhEWTNHT0YxZU9TL1BjbzZS?=
 =?utf-8?B?bjRTMzloQjNCbnFnQnZTUlVKK1NvaDhKVFJiRFkzTHdXU2FiaDhNV2ZKRG9v?=
 =?utf-8?B?WTc5a01kMGFZMk51M1p3Skl2NUVEcVNtZlV6NEIzdGNWMmdVQTJoTTVSK0lO?=
 =?utf-8?B?bDV3c2RmbUp5Nnh4OFB2Sm10NVRFNCtDMjJQd3FwT2UyZUV1QVVOK2UyRXph?=
 =?utf-8?B?dmpZcDZXcmtPZFBxL05oZEpmdUlvcTlWUzU3RUp6UTlzQTU1cUY2RXVZRnJU?=
 =?utf-8?B?NmVJbTV2VlR5YkxWUGQ4VzJsMWxzU3FHMVY5UnRxUmRHaEVjeVcyS3dYN3Ew?=
 =?utf-8?B?dmtLbWZoRytkTzNLSTdpZEZ1cisvRFBsOUNnMDRxbUR2ejhUdjB3d3Q1cCtx?=
 =?utf-8?B?WTAwdkNrUlZ5RzF0RGs5WStUMWxlU1FWSUFSc2VoRGFhNW12YlQxN2pTMTRT?=
 =?utf-8?B?SjErc2dBdXRwR01hK1liZVBWZlhYZDExQW15RnYvMURBWG1iaWdhazJYWjZy?=
 =?utf-8?B?QVJFQjB6ZGVFUEREUUE4OWk4WDNGV3ZpUkljdWtTT2tnTENrNjV5STJmK3Qy?=
 =?utf-8?B?VzJtRktJZ3o1ZjhwdHhJd2VWNDF4OTB2Z2JzbnpEejRrZDQzUW1CTytCK1RY?=
 =?utf-8?B?TXA1OVVRNlAxMEg4d24vS1VDd01lVHYvejZBZDNrcVBRNDFLa3haNllSa0Yz?=
 =?utf-8?B?c2s3VGNNUWlnNWtpYkxMdElqZmw2Y2JJeW15a2JTOHRlbGRjaGF0bUtrNis4?=
 =?utf-8?B?Z3A4d1dWUXJvNU55aWY2disxd1A4NnhhZjB2TUplWUNpUTVCenRCY1J6WW1C?=
 =?utf-8?B?M2VwZU9SdTRUQTRyS0t3YXBpTG5mU1Z2N2tIQXNCMzZrbkJLRktxUHVYaGxG?=
 =?utf-8?B?bDFGdE1UdDFNTXlDWklwYlhONE1iaHp4YkpJQ1lZWjBMb2VnUlIxMmJGZGdG?=
 =?utf-8?B?ckEvNE9waG9GSmdZNlNrTkpRckVOYzNOYW1FWnR6NExiRlBvM2RYS1MvODZp?=
 =?utf-8?B?YS9UczNXanNPOUF0NnIySS84SXc5Q1VOeXlHclBvVXJSenJSTWh4eVh2cFov?=
 =?utf-8?B?djFJYUtNQXVlWnkrN0RDOGgvTmVWZTUrM3BkbXIrMGpJT0xyRlhjc0U3Umx4?=
 =?utf-8?B?WU9JNzlVZWZJVDQyRDZXekhUV21mc3lleDZxa0xuVzdkU0lMSisySkJmOHRq?=
 =?utf-8?B?dXYvMHE1Z2xJbVoyYStUZ0l5UFNvNGo4a3pEaHpTbnBXb1J4eWl3bVdsalVF?=
 =?utf-8?B?SktDV2pBdDRjYTNQV0U3ZHh5WlU5MXI2WlhqYm13R2JKK012OEw0ZEE2VXFt?=
 =?utf-8?B?TlNEcGhMMzllQThmRlFCZnNES2JXbDVXSUtsZ1FFdEFSQmZHckd1TE1ydTdk?=
 =?utf-8?B?MlpwYk50S2plUmVsRnUrSnprZml4SWdHc0I5alRlNmJPL21oWk50MHJEODNh?=
 =?utf-8?B?ODQyQ2VZcnFGRVorSUtndFFiOUh0SGQ1d1ZnQWhjZWozcmtHK2lsczdQTnJ0?=
 =?utf-8?B?amhpZ0dvaGNscDVtVy94ODBkWHBoSFdGQ0lBREJNa1N0cTRQUjdPQ0FBam9E?=
 =?utf-8?B?a09GSlJLVkdFN3JjdE9UNkZwU01DcXlEbFppOVRiWVNRejVTZnV6ZlkvMUE0?=
 =?utf-8?B?eGhXNWRqbStNZXhUQmQvZk1uU01qQTFtVk1oTTB2d3BzRzdBVDkvQUFMMThk?=
 =?utf-8?B?K21uWjRJMlIwazZKekZ1UXZrejUyellJL3dVbjQ0ZXVGWU9lK094cDhadmxC?=
 =?utf-8?B?U0R0NS9pdjFRL3dqYWFoVnpkUW85YUlxRkFNU2hZVEE0Y1lQQ0NGRzFCZS9s?=
 =?utf-8?B?NUZSY0tFd3k3UDBEZU9ZTTRMY0lFc0Q2VllNd2t4M0QwMzNuTzdkS25aNHg1?=
 =?utf-8?B?aWVZOHIvcXd3bElIb0tmMER1L2RIRGtsY2xZSnRScXRVOVI1KzZKZWgxVjgx?=
 =?utf-8?B?K3pEMmdLSklQOHM5NXJqUXBpTTNPS2VHb1p1MStNZEpHWCtuTVJOOThYN1dW?=
 =?utf-8?B?N0QyRHliN1lvZ0o4MDIyeXNublcvS1NlejVrcWR4MWhYTiswYnFEV0IraTA4?=
 =?utf-8?B?K1JFSVhEWi9wR1ZPNTB4UEFab0tCMEZENS9PbENBcjRQRnV5MGhBQ1p6bnJW?=
 =?utf-8?Q?zi8i/add535tNdpw=3D?=
X-Exchange-RoutingPolicyChecked: fBGntDC/Dm+ectQNamUuZR5gU08HJIUFs3IciMsZpPAf0mrLBYP/i4R9VngEVR59u/uf2N8Si0plFANsxWD/dPU8/OYA6bxchpr0+dWnk/03IzOgt4rpp6onTS8WFPqi2dfM0FzxnqTcjCFV0YjT7PL07FZJE6P+5zrE4fdO9YVMZG/e+GI0jon4R8t392VGU38JRJbLASG5aXJcprHLY4A3hIS1lSgB16DuGH3Ju3RbgjteuNNYJbTAkZ6nYJYEfUTxpPqxJNkjm4A7KpuJLsSZHoa2yw9UqC0zMB3I4ngwNZwA8GCri4omc7SbHiU9EGqWxsM6KJUFzYYvWI/5Rw==
X-MS-Exchange-CrossTenant-Network-Message-Id: 77501820-14e5-4dbe-57b4-08df51694810
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:14:33.6122 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: EVp6n0Ux2O7R/4FWpcrD7Uc7BMRILCEawPas5RqWCQcGVawta6rtm6s84y4/EkwecLa9rYaOeq205AXk+AaiwWCD+VH+LvVEcit48QCkbZs=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SJ0PR11MB6624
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

Wa_14028597154 requires the low-4MB GGTT PTE matching each 4MB chunk of
GGTT (addr >> 10), plus the following page, to be backed by a dummy page
of the function owning that chunk. With SR-IOV this also applies to the
GGTT ranges of the VFs.

When the WA is active, provision VF GGTT ranges 4MB aligned and in whole
4MB chunks. Make them at least 8MB, as the VF keeps the top 4MB of its
range unused, and don't estimate a fair VF GGTT size below 8MB.

Hand the low-4MB PTEs matching a VF range to the VF together with the
range, as VFID-only PTEs like the range itself. On release, restore the
PF dummy page in them and invalidate the GGTT TLBs.

Keep the 4MB chunk right below a VF range free of PF allocations. Place
PF BOs at least 4MB below the lowest VF chunk, and place a VF range only
where the chunk below is free or owned by another VF. Track the
VF-owned chunks, so PF resume leaves their low-4MB PTEs alone.

The VF side of the WA is added in a follow-up patch.

v2:
 - Fix build without CONFIG_PCI_IOV (CI)

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Signed-off-by: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_ggtt.c               | 159 +++++++++++++++++++--
 drivers/gpu/drm/xe/xe_ggtt.h               |   1 +
 drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c |  19 ++-
 3 files changed, 164 insertions(+), 15 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_ggtt.c b/drivers/gpu/drm/xe/xe_ggtt.c
index f3836a04eefd..64b81c0c48a3 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.c
+++ b/drivers/gpu/drm/xe/xe_ggtt.c
@@ -6,6 +6,7 @@
 #include "xe_ggtt.h"
 
 #include <kunit/visibility.h>
+#include <linux/bitmap.h>
 #include <linux/error-injection.h>
 #include <linux/io-64-nonatomic-lo-hi.h>
 #include <linux/sizes.h>
@@ -72,6 +73,8 @@
 #define XE_GGTT_FLAGS_64K	BIT(0)
 #define XE_GGTT_FLAGS_ONLINE	BIT(1)
 
+#define XE_GGTT_NUM_4M_CHUNKS	(SZ_4G / SZ_4M)
+
 /**
  * struct xe_ggtt_node - A node in GGTT.
  *
@@ -132,6 +135,8 @@ struct xe_ggtt {
 	struct xe_bo *scratch;
 	/** @low_4m_pte: PTE backing GGTT [4K, 4M), 0 if unused */
 	u64 low_4m_pte;
+	/** @vf_chunks: Bitmap of 4MB GGTT chunks assigned to VFs */
+	DECLARE_BITMAP(vf_chunks, XE_GGTT_NUM_4M_CHUNKS);
 	/** @lock: Mutex lock to protect GGTT data */
 	struct mutex lock;
 	/**
@@ -480,6 +485,14 @@ static void ggtt_init_shared(struct xe_ggtt *ggtt, u64 start, u64 size)
 	ggtt_init_ranges(ggtt, start, size, size, size);
 }
 
+static bool ggtt_needs_low_4m_wa(struct xe_ggtt *ggtt)
+{
+	struct xe_tile *tile = ggtt->tile;
+
+	return tile->primary_gt && XE_GT_WA(tile->primary_gt, 14028597154) &&
+	       xe_gt_has_multi_queue(tile->primary_gt);
+}
+
 static void ggtt_init_generic(struct xe_ggtt *ggtt, u64 start, u64 size)
 {
 	struct xe_device *xe = tile_to_xe(ggtt->tile);
@@ -568,6 +581,87 @@ ALLOW_ERROR_INJECTION(xe_ggtt_init_early, ERRNO); /* See xe_pci_probe() */
 static void xe_ggtt_invalidate(struct xe_ggtt *ggtt);
 static void xe_ggtt_invalidate_engine(struct xe_ggtt *ggtt);
 
+/*
+ * Return the low-4MB PTEs of the VF chunks in [start, start + size) to the PF
+ * dummy page. Chunks not assigned to a VF are left alone, so releasing a PF
+ * node does not touch the low 4MB.
+ */
+static void ggtt_release_low_4m_locked(struct xe_ggtt *ggtt, u64 start, u64 size)
+{
+	u64 va;
+
+	lockdep_assert_held(&ggtt->lock);
+	xe_tile_assert(ggtt->tile, ggtt->low_4m_pte);
+
+	for (va = ALIGN_DOWN(start, SZ_4M); va < start + size; va += SZ_4M)
+		if (__test_and_clear_bit(va / SZ_4M, ggtt->vf_chunks))
+			ggtt_set_low_4m_pte(ggtt, va >> 10, ggtt->low_4m_pte);
+}
+
+#ifdef CONFIG_PCI_IOV
+static u64 xe_encode_vfid_pte(u16 vfid)
+{
+	return FIELD_PREP(GGTT_PTE_VFID, vfid) | XE_PAGE_PRESENT;
+}
+
+/*
+ * Wa_14028597154: hand the low-4MB PTE matching every 4MB chunk of a VF range
+ * (va >> 10) to that VF, as a VFID-only PTE like in xe_ggtt_assign_locked().
+ */
+static void ggtt_assign_low_4m_locked(struct xe_ggtt *ggtt, u64 start, u64 size,
+				      u16 vfid)
+{
+	u64 pte = xe_encode_vfid_pte(vfid);
+	u64 va;
+
+	lockdep_assert_held(&ggtt->lock);
+	xe_tile_assert(ggtt->tile, ggtt->low_4m_pte);
+	xe_tile_assert(ggtt->tile, IS_ALIGNED(start, SZ_4M) && IS_ALIGNED(size, SZ_4M));
+
+	for (va = start; va < start + size; va += SZ_4M) {
+		ggtt_set_low_4m_pte(ggtt, va >> 10, pte);
+		__set_bit(va / SZ_4M, ggtt->vf_chunks);
+	}
+}
+
+/*
+ * Wa_14028597154: the 4MB chunk right below a VF range must not hold PF
+ * allocations. It has to be free, below the GGTT start, or owned by another
+ * VF.
+ */
+static bool ggtt_low_4m_room_below(struct xe_ggtt *ggtt, u64 addr, u64 hole_start)
+{
+	if (!ggtt->low_4m_pte || addr >= hole_start + SZ_4M)
+		return true;
+
+	if (hole_start == ggtt->start)
+		return true;
+
+	if (addr < SZ_4M)
+		return false;
+
+	return test_bit(addr / SZ_4M - 1, ggtt->vf_chunks);
+}
+#endif
+
+/*
+ * Return the lowest drm_mm offset in a hole that can hold a VF range. If the
+ * hole starts right above a node not owned by a VF, skip its first 4MB, see
+ * ggtt_low_4m_room_below().
+ */
+static u64 ggtt_low_4m_hole_start(struct xe_ggtt *ggtt, u64 hole_start)
+{
+	u64 addr = ggtt->start + hole_start;
+
+	if (!ggtt->low_4m_pte || !hole_start)
+		return hole_start;
+
+	if (IS_ALIGNED(addr, SZ_4M) && test_bit(addr / SZ_4M - 1, ggtt->vf_chunks))
+		return hole_start;
+
+	return hole_start + SZ_4M;
+}
+
 static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 {
 	u64 low_start = max_t(u64, ALIGN_DOWN(ggtt->start, SZ_4M) >> 10,
@@ -582,8 +676,11 @@ static void ggtt_restore_low_4m_locked(struct xe_ggtt *ggtt)
 	if (!ggtt->low_4m_pte)
 		return;
 
-	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE)
+	for (addr = low_start; addr < low_end; addr += XE_PAGE_SIZE) {
+		if (test_bit(addr >> XE_PTE_SHIFT, ggtt->vf_chunks))
+			continue;
 		ggtt_set_low_4m_pte(ggtt, addr, ggtt->low_4m_pte);
+	}
 }
 
 /*
@@ -607,8 +704,7 @@ static int ggtt_map_low_4m_wa(struct xe_ggtt *ggtt)
 	if (IS_SRIOV_VF(xe))
 		return 0;
 
-	if (!tile->primary_gt || !XE_GT_WA(tile->primary_gt, 14028597154) ||
-	    !xe_gt_has_multi_queue(tile->primary_gt))
+	if (!ggtt_needs_low_4m_wa(ggtt))
 		return 0;
 
 	bo = xe_managed_bo_create_pin_map(xe, tile, XE_PAGE_SIZE, XE_BO_FLAG_SYSTEM);
@@ -640,6 +736,17 @@ void xe_ggtt_resume(struct xe_ggtt *ggtt)
 	ggtt_restore_low_4m_locked(ggtt);
 }
 
+/**
+ * xe_ggtt_has_low_4m_wa() - Check if the low-4MB GGTT mapping is applied
+ * @ggtt: the &xe_ggtt
+ *
+ * Return: true if the low-4MB GGTT mapping for Wa_14028597154 is in place.
+ */
+bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt)
+{
+	return ggtt->low_4m_pte;
+}
+
 static void xe_ggtt_initial_clear(struct xe_ggtt *ggtt)
 {
 	struct drm_mm_node *hole;
@@ -666,8 +773,13 @@ static void ggtt_node_remove(struct xe_ggtt_node *node)
 
 	mutex_lock(&ggtt->lock);
 	bound = ggtt->flags & XE_GGTT_FLAGS_ONLINE;
-	if (bound)
+	if (bound) {
 		xe_ggtt_clear(ggtt, xe_ggtt_node_addr(node), xe_ggtt_node_size(node));
+		/* Return a released VF range's low-4MB PTEs to the PF dummy page */
+		if (IS_SRIOV_PF(tile_to_xe(ggtt->tile)) && ggtt->low_4m_pte)
+			ggtt_release_low_4m_locked(ggtt, xe_ggtt_node_addr(node),
+						   xe_ggtt_node_size(node));
+	}
 	drm_mm_remove_node(&node->base);
 	node->base.size = 0;
 	if (bound && node->invalidate_on_remove) {
@@ -941,9 +1053,9 @@ struct xe_ggtt_node *xe_ggtt_insert_node(struct xe_ggtt *ggtt, u32 size, u32 ali
 #ifdef CONFIG_PCI_IOV
 /*
  * drm_mm aligns offsets from ggtt->start, but the GGTT address of a VF range
- * is what has to be aligned. If ggtt->start is not aligned to @align, look for
- * the highest offset with an aligned GGTT address in the holes of the
- * shareable range directly.
+ * is what has to be aligned. If ggtt->start is not aligned to @align, or the
+ * placement has to follow Wa_14028597154, look for the highest offset with an
+ * aligned GGTT address in the holes of the shareable range directly.
  */
 static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size,
 					     u64 align)
@@ -956,11 +1068,13 @@ static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size
 
 	lockdep_assert_held(&ggtt->lock);
 
-	if (align <= 1 || IS_ALIGNED(ggtt->start, align))
+	if ((align <= 1 || IS_ALIGNED(ggtt->start, align)) && !ggtt->low_4m_pte)
 		return ggtt_insert_node_in_range_locked(node, size, align, range_start,
 							ggtt->shareable_size,
 							DRM_MM_INSERT_HIGH);
 
+	/* Wa_14028597154: VF ranges are handed out in whole 4MB chunks */
+	align = max_t(u64, align, ggtt->low_4m_pte ? SZ_4M : 1);
 	xe_tile_assert(ggtt->tile, is_power_of_2(align));
 
 	if (!size)
@@ -978,6 +1092,10 @@ static int ggtt_insert_node_shareable_locked(struct xe_ggtt_node *node, u64 size
 		if (addr < ggtt->start + lo)
 			continue;
 
+		/* Wa_14028597154: keep PF allocations out of the chunk below */
+		if (!ggtt_low_4m_room_below(ggtt, addr, ggtt->start + hole_start))
+			continue;
+
 		if (best == U64_MAX || addr - ggtt->start > best)
 			best = addr - ggtt->start;
 	}
@@ -1198,6 +1316,21 @@ static int __xe_ggtt_insert_bo_at(struct xe_ggtt *ggtt, struct xe_bo *bo,
 
 	end = min(end, ggtt->size);
 
+	/*
+	 * Wa_14028597154: keep PF allocations at least 4MB below the lowest
+	 * VF-owned chunk.
+	 */
+	if (ggtt->low_4m_pte && IS_SRIOV_PF(tile_to_xe(ggtt->tile))) {
+		unsigned long first_vf = find_first_bit(ggtt->vf_chunks,
+							XE_GGTT_NUM_4M_CHUNKS);
+
+		if (first_vf < XE_GGTT_NUM_4M_CHUNKS) {
+			u64 limit = (u64)first_vf * SZ_4M - SZ_4M;
+
+			end = limit > ggtt->start ? min(end, limit - ggtt->start) : 0;
+		}
+	}
+
 	if (end < start + xe_bo_size(bo))
 		err = -ENOSPC;
 	else
@@ -1315,6 +1448,7 @@ u64 xe_ggtt_largest_hole(struct xe_ggtt *ggtt, u64 alignment, u64 *spare)
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
+		hole_start = ggtt_low_4m_hole_start(ggtt, hole_start);
 		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
@@ -1329,11 +1463,6 @@ u64 xe_ggtt_largest_hole(struct xe_ggtt *ggtt, u64 alignment, u64 *spare)
 }
 
 #ifdef CONFIG_PCI_IOV
-static u64 xe_encode_vfid_pte(u16 vfid)
-{
-	return FIELD_PREP(GGTT_PTE_VFID, vfid) | XE_PAGE_PRESENT;
-}
-
 static void xe_ggtt_assign_locked(const struct xe_ggtt_node *node, u16 vfid)
 {
 	struct xe_ggtt *ggtt = node->ggtt;
@@ -1344,6 +1473,9 @@ static void xe_ggtt_assign_locked(const struct xe_ggtt_node *node, u16 vfid)
 
 	lockdep_assert_held(&ggtt->lock);
 
+	if (ggtt->low_4m_pte)
+		ggtt_assign_low_4m_locked(ggtt, start, size, vfid);
+
 	while (start < end) {
 		ggtt->pt_ops->ggtt_set_pte(ggtt, start, pte);
 		start += XE_PAGE_SIZE;
@@ -1487,6 +1619,7 @@ u64 xe_ggtt_print_holes(struct xe_ggtt *ggtt, u64 alignment, struct drm_printer
 
 	mutex_lock(&ggtt->lock);
 	drm_mm_for_each_hole(entry, mm, hole_start, hole_end) {
+		hole_start = ggtt_low_4m_hole_start(ggtt, hole_start);
 		if (!ggtt_align_hole(ggtt, alignment, &hole_start, &hole_end))
 			continue;
 		hole_size = hole_end - hole_start;
diff --git a/drivers/gpu/drm/xe/xe_ggtt.h b/drivers/gpu/drm/xe/xe_ggtt.h
index 78e68c2ca3ad..7b5221d6f733 100644
--- a/drivers/gpu/drm/xe/xe_ggtt.h
+++ b/drivers/gpu/drm/xe/xe_ggtt.h
@@ -18,6 +18,7 @@ int xe_ggtt_init_early(struct xe_ggtt *ggtt);
 int xe_ggtt_init_kunit(struct xe_ggtt *ggtt, u32 reserved, u32 size);
 int xe_ggtt_init(struct xe_ggtt *ggtt);
 void xe_ggtt_resume(struct xe_ggtt *ggtt);
+bool xe_ggtt_has_low_4m_wa(struct xe_ggtt *ggtt);
 
 void xe_ggtt_shift_nodes(struct xe_ggtt *ggtt, u64 new_base);
 u64 xe_ggtt_start(struct xe_ggtt *ggtt);
diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
index 926f1e83bd79..0b136b4616e7 100644
--- a/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
+++ b/drivers/gpu/drm/xe/xe_gt_sriov_pf_config.c
@@ -442,6 +442,10 @@ static u64 pf_get_ggtt_alignment(struct xe_gt *gt)
 {
 	struct xe_device *xe = gt_to_xe(gt);
 
+	/* Wa_14028597154: VF GGTT ranges must start on and span whole 4MB chunks */
+	if (xe_ggtt_has_low_4m_wa(gt_to_tile(gt)->mem.ggtt))
+		return SZ_4M;
+
 	return IS_DGFX(xe) && xe->info.vram_flags & XE_VRAM_FLAGS_NEED64K ? SZ_64K : SZ_4K;
 }
 
@@ -495,7 +499,9 @@ static int pf_distribute_config_ggtt(struct xe_tile *tile, unsigned int vfid, u6
 
 static void pf_release_vf_config_ggtt(struct xe_gt *gt, struct xe_gt_sriov_config *config)
 {
-	xe_ggtt_node_remove(config->ggtt_region, false);
+	/* Wa_14028597154: drop TLB entries for the VF's own low-4MB dummy page */
+	xe_ggtt_node_remove(config->ggtt_region,
+			    xe_ggtt_has_low_4m_wa(gt_to_tile(gt)->mem.ggtt));
 	config->ggtt_region = NULL;
 }
 
@@ -514,6 +520,10 @@ static int pf_provision_vf_ggtt(struct xe_gt *gt, unsigned int vfid, u64 size)
 
 	size = round_up(size, alignment);
 
+	/* Wa_14028597154: the VF keeps its top 4MB free, so give it at least 8MB */
+	if (size && xe_ggtt_has_low_4m_wa(ggtt))
+		size = max_t(u64, size, SZ_8M);
+
 	if (config->ggtt_region) {
 		err = pf_distribute_config_ggtt(tile, vfid, 0, 0);
 		if (unlikely(err))
@@ -545,7 +555,7 @@ static int pf_provision_vf_ggtt(struct xe_gt *gt, unsigned int vfid, u64 size)
 	config->ggtt_region = node;
 	return 0;
 err:
-	xe_ggtt_node_remove(node, false);
+	xe_ggtt_node_remove(node, xe_ggtt_has_low_4m_wa(ggtt));
 	return err;
 }
 
@@ -751,6 +761,11 @@ static u64 pf_estimate_fair_ggtt(struct xe_gt *gt, unsigned int num_vfs)
 
 	fair = div_u64(available, num_vfs);
 	fair = ALIGN_DOWN(fair, alignment);
+
+	/* Wa_14028597154: each VF needs at least 8MB, see pf_provision_vf_ggtt() */
+	if (fair < SZ_8M && xe_ggtt_has_low_4m_wa(gt_to_tile(gt)->mem.ggtt))
+		fair = 0;
+
 	xe_gt_sriov_dbg_verbose(gt, "GGTT available(%lluK) fair(%u x %lluK)\n",
 				available / SZ_1K, num_vfs, fair / SZ_1K);
 	return fair;
-- 
2.34.1

