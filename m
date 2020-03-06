Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAE7R-0006up-7q
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 09:38:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:43691)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <phcoder@gmail.com>) id 1jAE7O-0006uV-3V
 for grub-devel@gnu.org; Fri, 06 Mar 2020 09:38:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <phcoder@gmail.com>) id 1jAE7M-0000Pl-Px
 for grub-devel@gnu.org; Fri, 06 Mar 2020 09:38:25 -0500
Received: from mail-ed1-x541.google.com ([2a00:1450:4864:20::541]:38838)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1jAE7M-0000GR-JR
 for grub-devel@gnu.org; Fri, 06 Mar 2020 09:38:24 -0500
Received: by mail-ed1-x541.google.com with SMTP id e25so2769867edq.5
 for <grub-devel@gnu.org>; Fri, 06 Mar 2020 06:38:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :content-transfer-encoding;
 bh=dg9MmAXeN37ymPhgzj2J2J4TZ7T8DB1baKeiHsCAvIs=;
 b=BVBXGeu4bgzaSKefdwt78gh0BUJHR7TitulsWW/xf3mWxQ4qeMZaBvwuKMbEct7ip8
 rC8dEgHznaTpMMswY5BbkuTcAaC6UHCeWNYWfI4lodpk9ceKfEg32+EI4RFhg27/39Ot
 eBDIEnIBvyuQLFAK4MHrDcvUOfq9GnwS8AFrHdS9XVtJcjTz69igdP8eQERNyKYAIOPM
 UyzwyElwRuqKWzE59FLKNLhnFiMnsVo5Gnh5jw6lJWaoFfrOCiad9gXN/YY8Mz4n+q+y
 mDiGhejj8sRud/6mfdDiWWTfxBoI4vCiTUQek+/X2oXhaqwXkOmrMbp6dwEG5nKZ0a+N
 D7yw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:content-transfer-encoding;
 bh=dg9MmAXeN37ymPhgzj2J2J4TZ7T8DB1baKeiHsCAvIs=;
 b=RaAxXQSoPnKeAseVSgXDyIZYqXDkrGKgfPeo3vU5lCPda3NidvGUw+f5LjFV3nWrBa
 Fg2iKXZi6ForDhmvn8FX+x4+uwSC0Avdp2sRZzLW/yYx1gYS4vLpljGrB7EDm8H3FVYN
 slT8eze0s/Rq0K/dSzzs63sG7RGKmmeY8Ei2EIHiYmJJbZYfD+4Ls2/nQY60jb8IJnib
 U/JrNFocw7fwoN2dRMTROcWbYiKcl3/Ce+wbJfaHE74i5fYm+NirIdkF6uGltE1dQiqn
 AHri2qDia3aSb1J1+LU6Gp1ypBI9zh4dT5zuOexgQ/A3cW8kv4xYyqPXIGYA3vtRRCLf
 fwdg==
X-Gm-Message-State: ANhLgQ36wJ02soX8yy53DBGL3bkosgJ29KOcdrdK6INz0GJzEPv6CYZP
 2I8BC019/A9SebQVo6NREE1Ccuc0xIzKAwmcEuNBJ8Nv
X-Google-Smtp-Source: ADFU+vueQylbkaAqHmHS3xL/c2xOGuVvsPZBAD5RMuOiC0hUWmi5ZlWuy1xMgPz/pr+c8W/q61JFZ8z4sxTjOvjp+II=
X-Received: by 2002:aa7:d2c1:: with SMTP id k1mr3573077edr.29.1583505502319;
 Fri, 06 Mar 2020 06:38:22 -0800 (PST)
MIME-Version: 1.0
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <20200306114206.gb7e5d5v5mwejviz@tomti.i.net-space.pl>
 <CAEaD8JOV4heW-NU1L=PTm3ycad6nwUX8PLmEjWoYgYBTm4d1QA@mail.gmail.com>
 <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
 <10c3d93a-ffd4-3cb0-07b3-776954c53d65@slint.fr>
In-Reply-To: <10c3d93a-ffd4-3cb0-07b3-776954c53d65@slint.fr>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 6 Mar 2020 15:38:08 +0100
Message-ID: <CAEaD8JOjGJoCODWzP4t_hWkd6048vZJmPYOg7KbfxbPXiqb4AQ@mail.gmail.com>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::541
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
X-List-Received-Date: Fri, 06 Mar 2020 14:38:27 -0000

On Fri, Mar 6, 2020 at 3:02 PM Didier Spaier <didier@slint.fr> wrote:
>
> Le 06/03/2020 =C3=A0 13:43, Daniel Kiper a =C3=A9crit :
> > If we go that way then we have to care about them by the end of the
> > universe. And this means more and more issues like [1]. If somebody
> > wants to use new GRUB then he/she have to reinstall the machine or
> > something like that. IMO we should not care about users who do not want
> > upgrade their machines or whatnot. Or at least their choices cannot
> > impact GRUB development too much. And I think that this MBR constraint
> > is hindering the project too much at this point. So, as above...
> >
> > Sorry for being blunt...
>
> Sorry to be off topic... In case of a GUID partition table, if I
> understand the UEFI specification[1], as the first usable LBA should be
> greater than or equal to 34 for a 512 bytes block size or 6 for a
> 4096 bytes logical block size, it could begin after a gap of 24K.
>
> Then, if we assume that the first partition begins @ 1MiB, can't GRUB
> use the space unused between the first usable LBA and 1MiB instead of
> a Bios Boot partition, in case of "legacy" booting and a GPT? I ask as
> then a Bios Boot partition wouldn't be necessary any more.
What's the problem with having bios boot partition? You can put it
exactly in the spot you describe (in fact I do so) and it works as
well, just additionally it marks this space as occupied
>
> I just hope this question is not too silly...
>
> Best regards,
> Didier
>
>
> [1]https://uefi.org/sites/default/files/resources/UEFI_Spec_2_8_A_Feb14.p=
df
> =C2=A7 5.3.1 GPT overview
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



--=20
Regards
Vladimir 'phcoder' Serbinenko

