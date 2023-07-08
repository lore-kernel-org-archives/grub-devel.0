Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1qI8Qp-00044n-99
	for mharc-grub-devel@gnu.org; Sat, 08 Jul 2023 09:57:03 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8Qn-00044e-NK
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:57:01 -0400
Received: from mail-vk1-xa35.google.com ([2607:f8b0:4864:20::a35])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qI8Qm-0008TS-8t
 for grub-devel@gnu.org; Sat, 08 Jul 2023 09:57:01 -0400
Received: by mail-vk1-xa35.google.com with SMTP id
 71dfb90a1353d-47e106c3f56so1097834e0c.2
 for <grub-devel@gnu.org>; Sat, 08 Jul 2023 06:56:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1688824619; x=1691416619;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=osiUqoqdTKprPSoJF/aPR0TMyaNJXl9d71Yt+oZ2Ir0=;
 b=Trdhx7ybNp4t8oLM2E2b+8ycB0vJE4WCC5HrMAy20rqm722KDp8pzrSWIGqUOlpDw8
 3f43AkGNg3gFLnQCvNB8iApkcwWaSATwvj4663Qshg3hN8quJkXDKyLw410VW9I+2QlY
 GGTddPNBAo4Rj5uQubotxxk4FSJQt/dXOdXdDSvkqA8N7WY5KigyB3HFIypm+uDKNUTP
 TekqK0QeOxG1FYun5rnZBNodSgNOMY5LYx0S/Dw3O11jwAn1oCs8LfStMEeT8XMXHT0g
 Dw3tsSoUR7FlpZ7vvFvMjtNI0sQHDFEgEtvmDd8IVx7hY1rNWXr/Q+ajdN2BrgF8IhHT
 xN5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1688824619; x=1691416619;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=osiUqoqdTKprPSoJF/aPR0TMyaNJXl9d71Yt+oZ2Ir0=;
 b=XS0XNbIPXR4Q167DeSmT6EwjwZEclAwKh9FNjFkJ2nekQDSNuPocCv6g3GrJuCmGnU
 eAqu6fZl2Ez4RS9R9507fzH7Q8YwyuSLJRQRHqUssfcN1ahN/aYO8AFoe4Nolk6oEYzu
 NrU65LqKzlONrujm51sVtkkxADe6n6/Gtvm+bGfCg0fK6UMUhIWtKjfkSutmsiYciR2E
 sRQPRfZUE6RuIpnyxTnW8nE0A87rwVgDe+dnWaveoCDWK3cuTbKdngDtzKz+Jm2tb+4w
 lTAMnu3KbWrJm/PYTEOSscq/DBXEtMNHATRhIn/kMBWQG6cnMSeFjWZsWm8cCF9Q8zVF
 zupw==
X-Gm-Message-State: ABy/qLaeaDBUuoDQMopjHl73woBgQ85rf86zBqb2IKv+vdk8+8E2oBgO
 DqT/ZIrcOYVfoB7x9zmozUf0pHOVa6iNvMnwP2qosbmxXQQ=
X-Google-Smtp-Source: APBJJlEg0xusNjbDvEQmwvWTilZTVmbZEEAwSPQnPzFtXAGk2lBx4jwD+d9rlCE8VTV01Kr7P2Pls2ulxVNm+eDstV8=
X-Received: by 2002:a1f:5e52:0:b0:47e:1425:12a7 with SMTP id
 s79-20020a1f5e52000000b0047e142512a7mr5149706vkb.5.1688824618783; Sat, 08 Jul
 2023 06:56:58 -0700 (PDT)
MIME-Version: 1.0
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sat, 8 Jul 2023 15:56:48 +0200
Message-ID: <CAEaD8JP68CA=NnDhMMc3Ge57qSAMUCv0wwrhWnQPnmhN3yWJVQ@mail.gmail.com>
Subject: [PATCH 4/4] ZFS: Check bonus type in addition to dnode type
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="0000000000007db4b105fffa1f3f"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a35;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa35.google.com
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
X-List-Received-Date: Sat, 08 Jul 2023 13:57:01 -0000

--0000000000007db4b105fffa1f3f
Content-Type: multipart/alternative; boundary="0000000000007db4af05fffa1f3d"

--0000000000007db4af05fffa1f3d
Content-Type: text/plain; charset="UTF-8"



--0000000000007db4af05fffa1f3d
Content-Type: text/html; charset="UTF-8"

<div dir="auto"></div>

--0000000000007db4af05fffa1f3d--

