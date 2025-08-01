Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 70AA7C87FD2
	for <grub-devel@archiver.kernel.org>; Fri,  1 Aug 2025 01:37:58 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uhehz-0006QF-UA; Thu, 31 Jul 2025 21:37:19 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uheVt-0006hf-KR
 for grub-devel@gnu.org; Thu, 31 Jul 2025 21:24:51 -0400
Received: from mail-wr1-x436.google.com ([2a00:1450:4864:20::436])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <glin@suse.com>) id 1uheVr-0005r9-93
 for grub-devel@gnu.org; Thu, 31 Jul 2025 21:24:48 -0400
Received: by mail-wr1-x436.google.com with SMTP id
 ffacd0b85a97d-3b7910123a0so1491376f8f.1
 for <grub-devel@gnu.org>; Thu, 31 Jul 2025 18:24:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1754011484; x=1754616284; darn=gnu.org;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date:from:to
 :cc:subject:date:message-id:reply-to;
 bh=4oGnBn9h8KCxa4uV3/ycR2kRCXi1nn0hhhSKNcV7iXs=;
 b=EVB3+8aPvuVNwj6SAs4/PhIA+7VisT7tdMsimKR5mtgS6xsaOvaGCghwEvWE7071HO
 /N6l1XNp0oovmMPwvyraJgCqKfh6wp3NTgNWanbGfJ4kZnrHitLwdI6fXmqwC61E59zl
 l4paFjkUrbdsWkiaU/FS2oCyQkHNjNR4RId2uRgpYDmF4cK1OyXOzIeZHoU3kKnuHqsb
 OXm2FeBEY9ox4clszb6qkSf4etTuoA/Ov8p2SRQ0GLRrzNJ125+zT6bU5tW/7gFKULYa
 RXivwawqMCTz8hHtZjR/QgBRPU/tbtSgjdYv9LgHlhZJrDaKKrAY0FQYkR4ZzYnXwQXq
 WSTg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1754011484; x=1754616284;
 h=in-reply-to:content-transfer-encoding:content-disposition
 :mime-version:references:message-id:subject:cc:to:from:date
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=4oGnBn9h8KCxa4uV3/ycR2kRCXi1nn0hhhSKNcV7iXs=;
 b=ecJLfu3uM2JkBLOf79hOti0CNdEOwOiH3hRwWgT0CGydFNaVgmwLEQ5Ye9729vTtXC
 InaqsCZ7CdD1WqnRbgmB2/inJlqIkiWuKUzRAc4cUMLE+NmK4dHnXvhF4mzIKe7UfqkR
 GCg9rYz0RACxKXnR5HqI9fk3G1oz6Y6KQTO2akJqcz5b3LSyH9IuA4QWhq4HD21YW3nf
 kenhd49OJwpRgGFPVMXFyR6blQAwXoRJijQC7hEJaxPmJLaou1VnxAaMZMP4eP8YyyDm
 04Vy2HId1Hr7nqLytLdKQ2HrybK5furkdPrXl+VW+p/L9NyoFY9p4vKqGSJUXBgSJO+g
 YVXQ==
X-Gm-Message-State: AOJu0Yz6wi/j2tNxRr/itZOStVWGPASTQwa6FW91IncPcL67TJUVaQFz
 Qh6xhxG0tfIXKtQgeOoBPCgTZqOKjBXUmDQpetO/sd5wZsiaJDyxOE/6lHYuxz/QGsg=
X-Gm-Gg: ASbGncsNheQBfvrBOK4hUuSMxRI6QAI05QdklqEs5rsDAK3cL2uOXtQ0wS+Fag808lH
 8zxhzB9iPQBq0FCJmVpPzQbZy2tqtwLkAJ9smmhg11ISj8NsYij25Ezr6ZAvWj5rb8b9YAQstUP
 8twDBMagwqMim4ssYgvkLdpI73hu0rcrzYzIwX64Un8+W+93vvguwYi+krclaBnHc64tDNguSn/
 VFb/+p0C0UyhPFO+nJGcsAO2zocM/F8KK0t/LkdnBuSr5Uj02RySCZAf2WMr0YCU9lLVkjbHc8C
 XmEojuwg9Eu6o4p96r61PYklS/4lntFhooUA9V8svKFt6VuT9KsasX4xqVR+h134gjWDh5Q1qOL
 iMfaTm6pWA+37sisrWLJrf8bHrpl5lTeWBEmXxgShLrrEbiSlm7whnKT+RmRhrQ==
