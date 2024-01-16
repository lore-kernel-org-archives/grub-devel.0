Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 97FC0C47077
	for <grub-devel@archiver.kernel.org>; Tue, 16 Jan 2024 08:33:18 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1rPesR-0004BY-G1; Tue, 16 Jan 2024 03:32:55 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rPesQ-0004BP-6a
 for grub-devel@gnu.org; Tue, 16 Jan 2024 03:32:54 -0500
Received: from mail-lj1-x236.google.com ([2a00:1450:4864:20::236])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1rPesN-0005Wy-QD
 for grub-devel@gnu.org; Tue, 16 Jan 2024 03:32:53 -0500
Received: by mail-lj1-x236.google.com with SMTP id
 38308e7fff4ca-2cd84600920so64537021fa.1
 for <grub-devel@gnu.org>; Tue, 16 Jan 2024 00:32:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1705393969; x=1705998769; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=dNcrZoSUXt/XhG4Fol0/Oa0D9HKvgZ3QKqmIgD7Wq4w=;
 b=FnxZCV/wYcby8snHsXUZltlYzLyBb32KxFUJnoR0huUglHqsyZhBkPXf+i9OxiGU33
 ZCirwQ5PppQiy5xsiheh8XD7ERVexwyOSePJGZ6rQU1QSMR6jn2QZ2Yi6R4r6Ym4S/HH
 hHJlWfZQIOAriYeTLb6I8LRCVfvBQsNXKKpbMwjV//xWA+AmU6xR7KQjHXJ1P16YNuPX
 vIZl5xUBFxY2JRFYhnp1b8z0gU5PjeV3rqygAGaweJ068Cfui4UOR+CQkfFLeBPcAXHz
 r4E+HQiHTt3qSjpCJnj4nhiYF2N2M+YnveQ0tR8TZy0yNhoRbM/KdjofHJ9mk+PmVKaU
 w/bw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1705393969; x=1705998769;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=dNcrZoSUXt/XhG4Fol0/Oa0D9HKvgZ3QKqmIgD7Wq4w=;
 b=dhmhqMGQZFIUhNdHSviDZvkSVUVwPQKjSCpGAgXu8/av3T5bBVaAusGbBlnHdKQPmY
 L2BX6Tqlvrhrff65ONfwbS4nP0eaezabBa7nvlpotDSCZ/dBw+0U0pQuB+u5tBZst75a
 VZ3oVKzPRC1CFxHJwrvWGiowinR77VWU2OUf99PXoSyuZTobXlVfp1i9dD/mmnuKgi4U
 JuthBNtAwLCFOxBpXdaihs0Q3b0/KpQU96aOBHxJeRG32MoasAW8/uRibP2XxX5UtgmS
 49mEZzM0IX9Gh7wIlv5G4BSdMxFmheCpK1g3YxgF0juFLDk02CUEJID1Rw/YSIiLMsdH
 9X+A==
X-Gm-Message-State: AOJu0YwWBxUg55KoF+7lln5mPZkKyx4PvQBvWCPyHjVXvjTK7f5iYSdH
 FFne6BQ2+CTaqV8+PVLsQFu5CS1bPhtnaZTB/iOLtC+JCQs=
X-Google-Smtp-Source: AGHT+IGMRkqIbG5o7brARmDFog6v0n/Ahy/BlP+rQV6zNOKRp9VjNQlBAzCX1ndUv5/TQuh+2lPkmg==
X-Received: by 2002:a05:651c:b93:b0:2cc:dedb:ab9e with SMTP id
 bg19-20020a05651c0b9300b002ccdedbab9emr2984879ljb.56.1705393968719; 
 Tue, 16 Jan 2024 00:32:48 -0800 (PST)
Received: from localhost (118-168-134-52.dynamic-ip.hinet.net.
 [118.168.134.52]) by smtp.gmail.com with ESMTPSA id
 k2-20020aa78202000000b006da8f6650a2sm8770698pfi.155.2024.01.16.00.32.48
 for <grub-devel@gnu.org>
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Tue, 16 Jan 2024 00:32:48 -0800 (PST)
Date: Tue, 16 Jan 2024 16:32:45 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: grub shell: unkown commands alwasy exit with zero code
Message-ID: <uqh4v75xigej3lfmsxobwhm4h5w5plorn2dlfj3tsj64nndjnx@qhai74tizvap>
References: <CALzkbDDTz5JayD+OE3gNznQchdckN6QFVrtHWaXaLGanVi4aoA@mail.gmail.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <CALzkbDDTz5JayD+OE3gNznQchdckN6QFVrtHWaXaLGanVi4aoA@mail.gmail.com>
Received-SPF: permerror client-ip=2a00:1450:4864:20::236;
 envelope-from=mchang@suse.com; helo=mail-lj1-x236.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gRnJpLCBKYW4gMTIsIDIwMjQgYXQgMDU6NTg6MDJQTSArMDEwMCwgSXR4YWthIHNlcnJhbm8g
