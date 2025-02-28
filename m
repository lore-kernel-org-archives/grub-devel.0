Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9179EC282D3
	for <grub-devel@archiver.kernel.org>; Fri, 28 Feb 2025 21:56:26 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1to8Kq-00055p-Ll; Fri, 28 Feb 2025 16:55:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1to8Ki-0004rT-OF
 for grub-devel@gnu.org; Fri, 28 Feb 2025 16:55:50 -0500
Received: from mail-il1-x135.google.com ([2607:f8b0:4864:20::135])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <adhamilt@gmail.com>)
 id 1to8Kg-0004Qr-6o
 for grub-devel@gnu.org; Fri, 28 Feb 2025 16:55:47 -0500
Received: by mail-il1-x135.google.com with SMTP id
 e9e14a558f8ab-3d3dd76a825so9027765ab.2
 for <grub-devel@gnu.org>; Fri, 28 Feb 2025 13:55:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1740779739; x=1741384539; darn=gnu.org;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:from:to:cc:subject:date
 :message-id:reply-to;
 bh=khHtaAJH58IvVH5g4kfp3mAp6qStmmSW5dqcZQ/HlWM=;
 b=hShzV4mf9rCbXtKLUEgJn3Fi5wM3KwRBT9HYsr8sCkJpOXzSsUL0j5kA2KkvEVhf/1
 J3UhGvGmewcrmLZshh9CPQoOkP/C3x8EraiX//CXKxMAQLaMderEy1429KlmdnPiKq12
 Q36Sq6M/vpXxieREh6RW8atCeOGTfN5jplgUycXFt7gz+P6TWwufN9tgi7E0ZcaN83FK
 m89Q9bksTpqmjWnqCi+B5uhAwDTaCzPKB3wbwLVyBvlScFGcc8pnaLajF8VHSn/X4vY4
 CoxGMVd+/Rh/Goc0oe/dPmRh5WWdM3kRvHFRr2eBS9w3lUXEzv7dxzeMHWoE/lGHBDXR
 fTwg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1740779739; x=1741384539;
 h=content-transfer-encoding:mime-version:references:in-reply-to
 :message-id:date:subject:cc:to:from:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=khHtaAJH58IvVH5g4kfp3mAp6qStmmSW5dqcZQ/HlWM=;
 b=dw1rvH7QItD+cB0UIF10DJTbryZUu+LmysLJgYYbNdmNPO9oxOHhJOovIhd86OSCSd
 u9R9LjJbxLwA/cqG4CgDZbkWTWmHP80iIG8UCHaEmejUjCTQcvwIqp5TnkZMryJkCsgl
 fR0r1lmwn5VCeSYiuq1bvFOYP7Kw+CMsXHPdoUqiohO8AdNdlTKSb5ceA1sgNibcoE6Y
 4sZ0YbSsqR3ByZGvS2WsqH88CgPs2WJLrsXvVAVpnJ+xOkZSJTEN4a3pIsuZpRklSKdG
 3f53ByPJAuigRYa9bZaujE98Cm0gcVI9eZjxJqyqAttSdhBOEjQMsUqnYVR1l7Ela+SJ
 U0BQ==
X-Gm-Message-State: AOJu0YysyPpFCXSdnl0Zfu4Be7ThdYxRHjX7lG+WNqYgcmvz8xpmvbGf
 hr49Uk9cz/EXjFWv1JeTpcRwTTN6M4kunxLWsel7KRJYJmx1LcoutClnYy8d
