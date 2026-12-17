Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA757606A31D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 16:55:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NZ9Pj/bi
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 979ED113248;
	Thu, 17 Dec 2026 16:55:08 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B75D9113248
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 16:55:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797526503; x=1829062503;
 h=message-id:date:subject:to:cc:references:from:
 in-reply-to:content-transfer-encoding:mime-version;
 bh=peXmsonKO6MDzIFcxSBiZtj9MymOJlpqsO9b7mH/Su0=;
 b=NZ9Pj/biYznyzmsqsCuvvGLqKzoxU5huwIGniIAaiISVHOEulohSjdp0
 zkBPCDBvuwsYgvSKbzpriQyg7Hdyhr49KU/X8Ogu22wXFfSn2r0qfxxqY
 SRLLUxcJjMUwWKYZEl236zBrGS5ePjw1zckBw8cAwos3QGXv+4ePfn+d+
 dIkX0Mfk2RlPocprfGyn6OVum3p8rHNImPMCSiPzgxW1hME0rPJHm3NCH
 iZ0h9dQzHVmuCeO2Fnl+V2GEZxwuZzukGABqXj2aG5vIBTh7a+TBZpw+x
 tjFEu5RH541IJmhhuoPqQ1YcAKo0nQnYFOUgIo9JUO/wNNN50zZ/rllPM A==;
X-CSE-ConnectionGUID: 0rrliYA3ThqgaxmaJqLKBQ==
X-CSE-MsgGUID: 8fzzaOaHTkiQ1VyQTs59Fw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6577090"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6577090"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
 by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:55:03 -0800
X-CSE-ConnectionGUID: 4E43I4YcQx6nFzPrujEawA==
X-CSE-MsgGUID: AraMSuPiQn6BcgR0ncrwvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; d="scan'208";a="19707383"
Received: from fmsmsx903.amr.corp.intel.com ([10.18.126.92])
 by fmviesa013.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 17 Dec 2026 08:55:02 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx903.amr.corp.intel.com (10.18.126.92) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:55:01 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58 via Frontend Transport; Thu, 17 Dec 2026 08:55:01 -0800
Received: from DM1PR04CU001.outbound.protection.outlook.com (52.101.61.27) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.58; Thu, 17 Dec 2026 08:54:50 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=OC8Acf+QPZIyVadI1ffoviGtfK9K08fbPfQAFCBZ5MAvMg6aHfrYE9zb32VP81BT2CQzqTo4Bnc5eCK2FY1Q4gSmBnD/N4B/HqudID7scUF3AfHmk/kT7pBXRUiD8teoOpPnTgZnU0bOAd2NtC/xUeFQ07WfOPoWFD4yJCtTRg5ks2XyfHHbNaaRrf1xvsHClAlPzKln9PaGSZW9Be92brUhVibd8w8A0XtjMNn+HMF/GD7muz5uvWIxkGzUIyjLcH40AR9t1J2R8LO0TTCIo66RhChMWUU6sMAkYg/tvLxRd9YeJIyklpIoaVn924fBBn7VAVyJoqca17ZCCaPZaA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=peXmsonKO6MDzIFcxSBiZtj9MymOJlpqsO9b7mH/Su0=;
 b=o7b1zLHSJpeE7fTTWrcb5Phh1I/Qrkyi6POTxvDoc/pfC/xV7Snm6tnWWwom/NZSfWn3uYhCP1csSG3/TMUS1mLNWzDEF/b7bvHrQP77XJoNIjYH7nfhtRYDT4gcCpCRfqX4Ox3NnwXFULDMvPnLYV1bpGgQzSXarDj3TBcod8SumtEkPFyeviwl2rcq87aAU8T7x9J+lvAAiKdeaLg6uKiVf6ndY9m+z9T7E54EJxiXkRjamdl05r4ztMs6HDzCcPMVMhmlOw/P5FOCAGDAlPXjeQjGEfrf3K6zB6KNJAmgd74+0ke3VMMD4V9CQIzBBpvd3P/ZpdTPhwRZd5QWfw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from DM4PR11MB6214.namprd11.prod.outlook.com (2603:10b6:8:ac::7) by
 DS0PR11MB9504.namprd11.prod.outlook.com (2603:10b6:8:28f::7) with
 Microsoft
 SMTP Server (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.21.688.17; Thu, 17 Dec 2026 16:54:48 +0000
Received: from DM4PR11MB6214.namprd11.prod.outlook.com
 ([fe80::2896:ebe:3c3:8584]) by DM4PR11MB6214.namprd11.prod.outlook.com
 ([fe80::2896:ebe:3c3:8584%6]) with mapi id 15.21.0731.005; Thu, 17 Dec 2026
 16:54:48 +0000
Message-ID: <2b5c05e0-e398-415f-9ad6-e9bad6615e61@intel.com>
Date: Thu, 17 Dec 2026 17:54:43 +0100
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 3/7] drm/xe/vf: Query and reserve bad LMEM pages at init
To: =?UTF-8?Q?Piotr_Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>
CC: <intel-xe@lists.freedesktop.org>, <michal.winiarski@intel.com>,
 <tejas.upadhyay@intel.com>
