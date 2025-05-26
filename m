Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 3DF22C54FB3
	for <grub-devel@archiver.kernel.org>; Mon, 26 May 2025 18:24:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uJcUI-0004L7-7w; Mon, 26 May 2025 14:23:50 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJcUF-0004Kv-W8
 for grub-devel@gnu.org; Mon, 26 May 2025 14:23:48 -0400
Received: from [185.137.144.10] (helo=wolf.jwo.cz)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <projects@jwo.cz>) id 1uJcUE-0007z4-CR
 for grub-devel@gnu.org; Mon, 26 May 2025 14:23:47 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=jwo.cz; s=wolf;
 t=1748283824; bh=FMgcNOthSY2WYGD3WAMxULyzI6uYsqAFYS1AbKoIzls=;
 h=Date:From:To:Cc:Subject:In-Reply-To:References:From;
 b=IK8loraOWiZEmQuSSXfC66zr1Rqjf6BGHTtsYFiYjB64ipfIvg8YW6fAnoTE0ft/k
 qk5/FAoAA4A5XJBZO4yPqEgn5un5iz6dqimGKYDaN2cJghK8CehixFuKERmgsR5npN
 I4l5O5ns470+SI9XOIqb6Lz7FEesf4P3JlMg2kYJ4CmbSDemKIiU5uhlRL3ZMrfmDZ
 Px5bwPSEZF1BFUJQ+wUqDa3NsRXWcxHwXOmr1ZHGO8rhCSgTYEQ9Ew4LkpDToKPJGG
 F7aYrGBvEvFdw/xI6k0++yFvFfpT/xNgs9fj3ih9adfgGAT1mNxdpwDDwl0YeFRgL7
 W5OLgPNG7kpbw==
Received: from gnat.jwo.cz (ks.jwo.cz [147.229.206.39])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1)
 server-digest SHA256) (No client certificate requested)
 (Authenticated sender: wolkerj@jwo.cz)
 by wolf.jwo.cz (Postfix) with ESMTPSA id 1656C4F29CC;
 Mon, 26 May 2025 18:23:44 +0000 (UTC)
