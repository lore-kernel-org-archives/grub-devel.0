Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 02E7BC021AA
	for <grub-devel@archiver.kernel.org>; Tue, 18 Feb 2025 20:14:47 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tkTzB-0007ja-Q9; Tue, 18 Feb 2025 15:14:29 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1tkTz9-0007im-Tb
 for grub-devel@gnu.org; Tue, 18 Feb 2025 15:14:27 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1tkTz7-00031S-DK
 for grub-devel@gnu.org; Tue, 18 Feb 2025 15:14:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1739909662;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=27GL2Zmc/D3Y2Pm5FF8qsWwitlHP6Ih6mYOVV/9XPrQ=;
 b=SR/Sn97EWRgiUfdYgu/qVS5tQ/QgQBaggYIXUu9W/hoAerRuYNqy3nPf91xPajGupbPVap
 ehOEf8GMZSJ/jy4qVTsPrdC/WGSPY0mICNPk2Ew8sFAlXf50c9IxSZLBq/Y60+U9/4Lu6x
 6cFSz6A6ChcldeigxDQE+IyQF4JybIo=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-38-_15NIOEbOSuxPf9pSN78UA-1; Tue, 18 Feb 2025 15:14:21 -0500
X-MC-Unique: _15NIOEbOSuxPf9pSN78UA-1
X-Mimecast-MFC-AGG-ID: _15NIOEbOSuxPf9pSN78UA_1739909660
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-6e677b8a17fso50172826d6.3
 for <grub-devel@gnu.org>; Tue, 18 Feb 2025 12:14:21 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1739909660; x=1740514460;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=27GL2Zmc/D3Y2Pm5FF8qsWwitlHP6Ih6mYOVV/9XPrQ=;
 b=lrLM2rQDvSROCRth5Lvr2J6pVZFhhDB4AA68/+4yCFNOlovQZnFpMocqD9ZkwfvFV2
 rhc8a/MBsECzpcBvu4MDRo1mfIpxexswmOI7iH2unyx2IzY3LypD27LNzQRvyqsEUw0+
 +shhqpE7IS9e8aFJwbPSq3D1ZCgpI0iZL0tBwtlhst1oZCvIggKXA6jhkndXdGdyflfz
 vDJfBskywloPxjXJ2cjJXmp06zNoaXwkoCCABM8QS1OOnKH2KrdkARDbXeAxQO+bL63l
 Zr5n6Dxb+oBlyhKC1GigK2nNOyjZ2JKRkcihvsnzC/CWVHeqIei4LJ/yQXnXo9KEr0ZQ
 kE+w==
X-Gm-Message-State: AOJu0YxJoRbPAWbcwgZmBcmoM0efa4FiuxqIMdZWScyyFPxJEI+lrSyM
 b/qxr/Vo4QfgSkADFVyrUo0QigI/QagjGxWLUQz7WrTpJhUyJ9OhdzguLTcttYaO5xFvc2TJ+85
 3/VNsLil76YmNmSw3ah5zzZV5/GW2uw8dff2H2FzcWlhQKKro5mST6e6RZl8RMiknzO6Rnp9wHQ
 /D4QaIVxoZv4xDjAQzjSoNYiEb3CTTxFY=
X-Gm-Gg: ASbGnctCRtGTWVVkm3UXq4/FvfBKAHi33A5sDlVmPbTOgWGW54rkumjm19L3R9jU25i
 1YiC4k6JkPFsb42edr196geCaiX11/oQ9PZUk+Gjs5eu+jxC4T/FxXItgxLbnIT195Zcr+CywcE
 +XonKBV5qhwGYzraLfIw==
X-Received: by 2002:a05:6214:19cf:b0:6e6:5fe5:a596 with SMTP id
 6a1803df08f44-6e66ccb810fmr173306846d6.19.1739909660455; 
 Tue, 18 Feb 2025 12:14:20 -0800 (PST)
