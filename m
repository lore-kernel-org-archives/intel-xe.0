Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B7C1C606A31F
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 10:47:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EBr/Y5AW
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7B32910E4CA;
	Mon,  7 Dec 2026 10:47:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5579910F206
 for <intel-xe@lists.freedesktop.org>; Mon,  7 Dec 2026 10:47:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796640444; x=1828176444;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=G2L8kRJ5doZnCK8p0hWSLU2Z6paadJ0WRXTd1qcfyBI=;
 b=EBr/Y5AWQPiVlLZx7GSRvT+xvLXc/bFI5/cV6nDN2V4qbR/SHYkhJ5tb
 Xxj2WGRwhEHOlvv6hvoI6p7Ez0x71vEW2DnJ5K7X5NCcQCHpQICkS4j8L
 5x6qZ4IMWaIJV+nGUPFh9JOhWj+cI+adXI6EAr3vk/lk8aKOncl/c+vab
 E69XkryXxzuq/ihiQ1QH6GiEqPhWtq8I1/ed519trQ07CKcx3MbLbNvDo
 rnEn0dCWoyzrSJSOsDY21m+8Sy+B6mHHafufD4w2d/jcjeqmHx93PEna2
 ynCtt1qPq/fCLExrekhHEyw5b6cbYK6QcfuGduqj6uruddlLrDelEfvEb Q==;
X-CSE-ConnectionGUID: 1HPLjX4fSPWNsIKrlo724g==
X-CSE-MsgGUID: 8HvTO07NToSzx4YXRtKg4g==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5565243"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5565243"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:19 -0800
X-CSE-ConnectionGUID: Gavoh2PYSWOx/QYGFX73ow==
X-CSE-MsgGUID: mML+7xx+QhCwvzXL6q/7ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="15255861"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa010.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 07 Dec 2026 02:47:19 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:18 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Mon, 7 Dec 2026 02:47:18 -0800
Received: from BL2PR02CU003.outbound.protection.outlook.com (52.101.52.12) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Mon, 7 Dec 2026 02:47:18 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=lFenAZEGR6NokJJyKNC+hOiA4qAhyuHNLQtUmjfJb0GFbGftRo6SuuWvaHu1CPHtRthCPgmNOAxNLGMZ7b4CGSX+4ypypn+S3XmybRA+8CNWjm1WRnexyASpHxagrho7QjXfC/ZMn8C3y8uwi7IZNQVPsp1Qlpaw2QUpsu5nSXbu2TnItSBf1T8nx7dmdzxBfDijdL+SpbIOXScLMJ2KmLJFuWu/2fSzIntylwIFy8IFzkEfTjVXu9hHVaqAS889kZrMhxE0AP/YMGK7aJoichH76/lFDGs8qhieHHEw4S2e9YOON0u6hM5AvkgL+zo8TYN9ow1/z/rh7QQlrVlm5g==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=G2L8kRJ5doZnCK8p0hWSLU2Z6paadJ0WRXTd1qcfyBI=;
 b=nO1PifD3VbUs/4RGE3+8TREekZQyyOEekFQEfXnPSXksaf40UTUrYtmE4KLvXdHt5Ln8w6qbm4WT8rQ4vc6huLUxzaUGwGlwfBcEgUaSmjSvDqWyq0Z9rxqmZ1IX7TITUbcgfbK9nhDfsB+7gD/lIQ8Vc3DigVJzMFaTe72tWSjXAGTsW3OEnlZ2Ray8YPohbkR29DxP1BBM8xrg5wxM9pN7QJr+dR3hvQZNBSY7oeOtSIlXUatWm8l6uY6Gp/FGYZv2JNnjXDh5Wer2shqy0gOiN+Ur0seljWvIgh0Epedg1fK773xx9p5HqUlkjEo2iELSMQfVnscinL5SGnXk/g==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by LV8PR11MB8698.namprd11.prod.outlook.com (2603:10b6:408:205::19)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Mon, 7 Dec
 2026 10:47:16 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Mon, 7 Dec 2026
 10:47:16 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v1 07/12] drm/xe/pf: Define VGPU profile KLVs
