Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jjlNQ-0007ET-7F
	for mharc-grub-devel@gnu.org; Fri, 12 Jun 2020 11:13:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:60400)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jjlNM-0007Ca-Lc
 for grub-devel@gnu.org; Fri, 12 Jun 2020 11:13:50 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635]:45057)
 by eggs.gnu.org with esmtps (TLS1.3:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1jjlNL-00068h-1R
 for grub-devel@gnu.org; Fri, 12 Jun 2020 11:13:48 -0400
Received: by mail-ej1-x635.google.com with SMTP id o15so10425436ejm.12
 for <grub-devel@gnu.org>; Fri, 12 Jun 2020 08:13:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=9gHzuOdqTZs2jVHMQApFBuKHgLXZ0b9I7i5Je/DiBBg=;
 b=LzV1djBFP5jAXiV2x/JDG66EHu7xOTKXpF3cQnBoagZd+WhWlnofmMYVGBmhlGfkRB
 OHuDqMvmTPMmJC35eG++NIGpdpTgYnNcpa1EAZJQOEVrtr6K/AlCfHKwY8Apz3jN45C8
 FOJar+TVVRxTzgOLCjlX25My0YVna5prHQlcdiu2+tQixVRwXtnnTgU1OqyPC3xNcbXZ
 YsS/OKh3KGp8xE20YmE8jzDx0NpvwG8y8/kblp2c/qGUsbrIOHH8fY5/7Lt5caLFgZUy
 jVKLCgyIsfWIkkG4vgkwJ9cHvzPTssZB3JDwHy9RXbV511XmPxf6Kvyt55MytnTOdrhr
 C5ww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=9gHzuOdqTZs2jVHMQApFBuKHgLXZ0b9I7i5Je/DiBBg=;
 b=Nl+fra2RHWghLGDt4ocJI+5pdcYMxEQOOsKT3xnZuIdmXCV1wgcGmlKcdyDZM3iRMh
 3BRhJZAD8Vm62QGKVI5dNXodEe1gxJ/4kflrPd6oa7SDsvE3Rn3TEvlsQON8YBjo+i6c
 zShlnsX5fFWTbLbdiMWocy3hajF0uYO2ph2gWHwzqkNBVLhcSCckVCZybWQHIUFVWz4V
 xqs/0Ur/imrasceZCfBbEmw/CMnm5dWA+GDf+QNKXB074rlRoKfY7X0noH5cCgIXcW7l
 VqSMUGq/ninuX3VQrR0dMD8HucU7IK/1MAKC6+SR2Ne0NJzREgLeZcZs6AnvxcR/zCgc
 49hg==
X-Gm-Message-State: AOAM531UzSkGeHnDEBcpiR/t7SqpBWdG0Zeyxv4m31Xt4hYVuH2MHyMd
 MLmbxERYw7vFQOD2hnqKED1gEPiqBVfJwIpRZRymxZ5q
X-Google-Smtp-Source: ABdhPJwVOq9mqfi/B8CMFMitgwIZBUBrs5L/k0NGCPqCdR77xp31LCMsCKBROKhFtiT2YWmIryqj9yvE8n93zYCO56g=
X-Received: by 2002:a17:906:95c2:: with SMTP id
 n2mr13039858ejy.339.1591974819524; 
 Fri, 12 Jun 2020 08:13:39 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 12 Jun 2020 17:13:25 +0200
Message-ID: <CAEaD8JOOsZE-ZZiToEeE99Xn5XesD-NWE3Qhfagu94U5e68z6g@mail.gmail.com>
Subject: [PATCH 1/3] Put quote after equal sign when it makes sense
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000009c0d1605a7e48562"
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=phcoder@gmail.com; helo=mail-ej1-x635.google.com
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
X-List-Received-Date: Fri, 12 Jun 2020 15:13:50 -0000

--0000000000009c0d1605a7e48562
Content-Type: text/plain; charset="UTF-8"

-- 
Regards
Vladimir 'phcoder' Serbinenko

--0000000000009c0d1605a7e48562
Content-Type: application/octet-stream; 
	name="0001-Put-quote-after-equal-sign-when-it-makes-sense.patch"
Content-Disposition: attachment; 
	filename="0001-Put-quote-after-equal-sign-when-it-makes-sense.patch"
Content-Transfer-Encoding: base64
Content-ID: <f_kbccp0bx0>
X-Attachment-Id: f_kbccp0bx0

RnJvbSAwNWMyOTc4Mzg0N2YzNTc4NmZmNTI3NjczY2M4NmQyMTkwMGMwODYzIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogRnJpLCAxMiBKdW4gMjAyMCAxNzowOToyOSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MS8zXSBQdXQgcXVvdGUgYWZ0ZXIgZXF1YWwgc2lnbiB3aGVuIGl0IG1ha2VzIHNlbnNlCgpUaGlz
IG1ha2VzIHRoZSBzcGFjZSBxdW90aW5nIGNvbXBhdGlibGUgd2l0aCBsaW51eCBhcmd1bWVudCBw
YXJzaW5nCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWls
LmNvbT4KLS0tCiBncnViLWNvcmUvbGliL2NtZGxpbmUuYyB8IDIxICsrKysrKysrKysrKysrKyst
LS0tLQogMSBmaWxlIGNoYW5nZWQsIDE2IGluc2VydGlvbnMoKyksIDUgZGVsZXRpb25zKC0pCgpk
aWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xpYi9jbWRsaW5lLmMgYi9ncnViLWNvcmUvbGliL2NtZGxp
bmUuYwppbmRleCBlZDBiMTQ5ZGMuLjdjZDY5NTUwOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2xp
Yi9jbWRsaW5lLmMKKysrIGIvZ3J1Yi1jb3JlL2xpYi9jbWRsaW5lLmMKQEAgLTIwLDEwICsyMCwx
MSBAQAogI2luY2x1ZGUgPGdydWIvbGliL2NtZGxpbmUuaD4KICNpbmNsdWRlIDxncnViL21pc2Mu
aD4KIAotc3RhdGljIHVuc2lnbmVkIGludCBjaGVja19hcmcgKGNoYXIgKmMsIGludCAqaGFzX3Nw
YWNlKQorc3RhdGljIHVuc2lnbmVkIGludCBjaGVja19hcmcgKGNoYXIgKmMsIGludCAqaGFzX3Nw
YWNlLCBpbnQgKmhhc19lcV9iZWZvcmVfc3BhY2UpCiB7CiAgIGludCBzcGFjZSA9IDA7CiAgIHVu
c2lnbmVkIGludCBzaXplID0gMDsKKyAgaW50IGVxdWFsc19iZWZvcmVfc3BhY2UgPSAwOwogCiAg
IHdoaWxlICgqYykKICAgICB7CkBAIC0zMSw2ICszMiw4IEBAIHN0YXRpYyB1bnNpZ25lZCBpbnQg
Y2hlY2tfYXJnIChjaGFyICpjLCBpbnQgKmhhc19zcGFjZSkKIAlzaXplKys7CiAgICAgICBlbHNl
IGlmICgqYyA9PSAnICcpCiAJc3BhY2UgPSAxOworICAgICAgaWYgKCpjID09ICc9JyAmJiAhc3Bh
Y2UpCisJZXF1YWxzX2JlZm9yZV9zcGFjZSA9IDE7CiAKICAgICAgIHNpemUrKzsKICAgICAgIGMr
KzsKQEAgLTQxLDYgKzQ0LDggQEAgc3RhdGljIHVuc2lnbmVkIGludCBjaGVja19hcmcgKGNoYXIg
KmMsIGludCAqaGFzX3NwYWNlKQogCiAgIGlmIChoYXNfc3BhY2UpCiAgICAgKmhhc19zcGFjZSA9
IHNwYWNlOworICBpZiAoaGFzX2VxX2JlZm9yZV9zcGFjZSkKKyAgICAqaGFzX2VxX2JlZm9yZV9z
cGFjZSA9IGVxdWFsc19iZWZvcmVfc3BhY2U7CiAKICAgcmV0dXJuIHNpemU7CiB9CkBAIC01Miw3
ICs1Nyw3IEBAIHVuc2lnbmVkIGludCBncnViX2xvYWRlcl9jbWRsaW5lX3NpemUgKGludCBhcmdj
LCBjaGFyICphcmd2W10pCiAKICAgZm9yIChpID0gMDsgaSA8IGFyZ2M7IGkrKykKICAgICB7Ci0g
ICAgICBzaXplICs9IGNoZWNrX2FyZyAoYXJndltpXSwgMCk7CisgICAgICBzaXplICs9IGNoZWNr
X2FyZyAoYXJndltpXSwgIE5VTEwsIE5VTEwpOwogICAgICAgc2l6ZSsrOyAvKiBTZXBhcmF0b3Ig
c3BhY2Ugb3IgTlVMTC4gICovCiAgICAgfQogCkBAIC02NiwxNCArNzEsMTUgQEAgZ3J1Yl9lcnJf
dAogZ3J1Yl9jcmVhdGVfbG9hZGVyX2NtZGxpbmUgKGludCBhcmdjLCBjaGFyICphcmd2W10sIGNo
YXIgKmJ1ZiwKIAkJCSAgICBncnViX3NpemVfdCBzaXplLCBlbnVtIGdydWJfdmVyaWZ5X3N0cmlu
Z190eXBlIHR5cGUpCiB7Ci0gIGludCBpLCBzcGFjZTsKKyAgaW50IGk7CiAgIHVuc2lnbmVkIGlu
dCBhcmdfc2l6ZTsKICAgY2hhciAqYywgKm9yaWdfYnVmID0gYnVmOwogCiAgIGZvciAoaSA9IDA7
IGkgPCBhcmdjOyBpKyspCiAgICAgeworICAgICAgaW50IHNwYWNlID0gMCwgcHV0X2FmdGVyX2Vx
ID0gMDsKICAgICAgIGMgPSBhcmd2W2ldOwotICAgICAgYXJnX3NpemUgPSBjaGVja19hcmcoYXJn
dltpXSwgJnNwYWNlKTsKKyAgICAgIGFyZ19zaXplID0gY2hlY2tfYXJnKGFyZ3ZbaV0sICZzcGFj
ZSwgJnB1dF9hZnRlcl9lcSk7CiAgICAgICBhcmdfc2l6ZSsrOyAvKiBTZXBhcmF0b3Igc3BhY2Ug
b3IgTlVMTC4gICovCiAKICAgICAgIGlmIChzaXplIDwgYXJnX3NpemUpCkBAIC04MSw3ICs4Nyw3
IEBAIGdydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lIChpbnQgYXJnYywgY2hhciAqYXJndltdLCBj
aGFyICpidWYsCiAKICAgICAgIHNpemUgLT0gYXJnX3NpemU7CiAKLSAgICAgIGlmIChzcGFjZSkK
KyAgICAgIGlmIChzcGFjZSAmJiAhcHV0X2FmdGVyX2VxKQogCSpidWYrKyA9ICciJzsKIAogICAg
ICAgd2hpbGUgKCpjKQpAQCAtOTAsNiArOTYsMTEgQEAgZ3J1Yl9jcmVhdGVfbG9hZGVyX2NtZGxp
bmUgKGludCBhcmdjLCBjaGFyICphcmd2W10sIGNoYXIgKmJ1ZiwKIAkgICAgKmJ1ZisrID0gJ1xc
JzsKIAogCSAgKmJ1ZisrID0gKmM7CisJICBpZiAoKmMgPT0gJz0nICYmIHNwYWNlICYmIHB1dF9h
ZnRlcl9lcSkKKwkgICAgeworCSAgICAgICpidWYrKyA9ICciJzsKKwkgICAgICBwdXRfYWZ0ZXJf
ZXEgPSAwOworCSAgICB9CiAJICBjKys7CiAJfQogCi0tIAoyLjIwLjEKCg==
--0000000000009c0d1605a7e48562--

