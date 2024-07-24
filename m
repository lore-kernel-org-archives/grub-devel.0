Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id F281AC3DA61
	for <grub-devel@archiver.kernel.org>; Wed, 24 Jul 2024 10:33:31 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sWZIy-0004w9-Dl; Wed, 24 Jul 2024 06:33:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sWZIl-0004vE-Tw
 for grub-devel@gnu.org; Wed, 24 Jul 2024 06:33:00 -0400
Received: from mout.gmx.net ([212.227.17.21])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sWZIi-0008JE-0k
 for grub-devel@gnu.org; Wed, 24 Jul 2024 06:32:54 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1721817163; x=1722421963; i=scdbackup@gmx.net;
 bh=W+Amy31Ad9Hcr+Jk/Y44+dfw75LtTF0xgofFU+YMfKo=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:Cc:
 Message-Id:cc:content-transfer-encoding:content-type:date:from:
 message-id:mime-version:reply-to:subject:to;
 b=LQ9w+VeIw3ntmHT+CwpItSRWxd5wAh0maar4xe3An5TTujcLbX+/nrGk0cND9gEc
 uyQAV5lHnUaIJKG4d/a7VEB16X7axerhyQxPwOt7lHgTV8r7BKjPgegjkwtyqgZ5P
 AXolVdF4NqRdRzXasB4Vn9+QioYAl2XTE4ChkFJk1i4iyvRp/cQlyYNIB9onApmW3
 U1TMzeSp+PiDTlopB03qF4RpKXe941Rr8Rr+c5U+r0aehpd6/F7LMWZLMNTZJgc2I
 z6e0tsCpuGk0PF4SVqnsOwxcsrvo/e6UGV/PnUOJf86Jd53HJ3zybqmDLlCOY+Jtf
 zaopPUUTq3RcOaD4Dw==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([91.8.161.246]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1MaJ3t-1sl61W2fWX-00Nv9j; Wed, 24 Jul 2024 12:32:43 +0200
Date: Wed, 24 Jul 2024 12:31:34 +0200
To: grub-devel@gnu.org
Subject: make check as superuser leaves empty directories in /-directory
Message-Id: <1301302379834618572@scdbackup.webframe.org>
X-Provags-ID: V03:K1:DtEbtTswyfL4k5MvqQKWl+zhPQfnHjjQnCakqcQBvIG6PKyorZl
 kFvxHerucOIkncZPxlQypDXEhNbtgE9b6G4VGcxvd9tN7XDJoFdUSBlMpG5cIzt383uAtbB
 bdSh4RfsiUNcI9t9bq3qL9RJQv+G8BrELnytFvwf0JwE38nXPmVhnF5InSe0QrKwfD8EYVW
 rto1JeMbbsYtFsffPa/pw==
UI-OutboundReport: notjunk:1;M01:P0:k6f7yXrRIkM=;UVPtXGd2fsOalyw5vGCe1BBTMng
 KhPCSXoY9I8vWMKa924OamzLRKz9M4ugZKePu/8TmGfO4brhwDyfiY28e4vEpuH0+zuJ1ymwY
 OQ44ptI+uL8sWACvZBTtFzln3dwiVxNS7F2N+cV1xRlO3EEkyLMiQB64QdVdB+PjAOKvKYKGI
 jVJ9+GLGN/n6jXzmvUlzf/8Jg7rqdRWutvgnrNqKZADjae8+vJvX+z4QQ6thxYBRYtgkKpjfM
 2QPvMee+dwikhd7OROZ6/kXaXHBFKx83hwlNM1MaTUhFZRA3Ni8ztHhIE4oL7nmT0HkLH0ZdF
 ll4ccMvv/xEQxM1j2GkdMXTJOn/UEn9tm+3YeJqJiRLsBm/GJIZfot2GzUW4wnDNgVQGGvQNG
 2sFQLJ82G6qjiZoycZznqiOPaKJ5ZtrAJa2H/5pQZjOI5TOAYb3H5qaFiNPToAk7gg6+bMzs+
 OWzOu7lcYf7lJlk3X5XQcI4sC6B3knJHZhtKx+KT81U5jNWr5LhyyXAQQUDF/B9gb50FnF8d+
 18uhjC0JfE51u4pfV+dxRZvMpQDMpYiH/iHaCYWTwuzU//gcrD1hP2k5C963oQXqm9UgK3Ufa
 GJ2SzGEajk45A+vsCvwoMErrqxuJMJ5f3F5ZwvL3cR2PTjCwz01LidedPc3ZVsrcr4a5ZYEVV
 XGVmiznXKFKhhsxQQAS0fpUihZetaXeZGzTqU2eoRHRmbsEbIFLNo93ZxbILWCzFuNv350S1g
 FRPrK6CdF/TVeIinW5s/r4YXb9DvQgQoZMmrW8RSj5qILWubjNQmrCpRwN2kePpD0MtTN07eT
 HIk6SenY4+tY55Bhuof98vOWQ5+HqZ/eF4Kuvj9Q8iegVBmNWQaJW6E7Bt7wm71AHNqODhQaF
 2nY57Tr5308PzuA==
Received-SPF: pass client-ip=212.227.17.21; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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

SGksCgppIGZpbmQgaW4gdGhlIHJvb3QgZGlyZWN0b3J5IG9mIG15IHN5c3RlbSBhIGxvdCBvZiBl
bXB0eSBkaXJlY3RvcmllcwpsaWtlCiAgLzE2NzgxMTQzMzEuTFVLUzFfdGVzdF93aXRoX3R3b2Zp
c2hfY2lwaGVyCiAgLzE2NzgxMTQzMzMuTFVLUzFfdGVzdF9rZXlfZmlsZV9zdXBwb3J0CgpJIGJl
bGlldmUgdGhleSBjb21lIGZyb20KICB0ZXN0cy9ncnViX2NtZF9jcnlwdG9tb3VudC5pbgp3aGVy
ZSBpIHJlYWQKCiAgZXZhbCB0ZXN0Y2FzZSAiJ0xVS1MxIHRlc3Qgd2l0aCB0d29maXNoIGNpcGhl
cjonIiBcCiAgICBAYnVpbGRkaXJAL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIgLS1sdWtzPTEgJENP
TU1PTl9PUFRTIFwKICAgICAgICAiLS1jcy1vcHRzPSctLWNpcGhlciB0d29maXNoLXh0cy1wbGFp
bjY0JyIKCiAgZXZhbCB0ZXN0Y2FzZSAiJ0xVS1MxIHRlc3Qga2V5IGZpbGUgc3VwcG9ydDonIiBc
CiAgICBAYnVpbGRkaXJAL2dydWItc2hlbGwtbHVrcy10ZXN0ZXIgLS1sdWtzPTEgJENPTU1PTl9P
UFRTIFwKICAgICAgICAtLWtleWZpbGUKCkluIHRoZSBmdW5jdGlvbiBfdGVzdGNhc2UoKSBvZiB0
aGF0IGZpbGUgaSBzZWUKCiAgbWtkaXIgLXAgIiRUTVBESVIiCgpidXQgdGhlIHdob2xlIGZpbGUg
Y29udGFpbnMgbm8gcm1kaXIgY29tbWFuZC4KVGhlIHBhdGggIiRUTVBESVIiIGlzIGNvbXBvc2Vk
IGJ5CiAgIyBDcmVhdGUgYSBzdWJkaXIgaW4gVE1QRElSIGZvciBlYWNoIHRlc3RjYXNlCiAgX1RN
UERJUj0kVE1QRElSCiAgVE1QRElSPSRUTVBESVIvYGVjaG8gLW4gIiQoZGF0ZSArJXMpLiRMT0dQ
UkVGSVgiIHwgc2VkIC1lICdzLFsgL10sXyxnJyAtZSAncyw6JCwsZydgCgoKU28gIiRUTVBESVIi
IHdvdWxkIGluaXRpYWxseSBoYXZlIGJlZW4gZW1wdHkuIEkgd29uZGVyIHdoeS4KCkkgZmFpbCB0
byBzZWUgd2hhdCBlbHNlIGJ1dCBta2RpciBpcyBkb25lIHRvICIkVE1QRElSIi4gU28gaSBjYW5u
b3QgdGVsbAp3aGVuIGl0IGNhbiBiZSByZW1vdmVkLgoKCiJnaXQgYmxhbWUiIHBvaW50cyB0byBj
b21taXQgYTdiNTQwZTYgYnkgR2xlbm4gV2FzaGJ1cm4uIChDYydlZCkKVGhlIGxhdGVyIGNvbW1p
dCA1NmIzNjdkIGJ5IEdsZW5uIFdhc2hidXJuIGlzIG9sZCBlbm91Z2ggdG8gaGF2ZSBiZWVuIGlu
CmVmZmVjdCB3aGVuIGkgZmlyc3QgcmFuICJtYWtlIGNoZWNrIiBhcyBzdXBlcnVzZXIuCgpDb21t
aXQgNWEzMTFkMCBieSBHYXJ5IExpbiBpcyB0b28geW91bmcgZm9yIGhhdmluZyBjYXVzZWQgbXkg
b2xkZXN0Ci9MVUtTKiBkaXJlY3Rvcmllcy4KCi0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0t
LS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0tLS0KV2h5IGkgdGhpbmsgR1JV
QiAibWFrZSBjaGVjayIgYXMgc3VwZXJ1c2VyIGlzIHRvIGJsYW1lOgoKVGhlIHRpbWVzdGFtcHMg
b2YgdGhlIGRpcmVjdG9yaWVzIGNvcnJlbGF0ZSB3aXRoIG15IG1lbW9yeSBvZiB3aGVuIGkgcmFu
CiJtYWtlIGNoZWNrIiBhcyBzdXBlcnVzZXIgdG8gY2hlY2sgdGhlIGltcGFjdCBvZiBteSBwcm9w
b3NlZCBwYXRjaDoKCiAgaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRl
dmVsLzIwMjQtMDYvbXNnMDAxOTcuaHRtbAogICJbUEFUQ0ggMC8yXSBncnViLWZzdGVzdDogU2hv
dyBlcnJvciBtZXNzYWdlIGlmIGNvbW1hbmQgY2F1c2VzCiAgIGdydWJfZXJybm8iCiAgKFRoZSBm
aXJzdCBwYXJhZ3JhcGggb2YgdGhlIGNvdmVyIGxldHRlciBpcyBpbgogICAgaHR0cHM6Ly9saXN0
cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnViLWRldmVsLzIwMjQtMDYvbXNnMDAyMDEuaHRtbAog
ICkKCkkgcmFuICJtYWtlIGNoZWNrIiBhcyBzdXBlcnVzZXIgbGFzdCB5ZWFyIHdpdGggRGViaWFu
IDExIGFuZCB0aGlzIHllYXIKd2l0aCBEZWJpYW4gMTIuIEJvdGggb2NjYXNpb25zIG9idmlvdXNs
eSBsZWZ0IHRoZWlyIC8qLkxVS1MqIGRpcmVjdG9yaWVzLgoKQSBnb29nbGUgc2VhcmNoIHdpdGgg
IkxVS1MxX3Rlc3RfZGV0YWNoZWRfaGVhZGVyX3N1cHBvcnQiIGxlYWRzCnRvIGFuIGVhcmxpZXIg
cGF0Y2ggcHJvcG9zYWwgYnkgR2xlbm4gV2FzaGJ1cm4gb2YgMjAyMDoKICBodHRwczovL3d3dy5t
YWlsLWFyY2hpdmUuY29tL2dydWItZGV2ZWxAZ251Lm9yZy9tc2czMDYxMy5odG1sCgoKSGF2ZSBh
IG5pY2UgZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApHcnViLWRldmVsQGdudS5vcmcK
aHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8vZ3J1Yi1kZXZlbAo=
