Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SnRFL-0008FY-VS
	for mharc-grub-devel@gnu.org; Sat, 07 Jul 2012 05:24:11 -0400
Received: from eggs.gnu.org ([208.118.235.92]:41733)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <npsomas@gmail.com>) id 1SnRFI-0008FD-F9
	for grub-devel@gnu.org; Sat, 07 Jul 2012 05:24:09 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <npsomas@gmail.com>) id 1SnRFG-0007nR-IU
	for grub-devel@gnu.org; Sat, 07 Jul 2012 05:24:08 -0400
Received: from mail-wi0-f177.google.com ([209.85.212.177]:34142)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <npsomas@gmail.com>) id 1SnRFG-0007mz-A2
	for grub-devel@gnu.org; Sat, 07 Jul 2012 05:24:06 -0400
Received: by wibhm11 with SMTP id hm11so1063144wib.12
	for <grub-devel@gnu.org>; Sat, 07 Jul 2012 02:24:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	bh=tLMCgpSvn+jC+RTpKrFUP9eEdHz3rU62ERFtzzRxCd4=;
	b=kPR8lA76b6FY0WQpHDjYJGjQRchQIGQg4ge13IQUGyISKE9+GXs4GGnrGCKbf0PTdX
	ggw6yj0M644Lx8tXndvsETK4uqULL8nQD9ZPedSt+Z7xmfwH4MAg9PXe4l29DyeJhGoD
	HMPBc1/L37g10QHju8IYDJD9Iosfz5nFBN8rEVkJ/IVS3h0ahrHZvWYdylN9mC/4NOiA
	JYNWugMf3MJxFHfu2IEtUk+CfC9oZ3iIo3rQLF6/iyzazvtmOQ105EUZ6vIgHewYph7h
	a4zLskQixBvqNClXr+NXQuWlbRt/xOgBMSnsmt2S0oaYf3Sz1MVVI8IeEvGxOjBdSvkF
	miYQ==
MIME-Version: 1.0
Received: by 10.217.0.193 with SMTP id l43mr716641wes.180.1341653043690; Sat,
	07 Jul 2012 02:24:03 -0700 (PDT)
Sender: npsomas@gmail.com
Received: by 10.223.112.75 with HTTP; Sat, 7 Jul 2012 02:24:03 -0700 (PDT)
In-Reply-To: <4FF7FBC5.8000107@gmail.com>
References: <CAD+5muofyUe2+Gk+Ak2vkySV5P==OWrdBFuUCtWkBrruOrMmrw@mail.gmail.com>
	<4FF7FBC5.8000107@gmail.com>
Date: Sat, 7 Jul 2012 19:24:03 +1000
X-Google-Sender-Auth: oIxM4GYgHdwKToPN4PCZB--_Vmc
Message-ID: <CAD+5mupjb_+h+rvpaMRHbbEQuD7-wyOUQjrbGs5d_LbuYXf1oA@mail.gmail.com>
Subject: Re: Measurements during boot
From: Nicholas Psomas <npso385@cse.unsw.edu.au>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf301fbe0f14bc8304c439f191
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.212.177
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
X-List-Received-Date: Sat, 07 Jul 2012 09:24:10 -0000

--20cf301fbe0f14bc8304c439f191
Content-Type: text/plain; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

I really didn't want to debate the purposes and ethics of the hardware
(it's bound to devolve to bickering), just some advice on how I could
better understand the grub source so I could use and develop with it.


On Sat, Jul 7, 2012 at 7:05 PM, Vladimir '=F6-coder/phcoder' Serbinenko <
phcoder@gmail.com> wrote:

> > I've begun writing
>
> > some interfaces to the hardware (TPM),
>
> TPM is an instrument of denying freedom. For more details read
> http://www.gnu.org/philosophy/can-you-trust.html. As we're GNU projext
> this policy is out of discussion.
> --
> Regards
> Vladimir '=F6-coder/phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--20cf301fbe0f14bc8304c439f191
Content-Type: text/html; charset=ISO-8859-7
Content-Transfer-Encoding: quoted-printable

I really didn&#39;t want to debate the purposes and ethics of the hardware =
(it&#39;s bound to devolve to bickering), just some advice on how I could b=
etter understand the grub source so I could use and develop with it.<div>
<br></div><div><br><div class=3D"gmail_quote">On Sat, Jul 7, 2012 at 7:05 P=
M, Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko <span dir=3D"ltr">&lt;<a=
 href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&=
gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex"><div class=3D"im">&gt; I&#39;ve begun writin=
g<br>
<br>
&gt; some interfaces to the hardware (TPM),<br>
<br>
</div>TPM is an instrument of denying freedom. For more details read<br>
<a href=3D"http://www.gnu.org/philosophy/can-you-trust.html" target=3D"_bla=
nk">http://www.gnu.org/philosophy/can-you-trust.html</a>. As we&#39;re GNU =
projext<br>
this policy is out of discussion.<br>
<span class=3D"HOEnZb"><font color=3D"#888888">--<br>
Regards<br>
Vladimir &#39;=F6-coder/phcoder&#39; Serbinenko<br>
<br>
</font></span><br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br></div>

--20cf301fbe0f14bc8304c439f191--

