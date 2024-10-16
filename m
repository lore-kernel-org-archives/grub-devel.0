Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 9FD98D2A53E
	for <grub-devel@archiver.kernel.org>; Wed, 16 Oct 2024 18:52:11 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t197j-0005dq-VU; Wed, 16 Oct 2024 14:51:55 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <awilliam@redhat.com>)
 id 1t197i-0005di-UU
 for grub-devel@gnu.org; Wed, 16 Oct 2024 14:51:54 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <awilliam@redhat.com>)
 id 1t197h-0007NA-GK
 for grub-devel@gnu.org; Wed, 16 Oct 2024 14:51:54 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1729104711;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=Ru+NpzqT5lHdVnYp1xfjXiqC7nagcpkrmlRwxI2D4C4=;
 b=iqfFI4yrpgeW3lR7p01L60CS3Ma9qM8R8xy91f2sq/vSCbSkdV44rfEmKRXGl5CeXnOZ7n
 jFteyEQiv5ms5AsZhBM/CB8NEtagblVteOL30Y/09EcrKHcmxBWUdBvOkNeTrt75ssEtAt
 jmQ4yfsqlwjuer3fbbzmp4KzomG7vJY=
Received: from mail-pf1-f197.google.com (mail-pf1-f197.google.com
 [209.85.210.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-29-cYkIrlkDNheMzTRLCXSHgw-1; Wed, 16 Oct 2024 14:51:48 -0400
X-MC-Unique: cYkIrlkDNheMzTRLCXSHgw-1
Received: by mail-pf1-f197.google.com with SMTP id
 d2e1a72fcca58-71e5a7bd897so118466b3a.1
 for <grub-devel@gnu.org>; Wed, 16 Oct 2024 11:51:48 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1729104707; x=1729709507;
 h=mime-version:user-agent:content-transfer-encoding:references
 :in-reply-to:date:cc:to:from:subject:message-id:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Ru+NpzqT5lHdVnYp1xfjXiqC7nagcpkrmlRwxI2D4C4=;
 b=E00oqaFLMS6Z4hFHBbhKggvOd6nj0iqglaK54/K5mUgbPPW5pc2ZjrJjy8R4Nrembk
 vlDa/0nn8FOJFd6a0SznW7hQbqgkpHed191tsJK7HFc3e36e+TvCfJEy+nVbaB4ToZZQ
 LUn8D/3AZYC7SfFevO4xHZ9HannccxZH8ZZ2JfDNxE42IuEd+yUegxZ1M8C9b0TmWZ/O
 DmRW3em29gVbesBuGWdyVeibha9Z0Kzja1ZQhER/9p9srk6kGQTCYNApK41EacJ8pn3d
 8jKVEkZgEp3QikNU1PWu5rnwOB5YmtjJNMdXqYYrnsEgh9A7eORcK4ficaiJWl+rnu+p
 FmFw==
X-Forwarded-Encrypted: i=1;
 AJvYcCXkPv0NJrzBTM0xVEBOL/Ga9dWGheMtqQU7a+Nyaq1OUyB76ZH7TFaUriTEuiSIIfVwEVRfqy+R6SwZ@gnu.org
X-Gm-Message-State: AOJu0YxCQPLDIdfURmoO7/roKjmrWomhHvjno4pvgAe3NVQ3Ja1babFJ
 B0s8aQy6qoZ/tMq/HAZcU7ZYeIDLp9qmQT33JWVV6Y+CgSpaRIhsUTHTJxYRbuJiX3jQ8ElTTiv
 XL0TXNLjyFLJzrv6dzFPShHXxXM+vmeGv1XQq7CUwww/A5zM=
X-Received: by 2002:a05:6a00:4f08:b0:71e:6919:f295 with SMTP id
 d2e1a72fcca58-71e691a3d35mr11198904b3a.28.1729104707497; 
 Wed, 16 Oct 2024 11:51:47 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFBverSMbCkJ8OJrWmiDndKOMt/vBQPHaPyD9aRmrMshmad0B4lRC73Tg3Wiw8fAdnvbKzcXQ==
X-Received: by 2002:a05:6a00:4f08:b0:71e:6919:f295 with SMTP id
 d2e1a72fcca58-71e691a3d35mr11198884b3a.28.1729104707197; 
 Wed, 16 Oct 2024 11:51:47 -0700 (PDT)
Received: from node-1w7jr9phw43pxald4nn631gez.ipv6.telus.net
 ([2001:569:5047:5b00:18cf:83e:e5b7:f45b])
 by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-71e773a2fd2sm3408155b3a.74.2024.10.16.11.51.46
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 16 Oct 2024 11:51:46 -0700 (PDT)
Message-ID: <8807850a1944c14069fe20bd37318bec6e077391.camel@redhat.com>
Subject: Re: [PATCH] acpi: Fix out of bounds access in
 grub_acpi_xsdt_find_table()
From: Adam Williamson <awilliam@redhat.com>
To: Benjamin Herrenschmidt <benh@kernel.crashing.org>, grub-devel@gnu.org
Cc: Daniel Kiper <dkiper@net-space.pl>, Mate Kukri <mate.kukri@canonical.com>
Date: Wed, 16 Oct 2024 11:51:45 -0700
In-Reply-To: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
References: <294f651987887311ce4632ab3a5ec43cb00aaf74.camel@kernel.crashing.org>
User-Agent: Evolution 3.54.0 (3.54.0-1.fc41)
MIME-Version: 1.0
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=awilliam@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.038,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001,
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gV2VkLCAyMDI0LTEwLTE2IGF0IDE2OjIwICsxMTAwLCBCZW5qYW1pbiBIZXJyZW5zY2htaWR0
IHdyb3RlOgo+IFRoZSBjYWxjdWxhdGlvbiBvZiB0aGUgc2l6ZSBvZiB0aGUgdGFibGUgd2FzIGlu
Y29ycmVjdCAoY29weS9wYXN0YSBmcm9tCj4gZ3J1Yl9hY3BpX3JzZHRfZmluZF90YWJsZSgpIEkg
YXNzdW1lLi4uKS4gVGhlIGVudHJpZXMgYXJlIDY0LWJpdCBsb25nLgo+IAo+IFRoaXMgY2F1c2Vz
IHVzIHRvIGFjY2VzcyBiZXlvbmQgdGhlIGVuZCBvZiB0aGUgdGFibGUgd2hpY2ggaXMgY2F1c2lu
Zwo+IGNyYXNoZXMgZHVyaW5nIGJvb3Qgb24gc29tZSBzeXN0ZW1zLiBUeXBpY2FsbHkgdGhpcyBp
cyBjYXVzaW5nIGEgY3Jhc2gKPiBvbiBWTVdhcmUgd2hlbiB1c2luZyBVRUZJIGFuZCBlbmFibGlu
ZyBzZXJpYWwgYXV0b2RldGVjdGlvbiwgYXMKPiAKPiBncnViX2FjcGlfZmluZF90YWJsZSAoR1JV
Ql9BQ1BJX1NQQ1JfU0lHTkFUVVJFKTsKPiAKPiBXaWxsIGdvZXMgcGFzdCB0aGUgZW5kIG9mIHRo
ZSB0YWJsZSAodGhlIFNQQ1IgdGFibGUgZG9lc24ndCBleGl0cykKPiAKPiBTaWduZWQtb2ZmLWJ5
OiBCZW5qYW1pbiBIZXJyZW5zY2htaWR0IDxiZW5oQGtlcm5lbC5jcmFzaGluZy5vcmc+CgpUaGlz
IGNhbiBiZSBtYXJrZWQgYXM6CgpUZXN0ZWQtYnk6IFJlbmF0YSBSYXZhbmVsbGkgPHJyYXZhbmVs
QHJlZGhhdC5jb20+CgpwZXIgaHR0cHM6Ly9idWd6aWxsYS5yZWRoYXQuY29tL3Nob3dfYnVnLmNn
aT9pZD0yMzE3MDQ4I2MzNSAuCi0tIApBZGFtIFdpbGxpYW1zb24gKGhlL2hpbS9oaXMpCkZlZG9y
YSBRQQpGZWRvcmEgQ2hhdDogQGFkYW13aWxsOmZlZG9yYS5pbSB8IE1hc3RvZG9uOiBAYWRhbXdA
Zm9zc3RvZG9uLm9yZwpodHRwczovL3d3dy5oYXBweWFzc2Fzc2luLm5ldAoKCgoKCl9fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGlu
ZyBsaXN0CkdydWItZGV2ZWxAZ251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9s
aXN0aW5mby9ncnViLWRldmVsCg==
