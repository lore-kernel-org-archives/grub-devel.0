Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8E94DCCD183
	for <grub-devel@archiver.kernel.org>; Thu, 16 Oct 2025 06:54:03 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v9Hqj-0006KK-Ag; Thu, 16 Oct 2025 02:52:33 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqg-0006IK-Kq
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:30 -0400
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1v9Hqc-0007Ex-1Y
 for grub-devel@gnu.org; Thu, 16 Oct 2025 02:52:29 -0400
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-3ee15b5435bso262785f8f.0
 for <grub-devel@gnu.org>; Wed, 15 Oct 2025 23:52:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1760597542; x=1761202342; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=nuCya4Dgnlr8+w8P8boocAWkpSjMkGV9yzR1NGfk+Y0=;
 b=DKi+gpk/41TFnP+apGHyPebttTwjlFJxWxSIUTMDHgEgVLYpUs7JjoydxbyIL09hgI
 bIehUWNQDCxdvCb3Nkta6qQIbhdtw647nXpOb3DE/CeBsKPun1x+YCyw62VF3/ayCRuV
 eA0gHX4J4V1fELWGdq/+uuSNAEgZgzckdPvC+8OXkRvARxvn1ET0dU1rbzN+o7nSJ2Ps
 yOZpKTDFq37eYHPwQ9POrYNcEjrwgZh/5cBoBqzzsDTrIFaHDOweQbdem+xobvCIF9iS
 TFWQcpqQSKnrXJqaJ6B37krhQr1cnS2TUyc33imMGHePPkSKNiaPxi9St1lV32LQFiXR
 oCjQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1760597542; x=1761202342;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=nuCya4Dgnlr8+w8P8boocAWkpSjMkGV9yzR1NGfk+Y0=;
 b=Eh51z4pZ9lI9pq+OOM9mWoszxn5ts6/V5Tylde4WbNuDytl6jsiQE6m8XSeeIFXN/Z
 03w/ALJarsKe50FlQQj4G6Pw1c41ytQjxJ2fXnW9N4YbuBWT6MY1TTylZ1dD9P1APIwO
 8tKb3AtQ2xZavYG61Hb8YpLIZh0DbSzy5E56PgxQV4mq2a5Q5526/6K5Y49NcHG0EuNj
 bESmNdCD0AXRva3AJX1by02KE+77hNcHNcAP4kIk4o+5fZSMhTaYYPaepPvPwSkMwl2Q
 K1KIYUnm7EPI59cqn9urXVoUHDvF5DoAuJH1swtbqiBxmOLVW54AEE0RieLu8RD1+y6d
 2g+A==
X-Gm-Message-State: AOJu0YwbpMSryB2esVjQm8RnO4efWB8wec6XuzQUMa6z1RKAHbyEouB2
 MsnK+yjk/sEUgY4ARXghx9lxbfPyqadFVHMc1b3LNdXmvY/eo920vHT/moTvkIH2WzC3gVzq5ip
 BevP+
X-Gm-Gg: ASbGncvT0teDmQ1c1Y0bCDCdmfQ6+jGBGJTiR6m8b5Ai4ZU3yWkcfdvUz6V5njWzhSi
 /qRkg7OnTv7cz103july0LILUrwT3kZziSwk4he/e16mcvEK+hgn13QETOmAOeV4ruoJDK1wuvh
 dR1omhI7/mnMoi/0/ddo85Xv5Rztw72UeFDV3O2/AF24efNdH0Rmzp3rJ4sNsbYZ8C9S6tVk+Br
 qX+7E1roY5K81OzU8QXX4BIMGB8KBSm5Q46PBJvigFFddksgdml5aua/pTbN+eAbIMHkIq24eeH
 BR3aOmMEUEbmSsSuiQGKzcaPfZQxRLCHuwdExl9sSK8PetBg6ls8RtZZOAACZZi/7qGqHRCBPHW
 BmL918KmSUpW12Hc/cEgbim6H8ImJQt33DmDahPAdQDa6pm11wKVy18jaVCxEBFJF7uddJQO2aD
 zNaCM9c5R5OPi0MguJ4M//zepXGrZFJB/OND/CN2Qz8mD9BPQzcDZ5Mzf+ctUQu88z3DIDoTu+g
 VsbRI4=
X-Google-Smtp-Source: AGHT+IH4h0yF7zJwb8jSQFykM7pICjYC+8HykwUdBURd9LZl0N2ioIaTYpf3qbsA7j5qgpwj4ebUQQ==
X-Received: by 2002:a05:6000:1867:b0:3ec:db87:e5f4 with SMTP id
 ffacd0b85a97d-42666abb3c9mr16651491f8f.7.1760597541868; 
 Wed, 15 Oct 2025 23:52:21 -0700 (PDT)
Received: from localhost
 (2001-b011-300c-7147-7e57-58ff-fec7-948b.dynamic-ip6.hinet.net.
 [2001:b011:300c:7147:7e57:58ff:fec7:948b])
 by smtp.gmail.com with UTF8SMTPSA id
 d9443c01a7336-290ad977cacsm8607005ad.105.2025.10.15.23.52.21
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 Oct 2025 23:52:21 -0700 (PDT)
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: [PATCH v5 07/12] util/grub-editenv: wire unset_variables to optional
 fs_envblk
