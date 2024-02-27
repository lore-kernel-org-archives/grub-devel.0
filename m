Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id C2380C5478C
	for <grub-devel@archiver.kernel.org>; Tue, 27 Feb 2024 03:43:43 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1reoNC-0005Wb-Ni; Mon, 26 Feb 2024 22:43:18 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1reoNA-0005UX-Gp
 for grub-devel@gnu.org; Mon, 26 Feb 2024 22:43:16 -0500
Received: from mail-ot1-x32d.google.com ([2607:f8b0:4864:20::32d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1reoN8-0007aF-CF
 for grub-devel@gnu.org; Mon, 26 Feb 2024 22:43:16 -0500
Received: by mail-ot1-x32d.google.com with SMTP id
 46e09a7af769-6dc8b280155so2801314a34.0
 for <grub-devel@gnu.org>; Mon, 26 Feb 2024 19:43:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20230601.gappssmtp.com; s=20230601; t=1709005392;
 x=1709610192; darn=gnu.org; 
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc:subject
 :date:message-id:reply-to;
 bh=Upd5Vr3ZSOdAiA5WKbBnIosPHrHxYn6Hpsps6n60H2E=;
 b=R12AxHJPi5Yf5cIlD7iw2QZnGfX//fLX2fqslcc3+77wcnedoqBAmCHdMl7ZcMwstS
 pu2qQhGvXPSbfs7FanmwS6bwi8oZ616XGliEKnaPWjSjFyP/VfXU2bXzj8Un7k1899jX
 UEr+Fzh9qO6ewr8buvYP7ZQn1CyEw1z6e1s4JTiimIGThGDatbL8RUESgHLiAM0WcBIW
 NqxwxvOpfOgyThd8IEXtBLmVqhrD8AX4pjNVN97ZfgQlPGE9rOgvoHo4ubkPeT7rjUAM
 la+dLg5FKtwyZ6W7cnsUwARNQ61UbCbGsIB29q2fgj+wxY1so5jSe+2vPZDuk4MAhtYi
 v7FQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1709005392; x=1709610192;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc:subject:date:message-id:reply-to;
 bh=Upd5Vr3ZSOdAiA5WKbBnIosPHrHxYn6Hpsps6n60H2E=;
 b=gJgexhcEJ3dv1A62avPan7Fq/fK5qRaSHYrAIDPcN/PFRldzn36Ei6bgjPSS/K/4tB
 b0t24/fjxCtq4H328+Wv7oAd2s+ZElsBzoj9sMI0adB4enrPNMdKHuZG+gpF2ohrjHeM
 8uy590iKELraDkXo9rElfx393m35pcLlHc9LT+EFwp0F3Pk4KkwdT6cdcUrxvaA0kCq2
 K+1pyL/3U7rEIozCUtyCeKfUV6IMEaCrfR6nw16gVrsPYELGDa+hshAu063pi8SDnht1
 4oq4KdxJLbkXgfUUizuUApMNtZZog6A0Y4A4wICDoCvkqPBle1IVE4JTG4A9YGGB2NZG
 kgdg==
X-Gm-Message-State: AOJu0YxhJtDfESW/hgshwefS3gLV72r6EQylcliIstVaJMDNkI5Tg98p
 pUT5en5+jrg2sq9j6xQGsCDIHJIFgrwbgRvxQ/FBcw47Ngttkb9qGZRcVH5f4Q==
X-Google-Smtp-Source: AGHT+IFZdDgBjvCaoPLwCtd+QkqbdPLDN4+GMaxsay2iOy8oqpQXo8f3XuE8BjvffPFmVZGu290i6w==
X-Received: by 2002:a05:6830:1646:b0:6e1:13f2:7d7c with SMTP id
 h6-20020a056830164600b006e113f27d7cmr8349720otr.25.1709005391905; 
 Mon, 26 Feb 2024 19:43:11 -0800 (PST)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.251])
 by smtp.gmail.com with ESMTPSA id
 e26-20020a9d6e1a000000b006e2e1f158fdsm1371310otr.11.2024.02.26.19.43.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 26 Feb 2024 19:43:11 -0800 (PST)
Date: Mon, 26 Feb 2024 21:43:05 -0600
From: Glenn Washburn <development@efficientek.com>
To: Alexey Kuznetsov <kuznetsov.alexey@gmail.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, John Lane
 <john@lane.uk.net>
