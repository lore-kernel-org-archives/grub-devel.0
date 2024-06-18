Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EFB2CC27C4F
	for <grub-devel@archiver.kernel.org>; Tue, 18 Jun 2024 04:15:25 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sJQFI-0003Cx-EM; Tue, 18 Jun 2024 00:15:00 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <kyle.bader94@gmail.com>)
 id 1sJQFH-0003CZ-Gv
 for grub-devel@gnu.org; Tue, 18 Jun 2024 00:14:59 -0400
Received: from mail-il1-x12e.google.com ([2607:f8b0:4864:20::12e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <kyle.bader94@gmail.com>)
 id 1sJQFF-0004Lh-Vf
 for grub-devel@gnu.org; Tue, 18 Jun 2024 00:14:59 -0400
Received: by mail-il1-x12e.google.com with SMTP id
 e9e14a558f8ab-375af3538f2so20225165ab.3
 for <grub-devel@gnu.org>; Mon, 17 Jun 2024 21:14:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1718684096; x=1719288896; darn=gnu.org;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=34sY2X/wlG+BN+E9ysThiazh+Upoa4uyApoa1P1WktY=;
 b=O6U7AEaXJ9X4Z1T1q5irveaXhel0RQA8fFrG+m9MBsuKkGGGQ6tZjWuVywkyj62Guf
 byii8TEpV5D93Wn3t2/PQtZAYrB0eaDNbdqhF3uJQZZptJNomh0itFjSZIW6y/w2wMaW
 do4SR07P3xvd7jhw/F9rZflMGsgLp9kwYSvVP7MdQ95RbGdMHQczn+pKa3S41ATmQxKw
 w+FG//K52w5x8Nw7ZJzyUD/oDqOJNBFilKoL3006fT8KtZyIvUpEM/PZObIKGzZW3EqK
 v+bdslbO7v+j2Es4esqis85fSY1cJa1waOKk+n51GAlr6kor5uMLNL5acYM+ljj6Dyk2
 pgIQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1718684096; x=1719288896;
 h=content-transfer-encoding:mime-version:message-id:date:subject:cc
 :to:from:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=34sY2X/wlG+BN+E9ysThiazh+Upoa4uyApoa1P1WktY=;
 b=fn39ce5ADxRmKTkWsRJ2atqO1rFCagMvsFkKlt0gFV4mYZ3JYAUfpDQ1ru1nwWdLp/
 AH9FZiXwCu+tkYRUljOFDChXDJPVfCL/Rrnn/3bmVEUTRZTIuATojQWrtDBD1mpREt+y
 fD1vAzqBGqw2wEgLa4Dz2nNAGUt2x/9FBHQelz7iZyKIs5nGzaAdpfsNnQbK1F4ZcnL/
 Q/RENTpG8BM4OXsV6zH4dLtXtPo89o9Opr3QFtjyPWyldwaML7xi35LTWmbzTiUzMZ6i
 MaTnQ241uPKh43HFqpvXQUJHXiLAAe85Bq+4HGi+7pXNHss2c2qJRLte7YDD580AnHyi
 7q6A==
X-Gm-Message-State: AOJu0Yw3VTya0BSNxC7alutWQ7rxJIL0+Jkja9NvBbM9l2n65B/nSmIE
 wN1xSSdgNC90q+r1+r7dFRVPMMtJVB+1T0x0qcoFcnBg/pBXgNW94sRvJA==
X-Google-Smtp-Source: AGHT+IEYkTwn4Cq3qXdP87GpExlD4CAc70tX1fSnnVIEOoIKDSpLNgcEBRscIBpmZeDh4gSB2xQ8xA==
X-Received: by 2002:a05:6e02:b2a:b0:375:af34:c13e with SMTP id
 e9e14a558f8ab-375e0e47e99mr131408635ab.12.1718684096211; 
 Mon, 17 Jun 2024 21:14:56 -0700 (PDT)
Received: from bader-gaming-server.. ([2001:56a:7349:9800:ced8:4280:dd3a:228])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-705ccb6b27dsm8429011b3a.146.2024.06.17.21.14.52
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 17 Jun 2024 21:14:55 -0700 (PDT)
From: kbader94 <kyle.bader94@gmail.com>
To: grub-devel@gnu.org
Cc: kbader94 <kyle.bader94@gmail.com>
Subject: [PATCH v1 0/3] framebuffer rotation
Date: Mon, 17 Jun 2024 22:14:42 -0600
Message-Id: <20240618041445.12362-1-kyle.bader94@gmail.com>
X-Mailer: git-send-email 2.34.1
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::12e;
 envelope-from=kyle.bader94@gmail.com; helo=mail-il1-x12e.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

VGhpcyBwYXRjaCBzZXJpZXMgaW1wbGVtZW50cyBhIGZyYW1lYnVmZmVyIHJvdGF0aW9uIGNvbmZp
Z3VyYXRpb24gb3B0aW9uIHdoaWNoIGFsbG93cyB0aGUgdXNlciB0byBzcGVjaWZ5IGEgcm90YXRp
b24gdHJhbnNsYXRpb24gdG8gYmUgYXBwbGllZCB0byB0aGUgdmlkZW8gb3V0cHV0IGZyb20gZ3J1
Yiwgc3VjaCB0aGF0IHVzZXIgY2FuIHByb2dyYW1hdGljYWxseSByb3RhdGUgdGhlIGRpc3BsYXku
IFRoaXMgZW5hYmxlcyBncnViIHRvIGJlIHVzZWQgaW4gbm9uc3RhbmRhcmQgZGlzcGxheSBtb3Vu
dGluZyBzY2hlbWVzIHN1Y2ggYXMgcG9ydHJhaXQgbW9kZS4KCiAgICBQYXRjaCAxOiBkaXJ0eS0y
ZCAtIHRyYWNrIGFuZCB1cGRhdGUgMmQgcmVnaW9ucyBpbiB0aGUgZnJhbWVidWZmZXIuIFRoaXMg
c2ltcGxpZmllcyB0aGUgaW1wbGVtZW50YXRpb24gb2YgdGhlIGZyYW1lYnVmZmVyIHJvdGF0aW9u
LgogICAgUGF0Y2ggMjogZnJhbWJ1ZmZlciByb3RhdGlvbiAtIG51bWVyb3VzIGNoYW5nZXMgaW4g
dGhlIHZpZGVvX2ZiIHN1YnN5c3RlbSB0byBlbmFibGUgc3BlY2lmeWluZyByZW5kZXJfdGFyZ2V0
IHJvdGF0aW9uLgogICAgUGF0Y2ggMzogZW5hYmxlcyBzZXR0aW5nIHRoZSBmcmFtZWJ1ZmZlciBy
b3RhdGlvbiBieSBzZXR0aW5nIEdSVUJfRkJfUk9UQVRJT04gaW4gL2V0Yy9kZWZhdWx0L2dydWIu
IE5PVEUuIHJvdGF0aW9uIGlzIHBhc3NlZCBvbiB0byBsaW51eCB1bmxlc3MgR1JVQl9HRlhQQVlM
T0FEX0xJTlVYID0gdGV4dAoKU3RhdHVzOiBXb3JrcyBhcyBpbnRlbmRlZCwgaG93ZXZlciBzb21l
IG9wdGltaXphdGlvbnMocGFydGljdWxhcmx5IGluIHRoZSBibGl0dGluZyBmdW5jdGlvbnMpIGhh
dmUgYmVlbiBsZWZ0IGZvciBmdXR1cmUgaW1wbGVtZW50YXRpb24uCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
