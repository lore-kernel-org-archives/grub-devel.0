Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kBhLY-00058t-By
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2020 12:35:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58506)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hardenedarray@protonmail.com>)
 id 1kBhLW-00056x-LT
 for grub-devel@gnu.org; Fri, 28 Aug 2020 12:35:23 -0400
Received: from mail-40135.protonmail.ch ([185.70.40.135]:39652)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <hardenedarray@protonmail.com>)
 id 1kBhLT-0007of-FZ
 for grub-devel@gnu.org; Fri, 28 Aug 2020 12:35:22 -0400
Date: Fri, 28 Aug 2020 16:35:14 +0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=protonmail.com;
 s=protonmail; t=1598632516;
 bh=ZqQgEsYYKdrpurEEA3xrFwEyE/wXTU6T5G3cfA0mItY=;
 h=Date:To:From:Reply-To:Subject:In-Reply-To:References:From;
 b=lNEh+y8+WqFudGN1Y2xrRxz8F7Xs/T+J3QXxZvMb6/fn0AABgl298dMv751zpzhkA
 7wzX9afxdqC3E85iwYk7by19DQmr+f2nsNOCLr6mHJXnELqE8wLPUjbzNrwtHfZ3p4
 II1V8EoQpfNhcA7VUDZVwjrTODkHZ6f5IqFHRStU=
To: The development of GNU GRUB <grub-devel@gnu.org>
From: HardenedArray <hardenedarray@protonmail.com>
Reply-To: HardenedArray <hardenedarray@protonmail.com>
Subject: Re: Can grub-git be used to decrypt a LUKS2 encrypted partition?
 Testing Results
Message-ID: <UfzIyfWdym-il0wUbf0XZuFttTOtU_3aslcAt5ROdec7lGeWoKa1u-QjK9uvFwdo3xw_uw4UHtlg3ka7G0ZkjcOHnIR5RF2rMVfXrZB5Z7c=@protonmail.com>
In-Reply-To: <aebf92a4-97e3-5245-50a4-57107c98ac4b@archlinux.org>
References: <zDhDPWg3Xp_EfG4YK6LDAmvP8w3he6hZTafqybfAhPa_l7Wn4HK_EzopkE_dZuk6o0CXLC1-hxtuqO4vZXxGktXWwXiFOm2HgD-YnG2nk-c=@protonmail.com>
 <aebf92a4-97e3-5245-50a4-57107c98ac4b@archlinux.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=185.70.40.135;
 envelope-from=hardenedarray@protonmail.com; helo=mail-40135.protonmail.ch
