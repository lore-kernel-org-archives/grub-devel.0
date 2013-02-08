Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1U3rHW-0007jl-Mw
	for mharc-grub-devel@gnu.org; Fri, 08 Feb 2013 11:58:34 -0500
Received: from eggs.gnu.org ([208.118.235.92]:45181)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U3rGw-0007Z1-BS
	for grub-devel@gnu.org; Fri, 08 Feb 2013 11:58:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U3rGT-0002XT-9F
	for grub-devel@gnu.org; Fri, 08 Feb 2013 11:57:58 -0500
Received: from mail-ea0-f172.google.com ([209.85.215.172]:45062)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1U3rGS-0002XF-VY
	for grub-devel@gnu.org; Fri, 08 Feb 2013 11:57:29 -0500
Received: by mail-ea0-f172.google.com with SMTP id f13so1793128eaa.31
	for <grub-devel@gnu.org>; Fri, 08 Feb 2013 08:57:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:x-received:in-reply-to:references:date:message-id
	:subject:from:to:content-type;
	bh=F7FQCUfVdIO0Z01j1PliW1eEkkIkkOSr0DOkrYp0N/s=;
	b=ZUav07eEinYZ453+apFatbDDaQ44F3Pqxa6myCVz8+BJj0bsy1eudUoe2x1TS43AY2
	HH79z1Wbn78gnl5H6+t4pPM+lT70df/tLKB1hF/3vr/K+XFTLCAFemqIpj2bcx0DdWdw
	WZNZxWDKcoJh7FcCkefuB5oBmVVnD8yPom9uv4YV00k97maaSA5Xuz3mbznjdxRG56u6
	HiS2/9PLv6/9wc4/gS4wbYpJbsi01gkanZyJARdtvkD6KOCaIDVJpw5A2bCKLMYzMPsj
	xVzK1FhpB9EFQuMS9DwYsfAzCoQADLx0sGADz3zvxlwwPWtwSkWWhF9LEnw+1oikymj8
	lKag==
MIME-Version: 1.0
X-Received: by 10.14.179.5 with SMTP id g5mr17690372eem.41.1360342647392; Fri,
	08 Feb 2013 08:57:27 -0800 (PST)
Received: by 10.223.80.10 with HTTP; Fri, 8 Feb 2013 08:57:27 -0800 (PST)
Received: by 10.223.80.10 with HTTP; Fri, 8 Feb 2013 08:57:27 -0800 (PST)
In-Reply-To: <51138645.4050405@ts.fujitsu.com>
References: <51138645.4050405@ts.fujitsu.com>
Date: Fri, 8 Feb 2013 17:57:27 +0100
Message-ID: <CAEaD8JPvEzCy=msDCzezzAn25Nc-n6cLfSTU2Jao1z2MS3UbmA@mail.gmail.com>
Subject: Re: GRUB and the risk of block list corruption in extX
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=047d7b603fe64547c304d53974ac
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 3.x [fuzzy]
X-Received-From: 209.85.215.172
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
X-List-Received-Date: Fri, 08 Feb 2013 16:58:32 -0000

--047d7b603fe64547c304d53974ac
Content-Type: text/plain; charset=ISO-8859-1

This is not a complete answer but one of my problems is that such requests
don't even suply any kind of reason to go into such installs. We nerd to
consider usecases before even considering using an approach which is known
for some pretty serious problems. Will answer in more details later.
On Feb 7, 2013 11:47 AM, "Martin Wilck" <martin.wilck@ts.fujitsu.com> wrote:

