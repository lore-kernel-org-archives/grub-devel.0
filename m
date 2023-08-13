Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 12ED5C001DB
	for <grub-devel@archiver.kernel.org>; Sun, 13 Aug 2023 13:18:59 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVAzG-0004P7-Fp; Sun, 13 Aug 2023 09:18:30 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <joelnaya99@gmail.com>)
 id 1qVAzF-0004OX-16
 for grub-devel@gnu.org; Sun, 13 Aug 2023 09:18:29 -0400
Received: from mail-lj1-x22d.google.com ([2a00:1450:4864:20::22d])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <joelnaya99@gmail.com>)
 id 1qVAzC-0006PG-2l
 for grub-devel@gnu.org; Sun, 13 Aug 2023 09:18:28 -0400
Received: by mail-lj1-x22d.google.com with SMTP id
 38308e7fff4ca-2b9bb097c1bso51962281fa.0
 for <grub-devel@gnu.org>; Sun, 13 Aug 2023 06:18:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1691932703; x=1692537503;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc:subject:date:message-id:reply-to;
 bh=OPPvliJ+E8UCN1j1qk/kFYMOEknvCuivKfjYILSDPYQ=;
 b=N/G+e1MEnrj4jwYQlvvNXuOYxukzTOTZz37cX6/Xs46tjgiYy73J0dQMCUaKUVF3KA
 Sb5HIbW5EaM2gL+pclAIpi1QP4CrsJwJViD7hLwb+b80lyMBu0M5y8n6PzUHgshgXfTF
 Fa7LqA8y3RM+Pw42isyYRvMv6WPYIc9zt5HECLNcFMtZxKnXPVDFgis4/Y69m0+I3pb1
 wolv3+mo3YMD3IKx14SQ4tiv7Ip67skep5aapwnc3NGV28u/AKat9+SDRIzWNUHRoBQp
 ifqtHrs4nOq5Chsw2LEubIuLgJBG8p7SwdDVr1qknFaSrDjm3W1oGh71plfmy6iHJ2pR
 KjIw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691932703; x=1692537503;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to;
 bh=OPPvliJ+E8UCN1j1qk/kFYMOEknvCuivKfjYILSDPYQ=;
 b=aoM2JNV97i1dKBmBk47wnwpXZdXEmZwmKrNGEX6SixHCItk520S/iP/o1dA7EP6nKf
 M3LXJIG7BamP/Yaj0Bq5ul+nNbR3bQsYH2SpBpDZMP92qELx8+JL0qHAmpha2sfswPM2
 jJTDeelShVOIQD9xhatHDiJjFd8Mt2tXpcbwi147nbNlzvdm2B+ynz6IeQAhwEvmXCoy
 R3dGJUepzEV4r1raxP0JBPoLuEfwpmRVLD5wwHeL86yNrw3tRWTo9qCNYL/cfBiL8gjW
 JMF6kxXoeZQ6lPvEwMg7N562atP70nz/E7+3haTi+JYnXcK8GGQU9pMvk4Km79U5NUQD
 Mg0w==
X-Gm-Message-State: AOJu0Yw0wTwY9RonVFKOWvdsw4m2+sK4Xdy1xdLHe3dxG4a1RF3sTqFA
 R2nHoytjS3mVHXUy01UsXWqAZ03OCyD0LgLBLQ4YiS/RjSnZ0g==
X-Google-Smtp-Source: AGHT+IGxKljtU0795asm0VuXRqwmqHNrgmWS833Hfbj30b5mOYXR+8J6tLF1cMX1xDOj1KGkBGGIORQAJQGxLe975wc=
X-Received: by 2002:a05:651c:1023:b0:2b9:eb9d:cc53 with SMTP id
 w3-20020a05651c102300b002b9eb9dcc53mr4889485ljm.42.1691932702920; Sun, 13 Aug
 2023 06:18:22 -0700 (PDT)
