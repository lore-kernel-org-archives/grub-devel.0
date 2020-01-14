Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1irB1o-00060b-6C
	for mharc-grub-devel@gnu.org; Mon, 13 Jan 2020 20:29:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:42061)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <luizluca@gmail.com>) id 1irB1k-0005vh-MU
 for grub-devel@gnu.org; Mon, 13 Jan 2020 20:29:54 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <luizluca@gmail.com>) id 1irB1g-00028t-1E
 for grub-devel@gnu.org; Mon, 13 Jan 2020 20:29:52 -0500
Received: from mail-pf1-x429.google.com ([2607:f8b0:4864:20::429]:39774)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <luizluca@gmail.com>) id 1irB1f-000282-Og
 for grub-devel@gnu.org; Mon, 13 Jan 2020 20:29:47 -0500
Received: by mail-pf1-x429.google.com with SMTP id q10so5751413pfs.6
 for <grub-devel@gnu.org>; Mon, 13 Jan 2020 17:29:47 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=R7K7PlCC9VCqOMARicU/BSaJ4Vc02q7RpuBkO9fVNAk=;
 b=TN8pd2kAkfgjW1AiW6rCMOPCtkt6/ll5GGjpC5zYNsA8y1QVKu2Q+Gd9o6DJXufzle
 HzX5E4S+xAggqCaDp+txZGTFYZmczRFQPyU0n/N5TUitZ/26lpJ3dd+XNPTbXmV5g6p3
 o22nGxkaUupA+RIiHvA3Ae3/lCkBi+JfYNZouTkBPXUMSvJHc9H6fhH3jndeA7NJYiaL
 WGMeLckW8VzXkdj3KGsI412tEfLCVNdUkS6nte5iJWqVBBLIG7Xv6tw+1IHx4jZF1D3X
 72+SAUYVThY93gi0j+kjPniXHO6UWEeRZDzphzcxBdWhmt/ILBPzq7euQA1nVIV7kg/w
 klqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=R7K7PlCC9VCqOMARicU/BSaJ4Vc02q7RpuBkO9fVNAk=;
 b=ozu7DCmRkOUcyrJIsVQrLa2t2Sv74cLF9EborRb+mXPPOoz3mZzWWyxV3o5m6lhJCQ
 JL6Ey91z8j9jcbRFGUMh1ZirgwVlk/V3eDu++n6KCw5zEF+zzq0pgeZQoG6ui3ttK7Ip
 Fg16GUfnQEh6IyyxGi6lO9oWy7X89voS0DAP2iBH2oKOx792mvyL7ABzdNypXx1HRfun
 LpfzK30F0ZlgPISjtHTGb3W0D4uvkYVhc0rvLJs+kLVojF1oAjs6Ota08k29o9DqpGZf
 aih7ZbJD+CjfY+/Eh8+CJ4PSw++27xBGp+mw4CSzwhOcBckVI8acYiz0/1ZuIc4f1KpC
 CADA==
X-Gm-Message-State: APjAAAUeLCCUuRYxo0X32ujX8DFYAsxhuNLLqz0SqoIelMzqhCs9a85f
 3ll+GyPqDjcGE7BpBulJ5UzlGAmUSYmXK3m13WI6dg==
X-Google-Smtp-Source: APXvYqwVoS6vyiHgDEx0RTRiubG4kZtENIA99YLytEiruuPgaxE+3UtuqI6VKXIHUwneUOoZJCMBcy0kRRjvifPTozs=
X-Received: by 2002:a62:a209:: with SMTP id m9mr22174890pff.16.1578965385861; 
 Mon, 13 Jan 2020 17:29:45 -0800 (PST)
MIME-Version: 1.0
References: <CAJ-UWOfEWqU+01erPbZ5OSUrjCY7XqPWtFreRU-jOPToP5erWw@mail.gmail.com>
In-Reply-To: <CAJ-UWOfEWqU+01erPbZ5OSUrjCY7XqPWtFreRU-jOPToP5erWw@mail.gmail.com>
From: Luiz Angelo Daros de Luca <luizluca@gmail.com>
Date: Mon, 13 Jan 2020 22:30:53 -0300
Message-ID: <CAJq09z5v50PVvo+-=uH2W4j7nQ9YMh-fs9RhAj9NHnyXiucCpg@mail.gmail.com>
Subject: Re: ZFS grubenv write support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000efddba059c0f86fa"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::429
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
X-List-Received-Date: Tue, 14 Jan 2020 01:29:54 -0000

--000000000000efddba059c0f86fa
Content-Type: text/plain; charset="UTF-8"

Hello,

I'm not a grub Dev but I would like to give my two cents.

There is already a patch similar to what you proposed for btrfs:
https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2-grubenv-in-btrfs-header.patch?expand=1

However, I still prefer to look for a place independent of any fs. A
possible place for grubenv might be after grub1.5 modules. It would require
the same write access needed to install grub.

There is also UEFI vars, but it would only work on UEFI devices. However,
we don't need one solution for every single case. We just need more options.

We normally have billions of kbytes available and grub can't find a couple
of kbytes for its use?

Regards,

Em seg, 13 de jan de 2020 21:04, Paul Dagnelie <pcd@delphix.com> escreveu:

