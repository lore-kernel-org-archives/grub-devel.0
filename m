Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 56CE1C28B2F
	for <grub-devel@archiver.kernel.org>; Fri, 14 Mar 2025 07:28:40 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tszSj-0006cG-9u; Fri, 14 Mar 2025 03:28:09 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tszSh-0006bG-7G
 for grub-devel@gnu.org; Fri, 14 Mar 2025 03:28:07 -0400
Received: from mail-wr1-x42d.google.com ([2a00:1450:4864:20::42d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1tszSb-0005dA-4D
 for grub-devel@gnu.org; Fri, 14 Mar 2025 03:28:06 -0400
Received: by mail-wr1-x42d.google.com with SMTP id
 ffacd0b85a97d-3913fdd0120so979732f8f.0
 for <grub-devel@gnu.org>; Fri, 14 Mar 2025 00:27:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1741937278; x=1742542078; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=eD7CSu+j3cMkvQHLfggDDz2gnd/lKfa9aCVuDfEOayE=;
 b=HjNdtxfCPRQSx3UZppBA4qTXSM9I/g/pcOQqoRNBWzSj0GtDImYwaVNo3uwxbf/+LB
 KGPIKolZg/SIyDZOVAT0U5OGU+5BRGRze9qg0b31vgcNhxAO0GRnvG6MkGY050X2dIkE
 awsvOcYi8kdWbwLGsi7Q0J3/jheYWM56ZyjtXnjB2YX73LYVTqkvyOxT67k4WXVl44r3
 esZDuI72ITqVxLI1g0RGddM2+hABoNIQXTEnkW/Kvya4h9iep8pq8xlbiq8qeDgp0wkY
 Wut8RLdY0rCH6a8yJ1Vp4UUty/vzHVLAaG4ClwPgM8Q5X/PrQsGx0G6V3o96uBMfe0jm
 g8PQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1741937278; x=1742542078;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=eD7CSu+j3cMkvQHLfggDDz2gnd/lKfa9aCVuDfEOayE=;
 b=Y/wziY6jl3otAYadFusUYulB8V50x7OnfT0UPWLmI4aFJmSi9A3QPnSGABjwgMfM6j
 k7u7BiIp/KG4LcwJ0B5nGxGCSjUcxtEzaVlJcWQpErGyGOB1olY/vdFdIa/gbcX+I8t5
 2x+OqoX5dpWIb5nM0iwMwV3OOOMomZ67nx9AmJ6o3tOUM5wJxH57F4WmV7qjRcg8zr2F
 KeGKt9Jur3IOmT1xorwW7gM0ttN2rvqX5kxRppShvfSS3VRPFaZ7+5bwEK/WQutz0hGD
 pTU2a2YpwQxZDK847Nbix8R+28S+mcuuNZSDzr7OBabr2Hm+Qh2oKOlL8s6H7pPHzopa
 aYEQ==
X-Gm-Message-State: AOJu0YxoPs6txRZdQvLwNdjM7fS+ZuqZDBNGgyeaJ1ZTTOrElgncEjqs
 QIPhTQW2mBWz/41TTLfnwoUCcURqupC/6mKbhk1Z+BBMA1jmqK/HFd3Q+4h7lQs=
X-Gm-Gg: ASbGncvdVd3MvrR/gYktmYdlgGo5KMu6X1XK4wjse11NznyxswAKnxslcUtw9IO2gC6
 RpfO7rIk8GcZ+MUhXi46Z1ELZjliLHQ/pyOl4M8iGDemEFfBZceFRvQPBwfl499MC6T8vBtamwG
 ZBLxnIa/bKeZsSymztMJ8OXgDtcFsWtbqUqgvX3spnLdE5tpPUYHxc6UndtEBdJuuBA+Kz3i5X5
 gPTCpuryUHdONg6MYTEQ7XTqQbfFFVo0MV8e9IOOtLNkyobraVsAwdkKb/yX6EZKuL/kKbH64NO
 yNBzKjABpdsC/17Vk865dfL0OHb7q4vt4spi1ZVTQHwZT4dyw/q5o5jSRi7vZ5AbfXaJOy7nqw=
 =
X-Google-Smtp-Source: AGHT+IG7BEDHrCLlMMYZsAOobWblIvz5kXM776cWcFJOz1fBtvaWAwVw1NR1133oFp984Q+zG1ujVA==
X-Received: by 2002:a05:6000:188d:b0:391:ba6:c066 with SMTP id
 ffacd0b85a97d-3971f12d202mr2118349f8f.35.1741937277831; 
 Fri, 14 Mar 2025 00:27:57 -0700 (PDT)
Received: from GaryLaptop (111-240-143-44.dynamic-ip.hinet.net.
 [111.240.143.44]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-737115512e5sm2440679b3a.40.2025.03.14.00.27.55
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 14 Mar 2025 00:27:57 -0700 (PDT)
Date: Fri, 14 Mar 2025 15:27:52 +0800
To: Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH v3 02/10] tpm2_key_protector: Add 'tpm2_dump_pcr' command
Message-ID: <yq64syef2obua2mknipp6njy6mhb5tgmmqpmqycgen2bkvxtzh@su7sdk4mn6oc>
References: <20250113030713.2119-1-glin@suse.com>
 <20250113030713.2119-3-glin@suse.com>
 <20250313134525.zlmwojkrpvmtw3t7@tomti.i.net-space.pl>
 <20250313134929.bm6evnl23gavthzd@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <20250313134929.bm6evnl23gavthzd@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::42d;
 envelope-from=glin@suse.com; helo=mail-wr1-x42d.google.com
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
Cc: Gary Lin <glin@suse.com>, grub-devel@gnu.org, mchang@suse.com,
 patrick.colp@oracle.com, Stefan Berger <stefanb@linux.ibm.com>,
 jejb@linux.ibm.com
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBNYXIgMTMsIDIwMjUgYXQgMDI6NDk6MjlQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIFRodSwgTWFyIDEzLCAyMDI1IGF0IDAyOjQ1OjI1UE0gKzAxMDAsIERhbmllbCBL
aXBlciB3cm90ZToKPiA+IE9uIE1vbiwgSmFuIDEzLCAyMDI1IGF0IDExOjA3OjA1QU0gKzA4MDAs
IEdhcnkgTGluIHZpYSBHcnViLWRldmVsIHdyb3RlOgo+ID4gPiBUaGUgdXNlciBtYXkgbmVlZCB0
byBpbnNwZWN0IHRoZSBUUE0gMi4wIFBDUiB2YWx1ZXMgd2l0aCB0aGUgR1JVQiBzaGVsbCwKPiA+
ID4gc28gdGhlIG5ldyAndHBtMl9kdW1wX3BjcicgY29tbWFuZCBpcyBhZGRlZCB0byBwcmludCBh
bGwgUENScyBvZiB0aGUKPiA+ID4gc3BlY2lmaWVkIGJhbmsuCj4gPgo+ID4gUGxlYXNlIHVwZGF0
ZSBhIGRvY3VtZW50YXRpb24gYXMgd2VsbC4KPiAKPiBVZ2guLi4gU29ycnksIG5vdyBJIGNhbiBz
ZWUgdGhlIGRvY3MgdXBkYXRlIGluIG5leHQgcGF0Y2guIFBsZWFzZSBtZXJnZQo+IGl0IHdpdGgg
dGhpcyBvbmUuIEZlZWwgZnJlZSB0byBhZGQgbXkgUkIgdG8gdGhpcyBwYXRjaCBpZiB5b3UgZG8g
dGhhdC4KPiAKTm8gcHJvYmxlbS4gSSdsbCBtZXJnZSB0aGUgZG9jIHBhdGNoIGFuZCBtZW50aW9u
IGl0IGluIHRoZSBjb21taXQKbWVzc2FnZS4KClRoYW5rcywKCkdhcnkgTGluCgpfX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fXwpHcnViLWRldmVsIG1haWxpbmcg
bGlzdApHcnViLWRldmVsQGdudS5vcmcKaHR0cHM6Ly9saXN0cy5nbnUub3JnL21haWxtYW4vbGlz
dGluZm8vZ3J1Yi1kZXZlbAo=
