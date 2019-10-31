Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1iQ96Z-0006Hm-Kg
	for mharc-grub-devel@gnu.org; Thu, 31 Oct 2019 07:59:07 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:53390)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1iQ96V-0006F1-Lp
 for grub-devel@gnu.org; Thu, 31 Oct 2019 07:59:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1iQ96T-00006t-4Y
 for grub-devel@gnu.org; Thu, 31 Oct 2019 07:59:03 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:33428)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1iQ96S-00006e-Tr
 for grub-devel@gnu.org; Thu, 31 Oct 2019 07:59:01 -0400
Received: by mail-ed1-x542.google.com with SMTP id c4so4567043edl.0
 for <grub-devel@gnu.org>; Thu, 31 Oct 2019 04:59:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=2aTn0l07TqJUaKPc5zwKxOcu+fYTIpYzYBLts7e8Dko=;
 b=uAsQmuT9IMq98BnydyJF4bbGJeA2LpD0g9rYoqbLaORMyvjP4gOQrbQ0wMUtCCCgN3
 OTmSJwgh08Q9oaqxG5ZOVnkQqxVddJ+3j3y4OguL6vFbZNlrFB/SdPnzZ0DlLkx7g8MW
 OpIwL4nwSEVA5Pflivhr4bw9Sheq+OILvMdo7DHjNSeK1WgaN2ZShnoo/r4dyaeQbQK6
 mEw5A53xsNx0rIRav4AaT4SBmQ5QSIFaMM5q8WXfJdI011eRQ9FJarhxK3JpAw7Ibvx1
 8nRELIjfvjrXxIkoZZ5jgtHy1gDZFq5pXzP6brHe0hbfYQfKveSVXFbV1tbRCt2C98Wr
 G23w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=2aTn0l07TqJUaKPc5zwKxOcu+fYTIpYzYBLts7e8Dko=;
 b=G06FbiYmbwZmFOpjrJ4u7bSUJAYwcnPUdejgMxVHMCystJ71zGgCP0qiQBe4qdyL8e
 iCqBwlmGIGjOX3HLjPvMuS8/YPYX0iAayRIY0S/7S4lu9vm1KeMiIGb5u3kEayfMiG0H
 fRBP5sHq+BGIe0sbD454j+4KopT04o5j4E8U7Tddu+99IqWbb2HUKcQxrATZkTY5LdPM
 qfdTpRZ/3C5fXVNuoq355dmruaNkDVKIaOk2vtJ2DlUbr++0MLa/hwwab1/XwZ/NpvSS
 HPpXYHXAoBFWzRey5cQQO1s3w8cnhoCv3iUlnPpRJ27O6H/nO+9QdHbvHqHhH6YPvMJA
 K3XQ==
X-Gm-Message-State: APjAAAU1tRaEIgSbWJJml+/ZWWjfeY5UM6gXpSyUUFdBy03ikHCr80h/
 DIejAyYywM2SaHlxrXkFGzh0/1G6XOEJwQHCtyHSMl9MQtc=
X-Google-Smtp-Source: APXvYqzJMlv6AsV1xkvEK76X8t8oUpGAHTAiSnPzuGKKUdstN+P+FPVA36SOkKl+WTrNZq1o1COBaNJ6jFWxcZUrASY=
X-Received: by 2002:a50:d80c:: with SMTP id o12mr5485427edj.251.1572523139200; 
 Thu, 31 Oct 2019 04:58:59 -0700 (PDT)
MIME-Version: 1.0
References: <20191031103450.3436-1-javierm@redhat.com>
In-Reply-To: <20191031103450.3436-1-javierm@redhat.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Thu, 31 Oct 2019 12:58:47 +0100
Message-ID: <CAEaD8JOaa8-MC39p-DPfHkkvh+71P7K+Ny4hr83E2y2F7m+2mw@mail.gmail.com>
Subject: Re: [PATCH] ofnet: Fix incorrect mask for ppc64
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000001cfa8f0596339353"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::542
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
X-List-Received-Date: Thu, 31 Oct 2019 11:59:05 -0000

--0000000000001cfa8f0596339353
Content-Type: text/plain; charset="UTF-8"

