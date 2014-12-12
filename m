Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1XzPqu-0000a1-0q
	for mharc-grub-devel@gnu.org; Fri, 12 Dec 2014 08:01:48 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43747)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <victor.lowther@gmail.com>) id 1XzPqk-0000NX-3N
	for grub-devel@gnu.org; Fri, 12 Dec 2014 08:01:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <victor.lowther@gmail.com>) id 1XzPqe-0008UC-Ks
	for grub-devel@gnu.org; Fri, 12 Dec 2014 08:01:38 -0500
Received: from mail-qc0-x230.google.com ([2607:f8b0:400d:c01::230]:35557)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <victor.lowther@gmail.com>) id 1XzPqe-0008U8-CN
	for grub-devel@gnu.org; Fri, 12 Dec 2014 08:01:32 -0500
Received: by mail-qc0-f176.google.com with SMTP id i17so5402359qcy.7
	for <grub-devel@gnu.org>; Fri, 12 Dec 2014 05:01:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=rizU9CaGkHGfmOKrPJcRWbuyQZNUTmNGhWfr1QdSJxI=;
	b=HwrXBkistN2DHKt4gbEVtii9QnjzUXKy3owXr81w1XHbJOGxSJ4ErENzEMEIbZxrhc
	f6reMyyCXQUoAhr8truKWb4PIIe+qxmu6Ie0pjXVn1fq1rLOmt8RK3LbkEoQPDFJqNME
	BsrVJC3s2urgPgQ1oCGC0eT9cghhPSOXjLwLBe7BPHJomJ88B3+k6Sl4x5JHhWhrFzhk
	+nTWuZO7XFOed6PFUGxqnJPDC0atSRcAeD4nPOKYsWlqokgbfu4F5b7BEAzAWvblF4CO
	k5IfKHhrf4l0+xZ6jFZX747bBZkU5iS7QclJKThksObyABzU5l4kwo1jo1yI3hI82DKU
	Wngg==
MIME-Version: 1.0
X-Received: by 10.224.69.200 with SMTP id a8mr30363532qaj.40.1418389291667;
	Fri, 12 Dec 2014 05:01:31 -0800 (PST)
Received: by 10.140.101.195 with HTTP; Fri, 12 Dec 2014 05:01:31 -0800 (PST)
In-Reply-To: <20141212145436.198c0324@opensuse.site>
References: <CAMy6mNLUucwqZsypbZ=uU167TW0dU5OH-_GZ1u_JRxUmEAH=kA@mail.gmail.com>
	<20141212145436.198c0324@opensuse.site>
Date: Fri, 12 Dec 2014 07:01:31 -0600
Message-ID: <CAMy6mNJGQufnLox=seMPZFNs5p2b1OqdGZpx4EsvGhKNRkiAZw@mail.gmail.com>
Subject: Re: [PATCH] Allow nonstandard ports when specifying network protocols.
From: Victor Lowther <victor.lowther@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400d:c01::230
Cc: grub-devel@gnu.org
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 12 Dec 2014 13:01:46 -0000

On Fri, Dec 12, 2014 at 5:54 AM, Andrei Borzenkov <arvidjaar@gmail.com> wro=
te:
> =D0=92 Thu, 11 Dec 2014 13:58:04 -0600
> Victor Lowther <victor.lowther@gmail.com> =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>
>> There are usecases for running TFTP and HTTP on nonstandard ports.  This
>> patch allows you to specify nonstandard ports with the following syntax:

[ snip ]

> No, that's wrong. grub_net_open_real should not have any hardcoded
> dependencies on supported protocols. "pxe" and "pxe:" are just for
> compatibility with legacy configuration. Any new code should rely on
> protocol modules registration.

Er, it seemed like the natural place based on it being the only place where
the parsing happens.

Where should I put it then?

> Do not overcomplicate things. You just need to add additional server
> name parsing after protocol was extracted.

My familiarity with the grub codebase started on Tuesday -- I have no idea
what is overcomplicated and what is not.

> And please also update documentation to indicate new syntax.

Where are the docs?  Nothing jumped out at me when grepping through the
codebase.

