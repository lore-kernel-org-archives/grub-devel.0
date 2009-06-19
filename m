Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHgZ2-0001o9-Bg
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 12:03:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHgYy-0001hb-8D
	for grub-devel@gnu.org; Fri, 19 Jun 2009 12:03:36 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHgYs-0001cp-JO
	for grub-devel@gnu.org; Fri, 19 Jun 2009 12:03:34 -0400
Received: from [199.232.76.173] (port=35057 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHgYs-0001cM-07
	for grub-devel@gnu.org; Fri, 19 Jun 2009 12:03:30 -0400
Received: from mail-bw0-f216.google.com ([209.85.218.216]:45093)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MHgYq-00021u-V6
	for grub-devel@gnu.org; Fri, 19 Jun 2009 12:03:29 -0400
Received: by bwz12 with SMTP id 12so408086bwz.42
	for <grub-devel@gnu.org>; Fri, 19 Jun 2009 09:03:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=aGnROxzfFAZhSH50DwWwrEu9KxznYEE+rUEV5qvx6JI=;
	b=HChyGcJh2/58rbOiZTL7SAwx22z/eoE//rbmBmucbVcYb8aLcBkF47Gxmw8X3dnB45
	2N3Vpk/xE6T2dTlRq0aoy9cunWKVASVyfBiUKXb9Ty0MZ9N4D5cTkLM2FZXRuHWZBVS/
	gwau0fOHVBf0481dtibqauUT4E55gm3drR/EY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=LTvYKYxJFShn5MaC0xCdt6bE7AzvJbHA2UTVV9DphGXJFesFLNSi7wb45UZfkr+/ea
	b7p1ybxNBp9HOTjLaTDffok1eT4GIAQvCkR6l+UJwARKdCcuSPkABA2XlH7Jq0fVzvv6
	By0jEHsQ6kH/BiPGBiNQCqrWXq97qzv25uhGo=
MIME-Version: 1.0
Received: by 10.204.77.78 with SMTP id f14mr2718425bkk.76.1245427403802; Fri, 
	19 Jun 2009 09:03:23 -0700 (PDT)
In-Reply-To: <1245426366.2820.2.camel@mj>
References: <d7ead6de0906170627w731eeda4mfc938d493da231c@mail.gmail.com>
	<1245426366.2820.2.camel@mj>
Date: Fri, 19 Jun 2009 18:03:23 +0200
Message-ID: <d7ead6de0906190903q1ec869c6w55f3e1e36d4f9799@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001485f79470ff539f046cb5a932
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] fix building bug with --enable-grub-emu-usb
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
X-List-Received-Date: Fri, 19 Jun 2009 16:03:37 -0000

--001485f79470ff539f046cb5a932
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Fri, Jun 19, 2009 at 5:46 PM, Pavel Roskin <proski@gnu.org> wrote:

> On Wed, 2009-06-17 at 15:27 +0200, Vladimir 'phcoder' Serbinenko wrote:
> > Hello. This is a fix for problem in subject line. I believe this fix
> > to be correct and legitimate but as I don't know ruby well could
> > someone review it? If nobody knows ruby in depth I think we can commit
> > this even without deep review
>
> I would prefer that we take a different approach with grub-emu.  I think
> the USB support should be enabled whenever libusb is enabled.

See my other patch for it

>  If libusb
> is missing, then the USB related code should be omitted from the sources
> using preprocessor directives.  The build system doesn't need to know
> anything about it.

This proposition would go to Marco Gerards - original author of this code. I
personaly don't like putting a whole file in #ifdef but it's matter of taset
(AFAIK there is no technical reason not to do so). Perhaps we can discuss it
on IRC?

>
>
> Generally, please think how to reduce complexity, not how to add to it.
> Complex systems are harder to maintain.
>
This patch wouldn't increase complexity. It just moves a bit of complexity
from ruby to (g)make by defining a variable.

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

--001485f79470ff539f046cb5a932
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Jun 19, 2009 at 5:46 PM, Pavel R=
oskin <span dir=3D"ltr">&lt;<a href=3D"mailto:proski@gnu.org">proski@gnu.or=
g</a>&gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"borde=
r-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-le=
ft: 1ex;">
<div class=3D"im">On Wed, 2009-06-17 at 15:27 +0200, Vladimir &#39;phcoder&=
#39; Serbinenko wrote:<br>
&gt; Hello. This is a fix for problem in subject line. I believe this fix<b=
r>
&gt; to be correct and legitimate but as I don&#39;t know ruby well could<b=
r>
&gt; someone review it? If nobody knows ruby in depth I think we can commit=
<br>
&gt; this even without deep review<br>
<br>
</div>I would prefer that we take a different approach with grub-emu. =A0I =
think<br>
the USB support should be enabled whenever libusb is enabled. </blockquote>=
<div>See my other patch for it <br></div><blockquote class=3D"gmail_quote" =
style=3D"border-left: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8=
ex; padding-left: 1ex;">
=A0If libusb<br>
is missing, then the USB related code should be omitted from the sources<br=
>
using preprocessor directives. =A0The build system doesn&#39;t need to know=
<br>
anything about it.</blockquote><div>This proposition would go to Marco Gera=
rds - original author of this code. I personaly don&#39;t like putting a wh=
ole file in #ifdef but it&#39;s matter of taset (AFAIK there is no technica=
l reason not to do so). Perhaps we can discuss it on IRC?<br>
</div><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb=
(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;"><br>
<br>
Generally, please think how to reduce complexity, not how to add to it.<br>
Complex systems are harder to maintain.<br>
</blockquote><div>This patch wouldn&#39;t increase complexity. It just move=
s a bit of complexity from ruby to (g)make by defining a variable. <br></di=
v><blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204=
, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">
<br>
--<br>
Regards,<br>
Pavel Roskin<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br clear=3D"all"><br>-- <br>Regards<br>Vladimir &#3=
9;phcoder&#39; Serbinenko<br><br>Personal git repository: <a href=3D"http:/=
/repo.or.cz/w/grub2/phcoder.git">http://repo.or.cz/w/grub2/phcoder.git</a><=
br>


--001485f79470ff539f046cb5a932--


