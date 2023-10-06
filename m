Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 07B5FE81E1E
	for <grub-devel@archiver.kernel.org>; Fri,  6 Oct 2023 18:24:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qopUg-0000FO-MW; Fri, 06 Oct 2023 14:24:10 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qopUe-0000F2-VX
 for grub-devel@gnu.org; Fri, 06 Oct 2023 14:24:08 -0400
Received: from mail-pg1-x534.google.com ([2607:f8b0:4864:20::534])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qopUd-0002y9-Dh
 for grub-devel@gnu.org; Fri, 06 Oct 2023 14:24:08 -0400
Received: by mail-pg1-x534.google.com with SMTP id
 41be03b00d2f7-58916df84c8so1672289a12.3
 for <grub-devel@gnu.org>; Fri, 06 Oct 2023 11:24:06 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1696616645; x=1697221445; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Wgwhiv5trURA6DmHgtPD5X1IaT62L7BMzt2M6nsPBCQ=;
 b=FnuY1etjGrLpXaVh/nb2UOk00GLt++HoQNA/NyleCKeu2u3HNN507fZJvXTnuatoCP
 UVd+NUzoWo3e/ateG++eiycJFi9+qMg/ZtT0rJZc2hanLQLS5d+49svzYCQ/YGzQ9tDl
 phfHbOiwA1LHosefY3VAHMGLjcSaNFis8QlIrqcalEaj2d5I9Kluio0qXc+SJTBpKNt7
 GyTMhy6A1verPR0V7e27gjUPGlsmYb444B0wwmmXjoegwn9PuFjP++D9zZJLCJajn1iD
 FJKYKglSbfD2ZSvey28ydrCp6Ybb8BW9exwcQfaKEIDEhXEyn4Fo9o7Anszjvx2VRzqP
 FUPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1696616645; x=1697221445;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Wgwhiv5trURA6DmHgtPD5X1IaT62L7BMzt2M6nsPBCQ=;
 b=Vd0VWyGo+iz93MTQ4DAqaIvbBqTR/1JWoArKAJIaTE9YTzksOTqtWQONlOY0zOZlqF
 t3m62pVdRfOh9cdglFHb2jOJObzXQtU0yrdtJeyhmxx0xll4G9bWjoe9lVHdYzALwVNW
 /3NnlLQCViKlu+D9dqZioJJI7ezeMIDUw9MPo/qEUpXhG7llXNmEyEFAOIdXZSPMrJXH
 GGA0VtL3g1VRQqp5wy6NLghiRtKZg7uG3F3zaRBIzrz9TQHoiZFbnypb36iIi1ObmNAj
 9l0nBiwY8gQeWBFKnYz5T2sGl18RbP1BMGUk6SbsWXjAxGspe0xJf+0udyTp4y9QAUWQ
 hDqA==
X-Gm-Message-State: AOJu0YxXCKBVOR4EZz7rnYB3fQ+99jkRAMMv76GaJmv93sk9QI9ehlvZ
 rygY0t2h3pjosrkEL6pg6MkF4LmQmc/3a+Nc96bbEIc21WwxdA==
X-Google-Smtp-Source: AGHT+IErX5PUKSs+ThUQiR2fNJaZY9bmCUaAvDPcHmAe91tOemmuPf2YCakW9dy9eHZL2t8oXy/N/EcyLsthnITw5ho=
X-Received: by 2002:a17:90a:f48f:b0:268:557e:1848 with SMTP id
 bx15-20020a17090af48f00b00268557e1848mr8461653pjb.2.1696616644880; Fri, 06
 Oct 2023 11:24:04 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 6 Oct 2023 20:23:53 +0200
Message-ID: <CAEaD8JPRm4pXrCTG8ysWjOxjU_Niw6_i-WJv31qSVXwDiu3AFw@mail.gmail.com>
Subject: [PATCH] Revert "zfsinfo: Correct a check for error allocating memory"
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="000000000000707dc906071058ba"
Received-SPF: pass client-ip=2607:f8b0:4864:20::534;
 envelope-from=phcoder@gmail.com; helo=mail-pg1-x534.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

--000000000000707dc906071058ba
Content-Type: multipart/alternative; boundary="000000000000707dc606071058b8"

--000000000000707dc606071058b8
Content-Type: text/plain; charset="UTF-8"

This reverts commit 7aab03418ec6a9b991aa44416cb2585aff4e
7972.
                                                        Original commit is
wrong because grub_file_get_device_na
me can
return NULL if we use implicit $root.
grub_errno is guaranteed to be 0 at the beginning       of a command

