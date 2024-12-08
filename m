Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4FABAE7717D
	for <grub-devel@archiver.kernel.org>; Sun,  8 Dec 2024 02:42:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tK7FN-0005Gv-77; Sat, 07 Dec 2024 21:42:13 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7FL-0005Gn-RY
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:42:11 -0500
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7FK-0006fW-DU
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:42:11 -0500
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-434acf1f9abso31875815e9.2
 for <grub-devel@gnu.org>; Sat, 07 Dec 2024 18:42:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1733625729; x=1734230529; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=UjjXdZe9mRqwgi9ElSp6pgTGgHBkmwutr4+vVApUO1I=;
 b=GUK3y3N2/sMtqamq1CDpVHUrwwK4w+IQJtnqJZ3UgRJCZvZk3bW3ac+bBV9wGTDYXV
 kzaO7CrbRWDekiBKKfWrpoeVWO/rJN+adVOWMLeDOcl58pMAsp9FA3UahDZVMyVGxFH8
 HK9HHlNC8IMfv2Lw3e+pWru19kxfFXR0fYCHC/ZkaO/J6NK6Hgez8HzTAhlX1BWKNRZc
 QehZhr6zHmy+tAHjxfL9janB+U+lCWPXsQUzvdIN9mZGH/4Q3qA+sK1kHdhN1HLsDkBu
 N5t+kjBRlsIclqttj7DoUhT94H0gDhBsZOqPJXiKVXBWPcHauLAOXHpwZbZy/ffUJs3r
 AcxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1733625729; x=1734230529;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=UjjXdZe9mRqwgi9ElSp6pgTGgHBkmwutr4+vVApUO1I=;
 b=n1TIxXx117bmfDaTSV2bixcBs64NCh8U2xtQlt/3kZJBIKj5FASs665Imv/Jluz6y2
 DmbFiSuW4JRDlUX0gEhuSpd8xx8HUgEz0FS5z8We/c4M3byb/rZgeZp4cCovQ+QhtwK9
 uymkH7WipIn/4+CyoAKDIcg+ffvVWwLrxLoWCNE2fBBTBCD4e1RdKueSFZTM4t89Km+y
 /dXEpXaqKcS8wAiVMnD+Zb7QHcV8D0ozEtqAg7zJ5bjB7RFnP0vN3QPQ+3GLZ/OB5Wew
 To88/b6it8GDrKowZuS9qT0iY+BwkkFPGNXG1e7ApDCB4FZn8H5N463tVeySTdODw5dk
 EGXg==
X-Forwarded-Encrypted: i=1;
 AJvYcCU8MAhA1NGiq2zUHIMksV/2vzIN6E/AtdEYlheasgEU6ZSBy+yRF+Gc2ECS+4HGlwF5z7bufSVJpKIn@gnu.org
X-Gm-Message-State: AOJu0YxQ2geJ0k70jBaP2NtPQapa6/8Iq+IhOvyJv7X2ZRC217EeZzJ/
 elotFIBiFW+RL9yMt2alD7k+ZmdWZnlel3V2hlrKWilwpeFD+z2Fdgps05TIwTX4Mn03Zr8t4Qo
 uBCSD41jxBtMASh48djTsmr2M1W0=
X-Gm-Gg: ASbGncsQy2RbFasILXXwBi+8xL5GFWFHUE4rYMIVzCFxNqqPIlZfQZvJUQTOxQrcKjZ
 yXNG013JxxuxcV587styp3yFDKm/vKw8AoOFpkiwlfmkFTY0UJ2jUi0trd8VgsQ==
X-Google-Smtp-Source: AGHT+IHQvbDteGhwpcQjzbb3J5WMcAYeav8TLerH+wAl/PF3hWNL33Mv6krfnwOEaNe47tDH0nDJPrFAbjuNgHK275c=
X-Received: by 2002:a05:600c:4f81:b0:434:9efd:26b0 with SMTP id
 5b1f17b1804b1-434ddeb43fcmr65854265e9.13.1733625728746; Sat, 07 Dec 2024
 18:42:08 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 7 Dec 2024 21:41:57 -0500
