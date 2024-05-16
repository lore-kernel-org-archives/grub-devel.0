Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 90F30C25B74
	for <grub-devel@archiver.kernel.org>; Thu, 16 May 2024 04:05:02 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1s7SM8-0000UE-Bm; Thu, 16 May 2024 00:04:36 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1s7SM7-0000U6-OO
 for grub-devel@gnu.org; Thu, 16 May 2024 00:04:35 -0400
Received: from mail-lj1-x235.google.com ([2a00:1450:4864:20::235])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <mchang@suse.com>) id 1s7SM4-0007La-Qk
 for grub-devel@gnu.org; Thu, 16 May 2024 00:04:35 -0400
Received: by mail-lj1-x235.google.com with SMTP id
 38308e7fff4ca-2e428242a38so3011681fa.2
 for <grub-devel@gnu.org>; Wed, 15 May 2024 21:04:30 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=suse.com; s=google; t=1715832268; x=1716437068; darn=gnu.org;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:from:to:cc:subject:date:message-id:reply-to;
 bh=7scNi9WhhQfjmnjhM/nDY2e7V/SbuDqZ4KdmADerNNM=;
 b=XY+CpcmiT+rzsK/duXS6ptPi+euFVCKmpI2GsTcliU5cw1fgWs0R7PK601b2tqSDor
 W9noiPYdkX++mhH2Eh1a21a51vVR3okBXMkK/PJB7RkpCdoaBQFrjfF5lLcAgaBPG04A
 +HdhlwpTmYmf6ODj2kcvXB58CNtIXovrGgOf1mxWXc2q574LWQMbnlb6KqybJ083YYgk
 eMEBWMeMYLGXukY01KtZg/IawYA2kem5Dk96XchB72rd3CbX10e4YJn2M/9tS/oB307X
 iI/yyuHR104DI7ac2+ki7wH8MCNiQNZKRZslxSY8aGt/U4R9HomirvNocEQMWFjCBpzn
 e1rA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1715832268; x=1716437068;
 h=in-reply-to:content-disposition:mime-version:references:message-id
 :subject:cc:to:from:date:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=7scNi9WhhQfjmnjhM/nDY2e7V/SbuDqZ4KdmADerNNM=;
 b=j4QFsv7VdAXzxc6oZrShk5T1/9yg2shpKeM0m+eJ6KTC792azTBQ+BveNGe0y5y3iu
 8w+OwVPcCzyUNdAO+zWle+/NeKTUXqaDnwhzbBqO7zuNY8KOQAWbAPWxWPVXmMn8a7Si
 UhWTCqFbAp6z/XH9nBU9PyVbBIoKY1Z06cgWKpOKLTq+z6kGWNyBP+3lvx1ZyTZoq5Cb
 ssPTMOcw/5LYJyP2dOi7gIV1FFvtuAvdsy3U45YTuR8Te1FnB2JgeONpoImZaaxPC9FU
 y/LBoL2gElZ9uBHrwoAFze5TSP+bDMBqJJwJPh5x//BzD8OYWwpWqqZWM2dEEhSM3y9W
 Cvvw==
X-Gm-Message-State: AOJu0Yx0jjam5p8hpkoTWcuxf5j9JJ3VvsQcFHRgslkimgPi0QNK9CWQ
 0sxcT27NVLKCIPucMM0To4gMAZCVACKhdNBzyxGmeGrQ61hGUf+u4QkEh3YgnW9PIY4MQ576O7L
 X
X-Google-Smtp-Source: AGHT+IGnbXi+r+2H99iYnQnIvQyT7YMFYmsf2mWcT7V2SHYwUMyeUYiAs4O1VEPgsfD+oNq8VV83iw==
X-Received: by 2002:a2e:9695:0:b0:2e0:5d7:a3a6 with SMTP id
 38308e7fff4ca-2e51fc3442emr142990361fa.9.1715832266285; 
 Wed, 15 May 2024 21:04:26 -0700 (PDT)
Received: from localhost (118-168-152-56.dynamic-ip.hinet.net.
 [118.168.152.56]) by smtp.gmail.com with ESMTPSA id
 d2e1a72fcca58-6f4d2b304e3sm11975919b3a.218.2024.05.15.21.04.24
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Wed, 15 May 2024 21:04:25 -0700 (PDT)
Date: Thu, 16 May 2024 12:04:21 +0800
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] lvm: Grub2 fails to detect LVM volumes due to an
 incorrect computation of mda_end
Message-ID: <mpzqt6kvvrdulqaboc544eewmsyo5pnbde5h2ynf5ik5uzjivp@5b6yiuyg7vyg>
References: <20240506201845.669759-1-development@efficientek.com>
 <Zjuev+Uwen4x1FAw@tomti.i.net-space.pl>
MIME-Version: 1.0
Content-Type: multipart/mixed; boundary="qtf7czvi6ufuc37r"
Content-Disposition: inline
In-Reply-To: <Zjuev+Uwen4x1FAw@tomti.i.net-space.pl>
Received-SPF: permerror client-ip=2a00:1450:4864:20::235;
 envelope-from=mchang@suse.com; helo=mail-lj1-x235.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
From: Michael Chang via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Michael Chang <mchang@suse.com>,
 Glenn Washburn <development@efficientek.com>,
 Daniel Kiper <daniel.kiper@oracle.com>, Peter Jones <pjones@redhat.com>,
 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>,
 Rogier <rogier777@gmail.com>, Horst Prote <prote@fmi.uni-stuttgart.de>,
 mlewando@redhat.com
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org


--qtf7czvi6ufuc37r
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