X-detected-operating-system: by eggs.gnu.org: First seen = 2020/08/28 11:17:58
X-ACL-Warn: Detected OS   = Linux 2.2.x-3.x [generic] [fuzzy]
X-Spam_score_int: -27
X-Spam_score: -2.8
X-Spam_bar: --
X-Spam_report: (-2.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H4=0.001, RCVD_IN_MSPIKE_WL=0.001,
 SPF_HELO_PASS=-0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 28 Aug 2020 16:35:23 -0000

Hi Eli,

Unless I missed what I said in this very long, convoluted LUKS2 IRC history=
, I do not recall telling you that I could cryptomount from a --type luks1 =
partition, simply because I had never had a reason to do so.

Again, grub boots my luks1 encrypted /boot system without issue, meaning I =
enter my passphrase at the grub (correct /dev/sda7 UUID) prompt (and NOT th=
e `grub rescue>`) prompt and then boot continues until I reach KDE's SDDM l=
ogin.

What I think I told you is:  once I'm logged into KDE on my luks1 encrypted=
 /boot system, I can easily mount another luks2 encrypted / on another part=
ition, be that Fedora or some other OS.  No cryptomount command or `grub re=
scue> prompt involved.  Only entering the correct LUKS passphrase is requir=
ed.

Hope that helps...



=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90 Original Me=
ssage =E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90=E2=80=90
On Friday, August 28, 2020 3:37 PM, Eli Schwartz <eschwartz@archlinux.org> =
wrote:

> On 8/28/20 11:28 AM, HardenedArray via Grub-devel wrote:
>
> > I run Arch Linux as an encrypted /, /boot and swap system. That
> > encrypted /boot is nothing more than a folder under /, however two
> > Keyslots are required to boot.
> > If I understand the boot process correctly, LUKS Keyslot 1 is used by
> > grub to unlock /boot, then control is handed off to the kernel which
> > uses Keyslot 0 to unlock /. My passphrase, entered once, unlocks
> > both.
> > Grub can easily unlock /boot, assuming / is originally encrypted as a
> > `type=3D luks1` partition. It seems, however, it is not possible for
> > grub to unlock this same /boot if / is converted to `--type=3D luks2`.
> > Is my assumption correct, and if so, what is preventing grub from
> > this `type=3D luks2` /boot unlocking?
> > I am running: grub-git 2.04.rc1.r19.g4e7b5bb3b-1 from the Arch (AUR).
> > This package was last updated on 7 Feb 2020. See:
> > https://aur.archlinux.org/packages/grub-git/
> > I originally encrypted the partition with: `cryptsetup -c aes-xts-plain=
64 -h sha512 -s 512 --use-random --type luks1 luksFormat /dev/sdXZ`
> > Then I set up two LVs: swap (512M) and / (remaining partition space).
> > That swap LV is assigned as `dm-1` and / is assigned as `dm-2`. dm-2
> > runs BTRFS, if that matters. Grub boots that system without issue.
> > The process I used to test LUKS2 encrypted /boot support:
> >
> > 1.  UEFI boot from any reasonably recent arch iso, and run:
> >     `cryptsetup convert --type luks2 /dev/sdXZ`. That command will
> >     succeed, and luksDump will show PBKDF: pbkdf2 for both Keyslot 0 an=
d
> >
> > 2.
> > 3.  Run cryptsetup open /dev/sdXY <something>
> >
> > 4.  Mount everything and arch-chroot into /
> >
> > 5.  Run `mkinitcpio -P linux`
> >
> > 6.  Run `grub-install --target=3Dx86_64-efi --efi-directory=3D/efi --mo=
dules=3D"luks2 part_gpt cryptodisk" --bootloader-id=3D<some-id>`.
> >
> >
> > Note: If `--modules=3D"luks2 part_gpt cryptodisk"` is not appended to
> > grub-install, then the `ls` results in step 9 (below) only lists
> > (proc) and (hd0) - and/or cryptodisk: command not found.
> >
> > 6.  Run grub-mkconfig -o /boot/grub/grub.cfg
> >
> > 7.  Exit, umount and reboot.
> >
> > 8.  Immediately following power on: you are greeted by the dreaded:
> >     error: disk 'lvmid/some-lengthy-UUID' not found. Entering rescue
> >     mode. That lengthy UUID is exact UUID of my `dm-2` which is my
> >     encrypted / LV.
> >
> > 9.  At the `grub rescue>` prompt: type `ls`. There I see (proc) (hd0)
> >     and (hd0,gpt1)...(hd0,gpt7) where gpt7 is my last partition and whe=
re
> >     my encrypted / resides.
> >
> > 10.  Still at `grub rescue>` type: `cryptomount (hd0,gpt7)` which then
> >     requires my passphrase. After correct passphrase entry, and hitting
> >     Enter only returns:
> >
> >
> > `error: Could not parse digest 1.`
> > Incredibly, if you repeat step 10 and intentionally enter an
> > incorrect passphrase, you get the same:
> > `error: Could not parse digest 1.`
> > In fact, if you enter NO passphrase and hit Enter, you also get:
> > `error: Could not parse digest 1.`
> > Very frustrating indeed!
> > Does anyone know why grub is failing this way, and does a workaround
> > exist?
> > Thank you for your time...suggestions welcome.
>
> If I remember correctly, you mentioned on IRC that you could
> successfully use grub-git to cryptomount a luks1 /boot/grub directory,
> then use the grub modules there to further cryptomount a luks2 partition.
>
> The problem sounded like an issue actually getting grub-install to
> generate a grubx64.efi with proper, usable luks2 support.
>
> Am I right?
>
> -------------------------------------------------------------------------=
---------------------------------------------------------------------------=
---------------------------------------------------------------------------=
---------------------------------------------------------------------------=
-------------------------------------------------
>
> Eli Schwartz
> Arch Linux Bug Wrangler and Trusted User
>
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel



