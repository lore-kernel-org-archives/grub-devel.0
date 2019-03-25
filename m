Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1h8QZU-00072C-55
	for mharc-grub-devel@gnu.org; Mon, 25 Mar 2019 10:27:28 -0400
Received: from eggs.gnu.org ([209.51.188.92]:42837)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8QZR-00070p-Qd
	for grub-devel@gnu.org; Mon, 25 Mar 2019 10:27:26 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1h8QZQ-0008Og-Pn
	for grub-devel@gnu.org; Mon, 25 Mar 2019 10:27:25 -0400
Received: from mail-ed1-x542.google.com ([2a00:1450:4864:20::542]:41101)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1h8QZQ-0008OM-HH
	for grub-devel@gnu.org; Mon, 25 Mar 2019 10:27:24 -0400
Received: by mail-ed1-x542.google.com with SMTP id a25so7702627edc.8
	for <grub-devel@gnu.org>; Mon, 25 Mar 2019 07:27:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=HIvdptg3qZpFKk7h9wKuQ6/eKh64Mp/Hk4kkY1axO84=;
	b=Jr7QbokNuIWa4NWYT6eLNlt5kpsRxNU7OzpHd9R3Q2FmmbWynSEQRhX6Jvehu9OIlY
	XzSP7aqxnNDImTSlppsrS4dM6uOgSavo/S6BfpZEhu94/CfYVYhAg4xa0tidwBwmQP7E
	Quizlef/Eao/+FDRLWAj6wLS71ZztB6IbtIAUING5lOnul1l86KvhoQZoJPQTGI7BNUQ
	2UzLAbliAhQ+C7j5SSXRT+0v5DFNQSw6d1qX0tU26KiMDxHzBDFc4vKg/dLpGrMk/nib
	32wqVA5WVM7OCWnHOzqIbfyw2JEmFqgrNv8xD+XR6ajVfpu4yc58mW0IHjn9N7L7Ypgy
	xunw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=HIvdptg3qZpFKk7h9wKuQ6/eKh64Mp/Hk4kkY1axO84=;
	b=FOnx9U4sisOgur2sBajo5NHCcrnK5eGbR0uMQarhALIaqzZk1NU4pr9lWPtOZP2wm7
	xTt1ExI5L7/I6bmqACzLolVBzuoKy3wpUqA3nZpU/ig0rf4bOT+N5YaRhE2JemfCLpE4
	XU2xthUkk2SvjMDQL+xAAPjw4n9ViXerKH8OKhBf1/ocpAJp2fxWo2Qvx3Cg2lQXKA/A
	I7uGyKagnOFJen4lTEERPvPVh8SgOz+1bDvf5MxKGbm+gwiAXrjAz7X3brsb6T3wYxM6
	xAB/AI6DFY2Si7cFO6YODda82qvw3xB0NvNl+v9cHgC8kKMNwwC3sa0bCmHtMTtxE1af
	ltRQ==
X-Gm-Message-State: APjAAAXLnhSjCMYYVFiBcv8uBopjfCiHHHSdoQaiHXUGNA7kAl+/IFXF
	eQ6p0PPp+LYuQqArMYUJB7IRTTPnjIObg9R1I9U=
X-Google-Smtp-Source: APXvYqz6xV+D0Q+IsrAEFrpVPx4azaka+0Ve+MXfVeqw0RutI+Aq3bcGH4QzkJbK2v6DDdypD4hYOtRmFC85fkmb0Cs=
X-Received: by 2002:a17:906:4c45:: with SMTP id
	d5mr14236288ejw.133.1553524042937; 
	Mon, 25 Mar 2019 07:27:22 -0700 (PDT)
MIME-Version: 1.0
References: <CAEaD8JO55icB32TdWNxLmV_fihNv-0Y2FegzH1jXqj=ksOV1mg@mail.gmail.com>
	<20190325120938.rxakz4poweik5mn3@tomti.i.net-space.pl>
In-Reply-To: <20190325120938.rxakz4poweik5mn3@tomti.i.net-space.pl>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 25 Mar 2019 15:27:11 +0100
Message-ID: <CAEaD8JODAo9b0kDRoAfreb9eM1bnGkBs-PRR49WpG5-6=bpmTQ@mail.gmail.com>
Subject: Re: [PATCH] efi/tpm.c: Add missing casts
To: Daniel Kiper <dkiper@net-space.pl>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:4864:20::542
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
X-List-Received-Date: Mon, 25 Mar 2019 14:27:26 -0000

On Mon, Mar 25, 2019 at 1:09 PM Daniel Kiper <dkiper@net-space.pl> wrote:
>
> On Fri, Mar 22, 2019 at 04:11:10PM +0100, Vladimir 'phcoder' Serbinenko wrote:
> > From 9443713c3d3403a21aac9b39de4bbd097a531dd4 Mon Sep 17 00:00:00 2001
> > From: Vladimir Serbinenko <phcoder@gmail.com>
> > Date: Fri, 22 Mar 2019 16:07:47 +0100
> > Subject: [PATCH 2/2] efi/tpm.c: Add missing casts
>
> Have you seen any warnings without this patch?
>
Yes, That we make either incompatible pointer type or integer from pointer.
> > ---
> >  grub-core/commands/efi/tpm.c | 4 ++--
> >  1 file changed, 2 insertions(+), 2 deletions(-)
> >
> > diff --git a/grub-core/commands/efi/tpm.c b/grub-core/commands/efi/tpm.c
> > index 7475fd87b..32909c192 100644
> > --- a/grub-core/commands/efi/tpm.c
> > +++ b/grub-core/commands/efi/tpm.c
> > @@ -245,7 +245,7 @@ grub_tpm1_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
> >    grub_memcpy (event->Event, description, event->EventSize);
> >
> >    algorithm = TCG_ALG_SHA;
> > -  status = efi_call_7 (tpm->log_extend_event, tpm, buf, (grub_uint64_t) size,
> > +  status = efi_call_7 (tpm->log_extend_event, tpm, (grub_addr_t) buf, (grub_uint64_t) size,
> >                      algorithm, event, &eventnum, &lastevent);
> >
> >    switch (status)
> > @@ -295,7 +295,7 @@ grub_tpm2_log_event (grub_efi_handle_t tpm_handle, unsigned char *buf,
> >      sizeof (*event) - sizeof (event->Event) + grub_strlen (description) + 1;
> >    grub_memcpy (event->Event, description, grub_strlen (description) + 1);
> >
> > -  status = efi_call_5 (tpm->hash_log_extend_event, tpm, 0, buf,
> > +  status = efi_call_5 (tpm->hash_log_extend_event, tpm, 0, (grub_addr_t) buf,
>
> Should not you use grub_efi_physical_address_t instead of grub_addr_t?
Nope. On 32-bit system we can cast the pointer only to 32-bit but
grub_efi_physical_address_t is 64-bit. Casting pointer directly to
64-bit create a warning. This way we have explicit cast to addr_t and
then implicit cat to efi_physical_address_t.
>
> Daniel



-- 
Regards
Vladimir 'phcoder' Serbinenko

