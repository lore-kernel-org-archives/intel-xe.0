Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81CB7606A320
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 11:26:53 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 4A83810E058;
	Mon, 30 Nov 2026 11:26:53 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id A8EB010E058;
 Mon, 30 Nov 2026 11:26:51 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============0650083671110517371=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=97_Xe=2ECI=2EBAT=3A_failure_for_drm/xe=3A_Hold_VM_reference?=
 =?utf-8?q?_in_preempt_rebind_worker?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Tejas Upadhyay" <tejas.upadhyay@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 11:26:51 -0000
Message-ID: <179603801168.9751.10655147006024406089@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130102837.4056493-2-tejas.upadhyay@intel.com>
In-Reply-To: <20261130102837.4056493-2-tejas.upadhyay@intel.com>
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
X-Spam-Status: No, score=-1.0 required=3.0 tests=BAYES_00,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_NONE,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============0650083671110517371==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: Hold VM reference in preempt rebind worker
URL   : https://patchwork.freedesktop.org/series/179998/
State : failure

== Summary ==

CI Bug Log - changes from xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0_BAT -> xe-pw-179998v1_BAT
====================================================

Summary
-------

  **FAILURE**

  Serious unknown changes coming with xe-pw-179998v1_BAT absolutely need to be
  verified manually.
  
  If you think the reported changes have nothing to do with the changes
  introduced in xe-pw-179998v1_BAT, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
  to document this new failure mode, which will reduce false positives in CI.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts

Possible new issues
-------------------

  Here are the unknown changes that may have been introduced in xe-pw-179998v1_BAT:

### IGT changes ###

#### Possible regressions ####

  * igt@xe_compute_preempt@compute-threadgroup-preempt:
    - bat-wcl-2:          [PASS][1] -> [ABORT][2] +1 other test abort
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0/bat-wcl-2/igt@xe_compute_preempt@compute-threadgroup-preempt.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179998v1/bat-wcl-2/igt@xe_compute_preempt@compute-threadgroup-preempt.html

  


Build changes
-------------

  * IGT: IGT_9213 -> IGT_9215
  * Linux: xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0 -> xe-pw-179998v1

  IGT_9213: 9213
  IGT_9215: 9215
  xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0: 0b5346358f32a8db281b9cb68e953dda79c9c1b0
  xe-pw-179998v1: 179998v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179998v1/index.html

--===============0650083671110517371==
Content-Type: text/html; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit


<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
 <head>
  <meta http-equiv="Content-Type" content="text/html; charset=UTF-8"/>
  <title>Project List - Patchwork</title>
  <style id="css-table-select" type="text/css">
   td { padding: 2pt; }
  </style>
</head>
<body>


<b>Patch Details</b>
<table>
<tr><td><b>Series:</b></td><td>drm/xe: Hold VM reference in preempt rebind worker</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/179998/">https://patchwork.freedesktop.org/series/179998/</a></td></tr>
<tr><td><b>State:</b></td><td>failure</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179998v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179998v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0_BAT -&gt; xe-pw-179998v1_BAT</h1>
<h2>Summary</h2>
<p><strong>FAILURE</strong></p>
<p>Serious unknown changes coming with xe-pw-179998v1_BAT absolutely need to be<br />
  verified manually.</p>
<p>If you think the reported changes have nothing to do with the changes<br />
  introduced in xe-pw-179998v1_BAT, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them<br />
  to document this new failure mode, which will reduce false positives in CI.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Possible new issues</h2>
<p>Here are the unknown changes that may have been introduced in xe-pw-179998v1_BAT:</p>
<h3>IGT changes</h3>
<h4>Possible regressions</h4>
<ul>
<li>igt@xe_compute_preempt@compute-threadgroup-preempt:<ul>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0/bat-wcl-2/igt@xe_compute_preempt@compute-threadgroup-preempt.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-179998v1/bat-wcl-2/igt@xe_compute_preempt@compute-threadgroup-preempt.html">ABORT</a> +1 other test abort</li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9213 -&gt; IGT_9215</li>
<li>Linux: xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0 -&gt; xe-pw-179998v1</li>
</ul>
<p>IGT_9213: 9213<br />
  IGT_9215: 9215<br />
  xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0: 0b5346358f32a8db281b9cb68e953dda79c9c1b0<br />
  xe-pw-179998v1: 179998v1</p>

</body>
</html>

--===============0650083671110517371==--