--0000000000007db4b105fffa1f3f
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0004-ZFS-Check-bonustype-in-addition-to-dnode-type.patch"
Content-Disposition: attachment; 
	filename="0004-ZFS-Check-bonustype-in-addition-to-dnode-type.patch"
Content-Transfer-Encoding: base64
Content-ID: <18935ca70b7cb2ab9bc1>
X-Attachment-Id: 18935ca70b7cb2ab9bc1

RnJvbSAxMzMzYjM0YTNlZjBjZDVjNzQ0NDdlOGI3YTQ0N2I0NjQwMzA1NjZlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogVGh1LCA2IEp1bCAyMDIzIDE3OjE2OjAwICswMjAwClN1YmplY3Q6IFtQQVRDSCA0
LzRdIFpGUzogQ2hlY2sgYm9udXN0eXBlIGluIGFkZGl0aW9uIHRvIGRub2RlIHR5cGUKClNvbWUg
ZG5vZGVzIGFyZSBzaGFyZWQgd2l0aCBwcm9wZXJ0aWVzIHphcC4gVGhpcyBpcyB1c2VkCmUuZy4g
Zm9yIHF1b3Rhcy4gVGhlbiBkbm9kZSB0eXBlIGlzIDB4YzQgYW5kIEdSVUIgc3R1bWJsZXMgb24K
dGhpcy4gQ2hlY2sgYm9udXMgdHlwZSBhbmQgaWYgaXQncyBvayB0aGVuIGlnbm9yZSBkbm9kZSB0
eXBlIG1pc21hdGNoCgpTaWduZWQtb2ZmLWJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVy
QGdtYWlsLmNvbT4KLS0tCiBncnViLWNvcmUvZnMvemZzL3pmcy5jIHwgMTggKysrKysrKysrKysr
Ky0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMTMgaW5zZXJ0aW9ucygrKSwgNSBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMvemZzL3pmcy5jIGIvZ3J1Yi1jb3JlL2ZzL3pmcy96
ZnMuYwppbmRleCAyMjFjOTE0Y2IuLmI1NDUzZTAwNiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Zz
L3pmcy96ZnMuYworKysgYi9ncnViLWNvcmUvZnMvemZzL3pmcy5jCkBAIC0zMzgyLDggKzMzODIs
MTEgQEAgZG5vZGVfZ2V0X2Z1bGxwYXRoIChjb25zdCBjaGFyICpmdWxscGF0aCwgc3RydWN0IHN1
YnZvbHVtZSAqc3Vidm9sLAogICAgICAgaWYgKCFlcnIpCiAJZXJyID0gemFwX2xvb2t1cCAoJnN1
YnZvbC0+bWRuLCBzbmFwbmFtZSwgJmhlYWRvYmosIGRhdGEsIDApOwogICAgICAgaWYgKCFlcnIp
Ci0JZXJyID0gZG5vZGVfZ2V0ICgmKGRhdGEtPm1vcyksIGhlYWRvYmosIERNVV9PVF9EU0xfREFU
QVNFVCwKKwllcnIgPSBkbm9kZV9nZXQgKCYoZGF0YS0+bW9zKSwgaGVhZG9iaiwgMCwKIAkJCSAm
c3Vidm9sLT5tZG4sIGRhdGEpOworICAgICAgaWYgKCFlcnIgJiYgc3Vidm9sLT5tZG4uZG4uZG5f
dHlwZSAhPSBETVVfT1RfRFNMX0RBVEFTRVQgJiYgc3Vidm9sLT5tZG4uZG4uZG5fYm9udXN0eXBl
ICE9IERNVV9PVF9EU0xfREFUQVNFVCkKKwlyZXR1cm4gZ3J1Yl9lcnJvcihHUlVCX0VSUl9CQURf
RlMsICJpbmNvcnJlY3QgZGF0YXNldCBkbm9kZSB0eXBlIik7CisKICAgICAgIGlmIChlcnIpCiAJ
ewogCSAgZ3J1Yl9mcmVlIChmc25hbWUpOwpAQCAtNDAxNSw3ICs0MDE4LDcgQEAgZmlsbF9mc19p
bmZvIChzdHJ1Y3QgZ3J1Yl9kaXJob29rX2luZm8gKmluZm8sCiAKICAgaW5mby0+ZGlyID0gMTsK
IAotICBpZiAobWRuLmRuLmRuX3R5cGUgPT0gRE1VX09UX0RTTF9ESVIpCisgIGlmIChtZG4uZG4u
ZG5fdHlwZSA9PSBETVVfT1RfRFNMX0RJUiB8fCBtZG4uZG4uZG5fYm9udXN0eXBlID09IERNVV9P
VF9EU0xfRElSKQogICAgIHsKICAgICAgIGhlYWRvYmogPSBncnViX3pmc190b19jcHU2NCAoKChk
c2xfZGlyX3BoeXNfdCAqKSBETl9CT05VUyAoJm1kbi5kbikpLT5kZF9oZWFkX2RhdGFzZXRfb2Jq
LCBtZG4uZW5kaWFuKTsKIApAQCAtNDE2Nyw4ICs0MTcwLDEwIEBAIGl0ZXJhdGVfemFwX2ZzIChj
b25zdCBjaGFyICpuYW1lLCBncnViX3VpbnQ2NF90IHZhbCwKICAgICAgIGdydWJfZXJybm8gPSAw
OwogICAgICAgcmV0dXJuIDA7CiAgICAgfQotICBpZiAobWRuLmRuLmRuX3R5cGUgIT0gRE1VX09U
X0RTTF9ESVIpCisgIGlmIChtZG4uZG4uZG5fdHlwZSAhPSBETVVfT1RfRFNMX0RJUiAmJiBtZG4u
ZG4uZG5fYm9udXN0eXBlICE9IERNVV9PVF9EU0xfRElSKSB7CisgICAgZ3J1Yl9kcHJpbnRmICgi
emZzIiwgInR5cGUgPSAweCV4LCB2YWwgPSAweCVsbHhcbiIsIG1kbi5kbi5kbl90eXBlLCAobG9u
ZyBsb25nKXZhbCk7CiAgICAgcmV0dXJuIDA7CisgIH0KIAogICBlcnIgPSBmaWxsX2ZzX2luZm8g
KCZpbmZvLCAmbWRuLCBjdHgtPmRhdGEpOwogICBpZiAoZXJyKQpAQCAtNDE5OCw3ICs0MjAzLDcg
QEAgaXRlcmF0ZV96YXBfc25hcCAoY29uc3QgY2hhciAqbmFtZSwgZ3J1Yl91aW50NjRfdCB2YWws
CiAgICAgICByZXR1cm4gMDsKICAgICB9CiAKLSAgaWYgKG1kbi5kbi5kbl90eXBlICE9IERNVV9P
VF9EU0xfREFUQVNFVCkKKyAgaWYgKG1kbi5kbi5kbl90eXBlICE9IERNVV9PVF9EU0xfREFUQVNF
VCAmJiBtZG4uZG4uZG5fYm9udXN0eXBlICE9IERNVV9PVF9EU0xfREFUQVNFVCkKICAgICByZXR1
cm4gMDsKIAogICBlcnIgPSBmaWxsX2ZzX2luZm8gKCZpbmZvLCAmbWRuLCBjdHgtPmRhdGEpOwpA
QCAtNDI3MCw3ICs0Mjc1LDEwIEBAIGdydWJfemZzX2RpciAoZ3J1Yl9kZXZpY2VfdCBkZXZpY2Us
IGNvbnN0IGNoYXIgKnBhdGgsCiAKICAgICAgIHphcF9pdGVyYXRlX3U2NCAoJmRuLCBpdGVyYXRl
X3phcF9mcywgZGF0YSwgJmN0eCk7CiAKLSAgICAgIGVyciA9IGRub2RlX2dldCAoJihkYXRhLT5t
b3MpLCBoZWFkb2JqLCBETVVfT1RfRFNMX0RBVEFTRVQsICZkbiwgZGF0YSk7CisgICAgICBlcnIg
PSBkbm9kZV9nZXQgKCYoZGF0YS0+bW9zKSwgaGVhZG9iaiwgMCwgJmRuLCBkYXRhKTsKKyAgICAg
IGlmICghZXJyICYmIGRuLmRuLmRuX3R5cGUgIT0gRE1VX09UX0RTTF9EQVRBU0VUICYmIGRuLmRu
LmRuX2JvbnVzdHlwZSAhPSBETVVfT1RfRFNMX0RBVEFTRVQpCisJcmV0dXJuIGdydWJfZXJyb3Io
R1JVQl9FUlJfQkFEX0ZTLCAiaW5jb3JyZWN0IGRhdGFzZXQgZG5vZGUgdHlwZSIpOworCiAgICAg
ICBpZiAoZXJyKQogCXsKIAkgIHpmc191bm1vdW50IChkYXRhKTsKLS0gCjIuMzkuMgoK
--0000000000007db4b105fffa1f3f--

