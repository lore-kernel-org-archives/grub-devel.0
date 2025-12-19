Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 78BC8D74962
	for <grub-devel@archiver.kernel.org>; Fri, 19 Dec 2025 14:26:23 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vWbQO-0006Hc-19; Fri, 19 Dec 2025 09:25:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbQ2-0006Cb-4H
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:24 -0500
Received: from mail-wm1-x332.google.com ([2a00:1450:4864:20::332])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vWbPz-00032P-82
 for grub-devel@gnu.org; Fri, 19 Dec 2025 09:25:20 -0500
Received: by mail-wm1-x332.google.com with SMTP id
 5b1f17b1804b1-4777771ed1aso13844105e9.2
 for <grub-devel@gnu.org>; Fri, 19 Dec 2025 06:25:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1766154314; x=1766759114; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=9n5re8f3uOotX6DfssuOq8EJHBFVrHgX0RRlNNLGivA=;
 b=KZ5XOa6RBaAM2W6AEbKjhSKnCjyM8Z4ouc2wW4ZaJfLry6AQvn0lAw6b8pgBkBLsPQ
 N0tZDGnQCEQvIdvkfVmsD9sZd72nV9nor3rGGu3wDUdHs/xIdnKC9M0rWBsKgNIWWvUY
 SXnsmIQrwqGjrBty6qZJGm3eufcaS07YpB5dBqILcgkGaemEfhSrkkGeP8iKK+sX2jz3
 mVAeqZTN8kqvAiF/nSpVA4oGMp25cx4sgPgYGqbgcSqy9pwY/wWp2Ur2+WEmv9TsuKVE
 Gu4yUsIl4KJLQ0NAYcwAA/hnbldEFYDX6yW3tmhXmhiw/yazXXHd9e0RUcNKSxg1eN3V
 C9oQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1766154314; x=1766759114;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=9n5re8f3uOotX6DfssuOq8EJHBFVrHgX0RRlNNLGivA=;
 b=CPbmj4bBc90rp2uvV65sBJLZkFNBlsETl8KH7kYojSTY2FTT3MwH2fuyRPV/DFTqm0
 HeqfTkYyP0fM1GoUzYgflDRG305R8eBAL0HzFk7MPcOrY/btyRl814JPIXD/2D1DZr7o
 wolHG5XRCjY0veYEG4UPwA3s1A+ftiseKuzHkC1h3hVJJlUpQ2sYDGzO8BaAQkel9JsT
 iJP1OxdZnR31CmixIEdalL6sEfcdJUDu4fXirzMaWPjWTqvVWgGP5g0Z+MaifqgpWsJ1
 xfWTX2RFQgfREnhq7/P7Nzb/88ptZDZYdujkTjchylGCU+LZQhNZ1YMEUFervYxeXwfl
 lDFw==
X-Gm-Message-State: AOJu0YwdeoY2il0Ao2Fl2xEMqmAS/Ul6Ex902wn7LoFukAEt/YCbp3vy
 66i0aM9pd/wnOAyfqzkgwMI6BEsJcScqJ8S0q1pAGXIqeVEUwI20rdYTMI2WsSY6/+u6Dl/e+lY
 IVWJ3
X-Gm-Gg: AY/fxX6ELgdgxOI+rfo1DeT80eMaQHzqK0wYJYtPKF7SeFu4urbdMvMKZnabaJ7AlDg
 SInnojmP84U25gTxOzhCXLe0NqFo+NXd7NrYseQqXoGcQeuW66Btz3cyOKLeorSPBFkLCRXqmzB
 ClYkNAetvG8D1CShRFV8er80mzvZxWQCsVQbZgAOWqom+8FyFcdvrd5vw8doAD+cHetFccbGpEx
 QRX8YZez2dmWVXN05/QBztKjlMwLcnxsdEdwF70TdAFfw6MHDqQiNIMAL81l7jp8noUf0cq0cr0
 d9WGSJ6gCIDJEookLBjrSp5FbRNCB7RSXv+rKY3ZXnnOjxFyhBIDm+M2ENdDB6fzGDYdRDOHmOq
 KxgG36g/QgeWEjk1+ir9uMc1P6lMcylowzGIAcGP2ozsPahFq5um06lrFXvSYwt9ET1Ymnu/iYy
 LjTAswRHII5sYoPafcnWHsecoUx9Iy7KhD05mPnBjC
