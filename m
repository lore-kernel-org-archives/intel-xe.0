Received: from gabe.freedesktop.org (gabe.freedesktop.org [131.252.210.177])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 58548606A31D
	for <intel-xe@archiver.kernel.org>; Mon,  7 Dec 2026 13:52:23 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=k9jJiuye
Received: from gabe.freedesktop.org (localhost [127.0.0.1])
	by gabe.freedesktop.org (Postfix) with ESMTP id 1C50910F31A;
	Mon,  7 Dec 2026 13:52:18 +0000 (UTC)
Received: from mail-qt1-f171.google.com (mail-qt1-f171.google.com
 [209.85.160.171])
 by gabe.freedesktop.org (Postfix) with ESMTPS id B355910E3D8
 for <intel-xe@lists.freedesktop.org>; Sun,  6 Dec 2026 15:13:55 +0000 (UTC)
Received: by mail-qt1-f171.google.com with SMTP id
 d75a77b69052e-53644ab1f7bso23139741cf.3
 for <intel-xe@lists.freedesktop.org>; Sun, 06 Dec 2026 07:13:55 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796570035; cv=none;
 d=google.com; s=arc-20260327;
 b=eO3vyC7zAoQ5s9MbA2944n98uT5ICFDkQT8HO4+nK7Hxl1F9SfwcfxXFT7TYSs8E9P
 F/qRoUPf9Ij5GWMykpDKOsPkvj0C1e/tmQTmfsoiMA04ccwFC/N+FfDxbHn2JoZLHpVG
 smkziYH5hk3+i7wXoP7ZT/nz5LoFeSRN8oDxxT5CtlfRLIdbkIchvSUdH9VYTdCQHqpu
 +DgTGGxzSoJ39giW08EkUfpqs83LQPbrai1S+Ek3zBvA+DYwEFS6QSM+RamMLnAFFQ8c
 VxLAc9oOSqkzOLiCABg+DfmOZBHD4rYUNHcP22+G1mB2gs3rxPEtoWMCJnkTGbHu5uGy
 Acqg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com;
 s=arc-20260327; 
 h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
 bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
 fh=YxYRB+AyzrGU5WzKIIZGECF7vGAdfamzC0a2wMoy6Do=;
 b=O2K8xY0jOrlSzfzACyZV7W8b0uob1zHxushyt8u1ORMfLlEqizQ3d+v5wpcWTo1lRE
 DsioASQHmoEfOsipVojFLOJ7yFU79NKL3+r115uzy77IRVhaZetjjelXn8q7gIbQC/O1
 7kTfmHN4LfBJCIj/9AlB85fU4HYMuRJ9MIt6Hl+i6T51AcmYi5f6eW1Z0nsPpuw9zWRX
 VXMfJKh+6gWyWcFoTIsQgLSpn4fnjHu5Ni7m7fFC+oBop8gqWDQyQWhznxPgZAjmLAMs
 ojG4w/tzrF6g2JqSCLH6m9UdcaBF33xhd0PxVZwFJV+eWF3IerNH8+8qvhT5e5ShvKd/
 +0xQ==; darn=lists.freedesktop.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20260707; t=1796570035; x=1797174835; darn=lists.freedesktop.org;
 h=content-type:cc:to:subject:message-id:date:from:mime-version:from
 :to:cc:subject:date:message-id:reply-to:content-type;
 bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
 b=k9jJiuyeMiOX+Q4+by8Di9qqA9B3JStymJH7OdoW84/8xMI7LEogdYUhYxOzya1fC1
 8/JqxXLiTsGO3kVNhm/o3ULCIHdc+BOQgMugfj5eZQqg3tFlCqzJWh1/Q1iyfcQtn7gp
 vSuIY18sPYK/coYvj35cgwys+M7zDU77On8ldKC6JUaIEbyXfbPHq+zVls7AR1U4DIH1
 EHAQDcfi4fVNIH1XJgKsAeBqnK3rMX1PU4NlaLSn4k7utp70DZme4Go0AV64QyGCacOu
 qNWlV/PZ4dc0cr+r92EVBGzoOz84NNcj4vdhj8wXWwSNeTmZtbMFGx0aAmpyPaOeGE6f
 Nqiw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796570035; x=1797174835;
 h=content-type:cc:to:subject:message-id:date:from:mime-version
 :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to:content-type;
 bh=/ngCU5xOLNM8XayBuA0kaY8+07eKPo1JVYUhZcXy4sI=;
 b=PdmC4XGdKJ+UnwPtdmbvZ23KUmWO51pTbXbIQmVuoOcO71oYvuZ8CVqcVJ5nrJ2ykH
 LTR7CQTQjlp3/CiChhdKqndOUTO6JqP2/hb+hTaYi724O+7tPa1RPbFPDmfQTaPWOP1R
 EB853/Al+BUPTr8ZKOlsBYnXDOk/t0c7ZAYa4ns3aacvRL+2p8KqSX0jOtb+Hsxw017g
 F0x/IT7kS4sjU9+loxtl3t96APfa7rqlAwQLFQ5WKXiN9PCkiPC5FykxL5sQ3iAHGzJu
 WYjrt2DbjlAuA1kS8a+VdfWDMFmeyI2O6n+xJTjzfbVc2c1zgwaSzkxSNiwFLdc4Irfq
 rZwA==
