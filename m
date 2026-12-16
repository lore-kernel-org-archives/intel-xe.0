Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD08B606A33A
	for <intel-xe@archiver.kernel.org>; Wed, 16 Dec 2026 20:39:10 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 913B210EECE;
	Wed, 16 Dec 2026 20:39:10 +0000 (UTC)
Received: from 4e37c511c3a2 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 509BD10EECA;
 Wed, 16 Dec 2026 20:39:09 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============7368550120022717237=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_gpu/buddy=3A_find_range-bia?=
 =?utf-8?q?sed_blocks_in_the_free_trees?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "William Palacek" <william.palacek@amd.com>
Cc: intel-xe@lists.freedesktop.org
Date: Wed, 16 Dec 2026 20:39:09 -0000
Message-ID: <179745354932.15187.667556727759962900@4e37c511c3a2>
X-Patchwork-Hint: ignore
References: <cover.1797446027.git.William.Palacek@amd.com>
In-Reply-To: <cover.1797446027.git.William.Palacek@amd.com>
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

--===============7368550120022717237==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: gpu/buddy: find range-biased blocks in the free trees
URL   : https://patchwork.freedesktop.org/series/181880/
State : success

== Summary ==

CI Bug Log - changes from xe-6392-47af0a7c096b96f8c99eadb2ca15a8e03447a562_BAT -> xe-pw-181880v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (0 -> 0)
------------------------------

  No changes in participating hosts


Changes
-------

  No changes found


Build changes
-------------

  * Linux: xe-6392-47af0a7c096b96f8c99eadb2ca15a8e03447a562 -> xe-pw-181880v1

  IGT_9248: 9248
  xe-6392-47af0a7c096b96f8c99eadb2ca15a8e03447a562: 47af0a7c096b96f8c99eadb2ca15a8e03447a562
  xe-pw-181880v1: 181880v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181880v1/index.html

--===============7368550120022717237==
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
<tr><td><b>Series:</b></td><td>gpu/buddy: find range-biased blocks in the free trees</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/181880/">https://patchwork.freedesktop.org/series/181880/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181880v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-181880v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6392-47af0a7c096b96f8c99eadb2ca15a8e03447a562_BAT -&gt; xe-pw-181880v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (0 -&gt; 0)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6392-47af0a7c096b96f8c99eadb2ca15a8e03447a562 -&gt; xe-pw-181880v1</li>
</ul>
<p>IGT_9248: 9248<br />
  xe-6392-47af0a7c096b96f8c99eadb2ca15a8e03447a562: 47af0a7c096b96f8c99eadb2ca15a8e03447a562<br />
  xe-pw-181880v1: 181880v1</p>

</body>
</html>

--===============7368550120022717237==--
