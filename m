Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 245F7CCA471
	for <grub-devel@archiver.kernel.org>; Fri,  3 Oct 2025 17:23:30 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1v4jRJ-00066D-Nt; Fri, 03 Oct 2025 13:19:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v4jNH-0001Pg-2o
 for grub-devel@gnu.org; Fri, 03 Oct 2025 13:15:23 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1v4jN5-0000Mc-RU
 for grub-devel@gnu.org; Fri, 03 Oct 2025 13:15:17 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1759511691;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=l7fmQSfDBpusBqQ1KRWRCLPYOtAsYeVHjtobP1DtMug=;
 b=XyGAmMc9J++E6BoT+xFsYD06r+UnX92CPJ9VhHIeRN/m7NKmEEv+5W05ALy3rgS8KM+aT4
 eVmSmXDRenN77Up8Bc5X9gux/Iq1Kf4KcuYdbIQs9oLkxpVNQkMs4B56NLeZ0+kXY9/bJX
 IEAGzG8mRpLpGIPW8j3R+xGdKH5I9U0=
Received: from mail-qv1-f69.google.com (mail-qv1-f69.google.com
 [209.85.219.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-688-Kudpbb3nPS-Lsh4ia6tPPQ-1; Fri, 03 Oct 2025 13:14:49 -0400
X-MC-Unique: Kudpbb3nPS-Lsh4ia6tPPQ-1
X-Mimecast-MFC-AGG-ID: Kudpbb3nPS-Lsh4ia6tPPQ_1759511689
Received: by mail-qv1-f69.google.com with SMTP id
 6a1803df08f44-803339f345bso6929036d6.2
 for <grub-devel@gnu.org>; Fri, 03 Oct 2025 10:14:49 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1759511689; x=1760116489;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=l7fmQSfDBpusBqQ1KRWRCLPYOtAsYeVHjtobP1DtMug=;
 b=rJvq+K+22MmqSEG2PmEU5xdAkzF/CEZ0e5KVBU4ISmRmWC04onXsd09T/8tRElNupB
 n3Wg/19pS5Ot8HHVMlL75tOeqUapcDVSAlAhz0Dzx5+fcJljrHQYCmPGxeiwChyd5nXL
 wYe0f5VGhA57oka717Ocu9ww1/RPsBRCcScOy4IhhjiXdfULBdmlKMkeIBmzeKt46T/O
 vYjYbWUQYJLIsXoSGp9XOrfnWt5zkjkFr06wO3cEnbSvvap53yFUDbv9JSrnVO5UbKSQ
 B3J916N0ypAJsKBtpwSwiumLeeSnteKHXxFPdDkt7LnvHongJcG5MDNbTRans8FDFXz9
 K/Og==
X-Gm-Message-State: AOJu0YxNdKdsPIPjv7IGeqnJ2PCFyU65oq9nkr/K0x70/QjpRv9eZAO3
 plDCjllOSFHpRt/il+lwNNanddcYYfEVoULIYiLSgvzvv90klao+cbznj3k2rQLHQVmSTOqWMgD
 TYiBuWQJ39/BaWsZXPjJdJ2JzsiCgtuVFLdIq2FS58El4lfCCIGnYGklt4acburtS3ULduD4WFI
 w5MJl+Vb757i9ZPR956sOlBOCunFY=
X-Gm-Gg: ASbGncv8r1Pvwin5B/tZhnyzzZo5bzW5MmZjM0/G9vYJ0NW7DFNNxliIqvURZ7a/dUp
 CMDuar/fHuMPX9yLo2H0MWBSH2reEMGzP9pBAJH/VKaTXByFWnhjHTkMURCgA9/lYcieLbZIdm+
 vUuCTXkxjVdmLk/+CjGcl3nZJe+vAS9+gZtC3btLie/njOz7ZMvf2P9mC1
X-Received: by 2002:ad4:5cc1:0:b0:784:d90f:b6d4 with SMTP id
 6a1803df08f44-879dc799702mr48912386d6.15.1759511688712; 
 Fri, 03 Oct 2025 10:14:48 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGGrIBxGs94WWW2OrL1hSnOCuJdyjJoMTma6QMuPywAcSwSki1X3QeGhYRYxM+xkvbSn9Czu7AjZOxbiaypLeg=
X-Received: by 2002:ad4:5cc1:0:b0:784:d90f:b6d4 with SMTP id
 6a1803df08f44-879dc799702mr48911996d6.15.1759511688288; Fri, 03 Oct 2025
 10:14:48 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.55.1758988812.1664.grub-devel@gnu.org>
 <bf542c558113888b809d7985d038de62@linux.ibm.com>
In-Reply-To: <bf542c558113888b809d7985d038de62@linux.ibm.com>
Date: Fri, 3 Oct 2025 11:14:36 -0600
X-Gm-Features: AS18NWC_WCQaqpBZDUOtFv_dUPCnluB24oKoll-3U80Yh-hEXB3jv-fMWPFT4uA
Message-ID: <CACF7NThYJod0CiuLYvd+gfgPm=FJhrtcXySXbLy+Onb5cPSAyA@mail.gmail.com>
Subject: Re: [PATCH] memtools: add lsmemregions command
To: Avnish Chouhan <avnish@linux.ibm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: MhpFEHrxRR0eJjjFijPiZ67E2edtJ3R0WzkJIKaqfKU_1759511689
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.467,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, T_SPF_HELO_TEMPERROR=0.01,
 T_SPF_TEMPERROR=0.01 autolearn=ham autolearn_force=no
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>, grub-devel@gnu.org,
 Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/mixed; boundary="===============3257138028191499769=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3257138028191499769==
Content-Type: multipart/alternative; boundary="00000000000028abc50640443d8f"

--00000000000028abc50640443d8f
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Avnish, I will resend the patch based on your changes and some more.

On Tue, Sep 30, 2025 at 3:02=E2=80=AFAM Avnish Chouhan <avnish@linux.ibm.co=
m> wrote:

> On 2025-09-27 21:30, grub-devel-request@gnu.org wrote:
> > Message: 1
> > Date: Fri, 26 Sep 2025 17:04:48 -0600
> > From: Leo Sandoval <lsandova@redhat.com>
> > To: grub-devel@gnu.org
> > Subject: [PATCH] memtools: add lsmemregions command
> > Message-ID: <20250926230448.572629-1-lsandova@redhat.com>
> > Content-Type: text/plain; charset=3D"US-ASCII"; x-default=3Dtrue
> >
> > Prints memory regions general information including size, number of
> > blocks, total free and total allocated memory per region. The reason
> > behind is to have a tool that shows general information about regions
> > and how fragmented the memory is at some particular time.
> >
> > Below is an example showing how this tool before and after memory
> > stress.
> >
> >     grub> lsmemregions
> >
> >     Region 0x78f6e000 (size 33554368 blocks 1048574 free 27325472 alloc
> > 6232768)
> >
> >     > stress_big_allocations
> >     ...
> >
> >     grub> lsmemregions
> >
> >     Region 0x7af8e000 (size 4032 blocks 126 free 2720 alloc 1312)
> >     Region 0x80c000 (size 81856 blocks 2558 free 81856 alloc 0)
> >     Region 0x7d165000 (size 167872 blocks 5246 free 167872 alloc 0)
> >     Region 0x7d0bf000 (size 655296 blocks 20478 free 655296 alloc 0)
> >     Region 0x7ee00000 (size 1331136 blocks 41598 free 1331136 alloc 0)
> >     Region 0x100000 (size 7385024 blocks 230782 free 7385024 alloc 0)
> >     Region 0x7af95000 (size 25382848 blocks 793214 free 25382848 alloc
> > 0)
> >     Region 0x1780000 (size 2038357952 blocks 63698686 free 2077517536
> > alloc 5445568)
> >
> > Signed-off-by: Leo Sandoval <lsandova@redhat.com>
> > ---
> >  grub-core/commands/memtools.c | 17 +++++++++++++++-
> >  grub-core/kern/mm.c           | 37 +++++++++++++++++++++++++++++++++++
> >  include/grub/mm.h             |  1 +
> >  3 files changed, 54 insertions(+), 1 deletion(-)
> >
> > diff --git a/grub-core/commands/memtools.c
> > b/grub-core/commands/memtools.c
> > index ae0a9bec35..0829949dbc 100644
> > --- a/grub-core/commands/memtools.c
> > +++ b/grub-core/commands/memtools.c
> > @@ -53,6 +53,18 @@ grub_cmd_lsfreemem (grub_command_t cmd
> > __attribute__ ((unused)),
> >    return 0;
> >  }
> >
> > +static grub_err_t
> > +grub_cmd_lsmemregions (grub_command_t cmd __attribute__ ((unused)),
> > +              int argc __attribute__ ((unused)),
> > +              char **args __attribute__ ((unused)))
> > +
>
> Hi Leo,
>
> Indentation seems little off in above two lines. Could you please
> recheck!
>
> > +{
> > +#ifndef GRUB_MACHINE_EMU
> > +  grub_mm_dump_regions ();
> > +#endif
> > +
> > +  return 0;
> > +}
> >
> >  static grub_err_t
> >  grub_cmd_stress_big_allocs (grub_command_t cmd __attribute__
> > ((unused)),
> > @@ -132,7 +144,7 @@ grub_cmd_stress_big_allocs (grub_command_t cmd
> > __attribute__ ((unused)),
> >    return GRUB_ERR_NONE;
> >  }
> >
> > -static grub_command_t cmd_lsmem, cmd_lsfreemem, cmd_sba;
> > +static grub_command_t cmd_lsmem, cmd_lsfreemem, cmd_lsmemregions,
> > cmd_sba;
> >
> >  GRUB_MOD_INIT (memtools)
> >  {
> > @@ -140,6 +152,8 @@ GRUB_MOD_INIT (memtools)
> >                                    0, N_("List free and allocated memor=
y
> blocks."));
> >    cmd_lsfreemem =3D grub_register_command ("lsfreemem",
> > grub_cmd_lsfreemem,
> >                                        0, N_("List free memory
> blocks."));
> > +  cmd_lsmemregions =3D grub_register_command ("lsmemregions",
> > grub_cmd_lsmemregions,
> > +                                      0, N_("List memory regions."));
>
> Could you please recheck the indentation here!
>
> >    cmd_sba =3D grub_register_command ("stress_big_allocs",
> > grub_cmd_stress_big_allocs,
> >                                  0, N_("Stress test large
> allocations."));
> >  }
> > @@ -148,5 +162,6 @@ GRUB_MOD_FINI (memtools)
> >  {
> >    grub_unregister_command (cmd_lsmem);
> >    grub_unregister_command (cmd_lsfreemem);
> > +  grub_unregister_command (cmd_lsmemregions);
> >    grub_unregister_command (cmd_sba);
> >  }
> > diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c
> > index 027a25cd1f..8112af5a69 100644
> > --- a/grub-core/kern/mm.c
> > +++ b/grub-core/kern/mm.c
> > @@ -786,6 +786,43 @@ grub_mm_dump (unsigned lineno)
> >    grub_printf ("\n");
> >  }
> >
> > +void
> > +grub_mm_dump_regions (void)
> > +{
> > +  grub_mm_region_t r;
> > +  grub_mm_header_t p;
> > +  grub_size_t num_blocks, sum_free, sum_alloc;
> > +
> > +  for (r =3D grub_mm_base; r; r =3D r->next)
> > +    {
> > +      num_blocks =3D 0;
> > +      sum_free =3D 0;
> > +      sum_alloc =3D 0;
> > +
> > +      for (p =3D (grub_mm_header_t) ALIGN_UP ((grub_addr_t) (r + 1),
> > +                                         GRUB_MM_ALIGN);
> > +        (grub_addr_t) p < (grub_addr_t) (r+1) + r->size;
> > +        p++, num_blocks++)
>
> This "for" looks a little messy, if we can made it a little better
> visually would be great for code understanding. Something like this
> below or any other way too would be great.
>
> init_p =3D (grub_mm_header_t) ALIGN_UP ((grub_addr_t) (r +
> 1),GRUB_MM_ALIGN);
>
> for (p =3D init_p ; (grub_addr_t) p < (grub_addr_t) (r+1) + r->size; p++,
> num_blocks++)
>
>
> > +     {
> > +       switch (p->magic)
> > +         {
> > +         case GRUB_MM_FREE_MAGIC:
> > +           sum_free +=3D p->size;
> > +           break;
> > +         case GRUB_MM_ALLOC_MAGIC:
> > +           sum_alloc +=3D p->size;
> > +           break;
> > +         }
> > +     }
> > +
> > +      grub_printf ("Region %p (size %" PRIuGRUB_SIZE " blocks %"
> > PRIuGRUB_SIZE " free %" PRIuGRUB_SIZE " alloc %" PRIuGRUB_SIZE
> > ")\n\n",
> > +                r, r->size, num_blocks, sum_free << GRUB_MM_ALIGN_LOG2=
,
> > sum_alloc << GRUB_MM_ALIGN_LOG2);
>
> Please recheck the Indentation here.
>
> Thank you!
>
> Regards,
> Avnish Chouhan
>
> > +
> > +    }
> > +
> > +  grub_printf ("\n");
> > +}
> > +
> >  void *
> >  grub_debug_calloc (const char *file, int line, grub_size_t nmemb,
> > grub_size_t size)
> >  {
> > diff --git a/include/grub/mm.h b/include/grub/mm.h
> > index 51ec0b8f9b..06956484c6 100644
> > --- a/include/grub/mm.h
> > +++ b/include/grub/mm.h
> > @@ -100,6 +100,7 @@ extern int EXPORT_VAR(grub_mm_debug);
> >
> >  void EXPORT_FUNC(grub_mm_dump_free) (void);
> >  void EXPORT_FUNC(grub_mm_dump) (unsigned lineno);
> > +void EXPORT_FUNC(grub_mm_dump_regions) (void);
> >
> >  #define grub_calloc(nmemb, size)     \
> >    grub_debug_calloc (GRUB_FILE, __LINE__, nmemb, size)
> > --
> > 2.50.1
>
>

--00000000000028abc50640443d8f
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks Avnish, I will resend the patch based on your chang=
es and some more.</div><br><div class=3D"gmail_quote gmail_quote_container"=
><div dir=3D"ltr" class=3D"gmail_attr">On Tue, Sep 30, 2025 at 3:02=E2=80=
=AFAM Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.ibm.com">avnish@lin=
ux.ibm.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">On 2025-09-27 21:30, <a href=3D"mailto:grub-devel-request@gnu.or=
g" target=3D"_blank">grub-devel-request@gnu.org</a> wrote:<br>
&gt; Message: 1<br>
&gt; Date: Fri, 26 Sep 2025 17:04:48 -0600<br>
&gt; From: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com" target=
=3D"_blank">lsandova@redhat.com</a>&gt;<br>
&gt; To: <a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel=
@gnu.org</a><br>
&gt; Subject: [PATCH] memtools: add lsmemregions command<br>
&gt; Message-ID: &lt;<a href=3D"mailto:20250926230448.572629-1-lsandova@red=
hat.com" target=3D"_blank">20250926230448.572629-1-lsandova@redhat.com</a>&=
gt;<br>
&gt; Content-Type: text/plain; charset=3D&quot;US-ASCII&quot;; x-default=3D=
true<br>
&gt; <br>
&gt; Prints memory regions general information including size, number of<br=
>
&gt; blocks, total free and total allocated memory per region. The reason<b=
r>
&gt; behind is to have a tool that shows general information about regions<=
br>
&gt; and how fragmented the memory is at some particular time.<br>
&gt; <br>
&gt; Below is an example showing how this tool before and after memory<br>
&gt; stress.<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0grub&gt; lsmemregions<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Region 0x78f6e000 (size 33554368 blocks 1048574 fre=
e 27325472 alloc <br>
&gt; 6232768)<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0&gt; stress_big_allocations<br>
&gt;=C2=A0 =C2=A0 =C2=A0...<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0grub&gt; lsmemregions<br>
&gt; <br>
&gt;=C2=A0 =C2=A0 =C2=A0Region 0x7af8e000 (size 4032 blocks 126 free 2720 a=
lloc 1312)<br>
&gt;=C2=A0 =C2=A0 =C2=A0Region 0x80c000 (size 81856 blocks 2558 free 81856 =
alloc 0)<br>
&gt;=C2=A0 =C2=A0 =C2=A0Region 0x7d165000 (size 167872 blocks 5246 free 167=
872 alloc 0)<br>
&gt;=C2=A0 =C2=A0 =C2=A0Region 0x7d0bf000 (size 655296 blocks 20478 free 65=
5296 alloc 0)<br>
&gt;=C2=A0 =C2=A0 =C2=A0Region 0x7ee00000 (size 1331136 blocks 41598 free 1=
331136 alloc 0)<br>
&gt;=C2=A0 =C2=A0 =C2=A0Region 0x100000 (size 7385024 blocks 230782 free 73=
85024 alloc 0)<br>
&gt;=C2=A0 =C2=A0 =C2=A0Region 0x7af95000 (size 25382848 blocks 793214 free=
 25382848 alloc <br>
&gt; 0)<br>
&gt;=C2=A0 =C2=A0 =C2=A0Region 0x1780000 (size 2038357952 blocks 63698686 f=
ree 2077517536<br>
&gt; alloc 5445568)<br>
&gt; <br>
&gt; Signed-off-by: Leo Sandoval &lt;<a href=3D"mailto:lsandova@redhat.com"=
 target=3D"_blank">lsandova@redhat.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/commands/memtools.c | 17 +++++++++++++++-<br>
&gt;=C2=A0 grub-core/kern/mm.c=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0| 37=
 +++++++++++++++++++++++++++++++++++<br>
&gt;=C2=A0 include/grub/mm.h=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0|=C2=A0 1 +<br>
&gt;=C2=A0 3 files changed, 54 insertions(+), 1 deletion(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/commands/memtools.c <br>
&gt; b/grub-core/commands/memtools.c<br>
&gt; index ae0a9bec35..0829949dbc 100644<br>
&gt; --- a/grub-core/commands/memtools.c<br>
&gt; +++ b/grub-core/commands/memtools.c<br>
&gt; @@ -53,6 +53,18 @@ grub_cmd_lsfreemem (grub_command_t cmd<br>
&gt; __attribute__ ((unused)),<br>
&gt;=C2=A0 =C2=A0 return 0;<br>
&gt;=C2=A0 }<br>
&gt; <br>
&gt; +static grub_err_t<br>
&gt; +grub_cmd_lsmemregions (grub_command_t cmd __attribute__ ((unused)),<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 int argc __attribute=
__ ((unused)),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 char **args __attrib=
ute__ ((unused)))<br>
&gt; +<br>
<br>
Hi Leo,<br>
<br>
Indentation seems little off in above two lines. Could you please <br>
recheck!<br>
<br>
&gt; +{<br>
&gt; +#ifndef GRUB_MACHINE_EMU<br>
&gt; +=C2=A0 grub_mm_dump_regions ();<br>
&gt; +#endif<br>
&gt; +<br>
&gt; +=C2=A0 return 0;<br>
&gt; +}<br>
&gt; <br>
&gt;=C2=A0 static grub_err_t<br>
&gt;=C2=A0 grub_cmd_stress_big_allocs (grub_command_t cmd __attribute__ <br=
>
&gt; ((unused)),<br>
&gt; @@ -132,7 +144,7 @@ grub_cmd_stress_big_allocs (grub_command_t cmd<br>
&gt; __attribute__ ((unused)),<br>
&gt;=C2=A0 =C2=A0 return GRUB_ERR_NONE;<br>
&gt;=C2=A0 }<br>
&gt; <br>
&gt; -static grub_command_t cmd_lsmem, cmd_lsfreemem, cmd_sba;<br>
&gt; +static grub_command_t cmd_lsmem, cmd_lsfreemem, cmd_lsmemregions, <br=
>
&gt; cmd_sba;<br>
&gt; <br>
&gt;=C2=A0 GRUB_MOD_INIT (memtools)<br>
&gt;=C2=A0 {<br>
&gt; @@ -140,6 +152,8 @@ GRUB_MOD_INIT (memtools)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, N_(&quot;List fr=
ee and allocated memory blocks.&quot;));<br>
&gt;=C2=A0 =C2=A0 cmd_lsfreemem =3D grub_register_command (&quot;lsfreemem&=
quot;, <br>
&gt; grub_cmd_lsfreemem,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, N_=
(&quot;List free memory blocks.&quot;));<br>
&gt; +=C2=A0 cmd_lsmemregions =3D grub_register_command (&quot;lsmemregions=
&quot;,<br>
&gt; grub_cmd_lsmemregions,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, N_(&quot=
;List memory regions.&quot;));<br>
<br>
Could you please recheck the indentation here!<br>
<br>
&gt;=C2=A0 =C2=A0 cmd_sba =3D grub_register_command (&quot;stress_big_alloc=
s&quot;,<br>
&gt; grub_cmd_stress_big_allocs,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =
=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 0, N_(&quot;Stress test la=
rge allocations.&quot;));<br>
&gt;=C2=A0 }<br>
&gt; @@ -148,5 +162,6 @@ GRUB_MOD_FINI (memtools)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_unregister_command (cmd_lsmem);<br>
&gt;=C2=A0 =C2=A0 grub_unregister_command (cmd_lsfreemem);<br>
&gt; +=C2=A0 grub_unregister_command (cmd_lsmemregions);<br>
&gt;=C2=A0 =C2=A0 grub_unregister_command (cmd_sba);<br>
&gt;=C2=A0 }<br>
&gt; diff --git a/grub-core/kern/mm.c b/grub-core/kern/mm.c<br>
&gt; index 027a25cd1f..8112af5a69 100644<br>
&gt; --- a/grub-core/kern/mm.c<br>
&gt; +++ b/grub-core/kern/mm.c<br>
&gt; @@ -786,6 +786,43 @@ grub_mm_dump (unsigned lineno)<br>
&gt;=C2=A0 =C2=A0 grub_printf (&quot;\n&quot;);<br>
&gt;=C2=A0 }<br>
&gt; <br>
&gt; +void<br>
&gt; +grub_mm_dump_regions (void)<br>
&gt; +{<br>
&gt; +=C2=A0 grub_mm_region_t r;<br>
&gt; +=C2=A0 grub_mm_header_t p;<br>
&gt; +=C2=A0 grub_size_t num_blocks, sum_free, sum_alloc;<br>
&gt; +<br>
&gt; +=C2=A0 for (r =3D grub_mm_base; r; r =3D r-&gt;next)<br>
&gt; +=C2=A0 =C2=A0 {<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 num_blocks =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 sum_free =3D 0;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 sum_alloc =3D 0;<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 for (p =3D (grub_mm_header_t) ALIGN_UP ((grub_ad=
dr_t) (r + 1),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0GRUB_MM_ALIGN);<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 (grub_addr_t) p &lt; (grub_addr_t) (r+1) =
+ r-&gt;size;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 p++, num_blocks++)<br>
<br>
This &quot;for&quot; looks a little messy, if we can made it a little bette=
r <br>
visually would be great for code understanding. Something like this <br>
below or any other way too would be great.<br>
<br>
init_p =3D (grub_mm_header_t) ALIGN_UP ((grub_addr_t) (r + <br>
1),GRUB_MM_ALIGN);<br>
<br>
for (p =3D init_p ; (grub_addr_t) p &lt; (grub_addr_t) (r+1) + r-&gt;size; =
p++, <br>
num_blocks++)<br>
<br>
<br>
&gt; +=C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0switch (p-&gt;magic)<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0{<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_MM_FREE_MAGIC:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sum_free +=3D p-&gt;size;<br=
>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0case GRUB_MM_ALLOC_MAGIC:<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0sum_alloc +=3D p-&gt;size;<b=
r>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0break;<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0}<br>
&gt; +=C2=A0 =C2=A0 =C2=A0}<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 grub_printf (&quot;Region %p (size %&quot; PRIuG=
RUB_SIZE &quot; blocks %&quot;<br>
&gt; PRIuGRUB_SIZE &quot; free %&quot; PRIuGRUB_SIZE &quot; alloc %&quot; P=
RIuGRUB_SIZE<br>
&gt; &quot;)\n\n&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 r, r-&gt;size=
, num_blocks, sum_free &lt;&lt; GRUB_MM_ALIGN_LOG2,<br>
&gt; sum_alloc &lt;&lt; GRUB_MM_ALIGN_LOG2);<br>
<br>
Please recheck the Indentation here.<br>
<br>
Thank you!<br>
<br>
Regards,<br>
Avnish Chouhan<br>
<br>
&gt; +<br>
&gt; +=C2=A0 =C2=A0 }<br>
&gt; +<br>
&gt; +=C2=A0 grub_printf (&quot;\n&quot;);<br>
&gt; +}<br>
&gt; +<br>
&gt;=C2=A0 void *<br>
&gt;=C2=A0 grub_debug_calloc (const char *file, int line, grub_size_t nmemb=
,<br>
&gt; grub_size_t size)<br>
&gt;=C2=A0 {<br>
&gt; diff --git a/include/grub/mm.h b/include/grub/mm.h<br>
&gt; index 51ec0b8f9b..06956484c6 100644<br>
&gt; --- a/include/grub/mm.h<br>
&gt; +++ b/include/grub/mm.h<br>
&gt; @@ -100,6 +100,7 @@ extern int EXPORT_VAR(grub_mm_debug);<br>
&gt; <br>
&gt;=C2=A0 void EXPORT_FUNC(grub_mm_dump_free) (void);<br>
&gt;=C2=A0 void EXPORT_FUNC(grub_mm_dump) (unsigned lineno);<br>
&gt; +void EXPORT_FUNC(grub_mm_dump_regions) (void);<br>
&gt; <br>
&gt;=C2=A0 #define grub_calloc(nmemb, size)=C2=A0 =C2=A0 =C2=A0\<br>
&gt;=C2=A0 =C2=A0 grub_debug_calloc (GRUB_FILE, __LINE__, nmemb, size)<br>
&gt; --<br>
&gt; 2.50.1<br>
<br>
</blockquote></div>

--00000000000028abc50640443d8f--



--===============3257138028191499769==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3257138028191499769==--


