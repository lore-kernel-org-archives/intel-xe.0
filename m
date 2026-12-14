Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E2088606A31D
	for <intel-xe@archiver.kernel.org>; Mon, 14 Dec 2026 23:15:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R38wWL9W
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A5CC710ECB2;
	Mon, 14 Dec 2026 23:15:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 7027710ECB2
 for <intel-xe@lists.freedesktop.org>; Mon, 14 Dec 2026 23:15:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797290126; x=1828826126;
 h=message-id:date:subject:to:references:from:in-reply-to:
 content-transfer-encoding:mime-version;
 bh=s+WMTV5/lRx41HZgt/Ry3PYqas+u5M23eqKbz9BBR9o=;
 b=R38wWL9Wxko7EYNzC10qegMCYdBlZ/YLzcsH/dSTfWlvWW1A/Xz5I3Ud
 3i80rGgY6UlvVUTjNrbzMWNZ3A1CkGz61Ql564Mn2NBmZLSz1PBa0NkiG
 OzIUZzfYgVzRxTTF23GLXuNj93GqFStntot5Igk6eBTdwlbaC2mTJXvYh
 C8ZJY88GT5kDDuNKXYFxRpE2bFOkvC36CX8gkUmuJag46/7EHQ485qm7w
 N0dxgJh8q4ojRZrEyZdqnMSyVSkn7g9UB59jGT21XrbXouepGJMFSD92g
 dz68NBLHnArEeS+6GWQb63FYTQ+D2baOOaSKgTMdF2FYfG76xNyLABkeJ Q==;
X-CSE-ConnectionGUID: kXesV3DaSrOnR7DioOIjAQ==
X-CSE-MsgGUID: PlX/RsSETvWk1s48k+/iuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6356271"
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; 
   d="scan'208";a="6356271"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 15:15:25 -0800
X-CSE-ConnectionGUID: nGByDG+DSqGdyvgQK3LVrg==
X-CSE-MsgGUID: gCttOAHkTUWKbq5lrfSNzg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,101,1794902400"; d="scan'208";a="16710225"
Received: from orsmsx903.amr.corp.intel.com ([10.22.229.25])
 by fmviesa004.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 14 Dec 2026 15:15:24 -0800
Received: from ORSMSX901.amr.corp.intel.com (10.22.229.23) by
 ORSMSX903.amr.corp.intel.com (10.22.229.25) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:15:24 -0800
Received: from ORSEDG902.ED.cps.intel.com (10.7.248.12) by
 ORSMSX901.amr.corp.intel.com (10.22.229.23) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Mon, 14 Dec 2026 15:15:24 -0800
Received: from BN1PR04CU002.outbound.protection.outlook.com (52.101.56.36) by
 edgegateway.intel.com (134.134.137.112) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Mon, 14 Dec 2026 15:15:23 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=e/aj6mm4lyAac+O1b/hhVgzsYwiRsxMndiM3KYq22RmFl5pyL7VzcVTQB+d0AMkV0bR4WLvo+dAYqWAl1hswcIFxjBR7Quv3zcRf598EPKQ1qtz1auo6gonV0PPGXLZcB+36M+Cm6DeFxE/5JUqFWfo6UVD4JrzX8HNE9qVDhCSu4KhExz7V8dPxN+dl5klgc+dt0qpu67zpGitMCM97WiZN3ZeoFXPoePg5edgfC/E33vdzOBL4GSzhc6YDbJqN9MtDmknpJgFI31FaVVIc9734pu3cWegwbuDooRFQO9nFtFMYBCzHHooWLMmRKKwlzFjVOKFDjApMTIODcNxC2w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=s+WMTV5/lRx41HZgt/Ry3PYqas+u5M23eqKbz9BBR9o=;
 b=mVO8YVDa2eDRWhmS+JwObSawlbM0zEfquYP460asH8SFV7jS8FzM1W7ebFP8eN66cEu4a2k9ETWOrPvH0Z2KmyJOsOzk4dCJWgTtFyZXAQqTkKYmW0fBUkq3ayquTyfff4CyMFsJIpP5Fu/qcYcKxF+w+lujvj0QOO05f/rBHZG3d4Dy3EBjtdbEPrM3l/F1zfGASq56Td4x4tbQvR7KYP8nB4gqkAMCt5JF24Sg767KIYe4gINL9Fkn5wCBNvWnd1X+gGLGsjEsSmPCrzMjTphPGUd6a0j0SfQYupsBWTGZZjysH+Jy8JWEQuTkRhUM5NXx7yUvnIXQ2plU45ALUw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from BN9PR11MB5417.namprd11.prod.outlook.com (2603:10b6:408:11e::7)
 by SA3PR11MB8003.namprd11.prod.outlook.com (2603:10b6:806:2f7::17)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.709.9; Mon, 14 Dec
 2026 23:15:19 +0000
