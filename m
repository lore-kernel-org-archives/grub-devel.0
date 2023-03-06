Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1pZIKn-0003D0-Gd
	for mharc-grub-devel@gnu.org; Mon, 06 Mar 2023 16:25:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <fvogt@suse.de>) id 1pZIKm-0003AT-4J
 for grub-devel@gnu.org; Mon, 06 Mar 2023 16:25:28 -0500
Received: from smtp-out1.suse.de ([2001:67c:2178:6::1c])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <fvogt@suse.de>) id 1pZIKk-0008Al-67
 for grub-devel@gnu.org; Mon, 06 Mar 2023 16:25:27 -0500
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by smtp-out1.suse.de (Postfix) with ESMTPS id 1E66621ABC;
 Mon,  6 Mar 2023 21:25:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
 t=1678137923; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iO1oQgkL6DH/cKZTvcIF60O/ipHTf9kE8wsIWgCKZM8=;
 b=YErxPrauPLdbPD5LwE+x6l/4NZJQbzuQpuHiw7dglqs+6gwlDel2IcKPSB5JpXilMouby0
 CXUBWXlk73SqdDhvnu9zeNFILzxqrMkisYjgc/NLgHaoftUGb18EZ5MAY1MUhA6yDyjnwq
 Muh+m8UFfgmsj3Auj5FoMmPoVHXv/Tw=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
 s=susede2_ed25519; t=1678137923;
 h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
 mime-version:mime-version:content-type:content-type:
 content-transfer-encoding:content-transfer-encoding:
 in-reply-to:in-reply-to:references:references;
 bh=iO1oQgkL6DH/cKZTvcIF60O/ipHTf9kE8wsIWgCKZM8=;
 b=rFXPfHqXX84XNyFllOKLyydmlsaJXhvqK6IO/JYHDhsCtiyyxJ+qD59qVEegXiGIBwyB/q
 ohi0cx+24YFEvmDg==
Received: from imap2.suse-dmz.suse.de (imap2.suse-dmz.suse.de [192.168.254.74])
 (using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
 key-exchange X25519 server-signature ECDSA (P-521) server-digest SHA512)
 (No client certificate requested)
 by imap2.suse-dmz.suse.de (Postfix) with ESMTPS id E236E13A66;
 Mon,  6 Mar 2023 21:25:22 +0000 (UTC)
Received: from dovecot-director2.suse.de ([192.168.254.65])
 by imap2.suse-dmz.suse.de with ESMTPSA id jGMbNkJaBmRlagAAMHmgww
 (envelope-from <fvogt@suse.de>); Mon, 06 Mar 2023 21:25:22 +0000
From: Fabian Vogt <fvogt@suse.de>
To: Atish Patra <atishp@atishpatra.org>, grub-devel@gnu.org
Cc: The development of GNU GRUB <grub-devel@gnu.org>, glin@suse.com,
 mchang@suse.com, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: strange grub error on ARM64
Date: Mon, 06 Mar 2023 22:25:22 +0100
Message-ID: <3222720.44csPzL39Z@fabians-envy>
In-Reply-To: <20230306205923.q3tuox3jesh6v6mu@tomti.i.net-space.pl>
References: <CAOnJCUL9uM3hkALn5c=0cayTzwP6qZY-ESjW1WX+xZQCPiLnEA@mail.gmail.com>
 <20230306205923.q3tuox3jesh6v6mu@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset="utf-8"
Received-SPF: pass client-ip=2001:67c:2178:6::1c; envelope-from=fvogt@suse.de;
 helo=smtp-out1.suse.de
X-Spam_score_int: -43
X-Spam_score: -4.4
X-Spam_bar: ----
X-Spam_report: (-4.4 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_MED=-2.3, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 06 Mar 2023 21:25:28 -0000

Hi,

Am Montag, 6. M=C3=A4rz 2023, 21:59:23 CET schrieb Daniel Kiper:
> Adding Gary and Michael...
>=20
> Gary, Michael, could you help with this? Or at least forward this email
> to folks who may help...
>=20
> Daniel
>=20
> On Mon, Mar 06, 2023 at 10:56:52AM -0800, Atish Patra wrote:
> > Hi,
> > I am working on a cross-architecture cleanup series that removes the
> > arch specific headers from RISC-V, ARM, ARM64 and unifies the linux
> > loader on ARM64 & Linux.
> >
> > The v7 version can be found here.
> > https://lists.gnu.org/archive/html/grub-devel/2023-02/msg00046.html
> >
> > It had a few bugs which are fixed and can be found here.
> >
> > Here are the patches
> > https://github.com/atishp04/grub/commits/riscv_uefi_v8
> >
> > Anybody with ARM64 and/or test setup: Can you please do a quick test
> > to see if you see similar or any other failure ?
> >
> > I noticed a very strange error during ARM64 testing. I have probably
> > done something stupid during the grub build
> > as I can reproduce this with upstream grub as well.
> >
> > I was trying to boot an OpenSuse image in qemu virt machine for ARM64 a=
s per
> > the instructions[1]. The stock grub image works fine however my custom
> > build fails to boot
> > and drops to the grub command line. It seems the grub detects the disk
> > but doesn't read the root partition correctly on my cross-compiled imag=
e.
> > It has one additional directory ("@") which I don't see when I mount
> > the disk. it doesn't list any files as well.

What you see is the expected behaviour with upstream GRUB.
The btrfs volume contains various subvolumes below @ which are mounted into=
 the
root file system at various points. The root filesystem itself is at
@/.snapshots/<number>/snapshot/ and set as the default subvolume. That's wh=
at
is mounted in a running system if you pass default flags. To see the same as
GRUB, you can do mount -o subvolume=3D/ /dev/foo3 /mnt.

Downstream there's a patch (and multiple related ones) that makes GRUB mount
the default subvolume instead of the root of the filesystem:
https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2-b=
trfs-03-follow_default.patch?expand=3D1&rev=3D285

The design of the "Boot into Snapshot" functionality relies on this.

> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Cross compiled grub image =3D=
=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > grub> ls -l (hd0,gpt3)/
> > DIR          20230302080325 @/
> >
> > grub> ls -l (hd0,gpt3)/@/
> > DIR          20230302080326 boot/
> > DIR         srv/
> > DIR          20230302080326 usr/
> > DIR         opt/
> > DIR          20230302080326 home/
> > DIR         var/
> > DIR         tmp/
> > DIR         root/
> >
> > grub> ls -l (hd0,gpt3)/@/boot/
> > DIR          20230302080326 grub2/
> >
> > grub>
> > =3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D Stock grub image from the OpenS=
use image=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D=3D
> > grub> ls (hd0,gpt3)/
> > dev/ run/ boot/ config.partids lib sbin srv/ usr/ opt/ config.bootoptio=
ns lib64
> > .snapshots/ bin home/ etc/ var/ tmp/ sys/ mnt/ proc/ root/
> >
> > The same build steps works fine for RISC-V for OpenSuse image though.
> > However, I couldn't figure out what it was. Any help is appreciated.

It's possible that it does not use snapshot or not even btrfs.

Cheers,
=46abian

> > [1] https://en.opensuse.org/openSUSE:AArch64
> >
> > --
> > Regards,
> > Atish
>=20
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



