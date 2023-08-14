Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id A289DC001B0
	for <grub-devel@archiver.kernel.org>; Mon, 14 Aug 2023 11:57:27 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qVWBn-0007EB-Up; Mon, 14 Aug 2023 07:56:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qVWBi-0007E0-Hl
 for grub-devel@gnu.org; Mon, 14 Aug 2023 07:56:46 -0400
Received: from mail-vk1-xa33.google.com ([2607:f8b0:4864:20::a33])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qVWBf-0008M6-9N
 for grub-devel@gnu.org; Mon, 14 Aug 2023 07:56:45 -0400
Received: by mail-vk1-xa33.google.com with SMTP id
 71dfb90a1353d-487db6c9059so372505e0c.3
 for <grub-devel@gnu.org>; Mon, 14 Aug 2023 04:56:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1692014202; x=1692619002;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=lky9JGyOa6BR4xPm+/0XjMpH7xYk/L4sdr31hgXCPHs=;
 b=eswWKbzzvbfxxO2gGUhYeJtSEyKzDtOOU0DKkAcJiGnfoUa38pk+t/zWKkdGljoYs0
 UIhuMiuBzz9UA5yorX2QMw2vO556sJsOgOlmIT1cNKwBoWS+u/LP4hLK82ekXvbO5P+v
 +wTzA2E6HqxCFf3+0Iyz7fsbJ7m/LC0rlMyyaNrLSQR1vJj71TdqQzKDBZrYKXXK69ip
 lacuvkT3mUabf4dpx2gPq2glDhljiU5tmBgxnxJNEZFB2ADYJ66Lk6XQtV7vxwccoFf5
 vGBTZj0VLPC5NhTFUdYAnirPZsMI/RtLw2J6/Km6dcoutid2O4wYHU9EO+Nsha9Ra6+Z
 3Hlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20221208; t=1692014202; x=1692619002;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=lky9JGyOa6BR4xPm+/0XjMpH7xYk/L4sdr31hgXCPHs=;
 b=J8g4wEvAJ7c3Q+wuMon418RRTrkF+KX1WGgIuz8mHRuTRqLGdXFKVR9N6HWrMjKSsZ
 aXUDiuGOcHdGvXqARLfMc49GBI/tifjEIcElGAWdhDfYV9woGF5UFpQJImBf32YKxQCc
 D2SWsm1MpcQRbqJadawWSQUQn2WsTxSBfJ0O3D8ZDwH4GnJixr7qBawkCAtX3hk1Y/bY
 BJiiPoor2vRhaLgAwR3sUuWgcGwf+bP+Pm/FYT7n1bhh2ih1FEjPUDAzjfu+4hiZL2fp
 fLB2prJ8oJtK9DMcaKFIcmf77re7DG4Pfs+9W572+2IvmwzbU/QUbmGKbOxbHZOv6eYM
 AguA==
X-Gm-Message-State: AOJu0Yz1btcKZBErVC47KJcnIVhyWdARTcmzALE3Lc0aQ/cp6UD1WWdb
 naECXS7Xqqm4NG17JRv64Z3F0q+dH4qbZ62vqe8=
X-Google-Smtp-Source: AGHT+IHzSkaH+Y+tgMdWSBuc78YWEiqWIIMIchUlhmvh3ad8PPZfGUnLlERQCnl4t/1KXqKF+zihX6Q2as+3hk7Sf+M=
X-Received: by 2002:a1f:ebc1:0:b0:486:8c1f:7eb6 with SMTP id
 j184-20020a1febc1000000b004868c1f7eb6mr8169431vkh.11.1692014201669; Mon, 14
 Aug 2023 04:56:41 -0700 (PDT)
MIME-Version: 1.0
References: <20230526113552.555635-1-osteffen@redhat.com>
 <20230526113552.555635-3-osteffen@redhat.com>
 <85b914645481aaa4f2aa7a57a1d62468ee53d667.camel@physik.fu-berlin.de>
 <CA+bRGFoULdFycPnkWOJ_Ye=dJ8stHEfgy0wtiBzZ0GMohKccLA@mail.gmail.com>
 <20230811153125.zaqel24evn2n7uez@tomti.i.net-space.pl>
 <289a65b30aa855ab3131d186149063391248ed0a.camel@physik.fu-berlin.de>
 <19827704-4CB4-4A5C-A84E-5EB035112AE2@texair.net>
 <CAEaD8JNEv-osZt4hig31KLy6aU7iuF_cv6LnGLtjDrUW-Kz4JA@mail.gmail.com>
 <CAEaD8JOWL9gyWt6qs36pDFioi3uE86YQhp=etjiR47qgJk6X1g@mail.gmail.com>
 <83564757-F050-4FEE-A994-7021DD40FF36@texair.net>
 <E0BA4DC3-CE2B-402F-80EF-BA0722ACC5B0@texair.net>
