Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B15F606A332
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 10:46:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VL7MuMXz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4310910E86A;
	Mon, 30 Nov 2026 10:46:06 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5211C10E86A
 for <intel-xe@lists.freedesktop.org>; Mon, 30 Nov 2026 10:46:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796035560; x=1827571560;
 h=from:date:subject:mime-version:content-transfer-encoding:
 message-id:to:cc;
 bh=0mU+OVREMjlP835CfNk8TfrcmkhUc64RiSzOxBVflrI=;
 b=VL7MuMXzLqF7bMuV6pCKgcu/F8HhUsjTl37QYQR/XA6edCRu2cFFlSGJ
 Ze7ulSgOTKaLTumtIHO5M5P0A7nTpFuyocO61FgjT9WJnriopc5lyg0uy
 mN3Kvhw0qulY4A61jjika2jmWjSatwX/kB/pE11rmEyryMZKnzHeOyqBo
 6E7xPUIG1l8sYyqQ+Q5SvsvSeRqn3L93278PApeBybp1LpD++BPNeP1UM
 ibBdc188gfcOcEDmBLpIPVxMGUpQTXDMPaDW1QxrzKZ0hsTeIrpBG8fI+
 4OBNxSqIKlhGHfX0N1UDEwfrLKf/7ZvjsRuta+I9fxS2puWVbcXZtCFcz g==;
X-CSE-ConnectionGUID: wks4LBrjR3KOthgQi0vyoA==
X-CSE-MsgGUID: NvKr69BxSjKbx2k7ueojew==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4857077"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4857077"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:46:00 -0800
X-CSE-ConnectionGUID: RU/duLnYS7adUktj7O6SJg==
X-CSE-MsgGUID: h8qigTH5QwaiX+TW6QumGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; d="scan'208";a="12893469"
Received: from ettammin-mobl3.ger.corp.intel.com (HELO [192.168.0.182])
 ([10.245.244.105])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 30 Nov 2026 02:45:58 -0800
From: Matthew Auld <matthew.auld@intel.com>
Date: Mon, 30 Nov 2026 10:45:28 +0000
Subject: [PATCH] drm/xe/migrate: fix pte_update_cmd_size() for non-4K PAGE_SIZE
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261130-migrate-sram-pt-size-v1-1-ab3ff81590b1@intel.com>
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/x2MuwqAMAwAf0UyG7AV6uNXxKHUqBlaJRERxX+3O
 Nxww90DSsKk0BcPCJ2svKUspiwgrD4thDxlB1tZZ4xtMPIi/iBU8RH3A5VvwtaEzlGmrhzkdBe
 a+fq3w/i+H8wL46BmAAAA
X-Change-ID: 20261127-migrate-sram-pt-size-81c96ec96306
To: intel-xe@lists.freedesktop.org
Cc: sashiko-bot@kernel.org, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Matthew Brost <matthew.brost@intel.com>, Jan Maslak <jan.maslak@intel.com>, 
 Matthew Auld <matthew.auld@intel.com>
X-Mailer: b4 0.14.3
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

Fix the bb sizing in pte_update_cmd_size() to match what we emit in
build_pt_update_batch_sram() on non-4K PAGE_SIZE hosts. For example,
with 64K PAGE_SIZE we round down the number of GPU PTEs per SDI to
be naturally aligned to 16, but that means we don't get the full
MAX_PTE_PER_SDI (510) per packet, so we might need more SDI packets than
we sized for in the bb.

Reported-by: sashiko-bot@kernel.org
Closes: https://sashiko.dev/#/message/sashiko-outbox-237412%40kernel.org
Fixes: 55991d854f65 ("drm/xe: Fix build_pt_update_batch_sram for non-4K PAGE_SIZE")
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Jan Maslak <jan.maslak@intel.com>
Cc: stable@vger.kernel.org # v6.19+
Signed-off-by: Matthew Auld <matthew.auld@intel.com>
---
 drivers/gpu/drm/xe/xe_migrate.c | 10 ++++++----
 1 file changed, 6 insertions(+), 4 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_migrate.c b/drivers/gpu/drm/xe/xe_migrate.c
index 68a8107c2cb4..178750f49464 100644
--- a/drivers/gpu/drm/xe/xe_migrate.c
+++ b/drivers/gpu/drm/xe/xe_migrate.c
@@ -2185,21 +2185,23 @@ void xe_migrate_wait(struct xe_migrate *m)
 
 static u32 pte_update_cmd_size(u64 size)
 {
-	u32 num_dword;
+	u32 max_pte_per_sdi = ALIGN_DOWN(MAX_PTE_PER_SDI,
+					 PAGE_SIZE / XE_PAGE_SIZE);
 	u64 entries = DIV_U64_ROUND_UP(size, XE_PAGE_SIZE);
+	u32 num_dword;
 
 	XE_WARN_ON(size > MAX_PREEMPTDISABLE_TRANSFER);
 
 	/*
 	 * MI_STORE_DATA_IMM command is used to update page table. Each
-	 * instruction can update maximumly MAX_PTE_PER_SDI pte entries. To
-	 * update n (n <= MAX_PTE_PER_SDI) pte entries, we need:
+	 * instruction can update at most max_pte_per_sdi pte entries. To
+	 * update n (n <= max_pte_per_sdi) pte entries, we need:
 	 *
 	 * - 1 dword for the MI_STORE_DATA_IMM command header (opcode etc)
 	 * - 2 dword for the page table's physical location
 	 * - 2*n dword for value of pte to fill (each pte entry is 2 dwords)
 	 */
-	num_dword = (1 + 2) * DIV_U64_ROUND_UP(entries, MAX_PTE_PER_SDI);
+	num_dword = (1 + 2) * DIV_U64_ROUND_UP(entries, max_pte_per_sdi);
 	num_dword += entries * 2;
 
 	return num_dword;

---
base-commit: 0b5346358f32a8db281b9cb68e953dda79c9c1b0
change-id: 20261127-migrate-sram-pt-size-81c96ec96306

