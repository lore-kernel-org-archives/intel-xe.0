Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9E34606A31A
	for <intel-xe@archiver.kernel.org>; Wed,  9 Dec 2026 23:50:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k3pZwDb+
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 636C110E74A;
	Wed,  9 Dec 2026 23:50:31 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 3682F10E74A
 for <intel-xe@lists.freedesktop.org>; Wed,  9 Dec 2026 23:50:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796860225; x=1828396225;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=1CZfTq+QphxA3AIeoHj9dyF8nyvRIoUyjJpH1/wGMZg=;
 b=k3pZwDb+3gguzd4qH2cq84GuSuhNkWnwdtXSOzmNU3Rwt71uSqxeXZxE
 FT6LrGFZ1at9U9ZLrGimTEW84GbiQ7HNNC3zvQQmfoJmrfZ/YRBsNY8Bb
 rPjTG5lGKy0pZ5VgXvxX8smFPgvGR/WR8sgv2vlcn/9XsZ4uClwrv9zMk
 SG0+ytxahwBG5uuS3vK16QiQoKtGlfNTZj3e+SBZJeFjfllPLMHp7r6cT
 A0E1OwNQo8QMMVUragOqLL763XDTcD6wk5C5G5WBUUb84SQE11Q6LqGy0
 SpaunxM+KBQ1o3kLwDJEVDQoAi08Cyh0MlQEGEOlvtqJVa3WW6+3kzsfa w==;
X-CSE-ConnectionGUID: xjk6XIzeTA2Pp1K8aPlgfA==
X-CSE-MsgGUID: o5geLknWQXS72WujZ62hzA==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5834022"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5834022"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
 by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:50:24 -0800
X-CSE-ConnectionGUID: DHyj9hY4TcSdAl7D3B6nfQ==
X-CSE-MsgGUID: OvMglbhlSz60Q+bGsrspgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15604662"
Received: from dmeriin-vm-u24.iil.labsad.intel.com ([10.111.56.86])
 by fmviesa009.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 09 Dec 2026 15:50:21 -0800
From: David Meriin <david.meriin@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Matthew Auld <matthew.auld@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 =?UTF-8?q?Piotr=20Pi=C3=B3rkowski?= <piotr.piorkowski@intel.com>,
 Robert Zmuda Trzebiatowski <robert.zmuda.trzebiatowski@intel.com>
Subject: [PATCH 0/2] drm/xe: Identity map and memtest each usable VRAM region
Date: Thu, 10 Dec 2026 01:50:13 +0200
Message-ID: <20261209235015.638254-1-david.meriin@intel.com>
X-Mailer: git-send-email 2.43.0
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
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
X-Spam-Status: No, score=-14.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