Received: from BN9PR11MB5417.namprd11.prod.outlook.com
 ([fe80::4b2c:138e:eabb:7fd8]) by BN9PR11MB5417.namprd11.prod.outlook.com
 ([fe80::4b2c:138e:eabb:7fd8%5]) with mapi id 15.21.0709.014; Mon, 14 Dec 2026
 23:15:14 +0000
Message-ID: <ed5bc6a1-f662-48cb-86e1-2bccb6964729@intel.com>
Date: Mon, 14 Dec 2026 15:15:12 -0800
User-Agent: Mozilla Thunderbird
Subject: =?UTF-8?B?UmU6IOKclyBYZS5DSS5GVUxMOiBmYWlsdXJlIGZvciBkcm0veGU6IERl?=
 =?UTF-8?Q?couple_TLB_invalidations_from_GT_topology_=28rev2=29?=
To: <intel-xe@lists.freedesktop.org>
References: <20261211001041.2772922-8-brian3.nguyen@intel.com>
 <179705027214.12274.14648102824830450270@d490b13fa482>
Content-Language: en-US
From: "Nguyen, Brian" <brian3.nguyen@intel.com>
In-Reply-To: <179705027214.12274.14648102824830450270@d490b13fa482>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-ClientProxiedBy: SJ0PR05CA0181.namprd05.prod.outlook.com
 (2603:10b6:a03:330::6) To BN9PR11MB5417.namprd11.prod.outlook.com
 (2603:10b6:408:11e::7)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: BN9PR11MB5417:EE_|SA3PR11MB8003:EE_