Date: Mon,  7 Dec 2026 11:46:21 +0100
Message-Id: <20261207104626.649886-8-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261207104626.649886-1-piotr.piorkowski@intel.com>
References: <20261207104626.649886-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: TLZP290CA0002.ISRP290.PROD.OUTLOOK.COM (2603:1096:950:9::8)
 To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|LV8PR11MB8698:EE_
X-MS-Office365-Filtering-Correlation-Id: 841228ad-c8c2-434b-7a7c-08df544f757b
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|366016|23010399003|1800799024|376014|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|10067099003|261102123227099003|261026121527099003|261026140227099003|261021121427099003|261021123027099003|261022105027099003|261022075727099003|261028144727099003;
X-Microsoft-Antispam-Message-Info: W2QXbMwwv3a1kgCTgSmyWiomValXwUSZ6MmQg+SKIisPWqwBibFbv2Z6BxZalkWi0RUv7yoZ2wXwuSCvsvagsT1zAfnzXxigr3aYPN2kOyAtWOsoCO8zr/vb/ph19/y+NKmz6gDNJyLLoyFlhX6cNFXnVzUXrRyBsYn0GEsiRbmBoBQ3suqyl8HhtWfEyD+g7ZfhiDNFH5qAWCwXGB71TtGYuWVYZRhkEE7Vof9gnWVAGxhEksxdlTVDGOsZEFi/w5SEvA9FjCxdTlDb4XexRnWWxWDIoERHbOABj13D/+iRs32kEc7FIy1CoDcX0CSNwe/uC9QuKmXjf73xL6BFSaGL7SotpEGSwqWLytSdYTx68H/cxfJLEGkEi4sr+4MMWhuESMGpbXGKjTRce8hL/NIZbX8i+ZI8a8V7JM7m7LDYqlqsg6YPR3dMeiGfuPDlBLPjfW6NBlxcGz9g7kvUb2SzDyNQYSSNn3AAN0Cnoi0Fdmr93kWMzaj6VcMPEgjY2DYQiHcDaPAeSlbcPCwbEHaooZ0lIFKk88TDC1EfDdckvI3OATxcp/vIZwPds3TFVTvBPPy1dorGCT//II+0TW3Wk2uvnOx2CRBVL+LCde7f2fm4fI6iPu9LjZEPKCNbCJkjwl3V9ati/qa1S+kfBAk7tPvKMgV4NOwFFyVejMg=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(366016)(23010399003)(1800799024)(376014)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(10067099003)(261102123227099003)(261026121527099003)(261026140227099003)(261021121427099003)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?WDNWcjJiTWk1QWNKcXRRUGI4a2RLWjNLVUhrQ1RBKzI2RUtLYXc5Umk5bE4z?=
 =?utf-8?B?dHJsR0RwOXVMaFZteTI1a2ljWElLRjE5b0xwV3h2RXpZcEliUWZYdWNkaGov?=
 =?utf-8?B?SU9BYlc1N0pBMEJtbnNlSXBJT3hEemtQT1Azc1RJSkRZK2tQak5wMTByOStl?=
 =?utf-8?B?KzVvSjNPTWN0bFVKcmtIN0lIYnVSdkRQbEdOTXA0OWlCUnRYWU9lb1dyc3hU?=
 =?utf-8?B?Q2ZwR0NxY2JPSXJyRFJWMnVEaVdmMTMreTJZMENFZlFDNjVXRmt4TG1UM0Ry?=
 =?utf-8?B?eGNwMUVhS1dteUMwSVZhY3k1RndBQ0NieUo2YXQ5WE9VNzNmRzk2THJ1czYw?=
 =?utf-8?B?alB2V3Q0RGdUUXVoSytIYWYveGdXTHloMGZMcDRDWFoxRk9xL2YrNU5iejI1?=
 =?utf-8?B?VVJQSXdyaXhGNTRDbk1BUGFFb3NqYm93VTQ0ZU5CMnQ4QURNSDFDYkFUZFBJ?=
 =?utf-8?B?ODZKM2VGdzBmKzVMUnVnZk5iMkxQT0FrMFhTYTdpNXA3SnFmTlA0L1BSMTY4?=
 =?utf-8?B?TmFoeGRDM0FTc1lWZS8zSGk2VmMrQURqdDBJTWtTWFN1MGhNYXpCQitHTGxM?=
 =?utf-8?B?K0s0cDFkaENBeXhaTWZpWWJSeVZCSmRFSmtGWlNiVElvVXpCVnhIM1N5VUw5?=
 =?utf-8?B?T2Mxem95NEVMOUQ1ZjZ5TG9LM29mU1ZkcnEyYnYvYVNxWkpGRXdpdG5HZzZT?=
 =?utf-8?B?Tm0vQ2FoR3ZSejgxOS9SS1g1RGE2bU52ckNWZ0x1OGllU3RaKzN4MEtNemkr?=
 =?utf-8?B?eVhMc2tuTHppeVlUKzBsR1l4YTI5TjFycm5HMEUxazhieG0vQ0VmNVZBeWlp?=
 =?utf-8?B?Nyt6N0JZYnN3RElJR3dUSlVhMHVyMnNpY1UycFo5UDAwVXp3VjYzTWpPdi9W?=
 =?utf-8?B?VkZpUEdJek9BdkZEekdGOVNja1lJYjE3R01JWUYxUXMzdGdkR3ZIWDVBcjhr?=
 =?utf-8?B?ZUtGSlB5SXhrd3dMWllZVWxONnN3NHAwSEtBOFpCbG1vRjB2RWlPSncyZWZt?=
 =?utf-8?B?V1phN284aDFzdm40YmRTVjY0THJyZlhUZ2o5VHFQSTBQS0QwUy9MenpaNFdN?=
 =?utf-8?B?UmVsVjJjNzBMbHgwcUhpdy9kbWZ5dmxtT1dweGFEMHNycUFPSUhTdmVtQk5q?=
 =?utf-8?B?M3BweU0weDZEWERvcG5JSEw4VTZqTkoweWZmMVdKSFRCcmJaTjN6b2RoalZY?=
 =?utf-8?B?Nnc5K3FPdG5YWkNPZ1NjWDFYQW05SzVoK0NkcnFyZ3VBSnpMejZ5N2s0S041?=
 =?utf-8?B?ZkJVMHI0aEV1Qk15ZXBXTnRsYUJsT0dUY054elU5WEczVGpwcWRzNlFDeEhx?=
 =?utf-8?B?ZVlFNkIrWDEwNXJyVG9QcWVrSzNQNlpOVmJrSTNoT3lEZnVIZmptZWphanU5?=
 =?utf-8?B?RFdPb2RCZkVxVVkzZnVMaXVWWklWb3htMjZnMVBiYkp5ZlRPL1YxQ0ZFL2kr?=
 =?utf-8?B?RHBDWFVUYnVyZVE1UDBwbDJQYlNBcjkrQXBIVXF5ODFZWTcwbEdWc3VTRXl1?=
 =?utf-8?B?WUJVem5NSG00bXo4R3AwMGVxaUo3cWlPVno5SzB4SVBua1dwMWs5aks3N1N2?=
 =?utf-8?B?eGQwNnhSeVRxZHc3YnAzK2tZL0xUVGVFUjY5Z1cyRWFXbFNndmd4TCtIUUlE?=
 =?utf-8?B?M2h3bThIYlhMVEVBREpQTkQwRWV1MXJuLzdjWUh4OFBBR3hqTGNVQ2hVL3Bo?=
 =?utf-8?B?Mk8zQWZQek0yaHQxU2RzejlTSXBvZVZiOTQ0M0c0V21hWHR2T2ZvekVXREI3?=
 =?utf-8?B?Y0NwU0svTU03dFpEVFJRdGZxZ0svYUEyU3ZnQy8yL2ZaMk5PR1hCeCtOQlRi?=
 =?utf-8?B?MUthTkFZYmtHMDB0Nk14cVkvaUlMNXZucXNkdE9lQkxhdUI4bjg4Y2pSV09w?=
 =?utf-8?B?U1BuVHZJcTVXSlRIc2RnK2hTZE0zcE5XUEtQei94aWlHMHZnMytFVkY4VllD?=
 =?utf-8?B?RE1hdXhEQ2NhUUJPb0lmeDN0YkVyUHVLZldWRkl5TFg2cTdKNlBZK25PTEU3?=
 =?utf-8?B?VnplbzhNcUdGcy8vc3UrREZqbXlReVNIelFtazVFWXFnekRqSVFpSytsUWwz?=
 =?utf-8?B?M0ZIUjRJTlBuOHdpZFNKdmRWZWEySWUzT1lnSy9TeDZqSS9EQ0dVTXdVcXBl?=
 =?utf-8?B?Z1huREdaQ0hacFZ2YU91MTgzQU16SFVLMnpTQ3psQlR2R3BHRlFrQnBWWkZB?=
 =?utf-8?B?R1dLY2lleGJvNzBFb2hJM3MwY3NWcjU4cFRzYmVoUjZKNFoyalZSVkpVMjIv?=
 =?utf-8?B?dStFMGhIeXJyUUw4ZVA5bFZyc0VSUUhWbXprODhNb2UrSG04TEx4M3FRM3hU?=
 =?utf-8?B?aGZMRFhnSGFDSnV3cVlHZDh2SU9lMkNhUENpUEwya3AraVVxaHZyMjRNSVp0?=
 =?utf-8?Q?cFCdh5RH7JdIwupY=3D?=
