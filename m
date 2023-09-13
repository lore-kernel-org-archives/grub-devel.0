Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 27DD5EDEC43
	for <grub-devel@archiver.kernel.org>; Wed, 13 Sep 2023 11:42:32 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1qgOG9-0000aX-G2; Wed, 13 Sep 2023 07:42:18 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qgOFz-0000YO-6U
 for grub-devel@gnu.org; Wed, 13 Sep 2023 07:42:08 -0400
Received: from mail-ua1-x92e.google.com ([2607:f8b0:4864:20::92e])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1qgOFs-0000ZO-Da
 for grub-devel@gnu.org; Wed, 13 Sep 2023 07:42:06 -0400
Received: by mail-ua1-x92e.google.com with SMTP id
 a1e0cc1a2514c-7a826cf93a8so1230025241.2
 for <grub-devel@gnu.org>; Wed, 13 Sep 2023 04:41:59 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=gmail.com; s=20221208; t=1694605319; x=1695210119; darn=gnu.org;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:from:to:cc:subject:date:message-id:reply-to;
 bh=yjXqrHSNrW3NfYRhcmGaeHjcUQpCXxcqVLFY/G0Zw+4=;
 b=Xb5j8hPxGwGFmu9H1PVI/Zr/wS+++c11HPlUf6RBmEg8xI/uSMNEGY1AvGU7UGw5ge
 Q+gX76lunK+kinMgxoPe3iOFcBZKb0aVjG30rIQGDyI5L51iskDHs1ZCRNJoc06kODFt
 zQO4CqCiidokf0CKqJI4QWUcTyqcdqkocJRADH1YTRdqmMQ9YZclIiLioX+gu9dsU38A
 1LEllcMOKX78XHqtWceE0NyAW+NYonF5ACjSGncPuiyh/h3Ws8+AxuNQe4kGIlpJqotX
 yYUjBS1MPCNHsBgZu78yLmlmEcJ5RCSC05v6E9GorlDDJnxzfImk2cJZQ1hJvI7oxSLy
 XoDw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1694605319; x=1695210119;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=yjXqrHSNrW3NfYRhcmGaeHjcUQpCXxcqVLFY/G0Zw+4=;
 b=hBDCH3O/fIR+9hbCQDUWRZKiW13z1JjJ5zeCsP0Gr0pOdUxsgvbtoHBcgerZ3xwA35
 4GP0KD7QcxhxnhFmWJUnd7PHP0LqpvuvvP+0JeY7egXVQOX/DwoH9m2SDuPiPdaaK2Xm
 gdk+neZDuZ13oL8kOkpgsrYknpg+t36RjPdveAs1mvjbEQIzCamKQP02y9H1ssjelnrU
 QJKv/jAT1eAduSi6UBcucISm4EQ494t94fBCampBKg+UlmOEjOIf6gyQvGSobNlEdrmq
 3YKbG/GvIK+mMYS9ilFW1Hv69ZyluLv2+BVra7Tcnp04N6V1L2cJAjptAWx410VNx7LS
 QLMg==
X-Gm-Message-State: AOJu0YyJ/AMLd8PgSlryGKwc32A/SS1C7Swh9T3xQrY6Zy6dePg/TPvk
 jmMIFlImk8jIK1wm340YVb5mmry3Gl0zjdgnqMI=
X-Google-Smtp-Source: AGHT+IF+EQxdHZbmQnj2Pn1iqdmZYDCS788hiBRqOheokK7d10Qv/19Zbc7AsKfEd5o0/ZCUYTv+U/xFiiUAkjDPAN8=
X-Received: by 2002:a1f:e043:0:b0:495:c10c:ec39 with SMTP id
 x64-20020a1fe043000000b00495c10cec39mr2518518vkg.2.1694605318608; Wed, 13 Sep
 2023 04:41:58 -0700 (PDT)