In-Reply-To: <E0BA4DC3-CE2B-402F-80EF-BA0722ACC5B0@texair.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Mon, 14 Aug 2023 13:56:31 +0200
Message-ID: <CAEaD8JOeQeAP7vB7gPTxnyJRhO4TJXWoxSXsO4Qh0Mp4xxKuCw@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Pedro Miguel Justo <pmsjt@texair.net>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Oliver Steffen <osteffen@redhat.com>, 
 Gerd Hoffmann <kraxel@redhat.com>, Frank Scheiner <frank.scheiner@web.de>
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
Content-Type: multipart/mixed; boundary="===============7419147856999869694=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============7419147856999869694==
Content-Type: multipart/alternative; boundary="000000000000720caf0602e0c1b0"

--000000000000720caf0602e0c1b0
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

I uploaded the entire branch (patches) to my GitHub copy:
https://github.com/phcoder/GRUB/tree/rb1

Le lun. 14 ao=C3=BBt 2023, 13:07, Pedro Miguel Justo <pmsjt@texair.net> a =
=C3=A9crit :

>
> Hi Vladimir.
>
> I got a conplict while applying 0003. Out of expedience, instead of me
> trying to resolve the conflict, can you just share your baseline commit#
> over which these will apply cleanly?
>
> ```
> pmsjt@itanium:~/grub$ patch -p1 <
> ../0001-Add-missing-static-qualifier.patch
> patching file grub-core/commands/efi/lsefi.c
> pmsjt@itanium:~/grub$ patch -p1 <
> ../0002-Mark-grub_gpt_partentry-as-aligned-to-8-bytes.patch
> patching file include/grub/gpt_partition.h
> Hunk #1 succeeded at 67 (offset -7 lines).
> pmsjt@itanium:~/grub$ patch -p1 <
> ../0003-Split-aligned-and-packed-guids.patch
> patching file grub-core/commands/efi/lsefi.c
> patching file grub-core/efiemu/runtime/efiemu.c
> patching file grub-core/kern/efi/efi.c
> Hunk #1 FAILED at 1039.
> 1 out of 1 hunk FAILED -- saving rejects to file
> grub-core/kern/efi/efi.c.rej
> patching file grub-core/kern/misc.c
> patching file grub-core/loader/i386/xnu.c
> patching file include/grub/efi/api.h
> patching file include/grub/efiemu/efiemu.h
> patching file include/grub/efiemu/runtime.h
> patching file include/grub/types.h
> ```
>
>
>
> On Aug 14, 2023, at 03:26, Pedro Miguel Justo <pmsjt@texair.net> wrote:
>
> Hi Vladimir.
>
> Thanks for the analysis and for providing the candidate patches. I'll be
> away from my computer for a couple of days but will give it a try as soon
> as I can find a sliver of time.
>
> Pedro
>
> On Aug 13, 2023, at 08:47, Vladimir 'phcoder' Serbinenko <
> phcoder@gmail.com> wrote:
>
> =EF=BB=BF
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
>>
>>
>> Le dim. 13 ao=C3=BBt 2023, 00:57, Pedro Miguel Justo <pmsjt@texair.net> =
a
>> =C3=A9crit :
>>
>>>
>>>
>>> > On Aug 12, 2023, at 11:04, John Paul Adrian Glaubitz <
>>> glaubitz@physik.fu-berlin.de> wrote:
>>> >
>>> > Hi Daniel!
>>> >
>>> > On Fri, 2023-08-11 at 17:31 +0200, Daniel Kiper wrote:
>>> >> On Fri, Aug 11, 2023 at 04:10:14AM -0700, Oliver Steffen wrote:
>>> >>> Quoting John Paul Adrian Glaubitz (2023-08-11 10:32:17)
>>> >>>> Hi Oliver!
>>> >>>>
>>> >>>> On Fri, 2023-05-26 at 13:35 +0200, Oliver Steffen wrote:
>>> >>>>> There are 3 implementations of a GUID in Grub. Replace them with =
a
>>> >>>>> common one, placed in types.h.
>>> >>>>>
>>> >>>>> It uses the "packed" flavor of the GUID structs, the alignment
>>> attribute
>>> >>>>> is dropped, since it is not required.
>>> >>>>>
>>> >>>>> Signed-off-by: Oliver Steffen <osteffen@redhat.com>
>>> >>>>> Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
>>> >>
>>> >> [...]
>>> >>
>>> >>>> According to [1], this change broke GRUB on ia64:
>>> >>>>
>>> >>>> Welcome to GRUB!
>>> >>>>
>>> >>>> 7 0 0x00006B 0x000000000000001E unexpected trap
>>> >>>> 7 0 0x000066 0x000000000000001E trap taken, number in ext PE
>>> >>>> 7 0 0x00003C 0x0000000000005A00 trap taken, offset in ext PE
>>> >>>>
>>> >>>> I assume this is because of the strict alignment requirements on
>>> ia64.
>>> >>>>
>>> >>>> Could you have a look?
>>> >>>
>>> >>> I am very sorry for this mistake.
>>> >>> My goal was to unify the two GUID types we had in grub but I missed
>>> the
>>> >>> fact that in my "solution" the alignments are not correct in all
>>> cases.
>>> >>>
>>> >>> The quickest way out could be to revert the GUID unification and
>>> printf
>>> >>> format specifier commits:
>>> >>>
>>> >>> 6ad116e5f guid: Make use of GUID printf format specifier
>>> >>> f82dbf2bd kern/misc: Add a format specifier GUIDs
>>> >>> 06edd40db guid: Unify GUID types
>>> >>>
>>> >>> And use the explicit, long-winded format string for printing the GU=
ID
>>> >>> in the bli module instead (added in the commits following those).
>>> >>>
>>> >>> I am open to suggestions / comments.
>>> >>
>>> >> Adrian, could you check what will happen when you add alignment to t=
he
>>> >> grub_guid_t as it was suggested by Frank here [2]?
>>> >>
>>> >> Personally I would avoid adding another GUID type with just alignmen=
t
>>> >> requirement as the difference. Making one GUID type with always
>>> enforced
>>> >> alignment should not cost us a lot. Or we can enforce alignment on E=
FI
>>> >> platforms only.
>>> >
>>> > My Itanium hardware is not available for bootloader tests at the
>>> moment, so I would
>>> > like to ask Pedro Miguel Justo or Frank Scheiner to test the proposed
>>> fix.
>>>
>>>
>>> The reason that before this unification there were a packed and aligned
>>> types suggest that the packed type was necessary in some cases. Frank h=
ad
>>> shared the concern against his own suggestion that changing the unified
>>> type to be aligned (as opposite to packed) would likely regress the cas=
es
>>> where the packed might be needed/expected.
>>>
>>> Just for kicks, I gave it a try:
>>>
>>> ```
>>> diff --git a/include/grub/types.h b/include/grub/types.h
>>> index 0d96006fe..ff415c970 100644
>>> --- a/include/grub/types.h
>>> +++ b/include/grub/types.h
>>> @@ -376,7 +376,7 @@ struct grub_guid
>>>    grub_uint16_t data2;
>>>    grub_uint16_t data3;
>>>    grub_uint8_t data4[8];
>>> -} GRUB_PACKED;
>>> +} __attribute__ ((aligned(8)));
>>>  typedef struct grub_guid grub_guid_t;
>>>
>>>  #endif /* ! GRUB_TYPES_HEADER */
>>> ```
>>>
>>> As hypothesized, there are places where these structs (now unified) are
>>> expected to be packed, meaning to have an alignment of 1 (even smaller =
than
>>> the natural alignment of its larger member).
>>>
>>> One of the cases where the dependency is present is in the
>>> grub_gpt_partentry structure. This structure is packed and includes a G=
UID
>>> field. One struct of an enforced alignment =E2=80=99n=E2=80=99 cannot h=
ost a member with
>>> enforced alignment =E2=80=98m=E2=80=99 where m > n. Thus, an 8 byte ali=
gned grub_guid
>>> cannot be hosted inside a 1 byte aligned grub_gpt_partentry:
>>>
>>
>> grub_gpt_partentry doesn't need
>>
>> GRUB_PACKED. To be on a safe side we can
>>
>> add compile time assert on its size
>>
>>
>>
>>> ```
>>> In file included from grub-core/disk/ldm.c:26:
>>> ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98str=
uct
>>> grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-aligne=
d]
>>>    70 | } GRUB_PACKED;
>>>       | ^
>>> ./include/grub/gpt_partition.h:70:1: error: alignment 1 of =E2=80=98str=
uct
>>> grub_gpt_partentry=E2=80=99 is less than 8 [-Werror=3Dpacked-not-aligne=
d]
>>> ```
>>>
>>> Now, we could go this rabbit hole on and try to hack grub_gpt_partentry=
,
>>> or special-case the GUID inside grub_gpt_partentry to be packed=E2=80=
=A6 but at
>>> which point will I just end up with the thing we were trying to avoid: =
more
>>> than one definition of GUID?
>>>
>>> >
>>> > Thanks,
>>> > Adrian
>>> >
>>> > --
>>> > .''`.  John Paul Adrian Glaubitz
>>> > : :' :  Debian Developer
>>> > `. `'   Physicist
>>> >  `-    GPG: 62FF 8A75 84E0 2956 9546  0006 7426 3B37 F5B5 F913
>>>
>>> <0002-Mark-grub_gpt_partentry-as-aligned-to-8-bytes.patch>
> <0001-Add-missing-static-qualifier.patch>
> <0004-Add-compile-time-asserts-for-guid-and-gpt_partentry-.patch>
> <0003-Split-aligned-and-packed-guids.patch>
> <0005-Fix-typo.patch>
>
>
>

