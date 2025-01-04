Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 03A90E77188
	for <grub-devel@archiver.kernel.org>; Sat,  4 Jan 2025 20:13:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUAWt-0008Sf-5N; Sat, 04 Jan 2025 15:13:51 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAWp-0008Ko-VG
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:13:48 -0500
Received: from mail-wr1-x433.google.com ([2a00:1450:4864:20::433])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <simonpatp@gmail.com>)
 id 1tUAWn-0005AQ-2U
 for grub-devel@gnu.org; Sat, 04 Jan 2025 15:13:46 -0500
Received: by mail-wr1-x433.google.com with SMTP id
 ffacd0b85a97d-38633b5dbcfso12688116f8f.2
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 12:13:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1736021623; x=1736626423; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=vVqpYFcpBqb8f4ADzS3zPzG76mu6p8439qdfWv0XFGk=;
 b=MBdGjoR6OhNO5ZFE5ff1JZl7hZ+oOn6CPPNDxFMunadvb4uliD8lp9q4RBFdiUuN//
 1cFKwd4gM4TQIlBTPu2KNYQfffSusqKD1gndy8JAkfqfyVvwcA9bTJLRLkcukMsEIpMP
 CoFtRqc550i7fHrO07u+SnazAZsL9PTLc1iXIR34EX+wb3RiuFwLO43OX+l4Zh2gsw+E
 KWgRHDTc6Df0PSEK0Yl+OV7G8tEsa9wj6nevga+hC1Gb9+yabjQhTNj8siV0eaj2DkWc
 stTodNlLzAqzSCrmtWHLHaWpyFqJOnhsvx9sYN/HTqjpM1RQnTycYEXUSGIsQQTZZzko
 06jg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736021623; x=1736626423;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=vVqpYFcpBqb8f4ADzS3zPzG76mu6p8439qdfWv0XFGk=;
 b=m5fNXu6IJxfkfCIhooheZ4gYCecU029xRR3qjbJRZpqIUTlsve7RBlBJiIfz8yVFV7
 M4vVkzooGzltw61a6rKM72yPqEZqNScVJeYWGetx0k6gdL8SxxsTiny0kpzL9wqYI7e/
 j+h/BsCvvkQAh9KrcKuGEfyTmsxWLNPUNjT+n76paDkaJ+oqBYvYYTGq1JrZInhgXhGU
 6lIPvs/2tovN0WXZYG/gaHPLUv6y55ogLHHfuZjrOs0NuWdVoj1PgEzmr+viqqKuT+7L
 H2boY7WuDJ6ikOUm72u8mFR4zOcr6AI0ixU5p1IxvO6xIKkNoyIM2fWYal7uPQEtVKbg
 bXBA==
X-Forwarded-Encrypted: i=1;
 AJvYcCV16X74/vGivlwo/CQtoCajevuVk7N/5eqg7fwenjzLOM3n1vNNML97tf1Pa7D/IL2yyHOl/T6heI2e@gnu.org
X-Gm-Message-State: AOJu0Yyn6BNmM2yLiDap9i1sNPNnYQcI/nQ2WKJokQCAfrOlBIxUCt9h
 g1fG2H91UnOWf7VVThXOrwqDtjaqRNf9AyEytV68fD+OfjzYHVY50aierCt4wm0EmWTL6er9MvU
 FZsw5CdjxFoF3YH+5XVdZ3PxAYlM=
X-Gm-Gg: ASbGncvCOc6EynEQR6F9x1iU3ZzF/1qe2f9E4QHCE+NEqo2/EuSp60i7ntpbTxm9kFg
 UUMRQfFF6yUwcaOLIucY47k3/wwyfcEkhwag9OCEH72dxV9RUFiVsXkgC0A+6gzYELyB3
X-Google-Smtp-Source: AGHT+IEzvR1TG5WY8MgJwtsDf/5Ob9Csf0NkPzMTMIkZpbQmTbrAI/WsPeoYdZ5MHlRy8sBM4oQOKhA8TvtD6yUCeLw=
X-Received: by 2002:a5d:5e09:0:b0:385:f909:eb2c with SMTP id
 ffacd0b85a97d-38a223f7548mr47578443f8f.38.1736021622959; Sat, 04 Jan 2025
 12:13:42 -0800 (PST)
MIME-Version: 1.0
From: Patrick Plenefisch <simonpatp@gmail.com>
Date: Sat, 4 Jan 2025 15:13:31 -0500
Message-ID: <CAOCpoWeRBwVySmNh1ip4k-h-8_aLXpXpniS3u0dAbJJiNXXUBQ@mail.gmail.com>
Subject: [PATCH 4/6 v13] lvm: Add support for integrity lv
To: Scottie Shore <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>,
 The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::433;
 envelope-from=simonpatp@gmail.com; helo=mail-wr1-x433.google.com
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

