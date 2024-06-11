Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id E6625C27C75
	for <grub-devel@archiver.kernel.org>; Tue, 11 Jun 2024 18:35:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1sH6Kp-0003B4-RB; Tue, 11 Jun 2024 14:35:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sH6Kp-0003Am-3P
 for grub-devel@gnu.org; Tue, 11 Jun 2024 14:35:07 -0400
Received: from mout.gmx.net ([212.227.17.20])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <scdbackup@gmx.net>) id 1sH6Km-0004A2-VH
 for grub-devel@gnu.org; Tue, 11 Jun 2024 14:35:06 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.net;
 s=s31663417; t=1718130893; x=1718735693; i=scdbackup@gmx.net;
 bh=+q7OqE+RVZ9ZEk1GqcLxu5yezDPEAsidX4QZdwq8uqw=;
 h=X-UI-Sender-Class:Date:From:To:Subject:Content-Type:
 Content-Transfer-Encoding:Cc:References:In-Reply-To:Message-Id:cc:
 content-transfer-encoding:content-type:date:from:message-id:
 mime-version:reply-to:subject:to;
 b=Vlyo6c2bQ/s/TqGj3rxRBpidujV6lm4rFQtJdi9n9JMNq88vK/PYjJWhu7T0MT9g
 eWSDp+hIFjZ6SdtxoG5OhF6fToFjWuoUae3yHH6TDOd8sNLqmDuyPUptwFmADljS/
 VZ4SEeA3/7+t4gjjelFTAa1B3FUXD8FCLliWsBzG8f3HTecXIxmnJKlCpYSZJctUg
 hn0VhroGI/3tfdvALjvVxQprtQbQT0z9NrkNaiuu1PdIjTITwoQWcFTXlinXGoqwP
 HHbvuA23JpqyDDqWRtt2uuFeI1zEQP3ZLeuTcjpq0FrC9b9jgNLtUqod/rzqqQZb9
 TMb+h0T6Ca3sfN1p3g==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from scdbackup.webframe.org ([84.179.232.55]) by mail.gmx.net
 (mrgmx105 [212.227.17.168]) with ESMTPSA (Nemesis) id
 1Mjj87-1sg11q0xa7-00f2Ai; Tue, 11 Jun 2024 20:34:53 +0200
Date: Tue, 11 Jun 2024 20:35:20 +0200
To: grub-devel@gnu.org
Subject: Re: [PATCH] util/grub-mkrescue: use capitalised paths for removable
 EFI images
References: <cec6a1bd5304062a2ca4a288b07e02da@aosc.io>
In-Reply-To: <cec6a1bd5304062a2ca4a288b07e02da@aosc.io>
Message-Id: <5023315470804520899@scdbackup.webframe.org>
X-Provags-ID: V03:K1:Y19WwHBWdtBsVLDWYSUx/0EVg50mkdVpAET0uB2MjeVxWlaSXEG
 DHB7QSrDl2O+iiCKvIwDIZ1ug+bKCmpClXtkNw9zr0l/IcNYK0DLQcFMaST9tkSrvIUymmY
 kssPRsfzZNrgREiXlngsmX+hwCHHbboxCPskuf/cEpNXzzwQcBypo3dGhqg90EIHJ9yGw9f
 395Z6+KHXtrE79aRIgPpA==
UI-OutboundReport: notjunk:1;M01:P0:UJl7a0Q8L3w=;/uKZe404lOpCPY7dJvBcuWehPw4
 CzHfGQiUfNz2T4PfYQeHCFlRvtKA/PY404YKhiUUdzz350NlsGn2OFnb5+a9eXvSHpW1gbONi
 kyFPncqA8/NV4zHtW3gghDKehMT0m56b+M7pUB/abmPEc80eKCG1x8NXTzmxtBtOln/7jyUPX
 LDlY6RpMGaEaiuhQE3zpDXKTtzfMMHeujy7EHvy5T6xMNwLiLbYzjC5Ex4lYd+ou+Mb//5FqD
 9P0A9ga8jORdSoV9vF1NywT3B1pZBXu9jH/Ghlb4YYyDdTiftfa4DoaNtp8mV2uf59imnhFJq
 Xf+ogz2Wv4n3dEg75csCtyC7RKdrfbr75U9kWWacqFvPZlyTIWZ5/FsSJsdnBDd2RubmLF9ce
 9gMHVew+1c19p04t+bW8sOSajtedTrkZ3W27ibrjY6YyfIPuKoBe40GH1euuTrkzh64GZ28wd
 v/RAUgl1ZqvQ6nbQyOxOv7LySE+wmg+Ob7Fh3j8NhIQUtnzE0pydoyDQ/PW3T0aG60+HZ2GZU
 +RKcEeR+5pasZRmQ3Qsaj8UCqfZdEOr3fAeiCsJstWgkb/aUo1NFSg6g1nMEhn3i7azSfF3Mr
 P522fGhcQtkD0ccAUZZV7UFfTs7xUsztTrjNg3TIpO5wccB2MjM+BOD7hjQPytTztvynaguGK
 V5IS6zE6wqgLbCRMS4OMgImrQZ36QAewmN6p4pKk7H7+64cJ9qkZLP1a77vBadNeMIUoEO1CF
 SuECq0gUXwyhO7SvXe3xnNeqPR5rkZUYmJvj8c+GDwJR8WYArIPRcHfonzHZEtAQaQ3doItAr
 VWuFqhLMEQ3/tkegkHy/MWclYBc49ggj51cwcgdZo2ohjUUoMFsclX7huP1k07EPC9rUno+IO
 h2Xii+D8gvxEr0jgnzY9jyBUZHNa87K3Yh68=
