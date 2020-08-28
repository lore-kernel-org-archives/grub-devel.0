Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kBmrs-0002e8-A7
	for mharc-grub-devel@gnu.org; Fri, 28 Aug 2020 18:29:08 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45154)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kBmrq-0002dV-9f
 for grub-devel@gnu.org; Fri, 28 Aug 2020 18:29:06 -0400
Received: from mail-lj1-x244.google.com ([2a00:1450:4864:20::244]:44920)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kBmrn-0000Ir-Ok
 for grub-devel@gnu.org; Fri, 28 Aug 2020 18:29:05 -0400
Received: by mail-lj1-x244.google.com with SMTP id g6so498960ljn.11
 for <grub-devel@gnu.org>; Fri, 28 Aug 2020 15:29:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=zlzPI1JcWoNzcC4rbZ9/7r3BWUW/EdLCzeS1ELDn78E=;
 b=No4JxvtpU6C/gSSHE5l4KzbSpTcCJPqVfJZmrp1UnHxthBiZhDi4OyHc5YP2sXomGa
 kxteoimDtdo5FwSLStNAahwXSj7D0fKwajTR9Nwm0nTjqycyY1JH/b8YWpDe9Eo2dHQ5
 /5ccDKkHiULLlgTmITzVNQcTPnK1sKI4HZ8acDEwAAJPIET0btn2hiHMA+RaEBBebd5A
 j16IO2lBeXc9RWgy7dAa8B88saIbebv3eU9K7D+9x74zXNR/wceEMoXuAiBfyLwaQBrE
 MEkVqWIkE1s6//yvKY797o9MnD1A731dPnCqS9HLmtha80RnI5WR9N1ZgIDxUl4ca050
 9Y2A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=zlzPI1JcWoNzcC4rbZ9/7r3BWUW/EdLCzeS1ELDn78E=;
 b=lKVnFl1Na/IVUDDPMj+HyNqhPa/ZFNyTeOGckfLK4Tr1/ieJ1dMUmWFG0/F/zS8ivW
 Spk2ZL5sz/30EaS9wxCM2EaLVeGTK0bNK46/CTsNCF4fvDlqg9o2ZPFu74a+FeMaCcYg
 trMMqTv1DmP8km2bKcIibCjQs1qKRVKkvAfPl1cFTPfzM8cpcs6bPJ5/37nuJpkpBRn1
 3GqsP8VZJTOZHQvLoN73uwTCot2E/BUA2qHklwRMPbujx8pjG331EOqpApTjOW4URAI6
 CM9tF1VK1trwRGfBOseq94Dih18C0RV8SfwGugJDpTcExQDX5/mGzFQbNV6QRJS0vZDS
 TjWw==
X-Gm-Message-State: AOAM531GJh3JrKjccPkwG0UMHRIyUvmqFbjbPcRB9kEBO91e1mZebUdq
 gA+WWllzfJNo1Tft5QJrbQ6dsiJ6n1wUvg==
X-Google-Smtp-Source: ABdhPJx3qYyOCZ/OKbtGFk0s/SkXAFEHFTgwODDkJb8eLJ9ytvgh+Ol2olPw3A855WHSmxbfCefBCQ==
X-Received: by 2002:a2e:3817:: with SMTP id f23mr378557lja.118.1598653740132; 
 Fri, 28 Aug 2020 15:29:00 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aaec:9b00:cc5d:e9c4:7406:4aa6])
 by smtp.gmail.com with ESMTPSA id 7sm118852ljf.38.2020.08.28.15.28.58
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 28 Aug 2020 15:28:59 -0700 (PDT)
Date: Fri, 28 Aug 2020 17:28:53 -0500
From: Glenn Washburn <development@efficientek.com>
To: HardenedArray via Grub-devel <grub-devel@gnu.org>
Cc: HardenedArray <hardenedarray@protonmail.com>
Subject: Re: Can grub-git be used to decrypt a LUKS2 encrypted partition?
 Testing Results
Message-ID: <20200828172853.2868daed@crass-HP-ZBook-15-G2>
In-Reply-To: <zDhDPWg3Xp_EfG4YK6LDAmvP8w3he6hZTafqybfAhPa_l7Wn4HK_EzopkE_dZuk6o0CXLC1-hxtuqO4vZXxGktXWwXiFOm2HgD-YnG2nk-c=@protonmail.com>
References: <zDhDPWg3Xp_EfG4YK6LDAmvP8w3he6hZTafqybfAhPa_l7Wn4HK_EzopkE_dZuk6o0CXLC1-hxtuqO4vZXxGktXWwXiFOm2HgD-YnG2nk-c=@protonmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: 7bit
Received-SPF: pass client-ip=2a00:1450:4864:20::244;
 envelope-from=development@efficientek.com; helo=mail-lj1-x244.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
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
X-List-Received-Date: Fri, 28 Aug 2020 22:29:06 -0000