MIME-Version: 1.0
References: <CA+bRGFpXVmAobQQnSc0QvppQvcPG6HF1B1jGPbBPoNCZnWrP1w@mail.gmail.com>
 <696c8040-44d8-725f-3f02-7d0293054478@web.de>
 <CAEaD8JNFZD3uPk1sroKVyeqOeiVwj8HNJ+p99shE1rVVKJQVYA@mail.gmail.com>
 <CAMj1kXFo8XcO4Ti+vtCQDg2wwd2uDCqrfWHj96H0ySB6jAHG2A@mail.gmail.com>
 <6aacd9a6-3f15-5563-1371-233c22285ce4@redhat.com>
 <CAEaD8JMX4yoDpkvvKkD-13sNdBCAD_5faFNufMSco=L+-Go9_w@mail.gmail.com>
 <CA+bRGFqZpsuZa7q5EYxjGHK2+EQyYYK-A9HMcfpjBNxx1oKqEw@mail.gmail.com>
 <20230830141641.hptzui6eg6txbbzd@tomti.i.net-space.pl>
 <fbcf98aa7ef1f81a6e7dc8face33f0415c4bdd97.camel@physik.fu-berlin.de>
 <676F045B-C5F6-4AF4-9C5F-90337DC97052@texair.net>
 <20230907200259.xjkpnkl62buqgfla@tomti.i.net-space.pl>
 <6EDC334A-4B71-421A-8CCB-C073FD221E6C@texair.net>
 <92b5c74b2e7d3e2e8953d53a2339bcd300f85203.camel@physik.fu-berlin.de>
 <C7D8328D-4917-4587-9BDB-CBDC30902DED@texair.net>
 <CA+bRGFqdbMgXV4YqHadt71GQ8pk6k-ZkNcxhYC2F58S2tu0zXQ@mail.gmail.com>
 <0f7d88bce3d1d5a4b879f273cdfa8934c686e73a.camel@physik.fu-berlin.de>
 <CAMj1kXEyfs3-y+GpuOXhaUOD+SM5i5cLH1UW-c7__usENXnkZQ@mail.gmail.com>
In-Reply-To: <CAMj1kXEyfs3-y+GpuOXhaUOD+SM5i5cLH1UW-c7__usENXnkZQ@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Wed, 13 Sep 2023 13:41:47 +0200
Message-ID: <CAEaD8JOFV_wDUb=c2ComeCVviiHD=5ENRCwPch=TcxGz2PLvqg@mail.gmail.com>
Subject: Re: [PATCH v9 02/11] Unify GUID types
To: Ard Biesheuvel <ardb@kernel.org>
Cc: John Paul Adrian Glaubitz <glaubitz@physik.fu-berlin.de>, 
 The development of GNU GRUB <grub-devel@gnu.org>,
 Pedro Miguel Justo <pmsjt@texair.net>, Laszlo Ersek <lersek@redhat.com>, 
 Frank Scheiner <frank.scheiner@web.de>, Gerd Hoffmann <kraxel@redhat.com>
Received-SPF: pass client-ip=2607:f8b0:4864:20::92e;
 envelope-from=phcoder@gmail.com; helo=mail-ua1-x92e.google.com
X-Spam_score_int: -16
X-Spam_score: -1.7
X-Spam_bar: -
X-Spam_report: (-1.7 / 5.0 requ) BAYES_00=-1.9, DKIM_INVALID=0.1,
 DKIM_SIGNED=0.1, FREEMAIL_FROM=0.001, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=no autolearn_force=no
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
Content-Type: multipart/mixed; boundary="===============0756780279699447092=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============0756780279699447092==
Content-Type: multipart/alternative; boundary="0000000000000cdca806053c0ce8"

--0000000000000cdca806053c0ce8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le mer. 13 sept. 2023, 12:33, Ard Biesheuvel <ardb@kernel.org> a =C3=A9crit=
 :

> On Wed, 13 Sept 2023 at 12:18, John Paul Adrian Glaubitz
> <glaubitz@physik.fu-berlin.de> wrote:
> >
> > Hi Oliver!
> >
> > On Wed, 2023-09-13 at 12:14 +0200, Oliver Steffen wrote:
> > > On Wed, Sep 13, 2023 at 6:10=E2=80=AFAM Pedro Miguel Justo <pmsjt@tex=
air.net>
> wrote:
> > > >
> > > >
> > > > I can confirm that, taking [1][2] and making [3] on top of it, my
> Montvale-based rx2660 machine still boots fine.
> > >
> > > Wonderful! Thanks for testing!
> >
> > Are you going to submit a patch to fix the issue with the new
> information?
> >
> > Would be great if the bug could be fixed before the 2.12 release.
> >
>
> Yes, this needs to be fixed. The EFI GUID type should not have the
> packed attribute in the general case, only in places where it could
> really appear misaligned (e.g., in device path nodes), although I
> suspect that adding the packed attribute to the outer struct would be
> sufficient there (given that the guid struct has no internal padding
> so the attribute only affects its minimum alignment)
>
> E.g,
>
> struct grub_efi_vendor_device_path
> {
>   grub_efi_device_path_t header;
>   grub_guid_t vendor_guid;
>   grub_efi_uint8_t vendor_defined_data[0];
> } GRUB_PACKED;
>
Tried this. Compiler doesn't allow it

