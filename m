Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id D2004C001B0
	for <grub-devel@archiver.kernel.org>; Sun, 13 Aug 2023 07:47:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qV5oW-0001YF-9X; Sun, 13 Aug 2023 03:47:04 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qV5oT-0001Xu-Ex
 for grub-devel@gnu.org; Sun, 13 Aug 2023 03:47:02 -0400
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qV5oQ-0004Vy-EM
 for grub-devel@gnu.org; Sun, 13 Aug 2023 03:47:01 -0400
Received: by mail-vk1-xa33.google.com with SMTP id
 71dfb90a1353d-48716a85f16so1196017e0c.3
 for <grub-devel@gnu.org>; Sun, 13 Aug 2023 00:46:58 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1691912817; x=1692517617;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=HELe8WBqtfOwkgSjiOxEZLGXbmbeWoboeyUGghW/DVE=;
 b=EFidmX4UHOchF60lD3aiVZtu1d4BVAbcqP37gy93LlDEMXXHbFnQeLl2SM3YmY91q9
 7XVnmbjetU/Dl/UWVhu2ZmhP5gsfGuTyr8O03tsraw3vAAdZ8cg/ln2VunJy3/x9GOev
 sPXbxzPqDLzdp7Ij8jOOvjODYAMwGjurB1QdTZXX0QRvZp4hSm1Nl/4YwbccNIt8bncC
 8hH1ypUc2G19/BLGRdo/RP2+x8Z9K40XlzlWOxcIggH4xeC3PrgDpNIVobtQ57koh3Dh
 IFFNZOMAG2xO3Pc5X110TcR6e5d4fIblS8Ci3gspnN5pMVEotwByefUDn0rk6xW3a53h
 zhsA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1691912817; x=1692517617;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=HELe8WBqtfOwkgSjiOxEZLGXbmbeWoboeyUGghW/DVE=;
 b=GLZ6Fw3wPTjDAvcxqM6yjbTPAgQW8vD3hKYC+flGFQFJt4W5D8q0IUgp9MMeB8QdVx
 3pEa/H71eVqvh3mJIQy/kaIKBTquV8M0CMUpM1Z4HgoLngDT9BiN7knNeuW8dGsziYBw
 7p6qg/KWhUCZuhxiOzaDOBv0u/gxnLE4zMsT2MX6pNRiZLV1HmfKsJ4Is3GF5532yhfa
 u0XNLZvSkDmhn0BjslfPhJOg43dxuUOBQkLmXdNUvxAsPeG2vR7lqNRrw7SIcmtwLsLe
 V+9y+XGgyrNIwyPpEuSQO7FE8FhCNacQAjKOque5V0E2uUnSk1+H8Dh4BP8gbOmjubt6
 4Olw==
X-Gm-Message-State: AOJu0YzG+MH55fRrn4zKDd6Ac6HItb8pDnKPaB4FjwEeJWtJUEQfS0Pq
 9XXXjqZGR1MzWDqlafDh57SEHSxIoJVa1lSrxgVh4+K7KJY=
X-Google-Smtp-Source: AGHT+IGdoyKWVdAU6ZYBVK32UAaJhs0FY37TLJ2j8JuDImMe1snCU9KsQI/2TkKAohqFJHidf5ZqP3vMLyYQTte7F0g=
X-Received: by 2002:a1f:4513:0:b0:481:5793:9ca8 with SMTP id
 s19-20020a1f4513000000b0048157939ca8mr8296512vka.1.1691912817141; Sun, 13 Aug
 2023 00:46:57 -0700 (PDT)
MIME-Version: 1.0
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
In-Reply-To: <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Sun, 13 Aug 2023 09:46:45 +0200
Message-ID: <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Pedro Miguel Justo <pmsjt@texair.net>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Oliver Steffen <osteffen@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, Frank Scheiner <frank.scheiner@web.de>
Content-Type: multipart/mixed; boundary="000000000000750ea00602c926a7"
Received-SPF: pass client-ip=2607:f8b0:4864:20::a33;
 envelope-from=phcoder@gmail.com; helo=mail-vk1-xa33.google.com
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
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--000000000000750ea00602c926a7
Content-Type: multipart/alternative; boundary="000000000000750e9d0602c926a5"

--000000000000750e9d0602c926a5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Full analysis: gpt_partentry can be marked as aligned8. But following are
problem:
* protocols_per_handle may return unaligned guids
* configuration_tables array may be unaligned. On efi32 every entry is 20
bytes, so guids can't be 8-byte aligned
* The worst offender is device path as it's packed, unpredictable and
contains uuids.
* Efiemu gets guid as argument and probably should be able to handle
unaligned case. So far it's x86 only and we have no mmx and co so it's not
a problem right now unless we enable ubsan.
All in all we do need packed guid type unless those are resolved. I attach
patches for testing. If they work, I'll rearrange them a bit

Le dim. 13 ao=C3=BBt 2023, 05:27, Vladimir 'phcoder' Serbinenko <
phcoder@gmail.com> a =C3=A9crit :

