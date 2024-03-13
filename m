Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 0DDC2C54791
	for <grub-devel@archiver.kernel.org>; Wed, 13 Mar 2024 10:22:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rkLk8-0000BG-Ew; Wed, 13 Mar 2024 06:21:52 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tilmann@bubecks.de>)
 id 1rkLk6-0000Ak-8O
 for grub-devel@gnu.org; Wed, 13 Mar 2024 06:21:50 -0400
Received: from mo4-p00-ob.smtp.rzone.de ([85.215.255.24])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <tilmann@bubecks.de>)
 id 1rkLk4-0000mg-1Y
 for grub-devel@gnu.org; Wed, 13 Mar 2024 06:21:49 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1710325302; cv=none;
 d=strato.com; s=strato-dkim-0002;
 b=JcW9Bgh1jZ2npjZXWygUs5jyGfrqb2E+RRXQw2yPBqC7O3J6NYTMsXXuBmLrjjKtuF
 ed79msH44eAC3gSlARCcwu+z7LBCl4G85trui6RKzZYv0OuWhhT4IPk0TgVfgOcCXo7G
 bn4BTCL6bmRWPvTLAdr0cVLASvCV+TCrFpxAQ+a62qIN3yq698coduFJ5MNCqB30QUPs
 n6ZYMAMY832i9519lBjlPEgRIq5ysgGj3QwJ7jLM1tnfB2FXzbmlhd2U37yIk/dA6lfI
 9iTi9uNmP1CikciaOtp9g/umrFBdpa4lPAmCyLxhwQrGukpXDS0uW9Fz6DnfwQJYoTnP
 yVMQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; t=1710325302;
 s=strato-dkim-0002; d=strato.com;
 h=Message-ID:Subject:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=I3eek87ELQV8rMTuktbcH9p9JJdDn1E9juHQr6MW3Bg=;
 b=Kvr1yqsFtTYuV/xDU32s+oCswI7MrKkt/jSRozM4GzT1KjotH8RgNBjOKH++cKPSjv
 hKzd34ei8uyCSBtjsQrS0fFSjgbsZJCo66/WdPJXdurj0NjgpG68I51uIhht027Wugnd
 UWjpUA1DcAUYZeel55k5miY4dKRllL4oI2NU9s1OhL3inAZ/5x2rEdwwshiVd8sqIc9K
 LsribzftbZvTRzZU5XFILXerNaU8Garxtx/1EA4Zln9AIG2Tt1KaBz6IoOrcL7MLAUEk
 2yHB16W4oW/cM1M9lQyg2FaFCmVqMOM89JLxWla7eUMJWAlWuEkKOUdKm1Fv8UAFQwZu
 tA6Q==
ARC-Authentication-Results: i=1; strato.com;
    arc=none;
    dkim=none
X-RZG-CLASS-ID: mo00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; t=1710325302;
 s=strato-dkim-0002; d=bubecks.de;
 h=Message-ID:Subject:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=I3eek87ELQV8rMTuktbcH9p9JJdDn1E9juHQr6MW3Bg=;
 b=Vktba0F5hZZK0EGweJp+isQ0WE5lMcmkjd8QZl0uW/MqpqE95L9OLOJr4uEqV8WXv1
 AMsRAKwCnPBUqDhtr8UyKxx7ufZYt5lBRl1HQZd2vvGBDspy9lCzKnnD9T2fS0vtFtkj
 jU4hiXVP0ZLUh0612cSp/piUhe5FNweqK6FQN1IfGBZj8WVNYe1cQwvoP6pFDXzw1atg
 m8dOowotAKBdEaYbvseJdZBtp7FmCUsIFWB5H5owjcdIKVSYPrerry0dVVcN2o/kpkHb
 9gaatQlbzJTXSQM31LPM34BnN4nVuyfXzkBHywiTrgQUIWnb3fP8I468mG0nFIcAF0Eu
 evzw==
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; t=1710325302;
 s=strato-dkim-0003; d=bubecks.de;
 h=Message-ID:Subject:To:From:Date:Cc:Date:From:Subject:Sender;
 bh=I3eek87ELQV8rMTuktbcH9p9JJdDn1E9juHQr6MW3Bg=;
 b=bfnqrMtnvGJ526JZRnvpG3m6LSxPQYhg8TxtwMQVOkIv9KuaEj97VLS0UvJinAN0uC
 jsIFRlDpy57bP5NHVFAQ==