--000000000000720caf0602e0c1b0
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto">I uploaded the entire branch (patches) to my GitHub copy:=
=C2=A0<a href=3D"https://github.com/phcoder/GRUB/tree/rb1">https://github.c=
om/phcoder/GRUB/tree/rb1</a></div><br><div class=3D"gmail_quote"><div dir=
=3D"ltr" class=3D"gmail_attr">Le lun. 14 ao=C3=BBt 2023, 13:07, Pedro Migue=
l Justo &lt;<a href=3D"mailto:pmsjt@texair.net">pmsjt@texair.net</a>&gt; a =
=C3=A9crit=C2=A0:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">



<div style=3D"line-break:after-white-space">
<div><br>
</div>
Hi Vladimir.
<div><br>
</div>
<div>I got a conplict while applying 0003. Out of expedience, instead of me=
 trying to resolve the conflict, can you just share your baseline commit# o=
ver which these will apply cleanly?</div>
<div><br>
</div>
<div>```</div>
<div>
<div>pmsjt@itanium:~/grub$ patch -p1 &lt; ../0001-Add-missing-static-qualif=
ier.patch=C2=A0</div>
<div>patching file grub-core/commands/efi/lsefi.c</div>
<div>pmsjt@itanium:~/grub$ patch -p1 &lt; ../0002-Mark-grub_gpt_partentry-a=
s-aligned-to-8-bytes.patch=C2=A0</div>
<div>patching file include/grub/gpt_partition.h</div>
<div>Hunk #1 succeeded at 67 (offset -7 lines).</div>
<div>pmsjt@itanium:~/grub$ patch -p1 &lt; ../0003-Split-aligned-and-packed-=
guids.patch=C2=A0</div>
<div>patching file grub-core/commands/efi/lsefi.c</div>
<div>patching file grub-core/efiemu/runtime/efiemu.c</div>
<div>patching file grub-core/kern/efi/efi.c</div>
<div>Hunk #1 FAILED at 1039.</div>
<div>1 out of 1 hunk FAILED -- saving rejects to file grub-core/kern/efi/ef=
i.c.rej</div>
<div>patching file grub-core/kern/misc.c</div>
<div>patching file grub-core/loader/i386/xnu.c</div>
<div>patching file include/grub/efi/api.h</div>
<div>patching file include/grub/efiemu/efiemu.h</div>
<div>patching file include/grub/efiemu/runtime.h</div>
<div>patching file include/grub/types.h</div>
<div>```</div>
<div><br>
</div>
<div><br>
</div>
<div><br>
<blockquote type=3D"cite">
<div>On Aug 14, 2023, at 03:26, Pedro Miguel Justo &lt;<a href=3D"mailto:pm=
sjt@texair.net" target=3D"_blank" rel=3D"noreferrer">pmsjt@texair.net</a>&g=
t; wrote:</div>
<br>
<div>
<div dir=3D"auto">
<div dir=3D"ltr"></div>
<div dir=3D"ltr">Hi Vladimir.</div>
<div dir=3D"ltr"><br>
</div>
<div dir=3D"ltr">Thanks for the analysis and for providing the candidate pa=
tches. I&#39;ll be away from my computer for a couple of days but will give=
 it a try as soon as I can find a sliver of time.</div>
