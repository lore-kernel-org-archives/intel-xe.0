Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B4D10606A682
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=M2EJFvRk
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 7C57F10E497;
	Tue,  8 Dec 2026 10:08:12 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 81BEC10F8EB
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:08:06 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724487; x=1828260487;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=QNljucKyJETr7puZhbvDbuCtTQ6ays9Wk36adarWCec=;
 b=M2EJFvRk7xvRfxR3njBnLyKK4KxU0nOqwYEdx+ivOA+L1eYVQ02J2/nb
 9RFhBsENiQgtnLz8c3gL6ipWNSuU+nsnEbidNEMJDxc/cFONq++uOkrth
 u6TMmuKDcVRbh5eQ+GanRaA3RP3YqmDXDUPDs0Yz9EahtaB/K1dOM76kb
 moZuUMNvsoJs5KaF8lHT7qEp/fo15fumRLvRtaixv2r1G3wyr0KIquMDD
 KtSopd7VCLi44OridYTT0lqr5F3Mzgmhj+mjd9FCU06/lrMH7/wMLXqsz
 8M5ZSKEJFHLgVFo/xZ4+B1TFcZ+Qc18kGkYvL7c1aSqzNrqS7Xbx090pN w==;
X-CSE-ConnectionGUID: 3Q10oA5IQVWcoGtl8RTQ3A==
X-CSE-MsgGUID: DOAFq1aQRJGUDFBaIpLqwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5516791"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5516791"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
 by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:06 -0800
X-CSE-ConnectionGUID: l5WjLAiESbKtyV775r5VHg==
X-CSE-MsgGUID: 24irQY7rRLyVsqiGfePkVA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15187674"
Received: from fmsmsx902.amr.corp.intel.com ([10.18.126.91])
 by fmviesa003.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:06 -0800
Received: from FMSMSX902.amr.corp.intel.com (10.18.126.91) by
 fmsmsx902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:05 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX902.amr.corp.intel.com (10.18.126.91) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:08:05 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.38) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:05 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=yoVqaMeVKe/OhhFcIydV/+UWx+LBh1wV1CFVdw92XWu5QfCNQnIhr3qs+RiZo7qJEYpT+EdUg8GTuIGhxH8suockKJMImwAbFEttjtfWHjy6glzYvtubrh5tiZNBS9qWaGTN6Dm3Zd8vYcE4B3mGdHUEk7KHXnXfSvxV/Yro6ChXyXPkyXlFFe9UbEegXpyq+LBgpV4hFaQtzFiHem2YkeAHhl+SxkC+C2drmC5JMHbS4EKhpYO5JeeYtBuK3gNdDmaOQR/bmurEtTZqwgidrtQxjCCzX59udAlVPlKfz0LHA7Ozy+HjxMs0jDuRJ+dozhsixm1AfCn1fwjAyUNcKg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=QNljucKyJETr7puZhbvDbuCtTQ6ays9Wk36adarWCec=;
 b=afkXPr8hb9nU1JKHgI2hMR0IrZIPHLCM7+9tj8RvelipvC5asF9+o2VFKIK5nnZxGGH5b1xh/vehuSGbBtBEeEKdu8AlAWZO/CdwmyykedFrO8MDzNdejUaTkXYYrCINyf1bpMXltOHQRClDoSdsab97SLcVh/Pb656yvoHGKIMN/JMFjC+ezbw30rHuhj9AzJadzGhfTjLZq3llwoIsb9b3nSv3MC7W1Zuhoio1mK2sCOHM1P4sxC4bakFSXwRzyUCTkABJKkk+29FMxTBxgpqbftbQPtih9JqdRTS10vGKjMUXMgEbxNZnIAHpyQDrm1zp2HJ2nR0ORVgVZ4vDKQ==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:08:04 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:08:03 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 09/12] drm/xe/pf: Prepare to import VGPU Profiles
