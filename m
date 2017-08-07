Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1dejey-0002tb-W9
	for mharc-grub-devel@gnu.org; Mon, 07 Aug 2017 11:09:37 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60432)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dejer-0002mf-Gr
	for grub-devel@gnu.org; Mon, 07 Aug 2017 11:09:34 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1dejem-0000WU-7k
	for grub-devel@gnu.org; Mon, 07 Aug 2017 11:09:29 -0400
Received: from mail-yw0-x22d.google.com ([2607:f8b0:4002:c05::22d]:33562)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1dejem-0000W8-3Z
	for grub-devel@gnu.org; Mon, 07 Aug 2017 11:09:24 -0400
Received: by mail-yw0-x22d.google.com with SMTP id p68so4534714ywg.0
	for <grub-devel@gnu.org>; Mon, 07 Aug 2017 08:09:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=4eXMha82x4iNYDE4JYKHSOY9vvzF8y4N0i+N33rSSvM=;
	b=eck8wCUyskMp/gzDkGglkaGqaOgJUDnnhVu+6D3RJVeKWWiLy3kbMwWgbO8Z7l9vJN
	iPNunQyTvQ6Jmr3ix1Cov51SvNaTyf2fc1X90VLQ4NV3bJ/OvqK53OO39xr3/guZOLqA
	nFzaQc/GmbKvOxhnZvuv1OzwbiDim/anzNWon3NQWU54jWGaVEGJXtifwDepDeOHSNPv
	ERDGX58b/LbjqAcI5nGcHDxjVEYd/ETuXJzOV/mvr0giP1JpR+EOzzjMLADYouiCUPnT
	kSOpY6Udff25IBmSNA53yI1QoMs4ZMv0UuxRNlgMXSbhMl69OsR2I3zH36mR2QZTkz3S
	f64g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=4eXMha82x4iNYDE4JYKHSOY9vvzF8y4N0i+N33rSSvM=;
	b=Lt+LKUZeF0rd+bRNTZsJFvr9rWTuKYMXd6nuIJrhHLwfMmWUd0RQlri7A+s36Sg9XT
	a9VjIFqGOIV1trauSlR66vh1QYXdsHdcqK5FYBQhbhZ9H81zJls1mOdrD47sNpKP62fy
	LFcMv/R4kRVpRJ5Lk0+PT/2b/cfAlWDtYYIYMfcjpLqtqwmlbVeXEpEEjxc+xp6BLx+o
	1OI+Ql+NE+uXTgz+wxnJNf0Khta0J+t7qdstuZ1e6IHLAUfjr/kyRvEdzp+KlzelmoTN
	aUaVZWDtkyxxlsdw9AshzziqiWabY5Hm88AHMOX+aeMLSZZ/iXjM4lgf3UJnVkPd27LV
	w0ug==
X-Gm-Message-State: AHYfb5gohFVOiVX+2e1MVTwB/0zctA7ENIJvO9221NU724UzQXKEgM0U
	Sx8eNGRbPIea9lRjJyEAeYz/m3QGED1j
X-Received: by 10.37.175.139 with SMTP id g11mr754759ybh.93.1502118563336;
	Mon, 07 Aug 2017 08:09:23 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtS7rY0FKvKFh-R6=s88O7G-TVTe8Bda6OW8fWJ+ghP-Wg@mail.gmail.com>
	<CAJCQCtRKEZUwyHZ2CwvMz7bEfPdzry=UT1v2gNBm9_AU5PymmA@mail.gmail.com>
In-Reply-To: <CAJCQCtRKEZUwyHZ2CwvMz7bEfPdzry=UT1v2gNBm9_AU5PymmA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Aug 2017 15:09:12 +0000
Message-ID: <CAEaD8JPebA6dVe1AbRmzc=3ciPoZN+TGxf=H56M-nnLqx4NH8w@mail.gmail.com>
Subject: Re: grub2-probe confused by double bind mount?
To: The development of GNU GRUB <grub-devel@gnu.org>,
	Chris Murphy <lists@colorremedies.com>
Content-Type: multipart/alternative; boundary="089e082401e060d96705562b3b89"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4002:c05::22d
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 07 Aug 2017 15:09:34 -0000