Message-ID: <CAOCpoWcvEjBGLfN46O1ryKNuxa7Hzpsgh2GgV=RayeLy4ap6KQ@mail.gmail.com>
Subject: [PATCH 6/6 v12] lvm: Add support for cachevol lv
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000bc5e6d0628b931a0"
Received-SPF: pass client-ip=2a00:1450:4864:20::32c;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x32c.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000bc5e6d0628b931a0
Content-Type: text/plain; charset="UTF-8"

Mark cachevol lv's as ignored features, which is true
only if they are configured as "writethrough". This patch
does not let grub boot from "writeback" cache-enabled lv's

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
---
 grub-core/disk/lvm.c | 2 ++
 1 file changed, 2 insertions(+)

diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
index abb5b12ae..02e359827 100644
--- a/grub-core/disk/lvm.c
+++ b/grub-core/disk/lvm.c
@@ -811,6 +811,8 @@ grub_lvm_detect (grub_disk_t disk,
            */
           else if (grub_strncmp (p, "cache\"",
                    sizeof ("cache\"") - 1) == 0
+                   || grub_strncmp (p, "cache+CACHE_USES_CACHEVOL\"",
+                   sizeof ("cache+CACHE_USES_CACHEVOL\"") - 1) == 0
                    || grub_strncmp (p, "integrity\"",
                    sizeof ("integrity\"") - 1) == 0)
             {
-- 
2.39.5

--000000000000bc5e6d0628b931a0
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0006-lvm-Add-support-for-cachevol-lv.patch"
Content-Disposition: attachment; 
	filename="0006-lvm-Add-support-for-cachevol-lv.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m4ezwkue0>
X-Attachment-Id: f_m4ezwkue0

RnJvbSAyODZhMmVjYTViNjllNzcwNjgyYjc2MmIxZDg5NTczNGExMjRlMjIyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IE1vbiwgMTEgTm92IDIwMjQgMTM6MTg6MzkgLTA1MDAKU3ViamVjdDogW1BBVENI
IDYvNl0gbHZtOiBBZGQgc3VwcG9ydCBmb3IgY2FjaGV2b2wgbHYKCk1hcmsgY2FjaGV2b2wgbHYn
cyBhcyBpZ25vcmVkIGZlYXR1cmVzLCB3aGljaCBpcyB0cnVlCm9ubHkgaWYgdGhleSBhcmUgY29u
ZmlndXJlZCBhcyAid3JpdGV0aHJvdWdoIi4gVGhpcyBwYXRjaApkb2VzIG5vdCBsZXQgZ3J1YiBi
b290IGZyb20gIndyaXRlYmFjayIgY2FjaGUtZW5hYmxlZCBsdidzCgpTaWduZWQtb2ZmLWJ5OiBQ
YXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBEYW5p
ZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2x2
bS5jIHwgMiArKwogMSBmaWxlIGNoYW5nZWQsIDIgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBh
L2dydWItY29yZS9kaXNrL2x2bS5jIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKaW5kZXggYWJiNWIx
MmFlLi4wMmUzNTk4MjcgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9kaXNrL2x2bS5jCisrKyBiL2dy
dWItY29yZS9kaXNrL2x2bS5jCkBAIC04MTEsNiArODExLDggQEAgZ3J1Yl9sdm1fZGV0ZWN0IChn
cnViX2Rpc2tfdCBkaXNrLAogCQkgICAqLwogCQkgIGVsc2UgaWYgKGdydWJfc3RybmNtcCAocCwg
ImNhY2hlXCIiLAogCQkJCSAgIHNpemVvZiAoImNhY2hlXCIiKSAtIDEpID09IDAKKwkJCQkgICB8
fCBncnViX3N0cm5jbXAgKHAsICJjYWNoZStDQUNIRV9VU0VTX0NBQ0hFVk9MXCIiLAorCQkJCSAg
IHNpemVvZiAoImNhY2hlK0NBQ0hFX1VTRVNfQ0FDSEVWT0xcIiIpIC0gMSkgPT0gMAogCQkJCSAg
IHx8IGdydWJfc3RybmNtcCAocCwgImludGVncml0eVwiIiwKIAkJCQkgICBzaXplb2YgKCJpbnRl
Z3JpdHlcIiIpIC0gMSkgPT0gMCkKIAkJICAgIHsKLS0gCjIuMzkuNQoK
--000000000000bc5e6d0628b931a0
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000bc5e6d0628b931a0--

