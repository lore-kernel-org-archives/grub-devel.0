Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Jryc3-0000Hs-6a
	for mharc-grub-devel@gnu.org; Fri, 02 May 2008 12:59:59 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Jryc1-0000HY-Ff
	for grub-devel@gnu.org; Fri, 02 May 2008 12:59:57 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Jrybz-0000HI-IF
	for grub-devel@gnu.org; Fri, 02 May 2008 12:59:56 -0400
Received: from [199.232.76.173] (port=60138 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Jrybz-0000HE-Bh
	for grub-devel@gnu.org; Fri, 02 May 2008 12:59:55 -0400
Received: from ug-out-1314.google.com ([66.249.92.172])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <alon.barlev@gmail.com>) id 1Jryby-0005Le-TU
	for grub-devel@gnu.org; Fri, 02 May 2008 12:59:55 -0400
Received: by ug-out-1314.google.com with SMTP id a2so85862ugf.48
	for <grub-devel@gnu.org>; Fri, 02 May 2008 09:59:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=wplu41TXGJ9CIVi25dzV5+AwrJpQN/Gjc3sYgb9SxnU=;
	b=wi0QdYDMSCE6MxIgDRaZbND8tcHgj0hiDUKEs9cN8ZeAH6b0Ztu8k53sXATt8vagFBq0H4ERWS4peAO/B5RBWBLYanj4OOb5IO2LB8JOKUYt5yTPfTk/r4QU+dPiBUlEfRXDQlMzfO3WmmM68Byi9atlgp2spZBLyYwUptd3+Qs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=cdozFREPjoATYxysTIs/hMclC4Ecwrgn9d9xaopyzhx2c5VEKdmsHlgGZ7gtb/ceuy+OKqRy5VvsVKfIqqVJmlYZZZlXiyUFCOfD5TpFQAMAo4PL/2BTH3NwGwJHq9p7ZZrSFnrHkI9jP38g/9siWxQ3A/k55fenHy9XmxvIv+s=
Received: by 10.67.115.19 with SMTP id s19mr169414ugm.70.1209747593378;
	Fri, 02 May 2008 09:59:53 -0700 (PDT)
Received: by 10.66.225.9 with HTTP; Fri, 2 May 2008 09:59:53 -0700 (PDT)
Message-ID: <9e0cf0bf0805020959xc8bbd57u889988bc2a2111ca@mail.gmail.com>
Date: Fri, 2 May 2008 19:59:53 +0300
From: "Alon Bar-Lev" <alon.barlev@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <481B4673.8060701@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: base64
Content-Disposition: inline
References: <200805021936.02614.alon.barlev@gmail.com>
	<481B4673.8060701@nic.fi>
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
X-List-Received-Date: Fri, 02 May 2008 16:59:58 -0000

T24gNS8yLzA4LCBWZXNhIErDpMOkc2tlbMOkaW5lbiA8Y2hhYWNAbmljLmZpPiB3cm90ZToKPiAg
SGkgQWxvbiwKPgo+ICBTbyB3aGVuIGRpZCB2bXdhcmUgc3RvcCB3b3JraW5nPyBDYW4geW91IHRl
bGwgbWUgd2hhdCB5b3UgZGlkIHRyeSB0byBkbyB0bwo+IGdldCBpdCB3b3JraW5nPyBJIGhhdmUg
b25lIHZtd2FyZSBoZXJlIGhhbmR5IHNvIEkgY291bGQgdHJ5IGl0IG91dC4KPgo+ICBUaGFua3Ms
Cj4gIFZlc2EgSsOkw6Rza2Vsw6RpbmVuCgpIaSEKClN0b3BwZWQgd29ya2luZyB3aGVuIEkgaW5z
dGFsbGVkIGdydWItMiA6KQpXb3JraW5nIGZpbmUgd2l0aCBncnViLTEuCgpJIGFtIHVzaW5nIHZt
d2FyZS1zZXJ2ZXItMS4wLjUuODAxODcsIHdpdGggaWRlIGNvbmZpZ3VyYXRpb24gYWxzbyBmb3Ig
ZGlza3MuCgpCdXQgYW55d2F5Li4uIFdoeSBkb24ndCBJIGdldCBsc3BjaSBjb21tYW5kIGF2YWls
YWJsZSBpZiBJIGFkZGVkIHRoaXMKdG8gZ3J1Yi1pbnN0YWxsIGFuZCBzZWUgaXQgbG9hZGVkIGlu
IGxzbW9kIG91dHB1dD8KCkFsb24uCg==


