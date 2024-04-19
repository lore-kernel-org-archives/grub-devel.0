Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F34F8C05052
	for <grub-devel@archiver.kernel.org>; Fri, 19 Apr 2024 08:34:49 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rxjgw-0003gS-7T; Fri, 19 Apr 2024 04:33:54 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rxjfa-00018d-Oa
 for grub-devel@gnu.org; Fri, 19 Apr 2024 04:32:33 -0400
Received: from mail-wm1-x32c.google.com ([2a00:1450:4864:20::32c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rxjfZ-00046R-2B
 for grub-devel@gnu.org; Fri, 19 Apr 2024 04:32:30 -0400
Received: by mail-wm1-x32c.google.com with SMTP id
 5b1f17b1804b1-4196c62bb72so1248885e9.1
 for <grub-devel@gnu.org>; Fri, 19 Apr 2024 01:32:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1713515547; x=1714120347; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=iNCk0l/6HDabc8eJQZcADp4k3tC9JY82Co018jZkYoA=;
 b=LV+JouqggB3yI/hhzXohl1LNpYhiN9GsOOT+W6TmfGFw69oik1ntFNQTwRQdi6eqjp
 IWDRgThCiK7mOD2X5IGYYp2G4/WwvjhEVs6fPbpLABRSeAykYogwrRQNPdyZ6i13/Eyo
 i37z9I1rSmGleO/qtaaUXJMf0d9SKHBxNGp9pFiHHrArCqczNKWlSSp25exPf59JEssA
 z6Oan3Af8FygG6k3Ozx/zxCGSqi3WAkgWt9ZqMNZeprk5W7PrSaEowiIuEz7egYQV3Sx
 S3GE/bdaiGBarnJO/R7l43BaUam+e//qTJzpZcMfbSsSCuoD3Pps0rQlpeio8YgQam7F
 M/IQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1713515547; x=1714120347;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=iNCk0l/6HDabc8eJQZcADp4k3tC9JY82Co018jZkYoA=;
 b=lgfgHt+t3StQPZ4oyXVqskFyBzUK4pcREqQFFVcfvbuX2KfZY4ddHHSWxgjbMi0N5/
 bL2RQZaAkbGQITpiL5WTBrr/u363AQIKfZhR39zok5wXnj2qRp812bFDKrFCGosD3GOF
 1mlQQdVuyKhIGA/BfKVfbG7t+qWrmI2FyaGTv+46TecMilRyvGTn5GTxgA2M2/nXFGX/
 WCi6IfvxnrmM98HS7a7MPJ3ze2obOsz+aIE9Ax5/MGBy7krykk7AcgQ8AsYJeced+52W
 aQOHlkIN7oqODZVkf3rF7LJMFJX5FMg643ePpBOyjvYrOqf0GXpDRx6QKXq3jw5no6Zw
 GvMw==
X-Gm-Message-State: AOJu0YyLrrajVcwCAad+NmjRI7P2fSYfliN8Uhng+nqszgWKYag+iqVg
 fIm2WwZCSToVUQczfcOxlks5w/qx+w3D1rLf49zhM/9LjvrgWJcAQzN44lYcWDOmOtfiRfCHkoy
 6
X-Google-Smtp-Source: AGHT+IH7UYGJsWPgB23Wryc/rJ+TN3WN4maw6+xUZ6+zfIylUzLnU766Ujc48gUJyMHHQknb7Va17A==
X-Received: by 2002:a05:600c:34cf:b0:418:138e:f271 with SMTP id
 d15-20020a05600c34cf00b00418138ef271mr865237wmq.15.1713515547315; 
 Fri, 19 Apr 2024 01:32:27 -0700 (PDT)
Received: from localhost (111-240-132-174.dynamic-ip.hinet.net.
 [111.240.132.174]) by smtp.gmail.com with ESMTPSA id
 m16-20020a05600c3b1000b0041496734318sm9451393wms.24.2024.04.19.01.32.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Apr 2024 01:32:26 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v12 16/20] cryptodisk: Fallback to passphrase
Date: Fri, 19 Apr 2024 16:31:00 +0800
Message-Id: <20240419083104.22350-17-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240419083104.22350-1-glin@suse.com>
References: <20240419083104.22350-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::32c;
 envelope-from=glin@suse.com; helo=mail-wm1-x32c.google.com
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

RnJvbTogUGF0cmljayBDb2xwIDxwYXRyaWNrLmNvbHBAb3JhY2xlLmNvbT4KCklmIGEgcHJvdGVj
dG9yIGlzIHNwZWNpZmllZCwgYnV0IGl0IGZhaWxzIHRvIHVubG9jayB0aGUgZGlzaywgZmFsbCBi
YWNrCnRvIGFza2luZyBmb3IgdGhlIHBhc3NwaHJhc2UuIEhvd2V2ZXIsIGFuIGVycm9yIHdhcyBz
ZXQgaW5kaWNhdGluZyB0aGF0CnRoZSBwcm90ZWN0b3IocykgZmFpbGVkLiBMYXRlciBjb2RlIChl
LmcuLCBMVUtTIGNvZGUpIGZhaWxzIGFzCmBncnViX2Vycm5vYCBpcyBub3cgc2V0LiBQcmludCB0
aGUgZXhpc3RpbmcgZXJyb3JzIG91dCBmaXJzdCwgYmVmb3JlCnByb2NlZWRpbmcgd2l0aCB0aGUg
cGFzc3BocmFzZS4KCkNjOiBTdGVmYW4gQmVyZ2VyIDxzdGVmYW5iQGxpbnV4LmlibS5jb20+ClNp
Z25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xwQG9yYWNsZS5jb20+ClNpZ25l
ZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdydWItY29yZS9kaXNrL2Ny
eXB0b2Rpc2suYyB8IDcgKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0aW9ucygrKSwg
MSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyBi
L2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCBiNzY0OGZmYjcuLjhmMDBmMjJhOCAx
MDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCisrKyBiL2dydWItY29yZS9k
aXNrL2NyeXB0b2Rpc2suYwpAQCAtMTE5MSwxMSArMTE5MSwxNiBAQCBncnViX2NyeXB0b2Rpc2tf
c2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKIAkJICBzb3VyY2UtPm5hbWUsIHNv
dXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKIAkJICBwYXJ0ICE9IE5VTEwgPyBw
YXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKICAgICAgIGdydWJfZnJlZSAocGFydCk7
Ci0gICAgICBnb3RvIGVycm9yOwogICAgIH0KIAogICBpZiAoIWNhcmdzLT5rZXlfbGVuKQogICAg
IHsKKyAgICAgIGlmIChncnViX2Vycm5vKQorCXsKKwkgIGdydWJfcHJpbnRfZXJyb3IgKCk7CisJ
ICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwl9CisKICAgICAgIC8qIEdldCB0aGUgcGFz
c3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0YS4gKi8KICAgICAgIGFza3Bhc3Mg
PSAxOwogICAgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1lIChzb3VyY2UtPnBhcnRp
dGlvbik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0
cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
