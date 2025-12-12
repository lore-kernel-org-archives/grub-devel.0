Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EDFF4D44149
	for <grub-devel@archiver.kernel.org>; Fri, 12 Dec 2025 09:01:52 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vTz1q-00037a-Qo; Fri, 12 Dec 2025 04:01:34 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vTz1X-000352-CP
 for grub-devel@gnu.org; Fri, 12 Dec 2025 04:01:16 -0500
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vTz1S-0003iR-RF
 for grub-devel@gnu.org; Fri, 12 Dec 2025 04:01:14 -0500
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-b7370698a8eso127191066b.0
 for <grub-devel@gnu.org>; Fri, 12 Dec 2025 01:01:07 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1765530066; x=1766134866; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=yw68oxyF9RjryNk2JmIVMg9vNTj2SDZjNN8QgqNnvcM=;
 b=CUmJjGZBbEPmS7Z7Z/eu2grOm+xS4rOsY6T2tW3Zw2CVvb+tQcmAZAP1EmYfMjqVXz
 oyo8Exip0T2FfG9jCFNOdO00xInxjUGVZZUJnarTOBYsvh8NiFeRdD/6JFqaynskV61m
 11Y25+QypQYlNv9LqcrT44TtMrVa1utKGL4U4vSq+hYsz5X7TuZ4uL2StSVlMwqdwX/r
 wgqR728dElVIaZkqn/vwljH3U2qzFWwlBkQPYp9bp9kUYL3rG6OaB9MvQrQb6VYwLH8y
 L8KiU8rXUI/YPLKhRBwoL2CYQ1oOI1QnZlrFwCPgt+pX6JrfvOB+ZUElSoxnjJWaaPnC
 wXVQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1765530066; x=1766134866;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=yw68oxyF9RjryNk2JmIVMg9vNTj2SDZjNN8QgqNnvcM=;
 b=mgztVzEIttbYqfR3XYsScRMirS2uAtrX7pBgJkY5C3XSI+RNFWiMb2MFwq3wxYKmla
 DbC9lTbH2rAr+tc6bo2s8CsbMkEB0YtaWAfLQB0uIT+Ubi+BhToDtNvVQIexJMTfnL+M
 9CRBU40GrufQlRXM1dzTzO04PVkzSNOmMQUNp7zOjHbHxgbWn8RCQh1Liss1jMMH/Ga+
 MEcOICv1h6v+gQ6WTl0JDbzcb+bzdUzhoyu6kbog3X2N2SWve1D7tbTv/Lvec/61duZI
 tCV8TSakmr4kThZ/Gq6pSzMEmNWACZQHLacniojAblQsRQo10PR/Uy9vd3d9FdVY1FCE
 Ty9Q==
X-Gm-Message-State: AOJu0Yxkym/WezivmqwPA5YLwi/47YNWUoe7ajmYegFHoWCPoCBau4qB
 746Q8dN/Qn1ZCKmjt9Nie9YpTh8ax1g8E+O5P1CijptLWZkju7IYLfUvO3ZdeQgrW7alyXr3AzO
 1ho6qJa0=
X-Gm-Gg: AY/fxX58sIP3SwTm92eGcwGBPQ3clR2YA/niCN5MZS2I3sFAChvJuoZjChHlaMOZHzQ
 Bciq4mNiWqjkhYWG48Ax0uANhE+SILTSfSFcyCIppWeBcs5bZOXxSdlr/C/tr/BQ0aNLCSworBv
 cb+EYM6QKcP8H4GkpaTvpVMt66/7mWn1cjqa7SUdeYynS1skZrJxw1EBkHwfEQALLIlbIZwZK5b
 O0i31rQdw5kbNSwgp2DWgwCsxXRCiL5RlPefExreYEn0I1z8zgfV2ZmJhvwsb/zKVO+ClxEZ9IX
 QWJedj2+VmcdBmOcuBf3AGrEKYYoeTb2f/rRGIQgqzB4PztmI38MPaEGs9Hg6k/qR1PDHR96f7f
 JrMlVznYnBee9Q0/F09EUWKj07o+yeNHUJ2hgiwUBLZ+UT9zAhEWBf9QUuCartsYaK9kDmje7Em
 bHpCejAXSMA5uKDEVOgWpyM5Io2rldEA==
X-Google-Smtp-Source: AGHT+IFpWydhB4rdICBoBqt4ucanLNoxT/td+mrV3Gr/KIYsRzhYodOf0QxoCnUKGj6MPXHMRJX57g==
X-Received: by 2002:a17:907:7b8a:b0:b73:6998:7bcd with SMTP id
 a640c23a62f3a-b7d236ae47emr108507566b.23.1765530066114; 
 Fri, 12 Dec 2025 01:01:06 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 a640c23a62f3a-b7cfa51757asm507398866b.45.2025.12.12.01.01.05
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Dec 2025 01:01:05 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH 2/2] blsuki: search default location on XBOOTLDR partition,
 even if entries found on ESP
