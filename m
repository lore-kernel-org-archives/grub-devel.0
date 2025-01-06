Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 4A315E77188
	for <grub-devel@archiver.kernel.org>; Mon,  6 Jan 2025 07:06:37 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUhBi-0001SZ-Pb; Mon, 06 Jan 2025 02:06:10 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBg-0001SG-19
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:08 -0500
Received: from mail-qv1-xf2a.google.com ([2607:f8b0:4864:20::f2a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUhBc-0001X3-M6
 for grub-devel@gnu.org; Mon, 06 Jan 2025 02:06:07 -0500
Received: by mail-qv1-xf2a.google.com with SMTP id
 6a1803df08f44-6dcf63155b0so61769166d6.1
 for <grub-devel@gnu.org>; Sun, 05 Jan 2025 23:06:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736147162;
 x=1736751962; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=dp5Nsx4mUs5FF5WlyGDQLsVPYxDGgf4UUz7yuG8PITQ=;
 b=hCPoajmpLtew/LMbcMuZOn4cyvuYB/V6YTiK12CoDJ2VlA3omEDlC6JpXhDGo0Zs8I
 d7ifFGbhitHUrCxVcatOVFEMXkVmHm2JLXFijpG4ZFc8UAqlFro/G42sum75DM1v6h7G
 dqrvZaevC4TcQb3YdxIORcwnXQdM0/rIDiSDlAjpfSil3qDKPjbIP243yc7M69ZsuaaR
 onyaVILMZ5hSQI04RJMh+czqlXegQOYv8pmrIQlEvz1+slywulMwl0LkJe8BwlIZlyu7
 UvqQ5TwtBYgY+J5JHl92uLZKZVkzoM3m7NujBSgXRorMKxLWfraeRC1QdSg3DAV9xDvG
 WAhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736147162; x=1736751962;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=dp5Nsx4mUs5FF5WlyGDQLsVPYxDGgf4UUz7yuG8PITQ=;
 b=rS5KYR1BZhIkat72Zp35ev4fqZSYxB8dY7qaF7DBOeujf/edUDNfTB9x2j5JJMq6qQ
 hr5rff6rIZY2jTW3rzHaCALNTH3K9t/ZWVOAtjtfUhn9+pLsQrZe2EzmZuBatXpJNnCD
 J3vUlWXyN0QS+WBXwmu7cLWG8GqkM43b03cEz6PHKUzilCECdi7riibicnFsweJ6BHyJ
 RYeevEg0Ml95VVlhxNPGdAXgtY+SupI2OKWx4bK+gGQswdc7O9Mp8Pd8F0R+3SFJvWpW
 CppUP01XuQZiuTaKH1dScxiYlN0ydwmJyqb9az36b8KuKKuRXLiZcAOJZFJoMGzDnsUH
 Tk+Q==
X-Gm-Message-State: AOJu0YwPYPtpXrWe/ER8XhNuQoS0akwyK9tdagY//XshSsdVDtjFtknx
 JPCFsPIaBwgaGQHEcdOYdgPJCjlGKQYYZqv8L/zIKrlfJ3uD/3YHsXB3KAE/vXrAgOAPPy0GIzw
 =
X-Gm-Gg: ASbGncupRJMRYbc7cKfro32RFCDhwH9VNu8dZ4nGYjXOSt2fAz4BrpDfisgMK1W7sqc
 kZZyzE+krlcFk0/+RRbixfCdpwh6dBpwjPtn2aEj3G9Lw5WXklM0QK9ffN2Ur6cPkfRkaWK16G5
 46rzoMam5WgzSYNt9NZbnh4TznDqgTLgWwgOiWNtZ5/lJJmfV4fRtFqFHYqQ/cT43DuFyYSytro
 79keaG5TpI3gbbZIkdSvc6rLPn2Ky1W98PpTmI40vypTiPfYRyK5Wk0cG/R5X6iuKFz5L/UCAsn
 JA==
X-Google-Smtp-Source: AGHT+IFuPl7MUc48sbhRSMlzulyAVs+w6XAwX2YrFn6RZODAlsoKHIIH8Xg8j3xX2zQf0YeNrPPnkA==
X-Received: by 2002:a05:6214:2a48:b0:6d8:899e:c3bf with SMTP id
 6a1803df08f44-6dd2339fdd6mr960351306d6.34.1736147161995; 
 Sun, 05 Jan 2025 23:06:01 -0800 (PST)
Received: from localhost.localdomain ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6dd180ea960sm167856976d6.12.2025.01.05.23.05.59
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sun, 05 Jan 2025 23:06:00 -0800 (PST)
From: Glenn Washburn <development@efficientek.com>
To: grub-devel@gnu.org,
	Daniel Kiper <dkiper@net-space.pl>
Cc: Vladimir Serbinenko <phcoder@gmail.com>,
 Glenn Washburn <development@efficientek.com>
Subject: [PATCH v4 0/6] More ls improvements
Date: Mon,  6 Jan 2025 01:02:38 -0600
Message-Id: <cover.1736132547.git.development@efficientek.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::f2a;
 envelope-from=development@efficientek.com; helo=mail-qv1-xf2a.google.com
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

Q29uc2lkZXJpbmcgRGFuaWVsJ3MgZmVlZGJhY2sgb24gdGhlIHYyIG9mIHRoaXMgcGF0Y2ggc2Vy
aWVzLCBJJ3ZlIGJyb2tlbiB1cApwYXRjaGVzICMxIGFuZCAjMiBhbmQgZHJvcHBlZCBwYXRjaCAj
MyBmcm9tIHRoZSBvcmlnaW5hbCBzZXJpZXMuIFRoZXNlIGNoYW5nZXMKbWFrZSB0aGUgb3V0cHV0
IG9mIHRoZSBscyBjb21tYW5kIGEgbGl0dGxlIG1vcmUgbGlrZSB0aGUgR05VIGxzIG91dHB1dC4K
CkdsZW5uIFdhc2hidXJuCgp2NDogQWRkIG1pc3NpbmcgcGFyZW50aGVzaXMKCkdsZW5uIFdhc2hi
dXJuICg2KToKICBjb21tYW5kcy9sczogUmV0dXJuIHByb3BlciBHUlVCX0VSUl8qIGZvciBmdW5j
dGlvbnMgcmV0dXJuaW5nIHR5cGUKICAgIGdydWJfZXJyX3QKICBjb21tYW5kcy9sczogTWVyZ2Ug
cHJpbnRfZmlsZXNfbG9uZyBhbmQgcHJpbnRfZmlsZXMgaW50byBwcmludF9maWxlCiAgY29tbWFu
ZHMvbHM6IFNob3cgbW9kaWZpY2F0aW9uIHRpbWUgZm9yIGZpbGUgcGF0aHMKICBjb21tYW5kcy9s
czogT3V0cHV0IHBhdGggZm9yIHNpbmdsZSBmaWxlIGFyZ3VtZW50cyBnaXZlbiB3aXRoIHBhdGgK
ICBjb21tYW5kcy9sczogUHJpbnQgZnVsbCBwYXRocyBmb3IgZmlsZSBhcmdzCiAgY29tbWFuZHMv
bHM6IEFkZCBkaXJlY3RvcnkgaGVhZGVyIGZvciBkaXIgYXJncwoKIGdydWItY29yZS9jb21tYW5k
cy9scy5jIHwgOTMgKysrKysrKysrKysrKysrKysrKystLS0tLS0tLS0tLS0tLS0tLS0tLS0KIDEg
ZmlsZSBjaGFuZ2VkLCA0NiBpbnNlcnRpb25zKCspLCA0NyBkZWxldGlvbnMoLSkKClJhbmdlLWRp
ZmYgYWdhaW5zdCB2MzoKMTogIDkwODZjY2NkOGEwZiA9IDE6ICA5MDg2Y2NjZDhhMGYgY29tbWFu
ZHMvbHM6IFJldHVybiBwcm9wZXIgR1JVQl9FUlJfKiBmb3IgZnVuY3Rpb25zIHJldHVybmluZyB0
eXBlIGdydWJfZXJyX3QKMjogIDMxOTJkYzI0NzFkMCA9IDI6ICAzMTkyZGMyNDcxZDAgY29tbWFu
ZHMvbHM6IE1lcmdlIHByaW50X2ZpbGVzX2xvbmcgYW5kIHByaW50X2ZpbGVzIGludG8gcHJpbnRf
ZmlsZQozOiAgZmE3YWRiZWVlNGUwICEgMzogIDg4OWUxZTA1YTM1NSBjb21tYW5kcy9sczogU2hv
dyBtb2RpZmljYXRpb24gdGltZSBmb3IgZmlsZSBwYXRocwogICAgQEAgZ3J1Yi1jb3JlL2NvbW1h
bmRzL2xzLmM6IHByaW50X2ZpbGUgKGNvbnN0IGNoYXIgKmZpbGVuYW1lLCBjb25zdCBzdHJ1Y3Qg
Z3J1Yl9kaXIKICAgICAgICBpZiAoKCEgY3R4LT5hbGwpICYmIChmaWxlbmFtZVswXSA9PSAnLicp
KQogICAgICAgICAgcmV0dXJuIDA7CiAgICAgIAogICAgLSsgIGlmIChjdHgtPmZpbGVuYW1lICE9
IE5VTEwpICYmIChncnViX3N0cmNtcCAoZmlsZW5hbWUsIGN0eC0+ZmlsZW5hbWUpICE9IDApCiAg
ICArKyAgaWYgKChjdHgtPmZpbGVuYW1lICE9IE5VTEwpICYmIChncnViX3N0cmNtcCAoZmlsZW5h
bWUsIGN0eC0+ZmlsZW5hbWUpICE9IDApKQogICAgICsgICAgcmV0dXJuIDA7CiAgICAgKwogICAg
ICAgIGlmICghIGN0eC0+bG9uZ2xpc3QpCjQ6ICA1YTE2MTgyMzViNmUgPSA0OiAgZDYzZTAwN2Y2
MzViIGNvbW1hbmRzL2xzOiBPdXRwdXQgcGF0aCBmb3Igc2luZ2xlIGZpbGUgYXJndW1lbnRzIGdp
dmVuIHdpdGggcGF0aAo1OiAgMDI2ZjM3YjM1YWRiID0gNTogIDM5YWRjYjIxZTMyMCBjb21tYW5k
cy9sczogUHJpbnQgZnVsbCBwYXRocyBmb3IgZmlsZSBhcmdzCjY6ICA1YmYzOWQ2NTg0MjIgISA2
OiAgMGViYmZkM2IwZTE1IGNvbW1hbmRzL2xzOiBBZGQgZGlyZWN0b3J5IGhlYWRlciBmb3IgZGly
IGFyZ3MKICAgIEBAIGdydWItY29yZS9jb21tYW5kcy9scy5jOiBzdHJ1Y3QgZ3J1Yl9sc19saXN0
X2ZpbGVzX2N0eAogICAgICAKICAgICAgLyogSGVscGVyIGZvciBncnViX2xzX2xpc3RfZmlsZXMu
ICAqLwogICAgIEBAIGdydWItY29yZS9jb21tYW5kcy9scy5jOiBwcmludF9maWxlIChjb25zdCBj
aGFyICpmaWxlbmFtZSwgY29uc3Qgc3RydWN0IGdydWJfZGlyaG9va19pbmZvICppbmZvLAogICAg
LSAgIGlmIChjdHgtPmZpbGVuYW1lICE9IE5VTEwpICYmIChncnViX3N0cmNtcCAoZmlsZW5hbWUs
IGN0eC0+ZmlsZW5hbWUpICE9IDApCiAgICArICAgaWYgKChjdHgtPmZpbGVuYW1lICE9IE5VTEwp
ICYmIChncnViX3N0cmNtcCAoZmlsZW5hbWUsIGN0eC0+ZmlsZW5hbWUpICE9IDApKQogICAgICAg
ICAgcmV0dXJuIDA7CiAgICAgIAogICAgICsgIGlmIChjdHgtPnByaW50X2RpcmhkcikKLS0gCjIu
MzQuMQoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdy
dWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdu
dS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
