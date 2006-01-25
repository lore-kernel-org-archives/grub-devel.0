Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1F1rCD-0005cP-7j
	for mharc-grub-devel@gnu.org; Wed, 25 Jan 2006 15:24:49 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1F1rCB-0005by-56
	for grub-devel@gnu.org; Wed, 25 Jan 2006 15:24:47 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1F1rC7-0005b4-OH
	for grub-devel@gnu.org; Wed, 25 Jan 2006 15:24:45 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1F1rC7-0005b1-Hf
	for grub-devel@gnu.org; Wed, 25 Jan 2006 15:24:43 -0500
Received: from [66.249.92.198] (helo=uproxy.gmail.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1F1r9Z-0001ca-40
	for grub-devel@gnu.org; Wed, 25 Jan 2006 15:22:05 -0500
Received: by uproxy.gmail.com with SMTP id u2so6665uge
	for <grub-devel@gnu.org>; Wed, 25 Jan 2006 12:21:50 -0800 (PST)
DomainKey-Signature: a=rsa-sha1; q=dns; c=nofws; s=beta; d=gmail.com;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:references;
	b=tL6GbHxiuyvzhUmJsupvPpWU1WyBG8SHqOfWTaTjvQb5z0r5T3ao9NctznVbD2trLTRgCV24Rnbs/C0khWkl/4Xcbh/zI5gs6XYJBz8L2yDQ+q63SFNii7KHtSKI070gP9otne9Pb19p6N/j2Z+qBcG/9HyIFahSMxFwKCDFVug=
Received: by 10.48.43.1 with SMTP id q1mr98821nfq;
	Wed, 25 Jan 2006 12:21:50 -0800 (PST)
Received: by 10.48.161.6 with HTTP; Wed, 25 Jan 2006 12:21:50 -0800 (PST)
Message-ID: <ef39265d0601251221w1113ec9cg14f2543d1dcb7b0a@mail.gmail.com>
Date: Wed, 25 Jan 2006 15:21:50 -0500
From: Poe Chen <poe.poechen@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <87u0bsprup.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: multipart/alternative; 
	boundary="----=_Part_49241_8662069.1138220510359"
References: <ef39265d0601241456s78717c2xc858f5434eafba6f@mail.gmail.com>
	<ef39265d0601241500g4d39a56bwc033109e5bd0df0c@mail.gmail.com>
	<873bjd5gkt.fsf@xs4all.nl>
	<ef39265d0601242003u22cf67cfub4e09abfd97d757e@mail.gmail.com>
	<87u0bsprup.fsf@xs4all.nl>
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
X-List-Received-Date: Wed, 25 Jan 2006 20:24:47 -0000

------=_Part_49241_8662069.1138220510359
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

>
> Right.  have you tested how well GRUB can handle big filesystems, or
> don't you have any?


Like I said, I'm using GRUB2 to floppy boot a 2.1TB machine (the main
barrier with large file system is 2TB) and t looks like it's working fine.
However, I do have problems installing GRUB2 on the RAID system.  I'll
describe it in another post.

> About the (hd0,0) to (hd0,1), it means that if you have (hd0,0) in regula=
r
> > PC partition table, it becomes (hd0,1) in GPT format.  Not sure why, bu=
t
> > that's how I boot it since I can't find anything under (hd0,0) once I
> switch
> > to GPT.
>
> Oh, I see.  That's something that should be fixed I think.  I will
> have a look at it, but it won't happen this month.


That's a bug?  I thought that's how GPT partition works....  =3D)

------=_Part_49241_8662069.1138220510359
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline

<span class=3D"gmail_quote"></span><div><blockquote class=3D"gmail_quote" s=
tyle=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8e=
x; padding-left: 1ex;">Right.&nbsp;&nbsp;have you tested how well GRUB can =
handle big filesystems, or
<br>don't you have any?</blockquote><div><br>Like I said, I'm using GRUB2 t=
o floppy boot a 2.1TB machine (the main barrier with large file system is 2=
TB) and t looks like it's working fine.&nbsp; However, I do have problems i=
nstalling GRUB2 on the RAID system.&nbsp; I'll describe it in another post.
<br></div><br><blockquote class=3D"gmail_quote" style=3D"border-left: 1px s=
olid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">&gt=
; About the (hd0,0) to (hd0,1), it means that if you have (hd0,0) in regula=
r
<br>&gt; PC partition table, it becomes (hd0,1) in GPT format.&nbsp;&nbsp;N=
ot sure why, but<br>&gt; that's how I boot it since I can't find anything u=
nder (hd0,0) once I switch<br>&gt; to GPT.<br><br>Oh, I see.&nbsp;&nbsp;Tha=
t's something that should be fixed I think.&nbsp;&nbsp;I will
<br>have a look at it, but it won't happen this month.</blockquote><div><br=
>That's a bug?&nbsp; I thought that's how GPT partition works....&nbsp; =3D=
) <br></div><br></div>

------=_Part_49241_8662069.1138220510359--


