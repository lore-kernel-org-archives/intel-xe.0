Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 39C19606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 18:14:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iJKJG3Xq
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 0239310E809;
	Thu,  3 Dec 2026 18:14:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 8911A10E4BE
 for <intel-xe@lists.freedesktop.org>; Thu,  3 Dec 2026 18:14:30 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796321671; x=1827857671;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=RyB1gcD4OKGadUeLTGVeVSz9kQ2y8tQzafXsz6wUrDU=;
 b=iJKJG3XqmKHwYQps5TPJI/o6kwEAXh29roMkhYyuKguQdnNYhZ0Q4fY0
 a/pN1f4lkrBrXgA4i6GcdM9u5TDf8gZMtrg4akEg1IcWtL6neOsLyD/em
 Q2LNVc01nbrkQhX9j3yYFOEZWMbG/0kug5Fw8D0cK0OEUqS7hOFuBzFVW
 VTkhTwtIPxMY1yl5Le9iCGn3HS2HjjSDNhqgQsLYpvPaBIyU6CZm9xUHE
 n8KX/vUieUyiqo9hp2DTSMpE0Tl6v8Q7NZeX3y0YwGFvhFT3+vZjHiZmv
 w2nckfyFLk3BGUKAtCk0H5IU0q4+lNyJTVVZxZ8nqfEyy2KjkhV+/xIAM Q==;
X-CSE-ConnectionGUID: y43NSczJQiqUVzJwhF1tRg==
X-CSE-MsgGUID: d7tmpwIvQ/OL1kRZX2qHVA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5198450"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5198450"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:28 -0800
X-CSE-ConnectionGUID: CCxO1+C5RiKS20h++ojuJw==
X-CSE-MsgGUID: iN8P9YcJQNy1dMjgRn7Bdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14073121"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by orviesa001.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 03 Dec 2026 10:14:27 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:27 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Thu, 3 Dec 2026 10:14:27 -0800
Received: from SN4PR0501CU005.outbound.protection.outlook.com (40.93.194.31)
 by edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Thu, 3 Dec 2026 10:14:25 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=BvX+e8wRSrhva/xO74ABV0AyQDL9RzrjqVE432ysdzgKJcefcoyR0yHe6xupk/okVn5aBs0WFg/ndUYbyJZOR+gNztgLa04SvQUxZxi4WcAricoWv8zQw16r7NYlWrJ+Qy3spakNFfNcMUEg2zNNXOwgkYBIioFgmgOKaGwJIcMemIJ1Zl1Gb5adJBBtybXvNfcHG+Zl6UtSOIUM5HOk1VyrRP8I2wi6XyFWx8MbGMf3DYY6Os8my2uhP10mv2M3S5x3pzLcTXtg4ouSG/vOQfJYY5c28lf/M+g6+C17TvMHRd8JqGAVUeeiHMxTUi9wzTygxySTSRJcv4arLXWNow==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=RyB1gcD4OKGadUeLTGVeVSz9kQ2y8tQzafXsz6wUrDU=;
 b=A1ZTaZQaA2wmYWDU+T7j2V0sWLxS2nACkJ5XdZ+twmnk5SCRaSIe5Md64DS2gStGnM858uA7kXynVbv7dlBvnCYelpfLhenqRtq86lHZVuEri7pvAAVjvWvwjPU2B0gVd3N6eJrv0EX1Z3/b9RdXlhiX65haxT3+Ho8angatLocxyXJLxMoouvouk9VAuNGDqPVzKB6VQnxeSz8fmhCqXr3ud9Q8DygcR5rzirias2QUIOQYfN5yUY8YCVZzqHOzPZVsLo+htERqOk88sBDHHRQq07Rt1r3GZl8HxKn9v5KK/dJnMbxOHnqNjIrWo4sE3DZq/aG6FsMaI6VTQjOIyQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by SJ0PR11MB6624.namprd11.prod.outlook.com (2603:10b6:a03:47a::6)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.11; Thu, 3 Dec
 2026 18:14:20 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.009; Thu, 3 Dec 2026
 18:14:20 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>, "Matt
 Atwood" <matthew.s.atwood@intel.com>, Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Satyanarayana K V P <satyanarayana.k.v.p@intel.com>, Tangudu Tilak Tirumalesh
 <tilak.tirumalesh.tangudu@intel.com>, Varun Gupta <varun.gupta@intel.com>
Subject: [PATCH v2 1/5] drm/xe: Don't allow disabling multi-queue on PF
Date: Thu,  3 Dec 2026 19:14:04 +0100
Message-Id: <20261203181408.362175-2-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261203181408.362175-1-piotr.piorkowski@intel.com>
References: <20261203181408.362175-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DB8PR06CA0043.eurprd06.prod.outlook.com
 (2603:10a6:10:120::17) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|SJ0PR11MB6624:EE_
