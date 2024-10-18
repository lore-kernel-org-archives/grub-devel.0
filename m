Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A219BD3DEA0
	for <grub-devel@archiver.kernel.org>; Fri, 18 Oct 2024 17:36:56 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t1qtq-0007rN-S7; Fri, 18 Oct 2024 13:36:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t1qto-0007qo-Kr
 for grub-devel@gnu.org; Fri, 18 Oct 2024 13:36:28 -0400
Received: from mail-ej1-x634.google.com ([2a00:1450:4864:20::634])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <ngompa13@gmail.com>)
 id 1t1qtn-0004kk-B4
 for grub-devel@gnu.org; Fri, 18 Oct 2024 13:36:28 -0400
Received: by mail-ej1-x634.google.com with SMTP id
 a640c23a62f3a-a9a68480164so121611766b.3
 for <grub-devel@gnu.org>; Fri, 18 Oct 2024 10:36:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1729272984; x=1729877784; darn=gnu.org;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:from:to:cc:subject:date
 :message-id:reply-to;
 bh=RWkoLnnkOt+5wrDRiBLxNgu+TTPj51hHkrlUa8oVoL0=;
 b=lF9VovpVE5w/YVgey5YycLEEE4AatkO+zmmKrzVp2vPgUtFPRe2FI0Z/p+qDZ8qGOi
 BHXJ14jK4G/hn4kiSbSib34BRdt0f2BLsR07C9bzYwZmTz/bP5OUNmq0t412pLNJFjQ0
 5GS2nfwczV+GIy7zVy8QDvnXohJXOK0jKtXwMLqZN69eCQaRkrTpy75DmP8jsNbcQywL
 yu+o+5Zl8ecmelV1tKZC51Bh7dIwmyG65ejh/gM74BOidRQ3Cgun6rdb6SaPHmb0yoAz
 juoVQjZiBn4tZ93ptD/VB8LhMK8ySTKnMuUEeWySaI7LhtWG9VBJerFszybBaGafqS92
 LrcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729272984; x=1729877784;
 h=content-transfer-encoding:to:subject:message-id:date:from
 :in-reply-to:references:mime-version:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to;
 bh=RWkoLnnkOt+5wrDRiBLxNgu+TTPj51hHkrlUa8oVoL0=;
 b=u5xUWuX0tlghtDoASInstUbQbOCMlJrPq9MBy2LwcMBPVaqZiK7Dvq7TSSDLFsttO8
 nqg6gTYUdXgSie8eNFO79Vds/1pkVawX+zJ5juxsj9LXuO/GajeJE/UamFUlhBcOZ1jr
 Yb3NkSLH60uYangFQXe5J09ccJNhkIpK6Jt8UHV3OaRdhfAJSXvtYvJZ4y6HYs8yYbwE
 Bw/jqQoI2k+UUz+6pSDdg+aIp2RDluexKzablMh4VvlxsoV0PmkSkbPwUFBba/TRnkcG
 mxzIYlaQqSWYr4biBzaL4k6DunXWKobtVnZrt8UZ5YPC5NdlcDlek/WtQu3OlJPeiIkV
 tN8Q==
X-Gm-Message-State: AOJu0YzgfmcS7LysInHmlLaLRNIVX1kZx1w/30ZIak7FjxLghNM9WTC4
 6UzT+pXBqr+v6q2RMaRn9VPV7kq4XwAsk9WoerS9rKuDFUvW2AoQHNgvrboxRHkTgY/Uv3vw/ZA
 8+N1pCnCGk3d/hnkK2wq1+bEA8LJh5f+PuzkM5Q==
X-Google-Smtp-Source: AGHT+IFQkKxl2n61n9nDcOABALPOqR0Fmz1Tf2oI1j5PxN+HCe7nQfcArSuPg0uMLJIC3UExTD5XcaQQeTTwkMz2VnU=
X-Received: by 2002:a17:907:9620:b0:a9a:be:37f8 with SMTP id
 a640c23a62f3a-a9a69c9eb38mr325113966b.43.1729272984287; Fri, 18 Oct 2024
 10:36:24 -0700 (PDT)
