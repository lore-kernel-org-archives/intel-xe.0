Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D7CE1606A330
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 10:08:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NZ1M9te4
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A37E610F8EB;
	Tue,  8 Dec 2026 10:08:16 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 77EC410F8FA
 for <intel-xe@lists.freedesktop.org>; Tue,  8 Dec 2026 10:08:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796724491; x=1828260491;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:content-transfer-encoding:mime-version;
 bh=f7yY3wNmwm1vdIBwa/Wp2vH/ABqGSxFd/O2fTcxZtLM=;
 b=NZ1M9te4Z8knS2G73EtZ2mskN63fcqPJgrpefjxbflbiplSdL0OkW7kn
 EjhobtuNM7PJTTKdHCf6I4cs8DQNE5wm76rec+NGiyxxYjWi4VffU2G0T
 OP7/E3jwl+wYJELMq0zfEYu7aZw3NYcdkfk/WAxMBAX5kHt60/V8k5KtM
 fbJkRF1Pby97dd1lYkeRa072z5cLFO0WpSkL/sHLEyhyJCwcx8gOVx7a2
 mLv1DXYW8sL1FvbEjDeIGzYxmiw9Id9PUaCWemjXMSIgS8Spzx1a2YNiR
 p9UTB6YqAuZodKM/D20EpS06lBep+oW0sSWcUL8XaBSoRmz68dIgBiC3R A==;
X-CSE-ConnectionGUID: IM8/0GhJSNmsHa36jQVBsQ==
X-CSE-MsgGUID: zehooSg0QK2GgqaLNtrXfA==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5739309"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5739309"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
 by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:10 -0800
X-CSE-ConnectionGUID: 0LsO8D5gSDScZgQHxaU0Rw==
X-CSE-MsgGUID: xfhRz+cWQTK2druExuzdfQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="6406402"
Received: from fmsmsx901.amr.corp.intel.com ([10.18.126.90])
 by orviesa010.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 08 Dec 2026 02:08:10 -0800
Received: from FMSMSX901.amr.corp.intel.com (10.18.126.90) by
 fmsmsx901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:09 -0800
Received: from fmsedg901.ED.cps.intel.com (10.1.192.143) by
 FMSMSX901.amr.corp.intel.com (10.18.126.90) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57 via Frontend Transport; Tue, 8 Dec 2026 02:08:09 -0800