Date: Tue,  8 Dec 2026 11:07:12 +0100
Message-Id: <20261208100715.967706-10-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0275.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::6) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 230325d9-e074-4dc2-ed3c-08df551325a3
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|6133799003|261009223027099003|3023799007|18002099003|22082099003|56012099006|261021135927099003|261021123027099003|261022113327099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: t172j7ciS0a1JMSQ0lNVtiLQkL1BEXzJl0Kq4Mn6dWMRorwuJ+GnWUX6jF6ytGqRoIfy3pieMtq7flastqGBCSFklDPDcnmyXt4Wzm52fDRoQ8ZtlTezdRlSvrc3hpydo8YNFPsNwQb1liHs9aGmPYUB2p/HG+O1Arvs5dHIkaEMeDAjsNVRWlAYRc8cQ63Zn4t6K9IxDZyLhhnj28UXA4SJZY1BZVy3WjTPZ4Ypuwi6lVzu77+QSulRPrC4k9yIIFvQm6zX+VGnFfXtBFi6xwoZcHt6dMJaSiuVdo0aTgaPBmB9BdFd2ARz7pY+sNCxHZ90uhip+h0Bnhx5zb1EF1G1pJ2H7c4dbtu5SkDwN8T0s0DKJF5EWH930lCf0vq15ipr0qw6UhuODMq2f0bGqDoHyt6X7GcpGAtVkK0S+JQ8RGmrNYvhr4B9BeHakc3sMdqq2EJd39LSliqQD+PO4meOPuoyRV+oxT/CaM8k0FEXNzLuDREhjVO2/9nM4FWhpO4hpORryVhqfghFy6yqkMXkKrhVNVhJt2P175QdAG2IrRZsWgrI4nacWaJBBpFf+KN8h/m1jWx+GGAfaqi66L+q/FJoXRDiRnGRHKMUTez5Ddcarh0x+oJjs71Meez7ubTDfAjYwhXqIYikKWkEQfGsBBrwssz/bMj53Eg22YU=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(3023799007)(18002099003)(22082099003)(56012099006)(261021135927099003)(261021123027099003)(261022113327099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?czhBRVNlMndweGkycG9XbGtFSEgxV1BMb08xWk9rYy9JNWsrZkdxajErQVlH?=
 =?utf-8?B?aXI0SW9KaUluSEcyUDdhUy9tdzJxdzg3R0p4T0NHMURGWC9SUEQ5aXFHMks5?=
 =?utf-8?B?SDdWbDh1Tjdwa1ZCckhOaTFxQ04xam1XbGFabng2TjBIVCtwblZqK2VQc0Rv?=
 =?utf-8?B?RFJhWTQxTDZCYkFHUU1pcGp3V21GZ2c2YUh0NDgwQmkvd3IzUStzeHo1dUJp?=
 =?utf-8?B?SHZBSmcrSVpKY1hKS28rZGhiSGtNa1BDZHl3cXJnd3VTSFAvTHhkbkhKK0Jr?=
 =?utf-8?B?T0liRmZQVkNVVnczSVp4TjU2VWVqanpKYy9MNG1XNVk3MW94ZC9IRk00S2pq?=
 =?utf-8?B?N2RoUlpRN3NaWXc5R1FReGgyamJPempNY1Z6K1lQRUwzQ1ZQc3pMOGh3azZu?=
 =?utf-8?B?RUw3RVpiQlo1V0pJQWFpWU0rRnp2V203N0wrcjFYa0JsdVI2U1ErVkRmUFl3?=
 =?utf-8?B?bjU0STRZbW5vNGVoVUtGUDlUZDVZNU9FbWtwbGphaVVQei9XWXI3LzNZQXhF?=
 =?utf-8?B?VkZPL09UV0VpUzNXZGVmT0JUWi81cU9kT2FhRk1HSGIyRWV5NFN5WnZwQ1ZL?=
 =?utf-8?B?UVJUYUpjVkduVk9XOVNyRHY3VFRsVm1VYzU2a0NqZEJkamVZWVg2aGtMWlZn?=
 =?utf-8?B?ZjlOdHV1YTNwMUU2M3ZPd3Z0MlRjSnY3aGQ0NjM5djRyOU54L3IxNVRUMzRo?=
 =?utf-8?B?NFZkTjYrMkNyK3EzMUFEaTJxRG1EVWtETWJTcE45R0RreGxwUXhHOEphaFFR?=
 =?utf-8?B?ZXI4elI2WmFuVlkvcVRRZWNhcmVXQ3JSa3lKUFNPd2ozc0Jod3VocjVqNTBV?=
 =?utf-8?B?SSt4eFFudUJLbnRucWt0c1ZqM25WdVU4RUZSamoveHU3WWM3RjVrdG1NcW9F?=
 =?utf-8?B?bWg0TlNmai92RnZwNTNGZ1FtZlV1SXdkRUVPcFN0elZxbGRXSVF5VXp3eDE4?=
 =?utf-8?B?Q0UrT1BaOGtJM0luSFhMa0pyRWVUdDhhWmRiWDVmWTNmZjVZbkNTY0pRQmp4?=
 =?utf-8?B?em9rOFFuYXRaRUlNTkViVFVhS0txYTNTTldERGhsR2ViV3JUYkYwUmlFV2Nw?=
 =?utf-8?B?YktBTlZzTEsvNGduVDVWUEJWenprRDVycjdvbGZ5RG1vRWtCVlVGSHhlaTRI?=
 =?utf-8?B?WFgrckZXeTBVMGJIWUZqZzhOdXBoOWh1bmF1S0NBazVpREF5UjFUdy9LTFVl?=
 =?utf-8?B?MWNMdG85azJGOUFzcDZlZmtvWG8ySnVML004ZlBWZWk2aVRCQU4rdDA1Z0NS?=
 =?utf-8?B?NHpqMVlNWGRVMmVodGRHQ0RVRmNkTUcxeG45aStQOE4wY3h3WitGbnpwMDFo?=
 =?utf-8?B?K3YycVprdFNHSjc1MDIwSXprWXRTS1ZYL2IrOFdmeVpqUFlVTml5a1ZUM0ZB?=
 =?utf-8?B?Rlk5RmdVcEtQblNsb1NWS1l3VFM3dnpOZjN0VmdVQlZBbTM5V0NJUFNCNTZi?=
 =?utf-8?B?aXk0VFowSnhWU25WUktyaEd5SnlEUXJTM2FwYlU5MmlEa0tVNEk5T2xrS0sx?=
 =?utf-8?B?U2VVQ0c5S1VMQ1ZxT2dyZlRCTFdhRVdNRC9telI1aSsycGF6WVZHeFYvN3cw?=
 =?utf-8?B?dEhZdG53NVBtbFdPY2E5VHJwMHZUMFIwTEh0alhXQjc3cmkyY1dQcXh1M1Vu?=
 =?utf-8?B?bXcwcE5LMFZ1QkFwTzBGaUFGcFd5NFpDbTlLZHp1S0NieW1tMlVkR25VK1N3?=
 =?utf-8?B?dCtydkdrSlhIQUFkZVBRa1BqNmV0ejFJZldMdWcxUVVjRVhHNXZpQUN1VnQ1?=
 =?utf-8?B?VUlmampjUjllMFZuMzh4Q1o2NGlNYXJucXEzNEVnMVU1cmozTFNuK2FxM01m?=
 =?utf-8?B?RXZydWRwbG5XT2xBeG1SaEZpQXhsZUZwZTJhTmwzM0Y5TmNZbUlQMkRaZzht?=
 =?utf-8?B?VDBqNHhIc2kyMW9vVEcram1oQko4REVBWlN1Vk5aNmVNRHlUL0JyNlBRS3Bp?=
 =?utf-8?B?ZEFGMTY0ZWdDVzRDOGtUTmloSC9jTnB0V2xLUmE4dXpnMFFCb0dHVWRiZlgz?=
 =?utf-8?B?QU44eDRKcGF4bjM1aXVVNkhEZXh0UkdSelFxVVViY2dTT3F1UEwrM2RFME50?=
 =?utf-8?B?SnAvRjhXRFdGeUFUR0MzY3ZFditoVzh6bmk2ditMQXdWekdjQjduL0w3dWtS?=
 =?utf-8?B?UXcwS2NOdXlzeDRwY2hoeDc0VW9zNHNBN1R1RWYyaVE4RUtHOXFtYjYxYlNm?=
 =?utf-8?B?amd5UGM1cS9jSWRYN0FnTzA5SU5WcjZ3Q0l3Z2M4dGZQY280L1NMS3p4SlZC?=
 =?utf-8?B?Y01YNjhOZUlpVTErNHU1a0FJdGk1c0ZIeGhwdWl5QndsQXVEdEZ4amNjaWd5?=
 =?utf-8?B?N0tQeUdycFZQS2VIWUdvTWNIZ2ZocEhpQnhDRVpqR3VVRU1VUUxKUUZtaHpo?=
 =?utf-8?Q?8osyadRKfjh7n6lM=3D?=
X-Exchange-RoutingPolicyChecked: IGHND33VMui0jCM830uDu3qpTbANUhBUaOK44saR6uCOi2EP/c0d2iEIjv/M8Xs8kI4l94VQgpcMLuQ3UNTRK8uTS9w2ikXJZePd0G9Jxh+ND2F2kqohnn/DHSF6kKOMQ0lMDnw3axLlf3zuTAcQF032M550oM30/FabRxXsaKNO+i7Q4iGnoyEGc2w6SqCSwPxn4sjyigi8qRiUM24viU7PDL2UdrBOPAwry8O/vXimm+wp4NqFpp8qskuSM3EJ+DKhScQlJjxFheHajGvlqWxPhJGwN36WnF95N5m+S/ZeiISq865LFB3xIDOqYFBFkXGneQsG59FZcJm5f2SsqQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 230325d9-e074-4dc2-ed3c-08df551325a3
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:08:03.8151 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: W/KWT2YnizWxbvkHNW/zNmmeAjRvJEtQB+/+CBNidbrNPWTCnHdhODyNis4rAzYhLVWwuhAE03RMfX84HLXOvl8qFZro+mHgF/PRgxLp2HE=
X-MS-Exchange-Transport-CrossTenantHeadersStamped: IA3PR11MB452602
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

From: Michal Wajdeczko <michal.wajdeczko@intel.com>

We don't want to hardcode VGPU Profiles for each platform in the
driver, as those definitions might be either introduced later than
the initial platform support or we might want to add new profiles
for new workload types. Instead we want to allow to import profile
definitions from the external source. For profile encoding we use
KLVs, as almost all parameters are already defined as GuC KLVs.

The blob must start with its format version and a blob with an
unsupported major version is rejected, while unknown KLVs are
ignored to allow importing newer minor versions. Many blobs can be
concatenated, each starting with its own format version. Only
profiles applicable to the PF PCI device ID are imported, and profiles
with more VFs than the PF is allowed to enable, like if limited using
max_vfs, are skipped. The import is all or nothing, and both the blob
size and the number of profiles are limited.

Imported profiles can be either added to the already available ones
or replace all of them, which also allows to delete all profiles.
Profiles can't be replaced while one of them is used to provision
the VFs, or held while the VFs are being reconfigured, or by the
blob without any profile for this device. Since other profiles can
be deleted at any time, copy the profile names when querying the
provisioning modes.

v2: validate the profile also when it is skipped due to the max_vfs
    limit (Sashiko)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 Documentation/gpu/xe/index.rst             |   1 +
 Documentation/gpu/xe/xe_sriov_profiles.rst |  26 +
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.c  | 651 +++++++++++++++++++++
 drivers/gpu/drm/xe/xe_sriov_pf_profiles.h  |  10 +
 drivers/gpu/drm/xe/xe_sriov_pf_provision.c |  17 +-
 5 files changed, 701 insertions(+), 4 deletions(-)
 create mode 100644 Documentation/gpu/xe/xe_sriov_profiles.rst

diff --git a/Documentation/gpu/xe/index.rst b/Documentation/gpu/xe/index.rst
index de829aecf8f19..203e45d876354 100644
--- a/Documentation/gpu/xe/index.rst
+++ b/Documentation/gpu/xe/index.rst
@@ -38,3 +38,4 @@ The display, or :ref:`drm-kms`, support for drm/xe is provided by
    xe_sigid
    xe_pci_error
    xe_vsec
+   xe_sriov_profiles
diff --git a/Documentation/gpu/xe/xe_sriov_profiles.rst b/Documentation/gpu/xe/xe_sriov_profiles.rst
new file mode 100644
index 0000000000000..869eec96eb72d
--- /dev/null
+++ b/Documentation/gpu/xe/xe_sriov_profiles.rst
@@ -0,0 +1,26 @@
+.. SPDX-License-Identifier: (GPL-2.0+ OR MIT)
+
+====================
+SR-IOV VGPU Profiles
+====================
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+   :doc: VGPU Profile
+
+VGPU Profile Blob Format
+========================
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+   :doc: VGPU Profile Blob Format
+
+.. kernel-doc:: drivers/gpu/drm/xe/abi/xe_driver_klvs_abi.h
+   :doc: Xe Driver KLVs
+
+Internal API
+============
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+   :internal:
+
+.. kernel-doc:: drivers/gpu/drm/xe/xe_sriov_pf_profiles_types.h
+   :internal:
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
index 7dfe28589fd11..bc582f15ab885 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.c
@@ -3,10 +3,17 @@
  * Copyright © 2026 Intel Corporation
  */
 
+#include <linux/bitfield.h>
+#include <linux/bitmap.h>
+#include <linux/ctype.h>
+
 #include <drm/drm_managed.h>
 
+#include "abi/guc_klvs_abi.h"
+#include "abi/xe_driver_klvs_abi.h"
 #include "xe_assert.h"
 #include "xe_device.h"
+#include "xe_guc_klv_helpers.h"
 #include "xe_sriov.h"
 #include "xe_sriov_pf_helpers.h"
 #include "xe_sriov_pf_profiles.h"
@@ -83,6 +90,23 @@ static void delete_profiles(struct list_head *head)
 		vgpu_profile_free(profile);
 }
 