Please don't chain swap_bytes32 with le_to_cpu32 as it's a less readable
equivalent of be_to_cpu32

On Thu, 31 Oct 2019, 11:38 Javier Martinez Canillas, <javierm@redhat.com>
wrote:

> From: Masahiro Matsuya <mmatsuya@redhat.com>
>
> The netmask configured in firmware is not respected on ppc64 (big endian).
> When 255.255.252.0 is set as netmask in firmware, the following is the
> value of bootpath string in grub_ieee1275_parse_bootpath().
>
>  /vdevice/l-lan@30000002
> :speed=auto,duplex=auto,192.168.88.10,,192.168.89.113,192.168.88.1,5,5,255.255.252.0,512
>
> The netmask in this bootpath is no problem, since it's a value specified
> in firmware. But, The value of 'subnet_mask.ipv4' was set with 0xfffffc00,
> and __builtin_ctz (~grub_le_to_cpu32 (subnet_mask.ipv4)) returned 16 (not
> 22).
> As a result, 16 was used for netmask wrongly.
>
> 1111 1111 1111 1111 1111 1100 0000 0000 # subnet_mask.ipv4 (=0xfffffc00)
> 0000 0000 1111 1100 1111 1111 1111 1111 # grub_le_to_cpu32
> (subnet_mask.ipv4)
> 1111 1111 0000 0011 0000 0000 0000 0000 # ~grub_le_to_cpu32
> (subnet_mask.ipv4)
>
> And, the count of zero with __builtin_ctz can be 16.
> This patch changes it as below.
>
> 1111 1111 1111 1111 1111 1100 0000 0000 # subnet_mask.ipv4 (=0xfffffc00)
> 0000 0000 1111 1100 1111 1111 1111 1111 # grub_le_to_cpu32
> (subnet_mask.ipv4)
> 1111 1111 1111 1111 1111 1100 0000 0000 #
> grub_swap_bytes32(grub_le_to_cpu32 (subnet_mask.ipv4))
> 0000 0000 0000 0000 0000 0011 1111 1111 #
> ~grub_swap_bytes32(grub_le_to_cpu32 (subnet_mask.ipv4))
>
> The count of zero with __builtin_clz can be 22. (clz counts the number of
> one bits preceding the most significant zero bit)
>
> Signed-off-by: Masahiro Matsuya <mmatsuya@redhat.com>
> Signed-off-by: Javier Martinez Canillas <javierm@redhat.com>
> ---
>
>  grub-core/net/drivers/ieee1275/ofnet.c | 3 +--
>  1 file changed, 1 insertion(+), 2 deletions(-)
>
> diff --git grub-core/net/drivers/ieee1275/ofnet.c
> grub-core/net/drivers/ieee1275/ofnet.c
> index ac4e62a95c9..3860b6f78d8 100644
> --- grub-core/net/drivers/ieee1275/ofnet.c
> +++ grub-core/net/drivers/ieee1275/ofnet.c
> @@ -220,8 +220,7 @@ grub_ieee1275_parse_bootpath (const char *devpath,
> char *bootpath,
>                                   flags);
>        inter->vlantag = vlantag;
>        grub_net_add_ipv4_local (inter,
> -                          __builtin_ctz (~grub_le_to_cpu32
> (subnet_mask.ipv4)));
> -
> +                          __builtin_clz
> (~grub_swap_bytes32(grub_le_to_cpu32 (subnet_mask.ipv4))));
>      }
>
>    if (gateway_addr.ipv4 != 0)
> --
> 2.21.0
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000001cfa8f0596339353
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Please don&#39;t chain swap_bytes32 with le_to_cpu32 as i=
t&#39;s a less readable equivalent of be_to_cpu32</div><br><div class=3D"gm=
ail_quote"><div dir=3D"ltr" class=3D"gmail_attr">On Thu, 31 Oct 2019, 11:38=
 Javier Martinez Canillas, &lt;<a href=3D"mailto:javierm@redhat.com">javier=