Subject: Re: grub keyfile read errors support
Message-ID: <20240226214305.11398d0c@crass-HP-ZBook-15-G2>
In-Reply-To: <8cbd6a207571c32420f654973e58412d7a174dbc.camel@gmail.com>
References: <8cbd6a207571c32420f654973e58412d7a174dbc.camel@gmail.com>
X-Mailer: Claws Mail 4.1.1 (GTK 3.24.37; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::32d;
 envelope-from=development@efficientek.com; helo=mail-ot1-x32d.google.com
X-Spam_score_int: 14
X-Spam_score: 1.4
X-Spam_bar: +
X-Spam_report: (1.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1, DKIM_VALID=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_SBL_CSS=3.335, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=no autolearn_force=no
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

T24gTW9uLCAxMiBGZWIgMjAyNCAxNTozNjo0MCArMDMwMApBbGV4ZXkgS3V6bmV0c292IDxrdXpu
ZXRzb3YuYWxleGV5QGdtYWlsLmNvbT4gd3JvdGU6Cgo+IEhlbGxvIEpvaG4hCj4gCj4gSSBzZWUg
eW91ciBjb21taXQgODFiMmY2MjVmNTRjYjY3MGUzNjczOWUzYTU5OWRhYWZkMzRiYzQ0YSwgYWJv
dXQKPiBhZGRpbmcga2V5LWZpbGUgc3VwcG9ydC4gVGhpcyBpcyBncmVhdCEgSSd2ZSBiZWVuIHdh
aXRpbmcgZm9yIGdydWIKPiBvZmZpY2lhbCBzdXBwb3J0IGZvciByZW1vdmFibGUga2V5LWZpbGUg
c3VwcG9ydCBmb3IgYSBsb25nIHRpbWUuCj4gCj4gSSBzdXBwb3NlIGdydWIga2V5LWZpbGUgbWVh
bnQgdG8ga2VlcCBrZXkgZmlsZXMgb24gYSBzZXBhcmF0ZSBkcml2ZQo+IHdpdGggZmFzdCByZW1v
dmFsIGZlYXR1cmUgKGFrYSBVU0IpLCBub3Qgb24gdGhlIHNhbWUgZHJpdmU/IEJhc2ljYWxseQo+
IHVzaW5nIFVTQiBhcyByZW1vdmFibGUsIGNoZWFwLCBUUE0gZGV2aWNlLiBSaWdodD8gR3JlYXQh
CgpJIGNhbid0IHNwZWFrIGZvciBKb2huLCBidXQgbXkgdXNlIGNhc2Ugd2Fzbid0IHRvIGtlZXAg
aXQgb24gYSBzZXBhcmF0ZQpkcml2ZSBwZXIgc2UuCgo+IAo+IElmIHNvLiBUaGVuIHdoeSBkb2Vz
IHlvdXIgYWxsb3cgdXNlcnMgdG8gcmVtb3ZlIGEgcmVtb3ZhYmxlIGtleT8KCkkgZG9uJ3QgdW5k
ZXJzdGFuZCB0aGlzLCBjYW4geW91IHJlcGhyYXNlIHRoZSBxdWVzdGlvbj8KCj4gQmVjYXVzZSB5
b3VyIGNvZGUsIHN0cmljdGx5IHJlcXVpcmluZyBmb3Iga2V5IGZpbGUgdG8gZXhpc3QgYW5kIGJl
Cj4gYXZhaWxhYmxlIHRvIHJlYWQsIGFuZCBpZiBncnViIGZhaWxzIHRvIHJlYWQgdGhlIGtleSB0
aGVuIGNyeXB0b21vdW50Cj4gZnVuY3Rpb24gd2lsbCBmYWlsLgoKWWVzLCB0aGlzIGlzIGV4cGVj
dGVkLgoKPiBBcyB3ZSBrbm93IGdydWIgcmVzY3VlIHNoZWxsIGlzIHZlcnkgbGltaXRlZCwgYW5k
IGRvc24ndCBldmVuIGhhdmUgYQo+ICdpZicgc3RhdGVtZW50LiBJbml0aWFsIHNjcmlwdCBjYW4g
b25seSBoYXZlIGZldyBjb21tYW5kcyBsaWtlICdzZWFyY2gnCj4gb3IgJ2NyeXB0b21vdW50Jy4g
SGVyZSBpcyBubyBvcHRpb24gZm9yIHVzZXIgdG8gd3JpdGUgYSBzY3JpcHQgd2hpY2gKPiBjYW4g
Y2hlY2sgaWYga2V5IGZpbGUgZXhpc3RzIGFuZCByZWFkYWJsZSBiZWZvcmUgY2FsbGluZyAnY3J5
cHRvbW91bnQnCj4gZnVuYy4gVGhlbiBpZiB3ZSB3YW50IHRvIHN1cHBvcnQgcmVtb3ZhYmxlIGtl
eXMsIHRoZW4gY29kZSBzaG91bGQgYWxsb3cKPiB0byBmYWlsIHdoZW4gcmVhZGluZyBrZXlzLgoK
VGhlIHJlc2N1ZSBzaGVsbCBpcyBub3QgbWVhbnQgZm9yIHdoYXQgeW91J3JlIHdhbnRpbmcgdG8g
ZG8gd2l0aCBpdC4KVXNlIHRoZSBub3JtYWwgc2hlbGwgYW5kIHlvdSdsbCBnZXQgYWxsIHRob3Nl
IGZlYXR1cmVzLgoKPiAKPiBIZXJlIGlzIG15IHBhdGNoIG9uIHRvcCBvZiB5b3VyIHdvcmssIGF0
dGFjaGVkLgo+ICAKClRoYW5rcyBmb3IgeW91ciBpbnRlcmVzdCBpbiBpbXByb3ZpbmcgR1JVQi4g
SG93ZXZlciwgSSBkb24ndCB0aGluayB0aGlzCnNob3VsZCBiZSBpbmNsdWRlZCBhcyB0aGVyZSBh
cmUgZXhpc3Rpbmcgd2F5cyB0byBhY2NvbXBsaXNoIHdoYXQgeW91CndhbnQgdG8gZG8uCgpHbGVu
bgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
