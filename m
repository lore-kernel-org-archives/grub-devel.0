Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1P0S36-00072V-59
	for mharc-grub-devel@gnu.org; Tue, 28 Sep 2010 00:44:16 -0400
Received: from [140.186.70.92] (port=48059 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1P0S33-00072P-4v
	for grub-devel@gnu.org; Tue, 28 Sep 2010 00:44:14 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1P0S31-0005dI-Rv
	for grub-devel@gnu.org; Tue, 28 Sep 2010 00:44:12 -0400
Received: from mail-qw0-f41.google.com ([209.85.216.41]:47678)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1P0S31-0005dC-Oz
	for grub-devel@gnu.org; Tue, 28 Sep 2010 00:44:11 -0400
Received: by qwi4 with SMTP id 4so18187qwi.0
	for <grub-devel@gnu.org>; Mon, 27 Sep 2010 21:44:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=jMf9joqAXpIELuQcxpeR5uCYD+0z2OjYAkciEryW39c=;
	b=WJ8DG2N/b54HYPw6QHFOM8Sbfa7TIm5LKtTmZoRLJQZsYpUoI2kVlB3kREyVoIeb7a
	t3dkK3viUR4qo9Ne9KOpbBpwCr4/rayJxLH9tdoeAFf99s/NKetXW3L3MV8YlD8Shq+v
	Us+iuI0K3JGE7nGgo9H67j7NN4mt9xIux7Wuk=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=ZyWhrTmfAA2fsBWSKltpXNW/AQ1iNcBxO6zKNHk+h4ThCYlqWoCTh+EZ0c5zyK/kTN
	aQpGrNsP6APie1wAPp7jw/p8sUydxLMl32Gb8GXPyRSsXShbROUs5mDzr1AWTMHMlDKl
	rqCNQmBBaCy9EZwsmNxIoJVY2k92CWWQfT5lA=
MIME-Version: 1.0
Received: by 10.229.224.147 with SMTP id io19mr6611783qcb.69.1285649050480;
	Mon, 27 Sep 2010 21:44:10 -0700 (PDT)
Received: by 10.229.18.149 with HTTP; Mon, 27 Sep 2010 21:44:10 -0700 (PDT)
In-Reply-To: <E1Oz8yL-0005zn-29@fencepost.gnu.org>
References: <20100923221923.GA21862@riva.ucam.org>
	<20100924002753.GE8579@caffeine.csclub.uwaterloo.ca>
	<E1Oz8yL-0005zn-29@fencepost.gnu.org>
Date: Mon, 27 Sep 2010 23:44:10 -0500
Message-ID: <AANLkTi=FgqQcX9oyQu97T-TubGVNmfCyyq6pquyNP2sR@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=0016364eca36f5bc3104914a7ec2
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Guidance on conflicts between GNU GRUB and proprietary software
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 28 Sep 2010 04:44:14 -0000

--0016364eca36f5bc3104914a7ec2
Content-Type: text/plain; charset=UTF-8

On Fri, Sep 24, 2010 at 9:09 AM, Richard Stallman wrote:

>    > It appears that, rather than the operating system itself being at
> fault,
>    > a number of Windows applications take over a sector in the boot track
>    > and store bits and pieces of data there.
>
> I am surprised applications can do that.  Isn't that a security hole
> in Windows?
>

Is it a security hole if the linux superuser can write to /dev/sda ?  If you
block this level of access, how's fdisk (or any number of other partition
managers) supposed to do its job?  How's one supposed to install grub in the
first place, if access to those blocks is forbidden by every OS?

We are talking about the owner of the machine, and software they choose to
run.  An OS that prevented the owner from having full control over his own
machine would be something to complain about, letting the owner write to his
boot track is not.

If we think there's a real security hole here, like unprivileged
applications able to overwrite grub code, I'll go advocate with Microsoft to
have it fixed.  Until then I just agree that it's a tragedy that
applications which aren't bootloaders or partition managers mess around in
this area, but it shouldn't be up to the OS to decide which applications run
by the superuser are specially privileged to manage partitions, and which
aren't.

Yours truly,
R Benjamin Voigt
Microsoft Visual C++ MVP and Windows private beta tester

P.S. Does anyone know if the Linux versions of those same proprietary
license managers abuse the boot track like their Windows behavior?

--0016364eca36f5bc3104914a7ec2
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote">On Fri, Sep 24, 2010 at 9:09 AM, Richard=
 Stallman=C2=A0wrote:<br><blockquote class=3D"gmail_quote" style=3D"margin:=
0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex;"><div class=3D"im">=
 =C2=A0 =C2=A0&gt; It appears that, rather than the operating system itself=
 being at fault,<br>

 =C2=A0 =C2=A0&gt; a number of Windows applications take over a sector in t=
he boot track<br>
 =C2=A0 =C2=A0&gt; and store bits and pieces of data there.<br>
<br>
</div>I am surprised applications can do that. =C2=A0Isn&#39;t that a secur=
ity hole<br>
in Windows?<br></blockquote><div><br></div><div>Is it a security hole if th=
e linux superuser can write to /dev/sda ? =C2=A0If you block this level of =
access, how&#39;s fdisk (or any number of other partition managers) suppose=
d to do its job? =C2=A0How&#39;s one supposed to install grub in the first =
place, if access to those blocks is forbidden by every OS?</div>
<div><br></div><div>We are talking about the owner of the machine, and soft=
ware they choose to run. =C2=A0An OS that prevented the owner from having f=
ull control over his own machine would be something to complain about, lett=
ing the owner write to his boot track is not.</div>
<div><br></div><div>If we think there&#39;s a real security hole here, like=
 unprivileged applications able to overwrite grub code, I&#39;ll go advocat=
e with Microsoft to have it fixed. =C2=A0Until then I just agree that it&#3=
9;s a tragedy that applications which aren&#39;t bootloaders or partition m=
anagers mess around in this area, but it shouldn&#39;t be up to the OS to d=
ecide which applications run by the superuser are specially privileged to m=
anage partitions, and which aren&#39;t.</div>
<div><br></div><div>Yours truly,</div><div>R Benjamin Voigt</div><div>Micro=
soft Visual C++ MVP and Windows private beta tester</div><div><br></div><di=
v>P.S. Does anyone know if the Linux versions of those same proprietary lic=
ense managers abuse the boot track like their Windows behavior?</div>
</div>

--0016364eca36f5bc3104914a7ec2--

