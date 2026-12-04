Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F219F606A32C
	for <intel-xe@archiver.kernel.org>; Fri,  4 Dec 2026 20:07:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=fail reason="signature verification failed" (2048-bit key) header.d=infradead.org header.i=@infradead.org header.a=rsa-sha256 header.s=bombadil.20210309 header.b=iLeaNhS2
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id B332F10E536;
	Fri,  4 Dec 2026 20:07:31 +0000 (UTC)
Received: from bombadil.infradead.org (bombadil.infradead.org
 [198.137.202.133])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 401BA10E068;
 Fri,  4 Dec 2026 20:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
 d=infradead.org; s=bombadil.20210309; h=Content-Transfer-Encoding:
 Content-Type:MIME-Version:Message-ID:Date:Subject:Cc:To:From:Sender:Reply-To:
 Content-ID:Content-Description:In-Reply-To:References;
 bh=MjllkIZUawww2CxjdxVZMgMgzR/YUUiC2LZbll8Z3no=; b=iLeaNhS27r2TwzZRgboPk1J9g5
 T7V4aFoofKKMiFs7RSUJIq2T69RkjlIhYdDrj+ZZVcFrpYNUja2AYyoO2+BFS7xbO5mI90dAXPpWQ
 WndiadedXjfvT9YRpH8nlAB36otVyFf/Mxzrzpd+7xOl2SHoophhx6X68V3viClgBfV58KpbADyui
 zVC5eVy38uotZ6zKW1kSVE6l/nRr5Jk1a+y/QlHAXmF9AxGgb14pnDWTrjqqmpCjWTftN8gDCRapj
 Hec1IW9jQVF4NqbeUEJyGPouxVZdky2vnbaDbB22hOKjJlP8rMcxGCsZrwiEBNQkRB8W3vVjX4yYG
 aTJax+Pw==;
Received: from [50.53.43.113] (helo=bombadil.infradead.org)
 by bombadil.infradead.org with esmtpsa (Exim 4.100.1 #2 (Red Hat Linux))
 id 1xZZYl-00000001Oqs-1Z23; Fri, 04 Dec 2026 20:07:24 +0000
From: Randy Dunlap <rdunlap@infradead.org>
To: patches@lists.linux.dev
Cc: Randy Dunlap <rdunlap@infradead.org>,
 Anshuman Gupta <anshuman.gupta@intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>,
 Badal Nilawar <badal.nilawar@intel.com>,
 Uma Shankar <uma.shankar@intel.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org,
 Jonathan Corbet <corbet@lwn.net>, Shuah Khan <skhan@linuxfoundation.org>,
 linux-doc@vger.kernel.org
Subject: [PATCH] Docs/ABI: drm/xe/i2c: repair amc_alert_reason list
Date: Fri,  4 Dec 2026 12:07:08 -0800
Message-ID: <20261204200709.1834690-1-rdunlap@infradead.org>
X-Mailer: git-send-email 2.56.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-16.8 required=3.0 tests=BAYES_00,DKIM_INVALID,
	DKIM_SIGNED,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,
	INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,
	USER_AGENT_GIT autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Make a proper list of the alert reasons so that they are presented
correctly instead of being merged into one line (for "Firmware
Download" thru the end of the list).

Fixes: a7203f33910e ("drm/xe/i2c: Expose AMC alert reason through sysfs")
Signed-off-by: Randy Dunlap <rdunlap@infradead.org>
---
Cc: Anshuman Gupta <anshuman.gupta@intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: Badal Nilawar <badal.nilawar@intel.com>
Cc: Uma Shankar <uma.shankar@intel.com>
Cc: Matthew Brost <matthew.brost@intel.com>
Cc: Thomas Hellström <thomas.hellstrom@linux.intel.com>
Cc: intel-gfx@lists.freedesktop.org
Cc: intel-xe@lists.freedesktop.org
Cc: Jonathan Corbet <corbet@lwn.net>
Cc: Shuah Khan <skhan@linuxfoundation.org>
Cc: linux-doc@vger.kernel.org

 Documentation/ABI/testing/sysfs-driver-intel-xe-amc |   14 +++++-----
 1 file changed, 7 insertions(+), 7 deletions(-)

--- linux-next-20261204.orig/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
+++ linux-next-20261204/Documentation/ABI/testing/sysfs-driver-intel-xe-amc
@@ -13,12 +13,12 @@ Description:
 		Read returns a single line containing one of the following
 		alert reasons:
 
-			"none"
+			- "none"
 				No AMC alert has been received
-			"unknown"
+			- "unknown"
 				AMC alert received but with unknown reason
-			"Firmware Download"
-			"Thermal Trip"
-			"OOB Request"
-			"OOB Reset"
-			"Catastrophic"
+			- "Firmware Download"
+			- "Thermal Trip"
+			- "OOB Request"
+			- "OOB Reset"
+			- "Catastrophic"