> Hey all,
>
> I'm interested in trying to enable support for boot-time modification of
> the grubenv file on ZFS and other non-standard filesystems that don't
> necessarily work today. I have a proposed design, and I was wondering if
> you all would be interested in it. I'd be implementing it and testing it
> myself, my main goal was to try to make sure that after doing so, the
> community would be interested in integrating it. This has the dual
> advantage of allowing everyone using ZFS and other filesystems to benefit
> from it, and also making it so I don't have to maintain a fork indefinitely.
>
> The proposal is that rather than always opening the grubenv file and
> reading it using the normal file API, we can add a function (or functions)
> to the fs struct that allows a filesystem to advertise that it needs to use
> special logic to handle writable files. Then the grubenv file can be stored
> in a special location (probably one of that padding areas in the label,
> which is where the FreeBSD loader stores some boot data in zfs) where it
> can be written safely by the bootloader without harming the checksum tree
> in ZFS. The GRUB code would need to change to invoke the special "Please
> let the fs handle this writable file" logic (which would have open, read,
> and write functions) for filesystems that have them available, but this
> should be extensible to other CoW or sparse filesystems like BTRFS. If a
> filesystem doesn't advertise that logic, GRUB would fall back to using the
> currently file-based logic.
>
> An alternative proposal that I found slightly less elegant but would
> involve fewer invasive changes is to just modify the zfs grub logic to
> check if it's opening the grubenv file, and if so divert to special read
> and open logic that would access this padding area. This would involve
> hardcoding the grubenv file name in the ZFS code, but I figured I would
> mention it as a possibility in case it was preferred for other reasons.
>
> Do people have thoughts or opinions about this concept and this design? I
> would greatly appreciate any feedback or thoughts on alternative
> approaches. Thank you for your time and attention!
>
> --
> Paul Dagnelie
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000efddba059c0f86fa
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div>Hello,<div dir=3D"auto"><br></div><div dir=3D"auto">=
I&#39;m not a grub Dev but I would like to give my two cents.</div><div dir=
=3D"auto"><br></div><div dir=3D"auto">There is already a patch similar to w=
hat you proposed for btrfs: <a href=3D"https://build.opensuse.org/package/v=
iew_file/openSUSE:Factory/grub2/grub2-grubenv-in-btrfs-header.patch?expand=
=3D1">https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/g=
rub2-grubenv-in-btrfs-header.patch?expand=3D1</a></div><div dir=3D"auto"><b=
r></div><div dir=3D"auto">However, I still prefer to look for a place indep=
endent of any fs. A possible place for grubenv might be after grub1.5 modul=
es. It would require the same write access needed to install grub.</div><di=
v dir=3D"auto"><br></div><div dir=3D"auto">There is also UEFI vars, but it =
would only work on UEFI devices. However, we don&#39;t need one solution fo=
r every single case. We just need more options.</div><div dir=3D"auto"><br>=
</div><div dir=3D"auto">We normally have billions of kbytes available and g=
rub can&#39;t find a couple of kbytes for its use?</div><div dir=3D"auto"><=
br></div><div dir=3D"auto">Regards,</div><br><div class=3D"gmail_quote"><di=
v dir=3D"ltr" class=3D"gmail_attr">Em seg, 13 de jan de 2020 21:04, Paul Da=
gnelie &lt;<a href=3D"mailto:pcd@delphix.com">pcd@delphix.com</a>&gt; escre=
veu:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex"><div dir=3D"ltr"><div>Hey all,=
</div><div><br></div><div>I&#39;m interested in trying to enable support fo=
r boot-time modification of the grubenv file on ZFS and other non-standard =
filesystems that don&#39;t necessarily work today. I have a proposed design=
, and I was wondering if you all would be interested in it. I&#39;d be impl=
ementing it and testing it myself, my main goal was to try to make sure tha=
t after doing so, the community would be interested in integrating it. This=
 has the dual advantage of allowing everyone using ZFS and other filesystem=
s to benefit from it, and also making it so I don&#39;t have to maintain a =
fork indefinitely.</div><div><br></div><div>The proposal is that rather tha=
n always opening the grubenv file and reading it using the normal file API,=
 we can add a function (or functions) to the fs struct that allows a filesy=
stem to advertise that it needs to use special logic to handle writable fil=
es. Then the grubenv file can be stored in a special location (probably one=
 of that padding areas in the label, which is where the FreeBSD loader stor=
es some boot data in zfs) where it can be written safely by the bootloader =
without harming the checksum tree in ZFS. The GRUB code would need to chang=
e to invoke the special &quot;Please let the fs handle this writable file&q=
uot; logic (which would have open, read, and write functions) for filesyste=
ms that have them available, but this should be extensible to other CoW or =
sparse filesystems like BTRFS. If a filesystem doesn&#39;t advertise that l=
ogic, GRUB would fall back to using the currently file-based logic.<br><br>=
</div><div>An alternative proposal that I found slightly less elegant but w=
ould involve fewer invasive changes is to just modify the zfs grub logic to=
 check if it&#39;s opening the grubenv file, and if so divert to special re=
ad and open logic that would access this padding area. This would involve h=
ardcoding the grubenv file name in the ZFS code, but I figured I would ment=
ion it as a possibility in case it was preferred for other reasons.<br><br>=
</div><div>Do people have thoughts or opinions about this concept and this =
design? I would greatly appreciate any feedback or thoughts on alternative =
approaches. Thank you for your time and attention!<br></div><div><br>-- <br=
><div dir=3D"ltr" data-smartmail=3D"gmail_signature"><div dir=3D"ltr">Paul =
Dagnelie<br></div></div></div></div>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--000000000000efddba059c0f86fa--

