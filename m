Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4B3F3C369CB
	for <grub-devel@archiver.kernel.org>; Sat, 26 Apr 2025 11:36:00 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u8dog-0001AH-LE; Sat, 26 Apr 2025 07:35:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8dob-00019r-L3
 for grub-devel@gnu.org; Sat, 26 Apr 2025 07:35:26 -0400
Received: from mail-ej1-x635.google.com ([2a00:1450:4864:20::635])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u8doZ-0000Up-UU
 for grub-devel@gnu.org; Sat, 26 Apr 2025 07:35:25 -0400
Received: by mail-ej1-x635.google.com with SMTP id
 a640c23a62f3a-ace98258d4dso11139566b.2
 for <grub-devel@gnu.org>; Sat, 26 Apr 2025 04:35:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1745667321; x=1746272121; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=GoNNF1nwHxg0EYHAj3k1oAiYMmflW9GieoaCPxusA1E=;
 b=VwEkr216KLpIrMOw3XFHO06xEa9/iEkRFQjoVanHgXHbFizT/uptaj718Q0myTiYNE
 HI/Xi8uq5hiVerP8Zx4MbhpRQTqvG0UCwQHDnG/Kunvl8L+a4ZLkW9jcfMF7gr0+6wAn
 Il0w1YD8QVB3+5HFtiHIhDLfzzmdMlbDWI8g6Cm0qhoq3TeaNdO/AF/sV2sF10HHXpEs
 YvYcdnKth7j9xEld0QOlaiqDNO3ZkFIfQkJLc9kOAGCDNHtfm1bsm0vIdj1GMmKd6wMP
 q3+EdsiIjSHJo38d01kh9CZf69Y1BhV77evAI67ThKbwZ9dJ5Le1wSMcGmx3d4IzGwwh
 k7KA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1745667321; x=1746272121;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=GoNNF1nwHxg0EYHAj3k1oAiYMmflW9GieoaCPxusA1E=;
 b=FsuYbL/A4bRyHSmSazr6ISCSjA/XV28Q9aTVcI678bUF1RVc87IESDk5tztGGTjvEF
 RdFv8TcJ2R0kZA3NjVRi+uSUud0TF+8XCdoPunS3A5b4EXS/u7f4txKeLOJQCwXe3Eru
 c+09b5L+D62pg9djhDYn6rjN+bEQCvWRoUHCiwBz+leiV/4ggXIiLK6WNO9ij8ybKVWC
 0aXm40aeppcoO3MDHOIuPKXLZSwpsuoMsWkqipj3CH3xYkNGjaPYL5xegoD6PIxSNCsM
 AM6C4zONZG1tHhr2nRhqpOKH1MFI6hnGwQ+n+J7Y3SkGrpnE3nIjRZRKnFSk+yVsPcED
 v0SA==
X-Gm-Message-State: AOJu0Yw5G3N6RzjAZquYonSm1+3cPi9RpaViElvTx6xEq4X6CttXRHmQ
 juE9F+E3Z5STk4D9UBVd0Abrfk3ufsNhFIHdQIS3MxpRFl4ctTrKHudT3LU1lZBW9NP3t+iaH9s
 4hAvkldTi4wUHkCJHzO4+weWZdAOihv5r
X-Gm-Gg: ASbGnctjjQ5afgSFJGt9wEZyws8jeV1zZduDa5z0qTUX52HSZxk4qoWgc+rfr9sLaJd
 +9aLHlMgG76JtNfQyeCFjQCc2uHkZZ6hVux7sK/N85peN/XewmhfgIgLzqjhiOjwSts3VBB549x
 Qgut9PHX4lZRQDUvV/Q/94
X-Google-Smtp-Source: AGHT+IEybNDPYmn14ea184XaAC2v1qoSuC+XklwlPYUm0t2MB3eqZtDSAoRIn7FyMRMV70vShJtsSe/BInmkgXOigu8=
X-Received: by 2002:a17:906:d54f:b0:ac7:16ee:9112 with SMTP id
 a640c23a62f3a-ace70e801b9mr507171866b.0.1745667320584; Sat, 26 Apr 2025
 04:35:20 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Sat, 26 Apr 2025 14:35:09 +0300
