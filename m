Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iVD9Q-00023P-Fz
	for mharc-grub-devel@gnu.org; Thu, 14 Nov 2019 06:19:00 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:59672)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iVD9N-00023F-8X
 for grub-devel@gnu.org; Thu, 14 Nov 2019 06:18:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iVD9L-0007d4-Lz
 for grub-devel@gnu.org; Thu, 14 Nov 2019 06:18:57 -0500
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533]:42406)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iVD9L-0007co-Cy
 for grub-devel@gnu.org; Thu, 14 Nov 2019 06:18:55 -0500
Received: by mail-ed1-x533.google.com with SMTP id m13so4659773edv.9
 for <grub-devel@gnu.org>; Thu, 14 Nov 2019 03:18:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=EW9WO4VJgkLMOvPBVDkK4CsEeqUAiNTaVA3ZkKcAuww=;
 b=tpPhyab3oY0FBtvOld6rx5R3bhix4et6JCP2HWBX2ZBh1YCjThnGnZDapvicRZtxJQ
 ygHZTLvm48mwK9S8kh5//H9apUT7wfEDku28+haEKiMvcorgXzMwZfZXjhzLreXWd33t
 3bJn+dbGd86dHTckqSxO+V0EuRmO9rw3mMQGgXXJxVo3Bq/uEF764Gjcj8MaVqrcShMG
 bzALmHTO1I6Q5BIOUxMmNmfM3LzTXsE2AaqYrpBn1QT3u6N2ddrUJTeFQDEgCQ5oGq52
 6M//awCLHAk1HW3k9x/i/a/QjAh6MpH9w5U7kcAJsjiHhEF7FK/FOaWzSRKCPXbnnFMm
 vEkQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=EW9WO4VJgkLMOvPBVDkK4CsEeqUAiNTaVA3ZkKcAuww=;
 b=EMgyHphkpHp0hIqBU9C+ghu2C313QYbaquKEQwX85UGCSKtjcbKARjxuRSxEJ/nCis
 GVzzIxCJ0V+hYMnuk2dk+xscVSRvfRkJkh3AGO7BqR/uX13iOPXDLEDeokjM/FeEtZ8f
 IMZOIQbPBQHi91z1Eb726VG0oNIgZ93i8121AeGnkBE/96w+XuiA6QaUZdurk42O+HZl
 9Nzv7GN1DEnRYCXftYxMy7H8EeZvvyAg+OMgyz+WIKUx+mOMbHQv6q2x7+nJnXtKBzta
 k4dObdcOECfJpt0iwPdN9WMfYtYJWPIozH5UCCtnTcshvnrWfN/Tmra6Y2olsA5Cqt5O
 dn3w==
X-Gm-Message-State: APjAAAWNaORxO0cwnnogjSCwWc3BneaHfIPD27eYQ/g6Cx8+ODWRwBIc
 6EM56D0bhkRB0uvlNQStNq+nRxfBRupUANS6d4f1Wzx/p/k=
X-Google-Smtp-Source: APXvYqyMN5WrTroXdduQw+gLumFkoiJRS+rioeF2c7/VGZZ1VRDVLAsafenIlguCcLojyG1QKgTzkDPgzsmjCuH0YAw=
X-Received: by 2002:a17:906:a40e:: with SMTP id
 l14mr7802552ejz.168.1573730333638; 
 Thu, 14 Nov 2019 03:18:53 -0800 (PST)
MIME-Version: 1.0
References: <20191028105820.GC11778@akamai.com>
In-Reply-To: <20191028105820.GC11778@akamai.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 14 Nov 2019 03:18:40 -0800
Message-ID: <CAEaD8JPDpm2DSdBNM4bWVxLWBXWF3TK9jwYcjeNidx1-42SgFw@mail.gmail.com>
Subject: Re: Transfering Data from GRUB to userspace?
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000008244f905974ca5ca"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::533
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Thu, 14 Nov 2019 11:18:59 -0000

--0000000000008244f905974ca5ca
Content-Type: text/plain; charset="UTF-8"

Did you look at cpio generation facility in initrd command? This may be
what your are looking for

On Mon, 28 Oct 2019, 03:59 Max Tottenham via Grub-devel, <grub-devel@gnu.org>
wrote:

