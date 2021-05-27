Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lm5h4-0000vE-7P
	for mharc-grub-devel@gnu.org; Wed, 26 May 2021 22:24:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:57396)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1lm5h2-0000v3-LE
 for grub-devel@gnu.org; Wed, 26 May 2021 22:24:16 -0400
Received: from mail-wr1-x42c.google.com ([2a00:1450:4864:20::42c]:36843)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <chris@colorremedies.com>)
 id 1lm5gz-00075C-B8
 for grub-devel@gnu.org; Wed, 26 May 2021 22:24:16 -0400
Received: by mail-wr1-x42c.google.com with SMTP id n4so3072290wrw.3
 for <grub-devel@gnu.org>; Wed, 26 May 2021 19:24:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=colorremedies-com.20150623.gappssmtp.com; s=20150623;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to;
 bh=4EOabP1h35xnQwHxOlomyJMEvGGAUOL+qRpoESpsPqI=;
 b=DuRHMgnCSBvIqYo5KeyfK0vmAa6tt6J5kn7Zw8TgboeU8b+ieTDA7s/QICAtBc0dDa
 dozfIhiRdF95Wny2YAglXIJRlIJ6j5Lwv7DO6bwcgtr3xHGas91JdVFFPsWIEArO1y16
 O9/tscP1Ew9ZHF/6l45RWpmx1Vi2vJ4XNBcyoievw2CXXFgstDXjLS9jl/YfRV082e1K
 Rr23ylF8euAsGN3LPhE/N1ZIQ+PDXAjOKKnm3ZbSIKoDihjpEZ5kNDeM9gxXepkFdldc
 qKn1F6mk5JHBhZNJv18e6+pl+WZq8eHgleGhJTXHk2rW5gOeGoWtNyXgzkp+fYUbWUcd
 NW1Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to;
 bh=4EOabP1h35xnQwHxOlomyJMEvGGAUOL+qRpoESpsPqI=;
 b=ZbTKr862atZbz9SZaflsVX9BA7NeRgGaBnWNnmGIiV36b5bWTQ7trIBE5SNR4Zxmhu
 dZGthvEB/YEwRiOb/JK+9K1WgwtQtC0QBUPHVFcqki0QIn0GVZcMyHTHKi23xi5Jkg9B
 BBWnf8tRekBWQcOemshCWaj3YwVz934PZMr6kG15aTg8GGxRq/qgTM99xgUOSnbijVep
 AHfcY88IjKE7fScqvr86bey1whp/Oe9K5dfba73Pp963F2wdFBWfbgZig0zPsUEbcsu/
 mDpoO292K2esrFxJQisrgwQ+mZTE2My2QtQWOFyVdd3lSWt4WhbL7f2zYlMQl5Ki33vd
 CNPw==
X-Gm-Message-State: AOAM533H21AGwm2bHaZzR1Md1LTed1+qO9fH3CtBoPgGgxnjpysPlYGe
 MLqyG9GDu5O/iiVwBVoueKnT3VYprOYL2qTM5jJhygxmSAtPjw==
X-Google-Smtp-Source: ABdhPJw6FR+CTDYUOua5JqHlWSXurE2xCSCbfwMw5AFPwoumWEBgSkHFXm4yh3sNjfxk8I7jwrTMCnjvAN4rR3poi9A=
X-Received: by 2002:adf:f8c4:: with SMTP id f4mr794049wrq.65.1622082250477;
 Wed, 26 May 2021 19:24:10 -0700 (PDT)
MIME-Version: 1.0
References: <CAJCQCtRkJ+LJB2CMg=meqn4jsV08wWPwf26DtBFAvOFcGYfH5A@mail.gmail.com>
 <YK4Bst18C/1cWsWJ@0xbeefdead.lan>
In-Reply-To: <YK4Bst18C/1cWsWJ@0xbeefdead.lan>
From: Chris Murphy <lists@colorremedies.com>
Date: Wed, 26 May 2021 20:23:54 -0600
Message-ID: <CAJCQCtQhaa_28xFZxRHZJbkkproAkQfaQ=fk4xunzGYf9Q1jiw@mail.gmail.com>
Subject: Re: RFC: A partition for grubenv, etc.
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: pass client-ip=2a00:1450:4864:20::42c;
 envelope-from=chris@colorremedies.com; helo=mail-wr1-x42c.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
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
X-List-Received-Date: Thu, 27 May 2021 02:24:16 -0000

On Wed, May 26, 2021 at 2:08 AM Konrad Rzeszutek Wilk
<konrad.wilk@oracle.com> wrote:
>
> On Tue, May 25, 2021 at 04:58:23PM -0600, Chris Murphy wrote:
> > Hi,
> >
> > It's not possible for GRUB pre-boot environment to write to grubenv
> > when it's on Btrfs, ZFS, LVM, mdadm raid, or LUKS. Also, at least XFS
> > upstream is super skeptical of anything except kernel code making any
> > kind of modification inside the file system region, and I suspect it's
> > the same concern with ext4 developers too. While there are file system
> > specific locations for bootloader usage, they're all different and
> > quite small. XFS has none. ext4 has 512 bytes. Btrfs has maybe 1 or 2
> > MiB, ZFS (?), mdadm (?) and LVM (?).
>
> Aren't most distro setups using EFI which in effect means GRUB has to
> deal most of the time with FAT32 file system? Does that work?

I'm not sure what most distros do, but grub-install creates a
grubx64.efi that expects to find /boot/grub/grubenv and
/boot/grub/grub.cfg and at least on Fedora we've unified UEFI and BIOS
GRUBs so that they use /boot/grub2/ for configuration files, not least
of which is for user sanity, but for future cloud images that are dual
bootloader thus a single image can boot UEFI or BIOS VMs, with a
single consistent configuration location.


-- 
Chris Murphy

