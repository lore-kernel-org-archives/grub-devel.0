Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vm3b2-0003Bj-7V
	for mharc-grub-devel@gnu.org; Thu, 28 Nov 2013 10:33:40 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43711)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vm3av-0003AF-KX
	for grub-devel@gnu.org; Thu, 28 Nov 2013 10:33:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vm3at-0003cu-CC
	for grub-devel@gnu.org; Thu, 28 Nov 2013 10:33:33 -0500
Received: from mail-oa0-x22a.google.com ([2607:f8b0:4003:c02::22a]:40599)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sevenbitstech@gmail.com>) id 1Vm3at-0003cF-5L
	for grub-devel@gnu.org; Thu, 28 Nov 2013 10:33:31 -0500
Received: by mail-oa0-f42.google.com with SMTP id i4so9302154oah.15
	for <grub-devel@gnu.org>; Thu, 28 Nov 2013 07:33:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=DNWImBWtC318VxM9Vc5jhbZX0GNXDuJdo5rFsnCXXNw=;
	b=Z0yuwDuz0d2mKpj3gp3pFQx1vK2P4B6ueMHV3rGCvZ5r/h9t9vj54xxzx8F3UmXqHU
	VV3CIEa+MhYfJKQ7P10xekE4XCC43ByBODMNonoEOKbKYFSLUaNt7nAYARMq88h+nV7/
	O5xQw4AGctNB7TlgvYr9dXSX3CMcMBSCCXZNPo2QsV5Gx73wKKoplrDvEMORnya1kT3D
	faUho8Qp6exQMeDc3uJDv3Kje7dgbdbqwSkb13EPOxp21v6/KLmy2gCIzWfrRvqyljCi
	ZWsWml8M57qGmEPkj2L0JTvakcDXvXOFh6xjyJodUiYfmBTqg69DAmwF6//RlDC1I18v
	+bIw==
MIME-Version: 1.0
X-Received: by 10.60.44.239 with SMTP id h15mr38854927oem.22.1385652810456;
	Thu, 28 Nov 2013 07:33:30 -0800 (PST)
Received: by 10.182.161.71 with HTTP; Thu, 28 Nov 2013 07:33:30 -0800 (PST)
In-Reply-To: <529652B9.8030601@gmail.com>
References: <5293C281.4080601@gmail.com>
	<CAEaD8JOM7tdyZToFAWem6WE7TTd5_q2o-0angiYSmVnokYWZrw@mail.gmail.com>
	<5293C927.8080208@gmail.com> <5293CA3A.7090702@gmail.com>
	<5293CF1F.9070009@gmail.com> <5293E9B0.3090804@gmail.com>
	<52963D99.5020902@gmail.com>
	<20131127225752.153b1495@opensuse.site>
	<529652B9.8030601@gmail.com>
Date: Thu, 28 Nov 2013 10:33:30 -0500
Message-ID: <CAKCeAn9jqY37ewJEss3yR_y71qmN0FLgJWH2qbrDbNh2cuLkFA@mail.gmail.com>
Subject: Re: PATCH: added GRUB command to get and set (U)EFI firmware variables
From: SevenBits <sevenbitstech@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11331e1a8ca37304ec3e6f7b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c02::22a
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
X-List-Received-Date: Thu, 28 Nov 2013 15:33:39 -0000

--001a11331e1a8ca37304ec3e6f7b
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, November 27, 2013, Vladimir '=CF=86-coder/phcoder' Serbinenko
wrote:

