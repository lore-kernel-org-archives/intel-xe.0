Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91905606A33C
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 13:59:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yGOm6lTS
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4C19410F097;
	Mon, 30 Nov 2026 13:59:51 +0000 (UTC)
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com
 [209.85.221.43])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A85AF1123FC
 for <intel-xe@lists.freedesktop.org>; Thu, 26 Nov 2026 20:58:22 +0000 (UTC)
Received: by mail-wr1-f43.google.com with SMTP id
 ffacd0b85a97d-490d59c3f0aso3412069f8f.1
 for <intel-xe@lists.freedesktop.org>; Thu, 26 Nov 2026 12:58:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1795726701; x=1796331501; darn=lists.freedesktop.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=35h4zBjbR7gM1F3Ki/dOQbia67MOOWg2rYj7xt/yKT8=;
 b=yGOm6lTSVhkf/MeAFu3KYeB2LuijV83vY/rRcp1oCGwsNE3YdPEGdAl2b/XNHH+QoR
 EUO1rhRP6wIKhSc/6XPB+0vsUBFcpICv/wCvrlueqkuqynNGIZA++MvjTzzNzB8AlMz0
 EOZjICEPdXa2XS8o/VzG9Y3heVAYL/QjNmFqQKPTiJP319ZkCEhp9ON9Ql0tTSKs28Em
 KHSX0TzInk8SS0oFO0SRn24/SIgCveactxyamN3+o/kYK33wxIIHYck/eoEUOhwAoh29
 uSqrLKZln00tCGY497Xh0AH6u8cM7aYrz9+ldxYCGIsr37kBZ3P7kczfZ1AftRYXPHJZ
 Ks0A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1795726701; x=1796331501;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=35h4zBjbR7gM1F3Ki/dOQbia67MOOWg2rYj7xt/yKT8=;
 b=ZMNJyh5hP/9LUbk5oi3mndmBM1gGa40yKfXD6x1RnrBUBEeTMRTBsZX0Fsj2lqaP7P
 39Qjf4muRZTT7n7gIj0gGZ5h3Lc0b5MyYRkxnLh7JBIiFNnmlaJfrd2UIE4eNC179FkI
 6tumCVkbEJjYhjEWjROmNEqh4RqTVSPy1aoEKgNoWJwkkeW+FY39P8ABrfmIqCWB3Qam
 mzkjtQguRQFLq5upTeYUSNmYBe6Y1LPTVhyyC0YL81o4JUkS4dJWA8Foa91Wa4rDFSdg
 +HuR8FOY8bh6oyjIIQ8iBRERSERMij2JTDg6ZB8rObakEMU60HR/A1TqcScTylXPk9v2
 b96Q==
X-Gm-Message-State: APuU4Z+J+doD8aozUGrmxKJes8V8HXT6yQVHtS67juQZq8Sd+LzUIiYb
 kA9UX3o/5oOz5O0spNqr3HQTyx7XFP3DZCXRQHJeakDjhH1V1TDYMTgCM9DeC7931YU=
X-Gm-Gg: AZFdTZc8N1ZfLO4j1XE4wK5cGstb1KY6SycTD/n3jk9/47wxQrwqmZG6ZUfLVMSZJez
 Ysr+AVVfiCW/IpJG4TZKY/Rkqu6YdY0MaQAJWbVGHqRUws5Ht+CoIaTlsqUxpM8+HxuHr6euhY0
 soNuNTlog11zHv62iH5OZE5PTTwn3d1Suvh5x0Zw0OqEuaPMxAknCUfOTzehGfp2Yfxif/OB9ZL
 zMG3cFesOT9mUTU1t7He9sy79JHl8k5f5B9xWQryqsmWPj/stRvFrL8Lmr3SzPMZBadOrDssqF2
 ivZ6gLSIU9op4ug39+5HUjJVp7mUl+LxcAUO/gUqgBEerUpw7q4H9UkTZJWuA7N+S2Waqb5dsLr
 Ls47F0GRtXkDaAjwtbA4ikbV5LGJgnp2knS9e/3UJeqWAgNuHfGs5iK+WzOB6TuAB8/ALt7zvz9
 2NMq1Q2hFTDAm8h0fVzHb0ttcRZMhwA5DYypfs//ADhMq9ORD2ASnrSL0sRl+pXt4+LpDrVI0gf
 nK6m0RL/z+QTCRzZKPv8ejAbpv3l45eSQxbay3aSQALTa/i10IizubABWcC6Ud0Fi6DKvLhCqV0
 Q2evAXmRYY2UXx601abGkvMgJI8uOLMEX4n6x+c64CdxsM5yFOu3PUBlKV2A2S2fNHavKkSML4i
 mkMI=
X-Received: by 2002:a05:600c:64c8:b0:4bb:68e5:b952 with SMTP id
 5b1f17b1804b1-4bb88819be1mr422243895e9.16.1795726700975; 
 Thu, 26 Nov 2026 12:58:20 -0800 (PST)
