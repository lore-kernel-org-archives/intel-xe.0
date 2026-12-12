Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6B243606A31A
	for <intel-xe@archiver.kernel.org>; Sat, 12 Dec 2026 00:12:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=A0zSdgWz
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 3619310EF73;
	Sat, 12 Dec 2026 00:12:38 +0000 (UTC)
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 759AF10EA3A
 for <intel-xe@lists.freedesktop.org>; Sat, 12 Dec 2026 00:12:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
 t=1797034351; x=1828570351;
 h=from:to:cc:subject:date:message-id:in-reply-to:
 references:mime-version:content-transfer-encoding;
 bh=oBJ+Rwe+fV9o5Bc7yYXpxxQeuSOuC8yJIGVwkVc9WRo=;
 b=A0zSdgWzy/5rM6Y2WehG5BbxLcyof0THL+Uk0HnbYAAN3dMsE3Jz5vdr
 e6QzA4rKRNfX/gqehe+TsbP778+H+mGPgl10+MLEFxQ2aPV7Z6W06w1/E
 36wg2yZzpmdmiwwggr7pifigti8vktG+nZZF8skrLbmRPFdN1/Ugf9BcY
 3FiYPHbTxrgD6lNnHYCSjot1q1SEY8K2lh9+ioFIbeWguaU8TdXmRs3Ku
 gWKZBDFOlHu9sFYGAh6BtsuRjrnLTTXrUcFLaYj5E/JtrXFTvRmPycjrA
 DczB3ZCI8Cnu4IOSy/wtlJy4LeaSfv5wgUAKjcNu6wB/gLaW8N8X3qdVv A==;
X-CSE-ConnectionGUID: yFOQ4ll4QzeBF0vVUXqBIg==
X-CSE-MsgGUID: eFTYkyunSTeHknDhT1KDOw==
X-IronPort-AV: E=McAfee;i="6800,10657,11993"; a="6012569"
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="6012569"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
 by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:30 -0800
X-CSE-ConnectionGUID: DzTpchWMQ5efeHspIypVUw==
X-CSE-MsgGUID: ZuDjYb/STBGkLAjFp8MIEw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,94,1794902400"; 
   d="scan'208";a="16199439"
Received: from dceraolo-desk1.fm.intel.com (HELO dceraolo-desk1)
 ([10.121.64.151])
 by smtpauth.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384;
 11 Dec 2026 16:12:30 -0800
From: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
To: intel-xe@lists.freedesktop.org
Cc: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Alan Previn <alan.previn.teres.alexis@intel.com>,
 Julia Filipchuk <julia.filipchuk@intel.com>
Subject: [PATCH v4 3/7] drm/xe/uc: Add FW file fallback support
Date: Sat, 12 Dec 2026 00:12:20 +0000
Message-ID: <20261212001216.1421928-12-daniele.ceraolospurio@intel.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
References: <20261212001216.1421928-9-daniele.ceraolospurio@intel.com>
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

The GSC team is splitting their PTL release to have a dedicated fork for
WCL. Since we currently ship WCL with the PTL GSC release, we need to
support both binaries, with a preference for the WCL one.
To do so, we need support for falling back to an older entry in the
binary list. This complicates the version tracking a bit, because now we
have a main wanted version (the one of the newer binary), but also
minimal versions to check against for the fallback binary; for example,
if we fell back from GuC v71 to GuC v70, the wanted version would be
v71 but the one we want to compare against for the fall-back binary is
v70. To track both of those, a new "comparison" version has been added,
which is used just to check against what's in the fetched binary.

Signed-off-by: Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>
Cc: Alan Previn <alan.previn.teres.alexis@intel.com>
Cc: Julia Filipchuk <julia.filipchuk@intel.com>
---
v2: Make sure the wanted_path works cleanly with VFs and overrides
(Sashiko), make prints cleaner in case of fallback
---
 drivers/gpu/drm/xe/xe_uc_fw.c       | 80 ++++++++++++++++++++++++-----
 drivers/gpu/drm/xe/xe_uc_fw_types.h |  9 ++++
 2 files changed, 76 insertions(+), 13 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
