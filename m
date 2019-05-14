Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1hQQMV-0004tM-3D
	for mharc-grub-devel@gnu.org; Tue, 14 May 2019 01:52:27 -0400
Received: from eggs.gnu.org ([209.51.188.92]:60075)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <jacob.kroon@gmail.com>) id 1hQQMS-0004tC-TF
	for grub-devel@gnu.org; Tue, 14 May 2019 01:52:25 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <jacob.kroon@gmail.com>) id 1hQQMR-0000YA-SZ
	for grub-devel@gnu.org; Tue, 14 May 2019 01:52:24 -0400
Received: from mail-it1-x144.google.com ([2607:f8b0:4864:20::144]:52800)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <jacob.kroon@gmail.com>)
	id 1hQQMR-0000XR-He
	for grub-devel@gnu.org; Tue, 14 May 2019 01:52:23 -0400
Received: by mail-it1-x144.google.com with SMTP id q65so3006691itg.2
	for <grub-devel@gnu.org>; Mon, 13 May 2019 22:52:23 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to
	:cc; bh=3jNH4HKjNuK1yZbcqFSMz+j2pkSHvb1yBPahgLGn1Ps=;
	b=N3Y2Cw3XalYL5uGGovc7Lpra7oX/lmqi+EeH2oTmnkE3y5feavccU+EsANkhYEM1ok
	va0s2wDorumOOy9negYxZoeu8nI3VRksLvEqp2WLt/syRnJ/CKvD9ivmV6Xmh1V7rSsW
	MsDpw2FLI1+y33MfUCuWU/1GJRe6MMwMJPjcHXB6Iq4bEIYpjwfSK6dMDrPxXH+f9hdY
	9hIcCikHMJ0y8tkTR1D45UasPX28S2g2cO27SRB3ZFg6/2nIfAxO1XEpzH9ehDAEjk8a
	ItenK6kHZrn41qF7FPXeSPL731G4+ZvPqc883LMbe2VsZqO0iFi37hdEazHFwl54R63G
	sSMA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to:cc;
	bh=3jNH4HKjNuK1yZbcqFSMz+j2pkSHvb1yBPahgLGn1Ps=;
	b=LzfAR61VJaPmNMabObEy4Tx13MVCAxVTyzzjrmP1xuGaI8HWsz3GZfkQNRv8JdKbH1
	ZxiXChixYzFGKp/nOsMS5iNxyPFWQVO9vv+Md1z1lnbKamvj/0Lp51uStlxYq3DaP1hf
	IFRVKHZHBN/zZ2ZMWgAZNtVb8oihuq11snz/yYMGp5Ot+yu734fCXPDvY/PbK59IAR+j
	jIZaa2ZR+a5pP4VeF5ZpQOqunj6aUMeM4jSwXv1yXRjCebzYQN4dgwU49DwfdAGzx2g5
	mJMNDcNxjweYiuQ3rg9Y3ykfmlFEzv6Feh07GRlHNJXodh47zfJOOsnNsTyFSMQ/u6bm
	+7+Q==
X-Gm-Message-State: APjAAAXWDUT5iobNDXDf1xeVCxElhglfjBTRV6k9VfjZ2KZUKBza/EqA
	NBYi/sZvqgzh4jlCe9Rx6Xgy3N28twkKi0Wt5cqtZw==
X-Google-Smtp-Source: APXvYqxGygzbhvC8VaxVQj3LJxSmOnCV6asah4zIpNCXHYegSEGLQ+qcfebbJJlqGJi4RRXBO5zr5HKg9reMrwWkDqM=
X-Received: by 2002:a05:660c:404:: with SMTP id
	c4mr2281615itk.60.1557813142604; 
	Mon, 13 May 2019 22:52:22 -0700 (PDT)
MIME-Version: 1.0
References: <20190513133222.2373-1-jacob.kroon@gmail.com>
	<CAEaD8JOnMmhq4qR979iwu2Pr1AvBACSDZuZ5Dhe_5=o3KPgEVw@mail.gmail.com>
	<CAPbeDCmdi0x4QQtz5nj4kTU5=6oKGDAbUbXTZb9QtkysKCsReg@mail.gmail.com>
	<62a5e303-8b83-4b67-0b76-b7372970cf36@slint.fr>