Received: from CH1PR05CU001.outbound.protection.outlook.com (52.101.193.39) by
 edgegateway.intel.com (192.55.55.81) with Microsoft SMTP Server
 (version=TLS1_2, cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id
 15.2.2562.57; Tue, 8 Dec 2026 02:08:09 -0800
ARC-Seal: i=1; a=rsa-sha256; s=arcselector10001; d=microsoft.com; cv=none;
 b=WLE+r2qXLKAEiVjoSYTUcVKsBu6g7f0IC3x1sF4+bGY7TdlKOXFTXFq2qgXgSOBh4FwJ5XbbxyFTdfaG3JHQXL4tSHDI2A1rerxK6vQi/8bvkuboW840q1EOHDDPgPbm2U4T9Yqp94Rscm9TcwSEbq4wsvuqD/rBAzGvzr5byHbJRqtdOfK5Tp08x7OBIu/N4IDZbw1ejY0ftraZEtpQeGI907MokXRYtUXjWwtvgsc/u7fLhXm9SckAi0lfPF9Sc58OMJZxvtrGDwhAHC34FYpvOmQr5emYqe++M0igU49j9k3TJqSV6xcPAhGc/CEAoLIbNeSvN4eozewqvIU/SA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=microsoft.com; 
 s=arcselector10001;
 h=From:Date:Subject:Message-ID:Content-Type:MIME-Version:X-MS-Exchange-AntiSpam-MessageData-ChunkCount:X-MS-Exchange-AntiSpam-MessageData-0:X-MS-Exchange-AntiSpam-MessageData-1;
 bh=f7yY3wNmwm1vdIBwa/Wp2vH/ABqGSxFd/O2fTcxZtLM=;
 b=tngiy40toOa+BE27sinoiD7fN5ojBxLShIIW/gqcenSGl1ivlF51PZ7y1yNa97Vf5yrfhnHAebNp8IpmDVfYpVoGHFhgqred3UDUCupqGxK4eHLjJJuNHghiXDOFfUl+oQ77KIZcfInPv29HxGmfJRaBgriHXxAgJI6emsobwjl91vDTqcM/y18Zk3FwuOMvuGBpzrKDIwmHm2sgz98cX5A/YEYEsT1tXzAQID+rCOSoOmcdJavegFPOQxqDc6AZquLjoaO9refREg3kPsVUZFrVUUlZ7gyVYgD6IcC8gYefqecXYwbDLtR6uNo4IBlIiJobVZZAAEqYEEEQlLwuFw==
ARC-Authentication-Results: i=1; mx.microsoft.com 1; spf=pass
 smtp.mailfrom=intel.com; dmarc=pass action=none header.from=intel.com;
 dkim=pass header.d=intel.com; arc=none
Authentication-Results: mx.microsoft.com 1; dkim=none (message not signed)
 header.d=none;dmarc=none action=none header.from=intel.com;
Received: from PH8PR11MB8039.namprd11.prod.outlook.com (2603:10b6:510:25f::18)
 by IA3PR11MB452602.namprd11.prod.outlook.com (2603:10b6:208:54a::7)
 with Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.21.688.15; Tue, 8 Dec
 2026 10:08:08 +0000
Received: from PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92]) by PH8PR11MB8039.namprd11.prod.outlook.com
 ([fe80::42df:f465:90a8:df92%3]) with mapi id 15.21.0688.013; Tue, 8 Dec 2026
 10:08:07 +0000
From: =?UTF-8?q?Pi=C3=B3rkowski=2C=20Piotr?= <piotr.piorkowski@intel.com>
To: <intel-xe@lists.freedesktop.org>
CC: Michal Wajdeczko <michal.wajdeczko@intel.com>, Rodrigo Vivi
 <rodrigo.vivi@intel.com>, =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?=
 <piotr.piorkowski@intel.com>
Subject: [PATCH v2 10/12] drm/xe/pf: Import VGPU profiles using debugfs
Date: Tue,  8 Dec 2026 11:07:13 +0100
Message-Id: <20261208100715.967706-11-piotr.piorkowski@intel.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261208100715.967706-1-piotr.piorkowski@intel.com>
References: <20261208100715.967706-1-piotr.piorkowski@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-ClientProxiedBy: DUZPR01CA0265.eurprd01.prod.exchangelabs.com
 (2603:10a6:10:4b9::15) To PH8PR11MB8039.namprd11.prod.outlook.com
 (2603:10b6:510:25f::18)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-MS-PublicTrafficType: Email
X-MS-TrafficTypeDiagnostic: PH8PR11MB8039:EE_|IA3PR11MB452602:EE_
X-MS-Office365-Filtering-Correlation-Id: 3722a898-3784-41f4-6140-08df55132837
X-MS-Exchange-SenderADCheck: 1
X-MS-Exchange-AntiSpam-Relay: 0
X-Microsoft-Antispam: BCL:0;
 ARA:13230040|376014|366016|23010399003|1800799024|5023799004|11063799006|6133799003|261009223027099003|18002099003|22082099003|56012099006|261021123027099003|261022105027099003|261022075727099003|261028144727099003|261102123227099003|261026140227099003|261021121427099003|261026121527099003|10067099003;
