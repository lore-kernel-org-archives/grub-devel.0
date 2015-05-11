Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Yrln9-0008L3-UD
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 07:22:35 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:38214)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrln7-0008Hz-7y
	for grub-devel@gnu.org; Mon, 11 May 2015 07:22:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrln5-00058f-Rw
	for grub-devel@gnu.org; Mon, 11 May 2015 07:22:33 -0400
Received: from mail-wi0-x235.google.com ([2a00:1450:400c:c05::235]:38869)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1Yrln5-00055k-Ld
	for grub-devel@gnu.org; Mon, 11 May 2015 07:22:31 -0400
Received: by wiun10 with SMTP id n10so92297042wiu.1
	for <grub-devel@gnu.org>; Mon, 11 May 2015 04:22:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=ALjv/QibtNXZgDAq0OgHtyqbv2lytZxhN8aTeEotAXo=;
	b=AOt+P7Eu2nrm+pXKr3SbqKPYcAnturlJcgdOHDmtHXtI/GjwUGWx19Fj6utq/kxiFo
	1HS8x8TG0UEDeVr18XoFnCacl6sjJJ69uCnHtxbA5aKXAexIqh2fbMqvL8tSa3iTcVVh
	DYlmF5W5guoMkSWj5Q+ar7UuYx5UBO6UfnTH0x/bpLSfhiDNQjzwFrQKxXmsxgMHEyol
	6nXRpH8hu1LZpq9CPUuV021yj0EOlcjASt0cjXHXnZtPeatppuO5nY56VBi+ByYEp8Dz
	ixTFIQpdlaU8dDmvjmQPn3zWFsw+GpJ3QP5yC2zALiAfOjPEzUY5ywDt7ZIxFBrQmZQq
	59Zw==
MIME-Version: 1.0
X-Received: by 10.194.77.205 with SMTP id u13mr19093418wjw.48.1431343350994;
	Mon, 11 May 2015 04:22:30 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 04:22:30 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 04:22:30 -0700 (PDT)
In-Reply-To: <20150511110404.GA6346@aepfle.de>
References: <CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
	<554B830A.8040400@gmail.com> <20150508100958.GA13979@aepfle.de>
	<CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
	<20150508111515.GA5612@aepfle.de>
	<CAA91j0WO0OOpdw6X0wLWFdM2iR=Lmt5TVqjguH=rGf-QgfnpGg@mail.gmail.com>
	<20150511093646.GA17438@aepfle.de>
	<CAA91j0WN_+nW5dZWhzJhe-nDi=yViBZODrmiusBZSUvYS5X9fw@mail.gmail.com>
	<20150511104305.GB29233@aepfle.de>
	<CAEaD8JP0Fh5BQYwL-yoiPVXnHihWaX=2=gGu5zxqHoX0tjJ8sg@mail.gmail.com>
	<20150511110404.GA6346@aepfle.de>
Date: Mon, 11 May 2015 13:22:30 +0200
Message-ID: <CAEaD8JOhSBQGaX73mWJTEE0jin9v1m7aYN-9Cn4=tPQLN6XaiQ@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bfcedb6fcdbc70515cc97d7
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
X-List-Received-Date: Mon, 11 May 2015 11:22:34 -0000

--047d7bfcedb6fcdbc70515cc97d7
Content-Type: text/plain; charset=UTF-8

It was sent on March 27
On May 11, 2015 1:04 PM, "Olaf Hering" <olaf@aepfle.de> wrote:

> On Mon, May 11, Vladimir 'phcoder' Serbinenko wrote:
>
> > The patch has been reviewed upstream and needs improvement
>
> I see no followup to v2 of the patch.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bfcedb6fcdbc70515cc97d7
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">It was sent on March 27</p>
<div class=3D"gmail_quote">On May 11, 2015 1:04 PM, &quot;Olaf Hering&quot;=
 &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br typ=
e=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, May 11, Vladimir &=
#39;phcoder&#39; Serbinenko wrote:<br>
<br>
&gt; The patch has been reviewed upstream and needs improvement<br>
<br>
I see no followup to v2 of the patch.<br>
<br>
Olaf<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bfcedb6fcdbc70515cc97d7--

