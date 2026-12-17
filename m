Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E76F2606A329
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 04:42:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=ROmLL5/H
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A7E3410ED5D;
	Thu, 17 Dec 2026 04:42:49 +0000 (UTC)
Received: from us-smtp-delivery-124.mimecast.com
 (us-smtp-delivery-124.mimecast.com [170.10.133.124])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8BA310EA25
 for <intel-xe@lists.freedesktop.org>; Thu, 17 Dec 2026 04:42:41 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797482561;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
 b=ROmLL5/H4MRwR+KbSaUN2WyAYrmf6Eih+yOGjJGFIu0giQy66lZpZGGF4d75slqENjYGYT
 eivsEIg+656rwJ47by6Op/FYGhm/76MYaaxWBrTmsL4NRyHkWL8z5Bttf/eYWR3UjBUcd5
 F58D+oFkfC0BXreKoKB3AyvwfD1jLm4=
Received: from mail-lj1-f200.google.com (mail-lj1-f200.google.com
 [209.85.208.200]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-654-ngPsCBFMNCOmAqHci_cyDg-1; Thu, 17 Dec 2026 04:42:39 +0000
X-MC-Unique: ngPsCBFMNCOmAqHci_cyDg-1
X-Mimecast-MFC-AGG-ID: ngPsCBFMNCOmAqHci_cyDg_1797482558
Received: by mail-lj1-f200.google.com with SMTP id
 38308e7fff4ca-3ad003ca520so283681fa.0
 for <intel-xe@lists.freedesktop.org>; Wed, 16 Dec 2026 20:42:38 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797482557; x=1798087357;
 h=content-transfer-encoding:content-type:mime-version:references
 :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
 :content-type;
 bh=Prx5en9AmvAAILVnDHN3rFikpz0jXi+ynyhsqZGYMvk=;
 b=jdil/GkLg5EnuCBAZpg5yIwH+1Rnl5HB0d9Fb0ZMkLTKDPdmDcty3M/xVTf0SSVfg9
 cgB1Nj+1odZMELwd0xpj/q0TzqjwFK1VdsnVaaBcWtSFMc0sORh1fUnombiCNKWKa4XF
 vei9InlW4ty5g24+6Urtp/q8mgJ7QiM9XJgHHuHfBrKZwNL2h9y8sTH4oqWnhLXPAYB5
 2rjFmej0Cnfy+AfMg/q4MQWuIfFOF60h4vjLehPnNoJ7hU1w1OkEul7ORBGDnjn4VDb7
 lhhnd0tAF/bJL+Auy3SeTsBTX9ibhkb1Xu2H1CXsuDycKrfuvAKg10nsHHtJ/DrWNojx
 xKlw==
X-Forwarded-Encrypted: i=1;
 AL+hErHnbVL3KyIKMxpq7Mg2aQ+VIV4FObJTjF56QKqYPJyLoDsXtM3vI//f68QDdUFPuSa042Y4Btk/cg==@lists.freedesktop.org
X-Gm-Message-State: AB4q+uHqpcSqboP0dmRj9NSFF/icqMXiIPbeR7ZUwLjN1mqNEvImEUSO
 NEKXEBlm33mMijA379QSxTijVpY0jpfXXlhwrY5EkHQnSf4jII8Gm6TVmtpKzD7GHpAIK5QSLqX
 hW3sX+RnYzy8ZZynSgH6cUPqHOeShqKXClX9L9BoWQkdCxE0XAiQHSiGIMtJWyabQaeo=
X-Gm-Gg: AZFdTZfTKu/BleavqedVaMJPqhUZpqGsc8TxubanDuGNTkEAS4C7eM6cKKEZdAIah2G
 eiXsmn+1naLsQyCF4dWfVNbnBKpPgsBo9WvPjfo1mRalWnvqF17doNeLLh0F78bRdVVWZqwpelN
 21nQ7Xm7KghfJSNMP91ZqF0jYgAsowsjjSY1Asb2ZsgH7x65wittzcNn3OkqjqarhSEYcgqF6JI
 x4c66UvDLBN+X6ctSzCMLAAUgTdOBxsSVfpwaZsGwIsZGr6x1NACNWpjoYC+F0cevs4yY8PhY3e
 f3fE+0sWkY7OmBNO1LQ4PPs1ib5EkJTv91rMbjYNt2UFqOL7WkcbdNMpGtI7Zj7KSB+0U+uDtPq
 5ap9ZikQ8hbz/C/D36kfNFfxEi6lHLABctFpHYmPvA/qm77yb6c+hZ0V+YReEAzR3htijRRiLAq
 WtuceJ
X-Received: by 2002:a05:6512:3d0f:b0:5c1:4a8d:9f15 with SMTP id
 2adb3069b0e04-5c55af0a4e9mr174057e87.17.1797482557491; 
 Wed, 16 Dec 2026 20:42:37 -0800 (PST)
X-Received: by 2002:a05:6512:3d0f:b0:5c1:4a8d:9f15 with SMTP id
 2adb3069b0e04-5c55af0a4e9mr174042e87.17.1797482557021; 
 Wed, 16 Dec 2026 20:42:37 -0800 (PST)
Received: from fedora (89-27-86-246.bb.dnainternet.fi. [89.27.86.246])
 by smtp.gmail.com with ESMTPSA id
 2adb3069b0e04-5c54027220bsm1561933e87.4.2026.12.16.20.42.35
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Dec 2026 20:42:35 -0800 (PST)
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
 Shuah Khan <shuah@kernel.org>, Madhavan Srinivasan <maddy@linux.ibm.com>,
 Suren Baghdasaryan <surenb@google.com>
Subject: [PATCH v19 01/19] mm/Kconfig: changes for migrate on fault for device
 pages
Date: Thu, 17 Dec 2026 06:41:50 +0200
Message-ID: <20261217044208.3464597-2-mpenttil@redhat.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261217044208.3464597-1-mpenttil@redhat.com>
References: <20261217044208.3464597-1-mpenttil@redhat.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: -qo65UiCvT-86KtTKDM63CUNyTMS_TsTbeS4ulvg-d4_1797482558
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

HMM depends on MMU notifiers. With the unified HMM/migrate_device
page table walk migrate_device needs HMM enabled.
Enable them explicitly to avoid breaking random configs.

Cc: Andrew Morton <akpm@linux-foundation.org>
Cc: David Hildenbrand <david@kernel.org>
Cc: Lorenzo Stoakes <ljs@kernel.org>
Cc: "Liam R. Howlett" <liam@infradead.org>
Cc: Vlastimil Babka <vbabka@kernel.org>
Cc: Mike Rapoport <rppt@kernel.org>
Cc: Suren Baghdasaryan <surenb@google.com>
Cc: Michal Hocko <mhocko@suse.com>
Signed-off-by: Mika Penttilä <mpenttil@redhat.com>
Acked-by: David Hildenbrand (Arm) <david@kernel.org>
Acked-by: Balbir Singh <balbirs@nvidia.com>
---
 mm/Kconfig | 1 +
 1 file changed, 1 insertion(+)

diff --git a/mm/Kconfig b/mm/Kconfig
index afff1b25b543..6fa03655b575 100644
--- a/mm/Kconfig
+++ b/mm/Kconfig
@@ -682,6 +682,7 @@ config MIGRATION
 
 config DEVICE_MIGRATION
 	def_bool MIGRATION && ZONE_DEVICE
+	select HMM_MIRROR
 
 config ARCH_ENABLE_HUGEPAGE_MIGRATION
 	bool
-- 
2.55.0

