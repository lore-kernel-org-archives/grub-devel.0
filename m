Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AD3DACFC521
	for <grub-devel@archiver.kernel.org>; Sat, 22 Nov 2025 09:43:01 +0000 (UTC)
Received: from [::1] (helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vMRrG-0000dz-Pf; Fri, 21 Nov 2025 09:11:48 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnM-0005t4-9S
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:12 -0500
Received: from mail-wr1-x431.google.com ([2a00:1450:4864:20::431])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <radoslav.kolev@suse.com>)
 id 1vMNnK-0006R3-Fl
 for grub-devel@gnu.org; Fri, 21 Nov 2025 04:51:12 -0500
Received: by mail-wr1-x431.google.com with SMTP id
 ffacd0b85a97d-42b3720e58eso1459640f8f.3
 for <grub-devel@gnu.org>; Fri, 21 Nov 2025 01:51:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1763718667; x=1764323467; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=gZwLVX76QgmZ8klzCFBg5M/VxrIXDdd4zx+HXRPWK9g=;
 b=aAvjOqUQHTzZgKRVsPzdXiZ3L2Upnb/chBm+xkzK4TfI41zCSKrKiIceWqcmVr5Qxd
 EgzrZrCXo1YJzIeAmghKkT4+YCfSNVwrnQvzhwrTgycm170Rykpb8/hipWrT4yO8f4I3
 gOHTw1S2WDfe1aAhKTxCL2V+kw7oXNVhoUYOKlrf5ZLam9xvYebPLZ55/9u0vhmCXt0r
 aITmWtBT82iDte0z6IUF76NMnHrErmddqSf8V6m0riydbwhqtAePh+s+uNywjpDU8irU
 hq/xQ9WEcJVXYl1iKjvWkWiZlyuD2+1e2L0DI3uoU8ZDULdHMqxJjD6N8eNOx8q43jm7
 DbnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763718667; x=1764323467;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
 :to:cc:subject:date:message-id:reply-to;
 bh=gZwLVX76QgmZ8klzCFBg5M/VxrIXDdd4zx+HXRPWK9g=;
 b=ae4SOQCzVKzvqnptOSySuErfgNuScTrXgRxAydRAHPdwg8sCnx4F59x9IBv9+2y486
 fzDzXj/Wmm5ir4j5ieoxJhKTbg1nCym8g+LbFLcj1nYOJOv0tjiz/rLMg/nMKMoxGIIi
 8dhl1mGaATAiA+YkDSOSL1GLIOWDypHS9VYfzcXCBp4Ke9lMyGnqkK/TyAJ6OhIQ4d47
 AsJATdiE9RJmUavTG9P2E+3PUVwrzAkLRLKb+/9k5SOa+lhl9R30lxVGrSqGfvyyv7pA
 56KRzhyetMj4kLO3CjOHTOmEq/4S255nP03XQ3RuRExAEmAMXMcetBNfJXgQcF6dkn/m
 1M0w==
X-Gm-Message-State: AOJu0YzeXQkVAwMdle81FT7iiPq3LRrmbgrZMzAwxctDL2vJZW+4iKJa
 mUzmerCDYTsZ80+v55VT5Ov+YmDTrHiEF3Em4Y7k5YQH1NYbSQ/IxU+obFU3YJbVOVHNvrloyAr
 npSQO
X-Gm-Gg: ASbGncvQLBUjw5mIwnTjZ513LXyx8fDjfgRlwRU3yQtizNBPlKgIhvBjjXAi03Waa+d
 /rRwwXKkLJCAzxJCZb27eFXqIWfEmPv6iZP4zGQaYKdDg3El7qBYUEmqFc0O+1Y46GM0GxcefO7
 qe3/Op+qjbol0iI3ZV9EaBIcTXHlnZAZ96N6308/6vPH1mQvK6/gSJQ2VsrYa5D7fAzjp6J1k6n
 dhV5j2hAhZgXuxW037KuC4Ai6A2eV373DBKvXF1Obtiu6Yb1MxilQ++F1dPh7yrYIPzDNjRpb6s
 GlqxDEV/PH+T/b0sR0W8k4pPQ6IszVxhmpCU/cDJ6LE1ca5L3FdeREelMEbBZ1NSpO36729m3yU
 8Xc8n6MHWcFaNPGNXH0KyxqOOQdpGwTd09iqLA0rqU426Vgso4owoK5xWHMTS0AEsH/hHYxBS1I
 SRkmzzh4z2wI8g0h/C7q5HmMUwNR1N+w==