X-Microsoft-Antispam-Message-Info: dNX4Z6URsGQDtDjFHLoi9Hkq7lNbLd9/fP/UtHemHzbkPxqFouT3fAvbRBOKA54v1wXAAkhcdc31zDwkfZIAISO08XPoYCUFWad45hAgCYXo+VPCZKx+bvWK+zaEyolMrJ0fOARKOl/jDmFQoJmcfSKQ48+e1TcBV6V6FTR+rKx2SBsDyvwvkTdiXu0iwI010fhe5/g9TipXbDWxwqjUQpGmx1ipEjMO38uau0OVEIoUDaKBCrIWzl0dAiTFuo/zhrwiqYEXaW87Exqu66q/BCZXRE875oZ1E7360G5krAvXrnFGU3ePs9U8RZ+2zd34cy9bQwxZkPTkxnVnuMXqQDp6vwhZFVZlgXjxRQfj43JEpuF1bKyYWUZcavVOry8IGD2izgRilnMBi3pG9GBDgiN/d3DYj+nfn/9Mj8d8tbx/4ILpnzxOlm0gtIqe9VNhB7mV6oS6VkxZUYrIiFXtycFdjUBZG6BnJ1o3tqR0zW7HQtm/6ct2jfRNYsa8Ss66phuxGyJkbPBSmQpVzCs6iU2OXyY7dqpoTHEgKQbGIo6umm83VyUwLKXTK1JmsKKF+RBOtlTo/14xaLtGSV957/jr9IMU4Taeu5I9qIo1dpTLLKbMuCieboomdmmuN5q2S+isMB0NqifUCTiJLE7TlqGfEXq0Aie1XCfhbwY4kdo=
X-Forefront-Antispam-Report: CIP:255.255.255.255; CTRY:; LANG:en; SCL:1; SRV:;
 IPV:NLI; SFV:NSPM; H:PH8PR11MB8039.namprd11.prod.outlook.com; PTR:; CAT:NONE;
 SFS:(13230040)(376014)(366016)(23010399003)(1800799024)(5023799004)(11063799006)(6133799003)(261009223027099003)(18002099003)(22082099003)(56012099006)(261021123027099003)(261022105027099003)(261022075727099003)(261028144727099003)(261102123227099003)(261026140227099003)(261021121427099003)(261026121527099003)(10067099003);
 DIR:OUT; SFP:1101; 
