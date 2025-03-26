Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 94728C3600D
	for <grub-devel@archiver.kernel.org>; Wed, 26 Mar 2025 08:01:55 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1txLdX-0006cN-EW; Wed, 26 Mar 2025 03:57:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1txLar-00047O-Hd
 for grub-devel@gnu.org; Wed, 26 Mar 2025 03:54:34 -0400
Received: from mail-wr1-x430.google.com ([2a00:1450:4864:20::430])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1txLap-0006SN-B6
 for grub-devel@gnu.org; Wed, 26 Mar 2025 03:54:33 -0400
Received: by mail-wr1-x430.google.com with SMTP id
 ffacd0b85a97d-3996af42857so353744f8f.0
 for <grub-devel@gnu.org>; Wed, 26 Mar 2025 00:54:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1742975668; x=1743580468; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=3REaKMie36/TGqFxvgiagwiQZpRbOowIKIT6cLtun+s=;
 b=Qeeas1s/MBv3sB/tegOmrSQR6/2FEb257uerUdC63K7XxA4ynT2niiAkhrqdnM7iZE
 l3BkG1oybONHPZGs5ndYREd3wLRqFCU0GvQMWLEis6/zu+9q/0GHgufuVbD0KsQHHFeJ
 F8yI8r1Jqh6rmofjRw7/71oy2I/pmZFdQ9LQHI0o1yv3zLNzKzoHQcKi1cdzeOEN4UOs
 8MSdjxk8ngc5JN85TNzQPjXWxuQPC3zHEmJs90j027M9ERenRarkV0WicfhcfK550Ex8
 NH89e9LvIvmEZP/9OJexIpgYbI51C0gvglXeSdKbyWMX9N3Zy8/dFludij6ub2zbjXfH
 IKuA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742975668; x=1743580468;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=3REaKMie36/TGqFxvgiagwiQZpRbOowIKIT6cLtun+s=;
 b=dx1PjLPZn76AYlBpisN9qD0ThwF+dv0Z2QLdhanOz783e6ZE2YUuvf5Fuul8t+52rn
 ao5sous1CcUxF48lcfPb2gH+oN9U0o/LAufS8a91usV+Nsp5EXYomn4dhTwoL4lWCRVh
 gTg+VCjXNZMbY5fb+Er789rL/lakH8csEcgYSzBRZAFgIzNfI/WUh4hDOQTdXwRep6w6
 nWjjSBeTX+ZMtqpeLq3ui1TGSxVAJ90U3o76URU+f/xyx7MtAXXRG5jjg+Zj2/BcrLrT
 h4/ajyYTKR9ZMsnLcuaMjH2k+gzCVL7hPdBQa5G4Ro3qgk1umbSyxvHErfjj7PGOi9Yl
 JvBQ==
X-Gm-Message-State: AOJu0YzRBuLBVGCh97zs+KQt0xbUSC8AlMPFL41Lcumzq3jZa1KgW/5o
 ptS7ZU7bk56l7htXtdcKj+r7A2ELCxRa3Axu9AVVpSz62eWQbmob+GvFNbdadwY=
X-Gm-Gg: ASbGncv3RmowmOnJCEeJ9aQl02B1D0pyq/zuO08mll6KUT/vhX3LKqSEYB5zwRnUX/t
 sAAZ1Kj/fKA3iCwGjPJ6FpdQkLpWX1HXby/GCH0QnwF5kG1IrxHM4UuB4f9cCesgjqcRe65ATdn
 GRppl3FzRStXC6xcMFCjPA9/GD6UOh1FKH6sAiReVM8XAJxKKlBiZK4EpoKDqvXMSK6buJu5i8S
 If1qWHTKvfjT3HFmabLMSjuJzewkp2r9zgwlJTaTyHjZmloGpYmcXSsOxDj1QNAxbn8JpxGhP1g
 nqxqySfDRvdY63M/vfAScV7tnmXwyDukNDvoE0Yf3tPqcZ5b5W7zBFZqjD93wqCNcBZ/YGryCg=
 =
X-Google-Smtp-Source: AGHT+IEeuYf/RMumR47ZdVw1VjApfbT0CSQNxV4LEUe6t/+f1nrn3En/3tRITNg47K5Xgu3mCqL+tw==
X-Received: by 2002:a5d:64a9:0:b0:39a:c6d1:c343 with SMTP id
 ffacd0b85a97d-39acc44f0aemr1873596f8f.10.1742975668582; 
 Wed, 26 Mar 2025 00:54:28 -0700 (PDT)