X-Exchange-RoutingPolicyChecked: Meu5aQb2STc25lWcgy+ka9vJSMRIRyanS6uBtlX4v2tsoNR4S5SSjaOu2fF+5e5aUTva+1rqKR6bpQH/bLn6+f/5d3HWKrDwVNB5VNJTKHXQYHW+TdJG7aRrXTl9PeYkb+APh43pnKD5hCHTavKUPlhAA5aILV+wMwTMqYDvhdtZfic7lYIIwFuP8/pBt5HuI4auXLC7oL+MdbSXZDEWagFdv5rawGAnU44dZDVhamagX4TUOKy7OJvNQl2ByXkYv6ZOYaSh+tEngfSk5KBk+mJbQuq0s2ZjBxN5MoU3/Z4znAEpZYPcrx7gJlENnzKKNYrPrJm2DU6wNNLDh/IALg==
X-MS-Exchange-CrossTenant-Network-Message-Id: 841228ad-c8c2-434b-7a7c-08df544f757b
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 07 Dec 2026 10:47:16.1133 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: w4qrADWlxEPpW2EPpmmgX2FIPyHAHCjlHw88MaOl8ioezTQi0+GHzyvqkOM5jICtyPMCy+e5UVgkOGZglMT8bX0v/g+7lP7grW1xP7Nqruo=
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

