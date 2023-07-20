Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qMOVn-0003SK-A9
	for mharc-grub-devel@gnu.org; Thu, 20 Jul 2023 03:55:47 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qMOVk-0003Rw-Kt
 for grub-devel@gnu.org; Thu, 20 Jul 2023 03:55:44 -0400
Received: from mail-io1-xd29.google.com ([2607:f8b0:4864:20::d29])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qMOVh-0002rR-Vg
 for grub-devel@gnu.org; Thu, 20 Jul 2023 03:55:43 -0400
Received: by mail-io1-xd29.google.com with SMTP id
 ca18e2360f4ac-7869bcee569so19290939f.0
 for <grub-devel@gnu.org>; Thu, 20 Jul 2023 00:55:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1689839740; x=1690444540;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=hs0aryrQjRpksXJ9wtoHF4EurEvpMNCna7RkYj+sq5M=;
 b=qMrvhhBMJut5gGVwyvFu8G5Z4mWyG5MsztUP+D6zQv1v/GgA13Y+3zGfWa55FmgKVG
 cSehDM2klXXMYjFiXsMjfedwsGR7EOvlbek+ZtmUtAK2Rf0t6GkuzC5guNfE5t0WKJHN
 CuyaVkIy8MOeReMZ/CzD/IHHqO0UEV0iqCdE6ZNcRt8HaxMrOvh6MO3iRT8Qz0gDaknC
 jzDHWC07CBJhkUPXC4QACu96os19f10mxny6mfF98EFZvEo6vO136qLxCNdvsF6RVRxb
 Tt/odm35kGQpQwhV1uoE5xCuuSuP3iqIbwzTnW5aHGnqulscW37Qq5VX+GARhRSN+QnP
 +PpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1689839740; x=1690444540;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=hs0aryrQjRpksXJ9wtoHF4EurEvpMNCna7RkYj+sq5M=;
 b=Z197u7rR88avelOmgcQTSmaZJyod4eblAr5FV59MLQ4amogbXTNNY2wus6dnNti+MV
 6Zegp4H+QjIhyf5RRVjtjJnXVHxgvk8dlUcoL0QgUYlK+CHAgBDYUhKMvKQVs2Q7VyvM
 OZtOzE9uisFsG71huHZheHIW4EEo6uWnIDdGqt/l8qbNQLVmEPTxCONxeUpfeFKoHioW
 8aXyBu3iKb/uaI2j3Wb17kH/oFjvnVUlEZszIUkTK1kJeOzo1vELHNAL7/uGWXTJdCxr
 9J2JA+qsE5y4S9WQtDHsuw9ZwLkhD10nupM9Y1cqiA/OGnsTLe25Nhs1OGLmj6SnO8ll
 tCGQ==
X-Gm-Message-State: ABy/qLZU1l1nVX87Lzj7Xhwhdj9/TdKulvjDUT6byPfsgEk6LbzbwQgH
 GyrvFVH4tawme4WHyHz2ul19f1DMjCUB6i7dVSik2ktAxNHUkg==
X-Google-Smtp-Source: APBJJlEsLgbwLhB1HXQin43VUGDesqCmZlp+CVdJTH81FOtKoQJQulmK1GG5fF1fYLBJelR+QTXDiGPP8yQYgPou2Fk=
X-Received: by 2002:a5e:c11a:0:b0:76c:5513:8b00 with SMTP id
 v26-20020a5ec11a000000b0076c55138b00mr1631645iol.21.1689839740405; Thu, 20
 Jul 2023 00:55:40 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 20 Jul 2023 10:55:29 +0300
Message-ID: <CAEaD8JPrr+5K0Ncu55UeVFPKCZskvuotEFuP32Jdt-ZgRDg2KQ@mail.gmail.com>
Subject: [PATCH 3/4] Add --noescape to xen loader
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000007462ca0600e67964"
Received-SPF: pass client-ip=2607:f8b0:4864:20::d29;
 envelope-from=phcoder@gmail.com; helo=mail-io1-xd29.google.com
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
X-List-Received-Date: Thu, 20 Jul 2023 07:55:44 -0000

--0000000000007462ca0600e67964
Content-Type: multipart/alternative; boundary="0000000000007462c80600e67962"

--0000000000007462c80600e67962
Content-Type: text/plain; charset="UTF-8"



