Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1DD58606A322
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 14:02:52 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id D28C91128CD;
	Thu,  3 Dec 2026 14:02:51 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5C77E1128CD;
 Thu,  3 Dec 2026 14:02:50 +0000 (UTC)
Content-Type: text/plain; charset="utf-8"
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit
Subject: =?utf-8?q?=E2=9C=97_LGCI=2EVerificationFailed=3A_failure_for_drm/xe/pmu=3A_D?=
 =?utf-8?q?on=27t_let_open_PMU_events_block_S0ix_and_GT_C6?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Michal Hlavac" <miso@hlavki.eu>
Cc: intel-xe@lists.freedesktop.org
Date: Thu, 03 Dec 2026 14:02:50 -0000
Message-ID: <179630657034.34761.6353027918549755546@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261202-xe-pmu-forcewake-rfc-v1-0-d048943a313f@hlavki.eu>
In-Reply-To: <20261202-xe-pmu-forcewake-rfc-v1-0-d048943a313f@hlavki.eu>
X-BeenThere: intel-xe@lists.freedesktop.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: Intel Xe graphics driver <intel-xe.lists.freedesktop.org>
List-Archive: <https://lists.freedesktop.org/archives/intel-xe>
List-Post: <mailto:intel-xe@lists.freedesktop.org>
List-Help: <mailto:intel-xe-request@lists.freedesktop.org?subject=help>
List-Subscribe: <https://lists.freedesktop.org/mailman/listinfo/intel-xe>,
 <mailto:intel-xe-request@lists.freedesktop.org?subject=subscribe>
Reply-To: intel-xe@lists.freedesktop.org
Sender: "Intel-xe" <intel-xe-bounces@lists.freedesktop.org>
X-Spam-Status: No, score=-4.0 required=3.0 tests=BAYES_00,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

== Series Details ==

Series: drm/xe/pmu: Don't let open PMU events block S0ix and GT C6
URL   : https://patchwork.freedesktop.org/series/180417/
State : failure

== Summary ==

Series author address 'miso@hlavki.eu' is not on the allowlist, which prevents CI from being automatically triggered.
If you want CI to run for this series, ask Patchwork project owners to click 'retest' on the series in Patchwork.
Exception occurred during validation, bailing out!
Build URL: http://intel-gfx-ci-public.igk.intel.com:8080/job/xe_pw_trigger/1357854/ (on master)


