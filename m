Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ah0Oa-0005gi-E9
	for mharc-grub-devel@gnu.org; Fri, 18 Mar 2016 15:49:16 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:37162)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ah0OX-0005co-Iw
	for grub-devel@gnu.org; Fri, 18 Mar 2016 15:49:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ah0OW-0003To-Dm
	for grub-devel@gnu.org; Fri, 18 Mar 2016 15:49:13 -0400
Received: from mail-wm0-x22b.google.com ([2a00:1450:400c:c09::22b]:34372)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>)
	id 1ah0OT-0003TK-Na; Fri, 18 Mar 2016 15:49:09 -0400
Received: by mail-wm0-x22b.google.com with SMTP id p65so82736995wmp.1;
	Fri, 18 Mar 2016 12:49:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=8QZAFnmkS328xZU6I2H2+KCGXbdI9lkO/n/A+Jjm6Jk=;
	b=o0uXZ++CkBouKCbQnEd/tw6PCGsqS/kkhSWBXDj9/yJv+2ld2NfbQIDOYFQ1vi7IIH
	2CLWQd+sXKlxPxMzz4H9p3PUpEvDAsHHC9kwSktk/ieruu70aG86zNDlKbgBmh881VtJ
	JV8o5j3BTqJCFiAu89DMZEf2CZ5zjaBArKrE0446kdOzEUzgGT4Rql/s7RlRMurPBQYC
	OucCWerrna3rVApmBny4+6ObJDvOjxv//Y3t8z/8kwzmtQDn7WjMhXH7hEHwwtsfBuh0
	afy1g/Idfcp7WMq1YS4c/3a2ZG4R0Mna2boEjbIJIuYCc1VDo6W0x4rPqZ8A43FZXGas
	Jzeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=8QZAFnmkS328xZU6I2H2+KCGXbdI9lkO/n/A+Jjm6Jk=;
	b=iR5N7nXclauEQpUg/jAwy5lu2hpGxZDnjrKmx7UZK6GUgSpFW6J5eebqR3pFF5pSGL
	Da4rsghvAv5AByVFdiFS++nHTG3pu5MO1ykUEEjj/dxBT0FTI8GFKOD5PUyAsf/q4MFC
	4IhPIX3CcHoEUvuApPyuzIbB8MwP0xc5THBQqAWkIsqw7fEMTnpSjo79B+qX8wxFR2JN
	FFagffuOfdcSe4DhssjfUXNRk81HxypbBcwEt+p1pNDxTGHIVStk7SslQzWIKRmUBqX1
	yci+pzPCyul6ZMbx0ZBQnfPO8fh/uZvAy3N41ZQJSN4WmYzjCosIt5SI08jSydL6y3y2
	e6rg==
X-Gm-Message-State: AD7BkJIA2n20lBj9I/ZWAScOVMCnHHTsMcdCI4O96dSSQR7zLzyooM5quEJlG+wAAzqCYOLk62oP75w+Jec6Fw==
X-Received: by 10.28.93.79 with SMTP id r76mr1159497wmb.32.1458330548678; Fri,
	18 Mar 2016 12:49:08 -0700 (PDT)
MIME-Version: 1.0
References: <20160312195423.GS17281@wolfman.devio.us>
	<56E4FD87.1040009@gmail.com>
	<20160314181957.GV17281@wolfman.devio.us> <56E706FC.4000905@gmail.com>
	<20160317101239.GY17281@wolfman.devio.us> <56EAD33C.2020805@gmail.com>
	<CAEaD8JMs_H8bXes6jhKZ9NRvE5bo2g-V65enCcUZNotyoCQGsw@mail.gmail.com>
	<56EAD654.9080509@gmail.com> <20160317205641.GB32407@wolfman.devio.us>
	<56EB7577.2010503@gmail.com> <20160318130142.GE32407@wolfman.devio.us>
	<56EC3279.2020909@gmail.com>