> Hi Folks
>
> I've often found myself in a position where I've needed to perform some
> debugging of remote hardware that does not have a network accessible KVM
> attached. To that end, being able to remotely log into a machine and
> have some method of accessing GRUB2 boot time debug messages from
> userspace (in my case linux), would be rather useful. It also dawned on
> me that this capability might be the sort of thing that folks upstream
> might be keen on.
>
> I have done a little thinking and have thought of two possible
> approaches:
>
>
> 1. Perform some hacking of the grub environment block (load/save env)
> handling to be able to write log data to either the same file in /boot,
> or perhaps a separate distinct debug log file.
>
> 2. Export the debug log to a running kernel as another initrd image. In
> other words, have GRUB2 buffer a bunch of log messages and then append
> that log data as a separate initrd archive. Some early userspace program
> would then be able to copy that archive to the real filesystem, or
> stick it into the kernel log buffer. The logfile in the
> initrd that GRUB generates could have either a configurable name based
> on some setting in grub.cfg, or some well known default name (like
> /grub2-debug.log)
>
>
> I initially started with 1, but I dislike the approach of having GRUB2
> write to the filesystem, it's also a little cumbersome to setup,
>
>
> Approach 2 seems like it would work (at least for linux, I've no
> experience with the BSDs but presumably any OS that can load multiple
> initrd's would be able to use this approach too), and has the advantage
> that it doesn't have to touch any data on disk.
>
> If there is no objection I can whip up a POC patch for 2 and post it to
> the list?
>
> Regards
>
> --
> Max Tottenham       | mtottenh@akamai.com
> Senior Software Engineer, Server Platform Engineering
> /(* Akamai Technologies
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000008244f905974ca5ca
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Did you look at cpio generation facility in initrd comman=
d? This may be what your are looking for</div><br><div class=3D"gmail_quote=
"><div dir=3D"ltr" class=3D"gmail_attr">On Mon, 28 Oct 2019, 03:59 Max Tott=
enham via Grub-devel, &lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_=
blank" rel=3D"noreferrer">grub-devel@gnu.org</a>&gt; wrote:<br></div><block=
quote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc=
 solid;padding-left:1ex">Hi Folks<br>
<br>
I&#39;ve often found myself in a position where I&#39;ve needed to perform =
some<br>
debugging of remote hardware that does not have a network accessible KVM<br=
>
attached. To that end, being able to remotely log into a machine and<br>
have some method of accessing GRUB2 boot time debug messages from<br>
userspace (in my case linux), would be rather useful. It also dawned on<br>
me that this capability might be the sort of thing that folks upstream<br>
might be keen on.<br>
<br>
I have done a little thinking and have thought of two possible<br>
approaches:<br>
<br>
<br>
1. Perform some hacking of the grub environment block (load/save env)<br>
handling to be able to write log data to either the same file in /boot,<br>
or perhaps a separate distinct debug log file.<br>
<br>
2. Export the debug log to a running kernel as another initrd image. In<br>
other words, have GRUB2 buffer a bunch of log messages and then append<br>
that log data as a separate initrd archive. Some early userspace program<br=
>
would then be able to copy that archive to the real filesystem, or<br>
stick it into the kernel log buffer. The logfile in the<br>
initrd that GRUB generates could have either a configurable name based<br>
on some setting in grub.cfg, or some well known default name (like<br>
/grub2-debug.log)<br>
<br>
<br>
I initially started with 1, but I dislike the approach of having GRUB2<br>
write to the filesystem, it&#39;s also a little cumbersome to setup,<br>
<br>
<br>
Approach 2 seems like it would work (at least for linux, I&#39;ve no<br>
experience with the BSDs but presumably any OS that can load multiple<br>
initrd&#39;s would be able to use this approach too), and has the advantage=
<br>
that it doesn&#39;t have to touch any data on disk.<br>
<br>
If there is no objection I can whip up a POC patch for 2 and post it to<br>
the list?<br>
<br>
Regards<br>
<br>
-- <br>
Max Tottenham=C2=A0 =C2=A0 =C2=A0 =C2=A0| <a href=3D"mailto:mtottenh@akamai=
.com" rel=3D"noreferrer noreferrer" target=3D"_blank">mtottenh@akamai.com</=
a><br>
Senior Software Engineer, Server Platform Engineering<br>
/(* Akamai Technologies<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" rel=3D"noreferrer noreferrer" target=
=3D"_blank">Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman=
/listinfo/grub-devel</a><br>
</blockquote></div>

--0000000000008244f905974ca5ca--