In-Reply-To: <62a5e303-8b83-4b67-0b76-b7372970cf36@slint.fr>
From: Jacob Kroon <jacob.kroon@gmail.com>
Date: Tue, 14 May 2019 07:52:11 +0200
Message-ID: <CAPbeDCnJMdTKeobXHANkP8dQRBFoGHs2COoVsHUx8qLNhErrkQ@mail.gmail.com>
Subject: Re: [PATCH v5] probe: Support probing for GPT partition UUID with -g
To: Didier Spaier <didier@slint.fr>
Cc: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset="UTF-8"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2607:f8b0:4864:20::144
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
X-List-Received-Date: Tue, 14 May 2019 05:52:26 -0000

Hi Didier,

On Mon, May 13, 2019 at 10:53 PM Didier Spaier <didier@slint.fr> wrote:
>
> Hello,
>
> On 13/05/2019 22:35, Jacob Kroon wrote:
> > Hi Vladimir,
> >
> > On Mon, May 13, 2019 at 10:11 PM Vladimir 'phcoder' Serbinenko
> > <phcoder@gmail.com> wrote:
> >>
> >> Ideally the option shouldn't be specific to GPT as other partmaps also have stable IDs. I think it's better not to have short option at all
> >>
> >
> > Ok, I have some questions below.
> >
> >> On Mon, 13 May 2019, 20:33 Jacob Kroon, <jacob.kroon@gmail.com> wrote:
> >>>
> >>> Linux supports root=PARTUUID=<partuuid> boot argument, so add
> >>> support for probing it. Compared to the fs UUID, the partition
> >>> UUID does not change when reformatting a partition.
> >>>
> >>> Signed-off-by: Jacob Kroon <jacob.kroon@gmail.com>
> >>> ---
> >>>  docs/grub.texi             |  2 +-
> >>>  grub-core/commands/probe.c | 34 ++++++++++++++++++++++++++++++++++
> >>>  2 files changed, 35 insertions(+), 1 deletion(-)
> >>>
> >>> Changes since v4:
> >>>  * Do endianess byte-swapping on the fly when formatting string
> >>>
> >>> diff --git a/docs/grub.texi b/docs/grub.texi
> >>> index 308b25074..d85818744 100644
> >>> --- a/docs/grub.texi
> >>> +++ b/docs/grub.texi
> >>> @@ -4771,7 +4771,7 @@ a rest.
> >>>  @node probe
> >>>  @subsection probe
> >>>
> >>> -@deffn Command probe [@option{--set} var] @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label} device
> >>> +@deffn Command probe [@option{--set} var] @option{--driver}|@option{--partmap}|@option{--fs}|@option{--fs-uuid}|@option{--label}|@option{--part-uuid} device
> >>>  Retrieve device information. If option @option{--set} is given, assign result
> >>>  to variable @var{var}, otherwise print information on the screen.
> >>>  @end deffn
> >>> diff --git a/grub-core/commands/probe.c b/grub-core/commands/probe.c
> >>> index 95d272287..b26cbe2cc 100644
> >>> --- a/grub-core/commands/probe.c
> >>> +++ b/grub-core/commands/probe.c
> >>> @@ -24,6 +24,7 @@
> >>>  #include <grub/device.h>
> >>>  #include <grub/disk.h>
> >>>  #include <grub/partition.h>
> >>> +#include <grub/gpt_partition.h>
> >>>  #include <grub/net.h>
> >>>  #include <grub/fs.h>
> >>>  #include <grub/file.h>
> >>> @@ -45,6 +46,7 @@ static const struct grub_arg_option options[] =
> >>>      {"fs",             'f', 0, N_("Determine filesystem type."), 0, 0},
> >>>      {"fs-uuid",                'u', 0, N_("Determine filesystem UUID."), 0, 0},
> >>>      {"label",          'l', 0, N_("Determine filesystem label."), 0, 0},
> >>> +    {"part-uuid",      'g', 0, N_("Determine GPT partition UUID."), 0, 0},
> >
> > Is "part-uuid" ok ? I guess I should remove "GPT" from the help text ?
>
> If I may interfere, lsblk names it PARTUUID (actually the case doesn't matter)
> so I'd suggest partuuidn withjout a hyphen.
>

I opted for "--part-uuid" since there already is "--fs-uuid", but I
don't have a strong opinion on the matter.

> And yes, this field exists also with a 'dos' partition label (or 'msdos"
> as parted calls it), not only a 'gpt'.
>
> I can't say for other partition labels than those two, having only
> used these.
>
>
> > I've seen both 0 and -1 being passed as short option, do they both
> > mean "no short option", or is there a preference which to use in this
> > case ?
> >
> > /Jacob
>
> Best,
>
> Didier

