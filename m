Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 899C3EB64DD
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 20:39:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVeLD-0006nU-8D; Mon, 14 Aug 2023 16:39:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frank.scheiner@web.de>)
 id 1qVeKu-0006mc-QB
 for grub-devel@gnu.org; Mon, 14 Aug 2023 16:38:48 -0400
Received: from mout.web.de ([212.227.15.3])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <frank.scheiner@web.de>)
 id 1qVeKs-0004tu-UL
 for grub-devel@gnu.org; Mon, 14 Aug 2023 16:38:48 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=web.de;
 s=s29768273; t=1692045501; x=1692650301; i=frank.scheiner@web.de;
 bh=/D/IfhhLpmnc/T5ILIKmAxEv3oZhTzxC5cN7+OBpDng=;
 h=X-UI-Sender-Class:Date:Subject:To:Cc:References:From:In-Reply-To;
 b=dm6lpldzE7GcqdR/0VMtcTFKIQkLsTMZhuV+wL+JuCnKRKMHneiXnB2+oTviZ/dhy0t8flJ
 b9ZF3n3IICxh/rArntWOFr8SyZ4T40lPh2cTYbM5nezX5DpY+dtFdZYFfIwU9j2pPDDI07iDz
 n+qn5wesadt+L1/nSuLYgQbmqLxgkK/H0p6hC57y4Js7HoEOrlMLydnO1BWx+PuEcLQIys6Fa
 hm6YZrzEB/ZLbzG4Csf0iKMBMIW7cQsrk/h+1v3E88UWsANbjTIMVup+9O+fTmKd32nAKB2CX
 2l8NpsFJxVm2wUZDiqCvSRMs5/rYPI9Ow8knDC2QRJ4kikGw+iYQ==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from [192.168.178.30] ([84.152.243.222]) by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MJWsm-1qBvcK3kF6-00K6aM; Mon, 14
 Aug 2023 22:38:20 +0200
Message-ID: <696c8040-44d8-725f-3f02-7d0293054478@web.de>
Date: Mon, 14 Aug 2023 22:38:19 +0200
MIME-Version: 1.0
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:102.0) Gecko/20100101
 Thunderbird/102.13.0
Subject: Re: [PATCH v9 02/11] Unify GUID types
Content-Language: en-US
To: Oliver Steffen <osteffen@redhat.com>, Ard Biesheuvel <ardb@kernel.org>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,
 The development of GNU GRUB <grub-devel@gnu.org>,
 Gerd Hoffmann <kraxel@redhat.com>, Laszlo Ersek <lersek@redhat.com>,
 Pedro Miguel Justo <pmsjt@texair.net>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
From: Frank Scheiner <frank.scheiner@web.de>
In-Reply-To: <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
X-Provags-ID: V03:K1:SVPeg2Pt2UdcG4Ee2jbvzbvSCSRnFl+bZ2ie7ldsd5D9fblu8w8
 /eYgXTkKcRb7o46gTs3882oPinCCRgBrdwt8kSvNxIW9YKxTZjkB4FrW+rs5GmLR8QGdfpv
 m+hh+xcIXY/IuFR6IF5gcafohle/s4peq+DcWcjvpW9cu8mj8Iqv1hlhVlzMP2tYYBfEIZF
 KuOZVkefbw+P/QmnupLEQ==