The VGPU profile defines set of configuration settings for the PF
and VFs. We want to store those settings as the stream of KLVs as
most of these settings are already defined as GuC VF config KLVs.

Since the VGPU profiles blob is an ABI between the driver and the
tools generating it, define also a blob format version, to be able
to detect incompatible changes, and a list of the PF PCI device IDs
for which a profile is applicable, so a single blob can describe
profiles for a whole family of devices.

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h | 48 ++++++++++++++++++++-
 1 file changed, 47 insertions(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h b/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
index 3b557e56892a5..c58ebb700f24d 100644
--- a/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
+++ b/drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
@@ -11,12 +11,40 @@
 /**
  * DOC: Xe Driver KLVs
  *
- * The Xe driver uses the following keys from the `GuC Reserved KLVs`_ range:
+ * The Xe driver uses the following keys from the GuC Reserved KLVs range,
+ * starting from GUC_KLV_RESERVED_RANGE_START:
  *
  * _`MIGRATION_KLV_DEVICE_DEVID_KEY` :
  *      PCI device ID of the migrated VF.
  * _`MIGRATION_KLV_DEVICE_REVID_KEY` :
  *      PCI device revision ID of the migrated VF.
+ *
+ * _`XE_KLV_VGPU_PROFILE_KEY` :
+ *      Device VGPU profile KLV group key.
+ * _`XE_KLV_VGPU_NAME_ID_KEY` :
+ *      Device VGPU profile identifier string KLV key.
+ *      The name identifier shall be sequence of up to 15 digits, underscores,
+ *      lowercase and uppercase Latin letters (without the spaces).
+ * _`XE_KLV_VGPU_NUM_VFS_KEY` :
+ *      Number of VFs supported by the VGPU profile (at least 1), but not more
+ *      than the number of VFs supported by the device.
+ * _`XE_KLV_VGPU_DESCRIPTION_KEY` :
+ *      Device VGPU profile description string KLV key.
+ *      The description shall be up to 255 printable ASCII characters.
+ * _`XE_KLV_VGPU_PF_CONFIG_KEY` :
+ *      Physical Function (PF) VGPU configuration KLV group key.
+ * _`XE_KLV_VGPU_VF_CONFIG_KEY` :
+ *      Virtual Functions (VF) VGPU configuration KLV group key.
+ *      It contains the GuC VF configuration KLVs, where GUC_KLV_VF_CFG_GGTT_SIZE
+ *      is the GGTT size on each tile and GUC_KLV_VF_CFG_LMEM_SIZE is the total
+ *      VRAM size, split evenly between tiles.
+ * _`XE_KLV_VGPU_BLOB_VERSION_KEY` :
+ *      Version of the VGPU profiles blob format, with the major version in
+ *      bits 31:16 and the minor version in bits 15:0.
+ * _`XE_KLV_VGPU_DEVIDS_KEY` :
+ *      PCI device IDs of the PF for which the VGPU profile is applicable,
+ *      one per dword (1 to 64), with the device ID in bits 15:0 and bits
+ *      31:16 reserved (must be zero).
  */
 
 #define MIGRATION_KLV_DEVICE_DEVID_KEY		0xf001u
@@ -24,4 +52,22 @@
 #define MIGRATION_KLV_DEVICE_REVID_KEY		0xf002u
 #define MIGRATION_KLV_DEVICE_REVID_LEN		1u
 
+#define XE_KLV_VGPU_PROFILE_KEY			0xf0c0u
+#define XE_KLV_VGPU_NAME_ID_KEY			0xf0c1u
+#define XE_KLV_VGPU_NAME_ID_MAX_LEN		4u /* 4 dwords = max 15 chars + \0 */
+#define XE_KLV_VGPU_NUM_VFS_KEY			0xf0c2u
+#define XE_KLV_VGPU_NUM_VFS_LEN			1u
+#define XE_KLV_VGPU_DESCRIPTION_KEY		0xf0c3u
+#define XE_KLV_VGPU_DESCRIPTION_MAX_LEN		64u /* 64 dwords = max 255 chars + \0 */
+#define XE_KLV_VGPU_PF_CONFIG_KEY		0xf0c4u
+#define XE_KLV_VGPU_VF_CONFIG_KEY		0xf0c5u
+#define XE_KLV_VGPU_BLOB_VERSION_KEY		0xf0c6u
+#define XE_KLV_VGPU_BLOB_VERSION_LEN		1u
+#define   XE_KLV_VGPU_BLOB_VERSION_MAJOR	(0xffffu << 16)
+#define   XE_KLV_VGPU_BLOB_VERSION_MINOR	(0xffffu << 0)
+#define XE_KLV_VGPU_DEVIDS_KEY			0xf0c7u
+#define XE_KLV_VGPU_DEVIDS_MAX_LEN		64u
+#define   XE_KLV_VGPU_DEVIDS_DEVID		(0xffffu << 0)
+#define   XE_KLV_VGPU_DEVIDS_MBZ		(0xffffu << 16)
+
 #endif
-- 
2.34.1

