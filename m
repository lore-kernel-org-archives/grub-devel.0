Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1WXRtQ-00085B-3Y
	for mharc-grub-devel@gnu.org; Tue, 08 Apr 2014 05:00:32 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:41609)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXRtN-0007zo-LP
	for grub-devel@gnu.org; Tue, 08 Apr 2014 05:00:30 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXRtL-0001Tw-UG
	for grub-devel@gnu.org; Tue, 08 Apr 2014 05:00:29 -0400
Received: from mail-yk0-x22b.google.com ([2607:f8b0:4002:c07::22b]:49080)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1WXRtL-0001TS-Og
	for grub-devel@gnu.org; Tue, 08 Apr 2014 05:00:27 -0400
Received: by mail-yk0-f171.google.com with SMTP id q9so530711ykb.16
	for <grub-devel@gnu.org>; Tue, 08 Apr 2014 02:00:27 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=EVRSvDnwoRKwVrwmPMT+F8bkSqlNW9Z9VW8mMLWIQvo=;
	b=bc7SHk3B1JtCY6FMnpzCX9R5DF+W5ODA/SWT7KuXPgZReiji9ddGPhzPU5VfkxV6Wk
	6kSo8H75kR/gen58Tpjyd6s/ft7A40KrCvZKNN0WnxCW3GTGy28VlW4cYokrO2BBYipF
	EgfIoO++NYZ610zBuPjESnlWg7dkntenIEhAKp3sd8EGNINChj26i29kWNcn4dweyDui
	j/4sphBETmJA3uwfbAWvyvMNRMjtNao31ZfiSdNdELBH8ntt/8a3xdgop+LsKAChEZBU
	ntNTqOLMdqY3G65cPjI/ot+AuwZPuYS+ip8vD4OsFaLppGYUW940+yzCZrZnC3XXbKYv
	PlJw==
MIME-Version: 1.0
X-Received: by 10.236.149.211 with SMTP id x59mr3639150yhj.34.1396947627236;
	Tue, 08 Apr 2014 02:00:27 -0700 (PDT)
Received: by 10.170.65.84 with HTTP; Tue, 8 Apr 2014 02:00:27 -0700 (PDT)
Received: by 10.170.65.84 with HTTP; Tue, 8 Apr 2014 02:00:27 -0700 (PDT)
In-Reply-To: <8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>
References: <6B5724B7-1255-40AA-8CA7-FF60CA96AB57@zetam.org>
	<534301C7.9060306@gmail.com>
	<8A285E3D-F116-4C77-8075-AC00FBC6C338@zetam.org>
Date: Tue, 8 Apr 2014 11:00:27 +0200
Message-ID: <CAEaD8JNS6W=UukDNSVzT5V7vXRfQG39vJRj=9QK6aaZrx2Rf1A@mail.gmail.com>
Subject: Re: Patch to compile grub2 with Apple compiler
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf303a2f0517622c04f68437ee
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4002:c07::22b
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
X-List-Received-Date: Tue, 08 Apr 2014 09:00:31 -0000

--20cf303a2f0517622c04f68437ee
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On 8 Apr 2014 10:55, "Yves Blusseau" <blusseau@zetam.org> wrote:
>
> Hi Vladimir,
>
> this patch is needed because the declaration of __bzero must made also
for non util AND util compilation: __bzero is used in compilation of
grub-core/kern/misc.c (line 546).
>
> Without this patch we have this error: http://pastebin.com/aiPGcte0
> So the declaration must be made even if GRUB_UTIL is defined.
>
Not true. You just need to guard implementation as well
> Regards,
> Yves
>
> Le 7 avr. 2014 =C3=A0 21:51, Vladimir '=CF=86-coder/phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :
>
> > On 07.04.2014 13:21, Yves Blusseau wrote:
> >> Hi,
> >>
> >> this is a patch to allow compilation of grub2 with Apple Compiler
> >>
> >>
> > Why do you need this patch? __bzero shouldn't need any special tratemen=
t
> > in GRUB_UTIL case.
> >>
> >>
> >>
> >> Regards,
> >> Yves Blusseau
> >>
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> https://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--20cf303a2f0517622c04f68437ee
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr"><br>
On 8 Apr 2014 10:55, &quot;Yves Blusseau&quot; &lt;<a href=3D"mailto:blusse=
au@zetam.org">blusseau@zetam.org</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi Vladimir,<br>
&gt;<br>
&gt; this patch is needed because the declaration of __bzero must made also=
 for non util AND util compilation: __bzero is used in compilation of grub-=
core/kern/misc.c (line 546).<br>
&gt;<br>
&gt; Without this patch we have this error: <a href=3D"http://pastebin.com/=
aiPGcte0">http://pastebin.com/aiPGcte0</a><br>
&gt; So the declaration must be made even if GRUB_UTIL is defined.<br>
&gt;<br>
Not true. You just need to guard implementation as well<br>
&gt; Regards,<br>
&gt; Yves<br>
&gt;<br>
&gt; Le 7 avr. 2014 =C3=A0 21:51, Vladimir &#39;=CF=86-coder/phcoder&#39; S=
erbinenko &lt;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt=
; a =C3=A9crit :<br>
&gt;<br>
&gt; &gt; On 07.04.2014 13:21, Yves Blusseau wrote:<br>
&gt; &gt;&gt; Hi,<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; this is a patch to allow compilation of grub2 with Apple Comp=
iler<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt; Why do you need this patch? __bzero shouldn&#39;t need any specia=
l tratement<br>
&gt; &gt; in GRUB_UTIL case.<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; Regards,<br>
&gt; &gt;&gt; Yves Blusseau<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt;<br>
&gt; &gt;&gt; _______________________________________________<br>
&gt; &gt;&gt; Grub-devel mailing list<br>
&gt; &gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><=
br>
&gt; &gt;&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel"=
>https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt; &gt;&gt;<br>
&gt; &gt;<br>
&gt; &gt;<br>
&gt; &gt; _______________________________________________<br>
&gt; &gt; Grub-devel mailing list<br>
&gt; &gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; &gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">htt=
ps://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel">https://=
lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
</p>

--20cf303a2f0517622c04f68437ee--

