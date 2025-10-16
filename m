Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8D610CCD194
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:53:33 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Hqn-0006LT-Su; Thu, 16 Oct 2025 02:52:38 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqk-0006Kk-Fm
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:34 -0400
Received: from mail-wm1-x32d.google.com ([2a00:1450:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqd-0007FD-KJ
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:34 -0400
Received: by mail-wm1-x32d.google.com with SMTP id
 5b1f17b1804b1-47114a40161so947385e9.3
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597545; x=1761202345; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Y1Ctuw8frx+j7RaXnnLhf/1xrsQvwLaobe96sAXAKZw=;
 b=ehToB52pVIZYC/6F//DGKml4nn9mjXLbAsvx4+2WxmPXBjRzhNP9vjIbWjeCwKer1S
 S/6Y/eNbEecOHjlpO/Vn9fVPzUrVuIj+iVIjzjw0uoyzPVpBEBxVj3b6RVNVk4nkt39y
 aKJwTs8zI87rcGjJSFLIAsLhvTqAxlbQevjAm3fQP4yvKEvL80QFzzl9UpQ52twbGXO0
 03bGHasbIaFVixKrwdv89MMsV72vznAHe+oP92oixTvT45SWKJI5OX9fCHzno1pbShHq
 fXLyd0E693o17t8GpSxHKLZ87LGTPOXF4zc2RHiR+xlVmju5bqjFwJAmTKzawHi03hxG
 skPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597545; x=1761202345;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=Y1Ctuw8frx+j7RaXnnLhf/1xrsQvwLaobe96sAXAKZw=;
 b=jgX0oWdSJPxAePlxResZL/k2RjleY8PeYoCmxPwfBz55XB4zzJ/WAEJHioNWkJnUj9
 M2QWIonT59r31PpXT/k2YZOUrHoCNzbwOAvNW4UjBda7SFQUA7VxGT0U4F4sDD2MbzJm
 Ko7yFKXLAYlvuAEtozXK//smXk/i2UsBNheWppdR2cGjcq4cMM5XAoDyAiFNfHqPVzl6
 hpThyRN0Hp7vaHDpTNHVhVXWIm4IFtmzM3fGr+HxjFVkbq0M71jH4mslu+WhS+HRp7sd
 2i5jfKYfHrMSyXYIjfNDwd5BM6Gy2C2PScp9ShmYHzewvD7FCaa18u3oP0Om0pApJ4gI
 XV7w==
X-Gm-Message-State: AOJu0YytQQ9/0QTGxd+np+KH8UOSvRozyh0pq+3Meyk2iW53qYrLlSGR
 iPfujfo5d2EIWbzvL/AtEXk4zMtMPZeX3WSmsHfCY7MXlHLG9Ws3+NAobdwIstBBJxQZxQHKekg
 V99WK
X-Gm-Gg: ASbGncuKUb00Dfp5jkaMgf4rknYf0zPcVb76r5eb1JJCkpeyPmVEvFOPsUM4vYcaSCX
 cbS8/YLbuTJPFHeNdl71gezoFiCFQy+5cZeIQY8yrhXYQ5ryUVY5ge1dKcHfAlp7k2SOjOpAcH/
 PY2MFPHI1qIT3FYSkPfFnW0Ew79ObA2q38O9NsCE8GPEeHhB018VKBd02HjN89pszaZhnfPyzPJ
 +ZpkQi5RrnMZ6q+UwcdnYpYFT28yWFZQxShi+DyGmcQQBaqFDfL8bTT8AMbG4dEjlaqkmzVGQK9
 x6A4OQk8ZYyEoPut21OMBC5Kmdb6gxo9YScP2KSw8E2IE01AukiqYoRhzVYVR8mOg4g1NQ1FRyL
 VGmCc4zRg+O9ucuohxZEMf/LUV9b3oYTJmz/fKIKpwCiGw63szIkaTTDQwdeKm+KMbyO81yP4D4
 Cg407+pmyI3QH+YvatszGPsim3yFqnUn08JQ4u1k7Rj60DKjSM4nClzMSx1p1b52qDnZWv
X-Google-Smtp-Source: AGHT+IGqpVAeun6kH+qEwqkLeSdRZ0wxk4LXeL2Q4WPgsimssIZS+hYL8jU1eI207avviOPv5tcg7Q==
X-Received: by 2002:a05:6000:40d9:b0:426:ff7c:86e4 with SMTP id
 ffacd0b85a97d-426ff7c892cmr719118f8f.19.1760597544800; 
 Wed, 15 Oct 2025 23:52:24 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-29099ab1ca0sm18053015ad.96.2025.10.15.23.52.23
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:24 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 08/12] util/grub-editenv: wire list_variables to optional
 fs_envblk
Date: Thu, 16 Oct 2025 14:51:53 +0800
Message-ID: <20251016065157.370313-9-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::32d;
 envelope-from=mchang@suse.com; helo=mail-wm1-x32d.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

VGhpcyBwYXRjaCB1cGRhdGVzIGxpc3RfdmFyaWFibGVzKCkgc28gdGhhdCBpdCBhbHNvIHByaW50
cyBlbnRyaWVzIGZyb20KdGhlIGV4dGVybmFsIGVudmlyb25tZW50IGJsb2NrIHdoZW4gb25lIGlz
IHByZXNlbnQuIFRoZSBmdW5jdGlvbiBmaXJzdApsaXN0cyBhbGwgdmFyaWFibGVzIGZyb20gdGhl
IGZpbGUgYmFzZWQgZW52YmxrLCB0aGVuIGl0ZXJhdGVzIG92ZXIgdGhlCmV4dGVybmFsIGVudmJs
ayBhbmQgcHJpbnRzIHRob3NlIGFzIHdlbGwuCgpUaGUgb3V0cHV0IGZvcm1hdCByZW1haW5zIHRo
ZSBzYW1lIGFzIGJlZm9yZS4gVGhlIGNoYW5nZSBtYWtlcyBpdApwb3NzaWJsZSB0byBpbnNwZWN0
IHZhcmlhYmxlcyByZWdhcmRsZXNzIG9mIHdoZXRoZXIgdGhleSBhcmUgc3RvcmVkIGluCnRoZSBm
aWxlIGVudmJsayBvciBpbiB0aGUgcmVzZXJ2ZWQgYmxvY2suCgpTaWduZWQtb2ZmLWJ5OiBNaWNo
YWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29t
cGExM0BnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBTdWRoYWthciBLdXBwdXNhbXkgPHN1ZGhha2FyQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgotLS0KIHV0aWwvZ3J1Yi1lZGl0ZW52LmMgfCA3ICsrKysrKysKIDEgZmlsZSBjaGFuZ2Vk
LCA3IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVudi5jIGIvdXRp
bC9ncnViLWVkaXRlbnYuYwppbmRleCA3NDA1ZjZiZjMuLjAyNjhmYjVkYSAxMDA2NDQKLS0tIGEv
dXRpbC9ncnViLWVkaXRlbnYuYworKysgYi91dGlsL2dydWItZWRpdGVudi5jCkBAIC0zNTksMTAg
KzM1OSwxNyBAQCBzdGF0aWMgdm9pZAogbGlzdF92YXJpYWJsZXMgKGNvbnN0IGNoYXIgKm5hbWUp
CiB7CiAgIGdydWJfZW52YmxrX3QgZW52YmxrOworICBncnViX2VudmJsa190IGVudmJsa19vbl9i
bG9jayA9IE5VTEw7CiAKICAgZW52YmxrID0gb3Blbl9lbnZibGtfZmlsZSAobmFtZSk7CisgIGdy
dWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsaywgJmVudmJsa19vbl9ibG9jaywgcmVhZF9lbnZfYmxv
Y2tfdmFyKTsKICAgZ3J1Yl9lbnZibGtfaXRlcmF0ZSAoZW52YmxrLCBOVUxMLCBwcmludF92YXIp
OwogICBncnViX2VudmJsa19jbG9zZSAoZW52YmxrKTsKKyAgaWYgKGVudmJsa19vbl9ibG9jayAh
PSBOVUxMKQorICAgIHsKKyAgICAgIGdydWJfZW52YmxrX2l0ZXJhdGUgKGVudmJsa19vbl9ibG9j
aywgTlVMTCwgcHJpbnRfdmFyKTsKKyAgICAgIGdydWJfZW52YmxrX2Nsb3NlIChlbnZibGtfb25f
YmxvY2spOworICAgIH0KIH0KIAogc3RhdGljIHZvaWQKLS0gCjIuNTEuMAoKCl9fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBs
aXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0
aW5mby9ncnViLWRldmVsCg==