X-Google-Smtp-Source: AGHT+IEHUpagOB0Jgr8ViBRyVClv/y/K7l4rFQwPkw3P8nVS8ei3jusw7WnMmAAGwuWI5YTr10zarg==
X-Received: by 2002:a05:6000:2884:b0:3b7:9a01:e4fb with SMTP id
 ffacd0b85a97d-3b79a01e842mr5769290f8f.46.1754011484580; 
 Thu, 31 Jul 2025 18:24:44 -0700 (PDT)
Received: from GaryLaptop (111-240-130-25.dynamic-ip.hinet.net.
 [111.240.130.25]) by smtp.gmail.com with ESMTPSA id
 d9443c01a7336-241e8976faesm28721335ad.90.2025.07.31.18.24.41
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 31 Jul 2025 18:24:44 -0700 (PDT)
Date: Fri, 1 Aug 2025 09:24:38 +0800
To: Sudhakar Kuppusamy <sudhakar@linux.ibm.com>
Subject: Re: [PATCH v4 04/23] pgp: Factor out rsa_pad
Message-ID: <pdsxn5tbzxbz3p45jtujei434nekvxhz6djoczrgsywtrruv2m@h77b2ag4llcn>
References: <20250709114540.58608-1-sudhakar@linux.ibm.com>
 <20250709114540.58608-5-sudhakar@linux.ibm.com>
 <acdil3f6co7tkbwxedle26zg4aezxmq2vg4rqb74yhae2ewgd6@4qfpx2evglvv>
 <B45B2B86-441F-497E-ADFD-DD657F839D35@linux.ibm.com>
MIME-Version: 1.0
Content-Disposition: inline
In-Reply-To: <B45B2B86-441F-497E-ADFD-DD657F839D35@linux.ibm.com>
Received-SPF: pass client-ip=2a00:1450:4864:20::436;
 envelope-from=glin@suse.com; helo=mail-wr1-x436.google.com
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
 jan.setjeeilers@oracle.com, julian.klode@canonical.com,
 mate.kukri@canonical.com, pjones@redhat.com, msuchanek@suse.com,
 mlewando@redhat.com, nayna@linux.ibm.com, ltcgcw@linux.vnet.ibm.com,
 ssrish@linux.ibm.com, stefanb@linux.ibm.com, avnish@linux.ibm.com,
 Daniel Axtens <dja@axtens.net>, Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: base64
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