Received: from GaryLaptop (111-240-132-80.dynamic-ip.hinet.net.
 [111.240.132.80]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-73905fab61dsm11547417b3a.30.2025.03.26.00.54.26
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 26 Mar 2025 00:54:27 -0700 (PDT)
Date: Wed, 26 Mar 2025 15:54:23 +0800
To: Daniel Kiper <daniel.kiper@oracle.com>
Subject: Re: [PATCH v4 05/12] tpm2_key_protector: Unseal key from a buffer
Message-ID: <3gv4jajfcmnsziim2rd7fmxqazzke76kq3yuovp7f7xuaaxjuh@nwvk2keskfs2>
References: <20250321075908.10523-1-glin@suse.com>
 <20250321075908.10523-6-glin@suse.com>
 <Z+LTPvn29zwyQcM5@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <Z+LTPvn29zwyQcM5@tomti.i.net-space.pl>
Received-SPF: pass client-ip=2a00:1450:4864:20::430;
 envelope-from=glin@suse.com; helo=mail-wr1-x430.google.com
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
 mchang@suse.com, patrick.colp@oracle.com,
 Stefan Berger <stefanb@linux.ibm.com>, jejb@linux.ibm.com,
 Glenn Washburn <development@efficientek.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVHVlLCBNYXIgMjUsIDIwMjUgYXQgMDU6MDE6MDJQTSArMDEwMCwgRGFuaWVsIEtpcGVyIHdy
b3RlOgo+IE9uIEZyaSwgTWFyIDIxLCAyMDI1IGF0IDAzOjU5OjAxUE0gKzA4MDAsIEdhcnkgTGlu
IHdyb3RlOgo+ID4gRXh0cmFjdCB0aGUgbG9naWMgdG8gaGFuZGxlIHRoZSBmaWxlIGJ1ZmZlciBm
cm9tIHRoZSBTUksgcmVjb3Zlcgo+ID4gZnVuY3Rpb24gdG8gcHJlcGFyZSB0byBsb2FkIHRoZSBz
ZWFsZWQga2V5IGZyb20gdGhlIE5WIGluZGV4IGhhbmRsZSwKPiA+IHNvIHRoZSBOViBpbmRleCBt
b2RlIGNhbiBzaGFyZSB0aGUgc2FtZSBjb2RlIHBhdGggaW4gdGhlIGxhdGVyIHBhdGNoLgo+ID4g
VGhlIFNSSyByZWNvdmVyIGZ1bmN0aW9uIG5vdyBvbmx5IHJlYWRzIHRoZSBmaWxlIGFuZCBzZW5k
cyB0aGUgZmlsZQo+ID4gYnVmZmVyIHRvIHRoZSBuZXcgZnVuY3Rpb24uCj4gPgo+ID4gQmVzaWRl
cyB0aGlzLCB0byBhdm9pZCBpbnRyb2R1Y2luZyBtb3JlIG9wdGlvbnMgZm9yIHRoZSBOViBpbmRl
eCBtb2RlLAo+ID4gdGhlIGZpbGUgZm9ybWF0IGlzIGRldGVjdGVkIGF1dG9tYXRpY2FsbHkgYmVm
b3JlIHVubWFyc2hhbGxpbmcgdGhlIGRhdGEsCj4gPiBzbyB0aGVyZSBpcyBubyBuZWVkIHRvIHVz
ZSB0aGUgY29tbWFuZCBvcHRpb24gdG8gc3BlY2lmeSB0aGUgZmlsZSBmb3JtYXQKPiA+IGFueW1v
cmUuIEluIG90aGVyIHdvcmRzLCAnLS10cG0ya2V5JyBhbmQgJy0ta2V5ZmlsZScgYXJlIHRoZSBz
YW1lIG5vdy4KPiAKPiBZb3UgYXJlIHJlZmVycmluZyB0byBsb25nIG9wdGlvbnMgaW4gdGhlIGNv
bW1pdCBtZXNzYWdlIGJ1dCBkb2N1bWVudGF0aW9uCj4gdXBkYXRlcyBkb2luZyBzb21lIHN0dWZm
IGFyb3VuZCBzaG9ydCBvbmVzLiBJIGNhbiB1bmRlcnN0YW5kIHRoZXkgYXJlCj4gZXF1aXZhbGVu
dCBidXQgSSB0aGluayB5b3Ugc2hvdWxkIGJlIGNvbnNpc3RlbnQgYW5kIHVzZSBzaG9ydCBmb3Jt
Cj4gZXZlcnl3aGVyZSBvciBib3RoIGluIHRoZSBjb21taXQgbWVzc2FnZS4KPiAKQWdyZWUuIE1p
eGluZyB0aGUgbG9uZyBhbmQgc2hvcnQgb3B0aW9ucyBpcyBjb25mdXNpbmcuIEknbGwgdXBkYXRl
IHRoZQpjb21taXQgbWVzc2FnZSB0byB1c2UgdGhlIHNob3J0IG9wdGlvbi4KCj4gQWRkaXRpb25h
bGx5LCBpdCBzZWVtcyB0byBtZSB0aGUgZG9jcyBtZW50aW9uIHNob3J0IG9yIGxvbmcgb3B0aW9u
cyBidXQKPiBkbyBub3Qgc2hvdyB0aGVyZSBhcmUgc29tZSBlcXVpdmFsZW50cy4gQW0gSSByaWdo
dD8gSWYgeWVzIEkgdGhpbmsgdGhpcwo+IHNob3VsZCBiZSBmaXhlZCBpbiBzZXBhcmF0ZSBwYXRj
aC4KPiAKV2hlbiB3cml0aW5nIHRoZSBkb2N1bWVudCwgSSBtYWlubHkgdXNlIHRoZSBzaG9ydCBv
cHRpb25zLiBTbyB5ZXMsIGl0Cm5lZWRzIHRvIGFkZHJlc3MgdGhlIGVxdWl2YWxlbnQgbG9uZyBv
cHRpb25zLiBJJ2xsIHVwZGF0ZSB0aGUgZG9jdW1lbnQuCgpHYXJ5IExpbgoKX19fX19fX19fX19f
X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZlbCBtYWlsaW5nIGxp
c3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9tYWlsbWFuL2xpc3Rp
bmZvL2dydWItZGV2ZWwK
