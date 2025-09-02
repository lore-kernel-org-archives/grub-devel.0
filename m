Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 16EEACA1005
	for <grub-devel@archiver.kernel.org>; Tue,  2 Sep 2025 06:47:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1utKnP-0004d9-OC; Tue, 02 Sep 2025 02:47:11 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmo-00041d-Cq
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:38 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1utKmk-0001J0-Ts
 for grub-devel@gnu.org; Tue, 02 Sep 2025 02:46:33 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3cf48bde952so3387791f8f.0
 for <grub-devel@gnu.org>; Mon, 01 Sep 2025 23:46:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1756795589; x=1757400389; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=EK+XzrcIFok11aYKyFlG4WdqD53UT68N7mZtHHvfGpM=;
 b=QxTVv96qBMaspOMA5XQ7F/TAmTa39DRzU/fbiAOSQs03ikrFy27r8rDhOuwSCc3u5r
 6mMgFSIWQ01gUYvDKouiU+zrO3udZAB/kchtBiWyq+VdYsiTiiSMlInj2CeSMRJ9ez18
 1EP0Wkcs1p0FaJ3qzLyLLWUrvU+Di7zNSskOPYqwbmhTzQ3H83oZ/hCNLk5rhHZ5FJ1o
 g5JVxYNeObr7QsMvSqIkMNjRps2gLnfSDtIeYEXlfeR1LO3gaiL/heZ3mHSy1cJL6Fmi
 eCOUzyygNxfQLWJk7PETYPV8CHRzQpzJ0s10H4EkHvPPLVxxR8fiuf+LyTGX2O2FJnC0
 NxNg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756795589; x=1757400389;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=EK+XzrcIFok11aYKyFlG4WdqD53UT68N7mZtHHvfGpM=;
 b=IJQQsd6sOFoofEdJuRaOsNgzNZYMr3xOn0mmMd+fWwZjSS55aOwfdsdzLcdTpd+/1c
 I2CjNl2tKImKGjywpSK2Uneo/eleCyIo7TMKW/ysPuVCTsDNuYtxA6CrPQrtrQcqqVAA
 t/ktkTtmZ5vfTZRYywOdTKobyh39hbY2ia3Tblr6A37QcJ0UKYfSudH4mRKdZr3SOi/a
 usqCfBOaZFqR7SfLAnMzW03XoaAwFiYKCo0miXvGtLptQyqdnY1NtABOk2rNyCuAz/be
 KZV74oMx/FvQjAldk2/g+1tSPnMjfHsmrQck77dGWz7ESL7ggA19LE3Dca+MQn0jy+Vt
 MSkg==
X-Gm-Message-State: AOJu0YwSKRtU0xsEtUTZXG/Y0tyo+5IQLUqmxXJW+NyTFmHjasR6cE8R
 0TiUQKVGJB4reWvbDfwQ9QSYhEJrDTRbhq6y3H9RTQ32TL3BsUGSVGd5tmre4q5TKySxoRhtPPv
 9PrQF
X-Gm-Gg: ASbGncsfIZLpjuUurZd0QA10MXotYGoabh/JXlk6mJB8MZ8DZIEGmSp0cG89lnFKO9+
 ELyPrpS2IWMftHT/Lc7vdt9K7RlQ6oqX5ySMG9fFmDy3Q2osflb8MxN3l3bIJ0PiVsv4qiIHzA2
 e1RmvpSI48a64j392r63pqVls/EK9kd1+eU6oU/IXKxQoNtrm68D2ls4BV5D9PvItm19B++oKYY
 yZKtHnaw7663FP6JGxiSL3FG5AkaDnsWGFBece5lFkD1uczsX7goSSnfchHwCopJh/7LgYOrOU+
 dFkAgwcQOCjuKatAmBfePSNYcDwa9d+2VeMAnEOMLn5X+X1P4TrSpimDHzmBqK6R3QrtPWwxS6U
 Mj7lcA3kkQm+nm1I/9NQiziiDVAdddzN0FyPLgMW/XsbFLI3Igh0bSyOKsMPDlVcfhqZk8ySs9b
 eSyE09tvv3VjIB+6LT2KGkcj+SJQ==
X-Google-Smtp-Source: AGHT+IHETcdrBEQe5c/EF87vb471JETOvLM2NDvCRrrutncjoXex8zxlgOwCDkiAzA563QANKQNWpQ==
X-Received: by 2002:a05:6000:2212:b0:3cf:a44b:2705 with SMTP id
 ffacd0b85a97d-3d1def61e38mr7168470f8f.48.1756795588667; 
 Mon, 01 Sep 2025 23:46:28 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-f28d-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:f28d:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 98e67ed59e1d1-329c283b027sm3432011a91.28.2025.09.01.23.46.27
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 01 Sep 2025 23:46:28 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH 7/8] btrfs: add environment block to reserved header area
Date: Tue,  2 Sep 2025 14:46:03 +0800
Message-ID: <20250902064605.206895-8-mchang@suse.com>
X-Mailer: git-send-email 2.50.1
In-Reply-To: <20250902064605.206895-1-mchang@suse.com>
References: <20250902064605.206895-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=mchang@suse.com; helo=mail-wr1-x436.google.com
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