X-Gm-Gg: ASbGncv4aj2OPGuSYLD8QmUKp6AtS2aPXUfu1Qqk0B6eK3fvPitYy0y10ZPMgcPDJY8
 m3+JrBDWD3K9p4EOBwTlsiypmBFj8tOVHZVybS6b+FsAoeF1hF49WAEOawu/WwT37GTSkOp1FLs
 RAzJw7TZK0VeO2eqoVIDZyU6pEfG2aDv0Idjht6rsz0LQRWC1gtT8qQ6JOrVB3emyazucdX1Yfg
 hNMpZB8uEKS5I+JGXuoYDrl7QS8gwNz0cAyAxlQuVI8HvO/rH0WWKBfpNjPffOt0mX9269CqXzO
 QdscFHaLH0ojxXk6Ii//Xjbu7T4cwkP4cBDXIQPC+h7Un3ebGrXhpvG3guV9p+WFchQNcIS9lNi
 lDjqSqjqrI3Tk7OydmNctfTjb/GMUejyzw5YcZN/ZJlO6
X-Google-Smtp-Source: AGHT+IGMhdiYXuzERZ8HodPY4FYeCz54ihNTeZiUJrlpbVn3agCvsU2SbX2/0ckP8hgAppzuSpyLIA==
X-Received: by 2002:a05:6e02:138e:b0:3d0:4700:db0b with SMTP id
 e9e14a558f8ab-3d3e6e233f8mr57511235ab.2.1740779739186; 
 Fri, 28 Feb 2025 13:55:39 -0800 (PST)
Received: from localhost.localdomain
 (204-144-197-247.cgn.imoncommunications.net. [204.144.197.247])
 by smtp.gmail.com with ESMTPSA id
 8926c6da1cb9f-4f061b280a6sm1120962173.0.2025.02.28.13.55.36
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Feb 2025 13:55:38 -0800 (PST)
From: Andrew Hamilton <adhamilt@gmail.com>
To: grub-devel@gnu.org
Cc: daniel.kiper@oracle.com,
	Andrew Hamilton <adhamilt@gmail.com>
Subject: [PATCH 2/2] docs: Capture Additional Commands Restricted by Lockdown
Date: Fri, 28 Feb 2025 15:55:24 -0600
Message-Id: <20250228215524.45240-3-adhamilt@gmail.com>
X-Mailer: git-send-email 2.39.5
In-Reply-To: <20250228215524.45240-1-adhamilt@gmail.com>
References: <20250228215524.45240-1-adhamilt@gmail.com>
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::135;
 envelope-from=adhamilt@gmail.com; helo=mail-il1-x135.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

