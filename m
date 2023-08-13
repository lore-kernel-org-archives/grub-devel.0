Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id EF142EB64DD
	for <grub-devel@archiver.kernel.org>; Sun, 13 Aug 2023 03:28:22 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qV1lZ-0005iH-Lb; Sat, 12 Aug 2023 23:27:45 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qV1lX-0005hu-7i
 for grub-devel@gnu.org; Sat, 12 Aug 2023 23:27:43 -0400
Received: from mail-ua1-x92e.google.com ([2607:f8b0:4864:20::92e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qV1lV-0003SH-5c
 for grub-devel@gnu.org; Sat, 12 Aug 2023 23:27:42 -0400
Received: by mail-ua1-x92e.google.com with SMTP id
 a1e0cc1a2514c-79a46f02d45so1002492241.0
 for <grub-devel@gnu.org>; Sat, 12 Aug 2023 20:27:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1691897260; x=1692502060;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=TotIcwbxvg4fi4TZq7tKMBMxfdmlI/kqXXy9GjfVHyI=;
 b=anfIw5R9oaiv95eH7EW/BkC7iemd28wJ7SqsXUBVRKQAkW9h3NwiLQ+UV6bFZg1EIF
 CqwskQgPSAeLSIgyVRCKJz/Ha/RwBo8YrXbfkmVWl4ekO7jkpCmnHlrr8G79UsPf8G2P
 UJDvKspMw2Ll0Tnq5wszVN7PPF3Gf+m4iZonUxNd1AqSrVP6jv9RHVVHhiiO5YQ1uWqP
 rgGAqQT1iq342bjRJXu2CKaziI3vgJXrHuLeaKt10MrEDbGRS3bebQ23PKeNYg4BhqK9
 YWMjmJdXxjdfbWIqHRtq2EsKrfoV2DvxzpTaNOXn0ovQEXvfRzHW0Gc1HkeQ5v0JiCj2
 pGQA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691897260; x=1692502060;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=TotIcwbxvg4fi4TZq7tKMBMxfdmlI/kqXXy9GjfVHyI=;
 b=YDDkVUy+d4sors+uGm68ltaXhN73PkgJpLKkvcPtdJph0+qGV+e80TMnRaaXtbp8XT
 j+x4n10Il7LphMhsMo1GwCWFjVoqjLJ7W8uCY2dY6q4DzekUch5MXvXAlBPRkKYPO5B9
 /nGS0z7PREt7tklTV5efx9S4Eb1vOYQVPghGk63x24QrEX5KZjgwBhwbP+HOCtqFaA87
 dGz/80l42IOVhOvrozxw5P+tp78dC5vLFYDcg/gIg/WwZNklSIFMGfrmlMrsloMLjH3a
 TSLkmrwm6qrak4shFAyHvPDv4kDYAGJZFrEEGPBHERDiIo18iteu+XQtPhQpQ5RNL+03
 yZbA==
X-Gm-Message-State: AOJu0YxLbHVjIw5e3iU1YRmiHl222Llw/hZReYFhBrtxD1R1qKz+JxYH
 vG4z4JakGsQMQsHYh5efERsWknoREAVU9XCiD0g=
X-Google-Smtp-Source: AGHT+IF97ERGKJjICAzKpwtpHhH9suhnCmu34r3Luh/bw4zPfvN2lEoTqUB006R9guXDsr0Tay31nDVaWzaQrfZJu40=
X-Received: by 2002:a1f:bd49:0:b0:487:1bc8:4638 with SMTP id
 n70-20020a1fbd49000000b004871bc84638mr7729406vkf.0.1691897259585; Sat, 12 Aug
 2023 20:27:39 -0700 (PDT)
MIME-Version: 1.0
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
In-Reply-To: <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 13 Aug 2023 05:27:30 +0200
Message-ID: <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Pedro Miguel Justo <pmsjt@texair.net>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Oliver Steffen <osteffen@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, Frank Scheiner <frank.scheiner@web.de>
Received-SPF: pass client-ip=2607:f8b0:4864:20::92e;
 envelope-from=phcoder@gmail.com; helo=mail-ua1-x92e.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============1693141875055477213=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1693141875055477213==
Content-Type: multipart/alternative; boundary="0000000000002778ea0602c587c0"

--0000000000002778ea0602c587c0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le dim. 13 ao=C3=BBt 2023, 00:57, Pedro Miguel Justo <pmsjt@texair.net> a =
=C3=A9crit :

>
>
> > On Aug 12, 2023, at 11:04, John Paul Adrian Glaubitz <
> glaubitz@physik.fu-berlin.de> wrote:
> >
> > Hi Daniel!
> >
> > On Fri, 2023-08-11 at 17:31 +0200, Daniel Kiper wrote:
> >> On Fri, Aug 11, 2023 at 04:10:14AM -0700, Oliver Steffen wrote:
> >>> Quoting John Paul Adrian Glaubitz (2023-08-11 10:32:17)
> >>>> Hi Oliver!
> >>>>
> >>>> On Fri, 2023-05-26 at 13:35 +0200, Oliver Steffen wrote:
> >>>>> There are 3 implementations of a GUID in Grub. Replace them with a
> >>>>> common one, placed in types.h.
> >>>>>
> >>>>> It uses the "packed" flavor of the GUID structs, the alignment
> attribute
> >>>>> is dropped, since it is not required.
> >>>>>
> >>>>> Signed-off-by: Oliver Steffen <osteffen@redhat.com>
> >>>>> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >>
> >> [...]
> >>
> >>>> According to [1], this change broke GRUB on ia64:
> >>>>
> >>>> Welcome to GRUB!
> >>>>
> >>>> 7 0 0x00006B 0x000000000000001E unexpected trap
> >>>> 7 0 0x000066 0x000000000000001E trap taken, number in ext PE
> >>>> 7 0 0x00003C 0x0000000000005A00 trap taken, offset in ext PE
> >>>>
> >>>> I assume this is because of the strict alignment requirements on ia6=
4.
> >>>>
> >>>> Could you have a look?
> >>>
> >>> I am very sorry for this mistake.
> >>> My goal was to unify the two GUID types we had in grub but I missed t=
he
> >>> fact that in my "solution" the alignments are not correct in all case=
s.
> >>>
> >>> The quickest way out could be to revert the GUID unification and prin=
tf
> >>> format specifier commits:
> >>>
> >>> 6ad116e5f guid: Make use of GUID printf format specifier
> >>> f82dbf2bd kern/misc: Add a format specifier GUIDs
> >>> 06edd40db guid: Unify GUID types
> >>>
> >>> And use the explicit, long-winded format string for printing the GUID
> >>> in the bli module instead (added in the commits following those).
> >>>
> >>> I am open to suggestions / comments.
> >>
> >> Adrian, could you check what will happen when you add alignment to the
> >> grub_guid_t as it was suggested by Frank here [2]?
> >>
> >> Personally I would avoid adding another GUID type with just alignment
> >> requirement as the difference. Making one GUID type with always enforc=
ed
> >> alignment should not cost us a lot. Or we can enforce alignment on EFI
> >> platforms only.
> >
> > My Itanium hardware is not available for bootloader tests at the moment=
,
> so I would
> > like to ask Pedro Miguel Justo or Frank Scheiner to test the proposed
> fix.
>
>
> The reason that before this unification there were a packed and aligned
> types suggest that the packed type was necessary in some cases. Frank had
> shared the concern against his own suggestion that changing the unified
> type to be aligned (as opposite to packed) would likely regress the cases
> where the packed might be needed/expected.
>
> Just for kicks, I gave it a try:
>
> ```
> diff --git a/include/grub/types.h b/include/grub/types.h
> index 0d96006fe..ff415c970 100644
> --- a/include/grub/types.h
> +++ b/include/grub/types.h
> @@ -376,7 +376,7 @@ struct grub_guid
>    grub_uint16_t data2;
>    grub_uint16_t data3;
>    grub_uint8_t data4[8];
> -} GRUB_PACKED;
> +} __attribute__ ((aligned(8)));
>  typedef struct grub_guid grub_guid_t;
>
>  #endif /* ! GRUB_TYPES_HEADER */
> ```
>
> As hypothesized, there are places where these structs (now unified) are
> expected to be packed, meaning to have an alignment of 1 (even smaller th=
an
> the natural alignment of its larger member).
>
> One of the cases where the dependency is present is in the
> grub_gpt_partentry structure. This structure is packed and includes a GUI=
D
> field. One struct of an enforced alignment =E2=80=99n=E2=80=99 cannot hos=
t a member with
> enforced alignment =E2=80=98m=E2=80=99 where m > n. Thus, an 8 byte align=
ed grub_guid
> cannot be hosted inside a 1 byte aligned grub_gpt_partentry:
>

grub_gpt_partentry doesn't need

GRUB_PACKED. To be on a safe side we can

add compile time assert on its size



> ```
> In file included from grub-core/disk/ldm.c:26:
> ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98struc=
t
> grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-aligned]
>    70 | } GRUB_PACKED;
>       | ^
> ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98struc=
t
> grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-aligned]
> ```
>
> Now, we could go this rabbit hole on and try to hack grub_gpt_partentry,
> or special-case the GUID inside grub_gpt_partentry to be packed=E2=80=A6 =
but at
> which point will I just end up with the thing we were trying to avoid: mo=
re
> than one definition of GUID?
>
> >
> > Thanks,
> > Adrian
> >
> > --
> > .''`.  John Paul Adrian Glaubitz
> > : :' :  Debian Developer
> > `. `'   Physicist
> >  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
>
>

--0000000000002778ea0602c587c0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le dim. 13 ao=C3=BBt 2023, 00:57, Pedro Miguel Justo &=
lt;<a href=3D"mailto:pmsjt@texair.net">pmsjt@texair.net</a>&gt; a =C3=A9cri=
t=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .=
8ex;border-left:1px #ccc solid;padding-left:1ex"><br>
<br>
&gt; On Aug 12, 2023, at 11:04, John Paul Adrian Glaubitz &lt;<a href=3D"ma=
ilto:glaubitz@physik.fu-berlin.de" target=3D"_blank" rel=3D"noreferrer">gla=
ubitz@physik.fu-berlin.de</a>&gt; wrote:<br>
&gt; <br>
&gt; Hi Daniel!<br>
&gt; <br>
&gt; On Fri, 2023-08-11 at 17:31 +0200, Daniel Kiper wrote:<br>
&gt;&gt; On Fri, Aug 11, 2023 at 04:10:14AM -0700, Oliver Steffen wrote:<br=
>
&gt;&gt;&gt; Quoting John Paul Adrian Glaubitz (2023-08-11 10:32:17)<br>
&gt;&gt;&gt;&gt; Hi Oliver!<br>
&gt;&gt;&gt;&gt; <br>
&gt;&gt;&gt;&gt; On Fri, 2023-05-26 at 13:35 +0200, Oliver Steffen wrote:<b=
r>
&gt;&gt;&gt;&gt;&gt; There are 3 implementations of a GUID in Grub. Replace=
 them with a<br>
&gt;&gt;&gt;&gt;&gt; common one, placed in types.h.<br>
&gt;&gt;&gt;&gt;&gt; <br>
&gt;&gt;&gt;&gt;&gt; It uses the &quot;packed&quot; flavor of the GUID stru=
cts, the alignment attribute<br>
&gt;&gt;&gt;&gt;&gt; is dropped, since it is not required.<br>
&gt;&gt;&gt;&gt;&gt; <br>
&gt;&gt;&gt;&gt;&gt; Signed-off-by: Oliver Steffen &lt;<a href=3D"mailto:os=
teffen@redhat.com" target=3D"_blank" rel=3D"noreferrer">osteffen@redhat.com=
</a>&gt;<br>
&gt;&gt;&gt;&gt;&gt; Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel=
.kiper@oracle.com" target=3D"_blank" rel=3D"noreferrer">daniel.kiper@oracle=
.com</a>&gt;<br>
&gt;&gt; <br>
&gt;&gt; [...]<br>
&gt;&gt; <br>
&gt;&gt;&gt;&gt; According to [1], this change broke GRUB on ia64:<br>
&gt;&gt;&gt;&gt; <br>
&gt;&gt;&gt;&gt; Welcome to GRUB!<br>
&gt;&gt;&gt;&gt; <br>
&gt;&gt;&gt;&gt; 7 0 0x00006B 0x000000000000001E unexpected trap<br>
&gt;&gt;&gt;&gt; 7 0 0x000066 0x000000000000001E trap taken, number in ext =
PE<br>
&gt;&gt;&gt;&gt; 7 0 0x00003C 0x0000000000005A00 trap taken, offset in ext =
PE<br>
&gt;&gt;&gt;&gt; <br>
&gt;&gt;&gt;&gt; I assume this is because of the strict alignment requireme=
nts on ia64.<br>
&gt;&gt;&gt;&gt; <br>
&gt;&gt;&gt;&gt; Could you have a look?<br>
&gt;&gt;&gt; <br>
&gt;&gt;&gt; I am very sorry for this mistake.<br>
&gt;&gt;&gt; My goal was to unify the two GUID types we had in grub but I m=
issed the<br>
&gt;&gt;&gt; fact that in my &quot;solution&quot; the alignments are not co=
rrect in all cases.<br>
&gt;&gt;&gt; <br>
&gt;&gt;&gt; The quickest way out could be to revert the GUID unification a=
nd printf<br>
&gt;&gt;&gt; format specifier commits:<br>
&gt;&gt;&gt; <br>
&gt;&gt;&gt; 6ad116e5f guid: Make use of GUID printf format specifier<br>
&gt;&gt;&gt; f82dbf2bd kern/misc: Add a format specifier GUIDs<br>
&gt;&gt;&gt; 06edd40db guid: Unify GUID types<br>
&gt;&gt;&gt; <br>
&gt;&gt;&gt; And use the explicit, long-winded format string for printing t=
he GUID<br>
&gt;&gt;&gt; in the bli module instead (added in the commits following thos=
e).<br>
&gt;&gt;&gt; <br>
&gt;&gt;&gt; I am open to suggestions / comments.<br>
&gt;&gt; <br>
&gt;&gt; Adrian, could you check what will happen when you add alignment to=
 the<br>
&gt;&gt; grub_guid_t as it was suggested by Frank here [2]?<br>
&gt;&gt; <br>
&gt;&gt; Personally I would avoid adding another GUID type with just alignm=
ent<br>
&gt;&gt; requirement as the difference. Making one GUID type with always en=
forced<br>
&gt;&gt; alignment should not cost us a lot. Or we can enforce alignment on=
 EFI<br>
&gt;&gt; platforms only.<br>
&gt; <br>
&gt; My Itanium hardware is not available for bootloader tests at the momen=
t, so I would<br>
&gt; like to ask Pedro Miguel Justo or Frank Scheiner to test the proposed =
fix.<br>
<br>
<br>
The reason that before this unification there were a packed and aligned typ=
es suggest that the packed type was necessary in some cases. Frank had shar=
ed the concern against his own suggestion that changing the unified type to=
 be aligned (as opposite to packed) would likely regress the cases where th=
e packed might be needed/expected.<br>
<br>
Just for kicks, I gave it a try:<br>
<br>
```<br>
diff --git a/include/grub/types.h b/include/grub/types.h<br>
index 0d96006fe..ff415c970 100644<br>
--- a/include/grub/types.h<br>
+++ b/include/grub/types.h<br>
@@ -376,7 +376,7 @@ struct grub_guid<br>
=C2=A0 =C2=A0grub_uint16_t data2;<br>
=C2=A0 =C2=A0grub_uint16_t data3;<br>
=C2=A0 =C2=A0grub_uint8_t data4[8];<br>
-} GRUB_PACKED;<br>
+} __attribute__ ((aligned(8)));<br>
=C2=A0typedef struct grub_guid grub_guid_t;<br>
<br>
=C2=A0#endif /* ! GRUB_TYPES_HEADER */<br>
```<br>
<br>
As hypothesized, there are places where these structs (now unified) are exp=
ected to be packed, meaning to have an alignment of 1 (even smaller than th=
e natural alignment of its larger member).<br>
<br>
One of the cases where the dependency is present is in the grub_gpt_partent=
ry structure. This structure is packed and includes a GUID field. One struc=
t of an enforced alignment =E2=80=99n=E2=80=99 cannot host a member with en=
forced alignment =E2=80=98m=E2=80=99 where m &gt; n. Thus, an 8 byte aligne=
d grub_guid cannot be hosted inside a 1 byte aligned grub_gpt_partentry:<br=
></blockquote></div></div><div dir=3D"auto"><br></div><div dir=3D"auto"><pr=
e style=3D"padding:0px;margin-top:0px;margin-bottom:0px;color:rgb(0,0,0);fo=
nt-size:13.3333px;background-color:rgb(255,255,255)"><code>grub_gpt_partent=
ry doesn&#39;t need </code></pre><pre style=3D"padding:0px;margin-top:0px;m=
argin-bottom:0px;color:rgb(0,0,0);font-size:13.3333px;background-color:rgb(=
255,255,255)"><code>GRUB_PACKED. To be on a safe side we can</code></pre><p=
re style=3D"padding:0px;margin-top:0px;margin-bottom:0px;color:rgb(0,0,0);f=
ont-size:13.3333px;background-color:rgb(255,255,255)">add compile time asse=
rt on its size</pre></div><div dir=3D"auto"><br></div><div dir=3D"auto"><di=
v class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"margin:0=
 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
```<br>
In file included from grub-core/disk/ldm.c:26:<br>
./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98struct =
grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-aligned]<b=
r>
=C2=A0 =C2=A070 | } GRUB_PACKED;<br>
=C2=A0 =C2=A0 =C2=A0 | ^<br>
./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98struct =
grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-aligned]<b=
r>
```<br>
<br>
Now, we could go this rabbit hole on and try to hack grub_gpt_partentry, or=
 special-case the GUID inside grub_gpt_partentry to be packed=E2=80=A6 but =
at which point will I just end up with the thing we were trying to avoid: m=
ore than one definition of GUID?<br>
<br>
&gt; <br>
&gt; Thanks,<br>
&gt; Adrian<br>
&gt; <br>
&gt; -- <br>
&gt; .&#39;&#39;`.=C2=A0 John Paul Adrian Glaubitz<br>
&gt; : :&#39; :=C2=A0 Debian Developer<br>
&gt; `. `&#39;=C2=A0 =C2=A0Physicist<br>
&gt;=C2=A0 `-=C2=A0 =C2=A0 GPG: 62FF 8A75 84E0 2956 9546=C2=A0 0006 7426 3B=
37 F5B5 F913<br>
<br>
</blockquote></div></div></div>

--0000000000002778ea0602c587c0--


--===============1693141875055477213==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1693141875055477213==--

