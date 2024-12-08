Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 14E0AE7717D
	for <grub-devel@archiver.kernel.org>; Sun,  8 Dec 2024 02:38:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tK7BX-0003zO-LB; Sat, 07 Dec 2024 21:38:15 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7BV-0003z7-G5
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:38:14 -0500
Received: from mail-wm1-x32b.google.com ([2a00:1450:4864:20::32b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tK7BT-0006Dz-UI
 for grub-devel@gnu.org; Sat, 07 Dec 2024 21:38:13 -0500
Received: by mail-wm1-x32b.google.com with SMTP id
 5b1f17b1804b1-434a852bb6eso31845895e9.3
 for <grub-devel@gnu.org>; Sat, 07 Dec 2024 18:38:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1733625490; x=1734230290; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=a/AbVrJBW5LALTckwmhU26v6v2XZRKTXyfN0MSSxaRQ=;
 b=ApBg2zcqgCOLZcGemu621g1mKExJdDp1FVwizjbOCNgKA0u5zUc16JED2LsGINin+1
 C7XEoymP1sXh9YAnVgEgMekv6Zm7PVDCYqwfkTmvq6avtPD48+aJWCedVgRNVjvqPl0r
 Qc66OrM4uDOVaw4HuYkTGvMSQvSh4QTACwNDJsBkxpyUYSDSDfb6K9MkjkV8fJQmzNDE
 OPC5lsOsMaKLWlSBAhgApkvkDzgrE9LcI48/nqNo+F+ayG7WSGBfU/d9oB0Wz3KrSbUs
 slyEq9GcTowWGPjsIjtUqFAXo5Y3rLRk+RDoB0WoqGJJsFY+/tvBlOfKSxRgYLo1K5Vi
 vk4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1733625490; x=1734230290;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=a/AbVrJBW5LALTckwmhU26v6v2XZRKTXyfN0MSSxaRQ=;
 b=QiQQSnVB5DoEWg+Kb1ALgkFmHBpzwRhWGojVlqQnnWSAm/fhTBOZaDllpqaQbqURI/
 BjP4874gN/lcKpbKRr+QyX7iMyI4y3QG53e+KSxc78LHGel82Jch/KtvVT2Wj2K9T7VI
 76r79QAOHv/grx5Xq9XRHSnYVOVopH1Rrd8whAE7WrzV7ONc42TtuCTIrO0Y2TCovAiL
 Ih/RprYYkg/Z3iEX0byVyI9wx/ykNyHf3MDF80BH1wuMmqSrXOkEFWPCGx/UrKaoCyy5
 +sW5K2E7Ha0ZxT7qNE/lzjMFxmdnhkuUwbmD6QrnLIJrEH9Du5eERy0OW+hHd0XbCL5I
 AbGA==
X-Forwarded-Encrypted: i=1;
 AJvYcCVtLwFcaHxXxGVrgBYbfNiWf5dkIcpJ568+C9jr+0km+5RSee5uFn42uP3b4sjqxxQ0DKwxELhOcnQH@gnu.org
X-Gm-Message-State: AOJu0YyJ/Uj8hu0fArWbYDl7bl/DCxeu6HDoPMWRTsijIgIDfH6w5FEY
 YKBMnJo6eIUoYhqOCU4zvTLxJz/rxUf03cZDI1t3k/Q7FYxCewqWq9m1IjinHl9or9sIIeS9Ys3
 y12q2Qvh073UUOgZIyoLMpINYSe4=
X-Gm-Gg: ASbGncsY29asCcEoAqHKndEdkQT/zI5qXS1he0zAW1dsXTI3K+FkqZkXKSQyKYvWW/w
 vbGJspWtpDDic5Da8o8Xps4+8COjJV4pvABcBsY7K01mtR0lIPbR6lL+z6wedvg==
X-Google-Smtp-Source: AGHT+IFMfaPgUfmpIgIzJz69M2lMy2nK4vfftK61hhzYI7h+H+AxPSrtgeYkQzuKb/iFDF6j83Y2r2fMk/GiTixCYyw=
X-Received: by 2002:a05:600c:4f87:b0:434:a7e3:db50 with SMTP id
 5b1f17b1804b1-434dded6701mr57031705e9.21.1733625490301; Sat, 07 Dec 2024
 18:38:10 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 7 Dec 2024 21:37:59 -0500
Message-ID: <CAOCpoWdWpJH4tLd7dxQ1UHPbEQpL-ijcthD9E=UnOZa7exaQFA@mail.gmail.com>
Subject: [PATCH 3/6 v12] lvm: Match all lvm segments before validation
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000860c300628b92337"
Received-SPF: pass client-ip=2a00:1450:4864:20::32b;
 envelope-from=simonpatp@gmail.com; helo=mail-wm1-x32b.google.com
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

--000000000000860c300628b92337
Content-Type: text/plain; charset="UTF-8"

pv matching must be completely finished before validating a
volume, otherwise referenced raid stripes may not have pv
data applied yet

This change is required for integrity & cachevol support

Signed-off-by: Patrick Plenefisch <simonpatp@gmail.com>
---
 grub-core/disk/diskfilter.c | 6 ++++--
 1 file changed, 4 insertions(+), 2 deletions(-)

diff --git a/grub-core/disk/diskfilter.c b/grub-core/disk/diskfilter.c
index 606195c26..801b24985 100644
--- a/grub-core/disk/diskfilter.c
+++ b/grub-core/disk/diskfilter.c
@@ -979,8 +979,6 @@ grub_diskfilter_vg_register (struct grub_diskfilter_vg *vg)

   for (lv = vg->lvs; lv; lv = lv->next)
     {
-      grub_err_t err;
-
       /* RAID 1 and single-disk RAID 0 don't use a chunksize but code
          assumes one so set one. */
       for (i = 0; i < lv->segment_count; i++)
@@ -992,6 +990,10 @@ grub_diskfilter_vg_register (struct grub_diskfilter_vg *vg)
           && lv->segments[i].stripe_size == 0)
         lv->segments[i].stripe_size = 64;
     }
+    }
+  for (lv = vg->lvs; lv; lv = lv->next)
+    {
+      grub_err_t err;

       err = validate_lv(lv);
       if (err)
-- 
2.39.5

--000000000000860c300628b92337
Content-Type: text/x-patch; charset="US-ASCII"; 
	name="0003-lvm-Match-all-lvm-segments-before-validation.patch"
Content-Disposition: attachment; 
	filename="0003-lvm-Match-all-lvm-segments-before-validation.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_m4eztly40>
X-Attachment-Id: f_m4eztly40

RnJvbSBmZjkzNTQ2M2JjNjg0N2E0ZjI4NmQ3MGM3MDU0ZDIxYjVmMGE0NTdmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBQYXRyaWNrIFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5j
b20+CkRhdGU6IFNhdCwgNyBEZWMgMjAyNCAyMToxMzo1NiAtMDUwMApTdWJqZWN0OiBbUEFUQ0gg
My82XSBsdm06IE1hdGNoIGFsbCBsdm0gc2VnbWVudHMgYmVmb3JlIHZhbGlkYXRpb24KCnB2IG1h
dGNoaW5nIG11c3QgYmUgY29tcGxldGVseSBmaW5pc2hlZCBiZWZvcmUgdmFsaWRhdGluZyBhCnZv
bHVtZSwgb3RoZXJ3aXNlIHJlZmVyZW5jZWQgcmFpZCBzdHJpcGVzIG1heSBub3QgaGF2ZSBwdgpk
YXRhIGFwcGxpZWQgeWV0CgpUaGlzIGNoYW5nZSBpcyByZXF1aXJlZCBmb3IgaW50ZWdyaXR5ICYg
Y2FjaGV2b2wgc3VwcG9ydAoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBQbGVuZWZpc2NoIDxzaW1v
bnBhdHBAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyB8IDYgKysr
Ky0tCiAxIGZpbGUgY2hhbmdlZCwgNCBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYyBiL2dydWItY29yZS9kaXNrL2Rp
c2tmaWx0ZXIuYwppbmRleCA2MDYxOTVjMjYuLjgwMWIyNDk4NSAxMDA2NDQKLS0tIGEvZ3J1Yi1j
b3JlL2Rpc2svZGlza2ZpbHRlci5jCisrKyBiL2dydWItY29yZS9kaXNrL2Rpc2tmaWx0ZXIuYwpA
QCAtOTc5LDggKzk3OSw2IEBAIGdydWJfZGlza2ZpbHRlcl92Z19yZWdpc3RlciAoc3RydWN0IGdy
dWJfZGlza2ZpbHRlcl92ZyAqdmcpCiAKICAgZm9yIChsdiA9IHZnLT5sdnM7IGx2OyBsdiA9IGx2
LT5uZXh0KQogICAgIHsKLSAgICAgIGdydWJfZXJyX3QgZXJyOwotCiAgICAgICAvKiBSQUlEIDEg
YW5kIHNpbmdsZS1kaXNrIFJBSUQgMCBkb24ndCB1c2UgYSBjaHVua3NpemUgYnV0IGNvZGUKICAg
ICAgICAgIGFzc3VtZXMgb25lIHNvIHNldCBvbmUuICovCiAgICAgICBmb3IgKGkgPSAwOyBpIDwg
bHYtPnNlZ21lbnRfY291bnQ7IGkrKykKQEAgLTk5Miw2ICs5OTAsMTAgQEAgZ3J1Yl9kaXNrZmls
dGVyX3ZnX3JlZ2lzdGVyIChzdHJ1Y3QgZ3J1Yl9kaXNrZmlsdGVyX3ZnICp2ZykKIAkgICAgICAm
JiBsdi0+c2VnbWVudHNbaV0uc3RyaXBlX3NpemUgPT0gMCkKIAkgICAgbHYtPnNlZ21lbnRzW2ld
LnN0cmlwZV9zaXplID0gNjQ7CiAJfQorICAgIH0KKyAgZm9yIChsdiA9IHZnLT5sdnM7IGx2OyBs
diA9IGx2LT5uZXh0KQorICAgIHsKKyAgICAgIGdydWJfZXJyX3QgZXJyOwogCiAgICAgICBlcnIg
PSB2YWxpZGF0ZV9sdihsdik7CiAgICAgICBpZiAoZXJyKQotLSAKMi4zOS41Cgo=
--000000000000860c300628b92337
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000860c300628b92337--