X-Forwarded-Encrypted: i=1;
 AL+hErH7H+DSMbPi9lmjdirdtrI4H26eTfotpDKTLskW2dxARx1zPRmBeMjPbx72H8PTamW41JM+MRtMdg==@lists.freedesktop.org
X-Gm-Message-State: APuU4Z9iSGuDrEzPh12Ce+wzo1blnEw0D9olWw0FusRDhX3Yodeuc7/+
 BEmHQfkhQWik8V0DxZSBTo6uc/lzqD+escG47a+f2nIF6VuURNff00gzCSog1cc9oCG4RsSSuQ3
 jC7o3Ufnt4pVTXcGvV76U+OF77cIrq/0=
X-Gm-Gg: AZFdTZd98WoMEJHBiONr5S04HhyDvkkbtLrvQMN4hrrpqz7cFl/I2isrgENd39CgopL
 ChKTBFzE4xd8E3ryim/CT1C4oFOBNWPeN1YADdLv0Z8v/PEjB7LIob26rtID95dyQ5599vTAwfM
 M93uOq7SHCnGJR/MpbRykIROP1Y/dVlcnQnQJxzI4fzlukh8LKtgidOuXiIyihYe/iHPXQlIqFX
 1lzKy2aZfEQXxiuiflwcaKWlDlshRgGImxG/9m9SDFaVS52zvGAm82jr3gQ5chmVUKWQIHKsB7t
 iCxv33J7FwYBsuDvOkPYeFxggtHQZHBos5kzzTkeK/dtUwpUkwyb641KIqkj2tvBYkXrWcZp5AR
 ZgvdLXeoGQUmO/6LpqQ3UXcAMJmxzegdfSuntfdwNGDUpOi+PbPgSfsM48kNDetHToIIda5Zs09
 lGPQh9AEo+wN1jwmlukQ==
X-Received: by 2002:a05:622a:5e0c:b0:533:972d:ff91 with SMTP id
 d75a77b69052e-55e3895bf9emr113567881cf.26.1796570034554; Sun, 06 Dec 2026
 07:13:54 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
From: ukw2d <kromerx@gmail.com>
Date: Sun, 6 Dec 2026 18:13:43 +0300
X-Gm-Features: Aa3M54oYmKV12ZkKTBR-4FxY1wUHTsbvLfUWhq6rnsmUeYFio1z8WHkrrqL-ULY
Message-ID: <CA+hdmUN2TB8N2aOyZ7fk-q58ON79+W=k6zFkOpg0mHWsM6DNKg@mail.gmail.com>
Subject: Re: [PATCH v6 3/3] drm/xe: Implement Wa_22016122933
To: talesam@gmail.com
Cc: matthew.brost@intel.com, thomas.hellstrom@linux.intel.com, 
 rodrigo.vivi@intel.com, daniele.ceraolospurio@intel.com, 
 jani.nikula@intel.com, julia.filipchuk@intel.com, stuart.summers@intel.com, 
 Navon John Lukose <navonjohnlukose@gmail.com>, intel-xe@lists.freedesktop.org, 
 dri-devel@lists.freedesktop.org, regressions@lists.linux.dev, 
 stable@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
X-Mailman-Approved-At: Mon, 07 Dec 2026 13:52:16 +0000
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
X-Spam-Status: No, score=0.0 required=3.0 tests=BAYES_00,DKIM_SIGNED,
	DKIM_VALID,DKIM_VALID_AU,FREEMAIL_FORGED_FROMDOMAIN,FREEMAIL_FROM,
	HEADER_FROM_DIFFERENT_DOMAINS,LOTS_OF_MONEY,MAILING_LIST_MULTI,
	SPF_HELO_NONE,SPF_PASS autolearn=no autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

Hi Tales,

This patch makes every s2idle resume on my Arrow Lake laptop (Arc Pro
130T/140T, 8086:7d51, GuC 70.53.0) about 2.1 s slower. The time is
spent in xe_guc_ads_populate() for the media GT, which per the
function_graph tracer takes ~2.08 s on each resume:

  $ 2075722 us } /* xe_guc_ads_populate [xe] */
  $ 2096977 us } /* xe_guc_upload [xe] */
  $ 2145782 us } /* xe_gt_resume [xe] */

None of the functions it calls takes 50 ms or more, so it looks like the
memset/fill of the ADS through the new uncached CPU mapping, not a wait
on the hardware.

xe pci_pm_resume, vanilla kernels, 3 resumes each:

  v7.3 311-314 ms
  v7.3.7 2420-2432 ms
  v7.3.7 + revert c760e6b0cb7c 315-325 ms

The stable backport (c760e6b0cb7c) is in 7.3.y since v7.3.4, so stable
users see this too.

Your commit message says a CPU-WC mapping was equally effective against
the stale G2H reads. That might avoid the slow ADS writes. I'm happy to
test patches on this machine.

Details, logs and trace:
https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921

#regzbot introduced: d5b0bf3f37f1
#regzbot title: drm/xe: s2idle resume ~2.1 s slower on ARL since
Wa_22016122933 (uncached ADS)
#regzbot link: https://gitlab.freedesktop.org/drm/xe/kernel/-/work_items/9921

Thanks, Vlad
