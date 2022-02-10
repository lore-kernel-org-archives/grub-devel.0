Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1nIApF-0006CO-3U
	for mharc-grub-devel@gnu.org; Thu, 10 Feb 2022 09:53:37 -0500
Received: from eggs.gnu.org ([209.51.188.92]:40866)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1nIApD-00068S-V2
 for grub-devel@gnu.org; Thu, 10 Feb 2022 09:53:36 -0500
Received: from dfw.source.kernel.org ([139.178.84.217]:50634)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <ardb@kernel.org>) id 1nIApB-00048c-Aj
 for grub-devel@gnu.org; Thu, 10 Feb 2022 09:53:35 -0500
Received: from smtp.kernel.org (relay.kernel.org [52.25.139.140])
 (using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
 (No client certificate requested)
 by dfw.source.kernel.org (Postfix) with ESMTPS id E978661B00
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 14:53:23 +0000 (UTC)
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 5CB11C36AE2
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 14:53:23 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=kernel.org;
 s=k20201202; t=1644504803;
 bh=5GIBFNlk5lA2p1VG/O2+i2Anh56C/KxkrydnSAGOUHM=;
 h=References:In-Reply-To:From:Date:Subject:To:Cc:From;
 b=bD+uR2r0oQP4GtmZ/Hj9MN+py2QeFg8Rx21+cdDkcJ4jEl8EK3F3e6oF1G2DRL+vF
 XebgiOfzb6Aj8gCSEcLOUqEtI4rDCFa9hLpFD3ad4ruUSoz//+Syf6T/ufO3DWcWwR
 2rLhwW/jHd8vTUDlEKebZMagZzCzPpBS1CyDTAypnABbnKTfFIpWj9fsAwNMC1Tuu6
 dtrBNLHhtQ/U7ELLvwLY8CeLqo4w3KS1wN4je7s8ChwQmH2rC8G0DGuSqSrSZnWAvf
 pRGJ0qIs/IzDO+U3VNdKw/TWfwN8cb9JEJf8uUZcFd63FvF+YrvKGGuN4fFMvPapCP
 kIbcFRb8FBJKQ==
Received: by mail-wm1-f49.google.com with SMTP id i19so2192069wmq.5
 for <grub-devel@gnu.org>; Thu, 10 Feb 2022 06:53:23 -0800 (PST)
X-Gm-Message-State: AOAM533rw82DMAykBtz813cPUdyDqOr5NnCxBMGL3A8z/b4Gzecb+zf7
 qvRG+ZzLgGfEHP9Gj5Yh0h5EUJngJf6M6lbiF78=
X-Google-Smtp-Source: ABdhPJw6eqE2w7NMqfQ5IApSDp/+CHnv8jnKabrpJcpyRl0L/4x5marazaih0CnRcpO44WshHv9GW5qDRXhXNeDldew=
X-Received: by 2002:a05:600c:a47:: with SMTP id
 c7mr2462466wmq.25.1644504801590; 
 Thu, 10 Feb 2022 06:53:21 -0800 (PST)
MIME-Version: 1.0
References: <20220208105615.97192-1-rmetrich@redhat.com>
 <2be34079-a56d-0e9b-b406-608fb63e77ac@csgraf.de>
 <38f96fe4-f846-e2d6-8b44-90444cab3e61@redhat.com>
 <c8b12f66-d997-ee7b-bac9-13da2ad1140b@csgraf.de>
In-Reply-To: <c8b12f66-d997-ee7b-bac9-13da2ad1140b@csgraf.de>
From: Ard Biesheuvel <ardb@kernel.org>
Date: Thu, 10 Feb 2022 15:53:10 +0100
X-Gmail-Original-Message-ID: <CAMj1kXETdA6q8SCWQfM5Nftc0vAfnENiyynBxAumgTS5ZofFMw@mail.gmail.com>
Message-ID: <CAMj1kXETdA6q8SCWQfM5Nftc0vAfnENiyynBxAumgTS5ZofFMw@mail.gmail.com>
Subject: Re: [PATCH v1] efi: make sure EFI disk controllers are connected when
 discovering devices
To: Alexander Graf <agraf@csgraf.de>
Cc: =?UTF-8?Q?Renaud_M=C3=A9trich?= <rmetrich@redhat.com>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Benjamin Herrenschmidt <benh@kernel.crashing.org>, 
 Leif Lindholm <leif@nuviainc.com>, Heinrich Schuchardt <xypron.glpk@gmx.de>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=139.178.84.217; envelope-from=ardb@kernel.org;
 helo=dfw.source.kernel.org
X-Spam_score_int: -70
X-Spam_score: -7.1
X-Spam_bar: -------
X-Spam_report: (-7.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 RCVD_IN_DNSWL_HI=-5, SPF_HELO_NONE=0.001, SPF_PASS=-0.001,
 T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Thu, 10 Feb 2022 14:53:36 -0000

Hello all,

Please don't top post. I am not going to rearrange the text below and
just reply to each chunk if it seems relevant.

On Thu, 10 Feb 2022 at 14:02, Alexander Graf <agraf@csgraf.de> wrote:
>
>
> On 09.02.22 18:20, Renaud M=C3=A9trich wrote:
> > Hi,
> >
> > I observed no slowdown at all with the new code.
> >

That might be because your system does not have 16 ethernet ports that
are all requesting a DHCP address once connected. This is one of the
reported issues that 'lazy' connect was intended to solve when related
changes were under discussion.

> > I was thinking of the same, i.e. trying to find the device and perform
> > a discovery if not found but there is some sort of caching mechanism
> > inside Grub regarding devices which prevents Grub from working at all
> > if the device list already have been initialized. So in the end, this
> > would require modifying the code too much.
> >
> > If you fear there is some impact on performances, then I may introduce
> > a compilation option instead and not ship the code by default.
>
>
> I don't think a compile time option is going to help too much - this is
> a real problem that will happen in the wild. And especially when you
> start looking at signed grub binaries, you want to make sure that the
> distribution provided grub binary contains all functionality you need.
>
> Let's ask some UEFI experts like Leif, Ard and Heinrich whether they can
> disregard my fear for slowdown when we go and connect all controllers on
> startup. Or if they have good ideas for alternatives.
>

In the vast majority of cases, GRUB is loaded from the same device
that it loads the kernel and/or initrd from, and it would make little
sense to blindly perform a connect all when it is rarely necessary.

I have never observed GRUB lacking block devices for all partitions,
but handling this in particular should not require a recursive
ConnectAll(), afaict. The partition driver consumes block I/O and/or
disk I/O protocols, and connecting all instances of those should make
any missing block devices appear without a ConnectAll() that cascades
through the entire system.

>
> >
> > Renaud.
> >
> > Le 2/9/22 =C3=A0 14:16, Alexander Graf a =C3=A9crit :
> >>
> >> On 08.02.22 11:56, Renaud M=C3=A9trich wrote:
> >>> When efi.quickboot is enabled on VMWare (which is the default for

What does this mean exactly? Are we talking about VMware's EFI port
that it executes in the guest? And is efi.quickboot the knob that
controls whether only the DevicePath in the Boot#### entry is
connected?

> >>> hardware release 16 and later), it may happen that not all EFI device=
s
> >>> are connected. Due to this, browsing the devices in make_devices() ju=
st
> >>> fails to find devices, in particular partitions for a given disk.

What does 'given disk' mean? I assume you don't know (or are able to
reconstruct) the EFI device path for this disk?

> >>> This typically happens when network booting, then trying to
> >>> chainload to
> >>> local disk (this is used in deployment tools such as Red Hat
> >>> Satellite).
> >>>
> >>> This patch makes sure all controllers are connected before enumeratin=
g
> >>> the disks. It blindly calls the EFI ConnectController function with
> >>> recursive option and just ignores the result, which is 0 (EFI_SUCCESS=
)
> >>> or 14 (EFI_NOT_FOUND) when the handle is not a controller.
> >>>

This by itself seems ok - EDK2's BmConnectAllDriversToAllControllers()
essentially does the same thing, although it also calls the Dispatch()
DXE service, but this seems unnecessary unless the connect is
discovering PCI devices that need their option ROMs dispatched, but
this is a corner case we should be able to ingore.

> >>> Signed-off-by: Renaud M=C3=A9trich <rmetrich@redhat.com>
> >>
> >>
> >> Isn't this going to slow down most normal boots?

Yes.

> Is there a way we
> >> can only try harder to find devices once the "fast path" is
> >> exhausted? This could be useful for other systems as well, where we
> >> could delay probing for floppy drives until such a point.
> >>

I'd strongly suggest to find a way to make this 'connect all' a
fallback. For instance, EDK2 [usually] does this before you enter the
UEFI menu or the shell, but not otherwise.

Note that EDK2 contains an implementation of the BootManagerPolicy
protocol, which aims to make this behavior configurable, but I don't
think it is in widespread use.

> >> I'm thinking of something akin to udev_settle. You typically search
> >> for devices by UUID. If you find the UUID, all is good. If you don't,
> >> invoke the "try to find additional devices" path.
> >>

Yes that sounds much better IMO.

> >>
> >> Alex
> >>
> >>
> >>> ---
> >>>   grub-core/disk/efi/efidisk.c | 10 ++++++++++
> >>>   grub-core/kern/efi/efi.c     | 13 +++++++++++++
> >>>   include/grub/efi/efi.h       |  5 +++++
> >>>   3 files changed, 28 insertions(+)
> >>>
> >>> diff --git a/grub-core/disk/efi/efidisk.c
> >>> b/grub-core/disk/efi/efidisk.c
> >>> index f077b5f55..0b16c3868 100644
> >>> --- a/grub-core/disk/efi/efidisk.c
> >>> +++ b/grub-core/disk/efi/efidisk.c
> >>> @@ -387,6 +387,16 @@ static void
> >>>   enumerate_disks (void)
> >>>   {
> >>>     struct grub_efidisk_data *devices;
> >>> +  unsigned i;
> >>> +  grub_efi_handle_t *handles;
> >>> +  grub_efi_uintn_t num_handles;
> >>> +
> >>> +  /* Prior to enumerating, make sure all EFI devices are connected *=
/
> >>> +
> >>> +  handles =3D grub_efi_locate_handle (GRUB_EFI_ALL_HANDLES,
> >>> +                    NULL, NULL, &num_handles);
> >>> +  for (i =3D 0; i < num_handles; i++)
> >>> +    (void) grub_efi_connect_controller(handles[i], NULL, NULL, 1);
> >>>       devices =3D make_devices ();
> >>>     if (! devices)
> >>> diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> >>> index 18858c327..bdfff3dd0 100644
> >>> --- a/grub-core/kern/efi/efi.c
> >>> +++ b/grub-core/kern/efi/efi.c
> >>> @@ -95,6 +95,19 @@ grub_efi_locate_handle
> >>> (grub_efi_locate_search_type_t search_type,
> >>>     return buffer;
> >>>   }
> >>>   +grub_efi_status_t
> >>> +grub_efi_connect_controller (grub_efi_handle_t controller_handle,
> >>> +                 grub_efi_handle_t *driver_image_handle,
> >>> +                 grub_efi_device_path_protocol_t
> >>> *remaining_device_path,
> >>> +                 grub_efi_boolean_t recursive)
> >>> +{
> >>> +  grub_efi_boot_services_t *b;
> >>> +
> >>> +  b =3D grub_efi_system_table->boot_services;
> >>> +  return efi_call_4 (b->connect_controller, controller_handle,
> >>> +             driver_image_handle, remaining_device_path, recursive);
> >>> +}
> >>> +
> >>>   void *
> >>>   grub_efi_open_protocol (grub_efi_handle_t handle,
> >>>               grub_efi_guid_t *protocol,
> >>> diff --git a/include/grub/efi/efi.h b/include/grub/efi/efi.h
> >>> index fc723962d..62dbd9788 100644
> >>> --- a/include/grub/efi/efi.h
> >>> +++ b/include/grub/efi/efi.h
> >>> @@ -32,6 +32,11 @@ EXPORT_FUNC(grub_efi_locate_handle)
> >>> (grub_efi_locate_search_type_t search_type,
> >>>                        grub_efi_guid_t *protocol,
> >>>                        void *search_key,
> >>>                        grub_efi_uintn_t *num_handles);
> >>> +grub_efi_status_t
> >>> +EXPORT_FUNC(grub_efi_connect_controller) (grub_efi_handle_t
> >>> controller_handle,
> >>> +                      grub_efi_handle_t *driver_image_handle,
> >>> +                      grub_efi_device_path_protocol_t
> >>> *remaining_device_path,
> >>> +                      grub_efi_boolean_t recursive);
> >>>   void *EXPORT_FUNC(grub_efi_open_protocol) (grub_efi_handle_t handle=
,
> >>>                          grub_efi_guid_t *protocol,
> >>>                          grub_efi_uint32_t attributes);
> >>
> >

