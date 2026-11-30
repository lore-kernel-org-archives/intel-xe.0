Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3984F606A339
	for <intel-xe@archiver.kernel.org>; Mon, 30 Nov 2026 14:39:22 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id EFFA710F0EC;
	Mon, 30 Nov 2026 14:39:21 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 2549B10F12C;
 Mon, 30 Nov 2026 14:39:21 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============9013611188539117118=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_mm/hmm=3A_fix_premature_-EB?=
 =?utf-8?q?USY_in_hmm=5Frange=5Ffault=5Funlocked=5Ftimeout=28=29?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Nitin Gote" <nitin.r.gote@intel.com>
Cc: intel-xe@lists.freedesktop.org
Date: Mon, 30 Nov 2026 14:39:21 -0000
Message-ID: <179604956114.11305.8210978750065785520@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261130143148.2164561-2-nitin.r.gote@intel.com>
In-Reply-To: <20261130143148.2164561-2-nitin.r.gote@intel.com>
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

--===============9013611188539117118==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()
URL   : https://patchwork.freedesktop.org/series/180014/
State : success

== Summary ==

CI Bug Log - changes from xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0_BAT -> xe-pw-180014v1_BAT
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

  * IGT: IGT_9213 -> IGT_9216
  * Linux: xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0 -> xe-pw-180014v1

  IGT_9213: 9213
  IGT_9216: 9216
  xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0: 0b5346358f32a8db281b9cb68e953dda79c9c1b0
  xe-pw-180014v1: 180014v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180014v1/index.html

--===============9013611188539117118==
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
<tr><td><b>Series:</b></td><td>mm/hmm: fix premature -EBUSY in hmm_range_fault_unlocked_timeout()</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180014/">https://patchwork.freedesktop.org/series/180014/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180014v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180014v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0_BAT -&gt; xe-pw-180014v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Changes</h2>
<p>No changes found</p>
<h2>Build changes</h2>
<ul>
<li>IGT: IGT_9213 -&gt; IGT_9216</li>
<li>Linux: xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0 -&gt; xe-pw-180014v1</li>
</ul>
<p>IGT_9213: 9213<br />
  IGT_9216: 9216<br />
  xe-6260-0b5346358f32a8db281b9cb68e953dda79c9c1b0: 0b5346358f32a8db281b9cb68e953dda79c9c1b0<br />
  xe-pw-180014v1: 180014v1</p>

</body>
</html>

--===============9013611188539117118==--
