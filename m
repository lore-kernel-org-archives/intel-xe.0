Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A747A606A33E
	for <intel-xe@archiver.kernel.org>; Tue,  8 Dec 2026 14:45:08 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 6DB6210E739;
	Tue,  8 Dec 2026 14:45:08 +0000 (UTC)
Received: from cb49ba711c45 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id EDFFF10E739;
 Tue,  8 Dec 2026 14:45:06 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7371482730353509669=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=97_Xe=2ECI=2EBAT=3A_failure_for_drm/xe=3A_GPU_clflush_for_n?=
 =?utf-8?q?on-coherent_access_=28squashed=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Thomas_Hellstr=C3=B6m?= <thomas.hellstrom@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 08 Dec 2026 14:45:06 -0000
Message-ID: <179674110696.4527.2526884276238110766@cb49ba711c45>
X-Patchwork-Hint: ignore
References: <20261208135432.43958-1-thomas.hellstrom@linux.intel.com>
In-Reply-To: <20261208135432.43958-1-thomas.hellstrom@linux.intel.com>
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

--===============7371482730353509669==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: GPU clflush for non-coherent access (squashed)
URL   : https://patchwork.freedesktop.org/series/180798/
State : failure

== Summary ==

CI Bug Log - changes from xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb_BAT -> xe-pw-180798v1_BAT
====================================================

Summary
-------

  **FAILURE**

  Serious unknown changes coming with xe-pw-180798v1_BAT absolutely need to be
  verified manually.
  
  If you think the reported changes have nothing to do with the changes
  introduced in xe-pw-180798v1_BAT, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them
  to document this new failure mode, which will reduce false positives in CI.

  

Participating hosts (14 -> 14)
------------------------------

  No changes in participating hosts

Possible new issues
-------------------

  Here are the unknown changes that may have been introduced in xe-pw-180798v1_BAT:

### IGT changes ###

#### Possible regressions ####

  * igt@xe_live_ktest@xe_migrate:
    - bat-ptl-2:          [PASS][1] -> [FAIL][2]
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-ptl-2/igt@xe_live_ktest@xe_migrate.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-ptl-2/igt@xe_live_ktest@xe_migrate.html
    - bat-nvls-1:         [PASS][3] -> [FAIL][4]
   [3]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-nvls-1/igt@xe_live_ktest@xe_migrate.html
   [4]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-nvls-1/igt@xe_live_ktest@xe_migrate.html
    - bat-lnl-2:          [PASS][5] -> [FAIL][6]
   [5]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-lnl-2/igt@xe_live_ktest@xe_migrate.html
   [6]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-lnl-2/igt@xe_live_ktest@xe_migrate.html
    - bat-nvls-2:         [PASS][7] -> [FAIL][8]
   [7]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-nvls-2/igt@xe_live_ktest@xe_migrate.html
   [8]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-nvls-2/igt@xe_live_ktest@xe_migrate.html
    - bat-wcl-1:          [PASS][9] -> [FAIL][10]
   [9]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-wcl-1/igt@xe_live_ktest@xe_migrate.html
   [10]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-wcl-1/igt@xe_live_ktest@xe_migrate.html
    - bat-ptl-1:          [PASS][11] -> [FAIL][12]
   [11]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-ptl-1/igt@xe_live_ktest@xe_migrate.html
   [12]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-ptl-1/igt@xe_live_ktest@xe_migrate.html
    - bat-wcl-2:          [PASS][13] -> [FAIL][14]
   [13]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-wcl-2/igt@xe_live_ktest@xe_migrate.html
   [14]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-wcl-2/igt@xe_live_ktest@xe_migrate.html
    - bat-lnl-1:          [PASS][15] -> [FAIL][16]
   [15]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-lnl-1/igt@xe_live_ktest@xe_migrate.html
   [16]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-lnl-1/igt@xe_live_ktest@xe_migrate.html

  * {igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit} (NEW):
    - bat-adlp-7:         NOTRUN -> [SKIP][17]
   [17]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-adlp-7/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html
    - bat-wcl-2:          NOTRUN -> [FAIL][18]
   [18]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-wcl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html
    - bat-nvls-1:         NOTRUN -> [FAIL][19]
   [19]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-nvls-1/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html
    - bat-lnl-2:          NOTRUN -> [FAIL][20]
   [20]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-lnl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html
    - bat-nvls-2:         NOTRUN -> [FAIL][21]
   [21]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html
    - bat-ptl-2:          NOTRUN -> [FAIL][22]
   [22]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-ptl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html
    - bat-wcl-1:          NOTRUN -> [FAIL][23]
   [23]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-wcl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html
    - bat-ptl-1:          NOTRUN -> [FAIL][24]
   [24]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-ptl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html
    - bat-lnl-1:          NOTRUN -> [FAIL][25]
   [25]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-lnl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html

  
New tests
---------

  New tests have been introduced between xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb_BAT and xe-pw-180798v1_BAT:

### New IGT tests (2) ###

  * igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit:
    - Statuses : 8 fail(s) 4 pass(s) 1 skip(s)
    - Exec time: [0.09, 1.16] s

  * igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_kunit:
    - Statuses : 13 pass(s)
    - Exec time: [0.01, 0.46] s

  

  {name}: This element is suppressed. This means it is ignored when computing
          the status of the difference (SUCCESS, WARNING, or FAILURE).



