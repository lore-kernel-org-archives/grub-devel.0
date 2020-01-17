Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1isYuK-0004Mh-OO
	for mharc-grub-devel@gnu.org; Fri, 17 Jan 2020 16:11:56 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:47563)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <higgi1pt@gmail.com>) id 1isYJz-00026M-PL
 for grub-devel@gnu.org; Fri, 17 Jan 2020 15:34:24 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <higgi1pt@gmail.com>) id 1isYJy-0001Ia-Hy
 for grub-devel@gnu.org; Fri, 17 Jan 2020 15:34:23 -0500
Received: from mail-qt1-x82e.google.com ([2607:f8b0:4864:20::82e]:34532)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <higgi1pt@gmail.com>) id 1isYJy-0001Fh-8n
 for grub-devel@gnu.org; Fri, 17 Jan 2020 15:34:22 -0500
Received: by mail-qt1-x82e.google.com with SMTP id 5so22809291qtz.1
 for <grub-devel@gnu.org>; Fri, 17 Jan 2020 12:34:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=8KVZUwDzYiQ2yascFHHfUdSMS9u268C7pro00w3yV0Q=;
 b=sYp1mO9hA7a3kNupNskFFRyrXILoYKAbnySc5eU5MgEQpuiNW2joEZuynftAEDtblh
 nbjR8nu0beLcG84UzO4AU7XQJN93mcbQOF/YKhi7uSrxkU4FmH5FoqaM6Jm3XS2EM79J
 GbQDDFrhg2tN3O3eq49OGOIEZYPB9VRYBewGfikrE/Zhn9CuxLGQT/HmuhyMt9nHSbMR
 l0pKRdc7ea2lCTaNpaNEwMHWuQSvahTnilOGA4NBnWccEElEFN3nI/d10QB1rA/nlrYo
 +eSv6wAmlrhIRkMoCSd/sDxtwOTdkrjd+awgi5xILcBlTe//yaRUeWwlfH7/nC2FTnpI
 OBRA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=8KVZUwDzYiQ2yascFHHfUdSMS9u268C7pro00w3yV0Q=;
 b=jiSyjm6NAFIKMKBuhKOQR1vZKTeIoK960k8XMjNjHKslB2B8tkqgwhxH9y3XtnW8z2
 TpJKeJP4sFudd4lHvSZRrozSg8oQn6WrXvgz6+GPHDqBFfeo3gCr9e5cchBVxsrZKTEd
 NVKetfO3beSPNxtEWoQarDHw0+35MAI0oWviDz6w5rWOyYfGTkMer9CLJJqn+5bBeSnZ
 ONMOVZW2tA3KR7+Uiya7VVO3IxwP20NxzXvceMGXRD2z+u6KP17SPj5FhPuKYPkVoVzD
 Zk9USdB9GfoaRvq5VQ2KpkMZe7k+H+phcyfMo0dg4xxjXavQe7dbP9uOkY0US8mkdVNv
 hSAw==
X-Gm-Message-State: APjAAAXCsPZdjsDw3cDnhWcUba+6OjAKJndkdPvULbfEXmTtVyj1O7eM
 4Ud1tw0ijXxhTKOFV3XY5R7vuSJVj6N+FLrrez6+futBdIU=
X-Google-Smtp-Source: APXvYqyHooBnbj/KVVTYzAC8jZdyaCeNbXqxLuL5CJ3VG2F7n7lDo3iu/df5G9byaeXd7MdtJvrGhGl0+JZCtDtD9tQ=
X-Received: by 2002:ac8:440b:: with SMTP id j11mr9395850qtn.283.1579293260306; 
 Fri, 17 Jan 2020 12:34:20 -0800 (PST)
MIME-Version: 1.0
From: Patrick Higgins <higgi1pt@gmail.com>
Date: Fri, 17 Jan 2020 15:34:08 -0500
Message-ID: <CANX9iaf1wyTHZgJ71jUTvJHmsoc9yvf_mrYCK-VH98is-vhhJQ@mail.gmail.com>
Subject: GRUB Manual Apparent Typo
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000c6dff9059c5bdd3c"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2607:f8b0:4864:20::82e
X-Mailman-Approved-At: Fri, 17 Jan 2020 16:11:55 -0500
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
X-List-Received-Date: Fri, 17 Jan 2020 20:34:25 -0000

--000000000000c6dff9059c5bdd3c
Content-Type: text/plain; charset="UTF-8"

GRUB Developers,

There appears to be a typo in the GRUB manual's Table of Contents at
https://www.gnu.org/software/grub/manual/grub/html_node/index.html. List
item 16.3.21 reads "linux", but this link actually goes to
https://www.gnu.org/software/grub/manual/grub/html_node/devicetree.html#devicetree
.

Also, the site lists Bruce Dubbs as the maintainer (see
https://www.gnu.org/software/grub/), but I contacted him first, and he said
that he's not working with GRUB any more.

Thanks for your work,
Patrick

--000000000000c6dff9059c5bdd3c
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>GRUB Developers,</div><div><br></div><div>
There appears to be a typo in the GRUB manual&#39;s Table of Contents at <a=
 href=3D"https://www.gnu.org/software/grub/manual/grub/html_node/index.html=
" target=3D"_blank">https://www.gnu.org/software/grub/manual/grub/html_node=
/index.html</a>. List item 16.3.21 reads &quot;linux&quot;, but this link a=
ctually goes to <a href=3D"https://www.gnu.org/software/grub/manual/grub/ht=
ml_node/devicetree.html#devicetree" target=3D"_blank">https://www.gnu.org/s=
oftware/grub/manual/grub/html_node/devicetree.html#devicetree</a>.<br></div=
><div><br></div><div>Also, the site lists Bruce Dubbs as the maintainer (se=
e <a href=3D"https://www.gnu.org/software/grub/">https://www.gnu.org/softwa=
re/grub/</a>), but I contacted him first, and he said that he&#39;s not wor=
king with GRUB any more.<br></div><div><br>Thanks for your work,<br>Patrick

</div></div>

--000000000000c6dff9059c5bdd3c--