X-Google-Smtp-Source: AGHT+IEGHnzXkz87sPQVprSGeUW0sIzO8KCdYBpZFF0+1GMsUBQ4g8a/3XpDl+UypQgCSPu0zxgMhQ==
X-Received: by 2002:a05:6000:40c9:b0:42b:394a:9b1 with SMTP id
 ffacd0b85a97d-42cc1d27a2fmr1690665f8f.37.1763718667378; 
 Fri, 21 Nov 2025 01:51:07 -0800 (PST)
Received: from localhost.localdomain ([46.232.155.125])
 by smtp.gmail.com with ESMTPSA id
 ffacd0b85a97d-42cb7fa35c2sm9255536f8f.25.2025.11.21.01.51.06
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 21 Nov 2025 01:51:06 -0800 (PST)
To: grub-devel@gnu.org
Subject: [PATCH 1/5] blsuki: fix typo in entry parameter description
Date: Fri, 21 Nov 2025 11:50:48 +0200
Message-ID: <20251121095052.3585756-2-radoslav.kolev@suse.com>
X-Mailer: git-send-email 2.51.1
In-Reply-To: <20251121095052.3585756-1-radoslav.kolev@suse.com>
References: <20251121095052.3585756-1-radoslav.kolev@suse.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2a00:1450:4864:20::431;
 envelope-from=radoslav.kolev@suse.com; helo=mail-wr1-x431.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 21 Nov 2025 08:56:01 -0500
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
Cc: Radoslav Kolev <radoslav.kolev@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

U2lnbmVkLW9mZi1ieTogUmFkb3NsYXYgS29sZXYgPHJhZG9zbGF2LmtvbGV2QHN1c2UuY29tPgot
LS0KIGdydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAx
IGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21t
YW5kcy9ibHN1a2kuYyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwppbmRleCBkMDg5ZGVj
NjIuLjg4MzdlMTFjOSAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2Jsc3VraS5jCisr
KyBiL2dydWItY29yZS9jb21tYW5kcy9ibHN1a2kuYwpAQCAtODgsNyArODgsNyBAQCBzdGF0aWMg
Y29uc3Qgc3RydWN0IGdydWJfYXJnX29wdGlvbiB1a2lfb3B0W10gPQogICAgIHsiZW5hYmxlLWZh
bGxiYWNrIiwgJ2YnLCAwLCAiRmFsbGJhY2sgdG8gdGhlIGRlZmF1bHQgQkxTIHBhdGggaWYgLS1w
YXRoIGZhaWxzIHRvIGZpbmQgVUtJIGVudHJpZXMuIiwgMCwgQVJHX1RZUEVfTk9ORX0sCiAgICAg
eyJzaG93LWRlZmF1bHQiLCAnZCcsIDAsIE5fKCJBbGxvdyB0aGUgZGVmYXVsdCBVS0kgZW50cnkg
dG8gYmUgYWRkZWQgdG8gdGhlIEdSVUIgbWVudS4iKSwgMCwgQVJHX1RZUEVfTk9ORX0sCiAgICAg
eyJzaG93LW5vbi1kZWZhdWx0IiwgJ24nLCAwLCBOXygiQWxsb3cgdGhlIG5vbi1kZWZhdWx0IFVL
SSBlbnRyaWVzIHRvIGJlIGFkZGVkIHRvIHRoZSBHUlVCIG1lbnUuIiksIDAsIEFSR19UWVBFX05P
TkV9LAotICAgIHsiZW50cnkiLCAnZScsIDAsIE5fKCJBbGxvdyBzcGVjaWZpY1VLSUkgZW50cmll
cyB0byBiZSBhZGRlZCB0byB0aGUgR1JVQiBtZW51LiIpLCBOXygiRklMRSIpLCBBUkdfVFlQRV9G
SUxFfSwKKyAgICB7ImVudHJ5IiwgJ2UnLCAwLCBOXygiQWxsb3cgc3BlY2lmaWMgVUtJIGVudHJp
ZXMgdG8gYmUgYWRkZWQgdG8gdGhlIEdSVUIgbWVudS4iKSwgTl8oIkZJTEUiKSwgQVJHX1RZUEVf
RklMRX0sCiAgICAgezAsIDAsIDAsIDAsIDAsIDB9CiAgIH07CiAjZW5kaWYKLS0gCjIuNTEuMQoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
