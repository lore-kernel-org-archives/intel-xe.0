Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8FEE606A32F
	for <intel-xe@archiver.kernel.org>; Thu,  3 Dec 2026 13:23:21 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=hlavki.eu header.i=@hlavki.eu header.a=rsa-sha256 header.s=google header.b=m3YN9ead
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 8A8AF11288B;
	Thu,  3 Dec 2026 13:23:16 +0000 (UTC)
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com
 [209.85.221.41])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 00E3E1124DA
 for <intel-xe@lists.freedesktop.org>; Wed,  2 Dec 2026 20:51:59 +0000 (UTC)
Received: by mail-wr1-f41.google.com with SMTP id
 ffacd0b85a97d-4c4b8e58c9aso2917937f8f.0
 for <intel-xe@lists.freedesktop.org>; Wed, 02 Dec 2026 12:51:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=hlavki.eu; s=google; t=1796244718; x=1796849518; darn=lists.freedesktop.org; 
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=UAw45NTpbtlHq3D285kznqPOfRCOJXUG6RSK/fMtypg=;
 b=m3YN9eadOLmynjL9JXV0EzHbEhPpozBDNkO6u6zQeZRp7lNBm3tjGbMj0X4wfZaENR
 +x2b/QcxHv4TD5vTjZlwvGiHjaYdjKxc+d0JcQGZ0mwNUP843P3OArum+MzsUhPcisM9
 DhP7PscswFVvmeD1p78/XDQ/B1RqVwIFbOcZvgYNhhaoqenvblUNJoPW97eK0plff1/0
 a6eBUYiyVXrtd8QU6jdi6+fL8b1FoyAURY1nGCWrQPpO3TkFK5+9TF7DMvMXcjUu9PtT
 9lzfM4wjDxX4zHw4zywc6K3+qG5/pYMh7MRrPEzCPXDJLU6j7TOROxgQzCL9joZObQ9j
 +Rsg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796244718; x=1796849518;
 h=cc:to:content-transfer-encoding:content-type:mime-version
 :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=UAw45NTpbtlHq3D285kznqPOfRCOJXUG6RSK/fMtypg=;
 b=nU45dekcwnRNOkXB9U85KEgDfQFKOQUNTzhLRbo9HaH3JoGFD5AnKBWJ4cN/KkDYpU
 hCCR8mGdhyl+i3dTHbiQ1NSWFnuNG/Nl2nIQ8XhonchDB+d4ho1qTrc1aUWQLap88Qf7
 rXqnRjLVHYGEg1e7p+TKMVd1IqL8FFHJJqNRWRlif91H1a5XTfRemws5wdtlrwm2O5u/
 aH98PIsf5Szp3fcpBErBt6CgfrANylCc7JYbAM+TtXPJAIy1vWjBVrsvO2WJ4+huPLBu
 r0SLeeZVbJjdwR1Oy7m3S1l0GxMj2rmWXwkh17mO06xVm5aAp2IrkofRc2Mx6eUVZ2Vr
 W0vA==
X-Gm-Message-State: APuU4Z+L2hm73bmgbcWWrWNMWtZkTR39cwqEgzJt/tVdFRA0slvqtHyX
 KWLyKTomy8Y/xUp+plcVbkb2XwxNYN/zeX38ah84Eq3bOcl6YpVackxGakX2pcfrias=
X-Gm-Gg: AZFdTZdPgz3dNrOp0mDGJYz+d21YXRUNeESG81wAu6hsLrFJ1VzbRFdZwnddVH2FRcJ
 s8OjuwnSq123Rcg+mJeK2iFhOShagMdiMnj0e0eUo1AiLijYfa4eJOssrmfchbiuWIGfLxTzWoB
 72urmgzWhcX/KsF5I0UryMBMy9d5lyS8/uYQikHGNQ70n/aeTSufPgm2FnTqQsIJY6cioMfm+R9
 DF99jCK0FiisxDLpsPlhBoy8iuvUR7LFUtEe3W6Fem8EhQO360hhCwGcpzOLJTs3tP/yIwLy879
 rtAZTv7NHoKFgtWmdBVKOQ9gOdn2vn1wC/W1zzW4GPbENB1ESdy0QbIlMELsxUU9bplWJCrp3sB
 MmlpJHiGwf14Ots4/T+qX+q000JReqGaKaECWooEVSXGZ4GRTErE5+d+hncEbIAte+fZUityXN1
 vE9+jNnbhxEC9cItXUWEQW1YoMZftLOQPBZu3YO8jxfWFUNBFv/fgQvzoAVLc3JKda6CL6EPLBY
 dzUD92BwPXMU1ufQQdSKlzJWSriIqiNXkEci+gYK29MCzAz6L2vg54F+Om+x3kjW15gQhEQDjFM
 nDYd4T/bx4xzQ9gb7e44FKK4e2k23JVttDRedgu2Igd0szG7U9FMBuQFpg/Fh9DoMT7aBdYcBHq
 qSO01r7A/BguK1zjRSisYmJnhI6aK6EI1iw411W66j6fx2bei4/tdCOwlA2xCt2arrj8oIircr4
 ahBw==
X-Received: by 2002:a05:6000:29c6:b0:4a9:b2f1:aac4 with SMTP id
 ffacd0b85a97d-4abb42ea141mr54574294f8f.22.1796244718272; 
 Wed, 02 Dec 2026 12:51:58 -0800 (PST)
Received: from [192.168.10.243]
 (dynamic-2a00-1028-c000-1a9b-42ca-d261-317f-1545.ipv6.o2.cz.
 [2a00:1028:c000:1a9b:42ca:d261:317f:1545])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-4ab5ffcad11sm77116474f8f.0.2026.12.02.12.51.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 02 Dec 2026 12:51:57 -0800 (PST)