> On 27.11.2013 19:57, Andrey Borzenkov wrote:
> > =D0=92 Wed, 27 Nov 2013 13:44:41 -0500
> > SevenBits <sevenbitstech@gmail.com <javascript:;>> =D0=BF=D0=B8=D1=88=
=D0=B5=D1=82:
> >
> >> -----BEGIN PGP SIGNED MESSAGE-----
> >> Hash: SHA1
> >
> >> On 11/25/2013 07:22 PM, Vladimir '=CF=86-coder/phcoder' Serbinenko wro=
te:
> >>> On 25.11.2013 23:28, SevenBits wrote:
> >>>>
> >>>> On 11/25/2013 05:07 PM, Vladimir '?-coder/phcoder' Serbinenko
> >>>> wrote:
> >>>>> On 25.11.2013 23:03, SevenBits wrote:
> >>>>>>
> >>>>>> Thanks for your quick reply.
> >>>>>>
> >>>>>> I just have a couple of questions. How do you prefer I allow
> >>>>>> the user to specify the vendor UUID? By typing it in via the
> >>>>>> keyboard? And secondly, by saying it needs "readable aliases
> >>>>>> for known types" do you mean that there should be a function
> >>>>>> to set an integer, one to set a boolean, etc?
> >>>>>>
> >>>>> I meant for UUIDs. E.g. one alias "efi" for shared space,
> >>>>> "apple" for apple and so on.
> >>>> So other than a generic variable UUID and Apple, are there others
> >>>> that you think might be necessary? I can try and put in some
> >>>> common ones but manufacturers may not disclose what their
> >>>> specific UUIDs are.
> >>>>
> >>> I'd include a command to list variables (interactively). We would
> >>> pretty quickly collect most common UUIDs this way.
> >
> >> So, I've got a command written to print out the system's firmware
> >> variables. Trouble is I'm not sure what the best way would be to print
> >> or otherwise display the UUIDs gathered so that we can collect them.
> >
> >
> > I think it is rather premature at this point.
> Agreed. I wasn't clear enough that I meant that in the first
> implementation we need to put just few UUIDs we already know about as
> aliases and expand them with the time.


Okay, sounds okay to me. I'll be occupied because of the holidays here in
the United States but I can get on it as soon as I can.


> > What is needed first is
> > sane framework for handling EFI variables, which means - handling GUID,
> > options (during set or as filter in listing variables) and conversion o=
f
> > arbitrary binary data from/to external printable representation.


I think I get what you mean. I'll focus on this area then.


> >
> >
> >>>>> But type of variable is also an issue and there should be at
> >>>>> least following available: hex - transform all in hex utf16 -
> >>>>> decode utf16 into utf8 Probably more, didn't really look into
> >>>>> issue
> >>>> I see, okay, I'll add some in.
> >>>>
> >
> >
> > Yes, please. Adding aliases for GUID can always come later and is not
> > really that important.


Alright. Any specific ideas of where I should put the code? In with the
other UEFI handling stuff or in the code for the module I'm writing?


> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org <javascript:;>
> > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
>
>
>

--001a11331e1a8ca37304ec3e6f7b
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

On Wednesday, November 27, 2013, Vladimir &#39;=CF=86-coder/phcoder&#39; Se=
rbinenko  wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0=
 .8ex;border-left:1px #ccc solid;padding-left:1ex">On 27.11.2013 19:57, And=
rey Borzenkov wrote:<br>

&gt; =D0=92 Wed, 27 Nov 2013 13:44:41 -0500<br>
&gt; SevenBits &lt;<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&=
#39;, &#39;sevenbitstech@gmail.com&#39;)">sevenbitstech@gmail.com</a>&gt; =
=D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt;<br>
&gt;&gt; -----BEGIN PGP SIGNED MESSAGE-----<br>
&gt;&gt; Hash: SHA1<br>
&gt;<br>
&gt;&gt; On 11/25/2013 07:22 PM, Vladimir &#39;=CF=86-coder/phcoder&#39; Se=
rbinenko wrote:<br>
&gt;&gt;&gt; On 25.11.2013 23:28, SevenBits wrote:<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt; On 11/25/2013 05:07 PM, Vladimir &#39;?-coder/phcoder&#39;=
 Serbinenko<br>
