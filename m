Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 982BBCD3429
	for <grub-devel@archiver.kernel.org>; Sun,  1 Sep 2024 03:32:07 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1skbJP-0007EH-Ng; Sat, 31 Aug 2024 23:31:35 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1skbJO-0007Dv-7T
 for grub-devel@gnu.org; Sat, 31 Aug 2024 23:31:34 -0400
Received: from mail-ot1-x32f.google.com ([2607:f8b0:4864:20::32f])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1skbJM-0000qJ-GP
 for grub-devel@gnu.org; Sat, 31 Aug 2024 23:31:33 -0400
Received: by mail-ot1-x32f.google.com with SMTP id
 46e09a7af769-70f6118f1b5so2020277a34.0
 for <grub-devel@gnu.org>; Sat, 31 Aug 2024 20:31:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1725161491; x=1725766291; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=fpZpbmc2Mcf4USxR7zgwqaoAIYokaUKPO+yrLj87su0=;
 b=Vb+hEIKhzeXaAbFUFOvUA06WbcsZnZa3fbRtv1p8pF5eR9jivnsvWO6rsXEOIxLcCY
 i8atmERttCx/m4cOe7WVRRrqfzuSEmiYQB3xDbGuU69+K4/6Sb3/K7Sm6k9fgtNbJOzV
 v+ol6PmRWB7LsRi6YSNKEpKJJnGQG53Vp0Z0PAJ0PQeWkTG95yGsV/6BE70nS/m3ZYNp
 zaazkNHbaJN5TwN+CRawM6raHqJYvD22u7emF+tk3lkz3ffphsrwOAITBX0j+b5jkXK4
 fXbdyaHpbO09xgp4AVcQTM+DflRc9HfuEkMFGDLzdwy4zZJOVn12Xi99VxMnWFZ1az3Z
 DTmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1725161491; x=1725766291;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=fpZpbmc2Mcf4USxR7zgwqaoAIYokaUKPO+yrLj87su0=;
 b=WbFH5UiZLhR8SA1J1jVrBW6TkeknrDn9SKOvYpdRjQnEpmMjtTmoB5Ghi/x7p/3WC5
 a/pmVd9FVQgcPAjvdsnk/5a71pFnV/vNnF+aqVYozBkUu+7KzG6vtZtl3YuJ8flhUSdU
 dKCxkgCZwTjd6wFoJm9V4ZEJ5K6YZ0hNMSt/Ia0C2ZEDw4x/G7mIf6z89GiqANImL5xV
 yvKRIAQWEeI+yCgUbk4Q4zkmVppoKfey6ceWGQ35hzjJys1dD4/tWjrLSeSQDEISqR6K
 1C1Ck7c3nXI50hqVsqFID4TfxwvkxV8BNOwrV5VlYmSGH00of0mSQ1dw7n/UI6laFeR4
 EKZw==
X-Gm-Message-State: AOJu0YzZrdj57emDViAlwyOjiGq7UgEHHn2lRGhqePxCy8cZupPFePI9
 U3t2MGphvWA5ikVbTspq/Yf5CCKjnAyFh2Pc4Y4E2z+nMxMnlIeoroX27g==
X-Google-Smtp-Source: AGHT+IGe9fa33UbTqcvJfjqiSa0S5cNzOMXomvPMpw71QxDBJUDRg2LcOXSfeLnpdHX0ypzC01BtyQ==
X-Received: by 2002:a05:6830:f87:b0:70f:71cb:602e with SMTP id
 46e09a7af769-70f71cb6192mr4782131a34.12.1725161490627; 
 Sat, 31 Aug 2024 20:31:30 -0700 (PDT)
Received: from localhost.localdomain
 (204-144-197-214.cgn.imoncommunications.net. [204.144.197.214])
 by smtp.gmail.com with ESMTPSA id
 6a1803df08f44-6c340c435dbsm29662346d6.71.2024.08.31.20.31.29
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Sat, 31 Aug 2024 20:31:30 -0700 (PDT)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH v2 0/2] Delete Net Routes for Deleted Interfaces
Date: Sat, 31 Aug 2024 22:31:06 -0500
Message-Id: <20240901033108.144171-1-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.2
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::32f;
 envelope-from=adhamilt@gmail.com; helo=mail-ot1-x32f.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

