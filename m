Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aePYd-0001LB-Ul
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 11:04:56 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:43266)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePYc-0001I6-Ae
	for grub-devel@gnu.org; Fri, 11 Mar 2016 11:04:55 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePYX-0002YV-9Z
	for grub-devel@gnu.org; Fri, 11 Mar 2016 11:04:54 -0500
Received: from mail-wm0-x22c.google.com ([2a00:1450:400c:c09::22c]:33675)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aePYX-0002YO-2w
	for grub-devel@gnu.org; Fri, 11 Mar 2016 11:04:49 -0500
Received: by mail-wm0-x22c.google.com with SMTP id l68so23952952wml.0
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 08:04:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=/nBrx9i0eHWNrd+uq0D1KPY9sUVZG9xytBSCJQKqMCE=;
	b=JNbAzHBhK1NleYMSnjJEAtivw12rmgs2ZktQtzHjU52C+k6RUpqU2MM3gH1liJF3/K
	IscTnK0EDmU/8ZyjpFWfgQVlX2uhgSJm+HPByklRqLcVXO0DqH8swpAyRCkkEEVba96N
	qmzPmrzf3dWLw9CRzf4AoQ061H017fOCRI8bRZfLPfpcWVMlaFf5dfJhDSZ793WywAH0
	PZALFBufUhZu5UcW5RTcY2UqrgfUGRvmx3sumcCtDaZIppQ3Him47we/3WhiNlidza+m
	uMpOQ/kSlra8SlRD2DvizMGmRFO3sczhNj5meh6ZW78JL3uquYtAqlwiCUQjQDQRqLs8
	eGNA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=/nBrx9i0eHWNrd+uq0D1KPY9sUVZG9xytBSCJQKqMCE=;
	b=fGlKjLaK4gc0tefuAXQZA9nLELAJKnSoQOfLihc+7dV1LzJ7RApwZT6cFjsItsjyw1
	/BRry8m6w/lvMnj9LsSXsuox7h5kcxsPuTyT/dLtJW+rlo93upZaRcb8VXeoExc9guiC
	FqUYBKMzVNNz7/Wvtvcl+nxkm6Bq7fTLx7/jIKo7ZHxKQ4ZP8ICY7Nid2UA6fVthvy0k
	IYGpq9yWY5uqbwRuy1WqFciYj8hfNNEnI7WqYEZKdlZG/1Tm+YiGtpnKFPN12itLq/9n
	ZglFQ9RkkftNaWx+e0ae5VVvj/ASS3Ft5DtSrkwSi2Y+WTY8REiHXWazUL9HmA3whGZC
	v2qA==
X-Gm-Message-State: AD7BkJJYLba+glhjlD7kZWYmOiTPaltkKI6917I5+yQPqqPTZAVeui9+SKTtDDcPbYpzEnIrp209FFPmWI7fQw==
MIME-Version: 1.0
X-Received: by 10.28.93.79 with SMTP id r76mr3874661wmb.32.1457712288334; Fri,
	11 Mar 2016 08:04:48 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 08:04:47 -0800 (PST)
In-Reply-To: <20160309063845.GA20621@aepfle.de>
References: <CAEaD8JPQdPkLWQjNpp2YX3KZJiFuA0bGKkNz7dzhVFHSYg068A@mail.gmail.com>
	<20160309063845.GA20621@aepfle.de>
Date: Fri, 11 Mar 2016 17:04:47 +0100
Message-ID: <CAEaD8JOiDkfD82YqXu7FTuBXY7KxhM+rDygVQ=Ng5so3eKTG+g@mail.gmail.com>
Subject: Re: Bugs and tasks for 2.02[~rc1]
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a1145b40c218cf8052dc81704
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::22c
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, Colin Watson <cjwatson@debian.org>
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
X-List-Received-Date: Fri, 11 Mar 2016 16:04:55 -0000

--001a1145b40c218cf8052dc81704
Content-Type: text/plain; charset=UTF-8

On Wednesday, March 9, 2016, Olaf Hering <olaf@aepfle.de> wrote:

> On Wed, Mar 02, Vladimir 'phcoder' Serbinenko wrote:
>
> > I would like to come up with a complete list of 2.02 blockers in one
> week time,
> > so that we can have a reasonable timeline
>
> Did anyone took the time to fix btrfs support (convert it from handling
> btrfs as filesystem into that what it really is: a container of
> subvolumes)?
>
What is the problem with current approach? subvolume is little more than a
directory from a point of view of read-only implementation

>
>
> Olaf
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org <javascript:;>
> https://lists.gnu.org/mailman/listinfo/grub-devel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--001a1145b40c218cf8052dc81704
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, March 9, 2016, Olaf Hering &lt;<a href=3D"mailto:olaf=
@aepfle.de">olaf@aepfle.de</a>&gt; wrote:<br><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>On Wed, Mar 02, Vladimir &#39;phcoder&#39; Serbinenko wrote:<br>
<br>
&gt; I would like to come up with a complete list of 2.02 blockers in one w=
eek time,<br>
&gt; so that we can have a reasonable timeline<br>
<br>
Did anyone took the time to fix btrfs support (convert it from handling<br>
btrfs as filesystem into that what it really is: a container of subvolumes)=
?<br></blockquote><div>What is the problem with current approach? subvolume=
 is little more than a directory from a point of view of read-only implemen=
tation=C2=A0</div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
<br>
Olaf<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"javascript:;" onclick=3D"_e(event, &#39;cvml&#39;, &#39;Grub-dev=
el@gnu.org&#39;)">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" target=3D"_bl=
ank">https://lists.gnu.org/mailman/listinfo/grub-devel</a><br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--001a1145b40c218cf8052dc81704--

