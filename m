Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id CC9D8CA0EFA
	for <grub-devel@archiver.kernel.org>; Mon, 25 Aug 2025 15:16:28 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uqYvN-0000XD-SP; Mon, 25 Aug 2025 11:15:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1uqYvJ-0000WH-AY
 for grub-devel@gnu.org; Mon, 25 Aug 2025 11:15:54 -0400
Received: from mail-pg1-x52b.google.com ([2607:f8b0:4864:20::52b])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <collin.funk1@gmail.com>)
 id 1uqYvC-0006yo-QF
 for grub-devel@gnu.org; Mon, 25 Aug 2025 11:15:52 -0400
Received: by mail-pg1-x52b.google.com with SMTP id
 41be03b00d2f7-b49dcdf018bso981748a12.0
 for <grub-devel@gnu.org>; Mon, 25 Aug 2025 08:15:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20230601; t=1756134941; x=1756739741; darn=gnu.org;
 h=mime-version:user-agent:message-id:date:references:in-reply-to
 :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to;
 bh=sGDVJ7qTEO13qSmumgo3A/pUxSj97FIB1GzYjm5SRlI=;
 b=BeYOsw3Uzzgl20pC1p9vwldGVA74Kvs2Iqv3EasCO7Bl7QIIIG9WA92rLQwKuc5n0s
 CCVnVaJ0LTUXWBziSCCDFROVhSbzd6ivGWXIFvE9VSCdEzOMmaR+nFdOG30qDdNeoGkc
 Bhc7GIkiKFTjbmBayVb+uqftLMAVqI7UdD2SSgC3JaIdjVM6inda1klVVnKu6QbYmKF7
 Kr+vO5bCVqaRIdUH9WYoI6ayNjbAsWar0nproCokIXTvPHvsUIQkwng0qTMj9mtyGPjo
 T7xEJoHKzw3d6UKNvBGueHVqUftJobwDvgzdQkvShl1/JBkZ5V+Rr54lnfdQ5N1rkrOc
 DIJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1756134941; x=1756739741;
 h=mime-version:user-agent:message-id:date:references:in-reply-to
 :subject:cc:to:from:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=sGDVJ7qTEO13qSmumgo3A/pUxSj97FIB1GzYjm5SRlI=;
 b=krnPC+GbRso1TxaZ8QYMhFMd7fMHgXo5Ru2bmWNo0R4ZLebO5RADLC0T0UIYSRsVv3
 jcOA4RWik8mQ0LOyzAelfT28NextGDdYt9PN+AJv2aheu57lQ7uK3I8URE63VkLQKqES
 ZJeKfaRuvEdpJJyXmkc5rgT8isyQQdM7/vg40D+XlcfkinaYjcAg2jipx6XsTEhYZPsf
 RdYFrqPirAvr7HixKGN4rASNPDloIH28d9bNs4zX5Kd628DGaCIiJvkcoYxXuBCjMLrv
 xOStdv90x5r1PsPc8Qqi/TpGZbOgCzUlHTwfaWX5Es/LSjwCV2Kbh9povuXKi38Al0D5
 tNeQ==
X-Gm-Message-State: AOJu0Yxqj6DzoDJg8h1oHYMXYT0RxIfAQ2zXnKZgRkWVOS0/jdsvXe3b
 4uZt+bkGselKYajrlZfUumg3lyu6rwfXDZu9u6vUJ5f3shsGKSAvm8E+
X-Gm-Gg: ASbGncs3Ksk+3xQQIUCCAz3UNcxfKkJg5+KqK0qOh98W+WoY9cXhkThC9X36v5IRnHf
 GE24wgHKUBo2JYBnxWyyGwu4IX54oLi8Z92k68PE1ocPzmBrfT+BLipQdUNso4B8amZ6cp+Div4
 xUbS5hDR6zUjhFW14W0vqoBtokbsyNnXHkj8NhBZAw0wQqcERqdrAPB4+YXShDJqe7BSkZzZxFW
 gjKIQCGb/2N76hSJGhNBxPJ6DW7OVVPokPaKizVEOuJ5LZr49OPYn5VkSx7C5O+yYRNPr6jKt5E
 /Qr2ZiR8Un8YUWX4PLSN9V++s+Ln3QtmXsju19uCyvn/ib/Buo8CMsdCIjV+M/Cjp8KTwSL2UVL
 oYEo=
X-Google-Smtp-Source: AGHT+IEuZGJkC4YACDBKchgCKqUptof+lWkO+GCCnaBb3i/GB1KVRntXL7KJEL55kRsoX7ujdsTphA==
X-Received: by 2002:a17:90b:2810:b0:325:4c48:af54 with SMTP id
 98e67ed59e1d1-3254c48af7fmr10576336a91.11.1756134939195; 
 Mon, 25 Aug 2025 08:15:39 -0700 (PDT)