X-MS-Exchange-AntiSpam-MessageData-ChunkCount: 1
X-MS-Exchange-AntiSpam-MessageData-0: =?utf-8?B?VVRXZUtKZVRoOXhGVEJ6U0QxSVg3RHFqMFRsc2wwVGUwM0VXR0hMNkJuMHl3?=
 =?utf-8?B?eUJRUVF6YUU5LzVCRm0xbU11RTNHa09kSmZiWkh4N29YaWVSSHk2Ky85cTJE?=
 =?utf-8?B?NUhWQUJHKzBkTFh4VDVyMWljbU1yQVJDTENNZFZmblpNTUV4YmtiTktXVkJQ?=
 =?utf-8?B?elM3MUt0SDJaeTF0blhnUjQrTWR6cTFTK3JoY3JBTTlIMUdxdG1BWGEwZEpp?=
 =?utf-8?B?YmFydzREaWxXaVVyVTZZZXRHeVB6OVFuTC9LVUkwbmVseG0yQ1AyNXI1OFJU?=
 =?utf-8?B?UUVaTlJOSGlWSC9ZbFlTUlJmOFgrVVhyZk13Rmp6ekRIK041T3V5QzZaUTdN?=
 =?utf-8?B?b1EwaE1YV1V2cUNFNXVNSkphaWVycmNSWTFlUzNwN2xjL1lKQkZQQ0t2T2xZ?=
 =?utf-8?B?bjJBaWZJS2VXNk8xRm4vaGhZSno5azk2ZmZ4RXFOSlRCRVNVOW9EVUlQTmZO?=
 =?utf-8?B?NlhNbGxKMklwUGRRTmwzU0Q0NnJNYy95T1EydmVpNGY0WlBlbEEya2VZU0t3?=
 =?utf-8?B?cVVOOHhyRG5sQ2twUk1id0Q5aHFsREI5emY4cHJIYVRnRVdRR2UrUENXT001?=
 =?utf-8?B?SU1nenFoRVlhYTRnNXdOTDMwd0xOUFZucFN3UDYwc0ZtYmlVNzl2Z1VyUnJn?=
 =?utf-8?B?bjBmQ0M4c2lXTDYzSW9zdHVINzdUcmZWdXc4Ny80RGlRUE1JSDZ1VStZSGRS?=
 =?utf-8?B?Z2JsaDB4VDRXclE5Tzlvd0xwZzJZeTR0TFNzejVrZ1hBeEhYYjRQWlFCTUtC?=
 =?utf-8?B?ZlpnY1BjTHNpcmllQjN5SXVPZFlzZWxKdlMrZWc1endRSTVoSERQUnVxeDRJ?=
 =?utf-8?B?QXl1SmZqTGtIeDhOOXhBUTI5cGlDVXo0cFQ3ekY4d2FpY1NqbGttZ3p0REJm?=
 =?utf-8?B?YkUwdEdUbEpJWmc3TGtvSnFCbWlXNC9odDNBaDdadUFLald5OUFOaVhGcEZV?=
 =?utf-8?B?R1I5ckY3SWRoSVEzWVFYRDN4aS9KY3RNY1J3bFVvQUxqWXg1Z293ME5EMnNL?=
 =?utf-8?B?RFpCb3grcFRlUHBnY21peHZzK2tYc1YxWU02bVZjYzdGOGFIZWhHV1Y1ZkxJ?=
 =?utf-8?B?K3NndjFNc05LdGQwT1lNRWtUK2hFK1hCZUVZWEVKWTFpbVFMV3pVUDRYVUZj?=
 =?utf-8?B?OFYyTnFnbmtJa1BpaWJnU3owbUg2a0pldUZScVZsVTUzUEpTNE42U0tWSDNy?=
 =?utf-8?B?SFk0Yy96U1UrRDJLZ2ZVMXprTkcvSktyaXlhcWJENTdzcWt5UzdPMk9EOGhM?=
 =?utf-8?B?dEhOK1JUb1ZieDgrYkJkZjlhZ2Y5UXZrVUZLWExsaGxWR1MralViNTNOT0g0?=
 =?utf-8?B?Szh0OFB5TlJVY3lHZjlSU216UkFCUG16S2FOKzFWQ0NydVRPckcvWGQ5VVF5?=
 =?utf-8?B?Y3RnVXdjSnpXNWF0OEIrWHh6b0RJcXptMk15bSsvV0dFRWI1VHhMV2dBVEpM?=
 =?utf-8?B?cVlVMFFxZktQSFQ0SU1Td3d3R2tvSGgzT2VFM2xZNzdrTVRULzBrc0NKRXdX?=
 =?utf-8?B?ZkNrTkdPTnJ5Z3E0SmVxc2ZpOFlZcFB0elVIcXNYSWFGRmFEUk1CbkkrbEV1?=
 =?utf-8?B?S0NpY0gvb3hZMG4xdGJCNUJYT0Q0M1lwYldmMUZRR3d0UXZibmdzSDJDR1Vp?=
 =?utf-8?B?S3RudnNzYWhDM2JWdm9lbWgrNlVnQUNtT1pkQ3lOdTVqQU42dDFoSW9xcEtI?=
 =?utf-8?B?em8zQUFjRjlTTGtXVEhPZDM4a3dQQ25vRUs5L0R2NmwzVFdCRTkzdFk3eHBv?=
 =?utf-8?B?RmhpY0l6WFgrUTBnd1RhTjNEV2VWYUQ1cU9rMzUzOHVVbWJXMXF1ZG1Yanlr?=
 =?utf-8?B?L2ppanB3SXdQaDI3MFdpUkdCUWlscVp6bXRzTVVTWWRoTkhlbmViTE41VUNT?=
 =?utf-8?B?MTN0cmdqcVBqZ2FVU3REdU44Z1ZEZkdUWjBIT3RwNmNQcW9pRXJVc3JtL1N4?=
 =?utf-8?B?dHEwdWdRdFRENExFeVJnMFREbEdTNVlyaCtoQWxSRGpKako4TTZkZGs0a3I4?=
 =?utf-8?B?UlZiSHJnTXAzZHdaTmZLV0s1L1oxV0p1OVo5YW5kYnlhV2ROZ2RSdm94T040?=
 =?utf-8?B?cG1iRklYcStYbTR2SGg4aENHU09RZDFYd2JsdkgzcmdjQjRtSEFvQ0RUa2tw?=
 =?utf-8?B?bFpWWEZlTWFsTkJKNTJOTTBGSStmNW16RWFlY1FwR3hyeDEvYnhsQzVtV3Y2?=
 =?utf-8?B?ZTFwS3BpMXVRakVmWGFMa3Z2anVuZktsRFp0MHpCQWQ0K05tMkI5elh4ZjFv?=
 =?utf-8?B?ZjVkeVJSNWZhNkJ3ay9vSElHeXNwQjZCWnVCTkNBQVlza0tQcVZ0T2NRWXJZ?=
 =?utf-8?B?NklkRDhwdkVERjN2d1QxcTdkRWo3SUFkYkQ2TTNjd2szbGhmMXpyZDZLYWlk?=
 =?utf-8?Q?7xQzS64Kdi3Wp+wo=3D?=