TWFrZSB0aGUgbWlncmF0ZSBpZGVudGl0eSBtYXAgYW5kIHRoZSBWUkFNIG1lbXRlc3QgY292ZXIg
ZWFjaCB1c2FibGUgVlJBTQpyZWdpb24gYXQgaXRzIG93biBEUEEuCgpUaGUgaWRlbnRpdHkgbWFw
IGNvdmVycyBvbmUgcmFuZ2UgZnJvbSB0aGUgVlJBTSBiYXNlIHdpdGggdGhlIHVzYWJsZSBzaXpl
Cm9mIHRoZSBkZXZpY2UuIE9uIG11bHRpLXRpbGUgZGV2aWNlcyBzdWNoIGFzIFBWQywgdGhhdCBz
aXplIGlzIHRoZSBzdW0gb2YKdGhlIHVzYWJsZSBzaXplcyBvZiB0aGUgdGlsZXMsIGFuZCB0aGUg
cmFuZ2UgbWlzc2VzIHRoZSBlbmQgb2YgdGhlIHVzYWJsZQpWUkFNIG9mIHRoZSBsYXN0IHRpbGUu
IE9uIGEgdHdvLXRpbGUgUFZDLCB0aGUgZmlyc3QgY29tcHV0ZSB3b3JrbG9hZCBvbgplYWNoIGNh
cmQgZmF1bHRzIGluIHRoZSBtaWdyYXRlIFZNIGFuZCB0aGUgZGV2aWNlIGlzIHdlZGdlZC4gV2l0
aApDT05GSUdfRFJNX1hFX0RFQlVHX01FTSwgdGhlIFZSQU0gbWVtdGVzdCBvbiB0aWxlIDEgZmF1
bHRzIHRoZSBzYW1lIHdheQphbmQgdGhlIGRyaXZlciBmYWlscyB0byBsb2FkLiBQYXRjaCAxIG1h
cHMgZWFjaCB1c2FibGUgcmVnaW9uIGFuZCBsZWF2ZXMKdGhlIHJlc2VydmVkIG1lbW9yeSBiZXR3
ZWVuIHRoZW0gdW5tYXBwZWQuIFRoaXMgYWxzbyBjb3ZlcnMgYSBzZXBhcmF0ZQprZXJuZWwgVlJB
TSByZWdpb24sIHdoZXJldmVyIGl0IGxpZXMuCgpQYXRjaCAyIHJ1bnMgdGhlIG1lbXRlc3Qgb24g
ZWFjaCB1c2FibGUgcmVnaW9uLCBpbmNsdWRpbmcgYSBzZXBhcmF0ZQprZXJuZWwgVlJBTSByZWdp
b24uCgpQYXRjaCAxIGZpeGVzIDE4OGQ4MTM5OTQ1YyBmcm9tIHY3LjQtcmMxLiBObyBkZXZpY2Ug
aW4gdGhlIHVwc3RyZWFtIFBDSQpJRCBsaXN0IGlzIG11bHRpLXRpbGUgdG9kYXksIHNvIGl0IGRv
ZXMgbm90IG5lZWQgdG8gZ28gdG8gZHJtLXhlLWZpeGVzLgoKVGVzdGVkIG9uIGEgdHdvLXRpbGUg
UFZDOiB0aGUgZHJpdmVyIGxvYWRzIG9uIGEgZGVidWcga2VybmVsIGFuZCB0aGUgVlJBTQptZW10
ZXN0IHBhc3NlcyBvbiBib3RoIHRpbGVzLgoKVGhhbmtzIHRvIFJvYmVydCBabXVkYSBUcnplYmlh
dG93c2tpIGZvciBmaW5kaW5nIHRoZSBQVkMgY2FzZSBhbmQgdGVzdGluZwphbiBlYXJsaWVyIHZl
cnNpb24uCgpUaGUgc2VyaWVzIG92ZXJsYXBzIHdpdGggUGlvdHIncyAiZHJtL3hlOiBJbnRyb2R1
Y2UgcHVycG9zZS1zcGVjaWZpYyBWUkFNCnBvb2xzIiBbMV0uIElmIHRoYXQgbGFuZHMgZmlyc3Qs
IEkgd2lsbCByZWJhc2Ugb24gdG9wIG9mIGl0LgoKVGhlIHBhdGNoZXMgYW5kIGNvbW1pdCBtZXNz
YWdlcyB3ZXJlIHByZXBhcmVkIHdpdGggdGhlIGhlbHAgb2YgYW4gQUkKY29kaW5nIGFzc2lzdGFu
dC4KClsxXSBodHRwczovL3BhdGNod29yay5mcmVlZGVza3RvcC5vcmcvc2VyaWVzLzE3NTQxMS8K
CkRhdmlkIE1lcmlpbiAoMik6CiAgZHJtL3hlL21pZ3JhdGU6IElkZW50aXR5IG1hcCBlYWNoIHVz
YWJsZSBWUkFNIHJlZ2lvbgogIGRybS94ZS92cmFtOiBDaGVjayB0aGUgbGFzdCBwYWdlIG9mIGVh
Y2ggdXNhYmxlIFZSQU0gcmVnaW9uCgogZHJpdmVycy9ncHUvZHJtL3hlL3hlX21pZ3JhdGUuYyAg
ICAgfCAzMTAgKysrKysrKysrKysrKysrKysrKy0tLS0tLS0tLQogZHJpdmVycy9ncHUvZHJtL3hl
L3hlX21pZ3JhdGVfZG9jLmggfCAgIDUgKy0KIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV90aWxlX3R5
cGVzLmggIHwgICA0IC0KIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV92cmFtLmMgICAgICAgIHwgMTM5
ICsrKysrKysrKy0tLS0KIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV92cmFtLmggICAgICAgIHwgICA2
ICsKIGRyaXZlcnMvZ3B1L2RybS94ZS94ZV92cmFtX3R5cGVzLmggIHwgICA1ICsKIDYgZmlsZXMg
Y2hhbmdlZCwgMzI3IGluc2VydGlvbnMoKyksIDE0MiBkZWxldGlvbnMoLSkKCgpiYXNlLWNvbW1p
dDogZjJmZTE5YWM5NWJjZTg0MzBkOTFhMzZkNDc0NTIwZDc1NWQ5NjcxZAotLSAKMi40My4wCgpJ
bnRlbCBTZW1pY29uZHVjdG9yIEFHDQpSZWdpc3RlcmVkIE5vLiAwMjAuMzAuOTEzLjc4Ni03DQpS
ZWdpc3RlcmVkIE9mZmljZTogS2FuemxlaXN0cmFzc2UgMTggLCA4MDA0IFp1cmljaCwgU3dpdHpl
cmxhbmQK

