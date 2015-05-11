Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YrlE2-00085M-HY
	for mharc-grub-devel@gnu.org; Mon, 11 May 2015 06:46:18 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59466)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlE0-00085B-PC
	for grub-devel@gnu.org; Mon, 11 May 2015 06:46:17 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlDz-0003E4-N5
	for grub-devel@gnu.org; Mon, 11 May 2015 06:46:16 -0400
Received: from mail-wi0-x22f.google.com ([2a00:1450:400c:c05::22f]:37775)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YrlDz-0003Dx-GE
	for grub-devel@gnu.org; Mon, 11 May 2015 06:46:15 -0400
Received: by widdi4 with SMTP id di4so91271095wid.0
	for <grub-devel@gnu.org>; Mon, 11 May 2015 03:46:14 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=hzuYeZ5bpiyjwfsS60er71jHpDYBYmEqUVC7l6MOryg=;
	b=xKdAhdR1JEI1s5a17P+fPlJXSV8bRLXhZ0w/iQTuNMXelYgzONaqLs+Z99Kh3bazWF
	uVRy7xl7gKpKvgxF4sxHW3NCOOvGTsTGtZ+AaiaOXmwWXYxtOK3djgIMnetUGMjVlHNP
	uE8ArQihY1et4+lS+ZT4/54+oUL0s5fjIqLpDedteVsNuHR8/qLMAiAfOS+i8o2b91Ic
	CWmgAg81oYBlgK41+m2WHXgHsqxNQvoo2ppakMvOum66vVfxUStjUY+/eL0fAXM18GAA
	VOFf+umDSc4TBd8V0xExoO2odQioqQ4ZDYrWKn57kZUaP/AghFc6ZNndW6VxH5It2wE3
	I/RA==
MIME-Version: 1.0
X-Received: by 10.194.82.38 with SMTP id f6mr18430571wjy.16.1431341174851;
	Mon, 11 May 2015 03:46:14 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 03:46:14 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Mon, 11 May 2015 03:46:14 -0700 (PDT)
In-Reply-To: <20150511104305.GB29233@aepfle.de>
References: <20150507145426.GA26929@aepfle.de> <554B7DBA.8060501@gmail.com>
	<CAA91j0Uw+7tk+zSnpttHKihNseagR8eGDUOfVtWwf1+6GOXByQ@mail.gmail.com>
	<554B830A.8040400@gmail.com> <20150508100958.GA13979@aepfle.de>
	<CAEaD8JOVmj8EemMNUZmjNT0eGA=Odc6W9k6zB04aXsJimrcVgw@mail.gmail.com>
	<20150508111515.GA5612@aepfle.de>
	<CAA91j0WO0OOpdw6X0wLWFdM2iR=Lmt5TVqjguH=rGf-QgfnpGg@mail.gmail.com>
	<20150511093646.GA17438@aepfle.de>
	<CAA91j0WN_+nW5dZWhzJhe-nDi=yViBZODrmiusBZSUvYS5X9fw@mail.gmail.com>
	<20150511104305.GB29233@aepfle.de>
Date: Mon, 11 May 2015 12:46:14 +0200
Message-ID: <CAEaD8JP0Fh5BQYwL-yoiPVXnHihWaX=2=gGu5zxqHoX0tjJ8sg@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7bf0bfc2478f800515cc16a0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::22f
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
X-List-Received-Date: Mon, 11 May 2015 10:46:17 -0000

--047d7bf0bfc2478f800515cc16a0
Content-Type: text/plain; charset=UTF-8

The patch has been reviewed upstream and needs improvement
On May 11, 2015 12:43 PM, "Olaf Hering" <olaf@aepfle.de> wrote:

> On Mon, May 11, Andrei Borzenkov wrote:
>
> > SUSE could be the first :)
>
> https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=759018 indicates that
> Debian uses the referenced patches. Looks like they are ignored
> upstream.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7bf0bfc2478f800515cc16a0
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">The patch has been reviewed upstream and needs improvement</=
p>
<div class=3D"gmail_quote">On May 11, 2015 12:43 PM, &quot;Olaf Hering&quot=
; &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br ty=
pe=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 =
.8ex;border-left:1px #ccc solid;padding-left:1ex">On Mon, May 11, Andrei Bo=
rzenkov wrote:<br>
<br>
&gt; SUSE could be the first :)<br>
<br>
<a href=3D"https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D759018" targ=
et=3D"_blank">https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D759018</a=
> indicates that<br>
Debian uses the referenced patches. Looks like they are ignored<br>
upstream.<br>
<br>
Olaf<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7bf0bfc2478f800515cc16a0--

