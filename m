Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 46FF2C3600C
	for <grub-devel@archiver.kernel.org>; Thu,  3 Apr 2025 21:25:04 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1u0S3K-00012U-Tb; Thu, 03 Apr 2025 17:24:46 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u0S3G-00011u-W6
 for grub-devel@gnu.org; Thu, 03 Apr 2025 17:24:43 -0400
Received: from mail-ej1-x633.google.com ([2a00:1450:4864:20::633])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <khaliidcaliy@gmail.com>)
 id 1u0S3B-000561-01
 for grub-devel@gnu.org; Thu, 03 Apr 2025 17:24:42 -0400
Received: by mail-ej1-x633.google.com with SMTP id
 a640c23a62f3a-ac6e8cf9132so265680566b.2
 for <grub-devel@gnu.org>; Thu, 03 Apr 2025 14:24:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1743715474; x=1744320274; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=vsyV2J/7NeawvFWd1p0avNbS4yeNANYwXe1mlx4uO2E=;
 b=mc2hJc8SwGqP1QYbgcnxYV5Z8hykfij5FTPQYC5j+/c6pwcC87LeoFnOiU+E/DxsId
 ldRwP83AUZBUzmpKKR30/Zc1jjNFOVar1N1di1jI8KSoz2RopfXDZcQ19B7jAOAg7g6e
 WnlHPi1eJ1M7LgVMzgDa+TRs2UCRfJ8Q3upmTwr0Mtzlt+vz6Ap5RBn/PvvqgN3kwP8e
 CZdt6T4sTYSRfQAgxZ3zdaEx3mx/KUHa7AkGfr24E5ES364VeGwmulPzhhB7KsEgBAaA
 yMYhxktKMzEfEWFArNgD0leBaND3f9QuVj5/9ib3urONdyhb8uVZmZZutBL2gNzcboRX
 r4gA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1743715474; x=1744320274;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=vsyV2J/7NeawvFWd1p0avNbS4yeNANYwXe1mlx4uO2E=;
 b=ebUfE/w8/JXoAsJcabRwskm6vNvPpCERNbpUKjQNyzXR5a4X2k1H0GQJ7ZZ+vl1BeS
 ShkSpL46uyNpyPI0EUTD8hOvajEbcvFM6D1YcKR+4cS0WCmEkQ82CJnYhFB5uAcWFCYv
 ufM2g+C2E3H3vLj7T7Lff64kV46fuIIwiG+lO5Jqm9EvNKZoWmlFxuuYB9GlE3+ED6l5
 UIsnVi46lf3UJ0S2+82iOZeoMnBrZQD0k7mwJ00Qe0jh5L7ZrQMKHsOnRYn6C7cQmiBJ
 EI9xgt8ueY2LSuS4vjE8VjdM+T8k9ig/O3k/pU4g4aWXxwQIGWb2SS5z9v79DlVifU/m
 iF1Q==
X-Gm-Message-State: AOJu0Yy+VKVaJnDlIh+izvy9JqA1BT6VuIFpStRsOgwrUI0vbNuZMfVX
 QmOlxnxjTtMfKqS1zp8iMXiv13YcLQP8v/bOQh4TazjmgqotiqGTEMMEDrvTHRfvXdG7lFA1gDH
 BFkI7phB87GV0HB4YQw3Z4YzxBqIzeQu4
X-Gm-Gg: ASbGncstXnKXg62ulOwBhKpvsND6yN8D8F8DLfGSolC9empCHMO7yt051KX4JGeUwnL
 aroNY4vKZHSFrMGHc7VGKoC6n2+cgZKxv7NQPvkWR/uA5TzleCAWkxVGoout8ixX4esYFj3PNR9
 9avZ4HTNNyZ5OWdvpG42GBXqEKBtAqsEzqsUc=
