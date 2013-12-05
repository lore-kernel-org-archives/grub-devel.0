Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VogLY-0001wj-JA
	for mharc-grub-devel@gnu.org; Thu, 05 Dec 2013 16:20:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:59136)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VogLV-0001wB-ID
	for grub-devel@gnu.org; Thu, 05 Dec 2013 16:20:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VogLT-0007Ve-NY
	for grub-devel@gnu.org; Thu, 05 Dec 2013 16:20:29 -0500
Received: from mail-ie0-x236.google.com ([2607:f8b0:4001:c03::236]:41886)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jonmccune@google.com>) id 1VogLT-0007VH-GN
	for grub-devel@gnu.org; Thu, 05 Dec 2013 16:20:27 -0500
Received: by mail-ie0-f182.google.com with SMTP id as1so30740291iec.27
	for <grub-devel@gnu.org>; Thu, 05 Dec 2013 13:20:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=f0qtFBvnWBLkzJAQt3sdYKqLH6eQSIZxuObDyPmqORI=;
	b=K2iT5eBY6iBKJDkruPkdrbG/C9Hiz7LfZ+sVlQ/G1/DbLUk+YVBYMj7eEn4xzxYS/C
	JjsGyni+FhitlEQKE3V2ooNcXWiRUz2RzAHv+Ijy00jPEx0YKfPnsNE7/VrYTZA5VeA6
	X6C4HovjgInOztiMsbNU+S6VdYYNg89s4FPv/kpe1e68jMzD8LEatV0+l+pK0LrEY/1o
	ifRfPHgWeKrFuQMnDqGUbDXma0baQKaYLQTy2kQr6Sgn1tFuO+l5AeIEMkcmQd7T1YhC
	+5u9S9cMmLeIGZpzuf78vDFBd5O4oXB4AHB79RTA2Km0sKkclmrMJ3uj0gVW2+UyzpBv
	F/fA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:content-type;
	bh=f0qtFBvnWBLkzJAQt3sdYKqLH6eQSIZxuObDyPmqORI=;
	b=SdBbn0FD8Di6qSP2ZUk9+TfexJJQrrIIacxVY62iOHR11m+mdSK84mPQNAdQFqwWeP
	1xDZ2oTSW4dYIVzqRyj8I1WvAiBVe6hJbi7ofmEQr58RtizvMLk6Ex/8hguSeHT43ShE
	1J25wLiFh2oSIjhXXsSuidp/ziorI6G7abAomk7f2sMHg6sTdwoyFh6QR6HKA+0Z4jcd
	bXbIW5YB+DRfTDYYX8UFktCarjFtD/Yk63IfuJ3AMJmRnCJl/SLKzA4kCH1A6Qrn0rov
	0ssb3nld8+igJNevqrIPZJbu5N7ozeF4ENjtKmICbb7UM2T7L10tOT6J0ZPGPokz4DR7
	8b0Q==
X-Gm-Message-State: ALoCoQnvo2otCzAJWJ7vA20pDeGrqRPXvNjwdFICtGdr03CJ03LJH4QR+iV9Kth8tZqjuWaEHwx+0F8CyJgdt+DiVEYRsQuahsK308+A4Wvai3IyXfxdwSvF//EcHuj42J9by2RGmMcZ6bGd0z8mzG8srJoxDCmjpjDJ412+Nx7rVtP67CQnOgPRejS6ndiFjk9qjLzQUnqa
MIME-Version: 1.0
X-Received: by 10.42.86.193 with SMTP id v1mr43045799icl.35.1386278426800;
	Thu, 05 Dec 2013 13:20:26 -0800 (PST)
Received: by 10.64.81.17 with HTTP; Thu, 5 Dec 2013 13:20:26 -0800 (PST)
In-Reply-To: <20131205181059.GA22848@riva.ucam.org>
References: <20131205181059.GA22848@riva.ucam.org>
Date: Thu, 5 Dec 2013 13:20:26 -0800
Message-ID: <CADtfRCVP_CKHVyCxMu8tTW6VyeTLeuP3euDARU+GPuf4i5vyBA@mail.gmail.com>
Subject: Re: Restrictive file permissions
From: Jonathan McCune <jonmccune@google.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=20cf302238eb309a9f04ecd019c0
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::236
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
X-List-Received-Date: Thu, 05 Dec 2013 21:20:31 -0000

--20cf302238eb309a9f04ecd019c0
Content-Type: text/plain; charset=ISO-8859-1

My $0.02:

On Thu, Dec 5, 2013 at 10:10 AM, Colin Watson <cjwatson@ubuntu.com> wrote:

> I learned from a conversation on IRC today that GRUB has started to set
> restrictive file permissions in a few places since 2.00.  Notably:
>
>
[snip]


> Of things which are copied into /boot/grub/, the only thing I can really
> think of which needs to be secret is any (hashed or otherwise) passwords
> set by the administrator.


I agree about the password files.


> I can *possibly* see an argument for also
> restricting .sig files (perhaps only if the file they're signing is also
> world-unreadable [1]), on the grounds that that makes it harder to
> attempt to generate a second preimage.


I lean towards considering this a vulnerability in the larger system that
is trying to use GRUB as a component.


> Maybe I missed one or two small
> things.  But for everything else, and surely for the vast majority of
> GRUB, locking down access seems to just get in the way of people
> investigating problems or honestly trying to learn about a system where
> they just have an ordinary user account, and I don't see that it gains
> us anything of value.
>