Signed-off-by: Vladimir Serbinenko <phcoder@gmail.com>  ---
 grub-core/fs/zfs/zfsinfo.c | 4 ++--                     1 file changed, 2
insertions(+), 2 deletions(-)

--000000000000707dc606071058b8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div dir=3D"auto">This reverts commit 7aab03418ec6a9b991a=
a44416cb2585aff4e</div><div dir=3D"auto">7972.</div><div dir=3D"auto">=C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 Original commit is wrong beca=
use grub_file_get_device_na</div><div dir=3D"auto">me can</div><div dir=3D"=
auto">return NULL if we use implicit $root.</div><div dir=3D"auto">grub_err=
no is guaranteed to be 0 at the beginning=C2=A0 =C2=A0 =C2=A0 =C2=A0of a co=
mmand=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0=C2=A0</div><div dir=3D"auto">Signed-off-by: Vladimir Serbinenko =
&lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;=C2=A0 --=
-</div><div dir=3D"auto">=C2=A0grub-core/fs/zfs/zfsinfo.c | 4 ++--=C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A01 file=
 changed, 2 insertions(+), 2 deletions(-)</div></div>

--000000000000707dc606071058b8--

--000000000000707dc906071058ba
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0001-Revert-zfsinfo-Correct-a-check-for-error-allocating-.patch"
Content-Disposition: attachment; 
	filename="0001-Revert-zfsinfo-Correct-a-check-for-error-allocating-.patch"
Content-Transfer-Encoding: base64
Content-ID: <18b063a5c9313af683b1>
X-Attachment-Id: 18b063a5c9313af683b1

RnJvbSBlNzgxYTlmYzgyNjU5MGMyY2E3MGQ4ODRhMzRjZjE2MmVmMTdmMTUyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU2F0LCAxNSBKdWwgMjAyMyAyMzoxMDoyMCArMDIwMApTdWJqZWN0OiBbUEFUQ0hd
IFJldmVydCAiemZzaW5mbzogQ29ycmVjdCBhIGNoZWNrIGZvciBlcnJvciBhbGxvY2F0aW5nIG1l
bW9yeSIKClRoaXMgcmV2ZXJ0cyBjb21taXQgN2FhYjAzNDE4ZWM2YTliOTkxYWE0NDQxNmNiMjU4
NWFmZjRlNzk3Mi4KCk9yaWdpbmFsIGNvbW1pdCBpcyB3cm9uZyBiZWNhdXNlIGdydWJfZmlsZV9n
ZXRfZGV2aWNlX25hbWUgY2FuCnJldHVybiBOVUxMIGlmIHdlIHVzZSBpbXBsaWNpdCAkcm9vdC4K
Z3J1Yl9lcnJubyBpcyBndWFyYW50ZWVkIHRvIGJlIDAgYXQgdGhlIGJlZ2lubmluZwpvZiBhIGNv
bW1hbmQKClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwu
Y29tPgotLS0KIGdydWItY29yZS9mcy96ZnMvemZzaW5mby5jIHwgNCArKy0tCiAxIGZpbGUgY2hh
bmdlZCwgMiBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9mcy96ZnMvemZzaW5mby5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96ZnNpbmZvLmMKaW5kZXgg
YmYyOTE4MDE4Li5jOGEyOGFjZjUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy96ZnMvemZzaW5m
by5jCisrKyBiL2dydWItY29yZS9mcy96ZnMvemZzaW5mby5jCkBAIC0zNTgsOCArMzU4LDggQEAg
Z3J1Yl9jbWRfemZzX2Jvb3RmcyAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1
bnVzZWQpKSwgaW50IGFyZ2MsCiAgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9B
UkdVTUVOVCwgTl8oIm9uZSBhcmd1bWVudCBleHBlY3RlZCIpKTsKIAogICBkZXZuYW1lID0gZ3J1
Yl9maWxlX2dldF9kZXZpY2VfbmFtZSAoYXJnc1swXSk7Ci0gIGlmIChkZXZuYW1lID09IE5VTEwp
Ci0gICAgcmV0dXJuIEdSVUJfRVJSX09VVF9PRl9NRU1PUlk7CisgIGlmIChncnViX2Vycm5vKQor
ICAgIHJldHVybiBncnViX2Vycm5vOwogCiAgIGRldiA9IGdydWJfZGV2aWNlX29wZW4gKGRldm5h
bWUpOwogICBncnViX2ZyZWUgKGRldm5hbWUpOwotLSAKMi40Mi4wCgo=
--000000000000707dc906071058ba
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000707dc906071058ba--

