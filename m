Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aaquU-00051N-1S
	for mharc-grub-devel@gnu.org; Tue, 01 Mar 2016 15:28:46 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48869)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaquR-00050Z-4M
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:28:44 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaquQ-0007yn-6Q
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:28:43 -0500
Received: from mail-wm0-x235.google.com ([2a00:1450:400c:c09::235]:38174)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <leif.lindholm@linaro.org>) id 1aaquP-0007yi-V9
	for grub-devel@gnu.org; Tue, 01 Mar 2016 15:28:42 -0500
Received: by mail-wm0-x235.google.com with SMTP id l68so50113630wml.1
	for <grub-devel@gnu.org>; Tue, 01 Mar 2016 12:28:41 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=date:from:to:subject:message-id:references:mime-version
	:content-disposition:content-transfer-encoding:in-reply-to
	:user-agent; bh=CnUpVDIgW9r8wECcSwnw6KWYMEJPbjV5EOGfugBv6K0=;
	b=U5wdtwWbb4Qi3ciI6t5TJvZ0idHkyOJAf+I/7wMRSt42mIRY/ij6d5OSlk6EURmuRh
	CvspOdgGrgeMmLQ8JCyh8JuB9j8zlokUvjfawcIYtPRDJL//56R+1ugt/FzR6RUmNdDr
	AL/eoXNpbIzw3eYXZkNh6lKP7/XvIGs9Ni1Wk=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:date:from:to:subject:message-id:references
	:mime-version:content-disposition:content-transfer-encoding
	:in-reply-to:user-agent;
	bh=CnUpVDIgW9r8wECcSwnw6KWYMEJPbjV5EOGfugBv6K0=;
	b=YXpCtD72mKh6ZmxruJjpSf4qRqCAhHk6zv0P9A64ronsci9PWFlYIPt6PjAD2UBarS
	UnVQpNCqkmPJA2K3sA5ULa+0zbNq/ZM88+UPGibTYLwutdAZ7pI2V+mG0xV7FY+gPQXK
	687yM/OtiBJ8pJft1SZ9yy6ov5VqePkTgu/2JPkqTcGdDrTbdtBU2MqXbC1/7LChBp/L
	UO84Re7A30XOtPbaHxrVWdpcfSGHgBQNkrTEZ8ua4sDdPjia/98ZmlLuOqM0KfT2HEiY
	qNJug46eUrDtv94lwK67GFk1rZz3Yr2jWyQ4oD8LwgN5NDi1NPqFtMez9A7TdvO9UB7K
	xW8g==
X-Gm-Message-State: AD7BkJJINL9655EtpLoRcodMEN2grObbkMjGpc0a8sT4abephSHedWUcj+nOOFsOiyJjT8V+
X-Received: by 10.194.71.70 with SMTP id s6mr22133756wju.1.1456864121025;
	Tue, 01 Mar 2016 12:28:41 -0800 (PST)
Received: from bivouac.eciton.net (bivouac.eciton.net.
	[2a00:1098:0:86:1000:23:0:2]) by smtp.gmail.com with ESMTPSA id
	xx3sm32447826wjc.32.2016.03.01.12.28.40 for <grub-devel@gnu.org>
	(version=TLS1_2 cipher=ECDHE-RSA-AES128-GCM-SHA256 bits=128/128);
	Tue, 01 Mar 2016 12:28:40 -0800 (PST)
Date: Tue, 1 Mar 2016 20:28:38 +0000
From: Leif Lindholm <leif.lindholm@linaro.org>
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [RFC 1/3] efi: add configuration table search function
Message-ID: <20160301202838.GE2904@bivouac.eciton.net>
References: <1456854103-12095-1-git-send-email-leif.lindholm@linaro.org>
	<1456854103-12095-2-git-send-email-leif.lindholm@linaro.org>
	<56D5F6CD.7070403@gmail.com>
	<CAEaD8JMQt-ef+DwgXgRRGKUJT64FxaMV5jz_T41igksr+g0N7A@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <CAEaD8JMQt-ef+DwgXgRRGKUJT64FxaMV5jz_T41igksr+g0N7A@mail.gmail.com>
User-Agent: Mutt/1.5.23 (2014-03-12)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::235
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 01 Mar 2016 20:28:44 -0000

On Tue, Mar 01, 2016 at 08:13:50PM +0000, Vladimir 'phcoder' Serbinenko wrote:
> Le mar. 1 mars 2016 21:09, Andrei Borzenkov <arvidjaar@gmail.com> a écrit :
> 
> > 01.03.2016 20:41, Leif Lindholm пишет:
> > > Several places in the code iterates through the configuration tables
> > > presented by the system table.
> > > Add new function grub_efi_find_config_table to use for this instead.
> > > ---
> > >  grub-core/kern/efi/efi.c | 18 ++++++++++++++++++
> > >  include/grub/efi/efi.h   |  3 +++
> > >  2 files changed, 21 insertions(+)
> > >
> > > diff --git a/grub-core/kern/efi/efi.c b/grub-core/kern/efi/efi.c
> > > index caf9bcc..41686ee 100644
> > > --- a/grub-core/kern/efi/efi.c
> > > +++ b/grub-core/kern/efi/efi.c
> > > @@ -911,3 +911,21 @@ grub_efi_compare_device_paths (const
> > grub_efi_device_path_t *dp1,
> > >
> > >    return 0;
> > >  }
> > > +
> > > +/* Return pointer to vendor table identified by guid. */
> > > +void *
> > > +grub_efi_find_config_table (const grub_efi_guid_t *guid)
> > > +{
> > > +  grub_efi_uintn_t i;
> > > +
> > > +  for (i = 0; i < grub_efi_system_table->num_table_entries; i++)
> > > +    {
> > > +      grub_efi_configuration_table_t *table =
> > > +     &grub_efi_system_table->configuration_table[i];
> > > +
> > > +      if (! grub_memcmp (&table->vendor_guid, guid,
> > > +                      sizeof (grub_efi_packed_guid_t)))
> >
> > Either both types are exactly the same and one should be dropped or this
> > cannot be right. In view of recent discussion about structure member
> > alignments I am not sure why grub_efi_packed_guid_t is needed and the
> > code already was inconsistent in usage.
> >
> Types differ only in alignment, not in internal structure. We can guarantee
> alignment of structure that we allocated but not of some EFI pointer

Of course you can.
The UEFI specification explicitly states
"Unless otherwise specified, aligned on a 64-bit boundary."
which is double the natural alignment of the largest member
defined in this struct.

/
    Leif