References: <20261211101318.3556727-1-lukasz.laguna@intel.com>
 <20261211101318.3556727-4-lukasz.laguna@intel.com>
 <20261214130442.vcvzf4pu4utarfd4@intel.com>
From: "Laguna, Lukasz" <lukasz.laguna@intel.com>
Content-Language: en-US
In-Reply-To: <20261214130442.vcvzf4pu4utarfd4@intel.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: VIUP296CA0121.AUTP296.PROD.OUTLOOK.COM
 (2603:10a6:800:350::13) To IA1PR11MB6195.namprd11.prod.outlook.com
 (2603:10b6:208:3e9::8)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: DM4PR11MB6214:EE_|DS0PR11MB9504:EE_
X-MS-Office365-Filtering-Correlation-Id: 01707c8a-c1f5-49bb-006a-08df5c5e7571
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|23010399003|366016|1800799024|376014|11063799006|261021121427099003|4143699003|261026121527099003|6133799003|261021135927099003|261022113327099003|261022105027099003|261026140227099003|18002099003|22082099003|56012099006|261009221227099003|261102123227099003|261028144727099003|261009223027099003|10067099003;
X-Microsoft-Antispam-Message-Info: XC3az5fVACQDTSO98QzgNViJJxZxiunj/xyA63oS3lpgR0zVNSxQVxvDrhIiFVV02AYcy3z76Tw6mHYMAnUEi0nVS0RVasF3vLlTcVrw0AwWfVuWtKR4Hlb9cmZelf9tm5PACMqysWghb0ZLpms3ZstGVBlRp8YD8VpBdDxSephUwDz6a9h1Nf/VM5ar/ls9bFOiMmvvp9+259mwcptwQXHDV3IDitwXFUtskEv0/qOmjjQBO+pnTyc3CbJIQLMioCZMJbz/xlvyUyP8LEjDn1h3VU1413MPyUS/YoxRPEyILHozK+mKUyQKaggHd4C/4gKuEjPkPTtC0AtQAswmlQqjJYCkbGv9LF28wb6D5NMNwgUj2Ix8FOvpni2tjWivDaG089A122UgYMZCTFfWxaWkcNqsO8X99Kv437dh/T0fcOVGuKRL/qzjXc387/6q0rDTM9AKCi0LCGqFzuC+ZvvYlrpEjjTaMGht4uCkq830HaToXMSen3GFDUK6cy0ofgJe4s7fxebdNI8PjOJ6Ma6mUEnXJYFhlCJreAqdnegf9z/QxUVNoXf1WGpHpERaeq+RpafKvxPcGneFfFHHsPqUkEuPN/B4V8dZouRjD2YDxCXdTWRUfH9PTxSh/4YVE9sgcs/aceWbve9G3ijr8v/k6H5AACbMEYVRQBBzvnk=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:DM4PR11MB6214.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(23010399003)(366016)(1800799024)(376014)(11063799006)(261021121427099003)(4143699003)(261026121527099003)(6133799003)(261021135927099003)(261022113327099003)(261022105027099003)(261026140227099003)(18002099003)(22082099003)(56012099006)(261009221227099003)(261102123227099003)(261028144727099003)(261009223027099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?S2U1U1FIQXRpemZ4ZTZLZnMyOXB3VE1EaDliWDlNVHRjTXB6c2haQ2VXMlhJ?=
 =?utf-8?B?YU13VlhRV3VaNW1mQkxpaHNOQTN4bTR2dlZLaGI1Y3RlM1JUZ2pTVnM5N3NM?=
 =?utf-8?B?UDB3dXI5NWJYRHN6SFdLOVZYdW1VRWk0TkVCeVFHSWo3eC9RZjVZYThCMm5j?=
 =?utf-8?B?eVFwZEpKUlFJQjdYdGs5WGg0MnRFZ2N6U3plWHZpMTZIRWJvanhhdUt2TVUx?=
 =?utf-8?B?bnFEUHVoaDR5QmxVNlNtMVorbUMwcXIzQVNxT3E3Tk16QWloa2pZZmkwWGZk?=
 =?utf-8?B?N2xJaFdPbmVxOVFuUWNBS1pGNTlIVERWdWo5L0k3RXJPOEU3K0pRbHB2T0Va?=
 =?utf-8?B?OHlPTDR4aXIvMjAvczAybElNbVRGZ1orbUVpRTJXZUlCS09rcTcvSkhwM2Ex?=
 =?utf-8?B?UGJuRHVNK2liM242a3plRGYvZFgyUVJma3lQcmp6b2Jlc1ROcHJ5aUtOKys3?=
 =?utf-8?B?V3dDMm95NFAyczJDNE45enE4dE1RSWZ1MndvQnArQUF1MCtnb2FGbUtXeld5?=
 =?utf-8?B?akJRc2tlYXNUR3V0UWJxUXkwSnZlQkNKb3RQSktTTGRycFNhUUdsOFloN09G?=
 =?utf-8?B?TTdCcDBpMmtMeTQwN2g1WXlhN2FodUpxemtUOUo1SU1pMW94N2p2VDFDLzlN?=
 =?utf-8?B?bUM5WGg2ajRRQklpd3RrbTNvTVNrMTRLdWdxWkFxTDBTbTd5WUxEM0FYc3Zy?=
 =?utf-8?B?eDRQK0tDbjBnVVoxcEhBZDBETVFvVFFMOHJnTDIwT2JKdHdaS3Y5UkRxNzN5?=
 =?utf-8?B?Z3RGMDJTVXBqNU1wZ1ZTdE5IbUpCN0phQkNLdE1zSkcrc2tZOU5SMEdmaHNu?=
 =?utf-8?B?RE95NEdTc3p1VndxKzd2WktZdmp5WWlwNTBJK0RHM255SitxODIwUDdVVTlw?=
 =?utf-8?B?cCsxZUdhUEVUWG1pdW1IMDVrSjZzOVRNWDlmWEg0bzdJMUt2dUVCRnlMVWlk?=
 =?utf-8?B?eWJWd0JIQ2hFVUhzdmxoK3RmVk1DNDl3cmRYanhhSWhVV3RtdGJzSzNYekQ4?=
 =?utf-8?B?L0FHWWkraWZ0c0RmTVNYNmNQMFNERjNrKzV1elVXUC9EQkxRUlR2VHg1NnV5?=
 =?utf-8?B?NUZTem9ESXozaVluRktKK2U4SzVkWTdDZmYzb01BbUJWRzdmMmRzbmp1Mmsx?=
 =?utf-8?B?bS83OFBCZnIyZk5ORVI0QTdiRmoxeVhYOVFmcDhMQWd2eXlZZk5sRStVOU5j?=
 =?utf-8?B?TXliVjVvTGJXSnk1M0FVQlUybTRHdTV0dCtsbERna3hxcHpIb2FKb09hcTJV?=
 =?utf-8?B?aHJNdDlJdTROdWdFTW5RbG4wUTZYRlNYK1RpQ2hPQUVpamxNUVBEb1lQWEwv?=
 =?utf-8?B?UWtIMEhtUlMrZEJLK05JZEtuU0o0UFlQV2VYK3psanVtVDZ4ZjNCemFSajd0?=
 =?utf-8?B?UlJ5aFVGeDZKTXdkTmhOTmN3VCtIRk1CTG9SV00vTlRnZ09ZNHlMSzlXQ0o0?=
 =?utf-8?B?TmNkbko4aWtaai92WTBSZ3pFVWU4a0JGcHhFTWduOE9JMEhuM3JoS2lqU2FJ?=
 =?utf-8?B?VUM4bVp4amFwQ1ovbWFJa29XZ3dUWUEwdWRhR0M4eWppdzVnMW00UWRBUWZs?=
 =?utf-8?B?MWM2bDBVaGxyUUhrSDZPcjlqUVRJM3hkSHNEaUxPNWQ5SDkwSlhoVUlGMHQ1?=
 =?utf-8?B?RklDUGsxRXN0R3VhVi9sVllQZExuM1lxRlpsL2l2bk10WTMvMnJxcW1BYVR5?=
 =?utf-8?B?cFRzS3V1U0ZNajdaVC9hNmtvVnIxM1Bma0xaWmxDamRIQUZsaDJOSmNlY0Y2?=
 =?utf-8?B?R1lJV3dteWYyVEF0SEJLQXRWMjUrMXM1TmREZjNrWlIvUFV1emx3eitjN2VP?=
 =?utf-8?B?bDRzT0FCWjRzTE9udUlmeUdMdnRjU1RoamRXQS82TjVYWENqMjN3QUdON1ph?=
 =?utf-8?B?UkRRUlNyVUJlVTZUeGtKZkd6ek1HbWlLLzFLME1xYU9WNnhkZmJmNXNLQnpz?=
 =?utf-8?B?T254YTVjemJCR25FWnFaOUtHbGlnaVlseHByUjNHV3RvMnFZakhyUklhMEd3?=
 =?utf-8?B?bDVOTFNTNWpPWStDMXNac0YvRFZXVHp6NFJLTUtJMUF6VVJrbTVvQ0V0Q1JF?=
 =?utf-8?B?UUJKUlZWc2N6T0lTbFpQMmJZM2x4QS9hcFcrR0tnamlPdDVBazI3SS9yWXli?=
 =?utf-8?B?T3MzSjZ1bElOS1E2Y2cyMnhKNjF5eDFrU3FyeFMzbi9iM2JVbDBJcU1RODBL?=
 =?utf-8?B?VDJBb2hmeXF6OGN4NGpyRnloZDNDOVpJZmNwRXRVUzd1NE1Sc2hieEkwcmpv?=
 =?utf-8?B?RjZlTTZMV1hlaEFKZWdWWW5uZUJKNDNUMkJVN2thUGY0VS9mZWNpamZUUlhO?=
 =?utf-8?B?S09GaXZoRHlXOWZiUTl3QlJGUkk3ZHZWK2JxM1pqamw5S0c2VG42Zz09?=
X-Exchange-RoutingPolicyChecked: At2tVVULAWocPT8lbu65Z4VkIzMFYedFHf8nZYAmC/ho9hZ+SjoUVwT0j6RLw2+wwxIXzP5+z8gMoNoyFKXhDQQqSUTXC69GCrtlhJwW4aqe+npCwf5/MGYvLyFfLbsPwjsLfvDdF/ZQKUN6RebrqmxzvGzp9izC4Rqv8IGMTPghTcjgGATrnWJHb7RwRji6zLxvnOwO/R/eY1HtZD80SH5gilMHhxWxC5VeDK0YrZmtJNVn79TBeMrHjoJm4eBPsnWkDHihpH+sPV7MgI14KoVrBPCMRnteyxHwpKFDM7/j0WjWvCK3RDuGHoTv3fFRFAJFWHvuUrHcO7DaCN8X/w==
X-MS-Exchange-CrossTenant-Network-Message-Id: 01707c8a-c1f5-49bb-006a-08df5c5e7571
X-MS-Exchange-CrossTenant-AuthSource: IA1PR11MB6195.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 17 Dec 2026 16:54:48.5208 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: 5BjPQ0fgJw5c1xKg1wgavfhrJmqr10ErXIZq+qQpF7TpKyjNfDd4r94kd+Hyl4ifKK7yKZSxyAJ7ImN/26scnw==
X-MS-Exchange-Transport-CrossTenantHeadersStamped: DS0PR11MB9504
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
	SPF_PASS,USER_AGENT_SANE_1 autolearn=ham autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1


On 12/14/2026 14:04, Piotr Piórkowski wrote:
> Lukasz Laguna <lukasz.laguna@intel.com> wrote on pią [2026-gru-11 11:12:34 +0100]:
>> Use the VF2PF_QUERY_BAD_PAGES relay action to fetch the bad LMEM pages
>> from the PF and reserve them in the VRAM manager, so they are excluded
>> from further allocations.
>>
>> Retiring the bad pages is best effort. The query is only possible once
>> the VF/PF relay is available, so a bad page may already be used by a
>> pinned kernel BO and can't be reserved. A failure to query or reserve
>> them does not prevent the VF from initializing.
>>
>> Signed-off-by: Lukasz Laguna <lukasz.laguna@intel.com>
>> ---
>>   drivers/gpu/drm/xe/Makefile                   |   1 +
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c | 137 ++++++++++++++++++
>>   drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h |  13 ++
>>   drivers/gpu/drm/xe/xe_guc.c                   |   3 +
>>   4 files changed, 154 insertions(+)
>>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>>   create mode 100644 drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>>
>> diff --git a/drivers/gpu/drm/xe/Makefile b/drivers/gpu/drm/xe/Makefile
>> index 3bfffdf5cbf6..b669cdb4c976 100644
>> --- a/drivers/gpu/drm/xe/Makefile
>> +++ b/drivers/gpu/drm/xe/Makefile
>> @@ -175,6 +175,7 @@ xe-$(CONFIG_UEFI_CPER) += xe_cper.o \
>>   # graphics virtualization (SR-IOV) support
>>   xe-y += \
>>   	xe_gt_sriov_vf.o \
>> +	xe_gt_sriov_vf_bad_pages.o \
>>   	xe_guc_relay.o \
>>   	xe_memirq.o \
>>   	xe_sriov.o \
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> new file mode 100644
>> index 000000000000..dfe925e44ca4
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.c
>> @@ -0,0 +1,137 @@
>> +// SPDX-License-Identifier: MIT
>> +/*
>> + * Copyright © 2026 Intel Corporation
>> + */
>> +
>> +#include <linux/bitfield.h>
>> +
>> +#include "abi/guc_relay_actions_abi.h"
>> +
>> +#include "xe_assert.h"
>> +#include "xe_bo.h"
>> +#include "xe_device.h"
>> +#include "xe_gt.h"
>> +#include "xe_gt_sriov_printk.h"
>> +#include "xe_gt_sriov_vf.h"
>> +#include "xe_gt_sriov_vf_bad_pages.h"
>> +#include "xe_guc_relay.h"
>> +#include "xe_sriov.h"
>> +#include "xe_ttm_vram_mgr.h"
>> +#include "xe_vram_types.h"
>> +
>> +/* Return: 0 on success, also if the page was already reserved, or a negative error code. */
>> +static int vf_reserve_bad_page(struct xe_gt *gt, u32 pfn)
> LMEM is a tile resource, so we should use xe_tile here
>
>> +{
>> +	struct xe_tile *tile = gt_to_tile(gt);
>> +	struct xe_vram_region *vram = tile->mem.vram;
>> +	u64 offset = (u64)pfn << XE_PTE_SHIFT;
>> +	int err;
>> +
>> +	xe_gt_assert(gt, xe_gt_is_main_type(gt));
>> +
>> +	xe_gt_sriov_dbg_verbose(gt, "Reserving bad page %#x\n", pfn);
>> +
>> +	if (unlikely(offset >= vram->usable_size)) {
>> +		xe_gt_sriov_notice(gt, "Bad page %#x is outside of LMEM\n", pfn);
>> +		return -ERANGE;
>> +	}
>> +
>> +	err = xe_ttm_vram_handle_addr_fault(gt_to_xe(gt),
>> +					    vram->dpa_base + ALIGN_DOWN(offset, PAGE_SIZE), true);
> When a bad page hits an already allocated kernel BO (or a pinned user BO),
> xe_ttm_vram_handle_addr_fault() prints:
>
>    drm_err(&xe->drm, "... is critical kernel bo, requesting SBR\n");
>
> On VF, querying bad pages happens after several kernel BOs are already
> pinned in VRAM, so hitting this case is expected and VF cannot trigger SBR
> anyway. Even though we treat this as best-effort here and log it with
> xe_gt_sriov_notice(), that underlying drm_err() will still cause CI failures
> (dmesg-warn/dmesg-fail) with a misleading SBR message.
>
> We should avoid logging drm_err("... requesting SBR") inside
> xe_ttm_vram_mgr on VFs (or move that error log to the caller that actually
> requests the reset).
>> +	if (!err || err == -EEXIST)
>> +		return 0;
>> +
>> +	/*
>> +	 * TODO: on -EIO or -ENOMEM trigger VF reset and reserve the known
>> +	 * bad pages on reinit, before any allocation
>> +	 */
>> +	xe_gt_sriov_notice(gt, "Failed to reserve bad page %#x (%pe)\n",
>> +			   pfn, ERR_PTR(err));
>> +	return err;
>> +}
>> +
>> +/* Return: 0 on success or a negative error code on failure. */
>> +static int vf_query_and_reserve_bad_pages(struct xe_gt *gt)
>> +{
>> +	u32 request[VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_LEN];
>> +	u32 response[VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN + 32];
>> +	u32 limit = ARRAY_SIZE(response) - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>> +	u32 *pfns = response + VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>> +	u32 count, remaining, num, i;
>> +	u32 start = 0;
>> +	int ret;
>> +
>> +	xe_gt_assert(gt, IS_SRIOV_VF(gt_to_xe(gt)));
>> +	xe_gt_assert(gt, limit);
>> +
>> +	/* this is part of the 1.1 PF/VF ABI */
>> +	if (!xe_gt_sriov_vf_is_negotiated(gt, 1, 1))
>> +		return -ENOPKG;
>> +
>> +	request[0] = FIELD_PREP(GUC_HXG_MSG_0_ORIGIN, GUC_HXG_ORIGIN_HOST) |
>> +		     FIELD_PREP(GUC_HXG_MSG_0_TYPE, GUC_HXG_TYPE_REQUEST) |
>> +		     FIELD_PREP(GUC_HXG_REQUEST_MSG_0_ACTION,
>> +				GUC_RELAY_ACTION_VF2PF_QUERY_BAD_PAGES) |
>> +		     FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_0_LIMIT, limit);
>> +
>> +repeat:
>> +	request[1] = FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_TILE, gt_to_tile(gt)->id) |
>> +		     FIELD_PREP(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start);
>> +	ret = xe_guc_relay_send_to_pf(&gt->uc.guc.relay,
>> +				      request, ARRAY_SIZE(request),
>> +				      response, ARRAY_SIZE(response));
>> +	if (unlikely(ret < 0))
>> +		return ret;
>> +
>> +	if (unlikely(ret < VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN))
>> +		return -EPROTO;
>> +
>> +	num = ret - VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_MIN_LEN;
>> +	count = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_0_COUNT, response[0]);
>> +	remaining = FIELD_GET(VF2PF_QUERY_BAD_PAGES_RESPONSE_MSG_1_REMAINING, response[1]);
>> +
>> +	xe_gt_sriov_dbg_verbose(gt, "bad pages count=%u start=%u remaining=%u\n",
>> +				count, start, remaining);
>> +
>> +	if (unlikely(count != num))
>> +		return -EPROTO;
>> +
>> +	for (i = 0; i < num; i++)
>> +		vf_reserve_bad_page(gt, pfns[i]);
>> +
>> +	if (remaining) {
>> +		/* PF must make progress, otherwise we would loop forever */
>> +		if (unlikely(!num))
>> +			return -EPROTO;
>> +		start += num;
>> +		goto repeat;
> We should protect against overflow here
> by calling
> check_add_overflow(start, num, &start) and !FIELD_FIT(VF2PF_QUERY_BAD_PAGES_REQUEST_MSG_1_START, start)
> to avoid an infinite loop in the case of an invalid value from PF.
>
>
>> +	}
>> +
>> +	return 0;
>> +}
>> +
>> +/**
>> + * xe_gt_sriov_vf_bad_pages_query_and_reserve() - Query and reserve bad LMEM pages.
>> + * @gt: the &xe_gt
>> + *
>> + * Query the PF for the bad pages of the VF's LMEM on the tile associated with
>> + * the @gt and reserve them in the VRAM manager to prevent the VF from
>> + * allocating them. This is best effort, any failure is only logged.
>> + *
>> + * This function is for VF use only.
>> + */
>> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt)
>> +{
>> +	struct xe_device *xe = gt_to_xe(gt);
>> +	int err;
>> +
>> +	if (!IS_DGFX(xe) || !xe_gt_is_main_type(gt))
>> +		return;
>> +
>> +	err = vf_query_and_reserve_bad_pages(gt);
>> +	if (err == -ENOPKG)
>> +		xe_gt_sriov_dbg(gt, "Bad pages query not supported by negotiated VF/PF ABI\n");
>> +	else if (unlikely(err))
>> +		xe_gt_sriov_err(gt, "Failed to query bad pages (%pe), continuing without it\n",
>> +				ERR_PTR(err));
>> +}
>> diff --git a/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> new file mode 100644
>> index 000000000000..c62ab3e880ad
>> --- /dev/null
>> +++ b/drivers/gpu/drm/xe/xe_gt_sriov_vf_bad_pages.h
>> @@ -0,0 +1,13 @@
>> +/* SPDX-License-Identifier: MIT */
>> +/*
>> + * Copyright © 2026 Intel Corporation
>> + */
>> +
>> +#ifndef _XE_GT_SRIOV_VF_BAD_PAGES_H_
>> +#define _XE_GT_SRIOV_VF_BAD_PAGES_H_
>> +
>> +struct xe_gt;
>> +
>> +void xe_gt_sriov_vf_bad_pages_query_and_reserve(struct xe_gt *gt);
>> +
>> +#endif
>> diff --git a/drivers/gpu/drm/xe/xe_guc.c b/drivers/gpu/drm/xe/xe_guc.c
>> index 220103877413..1e7aab166dc4 100644
>> --- a/drivers/gpu/drm/xe/xe_guc.c
>> +++ b/drivers/gpu/drm/xe/xe_guc.c
>> @@ -25,6 +25,7 @@
>>   #include "xe_gt.h"
>>   #include "xe_gt_printk.h"
>>   #include "xe_gt_sriov_vf.h"
>> +#include "xe_gt_sriov_vf_bad_pages.h"
>>   #include "xe_gt_throttle.h"
>>   #include "xe_gt_sriov_pf_migration.h"
>>   #include "xe_guc_ads.h"
>> @@ -1348,6 +1349,8 @@ static int vf_guc_min_load_for_hwconfig(struct xe_guc *guc)
>>   	if (ret)
>>   		goto err_out;
>>   
>
>> +	xe_gt_sriov_vf_bad_pages_query_and_reserve(gt);
> It seems to me that we should only do this on the primary GT. That's why I'm wondering if this
> is the right place to call it.

xe_gt_sriov_vf_bad_pages_query_and_reserve() exits on non-primary GT.

> Besides, what about Migration? We have new hardware with new VRAM, so we need to support that
> somehow (or at least explain why we don't support it).

This patch handles only quering at probe/init. Migration will be handled 
separately. I described follow-ups in the cover letter:

Known limitations:

- The init query needs the VF/PF relay, which is only available once
   GuC communication is enabled. By then some pinned kernel BOs are
   already allocated in VRAM, and a bad page within one of them can't
   be reserved. Recovering from that, by resetting the VF and reserving
   the known bad pages before any allocation, is left as a TODO.

- Bad pages are only queried at probe. They are not queried again
   after a GT reset, VF FLR or VF migration. Handling this is left for
   a follow-up.


I've addressed all the remaining comments in v2. Thanks for review!
Lukasz

> Thanks
> Piotr
>> +
>>   	return 0;
>>   
>>   err_out:
>> -- 
>> 2.43.0
>>
