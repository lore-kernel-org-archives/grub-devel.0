Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B8364CF3199
	for <grub-devel@archiver.kernel.org>; Wed,  2 Oct 2024 07:08:42 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1svtT6-0006hc-Fc; Wed, 02 Oct 2024 03:08:16 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1svtT4-0006ga-VI
 for grub-devel@gnu.org; Wed, 02 Oct 2024 03:08:15 -0400
Received: from mout.gmx.net ([212.227.17.22])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1svtSz-0004ow-Ee
 for grub-devel@gnu.org; Wed, 02 Oct 2024 03:08:11 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1727852885; x=1728457685; i=scdbackup@gmx.net;
 bh=215FjWlCbwHHjHvAAbhGHBPgaoyMmByA9QJcWj8Hjn4=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=MUqryVPRYqqsBWy6sfC7yrlmJQH9I4CpL5/SdXGOTyXn99PItUO4e7sHVsMFsi8O
 9m9ijZNtGg3iSr3n9AHqS7xc50MzV4rT1O16pRJFZYaVVrRwo0HRDW7hw//+HOJ8Z
 WjDlkg6UezJjLtk1d91KljEf/X15pPcu44RgmQozl16SjK+8lexlGaZD1oE/wuTm0
 xuNR44hBBbx2jUsfM1tNOTddYUOWa33xjeEDO5lZUGEVs8MDWxoPs5+wqb9jcz4Js
 KA9WeC9cltWOV2E3YmBIoQOCcr8mmq1NFBh6r782YKbLHfDG1KwvnYOt/aPHOFfRi
 FWU1zzmEYbEfLgkS6w==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.239.3]) by mail.gmx.net
 (mrgmx104 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1N2mBQ-1rslpZ0pwK-018Bko; Wed, 02 Oct 2024 09:08:05 +0200
Date: Wed, 02 Oct 2024 09:08:23 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH 0/4] Various test fixes proposed by Thomas Schmitt
References: <20240930224943.77cad5a9@crass-HP-ZBook-15-G2>
In-Reply-To: <20240930224943.77cad5a9@crass-HP-ZBook-15-G2>
Message-Id: <9642307878491492323@scdbackup.webframe.org>
X-Provags-ID: V03:K1:udfz49mklkYn8A0JXQXXRz+7i1+TYSlvyHhDfse5gAcnDD6kDfc
 R5l7e6FMRsFa4sF3nFiXUxnkh2L0X3YR4yDtNalZ+CsTgQCkeinj5mazJ3qHq1qpoFx9oro
 6VV/5qqAmERHYeBRJrVPp4VGZeKC08K62KkiDhYjdcTd8gCqYRcYTOrB+2qzzf3yzXBbYcU
 FqG4egO/1/H6No/0HHPxQ==
UI-OutboundReport: notjunk:1;M01:P0:zX/WUUSC5VU=;2DlpWo9vAxKw7lhY5GeDzp3Ah5Q
 e40jncLbNVisKFr9PhfT34orZ1z961mNFTISJydPw8V5cKAl+yUGD9N6VXeTYWCtpwXjMtdjw
 86g4uenthgk0tBF3XQJutA84VEHiAX6l2YeTpiTyUoEWvKwHYFEpYht1SIyiboyTTiR4ay2ib
 GVLaQViYNOQQZ0yQQM/Fwc8/G4TXIynIizYwOiGaAK+QMHCBbpll/M48A1Hhbza5SnvsnmgNj
 GmASsJnY/QxzP2EHMrA2oqqeVCLGfgTkIj+/N2MXX6I+y+pzwDT+PCf/FdmJgsAdKvYQl9fW6
 fmCNPAC+/UnnnNb235u16MhF1Q2lIRLsCQsMKCl33216pG1pza/rQEO+PFhhAkVfBdwAl+RNV
 N9KFahM8qBKrM73eAZ9EOl1QlbHJSEpF5oJOKKm4C+crQhseWTM0PDfeqB/qu2JH6YSfgKvHz
 eNK4mMpjUiBEdioMTl31BFnV9UUDHos20QzQpgSBevsOK4rbys/KD6vtnJCFc7zAQm4JTILVD
 4J0183+k3NKql1V8Z8Tdc6lsrPK5p71xt+6SohNCMYYf9PwVRWkRN6b8bQvdVcZvnNEWvdWel
 IqTSIOg0FCfL9MnSJCr+YN3gJjY/+z/kC1msolZsTGYtQwseXbLmORsv7m1el3//j5rvF1O/I
 4TOHKlm94hnjxfV06ggMucNMgpyP+cH32fDi3KNBS/bAQ6TSFbYYfCzMHbwBtApNgRKhVtpb3
 JNZVCfN3gSPAs6KsegR4hlBJAfNKJdUnr22RMUkZU44x1SDfO0ond6Uc7KJufNHwXrQ+WPvvU
 Dp2MjymU3MEaDVeJ07UJIqjMOh73LkDPe2afEgoMwSH2vsnuq0iAyXNd60uK9ekBqRPuOGEl9
 lnfrDRHckXIOKug==
