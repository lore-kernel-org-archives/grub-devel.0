Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C15A8C19F32
	for <grub-devel@archiver.kernel.org>; Sun,  2 Mar 2025 08:41:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1toesZ-0004c7-LJ; Sun, 02 Mar 2025 03:40:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1toesV-0004bf-Qs
 for grub-devel@gnu.org; Sun, 02 Mar 2025 03:40:51 -0500
Received: from mout.gmx.net ([212.227.15.18])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1toesT-0007jX-OW
 for grub-devel@gnu.org; Sun, 02 Mar 2025 03:40:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1740904847; x=1741509647; i=scdbackup@gmx.net;
 bh=PDJ7Y78N7lXELc4nLkhWVt8fPNwT3KKJ9CSnNmq6k1s=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=fhVloS7vY086/S5m+0e6RGC9+X0Sk0+b27ICBDGA/tnCuQ0AzQQgjw7ZlUzF5Wyv
 /8qfsLA5hefQABafIMDHHS8kcUvEQB7/UfsNaE6xYGleAEeDdIGRLxGtKPMuJFFHV
 oSg5Z8HFJvCt2/z1Uj3A4p+6t4gOMnl3qHCeKIy4jD3zAvl4laIvmOXThyRnzb/xu
 jF7/IONdrtJqPpqRh30e39SRQ2Qp7RsR+S1YAPfQJ/p/ruDegllPWDf8AwpXNyGIb
 454TD3ilSNzyGHloDDGcn4LT/iI5BKJ1/h2GJhBLHaoelxuEbpoz4sNhIbQ1/yeP+
 l+6Yolc0C5kytTK66Q==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.171.113]) by mail.gmx.net
 (mrgmx004 [212.227.17.190]) with ESMTPSA (Nemesis) id
 1N79uI-1tCNbn2T6a-00ry2t; Sun, 02 Mar 2025 09:40:47 +0100
Date: Sun, 02 Mar 2025 09:41:28 +0100
To: grub-devel@gnu.org
Subject: Re: [SECURITY PATCH 18/73] fs/ntfs: Implement attribute verification
References: <20250301164313.6c2d185f@crass-HP-ZBook-15-G2>
In-Reply-To: <20250301164313.6c2d185f@crass-HP-ZBook-15-G2>
Message-Id: <6763325137028795388@scdbackup.webframe.org>
X-Provags-ID: V03:K1:9KyDsPItaraS96few3Y7nWYo9/Wvx8Y+YhkeegkUMIb/ykLIUc9
 oo/SCzlNz+4lTFhjnV/bT3VATGUOnx2QvZ6pxaPd664WqiWzQ3dzbeHdkCB8rZ6oHpgzRfp
 PmOnGuM0mjbCbucBUDsqSpAjv2OZFpzR/4w4zGhFzFhe/yBauHx6PWHgWdasx0+W6EujJ1F
 Yh9qfpOHHCa4D53Ltoeqw==