MIME-Version: 1.0
References: <20241014170815.419662-1-lsandova@redhat.com>
 <20241014170815.419662-9-lsandova@redhat.com>
In-Reply-To: <20241014170815.419662-9-lsandova@redhat.com>
From: Neal Gompa <ngompa13@gmail.com>
Date: Fri, 18 Oct 2024 13:35:48 -0400
Message-ID: <CAEg-Je-BpjvvCzpRKHJ4Y1ZpbqbkBJj-Bjxi3OC1o3cfAEP_cg@mail.gmail.com>
Subject: Re: [PATCH v3 24/29] btrfs: export btrfs_subvol and btrfs_subvolid
To: The development of GNU GRUB <grub-devel@gnu.org>
Received-SPF: pass client-ip=2a00:1450:4864:20::634;
 envelope-from=ngompa13@gmail.com; helo=mail-ej1-x634.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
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

T24gTW9uLCBPY3QgMTQsIDIwMjQgYXQgMToxMOKAr1BNIExlbyBTYW5kb3ZhbCA8bHNhbmRvdmFA
cmVkaGF0LmNvbT4gd3JvdGU6Cj4KPiBGcm9tOiBNaWNoYWVsIENoYW5nIDxtY2hhbmdAc3VzZS5j
b20+Cj4KPiBXZSBzaG91bGQgZXhwb3J0IGJ0cmZzX3N1YnZvbCBhbmQgYnRyZnNfc3Vidm9saWQg
dG8gaGF2ZSBib3RoIHZpc2libGUKPiB0byBzdWJzaWRpYXJ5IGNvbmZpZ3VyYXRpb24gZmlsZXMg
bG9hZGVkIHVzaW5nIGNvbmZpZ2ZpbGUuCj4KPiBTaWduZWQtb2ZmLWJ5OiBNaWNoYWVsIENoYW5n
IDxtY2hhbmdAc3VzZS5jb20+Cj4gLS0tCj4gIGdydWItY29yZS9mcy9idHJmcy5jIHwgMiArKwo+
ICAxIGZpbGUgY2hhbmdlZCwgMiBpbnNlcnRpb25zKCspCj4KPiBkaWZmIC0tZ2l0IGEvZ3J1Yi1j
b3JlL2ZzL2J0cmZzLmMgYi9ncnViLWNvcmUvZnMvYnRyZnMuYwo+IGluZGV4IDhlMmIxZTlmNy4u
MTRlMzhhNGRmIDEwMDY0NAo+IC0tLSBhL2dydWItY29yZS9mcy9idHJmcy5jCj4gKysrIGIvZ3J1
Yi1jb3JlL2ZzL2J0cmZzLmMKPiBAQCAtMjkyMCw2ICsyOTIwLDggQEAgR1JVQl9NT0RfSU5JVCAo
YnRyZnMpCj4gICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICBzdWJ2b2xfc2V0X2Vudik7
Cj4gICAgZ3J1Yl9yZWdpc3Rlcl92YXJpYWJsZV9ob29rICgiYnRyZnNfc3Vidm9saWQiLCBzdWJ2
b2xpZF9nZXRfZW52LAo+ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgc3Vidm9saWRf
c2V0X2Vudik7Cj4gKyAgZ3J1Yl9lbnZfZXhwb3J0ICgiYnRyZnNfc3Vidm9sIik7Cj4gKyAgZ3J1
Yl9lbnZfZXhwb3J0ICgiYnRyZnNfc3Vidm9saWQiKTsKPiAgfQo+Cj4gIEdSVUJfTU9EX0ZJTkkg
KGJ0cmZzKQo+IC0tCj4gMi40Ni4yCj4KCkxHVE0uIDopCgpSZXZpZXdlZC1ieTogTmVhbCBHb21w
YSA8bmdvbXBhMTNAZ21haWwuY29tPgoKCgotLSAK55yf5a6f44Gv44GE44Gk44KC5LiA44Gk77yB
LyBBbHdheXMsIHRoZXJlJ3Mgb25seSBvbmUgdHJ1dGghCgpfX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRl
dmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1k
ZXZlbAo=