<div dir=3D"ltr"><br>
</div>
<div dir=3D"ltr">Pedro</div>
<div dir=3D"ltr"><br>
<blockquote type=3D"cite">On Aug 13, 2023, at 08:47, Vladimir &#39;phcoder&=
#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com" target=3D"_blank" =
rel=3D"noreferrer">phcoder@gmail.com</a>&gt; wrote:<br>
<br>
</blockquote>
</div>
<blockquote type=3D"cite">
<div dir=3D"ltr">=EF=BB=BF
<div dir=3D"auto">Full analysis: gpt_partentry can be marked as aligned8. B=
ut following are problem:
<div dir=3D"auto">* protocols_per_handle may return unaligned guids</div>
<div dir=3D"auto">* configuration_tables array may be unaligned. On efi32 e=
very entry is 20 bytes, so guids can&#39;t be 8-byte aligned</div>
<div dir=3D"auto">* The worst offender is device path as it&#39;s packed, u=
npredictable and contains uuids.</div>
<div dir=3D"auto">* Efiemu gets guid as argument and probably should be abl=
e to handle unaligned case. So far it&#39;s x86 only and we have no mmx and=
 co so it&#39;s not a problem right now unless we enable ubsan.</div>
<div dir=3D"auto">All in all we do need packed guid type unless those are r=
esolved. I attach patches for testing. If they work, I&#39;ll rearrange the=
m a bit</div>
</div>
<br>
<div class=3D"gmail_quote">
<div dir=3D"ltr" class=3D"gmail_attr">Le dim. 13 ao=C3=BBt 2023, 05:27, Vla=
dimir &#39;phcoder&#39; Serbinenko &lt;<a href=3D"mailto:phcoder@gmail.com"=
 target=3D"_blank" rel=3D"noreferrer">phcoder@gmail.com</a>&gt; a =C3=A9cri=