X-Google-Smtp-Source: AGHT+IHH9ZsqwjPxF79ry1JFJDtIzxsCCzTVthkXG/UbccPyPjYEnL88AJY3rUIIu+xOh+1nJjY8wFcsVlrnJxgw81E=
X-Received: by 2002:a17:907:7e8a:b0:ac3:aae:40c6 with SMTP id
 a640c23a62f3a-ac7d1821b46mr84980566b.8.1743715474269; Thu, 03 Apr 2025
 14:24:34 -0700 (PDT)
MIME-Version: 1.0
From: khaliid caliy <khaliidcaliy@gmail.com>
Date: Fri, 4 Apr 2025 00:24:23 +0300
X-Gm-Features: AQ5f1JqS-1z1zuBnfcCqoa06xdcGVxwe7Xa3YR0Fl0UMQXRakaKTOYF4Yk82shc
Message-ID: <CADnyKV8LBAF6-aGizavVzK_f=oogK9bCJ4RFVsXRjHa81wbgRw@mail.gmail.com>
Subject: [RESEND PATCH 1/1] loader/efi/chainloader: Enhance error messages in
 chainloader command
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::633;
 envelope-from=khaliidcaliy@gmail.com; helo=mail-ej1-x633.google.com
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

V2VsbCBpIGFwb2xvZ2llcyB0aGUgZXJyb3IgbWVzc2FnZSB3ZXJlIHNvbWVob3cgYmFkIG9uIG15
IHByZXZpb3VzCnBhdGNoLCBhbmQgbmVlZGVkIHNvbWUgaW1wcm92ZW1lbnQuCgpkaWZmIC0tZ2l0
IGEvZ3J1Yi1jb3JlL2xvYWRlci9lZmkvY2hhaW5sb2FkZXIuYwpiL2dydWItY29yZS9sb2FkZXIv
ZWZpL2NoYWlubG9hZGVyLmMKaW5kZXggODY5MzA3YmYzLi40ZmQ0NmRmZGEgMTAwNjQ0Ci0tLSBh
L2dydWItY29yZS9sb2FkZXIvZWZpL2NoYWlubG9hZGVyLmMKKysrIGIvZ3J1Yi1jb3JlL2xvYWRl
ci9lZmkvY2hhaW5sb2FkZXIuYwpAQCAtMzQ2LDYgKzM0NiwxMiBAQCBncnViX2NtZF9jaGFpbmxv
YWRlciAoZ3J1Yl9jb21tYW5kX3QgY21kCl9fYXR0cmlidXRlX18gKCh1bnVzZWQpKSwKICAgIHsK
ICAgICAgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9PVVRfT0ZfUkVTT1VSQ0VTKQogICAgICAgZ3J1
Yl9lcnJvciAoR1JVQl9FUlJfT1VUX09GX01FTU9SWSwgIm91dCBvZiByZXNvdXJjZXMiKTsKKyAg
ICAgIGVsc2UgaWYgKHN0YXR1cyA9PSBHUlVCX0VGSV9JTlZBTElEX1BBUkFNRVRFUikKKyAgICAg
ICBncnViX2Vycm9yIChHUlVCX0VSUl9CQURfQVJHVU1FTlQsICJ0aGUgaW1hZ2Ugc3VwcGxpZWQK
cGFyYW10ZXJzIGFyZSBpbnZhbGlkIik7CisgICAgICBlbHNlIGlmIChzdGF0dXMgPT0gR1JVQl9F
RklfTk9UX0ZPVU5EKQorICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0ZJTEVfTk9UX0ZPVU5E
LCAidGhlIGltYWdlIG5vdCBmb3VuZCIpOworICAgICAgZWxzZSBpZiAoc3RhdHVzID09IEdSVUJf
RUZJX1VOU1VQUE9SVEVEKQorICAgICAgIGdydWJfZXJyb3IgKEdSVUJfRVJSX0JBRF9PUywgImdy
dWIgZG9lc24ndCBzdXBwb3J0IHRoaXMgaW1hZ2UiKTsKICAgICAgZWxzZQogICAgICAgZ3J1Yl9l
cnJvciAoR1JVQl9FUlJfQkFEX09TLCAiY2Fubm90IGxvYWQgaW1hZ2UiKTsKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
