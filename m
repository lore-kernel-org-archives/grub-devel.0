Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A0D36CED62A
	for <grub-devel@archiver.kernel.org>; Wed,  9 Oct 2024 08:17:54 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1syRsx-0000As-Sd; Wed, 09 Oct 2024 04:17:31 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsm-000085-3W
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:21 -0400
Received: from smtp-relay-internal-0.canonical.com ([185.125.188.122])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mate.kukri@canonical.com>)
 id 1syRsk-00076O-Ii
 for grub-devel@gnu.org; Wed, 09 Oct 2024 04:17:19 -0400
Received: from mail-wm1-f72.google.com (mail-wm1-f72.google.com
 [209.85.128.72])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature RSA-PSS (2048 bits) server-digest SHA256)
 (No client certificate requested)
 by smtp-relay-internal-0.canonical.com (Postfix) with ESMTPS id BCC3B3FE4A
 for <grub-devel@gnu.org>; Wed,  9 Oct 2024 08:16:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=canonical.com;
 s=20210705; t=1728461817;
 bh=sfJNAH3MsQISAn25NSdS3m/dzufnUpg3lfm2sBXec38=;
 h=From:To:Cc:Subject:Date:Message-Id:In-Reply-To:References:
 MIME-Version;
 b=GTrPofuEF0BeYfS5rX+Dpm3u49vC5T+yFUyM5EAKllO1Q18nzFO7tmQNmRvxjkME9
 h5xj2OqHcxvg+40zSAgwNF5qJXnjhhVNyehz3keCVZc9w6RfTgvct5jsGPEJKdFXX8
 diWLN6ZY2+f8pnPuWBAzexpY8gbWKaCyPFo8+LtH9buY/W5GB6m1Z8vCUfMmI5E/36
 MAwC+3A/nvHE32mb4n4paAqOHyfDGqc/Dyw/pPDD3oi1IFGUNWyrqA6/Nbh7fJNOvR
 0JT5Lw9Cduzlr8IN7hbij6KUBDbGnV4f1YtjaxyAHJ1a5lGqxcpU1A+Xy+MDS3PXgj
 1IfSe8DNA947w==
Received: by mail-wm1-f72.google.com with SMTP id
 5b1f17b1804b1-42cc4345561so40096025e9.1
 for <grub-devel@gnu.org>; Wed, 09 Oct 2024 01:16:57 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728461810; x=1729066610;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=sfJNAH3MsQISAn25NSdS3m/dzufnUpg3lfm2sBXec38=;
 b=w1/fTRg4WmUidwbrPsSij2/te6qk4UlhatKgo3rEPnKi6JC/UyzeoScZ2SFGyZ5Y1H
 VKKPONZePnVVuRiU3ewmXRUlROi7mfRs56BlJtDFN+qAt6vtb9tLl9PCL1vsI7W4Oube
 MgBBn02bFp81wwmELhzwZC2cTVryY8E8QaDaIZYaWV/LUL3aPvEltmdyo+MC2d99+UsK
 dIbMwcilyNYwKpDM0IBxCn/wQQQJT6lKRlJF+rmrTBCCByX+ehotzokOcZo2SNuhUMqr
 ZSZ7K3NDtkzjAnFhsFl1Bh0IW7eLjWCnRqfntl0t/MxgNOh+n+aDbYNGq3W+uztWRX8h
 D2+g==
X-Gm-Message-State: AOJu0YyCmNColfFeMZf7Bp31chy4myNjxPn9ddqVyoOw7OWC8NwBOFvu
 N5kUarWwD3QoWU65ZT9g0xbTEF90sI2iH+2DT/4RaNdWwD2vg5oa9WAvTAuhY0xaMS7iRk5ydgj
 8rSFJ/nZhDfT5ylxLU6Sii3ET5UHnPyaJp/a8jD3NsILPMtzYDBw1adJqmwtKCCYo7Kf9M1+q
X-Received: by 2002:a05:600c:19d4:b0:430:54a4:5b03 with SMTP id
 5b1f17b1804b1-430ccf089fcmr10093485e9.6.1728461809664; 
 Wed, 09 Oct 2024 01:16:49 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGU6ttoPge7eu0F5F+i6Jgho/92cIHIvSNbJc7y/NaMuj+axeRrcoCDf6Qa/ncWiLlfi/5u9A==
X-Received: by 2002:a05:600c:19d4:b0:430:54a4:5b03 with SMTP id
 5b1f17b1804b1-430ccf089fcmr10093285e9.6.1728461809284; 
 Wed, 09 Oct 2024 01:16:49 -0700 (PDT)
Received: from lungo.lan.mkukri.xyz ([2a01:4b00:d111:4800::4668])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-4304efc2b1bsm31561045e9.1.2024.10.09.01.16.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 09 Oct 2024 01:16:49 -0700 (PDT)
From: Mate Kukri <mate.kukri@canonical.com>
To: grub-devel@gnu.org
Cc: Peter Jones <pjones@redhat.com>,
 Jan Setje-Eilers <jan.setjeeilers@oracle.com>,
 Mate Kukri <mate.kukri@canonical.com>,
 Vladimir Serbinenko <phcoder@gmail.com>,
 Daniel Kiper <daniel.kiper@oracle.com>
