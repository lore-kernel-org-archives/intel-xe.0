Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 771CB606A337
	for <intel-xe@archiver.kernel.org>; Tue, 22 Dec 2026 15:12:49 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 393DA10E843;
	Tue, 22 Dec 2026 15:12:49 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id BD02C10E843;
 Tue, 22 Dec 2026 15:12:47 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============9079750584002539348=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/i915/psr=3A_Fix_full_up?=
 =?utf-8?q?date_area_with_panel_fitting_=28rev2=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: =?utf-8?q?Jouni_H=C3=B6gander?= <jouni.hogander@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 22 Dec 2026 15:12:47 -0000
Message-ID: <179795236776.49273.5978483895582990411@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <20261222141658.2229883-1-jouni.hogander@intel.com>
In-Reply-To: <20261222141658.2229883-1-jouni.hogander@intel.com>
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

--===============9079750584002539348==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/psr: Fix full update area with panel fitting (rev2)
URL   : https://patchwork.freedesktop.org/series/181207/
State : success

== Summary ==

CI Bug Log - changes from xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b_BAT -> xe-pw-181207v2_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts

New tests
---------

  New tests have been introduced between xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b_BAT and xe-pw-181207v2_BAT:

### New IGT tests (11) ###

  * igt@xe_query@multigpu-query-config:
    - Statuses : 1 pass(s)
    - Exec time: [0.04] s

  * igt@xe_query@multigpu-query-cs-cycles:
    - Statuses : 1 pass(s)
    - Exec time: [0.08] s

  * igt@xe_query@multigpu-query-engines:
    - Statuses : 1 pass(s)
    - Exec time: [0.04] s

  * igt@xe_query@multigpu-query-gt-list:
    - Statuses : 1 pass(s)
    - Exec time: [0.05] s

  * igt@xe_query@multigpu-query-hwconfig:
    - Statuses : 1 pass(s)
    - Exec time: [0.06] s

  * igt@xe_query@multigpu-query-invalid-cs-cycles:
    - Statuses : 1 pass(s)
    - Exec time: [0.05] s

  * igt@xe_query@multigpu-query-invalid-extension:
    - Statuses : 1 pass(s)
    - Exec time: [0.05] s

  * igt@xe_query@multigpu-query-invalid-query:
    - Statuses : 1 pass(s)
    - Exec time: [0.06] s

  * igt@xe_query@multigpu-query-invalid-size:
    - Statuses : 1 pass(s)
    - Exec time: [0.05] s

  * igt@xe_query@multigpu-query-mem-usage:
    - Statuses : 1 pass(s)
    - Exec time: [0.04] s

  * igt@xe_query@multigpu-query-topology:
    - Statuses : 1 pass(s)
    - Exec time: [0.05] s

  


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b -> xe-pw-181207v2

  IGT_9260: 9260
  xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b: ffab2645526f3da8ceadfe6d7bc43830411fce2b
  xe-pw-181207v2: 181207v2

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181207v2/index.html

--===============9079750584002539348==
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
<tr><td><b>Series:</b></td><td>drm/i915/psr: Fix full update area with panel fitting (rev2)</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181207/">https://patchwork.freedesktop.org/series/181207/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181207v2/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181207v2/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b_BAT -&gt; xe-pw-181207v2_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>New tests</h2>
<p>New tests have been introduced between xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b_BAT and xe-pw-181207v2_BAT:</p>
<h3>New IGT tests (11)</h3>
<ul>
<li>
<p>igt@xe_query@multigpu-query-config:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.04] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-cs-cycles:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.08] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-engines:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.04] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-gt-list:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.05] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-hwconfig:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.06] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-invalid-cs-cycles:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.05] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-invalid-extension:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.05] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-invalid-query:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.06] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-invalid-size:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.05] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-mem-usage:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.04] s</li>
</ul>
</li>
<li>
<p>igt@xe_query@multigpu-query-topology:</p>
<ul>
<li>Statuses : 1 pass(s)</li>
<li>Exec time: [0.05] s</li>
</ul>
</li>
</ul>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b -&gt; xe-pw-181207v2</li>
</ul>
<p>IGT_9260: 9260<br />
  xe-6435-ffab2645526f3da8ceadfe6d7bc43830411fce2b: ffab2645526f3da8ceadfe6d7bc43830411fce2b<br />
  xe-pw-181207v2: 181207v2</p>

</body>
</html>

--===============9079750584002539348==--
