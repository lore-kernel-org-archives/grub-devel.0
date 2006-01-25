Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F1bvd-0006Td-KL
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2006 23:06:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F1bvb-0006Qz-JZ
	for grub-devel@gnu.org; Tue, 24 Jan 2006 23:06:39 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F1bva-0006PH-Mg
	for grub-devel@gnu.org; Tue, 24 Jan 2006 23:06:39 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F1bva-0006Op-E2
	for grub-devel@gnu.org; Tue, 24 Jan 2006 23:06:38 -0500
Received: from [66.249.92.192] (helo=uproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F1bsu-0004YM-HW
	for grub-devel@gnu.org; Tue, 24 Jan 2006 23:03:52 -0500
Received: by uproxy.gmail.com with SMTP id u2so28413uge
	for <grub-devel@gnu.org>; Tue, 24 Jan 2006 20:03:47 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=CTr2Fh+yfqEVFCrurTPGUGiTgA8L7diocBOAntiCFfd9Jg0I9S0BNEnYJKIQfp1m1VXhnbeQpHB6JkdGTdOrt7pCSaHMw9kS5n62yBHRpyx4b9L/9mLZSilOH60azsvBlUeyia/GbWQ9yMmdQHTnqvrsbkHYID1fu5bKnZox0Zs=
Received: by 10.49.85.9 with SMTP id n9mr22313nfl;
	Tue, 24 Jan 2006 20:03:47 -0800 (PST)
Received: by 10.48.161.6 with HTTP; Tue, 24 Jan 2006 20:03:47 -0800 (PST)
Message-ID: <ef39265d0601242003u22cf67cfub4e09abfd97d757e@mail.gmail.com>
Date: Tue, 24 Jan 2006 23:03:47 -0500
From: Poe Chen <poe.poechen@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <873bjd5gkt.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_35913_7441393.1138161827480"
References: <ef39265d0601241456s78717c2xc858f5434eafba6f@mail.gmail.com>
	<ef39265d0601241500g4d39a56bwc033109e5bd0df0c@mail.gmail.com>
	<873bjd5gkt.fsf@xs4all.nl>
Subject: Re: Successfully boot from a floppy on a GPT partitioned 2.18TB
	system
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
X-List-Received-Date: Wed, 25 Jan 2006 04:06:40 -0000

------=_Part_35913_7441393.1138161827480
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi, Marco,

The system needs to use GPT because any system that has more than 2TB will
need GPT.  Regular PC (msdos label in parted) partition table won't be able
to handle that.  And it looks like that Mac needs GPT too....

About the (hd0,0) to (hd0,1), it means that if you have (hd0,0) in regular
PC partition table, it becomes (hd0,1) in GPT format.  Not sure why, but
that's how I boot it since I can't find anything under (hd0,0) once I switc=
h
to GPT.

Anyway, thanks a lot for the hard work!!!  =3D)


Poe


On 1/24/06, Marco Gerards <mgerards@xs4all.nl> wrote:
>
> Poe Chen <poe.poechen@gmail.com> writes:
>
> > Just want to report that I've successfully boot from floppy with GRUB
> > 1.92on a GPT partitioned
> > 2.18TB system.
>
> Cool!  Nice to hear! :-)
>
> > GRUB v1.92 source code is downloaded and compile with yacc links to
> bison
> > (otherwise the compilation will fail).
>
> This is fixed in CVS.
>
> > It turns out that in regular PC partition table (parted msdos label)
> (hd0,0)
> > becomes (hd0,1) if you have GPT table partition.
>
> Ehm, what do you mean?  I don't understand.
>
> > Thanks to all the GRUB developers for this great software!!!  Finally w=
e
> > have a boot loader that supports GPT!!!!
>
> :-)
>
> Why did you need GPT?  I implemented it mainly because it will be
> required when people switch to GPT and because someone required it.
>
> --
> Marco
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

------=_Part_35913_7441393.1138161827480
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

Hi, Marco,<br><br>The system needs to use GPT because any system that has m=
ore than 2TB will need GPT.&nbsp; Regular PC (msdos label in parted) partit=
ion table won't be able to handle that.&nbsp; And it looks like that Mac ne=
eds GPT too....
<br><br>About the (hd0,0) to (hd0,1), it means that if you have (hd0,0) in =
regular PC partition table, it becomes (hd0,1) in GPT format.&nbsp; Not sur=
e why, but that's how I boot it since I can't find anything under (hd0,0) o=
nce I switch to GPT.
<br><br>Anyway, thanks a lot for the hard work!!!&nbsp; =3D)<br><br><br>Poe=
<br><br><br><div><span class=3D"gmail_quote">On 1/24/06, <b class=3D"gmail_=
sendername">Marco Gerards</b> &lt;<a href=3D"mailto:mgerards@xs4all.nl">mge=
rards@xs4all.nl
</a>&gt; wrote:</span><blockquote class=3D"gmail_quote" style=3D"border-lef=
t: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1=
ex;">Poe Chen &lt;<a href=3D"mailto:poe.poechen@gmail.com">poe.poechen@gmai=
l.com
</a>&gt; writes:<br><br>&gt; Just want to report that I've successfully boo=
t from floppy with GRUB<br>&gt; 1.92on a GPT partitioned<br>&gt; 2.18TB sys=
tem.<br><br>Cool!&nbsp;&nbsp;Nice to hear! :-)<br><br>&gt; GRUB v1.92 sourc=
e code is downloaded and compile with yacc links to bison
<br>&gt; (otherwise the compilation will fail).<br><br>This is fixed in CVS=
.<br><br>&gt; It turns out that in regular PC partition table (parted msdos=
 label) (hd0,0)<br>&gt; becomes (hd0,1) if you have GPT table partition.
<br><br>Ehm, what do you mean?&nbsp;&nbsp;I don't understand.<br><br>&gt; T=
hanks to all the GRUB developers for this great software!!!&nbsp;&nbsp;Fina=
lly we<br>&gt; have a boot loader that supports GPT!!!!<br><br>:-)<br><br>W=
hy did you need GPT?&nbsp;&nbsp;I implemented it mainly because it will be
<br>required when people switch to GPT and because someone required it.<br>=
<br>--<br>Marco<br><br><br><br>____________________________________________=
___<br>Grub-devel mailing list<br><a href=3D"mailto:Grub-devel@gnu.org">Gru=
b-devel@gnu.org
</a><br><a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel">http:/=
/lists.gnu.org/mailman/listinfo/grub-devel</a><br></blockquote></div><br>

------=_Part_35913_7441393.1138161827480--


