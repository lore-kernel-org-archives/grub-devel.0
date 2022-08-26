Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oRdfV-0003Dz-AC
	for mharc-grub-devel@gnu.org; Fri, 26 Aug 2022 14:02:57 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:39438)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRdfU-0003Dp-0e
 for grub-devel@gnu.org; Fri, 26 Aug 2022 14:02:56 -0400
Received: from mail-qt1-x829.google.com ([2607:f8b0:4864:20::829]:47035)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1oRdfR-0000QU-Dd
 for grub-devel@gnu.org; Fri, 26 Aug 2022 14:02:55 -0400
Received: by mail-qt1-x829.google.com with SMTP id cr9so1813410qtb.13
 for <grub-devel@gnu.org>; Fri, 26 Aug 2022 11:02:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:from:to:cc;
 bh=AtbEMk7pOep/7O+TnZojU6NEHCtQldgRm0JejJuKDUw=;
 b=VchRqo7NGsNk+OH4iYy/UvfP15ma1vGKqxytCajXY+HgSntrpHJWQJYD5pHPO9AtiK
 P8/NKa+GcMdSOrEgcfuKWVYJKOHnwTaNHo0IvWjDhjevyZ07gq7uDEV9YPiEne6sDQ7y
 a+CH3m+J6ByWm/ehRqMZq7xHd3Rg3x4o/QMpR0zMoMrHaleuGzgitLYPrlQpU82x7a7H
 r5/ACM6JW+7p+4VdipUYfTpSksOwtKMtYuS2ZV26ajj+mZYSTDYjjwz343vrfKzDBSsv
 ZnGWfyuHYdlFwtIrqok/ybbLM46Ovpn4mjV5Io5XCEVxZAVq7PKLCu8pLJKOlxAxSO5h
 jZnQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=content-transfer-encoding:mime-version:reply-to:references
 :in-reply-to:message-id:subject:cc:to:from:date:x-gm-message-state
 :from:to:cc;
 bh=AtbEMk7pOep/7O+TnZojU6NEHCtQldgRm0JejJuKDUw=;
 b=rrGj6mtaXTmZ6/wp8p0ksZ3TyHdP5Zb9+jYSb9tDpy93FCibjRSzmuYD9kzg1b2slq
 aPvzbzzhsMgpvmKfSOHSFkQfUJUl3QflXawwUoC/ro7mYnOr9BpPMpIHTm1A4EuBkV42
 5uNPQypi76BblOJfw81Ao5rOthxZ9hm7t6+RWQMZ435frmm1wj5VQ9KXFCxRbjg7qamE
 TO1eMgezqZSFgJN+3efBD/v50fCOUruwjVkqdpw6sgF8ihJVbnyMSk6DMMW47eEzamVb
 XbE/Byu1Cya3Qtu/usc29t3G5TbfjYpTkQrjDAeIkYomRK7pjQvtgONfnserhMu4DcBs
 2i3w==
X-Gm-Message-State: ACgBeo1BxOb0hsqZgabOTGfETnSvxkzVsl3H6hl/4XrlspNN0V4pFBji
 Cvw5EtpA2RR4LjVUulkrAAFukQ==
X-Google-Smtp-Source: AA6agR7MxGsLt39cmLIQTxKz+aGV3ZbH41UjwNBeDljYVP2gPJvOkx9f6kJR4MF/O8Q1gdeZFcCkcA==
X-Received: by 2002:a05:622a:206:b0:344:a554:e555 with SMTP id
 b6-20020a05622a020600b00344a554e555mr780621qtx.187.1661536971790; 
 Fri, 26 Aug 2022 11:02:51 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 az11-20020a05620a170b00b006bbd0ae9c05sm166926qkb.130.2022.08.26.11.02.51
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Fri, 26 Aug 2022 11:02:51 -0700 (PDT)
Date: Fri, 26 Aug 2022 13:02:47 -0500
From: Glenn Washburn <development@efficientek.com>
To: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Daniel Kiper
 <dkiper@net-space.pl>, Ard Biesheuvel <ardb@kernel.org>
