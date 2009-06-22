Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MIsLG-00007q-0h
	for mharc-grub-devel@gnu.org; Mon, 22 Jun 2009 18:50:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MIsLE-00007D-FW
	for grub-devel@gnu.org; Mon, 22 Jun 2009 18:50:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MIsL9-0008U6-O3
	for grub-devel@gnu.org; Mon, 22 Jun 2009 18:50:20 -0400
Received: from [199.232.76.173] (port=45675 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MIsL9-0008Tz-7X
	for grub-devel@gnu.org; Mon, 22 Jun 2009 18:50:15 -0400
Received: from mail-bw0-f211.google.com ([209.85.218.211]:53543)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MIsL8-0003H1-Lj
	for grub-devel@gnu.org; Mon, 22 Jun 2009 18:50:15 -0400
Received: by bwz7 with SMTP id 7so801145bwz.42
	for <grub-devel@gnu.org>; Mon, 22 Jun 2009 15:50:13 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=rjJZ2ej6N+oYxzgeXSei4qWzpAI4fGB0cX+EOiRs/DU=;
	b=vVgcFtVt5UhlecU9CMIt22pHZBbtEKrKoc/SSXFsmhlfyngpDIZJ3o7XTDWc9tJE2W
	ooExKDd9F1OVZFInZ6hKBj2/pET11LzXZ59GV/IzBdtZK/5yRWi3nGELwdyYgO0evtFZ
	XEHSQoNUAl1Mvr3inHz+0UxmumvaelcAK35a8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=r+I1mDDTZo7hndQktYGAozqCc5eRo5RSR/AWuwe+NbGmXH979KbmyRbpmMDHnrAySb
	5edTQo5b4R2iUb73wpSbCJakFVRdlgFbDvblKRKMEXStZiCk3xAq1OCmubNRTMNSgdFs
	XYGES+paD//SERMRQeNlW1PBnCI2e0fv3JM7M=
MIME-Version: 1.0
Received: by 10.204.102.14 with SMTP id e14mr6688185bko.183.1245711010375; 
	Mon, 22 Jun 2009 15:50:10 -0700 (PDT)
In-Reply-To: <1245700265.2754.4.camel@mj>
References: <20090621181748.GA21152@thorin> <20090621185009.GB21495@thorin>
	<1245611299.4250.13.camel@mj> <20090621193333.GD21827@thorin>
	<1245700265.2754.4.camel@mj>
Date: Tue, 23 Jun 2009 00:50:10 +0200
Message-ID: <d7ead6de0906221550v34bbaad4g526a26cbd753d5ed@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=00163662e5c6442ba6046cf7b2b4
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: does module area require alignment? (Re: [PATCH] i386-qemu port)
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
X-List-Received-Date: Mon, 22 Jun 2009 22:50:20 -0000

--00163662e5c6442ba6046cf7b2b4
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Mon, Jun 22, 2009 at 9:51 PM, Pavel Roskin <proski@gnu.org> wrote:

> On Sun, 2009-06-21 at 21:33 +0200, Robert Millan wrote:
> > On Sun, Jun 21, 2009 at 03:08:19PM -0400, Pavel Roskin wrote:
> > > On Sun, 2009-06-21 at 20:50 +0200, Robert Millan wrote:
> > >
> > > > Does anyone know why do we align ELF targets?  When I did the
> coreboot port,
> > > > the ELF part was based on existing Ieee1275 code, so I guess I just
> mimicked
> > > > it.  Is there some issue with non-i386 CPUs or with some Ieee1275
> > > > implementations that makes this alignment a requirement?
> > >
> > > It was a hack for PowerPC openfirmware.  I don't know why it was
> needed.
> > > I didn't have time and desire to debug openfirmware to find out what it
> > > wants.
> >
> > Is the hack you're referring to GRUB_MOD_GAP, GRUB_MOD_ALIGN or both?
>
> I'm referring to GRUB_MOD_GAP.
>
> > Btw, I suspect GRUB_MOD_GAP might be related to the modules overlapping
> with
> > the BSS because of a firmware loader bug.  Is there a correlation between
> > the needed GRUB_MOD_GAP and the BSS size?
>
> I don't see any correlation.
>
> I made 3 images with the gap of 0x4000, 0x8000 and 0xc000.  Then I added
> an uninitialized array to the kernel, 0x4000 bytes long, and made
> another 3 images with the same gap sizes.  The images with the 0x4000
> gap don't boot and the images with the gap sized 0x8000 and 0xc000 boot
> regardless of the array.

Stupid question but have you ensured/checked that this array isn't optimized
out?

>
>
> That's PowerMac G3 "Blue and White".
>
> --
> Regards,
> Pavel Roskin
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git

--00163662e5c6442ba6046cf7b2b4
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Mon, Jun 22, 2009 at 9:51 PM, Pavel R=
oskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.or=
g</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
<div class=3D"im">On Sun, 2009-06-21 at 21:33 +0200, Robert Millan wrote:<b=
r>
&gt; On Sun, Jun 21, 2009 at 03:08:19PM -0400, Pavel Roskin wrote:<br>
&gt; &gt; On Sun, 2009-06-21 at 20:50 +0200, Robert Millan wrote:<br>
&gt; &gt;<br>
&gt; &gt; &gt; Does anyone know why do we align ELF targets? =A0When I did =
the coreboot port,<br>
&gt; &gt; &gt; the ELF part was based on existing Ieee1275 code, so I guess=
 I just mimicked<br>
&gt; &gt; &gt; it. =A0Is there some issue with non-i386 CPUs or with some I=
eee1275<br>
&gt; &gt; &gt; implementations that makes this alignment a requirement?<br>
&gt; &gt;<br>
&gt; &gt; It was a hack for PowerPC openfirmware. =A0I don&#39;t know why i=
t was needed.<br>
&gt; &gt; I didn&#39;t have time and desire to debug openfirmware to find o=
ut what it<br>
&gt; &gt; wants.<br>
&gt;<br>
&gt; Is the hack you&#39;re referring to GRUB_MOD_GAP, GRUB_MOD_ALIGN or bo=
th?<br>
<br>
</div>I&#39;m referring to GRUB_MOD_GAP.<br>
<div class=3D"im"><br>
&gt; Btw, I suspect GRUB_MOD_GAP might be related to the modules overlappin=
g with<br>
&gt; the BSS because of a firmware loader bug. =A0Is there a correlation be=
tween<br>
&gt; the needed GRUB_MOD_GAP and the BSS size?<br>
<br>
</div>I don&#39;t see any correlation.<br>
<br>
I made 3 images with the gap of 0x4000, 0x8000 and 0xc000. =A0Then I added<=
br>
an uninitialized array to the kernel, 0x4000 bytes long, and made<br>
another 3 images with the same gap sizes. =A0The images with the 0x4000<br>
gap don&#39;t boot and the images with the gap sized 0x8000 and 0xc000 boot=
<br>
regardless of the array.</blockquote><div>Stupid question but have you ensu=
red/checked that this array isn&#39;t optimized out?<br></div><blockquote c=
lass=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, 204, 204); ma=
rgin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
<br>
That&#39;s PowerMac G3 &quot;Blue and White&quot;.<br>
<br>
--<br>
Regards,<br>
<font color=3D"#888888">Pavel Roskin<br>
</font><div><div></div><div class=3D"h5"><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</div></div></blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>=
Vladimir &#39;phcoder&#39; Serbinenko<br><br>Personal git repository: <a hr=
ef=3D"http://repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phco=
der.git</a><br>


--00163662e5c6442ba6046cf7b2b4--