X-MS-Office365-Filtering-Correlation-Id: 3c1e1558-6227-45de-f9f1-08df5a381c34
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|56012099006|4143699003|261009223027099003|18002099003|22082099003|261026130827099003|261026121527099003|261021121427099003|261026135527099003|261102123227099003|261028144727099003|261026140227099003|261022113327099003|261021130227099003|261022075727099003|261022105027099003|261021133027099003|261021135927099003|261021123027099003|261022115727099003|10067099003;
X-Microsoft-Antispam-Message-Info: g41elg/igQiXTKhKZJMt7T+GvTSnGe8FxsI1NeETgdeizuyw1pw9qk0sudkAabZtwXhio3ZnB23bbDq6In2LzPvGbzg2lWc3YLdKph6ajHafxPK/hvuI0nkAcDETuTvn8Ocssw1L98ykBKgYSeE3xSzb+1tu1s2JNTqBu3EwvCFBFeau6XyBpzerhJYT6NKlkJUJCPmxKx3VIknRERpofkdoyEidr3kciw5QZhmCV9il1CndmjhF3/+ZBBMIrqwGyEd8Zz8rQ00d8j+jQ9cSFWnRGDeTqIzsD/kVG8j5y+OplTTU7chP7M/augnLGOGZFboncud4Z5pN5sMSQzFibKFmg5KxmZxqMGcWPtrBrGNuzpj3I2adworNgVQ6OaIuNFkbd/mb7ERu/R4B1J9hJDUeWcOb/NOdSTbagdFfFr5HCewUFE4kvCSkS6/t3k739duRO+RsVQPgaVTLSBxaI/s09l8N6BebtFjGF61IAwphI6k3KSH4PMNeB1HAMwY//yP6vqxJfC8qWuJRtEQt64Gyj7DfWlRZSGSWuY3elJ5h/hhHhNNdp3cIhi0CxFFF8vaf120O2UzgSOwRFcnNm3e8cOhzEntPOAngtDa2DhQ=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:BN9PR11MB5417.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(56012099006)(4143699003)(261009223027099003)(18002099003)(22082099003)(261026130827099003)(261026121527099003)(261021121427099003)(261026135527099003)(261102123227099003)(261028144727099003)(261026140227099003)(261022113327099003)(261021130227099003)(261022075727099003)(261022105027099003)(261021133027099003)(261021135927099003)(261021123027099003)(261022115727099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?eEx3MmZFS2hnSENEVGVXU2F4bytQSjJSUTF2QzZlcW5hOGkvL2swQ1JEZ3pC?=
 =?utf-8?B?Q3IzeFd4Qm1KR0Y3TXFTUjBHRGRqTjdmWmptc0hYcUFEQmxQOG1tS04vcEJs?=
 =?utf-8?B?aFB4c0NVQUp2KzBRTVhtZ0NRZmxIZEs2dE1lY3FhSkVocmVTQU5URVVpMEJC?=
 =?utf-8?B?ZTlLdXV1ZklaZUxPSkFFczB6MDFPdDk2SzJLV2QrRHlDUmpWUUlVTHREdGp5?=
 =?utf-8?B?YStLbG1kY1R0T0hpZzRsVVpvQktKSnZRbU4xOVo1eFN1VHFmc2VURXJZeU5n?=
 =?utf-8?B?TEl1MEpaM3V1MkVISUN4ZWs3ZkFVSWRENmRaNHNMRGpBWnIrc2NTWE40SG1x?=
 =?utf-8?B?cTNqajIyRzFyUW1tUzRQV2ZRekFKR0MyV0JSdlEzQS9nYzBST3MwaWVOcEZK?=
 =?utf-8?B?U2V0bFRDa3BIbTFsN0xjRUVncXBhVWxGNzhIYUZVY1VFdnN5d1A0eGNHN3NC?=
 =?utf-8?B?SXZwMlJIMmhhR09XL2VvbWlNT24zN2M0UGRFOEE0ckNQbjZoZzU1K0srUmxW?=
 =?utf-8?B?NTEyY09UM1NtU05OVGlaN2RuNStkZXB0b01pdEFCNlB6Tkw5Z25SYnNLUUR1?=
 =?utf-8?B?UHZGT2FMeUVhOVpvdzlCQ1N1dE9kdjFzdzQzZTFtSDYwUlhvejlOd0lSOC9K?=
 =?utf-8?B?dm5zSkt5cmkwdFZ0QVU1S2VlYzNjbk1SNkhyQnhTYjdrS1ZYRkxKQjNRRjZk?=
 =?utf-8?B?Sm10cDNsVzNXWmF0YUpaY1UrOENTTWFrWFBtczBkN2RXUkFWK1NtUWdJVjRL?=
 =?utf-8?B?U3VuUnRYSU9HTTBMR2ZsamMySUdhNzJoRDY0WnBaTEVadjUwbXRzTU9XM3VQ?=
 =?utf-8?B?QWFpUks2dURReHJaMk9BYWhOMHB5R1lQYTdiR2VoNFZ1ZUlWUndmU0U0bSs1?=
 =?utf-8?B?WHFoTXBoRU9WTVBVSUtnSFh6anExVkhVRkVlNUFJQ1dCakFFczVjVWlHN2lJ?=
 =?utf-8?B?K2p6VkI4d21oTWYwTkduVk1oV21JS2ZqQjhwRFJUMzBlRG55dUgwUk9odnhu?=
 =?utf-8?B?T252c2dqR2cwcHRKUDVjbmNFa29XWGd4RGtyWUdBNHZ0SGZ1YmRHRklIaGIr?=
 =?utf-8?B?TTIwQ2xqTnI3TjEzWEUvTmxUWXpnaTFkc1NYbHkyTlo1RjIrbzUvUXlhZzJx?=
 =?utf-8?B?N09EU3NiTHU2bCsycnk3VUNlMHpPWUJ2dVEweTVzMkQvb3NDZVFORGRobEpZ?=
 =?utf-8?B?c2YwR2RZdUJKMTNuREp6aVJMYnJJVUhKMXZrbEJsbE1lY05ER1p3VEdCMGFn?=
 =?utf-8?B?cW5pbEtwK3Ayc242dXQ4d0ZUd3paczBoR1A4MDJmaU40UnlNbWxWa0J5cUo3?=
 =?utf-8?B?THBaeElndi80eHBrakplemN5MnFjRHA0V1pCZkptM2tKbklLUy9iOU5IRWdX?=
 =?utf-8?B?YzlkeG40N2U0VmhrNkU5NjJYTSsxSnNoL1FrR1Y0UFRsQjRvd3ZvK25tS1Fz?=
 =?utf-8?B?UnZWL2VsQUhGbHR4Uk9zaUhVTEh2c2V0OE5YUG1WeGtHRzVST3ZZT01nSjZN?=
 =?utf-8?B?RWtjT2wrZEJQREtxVElyUVQwSVJ6aDNxWUlsODYva0FCMEVLMVRLNDF1bitI?=
 =?utf-8?B?ajJkckxYdW5CR1ZjWmphdVAzWkpYSEI4bW5jdUovN29yb1lBMjRaK0swZ1lh?=
 =?utf-8?B?T0Nld1hTc3RUclNnTEovKzdiYWw5dkFWWk5KWnlmVkNWRlZGVUVhaGpucEg3?=
 =?utf-8?B?Q1Jod1RyUkNiMzZRSlYxRi9MaE9sTmI1aTdMNFIrNUZJUi9mQWY3TjVuanRW?=
 =?utf-8?B?eER5QVRSV25Sek1PaDRndnprM1ZMVXRDUUhubEhtdTgrWDFYVnFtZE5oN3pD?=
 =?utf-8?B?R3VWMzMrcUpvU1YwbkdoR2dBQnlSbDNOMjVpc0J4ZWwvRUI2alZLN25jbVl0?=
 =?utf-8?B?TzF0ZHVnclJLTk54Ylp4bjNZSnhrTWxEblVBTVAzVlYvY1V6R2g4dTlsSXBD?=
 =?utf-8?B?RURaZ3RGY01NMWJtRWhzYmpuL0tGZjdyK2xudmJFajlqNlp0OEt1U2VnUWdp?=
 =?utf-8?B?ZC9PYTgvVXg2c3VRQjlLTCs4STJzVy8xNitXRkRkZ0Q3OTZ1cGRnNCt4N25P?=
 =?utf-8?B?OUhQTTltZ080cGM4MjFkQ0dPcnlPa2ZsTEJIekE4WjdrZVdZTE9uM0NqdXl2?=
 =?utf-8?B?ejZQeDViODZxbDZtZHlSQkdBMFA2RStOM2pTQkNRdkVwRTgvSFU0RC9GeXZl?=
 =?utf-8?B?bDd6U3U1d2JoUDJpODdzYjV1VnZJQW4vU2xBZzhvVWcxZGcrcGRMbDRXNjNl?=
 =?utf-8?B?Vy9IR2lHVlJJRFhJZlZ4WXZyd1JoRGdpV3JiWk9YTUVZMUQ4dzVjR2hrRDZl?=
 =?utf-8?B?L1dEaGZsYTdjcVpISDFiN2YwdnNBRW5NZDBaeG5CdHA3dXJuV1hadz09?=