>
> Here the GUID is already 32-bit aligned due to the size of the preceding
> field
>
> I think simply dropping the PACKED attribute from grub_guid_t should
> be sufficient here - this will affect the placement of all the
> grub_guid_t global and automatic variables that are passed to the
> firmware APIs by reference. If needed we could bring back the
> efi_packed_guid_t as well, but I'm not sure it is necessary.
>
>
> Note that this affects 32-bit ARM as well: GRUB may pass misaligned
> GUIDs to APIs such as Get/SetVariable and this could crash the
> firmware if it assumes GUIDs are 32-bit aligned.
>

--0000000000000cdca806053c0ce8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le mer. 13 sept. 2023, 12:33, Ard Biesheuvel &lt;<a hr=
ef=3D"mailto:ardb@kernel.org">ardb@kernel.org</a>&gt; a =C3=A9crit=C2=A0:<b=
r></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border=
-left:1px #ccc solid;padding-left:1ex">On Wed, 13 Sept 2023 at 12:18, John =
Paul Adrian Glaubitz<br>
&lt;<a href=3D"mailto:glaubitz@physik.fu-berlin.de" target=3D"_blank" rel=
=3D"noreferrer">glaubitz@physik.fu-berlin.de</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi Oliver!<br>
&gt;<br>
&gt; On Wed, 2023-09-13 at 12:14 +0200, Oliver Steffen wrote:<br>
&gt; &gt; On Wed, Sep 13, 2023 at 6:10=E2=80=AFAM Pedro Miguel Justo &lt;<a=
 href=3D"mailto:pmsjt@texair.net" target=3D"_blank" rel=3D"noreferrer">pmsj=
t@texair.net</a>&gt; wrote:<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt;<br>
&gt; &gt; &gt; I can confirm that, taking [1][2] and making [3] on top of i=
t, my Montvale-based rx2660 machine still boots fine.<br>
&gt; &gt;<br>
&gt; &gt; Wonderful! Thanks for testing!<br>
&gt;<br>
&gt; Are you going to submit a patch to fix the issue with the new informat=
ion?<br>
&gt;<br>
&gt; Would be great if the bug could be fixed before the 2.12 release.<br>
&gt;<br>
<br>
Yes, this needs to be fixed. The EFI GUID type should not have the<br>
packed attribute in the general case, only in places where it could<br>
really appear misaligned (e.g., in device path nodes), although I<br>
suspect that adding the packed attribute to the outer struct would be<br>
sufficient there (given that the guid struct has no internal padding<br>
so the attribute only affects its minimum alignment)<br>
<br>
E.g,<br>
<br>
struct grub_efi_vendor_device_path<br>
{<br>
=C2=A0 grub_efi_device_path_t header;<br>
=C2=A0 grub_guid_t vendor_guid;<br>
=C2=A0 grub_efi_uint8_t vendor_defined_data[0];<br>
} GRUB_PACKED;<br></blockquote></div></div><div dir=3D"auto">Tried this. Co=
mpiler doesn&#39;t allow it</div><div dir=3D"auto"><div class=3D"gmail_quot=
e"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left=
:1px #ccc solid;padding-left:1ex">
<br>
Here the GUID is already 32-bit aligned due to the size of the preceding fi=
eld<br>
<br>
I think simply dropping the PACKED attribute from grub_guid_t should<br>
be sufficient here - this will affect the placement of all the<br>
grub_guid_t global and automatic variables that are passed to the<br>
firmware APIs by reference. If needed we could bring back the<br>
efi_packed_guid_t as well, but I&#39;m not sure it is necessary.<br>
<br>
<br>
Note that this affects 32-bit ARM as well: GRUB may pass misaligned<br>
GUIDs to APIs such as Get/SetVariable and this could crash the<br>
firmware if it assumes GUIDs are 32-bit aligned.<br>
</blockquote></div></div></div>

--0000000000000cdca806053c0ce8--


--===============0756780279699447092==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============0756780279699447092==--