index 64b1e51c02ab..f785b8406cb8 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw.c
+++ b/drivers/gpu/drm/xe/xe_uc_fw.c
@@ -233,7 +233,7 @@ void xe_uc_fw_change_status(struct xe_uc_fw *uc_fw, enum xe_uc_fw_status status)
 }
 #endif
 
-static void
+static bool
 uc_fw_auto_select(struct xe_device *xe, struct xe_uc_fw *uc_fw)
 {
 	static const struct uc_fw_entry entries_guc[] = {
@@ -274,12 +274,31 @@ uc_fw_auto_select(struct xe_device *xe, struct xe_uc_fw *uc_fw)
 		    entries[i].gt_type != gt->info.type)
 			continue;
 
+		if (uc_fw->path) {
+			/*
+			 * Continuing an earlier search after a found blob
+			 * failed to load. Once the previously chosen path has
+			 * been found, clear it out and let the search continue
+			 * from there.
+			 */
+			if (uc_fw->path == entries[i].path)
+				uc_fw->path = NULL;
+			continue;
+		}
+
 		uc_fw->path = entries[i].path;
-		uc_fw->versions.wanted.major = entries[i].major;
-		uc_fw->versions.wanted.minor = entries[i].minor;
-		uc_fw->versions.wanted.patch = entries[i].patch;
+		uc_fw->versions.comparison.major = entries[i].major;
+		uc_fw->versions.comparison.minor = entries[i].minor;
+		uc_fw->versions.comparison.patch = entries[i].patch;
 		uc_fw->full_ver_required = entries[i].full_ver_required;
 
+		if (!uc_fw->wanted_path) {
+			uc_fw->wanted_path = uc_fw->path;
+			uc_fw->versions.wanted.major = entries[i].major;
+			uc_fw->versions.wanted.minor = entries[i].minor;
+			uc_fw->versions.wanted.patch = entries[i].patch;
+		}
+
 		if (uc_fw->type == XE_UC_FW_TYPE_GSC)
 			uc_fw->versions.wanted_type = XE_UC_FW_VER_COMPATIBILITY;
 		else
@@ -287,6 +306,8 @@ uc_fw_auto_select(struct xe_device *xe, struct xe_uc_fw *uc_fw)
 
 		break;
 	}
+
+	return uc_fw->path;
 }
 
 static void
