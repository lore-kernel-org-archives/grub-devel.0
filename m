Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Js1rY-0007UW-0w
	for mharc-grub-devel@gnu.org; Fri, 02 May 2008 16:28:12 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Js1rW-0007Tj-Ef
	for grub-devel@gnu.org; Fri, 02 May 2008 16:28:10 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Js1rV-0007TT-3U
	for grub-devel@gnu.org; Fri, 02 May 2008 16:28:10 -0400
Received: from [199.232.76.173] (port=56851 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Js1rU-0007TQ-QU
	for grub-devel@gnu.org; Fri, 02 May 2008 16:28:08 -0400
Received: from ug-out-1314.google.com ([66.249.92.169])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alon.barlev@gmail.com>) id 1Js1rU-0003Mc-Je
	for grub-devel@gnu.org; Fri, 02 May 2008 16:28:08 -0400
Received: by ug-out-1314.google.com with SMTP id a2so131899ugf.48
	for <grub-devel@gnu.org>; Fri, 02 May 2008 13:28:04 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=F4tEiruKRrVr/8+gvHHjcgPaXNNnjm6N3HG6aSZeTVE=;
	b=V8Ukv7vunGWrHMt9DdJ0fWcTo/JxR/3/Y6IVEhutW9YZqgdkoHhGQOgsqJO3IaYe+lpDe9T7pKrkj/FUmFj3Qcd3QFn4MxKlVFSrM6jxVHSI2nfM8hw3lGGR5WEX9VxSjIDtw+dAhIZYftFctsf6jPRveEbUK8maIBLjNOi/HqM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=cFA+JpqJVtxRbMykV5+F02I1FCha0O+95PpyYz6yTjx3pgqfcV8OW7eqpxyxKTmw7shY994If5m8KB8fvX/tclQXMbfb/It0PcMzrUarekWoIlnloxiFXO1016x9XpzBA2VtlDsiYeYOpQPhANMTyiTEvseve21pF3P2ks7ugq0=
Received: by 10.67.20.11 with SMTP id x11mr424868ugi.29.1209760084057;
	Fri, 02 May 2008 13:28:04 -0700 (PDT)
Received: by 10.66.225.9 with HTTP; Fri, 2 May 2008 13:28:03 -0700 (PDT)
Message-ID: <9e0cf0bf0805021328m3b32d82bm44a90475bc76faf3@mail.gmail.com>
Date: Fri, 2 May 2008 23:28:04 +0300
From: "Alon Bar-Lev" <alon.barlev@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <481B6F20.7020908@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <200805021936.02614.alon.barlev@gmail.com>
	<481B4673.8060701@nic.fi>
	<9e0cf0bf0805020959xc8bbd57u889988bc2a2111ca@mail.gmail.com>
	<481B4A3A.5020305@nic.fi>
	<9e0cf0bf0805021017m40aad2ffk954ce2f5a6a475f4@mail.gmail.com>
	<481B57CB.5080702@nic.fi>
	<9e0cf0bf0805021110j678dd775qa9ad3de7a4974ff6@mail.gmail.com>
	<481B5D1B.5000803@nic.fi>
	<9e0cf0bf0805021203s53ac5727s131843ac6d54583@mail.gmail.com>
	<481B6F20.7020908@nic.fi>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH/DRAFT] Support linux boot protocol >= 2.02 long
	command-lines
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 02 May 2008 20:28:10 -0000

T24gNS8yLzA4LCBWZXNhIErDpMOkc2tlbMOkaW5lbiA8Y2hhYWNAbmljLmZpPiB3cm90ZToKPiA+
IEhvdyBkbyB5b3Ugc3dpdGNoIGZyb20gcmVzY3VlIHRvIG5vcm1hbCBtb2RlPwo+ID4KPgo+ICBZ
b3UgY2FuIHR5cGU6IG5vcm1hbAoKT2guLi4gSXQgaXMgYXZhaWxhYmxlIGF0IHlvdXIgcmVzY3Vl
LCBidXQgbm90IG1pbmUuCgo+ICBEaWQgeW91IHVzZSB0aGF0IGZsb3BweT8uLi4gRm9yIG1lIGl0
IGRpc3BsYXllZCB0aGUgbWVudS4gVGhlbiB3aXRoICdDJyB5b3UKPiBjYW4gZ28gdG8gbm9ybWFs
IG1vZGUgc2hlbGwuCgpTdXJlIQpUaGlzIEkga25vdy4KCj4gIFlvdSBoYXZlIHRvIHVzZSBsaW51
eCBjb21tYW5kIHRvIGxvYWQgbGludXgga2VybmVsOgo+ICBodHRwOi8vZ3J1Yi5lbmJ1Zy5vcmcv
Z3J1Yi5jZmcKClRyaWVkIHRoYXQgdG9vLi4uCgptZW51LT5jLT5saW51eCAoaGQwLDEpL2JsYQpl
cnJvcjogdW5rbm93biBkZXZpY2UKcmVzY3VlLT5scwooZmQwKSAoaGQwKSAoaGQxKQoKSSBndWVz
cyB0aGUgcGFydGl0aW9ucyBhcmUgbWlzc2luZz8KCkFsb24uCg==