From: Michal Hlavac <miso@hlavki.eu>
Subject: [PATCH RFC 0/2] drm/xe/pmu: Don't let open PMU events block S0ix
 and GT C6
Date: Wed, 02 Dec 2026 20:51:55 +0000
Message-Id: <20261202-xe-pmu-forcewake-rfc-v1-0-d048943a313f@hlavki.eu>
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAOuEEGsC/6tWKk4tykwtVrJSqFYqSi3LLM7MzwNyDHUUlJIzE
 vPSU3UzU4B8JSMDIzNDIKFbkapbkFuqm5ZflJxanpidqluUlqyblmxsmWxmYWFokWaoBNRaUJS
 allkBNjZaKcjNWSkWIlhcmpSVmlwCMlCpthYAQsO81n0AAAA=
X-Change-ID: 20261202-xe-pmu-forcewake-rfc-fc39c68818f1
To: Matthew Brost <matthew.brost@intel.com>, 
 =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>, 
 Rodrigo Vivi <rodrigo.vivi@intel.com>
Cc: intel-xe@lists.freedesktop.org, Riana Tauro <riana.tauro@intel.com>, 
 Vinay Belgaumkar <vinay.belgaumkar@intel.com>, 
 Umesh Nerlige Ramappa <umesh.nerlige.ramappa@intel.com>, 
 Lucas De Marchi <demarchi@kernel.org>, Michal Hlavac <miso@hlavki.eu>
X-Mailer: b4 0.16.0
X-Mailman-Approved-At: Thu, 03 Dec 2026 13:23:13 +0000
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
X-Spam-Status: No, score=-13.8 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,HEADER_FROM_DIFFERENT_DOMAINS,INCLUDES_PATCH,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS,USER_AGENT_GIT autolearn=ham
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Engine activity and GT frequency events of the xe PMU take GT forcewake
when they are created and hold it until they are destroyed. A monitoring
tool that keeps such events open keeps the GT out of C6 for as long as
it runs, also across system suspend. ksystemstats in KDE Plasma 6.8 does
that as soon as a GPU sensor is displayed.

On a Dell XPS 14 DA14260 (Panther Lake, suspend-to-idle only) this means
that the platform never enters S0ix: after a 45 s suspend
/sys/power/suspend_stats/last_hw_sleep is 0 and intel_pmc_core reports
"CPU did not enter Package C10". The problem is tracked in [1] and [2].

This series contains two ways to fix it, and I would like to ask which
one you prefer.

Patch 1 is the small fix. It keeps the forcewake, but lets all events of
a GT share one reference and releases it across system suspend. What the
events report does not change. The GT still never enters C6 while events
are open.

Patch 2 removes the forcewake from the PMU. The two registers that need
an awake GT (GPM timestamp, RPNSWREQ) are only used if the GT is in C0
before and after the read. The GT then idles normally with events open,
and the series as a whole removes more lines than it adds. It has two
costs:

 - gt-requested-frequency reads as 0 while the GT is in C6. Until now it
   always returned a request, because the event kept the GT awake.
 - It assumes that these registers read correctly without forcewake
   while the GT reports C0, and that the GT does not go through C6 and
   back to C0 between the two status checks. I could only verify the
   first assumption on Panther Lake.

The patches are stacked so that the series applies as a whole: patch 2
removes what patch 1 adds, and the result of both is the same as patch 2
on its own. If patch 2 is acceptable, patch 1 can be dropped or kept as
the part that is suitable for stable. If it is not, patch 1 stands
alone. I did not add stable tags for that reason.

Testing, all on the machine above with ksystemstats holding the events
open, on v7.3.6 with the patches applied (they apply with line offsets;
the two hooks in xe_pm.c needed adjusting by hand):

                               hw sleep in 45 s   gt-c6 residency,
                               of s2idle          idle desktop
  unpatched                    0 s                does not advance
  patch 1 (forcewake kept)     43.8 s             does not advance
  patches 1 + 2 (no forcewake) 43.7 s             ~9.7 s per 10 s

The last row was measured with patch 2 applied directly to v7.3.6,
which gives the same source as both patches together.

With patch 2 the reported engine utilization is 1-2 % when idle and
about 60 % under glxgears, the same as with patch 1, and
gt-requested-frequency follows gt-actual-frequency under load. On
drm-xe-next the series is compile-tested only (x86_64, W=1).

Not tested: other platforms, discrete GPUs, SR-IOV, S3, and the IGT
xe_pmu tests.

While testing I saw that engine-active-ticks can overshoot and step
back under load. That happens with and without this series, and I will
report it separately.

The analysis, the code and the text of this series were written with
the help of an AI coding assistant (Claude Code, model Claude Fable
5.2). I reviewed the result and ran the hardware tests myself.

[1] https://gitlab.freedesktop.org/drm/xe/kernel/-/issues/9633
[2] https://bugs.kde.org/show_bug.cgi?id=527160

---
Michal Hlavac (2):
      drm/xe/pmu: Release forcewake across system suspend
      drm/xe/pmu: Don't hold forcewake while events are open

 drivers/gpu/drm/xe/xe_guc_engine_activity.c | 34 +++++++++++++-----
 drivers/gpu/drm/xe/xe_guc_pc.c              | 22 ++++++++++++
 drivers/gpu/drm/xe/xe_guc_pc.h              |  1 +
 drivers/gpu/drm/xe/xe_pmu.c                 | 55 +++--------------------------
 4 files changed, 52 insertions(+), 60 deletions(-)
---
base-commit: c6fe3bf08f392a35849e4eedba17ebacdd8d122d
change-id: 20261202-xe-pmu-forcewake-rfc-fc39c68818f1

Best regards,
--  
Michal Hlavac <miso@hlavki.eu>

