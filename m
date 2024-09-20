Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 8B87ECF397F
	for <grub-devel@archiver.kernel.org>; Fri, 20 Sep 2024 02:18:13 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1srTDC-0000UB-FB; Thu, 19 Sep 2024 22:17:34 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1srTDB-0000TT-6o
 for grub-devel@gnu.org; Thu, 19 Sep 2024 22:17:33 -0400
Received: from mail-wr1-x435.google.com ([2a00:1450:4864:20::435])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1srTD8-0000wq-D0
 for grub-devel@gnu.org; Thu, 19 Sep 2024 22:17:31 -0400
Received: by mail-wr1-x435.google.com with SMTP id
 ffacd0b85a97d-374ba74e9b6so1138813f8f.0
 for <grub-devel@gnu.org>; Thu, 19 Sep 2024 19:17:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1726798647; x=1727403447; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=FD9IuUaoMUf7K5kAfqbDnNRqSYDq6ATWg7G60FoPfrw=;
 b=PVe9WYJdb+KVbVxaFHBsdxDSugbAzK7WwEk1dQOuRJ0De+jGxVjr1XRsKKhSCHxjpo
 ffO+woI/t4yhoGwU5qVMrE863NaYOWpyxvNkX48WhC9JzYYbOXYFyQwUwMEWRoxzfN4b
 KGup70iES+wPaz4NoapBX+pmlIgOkI53l64LlsSgmRH46p4GkqR4yLvQ/kMDqMikBWAE
 kjyGjuLOc7ux5ELBXJXtKuFaLW3HvVZ+GzrniOcoKMvYo477J49o4yv6nEfycDM7NMB+
 2y+beaWunWGLqSEi04oBM8RORYYRgFotkVUmULh0QDNV26SYsuvJxZL4rLs53+vasXgQ
 4S7Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1726798647; x=1727403447;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=FD9IuUaoMUf7K5kAfqbDnNRqSYDq6ATWg7G60FoPfrw=;
 b=kgMIQFBOmb2jpKKn065C7qk/qscZ9aY2fq+GB/h4AeL3WKHblsyCvZjVO5kFm9OqS+
 sxnNq/Uvs8WpWTyMMnekLbEY6AR3YmbzDSYyg1ID2RwKSECqtj1A0ckFCwMV/Cm0kZ/v
 rAg1F/Qj31UXwRxE7MIClQucGu8K3/mQB8u9hCz5XUj9TKUaeZZlgXrHqqLvQ58zMaim
 l1dAYAEu3925GaW7AyDf8PDmHgZJAv4eJ2NwsgE5qaHlfQ6P5zwWgaCGR6hS2SeLRVqr
 7zTGY23YO/flmBMUNkbQ79EkO6fyhQxcCH1906NtMq/e5f0N62zEIevspm+jHt4kpEZB
 BqeA==
X-Gm-Message-State: AOJu0YyiQT4O9n+Z00cqiJ4CGLbO8xCqkp1bkAN2//wrK7R/KJt1KcR+
 uEtWwGDAgky0D4jXvRux8yv6iQ0Xu4REUB8YbSGSx9587c/EGciFmYlYHR096Zc=
X-Google-Smtp-Source: AGHT+IHPuXGCHDvgahFSeGupQrUeS0WErPh2OAcM63PAF+sy6N1C7/8fLYONtFke+Ee112dHUQbi+Q==
X-Received: by 2002:a5d:614f:0:b0:376:f482:8fdf with SMTP id
 ffacd0b85a97d-37a42253316mr855057f8f.4.1726798647313; 
 Thu, 19 Sep 2024 19:17:27 -0700 (PDT)
