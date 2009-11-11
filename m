Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N814d-0007jd-U5
	for mharc-grub-devel@gnu.org; Tue, 10 Nov 2009 19:28:36 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N814b-0007fq-Dh
	for grub-devel@gnu.org; Tue, 10 Nov 2009 19:28:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N814W-0007Xs-3x
	for grub-devel@gnu.org; Tue, 10 Nov 2009 19:28:32 -0500
Received: from [199.232.76.173] (port=57593 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N814V-0007XZ-QX
	for grub-devel@gnu.org; Tue, 10 Nov 2009 19:28:27 -0500
Received: from mail-ew0-f228.google.com ([209.85.219.228]:48165)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <mardok45@gmail.com>) id 1N814V-0001vi-9S
	for grub-devel@gnu.org; Tue, 10 Nov 2009 19:28:27 -0500
Received: by ewy28 with SMTP id 28so1426369ewy.42
	for <grub-devel@gnu.org>; Tue, 10 Nov 2009 16:28:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=KOzVyXZsA3SjrDarWSL+NsLOJ7qD+a7ZtWPKSQKEkMA=;
	b=tY1GsONytYMscg1ZAS60apylI/dq6DEJOznMhIdjXkPvk/BrM05KPhv0BZDC7+i2Tl
	99i1i9glIAdAHAQh5bG1IcH3DNAl7rtYp5DlX+08GzObDbO7hpbFZOJyoo9p/pV58oU8
	JiZ1B3aleiFu2+BZPQGBp0U6AVdfOrYnKg+Aw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=B2vMCICTVE870iu8buK3yDYgVl908ucrznJDx5qhKtggDcKCqaYYMoyKPiZXXABIVl
	i1Gu2zzbcCZ3Ub4Ch+pVyl+sT/b3h3clQjl+6vpf1+CJhIND+LIX20RO/fWWrw6ksicb
	S9uP1uIxpyMJtKaVKy3Du6t2ATjiracYPoftI=
MIME-Version: 1.0
Received: by 10.216.88.6 with SMTP id z6mr291699wee.52.1257899305590; Tue, 10 
	Nov 2009 16:28:25 -0800 (PST)
In-Reply-To: <4AF3D2D7.10204@parallels.com>
References: <8bb81f540911050959u4a240e62wc005f99ea2ee28de@mail.gmail.com>
	<4AF3D2D7.10204@parallels.com>
Date: Tue, 10 Nov 2009 19:28:25 -0500
Message-ID: <8bb81f540911101628o3d0613eer1d9cf4423a99112a@mail.gmail.com>
From: mardok45 <mardok45@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e6d9746e45df6b04780d8100
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Feature request: network devices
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
X-List-Received-Date: Wed, 11 Nov 2009 00:28:33 -0000

--0016e6d9746e45df6b04780d8100
Content-Type: text/plain; charset=ISO-8859-1

Are you talking about Grub legacy?  I would like to use Grub2 just for the
sake of being up-to-date.

What needs to be added to Grub2 to be able to boot via TFTP?  I can't make
any promises, but I would like to see if I can add the features myself as a
side project (when I'm not busy with school).

On Fri, Nov 6, 2009 at 2:40 AM, Vasily Averin <vvs@parallels.com> wrote:

> mardok45 wrote:
> > I'm attempting to load Grub2 off a DHCP server with Macintosh's
> > (PowerPC) Netboot.
> >
> > I am able to boot Grub2, but it gives me the following errors:
> >
> > error: no such disk
> > Unsupported type network for device last-boot
> > Unsupported type network for device last-boot
> > error: no such disk
>
> I've used grub from bean's git repository and lightly patched it to add
> memdisk
> module for efi.
> Then I've created grub.efi binary with embed grub.cfg and embed disk with
> kernel
> image.
>
> > I'd like to make a feature request to have network device drivers.  It'd
> > be nice to be able to boot off the network and be prompted with a menu
> > that allows you to boot into one of several different Linux environment
> > contained on a server.  Maintenance and imaging are the main things I
> > want to use this for.
> >
> >
> > ------------------------------------------------------------------------
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

--0016e6d9746e45df6b04780d8100
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Are you talking about Grub legacy?=A0 I would like to use Grub2 just for th=
e sake of being up-to-date.=A0 <br><br>What needs to be added to Grub2 to b=
e able to boot via TFTP?=A0 I can&#39;t make any promises, but I would like=
 to see if I can add the features myself as a side project (when I&#39;m no=
t busy with school).<br>
<br><div class=3D"gmail_quote">On Fri, Nov 6, 2009 at 2:40 AM, Vasily Averi=
n <span dir=3D"ltr">&lt;<a href=3D"mailto:vvs@parallels.com">vvs@parallels.=
com</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"bor=
der-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-=
left: 1ex;">
<div class=3D"im">mardok45 wrote:<br>
&gt; I&#39;m attempting to load Grub2 off a DHCP server with Macintosh&#39;=
s<br>
&gt; (PowerPC) Netboot.<br>
&gt;<br>
&gt; I am able to boot Grub2, but it gives me the following errors:<br>
&gt;<br>
&gt; error: no such disk<br>
&gt; Unsupported type network for device last-boot<br>
&gt; Unsupported type network for device last-boot<br>
&gt; error: no such disk<br>
<br>
</div>I&#39;ve used grub from bean&#39;s git repository and lightly patched=
 it to add memdisk<br>
module for efi.<br>
Then I&#39;ve created grub.efi binary with embed grub.cfg and embed disk wi=
th kernel<br>
image.<br>
<div class=3D"im"><br>
&gt; I&#39;d like to make a feature request to have network device drivers.=
 =A0It&#39;d<br>
&gt; be nice to be able to boot off the network and be prompted with a menu=
<br>
&gt; that allows you to boot into one of several different Linux environmen=
t<br>
&gt; contained on a server. =A0Maintenance and imaging are the main things =
I<br>
&gt; want to use this for.<br>
&gt;<br>
&gt;<br>
</div>&gt; ----------------------------------------------------------------=
--------<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
&gt; <a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D=
"_blank">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br>

--0016e6d9746e45df6b04780d8100--