X-MS-Office365-Filtering-Correlation-Id: f486e274-9405-4940-4116-08df51694032
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|1800799024|366016|376014|18002099003|22082099003|56012099006|10067099003|260925021311599003|260925022911599003|260925021911599003|261102123227099003|261022075727099003|261022105027099003|261021121427099003|261026140227099003|261028144727099003|261009223027099003|11063799006;
X-Microsoft-Antispam-Message-Info: EDzbxsw5PEo0I2F9Ni2ijgBDR2PyU6bRhsWVwiCNb4SpSbINkG0z5jbD5xB6ww9CMQ4IZtOkzUlFO7DJcFvm6Gdf2iiCFc5fSZ6S7B3PxlK0TGdvt/L7cpQTCWYKgr1TKg1Ny/wUsY4fk2n3bKztNBucuqlmeM8UnSh38vdDKUl4siKwRB0XI9K1B9eAoTQksFXW4CqDJjKhHAhV63ZIEbhqUJUTP/t0RfvQOMoYHxYLWNaAu70i8/t8BHQdAsg2P3pgYoX6osKKO5ijvoUBUDRVwa9gWBpjS6L8ssClgjNWwfQvCa4NeJ5AQxf/AsauvmvvLRnVYI3XSdMnk6Ee/N57ig1BPv+HhOS2fuaV3eLRtQNeRKHL2+zSkZy/pBG5uybiu2rh8JY+oammCz3iKO7cyP5edDxJktI2aya4iadxdaNxXsQO8T5fFHbA07OvVheZ/AR1hARuhRodTN610K62hHONyPZLA26z0MxC+0mnx+YS5nsBM2cX4kFnlxMRb2/JIt6Ox1IMm9R32ppDo1uJfoXGFjt+rndOF+/BLjExpq8DMU/b0LxfxAZksJGRjpOZCHwmz9j+Zp8hhla6KEklR37f9XWST6iUEAwwNBYmZATzpY4DvjQQega+eK5bS1kL0XMM0PWXErqP9pkPxbnlTqDiuJ+JPaWQddTX5ko=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(1800799024)(366016)(376014)(18002099003)(22082099003)(56012099006)(10067099003)(260925021311599003)(260925022911599003)(260925021911599003)(261102123227099003)(261022075727099003)(261022105027099003)(261021121427099003)(261026140227099003)(261028144727099003)(261009223027099003)(11063799006);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?UHhBUTBINVMvWEFRaXZ0WGdRRzErdWhLWUV6UVBGRVJpZ1d0NWFyZ1FFcFdZ?=
 =?utf-8?B?ekNKZHdqNW4wbkJrUzR6djJoSHNlaVJ1S0w3Vy9wQkpxcmg3L3JEWXFldWdt?=
 =?utf-8?B?Rk5JQlIzbjEyWlRaaFo3WEtWeUFEN0VHZjRFWlhhNDBIOTdyaFhxY2FuRS9j?=
 =?utf-8?B?a2k5VmFpb1M3Y0ppUkNNV2w5MWc1TFRtT2x5cURFdUV1NmpBZ2VVeEVqRXEy?=
 =?utf-8?B?Qjk5RzdyNElGYTFvVzVWck41cHNUTXMzdXUvbjdOQ24vQnlvSTkvdnh5Q1V4?=
 =?utf-8?B?QnRtTWFycEZveWR1ajJzTDJxakUyd08rbHZ4Mml4RzhUbk1GakRqSDFjM0tw?=
 =?utf-8?B?R21KM05XYWVwSmZCcUxEejJwRjFLZ2tlc3pGYnhMZVVJdnIrSzR4RjRGZTBs?=
 =?utf-8?B?UDdkd3hCOWRXMFErMkU2aUlINGhvWE90cDRDUnZpMEJNSU5CaitXd1dZaUdt?=
 =?utf-8?B?bkNKUTByQXlmY0wzdEs1SnM1UEdwUmhRcnFQVFlZRjM2VE83V2JMWHIwczZ5?=
 =?utf-8?B?UkZaOGpLZ1czTWxhOEJJMHIrcUZ4TzFZSXk2aHVMLytHNjVaOVo1Q3ViNC9a?=
 =?utf-8?B?dEhxNk5mWWNmR3hFcVgwN0o0Nms1eHhHejd5ZHpFSnhVbXRPNjhsa2hEazBr?=
 =?utf-8?B?QVhKOFc2NEpTUDNvb1pQeFhoRVpTcEJ1M2p1M1kvTXFBTm92VVZYdFlnOFRC?=
 =?utf-8?B?MTlZNG5HR0JqNzNOcmVrdzBPZ0RoZG54Wjc2aWlRUndMM3VFNGNNMXBYdkpQ?=
 =?utf-8?B?Vzhyc0hFNDBjdFZXWFByZDFGK0o1TGV0azUvaktFekVvV2RRUmNDNnFhZEti?=
 =?utf-8?B?WDhSZmhPdjVUalcreTlXOEhobmVqeXJxbFpJWHhWbCtIRjYvNE91VG1IMDQv?=
 =?utf-8?B?YnNLVXdLTGZNOXMzdVgwN2xWZ1FHaE0waVdXTklnTzU2bGljZVpoUzFpRHcv?=
 =?utf-8?B?ZjQweDltU0JKTFV3MDB5U1M1dXBFVzhOdjdqM1NWQkY5RklDaTZkaWxKV2l2?=
 =?utf-8?B?dFBHQ3NsTGhnRWNUUjQvbzJzd0tnRWNrTUJndGs1YXpZcmN6c2RzNEVwZG9a?=
 =?utf-8?B?eWdjQnV3TjF6UVRpUW50U01LN2lXaHdHTjBJc0JUOHpQb0FwNFVpT3VyeGdo?=
 =?utf-8?B?V0tsVC9IVVJsaE9ON1F5TEFZcktGY1VuMkZ5alkwNENoSTQ1WmdRMUZjWEtD?=
 =?utf-8?B?ajhsMWJsUnhXdkpyZGFENER3SStNMVFBdk16enhlM1RHZEtoelc2N0VNYWpM?=
 =?utf-8?B?REtkSTUvOFYzTGRyRWtUaER5ZnozcEZOSk1RTmNGT3RMV2dTY3FuaFNnM3JB?=
 =?utf-8?B?ZUlJL2hMQUxIQXgwUnl0VVhUekljUGVidnFhYzNkSk9OVldEMG40cGZEMGtj?=
 =?utf-8?B?QXhJTDlUOVhrYnhkVkdkR0MvbXozaisvTitMVDhSOXpTblMyckJHUXRvTjB2?=
 =?utf-8?B?UzVscEdzdGU5Tk44dnhNVzZlK2lYbHFoeVpJb1c1SkhEaGFrb2dlOXpiNFg4?=
 =?utf-8?B?TytIQnRhTitnQWVIQnQySHR1cUUzR0ZldjZhRGFXWWpzUVhLek4yR0tqUjZp?=
 =?utf-8?B?TVcyaE9GY0F2SUQ0N2ZMdCtKUTR3a2d2SVMvdWZiQ3huc0JJblJ0bXhGQ1Mw?=
 =?utf-8?B?THlpSXpiaElxWmxvRXNQdzFCMHM3bEljMEd0MHE3VXhuai9iV0IvKzFabzRy?=
 =?utf-8?B?ekh2QXZKWEg4UGV4T3Jkd1Nrb0hNZk5XMUQ3OXMvbmRtUnlUTFo3b1dNLzdQ?=
 =?utf-8?B?WTc5alZtcmcvUmhzd3RiVlhHL0tWa2dzdEt3Z08vcTRxZVcxOHNLanRoSzN4?=
 =?utf-8?B?ZTQ5cVo2WWN1Q2swQUNnR2ZXOWQwbEYyS2FYZXFyUGxOMkpjZUc0SGJCMVVM?=
 =?utf-8?B?YkpodERFdnU4eFpUZDhLYjQ1Mkdrd0VvZFBZTGxETGc5NjM1NG9WQ0pTK0pV?=
 =?utf-8?B?SVFOalplMDI0YStHb3U2Qnl5QzEvY2VyTXRNREd3WTNkNzExOHl1VzZaaXdN?=
 =?utf-8?B?aXd5L2dSTjNQelVkQ0FIWGNlRHliemlLUGVPTEtwOWhMbWJDNTVJTlRvL0hC?=
 =?utf-8?B?M3RzTHlZOTZ6K0JqZFlha3lMM2poZTExNlVZdHhMVUg1bzFVNlU0MkFUNDdn?=
 =?utf-8?B?TVZBVFRiZ210Z0hJRmV0YlNScHNNVGRwcUsrSkE1ZWtnaW0yZW5mRklYcjhC?=
 =?utf-8?B?ZmIzUEUyaEs5c0NIUTFzUVkzUENaQ0o3dlBnQ1BsaVMzYmhiRFg4a2Z0bjcv?=
 =?utf-8?B?cnR3aThBZitJODdWTzQ1akpzK1lVNFZRdmQwU2VDY1U5NXRsS1l6WkZhSS9r?=
 =?utf-8?B?alZPbUtFdmhPN0pSNmszV0NKZmsyMkN2dXVPaFNLaStnYWM0RWM2SHBoT2Uw?=
 =?utf-8?Q?X851CDVCkS5yaz5Y=3D?=
