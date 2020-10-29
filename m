Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1kYDzh-0005RA-1X
	for mharc-grub-devel@gnu.org; Thu, 29 Oct 2020 15:53:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:45224)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kYDzf-0005R0-Az
 for grub-devel@gnu.org; Thu, 29 Oct 2020 15:53:55 -0400
Received: from mail-ot1-x342.google.com ([2607:f8b0:4864:20::342]:35549)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1kYDzb-0007Le-7o
 for grub-devel@gnu.org; Thu, 29 Oct 2020 15:53:54 -0400
Received: by mail-ot1-x342.google.com with SMTP id n11so3484267ota.2
 for <grub-devel@gnu.org>; Thu, 29 Oct 2020 12:53:50 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20150623.gappssmtp.com; s=20150623;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=M4i+Pxro6PhL2B7nshPamVymnf7tSQ4/gOuXaxjp7E4=;
 b=k5oFcOzYv4fn6cla03+nS6XSCgHux8wJT9SjOB/JL1q2AVQqIqSScKdugMN4cMblFC
 5N6NBHVJPRfeMAry2mi8YqJR89XglF8ohB9+JCWRHtxM5LKQKUkxe2a74Cmcs1jj2MB/
 prkpD6D3LQzKTzEVTdZjB4m0DQcCGhOa9babciYsavdrkYjOoGlqIC8g540kr1hCDeH/
 gU7vhLVx8jm7VS+177HH+7Y3zbh0WU5zJumPAiZ63YnrT+4MmABviyX7G42ZuSQk74fx
 4UHtctp2xPEbnRT7lVBvNYoInoTnl3Ua7GmJu/ANpQ8bpoPc8pfEWyozg0gsQJYXd6kD
 nRsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=M4i+Pxro6PhL2B7nshPamVymnf7tSQ4/gOuXaxjp7E4=;
 b=L+gU3kc2yyDmBBnVPbc8J9MuY9EJPwIB/3yUWXPnn0uBj/qPefXKW7fH/vn9fRZI6X
 ixoPwYe+dU1tto8SQ9dICtDBOtyyo9HIiAZh9XbqIIRdbyBJujj6ndHtE8v8DoRG7a7S
 lRX+UdgWbEZqtlZy13XJ05syCLJ7mYkxPEXnYCoNem96+djXCUk29N94EcnqOQvH05Mu
 jkyE6LQ78G8wNeylKNIrBpyjCpkn+a17YxcG4vqbovjLfdaX4Ctx5pZxaKRRYsOMEuUC
 oVFWH5mw+mwbtgyqSo2a2NH7L8EUWaTWda3A2hYsIeoWMG1Udlw5gEJIh3kBKCty7HUH
 PcRA==
X-Gm-Message-State: AOAM532ZW1GkNP+z9eaSJFoV2K5/g+0GLg5faUU73kfyRE/kMdIqozpw
 hzRJpG6gru4OPygNGMhSHDQoHQ==
X-Google-Smtp-Source: ABdhPJwqiEbiqt/rMu8EdKw2ThwppAxQP9WWwrrW21b9TPlCIisx2CoyyTVWRLq4Ie69/s/i8SdzYA==
X-Received: by 2002:a9d:3e4:: with SMTP id f91mr4777001otf.244.1604001229208; 
 Thu, 29 Oct 2020 12:53:49 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([2605:a601:aaec:9b00:a660:23be:a82a:dcf2])
 by smtp.gmail.com with ESMTPSA id y22sm850639ooa.2.2020.10.29.12.53.48
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 29 Oct 2020 12:53:49 -0700 (PDT)
Date: Thu, 29 Oct 2020 14:53:34 -0500
From: Glenn Washburn <development@efficientek.com>
To: Daniel Kiper <dkiper@net-space.pl>
Cc: Daniel Kiper <daniel.kiper@oracle.com>, Patrick Steinhardt <ps@pks.im>,
 grub-devel@gnu.org, Denis GNUtoo Carikli <GNUtoo@cyberdimension.org>
Subject: Re: [PATCH v3 4/9] luks2: grub_cryptodisk_t->total_length is the
 max number of device native sectors
