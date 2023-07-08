Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qI8OO-0002nq-PS
	for mharc-grub-devel@gnu.org; Sat, 08 Jul 2023 09:54:32 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8ON-0002ni-Qc
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:54:31 -0400
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8OM-0002ti-AB
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:54:31 -0400
Received: by mail-vk1-xa30.google.com with SMTP id
 71dfb90a1353d-45a0ee1c411so803726e0c.0
 for <grub-devel@gnu.org>; Sat, 08 Jul 2023 06:54:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688824467; x=1691416467;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=ye0tKyCLEeIcizy6sWrnJw54fUW+k06C27rAxiSzuZA=;
 b=cOzivC/7Hn7ErazXn5b8AqMhJL8ncMt/eJ7AUHLMplqHgEeUxyHZRrXxP4sOKa6W1b
 lKarVEbE9OGrKETHoACmG2q8O12navzFvlaonyj1m09j/qzXPsGioO4FcpfU0FAUCtH+
 +X8vHiCn19QE+apaqDcWJcUM8D0mlFJdGBzLFtsVmlMm1jJhTscpeFgkAy7QLJGZYULu
 jXqeEv5W32EhoI2kFcas7JdcH5eRVxiqQxTTL6e7j55+pg4l832X0YrncCjykWcQJo0j
 4fVh+Gc9fe5rUTKtSnseSCTvgwUTqEyvNVUnoB5PsymxoKs2mK1JNYsAxbvDONetO1uX
 4Jag==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688824467; x=1691416467;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=ye0tKyCLEeIcizy6sWrnJw54fUW+k06C27rAxiSzuZA=;
 b=aFWSexkqlUyiNQOvLOVGbKHw3FmsbpQJfGPbkNqGPZmtRhJPGNEvfX4gKMT54TJEUt
 EfA3c6V/WAfa2oPqICL6PhrHzeZOUVpCIEz0yODQAMNa3viBCPjcxxZU9CxjJFvwruR/
 5SJ06YqAtTOajb1fLAXFJvz7Tp1Z6s8H0ri4nT9N/0a0/KIjVuiIGVCr6v5E0nAi2Lmv
 QSkUV61TLzFEItC7JZoRXJKb4DLbIErgGQfXgdIdHtDr16PQqL81XYJaPydwldVJipH2
 7LS4Qt+xN1B0+uggZ65mIzuJsj01Tkqdhx8+op5c8KLD+xu+Yklz/Y5zPjpH3CcRK2fp
 O2PQ==
X-Gm-Message-State: ABy/qLY9CecaG5NXox3s11bjSvA8miZ6zSpXKEzXyQ9riuk/q93vymZg
 h8YwzBgvufQGeVTPuM+i22l/3V8Fs2lGsGbsSF0yrfevJBo=
X-Google-Smtp-Source: APBJJlFXOd/mAj/tTpu+qS7n6GPaG8FOEvNLKHBRfuqMsDPSpe9LysYLA9W2dloH8YYm6o0GhTT7Cr96V8fiKc2GNVw=
X-Received: by 2002:a1f:4143:0:b0:47e:a725:be14 with SMTP id
 o64-20020a1f4143000000b0047ea725be14mr1256565vka.10.1688824467595; Sat, 08
 Jul 2023 06:54:27 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 8 Jul 2023 15:54:18 +0200
Message-ID: <CAEaD8JPNgecWQEZB3gHA-JctoJ17VHLeQwiiZ7o_6ate+girnQ@mail.gmail.com>
Subject: [PATCH 2/4] ZFS: Fix invalid memcmp
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000007ab9fc05fffa167f"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a30;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa30.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Sat, 08 Jul 2023 13:54:32 -0000

--0000000000007ab9fc05fffa167f
Content-Type: multipart/alternative; boundary="0000000000007ab9fa05fffa167d"

--0000000000007ab9fa05fffa167d
Content-Type: text/plain; charset="UTF-8"



--0000000000007ab9fa05fffa167d
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000007ab9fa05fffa167d--

--0000000000007ab9fc05fffa167f
Content-Type: text/x-diff; charset="US-ASCII"; name="0002-ZFS-Fix-invalid-memcmp.patch"
Content-Disposition: attachment; 
	filename="0002-ZFS-Fix-invalid-memcmp.patch"
Content-Transfer-Encoding: base64
Content-ID: <18935c821dc54c24aa1>
X-Attachment-Id: 18935c821dc54c24aa1

RnJvbSA0NzUyYTMwOWQwNDVmNjc4NmU0OGFlNzgyOTg3MTZkNTQ0MzBhNTA3IE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCA2IEp1bCAyMDIzIDE3OjEyOjA5ICswMjAwClN1YmplY3Q6IFtQQVRDSCAy
LzRdIFpGUzogRml4IGludmFsaWQgbWVtY21wCgpXZSBlbmRlZCB1cCBjb21wYXJpbmcgb3ZlciB1
bnNldCB2YWx1ZXMgYXMgd2UgaGFkIGRub2RlX3BoeXMgb24gb25lIHNpZGUKYW5kIGRub2RlIG9u
IGFub3RoZXIKClNpZ25lZC1vZmYtYnk6IFZsYWRpbWlyIFNlcmJpbmVua28gPHBoY29kZXJAZ21h
aWwuY29tPgotLS0KIGdydWItY29yZS9mcy96ZnMvemZzLmMgfCA0ICsrLS0KIDEgZmlsZSBjaGFu
Z2VkLCAyIGluc2VydGlvbnMoKyksIDIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2ZzL3pmcy96ZnMuYyBiL2dydWItY29yZS9mcy96ZnMvemZzLmMKaW5kZXggZDZhMzIxZjA4
Li5iZDQ5ZGRiOWUgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9mcy96ZnMvemZzLmMKKysrIGIvZ3J1
Yi1jb3JlL2ZzL3pmcy96ZnMuYwpAQCAtMjY4NCw4ICsyNjg0LDggQEAgZG5vZGVfZ2V0IChkbm9k
ZV9lbmRfdCAqIG1kbiwgZ3J1Yl91aW50NjRfdCBvYmpudW0sIGdydWJfdWludDhfdCB0eXBlLAog
ICBibGtpZCA9IG9iam51bSA+PiBlcGJzOwogICBpZHggPSBvYmpudW0gJiAoKDEgPDwgZXBicykg
LSAxKTsKIAotICBpZiAoZGF0YS0+ZG5vZGVfYnVmICE9IE5VTEwgJiYgZ3J1Yl9tZW1jbXAgKGRh
dGEtPmRub2RlX21kbiwgbWRuLAotCQkJCQkgICAgICBzaXplb2YgKCptZG4pKSA9PSAwCisgIGlm
IChkYXRhLT5kbm9kZV9idWYgIT0gTlVMTCAmJiBncnViX21lbWNtcCAoZGF0YS0+ZG5vZGVfbWRu
LCAmbWRuLT5kbiwKKwkJCQkJICAgICAgc2l6ZW9mIChtZG4tPmRuKSkgPT0gMAogICAgICAgJiYg
b2JqbnVtID49IGRhdGEtPmRub2RlX3N0YXJ0ICYmIG9iam51bSA8IGRhdGEtPmRub2RlX2VuZCkK
ICAgICB7CiAgICAgICBncnViX21lbW1vdmUgKCYoYnVmLT5kbiksICYoZGF0YS0+ZG5vZGVfYnVm
KVtpZHhdLCBETk9ERV9TSVpFKTsKLS0gCjIuMzkuMgoK
--0000000000007ab9fc05fffa167f--

