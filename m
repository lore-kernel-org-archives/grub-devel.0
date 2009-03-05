Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LfHKJ-0002FB-Vn
	for mharc-grub-devel@gnu.org; Thu, 05 Mar 2009 12:25:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LfHKI-0002ES-Fq
	for grub-devel@gnu.org; Thu, 05 Mar 2009 12:25:42 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LfHKG-0002DD-OI
	for grub-devel@gnu.org; Thu, 05 Mar 2009 12:25:41 -0500
Received: from [199.232.76.173] (port=60110 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LfHKG-0002DA-Ji
	for grub-devel@gnu.org; Thu, 05 Mar 2009 12:25:40 -0500
Received: from yw-out-1718.google.com ([74.125.46.153]:44807)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <aleaxander@gmail.com>) id 1LfHKG-0008W6-7a
	for grub-devel@gnu.org; Thu, 05 Mar 2009 12:25:40 -0500
Received: by yw-out-1718.google.com with SMTP id 6so19216ywa.66
	for <grub-devel@gnu.org>; Thu, 05 Mar 2009 09:25:39 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=GcdPMCb64GJnr6GHlStrsoKHj9sJjsLpeX28O1vPuh0=;
	b=AT4DVR2mwPK/+s9aoGH27qYSbzdIPFdREI9dxwDtokQBFIbDfvijohOIHqAuu0gZ6j
	7xJpPVRfN2wSezpGx9AVXnJMX2Uidx6cf+dah0eUOF+uPcgytmCnZepFt7U/uNnv0con
	dq8Q4usRf7vEkCcBbBWOf+xdYKOZRjOSO7CYE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=L+4y8HFnOsIAboWkTftw62FjqusYqV4yX/pKhnIBKrIr0h6WvARNYw5m2GvJY+MUml
	tNPYXSTNUXW64FjFK5UNB2eARBCMXGawWKK+tnjDpKFvN6uXaaPevutRYA4zAAyKgQyX
	bwsOutq0pmFbys2UtsADvrhDhdQoef3LM0+CU=
MIME-Version: 1.0
Received: by 10.150.52.2 with SMTP id z2mr1475134ybz.143.1236273939806; Thu, 
	05 Mar 2009 09:25:39 -0800 (PST)
In-Reply-To: <20090304210804.GG31201@thorin>
References: <b741c2440903030914o54d7d3en6691d4414c4f1e61@mail.gmail.com>
	<20090304210804.GG31201@thorin>
Date: Fri, 6 Mar 2009 01:25:39 +0800
Message-ID: <b741c2440903050925k1b2d852axed36607c43db358a@mail.gmail.com>
From: liu Aleaxander <aleaxander@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=000e0cd6ae8c06fcde04646275ea
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: fault on compiling grub2 of version 2010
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
X-List-Received-Date: Thu, 05 Mar 2009 17:25:42 -0000

--000e0cd6ae8c06fcde04646275ea
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit

On Thu, Mar 5, 2009 at 5:08 AM, Robert Millan <rmh@aybabtu.com> wrote:

>
> Felix just fixed this in SVN.
>
> --
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


Thanks , it work.

--000e0cd6ae8c06fcde04646275ea
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div class=3D"gmail_quote">On Thu, Mar 5, 2009 at 5:08 AM, Robert Millan <s=
pan dir=3D"ltr">&lt;<a href=3D"mailto:rmh@aybabtu.com">rmh@aybabtu.com</a>&=
gt;</span> wrote:<br><blockquote class=3D"gmail_quote" style=3D"border-left=
: 1px solid rgb(204, 204, 204); margin: 0pt 0pt 0pt 0.8ex; padding-left: 1e=
x;">
<div class=3D"im"><br>
</div>Felix just fixed this in SVN.<br>
<br>
--<br>
Robert Millan<br>
<br>
 =A0The DRM opt-in fallacy: &quot;Your data belongs to us. We will decide w=
hen (and<br>
 =A0how) you may access your data; but nobody&#39;s threatening your freedo=
m: we<br>
 =A0still allow you to remove your data and not access it at all.&quot;<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"http://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bla=
nk">http://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div><br><br>Thanks , it work.<br>

--000e0cd6ae8c06fcde04646275ea--


