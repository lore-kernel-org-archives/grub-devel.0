Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7A8DCC4332F
	for <grub-devel@archiver.kernel.org>; Tue, 31 Oct 2023 21:12:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qxw1R-00017s-91; Tue, 31 Oct 2023 17:11:37 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxw1P-00017J-PK
 for grub-devel@gnu.org; Tue, 31 Oct 2023 17:11:35 -0400
Received: from mail-pj1-x1033.google.com ([2607:f8b0:4864:20::1033])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qxw1O-00052h-EV
 for grub-devel@gnu.org; Tue, 31 Oct 2023 17:11:35 -0400
Received: by mail-pj1-x1033.google.com with SMTP id
 98e67ed59e1d1-2800c221af2so3608821a91.0
 for <grub-devel@gnu.org>; Tue, 31 Oct 2023 14:11:34 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1698786692; x=1699391492; darn=gnu.org;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=JoiUGTVbkSUEu1BGDvme/OTeTuoYaL8h9LU6HjLiyr0=;
 b=HlkRjmoAT85JAIu7EvTiUUyBsMyETtWjT6GHp+gNQ1HhEA0g4RbfKIRJcfUPVQOHgG
 9aQG01tID48RiCouZyUsonssgWz4Jauqz814VQWdlSeS0Tykpk4PMkKaI1IxAi1BAZBj
 LCx6ylZJo7i6cXvWEhqRg3UL1y5GeLZs7vYjr4N5s0mP7sAbIDvCNG6rUwd03FbEHERi
 +nMMXnvSiw/2obvFuDPnboTWRtA6C+Hv0AmKw2FNDvwQZlYYWx7pAYRs7YjmZoOvtFz5
 hOGUu8pmrI/rng8QZ5rOUw+z4wrBkvvEeCe8dUkEkwHOoGKao8GGdkMBAAMjhIuQjaoJ
 SdxA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1698786692; x=1699391492;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=JoiUGTVbkSUEu1BGDvme/OTeTuoYaL8h9LU6HjLiyr0=;
 b=elQSxHuyOKgOnz9pmRIpFdlz0YUbTneH1domFSDV/9zquKjTnahKJWCoJ8VMat1iQ5
 s6lqllKReNfQ5dFMUffV4bjk4XBJ+GedASqmML2FtKuz2OUsWXsLmdpdxuy0sAB0EGAy
 4cT9vKpxL+a96vohKWUW+RaTOo20hGXFi+X8S+1N8AxipANajWIPDobX3GVeH2x5RWYV
 WNwXI/llveJapBmFHL6kHiNyYuhfTCZgaYU79VFbAZTqdzK9B3qPqJCYHMJcdXxoxGf+
 yo+baIGkcbpTZJPO/Lfk+yUx37lRFCdyS/INeROCvd3tMQ+9PfEoF0roswsaKfPAHel/
 qmUQ==
X-Gm-Message-State: AOJu0Yzz6aC+yvp34+Z6PKe5QmivtzQ4SiLkPzC47gOyN4kVJ8fNW16q
 CD08RpmlU2HfONvsAClgqvaWeO3TgznW3SISJ8cfFLKPa7fzgQ==
X-Google-Smtp-Source: AGHT+IF9/JuPvL+dYgqapR4GHAQVNK3T4QaK+BwmRRPpQeQc+ns60Cr/ukWI+I+PIqxK9EqMJHI2RirsNk+KQfSpa6o=
X-Received: by 2002:a17:90a:950c:b0:27d:e29:8352 with SMTP id
 t12-20020a17090a950c00b0027d0e298352mr10583316pjo.45.1698786691771; Tue, 31
 Oct 2023 14:11:31 -0700 (PDT)
MIME-Version: 1.0
References: <20230717103233.1292219-1-mchauras@linux.ibm.com>
In-Reply-To: <20230717103233.1292219-1-mchauras@linux.ibm.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 31 Oct 2023 22:11:19 +0100
Message-ID: <CAEaD8JMYL_8AAEAGM0yXkAMo=4MVzKc5qD8s_evt17iAgXNdPw@mail.gmail.com>
Subject: Re: [PATCH v3] ieee1275/ofdisk: retry on open and read failure
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2607:f8b0:4864:20::1033;
 envelope-from=phcoder@gmail.com; helo=mail-pj1-x1033.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

PiArICAgIHsKPiArICAgICAgZXJyID0gZ3J1Yl9vZmRpc2tfb3Blbl9yZWFsIChuYW1lLCBkaXNr
KTsKPiArICAgICAgY29udCA9IGdydWJfZ2V0X3RpbWVfbXMgKCkgPCB0aW1lb3V0Owo+ICsgICAg
ICBpZiAoZXJyID09IEdSVUJfRVJSX1VOS05PV05fREVWSUNFICYmIGNvbnQpCj4gKyAgICAgICAg
ewo+ICsgICAgICAgICAgZ3J1Yl9kcHJpbnRmICgib2ZkaXNrIiwiRmFpbGVkIHRvIG9wZW4gZGlz
ayAlcy4gUmV0cnlpbmcuLi5cbiIsIG5hbWUpOwo+ICsgICAgICAgICAgZ3J1Yl9lcnJubyA9IEdS
VUJfRVJSX05PTkU7Cj4gKyAgICAgICAgfQo+ICsgICAgICBlbHNlCj4gKyAgICAgICAgICBicmVh
azsKPiArICAgICAgZ3J1Yl9taWxsaXNsZWVwICgxMDAwKTsKCkNhbiB5b3UgbWFrZSB0aGlzIGV4
cG9uZW50aWFsbHkgaW5jcmVhc2luZyBhbmQgYWRkIGEgcmFuZG9tIG51bWJlci4KU29tZXRoaW5n
IGxpa2U6CigzMiA8PCB0cnkpICogKDMyICsgcmFuZG9tX2JldHdlZW4oLTE2LCArMTYpKQoKX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBt
YWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWls
bWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
