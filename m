Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 04772C61DD3
	for <grub-devel@archiver.kernel.org>; Mon, 31 Aug 2026 18:38:39 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1x16tk-00048s-Lz; Mon, 31 Aug 2026 14:38:24 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1x16ti-00048X-Gn
 for grub-devel@gnu.org; Mon, 31 Aug 2026 14:38:22 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1x16tf-0003SW-M8
 for grub-devel@gnu.org; Mon, 31 Aug 2026 14:38:22 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1788201497;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=PyQhwniWPcO7sp1WSC9WZSWnOT4xX34MDfxJ3rPhZWU=;
 b=T9R8sEegt5k4xc+PEz+sA/0c7qMVlFXcQyo4G4ht/4APWatn6LjKcKTaxa9ef2WKJJIAyQ
 GUOg54Ses3RJFgcagF4f1sb4thHnDv9+a3Ux48VT+wUxf70P+aTZrGU1YTiRUU0B7sul+O
 GsebxcRhnE/GP9GF4jnJ3s0IcLMvplQ=
Received: from mail-yx1-f69.google.com (mail-yx1-f69.google.com
 [74.125.224.69]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-632-VewpE2AMMYOtiCCFBokOgQ-1; Mon, 31 Aug 2026 14:38:15 -0400
X-MC-Unique: VewpE2AMMYOtiCCFBokOgQ-1
X-Mimecast-MFC-AGG-ID: VewpE2AMMYOtiCCFBokOgQ_1788201495
Received: by mail-yx1-f69.google.com with SMTP id
 956f58d0204a3-66e50de8143so4176839d50.2
 for <grub-devel@gnu.org>; Mon, 31 Aug 2026 11:38:15 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20251104; t=1788201494; x=1788806294;
 h=content-type:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to:content-type;
 bh=PyQhwniWPcO7sp1WSC9WZSWnOT4xX34MDfxJ3rPhZWU=;
 b=Ahos79gboj+eo8CTirLBehUSNxFxEPJ7CKMX2s3aCxmwjS3/Xyp/sPFQOc+p2yY6mX
 ioT+3XvcJIG2mZNDfq7tdTG1kNUruTmXr7Un/DNb/J4foeaCGCfqGFxQk5lFlu4IhMsj
 PU1KouIJMtWTEYck4LKQwKenVJ/LVpghe1DnsrURIHHUHxTXnzJ2bp7d+Yak6NDOdBwm
 FXckDx0HkbTd53JVAGY/WNFuoTWDD2aDz2KX6gvI1Z7HanZPjKdd6fePSnThxTVJFnqb
 joND89WMzX8oNCZTwMyGZ+PTgJFDJQVk2nk3OjuebKkm9SMqnWHmQQ7uS6GqO1yaDfbB
 fx4g==
X-Gm-Message-State: AFuF++mKke1Ozs/f2WsDvdXHBEP+TrfN7FYCCclT+9wsuG+s0ipoa262
 RGQwvIggu2cJMU84jn2ZswhBz1An6YE2zstM6+jWi3NF9a+ZZETXpSRB0iI+dfYEeg5H9oTpy8q
 nbH8B6XcAW7Dsq76+34fAzj8IehRNmZNWwD9Fcec8SuhhUt1i0Jhdu19SeZpbTHtDqG8eNAzxaq
 oBNqSH7tF1v94nnKeDN8k3aRPzEoDftXC8bY0Z3w==
X-Gm-Gg: AYBFou0gEhHNMp1YQub/IXxGXxqEdVOw6iItE3UK48jRQp8/hKJAYDSUNBxuj4uTOsc
 8Sct/59qlqfDWwQyF14yTQA0zwl68qNPlkxr6bnig1hoVdxFZcvLroKuNBiNVGiZwya1aTROQ/o
 gTpMZt2vIG8xOzo0HxQEHELl/+Babn9JE0HZEjQf9HiDhjNAD03S0lniyr05PVWRuDxQx50C/JW
 yjFxwFJJzXF39y87QeL0EiIdgl9ViQTr5U5ucA4q5bBKLVppawGI9eiv5Xwbw==
X-Received: by 2002:a05:690e:480b:b0:66e:5a43:7ce7 with SMTP id
 956f58d0204a3-66e5a437e8emr3237541d50.8.1788201494347; 
 Mon, 31 Aug 2026 11:38:14 -0700 (PDT)
X-Received: by 2002:a05:690e:480b:b0:66e:5a43:7ce7 with SMTP id
 956f58d0204a3-66e5a437e8emr3237521d50.8.1788201493608; Mon, 31 Aug 2026
 11:38:13 -0700 (PDT)
MIME-Version: 1.0
References: <aWf/kBwduwWenN+7@tomti.i.net-space.pl>
 <CAJ0EP43kEQzcPu_0HRg=Hq2aMdJWZ+QAUDvwavMaViYP0L42kQ@mail.gmail.com>
In-Reply-To: <CAJ0EP43kEQzcPu_0HRg=Hq2aMdJWZ+QAUDvwavMaViYP0L42kQ@mail.gmail.com>
Date: Mon, 31 Aug 2026 12:38:01 -0600
X-Gm-Features: AcwNN1Vs-t5Ikq3B71twGAOCbJCC4vJYrmmjsxKPM-gyrVYIlPACGfMV8TgEfuM
Message-ID: <CACF7NTgir_RRzVD7b7dRM0KXq55xCF8651YqxvZ_ASLCuPW_EQ@mail.gmail.com>
Subject: Re: GRUB 2.14 released
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: KsHqed9Ufdf-DeGaHZP9MBkWlcizcbQK1MWqvXake8E_1788201495
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -6
X-Spam_score: -0.7
X-Spam_bar: /
X-Spam_report: (-0.7 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_BL_SPAMCOP_NET=1.347, RCVD_IN_DNSWL_NONE=-0.0001,
 RCVD_IN_MSPIKE_H3=0.001, RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001, T_KAM_HTML_FONT_INVALID=0.01 autolearn=no autolearn_force=no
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
Cc: Leo Sandoval <lsandova@redhat.com>
Content-Type: multipart/mixed; boundary="===============1243042517017722666=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1243042517017722666==
Content-Type: multipart/alternative; boundary="000000000000d0c481065a5c1a5a"

--000000000000d0c481065a5c1a5a
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Fri, Jan 16, 2026 at 1:36=E2=80=AFPM Mike Gilbert <floppym@gentoo.org> w=
rote:

> On Wed, Jan 14, 2026 at 3:41=E2=80=AFPM Daniel Kiper via Grub-devel
> <grub-devel@gnu.org> wrote:
> >
> > Hi all,
> >
> > GRUB maintainers are proud to announce GRUB 2.14 that has been just
> released.
> > You can find list of new features and major fixes since release 2.12 in
> the
> > NEWS file.
> >
> > We would like to thank all the people who have contributed to the
> project.
> >
> > The tarball is available at
> https://ftp.gnu.org/gnu/grub/grub-2.14.tar.xz
> > and its signature at https://ftp.gnu.org/gnu/grub/grub-2.14.tar.xz.sig
> >
> > Release is signed with the following fingerprint:
> >   BE5C 2320 9ACD DACE B20D  B0A2 8C81 89F1 988C 2166
> >
> > It's also available as a signed grub-2.14 tag in official git repositor=
y.
> >
> > If you do not have xz support alternatively you may consider file
> > https://ftp.gnu.org/gnu/grub/grub-2.14.tar.gz and its signature at
> > https://ftp.gnu.org/gnu/grub/grub-2.14.tar.gz.sig
> >
> > If you want a binary version for Windows (i386-pc, i386-efi and
> x86_64-efi
> > flavors) it is available under
> https://ftp.gnu.org/gnu/grub/grub-2.14-for-windows.zip
> > and its signature at
> https://ftp.gnu.org/gnu/grub/grub-2.14-for-windows.zip.sig
> >
> > The GRUB documentation has been also updated and is available at
> > https://www.gnu.org/software/grub/grub-documentation.html
>
> Unfortunately, grub-install fails for i386-pc with this version. This
> issue was reported in an earlier thread on this list.
>

Mike, is this issue actually fixed?

If possible, can you test latest RC
https://gitlab.freedesktop.org/gnu-grub/grub/-/releases/grub-2.16-rc2

Report any issue on the new mailing list (grub-devel@lists.freedesktop.org)
or the issue tracker on the repository itself (
https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items).

Leo



>
> sudo grub-install --boot-directory=3D/mnt/gentoo /dev/loop0
> Installing for i386-pc platform.
> grub-install: error: `/usr/lib/grub/i386-pc/kernel.img' is
> miscompiled: its start address is 0x9074 instead of 0x9000: ld.gold
> bug?.
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000d0c481065a5c1a5a
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote g=
mail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Jan 16,=
 2026 at 1:36=E2=80=AFPM Mike Gilbert &lt;<a href=3D"mailto:floppym@gentoo.=
org">floppym@gentoo.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_=
quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,=
204);padding-left:1ex">On Wed, Jan 14, 2026 at 3:41=E2=80=AFPM Daniel Kiper=
 via Grub-devel<br>
&lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.=
org</a>&gt; wrote:<br>
&gt;<br>
&gt; Hi all,<br>
&gt;<br>
&gt; GRUB maintainers are proud to announce GRUB 2.14 that has been just re=
leased.<br>
&gt; You can find list of new features and major fixes since release 2.12 i=
n the<br>
&gt; NEWS file.<br>
&gt;<br>
&gt; We would like to thank all the people who have contributed to the proj=
ect.<br>
&gt;<br>
&gt; The tarball is available at <a href=3D"https://ftp.gnu.org/gnu/grub/gr=
ub-2.14.tar.xz" rel=3D"noreferrer" target=3D"_blank">https://ftp.gnu.org/gn=
u/grub/grub-2.14.tar.xz</a><br>
&gt; and its signature at <a href=3D"https://ftp.gnu.org/gnu/grub/grub-2.14=
.tar.xz.sig" rel=3D"noreferrer" target=3D"_blank">https://ftp.gnu.org/gnu/g=
rub/grub-2.14.tar.xz.sig</a><br>
&gt;<br>
&gt; Release is signed with the following fingerprint:<br>
&gt;=C2=A0 =C2=A0BE5C 2320 9ACD DACE B20D=C2=A0 B0A2 8C81 89F1 988C 2166<br=
>
&gt;<br>
&gt; It&#39;s also available as a signed grub-2.14 tag in official git repo=
sitory.<br>
&gt;<br>
&gt; If you do not have xz support alternatively you may consider file<br>
&gt; <a href=3D"https://ftp.gnu.org/gnu/grub/grub-2.14.tar.gz" rel=3D"noref=
errer" target=3D"_blank">https://ftp.gnu.org/gnu/grub/grub-2.14.tar.gz</a> =
and its signature at<br>
&gt; <a href=3D"https://ftp.gnu.org/gnu/grub/grub-2.14.tar.gz.sig" rel=3D"n=
oreferrer" target=3D"_blank">https://ftp.gnu.org/gnu/grub/grub-2.14.tar.gz.=
sig</a><br>
&gt;<br>
&gt; If you want a binary version for Windows (i386-pc, i386-efi and x86_64=
-efi<br>
&gt; flavors) it is available under <a href=3D"https://ftp.gnu.org/gnu/grub=
/grub-2.14-for-windows.zip" rel=3D"noreferrer" target=3D"_blank">https://ft=
p.gnu.org/gnu/grub/grub-2.14-for-windows.zip</a><br>
&gt; and its signature at <a href=3D"https://ftp.gnu.org/gnu/grub/grub-2.14=
-for-windows.zip.sig" rel=3D"noreferrer" target=3D"_blank">https://ftp.gnu.=
org/gnu/grub/grub-2.14-for-windows.zip.sig</a><br>
&gt;<br>
&gt; The GRUB documentation has been also updated and is available at<br>
&gt; <a href=3D"https://www.gnu.org/software/grub/grub-documentation.html" =
rel=3D"noreferrer" target=3D"_blank">https://www.gnu.org/software/grub/grub=
-documentation.html</a><br>
<br>
Unfortunately, grub-install fails for i386-pc with this version. This<br>
issue was reported in an earlier thread on this list.<br></blockquote><div>=
<br></div><div>Mike, is this issue actually fixed?</div><div><br></div><div=
>If possible, can you test latest RC=C2=A0<a href=3D"https://gitlab.freedes=
ktop.org/gnu-grub/grub/-/releases/grub-2.16-rc2">https://gitlab.freedesktop=
.org/gnu-grub/grub/-/releases/grub-2.16-rc2</a></div><div><br></div><div>Re=
port any issue on the new mailing list <span style=3D"background-color:rgb(=
255,255,255)"><font color=3D"#000000">(<span style=3D"font-family:-apple-sy=
stem,BlinkMacSystemFont,&quot;Segoe UI&quot;,Roboto,&quot;Helvetica Neue&qu=
ot;,Arial,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quo=
t;,&quot;Segoe UI Symbol&quot;"><a href=3D"mailto:grub-devel@lists.freedesk=
top.org">grub-devel@lists.freedesktop.org</a>) or the issue tracker on the =
repository itself (</span></font></span><span style=3D"background-color:tra=
nsparent"><a href=3D"https://gitlab.freedesktop.org/gnu-grub/grub/-/work_it=
ems">https://gitlab.freedesktop.org/gnu-grub/grub/-/work_items</a>)</span><=
span style=3D"font-family:-apple-system,BlinkMacSystemFont,&quot;Segoe UI&q=
uot;,Roboto,&quot;Helvetica Neue&quot;,Arial,sans-serif,&quot;Apple Color E=
moji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;;color:rgb=
(0,0,0)">.</span></div><div><span style=3D"background-color:rgb(255,255,255=
)"><font color=3D"#000000"><span style=3D"font-family:-apple-system,BlinkMa=
cSystemFont,&quot;Segoe UI&quot;,Roboto,&quot;Helvetica Neue&quot;,Arial,sa=
ns-serif,&quot;Apple Color Emoji&quot;,&quot;Segoe UI Emoji&quot;,&quot;Seg=
oe UI Symbol&quot;"><br></span></font></span></div><div><span style=3D"back=
ground-color:rgb(255,255,255)"><font color=3D"#000000"><span style=3D"font-=
family:-apple-system,BlinkMacSystemFont,&quot;Segoe UI&quot;,Roboto,&quot;H=
elvetica Neue&quot;,Arial,sans-serif,&quot;Apple Color Emoji&quot;,&quot;Se=
goe UI Emoji&quot;,&quot;Segoe UI Symbol&quot;">Leo</span></font></span></d=
iv><div><br></div><div>=C2=A0</div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">
<br>
sudo grub-install --boot-directory=3D/mnt/gentoo /dev/loop0<br>
Installing for i386-pc platform.<br>
grub-install: error: `/usr/lib/grub/i386-pc/kernel.img&#39; is<br>
miscompiled: its start address is 0x9074 instead of 0x9000: ld.gold<br>
bug?.<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--000000000000d0c481065a5c1a5a--



--===============1243042517017722666==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1243042517017722666==--


