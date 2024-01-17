Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CC533C47258
	for <grub-devel@archiver.kernel.org>; Wed, 17 Jan 2024 15:10:35 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rQ7Y1-0002O7-DW; Wed, 17 Jan 2024 10:09:45 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <pascal@plouf.fr.eu.org>)
 id 1rQ7Xw-0002NR-GR
 for grub-devel@gnu.org; Wed, 17 Jan 2024 10:09:40 -0500
Received: from bamako.nerim.net ([178.132.17.28])
 by eggs.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <pascal@plouf.fr.eu.org>) id 1rQ7Xu-0004pU-6P
 for grub-devel@gnu.org; Wed, 17 Jan 2024 10:09:39 -0500
Received: from localhost (localhost [127.0.0.1])
 by bamako.nerim.net (Postfix) with ESMTP id 42B0239DD93
 for <grub-devel@gnu.org>; Wed, 17 Jan 2024 16:09:55 +0100 (CET)
X-Virus-Scanned: amavisd-new at nerim.net
Received: from bamako.nerim.net ([127.0.0.1])
 by localhost (bamako.nerim.net [127.0.0.1]) (amavisd-new, port 10024)
 with ESMTP id q4xUsKxzwfWy for <grub-devel@gnu.org>;
 Wed, 17 Jan 2024 16:08:39 +0100 (CET)
Received: from [192.168.0.252] (plouf.fr.eu.org [213.41.155.166])
 by bamako.nerim.net (Postfix) with ESMTPS id DD00B39DD8F
 for <grub-devel@gnu.org>; Wed, 17 Jan 2024 16:08:38 +0100 (CET)
Message-ID: <160a8964-9c8f-4574-a153-82961f600706@plouf.fr.eu.org>
Date: Wed, 17 Jan 2024 16:08:17 +0100
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH] util/grub.d/30_os-prober.in: Conditionally show or hide
 chain and efi menu entries
Content-Language: en-US
To: grub-devel@gnu.org
References: <0bfa8061-1bae-4c30-a746-333919629228@plouf.fr.eu.org>
 <CAEaD8JPkP8OsOKM2-rB5G+Uq0fEFLRr_JvLOn=NXLXc6Ya+dug@mail.gmail.com>
From: Pascal Hambourg <pascal@plouf.fr.eu.org>
Organization: Plouf !
In-Reply-To: <CAEaD8JPkP8OsOKM2-rB5G+Uq0fEFLRr_JvLOn=NXLXc6Ya+dug@mail.gmail.com>
Received-SPF: pass client-ip=178.132.17.28;
 envelope-from=pascal@plouf.fr.eu.org; helo=bamako.nerim.net
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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

T24gMTcvMDEvMjAyNCBhdCAwNDoxNSwgVmxhZGltaXIgJ3BoY29kZXInIFNlcmJpbmVua28gd3Jv
dGU6Cj4+ICAgICAgICAgICAgb25zdHI9IiQoZ2V0dGV4dF9wcmludGYgIihvbiAlcykiICIke0RF
VklDRX0iKSIKPj4gICAgICAgICAgY2F0IDw8IEVPRgo+PiAraWYgWyAiXCRncnViX3BsYXRmb3Jt
IiAhPSAiZWZpIiBdOyB0aGVuCj4gCj4gVGhpcyBpcyBub3QgdGhlIHJpZ2h0IGNoZWNrLiBPbmx5
ICJwYyIgcGxhdGZvcm0gc3VwcG9ydHMgY2hhaW5sb2FkaW4KPiBib290IHNlY3Rvci4gQWxsIG90
aGVyOiBjb3JlYm9vdCwgcWVtdSwgZW11LCBpZWVlMTI3NSwgeGVuIGFuZAo+IG5vbi14ODYuIFRo
ZSBvbmx5IG9uZSB3aGljaCBtaWdodCBpcyB4ZW5fcHZoIGJ1dCB0aGlzIG5lZWRzIHRvIGJlCj4g
Y2hlY2tlZAoKSSBleHBlY3Qgb3MtcHJvYmVyIHRvIHJlcG9ydCBib290IHR5cGUgImNoYWluIiBv
bmx5IG9uIHBsYXRmb3JtcyB3aGljaCAKc3VwcG9ydCBjaGFpbmxvYWRpbmcuIElzbid0IGl0IGVu
b3VnaCA/IFRoZSBnb2FsIGlzIHRvIGhpZGUgImNoYWluIiBtZW51IAplbnRyaWVzIHdoZW4gYm9v
dGluZyBpbiBFRkkgbW9kZSwgbm8gbW9yZS4KCl9fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxAZ251
Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVsCg==