X-Exchange-RoutingPolicyChecked: D415I0Ea7RNaoQzh6f51AKHTy6cZEFXmXjYJcyGgTIGEJLM/PQn8GSeItf+F2QlH5AsLbwU1Szc+JqphEDYoYg+RiG5D9ze9xi+vAR9XQRPUvSF4cTx+bjmswgTV5TyhtuoxlFo2GjV0KjLu0Fu1wZhLOThXwB7/MwTyomLxt0lwXODIEPEY1IjyhYCgb/TTpNc3ENABE6tfFB8SAeloK05a6F0Em7aRHD6g86Csd+iZyyua+lOJvUnZ8vcZizlMl3IL1At6rB4h2XeRWlRvyW6XGFKblicvBFno2NIOyuT0g4otEWcsNZE15pE+IlUMSE21Ojsu2MkqZK9X+kyk9g==
X-MS-Exchange-CrossTenant-Network-Message-Id: f486e274-9405-4940-4116-08df51694032
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 03 Dec 2026 18:14:20.2435 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: hCgNtznEmHic9/VCrsPN4Pu0Bvz69xO3kYDrMpj1+dvLddYnnYc7noyvHhWPtf48/NBJnW7TUNiZyQLtBEUhj1ogf1Anv6yoXguQycLtrtI=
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

