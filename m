Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D94E606A32D
	for <intel-xe@archiver.kernel.org>; Thu, 17 Dec 2026 14:47:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=BmAuE+vK
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4D2A210E843;
	Thu, 17 Dec 2026 14:47:05 +0000 (UTC)
Received: from sea.source.kernel.org (sea.source.kernel.org [172.234.252.31])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BDE8B10E9B1;
 Thu, 17 Dec 2026 07:45:04 +0000 (UTC)
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
 by sea.source.kernel.org (Postfix) with ESMTP id 648B640AFB;
 Thu, 17 Dec 2026 07:45:04 +0000 (UTC)
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
 t=1797493504;
 b=jlsfWBeQIyOFjdlb+UJhNE9v29vYhAAk5e5XbBNyuNaZ97wnKvdVT5IQO4wJ0ZuWExv5
 3P4PMyqiBL7awOSvy3WJVW8SNtcBvk8FAPkfKJyD2JOjgqLyQUAmLeFfPm8tUxW9JErhr
 Nrme0s2KAn51Qm5Ev7dZQmf5XTtRO1VirrqIIfj9/4oai++jBPCAS8JcbHq9jNlON47nU
 5EiyIfWpVyZOQnUiCpPFed1lEHlxgACRpNquyHjI8sHZztJlC3Zfsag4Z9mE5f7lveawj
 uFk0JbWxvrvVb6jUc1vVboW9jX6Vwc8UKbdNCOnuVU+xNbx0E3xfKgAZBlu+ZDABCdA==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
 c=relaxed/relaxed; t=1797493504;
 h=DKIM-Signature:Received:From:To:Cc:Subject:Date:Message-Id:
 Content-Type:MIME-Version:X-Mailer:X-Developer-Signature:
 X-Developer-Key:X-Endpoint-Received:X-Original-From:Reply-To:
 Content-Transfer-Encoding;
 bh=7j+ea9dXaXbRSUb4SIiIqQb3bqO8TAOB69G2AgKxjio=;
 b=DHRWG449a8m+SBW8wOR/NvAOkWXVXY4PDMCeB4H0tM8sjcOqoWOzpXYtDIg6NNCJLgA0
 iF9TmzYplZLGIbXIaWVdXKZ00dRvg6E3i26WwwWRyU/+PsKOX/jMtwwPLKliNke+PDmSu
 BEbig6n276rM7qKo8KPMj6nQLEOnhGEXoUEBSsH9QYSU6RQz1EgBqGS3QUpgiL3juomLN
 ddzmlrXOuJmar9UyV5LnUjjP6NW0h65tyA0YFKxitjNDdjpRb+RYZT3PkQqnz8oepkb4+
 D2SaYQ/BGlKnuKvqBswACMOKejbvw57WKo0Y+I+4p46kAnMM6EK11cbRHFGrG+8gRqg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
 arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
 (No client certificate requested)
 by smtp.kernel.org (Postfix) with ESMTPS id BABAB1F01565;
 Thu, 17 Dec 2026 07:45:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
 s=k20260515; t=1797493504;
 bh=7j+ea9dXaXbRSUb4SIiIqQb3bqO8TAOB69G2AgKxjio=;
 h=From:To:Cc:Subject:Date:Reply-To;
 b=BmAuE+vKS1eMzfp7HKqBEtmj76GrqKPlhuYL0Ni5i41eDS3kFtwY8C2M4AdFtPrHq
 4Yfe0acQVzXMZ/KH0fBgVHtLBR1vDlMNgsrQ5cvKIZZmVtLAhREp1QCIg/MQYwM5ak
 zKou9s8nZ6vizDe9AlwwrOedv0SKSIKZFFNYJtl+lnu6tk6NEKqHzh+5mJK+vQ4fTV
 1U5Bnh1/9F+jBui1zv2+kfN0X5X9GRaC6lyKkQtb0TtELCZ0snJ071znBEQHRlURjT
 w614XfsC3AXOzat15uSAuoCS9jKr3Ys2rlXoO0/EtMKHYqIA8x/opuVedDud8MYLpo
 Jts/1Oz20Khvw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
 by lkml.kernel.org (Postfix) with ESMTP id 4BE2454ADE;
 Thu, 17 Dec 2026 07:45:03 +0000 (UTC)
