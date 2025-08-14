Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 26A9CCA0EDC
	for <grub-devel@archiver.kernel.org>; Thu, 14 Aug 2025 22:12:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1umgAn-0001PH-Rv; Thu, 14 Aug 2025 18:11:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nagy.elemer.karoly@gmail.com>)
 id 1umele-0002Yw-Cl
 for grub-devel@gnu.org; Thu, 14 Aug 2025 16:41:46 -0400
Received: from mail-ej1-x631.google.com ([2a00:1450:4864:20::631])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nagy.elemer.karoly@gmail.com>)
 id 1umela-0001iM-BB
 for grub-devel@gnu.org; Thu, 14 Aug 2025 16:41:45 -0400
Received: by mail-ej1-x631.google.com with SMTP id
 a640c23a62f3a-afcb7ae31caso237897366b.3
 for <grub-devel@gnu.org>; Thu, 14 Aug 2025 13:41:39 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1755204098; x=1755808898; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=0dfKQVbmH30aCGvNBD0frRSTUPJMsr5uAkOpXNjBiVQ=;
 b=DcthfXYLqi5irxyrvygzi5hwGOq0l6O9UITXwoxKXPnjt0WTNk2PRJMaXHm1jIGQtD
 /234d+iAyuH7uV3hjlgLVkAocAmdZNx9lHbjbnEyy3ddfmunHEpK0zIJPBR4YOiQNcZr
 GNEd+1cp9S5y0PWz7l3bzc3lM08CWWujGNPHhL5nTZmlVDpug7iLeB0ufbnbvnETWJj0
 C3d7z+Q7TOYC3RNqQm//+pFi0EE6XkjWSA4EzHuzlOcUV6/tM6IKmZGib3wn/2Dzwvqj
 lgML6K1hdlPF58QytcLduAe+bchtz3nmn6tMMU5oORTUTTMTzbRX3oUZ9TGufPnzz2Ki
 nfwA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1755204098; x=1755808898;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=0dfKQVbmH30aCGvNBD0frRSTUPJMsr5uAkOpXNjBiVQ=;
 b=tZaNhMp2pabVy9ZsXkHTJgHZGpEiM+YaKLGqlzlGBqX9lfsqJFsIWr+D0RLwWAF33v
 3CGDXsZcZtEKBk3doDt1wcmrb/YmIdQsgZ3ba2ppNErw3SfLjf2IIPeVB2UNDnQKaSQr
 GB2greg+4h9g7ZNzTd6fvymKmXZOvT1Fk1g4ZKqjOHdNuM6/wxKgNNXy2+IFr7aztn4O
 3lA5ODqIzcsa1ECN96+MVWDsY7u8mippQmBZHWX9hzeM4dJm1DlsKMh9ttET5IBGTjz6
 EUQCvuKC6gZntS5eJ/lx+42ZFxqgqSJ8unGg6MvOXmZhVZX2Z3CsnZlFEZlRJsbFw59R
 O56g==
X-Gm-Message-State: AOJu0Yz9V6xgIn404akPWIkSTc6EUOL9Mmu4r59KZD5rUkNIHoOCTVHd
 rdmxHiIRXd4tsoCLmhmYhJsc7l1PzU6NlKBFBWPLaaspXhNUaKi8HecBTShARfwmBOMRRYX6Qyr
 J7OobbQxjrcQXlX6k7yRAk+E6rAZbgVgD5m+D
X-Gm-Gg: ASbGncsZT5byqwlzSs3HHIHwo9ZorUJW7ylHJYvtNacoH25Qbr0AWuuzXG6N2f22neO
 TBw7hvJC5wjxBKAZBicH2ZuDs0fXB6JDV2jE0pIdr4gkyqZG9pY/460WafMOlpOSZXqw/jAe58B
 l0xsBoB5uPdU29AsTYQO4GO2pS7NkXf/aWMyIio0P3ZahRlBMbxo7YsMY3Bh8TA9LK0fAFFkBix
 xSM7W5YnCVKDu6jNkY+4xmxeALv+ajCMZ6KyJZYL+lwTPgfLA==
X-Google-Smtp-Source: AGHT+IEsqbHDDMuAuVE05RpMGLduhRaE/SEI5OtZ4bJbHQbRuib24RxWhvnIWfRnWc5+QdrMqsZDB4DFvS706Eo2AdE=
X-Received: by 2002:a17:907:969f:b0:ae0:66e8:9ddb with SMTP id
 a640c23a62f3a-afcb97d28fcmr449582966b.19.1755204097890; Thu, 14 Aug 2025
 13:41:37 -0700 (PDT)
MIME-Version: 1.0
From: =?UTF-8?B?TmFneSBFbGVtw6lyIEvDoXJvbHk=?= <nagy.elemer.karoly@gmail.com>
Date: Thu, 14 Aug 2025 22:41:21 +0200
X-Gm-Features: Ac12FXx9MLBTZstt491edydbJNYZtsdK8DmpXn10mQjSgMYsKvoCTqFPHncYqM4
Message-ID: <CADJGEyH5=hO352HEAgfnaC6-JkBNmFF5OS2870Eeup2tW=fQ4A@mail.gmail.com>
Subject: wish: Xen support for ZST-compressed kernels
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::631;
 envelope-from=nagy.elemer.karoly@gmail.com; helo=mail-ej1-x631.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Thu, 14 Aug 2025 18:11:39 -0400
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

RGVhciBHUlVCIGRldmVsb3BlcnMhCgpYZW4gUHZHcnViMiBjYW4gbm90IGJvb3QgRGViaWFuIDEz
IFRyaXhpZSBrZXJuZWxzIChvbiBEZWJpYW4gRG9tMCwgYXQKbGVhc3QpIGFzIHRob3NlIGFyZSBj
b21wcmVzc2VkIHdpdGggenN0ZCBhbmQgbm90IHh6IGFuZCBzbyBwdmdydWIKZmFpbHMgd2l0aCAn
ZXJyb3I6IG5vdCB4ZW4gaW1hZ2UuJyAoRGViaWFuIGJ1ZyAjMTEwMjA2NikuCgpUaGlzIHNlZW1z
IHRvIG9yaWdpbmF0ZSBmcm9tIGdydWItY29yZS9sb2FkZXIvaTM4Ni94ZW5fZmlsZS5jIGxpbmUg
OTIKLSBhcyBJIHVuZGVyc3RhbmQsIFB2R3J1YjIgaXMgbm93IGludGVncmF0ZWQgaW50byBHTlUg
R1JVQi4KCkFzIHpzdGQgaGFzIGJlZW4gaW4gR1JVQiBmb3IgYSB3aGlsZSwgY291bGQgc29tZW9u
ZSBwbGVhc2UgaGVscCBtZQpwYXRjaCB0aGUgenN0ZCAgc3VwcG9ydCB0byB0aGUgeGVuIHB2Z3J1
Yj8gSSBhbHJlYWR5IGJ1aWx0CmdydWIteDg2XzY0LXhlbi5iaW4gZnJvbSB0aGUgbGF0ZXN0IGdp
dCBzb3VyY2UgYnV0IEkgd291bGQgcmF0aGVyIG5vdApsZWFybiB0aGUgaW50ZXJuYWxzIG9mIEdS
VUIgaWYgc29tZW9uZSBhbHJlYWR5IGtub3dzIGl0IGFuZCBjb3VsZApwYXRjaCB0aGlzIGNsZWFu
bHkgOykKClRoYW5rIHlvdSA7KQoKQmVzdCB3aXNoZXM6CkVsbWFyCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
