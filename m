Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Ma2K8-0003yB-Ab
	for mharc-grub-devel@gnu.org; Sun, 09 Aug 2009 02:56:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Ma2K6-0003ws-Ol
	for grub-devel@gnu.org; Sun, 09 Aug 2009 02:56:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Ma2K2-0003uN-1F
	for grub-devel@gnu.org; Sun, 09 Aug 2009 02:56:06 -0400
Received: from [199.232.76.173] (port=42061 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Ma2K1-0003uK-RD
	for grub-devel@gnu.org; Sun, 09 Aug 2009 02:56:01 -0400
Received: from mx20.gnu.org ([199.232.41.8]:6109)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <pxwpxw8@gmail.com>) id 1Ma2K1-0000l0-0E
	for grub-devel@gnu.org; Sun, 09 Aug 2009 02:56:01 -0400
Received: from mail-vw0-f182.google.com ([209.85.212.182])
	by mx20.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1Ma2Jz-0007R0-MF
	for grub-devel@gnu.org; Sun, 09 Aug 2009 02:55:59 -0400
Received: by vws12 with SMTP id 12so2328261vws.24
	for <grub-devel@gnu.org>; Sat, 08 Aug 2009 23:55:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=zp1aruwiIIdX801mQYVju7FlhiCP+axknjw5hIYoOBM=;
	b=nZHVhrShneymh0uMq59+D+EmV8bFP8MGizCsEU7fr6mO9NbGf4o36Iw7n57TGBWDhU
	Qh1a3YJhQRuR5ATv1XfqEKM2C8VdPd8jpoj8QidjUgpH+BAweJubZ3FB7sVt8CAu9u3P
	lVjdAMwMw/8ZWB3fkrJi9rDvyMOFGPk45hjt8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=JXz7tdg+LrKXns0Ks/r+oQAG1z13tCw1P5loYjq9HqeaI1zqYokX7g1LUSOo5U1wFJ
	mzDuis5NEkglGFMeJ/rQ9Dwkb2x5rvXU7USPI82A2P+cFjHTatqzFKmDYUlK8fOaQj9a
	dsQ7rJbFf6vxfA139qy8PZQyePwsIVxAkSdww=
MIME-Version: 1.0
Received: by 10.220.72.73 with SMTP id l9mr3049910vcj.68.1249800957631; Sat, 
	08 Aug 2009 23:55:57 -0700 (PDT)
In-Reply-To: <20090808172003.62dabb4a@shiva.selfip.org>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
	<5277f7fa0908060313n3add3d9x367f8ec814083157@mail.gmail.com>
	<d7ead6de0908060346v655d7b65jb2aa87c5bc6ac5d6@mail.gmail.com>
	<5277f7fa0908060448u5d3fdc6dq5f3741cdb365c3db@mail.gmail.com>
	<20090807113750.GL6695@thorin>
	<5277f7fa0908070457p4e417eb4ga09987f10f93f1cf@mail.gmail.com>
	<48f46e890908072025q53c652b1w649b96c6874fa1f4@mail.gmail.com>
	<20090808115706.4abe8c49@shiva.selfip.org>
	<d7ead6de0908080334y5efc5c1dm124abbdd6734aa2a@mail.gmail.com>
	<20090808172003.62dabb4a@shiva.selfip.org>
Date: Sun, 9 Aug 2009 16:55:57 +1000
Message-ID: <48f46e890908082355me2760e1x983913496429953a@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e64718841e9d780470aff606
X-Detected-Operating-System: by mx20.gnu.org: GNU/Linux 2.6 (newer, 2)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6,
	seldom 2.4 (older, 4)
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
X-List-Received-Date: Sun, 09 Aug 2009 06:56:06 -0000

--0016e64718841e9d780470aff606
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

It could be easier to use the partedmagic live iso,  pmagic-4.3.iso, (kernel
2.6.30.1-pmagic), which does loop mount iso with 64 bit grub.efi loopback on
Apple mac (It has gparted).


On Sat, Aug 8, 2009 at 9:50 PM, J. Bakshi <bakshi12@gmail.com> wrote:

> On Sat, 8 Aug 2009 12:34:12 +0200
> "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com> wrote:
>
> > > I don't know if it is a coincident but your timing to share these
> > > info is directly connected with my problem. I am presently trying
> > > to collect some live iso in my usb stick and like to call those by
> > > grub2. gparted is one of them. I have in mind to use gparted iso
> > > but you have already mentioned that it can't be. Is there any other
> > > work around within grub to cope with these type of iso ?
> > It's not a question about grub but about initrd being or not being
> > able to loopmount. Ask gparted live guys to add this feature to their
> > scripts
> > >
>
> I'll do it.
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Cros (pxw)

--0016e64718841e9d780470aff606
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

It could be easier to use the partedmagic live iso,=A0 pmagic-4.3.iso, (ker=
nel 2.6.30.1-pmagic), which does loop mount iso with 64 bit grub.efi loopba=
ck on Apple mac (It has gparted).<br><br><br><div class=3D"gmail_quote">On =
Sat, Aug 8, 2009 at 9:50 PM, J. Bakshi <span dir=3D"ltr">&lt;<a href=3D"mai=
lto:bakshi12@gmail.com">bakshi12@gmail.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">On Sat, 8 Aug 200=
9 12:34:12 +0200<br>
<div class=3D"im">&quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a =
href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt; wrote:<br>
<br>
</div><div class=3D"im">&gt; &gt; I don&#39;t know if it is a coincident bu=
t your timing to share these<br>
&gt; &gt; info is directly connected with my problem. I am presently trying=
<br>
&gt; &gt; to collect some live iso in my usb stick and like to call those b=
y<br>
&gt; &gt; grub2. gparted is one of them. I have in mind to use gparted iso<=
br>
&gt; &gt; but you have already mentioned that it can&#39;t be. Is there any=
 other<br>
&gt; &gt; work around within grub to cope with these type of iso ?<br>
&gt; It&#39;s not a question about grub but about initrd being or not being=
<br>
&gt; able to loopmount. Ask gparted live guys to add this feature to their<=
br>
&gt; scripts<br>
&gt; &gt;<br>
<br>
</div>I&#39;ll do it.<br>
<div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<=
br><br><br>

--0016e64718841e9d780470aff606--