UI-OutboundReport: notjunk:1;M01:P0:+WfjDUQVu78=;fZDaJU0qTxsLOwTRT7i6/GRHQ/y
 Okfq5CQQb31gYoi3sd4BzsbBnx9b+G9zUJP52mltHoXMHStXj3tzJFBWSgmBnrfWs1QrtNtUY
 xffJnLnaEgI8QPsnFbh8CFc+OA+QpWokHjUQPbA1DwUjSJDUyQvzeNJaPXPGiSHi1xn5xXsoV
 9jeb2v5zjqhEoJUJ84vkcY04A8sM4DnG+sNz2akDolu1baA/9yzu4NwdCVeFzx6Rd9O6B5QKp
 4i3Ke5whYc5gYzxO8fYuOPy0oXOyaSRGzlMHk5LqHo+tuQWBpNJx1zdbCwzxzm80Uh/r0kICk
 sE/bjmNvK2aGUP5puNrpV/PnMvgjkxVY2J+5x81bIebd//xZaiLhOwXfDx6jMl04w/UMDuFGa
 DDHiMsczLFXfU3iMtGuJhd46CFQfysqWRWGNDPMsJ6VVL5UCQ1QAbyKAmGGygXLSshTJLykMK
 EUX9Cc55ObDNyCVz0TchYeo52n4NYC7WmbsG7CK+B7j2RufE+dLSP8X5zq5MOI5zhWt6m71tG
 GFZ/vCYfzkKZwJO09RrVofy1BvAanV7a0et/uk0gnnACJYDikKbeYu3/39DjlTgMGPIfdZWyO
 4TcTT0HaeMP2mUfsKwjLeRiSKhjpcEduhsutcOdON9Js36ed7JT8dcpneQ01lz//abNVwTTHO
 mfqbHf9xS70Dlypltr4XWYRx311LgRHCySIydZVj603rxDQNgWnWRTBfGP0i302EyodI6FLLN
 hrR/RF1D5TQhSuwWtn4GLyRm8mVfk+bddUbizmq+kHgeBpkGujNRFI0LvT9R7F0c4LUIM4lNe
 5lBprAhefYDByoYE2EG9GVWgfntaKWbIUgbHryMaA2Nu8mWU17iH6ijVlB6kqKZEpQcRge7s/
 zY8KtslwA2TuyDRXQxR4huwQh1J4i6/QT4RWLFoXOHaVmr2WTgg5w12Ou7jJ9Bvd3EycCzOmB
 C0ivuvMacZZVk0hctn/Wn7n/OdrDY4Qu5kYa1beOcraOrc4jJKNYddbt9Vo3mUR8si2IwVu6/
 y6P9lxQl9sGyw4+g7ixx1d+mzO7ZyyO8b7tkdFavpzKKANY6nSAMk8y/lWinr22hcwo63NXg9
 IWAiX16IipJTF+z6rHVLn1jTxwW3SNsc5yXJ/Nx/ZOyNOFz4PdUk0u3+yLL95cqhpGJqiamp3
 xo86+wD+x30j6CjvtEC+dRA7gvuG13SnJHZIxFeciPCc6oAqAvlOXRa1V/B+jYqhxz4Dh8hmq
 Vh9lT0+R95Ua3fA4yM1GmFhFtNb8izzCxpX9AP83PykhyrCpmI5yerfsxyaaq2T/6oFCP8mfI
 m8cnqruB0wtYFnc4Lu3eRbidK/kebGJWmY1TqbZ+g3i3qImAl/qe53Tjzf3mbw3qaP6rfbr/x
 fOrv3zrcA26MCeaZsTSupEx+7twOyhsfe9QCoINIIXusXev3f3fgAkJEf8QYD93j4MxDpOU9y
 3w9+aQ5MeazuWlD8q3zpiKLd/juo=
Received-SPF: pass client-ip=212.227.15.18; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>, development@efficientek.com
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpHbGVubiBXYXNoYnVybiB3cm90ZToKPiBTZWVtcyBsaWtlIHJ1bm5pbmcgdGhlbSB0aGUg
dGVzdHMgYmVmb3JlCj4gY29tbWl0dGluZyBsYXJnZSBwYXRjaCBzZXJpZXMsIGxpa2UgdGhpcyBz
ZWN1cml0eSB1cGRhdGUsIG1pZ2h0IGJlIGEKPiBnb29kIGlkZWEuCgpJIHRoaW5rIHRoYXQgYW55
IGNoYW5nZSBvZiB0aGUgZmlsZXN5c3RlbSBjb2RlIHNob3VsZCBiZSB0ZXN0ZWQgYXMKbXVjaCBh
cyBwb3NzaWJsZS4KQnV0IGl0IGlzIHF1aXRlIHNvbWUgaHVyZGxlIHRoYXQgc29tZSBvZiB0aGUg
dGVzdHMgbmVlZCB0byBiZSBydW4gYXMKc3VwZXJ1c2VyLiBMZWFraW5nIHRlbXBvcmFyeSBmaWxl
cyBmdXJ0aGVyIHJlZHVjZXMgdGhlIGFwcGVhbC4KCkkgd29uZGVyIHdoYXQgaGFwcGVuZWQgdG8g
dGhlIGZpeGVzIGZvciB0aGUgZmlsZSBsZWFrcyBvZgpncnViX2NtZF9jcnlwdG9tb3VudCB3aGlj
aCB3ZSBkaXNjdXNzZWQgaW4KICBodHRwczovL2xpc3RzLmdudS5vcmcvYXJjaGl2ZS9odG1sL2dy
dWItZGV2ZWwvMjAyNC0wOS9tc2cwMDIyMi5odG1sCmFuZCBmb2xsb3ctdXBzLiBUaGUgZGlzY3Vz
c2lvbiB3ZW50IG9uIHVudGlsCiAgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9n
cnViLWRldmVsLzIwMjQtMTAvbXNnMDAwNTQuaHRtbApJIGZhaWwgdG8gc2VlICJncnViX2NtZF9j
cnlwdG9tb3VudCIgaW4gZ2l0IGxvZyBzaW5jZSBvY3RvYmVyIDIwMjQKb3IgYSBjb21taXQgYnkg
R2xlbm4gV2FzaGJ1cm4gd2hpY2ggd291bGQgYWRkcmVzcyB0aGlzIGlzc3VlLgoKV2FzIHRoZXJl
IGEgcHJvYmxlbSBmb3VuZCBvZiB3aGljaCBpIGFtIG5vdCBhd2FyZSA/CgoKSGF2ZSBhIG5pY2Ug
ZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6
Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