Received: from GaryLaptop (111-240-130-156.dynamic-ip.hinet.net.
 [111.240.130.156]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-71944baf04dsm9189992b3a.174.2024.09.19.19.17.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 19 Sep 2024 19:17:26 -0700 (PDT)
Date: Fri, 20 Sep 2024 10:17:21 +0800
To: Stefan Berger <stefanb@linux.ibm.com>
Subject: Re: [PATCH v19 22/33] key_protector: Add TPM2 Key Protector
Message-ID: <20240920021721.kvdeqnz4mrmqh3dm@GaryLaptop>
References: <20240906091125.11570-1-glin@suse.com>
 <20240906091125.11570-23-glin@suse.com>
 <45528d55-0471-433f-804e-d0f4ee216f64@linux.ibm.com>
 <20240919074509.e6c34lmhlnod6yrq@GaryLaptop>
 <e4589419-4987-4188-a337-ec568ce6137d@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <e4589419-4987-4188-a337-ec568ce6137d@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::435;
 envelope-from=glin@suse.com; helo=mail-wr1-x435.google.com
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
Cc: Gary Lin <glin@suse.com>, The development of GNU GRUB <grub-devel@gnu.org>,
 Daniel Kiper <daniel.kiper@oracle.com>,
 Hernan Gatta <hegatta@linux.microsoft.com>, Daniel Axtens <dja@axtens.net>,
 shkhisti@microsoft.com, jaskaran.khurana@microsoft.com,
 christopher.co@microsoft.com, daniel.mihai@microsoft.com, jaredz@redhat.com,
 development@efficientek.com, jejb@linux.ibm.com, mchang@suse.com,
 patrick.colp@oracle.com, Vladimir Serbinenko <phcoder@gmail.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBTZXAgMTksIDIwMjQgYXQgMTE6MDU6MTNBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3
cm90ZToKPiAKPiAKPiBPbiA5LzE5LzI0IDM6NDUgQU0sIEdhcnkgTGluIHdyb3RlOgo+ID4gT24g
V2VkLCBTZXAgMTgsIDIwMjQgYXQgMTE6MjI6MTZBTSAtMDQwMCwgU3RlZmFuIEJlcmdlciB3cm90
ZToKPiA+ID4gCj4gPiA+IAo+IAo+ID4gPiAgICAgKmhhbmRsZSA9IChUUE1fSEFORExFX3QpIG51
bTsKPiA+ID4gCj4gPiBIb3cgYWJvdXQgdGhpcyBjaGFuZ2U/Cj4gPiAKPiA+IC0gcmV0dXJuIGdy
dWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgIlZhbHVlICVsdSBpcyB0b28gbGFyZ2Ug
dG8gYmUgYSBUUE0gaGFuZGxlLCBUUE0gaGFuZGxlcyBhcmUgdW5zaWduZWQgMzItYml0IGludGVn
ZXJzIiwgbnVtKTsKPiA+ICsgcmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5H
RSwgIlZhbHVlICIgUFJJdUdSVUJfVUlOVDY0X1QgIiBpcyB0b28gbGFyZ2UgdG8gYmUgYSBUUE0g
aGFuZGxlLCBUUE0gaGFuZGxlcyBhcmUgdW5zaWduZWQgMzItYml0IGludGVnZXJzIiwgbnVtKTsK
PiA+IAo+IFRoZXJlJ3MgYSBtaXNzaW5nICIlIiBidXQgaXQgd29ya3MgZm9yIG1lOgo+ICsgICAg
cmV0dXJuIGdydWJfZXJyb3IgKEdSVUJfRVJSX09VVF9PRl9SQU5HRSwgIlZhbHVlICUiIFBSSXVH
UlVCX1VJTlQ2NF9UICIKPiBpcyB0b28gbGFyZ2UgdG8gYmUgYSBUUE0gaGFuZGxlLCBUUE0gaGFu
ZGxlcyBhcmUgdW5zaWduZWQgMzItYml0IGludGVnZXJzIiwKPiBudW0pOwo+IApUaGFua3MhIEkn
bGwgdXBkYXRlIHRoZSBzdHJpbmcgdG8gZml4IHRoZSB0eXBlIGVycm9yLgoKR2FyeSBMaW4KCj4g
PiBIZXJlIHdlIHVzZSB0aGUgdHlwZSBtYWNybyB0byBjaG9vc2UgdGhlIGNvcnJlY3QgdHlwZSBz
dHJpbmcgZm9yCj4gPiAnZ3J1Yl91aW50NjRfdCcgdG8gYXZvaWQgdGhlIHBvdGVudGlhbCBjb21w
aWxlciBlcnJvci4KPiA+IAo+ID4gR2FyeSBMaW4KCl9fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fCkdydWItZGV2ZWwgbWFpbGluZyBsaXN0CkdydWItZGV2ZWxA
Z251Lm9yZwpodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5mby9ncnViLWRldmVs
Cg==