Message-ID: <20201029145334.2aa22c50@crass-HP-ZBook-15-G2>
In-Reply-To: <20201027191156.yfizbvbzjmkhjedd@tomti.i.net-space.pl>
References: <cover.1598179677.git.ps@pks.im> <cover.1599492346.git.ps@pks.im>
 <efbf789e245e8e9759e0253ca55744291acf2ac6.1599492346.git.ps@pks.im>
 <20200908132119.6o4xaaubq6oe2vxh@tomti.i.net-space.pl>
 <94e72828-212b-49ed-8a59-e33a85f7afce@efficientek.com>
 <20200921112304.4wz3gbz5j3lfqhux@tomti.i.net-space.pl>
 <20201003004224.2e057dd4@crass-HP-ZBook-15-G2>
 <20201027191156.yfizbvbzjmkhjedd@tomti.i.net-space.pl>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.17.4 (GTK+ 2.24.32; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::342;
 envelope-from=development@efficientek.com; helo=mail-ot1-x342.google.com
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
X-List-Received-Date: Thu, 29 Oct 2020 19:53:55 -0000

On Tue, 27 Oct 2020 20:11:56 +0100
Daniel Kiper <dkiper@net-space.pl> wrote:

> On Sat, Oct 03, 2020 at 12:42:55AM -0500, Glenn Washburn wrote:
> > On Mon, 21 Sep 2020 13:23:04 +0200
> > Daniel Kiper <daniel.kiper@oracle.com> wrote:
> >
> > > On Mon, Sep 21, 2020 at 06:28:28AM +0000, Glenn Washburn wrote:
> > > > Sep 8, 2020 7:21:31 AM Daniel Kiper <daniel.kiper@oracle.com>:
> > > > > On Mon, Sep 07, 2020 at 05:27:46PM +0200, Patrick Steinhardt
> > > > > wrote:
> > > > >> From: Glenn Washburn <development@efficientek.com>
> > > > >>
> > > > >> The total_length field is named confusingly because length
> > > > >> usually refers to bytes, whereas in this case its really the
> > > > >> total number of sectors on the device. Also
> > > > >> counter-intuitively, grub_disk_get_size returns the total
> > > > >
> > > > > Could we change total_length name? Or should it stay as is
> > > > > because this name is used in other implementations too?
> > > >
> > > > I sent a patch which renamed total_length to total_sectors. I
> > > > believe Patrick chose not to include it because I did not fix a
> > > > bug in the code and this patch series was only patches he
> > > > thought essential to be included in the next release. I'll
> > > > include that patch again in a follow up patch series.
> > >
> > > Please do. I want to have this fixed before 2.06 release...
> > >
> > > > >> number of device native sectors sectors. We need to convert
> > > > >> the sectors from the size of the underlying device to the
> > > > >> cryptodisk sector size. And segment.size is in bytes which
> > > > >> need to be converted to cryptodisk sectors.
> > > > >>
> > > > >> Signed-off-by: Glenn Washburn <development@efficientek.com>
> > > > >> Reviewed-by: Patrick Steinhardt <ps@pks.im>
> > > > >> ---
> > > > >> grub-core/disk/luks2.c | 7 ++++---
> > > > >> 1 file changed, 4 insertions(+), 3 deletions(-)
> > > > >>
> > > > >> diff --git a/grub-core/disk/luks2.c b/grub-core/disk/luks2.c
> > > > >> index c4c6ac90c..5f15a4d2c 100644
> > > > >> --- a/grub-core/disk/luks2.c
> > > > >> +++ b/grub-core/disk/luks2.c
> > > > >> @@ -417,7 +417,7 @@ luks2_decrypt_key (grub_uint8_t *out_key,
> > > > >> grub_uint8_t salt[GRUB_CRYPTODISK_MAX_KEYLEN];
> > > > >> grub_uint8_t *split_key =3D NULL;
> > > > >> grub_size_t saltlen =3D sizeof (salt);
> > > > >> -=C2=A0 char cipher[32], *p;;
> > > > >> +=C2=A0 char cipher[32], *p;
> > > > >
> > > > > I am OK with changes like that but they should be mentioned
> > > > > shortly in the commit message.
> > > >
> > > > Noted, I'll put update the commit message.
> > > >
> > > > >> const gcry_md_spec_t *hash;
> > > > >> gcry_err_code_t gcry_ret;
> > > > >> grub_err_t ret;
> > > > >> @@ -603,9 +603,10 @@ luks2_recover_key (grub_disk_t disk,
> > > > >> crypt->log_sector_size =3D sizeof (unsigned int) * 8
> > > > >> - __builtin_clz ((unsigned int) segment.sector_size) - 1;
> > > > >> if (grub_strcmp (segment.size, "dynamic") =3D=3D 0)
> > > > >> - crypt->total_length =3D grub_disk_get_size (disk) -
> > > > >> crypt->offset;
> > > > >> + crypt->total_length =3D (grub_disk_get_size (disk) >>
> > > > >> (crypt->log_sector_size - disk->log_sector_size))
> > > > >> +=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0 - crypt->offset;
> > > > >> else
> > > > >> - crypt->total_length =3D grub_strtoull (segment.size, NULL,
> > > > >> 10);
> > > > >> + crypt->total_length =3D grub_strtoull (segment.size, NULL,
> > > > >> 10)
> > > > >> >> crypt->log_sector_size;
> > > > >
> > > > > I do not like that you ignore grub_strtoull() errors.
> > > > > Additionally, what will happen if segment.size is smaller than
> > > > > LUKS2 sector size? Should not you round segment.size up to the
> > > > > nearest multiple of LUKS2 sector size first? I think the same
> > > > > applies to the earlier change too.
> > > >
> > > > Again, I was making a minimal set of changes for this fix. Your
> > > > comments about grub_strtoull, while valid, don't apply to this
> > > > patch and should be addressed in a new patch.
> > >
> > > OK, please fix it then in separate patch.
> >
> > I've now looked in this more and feel that ignoring grub_strtoull()
> > errors is not a bad idea.  There are two error states where the
> > return value is either 0 if the first character is not a valid
> > digit or (1<<64)-1 in the case of overflow (actually could be more
> > depending on size of long long type). If grub_strtoull() returns 0
> > as an error, then the segment size string is not compliant with the
> > specification.  If grub_strtoull() returns an error because of
> > overflow, then the segment size is greater than 16 exbibytes or
> > 16777216 tebibytes.  If someone has that size storage capacity,
> > I'll wager they are not booting grub off that storage.  And even if
> > I'm wrong, its an even more astronomically improbable that they
> > would need to read past the 16th exbibyte.  As is, this error case
> > would still allow decrypting LUKS sectors up to the 16th exbibyte.
> >
> > Also, I looked at grub_strtoull() in hdparm.c, acpi.c, xnu_uuid.c,
> > and iorw.c and none of those do any error checking of
> > grub_strtoull() errors.  In fact, this could have serious
> > implications for a typo in iorw.
>=20
> I know about these issues and I think they should be fixed at some
> point. Or at least there should be a comment added why it is safe here
> and there to ignore grub_strtoull() errors. Anyway, it is not an
> excuse to do things in wrong way if we are touching this code here.

Actually, I do think this is a good excuse to do things wrong _IF_ what
is wrong is also wrong in the original code.  Are you going to reject a
patch that _fixes_ a bug, because it does not fix a different bug around
it? So after rejecting the patch, then _both_ bugs will continue to
exist? This seems quite ridiculous to me.

> > My professional conclusion is that I see no reason to do any error
> > checking.  Do you have a suggestion on how you would like the
> > grub_strtoull() errors handled?
>=20
> What is the worst scenario if somebody plays bad games with
> segment.size string? If nothing dangerous happens I am OK with the
> comment explaining why it is safe to ignore grub_strtoull() errors
> here.

I think part of my pushback on this is I don't see a good solution. How
do you know when grub_strtoull() errors here?  And even if it doesn't
error, how do you know that a segment.size of 3 or 128 won't cause a
crash? I don't have good answers to these questions.  If grub does
crash, then a bug has been exposed in grub which should be fixed.
Perhaps if we had functional testing (see my previous patch series
implementing functional testing), we could test this.  But even then
there's a problem, how do we know some grub file system or disk doesn't
have a crashing bug on too small of disks?

> > > > Your concern about rounding segment.size up, is also valid and
> > > > pertinent to this patch, I'll update that in a following patch
> > > > series. This may get more complicated if the last partial
> > > > sector is at the end of the disk.
> > >
> > > Yeah, but please try to fix it somehow...
> >
> > On second thought, this is an edge case for a nonexistent problem.
> > If segment.size is smaller than the LUKS2 sector size, then you
> > have a segment size of less than 4K, the current max supported
> > sector size. And having a filesystem smaller than 4K is
> > pathological and I dare say not supported by any filesystem
> > supported by linux.
> >
> > There's a more general problem of a segment size that is not a
> > multiple of the sector size.  In this case, there could be
> > unreadable (by grub) data at the end of the device.  But again,
> > this is not something we should worry about.  The cryptsetup
> > program will refuse to create LUKS2 devices where the disk size is
> > not a multiple of the sector size. It will give the error: "Device
> > size is not aligned to requested sector size." The only ways I can
> > think of where the segment size is not a multiple of sector size is
> > if the segment size string is corrupted or set incorrectly.  In
> > either case, reading the last partial sector isn't going to matter.
> >  The same logic holds for the case where sector size is "dynamic".
> >
> > So currently, I do not think we should support reading partial LUKS2
> > sectors at the end of a LUKS2 device.  And regardless, whether or
> > not we support reading partial sectors should not be something that
> > prevents this patch, which fixes a bug, from being merged.  Do you
> > disagree?
>=20
> I am not saying we should care about such crazy scenarios. However,
> I care a lot if GRUB fails safely in cases where somebody feeds it
> with invalid data. So, please add code which protects against crashes
> or explain in the comments why such protections are not needed.
>=20
> Daniel

Since you seem to have a clear idea of what should be done here,
perhaps you insert a patch to your liking?  Or just tell me exactly
what you think should be done to protect against crashes.  I can just
add a zero check if that's what you want.  But that just adding a
"check" to check a box and make people feel safe and comfortable that
something is being done, when in fact it may do little to fix a
potential crash.  When you say "somebody feeds it with invalid data", I
take you to be concerned about someone maliciously crafting data to
exploit grub, in which case a more in-depth audit of the use of
total_length and offset should be done.  Perhaps a compromise would be
a comment saying "FIXME: Verify that grub does not crash for any value
of total_length, offset, and sector_size combination."

Honestly, I'm frustrated at how much time this whole patch series is
requiring of me and dragging on. I feel like this patch is being held
hostage in order to strong-arm me in to fixing something unrelated to
my patch.

Glenn

