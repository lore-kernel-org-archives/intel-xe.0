Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A8A4606A31A
	for <intel-xe@archiver.kernel.org>; Thu, 10 Dec 2026 08:50:32 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L0rAnYwR
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1D2FE1128DE;
	Thu, 10 Dec 2026 08:50:27 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 1A9C610E0F8
 for <intel-xe@lists.freedesktop.org>; Thu, 10 Dec 2026 08:50:20 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1796892620; x=1828428620;
 h=from:to:cc:subject:date:message-id:mime-version:
 content-transfer-encoding;
 bh=pDr8WAafeld7IfZiMIl3oJPapZ7k1M3yjJgFVZdp7No=;
 b=L0rAnYwRKY9IEzmGZ3LLlNYLBTS26nBf2VzHKID5Svpg51AGqmoUgRnv
 JKIVurjpjNrBKwC6iamj+09Gu6D6FlA0Z8B6GIh1Iu7fa84dzcxXtrOqf
 ZuIYSl6MsY1xCgR4c2xSXbUroDto7it4v7WqnwBxZISWoDQqUGxphIpC0
 fai0kXKUVCvDgRlRvK2X362a2AC3k8wGmHkEBmeVvNaK7x0KSAHhZ+kze
 pe8KPjOyah7t34HmvGCNo53RB6wmH3kKZiPh6Z+fSCvUD7x0xmRtPei7G
 +ivaQEG2uUeTYF5LXaitKoGloAfK4fHxnHO+iya0uXA7piiGK1oMeS01I Q==;
X-CSE-ConnectionGUID: 5q0gmzVhSp6s2fGpPuZuIw==
X-CSE-MsgGUID: 0v1T8XEgS4eLhfSVpBADCw==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5992070"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5992070"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
 by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:50:20 -0800
X-CSE-ConnectionGUID: HMZuLzuiQuCDK4wDa/zzXQ==
X-CSE-MsgGUID: 3k431MQXSyuASPdNpJLgQQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15424132"
Received: from nuc7i7bnh.iind.intel.com ([10.190.216.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 10 Dec 2026 00:50:17 -0800
From: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: anshuman.gupta@intel.com, badal.nilawar@intel.com, riana.tauro@intel.com,
 karthik.poosa@intel.com, raag.jadav@intel.com, soham.purkait@intel.com,
 mallesh.koujalagi@intel.com, sk.anirban@intel.com,
 Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
Subject: [PATCH] drm/xe/sysctrl: Add debugfs to read OCODE status
Date: Thu, 10 Dec 2026 14:11:14 +0530
Message-Id: <20261210084114.784237-1-hiresh.kumar.yadav@intel.com>
X-Mailer: git-send-email 2.34.1
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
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
X-Spam-Status: No, score=-19.8 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=ham autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Add a read-only debugfs file, sc/ocode_status, that reports whether the
OCODE firmware is running on the System Controller.

The file queries the application status through
xe_sysctrl_is_oobmsm_fw_ready() under a runtime PM reference and prints
"status: RUNNING" when OCODE is initialized, "status: NOT_RUNNING"
otherwise. It lives next to the other sysctrl debugfs entries, so it is
only created on platforms with a System Controller.

This lets tests check the OCODE state after probe, resume, or a forced
load, without parsing the kernel log.

Signed-off-by: Hiresh Kumar Yadav <hiresh.kumar.yadav@intel.com>
---

Notes:
    This is the status hook for an IGT test I am writing for the OCODE
    late-bind flow (skip-if-running, and forced load via force_ocode_load).
    The IGT patch will follow separately.

 drivers/gpu/drm/xe/xe_sysctrl_debugfs.c | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
index e0db099ef0ad..a93e663de735 100644
--- a/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
+++ b/drivers/gpu/drm/xe/xe_sysctrl_debugfs.c
@@ -472,6 +472,20 @@ static const struct file_operations xe_sysctrl_mailbox_fops = {
 	.release = single_release,
 };
 
+static int xe_sysctrl_ocode_status_show(struct seq_file *m, void *data)
+{
+	struct xe_device *xe = m->private;
+	bool ready;
+
+	scoped_guard(xe_pm_runtime, xe)
+		ready = xe_sysctrl_is_oobmsm_fw_ready(xe);
+
+	seq_printf(m, "status: %s\n", ready ? "RUNNING" : "NOT_RUNNING");
+
+	return 0;
+}
+DEFINE_SHOW_ATTRIBUTE(xe_sysctrl_ocode_status);
+
 /**
  * xe_sysctrl_debugfs_register - Register debugfs entries for System Controller
  * @sc: xe_sysctrl instance
@@ -497,4 +511,7 @@ void xe_sysctrl_debugfs_register(struct xe_sysctrl *sc, struct dentry *parent)
 
 	xe_sysctrl_register_entry(root, &sc->debugfs.mailbox, sc, "mailbox", 0, 0,
 				  &xe_sysctrl_mailbox_fops);
+
+	debugfs_create_file("ocode_status", 0444, root, sc_to_xe(sc),
+			    &xe_sysctrl_ocode_status_fops);
 }
-- 
2.34.1