+static void vgpu_profile_init(struct xe_vgpu_profile *profile)
+{
+	INIT_LIST_HEAD(&profile->link);
+}
+
+static struct xe_vgpu_profile *vgpu_profile_alloc(void)
+{
+	struct xe_vgpu_profile *profile;
+
+	profile = kzalloc_obj(*profile);
+	if (!profile)
+		return NULL;
+
+	vgpu_profile_init(profile);
+	return profile;
+}
+
 static unsigned int pf_num_profiles(struct xe_device *xe)
 {
 	xe_assert(xe, IS_SRIOV_PF(xe));
@@ -91,6 +115,633 @@ static unsigned int pf_num_profiles(struct xe_device *xe)
 	return list_count_nodes(&xe->sriov.pf.profiles.profiles);
 }
 
+/**
+ * DOC: VGPU Profile Blob Format
+ *
+ * The Xe driver can import the VGPU Profile definitions from the binary file.
+ * The file starts with the blob format version, followed by the VGPU Profile
+ * definitions, each encoded as set of nested KLVs. Those KLVs are structured
+ * as follows:
+ *
+ *   - XE_KLV_VGPU_BLOB_VERSION
+ *
+ *   - XE_KLV_VGPU_PROFILE
+ *
+ *     - XE_KLV_VGPU_NAME_ID
+ *     - XE_KLV_VGPU_DEVIDS
+ *     - XE_KLV_VGPU_NUM_VFS
+ *     - XE_KLV_VGPU_DESCRIPTION
+ *
+ *     - XE_KLV_VGPU_PF_CONFIG
+ *
+ *       - GUC_KLV_VF_CFG_EXEC_QUANTUM
+ *       - GUC_KLV_VF_CFG_PREEMPT_TIMEOUT
+ *       - GUC_KLV_VF_CFG_SCHED_PRIORITY
+ *       - ...
+ *
+ *     - XE_KLV_VGPU_VF_CONFIG
+ *
+ *       - GUC_KLV_VF_CFG_EXEC_QUANTUM
+ *       - GUC_KLV_VF_CFG_PREEMPT_TIMEOUT
+ *       - GUC_KLV_VF_CFG_SCHED_PRIORITY
+ *       - GUC_KLV_VF_CFG_GGTT_SIZE
+ *       - GUC_KLV_VF_CFG_LMEM_SIZE
+ *       - GUC_KLV_VF_CFG_NUM_DOORBELLS
+ *       - GUC_KLV_VF_CFG_NUM_CONTEXTS
+ *       - ...
+ *
+ *   - XE_KLV_VGPU_PROFILE
+ *
+ *     - ...
+ *
+ * The blob is a stream of 32-bit dwords in little-endian byte order, with
+ * the 64-bit values encoded as the lower dword followed by the upper dword.
+ *
+ * The XE_KLV_VGPU_DESCRIPTION, the scheduling priorities and the number of
+ * doorbells are optional, all other listed KLVs are required, except the
+ * GUC_KLV_VF_CFG_LMEM_SIZE which is required only on devices with VRAM.
+ * The zero execution quantum or preemption timeout means infinity.
+ *
+ * The XE_KLV_VGPU_BLOB_VERSION must be the first KLV. A blob with a different
+ * major version is rejected. Unknown KLVs are ignored, so a newer minor version
+ * of the blob can be still imported.
+ *
+ * Many blobs can be concatenated and imported at once. Each XE_KLV_VGPU_BLOB_VERSION
+ * starts a new section of the blob, and applies only to the VGPU Profile
+ * definitions that follow it, up to the next XE_KLV_VGPU_BLOB_VERSION. This allows
+ * to import blobs with different minor versions together.
+ *
+ * Only profiles applicable to the PCI device ID of the PF are imported, other
+ * profiles are skipped. This allows to use the same blob for many devices and
+ * to define a profile with the same name for different devices. Profiles with
+ * more VFs than the PF is allowed to enable, like if limited using max_vfs, are
+ * also skipped, but profiles with more VFs than the device supports are invalid.
+ *
+ * The imported profiles can either be appended to the already available ones,
+ * or replace all of them. Profiles can't be replaced while one of them is used
+ * to provision the VFs, or while VFs are being reconfigured using a profile.
+ * Profiles are also not replaced if the blob has no profile for this device.
+ *
+ * The import is all or nothing: if any of the profiles or sections is invalid,
+ * no profile from the blob is imported and already available profiles are kept.
+ * The blob can't be larger than 64 KiB and up to 64 profiles can be available
+ * in total on a single device.
+ *
+ * Each known KLV can be used only once in the VGPU Profile definition and its
+ * PF and VF configurations, a profile with a duplicated KLV is invalid.
+ *
+ * The VF scheduling priority can only be low or normal.
+ */
+
+#define VGPU_BLOB_VERSION_MAJOR		1
+#define VGPU_BLOB_VERSION_MINOR		0
+#define VGPU_PROFILES_MAX		64
+
+static_assert(sizeof(u32) * XE_KLV_VGPU_NAME_ID_MAX_LEN == XE_SRIOV_PF_PROFILE_NAME_SIZE);
+
+enum vgpu_profile_field {
+	VGPU_FIELD_NAME,
+	VGPU_FIELD_DESC,
+	VGPU_FIELD_DEVIDS,
+	VGPU_FIELD_NUM_VFS,
+	VGPU_FIELD_PF_CONFIG,
+	VGPU_FIELD_VF_CONFIG,
+	VGPU_FIELD_PF_EQ,
+	VGPU_FIELD_PF_PT,
+	VGPU_FIELD_PF_PRIORITY,
+	VGPU_FIELD_VF_EQ,
+	VGPU_FIELD_VF_PT,
+	VGPU_FIELD_VF_PRIORITY,
+	VGPU_FIELD_VF_GGTT,
+	VGPU_FIELD_VF_VRAM,
+	VGPU_FIELD_VF_CTXS,
+	VGPU_FIELD_VF_DBS,
+	VGPU_NUM_FIELDS
+};
+
+struct vgpu_profile_decoder_args {
+	struct xe_device *xe;
+	struct xe_vgpu_profile *profile;
+	DECLARE_BITMAP(seen, VGPU_NUM_FIELDS);
+};
+
+/* any known KLV can be used only once, don't let a duplicate override it */
+static int klv_once(struct vgpu_profile_decoder_args *args, enum vgpu_profile_field field)
+{
+	return __test_and_set_bit(field, args->seen) ? -EUCLEAN : 0;
+}
+
+static int klv_vgpu_pf_config_decoder(void *obj, u16 key, u16 len, const u32 *value)
+{
+	struct vgpu_profile_decoder_args *args = obj;
+	struct xe_vgpu_profile *profile = args->profile;
+	int err;
+
+	switch (key) {
+	case GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY:
+		err = klv_once(args, VGPU_FIELD_PF_EQ) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->pf.eq);
+		break;
+	case GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY:
+		err = klv_once(args, VGPU_FIELD_PF_PT) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->pf.pt);
+		break;
+	case GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY:
+		err = klv_once(args, VGPU_FIELD_PF_PRIORITY) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->pf.priority);
+		break;
+	default:
+		xe_sriov_dbg_verbose(args->xe, "ignoring KLV %#x %s\n",
+				     key, xe_guc_klv_key_to_string(key));
+		return 0;
+	}
+	return err ?: 1;
+}
+
+static int klv_vgpu_vf_config_decoder(void *obj, u16 key, u16 len, const u32 *value)
+{
+	struct vgpu_profile_decoder_args *args = obj;
+	struct xe_vgpu_profile *profile = args->profile;
+	int err;
+
+	switch (key) {
+	case GUC_KLV_VF_CFG_EXEC_QUANTUM_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_EQ) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.eq);
+		break;
+	case GUC_KLV_VF_CFG_PREEMPT_TIMEOUT_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_PT) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.pt);
+		break;
+	case GUC_KLV_VF_CFG_SCHED_PRIORITY_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_PRIORITY) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.priority);
+		break;
+	case GUC_KLV_VF_CFG_GGTT_SIZE_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_GGTT) ?:
+		      xe_guc_klv_decode_u64(value, len, &profile->vf.ggtt_size);
+		break;
+	case GUC_KLV_VF_CFG_LMEM_SIZE_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_VRAM) ?:
+		      xe_guc_klv_decode_u64(value, len, &profile->vf.vram_size);
+		break;
+	case GUC_KLV_VF_CFG_NUM_CONTEXTS_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_CTXS) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.num_ctxs);
+		break;
+	case GUC_KLV_VF_CFG_NUM_DOORBELLS_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_DBS) ?:
+		      xe_guc_klv_decode_u32(value, len, &profile->vf.num_dbs);
+		break;
+	default:
+		xe_sriov_dbg_verbose(args->xe, "ignoring KLV %#x %s\n",
+				     key, xe_guc_klv_key_to_string(key));
+		return 0;
+	}
+	return err ?: 1;
+}
+
+static int decode_devids(const u32 *value, u16 len, struct xe_vgpu_profile *profile)
+{
+	unsigned int n;
+
+	if (!len)
+		return -ENODATA;
+	if (len > XE_KLV_VGPU_DEVIDS_MAX_LEN)
+		return -E2BIG;
+
+	profile->devids = kcalloc(len, sizeof(*profile->devids), GFP_KERNEL);
+	if (!profile->devids)
+		return -ENOMEM;
+
+	for (n = 0; n < len; n++) {
+		if (FIELD_GET(XE_KLV_VGPU_DEVIDS_MBZ, value[n]))
+			return -EPROTO;
+		profile->devids[n] = FIELD_GET(XE_KLV_VGPU_DEVIDS_DEVID, value[n]);
+	}
+	profile->num_devids = len;
+
+	return 0;
+}
+
+static int klv_vgpu_profile_decoder(void *obj, u16 key, u16 len, const u32 *value)
+{
+	struct vgpu_profile_decoder_args *args = obj;
+	struct xe_vgpu_profile *profile = args->profile;
+	int err;
+
+	switch (key) {
+	case XE_KLV_VGPU_NAME_ID_KEY:
+		if (klv_once(args, VGPU_FIELD_NAME))
+			return -EUCLEAN;
+		if (len > XE_KLV_VGPU_NAME_ID_MAX_LEN)
+			return -ENAMETOOLONG;
+		err = xe_guc_klv_decode_string(value, len, &profile->name);
+		break;
+	case XE_KLV_VGPU_DESCRIPTION_KEY:
+		if (klv_once(args, VGPU_FIELD_DESC))
+			return -EUCLEAN;
+		if (len > XE_KLV_VGPU_DESCRIPTION_MAX_LEN)
+			return -E2BIG;
+		err = xe_guc_klv_decode_string(value, len, &profile->desc);
+		break;
+	case XE_KLV_VGPU_DEVIDS_KEY:
+		err = klv_once(args, VGPU_FIELD_DEVIDS) ?:
+		      decode_devids(value, len, profile);
+		break;
+	case XE_KLV_VGPU_NUM_VFS_KEY:
+		err = klv_once(args, VGPU_FIELD_NUM_VFS) ?:
+		      xe_guc_klv_decode_u16(value, len, &profile->num_vfs);
+		break;
+	case XE_KLV_VGPU_PF_CONFIG_KEY:
+		err = klv_once(args, VGPU_FIELD_PF_CONFIG) ?:
+		      xe_guc_klv_parser(value, len, obj, klv_vgpu_pf_config_decoder);
+		break;
+	case XE_KLV_VGPU_VF_CONFIG_KEY:
+		err = klv_once(args, VGPU_FIELD_VF_CONFIG) ?:
+		      xe_guc_klv_parser(value, len, obj, klv_vgpu_vf_config_decoder);
+		break;
+	default:
+		xe_sriov_dbg_verbose(args->xe, "ignoring KLV %#x %s\n",
+				     key, xe_guc_klv_key_to_string(key));
+		return 0;
+	}
+	return err < 0 ? err : 1;
+}
+
+static bool is_reserved_name(const char *name)
+{
+	static const char * const reserved[] = {
+		"auto",
+		"custom",
+		"profile",
+	};
+
+	return match_string(reserved, ARRAY_SIZE(reserved), name) >= 0;
+}
+
+static bool is_canonical_name(const char *name)
+{
+	const size_t maxlen = sizeof(u32) * XE_KLV_VGPU_NAME_ID_MAX_LEN;
+	size_t len = strnlen(name, maxlen);
+	size_t n;
+
+	if (!len || len >= maxlen)
+		return false;
+	for (n = 0; n < len; n++)
+		/* kernel ctype also accepts Latin-1, but we want ASCII only */
+		if (!isascii(name[n]) || (!isalnum(name[n]) && name[n] != '_'))
+			return false;
+	return true;
+}
+
+static bool is_valid_description(const char *desc)
+{
+	const size_t maxlen = sizeof(u32) * XE_KLV_VGPU_DESCRIPTION_MAX_LEN;
+	size_t len = strnlen(desc, maxlen);
+	size_t n;
+
+	if (len >= maxlen)
+		return false;
+	for (n = 0; n < len; n++)
+		if (!isascii(desc[n]) || !isprint(desc[n]))
+			return false;
+	return true;
+}
+
+static int vgpu_profile_validate(const struct vgpu_profile_decoder_args *args)
+{
+	static const enum vgpu_profile_field required[] = {
+		VGPU_FIELD_NAME,
+		VGPU_FIELD_DEVIDS,
+		VGPU_FIELD_NUM_VFS,
+		VGPU_FIELD_PF_EQ,
+		VGPU_FIELD_PF_PT,
+		VGPU_FIELD_VF_EQ,
+		VGPU_FIELD_VF_PT,
+		VGPU_FIELD_VF_GGTT,
+		VGPU_FIELD_VF_CTXS,
+	};
+	const struct xe_vgpu_profile *profile = args->profile;
+	unsigned int n;
+
+	for (n = 0; n < ARRAY_SIZE(required); n++)
+		if (!test_bit(required[n], args->seen))
+			return -ENOKEY;
+
+	/* zero EQ and PT are valid, as they mean infinity */
+	if (!profile->num_vfs || !profile->vf.ggtt_size || !profile->vf.num_ctxs)
+		return -ERANGE;
+	if (profile->pf.priority > GUC_SCHED_PRIORITY_HIGH)
+		return -ERANGE;
+	/* VFs priority can only be changed using the 'sched_if_idle' policy */
+	if (profile->vf.priority > GUC_SCHED_PRIORITY_NORMAL)
+		return -ERANGE;
+	if (is_reserved_name(profile->name))
+		return -EROFS;
+	if (!is_canonical_name(profile->name))
+		return -ENOTNAM;
+	if (profile->desc && !is_valid_description(profile->desc))
+		return -EILSEQ;
+	return 0;
+}
+
+static bool vgpu_profile_is_applicable(struct xe_device *xe,
+				       const struct xe_vgpu_profile *profile)
+{
+	u16 devid = xe->info.devid;
+	unsigned int n;
+
+	for (n = 0; n < profile->num_devids; n++)
+		if (profile->devids[n] == devid)
+			return true;
+	return false;
+}
+
+struct vgpu_profiles_import_args {
+	struct xe_device *xe;
+	struct list_head pending;
+	unsigned int skipped;
+	bool replace;
+};
+
+static int pf_validate_vgpu_profile(struct vgpu_profiles_import_args *args,
+				    const struct vgpu_profile_decoder_args *decoder_args)
+{
+	const struct xe_vgpu_profile *profile = decoder_args->profile;
+	struct xe_device *xe = args->xe;
+
+	if (profile->num_vfs > xe->sriov.pf.device_total_vfs)
+		return -ERANGE;
+	if (xe_device_has_lmtt(xe)) {
+		if (!test_bit(VGPU_FIELD_VF_VRAM, decoder_args->seen))
+			return -ENOKEY;
+		if (!profile->vf.vram_size)
+			return -ERANGE;
+	}
+	if ((!args->replace && find_profile(&xe->sriov.pf.profiles.profiles, profile->name)) ||
+	    find_profile(&args->pending, profile->name))
+		return -EEXIST;
+	return 0;
+}
+
+static int pf_import_vgpu_profile(struct vgpu_profiles_import_args *args,
+				  const u32 *value, u16 len)
+{
+	struct vgpu_profile_decoder_args decoder_args = {};
+	struct xe_device *xe = args->xe;
+	struct xe_vgpu_profile *profile;
+	int ret;
+
+	profile = vgpu_profile_alloc();
+	if (!profile)
+		return -ENOMEM;
+
+	decoder_args.xe = xe;
+	decoder_args.profile = profile;
+
+	ret = xe_guc_klv_parser(value, len, &decoder_args, klv_vgpu_profile_decoder);
+	if (ret < 0)
+		goto failed;
+
+	ret = vgpu_profile_validate(&decoder_args);
+	if (ret < 0)
+		goto failed;
+
+	if (!vgpu_profile_is_applicable(xe, profile)) {
+		xe_sriov_dbg(xe, "skipping profile %s: not applicable\n", profile->name);
+		goto skipped;
+	}
+
+	ret = pf_validate_vgpu_profile(args, &decoder_args);
+	if (ret < 0)
+		goto failed;
+
+	/* respect the number of VFs limited by the admin, like using max_vfs */
+	if (profile->num_vfs > xe_sriov_pf_get_totalvfs(xe)) {
+		xe_sriov_dbg(xe, "skipping profile %s: %u VFs over the limit %u\n",
+			     profile->name, profile->num_vfs, xe_sriov_pf_get_totalvfs(xe));
+		goto skipped;
+	}
+
+	list_add_tail(&profile->link, &args->pending);
+	xe_sriov_dbg(xe, "new profile: %s\n", profile->name);
+	return 1;
+
+skipped:
+	args->skipped++;
+	vgpu_profile_free(profile);
+	return 0;
+
+failed:
+	xe_sriov_dbg(xe, "invalid profile %s (%pe)\n",
+		     profile->name ?: "<unnamed>", ERR_PTR(ret));
+	vgpu_profile_free(profile);
+	return ret;
+}
+
+static int klv_profiles_decoder(void *arg, u16 key, u16 len, const u32 *value)
+{
+	struct vgpu_profiles_import_args *args = arg;
+
+	switch (key) {
+	case XE_KLV_VGPU_PROFILE_KEY:
+		return pf_import_vgpu_profile(args, value, len);
+	default:
+		xe_sriov_dbg_verbose(args->xe, "ignoring KLV %#x %s\n",
+				     key, xe_guc_klv_key_to_string(key));
+		return 0;
+	}
+}
+
+static int pf_check_blob_version(struct xe_device *xe, const u32 *klvs, u32 num_dwords)
+{
+	u32 major, minor;
+
+	if (num_dwords < GUC_KLV_LEN_MIN + XE_KLV_VGPU_BLOB_VERSION_LEN ||
+	    FIELD_GET(GUC_KLV_0_KEY, klvs[0]) != XE_KLV_VGPU_BLOB_VERSION_KEY ||
+	    FIELD_GET(GUC_KLV_0_LEN, klvs[0]) != XE_KLV_VGPU_BLOB_VERSION_LEN) {
+		xe_sriov_dbg(xe, "VGPU profiles blob without version\n");
+		return -EPROTO;
+	}
+
+	major = FIELD_GET(XE_KLV_VGPU_BLOB_VERSION_MAJOR, klvs[GUC_KLV_LEN_MIN]);
+	minor = FIELD_GET(XE_KLV_VGPU_BLOB_VERSION_MINOR, klvs[GUC_KLV_LEN_MIN]);
+	xe_sriov_dbg(xe, "VGPU profiles blob version %u.%u\n", major, minor);
+
+	if (major != VGPU_BLOB_VERSION_MAJOR) {
+		xe_sriov_dbg(xe, "VGPU profiles blob version %u.%u not supported (%u.%u)\n",
+			     major, minor, VGPU_BLOB_VERSION_MAJOR, VGPU_BLOB_VERSION_MINOR);
+		return -EPROTONOSUPPORT;
+	}
+
+	return 0;
+}
+
+static bool pf_profiles_in_use(struct xe_device *xe)
+{
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	/* the profile used by the VFs must stay until the VFs are unprovisioned */
+	return xe->sriov.pf.provision.profile || xe->sriov.pf.profiles.holds;
+}
+
+/* number of dwords up to the next blob version KLV or the end of the buffer */
+static u32 pf_blob_section_len(const u32 *klvs, u32 num_dwords)
+{
+	u32 n = 0;
+
+	while (n < num_dwords) {
+		if (FIELD_GET(GUC_KLV_0_KEY, klvs[n]) == XE_KLV_VGPU_BLOB_VERSION_KEY)
+			break;
+		n += GUC_KLV_LEN_MIN + FIELD_GET(GUC_KLV_0_LEN, klvs[n]);
+	}
+
+	/* let the parser complain about the truncated KLV */
+	return min(n, num_dwords);
+}
+
+static int pf_parse_blob(struct vgpu_profiles_import_args *args, const u32 *klvs, u32 num_dwords)
+{
+	struct xe_device *xe = args->xe;
+	int total = 0;
+	u32 len;
+	int ret;
+
+	do {
+		ret = pf_check_blob_version(xe, klvs, num_dwords);
+		if (ret < 0)
+			return ret;
+
+		klvs += GUC_KLV_LEN_MIN + XE_KLV_VGPU_BLOB_VERSION_LEN;
+		num_dwords -= GUC_KLV_LEN_MIN + XE_KLV_VGPU_BLOB_VERSION_LEN;
+
+		len = pf_blob_section_len(klvs, num_dwords);
+		ret = xe_guc_klv_parser(klvs, len, args, klv_profiles_decoder);
+		if (ret < 0)
+			return ret;
+		total += ret;
+
+		klvs += len;
+		num_dwords -= len;
+	} while (num_dwords);
+
+	return total;
+}
+
+static int pf_import_profiles(struct xe_device *xe, const u32 *klvs, u32 num_dwords,
+			      bool replace)
+{
+	struct vgpu_profiles_import_args args = { .xe = xe, .replace = replace };
+	unsigned int available;
+	int ret;
+
+	lockdep_assert_held(xe_sriov_pf_master_mutex(xe));
+
+	if (replace && pf_profiles_in_use(xe)) {
+		xe_sriov_dbg(xe, "can't replace profiles while they are in use\n");
+		return -EBUSY;
+	}
+
+	if (IS_ENABLED(CONFIG_DRM_XE_DEBUG_SRIOV)) {
+		struct drm_printer p = xe_dbg_printer(xe);
+
+		xe_guc_klv_print(klvs, num_dwords, &p);
+	}
+
+	available = replace ? 0 : pf_num_profiles(xe);
+
+	INIT_LIST_HEAD(&args.pending);
+	/* empty blob is only allowed to delete all profiles */
+	ret = num_dwords || !replace ? pf_parse_blob(&args, klvs, num_dwords) : 0;
+	if (ret >= 0 && available + ret > VGPU_PROFILES_MAX)
+		ret = -ENOSPC;
+	/* don't delete all profiles by mistake, using the blob for other device */
+	if (!ret && replace && num_dwords)
+		ret = -ENOENT;
+	if (ret < 0) {
+		delete_profiles(&args.pending);
+		return ret;
+	}
+
+	if (replace)
+		delete_profiles(&xe->sriov.pf.profiles.profiles);
+	list_splice_tail(&args.pending, &xe->sriov.pf.profiles.profiles);
+	xe_sriov_dbg(xe, "%s %d, skipped %u, available %u profiles\n",
+		     replace ? "replaced with" : "imported",
+		     ret, args.skipped, pf_num_profiles(xe));
+	return ret;
+}
+
+static int pf_profiles_import(struct xe_device *xe, const void *buf, size_t len, bool replace)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	if (len > XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE)
+		return -EFBIG;
+	if (len % sizeof(u32))
+		return -EINVAL;
+
+	return pf_import_profiles(xe, buf, len / sizeof(u32), replace);
+}
+
+/**
+ * xe_sriov_pf_profiles_import() - Import VGPU profiles from the buffer.
+ * @xe: the PF &xe_device
+ * @buf: the buffer with VGPU profiles
+ * @len: number of bytes available
+ *
+ * The imported profiles are added to the already available profiles.
+ * Only profiles applicable to this device are imported. If any profile is
+ * invalid, or has the same name as already available profile, then none of
+ * the profiles is imported.
+ *
+ * Return: number of profiles that has been successfully imported,
+ *	   or -errno on failure.
+ */
+int xe_sriov_pf_profiles_import(struct xe_device *xe, const void *buf, size_t len)
+{
+	return pf_profiles_import(xe, buf, len, false);
+}
+
+/**
+ * xe_sriov_pf_profiles_replace() - Replace VGPU profiles with those from the buffer.
+ * @xe: the PF &xe_device
+ * @buf: the buffer with VGPU profiles
+ * @len: number of bytes available, could be 0 to just delete all profiles
+ *
+ * Like xe_sriov_pf_profiles_import() but all already available profiles are
+ * deleted once the new profiles are successfully imported. If any profile is
+ * invalid, or there is no profile applicable to this device in the non-empty
+ * buffer, then already available profiles are kept.
+ *
+ * Return: number of profiles that has been successfully imported,
+ *	   -EBUSY if any profile is in use, -ENOENT if no profile is applicable,
+ *	   or other -errno on failure.
+ */
+int xe_sriov_pf_profiles_replace(struct xe_device *xe, const void *buf, size_t len)
+{
+	return pf_profiles_import(xe, buf, len, true);
+}
+
+/**
+ * xe_sriov_pf_profiles_in_use() - Check if VGPU profiles can't be replaced.
+ * @xe: the PF &xe_device
+ *
+ * The VGPU profiles are in use if VFs are provisioned using one of them, or
+ * if they are held by xe_sriov_pf_profiles_hold().
+ *
+ * Return: true if VGPU profiles are in use and can't be replaced.
+ */
+bool xe_sriov_pf_profiles_in_use(struct xe_device *xe)
+{
+	xe_assert(xe, IS_SRIOV_PF(xe));
+	guard(mutex)(xe_sriov_pf_master_mutex(xe));
+
+	return pf_profiles_in_use(xe);
+}
+
 /**
  * xe_sriov_pf_profiles_hold() - Hold VGPU profiles if the profile is available.
  * @xe: the PF &xe_device
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
index f917aaad93c15..41dbb6977ddd1 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_profiles.h
@@ -6,13 +6,23 @@
 #ifndef _XE_SRIOV_PF_PROFILES_H_
 #define _XE_SRIOV_PF_PROFILES_H_
 
+#include <linux/sizes.h>
 #include <linux/types.h>
 
+/* XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE - Max size of the VGPU profiles blob */
+#define XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE	SZ_64K
+
+/* XE_SRIOV_PF_PROFILE_NAME_SIZE - Max size of the VGPU profile name, including NUL */
+#define XE_SRIOV_PF_PROFILE_NAME_SIZE		16
+
 struct drm_printer;
 struct xe_device;
 struct xe_vgpu_profile;
 
 int xe_sriov_pf_profiles_init(struct xe_device *xe);