--089e082401e060d96705562b3b89
Content-Type: text/plain; charset="UTF-8"

Upstream doesn't use grub2 prefix. Please try with latest upstream and make
sure it's compiled with libdevmapper

On Mon, Aug 7, 2017, 08:57 Chris Murphy <lists@colorremedies.com> wrote:

> It's not the double bind mount. I've removed it by eliminating the -o
> subvol option and adjusted paths accordingly during assembly. But
> grub2-probe still fails inside the chroot, even though it works on the
> path I'm chrooting.
>
> mount assembly
> https://pastebin.com/LMSPeeiP
>
> strace grub2-probe inside chroot (fails)
> https://pastebin.com/S1mA8RTh
>
> strace grub2-probe outside chroot (succeeds)
> https://pastebin.com/VkfZnsKu
>
>
> In the outside chroot (working) case, line 233 it figures out it's
> Btrfs with Btrfs specific ioctls. Where the failing case never does
> even after digging around in /dev/ which it does find and yet
> complaint that it's not mounted. So the error message itself seems
> bogus and only a symptom of confusion and not what or why the actual
> problem is happening.
>
> The non-working case looks like it starts failing after line 213,
> openat /proc/self/mountinfo as if whatever it finds there is not at
> all helpful.
>
> inside
> < 693 225 0:6 / /dev rw,nosuid shared:22 - devtmpfs devtmpfs
> rw,seclabel,size=3999060k,nr_inodes=999765,mode=755
>
> outside
> > 21 71 0:6 / /dev rw,nosuid shared:22 - devtmpfs devtmpfs
> rw,seclabel,size=3999060k,nr_inodes=999765,mode=755
>
>
> Chris Murphy
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--089e082401e060d96705562b3b89
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Upstream doesn&#39;t use grub2 prefix. Please try with latest upstream and =
make sure it&#39;s compiled with libdevmapper<br><br><div class=3D"gmail_qu=
ote"><div dir=3D"ltr">On Mon, Aug 7, 2017, 08:57 Chris Murphy &lt;<a href=
=3D"mailto:lists@colorremedies.com">lists@colorremedies.com</a>&gt; wrote:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">It&#39;s not the double bind mount.=
 I&#39;ve removed it by eliminating the -o<br>
subvol option and adjusted paths accordingly during assembly. But<br>
grub2-probe still fails inside the chroot, even though it works on the<br>
path I&#39;m chrooting.<br>
<br>
mount assembly<br>
<a href=3D"https://pastebin.com/LMSPeeiP" rel=3D"noreferrer" target=3D"_bla=
nk">https://pastebin.com/LMSPeeiP</a><br>
<br>
strace grub2-probe inside chroot (fails)<br>
<a href=3D"https://pastebin.com/S1mA8RTh" rel=3D"noreferrer" target=3D"_bla=
nk">https://pastebin.com/S1mA8RTh</a><br>
<br>
strace grub2-probe outside chroot (succeeds)<br>
<a href=3D"https://pastebin.com/VkfZnsKu" rel=3D"noreferrer" target=3D"_bla=
nk">https://pastebin.com/VkfZnsKu</a><br>
<br>
<br>
In the outside chroot (working) case, line 233 it figures out it&#39;s<br>
Btrfs with Btrfs specific ioctls. Where the failing case never does<br>
even after digging around in /dev/ which it does find and yet<br>
complaint that it&#39;s not mounted. So the error message itself seems<br>
bogus and only a symptom of confusion and not what or why the actual<br>
problem is happening.<br>
<br>
The non-working case looks like it starts failing after line 213,<br>
openat /proc/self/mountinfo as if whatever it finds there is not at<br>
all helpful.<br>
<br>
inside<br>
&lt; 693 225 0:6 / /dev rw,nosuid shared:22 - devtmpfs devtmpfs<br>
rw,seclabel,size=3D3999060k,nr_inodes=3D999765,mode=3D755<br>
<br>
outside<br>
&gt; 21 71 0:6 / /dev rw,nosuid shared:22 - devtmpfs devtmpfs rw,seclabel,s=
ize=3D3999060k,nr_inodes=3D999765,mode=3D755<br>
<br>
<br>
Chris Murphy<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--089e082401e060d96705562b3b89--

