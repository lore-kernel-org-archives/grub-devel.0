Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id DB015C4345F
	for <grub-devel@archiver.kernel.org>; Thu, 25 Apr 2024 08:04:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rzu4W-0005Xf-Od; Thu, 25 Apr 2024 04:03:12 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rzu4P-0005EF-Jd
 for grub-devel@gnu.org; Thu, 25 Apr 2024 04:03:06 -0400
Received: from mail-lj1-x233.google.com ([2a00:1450:4864:20::233])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rzu4O-0003LC-2g
 for grub-devel@gnu.org; Thu, 25 Apr 2024 04:03:05 -0400
Received: by mail-lj1-x233.google.com with SMTP id
 38308e7fff4ca-2deecd35192so2388911fa.1
 for <grub-devel@gnu.org>; Thu, 25 Apr 2024 01:03:01 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1714032181; x=1714636981; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=JVb69SlgjIOLC9PLtllAFnQD40QtIQulRgQnLsEu1Dk=;
 b=LQJ75S/rPrxMqLuj04dKDbNhyBQ3enmuNshQ2b7zXo46GlO2faV0JUdW+Aux2cy7ux
 udPCL/BebPo1TOEAF92dOZ7KDb3tur2BlB/3QPJKxtr08aVDx0XJhCGnDqQKeRXffXi0
 gQxt7SuQIZoVMzBSANDWtGohKGRrKGkthJWlIXXkFlY4po3G+G5jEjC6uToLXVMMA24n
 CC5WsEYD5so3Czm0xLbLSooVPZlgyO1aS39H+urGgyCHffIE9PFsjhk1iWIjtR6uYwCH
 EZamXlPeqqsb65YGFa/ivvWhZ67tt/S2fu9mARa7LB+CIDAYWX7NfjKdrWGbZEJ0cGJ1
 ahNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1714032181; x=1714636981;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=JVb69SlgjIOLC9PLtllAFnQD40QtIQulRgQnLsEu1Dk=;
 b=bOM0tjUBLieEg787+xXpDCMPEjKeU8svGhOoHocAhjEl3tPGz230ygaG5bbfF1a7qt
 bMA0Go6clC58929bPunChej4xrgFHNoA+S6O2znNazZr8Epk7SL7ETMsdKGvsYe+CoDM
 e7H3IwcC4dD1dqZASlSjYogpkyZmKiLtI5v7MjWJ7o3vw5acCdq+TzfVbaTeF8Rey1A/
 mBDlic8PUJkWSg4IZ/yNPgcemP/MLCfaVunn657wWb4//IaKKS0TUK0B7CJeYElCkp+S
 wksc5ZOCN6wJ3GdANJr+VHXJA0gjxQjz4zkHLh3Pawexw2BgkQf64vM67kOb8Knoqjzm
 tvlg==
X-Gm-Message-State: AOJu0Yxq6TyboTRQQvez1dx/Uetwxkz4dcLhHv2lWS40QHOMMF5Q7/+q
 cV73AFkYltlSo5W0IRNLDBp+Jxr5r2w+y538nU9Y+3vBRedzZR7caaqNgWkeRa3S4eM/N0oUUsG
 z
X-Google-Smtp-Source: AGHT+IG5yinaMK+UwTskiuLIJd0Vr61IJlJRamvlfIXrfr76iwc7VUAk+21GcH+n2PxEw+WUJRNQgw==
X-Received: by 2002:a2e:925a:0:b0:2de:9fee:40ea with SMTP id
 v26-20020a2e925a000000b002de9fee40eamr2397853ljg.51.1714032180624; 
 Thu, 25 Apr 2024 01:03:00 -0700 (PDT)
Received: from localhost (111-240-145-108.dynamic-ip.hinet.net.
 [111.240.145.108]) by smtp.gmail.com with ESMTPSA id
 jj1-20020a170903048100b001e2526a5cc3sm13123471plb.307.2024.04.25.01.02.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 25 Apr 2024 01:03:00 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v13 16/20] cryptodisk: Fallback to passphrase
Date: Thu, 25 Apr 2024 16:02:02 +0800
Message-Id: <20240425080206.23902-17-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240425080206.23902-1-glin@suse.com>
References: <20240425080206.23902-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::233;
 envelope-from=glin@suse.com; helo=mail-lj1-x233.google.com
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
cGFzc3BocmFzZS4KClNpZ25lZC1vZmYtYnk6IFBhdHJpY2sgQ29scCA8cGF0cmljay5jb2xwQG9y
YWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgpSZXZpZXdl
ZC1ieTogU3RlZmFuIEJlcmdlciA8c3RlZmFuYkBsaW51eC5pYm0uY29tPgotLS0KIGdydWItY29y
ZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDcgKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDYgaW5zZXJ0
aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNrL2NyeXB0
b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCBiNzY0OGZmYjcuLjhm
MDBmMjJhOCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCisrKyBiL2dy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTE5MSwxMSArMTE5MSwxNiBAQCBncnViX2Ny
eXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKIAkJICBzb3VyY2Ut
Pm5hbWUsIHNvdXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKIAkJICBwYXJ0ICE9
IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKICAgICAgIGdydWJfZnJl
ZSAocGFydCk7Ci0gICAgICBnb3RvIGVycm9yOwogICAgIH0KIAogICBpZiAoIWNhcmdzLT5rZXlf
bGVuKQogICAgIHsKKyAgICAgIGlmIChncnViX2Vycm5vKQorCXsKKwkgIGdydWJfcHJpbnRfZXJy
b3IgKCk7CisJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwl9CisKICAgICAgIC8qIEdl
dCB0aGUgcGFzc3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0YS4gKi8KICAgICAg
IGFza3Bhc3MgPSAxOwogICAgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1lIChzb3Vy
Y2UtPnBhcnRpdGlvbik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdu
dS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
