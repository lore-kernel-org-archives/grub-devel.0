Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8Tpx-0007Pp-Rr
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 13:56:41 -0400
Received: from eggs.gnu.org ([209.51.188.92]:56491)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8Tpv-0007Kt-4A
	for grub-devel@gnu.org; Mon, 25 Mar 2019 13:56:40 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dkiper@net-space.pl>) id 1h8TmH-0006g6-PZ
	for grub-devel@gnu.org; Mon, 25 Mar 2019 13:52:54 -0400
Received: from dibed.net-space.pl ([84.10.22.86]:56795)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24)
	(Exim 4.71) (envelope-from <dkiper@net-space.pl>) id 1h8TmH-0006fm-EV
	for grub-devel@gnu.org; Mon, 25 Mar 2019 13:52:53 -0400
Received: from router-fw.i.net-space.pl ([192.168.52.1]:59598 "EHLO
	tomti.i.net-space.pl") by router-fw-old.i.net-space.pl with ESMTP
	id S1897190AbfCYRwv (ORCPT <rfc822;grub-devel@gnu.org>);
	Mon, 25 Mar 2019 18:52:51 +0100
X-Comment: RFC 2476 MSA function at dibed.net-space.pl logged sender identity
	as: dkiper
Date: Mon, 25 Mar 2019 18:52:49 +0100
From: Daniel Kiper <dkiper@net-space.pl>
To: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: [PATCH] efi/tpm.c: Add missing casts
Message-ID: <20190325175249.67ioeqbems24awee@tomti.i.net-space.pl>
References: <CAEaD8JO55icB32TdWNxLmV_fihNv-0Y2FegzH1jXqj=ksOV1mg@mail.gmail.com>
	<20190325120938.rxakz4poweik5mn3@tomti.i.net-space.pl>
	<CAEaD8JODAo9b0kDRoAfreb9eM1bnGkBs-PRR49WpG5-6=bpmTQ@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <CAEaD8JODAo9b0kDRoAfreb9eM1bnGkBs-PRR49WpG5-6=bpmTQ@mail.gmail.com>
User-Agent: NeoMutt/20170113 (1.7.2)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 84.10.22.86
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 25 Mar 2019 17:56:40 -0000

On Mon, Mar 25, 2019 at 03:27:11PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> On Mon, Mar 25, 2019 at 1:09 PM Daniel Kiper <dkiper@net-space.pl> wrote:
> >
> > On Fri, Mar 22, 2019 at 04:11:10PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > > From 9443713c3d3403a21aac9b39de4bbd097a531dd4 Mon Sep 17 00:00:00 2001
> > > From: Vladimir Serbinenko <phcoder@gmail.com>
> > > Date: Fri, 22 Mar 2019 16:07:47 +0100
> > > Subject: [PATCH 2/2] efi/tpm.c: Add missing casts
> >
> > Have you seen any warnings without this patch?
> >
> Yes, That we make either incompatible pointer type or integer from pointer.

Please say it in the commit message.

> > > ---
> > >  grub-core/commands/efi/tpm.c | 4 ++--
> > >  1 file changed, 2 insertions(+), 2 deletions(-)
> > >
> > > diff --git a/grub-core/commands/efi/tpm.c b/grub-core/commands/efi/tpm.c
> > > index 7475fd87b..32909c192 100644
> > > --- a/grub-core/commands/efi/tpm.c
> > > +++ b/grub-core/commands/efi/tpm.c
> > > @@ -245,7 +245,7 @@ grub_tpm1_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
> > >    grub_memcpy (event->Event, description, event->EventSize);
> > >
> > >    algorithm = TCG_ALG_SHA;
> > > -  status = efi_call_7 (tpm->log_extend_event, tpm, buf, (grub_uint64_t) size,
> > > +  status = efi_call_7 (tpm->log_extend_event, tpm, (grub_addr_t) buf, (grub_uint64_t) size,
> > >                      algorithm, event, &eventnum, &lastevent);
> > >
> > >    switch (status)
> > > @@ -295,7 +295,7 @@ grub_tpm2_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
> > >      sizeof (*event) - sizeof (event->Event) + grub_strlen (description) + 1;
> > >    grub_memcpy (event->Event, description, grub_strlen (description) + 1);
> > >
> > > -  status = efi_call_5 (tpm->hash_log_extend_event, tpm, 0, buf,
> > > +  status = efi_call_5 (tpm->hash_log_extend_event, tpm, 0, (grub_addr_t) buf,
> >
> > Should not you use grub_efi_physical_address_t instead of grub_addr_t?
> Nope. On 32-bit system we can cast the pointer only to 32-bit but
> grub_efi_physical_address_t is 64-bit. Casting pointer directly to
> 64-bit create a warning. This way we have explicit cast to addr_t and
> then implicit cat to efi_physical_address_t.

OK, if you add why to the commit message then you can add
  Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>

Daniel

