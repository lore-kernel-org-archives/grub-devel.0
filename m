Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jAGNc-0005mV-E2
	for mharc-grub-devel@gnu.org; Fri, 06 Mar 2020 12:03:20 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:38873)
 by lists.gnu.org with esmtp (Exim 4.90_1)
 (envelope-from <fedora.dm0@gmail.com>) id 1jAGNZ-0005hZ-Ev
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:03:18 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
 (envelope-from <fedora.dm0@gmail.com>) id 1jAGNY-0003Ym-3m
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:03:17 -0500
Received: from mail-wr1-x441.google.com ([2a00:1450:4864:20::441]:34325)
 by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
 (Exim 4.71) (envelope-from <fedora.dm0@gmail.com>)
 id 1jAGNX-0003Uj-QK
 for grub-devel@gnu.org; Fri, 06 Mar 2020 12:03:16 -0500
Received: by mail-wr1-x441.google.com with SMTP id z15so3232943wrl.1
 for <grub-devel@gnu.org>; Fri, 06 Mar 2020 09:03:15 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc:content-transfer-encoding;
 bh=UG3zHSziscqO8W5WJ6xyRzrlGOECbhE/DI812zrZgjM=;
 b=EPkSBzzTWv3DHkSmdHWBiA/iUSliJHrriFP0uTkP79KCse6c3xmFFS9xY5SxpCNqWx
 97wbhO0b3XTUL1dn24SWjiPRC4aG0m7aaK4jvqBLMhryWk9ffWXynxQtSwAehKqhRqol
 sMqbFvzCM6htzoaH7waMqr+prxWc/GZo0o4lqJWgoOvTHd8HropKm/F2q1hgDxILltlz
 BGF/CusV+8KC0eVSdACARREQ+IDTD9vFc7zR6llC5pLu27hCvfa356S7VHVzSffJjxUt
 KF1ZyufJEvnU4EkQsyWcd9EfYd0LZ2FFYh+bBJzkfyW0uj2fXiUsrq9+OUxL3XwzFq0Q
 lBjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc:content-transfer-encoding;
 bh=UG3zHSziscqO8W5WJ6xyRzrlGOECbhE/DI812zrZgjM=;
 b=fhDw2CWw95unI2Q1NzmJYQJrCLcbO5q28MwvSnppIHR1Z36iZ98RlfyuyaaSRJtb3J
 FUwAa3XyiWVOBSyAhEHQWjfJi2LIJbTOTwp123xqaOmAEL0dFMQNLLkDReSpYYxeq8n/
 9WgCmChz0cz8F0Maz0kmlZtZr2Me4Xzc+YVHRO3wDpHO3CUhrT7rHCjFZ6JbkDpVCXdg
 2lz6NCZw6wkJkErhcYaMPIqTs5R5dxr05UQhxqhpXKTsuFVvC03/GETWkcc1bwCu1eUi
 zLNN+XgEuXsr1gQ0UgRYowGOeyJQEYXeeLnNtYB07Dyq5kz7W/wKhGOoEDADt9nc8loW
 FWiQ==
X-Gm-Message-State: ANhLgQ2U6J2LHyb2p3/l+CdYGw9/2T7tWgcuMUzrvNTlUm9AOzwyNVNg
 kbCgBOQZfADRZ3eW8AyFWklfVUcYB9qFd1JcYG0=
X-Google-Smtp-Source: ADFU+vuQD2VAXgTImoTAXpIlwx2wgj0wt6C+27sTqIK1+q57exr2XyKh06MwY0xMjSkymOgDxuJtB8OWXMUVFUL245Y=
X-Received: by 2002:a5d:6688:: with SMTP id l8mr4848996wru.362.1583514194308; 
 Fri, 06 Mar 2020 09:03:14 -0800 (PST)
MIME-Version: 1.0
References: <20200304115851.3474263-1-javierm@redhat.com>
 <20200304115851.3474263-9-javierm@redhat.com>
 <CAEaD8JMuMU1KU_jpsmB=OX46ZPEa+owXxmDDL+bfdwGQ_m4nZg@mail.gmail.com>
 <20200306114206.gb7e5d5v5mwejviz@tomti.i.net-space.pl>
 <CAEaD8JOV4heW-NU1L=PTm3ycad6nwUX8PLmEjWoYgYBTm4d1QA@mail.gmail.com>
 <20200306124349.hveii6rg7ygzl5gs@tomti.i.net-space.pl>
 <10c3d93a-ffd4-3cb0-07b3-776954c53d65@slint.fr>
In-Reply-To: <10c3d93a-ffd4-3cb0-07b3-776954c53d65@slint.fr>
From: David Michael <fedora.dm0@gmail.com>
Date: Fri, 6 Mar 2020 12:03:03 -0500
Message-ID: <CAEvUa7=j=ebm2GMaQDBOAmOEHzF5kfjO+G=4+=b1zwg22T5YEQ@mail.gmail.com>
Subject: Re: [PATCH v2 08/12] kern: Make grub_error() more verbose
To: didier@slint.fr
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
 recognized.
X-Received-From: 2a00:1450:4864:20::441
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
X-List-Received-Date: Fri, 06 Mar 2020 17:03:18 -0000

On Fri, Mar 6, 2020 at 9:02 AM Didier Spaier <didier@slint.fr> wrote:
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

It would be best to use a boot partition so the core.img space is
reserved by the GPT, but I once wanted to tack i386-pc GRUB onto an
existing UEFI GPT disk, so I wrote the commands that do what you're
describing here:

https://github.com/dm0-/installer/blob/master/examples/systems/fitpc.sh#L15=
1-L178

I may be misremembering, but I think the core.img size was limited to
around half a megabyte, so it should be safe to write it to the unused
~1MiB before the first partition after the GPT.  But yes, using the
boot partition would probably be for the best if you are formatting a
new disk.

Thanks.

David