&gt;&gt;&gt;&gt; wrote:<br>
&gt;&gt;&gt;&gt;&gt; On 25.11.2013 23:03, SevenBits wrote:<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; Thanks for your quick reply.<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt;&gt; I just have a couple of questions. How do you pref=
er I allow<br>
&gt;&gt;&gt;&gt;&gt;&gt; the user to specify the vendor UUID? By typing it =
in via the<br>
&gt;&gt;&gt;&gt;&gt;&gt; keyboard? And secondly, by saying it needs &quot;r=
eadable aliases<br>
&gt;&gt;&gt;&gt;&gt;&gt; for known types&quot; do you mean that there shoul=
d be a function<br>
&gt;&gt;&gt;&gt;&gt;&gt; to set an integer, one to set a boolean, etc?<br>
&gt;&gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt;&gt;&gt; I meant for UUIDs. E.g. one alias &quot;efi&quot; for =
shared space,<br>
&gt;&gt;&gt;&gt;&gt; &quot;apple&quot; for apple and so on.<br>
&gt;&gt;&gt;&gt; So other than a generic variable UUID and Apple, are there=
 others<br>
&gt;&gt;&gt;&gt; that you think might be necessary? I can try and put in so=
me<br>
&gt;&gt;&gt;&gt; common ones but manufacturers may not disclose what their<=
br>
&gt;&gt;&gt;&gt; specific UUIDs are.<br>
&gt;&gt;&gt;&gt;<br>
&gt;&gt;&gt; I&#39;d include a command to list variables (interactively). W=
e would<br>
&gt;&gt;&gt; pretty quickly collect most common UUIDs this way.<br>
&gt;<br>
&gt;&gt; So, I&#39;ve got a command written to print out the system&#39;s f=
irmware<br>
&gt;&gt; variables. Trouble is I&#39;m not sure what the best way would be =
to print<br>
&gt;&gt; or otherwise display the UUIDs gathered so that we can collect the=
m.<br>
&gt;<br>
&gt;<br>
&gt; I think it is rather premature at this point.<br>
Agreed. I wasn&#39;t clear enough that I meant that in the first<br>
implementation we need to put just few UUIDs we already know about as<br>
aliases and expand them with the time.</blockquote><div><br></div><div>Okay=
, sounds okay to me. I&#39;ll be occupied because of the holidays here in t=
he United States but I can get on it as soon as I can.=C2=A0</div><div>=C2=
=A0</div>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
&gt; What is needed first is<br>
&gt; sane framework for handling EFI variables, which means - handling GUID=
,<br>
&gt; options (during set or as filter in listing variables) and conversion =
of<br>
&gt; arbitrary binary data from/to external printable representation.</bloc=
kquote><div><br></div><div>I think I get what you mean. I&#39;ll focus on t=
his area then.</div><div>=C2=A0</div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">

&gt;<br>
&gt;<br>
&gt;&gt;&gt;&gt;&gt; But type of variable is also an issue and there should=
 be at<br>
&gt;&gt;&gt;&gt;&gt; least following available: hex - transform all in hex =
utf16 -<br>
&gt;&gt;&gt;&gt;&gt; decode utf16 into utf8 Probably more, didn&#39;t reall=
y look into<br>
&gt;&gt;&gt;&gt;&gt; issue<br>
&gt;&gt;&gt;&gt; I see, okay, I&#39;ll add some in.<br>
&gt;&gt;&gt;&gt;<br>
&gt;<br>
&gt;<br>
&gt; Yes, please. Adding aliases for GUID can always come later and is not<=
br>
&gt; really that important.</blockquote><div><br></div><div>Alright. Any sp=
ecific ideas of where I should put the code? In with the other UEFI handlin=
g stuff or in the code for the module I&#39;m writing?</div><div>=C2=A0</di=
v>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Gru=
b-devel@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=
=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
<br>
<br>
</blockquote>

--001a11331e1a8ca37304ec3e6f7b--