From: Qianyou Wu via B4 Relay <devnull+qianywu.gmail.com@kernel.org>
To: intel-gfx@lists.freedesktop.org, intel-xe@lists.freedesktop.org
Cc: Luca Coelho <luciano.coelho@intel.com>, 
 =?utf-8?q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>, 
 Jani Nikula <jani.nikula@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>, Qianyou Wu <qianywu@gmail.com>
Subject: [PATCH RESEND] drm/i915/wa: Fix logical operator for
 Wa_16025596647
Date: Thu, 17 Dec 2026 15:44:58 +0800
Message-Id: <20261217-i915-wa16025596647-resend-1-1797493497@gmail.com>
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
X-Mailer: b4 0.16.0
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797493503; l=2036;
 i=qianywu@gmail.com; s=20261217; h=from:subject:message-id;
 bh=g6JTRQ1/SGApdeqar/9ppLNLi2u4q6OlmM6H5HpS+IM=;
 b=b47CNGvgKhNRmDnIo2zCKBD+W38toxT605smwOX4jK1uSoBJUepbopzHdhWc003jEfW+Jmoiw
 mQMvHdseYiTDeAwv5brGJBjwxOaagO+mouHVYTIZ2MoHz9qV0dCiIGk
X-Developer-Key: i=qianywu@gmail.com; a=ed25519;
 pk=Nthg+JDZMJ66YGVlWLzIr5xCrxmmrALxLFo1e+2MFcg=
X-Endpoint-Received: by B4 Relay for qianywu@gmail.com/20261217 with
 auth_id=1905
X-Original-From: Qianyou Wu <qianywu@gmail.com>
Content-Transfer-Encoding: 8bit
X-Mailman-Approved-At: Thu, 17 Dec 2026 14:47:05 +0000
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: qianywu@gmail.com
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-20.3 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,
	INCLUDES_CR_TRAILER,INCLUDES_PATCH,MAILING_LIST_MULTI,SPF_HELO_NONE,
	SPF_PASS,USER_AGENT_GIT autolearn=unavailable autolearn_force=no
	version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

From: Qianyou Wu <qianywu@gmail.com>

Commit bbcf7efbd1b6 ("drm/i915/display: convert W/As in intel_psr.c to
new framework") inverted the negative guard:

  if (DISPLAY_VER(display) != 20 &&
      !IS_DISPLAY_VERx100_STEP(display, 3000, STEP_A0, STEP_B0))
      return;

into:

  return DISPLAY_VER(display) == 20 &&
         IS_DISPLAY_VERx100_STEP(display, 3000, STEP_A0, STEP_B0);

Because DISPLAY_VER(display) cannot simultaneously be 20 and 30,
INTEL_DISPLAY_WA_16025596647 always evaluates to false, leaving the
workaround half-applied on Lunar Lake and Panther Lake A0 (e.g.,
intel_psr_dc5_dc6_wa_init() skips INIT_WORK() while inline checks in
intel_psr.c still use ||).

Fix the operator to ||.

Fixes: bbcf7efbd1b6 ("drm/i915/display: convert W/As in intel_psr.c to new framework")
Cc: Luca Coelho <luciano.coelho@intel.com>
Cc: Jouni Högander <jouni.hogander@intel.com>
Cc: Jani Nikula <jani.nikula@linux.intel.com>
Cc: Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: <stable@vger.kernel.org> # v7.1+
Signed-off-by: Qianyou Wu <qianywu@gmail.com>
---

Resending cleanly via b4 web submission (the previous copy sent via Gmail API
had lines >78 chars hard-wrapped, causing git am / CI to fail). No code changes.

 drivers/gpu/drm/i915/display/intel_display_wa.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/drivers/gpu/drm/i915/display/intel_display_wa.c b/drivers/gpu/drm/i915/display/intel_display_wa.c
index cc0b28d..2b85dc1 100644
--- a/drivers/gpu/drm/i915/display/intel_display_wa.c
+++ b/drivers/gpu/drm/i915/display/intel_display_wa.c
@@ -137,7 +137,7 @@ bool __intel_display_wa(struct intel_display *display, enum intel_display_wa wa,
 		/* This is a GT workaround. */
 		return display->parent->wa && display->parent->wa->wa_16023588340(display->drm);
 	case INTEL_DISPLAY_WA_16025596647:
-		return DISPLAY_VER(display) == 20 &&
+		return DISPLAY_VER(display) == 20 ||
 			IS_DISPLAY_VERx100_STEP(display, 3000,
 						STEP_A0, STEP_B0);
 	case INTEL_DISPLAY_WA_16029024088:
-- 
2.56.1



