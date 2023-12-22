Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 86F30C46CD4
	for <grub-devel@archiver.kernel.org>; Fri, 22 Dec 2023 17:30:01 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rGjLA-0004T5-Ga; Fri, 22 Dec 2023 12:29:40 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rGjL8-0004R8-BR
 for grub-devel@gnu.org; Fri, 22 Dec 2023 12:29:38 -0500
Received: from mail-yb1-xb36.google.com ([2607:f8b0:4864:20::b36])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <nchatz314@gmail.com>)
 id 1rGjL4-0006Fj-Ft
 for grub-devel@gnu.org; Fri, 22 Dec 2023 12:29:37 -0500
Received: by mail-yb1-xb36.google.com with SMTP id
 3f1490d57ef6-dbd73620c82so1903665276.2
 for <grub-devel@gnu.org>; Fri, 22 Dec 2023 09:29:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1703266173; x=1703870973; darn=gnu.org;
 h=to:subject:message-id:date:from:mime-version:from:to:cc:subject
 :date:message-id:reply-to;
 bh=CyGpMd1wKVMw8TI08LrXXQgpKBbqeoSATLnakXTyI6g=;
 b=VMaK1qqmVl56ed3ZRwI3Sn3ZtGCdjzbYDEfUKgIu4L25QoGCj/gaquoI5nir7aDrcl
 82wUK6C8hsPUW0zg3ciMRUWWN2J0T3MTbaXKXP1R8l3JWMO4s+K7dR+yY7uUGY+2NfnS
 B7mFHV+neg5lHhRz6bBpXdiOMTyIo6eoNFvGkADlR6Ju5VzkGl6DldC9QzNPBjSjCUg2
 tI2eu1N1d7hOxioBQK8XELDK4naiyE9xbV5PI+phHel5AO37cgbdzmPlp5mreaPhxd2I
 j50u1xWxkbKVNyWShXlWEEluBtO6h2D6utDBZQ0SagzaMe71osz6dAcYN2/e7ILFptS7
 LIpQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1703266173; x=1703870973;
 h=to:subject:message-id:date:from:mime-version:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=CyGpMd1wKVMw8TI08LrXXQgpKBbqeoSATLnakXTyI6g=;
 b=ImhWs/cWkBWKaHfJjYjJmM/U3kVNWzPuU9BZCIsJnK6q4qH2ucKd4gnPK2yxidhUQI
 a572cc/NrY/FNLfocb312Aeq2bA/b5zu7UlPhLnYFgvKs1a5hEiA5zV/5EncaCpFLJht
 1CZt5B80VyxjNpsxOSkVMzRe/8Ex5AF6prBc1t/NmpX695dnwelUyqgYLk0076fWZsTw
 mWtEWEwHBkkBi8o+xy4H+wP8Rj7twW+5lp3/kCEfu8ZkUvxoR3aAItlCT+u03fEj99U1
 Azk8qcAwYcLftDqULJkOsw2AeAhzdsnG12xw2LhxaJX8O4J303eAtj5JGPCYx8IW4pIe
 +GyA==
X-Gm-Message-State: AOJu0YyE9KJYxYhUXUhTZpJzLibEvrwY9EYXfo+3g1+rjDS5mrDHeYNs
 EiBuVrpbW7Y4jdYz0fi91JB0OnCQaoLKym9s46CW2UKSmZs=
X-Google-Smtp-Source: AGHT+IHuI7cmnXLErMcPlCbma1zTMKYWAjUhtKzRXmI7/cMbd/0EKhclkQKMVl4GopYVSkK3b0JG6xsLchLfmr/nGBc=
X-Received: by 2002:a05:6902:706:b0:dbd:9a76:e164 with SMTP id
 k6-20020a056902070600b00dbd9a76e164mr1516932ybt.56.1703266172949; Fri, 22 Dec
 2023 09:29:32 -0800 (PST)
MIME-Version: 1.0
From: Nikolaos Chatzikonstantinou <nchatz314@gmail.com>
Date: Fri, 22 Dec 2023 12:29:22 -0500
Message-ID: <CAAQmekeorYnAVfNrHrEVmZrmqpGix57=Zk+Vf5Oko5jm_OzuFg@mail.gmail.com>
Subject: State of Argon2 support
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2607:f8b0:4864:20::b36;
 envelope-from=nchatz314@gmail.com; helo=mail-yb1-xb36.google.com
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