>
>
> Le dim. 13 ao=C3=BBt 2023, 00:57, Pedro Miguel Justo <pmsjt@texair.net> a
> =C3=A9crit :
>
>>
>>
>> > On Aug 12, 2023, at 11:04, John Paul Adrian Glaubitz <
>> glaubitz@physik.fu-berlin.de> wrote:
>> >
>> > Hi Daniel!
>> >
>> > On Fri, 2023-08-11 at 17:31 +0200, Daniel Kiper wrote:
>> >> On Fri, Aug 11, 2023 at 04:10:14AM -0700, Oliver Steffen wrote:
>> >>> Quoting John Paul Adrian Glaubitz (2023-08-11 10:32:17)
>> >>>> Hi Oliver!
>> >>>>
>> >>>> On Fri, 2023-05-26 at 13:35 +0200, Oliver Steffen wrote:
>> >>>>> There are 3 implementations of a GUID in Grub. Replace them with a
>> >>>>> common one, placed in types.h.
>> >>>>>
>> >>>>> It uses the "packed" flavor of the GUID structs, the alignment
>> attribute
>> >>>>> is dropped, since it is not required.
>> >>>>>
>> >>>>> Signed-off-by: Oliver Steffen <osteffen@redhat.com>
>> >>>>> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>> >>
>> >> [...]
>> >>
>> >>>> According to [1], this change broke GRUB on ia64:
>> >>>>
>> >>>> Welcome to GRUB!
>> >>>>
>> >>>> 7 0 0x00006B 0x000000000000001E unexpected trap
>> >>>> 7 0 0x000066 0x000000000000001E trap taken, number in ext PE
>> >>>> 7 0 0x00003C 0x0000000000005A00 trap taken, offset in ext PE
>> >>>>
>> >>>> I assume this is because of the strict alignment requirements on
>> ia64.
>> >>>>
>> >>>> Could you have a look?
>> >>>
>> >>> I am very sorry for this mistake.
>> >>> My goal was to unify the two GUID types we had in grub but I missed
>> the
>> >>> fact that in my "solution" the alignments are not correct in all
>> cases.
>> >>>
>> >>> The quickest way out could be to revert the GUID unification and
>> printf
>> >>> format specifier commits:
>> >>>
>> >>> 6ad116e5f guid: Make use of GUID printf format specifier
>> >>> f82dbf2bd kern/misc: Add a format specifier GUIDs
>> >>> 06edd40db guid: Unify GUID types
>> >>>
>> >>> And use the explicit, long-winded format string for printing the GUI=
D
>> >>> in the bli module instead (added in the commits following those).
>> >>>
>> >>> I am open to suggestions / comments.
>> >>
>> >> Adrian, could you check what will happen when you add alignment to th=
e
>> >> grub_guid_t as it was suggested by Frank here [2]?
>> >>
>> >> Personally I would avoid adding another GUID type with just alignment
>> >> requirement as the difference. Making one GUID type with always
>> enforced
>> >> alignment should not cost us a lot. Or we can enforce alignment on EF=
I
>> >> platforms only.
>> >
>> > My Itanium hardware is not available for bootloader tests at the
>> moment, so I would
>> > like to ask Pedro Miguel Justo or Frank Scheiner to test the proposed
>> fix.
>>
>>
>> The reason that before this unification there were a packed and aligned
>> types suggest that the packed type was necessary in some cases. Frank ha=
d
>> shared the concern against his own suggestion that changing the unified
>> type to be aligned (as opposite to packed) would likely regress the case=
s
>> where the packed might be needed/expected.
>>
>> Just for kicks, I gave it a try:
>>
>> ```
>> diff --git a/include/grub/types.h b/include/grub/types.h
>> index 0d96006fe..ff415c970 100644
>> --- a/include/grub/types.h
>> +++ b/include/grub/types.h
>> @@ -376,7 +376,7 @@ struct grub_guid
>>    grub_uint16_t data2;
>>    grub_uint16_t data3;
>>    grub_uint8_t data4[8];
>> -} GRUB_PACKED;
>> +} __attribute__ ((aligned(8)));
>>  typedef struct grub_guid grub_guid_t;
>>
>>  #endif /* ! GRUB_TYPES_HEADER */
>> ```
>>
>> As hypothesized, there are places where these structs (now unified) are
>> expected to be packed, meaning to have an alignment of 1 (even smaller t=
han
>> the natural alignment of its larger member).
>>
>> One of the cases where the dependency is present is in the
>> grub_gpt_partentry structure. This structure is packed and includes a GU=
ID
>> field. One struct of an enforced alignment =E2=80=99n=E2=80=99 cannot ho=
st a member with
>> enforced alignment =E2=80=98m=E2=80=99 where m > n. Thus, an 8 byte alig=
ned grub_guid
>> cannot be hosted inside a 1 byte aligned grub_gpt_partentry:
>>
>
> grub_gpt_partentry doesn't need
>
> GRUB_PACKED. To be on a safe side we can
>
> add compile time assert on its size
>
>
>
>> ```
>> In file included from grub-core/disk/ldm.c:26:
>> ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98stru=
ct
>> grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-aligned=
]
>>    70 | } GRUB_PACKED;
>>       | ^
>> ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98stru=
ct
>> grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-aligned=
]
>> ```
>>
>> Now, we could go this rabbit hole on and try to hack grub_gpt_partentry,
>> or special-case the GUID inside grub_gpt_partentry to be packed=E2=80=A6=
 but at