--0000000000007462c80600e67962
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000007462c80600e67962--

--0000000000007462ca0600e67964
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0003-loader-xen-Add-noescape-option.patch"
Content-Disposition: attachment; 
	filename="0003-loader-xen-Add-noescape-option.patch"
Content-Transfer-Encoding: base64
Content-ID: <189724bea19b27863521>
X-Attachment-Id: 189724bea19b27863521

RnJvbSA0MWU0NmU4N2U1MjI2OGMyYzNlM2QzODM0Yjc0Yzc5MDY5ZDE0NjliIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogV2VkLCAxOSBKdWwgMjAyMyAxNToyNjo0MSArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
My80XSBsb2FkZXIveGVuOiBBZGQgLS1ub2VzY2FwZSBvcHRpb24uCgotLS0KIGdydWItY29yZS9s
b2FkZXIvaTM4Ni94ZW4uYyB8IDQzICsrKysrKysrKysrKysrKysrKysrKysrKysrKy0tLS0tLS0t
LS0KIDEgZmlsZSBjaGFuZ2VkLCAzMiBpbnNlcnRpb25zKCspLCAxMSBkZWxldGlvbnMoLSkKCmRp
ZmYgLS1naXQgYS9ncnViLWNvcmUvbG9hZGVyL2kzODYveGVuLmMgYi9ncnViLWNvcmUvbG9hZGVy
L2kzODYveGVuLmMKaW5kZXggZDI0ZWYxNTFiLi4xMmQ5MjAyOTQgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9sb2FkZXIvaTM4Ni94ZW4uYworKysgYi9ncnViLWNvcmUvbG9hZGVyL2kzODYveGVuLmMK
QEAgLTYzOCw2ICs2MzgsMTQgQEAgZ3J1Yl9jbWRfeGVuIChncnViX2NvbW1hbmRfdCBjbWQgX19h
dHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICBncnViX2FkZHJfdCBrZXJuX3N0YXJ0OwogICBncnVi
X2FkZHJfdCBrZXJuX2VuZDsKICAgZ3J1Yl9zaXplX3Qgc3o7CisgIGludCBub19lc2NhcGUgPSAw
OworCisgIGlmIChhcmdjICE9IDAgJiYgZ3J1Yl9zdHJjbXAgKGFyZ3ZbMF0sICItLW5vZXNjYXBl
IikgPT0gMCkKKyAgICB7CisgICAgICBhcmdjLS07CisgICAgICBhcmd2Kys7CisgICAgICBub19l
c2NhcGUgPSAxOworICAgIH0KIAogICBpZiAoYXJnYyA9PSAwKQogICAgIHJldHVybiBncnViX2Vy
cm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsIE5fKCJmaWxlbmFtZSBleHBlY3RlZCIpKTsKQEAg
LTY1MCw3ICs2NTgsNyBAQCBncnViX2NtZF94ZW4gKGdydWJfY29tbWFuZF90IGNtZCBfX2F0dHJp
YnV0ZV9fICgodW51c2VkKSksCiAgIGVyciA9IGdydWJfY3JlYXRlX2xvYWRlcl9jbWRsaW5lIChh
cmdjIC0gMSwgYXJndiArIDEsCiAJCQkJICAgIChjaGFyICopIHhlbl9zdGF0ZS5uZXh0X3N0YXJ0
LmNtZF9saW5lLAogCQkJCSAgICBzaXplb2YgKHhlbl9zdGF0ZS5uZXh0X3N0YXJ0LmNtZF9saW5l
KSAtIDEsCi0JCQkJICAgIEdSVUJfVkVSSUZZX0tFUk5FTF9DTURMSU5FLCAwKTsKKwkJCQkgICAg
R1JVQl9WRVJJRllfS0VSTkVMX0NNRExJTkUsIG5vX2VzY2FwZSk7CiAgIGlmIChlcnIpCiAgICAg
cmV0dXJuIGVycjsKIApAQCAtODQ1LDE3ICs4NTMsMzAgQEAgZ3J1Yl9jbWRfbW9kdWxlIChncnVi
X2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICBncnViX3JlbG9jYXRv
cl9jaHVua190IGNoOwogICBncnViX3NpemVfdCBjbWRsaW5lX2xlbjsKICAgaW50IG5vdW56aXAg
PSAwOworICBpbnQgb3B0aW9uX2ZvdW5kID0gMDsKKyAgaW50IG5vX2VzY2FwZSA9IDA7CiAgIGdy
dWJfZmlsZV90IGZpbGU7CiAKLSAgaWYgKGFyZ2MgPT0gMCkKLSAgICByZXR1cm4gZ3J1Yl9lcnJv
ciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5ULCBOXygiZmlsZW5hbWUgZXhwZWN0ZWQiKSk7Ci0KLSAg
aWYgKGdydWJfc3RyY21wIChhcmd2WzBdLCAiLS1ub3VuemlwIikgPT0gMCkKKyAgZG8KICAgICB7
Ci0gICAgICBhcmd2Kys7Ci0gICAgICBhcmdjLS07Ci0gICAgICBub3VuemlwID0gMTsKLSAgICB9
CisgICAgICBvcHRpb25fZm91bmQgPSAwOworCisgICAgICBpZiAoYXJnYyAhPSAwICYmIGdydWJf
c3RyY21wIChhcmd2WzBdLCAiLS1ub3VuemlwIikgPT0gMCkKKwl7CisJICBhcmdjLS07CisJICBh
cmd2Kys7CisJICBvcHRpb25fZm91bmQgPSAxOworCSAgbm91bnppcCA9IDE7CisJfQorCisgICAg
ICBpZiAoYXJnYyAhPSAwICYmIGdydWJfc3RyY21wIChhcmd2WzBdLCAiLS1ub2VzY2FwZSIpID09
IDApCisJeworCSAgYXJnYy0tOworCSAgYXJndisrOworCSAgb3B0aW9uX2ZvdW5kID0gMTsKKwkg
IG5vX2VzY2FwZSA9IDE7CisJfQorICAgIH0gd2hpbGUgKG9wdGlvbl9mb3VuZCk7CiAKICAgaWYg
KGFyZ2MgPT0gMCkKICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfQkFEX0FSR1VNRU5U
LCBOXygiZmlsZW5hbWUgZXhwZWN0ZWQiKSk7CkBAIC05MTAsNyArOTMxLDcgQEAgZ3J1Yl9jbWRf
bW9kdWxlIChncnViX2NvbW1hbmRfdCBjbWQgX19hdHRyaWJ1dGVfXyAoKHVudXNlZCkpLAogICAg
IHJldHVybiBncnViX2Vycm5vOwogICBzaXplID0gZ3J1Yl9maWxlX3NpemUgKGZpbGUpOwogCi0g
IGNtZGxpbmVfbGVuID0gZ3J1Yl9sb2FkZXJfY21kbGluZV9zaXplIChhcmdjIC0gMSwgYXJndiAr
IDEsIDApOworICBjbWRsaW5lX2xlbiA9IGdydWJfbG9hZGVyX2NtZGxpbmVfc2l6ZSAoYXJnYyAt
IDEsIGFyZ3YgKyAxLCBub19lc2NhcGUpOwogCiAgIGVyciA9IGdydWJfcmVsb2NhdG9yX2FsbG9j
X2NodW5rX2FkZHIgKHhlbl9zdGF0ZS5yZWxvY2F0b3IsICZjaCwKIAkJCQkJIHhlbl9zdGF0ZS5t
YXhfYWRkciwgY21kbGluZV9sZW4pOwpAQCAtOTE5LDcgKzk0MCw3IEBAIGdydWJfY21kX21vZHVs
ZSAoZ3J1Yl9jb21tYW5kX3QgY21kIF9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKIAogICBlcnIg
PSBncnViX2NyZWF0ZV9sb2FkZXJfY21kbGluZSAoYXJnYyAtIDEsIGFyZ3YgKyAxLAogCQkJCSAg
ICBnZXRfdmlydHVhbF9jdXJyZW50X2FkZHJlc3MgKGNoKSwgY21kbGluZV9sZW4sCi0JCQkJICAg
IEdSVUJfVkVSSUZZX01PRFVMRV9DTURMSU5FLCAwKTsKKwkJCQkgICAgR1JVQl9WRVJJRllfTU9E
VUxFX0NNRExJTkUsIG5vX2VzY2FwZSk7CiAgIGlmIChlcnIpCiAgICAgZ290byBmYWlsOwogCi0t
IAoyLjM5LjIKCg==
--0000000000007462ca0600e67964--