I am looking at making serious use of the signature validation features,
and I don't currently see any utility in keeping the .sig files secret.

I think we should identify the call sites that really need restricted
> permissions, explicitly lock them down, and open things back up for
> everything else.
>

I agree that this policy makes more sense.


>
> Comments?
>

Thanks for brining this up.


>
> [1] On some systems, including Ubuntu, the Linux kernel image in /boot
>     is mode 0600, even though the package is of course in public
>     archives for anyone to see.  The reasoning I've seen for this is
>     that it makes it much less convenient for malware to automatically
>     determine addresses where they might be able to inject malicious
>     code, raising the bar so that it would now have to do much more
>     cumbersome and distribution-specific things to figure out that
>     information.  I don't know how much this gains in practice, but it's
>     a coherent argument because there really is malware that tries to do
>     this.  I don't think the same argument holds for GRUB, though, since
>     it doesn't offer anything like the same interfaces to ordinary users
>     as the Linux kernel, and so doesn't have anything like the same
>     attack vectors.
>

I'm inclined to agree.

-Jon

--20cf302238eb309a9f04ecd019c0
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div class=3D"gmail_extra">My $0.02:</div><div class=3D"gm=
ail_extra"><br><div class=3D"gmail_quote">On Thu, Dec 5, 2013 at 10:10 AM, =
Colin Watson <span dir=3D"ltr">&lt;<a href=3D"mailto:cjwatson@ubuntu.com" t=
arget=3D"_blank">cjwatson@ubuntu.com</a>&gt;</span> wrote:<br>
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left-width:1px;border-left-color:rgb(204,204,204);border-left-style:solid;p=
adding-left:1ex">I learned from a conversation on IRC today that GRUB has s=
tarted to set<br>

restrictive file permissions in a few places since 2.00. =A0Notably:<br><br=
></blockquote><div><br></div><div>[snip]</div><div>=A0</div><blockquote cla=
ss=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;=
border-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex=
">

Of things which are copied into /boot/grub/, the only thing I can really<br=
>
think of which needs to be secret is any (hashed or otherwise) passwords<br=
>
set by the administrator. =A0</blockquote><div><br></div><div><div>I agree =
about the password files.</div></div><div>=A0<br></div><blockquote class=3D=
"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;borde=
r-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex">
I can *possibly* see an argument for also<br>
restricting .sig files (perhaps only if the file they&#39;re signing is als=
o<br>
world-unreadable [1]), on the grounds that that makes it harder to<br>
attempt to generate a second preimage. =A0</blockquote><div><br></div><div>=
I lean towards considering this a vulnerability in the larger system that i=
s trying to use GRUB as a component.</div><div>=A0</div><blockquote class=
=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;bo=
rder-left-color:rgb(204,204,204);border-left-style:solid;padding-left:1ex">
Maybe I missed one or two small<br>
things. =A0But for everything else, and surely for the vast majority of<br>
GRUB, locking down access seems to just get in the way of people<br>
investigating problems or honestly trying to learn about a system where<br>
they just have an ordinary user account, and I don&#39;t see that it gains<=
br>
us anything of value.<br></blockquote><div><br></div><div>I am looking at m=
aking serious use of the signature validation features, and I don&#39;t cur=
rently see any utility in keeping the .sig files secret.</div><div><br>
</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;b=
order-left-width:1px;border-left-color:rgb(204,204,204);border-left-style:s=
olid;padding-left:1ex">
I think we should identify the call sites that really need restricted<br>
permissions, explicitly lock them down, and open things back up for<br>
everything else.<br></blockquote><div><br></div><div>I agree that this poli=
cy makes more sense.</div><div>=A0</div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left-width:1px;border-left-color:rg=
b(204,204,204);border-left-style:solid;padding-left:1ex">

<br>
Comments?<br></blockquote><div><br></div><div>Thanks for brining this up.</=
div><div>=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px=
 0px 0.8ex;border-left-width:1px;border-left-color:rgb(204,204,204);border-=
left-style:solid;padding-left:1ex">

<br>
[1] On some systems, including Ubuntu, the Linux kernel image in /boot<br>
=A0 =A0 is mode 0600, even though the package is of course in public<br>
=A0 =A0 archives for anyone to see. =A0The reasoning I&#39;ve seen for this=
 is<br>
=A0 =A0 that it makes it much less convenient for malware to automatically<=
br>
=A0 =A0 determine addresses where they might be able to inject malicious<br=
>
=A0 =A0 code, raising the bar so that it would now have to do much more<br>
=A0 =A0 cumbersome and distribution-specific things to figure out that<br>
=A0 =A0 information. =A0I don&#39;t know how much this gains in practice, b=
ut it&#39;s<br>
=A0 =A0 a coherent argument because there really is malware that tries to d=
o<br>
=A0 =A0 this. =A0I don&#39;t think the same argument holds for GRUB, though=
, since<br>
=A0 =A0 it doesn&#39;t offer anything like the same interfaces to ordinary =
users<br>
=A0 =A0 as the Linux kernel, and so doesn&#39;t have anything like the same=
<br>
=A0 =A0 attack vectors.<br></blockquote><div><br></div><div>I&#39;m incline=
d to agree.</div><div><br></div><div>-Jon</div><div><br></div></div></div><=
/div>

--20cf302238eb309a9f04ecd019c0--

