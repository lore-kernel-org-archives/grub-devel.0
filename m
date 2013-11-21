Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VjW8n-0006fa-A4
	for mharc-grub-devel@gnu.org; Thu, 21 Nov 2013 10:26:01 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43763)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjW8k-0006fS-8K
	for grub-devel@gnu.org; Thu, 21 Nov 2013 10:25:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjW8d-0005gI-O8
	for grub-devel@gnu.org; Thu, 21 Nov 2013 10:25:58 -0500
Received: from mail-wi0-x231.google.com ([2a00:1450:400c:c05::231]:42699)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1VjW8d-0005g4-GG
	for grub-devel@gnu.org; Thu, 21 Nov 2013 10:25:51 -0500
Received: by mail-wi0-f177.google.com with SMTP id hq4so1208458wib.16
	for <grub-devel@gnu.org>; Thu, 21 Nov 2013 07:25:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=3HWw45Gu1EQ/h6p3xqY9BrS0yZWPfDPRrGRMYRu3J8M=;
	b=SX6jhl048X46iitWfw7CbOgd8SmunRng4YJVV/ltG8GTGovCEzb/3IEr6eR6OI3nMd
	ULCOXcyqIBV8w72unLKaUX16CzxzrlpTM79iX5TQXzkzoFBgaqmREAsiedV5cnGTuh8N
	ufFaRuxatzkuxxnQquYZo5uZTV2zf5dbVfRcfrO9KudgChqjYrxxuyaPU2KEOpexUqpU
	Z3fpRt84EstVHdo3qqnNGcNN6BXjTEiple5qb26zy5w4+UwwC/iWe3qmSV2rCxt4rJUh
	PeeC2MTW7mOjNk9Zt/OYIoUVLmziEyNfeaT+G0dCYSG0rUxbDkuxYOAVeA/4VOeZbAvc
	2How==
MIME-Version: 1.0
X-Received: by 10.194.89.105 with SMTP id bn9mr195356wjb.82.1385047550093;
	Thu, 21 Nov 2013 07:25:50 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 21 Nov 2013 07:25:49 -0800 (PST)
Received: by 10.180.39.193 with HTTP; Thu, 21 Nov 2013 07:25:49 -0800 (PST)
In-Reply-To: <528E1775.9090304@neuf.fr>
References: <528E1775.9090304@neuf.fr>
Date: Thu, 21 Nov 2013 16:25:49 +0100
Message-ID: <CAEaD8JOpqfJ1wb+2Hu-q=9BEFBaq66i91fvHH0XBscDBGT0X9A@mail.gmail.com>
Subject: Re: Shouldn't unicode.pf2 be installed into /boot/grub ?
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf10aca386dce04ebb183ef
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::231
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
X-List-Received-Date: Thu, 21 Nov 2013 15:25:59 -0000

--047d7bf10aca386dce04ebb183ef
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

This part is only for backward compatibility. New grub loads fonts from
$prefix/fonts
On Nov 21, 2013 3:24 PM, "R=E9mi Mathieu" <remi.mathieu@neuf.fr> wrote:

> Hi
>
> Here is what can be found in grub.cfg
>
> /"search --no-floppy --fs-uuid --set=3Droot <system_uuid>//
> //if loadfont /usr/share/grub/unicode.pf2 ; then//"
> /
> GNU/Linux file hierarchie has been defined to keep together what is neede=
d
> for any operation. So, shouldn't all material needed by grub to be kept i=
n
> the /grub directory and the file unicode.pf2 be installed at grub-install
> time into this very directory ?
>
> Arbiel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bf10aca386dce04ebb183ef
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>This part is only for backward compatibility. New grub loads fonts from =
$prefix/fonts</p>
<div class=3D"gmail_quote">On Nov 21, 2013 3:24 PM, &quot;R=E9mi Mathieu&qu=
ot; &lt;<a href=3D"mailto:remi.mathieu@neuf.fr">remi.mathieu@neuf.fr</a>&gt=
; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quote" style=3D=
"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
Hi<br>
<br>
Here is what can be found in grub.cfg<br>
<br>
/&quot;search --no-floppy --fs-uuid --set=3Droot &lt;system_uuid&gt;//<br>
//if loadfont /usr/share/grub/unicode.pf2 ; then//&quot;<br>
/<br>
GNU/Linux file hierarchie has been defined to keep together what is needed =
for any operation. So, shouldn&#39;t all material needed by grub to be kept=
 in the /grub directory and the file unicode.pf2 be installed at grub-insta=
ll time into this very directory ?<br>

<br>
Arbiel<br>
<br>
______________________________<u></u>_________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/<u></u>listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bf10aca386dce04ebb183ef--

