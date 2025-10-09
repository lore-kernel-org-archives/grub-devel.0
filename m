Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CA3AFCCD187
	for <grub-devel@archiver.kernel.org>; Thu,  9 Oct 2025 07:21:24 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v6kwZ-000851-Lj; Thu, 09 Oct 2025 03:20:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kwL-0007yV-LB
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:55 -0400
Received: from mail-ej1-x62b.google.com ([2a00:1450:4864:20::62b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v6kwD-0000OY-0Y
 for grub-devel@gnu.org; Thu, 09 Oct 2025 03:19:52 -0400
Received: by mail-ej1-x62b.google.com with SMTP id
 a640c23a62f3a-b3c2c748bc8so78672666b.2
 for <grub-devel@gnu.org>; Thu, 09 Oct 2025 00:19:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1759994379; x=1760599179; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=c4Dq0leT5YbBIm1p/BW5sxC16nZ14o4aETCMalommsc=;
 b=YICbSsXdO60fX405lU0NSq6R2ihwK6wQOgmVWHaO5QSndsMXA9jlBrMwwpJW+zVjpr
 13LY42jhqBG2tNI7p/rTatsQQyYjz7PBhz7NQs4KnWOz60LnWzptbBhktv7SzM65Z8Wj
 gcR0/+gDEQRx90bljdnA5A1r/NXeupruqVm08b9EUPLfQJJxyx28o00+NwEyUBnYL8mB
 JXL9hytOboWxwX6cpEs7f/xCxdYMiqSk5xtbz4a5t+f0U2hnlwzG6PGLOGUDvQcLmVpf
 vseO8CGz0I24dpTWq0fWDcPhgihEOg475hA57FIo0WdH81LHydTc+RRIUofMdFDLl9Bd
 Qitg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759994379; x=1760599179;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=c4Dq0leT5YbBIm1p/BW5sxC16nZ14o4aETCMalommsc=;
 b=vfCqHe1cts3aHQuw6FtqKgrvwHGbKpoJQtkgk41fDgxuQQSaI05wSzOmXkFYjCd7D8
 pAsgEfG6pDwqdd6Jm9dCZNUU3HljKne17CCC/nfSKJ3SpReWIffzF6/HARJDD1aLOiFM
 lQNc4lYky9PLQeXHzsxe1fLx2vn+58qGICfgmIO/QS71oxvnDM47rDAUUNHLvOASUehE
 bJ2Zpj9yEw+JOJ77yJY53ZVoep0VWxPB/q8AaHMRcpyWu5zbzd1YVbMj5S/JdZ8Cng8V
 doxjCFwfe2E+bFwuxq6ewr5WiFGW24zgFwSxkjLVwAlcRxTTGkLXa/lWx+KIG7owfdn3
 i18Q==
X-Gm-Message-State: AOJu0Yw2bkPLOCMyfWcWEJ1tHupWpgDSxYxiOVuOHkecvlCV+gw0jTVn
 i2ITylR9lxEPLxrGxoJ7yGO+6fXwhDO36enBA0v//wBJzanYXDVZnTrkyLpSGmzHLWeDi+9PWiI
 2/yn1
X-Gm-Gg: ASbGnctzvVIj7a8oGofoHMWfuLuzXbUQEw3EZD9KkSUSUYVxPt5Jpblc7OK1kPVZC6E
 aJ2vAbnDqnVYqMCDeGA3J9hqWG/okmxo+Jqh0inLdrRJrZCOnmg8/NUkubJy1Km9Uh7YKNB+MGT
 /I5woqHuZioONobFAUg5SeqcqnZs/zhcHzbRLX4wk53XaQ0yifsj1Itp3hxydN22TGvmSZOloa+
 ngKM3W8aUwFn9C7fTVw2S5ixQjnH+tne7sCUTbcYhtrHiTty45N92hibywava4AI7VVrR9QmAru
 ztyR+yWpjdVgx9vEErnuyINig2w+noZ0QVZvNdO6HoNOkYgypcc9CzMjeSz/S+B7CXlXO6EzsPB
 XsS5QXn/ZlC5EG97igqqPyyjzgtWKviFVJbB7FeLAweuSvTV6O+yz4SQht/iR2mkIQxIXdw/N6R
 T6Ngj8z/dGbeilXZQT/TudYV4Yf1yZV6rGjBVM6dg=
X-Google-Smtp-Source: AGHT+IF+Pt+CvEl4FpU5YeajS4TO5sLIAmw8cNP5flrKVxBo4vL7Rk2xTLRAHnyE3FVHTq+Lsw+Dig==
X-Received: by 2002:a17:907:2da6:b0:b41:c892:2c7d with SMTP id
 a640c23a62f3a-b50ac7e7633mr655443366b.47.1759994378700; 
 Thu, 09 Oct 2025 00:19:38 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-b341-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:b341:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 a640c23a62f3a-b4865a83f6csm1875868866b.31.2025.10.09.00.19.37
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 09 Oct 2025 00:19:38 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v4 10/12] 00_header.in: wire grub.cfg to use env_block when
 present
Date: Thu,  9 Oct 2025 15:18:43 +0800
Message-ID: <20251009071845.318828-11-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251009071845.318828-1-mchang@suse.com>
References: <20251009071845.318828-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::62b;
 envelope-from=mchang@suse.com; helo=mail-ej1-x62b.google.com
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>, Neal Gompa <ngompa13@gmail.com>,
 Marta Lewandowska <mlewando@redhat.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VGhpcyBwYXRjaCBleHRlbmRzIHRoZSBnZW5lcmF0ZWQgZ3J1Yi5jZmcgc28gdGhhdCBpdCBjYW4g
dXNlIHRoZQpleHRlcm5hbCBlbnZpcm9ubWVudCBibG9jayB3aGVuIHRoZSB2YXJpYWJsZSBlbnZf
YmxvY2sgaXMgZGVmaW5lZC4KRHVyaW5nIGJvb3QsIGlmIGVudl9ibG9jayBpcyBzZXQsIGdydWIu
Y2ZnIGJ1aWxkcyBhIGRldmljZSBwYXRoIGZvciBpdCwKZXhwb3J0cyB0aGUgdmFyaWFibGUsIGFu
ZCB0aGVuIGxvYWRzIGl0cyBjb250ZW50cyBpbiBhZGRpdGlvbiB0byB0aGUKbm9ybWFsIGdydWJl
bnYgZmlsZS4KCldoZW4gR1JVQiB3cml0ZXMgdmFyaWFibGVzIHN1Y2ggYXMgbmV4dF9lbnRyeSBv
ciBzYXZlZF9lbnRyeSwgdGhlIHNhdmUKY29tbWFuZHMgYXJlIGNoYW5nZWQgdG8gd3JpdGUgaW50
byBlbnZfYmxvY2sgaWYgaXQgaXMgc2V0LCBhbmQgdG8gZmFsbApiYWNrIHRvIHRoZSBncnViZW52
IGZpbGUgb3RoZXJ3aXNlLiBJbiB0aGlzIHdheSB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQKYmxv
Y2sgaXMgdXNlZCBhdXRvbWF0aWNhbGx5LCBhbmQgZXhpc3RpbmcgY29tbWFuZHMgbGlrZSBzYXZl
ZGVmYXVsdCBvcgpzYXZlX2VudiBkbyBub3QgbmVlZCB0byBjaGFuZ2UuCgpTaWduZWQtb2ZmLWJ5
OiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBh
IDxuZ29tcGExM0BnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5r
aXBlckBvcmFjbGUuY29tPgotLS0KIHV0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbiB8IDI2ICsrKysr
KysrKysrKysrKysrKysrKysrLS0tCiAxIGZpbGUgY2hhbmdlZCwgMjMgaW5zZXJ0aW9ucygrKSwg
MyBkZWxldGlvbnMoLSkKCmRpZmYgLS1naXQgYS91dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4gYi91
dGlsL2dydWIuZC8wMF9oZWFkZXIuaW4KaW5kZXggZjg2YjY5YmFkLi45ZDM2ZmVkYTMgMTAwNjQ0
Ci0tLSBhL3V0aWwvZ3J1Yi5kLzAwX2hlYWRlci5pbgorKysgYi91dGlsL2dydWIuZC8wMF9oZWFk
ZXIuaW4KQEAgLTQ2LDYgKzQ2LDEzIEBAIGNhdCA8PCBFT0YKIGlmIFsgLXMgXCRwcmVmaXgvZ3J1
YmVudiBdOyB0aGVuCiAgIGxvYWRfZW52CiBmaQorCitpZiBbICJcJHtlbnZfYmxvY2t9IiBdIDsg
dGhlbgorICBzZXQgZW52X2Jsb2NrPSIoXCR7cm9vdH0pXCR7ZW52X2Jsb2NrfSIKKyAgZXhwb3J0
IGVudl9ibG9jaworICBsb2FkX2VudiAtZiAiXCR7ZW52X2Jsb2NrfSIKK2ZpCisKIEVPRgogaWYg
WyAieCRHUlVCX0JVVFRPTl9DTU9TX0FERFJFU1MiICE9ICJ4IiBdOyB0aGVuCiAgICAgY2F0IDw8
RU9GCkBAIC01NCw3ICs2MSwxMSBAQCBpZiBjbW9zdGVzdCAkR1JVQl9CVVRUT05fQ01PU19BRERS
RVNTIDsgdGhlbgogZWxpZiBbICJcJHtuZXh0X2VudHJ5fSIgXSA7IHRoZW4KICAgIHNldCBkZWZh
dWx0PSJcJHtuZXh0X2VudHJ5fSIKICAgIHNldCBuZXh0X2VudHJ5PQotICAgc2F2ZV9lbnYgbmV4
dF9lbnRyeQorICAgaWYgWyAiXCR7ZW52X2Jsb2NrfSIgXSA7IHRoZW4KKyAgICAgc2F2ZV9lbnYg
LWYgIlwke2Vudl9ibG9ja30iIG5leHRfZW50cnkKKyAgIGVsc2UKKyAgICAgc2F2ZV9lbnYgbmV4
dF9lbnRyeQorICAgZmkKICAgIHNldCBib290X29uY2U9dHJ1ZQogZWxzZQogICAgc2V0IGRlZmF1
bHQ9IiR7R1JVQl9ERUZBVUxUfSIKQEAgLTY1LDcgKzc2LDExIEBAIGVsc2UKIGlmIFsgIlwke25l
eHRfZW50cnl9IiBdIDsgdGhlbgogICAgc2V0IGRlZmF1bHQ9Ilwke25leHRfZW50cnl9IgogICAg
c2V0IG5leHRfZW50cnk9Ci0gICBzYXZlX2VudiBuZXh0X2VudHJ5CisgICBpZiBbICJcJHtlbnZf
YmxvY2t9IiBdIDsgdGhlbgorICAgICBzYXZlX2VudiAtZiAiXCR7ZW52X2Jsb2NrfSIgbmV4dF9l
bnRyeQorICAgZWxzZQorICAgICBzYXZlX2VudiBuZXh0X2VudHJ5CisgICBmaQogICAgc2V0IGJv
b3Rfb25jZT10cnVlCiBlbHNlCiAgICBzZXQgZGVmYXVsdD0iJHtHUlVCX0RFRkFVTFR9IgpAQCAt
OTMsNyArMTA4LDEyIEBAIGZpCiBmdW5jdGlvbiBzYXZlZGVmYXVsdCB7CiAgIGlmIFsgLXogIlwk
e2Jvb3Rfb25jZX0iIF07IHRoZW4KICAgICBzYXZlZF9lbnRyeT0iXCR7Y2hvc2VufSIKLSAgICBz
YXZlX2VudiBzYXZlZF9lbnRyeQorICAgIGlmIFsgIlwke2Vudl9ibG9ja30iIF0gOyB0aGVuCisg
ICAgICBzYXZlX2VudiAtZiAiXCR7ZW52X2Jsb2NrfSIgc2F2ZWRfZW50cnkKKyAgICBlbHNlCisg
ICAgICBzYXZlX2VudiBzYXZlZF9lbnRyeQorICAgIGZpCisKICAgZmkKIH0KIAotLSAKMi41MS4w
CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
