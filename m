Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 529B7C02190
	for <grub-devel@archiver.kernel.org>; Sat, 14 Sep 2024 11:04:44 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1spQZo-0008Jk-Rb; Sat, 14 Sep 2024 07:04:28 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1spQZn-0008JF-St
 for grub-devel@gnu.org; Sat, 14 Sep 2024 07:04:27 -0400
Received: from sender4-pp-o92.zoho.com ([136.143.188.92])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <safinaskar@zohomail.com>)
 id 1spQZl-0001qD-FW
 for grub-devel@gnu.org; Sat, 14 Sep 2024 07:04:27 -0400
ARC-Seal: i=1; a=rsa-sha256; t=1726311861; cv=none; 
 d=zohomail.com; s=zohoarc; 
 b=KfY0R5aRiCGOrsPRb7bH1k6QtiVGyQez7DmpBC7CxV/gcM/NPRKaHnElz0KIDG6J4Ip1Faol/S3ycexQMbCCP6DSYrJ/dXmZoBqCLdZoj9W7CGuX8oxpfBMBnT2uG3j1+T5sBfLklaEBbfSGMvs5Xcn6ta2ZXWyufl/Dj4vuz3E=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com;
 s=zohoarc; t=1726311861;
 h=Content-Type:Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:References:Subject:Subject:To:To:Message-Id:Reply-To;
 bh=LGvURrgtOAfpvvdgc9wlaMxqBRwbzSooFBxzolJw0tE=; 
 b=hUnnVuOJlgjmv0C4X3kea1Fjlm8/SajWwrprQcdzgHsOEi+o77tySSq5TFtJIyu8449LdF5DWRCL++/vmJ2sgDuVXVxBEcFJiQUV3aoXtmF3RxacW4bP48UPVeQPOD67X5gV/uHjUKejDemCnfFuzJVG/+xQJWuiaBf33xRQwEM=
ARC-Authentication-Results: i=1; mx.zohomail.com;
 dkim=pass  header.i=zohomail.com;
 spf=pass  smtp.mailfrom=safinaskar@zohomail.com;
 dmarc=pass header.from=<safinaskar@zohomail.com>
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; t=1726311861; 
 s=zm2022; d=zohomail.com; i=safinaskar@zohomail.com;
 h=Date:Date:From:From:To:To:Cc:Cc:Message-ID:In-Reply-To:References:Subject:Subject:MIME-Version:Content-Type:Content-Transfer-Encoding:Feedback-ID:Message-Id:Reply-To;
 bh=LGvURrgtOAfpvvdgc9wlaMxqBRwbzSooFBxzolJw0tE=;
 b=VoyB75Cp4fGBoP/8aV4u7+wsAgrbtwE9iCShTxl4OD6k0LGkqwvF0t1NBJZMOnbL
 vUcxcdmv+y+TY8MQlxtQkhDEfzCsfYwBx+CPEt75U2w2ZZGlxKOdbOFIskxO7+c4uRf
 slpTDd7IIMkt5DBkNnsl9HcciFJOqD+3onDPyBuI=
Received: from mail.zoho.com by mx.zohomail.com
 with SMTP id 1726311859623827.7633448860543;
 Sat, 14 Sep 2024 04:04:19 -0700 (PDT)
Received: from  [212.73.77.104] by mail.zoho.com
 with HTTP;Sat, 14 Sep 2024 04:04:19 -0700 (PDT)
Date: Sat, 14 Sep 2024 15:04:19 +0400
To: "The development of GNU GRUB" <grub-devel@gnu.org>
Message-ID: <191f034859c.df551dd583612.3758169210061193131@zohomail.com>
In-Reply-To: <3c3625cd-b2c9-4152-96df-ba23975113f2@googlemail.com>
References: <20240906132914.27842-1-safinaskar@zohomail.com>
 <2b5758cc-6a8c-0cf0-f111-7fc6c8802bd0@gmail.com>
 <3c3625cd-b2c9-4152-96df-ba23975113f2@googlemail.com>