>> which point will I just end up with the thing we were trying to avoid: m=
ore
>> than one definition of GUID?
>>
>> >
>> > Thanks,
>> > Adrian
>> >
>> > --
>> > .''`.  John Paul Adrian Glaubitz
>> > : :' :  Debian Developer
>> > `. `'   Physicist
>> >  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
>>
>>

--000000000000750e9d0602c926a5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">Full analysis: gpt_partentry can be marked as aligned8. B=
ut following are problem:<div dir=3D"auto">* protocols_per_handle may retur=
n unaligned guids</div><div dir=3D"auto">* configuration_tables array may b=
e unaligned. On efi32 every entry is 20 bytes, so guids can&#39;t be 8-byte=
 aligned</div><div dir=3D"auto">* The worst offender is device path as it&#=
39;s packed, unpredictable and contains uuids.</div><div dir=3D"auto">* Efi=
emu gets guid as argument and probably should be able to handle unaligned c=
ase. So far it&#39;s x86 only and we have no mmx and co so it&#39;s not a p=
roblem right now unless we enable ubsan.</div><div dir=3D"auto">All in all =
we do need packed guid type unless those are resolved. I attach patches for=
 testing. If they work, I&#39;ll rearrange them a bit</div></div><br><div c=
lass=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le dim. 13 ao=C3=
=BBt 2023, 05:27, Vladimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mail=
to:phcoder@gmail.com">phcoder@gmail.com</a>&gt; a =C3=A9crit=C2=A0:<br></di=
v><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:=
1px #ccc solid;padding-left:1ex"><div dir=3D"auto"><div><br><br><div class=
=3D"gmail_quote"><div dir=3D"ltr" class=3D"gmail_attr">Le dim. 13 ao=C3=BBt=
 2023, 00:57, Pedro Miguel Justo &lt;<a href=3D"mailto:pmsjt@texair.net" ta=
rget=3D"_blank" rel=3D"noreferrer">pmsjt@texair.net</a>&gt; a =C3=A9crit=C2=
=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;=
border-left:1px #ccc solid;padding-left:1ex"><br>
<br>
&gt; On Aug 12, 2023, at 11:04, John Paul Adrian Glaubitz &lt;<a href=3D"ma=
ilto:glaubitz@physik.fu-berlin.de" rel=3D"noreferrer noreferrer" target=3D"=
_blank">glaubitz@physik.fu-berlin.de</a>&gt; wrote:<br>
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
teffen@redhat.com" rel=3D"noreferrer noreferrer" target=3D"_blank">osteffen=
@redhat.com</a>&gt;<br>
&gt;&gt;&gt;&gt;&gt; Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel=
.kiper@oracle.com" rel=3D"noreferrer noreferrer" target=3D"_blank">daniel.k=
iper@oracle.com</a>&gt;<br>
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
</blockquote></div>

--000000000000750e9d0602c926a5--

--000000000000750ea00602c926a7
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0002-Mark-grub_gpt_partentry-as-aligned-to-8-bytes.patch"
Content-Disposition: attachment; 
	filename="0002-Mark-grub_gpt_partentry-as-aligned-to-8-bytes.patch"
Content-Transfer-Encoding: base64
Content-ID: <189eddc87cd7a14556e2>
X-Attachment-Id: 189eddc87cd7a14556e2

RnJvbSAyNDY0YjY4NTgyNGUwOWY5ZTk3MDQ5N2UzMGY0Mzg2MGUzZDQwY2UyIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxNzoyMiArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
Mi81XSBNYXJrIGdydWJfZ3B0X3BhcnRlbnRyeSBhcyBhbGlnbmVkIHRvIDggYnl0ZXMKCi0tLQog
aW5jbHVkZS9ncnViL2dwdF9wYXJ0aXRpb24uaCB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGlu
c2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9ncHRf
cGFydGl0aW9uLmggYi9pbmNsdWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5oCmluZGV4IDE5ZGY3ZGZm
Zi4uM2M3MGIxNDhkIDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZ3B0X3BhcnRpdGlvbi5oCisr
KyBiL2luY2x1ZGUvZ3J1Yi9ncHRfcGFydGl0aW9uLmgKQEAgLTc0LDcgKzc0LDcgQEAgc3RydWN0
IGdydWJfZ3B0X3BhcnRlbnRyeQogICBncnViX3VpbnQ2NF90IGVuZDsKICAgZ3J1Yl91aW50NjRf
dCBhdHRyaWI7CiAgIGNoYXIgbmFtZVs3Ml07Ci19IEdSVUJfUEFDS0VEOworfSBfX2F0dHJpYnV0
ZV9fKChhbGlnbmVkKDgpKSk7CiAKIGdydWJfZXJyX3QKIGdydWJfZ3B0X3BhcnRpdGlvbl9tYXBf
aXRlcmF0ZSAoZ3J1Yl9kaXNrX3QgZGlzaywKLS0gCjIuMzkuMgoK
--000000000000750ea00602c926a7
Content-Type: text/x-diff; charset="US-ASCII"; name="0001-Add-missing-static-qualifier.patch"
Content-Disposition: attachment; 
	filename="0001-Add-missing-static-qualifier.patch"
Content-Transfer-Encoding: base64
Content-ID: <189eddc87c9d18009041>
X-Attachment-Id: 189eddc87c9d18009041

RnJvbSA3NGQ4NmFhMWUwZWM4N2ZhMDE3YWM2NjFmMDMzZTE1NjZiNTEwODhkIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxNTo1NCArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
MS81XSBBZGQgbWlzc2luZyBzdGF0aWMgcXVhbGlmaWVyCgotLS0KIGdydWItY29yZS9jb21tYW5k
cy9lZmkvbHNlZmkuYyB8IDIgKy0KIDEgZmlsZSBjaGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBk
ZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYyBi
L2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYwppbmRleCAwNWUyZTUxMWUuLjk1Y2JhNWJh
ZiAxMDA2NDQKLS0tIGEvZ3J1Yi1jb3JlL2NvbW1hbmRzL2VmaS9sc2VmaS5jCisrKyBiL2dydWIt
Y29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYwpAQCAtMjksNyArMjksNyBAQAogCiBHUlVCX01PRF9M
SUNFTlNFICgiR1BMdjMrIik7CiAKLXN0cnVjdCBrbm93bl9wcm90b2NvbAorc3RhdGljIHN0cnVj
dCBrbm93bl9wcm90b2NvbAogewogICBncnViX2d1aWRfdCBndWlkOwogICBjb25zdCBjaGFyICpu
YW1lOwotLSAKMi4zOS4yCgo=
--000000000000750ea00602c926a7
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0004-Add-compile-time-asserts-for-guid-and-gpt_partentry-.patch"
Content-Disposition: attachment; 
	filename="0004-Add-compile-time-asserts-for-guid-and-gpt_partentry-.patch"
Content-Transfer-Encoding: base64
Content-ID: <189eddc87d12d864c413>
X-Attachment-Id: 189eddc87d12d864c413

RnJvbSAzY2Q4OTFlYzVlOGM1MWZlOWUwZDQ4NzJhYTQyNmNkZDEzMzUxNjZlIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxODo1MyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
NC81XSBBZGQgY29tcGlsZSB0aW1lIGFzc2VydHMgZm9yIGd1aWQgYW5kIGdwdF9wYXJ0ZW50cnkg
c2l6ZXMKCi0tLQogZ3J1Yi1jb3JlL3BhcnRtYXAvZ3B0LmMgfCAzICsrKwogMSBmaWxlIGNoYW5n
ZWQsIDMgaW5zZXJ0aW9ucygrKQoKZGlmZiAtLWdpdCBhL2dydWItY29yZS9wYXJ0bWFwL2dwdC5j
IGIvZ3J1Yi1jb3JlL3BhcnRtYXAvZ3B0LmMKaW5kZXggODc3Y2VlZmMzLi40MjZmNjE2YWUgMTAw
NjQ0Ci0tLSBhL2dydWItY29yZS9wYXJ0bWFwL2dwdC5jCisrKyBiL2dydWItY29yZS9wYXJ0bWFw
L2dwdC5jCkBAIC0yMjksNiArMjI5LDkgQEAgc3RhdGljIHN0cnVjdCBncnViX3BhcnRpdGlvbl9t
YXAgZ3J1Yl9ncHRfcGFydGl0aW9uX21hcCA9CiAKIEdSVUJfTU9EX0lOSVQocGFydF9ncHQpCiB7
CisgIENPTVBJTEVfVElNRV9BU1NFUlQoc2l6ZW9mKGdydWJfZ3VpZF90KSA9PSAxNik7CisgIENP
TVBJTEVfVElNRV9BU1NFUlQoc2l6ZW9mKGdydWJfcGFja2VkX2d1aWRfdCkgPT0gMTYpOworICBD
T01QSUxFX1RJTUVfQVNTRVJUKHNpemVvZihzdHJ1Y3QgZ3J1Yl9ncHRfcGFydGVudHJ5KSA9PSAx
MjgpOwogICBncnViX3BhcnRpdGlvbl9tYXBfcmVnaXN0ZXIgKCZncnViX2dwdF9wYXJ0aXRpb25f
bWFwKTsKIH0KIAotLSAKMi4zOS4yCgo=
--000000000000750ea00602c926a7
Content-Type: text/x-diff; charset="US-ASCII"; 
	name="0003-Split-aligned-and-packed-guids.patch"
Content-Disposition: attachment; 
	filename="0003-Split-aligned-and-packed-guids.patch"
Content-Transfer-Encoding: base64
Content-ID: <189eddc87d4b1ad0c8b4>
X-Attachment-Id: 189eddc87d4b1ad0c8b4

RnJvbSA1ODA0NjNjMDE5NDMwODE0OWM1YTkyY2QyOGRkZTBhNmY0MGJkODUwIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxODoyMyArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
My81XSBTcGxpdCBhbGlnbmVkIGFuZCBwYWNrZWQgZ3VpZHMKCi0tLQogZ3J1Yi1jb3JlL2NvbW1h
bmRzL2VmaS9sc2VmaS5jICAgIHwgIDIgKy0KIGdydWItY29yZS9lZmllbXUvcnVudGltZS9lZmll
bXUuYyB8IDE0ICsrKysrKystLS0tLS0tCiBncnViLWNvcmUva2Vybi9lZmkvZWZpLmMgICAgICAg
ICAgfCAgMiArLQogZ3J1Yi1jb3JlL2tlcm4vbWlzYy5jICAgICAgICAgICAgIHwgIDIgKy0KIGdy
dWItY29yZS9sb2FkZXIvaTM4Ni94bnUuYyAgICAgICB8ICAyICstCiBpbmNsdWRlL2dydWIvZWZp
L2FwaS5oICAgICAgICAgICAgfCAxMiArKysrKystLS0tLS0KIGluY2x1ZGUvZ3J1Yi9lZmllbXUv
ZWZpZW11LmggICAgICB8ICA0ICsrLS0KIGluY2x1ZGUvZ3J1Yi9lZmllbXUvcnVudGltZS5oICAg
ICB8ICAyICstCiBpbmNsdWRlL2dydWIvdHlwZXMuaCAgICAgICAgICAgICAgfCAxMSArKysrKysr
KysrLQogOSBmaWxlcyBjaGFuZ2VkLCAzMCBpbnNlcnRpb25zKCspLCAyMSBkZWxldGlvbnMoLSkK
CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvY29tbWFuZHMvZWZpL2xzZWZpLmMgYi9ncnViLWNvcmUv
Y29tbWFuZHMvZWZpL2xzZWZpLmMKaW5kZXggOTVjYmE1YmFmLi43YjgzMTZkNDEgMTAwNjQ0Ci0t
LSBhL2dydWItY29yZS9jb21tYW5kcy9lZmkvbHNlZmkuYworKysgYi9ncnViLWNvcmUvY29tbWFu
ZHMvZWZpL2xzZWZpLmMKQEAgLTk2LDcgKzk2LDcgQEAgZ3J1Yl9jbWRfbHNlZmkgKGdydWJfY29t
bWFuZF90IGNtZCBfX2F0dHJpYnV0ZV9fICgodW51c2VkKSksCiAgICAgICBncnViX2VmaV9oYW5k
bGVfdCBoYW5kbGUgPSBoYW5kbGVzW2ldOwogICAgICAgZ3J1Yl9lZmlfc3RhdHVzX3Qgc3RhdHVz
OwogICAgICAgZ3J1Yl9lZmlfdWludG5fdCBudW1fcHJvdG9jb2xzOwotICAgICAgZ3J1Yl9ndWlk
X3QgKipwcm90b2NvbHM7CisgICAgICBncnViX3BhY2tlZF9ndWlkX3QgKipwcm90b2NvbHM7CiAg
ICAgICBncnViX2VmaV9kZXZpY2VfcGF0aF90ICpkcDsKIAogICAgICAgZ3J1Yl9wcmludGYgKCJI
YW5kbGUgJXBcbiIsIGhhbmRsZSk7CmRpZmYgLS1naXQgYS9ncnViLWNvcmUvZWZpZW11L3J1bnRp
bWUvZWZpZW11LmMgYi9ncnViLWNvcmUvZWZpZW11L3J1bnRpbWUvZWZpZW11LmMKaW5kZXggYzg0
YjMwNjUyLi5iOThjMGYyYjAgMTAwNjQ0Ci0tLSBhL2dydWItY29yZS9lZmllbXUvcnVudGltZS9l
ZmllbXUuYworKysgYi9ncnViLWNvcmUvZWZpZW11L3J1bnRpbWUvZWZpZW11LmMKQEAgLTY2LDcg
KzY2LDcgQEAgZWZpZW11X2NvbnZlcnRfcG9pbnRlciAoZ3J1Yl9lZmlfdWludG5fdCBkZWJ1Z19k
aXNwb3NpdGlvbiwKIAogZ3J1Yl9lZmlfc3RhdHVzX3QgX19ncnViX2VmaV9hcGkKIGVmaWVtdV9n
ZXRfdmFyaWFibGUgKGdydWJfZWZpX2NoYXIxNl90ICp2YXJpYWJsZV9uYW1lLAotCQkgICAgIGNv
bnN0IGdydWJfZ3VpZF90ICp2ZW5kb3JfZ3VpZCwKKwkJICAgICBjb25zdCBncnViX3BhY2tlZF9n
dWlkX3QgKnZlbmRvcl9ndWlkLAogCQkgICAgIGdydWJfZWZpX3VpbnQzMl90ICphdHRyaWJ1dGVz
LAogCQkgICAgIGdydWJfZWZpX3VpbnRuX3QgKmRhdGFfc2l6ZSwKIAkJICAgICB2b2lkICpkYXRh
KTsKQEAgLTc0LDExICs3NCwxMSBAQCBlZmllbXVfZ2V0X3ZhcmlhYmxlIChncnViX2VmaV9jaGFy
MTZfdCAqdmFyaWFibGVfbmFtZSwKIGdydWJfZWZpX3N0YXR1c190IF9fZ3J1Yl9lZmlfYXBpCiBl
ZmllbXVfZ2V0X25leHRfdmFyaWFibGVfbmFtZSAoZ3J1Yl9lZmlfdWludG5fdCAqdmFyaWFibGVf
bmFtZV9zaXplLAogCQkJICAgICAgIGdydWJfZWZpX2NoYXIxNl90ICp2YXJpYWJsZV9uYW1lLAot
CQkJICAgICAgIGdydWJfZ3VpZF90ICp2ZW5kb3JfZ3VpZCk7CisJCQkgICAgICAgZ3J1Yl9wYWNr
ZWRfZ3VpZF90ICp2ZW5kb3JfZ3VpZCk7CiAKIGdydWJfZWZpX3N0YXR1c190IF9fZ3J1Yl9lZmlf
YXBpCiBlZmllbXVfc2V0X3ZhcmlhYmxlIChncnViX2VmaV9jaGFyMTZfdCAqdmFyaWFibGVfbmFt
ZSwKLQkJICAgICBjb25zdCBncnViX2d1aWRfdCAqdmVuZG9yX2d1aWQsCisJCSAgICAgY29uc3Qg
Z3J1Yl9wYWNrZWRfZ3VpZF90ICp2ZW5kb3JfZ3VpZCwKIAkJICAgICBncnViX2VmaV91aW50MzJf
dCBhdHRyaWJ1dGVzLAogCQkgICAgIGdydWJfZWZpX3VpbnRuX3QgZGF0YV9zaXplLAogCQkgICAg
IHZvaWQgKmRhdGEpOwpAQCAtNDE2LDcgKzQxNiw3IEBAIEVGSV9GVU5DIChlZmllbXVfY29udmVy
dF9wb2ludGVyKSAoZ3J1Yl9lZmlfdWludG5fdCBkZWJ1Z19kaXNwb3NpdGlvbiwKIAogLyogRmlu
ZCB2YXJpYWJsZSBieSBuYW1lIGFuZCBHVUlELiAqLwogc3RhdGljIHN0cnVjdCBlZmlfdmFyaWFi
bGUgKgotZmluZF92YXJpYWJsZSAoY29uc3QgZ3J1Yl9ndWlkX3QgKnZlbmRvcl9ndWlkLAorZmlu
ZF92YXJpYWJsZSAoY29uc3QgZ3J1Yl9wYWNrZWRfZ3VpZF90ICp2ZW5kb3JfZ3VpZCwKIAkgICAg
ICAgZ3J1Yl9lZmlfY2hhcjE2X3QgKnZhcmlhYmxlX25hbWUpCiB7CiAgIGdydWJfdWludDhfdCAq
cHRyOwpAQCAtNDM4LDcgKzQzOCw3IEBAIGZpbmRfdmFyaWFibGUgKGNvbnN0IGdydWJfZ3VpZF90
ICp2ZW5kb3JfZ3VpZCwKIAogZ3J1Yl9lZmlfc3RhdHVzX3QgX19ncnViX2VmaV9hcGkKIEVGSV9G
VU5DIChlZmllbXVfZ2V0X3ZhcmlhYmxlKSAoZ3J1Yl9lZmlfY2hhcjE2X3QgKnZhcmlhYmxlX25h
bWUsCi0JCQkJY29uc3QgZ3J1Yl9ndWlkX3QgKnZlbmRvcl9ndWlkLAorCQkJCWNvbnN0IGdydWJf
cGFja2VkX2d1aWRfdCAqdmVuZG9yX2d1aWQsCiAJCQkJZ3J1Yl9lZmlfdWludDMyX3QgKmF0dHJp
YnV0ZXMsCiAJCQkJZ3J1Yl9lZmlfdWludG5fdCAqZGF0YV9zaXplLAogCQkJCXZvaWQgKmRhdGEp
CkBAIC00NjQsNyArNDY0LDcgQEAgRUZJX0ZVTkMgKGVmaWVtdV9nZXRfdmFyaWFibGUpIChncnVi
X2VmaV9jaGFyMTZfdCAqdmFyaWFibGVfbmFtZSwKIGdydWJfZWZpX3N0YXR1c190IF9fZ3J1Yl9l
ZmlfYXBpIEVGSV9GVU5DCiAoZWZpZW11X2dldF9uZXh0X3ZhcmlhYmxlX25hbWUpIChncnViX2Vm
aV91aW50bl90ICp2YXJpYWJsZV9uYW1lX3NpemUsCiAJCQkJIGdydWJfZWZpX2NoYXIxNl90ICp2
YXJpYWJsZV9uYW1lLAotCQkJCSBncnViX2d1aWRfdCAqdmVuZG9yX2d1aWQpCisJCQkJIGdydWJf
cGFja2VkX2d1aWRfdCAqdmVuZG9yX2d1aWQpCiB7CiAgIHN0cnVjdCBlZmlfdmFyaWFibGUgKmVm
aXZhcjsKICAgTE9HICgnbCcpOwpAQCAtNTAzLDcgKzUwMyw3IEBAIGdydWJfZWZpX3N0YXR1c190
IF9fZ3J1Yl9lZmlfYXBpIEVGSV9GVU5DCiAKIGdydWJfZWZpX3N0YXR1c190IF9fZ3J1Yl9lZmlf
YXBpCiBFRklfRlVOQyAoZWZpZW11X3NldF92YXJpYWJsZSkgKGdydWJfZWZpX2NoYXIxNl90ICp2
YXJpYWJsZV9uYW1lLAotCQkJCWNvbnN0IGdydWJfZ3VpZF90ICp2ZW5kb3JfZ3VpZCwKKwkJCQlj
b25zdCBncnViX3BhY2tlZF9ndWlkX3QgKnZlbmRvcl9ndWlkLAogCQkJCWdydWJfZWZpX3VpbnQz
Ml90IGF0dHJpYnV0ZXMsCiAJCQkJZ3J1Yl9lZmlfdWludG5fdCBkYXRhX3NpemUsCiAJCQkJdm9p
ZCAqZGF0YSkKZGlmZiAtLWdpdCBhL2dydWItY29yZS9rZXJuL2VmaS9lZmkuYyBiL2dydWItY29y
ZS9rZXJuL2VmaS9lZmkuYwppbmRleCA5YmY0ZjU3MWMuLjIwNzI4YWY2YiAxMDA2NDQKLS0tIGEv
Z3J1Yi1jb3JlL2tlcm4vZWZpL2VmaS5jCisrKyBiL2dydWItY29yZS9rZXJuL2VmaS9lZmkuYwpA
QCAtMTAzOSw3ICsxMDM5LDcgQEAgZ3J1Yl9lZmlfZmluZF9jb25maWd1cmF0aW9uX3RhYmxlKGNv
bnN0IGdydWJfZ3VpZF90ICp0YXJnZXRfZ3VpZCkKIAogICBmb3IgKGkgPSAwOyBpIDwgZ3J1Yl9l
Zmlfc3lzdGVtX3RhYmxlLT5udW1fdGFibGVfZW50cmllczsgaSsrKQogICAgIHsKLSAgICAgIGdy
dWJfZ3VpZF90ICpndWlkID0KKyAgICAgIGdydWJfcGFja2VkX2d1aWRfdCAqZ3VpZCA9CiAJJmdy
dWJfZWZpX3N5c3RlbV90YWJsZS0+Y29uZmlndXJhdGlvbl90YWJsZVtpXS52ZW5kb3JfZ3VpZDsK
IAogICAgICAgaWYgKCEgZ3J1Yl9tZW1jbXAgKGd1aWQsIHRhcmdldF9ndWlkLCBzaXplb2YgKGdy
dWJfZ3VpZF90KSkpCmRpZmYgLS1naXQgYS9ncnViLWNvcmUva2Vybi9taXNjLmMgYi9ncnViLWNv
cmUva2Vybi9taXNjLmMKaW5kZXggMjg5MGFhZDQ5Li40OTlkN2I5ODEgMTAwNjQ0Ci0tLSBhL2dy
dWItY29yZS9rZXJuL21pc2MuYworKysgYi9ncnViLWNvcmUva2Vybi9taXNjLmMKQEAgLTEwNjgs
NyArMTA2OCw3IEBAIGdydWJfdnNucHJpbnRmX3JlYWwgKGNoYXIgKnN0ciwgZ3J1Yl9zaXplX3Qg
bWF4X2xlbiwgY29uc3QgY2hhciAqZm10MCwKIAkgIGlmICgqKGZtdCkgPT0gJ0cnKQogCSAgICB7
CiAJICAgICAgKytmbXQ7Ci0JICAgICAgZ3J1Yl9ndWlkX3QgKmd1aWQgPSAoZ3J1Yl9ndWlkX3Qg
KikoZ3J1Yl9hZGRyX3QpIGN1cmFyZzsKKwkgICAgICBncnViX3BhY2tlZF9ndWlkX3QgKmd1aWQg
PSAoZ3J1Yl9wYWNrZWRfZ3VpZF90ICopKGdydWJfYWRkcl90KSBjdXJhcmc7CiAJICAgICAgd3Jp
dGVfbnVtYmVyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgOCwgMCwgJzAnLCAneCcsIGd1aWQtPmRh
dGExKTsKIAkgICAgICB3cml0ZV9jaGFyIChzdHIsICZjb3VudCwgbWF4X2xlbiwgJy0nKTsKIAkg
ICAgICB3cml0ZV9udW1iZXIgKHN0ciwgJmNvdW50LCBtYXhfbGVuLCA0LCAwLCAnMCcsICd4Jywg
Z3VpZC0+ZGF0YTIpOwpkaWZmIC0tZ2l0IGEvZ3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hudS5jIGIv
Z3J1Yi1jb3JlL2xvYWRlci9pMzg2L3hudS5jCmluZGV4IDRlMzFjZTk5YS4uYjkxZTJmODQwIDEw
MDY0NAotLS0gYS9ncnViLWNvcmUvbG9hZGVyL2kzODYveG51LmMKKysrIGIvZ3J1Yi1jb3JlL2xv
YWRlci9pMzg2L3hudS5jCkBAIC02OTQsNyArNjk0LDcgQEAgZ3J1Yl9jcHVfeG51X2ZpbGxfZGV2
aWNldHJlZSAoZ3J1Yl91aW50NjRfdCAqZnNiZnJlcV9vdXQpCiAgICAgewogICAgICAgdm9pZCAq
cHRyOwogICAgICAgc3RydWN0IGdydWJfeG51X2RldnRyZWVfa2V5ICpjdXJrZXk7Ci0gICAgICBn
cnViX2d1aWRfdCBndWlkOworICAgICAgZ3J1Yl9wYWNrZWRfZ3VpZF90IGd1aWQ7CiAgICAgICBj
aGFyIGd1aWRidWZbNjRdOwogCiAgICAgICAvKiBSZXRyaWV2ZSBjdXJyZW50IGtleS4gKi8KZGlm
ZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmggYi9pbmNsdWRlL2dydWIvZWZpL2FwaS5o
CmluZGV4IGQzZWFlZjNmYi4uZDQ0ZDAwYWQ3IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZWZp
L2FwaS5oCisrKyBiL2luY2x1ZGUvZ3J1Yi9lZmkvYXBpLmgKQEAgLTczMCw3ICs3MzAsNyBAQCB0
eXBlZGVmIHN0cnVjdCBncnViX2VmaV9tZW1vcnlfbWFwcGVkX2RldmljZV9wYXRoIGdydWJfZWZp
X21lbW9yeV9tYXBwZWRfZGV2aWNlXwogc3RydWN0IGdydWJfZWZpX3ZlbmRvcl9kZXZpY2VfcGF0
aAogewogICBncnViX2VmaV9kZXZpY2VfcGF0aF90IGhlYWRlcjsKLSAgZ3J1Yl9ndWlkX3QgdmVu
ZG9yX2d1aWQ7CisgIGdydWJfcGFja2VkX2d1aWRfdCB2ZW5kb3JfZ3VpZDsKICAgZ3J1Yl9lZmlf
dWludDhfdCB2ZW5kb3JfZGVmaW5lZF9kYXRhWzBdOwogfSBHUlVCX1BBQ0tFRDsKIHR5cGVkZWYg
c3RydWN0IGdydWJfZWZpX3ZlbmRvcl9kZXZpY2VfcGF0aCBncnViX2VmaV92ZW5kb3JfZGV2aWNl
X3BhdGhfdDsKQEAgLTk3NCw3ICs5NzQsNyBAQCB0eXBlZGVmIHN0cnVjdCBncnViX2VmaV9jZHJv
bV9kZXZpY2VfcGF0aCBncnViX2VmaV9jZHJvbV9kZXZpY2VfcGF0aF90Owogc3RydWN0IGdydWJf
ZWZpX3ZlbmRvcl9tZWRpYV9kZXZpY2VfcGF0aAogewogICBncnViX2VmaV9kZXZpY2VfcGF0aF90
IGhlYWRlcjsKLSAgZ3J1Yl9ndWlkX3QgdmVuZG9yX2d1aWQ7CisgIGdydWJfcGFja2VkX2d1aWRf
dCB2ZW5kb3JfZ3VpZDsKICAgZ3J1Yl9lZmlfdWludDhfdCB2ZW5kb3JfZGVmaW5lZF9kYXRhWzBd
OwogfSBHUlVCX1BBQ0tFRDsKIHR5cGVkZWYgc3RydWN0IGdydWJfZWZpX3ZlbmRvcl9tZWRpYV9k
ZXZpY2VfcGF0aCBncnViX2VmaV92ZW5kb3JfbWVkaWFfZGV2aWNlX3BhdGhfdDsKQEAgLTk5Myw3
ICs5OTMsNyBAQCB0eXBlZGVmIHN0cnVjdCBncnViX2VmaV9maWxlX3BhdGhfZGV2aWNlX3BhdGgg
Z3J1Yl9lZmlfZmlsZV9wYXRoX2RldmljZV9wYXRoX3Q7CiBzdHJ1Y3QgZ3J1Yl9lZmlfcHJvdG9j
b2xfZGV2aWNlX3BhdGgKIHsKICAgZ3J1Yl9lZmlfZGV2aWNlX3BhdGhfdCBoZWFkZXI7Ci0gIGdy
dWJfZ3VpZF90IGd1aWQ7CisgIGdydWJfcGFja2VkX2d1aWRfdCBndWlkOwogfSBHUlVCX1BBQ0tF
RDsKIHR5cGVkZWYgc3RydWN0IGdydWJfZWZpX3Byb3RvY29sX2RldmljZV9wYXRoIGdydWJfZWZp
X3Byb3RvY29sX2RldmljZV9wYXRoX3Q7CiAKQEAgLTEwMDIsNyArMTAwMiw3IEBAIHR5cGVkZWYg
c3RydWN0IGdydWJfZWZpX3Byb3RvY29sX2RldmljZV9wYXRoIGdydWJfZWZpX3Byb3RvY29sX2Rl
dmljZV9wYXRoX3Q7CiBzdHJ1Y3QgZ3J1Yl9lZmlfcGl3Z19kZXZpY2VfcGF0aAogewogICBncnVi
X2VmaV9kZXZpY2VfcGF0aF90IGhlYWRlcjsKLSAgZ3J1Yl9ndWlkX3QgZ3VpZDsKKyAgZ3J1Yl9w
YWNrZWRfZ3VpZF90IGd1aWQ7CiB9IEdSVUJfUEFDS0VEOwogdHlwZWRlZiBzdHJ1Y3QgZ3J1Yl9l
ZmlfcGl3Z19kZXZpY2VfcGF0aCBncnViX2VmaV9waXdnX2RldmljZV9wYXRoX3Q7CiAKQEAgLTEy
ODcsNyArMTI4Nyw3IEBAIHN0cnVjdCBncnViX2VmaV9ib290X3NlcnZpY2VzCiAKICAgZ3J1Yl9l
Zmlfc3RhdHVzX3QKICAgKF9fZ3J1Yl9lZmlfYXBpICpwcm90b2NvbHNfcGVyX2hhbmRsZSkgKGdy
dWJfZWZpX2hhbmRsZV90IGhhbmRsZSwKLQkJCQkJICBncnViX2d1aWRfdCAqKipwcm90b2NvbF9i
dWZmZXIsCisJCQkJCSAgZ3J1Yl9wYWNrZWRfZ3VpZF90ICoqKnByb3RvY29sX2J1ZmZlciwKIAkJ
CQkJICBncnViX2VmaV91aW50bl90ICpwcm90b2NvbF9idWZmZXJfY291bnQpOwogCiAgIGdydWJf
ZWZpX3N0YXR1c190CkBAIC0xMzg2LDcgKzEzODYsNyBAQCB0eXBlZGVmIHN0cnVjdCBncnViX2Vm
aV9ydW50aW1lX3NlcnZpY2VzIGdydWJfZWZpX3J1bnRpbWVfc2VydmljZXNfdDsKIAogc3RydWN0
IGdydWJfZWZpX2NvbmZpZ3VyYXRpb25fdGFibGUKIHsKLSAgZ3J1Yl9ndWlkX3QgdmVuZG9yX2d1
aWQ7CisgIGdydWJfcGFja2VkX2d1aWRfdCB2ZW5kb3JfZ3VpZDsKICAgdm9pZCAqdmVuZG9yX3Rh
YmxlOwogfSBHUlVCX1BBQ0tFRDsKIHR5cGVkZWYgc3RydWN0IGdydWJfZWZpX2NvbmZpZ3VyYXRp
b25fdGFibGUgZ3J1Yl9lZmlfY29uZmlndXJhdGlvbl90YWJsZV90OwpkaWZmIC0tZ2l0IGEvaW5j
bHVkZS9ncnViL2VmaWVtdS9lZmllbXUuaCBiL2luY2x1ZGUvZ3J1Yi9lZmllbXUvZWZpZW11LmgK
aW5kZXggY2FmMGI1MDVmLi5kNmE4NjhlOTQgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi9lZmll
bXUvZWZpZW11LmgKKysrIGIvaW5jbHVkZS9ncnViL2VmaWVtdS9lZmllbXUuaApAQCAtMTgzLDEz
ICsxODMsMTMgQEAgc3RydWN0IGdydWJfZWZpZW11X2NvbmZpZ3VyYXRpb25fdGFibGUKIH07CiBz
dHJ1Y3QgZ3J1Yl9lZmllbXVfY29uZmlndXJhdGlvbl90YWJsZTMyCiB7Ci0gIGdydWJfZ3VpZF90
IHZlbmRvcl9ndWlkOworICBncnViX3BhY2tlZF9ndWlkX3QgdmVuZG9yX2d1aWQ7CiAgIGdydWJf
ZWZpX3VpbnQzMl90IHZlbmRvcl90YWJsZTsKIH0gR1JVQl9QQUNLRUQ7CiB0eXBlZGVmIHN0cnVj
dCBncnViX2VmaWVtdV9jb25maWd1cmF0aW9uX3RhYmxlMzIgZ3J1Yl9lZmllbXVfY29uZmlndXJh
dGlvbl90YWJsZTMyX3Q7CiBzdHJ1Y3QgZ3J1Yl9lZmllbXVfY29uZmlndXJhdGlvbl90YWJsZTY0
CiB7Ci0gIGdydWJfZ3VpZF90IHZlbmRvcl9ndWlkOworICBncnViX3BhY2tlZF9ndWlkX3QgdmVu
ZG9yX2d1aWQ7CiAgIGdydWJfZWZpX3VpbnQ2NF90IHZlbmRvcl90YWJsZTsKIH0gR1JVQl9QQUNL
RUQ7CiB0eXBlZGVmIHN0cnVjdCBncnViX2VmaWVtdV9jb25maWd1cmF0aW9uX3RhYmxlNjQgZ3J1
Yl9lZmllbXVfY29uZmlndXJhdGlvbl90YWJsZTY0X3Q7CmRpZmYgLS1naXQgYS9pbmNsdWRlL2dy
dWIvZWZpZW11L3J1bnRpbWUuaCBiL2luY2x1ZGUvZ3J1Yi9lZmllbXUvcnVudGltZS5oCmluZGV4
IGM5YWQ5ZmRmYS4uMmZmNDI5ODQ1IDEwMDY0NAotLS0gYS9pbmNsdWRlL2dydWIvZWZpZW11L3J1
bnRpbWUuaAorKysgYi9pbmNsdWRlL2dydWIvZWZpZW11L3J1bnRpbWUuaApAQCAtMjksNyArMjks
NyBAQCBzdHJ1Y3QgZ3J1Yl9lZmllbXVfcHR2X3JlbAogCiBzdHJ1Y3QgZWZpX3ZhcmlhYmxlCiB7
Ci0gIGdydWJfZ3VpZF90IGd1aWQ7CisgIGdydWJfcGFja2VkX2d1aWRfdCBndWlkOwogICBncnVi
X3VpbnQzMl90IG5hbWVsZW47CiAgIGdydWJfdWludDMyX3Qgc2l6ZTsKICAgZ3J1Yl9lZmlfdWlu
dDMyX3QgYXR0cmlidXRlczsKZGlmZiAtLWdpdCBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5oIGIvaW5j
bHVkZS9ncnViL3R5cGVzLmgKaW5kZXggMGQ5NjAwNmZlLi40MDI4YzMyYmYgMTAwNjQ0Ci0tLSBh
L2luY2x1ZGUvZ3J1Yi90eXBlcy5oCisrKyBiL2luY2x1ZGUvZ3J1Yi90eXBlcy5oCkBAIC0zNzYs
NyArMzc2LDE2IEBAIHN0cnVjdCBncnViX2d1aWQKICAgZ3J1Yl91aW50MTZfdCBkYXRhMjsKICAg
Z3J1Yl91aW50MTZfdCBkYXRhMzsKICAgZ3J1Yl91aW50OF90IGRhdGE0WzhdOwotfSBHUlVCX1BB
Q0tFRDsKK30gX19hdHRyaWJ1dGVfXyAoKGFsaWduZWQoOCkpKTsKIHR5cGVkZWYgc3RydWN0IGdy
dWJfZ3VpZCBncnViX2d1aWRfdDsKIAorc3RydWN0IGdydWJfcGFja2VkX2d1aWQKK3sKKyAgZ3J1
Yl91aW50MzJfdCBkYXRhMTsKKyAgZ3J1Yl91aW50MTZfdCBkYXRhMjsKKyAgZ3J1Yl91aW50MTZf
dCBkYXRhMzsKKyAgZ3J1Yl91aW50OF90IGRhdGE0WzhdOworfSBfX2F0dHJpYnV0ZV9fICgocGFj
a2VkKSk7Cit0eXBlZGVmIHN0cnVjdCBncnViX3BhY2tlZF9ndWlkIGdydWJfcGFja2VkX2d1aWRf
dDsKKwogI2VuZGlmIC8qICEgR1JVQl9UWVBFU19IRUFERVIgKi8KLS0gCjIuMzkuMgoK
--000000000000750ea00602c926a7
Content-Type: text/x-diff; charset="US-ASCII"; name="0005-Fix-typo.patch"
Content-Disposition: attachment; filename="0005-Fix-typo.patch"
Content-Transfer-Encoding: base64
Content-ID: <189eddc87d6e494ccbe5>
X-Attachment-Id: 189eddc87d6e494ccbe5

RnJvbSBjZmEyMWI5NGVlMDAwMzVmYmZmNzEzZWE3Nzg3ZmNkYzg1ZTIxYmVmIE1vbiBTZXAgMTcg
MDA6MDA6MDAgMjAwMQpGcm9tOiBWbGFkaW1pciBTZXJiaW5lbmtvIDxwaGNvZGVyQGdtYWlsLmNv
bT4KRGF0ZTogU3VuLCAxMyBBdWcgMjAyMyAwOToxOTowMiArMDIwMApTdWJqZWN0OiBbUEFUQ0gg
NS81XSBGaXggdHlwbwoKLS0tCiBpbmNsdWRlL2dydWIvdHlwZXMuaCB8IDIgKy0KIDEgZmlsZSBj
aGFuZ2VkLCAxIGluc2VydGlvbigrKSwgMSBkZWxldGlvbigtKQoKZGlmZiAtLWdpdCBhL2luY2x1
ZGUvZ3J1Yi90eXBlcy5oIGIvaW5jbHVkZS9ncnViL3R5cGVzLmgKaW5kZXggNDAyOGMzMmJmLi5j
MzFjNzA3ZTMgMTAwNjQ0Ci0tLSBhL2luY2x1ZGUvZ3J1Yi90eXBlcy5oCisrKyBiL2luY2x1ZGUv
Z3J1Yi90eXBlcy5oCkBAIC0zNDksNyArMzQ5LDcgQEAgc3RhdGljIGlubGluZSB2b2lkIGdydWJf
c2V0X3VuYWxpZ25lZDY0ICh2b2lkICpwdHIsIGdydWJfdWludDY0X3QgdmFsKQogLyoKICAqIFRo
ZSBncnViX2Fic29sdXRlX3BvaW50ZXIoKSBtYWNybyBib3Jyb3dzIHRoZSBpZGVhIGZyb20gTGlu
dXgga2VybmVsIG9mIHVzaW5nCiAgKiBSRUxPQ19ISURFKCkgbWFjcm8gdG8gc3RvcCBHQ0MgZnJv
bSBjaGVja2luZyB0aGUgcmVzdWx0IG9mIHBvaW50ZXIgYXJpdGhtZXRpYwotICogYW5kIGFsc28g
aXQncyBjb252ZXJzaW9uIHRvIGJlIGluc2lkZSB0aGUgc3ltYm9sJ3MgYm91bmRhcnkgWzFdLiBU
aGUgY2hlY2sKKyAqIGFuZCBhbHNvIGl0cyBjb252ZXJzaW9uIHRvIGJlIGluc2lkZSB0aGUgc3lt
Ym9sJ3MgYm91bmRhcnkgWzFdLiBUaGUgY2hlY2sKICAqIGlzIHNvbWV0aW1lcyBmYWxzZSBwb3Np
dGl2ZSwgZXNwZWNpYWxseSBpdCBpcyBjb250cm92ZXJzaWFsIHRvIGVtaXQgdGhlIGFycmF5CiAg
KiBib3VuZHMgWy1XYXJyYXktYm91bmRzXSB3YXJuaW5nIG9uIGFsbCBoYXJkd2lyZWQgbGl0ZXJh
bCBwb2ludGVycyBzaW5jZSBHQ0MKICAqIDExLzEyIFsyXS4gVW5sZXNzIGEgZ29vZCBzb2x1dGlv
biBjYW4gYmUgc2V0dGxlZCwgZm9yIHRoZSB0aW1lIGJlaW5nIHdlCi0tIAoyLjM5LjIKCg==
--000000000000750ea00602c926a7
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--000000000000750ea00602c926a7--