X-Google-Smtp-Source: AGHT+IHzfQcaT0cFshHniL3fMGBQKGANAzJqFOHElUfdLubHGloMLwyVH50Vh/Y54ukQ5iC3HgX1eH7Nj1Z7XdqMT30=
X-Received: by 2002:a05:6214:19cf:b0:6e6:5fe5:a596 with SMTP id
 6a1803df08f44-6e66ccb810fmr173305566d6.19.1739909658521; Tue, 18 Feb 2025
 12:14:18 -0800 (PST)
MIME-Version: 1.0
References: <20250115121605.56049-1-avnish@linux.ibm.com>
 <tsob76u4ecit2ymudi7srndqe5mvs7eqbxkjbgffiz7mg4jf4v@x3tkl4x3sfgn>
In-Reply-To: <tsob76u4ecit2ymudi7srndqe5mvs7eqbxkjbgffiz7mg4jf4v@x3tkl4x3sfgn>
From: Leo Sandoval <lsandova@redhat.com>
Date: Tue, 18 Feb 2025 14:14:07 -0600
X-Gm-Features: AWEUYZm196MeCVyQAt1jAKkIP0TLdeOCFUYORBtF4CmANMnBgr0plCKcsW1WWcY
Message-ID: <CACF7NTjgfgDrsYCH57E80TcOGQ0P+q1D-6JKzr34S_ZZ=7Lhcg@mail.gmail.com>
Subject: Re: [PATCH] powerpc: increase MIN RMA size for CAS negotiation
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: daniel.kiper@oracle.com, brking@linux.ibm.com, meghanaprakash@in.ibm.com, 
 mamatha4@linux.ibm.com, Avnish Chouhan <avnish@linux.ibm.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: or6y9OKj9WH5ECsA0XSHxsX6eP93AO17o6E7x60_6F0_1739909660
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -24
X-Spam_score: -2.5
X-Spam_bar: --
X-Spam_report: (-2.5 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.423,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, RCVD_IN_VALIDITY_SAFE_BLOCKED=0.001,
 SPF_HELO_NONE=0.001, SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8105807398916302138=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8105807398916302138==
Content-Type: multipart/alternative; boundary="0000000000002352c3062e7049eb"

--0000000000002352c3062e7049eb
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

LGTM
Reviewed-by: Leo Sandoval <lsandova@redhat.com>

On Mon, Feb 17, 2025 at 12:44=E2=80=AFPM Mukesh Kumar Chaurasiya <
mchauras@linux.ibm.com> wrote:

> On Wed, Jan 15, 2025 at 05:46:05PM +0530, Avnish Chouhan wrote:
> > Change RMA size from 512 MB to 768 MB which will result
> > in more memory at boot time for PowerPC. When PowerPC LPAR use/uses vTP=
M,
> > Secure Boot or FADump, the 512 MB RMA memory is not sufficient for
> > booting. With this 512 MB RMA, GRUB2 run out of memory and unable to
> > load the necessary. Sometimes even usage of CDROM which requires more
> > memory for installation along with the options mentioned above troubles
> > the boot memory and result in boot failures. Increasing the RMA size
> > will resolves multiple out of memory issues observed in PowerPC.
> >
> > Failure details (GRUB2 debugs):
> >
> > kern/ieee1275/init.c:550: mm requested region of size 8513000, flags 1
> > kern/ieee1275/init.c:563: Cannot satisfy allocation and retain minimum
> runtime
> > space
> > kern/ieee1275/init.c:550: mm requested region of size 8513000, flags 0
> > kern/ieee1275/init.c:563: Cannot satisfy allocation and retain minimum
> runtime
> > space
> > kern/file.c:215: Closing `/ppc/ppc64/initrd.img' ...
> > kern/disk.c:297: Closing
> > `ieee1275//vdevice/v-scsi
> > @30000067/disk@8300000000000000'...
> > kern/disk.c:311: Closing
> > `ieee1275//vdevice/v-scsi
> > @30000067/disk@8300000000000000' succeeded.
> > kern/file.c:225: Closing `/ppc/ppc64/initrd.img' failed with 3.
> > kern/file.c:148: Opening `/ppc/ppc64/initrd.img' succeeded.
> > error: ../../grub-core/kern/mm.c:552:out of memory.
> >
> > Signed-off-by: Avnish Chouhan <avnish@linux.ibm.com>
> > ---
> >  grub-core/kern/ieee1275/init.c | 33 +++++++++++++++++++++++++++++----
> >  1 file changed, 29 insertions(+), 4 deletions(-)
> >
> > diff --git a/grub-core/kern/ieee1275/init.c
> b/grub-core/kern/ieee1275/init.c
> > index dfbd0b8..502ebf1 100644
> > --- a/grub-core/kern/ieee1275/init.c
> > +++ b/grub-core/kern/ieee1275/init.c
> > @@ -852,7 +852,7 @@ grub_ieee1275_ibm_cas (void)
> >      .vec1 =3D 0x80, /* ignore */
> >      .vec2_size =3D 1 + sizeof (struct option_vector2) - 2,
> >      .vec2 =3D {
> > -      0, 0, -1, -1, -1, -1, -1, 512, -1, 0, 48
> > +      0, 0, -1, -1, -1, -1, -1, 768, -1, 0, 48
> >      },
> >      .vec3_size =3D 2 - 1,
> >      .vec3 =3D 0x00e0, /* ask for FP + VMX + DFP but don't halt if
> unsatisfied */
> > @@ -889,6 +889,10 @@ grub_claim_heap (void)
> >  {
> >    grub_err_t err;
> >    grub_uint32_t total =3D HEAP_MAX_SIZE;
> > +#if defined(__powerpc__)
> > +  grub_uint32_t ibm_ca_support_reboot;
> > +  grub_ssize_t actual;
> > +#endif
> >
> >    err =3D grub_ieee1275_total_mem (&rmo_top);
> >
> > @@ -901,11 +905,32 @@ grub_claim_heap (void)
> >      grub_mm_add_region_fn =3D grub_ieee1275_mm_add_region;
> >
> >  #if defined(__powerpc__)
> > +  /* Check if it's a CAS reboot with below property. If so, we will
> skip CAS call */
> > +  ibm_ca_support_reboot =3D 0;
> > +  if (grub_ieee1275_get_integer_property (grub_ieee1275_chosen,
> > +
> "ibm,client-architecture-support-reboot",
> > +                                          &ibm_ca_support_reboot,
> > +                                          sizeof
> (ibm_ca_support_reboot),
> > +                                          &actual) >=3D 0)
> > +    grub_dprintf ("ieee1275", "ibm,client-architecture-support-reboot:
> %u\n",
> > +                  ibm_ca_support_reboot);
> > +
> >    if (grub_ieee1275_test_flag
> (GRUB_IEEE1275_FLAG_CAN_TRY_CAS_FOR_MORE_MEMORY))
> >      {
> > -      /* if we have an error, don't call CAS, just hope for the best *=
/
> > -      if (err =3D=3D GRUB_ERR_NONE && rmo_top < (512 * 1024 * 1024))
> > -     grub_ieee1275_ibm_cas ();
> > +      /*
> > +       * If we have an error or the reboot is detected as CAS reboot,
> > +       * don't call CAS, just hope for the best.
> > +       * Along with the above, if the rmo_top is 512 MB or above. We
> > +       * will skip the CAS call. Though if we call CAS, the rmo_top wi=
ll
> > +       * be set to 768 MB via CAS Vector2. This condition is required
> to avoid the
> > +       * issue where the older Linux kernels are still using rmo_top a=
s
> 512 MB.
> > +       * Calling CAS when rmo_top is less then 768 MB will result in a
> issue
> > +       * where we won't be able to boot to a newer kernel and continue
> to
> > +       * boot with older kernel having rmo_top as 512 MB.
> > +       */
> > +      if (!ibm_ca_support_reboot && err =3D=3D GRUB_ERR_NONE
> > +          && rmo_top < (512 * 1024 * 1024))
> > +        grub_ieee1275_ibm_cas ();
> >      }
> >  #endif
> >
> > --
> > 2.39.3
> >
> >
> LGTM
> Reviewed-by: Mukesh Kumar Chaurasiya <mchauras@linux.ibm.com>
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000002352c3062e7049eb
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">LGTM<div>Reviewed-by: Leo Sandoval &lt;<a href=3D"mailto:l=
sandova@redhat.com">lsandova@redhat.com</a>&gt;</div></div><br><div class=
=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr=
">On Mon, Feb 17, 2025 at 12:44=E2=80=AFPM Mukesh Kumar Chaurasiya &lt;<a h=
ref=3D"mailto:mchauras@linux.ibm.com">mchauras@linux.ibm.com</a>&gt; wrote:=
<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8=
ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">On Wed, Jan 15,=
 2025 at 05:46:05PM +0530, Avnish Chouhan wrote:<br>
&gt; Change RMA size from 512 MB to 768 MB which will result<br>
&gt; in more memory at boot time for PowerPC. When PowerPC LPAR use/uses vT=
PM,<br>
&gt; Secure Boot or FADump, the 512 MB RMA memory is not sufficient for<br>
&gt; booting. With this 512 MB RMA, GRUB2 run out of memory and unable to<b=
r>
&gt; load the necessary. Sometimes even usage of CDROM which requires more<=
br>
&gt; memory for installation along with the options mentioned above trouble=
s<br>
&gt; the boot memory and result in boot failures. Increasing the RMA size<b=
r>
&gt; will resolves multiple out of memory issues observed in PowerPC.<br>
&gt; <br>
&gt; Failure details (GRUB2 debugs):<br>
&gt; <br>
&gt; kern/ieee1275/init.c:550: mm requested region of size 8513000, flags 1=
<br>
&gt; kern/ieee1275/init.c:563: Cannot satisfy allocation and retain minimum=
 runtime<br>
&gt; space<br>
&gt; kern/ieee1275/init.c:550: mm requested region of size 8513000, flags 0=
<br>
&gt; kern/ieee1275/init.c:563: Cannot satisfy allocation and retain minimum=
 runtime<br>
&gt; space<br>
&gt; kern/file.c:215: Closing `/ppc/ppc64/initrd.img&#39; ...<br>
&gt; kern/disk.c:297: Closing<br>
&gt; `ieee1275//vdevice/v-scsi<br>
&gt; @30000067/disk@8300000000000000&#39;...<br>
&gt; kern/disk.c:311: Closing<br>
&gt; `ieee1275//vdevice/v-scsi<br>
&gt; @30000067/disk@8300000000000000&#39; succeeded.<br>
&gt; kern/file.c:225: Closing `/ppc/ppc64/initrd.img&#39; failed with 3.<br=
>
&gt; kern/file.c:148: Opening `/ppc/ppc64/initrd.img&#39; succeeded.<br>
&gt; error: ../../grub-core/kern/mm.c:552:out of memory.<br>
&gt; <br>
&gt; Signed-off-by: Avnish Chouhan &lt;<a href=3D"mailto:avnish@linux.ibm.c=
om" target=3D"_blank">avnish@linux.ibm.com</a>&gt;<br>
&gt; ---<br>
&gt;=C2=A0 grub-core/kern/ieee1275/init.c | 33 ++++++++++++++++++++++++++++=
+----<br>
&gt;=C2=A0 1 file changed, 29 insertions(+), 4 deletions(-)<br>
&gt; <br>
&gt; diff --git a/grub-core/kern/ieee1275/init.c b/grub-core/kern/ieee1275/=
init.c<br>
&gt; index dfbd0b8..502ebf1 100644<br>
&gt; --- a/grub-core/kern/ieee1275/init.c<br>
&gt; +++ b/grub-core/kern/ieee1275/init.c<br>
&gt; @@ -852,7 +852,7 @@ grub_ieee1275_ibm_cas (void)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .vec1 =3D 0x80, /* ignore */<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .vec2_size =3D 1 + sizeof (struct option_vector2) =
- 2,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .vec2 =3D {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 0, 0, -1, -1, -1, -1, -1, 512, -1, 0, 48<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 0, 0, -1, -1, -1, -1, -1, 768, -1, 0, 48<br>
&gt;=C2=A0 =C2=A0 =C2=A0 },<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .vec3_size =3D 2 - 1,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 .vec3 =3D 0x00e0, /* ask for FP + VMX + DFP but do=
n&#39;t halt if unsatisfied */<br>
&gt; @@ -889,6 +889,10 @@ grub_claim_heap (void)<br>
&gt;=C2=A0 {<br>
&gt;=C2=A0 =C2=A0 grub_err_t err;<br>
&gt;=C2=A0 =C2=A0 grub_uint32_t total =3D HEAP_MAX_SIZE;<br>
&gt; +#if defined(__powerpc__)<br>
&gt; +=C2=A0 grub_uint32_t ibm_ca_support_reboot;<br>
&gt; +=C2=A0 grub_ssize_t actual;<br>
&gt; +#endif<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 =C2=A0 err =3D grub_ieee1275_total_mem (&amp;rmo_top);<br>
&gt;=C2=A0 <br>
&gt; @@ -901,11 +905,32 @@ grub_claim_heap (void)<br>
&gt;=C2=A0 =C2=A0 =C2=A0 grub_mm_add_region_fn =3D grub_ieee1275_mm_add_reg=
ion;<br>
&gt;=C2=A0 <br>
&gt;=C2=A0 #if defined(__powerpc__)<br>
&gt; +=C2=A0 /* Check if it&#39;s a CAS reboot with below property. If so, =
we will skip CAS call */<br>
&gt; +=C2=A0 ibm_ca_support_reboot =3D 0;<br>
&gt; +=C2=A0 if (grub_ieee1275_get_integer_property (grub_ieee1275_chosen,<=
br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &quot;ibm,client-architecture-support-reboot&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &amp;ibm_ca_support_reboot,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 sizeof (ibm_ca_support_reboot),<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=
=A0 &amp;actual) &gt;=3D 0)<br>
&gt; +=C2=A0 =C2=A0 grub_dprintf (&quot;ieee1275&quot;, &quot;ibm,client-ar=
chitecture-support-reboot: %u\n&quot;,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 ibm_ca=
_support_reboot);<br>
&gt; +<br>
&gt;=C2=A0 =C2=A0 if (grub_ieee1275_test_flag (GRUB_IEEE1275_FLAG_CAN_TRY_C=
AS_FOR_MORE_MEMORY))<br>
&gt;=C2=A0 =C2=A0 =C2=A0 {<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 /* if we have an error, don&#39;t call CAS, just=
 hope for the best */<br>
&gt; -=C2=A0 =C2=A0 =C2=A0 if (err =3D=3D GRUB_ERR_NONE &amp;&amp; rmo_top =
&lt; (512 * 1024 * 1024))<br>
&gt; -=C2=A0 =C2=A0 =C2=A0grub_ieee1275_ibm_cas ();<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 /*<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* If we have an error or the reboot is det=
ected as CAS reboot,<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* don&#39;t call CAS, just hope for the be=
st.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* Along with the above, if the rmo_top is =
512 MB or above. We<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* will skip the CAS call. Though if we cal=
l CAS, the rmo_top will<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* be set to 768 MB via CAS Vector2. This c=
ondition is required to avoid the<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* issue where the older Linux kernels are =
still using rmo_top as 512 MB.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* Calling CAS when rmo_top is less then 76=
8 MB will result in a issue<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* where we won&#39;t be able to boot to a =
newer kernel and continue to<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0* boot with older kernel having rmo_top as=
 512 MB.<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0*/<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 if (!ibm_ca_support_reboot &amp;&amp; err =3D=3D=
 GRUB_ERR_NONE<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 &amp;&amp; rmo_top &lt; (512 * 102=
4 * 1024))<br>
&gt; +=C2=A0 =C2=A0 =C2=A0 =C2=A0 grub_ieee1275_ibm_cas ();<br>
&gt;=C2=A0 =C2=A0 =C2=A0 }<br>
&gt;=C2=A0 #endif<br>
&gt;=C2=A0 <br>
&gt; -- <br>
&gt; 2.39.3<br>
&gt; <br>
&gt;<br>
LGTM<br>
Reviewed-by: Mukesh Kumar Chaurasiya &lt;<a href=3D"mailto:mchauras@linux.i=
bm.com" target=3D"_blank">mchauras@linux.ibm.com</a>&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--0000000000002352c3062e7049eb--



--===============8105807398916302138==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8105807398916302138==--


