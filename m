Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ad1zQ-0004uT-IX
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2016 15:42:52 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:40661)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad1zN-0004u9-Pc
	for grub-devel@gnu.org; Mon, 07 Mar 2016 15:42:50 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad1zM-0007bx-Qn
	for grub-devel@gnu.org; Mon, 07 Mar 2016 15:42:49 -0500
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:37838)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1ad1zM-0007aq-Dr
	for grub-devel@gnu.org; Mon, 07 Mar 2016 15:42:48 -0500
Received: by mail-wm0-x236.google.com with SMTP id p65so1605903wmp.0
	for <grub-devel@gnu.org>; Mon, 07 Mar 2016 12:42:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=sZp/FoOVD7WJ096fZmCoCK9ixXliGKd/PGNkzErt+28=;
	b=xXXuQXmSl6b8dvgE4S/IlZQhI7XkjLMcabRD+cyngx0dvEdEU9/UnzZ5erS18G19ry
	Dh+vaR4eWM/paFht59rkPJEcYhB++TawFd03n/jzD2tO3aB5KnpCGH+mLv3FysfpRF3u
	ArvgzIlVsRIzEYzjMxOIi+V8q8TtI/LBLe2ua7qJJt0ijaDEKd5by8G1yQ7+nCTCzZ+9
	VXV0x+1iFCkYWubm7poPV7I13PcF3wJkrBN8jNfn2PF+OlERTe7mjLVhWKPF9OTlbtUA
	pDUmeP9pig/CZClAjEpXpAlANLkIiZvH9RJQ87iIa40YqwHhupBxEVJnmZQUaEqKWU8v
	PxSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=sZp/FoOVD7WJ096fZmCoCK9ixXliGKd/PGNkzErt+28=;
	b=hseBfQsr9EEEuyGr8Mf4LhCttbM0idrktem+bQcAosxg9km2y6Nxx+DOjCNAjCahg8
	fiNqkPD2m5E1P5sI776OdZu1+I15OdURmF5yVqpv2lZxOiShy09TZArbDovS8R5PnI40
	qUEuLTI5Rhr3s/a9JR00SQb0x+sZjRi7bV+J5nBVctzb4h/KK/xBqtIWmOmLtDILOFvQ
	q3oHUlxcZ6PcVMlGOva3Qotzr7J6K7BNQ3ikFRqqliIe6BPnaaPfg37GbOV+jvVusN96
	fiAE0oVdy9ZKcRnfNMY4/RmCtm+s4yo1JxHfWsXiTNgKJBsJ3QyK2szetElIjBa7F4P9
	U5OA==
X-Gm-Message-State: AD7BkJJiQMi2aaequFEIPqYGb80A2wMoK+cSAAtMtR62g0657f+UFRg0vyhh5IXnuuoAtvNaobC5PaMEi2wWXA==
X-Received: by 10.194.121.136 with SMTP id lk8mr27764345wjb.92.1457383367675; 
	Mon, 07 Mar 2016 12:42:47 -0800 (PST)
MIME-Version: 1.0
References: <20160307133452.GC3500@olila.local.net-space.pl>
In-Reply-To: <20160307133452.GC3500@olila.local.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 07 Mar 2016 20:42:38 +0000
Message-ID: <CAEaD8JMO52e1E=Yj3NVpPp7pNmgLTGFh0GAjUqccvvXbKrJZmQ@mail.gmail.com>
Subject: Re: multiboot2 structs and packed attribute
To: Daniel Kiper <daniel.kiper@oracle.com>, arvidjaar@gmail.com,
	grub-devel@gnu.org
Content-Type: multipart/alternative; boundary=089e01227f42ee9896052d7b8164
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::236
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
X-List-Received-Date: Mon, 07 Mar 2016 20:42:50 -0000

--089e01227f42ee9896052d7b8164
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

Le lun. 7 mars 2016 14:35, Daniel Kiper <daniel.kiper@oracle.com> a =C3=A9c=
rit :

> Hi,
>
> Does anybody know why only multiboot2 multiboot_mmap_entry struct
> has packed attribute? Is it by design or by mistake? I think that
> we should use packed attribute for every multiboot2 protocol related
> struct. If not then we should probably remove this attribute from
> multiboot_mmap_entry struct too. What do you think about that?
>
We put packed only when it changes relative offsets of members or size of
the structure. Is it the case for structures you have in mind?

>
> Daniel
>

--089e01227f42ee9896052d7b8164
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">Le lun. 7 mars 2016 14:=
35, Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com">daniel.kipe=
r@oracle.com</a>&gt; a =C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmai=
l_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left=
:1ex">Hi,<br>
<br>
Does anybody know why only multiboot2 multiboot_mmap_entry struct<br>
has packed attribute? Is it by design or by mistake? I think that<br>
we should use packed attribute for every multiboot2 protocol related<br>
struct. If not then we should probably remove this attribute from<br>
multiboot_mmap_entry struct too. What do you think about that?<br></blockqu=
ote></div><div>We put packed only when it changes relative offsets of membe=
rs or size of the structure. Is it the case for structures you have in mind=
?</div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
Daniel<br>
</blockquote></div>

--089e01227f42ee9896052d7b8164--