Subject: Re: [PATCH] Change "efi" to "EFI" in grub-mkrescue for secure boot
MIME-Version: 1.0
Importance: Medium
User-Agent: Zoho Mail
X-Mailer: Zoho Mail
Feedback-ID: rr08011227c0d1668f0b73c30781a1dcb200008b14a5b85e1f0dc520f38bf3c6c9c19645ef9072cd1fa6263d:zu0801122704188a66fbda8e247db35747000000ebe51662244ba1cf29145f61a37b381c51005a3878b00f6e:rf0801122bc44175e1fe159a051a5d5de900007abf006ee2f1488d3b16aed5f24cc501822359aa23bb1e117857013dd5:ZohoMail
Received-SPF: pass client-ip=136.143.188.92;
 envelope-from=safinaskar@zohomail.com; helo=sender4-pp-o92.zoho.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
From: Askar Safin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Askar Safin <safinaskar@zohomail.com>,
 Tobias Powalowski <tobias.powalowski@googlemail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

IC0tLS0gT24gV2VkLCAxMSBTZXAgMjAyNCAxNDozODozMSArMDQwMCAgVG9iaWFzIFBvd2Fsb3dz
a2kgdmlhIEdydWItZGV2ZWwgIHdyb3RlIC0tLSAKID4gSSB3YXMgbm90IGFibGUgdG8gdXNlIHZp
cnR1YWxib3ggb24gbXkgcHJvamVjdCB1bnRpbCBJIHB1dCB0aGUga2VybmVsIAogPiBhbHNvIHRv
IHRoZSBJU08gZnMgSSB0aGluaywKCkkgc3VzcGVjdCB0aGlzIGlzIGV4YWN0bHkgc2FtZSBiZWhh
dmlvdXIgSSdtIHRhbGtpbmcgYWJvdXQgaW4gbXkgZmlyc3QgbGV0dGVyLiBJdCBpcyBiZWhhdmlv
dXIgY2FsbGVkICJHUlVCIHNlYXJjaGVzIGZvciBmaWxlcyBpbiBJU08gZnMgd2hlbiBib290ZWQg
ZnJvbSBDRCAoaW4gVUVGSSBtb2RlKSBhbmQgaW4gRVNQIHdoZW4gYm9vdGVkIGZyb20gVVNCIHN0
aWNrIChpbiBVRUZJIG1vZGUpIi4gWW91IHNlZW0gdG8gY29ubmVjdCAuaXNvIHRvIHZpcnR1YWxi
b3ggYXMgdmlydHVhbCBDRCBhcyBvcHBvc2VkIHRvIHZpcnR1YWwgVVNCIHN0aWNrLiBUaGlzIGlz
IHNpbXBseSBob3cgR1JVQiB3b3Jrcy4gVGhpcyBpcyBleGFjdGx5IGJlaGF2aW91ciBkaXNjdXNz
ZWQgaW4gdGhlc2UgbGV0dGVycyBpbiB0aGlzIHRocmVhZDoKLSBodHRwczovL2xvcmUua2VybmVs
Lm9yZy9ncnViLWRldmVsLzIwMjQwOTA2MTMyOTE0LjI3ODQyLTEtc2FmaW5hc2thckB6b2hvbWFp
bC5jb20vCi0gaHR0cHM6Ly9sb3JlLmtlcm5lbC5vcmcvZ3J1Yi1kZXZlbC84NWZiYTBkNS1kZTUx
LTQ3MzYtOTI1Mi0xMzU3NjY2NGNiYzJAcGxvdWYuZnIuZXUub3JnLwotIGh0dHBzOi8vbG9yZS5r
ZXJuZWwub3JnL2dydWItZGV2ZWwvMjk5NjMzMDk5Mjg5Njk5MzQxODlAc2NkYmFja3VwLndlYmZy
YW1lLm9yZy8KLSBodHRwczovL2xvcmUua2VybmVsLm9yZy9ncnViLWRldmVsL2JjZDllNTU2LTlm
ZTctNDZhYy1iYzZmLTY4MjI1YjBmZTQ0NEBwbG91Zi5mci5ldS5vcmcvCgpBbmQgdGhpcyBiZWhh
dmlvdXIgd2FzIHN1cnByaXNlIHRvIGF1dGhvciBvZiB4b3JyaXNvLiBBbnl3YXkgSSB3b3VsZCBu
b3QgY2FsbCBpdCBhIGJ1Zy4KCi0tCkFza2FyIFNhZmluCmh0dHBzOi8vdHlwZXMucGwvQHNhZmlu
YXNrYXIKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpH
cnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5n
bnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