m@redhat.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" styl=
e=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">From: M=
asahiro Matsuya &lt;<a href=3D"mailto:mmatsuya@redhat.com" target=3D"_blank=
" rel=3D"noreferrer">mmatsuya@redhat.com</a>&gt;<br>
<br>
The netmask configured in firmware is not respected on ppc64 (big endian).<=
br>
When 255.255.252.0 is set as netmask in firmware, the following is the<br>
value of bootpath string in grub_ieee1275_parse_bootpath().<br>
<br>
=C2=A0/vdevice/l-lan@30000002:speed=3Dauto,duplex=3Dauto,192.168.88.10,,192=
.168.89.113,192.168.88.1,5,5,255.255.252.0,512<br>
<br>
The netmask in this bootpath is no problem, since it&#39;s a value specifie=
d<br>
in firmware. But, The value of &#39;subnet_mask.ipv4&#39; was set with 0xff=
fffc00,<br>
and __builtin_ctz (~grub_le_to_cpu32 (subnet_mask.ipv4)) returned 16 (not 2=
2).<br>
As a result, 16 was used for netmask wrongly.<br>
<br>
1111 1111 1111 1111 1111 1100 0000 0000 # subnet_mask.ipv4 (=3D0xfffffc00)<=
br>
0000 0000 1111 1100 1111 1111 1111 1111 # grub_le_to_cpu32 (subnet_mask.ipv=
4)<br>
1111 1111 0000 0011 0000 0000 0000 0000 # ~grub_le_to_cpu32 (subnet_mask.ip=
v4)<br>
<br>
And, the count of zero with __builtin_ctz can be 16.<br>
This patch changes it as below.<br>
<br>
1111 1111 1111 1111 1111 1100 0000 0000 # subnet_mask.ipv4 (=3D0xfffffc00)<=
br>
0000 0000 1111 1100 1111 1111 1111 1111 # grub_le_to_cpu32 (subnet_mask.ipv=
4)<br>
1111 1111 1111 1111 1111 1100 0000 0000 # grub_swap_bytes32(grub_le_to_cpu3=
2 (subnet_mask.ipv4))<br>
0000 0000 0000 0000 0000 0011 1111 1111 # ~grub_swap_bytes32(grub_le_to_cpu=
32 (subnet_mask.ipv4))<br>
<br>
The count of zero with __builtin_clz can be 22. (clz counts the number of<b=
r>
one bits preceding the most significant zero bit)<br>
<br>
Signed-off-by: Masahiro Matsuya &lt;<a href=3D"mailto:mmatsuya@redhat.com" =
target=3D"_blank" rel=3D"noreferrer">mmatsuya@redhat.com</a>&gt;<br>
Signed-off-by: Javier Martinez Canillas &lt;<a href=3D"mailto:javierm@redha=
t.com" target=3D"_blank" rel=3D"noreferrer">javierm@redhat.com</a>&gt;<br>
---<br>
<br>
=C2=A0grub-core/net/drivers/ieee1275/ofnet.c | 3 +--<br>
=C2=A01 file changed, 1 insertion(+), 2 deletions(-)<br>
<br>
diff --git grub-core/net/drivers/ieee1275/ofnet.c grub-core/net/drivers/iee=
e1275/ofnet.c<br>
index ac4e62a95c9..3860b6f78d8 100644<br>
--- grub-core/net/drivers/ieee1275/ofnet.c<br>
+++ grub-core/net/drivers/ieee1275/ofnet.c<br>
@@ -220,8 +220,7 @@ grub_ieee1275_parse_bootpath (const char *devpath, char=
 *bootpath,<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 flags);<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0inter-&gt;vlantag =3D vlantag;<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0grub_net_add_ipv4_local (inter,<br>
-=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 __builtin_ctz (~grub_le_to_cpu32 (subnet_mask.ipv4)));<br=
>
-<br>
+=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 =C2=A0 =C2=A0 __builtin_clz (~grub_swap_bytes32(grub_le_to_cpu32 (subne=
t_mask.ipv4))));<br>
=C2=A0 =C2=A0 =C2=A0}<br>
<br>
=C2=A0 =C2=A0if (gateway_addr.ipv4 !=3D 0)<br>
-- <br>
2.21.0<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div>

--0000000000001cfa8f0596339353--