From: Piotr Piórkowski <piotr.piorkowski@intel.com>

Multi-queue can be disabled via configfs. On an SR-IOV PF this also
disables it in the GuC, which is shared with the VFs. Each VF has its
own configfs setting and may still expect multi-queue to be available.
The PF also has to prepare the VF resources needed by multi-queue, like
the GGTT layout required by Wa_14028597154, and it skips that when
multi-queue is disabled on the PF.

Fail the probe if multi-queue is disabled on a PF that supports it and
tell the user to disable SR-IOV (sriov/max_vfs=0) first. Disabling
multi-queue on native and on a VF works as before.

Cc: Matt Atwood <matthew.s.atwood@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Satyanarayana K V P <satyanarayana.k.v.p@intel.com>
Cc: Tangudu Tilak Tirumalesh <tilak.tirumalesh.tangudu@intel.com>
Cc: Varun Gupta <varun.gupta@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_configfs.c | 6 ++++++
 drivers/gpu/drm/xe/xe_pci.c      | 6 ++++++
 2 files changed, 12 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_configfs.c b/drivers/gpu/drm/xe/xe_configfs.c
index 3a05e1cd9dda..9ad07ee4f58e 100644
--- a/drivers/gpu/drm/xe/xe_configfs.c
+++ b/drivers/gpu/drm/xe/xe_configfs.c
@@ -139,6 +139,12 @@
  *
  *	# echo 0 > /sys/kernel/config/xe/0000:03:00.0/enable_multi_queue
  *
+ * Multi-queue can't be disabled on an SR-IOV PF, because the GuC is shared with
+ * the VFs and each VF decides on its own whether it uses multi-queue. Setting 0
+ * on a PF makes the probe fail. To disable multi-queue on such a device,
+ * disable SR-IOV first, e.g. with ``sriov/max_vfs`` set to 0, so the device
+ * runs as native.
+ *
  * This attribute can only be set before binding to the device.
  *
  * PSMI
diff --git a/drivers/gpu/drm/xe/xe_pci.c b/drivers/gpu/drm/xe/xe_pci.c
index 0c6bc82d917b..1a457b3f8d25 100644
--- a/drivers/gpu/drm/xe/xe_pci.c
+++ b/drivers/gpu/drm/xe/xe_pci.c
@@ -931,6 +931,12 @@ static struct xe_gt *alloc_primary_gt(struct xe_tile *tile,
 		!(GRAPHICS_VERx100(xe) == 3510 && xe->info.step.graphics < STEP_B0);
 	gt->info.multi_queue_engine_class_mask = graphics_desc->multi_queue_engine_class_mask;
 	if (!xe_configfs_get_enable_multi_queue(to_pci_dev(xe->drm.dev))) {
+		/* GuC is shared with VFs and PF must prepare their multi-queue resources */
+		if (IS_SRIOV_PF(xe) && gt->info.multi_queue_engine_class_mask) {
+			xe_gt_err(gt, "Can't disable multi-queue in SR-IOV PF mode, disable SR-IOV first (sriov/max_vfs=0)!\n");
+			return ERR_PTR(-ENODEV);
+		}
+
 		xe_gt_info(gt, "Multi-queue disabled via configfs\n");
 		gt->info.multi_queue_engine_class_mask = 0;
 	}
-- 
2.34.1

