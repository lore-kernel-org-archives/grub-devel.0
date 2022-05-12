Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1npDYt-0000fQ-3D
	for mharc-grub-devel@gnu.org; Thu, 12 May 2022 14:29:20 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:51102)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npDYq-0000e3-FA
 for grub-devel@gnu.org; Thu, 12 May 2022 14:29:17 -0400
Received: from mail-vk1-xa30.google.com ([2607:f8b0:4864:20::a30]:39704)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <development@efficientek.com>)
 id 1npDYn-000743-9w
 for grub-devel@gnu.org; Thu, 12 May 2022 14:29:15 -0400
Received: by mail-vk1-xa30.google.com with SMTP id s68so3103928vke.6
 for <grub-devel@gnu.org>; Thu, 12 May 2022 11:29:12 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=efficientek-com.20210112.gappssmtp.com; s=20210112;
 h=date:from:to:cc:subject:message-id:in-reply-to:references:reply-to
 :mime-version:content-transfer-encoding;
 bh=sHwO9I20d7fZCJ+MRqu5wMfVjDhBkkN0C6DQylSsoHU=;
 b=Xi4mq1k5CtE59+WtQW7eQdWQN5npGUKQHg7x0lUxkWjM1IMgdCcif08nNEVzUdnqHn
 b/RxuScFhunsKUfAfT6NviBfXRzu4ULOWM3PKOatI3gdU16l8O6gbDZ/Q+jgfWP+6PWo
 UqPnHkjjDA1Ju+G15BmzP+Vcrp8S1hIpuuDOhmjwG1DHePb8UolQ/QOgsV4W6zzvIvPQ
 80YM0VYj/wPUvpX6tIlPxcb5SrWBXCiYOgUDdcl24J+5ocJ1ZTdmAvO8xVWk5E46d7Yi
 n94K5gtKyXwkPd4HYPvaLIQ6mG0+amL/+ay1Bk+VRdA3X+JZDI2wv66EApg+6nRKfz79
 AffA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=x-gm-message-state:date:from:to:cc:subject:message-id:in-reply-to
 :references:reply-to:mime-version:content-transfer-encoding;
 bh=sHwO9I20d7fZCJ+MRqu5wMfVjDhBkkN0C6DQylSsoHU=;
 b=QXXnPSJBOzrsH/fERG2VsHqVjOhZHe7J8DEVjJi96g+qHQ2IaMmQVGxGSde74qx7SM
 Rei8hEovc5pqeCUbe8bV5BR43uECoF6h3ckRflTp+V1IFdAzAGYO9Iao+zB9oCtH7W6q
 T9N0dcHasLk2kQM2LOEArnFlfZygAQu831p6Y2zoS3KLV+Ky7uypd172k4NptcexASYY
 +35iYApxWDQ03kMIhXPDh030QqD2MFluEFeh6NJdNFEBLrd04NS2cbRjzMUsbPQExJ3H
 mSypvief194japxiYnKAcn9J1bDDpcee/lpp7cf4gk8nVKLEDjOLle2sa3+pORTIBeG/
 Sr3A==
X-Gm-Message-State: AOAM532Ba3vip3n0x6YSpz1l6euv1S16NNZUj6CoZ4iEC5vRfHJPk0WB
 w2hsiZPk5R9XoaLGRflrWY7gP8VT4Uiwv/GJ
X-Google-Smtp-Source: ABdhPJzkzF5hcKjAkYWHMaE+t9m37YLoBLzs+BxWvuXWsCdaHtt8Aa2GgoW+I8XxeRjSkuXwjMeiXA==
X-Received: by 2002:a1f:a201:0:b0:351:ddd7:1564 with SMTP id
 l1-20020a1fa201000000b00351ddd71564mr929211vke.34.1652380151705; 
 Thu, 12 May 2022 11:29:11 -0700 (PDT)
