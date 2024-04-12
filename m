Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 637F3C4345F
	for <grub-devel@archiver.kernel.org>; Fri, 12 Apr 2024 08:42:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rvCTk-0008Hq-Cw; Fri, 12 Apr 2024 04:41:48 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCTJ-0007CE-HP
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:41:30 -0400
Received: from mail-wr1-x42b.google.com ([2a00:1450:4864:20::42b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rvCSx-00032s-C3
 for grub-devel@gnu.org; Fri, 12 Apr 2024 04:41:21 -0400
Received: by mail-wr1-x42b.google.com with SMTP id
 ffacd0b85a97d-343f1957ffcso375292f8f.0
 for <grub-devel@gnu.org>; Fri, 12 Apr 2024 01:40:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1712911257; x=1713516057; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kCA25p0PmgdzHT3YeUnbFz6mVqgObYPddsxSOKdmG5s=;
 b=BO/AXE7NWy9CHIS8Iaylpttuow77C4P6V+DqEKty0Itw8FKdcRSqx/Z6LShs6qKQ3z
 mz0z8Qy8aAhJXotm9gqenh+OV5ceTvANj5RV2PvD5MBYOUq+7D9CHmYwrQFK/t8b1w3U
 xMfgE1nfufrEvnOdyHZr0+FEeNFoqePbi2k5lm/XScrNf3Y8TxICfiPewzyWwf0D7OKo
 iSoriwi4vk+/3IoxTvbjN8I1zem4ujlGen83Bz4jn7rBOWImWfVnl8jI4iMNIJ63O8h5
 8YxVM8lD0/ZWpePYhRFPiqTLEyCtMW9tceIkXqtiEnAd+BMcCO5Wevf2jtWPVmJ4Icf9
 l1MA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1712911257; x=1713516057;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kCA25p0PmgdzHT3YeUnbFz6mVqgObYPddsxSOKdmG5s=;
 b=nUjApuNwLP95c07Y14GoqvyaYzBW75nNwMMHd3SIJN4q7qkoGNnFH+QG0XlBW7jHzm
 lkc3TkFocSmyyzHHbLTPxmUZ4PFkSggIFoL20OEeT9MCMXGGuTkkZvis/xeYrZ0P+o57
 I8sT/k9A+RgSd04sZCyTa+lK0qzJWntq0BdCIv4HmjrF04LLIr80EQYXruPQmycsy3WS
 7AxWVKrm/4EX69S/eLq6K7cldFhqCkMr2kY6Tj19cB6tRZfW6qCwPVjt0tTWpBeqdVRf
 S0z42sl3Nan1jGjQIVYmgrJhhRLQX3cOLQ5tnaJlv6KGzjqGEfuRZ4+PApA27SLScQrc
 V4yg==
X-Gm-Message-State: AOJu0YwXzgvk7izz42J7vOJZyMb1vh+h/vV281YXT7/qJAeoZRWScK8M
 Y2fPK8MaV46U8VXOGwA9okSE3nT3GUxzNPXP0JOSgKvwuHch8zFN99QPEIjD99lCCLSBB1/+Ei9
 s
X-Google-Smtp-Source: AGHT+IFCBjAAqO0n2NqD3KghypLdaTp6xT53hZp4RlqLeCI//jUocfqLFtz40Z7Ic0k7RC67Ej0A7Q==
X-Received: by 2002:a05:6000:4006:b0:346:47a6:e77e with SMTP id
 cp6-20020a056000400600b0034647a6e77emr4978392wrb.27.1712911257023; 
 Fri, 12 Apr 2024 01:40:57 -0700 (PDT)
Received: from localhost (111-240-138-204.dynamic-ip.hinet.net.
 [111.240.138.204]) by smtp.gmail.com with ESMTPSA id
 s23-20020a17090a5d1700b002a2f6da006csm2291311pji.52.2024.04.12.01.40.56
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 12 Apr 2024 01:40:56 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v11 16/20] cryptodisk: Fallback to passphrase
Date: Fri, 12 Apr 2024 16:39:56 +0800
Message-Id: <20240412084000.4864-17-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240412084000.4864-1-glin@suse.com>
References: <20240412084000.4864-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::42b;
 envelope-from=glin@suse.com; helo=mail-wr1-x42b.google.com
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
 patrick.colp@oracle.com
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
YWNsZS5jb20+ClNpZ25lZC1vZmYtYnk6IEdhcnkgTGluIDxnbGluQHN1c2UuY29tPgotLS0KIGdy
dWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYyB8IDcgKysrKysrLQogMSBmaWxlIGNoYW5nZWQsIDYg
aW5zZXJ0aW9ucygrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9kaXNr
L2NyeXB0b2Rpc2suYyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwppbmRleCAwY2ExYTVj
NGQuLjBkYmY2MDFjNCAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2Rpc2svY3J5cHRvZGlzay5jCisr
KyBiL2dydWItY29yZS9kaXNrL2NyeXB0b2Rpc2suYwpAQCAtMTE5MSwxMSArMTE5MSwxNiBAQCBn
cnViX2NyeXB0b2Rpc2tfc2Nhbl9kZXZpY2VfcmVhbCAoY29uc3QgY2hhciAqbmFtZSwKIAkJICBz
b3VyY2UtPm5hbWUsIHNvdXJjZS0+cGFydGl0aW9uICE9IE5VTEwgPyAiLCIgOiAiIiwKIAkJICBw
YXJ0ICE9IE5VTEwgPyBwYXJ0IDogTl8oIlVOS05PV04iKSwgZGV2LT51dWlkKTsKICAgICAgIGdy
dWJfZnJlZSAocGFydCk7Ci0gICAgICBnb3RvIGVycm9yOwogICAgIH0KIAogICBpZiAoIWNhcmdz
LT5rZXlfbGVuKQogICAgIHsKKyAgICAgIGlmIChncnViX2Vycm5vKQorCXsKKwkgIGdydWJfcHJp
bnRfZXJyb3IgKCk7CisJICBncnViX2Vycm5vID0gR1JVQl9FUlJfTk9ORTsKKwl9CisKICAgICAg
IC8qIEdldCB0aGUgcGFzc3BocmFzZSBmcm9tIHRoZSB1c2VyLCBpZiBubyBrZXkgZGF0YS4gKi8K
ICAgICAgIGFza3Bhc3MgPSAxOwogICAgICAgcGFydCA9IGdydWJfcGFydGl0aW9uX2dldF9uYW1l
IChzb3VyY2UtPnBhcnRpdGlvbik7Ci0tIAoyLjM1LjMKCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
