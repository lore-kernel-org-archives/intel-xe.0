Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 16A5F606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:43:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=BaWgQwCI
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B8D8810F9B8;
	Thu, 17 Dec 2026 04:43:23 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id F137810EE20
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 04:43:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482590;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
 b=BaWgQwCISM2qp4STtbdyw3wmhy1+QWoI2P+YFkv5u7Y/hG8SoaoZI2WNXxA6I8Mmec58M9
 3c8wyivC8qukO9mYRt8bxBUXr0pT76H90CzUYZIOjn4cCBRV3cuVIF1kfvXEjO87PltWyI
 LvxqhaJMMuIYntg88nkM2Z0vUT+FH/c=
Received: from mail-lf1-f72.google.com (mail-lf1-f72.google.com
 [209.85.167.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-526-UKvYVEj-PmGaYIXLBBKOBQ-1; Thu, 17 Dec 2026 04:43:08 +0000
X-MC-Unique: UKvYVEj-PmGaYIXLBBKOBQ-1
X-Mimecast-MFC-AGG-ID: UKvYVEj-PmGaYIXLBBKOBQ_1797482587
Received: by mail-lf1-f72.google.com with SMTP id
 2adb3069b0e04-5c1af55abb2so119505e87.1
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 20:43:08 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482587; x=1798087387;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=b6uBFBemsr8NwIgNefHF9YTNTwqMWfb4/QIoNaXgdAc=;
 b=wtvbu/EHnhPmOoQ9LJmzUMo3akbFjfcpPnGKf1XqukQy5Da3mVpLRhas4VItVgFoMt
 YPRCXVcQJmc7P959flfBslXL4Kgulp5rxs0ioPjkS48yVhNAjqDqE2eSIbpdGDAzyfIV
 HFm0U6zkQSZfaNyitTI+PxQliFmgrA8iVfTydyDysUF14wtONQi00cfMLOdYHJBDo8/K
 +Qn0VKfRQwksnIf3xZsGKPEIQ3ZXBLRcCySWBMDXl+Uy9QV9/2va9SFEZ1prn9TL110i
 aWkZXVNLjXL9l7b3eTFRoweSYc+G/jba3a/04Z+eLVfXh+Zlzg9FlEQhrocgcHbysGcG
 xZ2Q==
X-Forwarded-Encrypted: i=1;
 AL+hErGGq9GAnYi/vT29pjkgrro/b65NFmb4cKWYEYJ9zqeGhCE17fd+9z9KVo1Umy2F65XdRYTs7oaSpg==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uED+NBfN1J6fX+iHIqvNyK3oqsnp/VjaTOWlktGMnnBYrvKvpNM
 FULy4uQh2dY7sK0HDzghxCdXsUcpPuDefOBnkEiwnSeBjig0LZ0ICnunPKsZ8ukv0oe4tMyWKYD
 1okV0w5MOSluiU407zDSqXiHJZrlkSTgRHeiGx8rvZ51ItqbaQw8XSZkNbhiMmqyjWqs=
X-Gm-Gg: AZFdTZddMG1bEcdk6lgbpJbAvoOLsEGFU0BjgDRHzTkNOzf5x4CgfIwiMCxdXB1ViMh
 8v/C2/Jori9+5SSddT36BQbG2uEbl9FO6+OthBXYjXO35U5vGqKZ0TB/0/3Iy41PeenE9OfjVna
 fJKx9sCn4SgIEkUzQWrW5CWXU47gr+ofJwqFcTbOfdiRreaZTfUuSkrR+wlsvg6jsAgvObXJBfY
 UJYFcXbFgpK6rw4yF9MtVBnjkjP9EUPyejlaxF3l6y5ZvkiPls7lUq9tA3AK7C5kUZ9IZYdUJrF
 6AHH0g1IVjon3056yNghh1k3pH7UFvWy0A/by3eiFH29CZZiPCu32Fws/yiGSraOWp+sa67T+Cx
 rvKv3RYWaghE7HzTOkN10GuKxWlGTs6gv8Z9bccASN3KFDCantpy7AqBeix1ORJrFdIimcTREUP
 75n0LV
X-Received: by 2002:a05:6512:2308:b0:5be:536e:cfbc with SMTP id
 2adb3069b0e04-5c55aee98c6mr166051e87.17.1797482587010; 
 Wed, 16 Dec 2026 20:43:07 -0800 (PST)
X-Received: by 2002:a05:6512:2308:b0:5be:536e:cfbc with SMTP id
 2adb3069b0e04-5c55aee98c6mr166031e87.17.1797482586543; 
 Wed, 16 Dec 2026 20:43:06 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.43.04
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:43:05 -0800 (PST)
From: mpenttil@redhat.com
To: linux-mm@kvack.org
Cc: dri-devel@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 linux-kernel@vger.kernel.org,
 =?UTF-8?q?Mika=20Penttil=C3=A4?= <mpenttil@redhat.com>,
 David Hildenbrand <david@kernel.org>, Jason Gunthorpe <jgg@nvidia.com>,
 Leon Romanovsky <leonro@nvidia.com>, Alistair Popple <apopple@nvidia.com>,
 Balbir Singh <balbirs@nvidia.com>, Zi Yan <ziy@nvidia.com>,
 Matthew Brost <matthew.brost@intel.com>,
 Andrew Morton <akpm@linux-foundation.org>,
 Lorenzo Stoakes <ljs@kernel.org>, "Liam R. Howlett" <liam@infradead.org>,
 Vlastimil Babka <vbabka@kernel.org>, Mike Rapoport <rppt@kernel.org>,
 Michal Hocko <mhocko@suse.com>, Lyude Paul <lyude@redhat.com>,
 Danilo Krummrich <dakr@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
 Shuah Khan <shuah@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>
Subject: [PATCH v19 10/19] lib/test_hmm: don't invalidate the page past the
 end of the range
Date: Thu, 17 Dec 2026 06:41:59 +0200
Message-ID: <20261217044208.3464597-11-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: S9fd3Bd7wanwm7FfcIlWE3JKk_hKLROIpBS7yocZyew_1797482587
X-Mimecast-Originator: redhat.com
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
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
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Mika Penttilä <mpenttil@redhat.com>

The last index of xa_for_each_range() is inclusive, so
dmirror_do_update() erases the entry of the page at range->end too,
which is outside the invalidated range. The device then faults that
page again; for a device private page that is still mapped only by the
device, nothing maps it again and a later read of it fails with
-ENOENT.

Stop at the last page of the range.

Fixes: b2ef9f5a5cb3 ("mm/hmm/test: add selftest driver for HMM")
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
---
 lib/test_hmm.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/lib/test_hmm.c b/lib/test_hmm.c
index 63226caea5da..545e4d39e621 100644
--- a/lib/test_hmm.c
+++ b/lib/test_hmm.c
@@ -315,7 +315,7 @@ static void dmirror_do_update(struct dmirror *dmirror, unsigned long start,
 	 * Therefore, it is OK to just clear the entry.
 	 */
 	xa_for_each_range(&dmirror->pt, pfn, entry, start >> PAGE_SHIFT,
-			  end >> PAGE_SHIFT)
+			  (end >> PAGE_SHIFT) - 1)
 		xa_erase(&dmirror->pt, pfn);
 }
 
-- 
2.55.0