MIME-Version: 1.0
References: <mailman.2195.1691912823.1170.grub-devel@gnu.org>
In-Reply-To: <mailman.2195.1691912823.1170.grub-devel@gnu.org>
From: Joel Naya <joelnaya99@gmail.com>
Date: Sun, 13 Aug 2023 18:48:11 +0530
Message-ID: <CAKO4L29F+ehoB2wMhrUKTzV1HJEzG1Q_P_4jSWzcTyQ6Z4=a0Q@mail.gmail.com>
Subject: Re: Grub-devel Digest, Vol 234, Issue 14
To: grub-devel@gnu.org
Received-SPF: pass client-ip=2a00:1450:4864:20::22d;
 envelope-from=joelnaya99@gmail.com; helo=mail-lj1-x22d.google.com
X-Spam_score_int: -17
X-Spam_score: -1.8
X-Spam_bar: -
X-Spam_report: (-1.8 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 FREEMAIL_ENVFROM_END_DIGIT=0.25, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============6804589340152771310=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============6804589340152771310==
Content-Type: multipart/alternative; boundary="000000000000bdd56f0602cdc717"

--000000000000bdd56f0602cdc717
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

help

On Sun, Aug 13, 2023 at 1:17=E2=80=AFPM <grub-devel-request@gnu.org> wrote:

> Send Grub-devel mailing list submissions to
>         grub-devel@gnu.org
>
> To subscribe or unsubscribe via the World Wide Web, visit
>         https://lists.gnu.org/mailman/listinfo/grub-devel
> or, via email, send a message with subject or body 'help' to
>         grub-devel-request@gnu.org
>
> You can reach the person managing the list at
>         grub-devel-owner@gnu.org
>
> When replying, please edit your Subject line so it is more specific
> than "Re: Contents of Grub-devel digest..."
>
>
> Today's Topics:
>
>    1. Re: [PATCH v9 02/11] Unify GUID types
>       (Vladimir 'phcoder' Serbinenko)
>
>
> ----------------------------------------------------------------------
>
> Message: 1
> Date: Sun, 13 Aug 2023 09:46:45 +0200
> From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
> To: Pedro Miguel Justo <pmsjt@texair.net>
> Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>,  The
>         development of GNU GRUB <grub-devel@gnu.org>, Oliver Steffen
>         <osteffen@redhat.com>,  Gerd Hoffmann <kraxel@redhat.com>, Frank
>         Scheiner <frank.scheiner@web.de>
> Subject: Re: [PATCH v9 02/11] Unify GUID types
> Message-ID:
>         <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=3D
> etjiR47qgJk6X1g@mail.gmail.com>
> Content-Type: text/plain; charset=3D"utf-8"
>
> Full analysis: gpt_partentry can be marked as aligned8. But following are
> problem:
> * protocols_per_handle may return unaligned guids
> * configuration_tables array may be unaligned. On efi32 every entry is 20
> bytes, so guids can't be 8-byte aligned
> * The worst offender is device path as it's packed, unpredictable and
> contains uuids.
> * Efiemu gets guid as argument and probably should be able to handle
> unaligned case. So far it's x86 only and we have no mmx and co so it's no=
t
> a problem right now unless we enable ubsan.
> All in all we do need packed guid type unless those are resolved. I attac=
h
> patches for testing. If they work, I'll rearrange them a bit
>
> Le dim. 13 ao=C3=BBt 2023, 05:27, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> a =C3=A9crit :
>
> >
> >
> > Le dim. 13 ao=C3=BBt 2023, 00:57, Pedro Miguel Justo <pmsjt@texair.net>=
 a
> > =C3=A9crit :
> >
> >>
> >>
> >> > On Aug 12, 2023, at 11:04, John Paul Adrian Glaubitz <
> >> glaubitz@physik.fu-berlin.de> wrote:
> >> >
> >> > Hi Daniel!
> >> >
> >> > On Fri, 2023-08-11 at 17:31 +0200, Daniel Kiper wrote:
> >> >> On Fri, Aug 11, 2023 at 04:10:14AM -0700, Oliver Steffen wrote:
> >> >>> Quoting John Paul Adrian Glaubitz (2023-08-11 10:32:17)
> >> >>>> Hi Oliver!
> >> >>>>
> >> >>>> On Fri, 2023-05-26 at 13:35 +0200, Oliver Steffen wrote:
> >> >>>>> There are 3 implementations of a GUID in Grub. Replace them with=
 a
> >> >>>>> common one, placed in types.h.
> >> >>>>>
> >> >>>>> It uses the "packed" flavor of the GUID structs, the alignment
> >> attribute
> >> >>>>> is dropped, since it is not required.
> >> >>>>>
> >> >>>>> Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> >> >>>>> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >> >>
> >> >> [...]
> >> >>
> >> >>>> According to [1], this change broke GRUB on ia64:
> >> >>>>
> >> >>>> Welcome to GRUB!
> >> >>>>
> >> >>>> 7 0 0x00006B 0x000000000000001E unexpected trap
> >> >>>> 7 0 0x000066 0x000000000000001E trap taken, number in ext PE
> >> >>>> 7 0 0x00003C 0x0000000000005A00 trap taken, offset in ext PE
> >> >>>>
> >> >>>> I assume this is because of the strict alignment requirements on
> >> ia64.
> >> >>>>
> >> >>>> Could you have a look?
> >> >>>
> >> >>> I am very sorry for this mistake.
> >> >>> My goal was to unify the two GUID types we had in grub but I misse=
d
> >> the
> >> >>> fact that in my "solution" the alignments are not correct in all
> >> cases.
> >> >>>
> >> >>> The quickest way out could be to revert the GUID unification and
> >> printf
> >> >>> format specifier commits:
> >> >>>
> >> >>> 6ad116e5f guid: Make use of GUID printf format specifier
> >> >>> f82dbf2bd kern/misc: Add a format specifier GUIDs
> >> >>> 06edd40db guid: Unify GUID types
> >> >>>
> >> >>> And use the explicit, long-winded format string for printing the
> GUID
> >> >>> in the bli module instead (added in the commits following those).
> >> >>>
> >> >>> I am open to suggestions / comments.
> >> >>
> >> >> Adrian, could you check what will happen when you add alignment to
> the
> >> >> grub_guid_t as it was suggested by Frank here [2]?
> >> >>
> >> >> Personally I would avoid adding another GUID type with just alignme=
nt
> >> >> requirement as the difference. Making one GUID type with always
> >> enforced
> >> >> alignment should not cost us a lot. Or we can enforce alignment on
> EFI
> >> >> platforms only.
> >> >
> >> > My Itanium hardware is not available for bootloader tests at the
> >> moment, so I would
> >> > like to ask Pedro Miguel Justo or Frank Scheiner to test the propose=
d
> >> fix.
> >>
> >>
> >> The reason that before this unification there were a packed and aligne=
d
> >> types suggest that the packed type was necessary in some cases. Frank
> had
> >> shared the concern against his own suggestion that changing the unifie=
d
> >> type to be aligned (as opposite to packed) would likely regress the
> cases
> >> where the packed might be needed/expected.
> >>
> >> Just for kicks, I gave it a try:
> >>
> >> ```
> >> diff --git a/include/grub/types.h b/include/grub/types.h
> >> index 0d96006fe..ff415c970 100644
> >> --- a/include/grub/types.h
> >> +++ b/include/grub/types.h
> >> @@ -376,7 +376,7 @@ struct grub_guid
> >>    grub_uint16_t data2;
> >>    grub_uint16_t data3;
> >>    grub_uint8_t data4[8];
> >> -} GRUB_PACKED;
> >> +} __attribute__ ((aligned(8)));
> >>  typedef struct grub_guid grub_guid_t;
> >>
> >>  #endif /* ! GRUB_TYPES_HEADER */
> >> ```
> >>
> >> As hypothesized, there are places where these structs (now unified) ar=
e
> >> expected to be packed, meaning to have an alignment of 1 (even smaller
> than
> >> the natural alignment of its larger member).
> >>
> >> One of the cases where the dependency is present is in the
> >> grub_gpt_partentry structure. This structure is packed and includes a
> GUID
> >> field. One struct of an enforced alignment =E2=80=99n=E2=80=99 cannot =
host a member with
> >> enforced alignment =E2=80=98m=E2=80=99 where m > n. Thus, an 8 byte al=
igned grub_guid
> >> cannot be hosted inside a 1 byte aligned grub_gpt_partentry:
> >>
> >
> > grub_gpt_partentry doesn't need
> >
> > GRUB_PACKED. To be on a safe side we can
> >
> > add compile time assert on its size
> >
> >
> >
> >> ```
> >> In file included from grub-core/disk/ldm.c:26:
> >> ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98st=
ruct
> >> grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-align=
ed]
> >>    70 | } GRUB_PACKED;
> >>       | ^
> >> ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98st=
ruct
> >> grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-align=
ed]
> >> ```
> >>
> >> Now, we could go this rabbit hole on and try to hack grub_gpt_partentr=
y,
> >> or special-case the GUID inside grub_gpt_partentry to be packed=E2=80=
=A6 but at
> >> which point will I just end up with the thing we were trying to avoid:
> more
> >> than one definition of GUID?
> >>
> >> >
> >> > Thanks,
> >> > Adrian
> >> >
> >> > --
> >> > .''`.  John Paul Adrian Glaubitz
> >> > : :' :  Debian Developer
> >> > `. `'   Physicist
> >> >  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
> >>
> >>
> -------------- next part --------------
> An HTML attachment was scrubbed...
> URL: <
> https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b10a33=
80/attachment.htm
> >
> -------------- next part --------------
> A non-text attachment was scrubbed...
> Name: 0002-Mark-grub_gpt_partentry-as-aligned-to-8-bytes.patch
> Type: text/x-diff
> Size: 723 bytes
> Desc: not available
> URL: <
> https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b10a33=
80/attachment.patch
> >
> -------------- next part --------------
> A non-text attachment was scrubbed...
> Name: 0001-Add-missing-static-qualifier.patch
> Type: text/x-diff
> Size: 644 bytes
> Desc: not available
> URL: <
> https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b10a33=
80/attachment-0001.patch
> >
> -------------- next part --------------
> A non-text attachment was scrubbed...
> Name: 0004-Add-compile-time-asserts-for-guid-and-gpt_partentry-.patch
> Type: text/x-diff
> Size: 821 bytes
> Desc: not available
> URL: <
> https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b10a33=
80/attachment-0002.patch
> >
> -------------- next part --------------
> A non-text attachment was scrubbed...
> Name: 0003-Split-aligned-and-packed-guids.patch
> Type: text/x-diff
> Size: 9171 bytes
> Desc: not available
> URL: <
> https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b10a33=
80/attachment-0003.patch
> >
> -------------- next part --------------
> A non-text attachment was scrubbed...
> Name: 0005-Fix-typo.patch
> Type: text/x-diff
> Size: 1078 bytes
> Desc: not available
> URL: <
> https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b10a33=
80/attachment-0004.patch
> >
>
> ------------------------------
>
> Subject: Digest Footer
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> ------------------------------
>
> End of Grub-devel Digest, Vol 234, Issue 14
> *******************************************
>

--000000000000bdd56f0602cdc717
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">help</div><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">On Sun, Aug 13, 2023 at 1:17=E2=80=AFPM &lt;<a href=3D=
"mailto:grub-devel-request@gnu.org">grub-devel-request@gnu.org</a>&gt; wrot=
e:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0=
.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Send Grub-dev=
el mailing list submissions to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel@gnu.org" target=3D=
"_blank">grub-devel@gnu.org</a><br>
<br>
To subscribe or unsubscribe via the World Wide Web, visit<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"https://lists.gnu.org/mailman/listin=
fo/grub-devel" rel=3D"noreferrer" target=3D"_blank">https://lists.gnu.org/m=
ailman/listinfo/grub-devel</a><br>
or, via email, send a message with subject or body &#39;help&#39; to<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-request@gnu.org" t=
arget=3D"_blank">grub-devel-request@gnu.org</a><br>
<br>
You can reach the person managing the list at<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 <a href=3D"mailto:grub-devel-owner@gnu.org" tar=
get=3D"_blank">grub-devel-owner@gnu.org</a><br>
<br>
When replying, please edit your Subject line so it is more specific<br>
than &quot;Re: Contents of Grub-devel digest...&quot;<br>
<br>
<br>
Today&#39;s Topics:<br>
<br>
=C2=A0 =C2=A01. Re: [PATCH v9 02/11] Unify GUID types<br>
=C2=A0 =C2=A0 =C2=A0 (Vladimir &#39;phcoder&#39; Serbinenko)<br>
<br>
<br>
----------------------------------------------------------------------<br>
<br>
Message: 1<br>
Date: Sun, 13 Aug 2023 09:46:45 +0200<br>
From: &quot;Vladimir &#39;phcoder&#39; Serbinenko&quot; &lt;<a href=3D"mail=
to:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a>&gt;<br>
To: Pedro Miguel Justo &lt;<a href=3D"mailto:pmsjt@texair.net" target=3D"_b=
lank">pmsjt@texair.net</a>&gt;<br>
Cc: John Paul Adrian Glaubitz &lt;<a href=3D"mailto:glaubitz@physik.fu-berl=
in.de" target=3D"_blank">glaubitz@physik.fu-berlin.de</a>&gt;,=C2=A0 The<br=
>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 development of GNU GRUB &lt;<a href=3D"mailto:g=
rub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.org</a>&gt;, Oliver Ste=
ffen<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;<a href=3D"mailto:osteffen@redhat.com" targ=
et=3D"_blank">osteffen@redhat.com</a>&gt;,=C2=A0 Gerd Hoffmann &lt;<a href=
=3D"mailto:kraxel@redhat.com" target=3D"_blank">kraxel@redhat.com</a>&gt;, =
Frank<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 Scheiner &lt;<a href=3D"mailto:frank.scheiner@w=
eb.de" target=3D"_blank">frank.scheiner@web.de</a>&gt;<br>
Subject: Re: [PATCH v9 02/11] Unify GUID types<br>
Message-ID:<br>
=C2=A0 =C2=A0 =C2=A0 =C2=A0 &lt;CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=3D<a hr=
ef=3D"mailto:etjiR47qgJk6X1g@mail.gmail.com" target=3D"_blank">etjiR47qgJk6=
X1g@mail.gmail.com</a>&gt;<br>
Content-Type: text/plain; charset=3D&quot;utf-8&quot;<br>
<br>
Full analysis: gpt_partentry can be marked as aligned8. But following are<b=
r>
problem:<br>
* protocols_per_handle may return unaligned guids<br>
* configuration_tables array may be unaligned. On efi32 every entry is 20<b=
r>
bytes, so guids can&#39;t be 8-byte aligned<br>
* The worst offender is device path as it&#39;s packed, unpredictable and<b=
r>
contains uuids.<br>
* Efiemu gets guid as argument and probably should be able to handle<br>
unaligned case. So far it&#39;s x86 only and we have no mmx and co so it&#3=
9;s not<br>
a problem right now unless we enable ubsan.<br>
All in all we do need packed guid type unless those are resolved. I attach<=
br>
patches for testing. If they work, I&#39;ll rearrange them a bit<br>
<br>
Le dim. 13 ao=C3=BBt 2023, 05:27, Vladimir &#39;phcoder&#39; Serbinenko &lt=
;<br>
<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank">phcoder@gmail.com</a=
>&gt; a =C3=A9crit :<br>
<br>
&gt;<br>
&gt;<br>
&gt; Le dim. 13 ao=C3=BBt 2023, 00:57, Pedro Miguel Justo &lt;<a href=3D"ma=
ilto:pmsjt@texair.net" target=3D"_blank">pmsjt@texair.net</a>&gt; a<br>
&gt; =C3=A9crit :<br>
&gt;<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; &gt; On Aug 12, 2023, at 11:04, John Paul Adrian Glaubitz &lt;<br>
&gt;&gt; <a href=3D"mailto:glaubitz@physik.fu-berlin.de" target=3D"_blank">=
glaubitz@physik.fu-berlin.de</a>&gt; wrote:<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Hi Daniel!<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; On Fri, 2023-08-11 at 17:31 +0200, Daniel Kiper wrote:<br>
&gt;&gt; &gt;&gt; On Fri, Aug 11, 2023 at 04:10:14AM -0700, Oliver Steffen =
wrote:<br>
&gt;&gt; &gt;&gt;&gt; Quoting John Paul Adrian Glaubitz (2023-08-11 10:32:1=
7)<br>
&gt;&gt; &gt;&gt;&gt;&gt; Hi Oliver!<br>
&gt;&gt; &gt;&gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt;&gt; On Fri, 2023-05-26 at 13:35 +0200, Oliver Steffen=
 wrote:<br>
&gt;&gt; &gt;&gt;&gt;&gt;&gt; There are 3 implementations of a GUID in Grub=
. Replace them with a<br>
&gt;&gt; &gt;&gt;&gt;&gt;&gt; common one, placed in types.h.<br>
&gt;&gt; &gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt;&gt;&gt; It uses the &quot;packed&quot; flavor of the =
GUID structs, the alignment<br>
&gt;&gt; attribute<br>
&gt;&gt; &gt;&gt;&gt;&gt;&gt; is dropped, since it is not required.<br>
&gt;&gt; &gt;&gt;&gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt;&gt;&gt; Signed-off-by: Oliver Steffen &lt;<a href=3D"=
mailto:osteffen@redhat.com" target=3D"_blank">osteffen@redhat.com</a>&gt;<b=
r>
&gt;&gt; &gt;&gt;&gt;&gt;&gt; Reviewed-by: Daniel Kiper &lt;<a href=3D"mail=
to:daniel.kiper@oracle.com" target=3D"_blank">daniel.kiper@oracle.com</a>&g=
t;<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; [...]<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt;&gt; According to [1], this change broke GRUB on ia64:=
<br>
&gt;&gt; &gt;&gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt;&gt; Welcome to GRUB!<br>
&gt;&gt; &gt;&gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt;&gt; 7 0 0x00006B 0x000000000000001E unexpected trap<b=
r>
&gt;&gt; &gt;&gt;&gt;&gt; 7 0 0x000066 0x000000000000001E trap taken, numbe=
r in ext PE<br>
&gt;&gt; &gt;&gt;&gt;&gt; 7 0 0x00003C 0x0000000000005A00 trap taken, offse=
t in ext PE<br>
&gt;&gt; &gt;&gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt;&gt; I assume this is because of the strict alignment =
requirements on<br>
&gt;&gt; ia64.<br>
&gt;&gt; &gt;&gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt;&gt; Could you have a look?<br>
&gt;&gt; &gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt; I am very sorry for this mistake.<br>
&gt;&gt; &gt;&gt;&gt; My goal was to unify the two GUID types we had in gru=
b but I missed<br>
&gt;&gt; the<br>
&gt;&gt; &gt;&gt;&gt; fact that in my &quot;solution&quot; the alignments a=
re not correct in all<br>
&gt;&gt; cases.<br>
&gt;&gt; &gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt; The quickest way out could be to revert the GUID unif=
ication and<br>
&gt;&gt; printf<br>
&gt;&gt; &gt;&gt;&gt; format specifier commits:<br>
&gt;&gt; &gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt; 6ad116e5f guid: Make use of GUID printf format specif=
ier<br>
&gt;&gt; &gt;&gt;&gt; f82dbf2bd kern/misc: Add a format specifier GUIDs<br>
&gt;&gt; &gt;&gt;&gt; 06edd40db guid: Unify GUID types<br>
&gt;&gt; &gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt; And use the explicit, long-winded format string for p=
rinting the GUID<br>
&gt;&gt; &gt;&gt;&gt; in the bli module instead (added in the commits follo=
wing those).<br>
&gt;&gt; &gt;&gt;&gt;<br>
&gt;&gt; &gt;&gt;&gt; I am open to suggestions / comments.<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Adrian, could you check what will happen when you add ali=
gnment to the<br>
&gt;&gt; &gt;&gt; grub_guid_t as it was suggested by Frank here [2]?<br>
&gt;&gt; &gt;&gt;<br>
&gt;&gt; &gt;&gt; Personally I would avoid adding another GUID type with ju=
st alignment<br>
&gt;&gt; &gt;&gt; requirement as the difference. Making one GUID type with =
always<br>
&gt;&gt; enforced<br>
&gt;&gt; &gt;&gt; alignment should not cost us a lot. Or we can enforce ali=
gnment on EFI<br>
&gt;&gt; &gt;&gt; platforms only.<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; My Itanium hardware is not available for bootloader tests at =
the<br>
&gt;&gt; moment, so I would<br>
&gt;&gt; &gt; like to ask Pedro Miguel Justo or Frank Scheiner to test the =
proposed<br>
&gt;&gt; fix.<br>
&gt;&gt;<br>
&gt;&gt;<br>
&gt;&gt; The reason that before this unification there were a packed and al=
igned<br>
&gt;&gt; types suggest that the packed type was necessary in some cases. Fr=
ank had<br>
&gt;&gt; shared the concern against his own suggestion that changing the un=
ified<br>
&gt;&gt; type to be aligned (as opposite to packed) would likely regress th=
e cases<br>
&gt;&gt; where the packed might be needed/expected.<br>
&gt;&gt;<br>
&gt;&gt; Just for kicks, I gave it a try:<br>
&gt;&gt;<br>
&gt;&gt; ```<br>
&gt;&gt; diff --git a/include/grub/types.h b/include/grub/types.h<br>
&gt;&gt; index 0d96006fe..ff415c970 100644<br>
&gt;&gt; --- a/include/grub/types.h<br>
&gt;&gt; +++ b/include/grub/types.h<br>
&gt;&gt; @@ -376,7 +376,7 @@ struct grub_guid<br>
&gt;&gt;=C2=A0 =C2=A0 grub_uint16_t data2;<br>
&gt;&gt;=C2=A0 =C2=A0 grub_uint16_t data3;<br>
&gt;&gt;=C2=A0 =C2=A0 grub_uint8_t data4[8];<br>
&gt;&gt; -} GRUB_PACKED;<br>
&gt;&gt; +} __attribute__ ((aligned(8)));<br>
&gt;&gt;=C2=A0 typedef struct grub_guid grub_guid_t;<br>
&gt;&gt;<br>
&gt;&gt;=C2=A0 #endif /* ! GRUB_TYPES_HEADER */<br>
&gt;&gt; ```<br>
&gt;&gt;<br>
&gt;&gt; As hypothesized, there are places where these structs (now unified=
) are<br>
&gt;&gt; expected to be packed, meaning to have an alignment of 1 (even sma=
ller than<br>
&gt;&gt; the natural alignment of its larger member).<br>
&gt;&gt;<br>
&gt;&gt; One of the cases where the dependency is present is in the<br>
&gt;&gt; grub_gpt_partentry structure. This structure is packed and include=
s a GUID<br>
&gt;&gt; field. One struct of an enforced alignment =E2=80=99n=E2=80=99 can=
not host a member with<br>
&gt;&gt; enforced alignment =E2=80=98m=E2=80=99 where m &gt; n. Thus, an 8 =
byte aligned grub_guid<br>
&gt;&gt; cannot be hosted inside a 1 byte aligned grub_gpt_partentry:<br>
&gt;&gt;<br>
&gt;<br>
&gt; grub_gpt_partentry doesn&#39;t need<br>
&gt;<br>
&gt; GRUB_PACKED. To be on a safe side we can<br>
&gt;<br>
&gt; add compile time assert on its size<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt;&gt; ```<br>
&gt;&gt; In file included from grub-core/disk/ldm.c:26:<br>
&gt;&gt; ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=
=98struct<br>
&gt;&gt; grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-a=
ligned]<br>
&gt;&gt;=C2=A0 =C2=A0 70 | } GRUB_PACKED;<br>
&gt;&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0| ^<br>
&gt;&gt; ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=
=98struct<br>
&gt;&gt; grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-a=
ligned]<br>
&gt;&gt; ```<br>
&gt;&gt;<br>
&gt;&gt; Now, we could go this rabbit hole on and try to hack grub_gpt_part=
entry,<br>
&gt;&gt; or special-case the GUID inside grub_gpt_partentry to be packed=E2=
=80=A6 but at<br>
&gt;&gt; which point will I just end up with the thing we were trying to av=
oid: more<br>
&gt;&gt; than one definition of GUID?<br>
&gt;&gt;<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; Thanks,<br>
&gt;&gt; &gt; Adrian<br>
&gt;&gt; &gt;<br>
&gt;&gt; &gt; --<br>
&gt;&gt; &gt; .&#39;&#39;`.=C2=A0 John Paul Adrian Glaubitz<br>
&gt;&gt; &gt; : :&#39; :=C2=A0 Debian Developer<br>
&gt;&gt; &gt; `. `&#39;=C2=A0 =C2=A0Physicist<br>
&gt;&gt; &gt;=C2=A0 `-=C2=A0 =C2=A0 GPG: 62FF 8A75 84E0 2956 9546=C2=A0 000=
6 7426 3B37 F5B5 F913<br>
&gt;&gt;<br>
&gt;&gt;<br>
-------------- next part --------------<br>
An HTML attachment was scrubbed...<br>
URL: &lt;<a href=3D"https://lists.gnu.org/archive/html/grub-devel/attachmen=
ts/20230813/b10a3380/attachment.htm" rel=3D"noreferrer" target=3D"_blank">h=
ttps://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b10a3380/=
attachment.htm</a>&gt;<br>
-------------- next part --------------<br>
A non-text attachment was scrubbed...<br>
Name: 0002-Mark-grub_gpt_partentry-as-aligned-to-8-bytes.patch<br>
Type: text/x-diff<br>
Size: 723 bytes<br>
Desc: not available<br>
URL: &lt;<a href=3D"https://lists.gnu.org/archive/html/grub-devel/attachmen=
ts/20230813/b10a3380/attachment.patch" rel=3D"noreferrer" target=3D"_blank"=
>https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b10a338=
0/attachment.patch</a>&gt;<br>
-------------- next part --------------<br>
A non-text attachment was scrubbed...<br>
Name: 0001-Add-missing-static-qualifier.patch<br>
Type: text/x-diff<br>
Size: 644 bytes<br>
Desc: not available<br>
URL: &lt;<a href=3D"https://lists.gnu.org/archive/html/grub-devel/attachmen=
ts/20230813/b10a3380/attachment-0001.patch" rel=3D"noreferrer" target=3D"_b=
lank">https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b1=
0a3380/attachment-0001.patch</a>&gt;<br>
-------------- next part --------------<br>
A non-text attachment was scrubbed...<br>
Name: 0004-Add-compile-time-asserts-for-guid-and-gpt_partentry-.patch<br>
Type: text/x-diff<br>
Size: 821 bytes<br>
Desc: not available<br>
URL: &lt;<a href=3D"https://lists.gnu.org/archive/html/grub-devel/attachmen=
ts/20230813/b10a3380/attachment-0002.patch" rel=3D"noreferrer" target=3D"_b=
lank">https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b1=
0a3380/attachment-0002.patch</a>&gt;<br>
-------------- next part --------------<br>
A non-text attachment was scrubbed...<br>
Name: 0003-Split-aligned-and-packed-guids.patch<br>
Type: text/x-diff<br>
Size: 9171 bytes<br>
Desc: not available<br>
URL: &lt;<a href=3D"https://lists.gnu.org/archive/html/grub-devel/attachmen=
ts/20230813/b10a3380/attachment-0003.patch" rel=3D"noreferrer" target=3D"_b=
lank">https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b1=
0a3380/attachment-0003.patch</a>&gt;<br>
-------------- next part --------------<br>
A non-text attachment was scrubbed...<br>
Name: 0005-Fix-typo.patch<br>
Type: text/x-diff<br>
Size: 1078 bytes<br>
Desc: not available<br>
URL: &lt;<a href=3D"https://lists.gnu.org/archive/html/grub-devel/attachmen=
ts/20230813/b10a3380/attachment-0004.patch" rel=3D"noreferrer" target=3D"_b=
lank">https://lists.gnu.org/archive/html/grub-devel/attachments/20230813/b1=
0a3380/attachment-0004.patch</a>&gt;<br>
<br>
------------------------------<br>
<br>
Subject: Digest Footer<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
<br>
------------------------------<br>
<br>
End of Grub-devel Digest, Vol 234, Issue 14<br>
*******************************************<br>
</blockquote></div>

--000000000000bdd56f0602cdc717--


--===============6804589340152771310==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6804589340152771310==--