Date: Fri, 12 Dec 2025 11:00:50 +0200
Message-ID: <20251212090050.2893967-3-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251212090050.2893967-1-radoslav.kolev@suse.com>
References: <20251212090050.2893967-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=radoslav.kolev@suse.com; helo=mail-ej1-x62b.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, alec.r.brown@oracle.com,
 pjones@redhat.com, 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDkgKysrKysrKy0tCiAxIGZpbGUgY2hh
bmdlZCwgNyBpbnNlcnRpb25zKCspLCAyIGRlbGV0aW9ucygtKQoKZGlmZiAtLWdpdCBhL2dydWIt
Y29yZS9jb21tYW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRl
eCBkYjVhYjNhNWMuLmM3ZTg5MjFkMCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Js
c3VraS5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtMTA2LDYgKzEwNiw3
IEBAIHN0cnVjdCByZWFkX2VudHJ5X2luZm8KICAgY29uc3QgY2hhciAqZGlybmFtZTsKICAgZW51
bSBibHN1a2lfY21kX3R5cGUgY21kX3R5cGU7CiAgIGdydWJfZmlsZV90IGZpbGU7CisgIGJvb2wg
ZW50cnlfZm91bmQ7CiB9OwogCiBzdHJ1Y3QgZmluZF9lbnRyeV9pbmZvCkBAIC02MzUsNyArNjM2
LDEwIEBAIGJsc3VraV9yZWFkX2VudHJ5IChjb25zdCBjaGFyICpmaWxlbmFtZSwKICNlbmRpZgog
CiAgIGlmIChlcnIgPT0gR1JVQl9FUlJfTk9ORSkKLSAgICBibHN1a2lfYWRkX2VudHJ5IChlbnRy
eSk7CisgICAgeworICAgICAgYmxzdWtpX2FkZF9lbnRyeSAoZW50cnkpOworICAgICAgaW5mby0+
ZW50cnlfZm91bmQgPSB0cnVlOworICAgIH0KICAgZWxzZQogICAgIGdydWJfZnJlZSAoZW50cnkp
OwogCkBAIC0xMjAwLDYgKzEyMDQsNyBAQCBibHN1a2lfZmluZF9lbnRyeSAoc3RydWN0IGZpbmRf
ZW50cnlfaW5mbyAqaW5mbywgYm9vbCBlbmFibGVfZmFsbGJhY2ssIGVudW0gYmxzdQogICAgICAg
ZGlyX2ZzID0gaW5mby0+ZnM7CiAgICAgICByZWFkX2VudHJ5X2luZm8uZGV2aWQgPSBpbmZvLT5k
ZXZpZDsKICAgICAgIHJlYWRfZW50cnlfaW5mby5jbWRfdHlwZSA9IGNtZF90eXBlOworICAgICAg
cmVhZF9lbnRyeV9pbmZvLmVudHJ5X2ZvdW5kID0gZmFsc2U7CiAKICAgICAgIHIgPSBkaXJfZnMt
PmZzX2RpciAoZGlyX2RldiwgcmVhZF9lbnRyeV9pbmZvLmRpcm5hbWUsIGJsc3VraV9yZWFkX2Vu
dHJ5LAogCQkJICAmcmVhZF9lbnRyeV9pbmZvKTsKQEAgLTEyMTUsNyArMTIyMCw3IEBAIGJsc3Vr
aV9maW5kX2VudHJ5IChzdHJ1Y3QgZmluZF9lbnRyeV9pbmZvICppbmZvLCBib29sIGVuYWJsZV9m
YWxsYmFjaywgZW51bSBibHN1CiAgICAgICAgKiBjYW4gZmluZCB0aGUgZmlsZXMgdGhlcmUuIElm
IHdlIGNhbid0IGZpbmQgVUtJIGVudHJpZXMsIGZhbGxiYWNrIHRvCiAgICAgICAgKiAiL0VGSS9M
aW51eCIgb24gdGhlIEVGSSBzeXN0ZW0gcGFydGl0aW9uLgogICAgICAgICovCi0gICAgICBpZiAo
ZW50cmllcyA9PSBOVUxMICYmIGZhbGxiYWNrID09IGZhbHNlICYmIGVuYWJsZV9mYWxsYmFjayA9
PSB0cnVlKQorICAgICAgaWYgKCByZWFkX2VudHJ5X2luZm8uZW50cnlfZm91bmQgPT0gZmFsc2Ug
JiYgZmFsbGJhY2sgPT0gZmFsc2UgJiYgZW5hYmxlX2ZhbGxiYWNrID09IHRydWUpCiAJewogCSAg
aWYgKGNtZF90eXBlID09IEJMU1VLSV9CTFNfQ01EKQogCSAgICBjbWRfZGlyID0gR1JVQl9CTFNf
Q09ORklHX1BBVEg7Ci0tIAoyLjUxLjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5v
cmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