X-Gm-Features: ATxdqUGuAfrOt5qtMEyDgjfdPtJoMvJa057xskQt7BYx9RDKQPhU9O6KlfewcQk
Message-ID: <CADnyKV99fvjOKbG4LtdSxtBt-m1FXT-e2k1vVBXr5rv7vu+V5A@mail.gmail.com>
Subject: [PATCH v2 1/1] loader/efi/linux: Enhance linux command error messages
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::635;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x635.google.com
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
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

d2hvb3BzLCBJIGp1c3QgcmVhbGl6ZWQgdGhlIGtlcm5lbCBpbWFnZSBiZWluZyB0cmFuc2ZlcnJl
ZCBjb250cm9sCndpdGggYFN0YXJ0SW1hZ2UoKWAsIGRvZXNuJ3QgcmV0dXJuIGEgbnVsbC10ZXJt
aW5hdGVkIHN0cmluZyBvbgpmYWlsdXJlIHdoZW4ga2VybmVsIGVmaXN0dWIgY2FsbHMgYEV4aXQo
KWAgaW4gY2FzZSBvZiBmYWlsdXJlLiBBbmQgdGhlCmtlcm5lbCBhbHdheXMgcmV0dXJucyBOVUxM
IGluIHRoZSBwbGFjZSB3ZSBleHBlY3RlZCBzdHJpbmcsIGluIGNhc2Ugb2YKZmFpbHVyZSB0aGF0
IG1ha2VzIHRoZSBrZXJuZWwgZWZpc3R1YiB0byBjYWxsIGBFeGl0KClgLiBTbyBpIG1vZGlmaWVk
Cm15IHByZXZpb3VzIHBhdGNoIHRvIGFkZHJlc3MgdGhpcy4KCk5PVEU6IHdlIG5lZWQgdG8gYXZv
aWQgcHJpbnRpbmcgZWZpIHN0YXR1cyBjb2RlIGFzIG11Y2ggYXMgcG9zc2libGUKYmVjYXVzZSB0
aGUgc3BlYyBkaWRuJ3QgZG9jdW1lbnQgd2VsbCBhbmQgbW9zdCBwZW9wbGUgd29uJ3QgZmluZCBt
dWNoCnVzZWZ1bCBpbmZvcm1hdGlvbiBvbiBvbmxpbmUgb3IgdGhlIHNwZWMuIFNvIHVzZSBlcnJv
ciBtZXNzYWdlcyBhcwptdWNoIGFzIHBvc3NpYmxlIGFuZCBwcmludCBzdGF0dXMgY29kZSBhcyBo
ZXggaWYgbmVjZXNzYXJ5LiBDdXJyZW50bHkKdGhvc2UgaSBtYWRlIHN0cmluZyBpcyB0aGUgb25l
IGkgdGhpbmsgbW9zdGx5IHRoZSBrZXJuZWwgIHdpbGwgcmV0dXJuCm9uIGZhaWx1cmUuCgpkaWZm
IC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXguYyBiL2dydWItY29yZS9sb2FkZXIv
ZWZpL2xpbnV4LmMKaW5kZXggNzhlYTA3Y2E4Li4wNjJhMDdmOWUgMTAwNjQ0Ci0tLSBhL2dydWIt
Y29yZS9sb2FkZXIvZWZpL2xpbnV4LmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvbGludXgu
YwpAQCAtMjExLDkgKzIxMSwxNSBAQCBncnViX2FyY2hfZWZpX2xpbnV4X2Jvb3RfaW1hZ2UgKGdy
dWJfYWRkcl90IGFkZHIsCmdydWJfc2l6ZV90IHNpemUsIGNoYXIgKmFyZ3MpCiAgc3RhdHVzID0g
Yi0+bG9hZF9pbWFnZSAoMCwgZ3J1Yl9lZmlfaW1hZ2VfaGFuZGxlLAogICAgICAgICAgICAgICAg
ICAgICAgICAgKGdydWJfZWZpX2RldmljZV9wYXRoX3QgKikgbWVtcGF0aCwKICAgICAgICAgICAg
ICAgICAgICAgICAgICh2b2lkICopIGFkZHIsIHNpemUsICZpbWFnZV9oYW5kbGUpOwotICBpZiAo
c3RhdHVzICE9IEdSVUJfRUZJX1NVQ0NFU1MpCi0gICAgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJf
RVJSX0JBRF9PUywgImNhbm5vdCBsb2FkIGltYWdlIik7Ci0KKworICBpZiAoc3RhdHVzICE9IEdS
VUJfRUZJX1NVQ0NFU1MpIHsKKyAgICAgICAgIGlmIChzdGF0dXMgPT0gR1JVQl9FRklfSU5WQUxJ
RF9QQVJBTUVURVIpCisgICAgICAgICAgICAgICByZXR1cm4gIGdydWJfZXJyb3IgKEdSVUJfRVJS
X0JBRF9BUkdVTUVOVCwgImludmFsaWQgYXJndW1lbnQiKTsKKyAgICAgICAgIGVsc2UgaWYgKHN0
YXR1cyA9PSBHUlVCX0VGSV9PVVRfT0ZfUkVTT1VSQ0VTKQorICAgICAgICAgICAgICAgcmV0dXJu
IGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9NRU1PUlksICJvdXQgb2YgcmVzb3VyY2VzIik7
CisgICAgICAgICBlbHNlCisgICAgICAgICAgICAgICByZXR1cm4gZ3J1Yl9lcnJvciAoR1JVQl9F
UlJfQkFEX09TLCAiY2Fubm90IGxvYWQgaW1hZ2UKMHglIiBQUkl4R1JVQl9FRklfVUlOVE5fVCwg
c3RhdHVzKTsKKyAgfQogIGdydWJfZHByaW50ZiAoImxpbnV4IiwgImxpbnV4IGNvbW1hbmQgbGlu
ZTogJyVzJ1xuIiwgYXJncyk7CgogIC8qIENvbnZlcnQgY29tbWFuZCBsaW5lIHRvIFVURi0xNi4g
Ki8KQEAgLTIzOCw3ICsyNDQsMTMgQEAgZ3J1Yl9hcmNoX2VmaV9saW51eF9ib290X2ltYWdlIChn
cnViX2FkZHJfdCBhZGRyLApncnViX3NpemVfdCBzaXplLCBjaGFyICphcmdzKQogIHN0YXR1cyA9
IGItPnN0YXJ0X2ltYWdlIChpbWFnZV9oYW5kbGUsIDAsIE5VTEwpOwoKICAvKiBXaGVuIHN1Y2Nl
c3NmdWwsIG5vdCByZWFjaGVkICovCi0gIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgInN0
YXJ0X2ltYWdlKCkgcmV0dXJuZWQgMHglIgpQUkl4R1JVQl9FRklfVUlOVE5fVCwgc3RhdHVzKTsK
KyAgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9JTlZBTElEX1BBUkFNRVRFUikKKyAgICAgICAgIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9BUkdVTUVOVCwgImludmFsaWQgYXJndW1lbnQiKTsKKyAg
ZWxzZSBpZiAoc3RhdHVzID09IEdSVUJfRUZJX09VVF9PRl9SRVNPVVJDRVMpCisgICAgICAgICBn
cnViX2Vycm9yIChHUlVCX0VSUl9PVVRfT0ZfTUVNT1JZLCAib3V0IG9mIG1lbW9yeSIpOworICBl
bHNlCisgICAgICAgICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfT1MsICJjYW5ub3Qgc3RhcnQg
aW1hZ2UgMHglIgpQUkl4R1JVQl9FRklfVUlOVE5fVCwgc3RhdHVzKTsKKwogIGdydWJfZWZpX2Zy
ZWVfcGFnZXMgKChncnViX2FkZHJfdCkgbG9hZGVkX2ltYWdlLT5sb2FkX29wdGlvbnMsCiAgICAg
ICAgICAgICAgICAgICAgICBHUlVCX0VGSV9CWVRFU19UT19QQUdFUyAobGVuKSk7CiAgbG9hZGVk
X2ltYWdlLT5sb2FkX29wdGlvbnMgPSBOVUxMOwoKQmVzdCByZWdhcmRzLCBraGFhbGlkCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
