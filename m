Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MHXGv-0000vO-CO
	for mharc-grub-devel@gnu.org; Fri, 19 Jun 2009 02:08:21 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MHXGs-0000tY-Jy
	for grub-devel@gnu.org; Fri, 19 Jun 2009 02:08:18 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MHXGn-0000pA-0G
	for grub-devel@gnu.org; Fri, 19 Jun 2009 02:08:17 -0400
Received: from [199.232.76.173] (port=51802 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MHXGm-0000oo-OI
	for grub-devel@gnu.org; Fri, 19 Jun 2009 02:08:12 -0400
Received: from mail-qy0-f185.google.com ([209.85.221.185]:38147)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1MHXGl-0005Kd-1J
	for grub-devel@gnu.org; Fri, 19 Jun 2009 02:08:11 -0400
Received: by qyk15 with SMTP id 15so2188940qyk.14
	for <grub-devel@gnu.org>; Thu, 18 Jun 2009 23:08:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=WamnIooCl6Gqnr03mvu67ILJVJcOVhq3CTX4veyR9u4=;
	b=EM43WpLSYY+BWjW2KMb69EpbFZ/GqVaGZv4lxoWN3Vh/8V3PinoexWVKrJYmJ74QsY
	QHWz0pq9fsqXXZDPYhefrgGaj9yB3xWK0Z8Z0J2qksyD0q52iX93hz9MCgUaaR9YR2ru
	OV9pmCXkqdaHpYtJg7ZA4fuMdjROPwZAHC4xI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=YlibL6LNS+6Mvv7UM+hlGMAM44GgsXQFcJ0GQdh+NGpo29l43ucoH0ZD20poJbMTc/
	FlrgUHnQ8tTk+nbCgWWuGrM4Cfc3EcqI2fDMzQwbfB4cDKk9tnTlKGtJT2DqT+2LeoAF
	v01FlLWlgF2VlUo6Loo0iLNz3aFLziD/qL8Gg=
MIME-Version: 1.0
Received: by 10.220.85.67 with SMTP id n3mr2339007vcl.53.1245391689858; Thu, 
	18 Jun 2009 23:08:09 -0700 (PDT)
In-Reply-To: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
References: <d7ead6de0904181159m6dadb571mc610fdbb5b1758e8@mail.gmail.com>
Date: Fri, 19 Jun 2009 16:08:09 +1000
Message-ID: <48f46e890906182308i67d33260w7e5c6ea71ab3c44c@mail.gmail.com>
From: Peter Cros <pxwpxw8@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016e646071047c0ce046cad59ec
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] bless command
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
X-List-Received-Date: Fri, 19 Jun 2009 06:08:19 -0000

--0016e646071047c0ce046cad59ec
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

Hi again,

Could the hfspbless patch be updated and hopefully committted to provide the
hfspbless module as standard in grub2.

It is valuable to enable auto-booting grub.efi installation on Apple Intel
Mac efi and also where Mac OSX/refit is not installed. Potentially for
automated grub.efi installation on Apple.

The old patch has not caught up with subsequent changes to hfsplus.c and
requires editing to get it to work.


On Sun, Apr 19, 2009 at 4:59 AM, Vladimir Serbinenko <phcoder@gmail.com>wrote:

> Hello, due to request by ams I wrote this. It's an analog of "bless"
> command available under OSX rewritten using grub2 fs functions and according
> to apple specification of hfs+ on-disk format. This command only update the
> blessed folder on a partition it doesn't change which drive is used for
> booting. The later will be a separate command. Also you can choose which
> volume to boot from by holding option key. Syntax:
> hfspbless <DIRECTORY>
> It works only on HFS+ volumes. Also due to the lack of hardware I wasn't
> unable to test this "in vivo"
>
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>


-- 
Cros (pxw)

--0016e646071047c0ce046cad59ec
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

Hi again,<br><br>Could the hfspbless patch be updated and hopefully committ=
ted to provide the hfspbless module as standard in grub2.<br><br>It is valu=
able to enable auto-booting grub.efi installation on Apple Intel Mac efi an=
d also where Mac OSX/refit is not installed. Potentially for automated grub=
.efi installation on Apple.<br>
<br>The old patch has not caught up with subsequent changes to hfsplus.c an=
d requires editing to get it to work.<br><br><br><div class=3D"gmail_quote"=
>On Sun, Apr 19, 2009 at 4:59 AM, Vladimir Serbinenko <span dir=3D"ltr">&lt=
;<a href=3D"mailto:phcoder@gmail.com">phcoder@gmail.com</a>&gt;</span> wrot=
e:<br>
<blockquote class=3D"gmail_quote" style=3D"border-left: 1px solid rgb(204, =
204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1ex;">Hello, due to req=
uest by ams I wrote this. It&#39;s an analog of &quot;bless&quot; command a=
vailable under OSX rewritten using grub2 fs functions and according to appl=
e specification of hfs+ on-disk format. This command only update the blesse=
d folder on a partition it doesn&#39;t change which drive is used for booti=
ng. The later will be a separate command. Also you can choose which volume =
to boot from by holding option key. Syntax:<br>

hfspbless &lt;DIRECTORY&gt;<br>It works only on HFS+ volumes. Also due to t=
he lack of hardware I wasn&#39;t unable to test this &quot;in vivo&quot;<br=
><br>=A0<br>
<br>_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
<br></blockquote></div><br><br clear=3D"all"><br>-- <br>Cros (pxw)<br><br><=
br>

--0016e646071047c0ce046cad59ec--