SGVsbG8gbGlzdCwKCkkgd2FzIHdvbmRlcmluZyB3aGF0IHRoZSBzdGF0ZSBvZiBBcmdvbjIgc3Vw
cG9ydCBpcy4gRnJvbSBzb21lCnNlYXJjaGVzIG9ubGluZSBJIGZvdW5kIHBhdGNoZXMgYnkgUGF0
cmljayBTdGVpbmhhcmR0IHRoYXQKZXhwZXJpbWVudGFsbHkgYWRkIHN1cHBvcnQgZm9yIGl0LgoK
SSBza2ltbWVkIHRocm91Z2ggdGhlIGRpc2N1c3Npb25zIG9uIHRoaXMgbGlzdCB0byB1bmRlcnN0
YW5kIHdoYXQgc29tZQpvZiB0aGUgaXNzdWVzIGFyZToKCjEuIEFyZ29uMiByZXF1aXJlcyBhIGxv
dCBvZiBtZW1vcnkuIEhvdyB0byBhbGxvY2F0ZSB3aXRob3V0IGJyZWFraW5nCmJhY2t3YXJkLWNv
bXBhdD8KPGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZlbC8yMDIw
LTAzL21zZzAwMTgwLmh0bWw+CjIuIGxpYmdjcnlwdCBkb2VzIG5vdCBoYXZlIHN1cHBvcnQgZm9y
IEFyZ29uMi4gUG9zc2libGUgc29sdXRpb24gaXMgdG8KdXNlIHRoZSByZWZlcmVuY2UgaW1wbGVt
ZW50YXRpb24sIGxpY2Vuc2VkIHVuZGVyIENDMC4gVGhpcyBpcyBicmluZ2luZwp1cCBpc3N1ZXMg
KHRoYXQgSSBkb24ndCBmdWxseSB1bmRlcnN0YW5kKSwgd291bGQgYmUgcHJlZmVyYWJsZSBpZiB0
aGUKYXV0aG9ycyByZWxlYXNlZCB1bmRlciBHUEx2My4gSGFzIHRoZXJlIGJlZW4gYSBmb2xsb3ct
dXAgb24gdGhpcz8KPGh0dHBzOi8vbGlzdHMuZ251Lm9yZy9hcmNoaXZlL2h0bWwvZ3J1Yi1kZXZl
bC8yMDIwLTAzL21zZzAwMTcwLmh0bWw+CgpJIGRvbid0IGtub3cgaWYgdGhlcmUgYXJlIG1vcmUg
aXNzdWVzLiBJIHdvdWxkIGFwcHJlY2lhdGUgc29tZSBjbGFyaXR5Cm9uIHRoaXMuIElmIEkgY2Fu
IGhlbHAgaW4gYW55IHdheSBwbGVhc2UgbGV0IG1lIGtub3cuIEV2ZW4gaWYgeW91J2QKanVzdCBs
aWtlIG1lIHRvIHJlYWQgdGhlIG1haWxpbmcgbGlzdHMgYW5kIHBhdGNoZXMgYW5kIGRlc2NyaWJl
IGEgZ29vZApzdW1tYXJ5IG9mIHRoZSBzdGF0ZSBvZiB0aGUgaXNzdWUsIEkgY2FuIGRvIGl0LgoK
VGhlIGludGVyZXN0IGluIGdldHRpbmcgdGhpcyBkb25lIGNvbWVzIGZyb20gdGhlIEd1aXggU3lz
dGVtIHByb2plY3QKaHR0cHM6Ly9ndWl4LmdudS5vcmcvPi4gSW4gdGhpcyBkaXN0cmlidXRpb24s
IHRoZSBrZXJuZWwgbGllcyB1bmRlcgovZ251L3N0b3JlIGFuZCB0aGUgdXN1YWwgKGZvciBtZT8p
IHBsYWluLWJvb3QgZW5jcnlwdGVkLXJlc3Qgc2V0dXAKY2Fubm90IHdvcmsgdW5sZXNzIHVzaW5n
IFBCS0RGLgoKUmVnYXJkcywKTmlrb2xhb3MgQ2hhdHppa29uc3RhbnRpbm91CgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