In-Reply-To: <56EC3279.2020909@gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 18 Mar 2016 19:48:58 +0000
Message-ID: <CAEaD8JPNp=_bkS9Ovfkq6qf9ak0Ji94hHJ1BLPgGxHcg67Ez7Q@mail.gmail.com>
Subject: Re: [openbsd] 2.02-beta3: build fails - getroot.c:(.text+0x2b):
	undefined reference to `getrawpartition'
To: Andrei Borzenkov <arvidjaar@gmail.com>, Jiri B <jirib@devio.us>
Content-Type: multipart/alternative; boundary=001a1145b40c51b8f2052e580ab9
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22b
Cc: bug-grub@gnu.org, The development of GNU GRUB <grub-devel@gnu.org>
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
X-List-Received-Date: Fri, 18 Mar 2016 19:49:14 -0000

--001a1145b40c51b8f2052e580ab9
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

If it solves the problem, go ahead

Le ven. 18 mars 2016 17:53, Andrei Borzenkov <arvidjaar@gmail.com> a =C3=A9=
crit :

> 18.03.2016 16:01, Jiri B =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > On Fri, Mar 18, 2016 at 06:26:47AM +0300, Andrei Borzenkov wrote:
> >>> [...]
> >>>   CFLAGS=3D-ftrampolines -fno-stack-protector -fno-pie -nopie
> >>>
> >>> So I gave it a try and it seems better (?)
> >>>
> >>> $ ls -l
> /home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd64/usr/local/lib/grub/i3=
86-pc/
> lzma_decompress.im*
> >>> -rwxr-xr-x  1 jirib  wheel  3068 Mar 17 21:45
> /home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd64/usr/local/lib/grub/i3=
86-pc/lzma_decompress.image*
> >>> -rw-r--r--  1 jirib  wheel  2832 Mar 17 21:45
> /home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd64/usr/local/lib/grub/i3=
86-pc/lzma_decompress.img
> >>>
> >>> $ objdump -f
> /home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd64/usr/local/lib/grub/i3=
86-pc/lzma_decompress.image
> >>>
> >>>
> /home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd64/usr/local/lib/grub/i3=
86-pc/lzma_decompress.image:
>    file format elf32-i386
> >>> architecture: i386, flags 0x00000002:
> >>> EXEC_P
> >>> start address 0x00008200
> >>>
> >>> It is OK?
> >>>
> >>
> >> It certainly looks better than before. Does it actually work?
> >>
> >> We aready use -fno-PIE, looks like we need to explicitly check for
> >> -fno-pie as well.
> >
> > I just booted OpenBSD from "native OpenBSD" grub2:
> >
>
> Good. Please test attached patch.
>
> @Vladimir: I was unsure whether to add explicit -fpie test, but at the
> end I do not see what it buys us. Both options have been introduced at
> the same time and we want neither enabled. Current test covers both.
>
> Is it OK to commit?
>

--001a1145b40c51b8f2052e580ab9
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">If it solves the problem, go ahead</p>
<br><div class=3D"gmail_quote"><div dir=3D"ltr">Le ven. 18 mars 2016 17:53,=
 Andrei Borzenkov &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmai=
l.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote=
" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">1=
8.03.2016 16:01, Jiri B =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; On Fri, Mar 18, 2016 at 06:26:47AM +0300, Andrei Borzenkov wrote:<br>
&gt;&gt;&gt; [...]<br>
&gt;&gt;&gt;=C2=A0 =C2=A0CFLAGS=3D-ftrampolines -fno-stack-protector -fno-p=
ie -nopie<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; So I gave it a try and it seems better (?)<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; $ ls -l /home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd64/us=
r/local/lib/grub/i386-pc/<a href=3D"http://lzma_decompress.im" rel=3D"noref=
errer" target=3D"_blank">lzma_decompress.im</a>*<br>
&gt;&gt;&gt; -rwxr-xr-x=C2=A0 1 jirib=C2=A0 wheel=C2=A0 3068 Mar 17 21:45 /=
home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd64/usr/local/lib/grub/i386-=
pc/lzma_decompress.image*<br>
&gt;&gt;&gt; -rw-r--r--=C2=A0 1 jirib=C2=A0 wheel=C2=A0 2832 Mar 17 21:45 /=
home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd64/usr/local/lib/grub/i386-=
pc/lzma_decompress.img<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; $ objdump -f /home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd=
64/usr/local/lib/grub/i386-pc/lzma_decompress.image<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; /home/jirib/openbsd/pobj/grub-2.02-beta3/fake-amd64/usr/local/=
lib/grub/i386-pc/lzma_decompress.image:=C2=A0 =C2=A0 =C2=A0file format elf3=
2-i386<br>
&gt;&gt;&gt; architecture: i386, flags 0x00000002:<br>
&gt;&gt;&gt; EXEC_P<br>
&gt;&gt;&gt; start address 0x00008200<br>
&gt;&gt;&gt;<br>
&gt;&gt;&gt; It is OK?<br>
&gt;&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; It certainly looks better than before. Does it actually work?<br>
&gt;&gt;<br>
&gt;&gt; We aready use -fno-PIE, looks like we need to explicitly check for=
<br>
&gt;&gt; -fno-pie as well.<br>
&gt;<br>
&gt; I just booted OpenBSD from &quot;native OpenBSD&quot; grub2:<br>
&gt;<br>
<br>
Good. Please test attached patch.<br>
<br>
@Vladimir: I was unsure whether to add explicit -fpie test, but at the<br>
end I do not see what it buys us. Both options have been introduced at<br>
the same time and we want neither enabled. Current test covers both.<br>
<br>
Is it OK to commit?<br>
</blockquote></div>

--001a1145b40c51b8f2052e580ab9--