Date: Thu, 16 Oct 2025 14:51:52 +0800
Message-ID: <20251016065157.370313-8-mchang@suse.com>
X-Mailer: git-send-email 2.51.0
In-Reply-To: <20251016065157.370313-1-mchang@suse.com>
References: <20251016065157.370313-1-mchang@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=mchang@suse.com; helo=mail-wr1-x431.google.com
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

VGhpcyBwYXRjaCB1cGRhdGVzIHVuc2V0X3ZhcmlhYmxlcygpIHNvIHRoYXQgcmVtb3ZhbHMgYXJl
IGFsc28gYXBwbGllZAp0byB0aGUgZXh0ZXJuYWwgZW52aXJvbm1lbnQgYmxvY2sgd2hlbiBpdCBp
cyBwcmVzZW50LiBUaGUgY29kZSBvcGVucyB0aGUKZXh0ZXJuYWwgYmxvY2ssIGRlbGV0ZXMgdGhl
IHNhbWUgbmFtZWQga2V5cyB0aGVyZSwgYW5kIHRoZW4gd3JpdGVzIHRoZQpleHRlcm5hbCBibG9j
ayBiYWNrIHVzaW5nIGZzX2VudmJsa193cml0ZSgpLiBUaGUgZmlsZSBiYXNlZCBlbnZibGsgaXMK
c3RpbGwgdXBkYXRlZCBhbmQgd3JpdHRlbiBhcyBiZWZvcmUuCgpTaWduZWQtb2ZmLWJ5OiBNaWNo
YWVsIENoYW5nIDxtY2hhbmdAc3VzZS5jb20+ClJldmlld2VkLWJ5OiBOZWFsIEdvbXBhIDxuZ29t
cGExM0BnbWFpbC5jb20+ClJldmlld2VkLWJ5OiBBdm5pc2ggQ2hvdWhhbiA8YXZuaXNoQGxpbnV4
LmlibS5jb20+ClJldmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUu
Y29tPgotLS0KIHV0aWwvZ3J1Yi1lZGl0ZW52LmMgfCAxNCArKysrKysrKysrKysrKwogMSBmaWxl
IGNoYW5nZWQsIDE0IGluc2VydGlvbnMoKykKCmRpZmYgLS1naXQgYS91dGlsL2dydWItZWRpdGVu
di5jIGIvdXRpbC9ncnViLWVkaXRlbnYuYwppbmRleCA2ZWJmYWM0M2YuLjc0MDVmNmJmMyAxMDA2
NDQKLS0tIGEvdXRpbC9ncnViLWVkaXRlbnYuYworKysgYi91dGlsL2dydWItZWRpdGVudi5jCkBA
IC01MDMsMTggKzUwMywzMiBAQCBzdGF0aWMgdm9pZAogdW5zZXRfdmFyaWFibGVzIChjb25zdCBj
aGFyICpuYW1lLCBpbnQgYXJnYywgY2hhciAqYXJndltdKQogewogICBncnViX2VudmJsa190IGVu
dmJsazsKKyAgZ3J1Yl9lbnZibGtfdCBlbnZibGtfb25fYmxvY2sgPSBOVUxMOwogCiAgIGVudmJs
ayA9IG9wZW5fZW52YmxrX2ZpbGUgKG5hbWUpOworCisgIGlmIChmc19lbnZibGsgIT0gTlVMTCkK
KyAgICBlbnZibGtfb25fYmxvY2sgPSBmc19lbnZibGstPm9wcy0+b3BlbiAoZW52YmxrKTsKKwog
ICB3aGlsZSAoYXJnYykKICAgICB7CiAgICAgICBncnViX2VudmJsa19kZWxldGUgKGVudmJsaywg
YXJndlswXSk7CiAKKyAgICAgIGlmIChlbnZibGtfb25fYmxvY2sgIT0gTlVMTCkKKwlncnViX2Vu
dmJsa19kZWxldGUgKGVudmJsa19vbl9ibG9jaywgYXJndlswXSk7CisKICAgICAgIGFyZ2MtLTsK
ICAgICAgIGFyZ3YrKzsKICAgICB9CiAKICAgd3JpdGVfZW52YmxrIChuYW1lLCBlbnZibGspOwog
ICBncnViX2VudmJsa19jbG9zZSAoZW52YmxrKTsKKworICBpZiAoZW52YmxrX29uX2Jsb2NrICE9
IE5VTEwpCisgICAgeworICAgICAgZnNfZW52YmxrLT5vcHMtPndyaXRlIChlbnZibGtfb25fYmxv
Y2spOworICAgICAgZ3J1Yl9lbnZibGtfY2xvc2UgKGVudmJsa19vbl9ibG9jayk7CisgICAgfQog
fQogCiBpbnQKLS0gCjIuNTEuMAoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpo
dHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
