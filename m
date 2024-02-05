Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 1F421C48291
	for <grub-devel@archiver.kernel.org>; Mon,  5 Feb 2024 07:41:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rWtbD-0004Sf-CF; Mon, 05 Feb 2024 02:41:03 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtbA-0004P2-CU
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:41:00 -0500
Received: from mail-lj1-x22a.google.com ([2a00:1450:4864:20::22a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1rWtb5-0004Pe-My
 for grub-devel@gnu.org; Mon, 05 Feb 2024 02:41:00 -0500
Received: by mail-lj1-x22a.google.com with SMTP id
 38308e7fff4ca-2d090c83d45so24707891fa.3
 for <grub-devel@gnu.org>; Sun, 04 Feb 2024 23:40:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1707118854; x=1707723654; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=kCA25p0PmgdzHT3YeUnbFz6mVqgObYPddsxSOKdmG5s=;
 b=VO5DkQotcr3aCFsBeHNxyRKANjVltxQ8VqW1F3BdNAUeWvK+W/TcoxsKOdZEPK9KXD
 bBr0OUejGZlJNIB2JYjameWtdfzZWUAiv7Koz6eVtbLByXhZ9wRDD1ljpkHTRs66zQND
 MBsIXCWyKKcyv/jGnkanTWRdywl1ddfsutDaScpXO7gD9VQlgwGjZSFYIMJYCY4H07lH
 v9s+1d6zGkzWgiSuONtffEo6gCYJBYXgAEFlzt2Q01H0+oNEGjErp7RvfhtqWP45OtP9
 Rk4hlK0ITgPSKf4qs9qkKUJxSIruLCJHus0BUL4GpOxxpZUM41peqv258X+n0vmP75+m
 sV5A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1707118854; x=1707723654;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=kCA25p0PmgdzHT3YeUnbFz6mVqgObYPddsxSOKdmG5s=;
 b=T0FGmtZGoS5AjPAqKxQly365db0AszKfr9nNr7cAcfLRQyOb24qZcqDmi4W9t+hZHL
 ov2QjVFo+G5FFuoyvi1KBIbvIaBTFuhZtwt3o8k8N+rS/JBtAX5Z4c1lqBIgR76ZXIdT
 w4KS+H71Tcsq0Y766kQKvJJ/QsXHAxLPpQvfXaSAbyheixkfnIZAhDg7qqn/dza+/3Zj
 njq4AwpVGXtQ5yTCcO/h5MHdD3FgWZGl58vYNsSjmZI6qXqRP8MaIkaA/hzwXqNVY/OU
 EA6IdJpYMbgoeYUjUn0kwAnogGbECY7uC8W8pbpYam2R5plXEVfNv/SGJ4vhDuJKoTwn
 HLfw==
X-Gm-Message-State: AOJu0Yw/eAFnTI08hXosYWkcdNacBLtueX8jp5xrE//KZ3oGMx3FxPkj
 1v4r69/MKOEVnFRvHHZ+NjQfdQgXrg/jJIjGQhbmGHw0o4aOjMZhnzboe9adZnjA5VJJbHgZ4JE
 3
X-Google-Smtp-Source: AGHT+IHrpTA0nS1Wt+oUU8WeeESH5wWuO8r3ERmIYzrGsKCb7K4VqHWna+AC/QR5Go89up7h2UonRA==
X-Received: by 2002:a2e:994b:0:b0:2d0:9f8f:c37f with SMTP id
 r11-20020a2e994b000000b002d09f8fc37fmr2917202ljj.34.1707118853830; 
 Sun, 04 Feb 2024 23:40:53 -0800 (PST)
X-Forwarded-Encrypted: i=0;
 AJvYcCX+LuPeg1cuDeADAM+3erm9HWZI5Q/pS6ptTB/xGJ07CcsP+6VHNYW5giHB6rrSkQdmV4vJlL3is5MQs7k4DwTlstenm874aVDOGpm0YNSfraHUGVrL8qagiGMFsaZO/sqjDtVvikcKQcOobbHURKJK8Y8Q6Sac4lEN4DRsUFm2DpJg7Q3cGtDKBWZDPiJx7HFOUxK2s/TpQmekXlAM7ji+/0M4eJnkMj6IL8i/mtUJNuL5egJERwpcJ4MM9WQZp12PNj3NyIFbJkYqLDVScimjGTyjwraEuf4qawdbInBvME1EX1TGo2YZ93W/ck2JyKDId5aGdWoEyvecbdfak8Utb1HDVvVGGud2KEOsGHwEQAlbXNYxb5tOw55AaeMflGyL2EFezzbAtVV3nBxPp4f0NJsKEVfXaA==
Received: from localhost (111-240-133-12.dynamic-ip.hinet.net.
 [111.240.133.12]) by smtp.gmail.com with ESMTPSA id
 b188-20020a62cfc5000000b006e0252a3570sm4427950pfg.28.2024.02.04.23.40.53
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 04 Feb 2024 23:40:53 -0800 (PST)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v9 18/22] cryptodisk: Fallback to passphrase
Date: Mon,  5 Feb 2024 15:39:51 +0800
Message-Id: <20240205073955.1171-19-glin@suse.com>
X-Mailer: git-send-email 2.35.3
In-Reply-To: <20240205073955.1171-1-glin@suse.com>
References: <20240205073955.1171-1-glin@suse.com>
MIME-Version: 1.0
Received-SPF: permerror client-ip=2a00:1450:4864:20::22a;
 envelope-from=glin@suse.com; helo=mail-lj1-x22a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, Hernan Gatta <hegatta@linux.microsoft.com>,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 Patrick Colp <patrick.colp@oracle.com>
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