Subject: Re: [PATCH 1/2] efi/chainloader: Do not require a valid $root when
 chainloading
Message-ID: <20220826130247.27637738@crass-HP-ZBook-15-G2>
In-Reply-To: <CADWks+aujGdbU5BqYthLoNmjFDPqE-YwZsQkqHD_SiSusaD9NQ@mail.gmail.com>
References: <cover.1661487848.git.development@efficientek.com>
 <eed74ee4b128b11d8b2b75c992f2efa0f2d6c3b0.1661487848.git.development@efficientek.com>
 <CADWks+aujGdbU5BqYthLoNmjFDPqE-YwZsQkqHD_SiSusaD9NQ@mail.gmail.com>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 4.1.0 (GTK 3.24.34; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=US-ASCII
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::829;
 envelope-from=development@efficientek.com; helo=mail-qt1-x829.google.com
X-Spam_score_int: -18
X-Spam_score: -1.9
X-Spam_bar: -
X-Spam_report: (-1.9 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 26 Aug 2022 18:02:56 -0000

On Fri, 26 Aug 2022 10:12:18 +0100
Dimitri John Ledkov <dimitri.ledkov@canonical.com> wrote:

> Hi,
>=20
> This is interesting. I had to work around this same issue in loopback
> to allow chainloading from loopback devices see
> https://github.com/rhboot/grub2/commit/0e5cb733f3cb227293ea58397ea1089151=
9095f0

Hmm, now that I think about this more, the current code is in some way
more general. For instance, here's how you can get around your loopback
issue. Suppose you have a loopback device, (d), backed by a file,
(hd0,1)/fat.img, with an efi application at /efi/app.efi and you want to
chainload that. To achieve the same thing as your patch, but with
current code you would do:

  root=3D(hd0,1)
  chainloader (d)/efi/app.efi

So the current code allows settings the device_handle independently of
where the chainloaded file is residing. Its annoying for me when my
root is a memdisk, which forces me to change root. I'm guessing you
have your root set to the loopback device, which is what caused you
headaches. My question for the EFI gurus or anyone who might have
experience with the expectation of other EFI apps is: How are EFI
apps in the wild known to use the device_handle of their loaded image?
Are there any that do bad things when it is NULL? And if so, do we
really care about them? And how might apps do something undesirable if
passed a device_handle not associated with where they were actually
loaded from? As I'm seeing it, the device_handle is meant to be
basically like a handle to CWD.

So now I'm thinking that perhaps a better way to do this to preserve
functionality with existing code is to add a "-d" option to chainloader
that where the device_handle can be passed implicitly. The new way to
do the above would be like this:

  chainloader -d (hd0,1) (d)/efi/app.efi

The default behavior should be what the end user most likely would
want. So I'm thinking that not providing a -d would try to get the
device handle from the chainloaded file. If that fails use root, and if
that fails provide a NULL device_handle. Or should we not do fallbacks
and just have NULL device_handle if getting a device path for the file
fails?

=46rom my perspective as a user (before understanding the issue more), it
didn't make sense that I should have to set root to chainload a file on
a device, partition, and filesystem that the firmware natively
understood. So I don't think chainloader should have this behavior to
avoid confusion (though thankfully there is an error message that clued
me in to how to resolve the issue).

Glenn

>=20
> On Fri, 26 Aug 2022 at 05:34, Glenn Washburn
> <development@efficientek.com> wrote:
> >
> > The EFI chainloader checks that a device path can be created for the $r=
oot
> > device before allowing chainloading to a given file. This is probably to
> > ensure that the given file can be accessed and loaded by the firmware.
> > However, since GRUB is loading the image itself, the firmware need not
> > be able to access the file location of the image. So remove this check.
> >
> > Also, this fixes an issue where chainloading an image file on a location
> > that is accessible by the firmware, eg. (hd0,1)/efi/boot.efi, would
> > fail when root is a location inaccessible by the firmware, eg. memdisk.
> >
> > Use GRUB_EFI_BYTES_TO_PAGES() instead of donig the calculation explicit=
ly.
> >
> > Add comment noting the section where the load options for the chainload=
ed
> > EFI application is constructed.
> >
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >  grub-core/loader/efi/chainloader.c | 31 +++++++++++-------------------
> >  1 file changed, 11 insertions(+), 20 deletions(-)
> >
> > diff --git a/grub-core/loader/efi/chainloader.c b/grub-core/loader/efi/=
chainloader.c
> > index 7557eb269b..5aac3c59fd 100644
> > --- a/grub-core/loader/efi/chainloader.c
> > +++ b/grub-core/loader/efi/chainloader.c
> > @@ -32,6 +32,7 @@
> >  #include <grub/efi/api.h>
> >  #include <grub/efi/efi.h>
> >  #include <grub/efi/disk.h>
> > +#include <grub/efi/memory.h>
> >  #include <grub/command.h>
> >  #include <grub/i18n.h>
> >  #include <grub/net.h>
> > @@ -239,11 +240,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribu=
te__ ((unused)),
> >    if (! file)
> >      goto fail;
> >
> > -  /* Get the root device's device path.  */
> > -  dev =3D grub_device_open (0);
> > -  if (! dev)
> > -    goto fail;
> > -
> > +  dev =3D file->device;
> >    if (dev->disk)
> >      dev_handle =3D grub_efidisk_get_device_handle (dev->disk);
> >    else if (dev->net && dev->net->server)
> > @@ -267,18 +264,15 @@ grub_cmd_chainloader (grub_command_t cmd __attrib=
ute__ ((unused)),
> >    if (dev_handle)
> >      dp =3D grub_efi_get_device_path (dev_handle);
> >
> > -  if (! dp)
> > +  if (dp !=3D NULL)
> >      {
> > -      grub_error (GRUB_ERR_BAD_DEVICE, "not a valid root device");
> > -      goto fail;
> > -    }
> > -
> > -  file_path =3D make_file_path (dp, filename);
> > -  if (! file_path)
> > -    goto fail;
> > +      file_path =3D make_file_path (dp, filename);
> > +      if (file_path =3D=3D NULL)
> > +       goto fail;
> >
> > -  grub_printf ("file path: ");
> > -  grub_efi_print_device_path (file_path);
> > +      grub_printf ("file path: ");
> > +      grub_efi_print_device_path (file_path);
> > +    }
> >
> >    size =3D grub_file_size (file);
> >    if (!size)
> > @@ -287,7 +281,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribut=
e__ ((unused)),
> >                   filename);
> >        goto fail;
> >      }
> > -  pages =3D (((grub_efi_uintn_t) size + ((1 << 12) - 1)) >> 12);
> > +  pages =3D (grub_efi_uintn_t) GRUB_EFI_BYTES_TO_PAGES (size);
> >
> >    status =3D efi_call_4 (b->allocate_pages, GRUB_EFI_ALLOCATE_ANY_PAGE=
S,
> >                               GRUB_EFI_LOADER_CODE,
> > @@ -370,6 +364,7 @@ grub_cmd_chainloader (grub_command_t cmd __attribut=
e__ ((unused)),
> >      }
> >    loaded_image->device_handle =3D dev_handle;
> >
> > +  /* Build load options with arguments from chainloader command line. =
*/
> >    if (argc > 1)
> >      {
> >        int i, len;
> > @@ -400,7 +395,6 @@ grub_cmd_chainloader (grub_command_t cmd __attribut=
e__ ((unused)),
> >      }
> >
> >    grub_file_close (file);
> > -  grub_device_close (dev);
> >
> >    /* We're finished with the source image buffer and file path now. */
> >    efi_call_2 (b->free_pages, address, pages);
> > @@ -411,9 +405,6 @@ grub_cmd_chainloader (grub_command_t cmd __attribut=
e__ ((unused)),
> >
> >   fail:
> >
> > -  if (dev)
> > -    grub_device_close (dev);
> > -
> >    if (file)
> >      grub_file_close (file);
> >
> > --
> > 2.34.1
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>=20
>=20
>=20