X-Google-Smtp-Source: AGHT+IGWtMtVW88vG6WhV6sU5vledm4kSUQTR3RaaBaq6eYoWuFHYWKrxwoDARlozkdD+5clFAhcmA==
X-Received: by 2002:a05:600c:3b87:b0:477:aed0:f3fd with SMTP id
 5b1f17b1804b1-47d1953b7b0mr32427715e9.8.1766154313665; 
 Fri, 19 Dec 2025 06:25:13 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 5b1f17b1804b1-47be279c637sm93071735e9.11.2025.12.19.06.25.12
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 19 Dec 2025 06:25:13 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH v3 0/5] blsuki: fix misc comments/issues
Date: Fri, 19 Dec 2025 16:24:58 +0200
Message-ID: <20251219142503.417995-1-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::332;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wm1-x332.google.com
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
From: Radoslav Kolev via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Radoslav Kolev <radoslav.kolev@suse.com>, alec.r.brown@oracle.com,
 pjones@redhat.com, 93sam@debian.org, mlewando@redhat.com, lsandova@redhat.com,
 bluca@debian.org, mate.kukri@canonical.com, julian.klode@canonical.com,
 dkiper@net-space.pl
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

QSBudW1iZXIgb2Ygc21hbGwgZml4ZXMgdG8gY29tbWVudHMvZGVzY3JpcHRpb24gaW4gdGhlIGJs
c3VraSBjb21tYW5kLgpBbHNvIGFkZCBhIGNoZWNrIHRoYXQgbm8gYXJndW1lbnRzIGFyZSBzdXBw
bGllZCAobm9uZSBhcmUgZXhwZWN0ZWQpIGFuZAppZiBhbnkgYXJlIGZvdW5kIGRpc3BsYXkgYW4g
ZXJyb3IgaW5zdGVhZCBvZiBpZ25vcmluZyB0aGVtIHNpbGVudGx5LgoKVGhlIG9ubHkgY2hhbmdl
IGluIGJlaGF2aW91ciBpcyBpbiB0aGUgZmFsbGJhY2sgY2FzZSBmb3IgYmxzY2ZnLCB3aGVyZQpj
dXJyZW50bHkgaXQgYWx3YXlzIGZhbGxzIGJhY2sgdG8gdGhlIGRldmljZSBwb2ludGVkIGJ5ICRy
b290LCBldmVuIGlmCmFub3RoZXIgb25lIHdhcyBzcGVjaWZpZWQgdmlhIHRoZSAtcCBvcHRpb24u
Cgp2MjoKICogTW92ZWQgdGhlIG5vIGFyZ3VtZW50cyBjaGVjayB0byBjYWxsZXIgZnVuY3Rpb25z
CiAqIEFkZGVkIGRlc2NyaXB0aW9uIG9mIHR5cG8gZml4IGluIHBhdGNoICMxCgp2MzoKICogQWRk
ZWQgbW9yZSBkZXRhaWxzIGluIGNvbW1pdCBtZXNzYWdlIG9mIHBhdGNoIzIgCiAqIFJlcGhyYXNl
ZCBlcnJvciBpbiBwYXRjaCM1IGZyb20gIm5vIGFyZ3VtZW50cyBleHBlY3RlZCwgc2VlIC0taGVs
cCIKICAgdG8gInVuZXhwZWN0ZWQgYXJndW1lbnQocykgZm91bmQsIHNlZSAtLWhlbHAiIGFuZCBh
ZGRlZCBtb3JlIGRldGFpbHMKICAgaW4gY29tbWl0IG1lc3NhZ2UKClJhZG9zbGF2IEtvbGV2ICg1
KToKICBibHN1a2k6IGZpeCB0eXBvIGluIGVudHJ5IHBhcmFtZXRlciBkZXNjcmlwdGlvbgogIGJs
c3VraTogZml4IHBvc2l0aW9uIG9mIERJUiBwYXJhbWV0ZXIgaW4gYmxzY2ZnIGNvbW1hbmQgc3Vt
bWFyeQogIGJsc3VraTogdXNlIHNwZWNpZmllZCBkZXZpY2UgaW4gY2FzZSBvZiBmYWxsYmFjawog
IGJsc3VraTogZml4IGRlZmF1bHQgbG9jYXRpb24gaW4gY29tbW1lbnQgdG8gL2xvYWRlci9lbnRy
aWVzCiAgYmxzdWtpOiBlcnJvciBvdXQgaWYgdW5leHBlY3RlZCBhcmd1bWVudHMgYXJlIHN1cHBs
aWVkCgogZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jIHwgMTYgKysrKysrKysrKy0tLS0tLQog
MSBmaWxlIGNoYW5nZWQsIDEwIGluc2VydGlvbnMoKyksIDYgZGVsZXRpb25zKC0pCgotLSAKMi41
MS4xCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1
Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251
Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
