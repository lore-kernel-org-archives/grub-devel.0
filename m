Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1lIBCG-0002P1-Nj
	for mharc-grub-devel@gnu.org; Fri, 05 Mar 2021 09:12:52 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10]:36554)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1lIApr-0006LQ-0m
 for grub-devel@gnu.org; Fri, 05 Mar 2021 08:49:43 -0500
Received: from youngberry.canonical.com ([91.189.89.112]:41202)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_CBC_SHA1:128)
 (Exim 4.90_1) (envelope-from <dimitri.ledkov@canonical.com>)
 id 1lIApn-0004Sm-PA
 for grub-devel@gnu.org; Fri, 05 Mar 2021 08:49:42 -0500
Received: from mail-il1-f198.google.com ([209.85.166.198])
 by youngberry.canonical.com with esmtps
 (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128) (Exim 4.86_2)
 (envelope-from <dimitri.ledkov@canonical.com>) id 1lIApl-0004Ky-Ul
 for grub-devel@gnu.org; Fri, 05 Mar 2021 13:49:38 +0000
Received: by mail-il1-f198.google.com with SMTP id o7so1683944ilt.5
 for <grub-devel@gnu.org>; Fri, 05 Mar 2021 05:49:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=IJ9G5sCBeYQVkrJcQ86JvH6BxgBMaDFjFzblGbASZlc=;
 b=rMiMxBJGF/4fVUd2FFx7RbslsDHaJDQIN9YcXH0290xoqgu0iZywXSwbVg79218ftw
 OMP3UxEg0Zz2zDVzWX9fDJDUyfGiiuQxxZ+yY7cCFfVDqp4ashfAgr2Ze6akZv9mdR2L
 NKNMGURPEgGNuaNigjgln+21RWXMxIq+OltJgogasK8ssR2uPSYI6cdmcBCQcCuz/L18
 Eq9aM6WaNtSN0mS98LG8knwmBys5C49IeH6lumfKFHxS4NfQCKwE7Uq44YC0F/iI0KKg
 xZwmapab9hJFxmr248xVlvPJ8TZAS25aqMsxYPJm8zijD8Dd8PP41JayNwuJOXwIaeHU
 zXgQ==
X-Gm-Message-State: AOAM532gDAShrVhBThPnzq9eRVXRBk8IGD6hJRn8WC6RfGGBg8dvcvjy
 54icXzypryzsPkOPdmKahQEnid92pWJISbhPP2wMzM1AcmtZoLU9b8NKAcy1ne+p0Pn2kQQlEtO
 08Pps6eElm2xgjnDM48YCh8PJQcgDYkux7FiyFlm7ufOf
X-Received: by 2002:a05:6e02:1a0c:: with SMTP id
 s12mr9011254ild.177.1614952176898; 
 Fri, 05 Mar 2021 05:49:36 -0800 (PST)
X-Google-Smtp-Source: ABdhPJydiGa5mLezzydlq6uxD6ChTFAQjEDDkdJTgUueZliiPzaHKjBGW0/lC4dDahzEmlhMPzEeHwtgIJ14OkohWoY=
X-Received: by 2002:a05:6e02:1a0c:: with SMTP id
 s12mr9011205ild.177.1614952176155; 
 Fri, 05 Mar 2021 05:49:36 -0800 (PST)
MIME-Version: 1.0
References: <20210305121126.23928-1-mchang@suse.com>
 <CADWks+bYZCws0V3D_aXJ1YN+=xVS6OGdY+Xq4xvJ9-ERYGrxjw@mail.gmail.com>
 <20210305133430.GA30371@mercury>
In-Reply-To: <20210305133430.GA30371@mercury>
From: Dimitri John Ledkov <dimitri.ledkov@canonical.com>
Date: Fri, 5 Mar 2021 13:49:00 +0000
Message-ID: <CADWks+a17CDUrzzWaNR9mPAaLC=_-NTfTf1QekpH7fr_7QXKBg@mail.gmail.com>
Subject: Re: [PATCH] Add chainloaded image as shim's verifiable object
To: Michael Chang <mchang@suse.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
Received-SPF: none client-ip=91.189.89.112;
 envelope-from=dimitri.ledkov@canonical.com; helo=youngberry.canonical.com
X-Spam_score_int: -68
X-Spam_score: -6.9
X-Spam_bar: ------
X-Spam_report: (-6.9 / 5.0 requ) BAYES_00=-1.9, RCVD_IN_DNSWL_HI=-5,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_NONE=0.001,
 SPF_NONE=0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-Mailman-Approved-At: Fri, 05 Mar 2021 09:12:48 -0500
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
X-List-Received-Date: Fri, 05 Mar 2021 13:49:43 -0000

