Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 7741FCFA74A
	for <grub-devel@archiver.kernel.org>; Fri,  4 Oct 2024 06:22:05 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1swbhF-00087J-KO; Fri, 04 Oct 2024 02:21:49 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1swbhD-00086r-4r
 for grub-devel@gnu.org; Fri, 04 Oct 2024 02:21:47 -0400
Received: from mail-wr1-x42a.google.com ([2a00:1450:4864:20::42a])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1swbhB-00083t-0a
 for grub-devel@gnu.org; Fri, 04 Oct 2024 02:21:46 -0400
Received: by mail-wr1-x42a.google.com with SMTP id
 ffacd0b85a97d-37cdac05af9so1678780f8f.0
 for <grub-devel@gnu.org>; Thu, 03 Oct 2024 23:21:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1728022902; x=1728627702; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=hMubBT0hTR5ybTlhKGm2aDEwBOKQJE6n5IoTsEyIEME=;
 b=VBJR5rxh3pawr9mmp9qGpAafdjW5l9Dei7NTVWTNpytffQv8GfX2xzkEcqTze4EMvy
 JMWATNcAN6tX9L54eVWPWqyPZo5J+tVtAFCuyG83It8LHtDiT9OttNqVWHrj2cmX1/CC
 8SoDMbuET4xKYAGaz2ZxmK4g6ui66/ANlGV4vl8hZ3kkQxG6BGe0d5PzJ3scZgSuUrC+
 nNWpzTTecElF6HEvexG8c7xyOry+YpTAATK45M02JVNCdIwnMtsOQuLVcjblrx6GdZeT
 pSlEhJrKnTCKMZNXE25oqsNikm4+M7qM8jOcir+K3SHB5IhXTML2uD+FYf0QcW8+Q1Hm
 YlEQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728022902; x=1728627702;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=hMubBT0hTR5ybTlhKGm2aDEwBOKQJE6n5IoTsEyIEME=;
 b=sDHugcv1/MCRZtfO/tBan85qtQRgZt2iBXj7/NqNsivp7A40MOrH799hfzmxKd3EIg
 niVSGHcAQeoX0t05HuOqBH8EKhH7rQ6D2ZOF7easFpEGO5kfAg57gsh9YmZnHhzR3w3v
 LlONBfej5inls5ba2esVaI/rn8DPpdkfTtsd0D/9UiqAA82JSkOV788S8IerogymtYc0
 IUUDGEgCcmS33LAbOEeaTpUl1wo46jc0ysa6ZMG8NVrd5RM4WF337GBxUw/WcpQbFNBh
 sy1csPiPmV3qMEG6dNhaQsTcA4A+gKshCyzdHCfYFZk7eHB2idczcYE/79pEWBP+YJFf
 iwNQ==
X-Gm-Message-State: AOJu0YzMStGMLkKBnMlSceYbhdZAoZ9GpOvAAwVvkh7z8si6bsiXJDrW
 I8W2aPRMHUNSHglmJxIike73FA0V5LKRwnlRTH7tdBpYnBlm2p4iby1alPR132w=
X-Google-Smtp-Source: AGHT+IG7TKtdMtjAbXxuO3adTsmyzYdQStRgQYS032t+SK9gD0N/RPB5dCShwPkO7709+oCL7F41qQ==
X-Received: by 2002:a5d:67ce:0:b0:37c:d1ea:f1ce with SMTP id
 ffacd0b85a97d-37d0e75056fmr1422930f8f.25.1728022902496; 
 Thu, 03 Oct 2024 23:21:42 -0700 (PDT)
Received: from GaryLaptop (111-240-144-4.dynamic-ip.hinet.net. [111.240.144.4])
 by smtp.gmail.com with ESMTPSA id
 41be03b00d2f7-7e9dcb4d1desm1728310a12.65.2024.10.03.23.21.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 03 Oct 2024 23:21:42 -0700 (PDT)
