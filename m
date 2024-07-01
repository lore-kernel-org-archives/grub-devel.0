Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 740EEC2BD09
	for <grub-devel@archiver.kernel.org>; Mon,  1 Jul 2024 15:38:34 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sOJ6P-0001Wj-03; Mon, 01 Jul 2024 11:38:01 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOJ6L-0001WK-RI
 for grub-devel@gnu.org; Mon, 01 Jul 2024 11:37:57 -0400
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sOJ6J-0003KG-Qe
 for grub-devel@gnu.org; Mon, 01 Jul 2024 11:37:57 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1719848273; x=1720453073; i=scdbackup@gmx.net;
 bh=WkyFiprneQgxFOlRKFFTxaO9hHk0MZDdVaNbg8JzPO4=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=FwbvSj0pI4PohPTmYkTDbrdxIjmSGfGdcs9DslQX3MeUMoyTCxjw0rgpzakoR+X/
 nfia9T/xlT5eMRBRJZXRwuMw+cONJf2jxLqrleBS+s91QNTmG5txQl9FfsRRrWR+T
 JO1wYiKUnTyyG4TrWNWwFlxDoiN9tm6t7MLOqNiHOaQMuCB5chDVmmwLopMaTxLa/
 7ZYjOFjSzHDxVSiFpqVLQlEfY3N1RaJuMXfEpuK4sJFsx1iElx57WDyWHCcguIVPX
 FlE0uEGNbwBduVyHL6w8Yd11kDuVyJt3SYJfva1PesFax3OAZ6nGNa7d08WKQL6EO
 G/0Fnit41ovxa+RsKg==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.161.246]) by mail.gmx.net
 (mrgmx104 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MirjY-1ruU7h136S-00hoGc for <grub-devel@gnu.org>; Mon, 01 Jul 2024 17:37:53
 +0200
Date: Mon, 01 Jul 2024 17:39:11 +0200
To: grub-devel@gnu.org
Subject: Re: How to test grub_iso9660_uuid from userland ?
References: <CAEaD8JOfVEtXB4nzp9yC7e=wqqFgYjY9kDjGCieXy2vvjAUmUg@mail.gmail.com>
In-Reply-To: <CAEaD8JOfVEtXB4nzp9yC7e=wqqFgYjY9kDjGCieXy2vvjAUmUg@mail.gmail.com>
Message-Id: <334304604835303244@scdbackup.webframe.org>
X-Provags-ID: V03:K1:pW5dQFLrLD1Vb7Nb9+oLp9+kv3GBHSxM1ukGecQZdPyivWUIhYV
 BWUPkZf04cqwNG7ossgBhIeMVmyYGJIN8xr5Sjp21tRjHoyNAuvTZpZF77A1Qa+sg8Z1LIY
 sdbUT1eUhlQMqKQQVUMbiq2U0HQcl4ImDcA2AjCa7hk6zvb4oKdX99yaKW93bwiuwrypcZY
 IlHdNyfuyYk4S7CNJ5tVg==
UI-OutboundReport: notjunk:1;M01:P0:+CORcp1bhPw=;EDT+cEsfri/3PFpzErZ030aqs1c
 N3oFpzJ/y1uc14m/3A7XvD6faCo3/C5w511CGvj7TjDy+sNfOcC5FwsBWea3qI3WLwLobcPGg
 XiWLX0/zuSfpHMvCjNLDUEC/rjk5ybDHrYo8+cucSQXi4uPCNhC08yynIiSJUKCFpDXiH/d2v
 ZeoAcGhPZqEdGjTiq7lq+ChWfETbqN0O46nRe9/4qdAGg190WOihSOmIWYIqNEk4jGkRi20Oo
 CnBbe6YPa7pDLicB9vxewQK58uMRho6HeiMRx1FcuqPDLpillM7WN7ch20hs4ukq3CyGBj+lp
 3Pk8aYHGPvatne5VKfQwqnC3HEF4lZjGxxCG4IsNdhAWFzevsaG0K/LXspsTPm0b8S636Ocwh
 EON81MnTq8h1+YD3SJB0jmb+v/Sj8aBcJf9F2Th4tD+5+dllZ1sDkfvRGqeE5raVld7LRH72D
 s3ve1jt6em1c9af9j80TE4+lsV/uBnIe1eiZ1gvG2NCORq8GOtGnYyGXp4I4piFBnFOMhmh0R
 OT0SAKRk4u7ma3Sseb8BGDbEC3gkYJV6J5dU25/MB+32czNmuiB0LFvWbzevyDXMOXfyGG5HE
 LzhZxDKGzcMb+JmdReA11aSXwl3cHe5ieT2ioWACMduzmAdwJYZUTBX82ZS6G+6XhkDjrcfwr
 I9M6vK6QIBH+n0SzyJK2QTeIV5R0vGDQQ51MVlV3/+FzIoEtg2ktVpQAbfon+g6jpAXB77UmQ
 tvh8a/iZoJZRTz3lIIJbVP5mBmx7u1uJYU3vYiRXcCHq07XuzhyGVWvHAevr7Gn2UIiwVPF8M
 C0Rh8bcKvMZFNlWt0vgJIpKPxtKnG3/9OojJiFdLJy0Rx1k2G57IyyMLBTxTBjs/fv2/zSdrV
 Y2CW2s7gp8/ttSWxZB6vACIexvG93Qk9+Y+s=
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001, SPF_HELO_NONE=0.001,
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
From: Thomas Schmitt via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Thomas Schmitt <scdbackup@gmx.net>
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgp0aGUgcXVlc3Rpb24gaXMgbm93OgoKSXMgaXQgd29ydGggdG8gY29ycmVjdCBhbiBlcnJv
ciB0ZXh0IHdoaWNoIGkgY2Fubm90IGdldCB0byBzaG93IHVwID8KCgpWbGFkaW1pciAncGhjb2Rl
cicgU2VyYmluZW5rbyB3cm90ZToKPiBncnViLWZzdGVzdCBJTUFHRSBscyAtLSAtbAoKICAkIGd1
bnppcCA8dGVzdHMvaXNvOTY2MF9lYXJseV9jZS5pc28uZ3ogPi90bXAvaXNvOTY2MF9lYXJseV9j
ZS5pc28KICAkIC4vZ3J1Yi1mc3Rlc3QgL3RtcC9pc285NjYwX2Vhcmx5X2NlLmlzbyBscyAtLSAt
bAogIC4uLgogIERldmljZSBsb29wMDogRmlsZXN5c3RlbSB0eXBlIGlzbzk2NjAgLSBMYWJlbCBg
SVNPSU1BR0UnIC0KICBMYXN0IG1vZGlmaWNhdGlvbiB0aW1lIDIwMjMtMDMtMDQgMTY6Mjg6MzUg
U2F0dXJkYXksCiAgVVVJRCAyMDIzLTAzLTA0LTE2LTI4LTM1LTAwIC0gU2VjdG9yIHNpemUgNTEy
QiAtIFRvdGFsIHNpemUgNjhLaUIKICAuLi4KCk5vdyB6ZXJvaXppbmcgdGhlIG1vZGlmaWNhdGlv
biBkYXRlIChvZmZzZXQgODMwIGluIFBWRCBhdCBvZmZzZXQgMzI3NjgpOgoKICAkIGRkIGlmPS9k
ZXYvemVybyBvZj0vdG1wL2lzbzk2NjBfZWFybHlfY2UuaXNvIGNvbnY9bm90cnVuYyBicz0xIGNv
dW50PTE3IHNlZWs9MzM1OTgKCiAgJCAuL2dydWItZnN0ZXN0IC90bXAvaXNvOTY2MF9lYXJseV9j
ZS5pc28gbHMgLS0gLWwKICAuLi4KICBEZXZpY2UgbG9vcDA6IEZpbGVzeXN0ZW0gdHlwZSBpc285
NjYwIC0gTGFiZWwgYElTT0lNQUdFJyAtCiAgU2VjdG9yIHNpemUgNTEyQiAtIFRvdGFsIHNpemUg
NjhLaUIKICAuLi4KICAkCgpXZWxsLCBpdCBkaWQgbm90IGNyYXNoIGFuZCB0aGVyZSBpcyBubyBV
VUlELiBCdXQgaSBkb24ndCBzZWUgdGhlIGVycm9yCm1lc3NhZ2UgZWl0aGVyLgoKU3dpdGNoaW5n
IHRvIHRoZSBicmFuY2ggd2l0aCBteSBwcm9wb3NlZCBlcnJvciB0ZXh0IGltcHJvdmVtZW50cyBv
ZgpncnViLWZzdGVzdCAuLi4KU3RpbGwgbm90aGluZyB0byBzZWUuIE9idmlvdXNseSBncnViX2Vy
cm5vIGlzIG5vdCBzZXQgYWZ0ZXIgZnVuY3Rpb24KZXhlY3V0ZV9jb21tYW5kIG9mIGdydWItZnN0
ZXN0LmMuCgpJIGNoZWNrZWQgdGhhdCBhIGJhZCBJU08gc3RpbGwgY2F1c2VzIGEgdmlzaWJsZSBl
cnJvciBtZXNzYWdlCgogICQgL2dydWItZnN0ZXN0IC90bXAvaXNvOTY2MF9jZV9sb29wMi5pc28g
bHMgLyAtLSAtbAogIGxzIDogR1JVQiBlcnJvciA5IHdpdGggbWVzc2FnZSAnc3VzcGVjdGluZyBl
bmRsZXNzIENFIGxvb3AnCiAgLi9ncnViLWZzdGVzdDogZXJyb3I6IGVuY291bnRlcmVkIDEgZXJy
b3IgZHVyaW5nIGNvbW1hbmQgZXhlY3V0aW9uLgogICQKCkkgYWxzbyB6ZXJvaXplZCBjcmVhdGlv
biBkYXRlIGF0IG9mZnNldCAzMjc2OCs4MTMgb2YgdGhlIG9yaWdpbmFsIElTTyBhbmQKdmVyaWZp
ZWQgdGhhdCBncnViLWZzdGVzdCBzdGlsbCBzaG93cyBhbiBVVUlELgpTbyB0aGUgb25seSB0aGlu
ZyBpIGNvdWxkIHByb3ZlIGJ5IG15IHRlc3QgcnVuIGlzIHRoYXQgaW5kZWVkIEdSVUIgZGVwZW5k
cwpvbiBJU08gOTY2MCBtb2RpZmljYXRpb24gdGltZSBmb3IgaXRzIFVVSUQgcHJvZHVjdGlvbi4K
CkkgZmFpbGVkIHRvIGhhY2sgdGhlIGZ1bmN0aW9uIGdydWJfZXJyb3IgaW4gZ3J1Yi1jb3JlL2tl
cm4vZXJyLmMgc28gdGhhdAppdCBzaG93cyBncnViX2Vycm1zZyB0byBtZS4gTmVpdGhlciBmcHJp
bnRmKDMpIG5vciB3cml0ZSgyKSBzZWVtIGluIHJlYWNoLgpUaGUgYXR0ZW1wdCB0byAjaW5jbHVk
ZSAvdXNyL2luY2x1ZGUvc3RkaW8uaCBvciAvdXNyL2luY2x1ZGUvdW5pc3RkLmgKZmFpbHMgd2l0
aCBub3QgZm91bmQgc3ViLWhlYWRlciBmaWxlcy4KCgpIYXZlIGEgbmljZSBkYXkgOikKClRob21h
cwoKCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWIt
ZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5v
cmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