On Fri, Mar 5, 2021 at 1:34 PM Michael Chang <mchang@suse.com> wrote:
>
> On Fri, Mar 05, 2021 at 12:21:49PM +0000, Dimitri John Ledkov wrote:
> > This is not an oversight but intentional.
> >
> > Currently there is no chainloader support with SBAT as further
> > development is required to ensure policy is applied correctly. Once
> > SBAT support for chainloading is defined, it will be introduced.
>
> Hm. What I heard is that shim wouldn't enfore SBAT validation for the
> "indirect" image loaded by grub for now. So we should still able to
> boot, eg, kernel and other efi image loaded by grub which is still in
> lacking of SBAT support.
>

There is a difference between chainloading a new bootloader, or
booting a linux kernel.
When chainloading a different grub that is verified by the vendor-db
in shim, sbat should be enforced, if the current grub has sbat.
When chainloading windows bootmgr, which is signed by things in db,
sbat need not be enforced.

It is a delicate balance to strike, as otherwise one can do sbat
bypass via downgrading to older grub via chainload.

I would recommend to add windowsbootmgr efi entry, and then perform
`exit 1` such that this current shim+grub exit, and firmware goes to
load the next entry for windows. For `exit 1` support you need
https://github.com/rhboot/grub2/commit/ccce3d69ae3eacc7bdc70217304586bd7e74fe1e
too.

I understand that this is very suboptimal. I kind of wish grub2 could
generate and display EFI boot entries, and then let people select them
which would set it as BootNext and reset. Cause then one would truly
be able to jump to a specific boot menu entry from grub menu.

I also need chainloader support elsewhere, thus at the moment we are
not shipping 2.06rc1 and instead are shipping 2.04 with backports of
patches.


> > And yes it is intended to continue to allow "boot windows" as the menu
> > entry in grub.
>
> So what is recommended solution in the interim ? We just can't afford
> to release new grub version that cannot do the chainload ...
>
> Thanks,
> Michael
>
> >
> > On Fri, Mar 5, 2021 at 12:12 PM Michael Chang via Grub-devel
> > <grub-devel@gnu.org> wrote:
> > >
> > > While attempting to dual boot Microsoft Windows with efi chainloader, it
> > > failed with below error when secure boot was enabled.
> > >
> > > error ../../grub-core/kern/verifiers.c:119:verification requested but
> > > nobody cares: /EFI/Microsoft/Boot/bootmgfw.efi.
> > >
> > > It is a regression, as previously it worked without problem.
> > >
> > > It turns out chainloading image has been locked down introduced by
> > >
> > > 578c95298 kern: Add lockdown support
> > >
> > > However we should consider it as verifiable object to shim to allow
> > > booting in secure boot enabled mode. The chainloaded image could also
> > > have trusted signature signed by vendor with their pubkey cert in db.
> > > For that matters it's usage should not be locked down in secure boot,
> > > and instead use shim to validate it's signature before running it.
> > >
> > > Signed-off-by: Michael Chang <mchang@suse.com>
> > > ---
> > >  grub-core/kern/efi/sb.c   | 1 +
> > >  grub-core/kern/lockdown.c | 1 -
> > >  2 files changed, 1 insertion(+), 1 deletion(-)
> > >
> > > diff --git a/grub-core/kern/efi/sb.c b/grub-core/kern/efi/sb.c
> > > index 41dadcd14..96d237722 100644
> > > --- a/grub-core/kern/efi/sb.c
> > > +++ b/grub-core/kern/efi/sb.c
> > > @@ -129,6 +129,7 @@ shim_lock_verifier_init (grub_file_t io __attribute__ ((unused)),
> > >      case GRUB_FILE_TYPE_BSD_KERNEL:
> > >      case GRUB_FILE_TYPE_XNU_KERNEL:
> > >      case GRUB_FILE_TYPE_PLAN9_KERNEL:
> > > +    case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
> > >        *flags = GRUB_VERIFY_FLAGS_SINGLE_CHUNK;
> > >
> > >        /* Fall through. */
> > > diff --git a/grub-core/kern/lockdown.c b/grub-core/kern/lockdown.c
> > > index 0bc70fd42..e1fd1c1e2 100644
> > > --- a/grub-core/kern/lockdown.c
> > > +++ b/grub-core/kern/lockdown.c
> > > @@ -48,7 +48,6 @@ lockdown_verifier_init (grub_file_t io __attribute__ ((unused)),
> > >      case GRUB_FILE_TYPE_PXECHAINLOADER:
> > >      case GRUB_FILE_TYPE_PCCHAINLOADER:
> > >      case GRUB_FILE_TYPE_COREBOOT_CHAINLOADER:
> > > -    case GRUB_FILE_TYPE_EFI_CHAINLOADED_IMAGE:
> > >      case GRUB_FILE_TYPE_ACPI_TABLE:
> > >      case GRUB_FILE_TYPE_DEVICE_TREE_IMAGE:
> > >        *flags = GRUB_VERIFY_FLAGS_DEFER_AUTH;
> > > --
> > > 2.26.2
> > >
> > >
> > > _______________________________________________
> > > Grub-devel mailing list
> > > Grub-devel@gnu.org
> > > https://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >
> >
> > --
> > Regards,
> >
> > Dimitri.
> >
>


-- 
Regards,

Dimitri.

