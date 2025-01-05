Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0B3BAE77188
	for <grub-devel@archiver.kernel.org>; Sun,  5 Jan 2025 01:32:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tUFUs-0008V0-GE; Sat, 04 Jan 2025 20:32:06 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUFUq-0008Us-81
 for grub-devel@gnu.org; Sat, 04 Jan 2025 20:32:05 -0500
Received: from mail-qk1-x72b.google.com ([2607:f8b0:4864:20::72b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1tUFUn-0002MU-FX
 for grub-devel@gnu.org; Sat, 04 Jan 2025 20:32:03 -0500
Received: by mail-qk1-x72b.google.com with SMTP id
 af79cd13be357-7b8618be68bso1034458885a.3
 for <grub-devel@gnu.org>; Sat, 04 Jan 2025 17:32:00 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1736040720;
 x=1736645520; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=x3rUoNoyyiQZM/5RlmIfNbGKM+UAFL4Ls7EQ+cS7SVk=;
 b=bnQb+TDUlhmikBlS0EbIuWV6ANW6vKnWyydTafOVQ7ggLiltXuwiSJU1UoZlxTdmwp
 M5nbe6tE5MELtXlFNotsyVsR8cHUa8gdUhNqb4y188QnGHDf/4+E1Ug/2hP/E+JfEpx0
 NS0JKwpBl757nAEiGBlrlpt0Z28NG9thdA1XQ4Wpqi9SqkWkOeqJ8onPdFyvC2phaART
 ubB9YC3IIa93fRT3A12udtg2a3rPDEyLa5Bslg49VRZoitipURzncVhTpN9n/Iph9OZv
 8hcrP1wu4KxuP8ZKxKaEmxTfVHgxZmifcip+99E9K8DlPPAGgX2ebv/WJYgCj1bRmOek
 INmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1736040720; x=1736645520;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=x3rUoNoyyiQZM/5RlmIfNbGKM+UAFL4Ls7EQ+cS7SVk=;
 b=Bmkkc0XQQsF7Icl/YH3eBjZ5YTH5PEfzvHmbon+/fedrhqt+8+OKiE7U2QJ48Bv1w5
 me0B7u2fBd5CyFFbTjrAgheS+MNvAsbtjAnPDURQKfoFMAb7uLZhqzy/BM0+h/KUlCuL
 gx+XKLDYf55F/nYeHefcWoN2ViqqbQ1QbZPY5auClE2y4RdhKDpfzV53q96/m6LVgzm7
 iASOtzj3MjGj1mg+C+B2xslbFBOYbf7F9Crie5nTcWij1ai3FiAnkpHcT2MWRV7pf5/r
 TpQuaeJFpuYbhzXpeKfGH7PqLgKCK1Ctj48ZOiNciPnzPGMThl8WGrcpJoDENTDlkS4q
 iOmw==
X-Gm-Message-State: AOJu0YzsbKjpHloYuyWF4cUAhsQECeBmvDsjKXTrbSxbiPUuM7Yr9EAO
 BeOWn5zed6P3AIO1diooVWIqG9JP4MBwpiyNjxm743Tn2RrXFtC9+NzXjsILGQ==
X-Gm-Gg: ASbGncv3qmWiuwbwDtu4zZvVOeFTf6oWJ4DQUhOUk93ViKtC7c+HKKHgi9YB3Fe7NLV
 JCr0Ac2bgDH/t9NYOZcIttBJ4O+ViNa5D1D/tYPBN6ZTe8Te8IqcFb1ELZYyS5kMLemO0X0+Q1B
 O5cptiaasR0S94fZoeyo9u6sv53SJsflJONZYUGZ+qYtqibY+SoAOAQ1khe1uXacSOLD+qQxKGu
 JaX6/XiyNt9cOzoU3oUWNrWRRapquauZJ6w7x2jrjmcc4agIqq6A4lqt4pWyMYYbxtVH8Bu3Ff7
X-Google-Smtp-Source: AGHT+IHjdbaeRoqnyrX7GDDcT4a1kFir+EYze69gNuKiYAPBseQStqVMMnJU4e8loiguJh80eyM0Tg==
X-Received: by 2002:a05:620a:198d:b0:79d:76c3:5309 with SMTP id
 af79cd13be357-7b9ba6fd742mr7022550985a.4.1736040719970; 
 Sat, 04 Jan 2025 17:31:59 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([199.58.83.12])
 by smtp.gmail.com with ESMTPSA id
 af79cd13be357-7b9ac2bc8d6sm1394881585a.2.2025.01.04.17.31.57
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 04 Jan 2025 17:31:59 -0800 (PST)
Date: Sat, 4 Jan 2025 19:31:53 -0600
From: Glenn Washburn <development@efficientek.com>
To: Patrick Plenefisch <simonpatp@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Scottie Shore
 <scottie.shore@gmail.com>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 0/6 v13] LVM Cachevol and Integrity volumes break entire
 LVM VG
Message-ID: <20250104193153.59caf28f@crass-HP-ZBook-15-G2>
In-Reply-To: <CAOCpoWdfUe8XKdDTS6Eg6tSWH06yh32Y6ObDybfYxd0J=wmp5g@mail.gmail.com>
References: <CAOCpoWdfUe8XKdDTS6Eg6tSWH06yh32Y6ObDybfYxd0J=wmp5g@mail.gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.41; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::72b;
 envelope-from=development@efficientek.com; helo=mail-qk1-x72b.google.com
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

SGkgUGF0cmljaywKCkl0IGxvb2tzIGxpa2UgeW91J3JlIG5vdCB1c2luZyB0aGUgLS10aHJlYWQg
b3B0aW9uIGZvciBnaXQKZm9ybWF0LXBhdGNoLiBXb3VsZCB5b3UgcGxlYXNlIHVzZSB0aGF0IGZv
ciB0aGUgbmV4dCB2ZXJzaW9uPyBUaGF0Cm9wdGlvbiB3aWxsIGtlZXAgdGhlIHBhdGNoIHNldCB0
b2dldGhlciBmb3IgdGhvc2Ugd2l0aCBlbWFpbCBjbGllbnRzCndpdGggdGhyZWFkZWQgdmlldy4g
VGhhbmtzLgoKR2xlbm4KCk9uIFNhdCwgNCBKYW4gMjAyNSAxNToxNjo1OSAtMDUwMApQYXRyaWNr
IFBsZW5lZmlzY2ggPHNpbW9ucGF0cEBnbWFpbC5jb20+IHdyb3RlOgoKPiBJbiBhbiBlZmZvcnQg
dG8gc29sdmUKPiBodHRwczovL2J1Z3MuZGViaWFuLm9yZy9jZ2ktYmluL2J1Z3JlcG9ydC5jZ2k/
YnVnPTEwNjExNjggZm9yIG15c2VsZiwKPiBJIGltcGxlbWVudGVkIGJhc2ljIHN1cHBvcnQgZm9y
IGNhY2hldm9sIGFuZCBpbnRlZ3JpdHkgdm9sdW1lcyBpbiBMVk0uCj4gCj4gVGhpcyBpcyBqdXN0
IGFuIGV4dGVuc2lvbiBvZiB0aGUgY2FjaGVwb29sIHN1cHBvcnQgdGhhdCBhbHJlYWR5Cj4gZXhp
c3RlZCwgYW5kIGp1c3QgbGlrZSB0aGF0IHN1cHBvcnQsIEkgaWdub3JlIGFsbCBvZiB0aGUgbWV0
YWRhdGEgYW5kCj4ganVzdCBnbyBmb3IgdGhlIGRhdGEuIFRoaXMgb2J2aW91c2x5IG1lYW5zIHRo
YXQgd3JpdGluZyB0byAid3JpdGViYWNrIgo+IGNhY2hlcG9vbHMsIGFuZCBhbnkgcmFpZGludGVn
cml0eSB2b2x1bWVzIHdpbGwgY2F1c2UgY29ycnVwdGlvbiBhcwo+IGJlZm9yZSwgYnV0IGFzIGdy
dWIgb25seSByZWFkcyBmaWxlcywgSSB0aGluayB0aGF0IHNob3VsZCBiZSBmaW5lLgo+IAo+IFdp
dGhvdXQgdGhlc2UgcGF0Y2hlcywgYSBzeXN0ZW0gd2l0aCAvYm9vdCBvbiBhIExWIGluIGEgVkcg
dGhhdCBhbHNvCj4gaGFzIGNhY2hldm9sIG9yIGludGVncml0eSB2b2x1bWVzIHdpbGwgZmFpbCB0
byBib290Lgo+IAo+IFRoZXNlIHBhdGNoZXMgYXJlIGFsc28gYXZhaWxhYmxlIGF0dGFjaGVkIGFu
ZCBhdAo+IGh0dHBzOi8vZ2l0aHViLmNvbS9ieXRlaXQxMDEvZ3J1YjIvY29tbWl0cy9ncnViLWx2
bWludGVncml0eS8KPiAKPiBUaGlzIGlzIGlkZW50aWNhbCB0byB0aGUgcHJldmlvdXMgdmVyc2lv
bnMsIGV4Y2VwdCBmb3IgY2hhbmdlZCBjb21taXQKPiBtZXNzYWdlcyBvbiBwYXRjaCA1Lgo+IAo+
IFBhdHJpY2sgUGxlbmVmaXNjaCAoNik6Cj4gICBkaXNrL2x2bTogTWFrZSBjYWNoZV9sdiBtb3Jl
IGdlbmVyaWMgYXMgaWdub3JlZF9mZWF0dXJlX2x2Cj4gICBkaXNrL2x2bTogUmVtb3ZlIHVudXNl
ZCBjYWNoZV9wb29sCj4gICBsdm06IE1hdGNoIGFsbCBsdm0gc2VnbWVudHMgYmVmb3JlIHZhbGlk
YXRpb24KPiAgIGx2bTogQWRkIHN1cHBvcnQgZm9yIGludGVncml0eSBsdgo+ICAgbHZtOiBhZGQg
aW5mb3JtYXRpb25hbCBtZXNzYWdlcyBpbiBlcnJvciBjYXNlcyBvZiBpZ25vcmVkIGZlYXR1cmVz
Cj4gICBsdm06IEFkZCBzdXBwb3J0IGZvciBjYWNoZXZvbCBsdgo+IAo+ICBncnViLWNvcmUvZGlz
ay9kaXNrZmlsdGVyLmMgfCAgIDYgKy0KPiAgZ3J1Yi1jb3JlL2Rpc2svbHZtLmMgICAgICAgIHwg
MjY3ICsrKysrKysrKysrKysrKysrKy0tLS0tLS0tLS0tLS0tLS0tLQo+ICAyIGZpbGVzIGNoYW5n
ZWQsIDEzNiBpbnNlcnRpb25zKCspLCAxMzcgZGVsZXRpb25zKC0pCj4gCgpfX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlz
dApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGlu
Zm8vZ3J1Yi1kZXZlbAo=