UI-OutboundReport: notjunk:1;M01:P0:vDwLtDcDvbM=;Fv9+Od8J65PUtUlEGG+WaAyMIp+
 1/JOMhVX/6MqmiCWuq6mvSts3Woi0I7p7pXVpkLIiLL2I2A2JCXRz9jeJAum9W18T/9hApwnv
 xT5o53/hBrB/R53ei8ZrbmhK6CAVzGxAGxzSDdqiPzbtOj2ogLMgkhuR4TweHWZUVWZfE/3kv
 tUVrTOvFhlGhsQ59WHZIyGG1YIZzYcoLBHIVqvz3T9PMxDTm8dSgm5dC3+epcPSNB3LOMJY/n
 +d1Nqw0l64wasUa558u2MJsvX6GxF2RuUcxYVhEuh3dq5LJHdC8kaFbml50dN18WNwX2h8YSy
 TMHRpcn4eSmbU4g8ayoKh+MiCwbjQSIDDPAYZqIISN0l8dNeC6DOTb6+2sn08ZSCgQqWFgkMA
 LopsZy5Cln4TL6t+RDZY+1Zmq2Mfge3G+f3G/R7SAmF8GqqRdYrcRUzLdQaK8Qkd4+aBaeaSt
 5Z27YjZrlMJqbmkPnHh+bh6rlnObLanmUq992RP1HhdNUfbU0+a1VuklF5a++ml3kF81mtG9W
 5Vz/EqvVXkZWdw70yFAzBFLXflELDTJ7nFhzRp3kpzAByqiHj0VeFHRhkRXvAGHjtWtj5bes1
 ijukMxEfBVKe+GyxAjd6XBTlmH4nS0xyxthzC+cA3i88o43inHo1+OvhmozZQ68JZNxOD02bP
 goRMo4OfxiI8eTJvrd8POFjfHaAIQA3c2O1dWj7mqc9C043Ei9Wk5bqUC/OIp4/0fjcRTZH68
 HOCaGLkipXlsQffrjjG6hAytdhl5ir7H/4C6zeOWHtn0RcXXqqBd5XlHeZ4UUb+/iEKg5BB0C
 6pCEK4LNRL3ESlxC7MF/V/We9YtQSzqOi8v7Hi11ufQPUcNmpM+Qtjiohbzvt5rwY1v6yRLqT
 nZL41eEgmUajwmNrWpDf9+M1J1ZH7E/L7UhLbQX+RD/chLlz4Uykzidwe2bP+ZbHYVYT1Ktf0
 e0cNamVaDDhlsmhyVLesO3rLMKA=
Received-SPF: pass client-ip=212.227.15.3; envelope-from=frank.scheiner@web.de;
 helo=mout.web.de