d3JvdGU6Cj4gSGV5IGFsbCwKPiAKPiBJIG9wZW5lZCBhIGJ1ZyBiZWNhdXNlIHRoaXMgYmVoYXZp
b3VyIGRvZXNudCBzZWVtIGNvcnJlY3QgdG8gbWU6Cj4gCj4gaHR0cHM6Ly9zYXZhbm5haC5nbnUu
b3JnL2J1Z3MvPzY1MTU0Cj4gCj4gCj4gRXhhbXBsZToKPiAKPiBncnViPiBoZWxsbwo+IGVycm9y
OiAuLi8uLi9ncnViLWNvcmUvc2NyaXB0L2Z1bmN0aW9uLmM6MTE5OmNhbid0IGZpbmQgY29tbWFu
ZCBgaGVsbG8nLgo+IGdydWI+IGVjaG8gJD8KPiAwCj4gCj4gCj4gS2luZCBvZiB3ZWlyZCBiZWNh
dXNlIG9uIHRoZSBjb2RlIGl0IHNlZW1zIGxpa2UgaXRzIHJldHVybmluZyBhCj4gR1JVQl9FUlJf
VU5LTk9XTl9DT01NQU5EIHdoaWNoIHNob3VsZCBub3QgYmUgemVyby4gSSBoYWQgYSBxdWljayBs
b29rIGFuZAo+IG1heWJlIGl0cyBiZWN1YXNlIG9uIGxpbmUgMTAxOCBvZiBncnViLWNvcmUvc2Ny
aXB0L2V4ZWN1dGUuYyB3ZSBwcmludCB0aGUKPiBlcnJvciBidXQgYWx3YXlzIHJldHVybiAwCj4g
aHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9yZy9jZ2l0L2dydWIuZ2l0L3RyZWUvZ3J1Yi1jb3Jl
L3NjcmlwdC9leGVjdXRlLmMjbjEwMTgKPiAKPiBJcyB0aGlzIGV4cGVjdGVkIGJlaGF2aW91ciBv
ciBpcyBpdCBhIG1pc3Rha2UgYW5kIHdlIHNob3VsZCBub3Qgb25seSBwcmludAo+IHRoZSBlcnJv
ciBidXQgcmV0dXJuIHRoZSBhY3R1YWwgZXJyb3I/CgpUaGUgYmVoYXZpb3IgaXMgZXhwZWN0ZWQ6
IAoKaHR0cHM6Ly9naXQuc2F2YW5uYWguZ251Lm9yZy9jZ2l0L2dydWIuZ2l0L2NvbW1pdC8/aWQ9
YmMwMjhmMmY4Ni4KCkdpdmVuIHRoZSBsaW1pdGVkIGNvbnRleHQsIGl0IHJlbWFpbnMgdW5jbGVh
ciBpZiB0aGUgcmF0aW9uYWxlIGJlaGluZAp0aGlzIGNoYW5nZSBjYW4gYmUgZWFzaWx5IHJldHJh
Y2VkIHRvZGF5LgoKTXkgdGFrZSBpcyB0aGF0IHRoaXMgbW9kaWZpY2F0aW9uIG1heSBoYXZlIGJl
ZW4gaW1wbGVtZW50ZWQgdG8gc3VwcG9ydAp0aGUgY29udGludWVkIGZ1bmN0aW9uYWxpdHkgb2Yg
b2xkZXIgYGdydWIuY2ZnYCBmaWxlcywgZXZlbiBhZnRlcgpjZXJ0YWluIGNvbW1hbmRzIGhhdmUg
YmVlbiByZW1vdmVkLiBUaGlzIGVuc3VyZXMgY29tcGF0aWJpbGl0eSB3aXRoIHRoZQpsYXRlc3Qg
dmVyc2lvbiBvZiBHUlVCLiBBbHRlcm5hdGl2ZWx5LCBpdCBzZWVtcyByZWFzb25hYmxlIHRvIGhh
bHQKZXhlY3V0aW9uIHdoZW4gZW5jb3VudGVyaW5nIGEgbWlzc2luZyBjb21tYW5kLCBjb25zaWRl
cmluZyB0aGUgcG90ZW50aWFsCmNvbnNlcXVlbmNlIG9mIHN1Y2ggc2l0dWF0aW9ucy4KClRoYW5r
cywKTWljaGFlbAoKPiAKPiBDaGVlcnMsCj4gSXR4YWthCgo+IF9fX19fX19fX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fCj4gR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKPiBH
cnViLWRldmVsQGdudS5vcmcKPiBodHRwczovL2xpc3RzLmdudS5vcmcvbWFpbG1hbi9saXN0aW5m
by9ncnViLWRldmVsCgoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19f
X19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8v
bGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
