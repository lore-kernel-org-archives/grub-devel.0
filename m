Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lvz9P-0001Ej-EN
	for mharc-grub-devel@gnu.org; Mon, 20 Apr 2009 15:27:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lvz9O-0001Ee-4M
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:27:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lvz9J-0001ES-Gc
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:27:29 -0400
Received: from [199.232.76.173] (port=54649 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lvz9J-0001EO-E7
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:27:25 -0400
Received: from mail-ew0-f160.google.com ([209.85.219.160]:50275)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Lvz9I-0007Bz-T6
	for grub-devel@gnu.org; Mon, 20 Apr 2009 15:27:25 -0400
Received: by ewy4 with SMTP id 4so1942791ewy.42
	for <grub-devel@gnu.org>; Mon, 20 Apr 2009 12:27:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=4f+3QlxRXoiXP2LBxA/6FJMp/26z5qbHqLvCw2XsFMM=;
	b=tyS33uIz26YKtf434EW6oU1+ToN5+GrXm6O31NR/WsjjDi8rsMVqCiwYKqqU86a6X+
	n4KrfiJ413xcZAsj+WozGHFmhgcqu1+G9s+siTshJoylziwcfj4wutpREIFSA3LHnmaO
	GeZKNxSBcOt+QtcgXj4q8cUOxAGYa8stvoY1o=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=TbuQ0nAFGm9I2Ah+q5yLozhnNIx6VPAxgXErgThxKj/7aDHRYB+MXKC0c4WBcxLrVy
	yOByuJMoQ8fFVvfypAo8QgFvd/nkmrGTKnQH17aqShUfP1jz9q462+CXOS8R12mIaoK0
	0mfry/x8Jt04ZNNPwZMcC57ieXqXcGSO2x1P8=
MIME-Version: 1.0
Received: by 10.210.144.3 with SMTP id r3mr4070505ebd.67.1240255643967; Mon, 
	20 Apr 2009 12:27:23 -0700 (PDT)
In-Reply-To: <acc911d90904201214x6c3a7b89hd1f214e2efc474c1@mail.gmail.com>
References: <7abf96460904200533x61c4f8c3le1473ce0b5048584@mail.gmail.com>
	<d7ead6de0904200952h538a6ff9le68eec386578083d@mail.gmail.com>
	<acc911d90904201214x6c3a7b89hd1f214e2efc474c1@mail.gmail.com>
Date: Mon, 20 Apr 2009 21:27:23 +0200
Message-ID: <d7ead6de0904201227u46b0e8b0yc27837c6bc4432c7@mail.gmail.com>
From: Vladimir Serbinenko <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0015174be6d216e2a204680185bc
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Booting to .iso? - Possible with GRUB4DOS - Please add this 
	support to GRUB2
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
X-List-Received-Date: Mon, 20 Apr 2009 19:27:30 -0000

--0015174be6d216e2a204680185bc
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Mon, Apr 20, 2009 at 9:14 PM, step21 <flo@terrorpop.de> wrote:

> Or maybe this makes it more clear: With wubi (which uses grub4dos) for
> example this only works, because the ubuntu installer and lateron the
> installed system provide additional software that enables the system
> to do so. (lupin/caspar)

on this system you don't need any additional command. Just load kernel from
loopback

> This only works if specifically supported by
> some iso, it will not work to boot isos in general.
>
> On Mon, Apr 20, 2009 at 6:52 PM, Vladimir Serbinenko <phcoder@gmail.com>
> wrote:
> > Usefulness of this is limited to situation where payload uses bios calls
> > which are quite few (dos and dos based tools, some booters). You can't
> boot
> > a modern OS this way: it will fail the millisecond OS switches to its own
> > drivers. Additionally to do such thing you need to leave kernel in
> memory.
> > Leaving kernel in memory can be useful in some situations but needs
> memory
> > restructuring. Follow parallel thread on moving kernel to high memory
> >
> > On Mon, Apr 20, 2009 at 2:33 PM, Chip Panarchy <forumanarchy@gmail.com>
> > wrote:
> >>
> >> Hello
> >>
> >> Please add support for booting to a .iso into GRUB2.
> >>
> >> More info: http://www.boot-land.net/forums/index.php?showtopic=5041
> >>
> >> Thanks in advance,
> >>
> >> Panarchy
> >>
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0015174be6d216e2a204680185bc
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Mon, Apr 20, 2009 at 9:14 PM, step21 =
<span dir=3D"ltr">&lt;<a href=3D"mailto:flo@terrorpop.de">flo@terrorpop.de<=
/a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"border-=
left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left=
: 1ex;">
Or maybe this makes it more clear: With wubi (which uses grub4dos) for<br>
example this only works, because the ubuntu installer and lateron the<br>
installed system provide additional software that enables the system<br>
to do so. (lupin/caspar)</blockquote><div>on this system you don&#39;t need=
 any additional command. Just load kernel from loopback <br></div><blockquo=
te class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204)=
; margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
 This only works if specifically supported by<br>
some iso, it will not work to boot isos in general.<br>
<div><div></div><div class=3D"h5"><br>
On Mon, Apr 20, 2009 at 6:52 PM, Vladimir Serbinenko &lt;<a href=3D"mailto:=
phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br>
&gt; Usefulness of this is limited to situation where payload uses bios cal=
ls<br>
&gt; which are quite few (dos and dos based tools, some booters). You can&#=
39;t boot<br>
&gt; a modern OS this way: it will fail the millisecond OS switches to its =
own<br>
&gt; drivers. Additionally to do such thing you need to leave kernel in mem=
ory.<br>
&gt; Leaving kernel in memory can be useful in some situations but needs me=
mory<br>
&gt; restructuring. Follow parallel thread on moving kernel to high memory<=
br>
&gt;<br>
&gt; On Mon, Apr 20, 2009 at 2:33 PM, Chip Panarchy &lt;<a href=3D"mailto:f=
orumanarchy@gmail.com">forumanarchy@gmail.com</a>&gt;<br>
&gt; wrote:<br>
&gt;&gt;<br>
&gt;&gt; Hello<br>
&gt;&gt;<br>
&gt;&gt; Please add support for booting to a .iso into GRUB2.<br>
&gt;&gt;<br>
&gt;&gt; More info: <a href=3D"http://www.boot-land.net/forums/index.php?sh=
owtopic=3D5041" target=3D"_blank">http://www.boot-land.net/forums/index.php=
?showtopic=3D5041</a><br>
&gt;&gt;<br>
&gt;&gt; Thanks in advance,<br>
&gt;&gt;<br>
&gt;&gt; Panarchy<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; _______________________________________________<br>
&gt;&gt; Grub-devel mailing list<br>
&gt;&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt;&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" targe=
t=3D"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
&gt;<br>
&gt;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br>

--0015174be6d216e2a204680185bc--