Subject: [PATCH v8 02/10] modules: strip .llvm_addrsig sections and similar.
Date: Wed,  9 Oct 2024 09:16:37 +0100
Message-Id: <20241009081645.27489-3-mate.kukri@canonical.com>
X-Mailer: git-send-email 2.39.2
In-Reply-To: <20241009081645.27489-1-mate.kukri@canonical.com>
References: <20241009081645.27489-1-mate.kukri@canonical.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=185.125.188.122;
 envelope-from=mate.kukri@canonical.com;
 helo=smtp-relay-internal-0.canonical.com
X-Spam_score_int: -44
X-Spam_score: -4.5
X-Spam_bar: ----
X-Spam_report: (-4.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.151,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
 RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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

RnJvbTogUGV0ZXIgSm9uZXMgPHBqb25lc0ByZWRoYXQuY29tPgoKQ3VycmVudGx5IGdydWIgbW9k
dWxlcyBidWlsdCB3aXRoIGNsYW5nIG9yIGdjYyBoYXZlIHNldmVyYWwgc2VjdGlvbnMKd2hpY2gg
d2UgZG9uJ3QgYWN0dWFsbHkgbmVlZCBvciBzdXBwb3J0LgoKV2UgYWxyZWFkeSBoYXZlIGEgbGlz
dCBvZiBzZWN0aW9uIHRvIHNraXAgaW4gZ2VubW9kLnNoLCBhbmQgdGhpcyBwYXRjaAphZGRzIHRo
ZSBmb2xsb3dpbmcgc2VjdGlvbnMgdG8gdGhhdCBsaXN0IChhcyB3ZWxsIGFzIGEgZmV3IG5ld2xp
bmVzKToKCi5ub3RlLmdudS5wcm9wZXJ0eQoubGx2bSoKCk5vdGUgdGhhdCB0aGUgZ2xvYiB0aGVy
ZSB3b24ndCB3b3JrIHdpdGhvdXQgYSBuZXcgZW5vdWdoIGxpbmtlciwgYnV0IHRoZQpmYWlsdXJl
IGlzIGp1c3QgcmV2ZXJzaW9uIHRvIHRoZSBzdGF0dXMgcXVvLCBzbyB0aGF0J3Mgbm90IGEgYmln
IHByb2JsZW0uCgpTaWduZWQtb2ZmLWJ5OiBQZXRlciBKb25lcyA8cGpvbmVzQHJlZGhhdC5jb20+
ClNpZ25lZC1vZmYtYnk6IEphbiBTZXRqZS1FaWxlcnMgPGphbi5zZXRqZWVpbGVyc0BvcmFjbGUu
Y29tPgpTaWduZWQtb2ZmLWJ5OiBNYXRlIEt1a3JpIDxtYXRlLmt1a3JpQGNhbm9uaWNhbC5jb20+
ClJldmlld2VkLUJ5OiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNvbT4KUmV2
aWV3ZWQtYnk6IERhbmllbCBLaXBlciA8ZGFuaWVsLmtpcGVyQG9yYWNsZS5jb20+Ci0tLQogZ3J1
Yi1jb3JlL2dlbm1vZC5zaC5pbiB8IDUgKysrKy0KIDEgZmlsZSBjaGFuZ2VkLCA0IGluc2VydGlv
bnMoKyksIDEgZGVsZXRpb24oLSkKCmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZ2VubW9kLnNoLmlu
IGIvZ3J1Yi1jb3JlL2dlbm1vZC5zaC5pbgppbmRleCBlNTdjNGQ5MjAuLjMzNzc1M2M1NyAxMDA2
NDQKLS0tIGEvZ3J1Yi1jb3JlL2dlbm1vZC5zaC5pbgorKysgYi9ncnViLWNvcmUvZ2VubW9kLnNo
LmluCkBAIC01Nyw4ICs1NywxMSBAQCBpZiB0ZXN0IHhAVEFSR0VUX0FQUExFX0xJTktFUkAgIT0g
eDE7IHRoZW4KIAkgICAgQFRBUkdFVF9TVFJJUEAgLS1zdHJpcC11bm5lZWRlZCBcCiAJCS1LIGdy
dWJfbW9kX2luaXQgLUsgZ3J1Yl9tb2RfZmluaSBcCiAJCS1LIF9ncnViX21vZF9pbml0IC1LIF9n
cnViX21vZF9maW5pIFwKLQkJLVIgLm5vdGUuZ251LmdvbGQtdmVyc2lvbiAtUiAubm90ZS5HTlUt
c3RhY2sgXAorCQktUiAubm90ZS5HTlUtc3RhY2sgXAorCQktUiAubm90ZS5nbnUuZ29sZC12ZXJz
aW9uIFwKKwkJLVIgLm5vdGUuZ251LnByb3BlcnR5IFwKIAkJLVIgLmdudS5idWlsZC5hdHRyaWJ1
dGVzIFwKKwkJLVIgJy5sbHZtKicgXAogCQktUiAucmVsLmdudS5idWlsZC5hdHRyaWJ1dGVzIFwK
IAkJLVIgLnJlbGEuZ251LmJ1aWxkLmF0dHJpYnV0ZXMgXAogCQktUiAuZWhfZnJhbWUgLVIgLnJl
bGEuZWhfZnJhbWUgLVIgLnJlbC5laF9mcmFtZSBcCi0tIAoyLjM5LjIKCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