Q29ycmVjdCBpbmNvcnJlY3QgaGFuZGxpbmcgb2Ygcm91dGVzIGJlaW5nIG1haW50YWluZWQgd2hl
biBhbgphc3NvY2lhdGVkIGludGVyZmFjZSBpcyBkZWxldGVkLiBQcmV2aW91c2x5IHRoZSByb3V0
ZShzKSBmb3IgYW4gaW50ZXJmYWNlCmJlaW5nIHJlbW92ZWQgd2VyZSBub3QgZGVsZXRlZC4gVGhp
cyByZXN1bHRlZCBpbiBkaXNwbGF5aW5nIGNvcnJ1cHRlZApvdXRwdXQgdG8gdGhlIGNvbnNvbGUg
aW4gdGhlIGZvbGxvd2luZyBzZXF1ZW5jZToKbmV0X2FkZF9hZGRyCmlmMCBlbXUwIDE5Mi4xNjgu
MTAwLjIKbmV0X2xzX3JvdXRlcyBpZjA6bG9jYWwgMTkyLjE2OC4xMDAuMC8yNCBpZjAKbmV0X2Rl
bF9hZGRyIGlmMApuZXRfbHNfcm91dGVzIGlmMDpsb2NhbCAxOTIuMTY4LjEwMC4wLzI0ID8/Pwou
Li4KbmV0X2xzX3JvdXRlcwppZjA6bG9jYWwgMTkyLjE2OC4xMDAuMC8yNCA/Nz8KVGhlIGZpZWxk
cyBpbmNsdWRpbmcgdGhlIHF1ZXN0aW9uIG1hcmtzIGFib3ZlIHdpbGwgY29udGFpbiBwc2V1ZG8t
cmFuZG9tCmRhdGEgZnJvbSB0aGUgaGVhcCB3aGljaCBtYXkgY2hhbmdlIG92ZXIgdGltZS4gSW4g
c29tZSBjYXNlcyB0aGlzIG1heQpoYXZlIHJlc3VsdGVkIGluIGNyYXNoZXMgYXMgd2VsbCBhZnRl
ciBhIHJvdXRlIHdhcyBkZWxldGVkIGFuZCBhdHRlbXB0ZWQKdG8gYmUgdXNlZCBpbiBhY3R1YWwg
bmV0d29yayByb3V0aW5nIG9wZXJhdGlvbnMuCldpdGggdGhpcyB1cGRhdGUsIHJvdXRlcyBtYXBw
ZWQgdG8gYSBkZWxldGVkIGludGVyZmFjZSB3aWxsIGJlIGRlbGV0ZWQuCgpJbiBhZGRpdGlvbiwg
YSB0ZXN0IHdhcyBhZGRlZCBmb3IgdGVzdGluZyB0aGUgbmV0d29yayBjb21tYW5kcy4gVGhpcwp0
ZXN0IHdpbGwgc3RpbGwgcnVuIHdpdGhvdXQgdGhlIG5ldC5jIGNoYW5nZSBidXQgaXQgd2lsbCBm
YWlsLgpXaXRoIHRoZSBuZXQuYyBjaGFuZ2UsIHRoaXMgdGVzdCB3aWxsIHBhc3Mgb24gZ3J1Yi1l
bXUgYW5kIGJlCnNraXBwZWQgZm9yIG90aGVyIHBsYXRmb3Jtcy4KCkNoYW5nZXMgc2luY2UgdjE6
CiAoUmVmOgpodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAy
NC0wOC9tc2cwMDEzOC5odG1sKQotIEFkZCBuZXRfdGVzdAotIFJlc3VibWl0IG5ldC5jIGNoYW5n
ZSBkdWUgdG8gaW5jb3JyZWN0IHBhdGNoIHN1Ym1pc3Npb24gYmVmb3JlLgoKQW5kcmV3IEhhbWls
dG9uICgyKToKICBBZGQgYSB0ZXN0IGZvciB0aGUgZ3J1Yi1lbXUgZW52aXJvbm1lbnQgdG8gdGVz
dCB2YXJpb3VzIG5ldHdvcmsKICAgIGNvbW1hbmRzIHN1Y2ggYXMgYWRkaW5nIGFkZHJlc3Nlcywg
dXBkYXRpbmcgcm91dGVzLCBldGMuCiAgQ29ycmVjdCBpbmNvcnJlY3QgaGFuZGxpbmcgb2Ygcm91
dGVzIGJlaW5nIG1haW50YWluZWQgd2hlbiBhbgogICAgYXNzb2NpYXRlZCBpbnRlcmZhY2UgaXMg
ZGVsZXRlZC4gUHJldmlvdXNseSB0aGUgcm91dGUocykgZm9yIGFuCiAgICBpbnRlcmZhY2UgYmVp
bmcgcmVtb3ZlZCB3ZXJlIG5vdCBkZWxldGVkLiBUaGlzIHJlc3VsdGVkIGluCiAgICBkaXNwbGF5
aW5nIGNvcnJ1cHRlZCBvdXRwdXQgdG8gdGhlIGNvbnNvbGUgaW4gdGhlIGZvbGxvd2luZwogICAg
c2VxdWVuY2U6IG5ldF9hZGRfYWRkciBpZjAgZW11MCAxOTIuMTY4LjEwMC4yIG5ldF9sc19yb3V0
ZXMKICAgIGlmMDpsb2NhbCAxOTIuMTY4LjEwMC4wLzI0IGlmMCBuZXRfZGVsX2FkZHIgaWYwIG5l
dF9sc19yb3V0ZXMKICAgIGlmMDpsb2NhbCAxOTIuMTY4LjEwMC4wLzI0ID8/PyAuLi4gbmV0X2xz
X3JvdXRlcyBpZjA6bG9jYWwKICAgIDE5Mi4xNjguMTAwLjAvMjQgPzc/IFRoZSBmaWVsZHMgaW5j
bHVkaW5nIHRoZSBxdWVzdGlvbiBtYXJrcyBhYm92ZQogICAgd2lsbCBjb250YWluIHBzZXVkby1y
YW5kb20gZGF0YSBmcm9tIHRoZSBoZWFwIHdoaWNoIG1heSBjaGFuZ2Ugb3ZlcgogICAgdGltZS4g
SW4gc29tZSBjYXNlcyB0aGlzIG1heSBoYXZlIHJlc3VsdGVkIGluIGNyYXNoZXMgYXMgd2VsbCBh
ZnRlcgogICAgYSByb3V0ZSB3YXMgZGVsZXRlZCBhbmQgYXR0ZW1wdGVkIHRvIGJlIHVzZWQgaW4g
YWN0dWFsIG5ldHdvcmsKICAgIHJvdXRpbmcgb3BlcmF0aW9ucy4gV2l0aCB0aGlzIHVwZGF0ZSwg
cm91dGVzIG1hcHBlZCB0byBhIGRlbGV0ZWQKICAgIGludGVyZmFjZSB3aWxsIGJlIGRlbGV0ZWQu
CgogTWFrZWZpbGUudXRpbC5kZWYgICB8ICAgNiArKwogZ3J1Yi1jb3JlL25ldC9uZXQuYyB8ICAx
NyArKysrCiB0ZXN0cy9uZXRfdGVzdC5pbiAgIHwgMTg3ICsrKysrKysrKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrKysrCiAzIGZpbGVzIGNoYW5nZWQsIDIxMCBpbnNlcnRpb25zKCsp
CiBjcmVhdGUgbW9kZSAxMDA2NDQgdGVzdHMvbmV0X3Rlc3QuaW4KCi0tIAoyLjM5LjIKCgpfX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1h
aWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxt
YW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