X-Spam_score_int: -50
X-Spam_score: -5.1
X-Spam_bar: -----
X-Spam_report: (-5.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 NICE_REPLY_A=-2.265, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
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
Content-Transfer-Encoding: base64
Content-Type: text/plain; charset="utf-8"; Format="flowed"
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGkgU3RlZmZlbiwgQXJkLAoKT24gMTQuMDguMjMgMjE6NTksIE9saXZlciBTdGVmZmVuIHdyb3Rl
Ogo+IFF1b3RpbmcgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gKDIwMjMtMDgtMTMgMDk6
NDY6NDUpCj4+IEZ1bGwgYW5hbHlzaXM6IGdwdF9wYXJ0ZW50cnkgY2FuIGJlIG1hcmtlZCBhcyBh
bGlnbmVkOC4gQnV0IGZvbGxvd2luZyBhcmUKPj4gcHJvYmxlbToKPj4gKiBwcm90b2NvbHNfcGVy
X2hhbmRsZSBtYXkgcmV0dXJuIHVuYWxpZ25lZCBndWlkcwo+PiAqIGNvbmZpZ3VyYXRpb25fdGFi
bGVzIGFycmF5IG1heSBiZSB1bmFsaWduZWQuIE9uIGVmaTMyIGV2ZXJ5IGVudHJ5IGlzIDIwCj4+
IGJ5dGVzLCBzbyBndWlkcyBjYW4ndCBiZSA4LWJ5dGUgYWxpZ25lZAo+PiAqIFRoZSB3b3JzdCBv
ZmZlbmRlciBpcyBkZXZpY2UgcGF0aCBhcyBpdCdzIHBhY2tlZCwgdW5wcmVkaWN0YWJsZSBhbmQg
Y29udGFpbnMKPj4gdXVpZHMuCj4+ICogRWZpZW11IGdldHMgZ3VpZCBhcyBhcmd1bWVudCBhbmQg
cHJvYmFibHkgc2hvdWxkIGJlIGFibGUgdG8gaGFuZGxlIHVuYWxpZ25lZAo+PiBjYXNlLiBTbyBm
YXIgaXQncyB4ODYgb25seSBhbmQgd2UgaGF2ZSBubyBtbXggYW5kIGNvIHNvIGl0J3Mgbm90IGEg
cHJvYmxlbQo+PiByaWdodCBub3cgdW5sZXNzIHdlIGVuYWJsZSB1YnNhbi4KPj4gQWxsIGluIGFs
bCB3ZSBkbyBuZWVkIHBhY2tlZCBndWlkIHR5cGUgdW5sZXNzIHRob3NlIGFyZSByZXNvbHZlZC4g
SSBhdHRhY2gKPj4gcGF0Y2hlcyBmb3IgdGVzdGluZy4gSWYgdGhleSB3b3JrLCBJJ2xsIHJlYXJy
YW5nZSB0aGVtIGEgYml0Cj4KPiBMb29raW5nIGF0IGh0dHBzOi8vdWVmaS5vcmcvc3BlY3MvVUVG
SS8yLjEwLzAyX092ZXJ2aWV3Lmh0bWwjZGF0YS10eXBlcywKPiB0aGUgcHJvYmxlbSBpcyB0aGUg
YWxpZ25tZW50LCBub3QgdGhlIHBhY2tpbmcuCj4KPiBBcyBmYXIgYXMgRUZJIGlzIGNvbmNlcm5l
ZCwgR1VJRHMgYXJlIGFsd2F5cyAxMjhiaXQgaW4gc2l6ZS4gVGhpcyBtZWFucwo+IHRoZXJlIHNo
YWxsIGJlIG5vIHBhZGRpbmcgYmV0d2VlbiB0aGUgc3RydWN0IG1lbWJlcnMuIFRvIGJlIG9uIHRo
ZSBzYWZlCj4gc2lkZSBvbmUgY291bGQgYWRkIHRoZSAicGFja2VkIiBhdHRyaWJ1dGUgdG8gdGhl
IHN0cnVjdCwgYnV0IHRoZQo+IG9yaWdpbmFsIGdydWJfZWZpX2d1aWQgc3RydWN0IHdhcyBub3Qg
bWFya2VkIGxpa2UgdGhhdCBhbmQgaXQgd29ya2VkLgo+IFdoZW5ldmVyIHdlIGhhZCBvdmVyIEdV
SURzIHRvIEVGSSwgdGhleSBoYXZlIHRvIGJlIGFsaWduZWQgdG8gNjRiaXQuCgpBcmQgdGhpbmtz
IHRoYXQgYSA2NCBiaXQgYWxpZ25tZW50IGZvciBFRkkgR1VJRHMgaXMgYSBtaXN0YWtlIC0gc2Vl
IFsxXQphbmQgWzJdLiBIZW5jZSBMaW51eCB1c2VzIGBfX2FsaWduZWQoX19hbGlnbm9mX18odTMy
KSlgIGZvciAiZWZpX2d1aWRfdCIKc2luY2UgMjAxOS4KClsxXToKaHR0cHM6Ly9naXRodWIuY29t
L3RvcnZhbGRzL2xpbnV4L2Jsb2IvbWFzdGVyL2luY2x1ZGUvbGludXgvZWZpLmgjTDYwLUw3OAoK
WzJdOgpodHRwczovL2dpdGh1Yi5jb20vdG9ydmFsZHMvbGludXgvY29tbWl0LzQ5NGM3MDRmOWFm
MGEwY2RkZjU5M2IzODFlYTQ0MzIwODg4NzMzZTYKCkkga25vdyBJIG1lbnRpb25lZCBbMV0gZWFy
bGllciwgYnV0IGl0IHNvdW5kcyBsaWtlIGl0IG1pZ2h0IGhhdmUgc2xpcHBlZAp0aHJvdWdoIGFu
ZCBpdCBtaWdodCBiZSBhIGdvb2QgaWRlYSB0byBoYXZlIGJvdGggR1JVQiBhbmQgTGludXggaW4g
c3luYwppbiB0aGlzIHJlZ2FyZC4KCkNoZWVycywKRnJhbmsKCl9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWIt
ZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnVi
LWRldmVsCg==
