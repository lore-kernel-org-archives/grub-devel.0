Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MZcYy-0006ox-Ou
	for mharc-grub-devel@gnu.org; Fri, 07 Aug 2009 23:25:44 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MZcYw-0006oD-5B
	for grub-devel@gnu.org; Fri, 07 Aug 2009 23:25:42 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MZcYq-0006o1-GS
	for grub-devel@gnu.org; Fri, 07 Aug 2009 23:25:40 -0400
Received: from [199.232.76.173] (port=46274 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MZcYq-0006ny-Co
	for grub-devel@gnu.org; Fri, 07 Aug 2009 23:25:36 -0400
Received: from mail-vw0-f182.google.com ([209.85.212.182]:64458)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1MZcYp-0005SN-Vj
	for grub-devel@gnu.org; Fri, 07 Aug 2009 23:25:36 -0400
Received: by vws12 with SMTP id 12so1947486vws.24
	for <grub-devel@gnu.org>; Fri, 07 Aug 2009 20:25:35 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=H7yJjlnQXrm2T+pZw5xeJlzMAOIMAfCio//tQO7BcM8=;
	b=kWeFYodUELoXXOn6qS5WDFbQyOJ4lf068xIIZFVXfwZVZI6voVchqPDLyexP8/z1Kt
	/SNmsyXtw0jKpeuTod1Uw6pRLCLzbZDs4ZILJwoUS0QAVcQwHI8z851rdU0SEvz6FNt6
	8Bjqt9a1pS7Z2kDM5zVF8AOye7ZR0UUotoO3I=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=rKnTPf3+TkrljIP+Rv2pugARhYK+Td6Mm/+R2wLixLo44EEOFS0g+fMf+RmewE9uXa
	MjBOOpCa94MMGlB0IiMNoeoHGlHANwMZuJO6SopytV+Oe4yu/kolyByfMsiu12TDPaL+
	/PV1kjuOpSdjXnggXWhLG1v8JHgI+psBYI+b0=
MIME-Version: 1.0
Received: by 10.220.86.133 with SMTP id s5mr1854653vcl.50.1249701934993; Fri, 
	07 Aug 2009 20:25:34 -0700 (PDT)
In-Reply-To: <5277f7fa0908070457p4e417eb4ga09987f10f93f1cf@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
	<20090807113750.GL6695@thorin>
	<5277f7fa0908070457p4e417eb4ga09987f10f93f1cf@mail.gmail.com>
Date: Sat, 8 Aug 2009 13:25:34 +1000
Message-ID: <48f46e890908072025q53c652b1w649b96c6874fa1f4@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6475c04e91447047098e772
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Sat, 08 Aug 2009 03:25:42 -0000

--0016e6475c04e91447047098e772
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Some comments about live iso booting and grub2 loopback -

After grub boots the live iso kernel and initrd, they need  to loop mount
the iso again to access the live files. Otherwise the initrd would need
rebuild, or some way found to pass the loop mount from grub.

I have been trying some available live iso's (there are others out there).
I am using grub.efi, not using syslinux..

These live isos do loop mount the iso, and run -
ununtu, grml, slax.

These don't -
fedora, debian, gparted.

In all cases, grub loopback mounting of the iso and booting the kernel and
initrd works.



On Fri, Aug 7, 2009 at 9:57 PM, J.Bakshi <bakshi12@gmail.com> wrote:

> >
> > Are you using vga= ?  I fixed a bug recently (in SVN) that may cause this
> > behaviour.
> >
>
> Then I have to reinstall grub from my sqeeeze box to the usb-stick
> again to see the effect.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--0016e6475c04e91447047098e772
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Some comments about live iso booting and grub2 loopback -<br><br>After grub=
 boots the live iso kernel and initrd, they need=A0 to loop mount the iso a=
gain to access the live files. Otherwise the initrd would need rebuild, or =
some way found to pass the loop mount from grub.<br>
<br>I have been trying some available live iso&#39;s (there are others out =
there).=A0 I am using grub.efi, not using syslinux..<br><br>These live isos=
 do loop mount the iso, and run -<br>ununtu, grml, slax.<br>=A0<br>These do=
n&#39;t -<br>
fedora, debian, gparted.<br><br>In all cases, grub loopback mounting of the=
 iso and booting the kernel and initrd works.<br><br><br><br><div class=3D"=
gmail_quote">On Fri, Aug 7, 2009 at 9:57 PM, J.Bakshi <span dir=3D"ltr">&lt=
;<a href=3D"mailto:bakshi12@gmail.com">bakshi12@gmail.com</a>&gt;</span> wr=
ote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><div class=3D"im"=
>&gt;<br>
&gt; Are you using vga=3D ? =A0I fixed a bug recently (in SVN) that may cau=
se this<br>
&gt; behaviour.<br>
&gt;<br>
<br>
</div>Then I have to reinstall grub from my sqeeeze box to the usb-stick<br=
>
again to see the effect.<br>
<div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--0016e6475c04e91447047098e772--


