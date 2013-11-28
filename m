Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VlvEU-0007Fl-Ny
	for mharc-grub-devel@gnu.org; Thu, 28 Nov 2013 01:37:50 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40450)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlvES-0007Fa-M1
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:37:49 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlvER-0002Nb-L1
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:37:48 -0500
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:57702)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VlvER-0002NH-DW
	for grub-devel@gnu.org; Thu, 28 Nov 2013 01:37:47 -0500
Received: by mail-wi0-f181.google.com with SMTP id hq4so375447wib.8
	for <grub-devel@gnu.org>; Wed, 27 Nov 2013 22:37:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=iY0dP7Y+yRgmFIFpQtAkQdl1lPgJ7tG3G+GR1iwpfYw=;
	b=tnirRBP8k/pcJRn9CW9qSL7NiKxQtIe9E0NsfLRTL5NF8pCDTU3rXtFxmM8Lz74d8+
	/EwVC8l2yViN/9mq5bJFzL1H+Qn+itxo5J7a/z1PCnM1Q0yj+on9EnPX33/maMYydx6L
	Opet9cyAk8qijO+nv4ayaxCCsydRofRzQZ4EZjYUsKON/09aRYSdjJTH+ZIsIaY0kI0u
	8K3yiqxn2I2SflPTklInkHiZ7jC0v7urp1JXYqIl0Vik24QQh4CemHzVZBjOGRWDHA83
	6ZoeRLvWFveAYJXKyPCLXTjky/kF5VIYMJEHilFfCcrgiW+bWdgGpZzG9+7s3J7RUnBR
	5vqw==
MIME-Version: 1.0
X-Received: by 10.180.13.142 with SMTP id h14mr939385wic.3.1385620666574; Wed,
	27 Nov 2013 22:37:46 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:37:46 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Wed, 27 Nov 2013 22:37:46 -0800 (PST)
In-Reply-To: <20131126204033.44ccb984@opensuse.site>
References: <20131126204033.44ccb984@opensuse.site>
Date: Thu, 28 Nov 2013 07:37:46 +0100
Message-ID: <CAEaD8JM2KW=yzLFnQ-mCn3fnDr1g3KCYAhvSorQ9q6Z7eZ4V5A@mail.gmail.com>
Subject: Re: grub-mkimage and other utils documentation
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c23dc29fee1c04ec36f35b
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::235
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
X-List-Received-Date: Thu, 28 Nov 2013 06:37:49 -0000

--001a11c23dc29fee1c04ec36f35b
Content-Type: text/plain; charset=ISO-8859-1

Main user tools are install mknetdir mkrescue mkstandalone editenv mkconfig
mkfont mklayout. Skip setup it's useful to have around for devs but has no
interface stability and generally better be left alone.
Thank you very much for taking care of this
On Nov 26, 2013 5:41 PM, "Andrey Borzenkov" <arvidjaar@gmail.com> wrote:

> I started to clean --pubkey in docs, hit grub-mkimage reference, hit
> "grub-install is just a shell script" ... it really needs cleanup. Is
> grub-install terse description intentional? If not, I'm going to
> actually document all utilities and all options not defined as hidden.
> We probably need to mention common options between various utilities
> as well.
>
> Or should some tools be skipped? I'm fine to document them in
> grub-devel though, but I'd like to have them documented /somewhere/.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--001a11c23dc29fee1c04ec36f35b
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>Main user tools are install mknetdir mkrescue mkstandalone editenv mkcon=
fig mkfont mklayout. Skip setup it&#39;s useful to have around for devs but=
 has no=A0 interface stability and generally better be left alone.<br>
Thank you very much for taking care of this</p>
<div class=3D"gmail_quote">On Nov 26, 2013 5:41 PM, &quot;Andrey Borzenkov&=
quot; &lt;<a href=3D"mailto:arvidjaar@gmail.com">arvidjaar@gmail.com</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
I started to clean --pubkey in docs, hit grub-mkimage reference, hit<br>
&quot;grub-install is just a shell script&quot; ... it really needs cleanup=
. Is<br>
grub-install terse description intentional? If not, I&#39;m going to<br>
actually document all utilities and all options not defined as hidden.<br>
We probably need to mention common options between various utilities<br>
as well.<br>
<br>
Or should some tools be skipped? I&#39;m fine to document them in<br>
grub-devel though, but I&#39;d like to have them documented /somewhere/.<br=
>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--001a11c23dc29fee1c04ec36f35b--