Received: from crass-HP-ZBook-15-G2 ([37.218.244.249])
 by smtp.gmail.com with ESMTPSA id
 8-20020a1f0208000000b0034e6f1fd06esm6685vkc.56.2022.05.12.11.29.10
 (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
 Thu, 12 May 2022 11:29:11 -0700 (PDT)
Date: Thu, 12 May 2022 13:29:04 -0500
From: Glenn Washburn <development@efficientek.com>
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: The development of GNU GRUB <grub-devel@gnu.org>, Gerd Hoffmann
 <kraxel@redhat.com>, Daniel Kiper <dkiper@net-space.pl>
Subject: Re: [PATCH 1/2] efi: Add efitextmode command for getting/setting
 the text mode resolution
Message-ID: <20220512132904.455ad02f@crass-HP-ZBook-15-G2>
In-Reply-To: <8c89240a-29d5-10f4-6b9c-0707c17dc0d4@molgen.mpg.de>
References: <cover.1652324591.git.development@efficientek.com>
 <5a8f63684863512d4604cf70fd8e846eae2b1e9b.1652324591.git.development@efficientek.com>
 <8c89240a-29d5-10f4-6b9c-0707c17dc0d4@molgen.mpg.de>
Reply-To: development@efficientek.com
X-Mailer: Claws Mail 3.18.0 (GTK+ 2.24.33; x86_64-pc-linux-gnu)
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
Received-SPF: pass client-ip=2607:f8b0:4864:20::a30;
 envelope-from=development@efficientek.com; helo=mail-vk1-xa30.google.com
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
X-List-Received-Date: Thu, 12 May 2022 18:29:18 -0000

Hi Paul,

On Thu, 12 May 2022 08:10:56 +0200
Paul Menzel <pmenzel@molgen.mpg.de> wrote:

> Dear Glenn,
>=20
>=20
> Thank you for the patch.
>=20
> Am 12.05.22 um 05:07 schrieb Glenn Washburn:
> > This command is meant to behave similarly to the 'mode' command of the =
EFI
> > Shell application. One difference is that to set the mode the mode numb=
er
> > is given, not the rows and columns of the desired mode. Also supported =
are
> > the arguments "min" and "max", which set the mode to the minimum and
> > maximum mode respectively as calculated by the columns * rows of that m=
ode.
>=20
> Did you test this also with QEMU and OVMF?

Yes, although with QEMU with -nographic and the output going through
serial, though not using GRUB's serial terminal. So its still using the
efi console. Is there a reason you're asking? Something not working as
expected?

Glenn

>=20
>=20
> Kind regards,
>=20
> Paul
>=20
>=20
> > Signed-off-by: Glenn Washburn <development@efficientek.com>
> > ---
> >   grub-core/Makefile.core.def          |   6 ++
> >   grub-core/commands/efi/efitextmode.c | 118 +++++++++++++++++++++++++++
> >   2 files changed, 124 insertions(+)
> >   create mode 100644 grub-core/commands/efi/efitextmode.c
> >=20
> > diff --git a/grub-core/Makefile.core.def b/grub-core/Makefile.core.def
> > index 726f51be7..b22e48f0f 100644
> > --- a/grub-core/Makefile.core.def
> > +++ b/grub-core/Makefile.core.def
> > @@ -813,6 +813,12 @@ module =3D {
> >     enable =3D efi;
> >   };
> >  =20
> > +module =3D {
> > +  name =3D efitextmode;
> > +  efi =3D commands/efi/efitextmode.c;
> > +  enable =3D efi;
> > +};
> > +
> >   module =3D {
> >     name =3D blocklist;
> >     common =3D commands/blocklist.c;
> > diff --git a/grub-core/commands/efi/efitextmode.c b/grub-core/commands/=
efi/efitextmode.c
> > new file mode 100644
> > index 000000000..fb72aa6f3
> > --- /dev/null
> > +++ b/grub-core/commands/efi/efitextmode.c
> > @@ -0,0 +1,118 @@
> > +/* efitextmode.c - command to get/set text mode resolution */
> > +/*
> > + *  GRUB  --  GRand Unified Bootloader
> > + *  Copyright (C) 2003,2005,2006,2007,2009  Free Software Foundation, =
Inc.
> > + *
> > + *  GRUB is free software: you can redistribute it and/or modify
> > + *  it under the terms of the GNU General Public License as published =
by
> > + *  the Free Software Foundation, either version 3 of the License, or
> > + *  (at your option) any later version.
> > + *
> > + *  GRUB is distributed in the hope that it will be useful,
> > + *  but WITHOUT ANY WARRANTY; without even the implied warranty of
> > + *  MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
> > + *  GNU General Public License for more details.
> > + *
> > + *  You should have received a copy of the GNU General Public License
> > + *  along with GRUB.  If not, see <http://www.gnu.org/licenses/>.
> > + */
> > +
> > +#include <grub/dl.h>
> > +#include <grub/misc.h>
> > +#include <grub/mm.h>
> > +#include <grub/command.h>
> > +#include <grub/i18n.h>
> > +#include <grub/efi/efi.h>
> > +#include <grub/efi/api.h>
> > +
> > +GRUB_MOD_LICENSE ("GPLv3+");
> > +
> > +static grub_err_t
> > +grub_cmd_efitextmode (grub_command_t cmd __attribute__ ((unused)),
> > +		      int argc, char **args)
> > +{
> > +  grub_efi_simple_text_output_interface_t *o;
> > +  unsigned long mode;
> > +  const char *p =3D NULL;
> > +  grub_efi_status_t status;
> > +  grub_efi_uintn_t columns, rows;
> > +  grub_efi_int32_t i;
> > +
> > +  if (argc > 1)
> > +    return grub_error (GRUB_ERR_BAD_ARGUMENT, N_("at most one argument=
 expected"));
> > +
> > +  o =3D grub_efi_system_table->con_out;
> > +
> > +  if (argc =3D=3D 1)
> > +    {
> > +      if (grub_strcmp (args[0], "min") =3D=3D 0)
> > +	mode =3D 0;
> > +      else if (grub_strcmp (args[0], "max") =3D=3D 0)
> > +	mode =3D o->mode->max_mode - 1;
> > +      else
> > +	{
> > +	  mode =3D grub_strtoul (args[0], &p, 0);
> > +
> > +	  if (grub_errno !=3D GRUB_ERR_NONE)
> > +	    return grub_errno;
> > +
> > +	  if (*args[0] =3D=3D '\0' || *p !=3D '\0')
> > +	    return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +			       N_("non-numeric or invalid mode `%s'"),
> > +			       args[0]);
> > +	}
> > +
> > +      if (mode < (unsigned long) o->mode->max_mode)
> > +	{
> > +	  if (mode !=3D (unsigned long) o->mode->mode)
> > +	    {
> > +	      status =3D efi_call_2 (o->set_mode, o, (grub_efi_int32_t) mode);
> > +	      if (status =3D=3D GRUB_EFI_SUCCESS)
> > +		;
> > +	      else if (status =3D=3D GRUB_EFI_DEVICE_ERROR)
> > +		return grub_error (GRUB_ERR_BAD_DEVICE,
> > +				   N_("device error: could not set requested"
> > +				      " mode"));
> > +	      else if (status =3D=3D GRUB_EFI_UNSUPPORTED)
> > +		return grub_error (GRUB_ERR_OUT_OF_RANGE,
> > +				   N_("invalid mode: number not valid"));
> > +	      else
> > +		return grub_error (GRUB_ERR_BAD_OS,
> > +				   N_("unexpected EFI error number: `%u'"),
> > +				   (unsigned) status);
> > +	    }
> > +	}
> > +      else
> > +	return grub_error (GRUB_ERR_BAD_ARGUMENT,
> > +			   N_("invalid mode: `%lu' is greater than maximum"
> > +			      " mode `%lu'"),
> > +			   mode, (unsigned long) o->mode->max_mode);
> > +    }
> > +
> > +  if (argc =3D=3D 0)
> > +    {
> > +      grub_printf_ (N_("Available modes for console output device.\n")=
);
> > +
> > +      for (i=3D0; i < o->mode->max_mode; i++)
> > +	if (GRUB_EFI_SUCCESS =3D=3D efi_call_4 (o->query_mode, o, i,
> > +					    &columns, &rows))
> > +	  grub_printf_ (N_(" [%lu]  Col %5u Row %5u %c\n"),
> > +			(unsigned long) i, (unsigned) columns, (unsigned) rows,
> > +			(i =3D=3D o->mode->mode) ? '*' : ' ');
> > +    }
> > +
> > +  return GRUB_ERR_NONE;
> > +}
> > +
> > +static grub_command_t cmd;
> > +=0C
> > +GRUB_MOD_INIT(cmp)
> > +{
> > +  cmd =3D grub_register_command ("efitextmode", grub_cmd_efitextmode,
> > +			       N_("[min|max|mode_num]"), N_("Get or set EFI text mode."));
> > +}
> > +
> > +GRUB_MOD_FINI(cmp)
> > +{
> > +  grub_unregister_command (cmd);
> > +}

