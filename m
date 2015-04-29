Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YnUkk-0002Y3-Vb
	for mharc-grub-devel@gnu.org; Wed, 29 Apr 2015 12:22:26 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:54236)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnUki-0002Xu-At
	for grub-devel@gnu.org; Wed, 29 Apr 2015 12:22:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnUkg-0003Ze-Mc
	for grub-devel@gnu.org; Wed, 29 Apr 2015 12:22:24 -0400
Received: from mail-wi0-x234.google.com ([2a00:1450:400c:c05::234]:33165)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1YnUkg-0003ZT-F7
	for grub-devel@gnu.org; Wed, 29 Apr 2015 12:22:22 -0400
Received: by wief7 with SMTP id f7so44093194wie.0
	for <grub-devel@gnu.org>; Wed, 29 Apr 2015 09:22:21 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=WFTjPCKG6nLUz5LkeQEhBLjb4Sj17VFLtBRuKiOCoOg=;
	b=MsSUcxwz7oXR4TlMGwqYt3lwp50O6y21NCniGPtDu/d0YsQZI17MrMsJDt0GEhSlTx
	f08u6HwCqd57qJg4AdJm5HlK/lu12cI3aq7Dc1C2bH0H8RDp3awRv5xqrJdS/v1hMbSl
	Cu1EH4VCFRbnc7HcRDYBgXxlbNvNwd7fatCAzn4835uPUKALXYrMBhH31Wc4WnfCrLmP
	JWzqQS/L87QolMA9Esgw/tVRprVlxcqtzC94WjQDlb6aQVE8x7Nd6o5EV9gAZ6wPVlts
	ivYbg1bSWzCXx+pGLjLh33EZ59vIBEGszlsCJ7O/gOGpP7hQ3UA1jC1NdEPw76oszFM7
	RcDQ==
MIME-Version: 1.0
X-Received: by 10.180.91.77 with SMTP id cc13mr7297370wib.88.1430324541900;
	Wed, 29 Apr 2015 09:22:21 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 09:22:21 -0700 (PDT)
Received: by 10.27.63.213 with HTTP; Wed, 29 Apr 2015 09:22:21 -0700 (PDT)
In-Reply-To: <20150429154801.GA7715@aepfle.de>
References: <20150423080306.GA15265@aepfle.de>
	<CAA91j0XL3zt9PkyquuQ89oB-R1Hs+d=gKd3RQg6SC_iLQ-GBrQ@mail.gmail.com>
	<5540F299.4020304@gmail.com> <20150429151011.GA5931@aepfle.de>
	<CAEaD8JPbMYh38oT0NXkjh+tjJ8PfeeLCL9HrK82W1jzpvVqURg@mail.gmail.com>
	<20150429153527.GA12448@aepfle.de>
	<CAEaD8JPqbhSLWTPOTxCRJ_k9gYpH61OCK8nbXUhJzrPwuyfY+w@mail.gmail.com>
	<20150429154801.GA7715@aepfle.de>
Date: Wed, 29 Apr 2015 18:22:21 +0200
Message-ID: <CAEaD8JNkLUg5_k-VEerK39kyPVAuLBHEL93BryyiCVu7EwzRkg@mail.gmail.com>
Subject: Re: passing options to grub in xen,openfirmware and efi
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=f46d043be0aa3bcc890514df6225
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c05::234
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
X-List-Received-Date: Wed, 29 Apr 2015 16:22:25 -0000

--f46d043be0aa3bcc890514df6225
Content-Type: text/plain; charset=UTF-8

There is a standard where to put it. See xen docs
On Apr 29, 2015 6:02 PM, "Olaf Hering" <olaf@aepfle.de> wrote:

> On Wed, Apr 29, Vladimir 'phcoder' Serbinenko wrote:
>
> > This info is already in grub.cfg. Why does grub.cfg need help to find
> disk with
> > distro if it already contains a refence to it?
>
> How does the info which disk inside the guest to use initially get into
> grub.cfg?  The distro can certainly not know that in advance.  This is
> like setting the boot-device, which is up to the host admin, not grub or
> the distro.
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--f46d043be0aa3bcc890514df6225
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<p dir=3D"ltr">There is a standard where to put it. See xen docs</p>
<div class=3D"gmail_quote">On Apr 29, 2015 6:02 PM, &quot;Olaf Hering&quot;=
 &lt;<a href=3D"mailto:olaf@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br typ=
e=3D"attribution"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">On Wed, Apr 29, Vladimir &=
#39;phcoder&#39; Serbinenko wrote:<br>
<br>
&gt; This info is already in grub.cfg. Why does grub.cfg need help to find =
disk with<br>
&gt; distro if it already contains a refence to it?<br>
<br>
How does the info which disk inside the guest to use initially get into<br>
grub.cfg?=C2=A0 The distro can certainly not know that in advance.=C2=A0 Th=
is is<br>
like setting the boot-device, which is up to the host admin, not grub or<br=
>
the distro.<br>
<br>
Olaf<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--f46d043be0aa3bcc890514df6225--