t=C2=A0:<br>
</div>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<div dir=3D"auto">
<div><br>
<br>
<div class=3D"gmail_quote">
<div dir=3D"ltr" class=3D"gmail_attr">Le dim. 13 ao=C3=BBt 2023, 00:57, Ped=
ro Miguel Justo &lt;<a href=3D"mailto:pmsjt@texair.net" rel=3D"noreferrer n=
oreferrer" target=3D"_blank">pmsjt@texair.net</a>&gt; a =C3=A9crit=C2=A0:<b=
r>
</div>
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
<br>
<br>
&gt; On Aug 12, 2023, at 11:04, John Paul Adrian Glaubitz &lt;<a href=3D"ma=
ilto:glaubitz@physik.fu-berlin.de" rel=3D"noreferrer noreferrer noreferrer"=
 target=3D"_blank">glaubitz@physik.fu-berlin.de</a>&gt; wrote:<br>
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
teffen@redhat.com" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blan=
k">osteffen@redhat.com</a>&gt;<br>
&gt;&gt;&gt;&gt;&gt; Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel=
.kiper@oracle.com" rel=3D"noreferrer noreferrer noreferrer" target=3D"_blan=
k">daniel.kiper@oracle.com</a>&gt;<br>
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
 be aligned (as opposite to packed)
 would likely regress the cases where the packed might be needed/expected.<=
br>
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
forced alignment =E2=80=98m=E2=80=99 where m &gt; n. Thus, an 8 byte
 aligned grub_guid cannot be hosted inside a 1 byte aligned grub_gpt_parten=
try:<br>
</blockquote>
</div>
</div>
<div dir=3D"auto"><br>
</div>
<div dir=3D"auto">
<pre style=3D"padding:0px;margin-top:0px;margin-bottom:0px;font-size:13.333=
3px;background-color:rgb(255,255,255)"><code>grub_gpt_partentry doesn&#39;t=
 need </code></pre>
<pre style=3D"padding:0px;margin-top:0px;margin-bottom:0px;font-size:13.333=
3px;background-color:rgb(255,255,255)"><code>GRUB_PACKED. To be on a safe s=
ide we can</code></pre>
<pre style=3D"padding:0px;margin-top:0px;margin-bottom:0px;font-size:13.333=
3px;background-color:rgb(255,255,255)">add compile time assert on its size<=
/pre>
</div>
<div dir=3D"auto"><br>
</div>
<div dir=3D"auto">
<div class=3D"gmail_quote">
<blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1p=
x #ccc solid;padding-left:1ex">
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
</blockquote>
</div>
</div>
</div>
</blockquote>
</div>
<div>&lt;0002-Mark-grub_gpt_partentry-as-aligned-to-8-bytes.patch&gt;</div>
<div>&lt;0001-Add-missing-static-qualifier.patch&gt;</div>
<div>&lt;0004-Add-compile-time-asserts-for-guid-and-gpt_partentry-.patch&gt=
;</div>
<div>&lt;0003-Split-aligned-and-packed-guids.patch&gt;</div>
<div>&lt;0005-Fix-typo.patch&gt;</div>
</div>
</blockquote>
</div>
</div>
</blockquote>
</div>
<br>
</div>
</div>

</blockquote></div>

--000000000000720caf0602e0c1b0--


--===============7419147856999869694==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============7419147856999869694==--