@@ -377,13 +398,21 @@ static int guc_read_css_info(struct xe_uc_fw *uc_fw, struct uc_css_guc_info *guc
 int xe_uc_fw_check_version_requirements(struct xe_uc_fw *uc_fw)
 {
 	struct xe_device *xe = uc_fw_to_xe(uc_fw);
-	struct xe_uc_fw_version *wanted = &uc_fw->versions.wanted;
+	struct xe_uc_fw_version *wanted = &uc_fw->versions.comparison;
 	struct xe_uc_fw_version *found = &uc_fw->versions.found[uc_fw->versions.wanted_type];
+	bool need_update = false;
 
 	/* Driver has no requirement on any version, any is good. */
 	if (!wanted->major)
 		return 0;
 
+	if (uc_fw->path != uc_fw->wanted_path && !xe_uc_fw_is_overridden(uc_fw)) {
+		drm_notice(&xe->drm,
+			   "%s firmware: using fallback path %s instead of the recommended %s\n",
+			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->path, uc_fw->wanted_path);
+		need_update = true;
+	}
+
 	/*
 	 * If full version is required, both major and minor should match.
 	 * Otherwise, at least the major version.
@@ -401,14 +430,16 @@ int xe_uc_fw_check_version_requirements(struct xe_uc_fw *uc_fw)
 
 	if (wanted->minor > found->minor ||
 	    (wanted->minor == found->minor && wanted->patch > found->patch)) {
-		drm_notice(&xe->drm, "%s firmware (%u.%u.%u) is recommended, but only (%u.%u.%u) was found in %s\n",
+		drm_notice(&xe->drm, "%s firmware (%u.%u.%u) is recommended for %s, but only (%u.%u.%u) was found\n",
 			   xe_uc_fw_type_repr(uc_fw->type),
-			   wanted->major, wanted->minor, wanted->patch,
-			   found->major, found->minor, found->patch,
-			   uc_fw->path);
+			   wanted->major, wanted->minor, wanted->patch, uc_fw->path,
+			   found->major, found->minor, found->patch);
+		need_update = true;
+	}
+
+	if (need_update)
 		drm_info(&xe->drm, "Consider updating your linux-firmware pkg or downloading from %s\n",
 			 XE_UC_FIRMWARE_URL);
-	}
 
 	return 0;
 
@@ -706,6 +737,7 @@ static void uc_fw_vf_override(struct xe_uc_fw *uc_fw)
 
 	/* PF is doing the loading, so we don't need a path on the VF */
 	uc_fw->path = "Loaded by PF";
+	uc_fw->wanted_path = uc_fw->path;
 
 	/* The GuC versions are set up during the VF bootstrap */
 	if (uc_fw->type == XE_UC_FW_TYPE_GUC) {
@@ -760,6 +792,23 @@ static int uc_fw_request(struct xe_uc_fw *uc_fw, const struct firmware **firmwar
 	}
 
 	err = firmware_request_nowarn(&fw, uc_fw->path, dev);
+	if (err && (err != -ENOENT || uc_fw->user_overridden))
+		goto fail;
+
+	/* if the selected blob isn't found, keep trying other matching entries in the table */
+	while (err == -ENOENT) {
+		if (!uc_fw_auto_select(xe, uc_fw)) {
+			/*
+			 * No more options! But set the path back to something
+			 * valid just in case it gets dereferenced.
+			 */
+			uc_fw->path = uc_fw->wanted_path;
+			break;
+		}
+		xe_gt_dbg(gt, "Trying %s fallback firmware entry: %s\n",
+			  xe_uc_fw_type_repr(uc_fw->type), uc_fw->path);
+		err = firmware_request_nowarn(&fw, uc_fw->path, dev);
+	}
 	if (err)
 		goto fail;
 
@@ -805,7 +854,7 @@ static int uc_fw_request(struct xe_uc_fw *uc_fw, const struct firmware **firmwar
 
 	if (err == -ENOENT)
 		xe_gt_info(gt, "%s firmware %s not found\n",
-			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->path);
+			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->wanted_path);
 	else
 		xe_gt_notice(gt, "%s firmware %s: fetch failed with error %pe\n",
 			     xe_uc_fw_type_repr(uc_fw->type), uc_fw->path, ERR_PTR(err));
@@ -1046,8 +1095,13 @@ void xe_uc_fw_print(struct xe_uc_fw *uc_fw, struct drm_printer *p)
 {
 	int i;
 
-	drm_printf(p, "%s firmware: %s\n",
-		   xe_uc_fw_type_repr(uc_fw->type), uc_fw->path);
+	if (uc_fw->path != uc_fw->wanted_path && !xe_uc_fw_is_overridden(uc_fw))
+		drm_printf(p, "%s firmware: %s [wanted %s]\n",
+			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->path, uc_fw->wanted_path);
+	else
+		drm_printf(p, "%s firmware: %s\n",
+			   xe_uc_fw_type_repr(uc_fw->type), uc_fw->path);
+
 	drm_printf(p, "\tstatus: %s\n",
 		   xe_uc_fw_status_repr(uc_fw->status));
 
diff --git a/drivers/gpu/drm/xe/xe_uc_fw_types.h b/drivers/gpu/drm/xe/xe_uc_fw_types.h
index 2ebe8c9db6ce..2faca8e043f0 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw_types.h
+++ b/drivers/gpu/drm/xe/xe_uc_fw_types.h
@@ -98,6 +98,8 @@ struct xe_uc_fw {
 		 */
 		enum xe_uc_fw_status __status;
 	};
+	/** @wanted_path: path to preferred uC firmware */
+	const char *wanted_path;
 	/** @path: path to uC firmware */
 	const char *path;
 	/** @user_overridden: user provided path to uC firmware via modparam */
@@ -129,6 +131,13 @@ struct xe_uc_fw {
 	struct {
 		/** @versions.wanted: firmware version wanted by platform */
 		struct xe_uc_fw_version wanted;
+		/**
+		 * @versions.comparison: firmware version to compare what is
+		 * found in the blob against. This can be different from the
+		 * wanted version if we're falling back to an older firmware
+		 * file.
+		 */
+		struct xe_uc_fw_version comparison;
 		/**
 		 * @versions.wanted_type: type of firmware version wanted
 		 * (release vs compatibility)
-- 
2.53.0