T24gVGh1LCBKdWwgMzEsIDIwMjUgYXQgMDU6MzE6NDlQTSArMDUzMCwgU3VkaGFrYXIgS3VwcHVz
YW15IHdyb3RlOgo+IAo+IAo+ID4gT24gMjQgSnVsIDIwMjUsIGF0IDI6MjXigK9QTSwgR2FyeSBM
aW4gPGdsaW5Ac3VzZS5jb20+IHdyb3RlOgo+ID4gCj4gPiBPbiBXZWQsIEp1bCAwOSwgMjAyNSBh
dCAwNToxNToyMVBNICswNTMwLCBTdWRoYWthciBLdXBwdXNhbXkgd3JvdGU6Cj4gPj4gRnJvbTog
RGFuaWVsIEF4dGVucyA8ZGphQGF4dGVucy5uZXQ+Cj4gPj4gCj4gPj4gcnNhX3BhZCBkb2VzIHRo
ZSBQS0NTIzEgdjEuNSBwYWRkaW5nIGZvciB0aGUgUlNBIHNpZ25hdHVyZSBzY2hlbWUuCj4gPj4g
V2Ugd2FudCB0byB1c2UgaXQgaW4gb3RoZXIgUlNBIHNpZ25hdHVyZSB2ZXJpZmljYXRpb24gYXBw
bGljYXRpb25zLgo+ID4+IAo+ID4+IEkgY29uc2lkZXJlZCBhbmQgcmVqZWN0ZWQgcHV0dGluZyBp
dCBpbiBsaWIvY3J5cHRvLmMuIFRoYXQgZmlsZSBkb2Vzbid0Cj4gPj4gY3VycmVudGx5IHJlcXVp
cmUgYW55IE1QSSBmdW5jdGlvbnMsIGJ1dCByc2FfcGFkIGRvZXMuIFRoYXQncyBub3Qgc28KPiA+
PiBtdWNoIG9mIGEgcHJvYmxlbSBmb3IgdGhlIGdydWIga2VybmVsIGFuZCBtb2R1bGVzLCBidXQg
Y3J5cHRvLmMgYWxzbwo+ID4+IGdldHMgYnVpbHQgaW50byBhbGwgdGhlIGdydWIgdXRpbGl0aWVz
LiBTbyAtIGRlc3BpdGUgdGhlIHV0aWxzIG5vdAo+ID4+IHVzaW5nIGFueSBhc3ltbWV0cmljIGNp
cGhlcnMgLSAgd2Ugd291bGQgbmVlZCB0byBidWlsdCB0aGUgZW50aXJlIE1QSQo+ID4+IGluZnJh
c3RydWN0dXJlIGluIHRvIHRoZW0uCj4gPj4gCj4gPj4gQSBiZXR0ZXIgYW5kIHNpbXBsZXIgc29s
dXRpb24gaXMganVzdCB0byBzcGluIHJzYV9wYWQgb3V0IGludG8gaXRzIG93bgo+ID4+IFBLQ1Mj
MSB2MS41IG1vZHVsZS4KPiA+PiAKPiA+IAo+ID4gVGhlIGxpYmdjcnlwdCAxLjExLjAgcGF0Y2hl
cyB3ZXJlIG1lcmdlZCByZWNlbnRseSwgYW5kIGl0IHNlZW1zIG5vdAo+ID4gbmVjZXNzYXJ5IHRv
IGZhY3RvciBvdXQgcnNhX3BhZCBhbnltb3JlLiBUaGUgdmVyaWZpY2F0aW9uIGNhbiBiZSBkb25l
Cj4gPiB3aXRoIFMtZXhwcmVzc2lvbiBsaWtlIHRoaXM6Cj4gPiAKPiA+IF9nY3J5X3NleHBfYnVp
bGQgKCZzX3NpZywgTlVMTCwgIihzaWctdmFsKHJzYShzICVNKSkpIiwgc2ktPnNpZ19tcGkpOwo+
ID4gX2djcnlfc2V4cF9idWlsZCAoJnNfZGF0YSwgTlVMTCwgIihkYXRhIChmbGFncyBwa2NzMSko
aGFzaCAlcyAlYikpIiwgc2ktPmhhc2gtPm5hbWUsIHNpLT5oYXNoLT5tZGxlbiwgaGFzaCk7Cj4g
PiBfZ2NyeV9zZXhwX2J1aWxkICgmc19rZXksIE5VTEwsICIocHVibGljLWtleShyc2EobiVNKShl
JU0pKSkiLCBjZXJ0LT5tcGlzWzBdLCBjZXJ0LT5tcGlzWzFdKTsKPiA+IF9nY3J5X3B1YmtleV9z
cGVjX3JzYS52ZXJpZnkgKHNfc2lnLCBzX2RhdGEsIHNfa2V5KTsKPiA+IAo+ID4gR2FyeSBMaW4K
PiAKPiBIaSBHYXJ5IExpbiwKPiAKPiBUaGFua3MgZm9yIHBvaW50aW5nIHRoaXMgb3V0LiBVcGRh
dGVkIHRoZSBwYXRjaCB0byByZWZsZWN0IHRoaXMgY2hhbmdlIG9uIHY1IChodHRwczovL2xpc3Rz
LmdudS5vcmcvYXJjaGl2ZS9odG1sL2dydWItZGV2ZWwvMjAyNS0wNy9tc2cwMDEzNy5odG1sKS4K
PiBBbmQgYWxzbyByZWNlbnRseSBwb3N0ZWQgdjYuIEFwcHJlY2lhdGUgdGhlIGhlYWRzLXVwIQo+
IApPb3BzLCBJIG92ZXJsb29rZWQgdjUuIFRoYW5rcyBmb3IgdXBkYXRpbmcgdGhlIHBhdGNoIQoK
R2FyeSBMaW4KCj4gVjY6Cj4gaHR0cHM6Ly9saXN0cy5nbnUub3JnL2FyY2hpdmUvaHRtbC9ncnVi
LWRldmVsLzIwMjUtMDcvbXNnMDAyNTUuaHRtbAo+IAo+IAo+IFRoYW5rcywKPiBTdWRoYWthcgo+
IAoKX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1k
ZXZlbCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9y
Zy9tYWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK
