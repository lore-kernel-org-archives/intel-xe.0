Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB9D3606A31A
	for <intel-xe@archiver.kernel.org>; Fri, 11 Dec 2026 04:39:23 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id A0AE510E119;
	Fri, 11 Dec 2026 04:39:23 +0000 (UTC)
Received: from d490b13fa482 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 53A5D10E119;
 Fri, 11 Dec 2026 04:39:22 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============5186242533167987087=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/xe=3A_Fix_issues_found_?=
 =?utf-8?q?by_syzkaller_in_VM_bind?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Baoli Zhang" <baoli.zhang@linux.intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Fri, 11 Dec 2026 04:39:22 -0000
Message-ID: <179696396233.5649.6407843893946003085@d490b13fa482>
X-Patchwork-Hint: ignore
References: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
In-Reply-To: <20261211032536.115470-1-baoli.zhang@linux.intel.com>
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

--===============5186242533167987087==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/xe: Fix issues found by syzkaller in VM bind
URL   : https://patchwork.freedesktop.org/series/181199/
State : success

== Summary ==

CI Bug Log - changes from xe-6343-c5f4a9fa08351927e96d0fcdec14176891935475_BAT -> xe-pw-181199v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6343-c5f4a9fa08351927e96d0fcdec14176891935475 -> xe-pw-181199v1

  IGT_9235: 9235
  xe-6343-c5f4a9fa08351927e96d0fcdec14176891935475: c5f4a9fa08351927e96d0fcdec14176891935475
  xe-pw-181199v1: 181199v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181199v1/index.html

--===============5186242533167987087==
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
<tr><td><b>Series:</b></td><td>drm/xe: Fix issues found by syzkaller in VM bind</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181199/">https://patchwork.freedesktop.org/series/181199/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181199v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181199v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6343-c5f4a9fa08351927e96d0fcdec14176891935475_BAT -&gt; xe-pw-181199v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6343-c5f4a9fa08351927e96d0fcdec14176891935475 -&gt; xe-pw-181199v1</li>
</ul>
<p>IGT_9235: 9235<br />
  xe-6343-c5f4a9fa08351927e96d0fcdec14176891935475: c5f4a9fa08351927e96d0fcdec14176891935475<br />
  xe-pw-181199v1: 181199v1</p>

</body>
</html>

--===============5186242533167987087==--
