Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AF189C4829B
	for <grub-devel@archiver.kernel.org>; Mon, 12 Feb 2024 14:33:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rZXMQ-0006Dw-N0; Mon, 12 Feb 2024 09:32:42 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kuznetsov.alexey@gmail.com>)
 id 1rZVYI-0007c4-2t
 for grub-devel@gnu.org; Mon, 12 Feb 2024 07:36:50 -0500
Received: from mail-lj1-x22b.google.com ([2a00:1450:4864:20::22b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kuznetsov.alexey@gmail.com>)
 id 1rZVYF-0005bD-Tw
 for grub-devel@gnu.org; Mon, 12 Feb 2024 07:36:49 -0500
Received: by mail-lj1-x22b.google.com with SMTP id
 38308e7fff4ca-2d0a765e4afso8244701fa.0
 for <grub-devel@gnu.org>; Mon, 12 Feb 2024 04:36:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1707741404; x=1708346204; darn=gnu.org;
 h=mime-version:user-agent:date:cc:to:from:subject:message-id:from:to
 :cc:subject:date:message-id:reply-to;
 bh=gtw0jyqDsMB7hnYKAeFF+zaVM8ll2dhfUlgRrCLJ3J0=;
 b=H+HfpcIuWALeAPww710J9/HaCex6w5H/QVGd+eKT/Rx84+DdGq54smp/S+s3Q7h0Oj
 AseYVPmSY8ewVMjqzvN0UrBwTgSPI0iaShu/0gJoq7xkWWYyy6lyB6+hRJpfcAcO8Xkh
 GLUtzXW3L/GIz8O4kOI3PUucKb77CtPTueJGk72qn9JthTn4itvkgx701h3Zuy1OT3uM
 +UvfaW+TuDCE5kYRI7O1fDyVYKW9L8fdjnaRbiHFbi5KFXS92tcdGKME36FOS9XAwnhI
 cH2ku2M/oAd5sr++PHHqdIJHGC2JVQphs4XrgAkdhASP5N7Qrgx8JcsBbuoSU8ve2wM9
 cuBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707741404; x=1708346204;
 h=mime-version:user-agent:date:cc:to:from:subject:message-id
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=gtw0jyqDsMB7hnYKAeFF+zaVM8ll2dhfUlgRrCLJ3J0=;
 b=hvkg9/d4e9yTBtkjNBwNBjAk9J21hDAz9sI+Q41IJ4CtOS0x8UwxHD3fQgtgcwLjM4
 n5I4m7ewK3xIBxilcFuz4jqZB3RR3lCII9jfXJDW1O/2TfhJiYMAUplRDMY0tsTrSqjX
 uNCybbb7lhyovxACDx53GGF6MlyWh81Gq/s2UjKnbp/Lb3gJxcp/WIF8wdjeGuBXtLjR
 mrylaUYDOSeoFmCooyic5S/claK4j75F0TS1j1UiZ6ZqlDzjXk79siRFsQLdeM3XTi1l
 BHs8CVDFgi0FZtPmAGPWAjjH/gueljgZQ6Y8wh3xgQz6NM+Y64lNUHCG/rTvI1gS3joz
 B+qQ==
X-Gm-Message-State: AOJu0YwDTTv2yEI+t9BaLoautpdyLjPgohjLutqP1gqX5qRx/W2WQueP
 spIMo3cUhc4h4E6DPMwtiB1ODwKK6U+bsyH4P6X6IPBSPEy/pNCjrPYQmj/c
X-Google-Smtp-Source: AGHT+IGd3uV2CgIwr4qKFUXWAJ3XiBrtrdrOPpzIOZhqKzZuCUZp50jI6aBz6dAKEaKo6oafoil2pw==
X-Received: by 2002:a2e:3c0f:0:b0:2d0:a258:3002 with SMTP id
 j15-20020a2e3c0f000000b002d0a2583002mr3299899lja.2.1707741403288; 
 Mon, 12 Feb 2024 04:36:43 -0800 (PST)
Received: from axet-laptop.lan ([2001:470:28:187::e1a])
 by smtp.gmail.com with ESMTPSA id
 q7-20020a2e9147000000b002d0c49d6bfdsm68667ljg.140.2024.02.12.04.36.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 12 Feb 2024 04:36:42 -0800 (PST)
Message-ID: <8cbd6a207571c32420f654973e58412d7a174dbc.camel@gmail.com>
Subject: grub keyfile read errors support
From: Alexey Kuznetsov <kuznetsov.alexey@gmail.com>
To: grub-devel@gnu.org
Cc: John Lane <john@lane.uk.net>
Date: Mon, 12 Feb 2024 15:36:40 +0300
Content-Type: multipart/mixed; boundary="=-esh+WFmAo26y/t/22Wja"
User-Agent: Evolution 3.46.4-2 
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::22b;
 envelope-from=kuznetsov.alexey@gmail.com; helo=mail-lj1-x22b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Mon, 12 Feb 2024 09:32:41 -0500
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

--=-esh+WFmAo26y/t/22Wja
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello John!

I see your commit 81b2f625f54cb670e36739e3a599daafd34bc44a, about
adding key-file support. This is great! I've been waiting for grub
official support for removable key-file support for a long time.

I suppose grub key-file meant to keep key files on a separate drive
with fast removal feature (aka USB), not on the same drive? Basically
using USB as removable, cheap, TPM device. Right? Great!

If so. Then why does your allow users to remove a removable key?
Because your code, strictly requiring for key file to exist and be
available to read, and if grub fails to read the key then cryptomount
function will fail.

As we know grub rescue shell is very limited, and dosn't even have a
'if' statement. Initial script can only have few commands like 'search'
or 'cryptomount'. Here is no option for user to write a script which
can check if key file exists and readable before calling 'cryptomount'
func. Then if we want to support removable keys, then code should allow
to fail when reading keys.

Here is my patch on top of your work, attached.
=20

--=-esh+WFmAo26y/t/22Wja
Content-Disposition: attachment; filename="cryptoskip.patch"
Content-Type: text/x-patch; name="cryptoskip.patch"; charset="UTF-8"
Content-Transfer-Encoding: base64

QWxsb3cgZ3J1YiB0byBjb250aW51ZSBhZnRlciBrZXkgcmVhZGluZyBmYWlsLiBVc2VmdWxsIHdo
ZW4gVVNCIGRyaXZlICh3aXRoIGEga2V5KSB1bm1vdW50ZWQgYW5kIHdlIGNhbiBjb250aW51ZSBu
b21yYWwgZGVjeXB0aW9uIHByb2NlZHVyZSAod2l0aCBhIHBhc3N3b3JkKS4KCldlIGNvdWxkIHRy
eToKCmlmIHNlYXJjaC5mc191dWlkICRVU0JVVUlEIHU7IHRoZW4KICBjcnlwdG9tb3VudCAtayAo
XCR1KS8kS0VZIC11ICR7VVVJRC8vLS99CmVsc2UKICBjcnlwdG9tb3VudCAtdSAke1VVSUQvLy0v
fQpmaQoKQnV0IGdydWIgcmVzY3VlIHNoZWxsIGhhcyBubyAnaWYnIG9yICd8fCcgY29tbWFuZHMu
CgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jIGIvZ3J1Yi1jb3JlL2Rp
c2svY3J5cHRvZGlzay5jCmluZGV4IDIyNDZhZjUuLjU4YzA0YzYgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9kaXNrL2NyeXB0b2Rpc2suYworKysgYi9ncnViLWNvcmUvZGlzay9jcnlwdG9kaXNrLmMK
QEAgLTEyODksOSArMTI4OSw3IEBAIGdydWJfY21kX2NyeXB0b21vdW50IChncnViX2V4dGNtZF9j
b250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiphcmdzKQogCSAga2V5ZmlsZV9vZmZzZXQg
PSBncnViX3N0cnRvdWxsIChzdGF0ZVtPUFRJT05fS0VZRklMRV9PRkZTRVRdLmFyZywgJnAsIDAp
OwogCiAJICBpZiAoc3RhdGVbT1BUSU9OX0tFWUZJTEVfT0ZGU0VUXS5hcmdbMF0gPT0gJ1wwJyB8
fCAqcCAhPSAnXDAnKQotCSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoZ3J1Yl9lcnJubywKLQkJCSAg
ICAgICBOXygibm9uLW51bWVyaWMgb3IgaW52YWxpZCBrZXlmaWxlIG9mZnNldCBgJXMnIiksCi0J
CQkgICAgICAgc3RhdGVbT1BUSU9OX0tFWUZJTEVfT0ZGU0VUXS5hcmcpOworCQlnb3RvIG5leHQ7
CiAJfQogCiAgICAgICBpZiAoc3RhdGVbT1BUSU9OX0tFWUZJTEVfU0laRV0uc2V0KSAvKiBrZXlm
aWxlLXNpemUgKi8KQEAgLTEzMDAsNDMgKzEyOTgsMzAgQEAgZ3J1Yl9jbWRfY3J5cHRvbW91bnQg
KGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYywgY2hhciAqKmFyZ3MpCiAJICBr
ZXlmaWxlX3NpemUgPSBncnViX3N0cnRvdWxsIChzdGF0ZVtPUFRJT05fS0VZRklMRV9TSVpFXS5h
cmcsICZwLCAwKTsKIAogCSAgaWYgKHN0YXRlW09QVElPTl9LRVlGSUxFX1NJWkVdLmFyZ1swXSA9
PSAnXDAnIHx8ICpwICE9ICdcMCcpCi0JICAgIHJldHVybiBncnViX2Vycm9yIChncnViX2Vycm5v
LAotCQkJICAgICAgIE5fKCJub24tbnVtZXJpYyBvciBpbnZhbGlkIGtleWZpbGUgc2l6ZSBgJXMn
IiksCi0JCQkgICAgICAgc3RhdGVbT1BUSU9OX0tFWUZJTEVfU0laRV0uYXJnKTsKKwkJZ290byBu
ZXh0OwogCiAJICBpZiAoa2V5ZmlsZV9zaXplID09IDApCi0JICAgIHJldHVybiBncnViX2Vycm9y
IChHUlVCX0VSUl9PVVRfT0ZfUkFOR0UsIE5fKCJrZXkgZmlsZSBzaXplIGlzIDAiKSk7CisJCWdv
dG8gbmV4dDsKIAogCSAgaWYgKGtleWZpbGVfc2l6ZSA+IEdSVUJfQ1JZUFRPRElTS19NQVhfS0VZ
RklMRV9TSVpFKQotCSAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdF
LAotCQkJICAgICAgIE5fKCJrZXkgZmlsZSBzaXplIGV4Y2VlZHMgbWF4aW11bSAoJWQpIiksCi0J
CQkgICAgICAgR1JVQl9DUllQVE9ESVNLX01BWF9LRVlGSUxFX1NJWkUpOworCQlnb3RvIG5leHQ7
CiAJfQogCiAgICAgICBrZXlmaWxlID0gZ3J1Yl9maWxlX29wZW4gKHN0YXRlW09QVElPTl9LRVlG
SUxFXS5hcmcsCiAJCQkJR1JVQl9GSUxFX1RZUEVfQ1JZUFRPRElTS19FTkNSWVBUSU9OX0tFWSk7
CiAgICAgICBpZiAoa2V5ZmlsZSA9PSBOVUxMKQotCXJldHVybiBncnViX2Vycm5vOworCWdvdG8g
bmV4dDsKIAogICAgICAgaWYgKGtleWZpbGVfb2Zmc2V0ID4ga2V5ZmlsZS0+c2l6ZSkKLQlyZXR1
cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX1JBTkdFLAotCQkJICAgTl8oIktleWZpbGUg
b2Zmc2V0LCAlbGx1LCBpcyBncmVhdGVyIHRoYW4iCi0JCQkgICAgICAia2V5ZmlsZSBzaXplLCAl
IiBQUkl1R1JVQl9VSU5UNjRfVCksCi0JCQkgICBrZXlmaWxlX29mZnNldCwga2V5ZmlsZS0+c2l6
ZSk7CisJZ290byBuZXh0OwogCiAgICAgICBpZiAoZ3J1Yl9maWxlX3NlZWsgKGtleWZpbGUsIChn
cnViX29mZl90KSBrZXlmaWxlX29mZnNldCkgPT0gKGdydWJfb2ZmX3QpIC0xKQotCXJldHVybiBn
cnViX2Vycm5vOworCWdvdG8gbmV4dDsKIAogICAgICAgaWYgKGtleWZpbGVfc2l6ZSAhPSAwKQog
CXsKIAkgIGlmIChrZXlmaWxlX3NpemUgPiAoa2V5ZmlsZS0+c2l6ZSAtIGtleWZpbGVfb2Zmc2V0
KSkKLQkgICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX0ZJTEVfUkVBRF9FUlJPUiwKLQkJ
CSAgICAgICBOXygia2V5ZmlsZSBpcyB0b28gc21hbGw6IHJlcXVlc3RlZCAlbGx1IGJ5dGVzLCIK
LQkJCQkgICIgYnV0IHRoZSBmaWxlIG9ubHkgaGFzICUiIFBSSXVHUlVCX1VJTlQ2NF9UCi0JCQkJ
ICAiIGJ5dGVzIGxlZnQgYXQgb2Zmc2V0ICVsbHUiKSwKLQkJCSAgICAgICBrZXlmaWxlX3NpemUs
Ci0JCQkgICAgICAgKGdydWJfb2ZmX3QpIChrZXlmaWxlLT5zaXplIC0ga2V5ZmlsZV9vZmZzZXQp
LAotCQkJICAgICAgIGtleWZpbGVfb2Zmc2V0KTsKKwkJZ290byBuZXh0OwogCiAJICBjYXJncy5r
ZXlfbGVuID0ga2V5ZmlsZV9zaXplOwogCX0KQEAgLTEzNDUsMTIgKzEzMzAsMTYgQEAgZ3J1Yl9j
bWRfY3J5cHRvbW91bnQgKGdydWJfZXh0Y21kX2NvbnRleHRfdCBjdHh0LCBpbnQgYXJnYywgY2hh
ciAqKmFyZ3MpCiAKICAgICAgIGNhcmdzLmtleV9kYXRhID0gZ3J1Yl9tYWxsb2MgKGNhcmdzLmtl
eV9sZW4pOwogICAgICAgaWYgKGNhcmdzLmtleV9kYXRhID09IE5VTEwpCi0JcmV0dXJuIEdSVUJf
RVJSX09VVF9PRl9NRU1PUlk7CisJCWdvdG8gbmV4dDsKIAotICAgICAgaWYgKGdydWJfZmlsZV9y
ZWFkIChrZXlmaWxlLCBjYXJncy5rZXlfZGF0YSwgY2FyZ3Mua2V5X2xlbikgIT0gKGdydWJfc3Np
emVfdCkgY2FyZ3Mua2V5X2xlbikKLQlyZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9FUlJfRklMRV9S
RUFEX0VSUk9SLCAoTl8oImZhaWxlZCB0byByZWFkIGtleSBmaWxlIikpKTsKKyAgICAgIGlmIChn
cnViX2ZpbGVfcmVhZCAoa2V5ZmlsZSwgY2FyZ3Mua2V5X2RhdGEsIGNhcmdzLmtleV9sZW4pICE9
IChncnViX3NzaXplX3QpIGNhcmdzLmtleV9sZW4pIHsKKwkJY2FyZ3Mua2V5X2RhdGEgPSBOVUxM
OworCQljYXJncy5rZXlfbGVuID0gMDsKKwkJZ290byBuZXh0OworCX0KICAgICB9CiAKK25leHQ6
CiAgIGlmIChzdGF0ZVtPUFRJT05fSEVBREVSXS5zZXQpIC8qIGhlYWRlciAqLwogICAgIHsKICAg
ICAgIGlmIChzdGF0ZVtPUFRJT05fVVVJRF0uc2V0KQo=


--=-esh+WFmAo26y/t/22Wja
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--=-esh+WFmAo26y/t/22Wja--