On Fri, 28 Aug 2020 15:28:41 +0000
HardenedArray via Grub-devel <grub-devel@gnu.org> wrote:

> I run Arch Linux as an encrypted /, /boot and swap system. That
> encrypted /boot is nothing more than a folder under /, however two
> Keyslots are required to boot.
> 
> If I understand the boot process correctly, LUKS Keyslot 1 is used by
> grub to unlock /boot, then control is handed off to the kernel which
> uses Keyslot 0 to unlock /. My passphrase, entered once, unlocks both.

This is confusing.  Do you have a two LUKS devices, one for / and one
for /boot?  If so, you only need to access LUKS Keyslot 0 on either
device.

> Grub can easily unlock /boot, assuming / is originally encrypted as a
> `type= luks1` partition. It seems, however, it is not possible for
> grub to unlock this same /boot if / is converted to `--type= luks2`.
> 
> Is my assumption correct, and if so, what is preventing grub from
> this `type= luks2` /boot unlocking?

Please post the output of `cryptsetup luksDump --debug-json <luks
device>' (for both /boot and / if using two LUKS devices).

> I am running: grub-git 2.04.rc1.r19.g4e7b5bb3b-1 from the Arch (AUR).
> This package was last updated on 7 Feb 2020. See:
> https://aur.archlinux.org/packages/grub-git/
> 
> I originally encrypted the partition with: `cryptsetup -c
> aes-xts-plain64 -h sha512 -s 512 --use-random --type luks1 luksFormat
> /dev/sdXZ`
> 
> Then I set up two LVs: swap (512M) and / (remaining partition space).
> That swap LV is assigned as `dm-1` and / is assigned as `dm-2`. dm-2
> runs BTRFS, if that matters. Grub boots that system without issue.
>
> The process I used to test LUKS2 encrypted /boot support:
> 
> 1. UEFI boot from any reasonably recent arch iso, and run:
> `cryptsetup convert --type luks2 /dev/sdXZ`. That command will
> succeed, and luksDump will show PBKDF: pbkdf2 for both Keyslot 0 and
> 1.
> 
> 2. Run cryptsetup open /dev/sdXY <something>
> 
> 3. Mount everything and arch-chroot into /
> 
> 4. Run `mkinitcpio -P linux`
> 
> 5. Run `grub-install --target=x86_64-efi --efi-directory=/efi
> --modules="luks2 part_gpt cryptodisk" --bootloader-id=<some-id>`.

Is /efi on the encrypted /boot partition?  If so how are you going to
get the BIOS to boot it?

> Note: If `--modules="luks2 part_gpt cryptodisk" ` is not appended to
> grub-install, then the `ls` results in step 9 (below) only lists
> (proc) and (hd0) - and/or cryptodisk: command not found.
> 
> 6. Run grub-mkconfig -o /boot/grub/grub.cfg
> 
> 7. Exit, umount and reboot.
> 
> 8. Immediately following power on: you are greeted by the dreaded:
> error: disk 'lvmid/some-lengthy-UUID' not found. Entering rescue
> mode. That lengthy UUID is exact UUID of my `dm-2` which is my
> encrypted / LV.
> 
> 9. At the `grub rescue>` prompt: type `ls`. There I see (proc) (hd0)
> and (hd0,gpt1)...(hd0,gpt7) where gpt7 is my last partition and where
> my encrypted / resides.
> 
> 10. Still at `grub rescue>` type: `cryptomount (hd0,gpt7)` which then
> requires my passphrase. After correct passphrase entry, and hitting
> Enter only returns:
> 
> `error: Could not parse digest 1.`
> 
> Incredibly, if you repeat step 10 and intentionally enter an
> incorrect passphrase, you get the same:
> 
> `error: Could not parse digest 1.`
> 
> In fact, if you enter NO passphrase and hit Enter, you also get:
> 
> `error: Could not parse digest 1.`

It looks like you're hitting the bug in master which is triggered by
attempting to cryptomount a LUKS device using a keyslot that is not the
first one.  Could you post the output of `cryptsetup luksDump
--debug-json <luks device>'?

That bug is fixed by the patch on this mailing list with title "[PATCH
v2 3/9] luks2: Fix use of incorrect index and some error  messages".

> Very frustrating indeed!
> 
> Does anyone know why grub is failing this way, and does a workaround
> exist?
> 
> Thank you for your time...suggestions welcome.

Glenn