Received-SPF: pass client-ip=212.227.17.22; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H2=-0.001,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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

SGksCgppIHdyb3RlOgo+ID4gQXNzdW1pbmcgdmFyaWFibGUgInhmYWlsIiBpcyBiZSBzZXQgdG8g
YSBub24tZW1wdHkgc3RyaW5nIGV4YWN0bHkgaWYKPiA+IGFyZ3VtZW50ICItLXhmYWlsIiBpcyBn
aXZlbiwgaSdkIHJlcGxhY2U6Cj4gPgo+ID4gICAgIGlmIFsgLXogIiRkZWJ1ZyIgXSAmJiBbICIk
e1JFVDotMX0iIC1lcSAwIF07IHRoZW4KPiA+ICAgICAgICAgcm0gLXJmICIkbHVrc3Rlc3RkaXIi
IHx8IDoKPiA+ICAgICBmaQoKR2xlbm4gV2FzaGJ1cm4gd3JvdGU6Cj4gUkVUIHNob3VsZCBuZXZl
ciBiZSB1bmRlZmluZWQgYmVjYXVzZSAkPyBhbHdheXMgaGFzIGEgbnVtZXJpY2FsIHZhbHVlLgo+
IEFuZCBpbiBteSBjaGFuZ2UgSSBkZWZhdWx0IHhmYWlsIHRvIDAuIFNvIEkgY2hhbmdlIHRoZSBp
ZiBzdGF0ZW1lbnQgdG86Cj4KPiAgaWYgWyAteiAiJGRlYnVnIiBdICYmIFsgIiRSRVQiIC1lcSAi
JHhmYWlsIiBdOyB0aGVuCj4KPiBUaGlzIGlzIGEgbG90IHNpbXBsZXIsIHRob3VnaCBwZXJoYXBz
IGEgdGFkIGxlc3MgY2xlYXIuIERvIHlvdSBzZWUgYQo+IHJlYXNvbiB3aHkgdGhpcyBpcyBsZXNz
IGRlc2lyYWJsZT8KCklmIGluZGVlZCBpbiBhIHN1Y2Nlc3NmdWwgLS14ZmFpbCB0ZXN0IFJFVCBt
dXN0IGhhdmUgdGhlIHZhbHVlIG9mICIkeGZhaWwiCihpIGd1ZXNzIDEpLCB0aGVuIGl0IGlzIGNv
bmNpc2UgYW5kIHN1ZmZpY2llbnQuCgpJZiBvdGhlciBub24temVybyB2YWx1ZXMgb2YgUkVUIGFy
ZSBhY2NlcHRhYmxlIGFzIGluZGljYXRpb24gb2YgYW4KaW50ZW5kZWQgZmFpbHVyZSB0aGVuIHlv
dXIgcHJvcG9zYWwgaXMgdG9vIHNwYXJzZS4KSW4gdGhpcyBjYXNlIGkgd291bGQgcHJvcG9zZSB0
byBmbGF0bHkgZW51bWVyYXRlIHRoZSB0d28gY2FzZXMgd2hpY2ggc2hhbGwKbGVhZCB0byByZW1v
dmFsIG9mIHRoZSB0ZXN0IGRhdGE6CgogICAgaWYgWyAteiAiJGRlYnVnIiBdICYmIFsgIiR4ZmFp
bCIgLWVxIDEgXSAmJiBbICIkUkVUIiAtbmUgMCBdOyB0aGVuCiAgICAgICAgcm0gLXJmICIkbHVr
c3Rlc3RkaXIiIHx8IDoKICAgIGVsaWYgWyAteiAiJGRlYnVnIiBdICYmIFsgIiR4ZmFpbCIgLWVx
IDAgXSAmJiBbICIkUkVUIiAtZXEgMCBdOyB0aGVuCiAgICAgICAgcm0gLXJmICIkbHVrc3Rlc3Rk
aXIiIHx8IDoKICAgIGZpCgoKSGF2ZSBhIG5pY2UgZGF5IDopCgpUaG9tYXMKCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