X-RZG-AUTH: ":OGUIeEGmdd9LocaRWNUrTCqIQctGnH8orm57sQiv1j44enxRSYGbUmoNqgDmO1+Lj/dJb/SyD9U="
Received: from brain.wid.bubecks.de by smtp.strato.de (RZmta 50.2.1 DYNA|AUTH)
 with ESMTPSA id cf282a02DALg3TS
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256 bits))
 (Client did not present a certificate);
 Wed, 13 Mar 2024 11:21:42 +0100 (CET)
Received: from localhost (fw.wid.bubecks.de [10.2.1.254])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-256) server-digest SHA256)
 (No client certificate requested)
 by brain.wid.bubecks.de (Postfix) with ESMTPSA id 83D8D83A0C
 for <grub-devel@gnu.org>; Wed, 13 Mar 2024 11:21:42 +0100 (CET)
MIME-Version: 1.0
Date: Wed, 13 Mar 2024 11:21:42 +0100
From: "Dr. Tilmann Bubeck" <tilmann@bubecks.de>
To: grub-devel@gnu.org
Subject: Idea: Improve ext2 to allow for embedding
Message-ID: <2a08b8f7e4fb763953d789e2836977d9@bubecks.de>
X-Sender: tilmann@bubecks.de
Received-SPF: none client-ip=85.215.255.24; envelope-from=tilmann@bubecks.de;
 helo=mo4-p00-ob.smtp.rzone.de
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_PASS=-0.001, SPF_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SSB3b3VsZCBsaWtlIHRvIHByb3Bvc2UgYSBjaGFuZ2UgdG8gR1JVQiB0byBhbGxvdyBlbWJlZGRp
bmcgKGZzX2VtYmVkKSAKb2YgY29yZS5pbWcgZm9yIGV4dDIvMy80IGludG8gdGhlCmZpbGVzeXN0
ZW0uIFRoaXMgYWxsb3dzIHRoZSBpbnN0YWxsYXRpb24gb2YgR1JVQiBpbnRvIGV4dDIgd2l0aG91
dCB0aGUgCm5lZWQgdG8gdXNlICh1bnNhZmUpIGJsb2NrIGxpc3RzLgoKSXQgd2lsbCBiZSByZWFs
aXplZCB1c2luZyB0aGUgaW9jdGwoRVhUNF9JT0NfU1dBUF9CT09UKSBpbnRyb2R1Y2VkIGludG8g
CkxpbnV4IDMuMTAgaW4gMjAxMy4gVGhpcyBpb2N0bCBiYXNpY2FsbHkgc3dhcHMgdGhlIGRhdGEg
YmxvY2tzIG9mIHRoZSAKYXNzb2NpYXRlZCBmaWxlIHdpdGggdGhlIEVYVDJfQk9PVF9MT0FERVJf
SU5PIGlub2RlLiBBZnRlciB1c2luZyB0aGUgCmlvY3RsIHRoZSBjb2RlIG9mIGNvcmUuaW1nIGlz
IHN0b3JlZCBpbiB0aGUgQk9PVF9MT0FERVIgaW5jb2RlIG9mIHRoZSAKZmlsZXN5c3RlbSBhbmQg
aXQgaXMgbm90IGFjY2Vzc2libGUgdG8gZmlsZSBzeXN0ZW0gdG9vbHMgYW55bW9yZS4gVGhpcyAK
ZW5zdXJlcywgdGhhdCB0aGUgYm9vdCBjb2RlIGlzIHNhZmUgYW5kIGluc3RhbGxhdGlvbiBpbnRv
IGEgcGFydGl0aW9uIGlzIApwb3NzaWJsZS4KCldoYXQgd291bGQgeW91IHRoaW5rIGFib3V0IHRo
aXMgcHJvcG9zYWwuIEFyZSB5b3Ugd2lsbGluZyB0byBpbnRlZ3JhdGUgCnRoaXMsIGlmIEkgZGV2
ZWxvcCB0aGlzIGZvciBHUlVCPwoKQ2hhbmdlcyB3aWxsIGJlIGRvbmUgbWFpbmx5IGluIHNldHVw
LmMgYW5kIGV4dDIuYwoKS2luZCByZWdhcmRzCiAgICBUaWxtYW5uIEJ1YmVjawoKX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5n
IGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xp
c3RpbmZvL2dydWItZGV2ZWwK
