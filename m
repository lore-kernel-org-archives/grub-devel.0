Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXB6I-0001fh-0a
	for mharc-grub-devel@gnu.org; Mon, 07 Apr 2014 11:04:42 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:47466)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WXB6F-0001eP-7C
	for grub-devel@gnu.org; Mon, 07 Apr 2014 11:04:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WXB69-0000cA-GR
	for grub-devel@gnu.org; Mon, 07 Apr 2014 11:04:39 -0400
Received: from mail-ob0-x234.google.com ([2607:f8b0:4003:c01::234]:33602)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1WXB69-0000bz-AQ
	for grub-devel@gnu.org; Mon, 07 Apr 2014 11:04:33 -0400
Received: by mail-ob0-f180.google.com with SMTP id wn1so6560656obc.25
	for <grub-devel@gnu.org>; Mon, 07 Apr 2014 08:04:32 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=5R8jyIs1ymkWLEF9uH8xqKtzFjcF9k+Z4biuEJD2Kp8=;
	b=HIAXhBSKDLacbFyjiZWMMNOg+F3jW5zR0BkzpBq/+cxletOfAtTlxURZmQtcPTxRj4
	0wBLnXqQDO3H8+M+DtfGkVEzvFfzlWZJyYuQvQYX/LuHdl4xo7H8vCdBax/tCK9SaZBR
	fuylRu0psAuh5m8/C91Sm9Ypt8o3RtKXFHa/d0W+OSo+aXGnDk0RCmEunRM7CznGIOcn
	xCvnstp3VPNVxI96q4afFJaCipjgRvKP+xFzngQqdNXzvlAkPam1lWdetpSGLkJiWVXI
	kAfQjy/VBixwT2ED50mVvhkH9CRDCSHpafxUR0I64zwjz/G0551ko/w6+QXxiL4nzmw1
	luQw==
MIME-Version: 1.0
X-Received: by 10.60.137.161 with SMTP id qj1mr1036110oeb.82.1396883071933;
	Mon, 07 Apr 2014 08:04:31 -0700 (PDT)
Received: by 10.182.161.116 with HTTP; Mon, 7 Apr 2014 08:04:31 -0700 (PDT)
In-Reply-To: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
Date: Mon, 7 Apr 2014 11:04:31 -0400
Message-ID: <CAKCeAn_9z27qCE3e6_BFNcYPDv5Jnrrz7hXKUE2bfPQGfMhB0A@mail.gmail.com>
Subject: Re: Patch to compile grub2 with Apple compiler
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b4143e44ba46c04f6752f0d
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c01::234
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
X-List-Received-Date: Mon, 07 Apr 2014 15:04:40 -0000

--047d7b4143e44ba46c04f6752f0d
Content-Type: text/plain; charset=UTF-8

On Monday, April 7, 2014, Yves Blusseau <blusseau@zetam.org> wrote:

> Hi,
>
> this is a patch to allow compilation of grub2 with Apple Compiler


Haven't looked at it yet, but if it works, I'd be major. Currently I have
to build GRUB on Linux when my current development machine is a Mac. This
will be a big development, at least for me.

--047d7b4143e44ba46c04f6752f0d
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Monday, April 7, 2014, Yves Blusseau &lt;<a href=3D"mailto:blusseau@zeta=
m.org">blusseau@zetam.org</a>&gt; wrote:<br><blockquote class=3D"gmail_quot=
e" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">=
Hi,<br>

<br>
this is a patch to allow compilation of grub2 with Apple Compiler</blockquo=
te><div><br></div><div>Haven&#39;t looked at it yet, but if it works, I&#39=
;d be major. Currently I have to build GRUB on Linux when my current develo=
pment machine is a Mac.=C2=A0This will be a big development, at least for m=
e.</div>

--047d7b4143e44ba46c04f6752f0d--