Date: Fri, 4 Oct 2024 14:21:35 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v19 00/33] Automatic Disk Unlock with TPM2
Message-ID: <afwzooqkai2dhfnrg2bongx45az5lulxedkbnfixz4h47am267@i4b7gg5qav32>
References: <20240906091125.11570-1-glin@suse.com>
 <20241003155841.yrduydixi3j7gfpf@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20241003155841.yrduydixi3j7gfpf@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42a;
 envelope-from=glin@suse.com; helo=mail-wr1-x42a.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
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
From: Gary Lin via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBPY3QgMDMsIDIwMjQgYXQgMDU6NTg6NDFQTSArMDIwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgU2VwIDA2LCAyMDI0IGF0IDA1OjEwOjUyUE0gKzA4MDAsIEdhcnkgTGlu
IHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gR0lUIHJlcG8gZm9yIHYxOTogaHR0cHM6Ly9naXRo
dWIuY29tL2xjcC9ncnViMi90cmVlL3RwbTItdW5sb2NrLXYxOQo+ID4KPiA+IFRoaXMgcGF0Y2gg
c2VyaWVzIGlzIGJhc2VkIG9uICJBdXRvbWF0aWMgVFBNIERpc2sgVW5sb2NrIigqMSkgcG9zdGVk
IGJ5Cj4gPiBIZXJuYW4gR2F0dGEgdG8gaW50cm9kdWNlIHRoZSBrZXkgcHJvdGVjdG9yIGZyYW1l
d29yayBhbmQgVFBNMiBzdGFjawo+ID4gdG8gR1JVQjIsIGFuZCB0aGlzIGNvdWxkIGJlIGEgdXNl
ZnVsIGZlYXR1cmUgZm9yIHRoZSBzeXN0ZW1zIHRvCj4gPiBpbXBsZW1lbnQgZnVsbCBkaXNrIGVu
Y3J5cHRpb24uCj4gPgo+ID4gVG8gc3VwcG9ydCBUUE0gMi4wIEtleSBGaWxlIGZvcm1hdCgqMiks
IHBhdGNoIDF+Nyw5LTE2IGFyZSBncmFiYmVkIGZyb20KPiA+IERhbmllbCBBeHRlbnMncyAiYXBw
ZW5kZWQgc2lnbmF0dXJlIHNlY3VyZSBib290IHN1cHBvcnQiICgqMykgdG8gaW1wb3J0Cj4gPiBs
aWJ0YXNuMSBpbnRvIGdydWIyLiBCZXNpZGVzLCB0aGUgbGlidGFzbjEgdmVyc2lvbiBpcyB1cGdy
YWRlZCB0bwo+ID4gNC4xOS4wIGluc3RlYWQgb2YgNC4xNi4wIGluIHRoZSBvcmlnaW5hbCBwYXRj
aC4KPiAKPiBJIHRyaWVkIHRvIGJ1aWxkIHRoaXMgcGF0Y2ggc2V0IGFuZCBnb3QgdGhpcyBlcnJv
cnM6Cj4gCj4gICAuL2NvbmZpZ3VyZSAtLXRhcmdldD1pMzg2IC0td2l0aC1wbGF0Zm9ybT1wYyAu
Li4KPiAgIG1ha2UKPiAgIC4uLgo+ICAgdGVzdHMvYXNuMS90ZXN0cy9UZXN0X292ZXJmbG93LmM6
IEluIGZ1bmN0aW9uIOKAmHRlc3Rfb3ZlcmZsb3figJk6Cj4gICB0ZXN0cy9hc24xL3Rlc3RzL1Rl
c3Rfb3ZlcmZsb3cuYzo0ODo1MDogZXJyb3I6IGxlZnQgc2hpZnQgb2YgbmVnYXRpdmUgdmFsdWUg
Wy1XZXJyb3I9c2hpZnQtbmVnYXRpdmUtdmFsdWVdCj4gICAgICAgICAgdW5zaWduZWQgbG9uZyBu
dW0gPSAoKGxvbmcpIEdSVUJfVUlOVF9NQVgpIDw8IDI7Cj4gICAgICAgICAgICAgICAgICAgICAg
ICAgICAgICAgICAgICAgICAgICAgICAgICAgICAgIF5+Cj4gICBjYzE6IGFsbCB3YXJuaW5ncyBi
ZWluZyB0cmVhdGVkIGFzIGVycm9ycwo+IAo+IE1heSBJIGFzayB5b3UgdG8gdGVzdCAzMi1iaXQg
YnVpbGRzLCBlLmcuIGFzIGFib3ZlLCBiZWZvcmUgcG9zdGluZyBuZXh0Cj4gdmVyc2lvbnMgb2Yg
cGF0Y2hlcz8KPiAKU29ycnkgZm9yIHRoYXQuIFdpbGwgZG8gdGhlIDMyLWJpdCB0ZXN0IGJ1aWxk
IGZvciB0aGUgbmV4dCB2ZXJzaW9uLgoKPiBJIHdpbGwgc2VuZCBtb3JlIGNvbW1lbnRzIGluIHRo
ZSBmb2xsb3dpbmcgZGF5cy4gSSB3aWxsIGRyb3AgeW91IGEgbGluZQo+IHdoZW4geW91IGNhbiBy
ZXBvc3QgdGhlIHBhdGNoIHNldC4KPiAKT2theS4KCkdhcnkgTGluCgpfX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcgbGlzdApH
cnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlzdGluZm8v
Z3J1Yi1kZXZlbAo=