bHYgbWF0Y2hpbmcgbXVzdCBiZSBkb25lIGFmdGVyIHByb2Nlc3NpbmcgdGhlIGlnbm9yZWQgZmVh
dHVyZQppbmRpcmVjdGlvbnMsIGFzIGludGVncml0eSB2b2x1bWVzICYgY2FjaGVzIG1heSBoYXZl
IHNldmVyYWwgbGV2ZWxzCm9mIGluZGlyZWN0aW9uIHRoYXQgdGhlIHNlZ21lbnRzIG11c3QgYmUg
c2hpZnRlZCB0aHJvdWdoLgoKU2lnbmVkLW9mZi1ieTogUGF0cmljayBQbGVuZWZpc2NoIDxzaW1v
bnBhdHBAZ21haWwuY29tPgpSZXZpZXdlZC1ieTogRGFuaWVsIEtpcGVyIDxkYW5pZWwua2lwZXJA
b3JhY2xlLmNvbT4KLS0tCiBncnViLWNvcmUvZGlzay9sdm0uYyB8IDcwICsrKysrKysrKysrKysr
KysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLS0tCiAxIGZpbGUgY2hhbmdlZCwgMzggaW5zZXJ0
aW9ucygrKSwgMzIgZGVsZXRpb25zKC0pCgpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2Rpc2svbHZt
LmMgYi9ncnViLWNvcmUvZGlzay9sdm0uYwppbmRleCAyODYxMzJkNzQuLjljOTM4Njc1MSAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMKKysrIGIvZ3J1Yi1jb3JlL2Rpc2svbHZtLmMK
QEAgLTgwNSw4ICs4MDUsMTQgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAog
ICAgICAgICAgICAgICBzZWctPm5vZGVzW3NlZy0+bm9kZV9jb3VudCAtIDFdLm5hbWUgPSB0bXA7
CiAgICAgICAgICAgICB9CiAgICAgICAgICAgICB9Ci0gICAgICAgICAgZWxzZSBpZiAoZ3J1Yl9t
ZW1jbXAgKHAsICJjYWNoZVwiIiwKLSAgICAgICAgICAgICAgICAgICBzaXplb2YgKCJjYWNoZVwi
IikgLSAxKSA9PSAwKQorICAgICAgICAgIC8qCisgICAgICAgICAgICogQ2FjaGUgYW5kIGludGVn
cml0eSBMVnMgaGF2ZSBleHRyYSBwYXJ0cyB0aGF0CisgICAgICAgICAgICogd2UgY2FuIGlnbm9y
ZSBmb3Igb3VyIHJlYWQtb25seSBhY2Nlc3MKKyAgICAgICAgICAgKi8KKyAgICAgICAgICBlbHNl
IGlmIChncnViX3N0cm5jbXAgKHAsICJjYWNoZVwiIiwKKyAgICAgICAgICAgICAgICAgICBzaXpl
b2YgKCJjYWNoZVwiIikgLSAxKSA9PSAwCisgICAgICAgICAgICAgICAgICAgfHwgZ3J1Yl9zdHJu
Y21wIChwLCAiaW50ZWdyaXR5XCIiLAorICAgICAgICAgICAgICAgICAgIHNpemVvZiAoImludGVn
cml0eVwiIikgLSAxKSA9PSAwKQogICAgICAgICAgICAgewogICAgICAgICAgICAgICBzdHJ1Y3Qg
aWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmUgPSBOVUxMOwoKQEAgLTkzNiwzNiAr
OTQyLDYgQEAgZ3J1Yl9sdm1fZGV0ZWN0IChncnViX2Rpc2tfdCBkaXNrLAogICAgICAgICB9CiAg
ICAgfQoKLSAgICAgIC8qIE1hdGNoIGx2cy4gICovCi0gICAgICB7Ci0gICAgc3RydWN0IGdydWJf
ZGlza2ZpbHRlcl9sdiAqbHYxOwotICAgIHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2MjsK
LSAgICBmb3IgKGx2MSA9IHZnLT5sdnM7IGx2MTsgbHYxID0gbHYxLT5uZXh0KQotICAgICAgZm9y
IChpID0gMDsgaSA8IGx2MS0+c2VnbWVudF9jb3VudDsgaSsrKQotICAgICAgICBmb3IgKGogPSAw
OyBqIDwgbHYxLT5zZWdtZW50c1tpXS5ub2RlX2NvdW50OyBqKyspCi0gICAgICAgICAgewotICAg
ICAgICBpZiAodmctPnB2cykKLSAgICAgICAgICBmb3IgKHB2ID0gdmctPnB2czsgcHY7IHB2ID0g
cHYtPm5leHQpCi0gICAgICAgICAgICB7Ci0gICAgICAgICAgICAgIGlmICghIGdydWJfc3RyY21w
IChwdi0+bmFtZSwKLSAgICAgICAgICAgICAgICAgICAgIGx2MS0+c2VnbWVudHNbaV0ubm9kZXNb
al0ubmFtZSkpCi0gICAgICAgICAgICB7Ci0gICAgICAgICAgICAgIGx2MS0+c2VnbWVudHNbaV0u
bm9kZXNbal0ucHYgPSBwdjsKLSAgICAgICAgICAgICAgYnJlYWs7Ci0gICAgICAgICAgICB9Ci0g
ICAgICAgICAgICB9Ci0gICAgICAgIGlmIChsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLnB2ID09
IE5VTEwpCi0gICAgICAgICAgZm9yIChsdjIgPSB2Zy0+bHZzOyBsdjI7IGx2MiA9IGx2Mi0+bmV4
dCkKLSAgICAgICAgICAgIHsKLSAgICAgICAgICAgICAgaWYgKGx2MSA9PSBsdjIpCi0gICAgICAg
ICAgICAgICAgY29udGludWU7Ci0gICAgICAgICAgICAgIGlmIChncnViX3N0cmNtcCAobHYyLT5u
YW1lLAotICAgICAgICAgICAgICAgICAgICAgICBsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLm5h
bWUpID09IDApCi0gICAgICAgICAgICBsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLmx2ID0gbHYy
OwotICAgICAgICAgICAgfQotICAgICAgICAgIH0KLQotICAgICAgfQoKICAgICAgIHsKICAgICBz
dHJ1Y3QgaWdub3JlZF9mZWF0dXJlX2x2ICppZ25vcmVkX2ZlYXR1cmU7CkBAIC0xMDE3LDYgKzk5
MywzNiBAQCBncnViX2x2bV9kZXRlY3QgKGdydWJfZGlza190IGRpc2ssCiAgICAgICB9CiAgICAg
ICB9CgorICAgICAgLyogTWF0Y2ggbHZzLiBNdXN0IGJlIGRvbmUgYWZ0ZXIgY2FjaGUgYW5kIGlu
dGVncml0eSBhcmUgZm91bmQgICovCisgICAgICB7CisgICAgc3RydWN0IGdydWJfZGlza2ZpbHRl
cl9sdiAqbHYxOworICAgIHN0cnVjdCBncnViX2Rpc2tmaWx0ZXJfbHYgKmx2MjsKKyAgICBmb3Ig
KGx2MSA9IHZnLT5sdnM7IGx2MTsgbHYxID0gbHYxLT5uZXh0KQorICAgICAgZm9yIChpID0gMDsg
aSA8IGx2MS0+c2VnbWVudF9jb3VudDsgaSsrKQorICAgICAgICBmb3IgKGogPSAwOyBqIDwgbHYx
LT5zZWdtZW50c1tpXS5ub2RlX2NvdW50OyBqKyspCisgICAgICAgICAgeworICAgICAgICBpZiAo
dmctPnB2cykKKyAgICAgICAgICBmb3IgKHB2ID0gdmctPnB2czsgcHY7IHB2ID0gcHYtPm5leHQp
CisgICAgICAgICAgICB7CisgICAgICAgICAgICAgIGlmICghIGdydWJfc3RyY21wIChwdi0+bmFt
ZSwKKyAgICAgICAgICAgICAgICAgICAgIGx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0ubmFtZSkp
CisgICAgICAgICAgICB7CisgICAgICAgICAgICAgIGx2MS0+c2VnbWVudHNbaV0ubm9kZXNbal0u
cHYgPSBwdjsKKyAgICAgICAgICAgICAgYnJlYWs7CisgICAgICAgICAgICB9CisgICAgICAgICAg
ICB9CisgICAgICAgIGlmIChsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLnB2ID09IE5VTEwpCisg
ICAgICAgICAgZm9yIChsdjIgPSB2Zy0+bHZzOyBsdjI7IGx2MiA9IGx2Mi0+bmV4dCkKKyAgICAg
ICAgICAgIHsKKyAgICAgICAgICAgICAgaWYgKGx2MSA9PSBsdjIpCisgICAgICAgICAgICAgICAg
Y29udGludWU7CisgICAgICAgICAgICAgIGlmIChncnViX3N0cmNtcCAobHYyLT5uYW1lLAorICAg
ICAgICAgICAgICAgICAgICAgICBsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLm5hbWUpID09IDAp
CisgICAgICAgICAgICBsdjEtPnNlZ21lbnRzW2ldLm5vZGVzW2pdLmx2ID0gbHYyOworICAgICAg
ICAgICAgfQorICAgICAgICAgIH0KKyAgICAgIH0KKwogICAgICAgZ3J1Yl9sdm1fZnJlZV9pZ25v
cmVkX2ZlYXR1cmVfbHZzIChpZ25vcmVkX2ZlYXR1cmVfbHZzKTsKICAgICAgIGlmIChncnViX2Rp
c2tmaWx0ZXJfdmdfcmVnaXN0ZXIgKHZnKSkKICAgICBnb3RvIGZhaWw0OwotLSAKMi4zOS41Cgpf
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVs
IG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21h
aWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
