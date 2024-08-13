Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 13211C52D7B
	for <grub-devel@archiver.kernel.org>; Tue, 13 Aug 2024 16:15:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sduAt-0004Kg-Gt; Tue, 13 Aug 2024 12:15:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sduAs-0004KS-2X
 for grub-devel@gnu.org; Tue, 13 Aug 2024 12:15:06 -0400
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sduAq-00044I-2C
 for grub-devel@gnu.org; Tue, 13 Aug 2024 12:15:05 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1723565698; x=1724170498; i=scdbackup@gmx.net;
 bh=fUO33l127tAArFVep0etKN1mCJMDexX2Qz+z+KCbXOo=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:Cc:
 References:In-Reply-To:Message-Id:cc:content-transfer-encoding:
 content-type:date:from:message-id:mime-version:reply-to:subject:
 to;
 b=IRKhCQzNxctXca2kC5KbbH5ky730cGYBmAhgBTKiBmMai1ZRD/sdyFXr0Q74l4oG
 3erLZZ9vw505uDASqGVSmgUu4JXAsRLF8+6xtCc3qtMEGECVu0Kx+WwmH1QPbQ6/i
 oxoO9X0vuRwgxNO8uSU73ebHanxJ30qIJokwX1m929C9wwQ0y52avuO9ed5tFI2mb
 5yhUMZW+xKpIfqXUwoTj6CHfqCee+usB93iyynIjA2BmR/kkz7Bj4uB39j/jjzY6w
 qNr8y+5GAPhsQ4szNZmshlgCVuE/68/jhj+breW6LOmGJGOktFvZt7bGyjQ9flILU
 ZPdyyRrNR1WTqz/L1Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.161.246]) by mail.gmx.net
 (mrgmx005 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1MCbEf-1sUJX70gpX-009oEM; Tue, 13 Aug 2024 18:14:58 +0200
Date: Tue, 13 Aug 2024 18:14:40 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH] tests: Let grub_cmd_cryptomount by default operate in
 /tmp rather than in /
References: <20240813135925.ag7ta3ftsea4icgo@tomti.i.net-space.pl>
In-Reply-To: <20240813135925.ag7ta3ftsea4icgo@tomti.i.net-space.pl>
Message-Id: <837304000332993039@scdbackup.webframe.org>
X-Provags-ID: V03:K1:QIRprNp3ppLb45S3n6baQyqMCXM2sBBBUza/BVHyBVArCmb11JV
 FAVeNP2ED2RBG6Xy8AK5uYGnAmFMoMf1HpkfXhyTRhEUusFoyHYBKmd+zXQEJ5j5n67uW7K
 fJN2+Q7+WcdWp4swlZytGQ9T6qaYfqJhNeMG1lWOvjbDyav9e3evQTn9/Eay/BRD92694hN
 NrIPzRp3Yuhga1kaX3kyQ==
UI-OutboundReport: notjunk:1;M01:P0:qppXxlqoscU=;uwz8dQEVvWySpgb1E4ESb24s2WD
 Iebd3RdqtJvMVVowplUMX7sYkwE3tWOSswg/wpZb4bFYgRhQFNiY71DtyOK9qf+wUJRAVYyqA
 dwivFGOBFI1mIOHDupIY6p3rQQ2WHkwgr2HHl/zRWrpvn7or8D60s8ft0nH7qhSJtqvw5SVaL
 cV9k+HhrmzCrEdUY54nn1Q/FHKOTEe1CRqgMtSxrldKuZ90ebTUA2POqB0t1JO0Jk5NDW9+j1
 +C8tVEX83yS+UFQCfTbSCpxnEpbpIytoIp27tEKOCRY466Bhp+Sf4o43/jxD89gAe1nSPnoIg
 ck9U/2ttrgc9cOUiIdgHLLy8GB0mNdnDkQoG2enfhLvHkWq+C9yJa5DmtdJhhv2r9/It9UR44
 fbvIISv37Oay7VfAPebHrTeUX7Vv5UzVmqcyGNE2E03rjEop6yg02h7iLx6owN/SzQmZqxoAh
 dBPARUYuvUNK2q/FNgU5o1qdPj88v0cbBzuV3hsHRRElEKQbkWrJShSIrWvmXamX6KHCWdFVz
 Q9g2UDdu8yAnS+PGNRgEMinihxDAsxPLcmqdogax10iK1zNXEdYiAMquehw1jbQzgn+rHesIP
 In+JST9Y4qRlzUgZvrCJY1aD8M1Cesm9gfXecgjfhIW0oEofZHzBQ021jq8DfWNt0yX64g3yH
 qbxSbiY4kpBhNBf7MhxKGHGr5X+z9ybXTikmUm6se8smONGamqpFUH/evYtOZL0TqL10bXAl0
 fAmdFRE09FIyih+jHAQkjdIN4Os1ATuVvmLzV1FNEzoPtIvontCvEfsNJU0WLeRVvRevnczZC
 WOdtKiFlqjx1VOhbZzpadSG7k1aIo2LZwIt7X1rlSPkuV1xgBfgNLZSmTO40EHa5VnrC7hPHm
 GZL887mcKQTFsAw==
Received-SPF: pass client-ip=212.227.15.18; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.co,
 dkiper@net-space.pl
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgp0aGlua2luZyBtb3JlIGkgYmVsaWV2ZSB0aGF0IHRoZSBjdXJyZW50bHkgdXNlZCBta2Rp
ciBvcHRpb24gLXAgaXMKaW5hcHByb3ByaWF0ZSBpbiAgdGVzdHMvZ3J1Yl9jbWRfY3J5cHRvbW91
bnQuaW4gLgoKSXQgaGFtcGVycyBwcm9wZXIgY2xlYW51cCBiZWNhdXNlIHRoZSBzY3JpcHQgY2Fu
bm90IGtub3cgaG93IG1hbnkKZGlyZWN0b3JpZXMgaW4gdGhlIHBhdGggdG8gVE1QRElSIHdlcmUg
Y3JlYXRlZCBhbmQgbmVlZCB0byBiZSByZW1vdmVkLgpJdCBpcyB1bnVzdWFsIGJlY2F1c2UgYWJv
dXQgYWxsIG90aGVyIHRlc3RzIGluIEdSVUIgYXNzdW1lIHRoYXQgbm9uLWVtcHR5ClRNUERJUiBv
ciBpdHMgZGVmYXVsdCAiL3RtcCIgbGVhZCB0byBhbiBleGlzdGluZyBkaXJlY3RvcnkuCihBdCBs
ZWFzdCBteSBsb2NhbCBta3RlbXAoMSkgcmVmdXNlcyBvbiBub24tZXhpc3RpbmcgY29tcG9uZW50
cyBpbgp0aGUgcGF0aC4pCgpJZiBpIHJlYWQgbm8gb2JqZWN0aW9ucywgaSB3aWxsIHByb3Bvc2Ug
cmVtb3ZhbCBvZiAtcCBpbiBwYXRjaCB2Mi4KCgpIYXZlIGEgbmljZSBkYXkgOikKClRob21hcwoK
Cl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2
ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcv
bWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
