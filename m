Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 12538606A31A
	for <intel-xe@archiver.kernel.org>; Tue,  1 Dec 2026 09:42:10 +0000 (UTC)
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id CB78710E5AE;
	Tue,  1 Dec 2026 09:42:09 +0000 (UTC)
Received: from 8b00d9f022d5 (emeril.freedesktop.org [131.252.210.167])
 by gabe.freedesktop.org (Postfix) with ESMTPS id 5434910E19F;
 Tue,  1 Dec 2026 09:42:09 +0000 (UTC)
Content-Type: multipart/alternative;
 boundary="===============1986255724121331684=="
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
Subject: =?utf-8?q?=E2=9C=93_Xe=2ECI=2EBAT=3A_success_for_drm/i915/hdcp=3A_Call_drm?=
 =?utf-8?q?=5Fconnector=5Flist=5Fiter=5Fend=28=29_on_early_return?=
From: Patchwork <patchwork@emeril.freedesktop.org>
To: "Tzung-Bi Shih" <tzungbi@kernel.org>
Cc: intel-xe@lists.freedesktop.org
Date: Tue, 01 Dec 2026 09:42:09 -0000
Message-ID: <179611812933.17018.6297583947097661046@8b00d9f022d5>
X-Patchwork-Hint: ignore
References: <20261201085340.1471343-1-tzungbi@kernel.org>
In-Reply-To: <20261201085340.1471343-1-tzungbi@kernel.org>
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

--===============1986255724121331684==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

== Series Details ==

Series: drm/i915/hdcp: Call drm_connector_list_iter_end() on early return
URL   : https://patchwork.freedesktop.org/series/180143/
State : success

== Summary ==

CI Bug Log - changes from xe-6269-97aca5859161fed6c75c5838e43ccc45ae7cc3d5_BAT -> xe-pw-180143v1_BAT
====================================================

Summary
-------

  **SUCCESS**

  No regressions found.

  

Participating hosts (15 -> 15)
------------------------------

  No changes in participating hosts

Known issues
------------

  Here are the changes found in xe-pw-180143v1_BAT that come from known issues:

### IGT changes ###

#### Possible fixes ####

  * igt@core_hotunplug@unbind-rebind:
    - bat-bmg-1:          [ABORT][1] ([Intel XE#9841]) -> [PASS][2]
   [1]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-6269-97aca5859161fed6c75c5838e43ccc45ae7cc3d5/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html
   [2]: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180143v1/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html

  
  [Intel XE#9841]: https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841


Build changes
-------------

  * Linux: xe-6269-97aca5859161fed6c75c5838e43ccc45ae7cc3d5 -> xe-pw-180143v1

  IGT_9220: 9220
  xe-6269-97aca5859161fed6c75c5838e43ccc45ae7cc3d5: 97aca5859161fed6c75c5838e43ccc45ae7cc3d5
  xe-pw-180143v1: 180143v1

== Logs ==

For more details see: https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180143v1/index.html

--===============1986255724121331684==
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
<tr><td><b>Series:</b></td><td>drm/i915/hdcp: Call drm_connector_list_iter_end() on early return</td></tr>
<tr><td><b>URL:</b></td><td><a href="https://patchwork.freedesktop.org/series/180143/">https://patchwork.freedesktop.org/series/180143/</a></td></tr>
<tr><td><b>State:</b></td><td>success</td></tr>

    <tr><td><b>Details:</b></td><td><a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180143v1/index.html">https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180143v1/index.html</a></td></tr>

</table>


    <h1>CI Bug Log - changes from xe-6269-97aca5859161fed6c75c5838e43ccc45ae7cc3d5_BAT -&gt; xe-pw-180143v1_BAT</h1>
<h2>Summary</h2>
<p><strong>SUCCESS</strong></p>
<p>No regressions found.</p>
<h2>Participating hosts (15 -&gt; 15)</h2>
<p>No changes in participating hosts</p>
<h2>Known issues</h2>
<p>Here are the changes found in xe-pw-180143v1_BAT that come from known issues:</p>
<h3>IGT changes</h3>
<h4>Possible fixes</h4>
<ul>
<li>igt@core_hotunplug@unbind-rebind:<ul>
<li>bat-bmg-1:          <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-6269-97aca5859161fed6c75c5838e43ccc45ae7cc3d5/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html">ABORT</a> (<a href="https://gitlab.freedesktop.org/drm/xe/kernel/issues/9841">Intel XE#9841</a>) -&gt; <a href="https://intel-gfx-ci.01.org/tree/intel-xe/xe-pw-180143v1/bat-bmg-1/igt@core_hotunplug@unbind-rebind.html">PASS</a></li>
</ul>
</li>
</ul>
<h2>Build changes</h2>
<ul>
<li>Linux: xe-6269-97aca5859161fed6c75c5838e43ccc45ae7cc3d5 -&gt; xe-pw-180143v1</li>
</ul>
<p>IGT_9220: 9220<br />
  xe-6269-97aca5859161fed6c75c5838e43ccc45ae7cc3d5: 97aca5859161fed6c75c5838e43ccc45ae7cc3d5<br />
  xe-pw-180143v1: 180143v1</p>

</body>
</html>

--===============1986255724121331684==--