Received-SPF: pass client-ip=212.227.17.20; envelope-from=scdbackup@gmx.net;
 helo=mout.gmx.net
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
Cc: Thomas Schmitt <scdbackup@gmx.net>, jeffbai@aosc.io
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

SGksCgpNaW5nY29uZyBCYWkgd3JvdGU6Cj4gV2hpbGUgRkFUIDwgMzIgZmlsZXN5c3RlbXMgYXJl
IG5vdCBjYXNlIHNlbnNpdGl2ZSAod2hpY2ggZ3J1Yi1ta3Jlc2N1ZQo+IGNyZWF0ZXMKPiBhcyBh
IEZBVDEyIGltYWdlIHZpYSBtZm9ybWF0IHdpdGggYSBzaXplIG9mIDIuODhNaUIpLCBpdCBzZWVt
cyB0aGF0Cj4gc29tZSBvZiBMb29uZ3NvbidzIExvb25nQXJjaC1iYXNlZCBmaXJtd2FyZSAobmFt
ZWx5IHRob3NlIGZvdW5kIG9uIHRoZWlyCj4gbGF0ZXN0IFhBNjEyMDAgYm9hcmRzKSBzZWVtcyB0
byB0cmVhdCB0aGlzIGZpbGUgc3lzdGVtIGFzCj4gY2FzZS1zZW5zaXRpdmUuCj4gWy4uLl0KPiAg
ICAgICAgIGlmIChzb3VyY2VfZGlyc1tHUlVCX0lOU1RBTExfUExBVEZPUk1fSTM4Nl9FRkldCj4g
ICAgICAgICAgIHx8IHNvdXJjZV9kaXJzW0dSVUJfSU5TVEFMTF9QTEFURk9STV9YODZfNjRfRUZJ
XSkKPiAtICAgICAgIGltZ19tYWMgPSBncnViX3V0aWxfcGF0aF9jb25jYXQgKDIsIGNvcmVfc2Vy
dmljZXMsICJib290LmVmaSIpOwo+ICsgICAgICAgaW1nX21hYyA9IGdydWJfdXRpbF9wYXRoX2Nv
bmNhdCAoMiwgY29yZV9zZXJ2aWNlcywgIkJPT1QuRUZJIik7Cj4KPiAgICAgICAgIGlmIChzb3Vy
Y2VfZGlyc1tHUlVCX0lOU1RBTExfUExBVEZPUk1fSTM4Nl9FRkldCj4gICAgICAgICAgICYmIHNv
dXJjZV9kaXJzW0dSVUJfSU5TVEFMTF9QTEFURk9STV9YODZfNjRfRUZJXSkKCkkgdGhpbmsgdGhh
dCB0aGlzIG5hbWUgZG9lcyBub3QgZW5kIHVwIGluIGEgRkFUIGZpbGVzeXN0ZW0gYnV0IHJhdGhl
cgppbiBIRlMrLCB3aGVyZSBpdCBnZXRzIGJsZXNzZWQuIChJdCBhbHNvIGVuZHMgdXAgaW4gSVNP
IDk2NjAuKQoKNzA3OiAgICAgICBjb3JlX3NlcnZpY2VzID0gZ3J1Yl91dGlsX3BhdGhfY29uY2F0
ICg0LCBpc285NjYwX2RpciwgIlN5c3RlbSIsICJMaWJyYXJ5IiwgIkNvcmVTZXJ2aWNlcyIpOwoK
NzUzOiAgICAgICAgICAgICAgeG9ycmlzb19wdXNoICgiLWhmcy1ibGVzcy1ieSIpOwo3NTQ6ICAg
ICAgICAgICAgICB4b3JyaXNvX3B1c2ggKCJpIik7Cjc1NTogICAgICAgICAgICAgIHhvcnJpc29f
cHVzaCAoIi9TeXN0ZW0vTGlicmFyeS9Db3JlU2VydmljZXMvYm9vdC5lZmkiKTsKClRoaXMgeG9y
cmlzb2ZzIG9wdGlvbiB3b3VsZCBub3QgcmVhY2ggYSBmaWxlIGluIHRoZSBFRkkgYm9vdCBpbWFn
ZS4KCgpIYXZlIGEgbmljZSBkYXkgOikKClRob21hcwoKCl9fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2
ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRl
dmVsCg==
