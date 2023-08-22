Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 142EFEE49AB
	for <grub-devel@archiver.kernel.org>; Tue, 22 Aug 2023 18:27:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qYW5j-0006wH-8R; Tue, 22 Aug 2023 14:26:59 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYW5c-0006nm-KC
 for grub-devel@gnu.org; Tue, 22 Aug 2023 14:26:52 -0400
Received: from mail-qt1-x82d.google.com ([2607:f8b0:4864:20::82d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1qYW5a-00044y-3i
 for grub-devel@gnu.org; Tue, 22 Aug 2023 14:26:52 -0400
Received: by mail-qt1-x82d.google.com with SMTP id
 d75a77b69052e-4108da3a9efso21214921cf.0
 for <grub-devel@gnu.org>; Tue, 22 Aug 2023 11:26:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20221208.gappssmtp.com; s=20221208; t=1692728807;
 x=1693333607; 
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=ETmSOmbm3ytWighcOtX/k9fLwmkYjLXLIHYa62vY7ss=;
 b=FDQfTmxZoUBWboB73rvbWycPlUIlEQE9H2POnp+YuGuKqiT4pizRSbZeO4I26PduEn
 EqfdD1D3WsZAP/5L+P3PUF0IYd0gmm3W2p/Geyd8FksSAi/KHp8W+egmKDvV4K+qZXnr
 EGfV6OoZb/NYKBdyYYzqnlMpFdOv9WH7GBcLRu7XmMVzptR+7P+Yd5xPXjdNqz/U6rNl
 DS/SDZV4qwzUNJdpYKiLO1T42rKfqQ9XxsatOtbflUNuWkji48ohLbzLypTrj39cCLFG
 N0dCh6FgR/+ilUbf+Vs2Pw/pid5hTCE+H4742i0nb3gbo6qUrUtk90nMvkcKaPFaojsB
 t5BQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692728807; x=1693333607;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=ETmSOmbm3ytWighcOtX/k9fLwmkYjLXLIHYa62vY7ss=;
 b=jPhGyauCVkfYuODaXOWHQIAFzip6Y18QAsWmdq3BDPyNMrA85P67VA8OAOx1xn2o4V
 y1JjiD1lWewXMiC6mWh+LK9UWA4vNzRjBrH3vuZq7bLueSbT+rNOXzV+JTOH5CTrE4jA
 bvaCW+Aa6xG4+fdMewadHkYJ6qhflISrwyVRJf2muuKnB/EzHvnAsd/9bnixnEg0EJuB
 bONjYmCQCiUb3oWWpEPlBZtrg4htbmY8fRj+3Zs0PFBlC3QLCMWkqGsU4OMU2SDbnR4C
 NqEFS/wVhdQeScKGuc4PDNabwg5KMXWFxSBhm17YHOwONxJGS+a1rLLEb5W1DU1EodsG
 WDaw==
X-Gm-Message-State: AOJu0YyKNMMZUQx63YDfVwuZ4lVqzLAcX17HsdyYrIqaXorDYlIN7Zat
 3v8zbRIwvclwhHlQfXyQXwDUPYH8FUbdsrOCEPU=
X-Google-Smtp-Source: AGHT+IF+04CpAsy+HshiVP2EpMG6YpH3vNbxHUxt9UuoLpvLe7YI5GyiLjlEwQFqccbf0IhCZKNjVw==
X-Received: by 2002:a05:622a:10e:b0:410:b5e:6583 with SMTP id
 u14-20020a05622a010e00b004100b5e6583mr14396279qtw.17.1692728807274; 
 Tue, 22 Aug 2023 11:26:47 -0700 (PDT)
Received: from localhost.localdomain ([199.254.238.56])
 by smtp.gmail.com with ESMTPSA id
 cf24-20020a05622a401800b00405447ee5e8sm3212694qtb.55.2023.08.22.11.26.44
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 22 Aug 2023 11:26:46 -0700 (PDT)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org, Daniel Kiper <dkiper@net-space.pl>,
 Olaf Hering <olaf@aepfle.de>
Cc: Oskari Pirhonen <xxc3ncoredxx@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v2 1/2] docs: Use @ref instead of @xref
Date: Tue, 22 Aug 2023 13:26:28 -0500
Message-Id: <9b49f9ab7319ebe2ecac0f14876e8c72bf4964b6.1692728553.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <cover.1692728553.git.development@efficientek.com>
References: <cover.1692728553.git.development@efficientek.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::82d;
 envelope-from=development@efficientek.com; helo=mail-qt1-x82d.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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

VGhlIEB4cmVmIGNvbW1hbmQgaXMgbWVhbnQgdG8gYmUgdXNlZCBhdCB0aGUgYmVnaW5uaW5nIG9m
IGEgc2VudGVuY2UKYmVjYXVzZSBpdHMgZXhwYW5zaW9uIGNyZWF0ZXMgYSAiU2VlICIgcHJlZml4
IG9uIGFsbCBvdXRwdXQgZm9ybWF0cywgYW5kCm9uIG9sZGVyIG1ha2VpbmZvIHZlcnNpb25zIGlz
IHN0cmljdCBhYm91dCBlbmZvcmNpbmcgYSAnLicgb3IgJywnIGFmdGVyCnRoZSBjb21tYW5kLiBU
aGUgQHJlZiBjb21tYW5kIGhhcyBubyBzdWNoIHJlc3RyaWN0aW9uIGFuZCBpcyBqdXN0IHRoZQps
aW5rLCB3aGljaCBhbGxvd3MgbW9yZSBjb250cm9sIG92ZXIgb3V0cHV0LiBUaGlzIGFsc28gZml4
ZXMgYW4gaXNzdWUKd2hlcmUgdGhlcmUgd2FzIGEgcmVwZWF0ZWQgInNlZSIgaW4gdGhlIG91dHB1
dC4KClJlcG9ydGVkLWJ5OiBPbGFmIEhlcmluZyA8b2xhZkBhZXBmbGUuZGU+ClNpZ25lZC1vZmYt
Ynk6IEdsZW5uIFdhc2hidXJuIDxkZXZlbG9wbWVudEBlZmZpY2llbnRlay5jb20+Ci0tLQogZG9j
cy9ncnViLnRleGkgfCAyICstCiAxIGZpbGUgY2hhbmdlZCwgMSBpbnNlcnRpb24oKyksIDEgZGVs
ZXRpb24oLSkKCmRpZmYgLS1naXQgYS9kb2NzL2dydWIudGV4aSBiL2RvY3MvZ3J1Yi50ZXhpCmlu
ZGV4IDYxZTlhMGU5ZWJmOC4uYzU2ZDlhMGFmYzNiIDEwMDY0NAotLS0gYS9kb2NzL2dydWIudGV4
aQorKysgYi9kb2NzL2dydWIudGV4aQpAQCAtOTU2LDcgKzk1Niw3IEBAIGluZm9ybWF0aW9uLgog
QHN1YnNlY3Rpb24gS2V4ZWMgd2l0aCBncnViMi1lbXUKIAogR1JVQiBjYW4gYmUgcnVuIGluIHVz
ZXJzcGFjZSBieSBpbnZva2luZyB0aGUgZ3J1YjItZW11IHRvb2wuIEl0IHdpbGwKLXJlYWQgYWxs
IGNvbmZpZ3VyYXRpb24gc2NyaXB0cyBhcyBpZiBib290aW5nIGRpcmVjdGx5IChzZWUgQHhyZWZ7
TG9hZGluZworcmVhZCBhbGwgY29uZmlndXJhdGlvbiBzY3JpcHRzIGFzIGlmIGJvb3RpbmcgZGly
ZWN0bHkgKHNlZSBAcmVme0xvYWRpbmcKIGFuIG9wZXJhdGluZyBzeXN0ZW0gZGlyZWN0bHl9KS4g
V2l0aCB0aGUgQGNvZGV7LS1rZXhlY30gZmxhZywgYW5kCiBrZXhlYyg4KSBzdXBwb3J0IGZyb20g
dGhlIG9wZXJhdGluZyBzeXN0ZW0sIHRoZSBAY29tbWFuZHtsaW51eH0gY29tbWFuZAogd2lsbCBk
aXJlY3RseSBib290IHRoZSB0YXJnZXQgaW1hZ2UuIEZvciBzeXN0ZW1zIHRoYXQgbGFjayB3b3Jr
aW5nCi0tIAoyLjM0LjEKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