VXBkYXRlIGRvY3VtZW50YXRpb24gdG8gY2FwdHVyZSB0aGF0IGFsbCBtZW1ydyBjb21tYW5kcywg
dGhlCm1pbmljbWQgZHVtcCBjb21tYW5kLCBhbmQgcmF3IG1lbW9yeSBkdW1waW5nIHZpYSBoZXhk
dW1wCmFyZSByZXN0cmljdGVkIHdoZW4gbG9ja2Rvd24gaXMgZW5hYmxlZC4gVGhpcyBhbGlnbnMg
dG8gcmVjZW50CkdSVUIgY29kZSB1cGRhdGVzLgoKU2lnbmVkLW9mZi1ieTogQW5kcmV3IEhhbWls
dG9uIDxhZGhhbWlsdEBnbWFpbC5jb20+Ci0tLQogZG9jcy9ncnViLnRleGkgfCA5ICsrKysrKysr
KwogMSBmaWxlIGNoYW5nZWQsIDkgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2RvY3MvZ3J1
Yi50ZXhpIGIvZG9jcy9ncnViLnRleGkKaW5kZXggMjNlYjNhZDgxLi5kOWIyNmZhMzYgMTAwNjQ0
Ci0tLSBhL2RvY3MvZ3J1Yi50ZXhpCisrKyBiL2RvY3MvZ3J1Yi50ZXhpCkBAIC01MTI0LDYgKzUx
MjQsOCBAQCBUaGlzIG1vZHVsZSBwcm92aWRlcyBzdXBwb3J0IGZvciBjb21tYW5kcyBAY29tbWFu
ZHtyZWFkX2J5dGV9LAogd3JpdGUgZGF0YSB0byBwaHlzaWNhbCBtZW1vcnkgKGFkZHJlc3Nlcyku
IFRoZSAicmVhZCIgY29tbWFuZHMgYWNjZXB0IG9uZQogcGFyYW1ldGVyIHRvIHNwZWNpZnkgdGhl
IHNvdXJjZSBhZGRyZXNzLiBUaGUgIndyaXRlIiBjb21tYW5kcyByZXF1aXJlIGVpdGhlciB0d28K
IG9yIHRocmVlIHBhcmFtZXRlcnMsIHdpdGggdGhlIG9yZGVyOiBhZGRyZXNzLCB2YWx1ZSwgPG9w
dGlvbmFsIG1hc2s+LgorTm90ZTogVGhlIGNvbW1hbmRzIHByb3ZpZGVkIGJ5IHRoaXMgbW9kdWxl
IGFyZSBub3QgYWxsb3dlZCB3aGVuIGxvY2tkb3duIGlzCitlbmZvcmNlZCAoQHB4cmVme0xvY2tk
b3dufSkuCiAKIEBub2RlIG1lbXRvb2xzX21vZHVsZQogQHNlY3Rpb24gbWVtdG9vbHMKQEAgLTUx
MzcsNiArNTEzOSw4IEBAIGluY2x1ZGluZzogQGNvbW1hbmR7Y2F0fSwgQGNvbW1hbmR7aGVscH0s
IEBjb21tYW5ke2R1bXB9LCBAY29tbWFuZHtybW1vZH0sCiBAY29tbWFuZHtsc21vZH0sIGFuZCBA
Y29tbWFuZHtleGl0fS4gVGhlIHZlcnNpb24gb2YgdGhlIGNvbW1hbmRzIGluIHRoaXMgbW9kdWxl
CiBhcmUgc2ltaWxhciB0byB0aGVpciBmdWxsLWZsZWRnZWQgY291bnRlcnBhcnRzIGltcGxlbWVu
dGVkIGluIG90aGVyIEdSVUIKIG1vZHVsZXMuCitOb3RlOiBUaGUgQGNvbW1hbmR7ZHVtcH0gY29t
bWFuZCBpcyBub3QgYWxsb3dlZCB3aGVuIGxvY2tkb3duIGlzIGVuZm9yY2VkCisoQHB4cmVme0xv
Y2tkb3dufSkuCiAKIEBub2RlIG1pbml4X21vZHVsZQogQHNlY3Rpb24gbWluaXgKQEAgLTcxOTYs
NiArNzIwMCwxMSBAQCB0byBiZSBzaG93bi4KIAogSWYgZ2l2ZW4gdGhlIHNwZWNpYWwgZGV2aWNl
IG5hbWVkIEBzYW1weyhtZW0pfSwgdGhlbiB0aGUgQHNhbXB7b2Zmc2V0fSBnaXZlbiB0bwogQG9w
dGlvbnstLXNraXB9IGlzIHRyZWF0ZWQgYXMgdGhlIGFkZHJlc3Mgb2YgYSBtZW1vcnkgbG9jYXRp
b24gdG8gZHVtcCBmcm9tLgorCitOb3RlOiBUaGUgZHVtcGluZyBvZiBSQU0gbWVtb3J5IChieSB0
aGUgKG1lbSkgYXJndW1lbnQpIGlzIG5vdCBhbGxvd2VkIHdoZW4KK3doZW4gbG9ja2Rvd24gaXMg
ZW5mb3JjZWQgKEBweHJlZntMb2NrZG93bn0pLiBUaGUgZHVtcGluZyBvZiBkaXNrIG9yIGZpbGUK
K2RhdGEgaXMgYWxsb3dlZCB3aGVuIGxvY2tkb3duIGlzIGVuZm9yY2VkLgorCiBAZW5kIGRlZmZu
CiAKIAotLSAKMi4zOS41CgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBz
Oi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