Received: from localhost (2001-1ae9-5b-ad10--33.ip6.tmcz.cz.
 [2001:1ae9:5b:ad10::33]) by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4bb85399d52sm611178075e9.6.2026.11.26.12.58.20
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 26 Nov 2026 12:58:20 -0800 (PST)
From: Arisa Snowbell <arisa.snowbell@gmail.com>
To: intel-xe@lists.freedesktop.org
Cc: dri-devel@lists.freedesktop.org,
 Daniele Ceraolo Spurio <daniele.ceraolospurio@intel.com>,
 Arisa Snowbell <arisa.snowbell@gmail.com>,
 Matthew Brost <matthew.brost@intel.com>,
 =?UTF-8?q?Thomas=20Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>,
 Rodrigo Vivi <rodrigo.vivi@intel.com>, David Airlie <airlied@gmail.com>,
 Simona Vetter <simona@ffwll.ch>, linux-kernel@vger.kernel.org
Subject: [PATCH 5/5] drm/xe/uc_fw: select the DG2 HuC blob for a load by the
 GSC
Date: Thu, 26 Nov 2026 21:57:57 +0100
Message-ID: <20261126205758.49845-6-arisa.snowbell@gmail.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261126205758.49845-1-arisa.snowbell@gmail.com>
References: <20261126205758.49845-1-arisa.snowbell@gmail.com>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Mon, 30 Nov 2026 13:59:48 +0000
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
X-Spam-Status: No, score=-15.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_CR_TRAILER,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT
	autolearn=unavailable autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

The GSC loads the whole DG2 HuC binary (dg2_huc_gsc.bin, the one i915
uses), so there is no legacy CSS image to find in it for a DMA load: parse
the CPD header for the manifest version only.

This enables the HuC on DG2.

Signed-off-by: Arisa Snowbell <arisa.snowbell@gmail.com>
---
 drivers/gpu/drm/xe/xe_uc_fw.c | 14 +++++++++-----
 1 file changed, 9 insertions(+), 5 deletions(-)

diff --git a/drivers/gpu/drm/xe/xe_uc_fw.c b/drivers/gpu/drm/xe/xe_uc_fw.c
index d0ea05923..05f51378b 100644
--- a/drivers/gpu/drm/xe/xe_uc_fw.c
+++ b/drivers/gpu/drm/xe/xe_uc_fw.c
@@ -137,6 +137,7 @@ struct fw_blobs_by_type {
 	fw_def(BATTLEMAGE,	GT_TYPE_ANY,	no_ver(xe,	huc,		bmg))		\
 	fw_def(LUNARLAKE,	GT_TYPE_ANY,	no_ver(xe,	huc,		lnl))		\
 	fw_def(METEORLAKE,	GT_TYPE_ANY,	no_ver(i915,	huc_gsc,	mtl))		\
+	fw_def(DG2,		GT_TYPE_ANY,	no_ver(i915,	huc_gsc,	dg2))		\
 	fw_def(DG1,		GT_TYPE_ANY,	no_ver(i915,	huc,		dg1))		\
 	fw_def(ALDERLAKE_N,	GT_TYPE_ANY,	no_ver(i915,	huc,		tgl))		\
 	fw_def(ALDERLAKE_P,	GT_TYPE_ANY,	no_ver(i915,	huc,		tgl))		\
@@ -555,11 +556,7 @@ static int parse_cpd_header(struct xe_uc_fw *uc_fw, const void *data, size_t siz
 	if (css_entry) {
 		int ret;
 
-		/*
-		 * This section does not contain a CSS entry on DG2. We
-		 * don't support DG2 HuC right now, so no need to handle
-		 * it, just add a reminder in case that changes.
-		 */
+		/* The DG2 HuC has no CSS entry, its caller passes none */
 		xe_assert(xe, xe->info.platform != XE_DG2);
 
 		offset = entry_offset(header, css_entry);
@@ -661,6 +658,13 @@ static int parse_headers(struct xe_uc_fw *uc_fw, const struct firmware *fw)
 	case XE_UC_FW_TYPE_GSC:
 		return parse_gsc_layout(uc_fw, fw->data, fw->size);
 	case XE_UC_FW_TYPE_HUC:
+		/*
+		 * The GSC loads the whole DG2 binary itself, so there is no
+		 * legacy CSS image to find for a DMA load.
+		 */
+		if (uc_fw_to_xe(uc_fw)->info.platform == XE_DG2)
+			return parse_cpd_header(uc_fw, fw->data, fw->size, "HUCP.man", NULL);
+
 		ret = parse_cpd_header(uc_fw, fw->data, fw->size, "HUCP.man", "huc_fw");
 		if (!ret || ret != -ENOENT)
 			return ret;
-- 
2.56.1