X-Exchange-RoutingPolicyChecked: So5sTqu2EzXVuZoSNibqYokBZ8WWB2BNxB2XKJqL0FZIyOkAhFldrmtboe8gzUPhuyOuHEL7V5SLrx7UFbLYRk4xIFCejDc+BNywkE84dJy/2y6qQ22Ulg3qtlZDbuVIaoodoqZC8WNiPnJZFV/DkZESRhT/cL1asrP2p/fCJu29Ho9BCeAnilsY9xO1lQxy1pdvzfxxXL0t8/GMNWUfhUC32DSqpk1Q3cqx4GuHWSD5myG5Csoixq5pZMbETFmo6Lyt1O/5guHnqcdWbQjF8549M4m648VaEj4NrnyCx9CfCm50YA3nKwS6Zvbt/QDo64CjCYOGZZ+4NjfhoEreBQ==
X-MS-Exchange-CrossTenant-Network-Message-Id: 3722a898-3784-41f4-6140-08df55132837
X-MS-Exchange-CrossTenant-AuthSource: PH8PR11MB8039.namprd11.prod.outlook.com
X-MS-Exchange-CrossTenant-AuthAs: Internal
X-MS-Exchange-CrossTenant-OriginalArrivalTime: 08 Dec 2026 10:08:07.8764 (UTC)
X-MS-Exchange-CrossTenant-FromEntityHeader: Hosted
X-MS-Exchange-CrossTenant-Id: 46c98d88-e344-4ed4-8496-4ed7712e255d
X-MS-Exchange-CrossTenant-MailboxType: HOSTED
X-MS-Exchange-CrossTenant-UserPrincipalName: TozRyddfKFcp/kTEhUBgLs90AIzCa7EbiI3NAO8M1X/LwCGg1C+Yo6JRQvE0hWUDT8dhaxxBxK5lE0ENqFgN8oW/mXGCPQMO8Dw60geqgOw=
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

Expose a write-only debugfs file to allow importing new VGPU profile
definitions for the current device. The blob is collected from all
writes and imported when the last file descriptor referring to the
open file is closed, so it works with shell redirections, and the
import result is reported back to the user as that close() result.

Like tracefs files such as kprobe_events, if the file is opened with
O_TRUNC, all already available profiles are replaced, otherwise the
imported profiles are added to them. Opening the file with O_TRUNC
without writing anything, or writing just a newline, deletes all
profiles. Since errors from close() are often ignored, opening the
file with O_TRUNC fails early if the profiles are in use.

v2: - don't import anything if any write fails (Sashiko)
    - don't import on release if the file was never flushed,
      like after a failed open() (Sashiko)

Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Signed-off-by: Michal Wajdeczko <michal.wajdeczko@intel.com>
Signed-off-by: Piotr Piórkowski <piotr.piorkowski@intel.com>
---
 drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c | 207 +++++++++++++++++++++++
 1 file changed, 207 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