Received: from fedora ([2601:646:8081:3770::9f4a])
 by smtp.gmail.com with ESMTPSA id
 98e67ed59e1d1-32549fe6fcfsm7348665a91.2.2025.08.25.08.15.38
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Mon, 25 Aug 2025 08:15:38 -0700 (PDT)
From: Collin Funk <collin.funk1@gmail.com>
To: Daniel Kiper via Grub-devel <grub-devel@gnu.org>
Cc: Andrew Hamilton <adhamilt@gmail.com>,  Daniel Kiper
 <daniel.kiper@oracle.com>,  ghetman@gmail.com
Subject: Re: [PATCH v2 1/1] bootstrap: Ensure shallow GNULIB clone Works on
 Newer GIT
In-Reply-To: <aKx8rzvs6LU9VIHd@tomti.i.net-space.pl>
References: <20250825013841.60952-1-adhamilt@gmail.com>
 <20250825013841.60952-2-adhamilt@gmail.com>
 <aKx8rzvs6LU9VIHd@tomti.i.net-space.pl>
Date: Mon, 25 Aug 2025 08:15:37 -0700
Message-ID: <87o6s3h1pi.fsf@gmail.com>
User-Agent: Gnus/5.13 (Gnus v5.13)
MIME-Version: 1.0
Received-SPF: pass client-ip=2607:f8b0:4864:20::52b;
 envelope-from=collin.funk1@gmail.com; helo=mail-pg1-x52b.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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

RGFuaWVsIEtpcGVyIHZpYSBHcnViLWRldmVsIDxncnViLWRldmVsQGdudS5vcmc+IHdyaXRlczoK
Cj4gT24gU3VuLCBBdWcgMjQsIDIwMjUgYXQgMDg6Mzg6NDFQTSAtMDUwMCwgQW5kcmV3IEhhbWls
dG9uIHdyb3RlOgo+PiBVcGRhdGUgdGhlIGJvb3RzdHJhcCBzY3JpcHQgdG8gYmUgY29tcGF0aWJs
ZSB3aXRoIG5ld2VyIHZlcnNpb25zCj4+IG9mIEdJVCB0aGF0IGNoYW5nZWQgdGhlIGdpdCBjbG9u
ZSAtaCBvdXRwdXQgZnJvbSBjb250YWluaW5nOgo+PiAiLS1kZXB0aCIKPj4gdG86Cj4+ICItLVtu
by1dZGVwdGgiCj4+IFRoaXMgYm9vdHN0cmFwIHNjcmlwdCBpcyBwdWxsZWQgdGhlIGxhdGVzdCBH
TlVMSUIgdmVyc2lvbgo+PiBmcm9tIEdOVUxJQiBHSVQsIGNvbW1pdCA5YTFhNjM4NQo+PiBUaGlz
IGNoYW5nZSBhdm9pZHMgYSBmdWxsIGNsb25lIG9uIEdOVUxJQiwgc2F2aW5nCj4+IHNvbWV0aGlu
ZyBsaWtlIDUwIE1CLgo+Pgo+PiBGaXhlczogaHR0cHM6Ly9zYXZhbm5haC5nbnUub3JnL2J1Z3Mv
PzY2MzU3Cj4+Cj4+IFNpZ25lZC1vZmYtYnk6IEFuZHJldyBIYW1pbHRvbiA8YWRoYW1pbHRAZ21h
aWwuY29tPgo+Cj4gT0ssIGxldCdzIHRha2Ugc29tZSByaXNrIGFuZCB0cnkgaXQuLi4KPgo+IFJl
dmlld2VkLWJ5OiBEYW5pZWwgS2lwZXIgPGRhbmllbC5raXBlckBvcmFjbGUuY29tPgoKRllJLCB5
b3UgY2FuIHVzZSB0aGUgR05VTElCX1NSQ0RJUiBlbnZpb3JubWVudCB2YXJpYWJsZSB0byBzYXZl
CnRpbWUgYW5kIGJhbmR3aWR0aC4gU2luY2UgSSBhbSBhIEdudWxpYiBkZXZlbG9wZXIgYW5kIGNv
bW1pdCB0byB2YXJpb3VzCnByb2plY3RzIHRoYXQgdXNlIEdudWxpYiBJIGhhdmUgdGhlIGZvbGxv
d2luZyBpbiBteSB+Ly5wcm9maWxlOgoKICAgIGV4cG9ydCBHTlVMSUJfU1JDRElSPSIkSE9NRS8u
bG9jYWwvc3JjL2dudWxpYiIKCkNvbGxpbgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUu
b3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