X-Exchange-RoutingPolicyChecked: WanWCNsjxDFsKh1d+VyOrt5cyOakZbU9MMmLGXFhRJEJj0CGYkZgTrD0JJQGAq/G5Km5DO+dsT9W2k5CaiNM5iAYuei4EVkvoc87nwYS04Az7ELLhVA/PyL35+AoCUd+ynZmpDNRFy/GfTb1tUSouTHW6PWevK7xLcGWWQ3a/G8Fks5Lfe052xgQVao+OludvGTvKPlKZhdLKgTHddzKCsJJrcgiQpesVzZuTxiI5nVgYizBgSoQaJSM/eMSsD31BVC+LCPYuN5RVA87PyNt9d27jU7eckvfZGRrT+HgwQPrigB/2PaB3oS8KY63WQ+HvsL5MTC4LNdoZlQbMMgUgA==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3c1e1558-6227-45de-f9f1-08df5a381c34
X-MS-Exchange-CrossTenant-AuthSource: BN9PR11MB5417.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 14 Dec 2026 23:15:14.9474 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: umo8xgpo8N7BGLia7aOaGwilLDMvMUHgd/KGcucTiNbSi6JtWB3tdKfb3EPwVhh0B6QxbYeCIEl6et8aJjKT9g==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: SA3PR11MB8003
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
X-Spam-Status: No, score=-8.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_SANE_1
	autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Thanks for the reviews!