> Hello,
>
> this is a question about the long-running topic of installing GRUB in
> partitions or partitionless disks.
>
> Recently I have been involved in discussions about this on
> https://bugzilla.redhat.com/show_bug.cgi?id=872826. The Fedora boot
> loader can't be installed in partition headers any more. The major
> reason given by the Fedora developers is the famous GRUB warning
> "blocklists are UNRELIABLE and their use is discouraged."
>
> The Grub manual says "installing to a filesystem means that GRUB is
> vulnerable to its blocks being moved around by filesystem features such
> as tail packing, or even by aggressive fsck implementations".
>
> I'd like to understand how this blocklist corruption might come to pass
> (except for cases where "core.img" itself is moved, deleted, or
> overwritten by user space tools). Also, it has been recommended to
> prevent accidental corruption by setting the IMMUTABLE flag on core.img,
> and I'd like to ask for the GRUB experts' opinion about that.
> Finally I'd like to know if it's true that the GRUB team plans to drop
> block list support altogether in a future version.
>
> Regards
> Martin Wilck
>
> PS: It has been stated that of recent filesystems, this matters most for
> extX, because btrfs has a 64k header where embedding GRUB is usually
> possible. Therefore I asked a similar question on ext4-devel.
>
>
>
> --
> Dr. Martin Wilck
> PRIMERGY System Software Engineer
> x86 Server Engineering
>
> FUJITSU
> Fujitsu Technology Solutions GmbH
> Heinz-Nixdorf-Ring 1
> 33106 Paderborn, Germany
> Phone:                  ++49 5251 525 2796
> Fax:                    ++49 5251 525 2820
> Email:                  martin.wilck@ts.fujitsu.com
> Internet:               http://ts.fujitsu.com
> Company Details:        http://ts.fujitsu.com/imprint
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--047d7b603fe64547c304d53974ac
Content-Type: text/html; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable

<p>This is not a complete answer but one of my problems is that such reques=
ts don&#39;t even suply any kind of reason to go into such installs. We ner=
d to consider usecases before even considering using an approach which is k=
nown for some pretty serious problems. Will answer in more details later.</=
p>

<div class=3D"gmail_quote">On Feb 7, 2013 11:47 AM, &quot;Martin Wilck&quot=
; &lt;<a href=3D"mailto:martin.wilck@ts.fujitsu.com">martin.wilck@ts.fujits=
u.com</a>&gt; wrote:<br type=3D"attribution"><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>
Hello,<br>
<br>
this is a question about the long-running topic of installing GRUB in<br>
partitions or partitionless disks.<br>
<br>
Recently I have been involved in discussions about this on<br>
<a href=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D872826" target=3D"=
_blank">https://bugzilla.redhat.com/show_bug.cgi?id=3D872826</a>. The Fedor=
a boot<br>
loader can&#39;t be installed in partition headers any more. The major<br>
reason given by the Fedora developers is the famous GRUB warning<br>
&quot;blocklists are UNRELIABLE and their use is discouraged.&quot;<br>
<br>
The Grub manual says &quot;installing to a filesystem means that GRUB is<br=
>
vulnerable to its blocks being moved around by filesystem features such<br>
as tail packing, or even by aggressive fsck implementations&quot;.<br>
<br>
I&#39;d like to understand how this blocklist corruption might come to pass=
<br>
(except for cases where &quot;core.img&quot; itself is moved, deleted, or<b=
r>
overwritten by user space tools). Also, it has been recommended to<br>
prevent accidental corruption by setting the IMMUTABLE flag on core.img,<br=
>
and I&#39;d like to ask for the GRUB experts&#39; opinion about that.<br>
Finally I&#39;d like to know if it&#39;s true that the GRUB team plans to d=
rop<br>
block list support altogether in a future version.<br>
<br>
Regards<br>
Martin Wilck<br>
<br>
PS: It has been stated that of recent filesystems, this matters most for<br=
>
extX, because btrfs has a 64k header where embedding GRUB is usually<br>
possible. Therefore I asked a similar question on ext4-devel.<br>
<br>
<br>
<br>
--<br>
Dr. Martin Wilck<br>
PRIMERGY System Software Engineer<br>
x86 Server Engineering<br>
<br>
FUJITSU<br>
Fujitsu Technology Solutions GmbH<br>
Heinz-Nixdorf-Ring 1<br>
33106 Paderborn, Germany<br>
Phone: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0<a href=3D"tel:%2B%2B49%205251%20=
525%202796" value=3D"+4952515252796">++49 5251 525 2796</a><br>
Fax: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0<a href=3D"tel:%2B%2B49%205251%=
20525%202820" value=3D"+4952515252820">++49 5251 525 2820</a><br>
Email: =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0<a href=3D"mailto:martin.wilck@ts=
.fujitsu.com">martin.wilck@ts.fujitsu.com</a><br>
Internet: =A0 =A0 =A0 =A0 =A0 =A0 =A0 <a href=3D"http://ts.fujitsu.com" tar=
get=3D"_blank">http://ts.fujitsu.com</a><br>
Company Details: =A0 =A0 =A0 =A0<a href=3D"http://ts.fujitsu.com/imprint" t=
arget=3D"_blank">http://ts.fujitsu.com/imprint</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote></div>

--047d7b603fe64547c304d53974ac--