Build changes
-------------

  * Linux: xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb -> xe-pw-180798v1

  IGT_9230: 9230
  xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb: 29def772ad79de5bdbf715269a1635b9d67629cb
  xe-pw-180798v1: 180798v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/index.html

--===============7371482730353509669==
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
<tr><td><b>Series:</b></td><td>drm/xe: GPU clflush for non-coherent access (squashed)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180798/">https://patchwork.freedesktop.org/series/180798/</a></td></tr>
<tr><td><b>State:</b></td><td>failure</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb_BAT -&gt; xe-pw-180798v1_BAT</h1>
<h2>Summary</h2>
<p><strong>FAILURE</strong></p>
<p>Serious unknown changes coming with xe-pw-180798v1_BAT absolutely need to be<br />
  verified manually.</p>
<p>If you think the reported changes have nothing to do with the changes<br />
  introduced in xe-pw-180798v1_BAT, please notify your bug team (I915-ci-infra@lists.freedesktop.org) to allow them<br />
  to document this new failure mode, which will reduce false positives in CI.</p>
<h2>Participating hosts (14 -&gt; 14)</h2>
<p>No changes in participating hosts</p>
<h2>Possible new issues</h2>
<p>Here are the unknown changes that may have been introduced in xe-pw-180798v1_BAT:</p>
<h3>IGT changes</h3>
<h4>Possible regressions</h4>
<ul>
<li>
<p>igt@xe_live_ktest@xe_migrate:</p>
<ul>
<li>bat-ptl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-ptl-2/igt@xe_live_ktest@xe_migrate.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-ptl-2/igt@xe_live_ktest@xe_migrate.html">FAIL</a></li>
<li>bat-nvls-1:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-nvls-1/igt@xe_live_ktest@xe_migrate.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-nvls-1/igt@xe_live_ktest@xe_migrate.html">FAIL</a></li>
<li>bat-lnl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-lnl-2/igt@xe_live_ktest@xe_migrate.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-lnl-2/igt@xe_live_ktest@xe_migrate.html">FAIL</a></li>
<li>bat-nvls-2:         <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-nvls-2/igt@xe_live_ktest@xe_migrate.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-nvls-2/igt@xe_live_ktest@xe_migrate.html">FAIL</a></li>
<li>bat-wcl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-wcl-1/igt@xe_live_ktest@xe_migrate.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-wcl-1/igt@xe_live_ktest@xe_migrate.html">FAIL</a></li>
<li>bat-ptl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-ptl-1/igt@xe_live_ktest@xe_migrate.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-ptl-1/igt@xe_live_ktest@xe_migrate.html">FAIL</a></li>
<li>bat-wcl-2:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-wcl-2/igt@xe_live_ktest@xe_migrate.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-wcl-2/igt@xe_live_ktest@xe_migrate.html">FAIL</a></li>
<li>bat-lnl-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb/bat-lnl-1/igt@xe_live_ktest@xe_migrate.html">PASS</a> -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-lnl-1/igt@xe_live_ktest@xe_migrate.html">FAIL</a></li>
</ul>
</li>
<li>
<p>{igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit} (NEW):</p>
<ul>
<li>bat-adlp-7:         NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-adlp-7/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html">SKIP</a></li>
<li>bat-wcl-2:          NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-wcl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html">FAIL</a></li>
<li>bat-nvls-1:         NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-nvls-1/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html">FAIL</a></li>
<li>bat-lnl-2:          NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-lnl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html">FAIL</a></li>
<li>bat-nvls-2:         NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-nvls-2/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html">FAIL</a></li>
<li>bat-ptl-2:          NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-ptl-2/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html">FAIL</a></li>
<li>bat-wcl-1:          NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-wcl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html">FAIL</a></li>
<li>bat-ptl-1:          NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-ptl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html">FAIL</a></li>
<li>bat-lnl-1:          NOTRUN -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180798v1/bat-lnl-1/igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit.html">FAIL</a></li>
</ul>
</li>
</ul>
<h2>New tests</h2>
<p>New tests have been introduced between xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb_BAT and xe-pw-180798v1_BAT:</p>
<h3>New IGT tests (2)</h3>
<ul>
<li>
<p>igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_coherency_kunit:</p>
<ul>
<li>Statuses : 8 fail(s) 4 pass(s) 1 skip(s)</li>
<li>Exec time: [0.09, 1.16] s</li>
</ul>
</li>
<li>
<p>igt@xe_live_ktest@xe_migrate@xe_migrate_clflush_kunit:</p>
<ul>
<li>Statuses : 13 pass(s)</li>
<li>Exec time: [0.01, 0.46] s</li>
</ul>
</li>
</ul>
<p>{name}: This element is suppressed. This means it is ignored when computing<br />
          the status of the difference (SUCCESS, WARNING, or FAILURE).</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb -&gt; xe-pw-180798v1</li>
</ul>
<p>IGT_9230: 9230<br />
  xe-6316-29def772ad79de5bdbf715269a1635b9d67629cb: 29def772ad79de5bdbf715269a1635b9d67629cb<br />
  xe-pw-180798v1: 180798v1</p>

</body>
</html>

--===============7371482730353509669==--