Date: Mon, 26 May 2025 20:18:26 +0200
Message-Id: <87cybvdyml.fsf@gnat.mail-host-address-is-not-set>
To: grub-devel@gnu.org
Subject: [PATCH 2/3] Option to set title of submenus
In-Reply-To: <396d2e70-b486-4afb-81ad-e7cda6981ec1@jwo.cz> (=?utf-8?B?Ikpp?=
 =?utf-8?B?xZnDrQ==?= 'bindiff'
 Wolker"'s message of "Mon, 26 May 2025 19:50:55 +0200")
References: <396d2e70-b486-4afb-81ad-e7cda6981ec1@jwo.cz>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Draft-From: ("nnimap+wolf.jwo.cz:devel.gnu" 9669)
Gcc: nnfolder+archive:sent.2025-05
MIME-version: 1.0
X-Host-Lookup-Failed: Reverse DNS lookup failed for 185.137.144.10 (failed)
Received-SPF: pass client-ip=185.137.144.10; envelope-from=projects@jwo.cz;
 helo=wolf.jwo.cz
X-Spam_score_int: -12
X-Spam_score: -1.3
X-Spam_bar: -
X-Spam_report: (-1.3 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 RDNS_NONE=0.793, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
From: =?utf-8?q?Ji=C5=99=C3=AD_Wolker_via_Grub-devel?= <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: =?utf-8?B?SmnFmcOtIFdvbGtlcg==?= <projects@jwo.cz>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

LS0tCiBncnViLWNvcmUvY29tbWFuZHMvbWVudWVudHJ5LmMgfCA1MCArKysrKysrKysrKysrKysr
KysrKysrKysrKysrKysrKysrCiAxIGZpbGUgY2hhbmdlZCwgNTAgaW5zZXJ0aW9ucygrKQoKZGlm
ZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9tZW51ZW50cnkuYyBiL2dydWItY29yZS9jb21t
YW5kcy9tZW51ZW50cnkuYwppbmRleCA3MjBlNmQ4ZWEuLmM0MGIyN2Q4YiAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2NvbW1hbmRzL21lbnVlbnRyeS5jCisrKyBiL2dydWItY29yZS9jb21tYW5kcy9t
ZW51ZW50cnkuYwpAQCAtNDMsNiArNDMsOSBAQCBzdGF0aWMgY29uc3Qgc3RydWN0IGdydWJfYXJn
X29wdGlvbiBvcHRpb25zW10gPQogICAgICAgIGFueW9uZSBjYW4gYm9vdCBpdC4gICovCiAgICAg
eyJ1bnJlc3RyaWN0ZWQiLCAwLCAwLCBOXygiVGhpcyBlbnRyeSBjYW4gYmUgYm9vdGVkIGJ5IGFu
eSB1c2VyLiIpLAogICAgICAwLCBBUkdfVFlQRV9OT05FfSwKKyAgICB7Im1lbnV0aXRsZSIsIDAs
IDAsCisgICAgIE5fKCJVc2UgU1RSSU5HIGFzIG1lbnUgdGl0bGUuIFdoZW4gb21pdHRlZCwgdXNl
IHRoZSBlbnRyeSBsYWJlbC4iKSwKKyAgICAgTl8oIlRJVExFIiksIEFSR19UWVBFX1NUUklOR30s
CiAgICAgezAsIDAsIDAsIDAsIDAsIDB9CiAgIH07CiAKQEAgLTI1MiwxMiArMjU1LDQ2IEBAIHNl
dHBhcmFtc19wcmVmaXggKGludCBhcmdjLCBjaGFyICoqYXJncykKICAgcmV0dXJuIHJlc3VsdDsK
IH0KIAorc3RhdGljIGNoYXIgKgorbWVudXRpdGxlX3ByZWZpeCAoY2hhciAqb2xkX3ByZWZpeCwg
Y29uc3QgY2hhciAqdGl0bGUpCit7CisgIGNvbnN0IGNoYXIgKnQ7CisgIGNoYXIgKnA7CisgIGNo
YXIgKnJlc3VsdDsKKyAgZ3J1Yl9zaXplX3QgbGVuID0gMjI7CisgIGdydWJfc2l6ZV90IG9sZF9s
ZW4gPSBncnViX3N0cmxlbiAob2xkX3ByZWZpeCk7CisKKyAgLyogQ291bnQgcmVzdWx0aW5nIHN0
cmluZyBsZW5ndGguICovCisgIGZvciAodCA9IHRpdGxlOyAqdDsgdCsrKQorICAgIHsKKyAgICAg
IGxlbiArPSAoKnQrKyA9PSAnXCcnID8gNCA6IDEpOworICAgIH0KKworICByZXN1bHQgPSBncnVi
X21hbGxvYyAob2xkX2xlbiArIGxlbiArIDIpOworICBpZiAoISByZXN1bHQpCisgICAgcmV0dXJu
IDA7CisKKyAgcCA9IHJlc3VsdDsKKyAgZ3J1Yl9zdHJjcHkgKHAsIG9sZF9wcmVmaXgpOworICBw
ID0gcmVzdWx0ICsgb2xkX2xlbjsKKyAgZ3J1Yl9zdHJjcHkgKHAsICJzZXQgZ3J1Yl9tZW51X3Rp
dGxlPSciKTsKKyAgcCArPSAyMTsKKworICBwID0gZ3J1Yl9zdHJjaHJzdWIgKHAsIHRpdGxlLCAn
XCcnLCAiJ1xcJyciKTsKKyAgKnArKyA9ICdcJyc7CisgICpwKysgPSAnXG4nOworICAqcCA9ICdc
MCc7CisKKyAgcmV0dXJuIHJlc3VsdDsKK30KKwogc3RhdGljIGdydWJfZXJyX3QKIGdydWJfY21k
X21lbnVlbnRyeSAoZ3J1Yl9leHRjbWRfY29udGV4dF90IGN0eHQsIGludCBhcmdjLCBjaGFyICoq
YXJncykKIHsKICAgY2hhciBjaDsKICAgY2hhciAqc3JjOwogICBjaGFyICpwcmVmaXg7CisgIGNo
YXIgKm9sZF9wcmVmaXg7CiAgIHVuc2lnbmVkIGxlbjsKICAgZ3J1Yl9lcnJfdCByOwogICBjb25z
dCBjaGFyICp1c2VyczsKQEAgLTI5OSw2ICszMzYsMTkgQEAgZ3J1Yl9jbWRfbWVudWVudHJ5IChn
cnViX2V4dGNtZF9jb250ZXh0X3QgY3R4dCwgaW50IGFyZ2MsIGNoYXIgKiphcmdzKQogICBpZiAo
ISBwcmVmaXgpCiAgICAgcmV0dXJuIGdydWJfZXJybm87CiAKKyAgLyogUHJlcGVuZCB0aGUgbWVu
dSB0aXRsZSBsaW5lLiAqLworICBpZiAoY3R4dC0+c3RhdGVbNl0uYXJnKQorICAgIHsKKyAgICAg
IG9sZF9wcmVmaXggPSBwcmVmaXg7CisgICAgICBwcmVmaXggPSBtZW51dGl0bGVfcHJlZml4IChv
bGRfcHJlZml4LAorCQkJCSAoY3R4dC0+c3RhdGVbNl0uYXJnCisJCQkJICAmJiBncnViX3N0cmxl
bihjdHh0LT5zdGF0ZVs2XS5hcmcpID4gMCkKKwkJCQkgPyBjdHh0LT5zdGF0ZVs2XS5hcmcgOiBh
cmdzWzBdKTsKKyAgICAgIGlmICghIHByZWZpeCkKKwlyZXR1cm4gZ3J1Yl9lcnJubzsKKyAgICAg
IGdydWJfZnJlZShvbGRfcHJlZml4KTsKKyAgICB9CisKICAgciA9IGdydWJfbm9ybWFsX2FkZF9t
ZW51X2VudHJ5IChhcmdjIC0gMSwgKGNvbnN0IGNoYXIgKiopIGFyZ3MsCiAJCQkJICBjdHh0LT5z
dGF0ZVswXS5hcmdzLCBjdHh0LT5zdGF0ZVs0XS5hcmcsCiAJCQkJICB1c2VycywKLS0gCjIuNDUu
MwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