index e9a295e6e85a3..f583501e48310 100644
--- a/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_sriov_pf_debugfs.c
@@ -17,6 +17,7 @@
 #include "xe_sriov_pf_profiles.h"
 #include "xe_sriov_pf_provision.h"
 #include "xe_sriov_pf_service.h"
+#include "xe_sriov_printk.h"
 #include "xe_tile_sriov_pf_debugfs.h"
 
 /*
@@ -143,6 +144,210 @@ static int profiles_info_show(struct seq_file *s, void *unused)
 
 DEFINE_SHOW_ATTRIBUTE(profiles_info);
 
+/*
+ *      /sys/kernel/debug/dri/BDF/
+ *      ├── sriov
+ *      :   ├── profiles_import		[write-only] binary { KLV, ... }
+ *
+ * Profiles are imported when the last file descriptor referring to the open
+ * file is closed, and the result is reported by that close(). If the file was
+ * opened with O_TRUNC, all already available profiles are replaced, otherwise
+ * imported profiles are added to them. Opening with O_TRUNC without writing
+ * anything (or writing just a newline) deletes all profiles. Profiles can't be
+ * replaced or deleted while they are in use, then open() with O_TRUNC fails.
+ * If any write fails, nothing is imported and the error is reported by close().
+ * Example:
+ *
+ *	cat a.bin > profiles_import		# replace with profiles from a.bin
+ *	cat b.bin >> profiles_import		# add profiles from b.bin
+ *	cat a.bin b.bin > profiles_import	# replace with profiles from both
+ *	: > profiles_import			# delete all profiles
+ */
+
+struct profiles_import {
+	/* protects the blob from concurrent writes and flushes */
+	struct mutex lock;
+	bool replace;
+	bool flushed;
+	int error;
+	size_t used;
+	size_t size;
+	u8 *blob;
+};
+
+static int profiles_import_open(struct inode *inode, struct file *file)
+{
+	struct xe_device *xe = extract_xe(file_dentry(file));
+	struct profiles_import *pi;
+
+	/* fail early, as errors from close() are often ignored */
+	if ((file->f_flags & O_TRUNC) && xe_sriov_pf_profiles_in_use(xe))
+		return -EBUSY;
+
+	pi = kzalloc_obj(*pi);
+	if (!pi)
+		return -ENOMEM;
+
+	pi->blob = kvzalloc(SZ_4K, GFP_KERNEL);
+	if (!pi->blob) {
+		kfree(pi);
+		return -ENOMEM;
+	}
+
+	mutex_init(&pi->lock);
+	pi->replace = file->f_flags & O_TRUNC;
+	pi->size = SZ_4K;
+	file->private_data = pi;
+	return nonseekable_open(inode, file);
+}
+
+static ssize_t pf_profiles_import_write_locked(struct profiles_import *pi, loff_t *pos,
+					       const char __user *buf, size_t count)
+{
+	ssize_t ret;
+
+	lockdep_assert_held(&pi->lock);
+
+	/* only append */
+	if (*pos != pi->used)
+		return -EINVAL;
+
+	if (*pos + count > XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE)
+		return -EFBIG;
+
+	if (pi->used + count > pi->size) {
+		size_t size = min_t(size_t, round_up(pi->used + count, SZ_4K),
+				    XE_SRIOV_PF_PROFILES_BLOB_MAX_SIZE);
+		u8 *blob;
+
+		blob = kvrealloc(pi->blob, size, GFP_KERNEL | __GFP_ZERO);
+		if (!blob)
+			return -ENOMEM;
+
+		pi->blob = blob;
+		pi->size = size;
+	}
+
+	ret = simple_write_to_buffer(pi->blob, pi->size, pos, buf, count);
+	if (ret < 0)
+		return ret;
+	pi->used += ret;
+
+	return ret;
+}
+
+static ssize_t profiles_import_write(struct file *file, const char __user *buf,
+				     size_t count, loff_t *pos)
+{
+	struct profiles_import *pi = file->private_data;
+	struct dentry *dent = file_dentry(file);
+	ssize_t ret;
+
+	guard(mutex)(&pi->lock);
+
+	/* this file is not protected by the debugfs proxy, see pf_populate_root() */
+	ret = debugfs_file_get(dent);
+	if (ret)
+		return ret;
+
+	ret = pf_profiles_import_write_locked(pi, pos, buf, count);
+	if (ret < 0)
+		/* don't import partial or no data, report the error on close() */
+		pi->error = ret;
+
+	debugfs_file_put(dent);
+	return ret;
+}
+
+static int pf_profiles_import_locked(struct xe_device *xe, struct profiles_import *pi)
+{
+	lockdep_assert_held(&pi->lock);
+
+	/* allow to use echo to delete all profiles */
+	if (pi->used == 1 && pi->blob[0] == '\n')
+		pi->used = 0;
+
+	if (!pi->used && !pi->replace)
+		return 0;
+
+	if (pi->replace)
+		return xe_sriov_pf_profiles_replace(xe, pi->blob, pi->used);
+
+	return xe_sriov_pf_profiles_import(xe, pi->blob, pi->used);
+}
+
+static int pf_profiles_import_pending(struct file *file)
+{
+	struct profiles_import *pi = file->private_data;
+	struct dentry *dent = file_dentry(file);
+	struct xe_device *xe;
+	int ret;
+
+	guard(mutex)(&pi->lock);
+
+	/* this file is not protected by the debugfs proxy, see pf_populate_root() */
+	ret = debugfs_file_get(dent);
+	if (ret)
+		return ret;
+
+	xe = extract_xe(dent);
+	ret = pi->error ?: pf_profiles_import_locked(xe, pi);
+	pi->used = 0;
+	pi->replace = false;
+	pi->error = 0;
+	if (ret < 0)
+		xe_sriov_notice(xe, "Unsuccessful VGPU profiles import from %pD2 (%pe)\n",
+				file, ERR_PTR(ret));
+
+	debugfs_file_put(dent);
+	return min(ret, 0);
+}
+
+static int profiles_import_flush(struct file *file, fl_owner_t id)
+{
+	struct profiles_import *pi = file->private_data;
+
+	/* there is no flush if open() fails, see profiles_import_release() */
+	WRITE_ONCE(pi->flushed, true);
+
+	/*
+	 * Shell redirections and fork() create more file descriptors referring
+	 * to this open file, so wait until the last one is closed, which is the
+	 * only flush that sees the file count of one, as the file reference
+	 * is dropped after the flush.
+	 */
+	if (file_count(file) > 1)
+		return 0;
+
+	return pf_profiles_import_pending(file);
+}
+
+static int profiles_import_release(struct inode *inode, struct file *file)
+{
+	struct profiles_import *pi = file->private_data;
+
+	/*
+	 * In case the last flush was skipped due to a transient file reference.
+	 * But don't import anything if open() has failed after our open handler
+	 * already succeeded, like due to O_DIRECT, as then there was no flush.
+	 */
+	if (READ_ONCE(pi->flushed))
+		pf_profiles_import_pending(file);
+
+	mutex_destroy(&pi->lock);
+	kvfree(pi->blob);
+	kfree(pi);
+	return 0;
+}
+
+static const struct file_operations profiles_import_fops = {
+	.owner		= THIS_MODULE,
+	.open		= profiles_import_open,
+	.write		= profiles_import_write,
+	.flush		= profiles_import_flush,
+	.release	= profiles_import_release,
+};
+
 static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 {
 	debugfs_create_file("restore_auto_provisioning", 0200, dent, xe,
@@ -150,6 +355,8 @@ static void pf_populate_root(struct xe_device *xe, struct dentry *dent)
 	debugfs_create_file("lockdown_vfs_enabling", 0400, dent, xe,
 			    &lockdown_vfs_enabling_fops);
 	debugfs_create_file("profiles_info", 0400, dent, xe, &profiles_info_fops);
+	/* the full debugfs proxy doesn't support the .flush, which does the import */
+	debugfs_create_file_unsafe("profiles_import", 0200, dent, xe, &profiles_import_fops);
 }
 
 static int simple_show(struct seq_file *m, void *data)
-- 
2.34.1

