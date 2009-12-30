Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NPoTU-0000lO-Kx
	for mharc-grub-devel@gnu.org; Tue, 29 Dec 2009 21:39:48 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NPoTS-0000jP-8t
	for grub-devel@gnu.org; Tue, 29 Dec 2009 21:39:46 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NPoTN-0000dh-Tw
	for grub-devel@gnu.org; Tue, 29 Dec 2009 21:39:45 -0500
Received: from [199.232.76.173] (port=39685 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NPoTN-0000dM-KY
	for grub-devel@gnu.org; Tue, 29 Dec 2009 21:39:41 -0500
Received: from mail-gx0-f212.google.com ([209.85.217.212]:52686)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bbenson@gmail.com>) id 1NPoTN-0003OA-9v
	for grub-devel@gnu.org; Tue, 29 Dec 2009 21:39:41 -0500
Received: by gxk4 with SMTP id 4so11437681gxk.17
	for <grub-devel@gnu.org>; Tue, 29 Dec 2009 18:39:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=bh4k++favsnD3GGCH/go5F0m3GZ6NHVF2e2QM1IayVQ=;
	b=atPxN8FhisU28fXvq0n2TwSj5wQ6PIbvo0JwLfd0egWemFaBYGDdseYSdX3yCJO7eL
	lKZN4MB/wvN5ys+bxYB35+NFfzRTZVEN2e1q/pakJdXwJbTm3bd/DeJcHsKBWX1EfBmw
	i436fYejrXsDk9ijJ+ZbG2NBM44cSLJ+iEUNE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=I+Edbcz6ruxFInLSRwsvVWfxZx5N9pfkpJih/20C0PiJhHIiYqfnJ7E9FyIiTFHMXd
	bv8HQcVMXXxZaatlW8rPtlREGudZpnxqRpsPglt0ePx2GlL3VmK3lwgCrnERKJvk546q
	d0J8ePfVFUxv4Ms0w3Iny8oiXGjW3Ch5ZaxSY=
MIME-Version: 1.0
Received: by 10.101.153.27 with SMTP id f27mr18518580ano.88.1262140780564; 
	Tue, 29 Dec 2009 18:39:40 -0800 (PST)
In-Reply-To: <4B3A2230.7020200@gmail.com>
References: <4B157A71.5060402@gmail.com> <4B1582CD.2020906@gmail.com>
	<4B159518.8060709@gmail.com> <4B15A877.1080604@gmail.com>
	<4B171489.4050009@gmail.com> <4B17A304.5000204@gmail.com>
	<ea1996ba0912282027t6e7aef96q8d4d00ebd58b9417@mail.gmail.com>
	<4B398DD5.3070804@gmail.com>
	<ea1996ba0912282127l17bc365di41958c22750d250@mail.gmail.com>
	<4B3A2230.7020200@gmail.com>
Date: Tue, 29 Dec 2009 21:39:40 -0500
Message-ID: <ea1996ba0912291839i3990dee1q76c56cf03af750d2@mail.gmail.com>
From: "Bruce O. Benson" <bbenson@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6d27d47e1d107047be90c3c
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub.info
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Wed, 30 Dec 2009 02:39:46 -0000

--0016e6d27d47e1d107047be90c3c
Content-Type: text/plain; charset=ISO-8859-1

On Tue, Dec 29, 2009 at 10:37 AM, Bruce Dubbs <bruce.dubbs@gmail.com> wrote:

> Bruce O. Benson wrote:
>
>  If I:
>> - ...merged the contents of both existing documents into a new one...
>> - ...that adhered to the outline you enumerated...
>> - ...assigned copyright to FSF...
>> - ...rendered in texi, html, and pdf.
>>
>> ...Would that be useful for someone to check in to trunk/docs?  I don't
>> wanna get deep into a piece of work like that if it's not wanted.
>>
>
> Well I volunteered to do the texi.  That's not my favorite format, but it's
> the Gnu standard.  If I was choosing formats, I'd do it in XML and generate
> text, html, and pdf from the same source.
>
> Currently I've been studying code to try to get the appropriate background
> for the texi, but I do have a preliminary text file started, but it really
> is only an outline right now.  I don't have a schedule established. but was
> thinking I'd have sometihng for review in the next month or two.
>
>
Someone on the list can chime in if they want and are able to check my work
in to svn (in whole or part).  Then I can release copyright.

--0016e6d27d47e1d107047be90c3c
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><div class=3D"gmail_quote">On Tue, Dec 29, 2009 at 10:37 AM, Bruce Dubb=
s <span dir=3D"ltr">&lt;<a href=3D"mailto:bruce.dubbs@gmail.com">bruce.dubb=
s@gmail.com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" styl=
e=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; =
padding-left: 1ex;">
<div class=3D"im">Bruce O. Benson wrote:<br>
<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
If I:<br>
- ...merged the contents of both existing documents into a new one...<br>
- ...that adhered to the outline you enumerated...<br>
- ...assigned copyright to FSF...<br>
- ...rendered in texi, html, and pdf.<br>
<br>
...Would that be useful for someone to check in to trunk/docs? =A0I don&#39=
;t<br>
wanna get deep into a piece of work like that if it&#39;s not wanted.<br>
</blockquote>
<br></div>
Well I volunteered to do the texi. =A0That&#39;s not my favorite format, bu=
t it&#39;s the Gnu standard. =A0If I was choosing formats, I&#39;d do it in=
 XML and generate text, html, and pdf from the same source.<br>
<br>
Currently I&#39;ve been studying code to try to get the appropriate backgro=
und for the texi, but I do have a preliminary text file started, but it rea=
lly is only an outline right now. =A0I don&#39;t have a schedule establishe=
d. but was thinking I&#39;d have sometihng for review in the next month or =
two.<br>
<font color=3D"#888888">
</font><br clear=3D"all"></blockquote></div><br>Someone on the list can chi=
me in if they want and are able to check my work in to svn (in whole or par=
t).=A0 Then I can release copyright.<br><br>

--0016e6d27d47e1d107047be90c3c--