VGhpcyBwYXRjaCByZXNlcnZlcyBzcGFjZSBmb3IgdGhlIEdSVUIgZW52aXJvbm1lbnQgYmxvY2sg
aW5zaWRlIHRoZQpCdHJmcyBoZWFkZXIuIFRoZSBibG9jayBpcyBwbGFjZWQgYXQgYW4gb2Zmc2V0
IG9mIDI1NiBLaUIgZnJvbSB0aGUgc3RhcnQKb2YgdGhlIGRldmljZSBhbmQgb2NjdXBpZXMgb25l
IHNlY3Rvci4gVG8gcHJvdGVjdCB0aGUgc3BhY2UsIG92ZXJmbG93Cmd1YXJkIHNlY3RvcnMgYXJl
IHBsYWNlZCBiZWZvcmUgYW5kIGFmdGVyIHRoZSByZXNlcnZlZCBibG9jay4KClRoZSBCdHJmcyBo
ZWFkZXIgYWxyZWFkeSBkZWZpbmVzIHJlZ2lvbnMgZm9yIGJvb3Rsb2FkZXIgdXNlLiBCeSBhZGRp
bmcKdGhpcyBlbnRyeSwgR1JVQiBnYWlucyBhIGZpeGVkIGFuZCBzYWZlIGxvY2F0aW9uIHRvIHN0
b3JlIHRoZQplbnZpcm9ubWVudCBibG9jayB3aXRob3V0IGNvbmZsaWN0aW5nIHdpdGggb3RoZXIg
c3RydWN0dXJlcyBpbiB0aGUKaGVhZGVyLgoKU2lnbmVkLW9mZi1ieTogTWljaGFlbCBDaGFuZyA8
bWNoYW5nQHN1c2UuY29tPgpSZXZpZXdlZC1ieTogTmVhbCBHb21wYSA8bmdvbXBhMTNAZ21haWwu
Y29tPgotLS0KIGdydWItY29yZS9mcy9idHJmcy5jIHwgMyArKy0KIDEgZmlsZSBjaGFuZ2VkLCAy
IGluc2VydGlvbnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZnMv
YnRyZnMuYyBiL2dydWItY29yZS9mcy9idHJmcy5jCmluZGV4IDdiZjhkOTIyZi4uY2VhY2MxMTUx
IDEwMDY0NAotLS0gYS9ncnViLWNvcmUvZnMvYnRyZnMuYworKysgYi9ncnViLWNvcmUvZnMvYnRy
ZnMuYwpAQCAtMjM0MSw3ICsyMzQxLDcgQEAgc3RydWN0IGVtYmVkX3JlZ2lvbiB7CiAKIHN0YXRp
YyBjb25zdCBzdHJ1Y3QgewogICBzdHJ1Y3QgZW1iZWRfcmVnaW9uIGF2YWlsYWJsZTsKLSAgc3Ry
dWN0IGVtYmVkX3JlZ2lvbiB1c2VkWzZdOworICBzdHJ1Y3QgZW1iZWRfcmVnaW9uIHVzZWRbN107
CiB9IGJ0cmZzX2hlYWQgPSB7CiAgIC5hdmFpbGFibGUgPSB7MCwgR1JVQl9ESVNLX0tpQl9UT19T
RUNUT1JTICgxMDI0KX0sIC8qIFRoZSBmaXJzdCAxIE1pQi4gKi8KICAgLnVzZWQgPSB7CkBAIC0y
MzQ5LDYgKzIzNDksNyBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IHsKICAgICB7R1JVQl9ESVNLX0tp
Ql9UT19TRUNUT1JTICg2NCkgLSAxLCAxfSwgICAgICAgICAgICAgICAgICAgICAgICAvKiBPdmVy
ZmxvdyBndWFyZC4gKi8KICAgICB7R1JVQl9ESVNLX0tpQl9UT19TRUNUT1JTICg2NCksIEdSVUJf
RElTS19LaUJfVE9fU0VDVE9SUyAoNCl9LCAvKiA0IEtpQiBzdXBlcmJsb2NrLiAqLwogICAgIHtH
UlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDY4KSwgMX0sICAgICAgICAgICAgICAgICAgICAgICAg
ICAgIC8qIE92ZXJmbG93IGd1YXJkLiAqLworICAgIHtHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMg
KEVOVl9CVFJGU19PRkZTRVQpIC0gMSwgM30sICAgICAgICAgIC8qIEVudmlyb25tZW50IEJsb2Nr
LiAqLwogICAgIHtHUlVCX0RJU0tfS2lCX1RPX1NFQ1RPUlMgKDEwMjQpIC0gMSwgMX0sICAgICAg
ICAgICAgICAgICAgICAgIC8qIE92ZXJmbG93IGd1YXJkLiAqLwogICAgIHswLCAwfSAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIC8qIEFycmF5
IHRlcm1pbmF0b3IuICovCiAgIH0KLS0gCjIuNTAuMQoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