On 12/11/2026 8:37 PM, Patchwork wrote:
> == Series Details ==
> 
> Series: drm/xe: Decouple TLB invalidations from GT topology (rev2)
> URL   : https://patchwork.freedesktop.org/series/181189/
> State : failure
> 
> == Summary ==
> 
> CI Bug Log - changes from xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac_FULL -> xe-pw-181189v2_FULL
> ====================================================
> 
> Summary
> -------
> 
>   **FAILURE**
> 
>   Serious unknown changes coming with xe-pw-181189v2_FULL absolutely need to be
>   verified manually.
>   
>   If you think the reported changes have nothing to do with the changes
>   introduced in xe-pw-181189v2_FULL, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
>   to document this new failure mode, which will reduce false positives in CI.
> 
>   
> 
> Participating hosts (3 -> 3)
> ------------------------------
> 
>   No changes in participating hosts
> 
> Possible new issues
> -------------------
> 
>   Here are the unknown changes that may have been introduced in xe-pw-181189v2_FULL:
> 
> ### IGT changes ###
> 
> #### Possible regressions ####
> 

These issues should not be related to this patchset. None of the errors appear to involve the specific TLB invalidation workflows
this patchset targets.

>   * igt@kms_cursor_legacy@forked-move:
>     - shard-bmg:          [PASS][1] -> [ABORT][2] +2 other tests abort
>    [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac/shard-bmg-4/igt@kms_cursor_legacy@forked-move.html
>    [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181189v2/shard-bmg-5/igt@kms_cursor_legacy@forked-move.html
> 

No PPGTT related TLB invalidation operation here. Failure is GPU wedged due to some FW workflow.

>   * igt@kms_pm_backlight@fade-with-dpms:
>     - shard-lnl:          [PASS][3] -> [SKIP][4]
>    [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac/shard-lnl-6/igt@kms_pm_backlight@fade-with-dpms.html
>    [4]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181189v2/shard-lnl-3/igt@kms_pm_backlight@fade-with-dpms.html
> 

Looks like a periodic issue potentially [1], not related.
[1] https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9445

>   * igt@xe_exec_basic@many-execqueues-many-vm-rebind@vecs0:
>     - shard-bmg:          [PASS][5] -> [DMESG-WARN][6] +14 other tests dmesg-warn
>    [5]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac/shard-bmg-7/igt@xe_exec_basic@many-execqueues-many-vm-rebind@vecs0.html
>    [6]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181189v2/shard-bmg-3/igt@xe_exec_basic@many-execqueues-many-vm-rebind@vecs0.html
> 
>   * igt@xe_exec_system_allocator@many-64k-new:
>     - shard-bmg:          [PASS][7] -> [DMESG-FAIL][8] +1 other test dmesg-fail
>    [7]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac/shard-bmg-7/igt@xe_exec_system_allocator@many-64k-new.html
>    [8]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181189v2/shard-bmg-3/igt@xe_exec_system_allocator@many-64k-new.html
> 

Both are suspected to be related to same issue [2], but nothing related to this series.

[2] https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9646

>   * igt@xe_sriov_vram@vf-access-after-resize-up:
>     - shard-bmg:          NOTRUN -> [ABORT][9] +2 other tests abort
>    [9]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181189v2/shard-bmg-8/igt@xe_sriov_vram@vf-access-after-resize-up.html
> 

Known issue, this failure should fixed with recent drm-tip:
9d9f429ed638 drm/xe/hwmon: Remove registration_lock

So this patchset seems good to merge, except for the last patch , which we agreed to drop.
Hoping since there was no caller, we can still consider this CI cycle to be valid but if another CI cycle is preferred,
I can push another rev with the dropped patch.

Brian

...
> 
> Build changes
> -------------
> 
>   * Linux: xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac -> xe-pw-181189v2
> 
>   IGT_9234: 9234
>   xe-6342-0147b8c90a9488056aa54a6db9f693bb82012cac: 0147b8c90a9488056aa54a6db9f693bb82012cac
>   xe-pw-181189v2: 181189v2
> 
> == Logs ==
> 
> For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181189v2/index.html

