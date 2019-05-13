Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQ9XP-00010G-Th
	for mharc-grub-devel@gnu.org; Mon, 13 May 2019 07:54:35 -0400
Received: from eggs.gnu.org ([209.51.188.92]:39106)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jacob.kroon@gmail.com>) id 1hQ9XO-0000yH-9e
	for grub-devel@gnu.org; Mon, 13 May 2019 07:54:35 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jacob.kroon@gmail.com>) id 1hQ9IJ-0007PV-2y
	for grub-devel@gnu.org; Mon, 13 May 2019 07:39:00 -0400
Received: from mail-io1-xd44.google.com ([2607:f8b0:4864:20::d44]:45113)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jacob.kroon@gmail.com>)
	id 1hQ9II-0007M1-Qp
	for grub-devel@gnu.org; Mon, 13 May 2019 07:38:59 -0400
Received: by mail-io1-xd44.google.com with SMTP id b3so9692073iob.12
	for <grub-devel@gnu.org>; Mon, 13 May 2019 04:38:57 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc:content-transfer-encoding;
	bh=QH2ZDLYH0eby34FFiU0v/SY0lIlsabE5PZ5rRCRNCSM=;
	b=aHCLtonWC5mtCpTmLMEcM4vYDC2IW/NxRnKgr1Rgacy+H+wTLES7bTdOst/MOHvhDt
	WpydTKl5tBvTpzvuHQQsvVHuhnSUC4Q1vD0Z419SYvO4BGHdOnID6gjqeBGapf++1ZLW
	qA6Z4g9uI1kMonBPjsHH0VhgGPKKdH8UJUloliaIlXJYwUG2rDew91YThwYCzD5I2/0A
	v4xercPsvSY+QmRTzhOvzi2erN9b87KNK6Pnt27MaZ2C18CQ6KIi4vXgLeTgfy4ypd/s
	87vb1r6PB0gKRwDWDihSLbvBz27hTc1cKMfU8vzBf3NCkjdOW7tzDyCeI2Cu/yZE5dOL
	hc5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc:content-transfer-encoding;
	bh=QH2ZDLYH0eby34FFiU0v/SY0lIlsabE5PZ5rRCRNCSM=;
	b=PyMiBTlW7BPZL1/4W8XDoP3qK9Bd/oPLt9smjpnXp3/Y+fDc23U6fq2dUn/8YB9ps2
	jDiPIlGWTxzgfK5K4QxpRgBwlpKcbHQZ1ACmaNvKq6Ou/epopoZtNL8Agkn4Br8zeLFB
	E9YWjkOE/NnhjGhbo6RQkZz/Wqm39JvhOfT0yNyKYKdobe2Ad8GMijTTQ8nuaTUJGrCd
	OZjdPdTvUmiOA9AuCwmAMAfrKwtafIV10NDY6KgopoODvBuuzftZuzkFSL6hd1sLfwL8
	JjQoc3qDMwOsVxU5HnT93zMAU0hBn7DTu4sf4JrAYYwmRWe5JwJsIyVcxtH4zJYx3CF1
	a5Cw==
X-Gm-Message-State: APjAAAXGwlMBKd9Q+QW8CPlfgyNjs2RLWtINAvXmtvzAPFEsvHAPzJUN
	J7PdjoJT2lgSBCeQXnMvn4t1gaDw+nc9n8W1Bd8=
X-Google-Smtp-Source: APXvYqzbkd85pk2IC3ErM8pzc/OZn/3x/RF5bvi2FpfQsBWQ2V/U9IRQrUd8KoHK1eMq/iwEpsqrbWMNYJpbFb7mYnA=
X-Received: by 2002:a5e:990f:: with SMTP id t15mr14806338ioj.182.1557747536986;
	Mon, 13 May 2019 04:38:56 -0700 (PDT)
MIME-Version: 1.0
References: <20190510120502.17102-1-jacob.kroon@gmail.com>
	<168b34e6-15e2-87bc-de4a-3bec4c8c3166@molgen.mpg.de>
In-Reply-To: <168b34e6-15e2-87bc-de4a-3bec4c8c3166@molgen.mpg.de>
From: Jacob Kroon <jacob.kroon@gmail.com>
Date: Mon, 13 May 2019 13:38:45 +0200
Message-ID: <CAPbeDCmLE59PwiZ_Hj8GR0cOc=L_FNb0Gdv38tQK1e3=yVjEqA@mail.gmail.com>
Subject: Re: [PATCH v3] probe: Support probing for GPT partition UUID with -q
To: Paul Menzel <pmenzel@molgen.mpg.de>
Cc: grub-devel@gnu.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::d44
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
X-List-Received-Date: Mon, 13 May 2019 11:54:35 -0000

Hi Paul,

On Mon, May 13, 2019 at 1:30 PM Paul Menzel <pmenzel@molgen.mpg.de> wrote:
>
> Dear Jacob,
>
>
> On 10.05.19 14:05, Jacob Kroon wrote:
> > Linux supports root=3DPARTUUID=3D<partuuid> boot argument, so add
> > support for probing it. Compared to the fs UUID, the partition
> > UUID does not change when reformatting a partition.
>
> How did you choose the switch name `-q`? Are other tools using this
> already, or was it just available?
>

Honestly I just picked the first character on the top-left of my keyboard :=
-)
I'm not sure which char to pick, but I guess maybe 'g' as in gpt would
make more sense ?
Open to suggestions...

> > Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> > ---
> >   grub-core/commands/probe.c | 35 +++++++++++++++++++++++++++++++++++
> >   1 file changed, 35 insertions(+)
>
> It=E2=80=99d be awesome if you also updated the documentation/manual
> `docs/grub.texi`.
>

Ok, will do.

> > Changes since v2:
> >
> >   * Add a proper commit message
> >   * Handle endianess in the same way as is currently done in
> >     util/grub-probe.c:print_gpt_guid ()
> >
> > diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> > index 95d272287..24742c181 100644
> > --- a/grub-core/commands/probe.c
> > +++ b/grub-core/commands/probe.c
> > @@ -24,6 +24,7 @@
> >   #include <grub/device.h>
> >   #include <grub/disk.h>
> >   #include <grub/partition.h>
> > +#include <grub/gpt_partition.h>
> >   #include <grub/net.h>
> >   #include <grub/fs.h>
> >   #include <grub/file.h>
> > @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =3D
> >       {"fs",          'f', 0, N_("Determine filesystem type."), 0, 0},
> >       {"fs-uuid",             'u', 0, N_("Determine filesystem UUID."),=
 0, 0},
> >       {"label",               'l', 0, N_("Determine filesystem label.")=
, 0, 0},
> > +    {"partuuid",     'q', 0, N_("Determine GPT partition uuid."), 0, 0=
},
>
> UUID is capitalized in the string above. Do it her too for consistency?
>

Yes, will fix.

Thanks for reviewing,
Regards Jacob