On Wed, May 08, 2024 at 05:48:15PM GMT, Daniel Kiper via Grub-devel wrote:
> Adding Marta...
> 
> On Mon, May 06, 2024 at 03:18:45PM -0500, Glenn Washburn wrote:
> > From: Rogier <rogier777@gmail.com>
> >
> > When handling a regular LVM volume, Grub can fail with the message:
> > error: disk `lvmid/******-****-****-****-****-****-
> > ****/******-****-****-****-****-****-******' not found.
> >
> > If the condition which triggers this exists, grub-probe will report the
> > error mentioned above. Similarly, the grub boot code will fail to detect
> > LVM volumes, resulting in a failure to boot off of LVM disks/partitions.
> > The condition can be created on any LVM VG by an LVM configuration change,
> > so any system with /boot on LVM can become unbootable at 'any' time (after
> > any LVM configuration change).
> >
> > The problem is caused by an incorrect computation of mda_end in lvm.c, when
> > the metadata area wraps around. Apparently, this can start happening at
> > around 220 metadata changes to the VG.

The number of times to commit a wrap actually depends on the size of the
metadata area, how many LVs and VGs are connected to the PV and
whichever would take part in the size of active raw metadata block
within the area.

I managed to use the attached shell script to prepare a LVM disk where
the metadata area is in wrapped state. It took about 100 cycles for me.
With that, I could see the error occurred, and with the patch, the
problem is gone.

So, Feel free to add my: 

Tested-By: Michael Chang <mchang@suse.com>

Thanks,
Michael

> >
> > Fixes: 879c4a834 (lvm: Fix two more potential data-dependent alloc overflows)
> > Fixes: https://savannah.gnu.org/bugs/?61620
> >
> > Signed-off-by: Rogier <rogier777@gmail.com>
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> 
> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> 
> Marta, may I ask you to test this patch?
> 
> > ---
> > I have done no testing of this patch. I've only created a suitable patch
> > for review. This seems like a fairly serious issue that might one day bite
> > me, so I think it deserves a review.
> >
> > Glenn
> > ---
> >  grub-core/disk/lvm.c | 2 +-
> >  1 file changed, 1 insertion(+), 1 deletion(-)
> >
> > diff --git a/grub-core/disk/lvm.c b/grub-core/disk/lvm.c
> > index 794248540cd3..8535d5a5863a 100644
> > --- a/grub-core/disk/lvm.c
> > +++ b/grub-core/disk/lvm.c
> > @@ -290,7 +290,7 @@ grub_lvm_detect (grub_disk_t disk,
> >
> >    p = q = (char *)ptr;
> >
> > -  if (grub_add ((grub_size_t)metadatabuf, (grub_size_t)mda_size, &ptr))
> > +  if (grub_add (ptr, (grub_size_t)grub_le_to_cpu64 (rlocn->size), &ptr))
> >      goto error_parsing_metadata;
> >
> >    mda_end = (char *)ptr;
> 
> Daniel
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

--qtf7czvi6ufuc37r
Content-Type: application/x-sh
Content-Disposition: attachment; filename="lvm-mda-wrap.sh"
Content-Transfer-Encoding: quoted-printable

#!/bin/bash=0A=0A# sudo ./lvm-mda-wrap.sh=0A=0Aset -e=0A=0APV=3D"/dev/loop0=
"=0AVG=3D"test_vg"=0A# Try with the smallest possible metadata area to ensu=
re quick wrapping=0AMETADATASIZE=3D"1K"=0ALOOP_COUNT=3D200=0ADISK=3D"testdi=
sk.img"=0AUSER=3D"mchang"=0A=0Arunuser -u $USER -- dd if=3D/dev/zero of=3D$=
DISK bs=3D1M count=3D500=0Alosetup $PV $DISK=0Apvcreate --metadatasize $MET=
ADATASIZE $PV=0Avgcreate $VG $PV=0A=0A# Create 30 logical volumes to enlarg=
e the raw metadata block, making it easier=0A# to cross over the wrap aroun=
d point in the circular buffer=0Afor i in $(seq 1 30)=0Ado=0A    lvcreate -=
L 10M -n test_lvXX$i $VG=0Adone=0A=0A# Run the create/remove loop to cycle =
through the metadata area until it wraps=0Afor i in $(seq 1 $LOOP_COUNT)=0A=
do=0A    lvcreate -L 10M -n test_lv$i $VG=0A    lvremove -f $VG/test_lv$i=
=0A    eval "$(pvck --dump headers $PV | awk '=0A    /mda_header_1\.size/ {=
size=3D$2}=0A    /mda_header_1\.raw_locn\[0\]\.offset/ {offset=3D$2}=0A    =
/mda_header_1\.raw_locn\[0\]\.size/ {raw_size=3D$2}=0A    END {=0A        p=
rint "SIZE=3D"size=0A        print "RAW_OFFSET=3D"offset=0A        print "R=
AW_SIZE=3D"raw_size=0A    }')"=0A=0A    echo "$i: $SIZE $RAW_OFFSET $RAW_SI=
ZE"=0A    if (( RAW_OFFSET + RAW_SIZE > SIZE )); then=0A      echo "The MDA=
 buffer has wrapped, $DISK can now be used for testing."=0A      vgchange -=
an $VG=0A      losetup -d $PV=0A      exit 0=0A    fi=0A=0Adone=0A=0Aecho "=
No buffer wrapping after $i cycles."=0Avgchange -an $VG=0Alosetup -d $PV=0A=
rm -f $DISK=0A=0A
--qtf7czvi6ufuc37r
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--qtf7czvi6ufuc37r--

