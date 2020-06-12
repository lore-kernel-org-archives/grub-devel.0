Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjlO9-00088v-4O
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2020 11:14:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60780)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jjlO6-00085T-Hu
 for grub-devel@gnu.org; Fri, 12 Jun 2020 11:14:34 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631]:33707)
 by eggs.gnu.org with esmtps (TLS1.3:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jjlO5-0006Hz-0l
 for grub-devel@gnu.org; Fri, 12 Jun 2020 11:14:34 -0400
Received: by mail-ej1-x631.google.com with SMTP id n24so10488992ejd.0
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 08:14:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=9dXLJLrUDEvxiTIHvge8lk4ROYT7czhRC8KY5kjpBq8=;
 b=ic1ZDJMkabtHjauUvtkvmh/WgP0f6IuHZj9KkJ+H41Spf8EEN0mCJ+TPXwVJo/dEJ9
 JxZBvqQnzN+WIQQ9UXaEXlBaFcoukb/GfHLaFJcdcIM7hNMNfT6+UnJuRq7/FCNeXiwU
 DUJZkCLdL2Eqg/7pZ59fn26rK2iULAVA9LJbAtWH/pnW7sKN7KNIFJVrqz9ppcFGUtEn
 Dq9r5wydv08P6necoRZeAJROL/cir7IyXRAu7d/qesmcxY7IxzVnPVYewk+/2FaEdEDw
 283ufbKsw7KTlsbUOWdfRMG9LqwOS1mN3ppkhMBZED3+QZKpzb5IIJgmMykz7BUD7L2E
 aPag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=9dXLJLrUDEvxiTIHvge8lk4ROYT7czhRC8KY5kjpBq8=;
 b=O6dGTmrhnfzSpqCrubZy8TOrVHOhTuUznqR/S4f/B0G9PWC8ZB+0EjYmjo98rGYgs+
 RVuvNJcByoWbTe1vLabVnUi8qXGnfA+xDtfAIliCbqoBrm+xxZWGH/DfcLgxSkwD88+i
 9GPZSD7DkyHDskGoTm76ncnoyQ3D0RrqBBfVeBSFTERanb4mraHQvFCQ2WoVckZC3T2n
 iun07gMaHozzWz4mC77fUpw6V5UA+Jf7EYB/sHe37TmCNGUEY/c+JT4ZIbqC3/J7WMr6
 zMhmJ7GbiMBdWz2ub9tg9nOKUmkTLOb7NxruaCXjX49QxdHYeYyOl+QgVjBj+Eq9ap4X
 HbNw==
X-Gm-Message-State: AOAM530yLNA8fOmVkdj4QyAwr60Rti1K0GJUd2N7cBy5srH/8fawEKg0
 qOCm34wTiO+xIyWXiGxvAJ4Dn7hjyJStHBVeSXXz0LeK
X-Google-Smtp-Source: ABdhPJxOnxhz5rn9/ECEpA52osNs1LPmF2HNWR13RfZjAocgymVuXntcxADZbaXvu8zAooAPq0eESZjRMM3+X43KA+E=
X-Received: by 2002:a17:906:33ce:: with SMTP id
 w14mr1134149eja.35.1591974849610; 
 Fri, 12 Jun 2020 08:14:09 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 12 Jun 2020 17:13:55 +0200
Message-ID: <CAEaD8JM2=UE7vcHGd5p41bR1N6Jnoq9+BGnwgYVttVANxaFUsA@mail.gmail.com>
Subject: [PATCH 2/3] cmdline: Make arguments const
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000006723a305a7e48757"
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x631.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=_AUTOLEARN
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Jun 2020 15:14:34 -0000

--0000000000006723a305a7e48757
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000006723a305a7e48757
Content-Type: application/octet-stream; 
	name="0002-cmdline-Make-arguments-const.patch"
Content-Disposition: attachment; 
	filename="0002-cmdline-Make-arguments-const.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_kbccpmu50>
X-Attachment-Id: f_kbccpmu50

RnJvbSBhNmYxZGYzYjk2NmQyOGQ4NTNiM2NiNzM5NmZmMmY3ZjZlZWE1NWM0IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAxMiBKdW4gMjAyMCAxNzowOTozNyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
Mi8zXSBjbWRsaW5lOiBNYWtlIGFyZ3VtZW50cyBjb25zdAoKV2UgYWxyZWFkeSBkb24ndCBtb2Rp
ZnkgdGhlIHN0cmluZ3MuIFRoaXMgY2hhbmdlcyBqdXN0IGFsbG93cyB0aGUgY29tcGlsZXIgdG8K
Y2hlY2sgZm9yIGl0IGFuZCBtYWtlcyB0ZXN0cyBlYXNpZXIKClNpZ25lZC1vZmYtYnk6IFZsYWRp
bWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21haWwuY29tPgotLS0KIGdydWItY29yZS9saWIvY21k
bGluZS5jICAgIHwgOSArKysrKy0tLS0KIGluY2x1ZGUvZ3J1Yi9saWIvY21kbGluZS5oIHwgNCAr
Ky0tCiAyIGZpbGVzIGNoYW5nZWQsIDcgaW5zZXJ0aW9ucygrKSwgNiBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbGliL2NtZGxpbmUuYyBiL2dydWItY29yZS9saWIvY21kbGlu
ZS5jCmluZGV4IDdjZDY5NTUwOC4uZGFlNzI5MjVkIDEwMDY0NAotLS0gYS9ncnViLWNvcmUvbGli
L2NtZGxpbmUuYworKysgYi9ncnViLWNvcmUvbGliL2NtZGxpbmUuYwpAQCAtMjAsNyArMjAsNyBA
QAogI2luY2x1ZGUgPGdydWIvbGliL2NtZGxpbmUuaD4KICNpbmNsdWRlIDxncnViL21pc2MuaD4K
IAotc3RhdGljIHVuc2lnbmVkIGludCBjaGVja19hcmcgKGNoYXIgKmMsIGludCAqaGFzX3NwYWNl
LCBpbnQgKmhhc19lcV9iZWZvcmVfc3BhY2UpCitzdGF0aWMgdW5zaWduZWQgaW50IGNoZWNrX2Fy
ZyAoY29uc3QgY2hhciAqYywgaW50ICpoYXNfc3BhY2UsIGludCAqaGFzX2VxX2JlZm9yZV9zcGFj
ZSkKIHsKICAgaW50IHNwYWNlID0gMDsKICAgdW5zaWduZWQgaW50IHNpemUgPSAwOwpAQCAtNTAs
NyArNTAsNyBAQCBzdGF0aWMgdW5zaWduZWQgaW50IGNoZWNrX2FyZyAoY2hhciAqYywgaW50ICpo
YXNfc3BhY2UsIGludCAqaGFzX2VxX2JlZm9yZV9zcGFjZQogICByZXR1cm4gc2l6ZTsKIH0KIAot
dW5zaWduZWQgaW50IGdydWJfbG9hZGVyX2NtZGxpbmVfc2l6ZSAoaW50IGFyZ2MsIGNoYXIgKmFy
Z3ZbXSkKK3Vuc2lnbmVkIGludCBncnViX2xvYWRlcl9jbWRsaW5lX3NpemUgKGludCBhcmdjLCBj
b25zdCBjaGFyICpjb25zdCBhcmd2W10pCiB7CiAgIGludCBpOwogICB1bnNpZ25lZCBpbnQgc2l6
ZSA9IDA7CkBAIC02OCwxMiArNjgsMTMgQEAgdW5zaWduZWQgaW50IGdydWJfbG9hZGVyX2NtZGxp
bmVfc2l6ZSAoaW50IGFyZ2MsIGNoYXIgKmFyZ3ZbXSkKIH0KIAogZ3J1Yl9lcnJfdAotZ3J1Yl9j
cmVhdGVfbG9hZGVyX2NtZGxpbmUgKGludCBhcmdjLCBjaGFyICphcmd2W10sIGNoYXIgKmJ1ZiwK
K2dydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lIChpbnQgYXJnYywgY29uc3QgY2hhciAqY29uc3Qg
YXJndltdLCBjaGFyICpidWYsCiAJCQkgICAgZ3J1Yl9zaXplX3Qgc2l6ZSwgZW51bSBncnViX3Zl
cmlmeV9zdHJpbmdfdHlwZSB0eXBlKQogewogICBpbnQgaTsKICAgdW5zaWduZWQgaW50IGFyZ19z
aXplOwotICBjaGFyICpjLCAqb3JpZ19idWYgPSBidWY7CisgIGNvbnN0IGNoYXIgKmM7CisgIGNo
YXIgKm9yaWdfYnVmID0gYnVmOwogCiAgIGZvciAoaSA9IDA7IGkgPCBhcmdjOyBpKyspCiAgICAg
ewpkaWZmIC0tZ2l0IGEvaW5jbHVkZS9ncnViL2xpYi9jbWRsaW5lLmggYi9pbmNsdWRlL2dydWIv
bGliL2NtZGxpbmUuaAppbmRleCBjZGNhMDliN2EuLjMwMjQ1OTM1OSAxMDA2NDQKLS0tIGEvaW5j
bHVkZS9ncnViL2xpYi9jbWRsaW5lLmgKKysrIGIvaW5jbHVkZS9ncnViL2xpYi9jbWRsaW5lLmgK
QEAgLTI1LDggKzI1LDggQEAKIAogI2RlZmluZSBMSU5VWF9JTUFHRSAiQk9PVF9JTUFHRT0iCiAK
LXVuc2lnbmVkIGludCBncnViX2xvYWRlcl9jbWRsaW5lX3NpemUgKGludCBhcmdjLCBjaGFyICph
cmd2W10pOwotZ3J1Yl9lcnJfdCBncnViX2NyZWF0ZV9sb2FkZXJfY21kbGluZSAoaW50IGFyZ2Ms
IGNoYXIgKmFyZ3ZbXSwgY2hhciAqYnVmLAordW5zaWduZWQgaW50IGdydWJfbG9hZGVyX2NtZGxp
bmVfc2l6ZSAoaW50IGFyZ2MsIGNvbnN0IGNoYXIgKmNvbnN0IGFyZ3ZbXSk7CitncnViX2Vycl90
IGdydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lIChpbnQgYXJnYywgY29uc3QgY2hhciAqY29uc3Qg
YXJndltdLCBjaGFyICpidWYsCiAJCQkJICAgICAgIGdydWJfc2l6ZV90IHNpemUsIGVudW0gZ3J1
Yl92ZXJpZnlfc3RyaW5nX3R5cGUgdHlwZSk7CiAKICNlbmRpZiAvKiAhIEdSVUJfQ01ETElORV9I
RUFERVIgKi8KLS0gCjIuMjAuMQoK
--0000000000006723a305a7e48757--