+int xe_sriov_pf_profiles_import(struct xe_device *xe, const void *buf, size_t len);
+int xe_sriov_pf_profiles_replace(struct xe_device *xe, const void *buf, size_t len);
+bool xe_sriov_pf_profiles_in_use(struct xe_device *xe);
 int xe_sriov_pf_profiles_hold(struct xe_device *xe, const char *name);
 void xe_sriov_pf_profiles_release(struct xe_device *xe);
 void xe_sriov_pf_profiles_print(struct xe_device *xe, struct drm_printer *p);
diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
index 9aff4ca5401e6..f83a428d0480f 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_provision.c
@@ -304,8 +304,8 @@ static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t si
  * @names: where to store the allocated array with the provisioning mode names
  * @active: where to store the index of the active mode in the @names array
  *
- * The provisioning mode names include the names of the available VGPU profiles,
- * which remain valid as long as the device is alive.
+ * The provisioning mode names include the names of the available VGPU profiles.
+ * All names are copied, as the profiles could be deleted at any time.
  * The caller must release the @names array using kfree().
  * This function can only be called on PF.
  *
@@ -313,20 +313,29 @@ static size_t pf_enum_modes(struct xe_device *xe, const char *names[], size_t si
  */
 int xe_sriov_pf_provision_query_modes(struct xe_device *xe, const char ***names, int *active)
 {
+	const size_t name_size = XE_SRIOV_PF_PROFILE_NAME_SIZE;
 	const char *active_name;
 	const char **array;
-	size_t count;
+	size_t count, n;
+	char *buf;
 
 	xe_assert(xe, IS_SRIOV_PF(xe));
 
 	guard(mutex)(xe_sriov_pf_master_mutex(xe));
 
 	count = pf_enum_modes(xe, NULL, 0);
-	array = kcalloc(count, sizeof(*array), GFP_KERNEL);
+	array = kcalloc(count, sizeof(*array) + name_size, GFP_KERNEL);
 	if (!array)
 		return -ENOMEM;
 	pf_enum_modes(xe, array, count);
 
+	/* names are stored right after the array of pointers */
+	buf = (char *)(array + count);
+	for (n = 0; n < count; n++, buf += name_size) {
+		strscpy(buf, array[n], name_size);
+		array[n] = buf;
+	}
+
 	xe_assert(xe, !pf_profile_provisioning_mode(xe) || xe->sriov.pf.provision.profile);
 	active_name = pf_profile_provisioning_mode(xe) ?
 		      xe->sriov.pf.provision.profile->name :
-- 
2.34.1

