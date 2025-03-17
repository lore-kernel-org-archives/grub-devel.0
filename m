Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 25E7BC35FF3
	for <grub-devel@archiver.kernel.org>; Mon, 17 Mar 2025 09:37:12 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1tu6tj-0002gu-Ab; Mon, 17 Mar 2025 05:36:39 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1tu6td-0002gc-Au
 for grub-devel@gnu.org; Mon, 17 Mar 2025 05:36:33 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <mlewando@redhat.com>)
 id 1tu6tb-0005w0-3U
 for grub-devel@gnu.org; Mon, 17 Mar 2025 05:36:33 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1742204184;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=ISK5qYXsUvt0sp0Pk8p69uPjbnASYRJ07GrL90Z+uVY=;
 b=M4I1PNcYpFwX153rOg1Wfv9q0B5B2KiUVUeizJ64GTAAIQNMGqFPBwttDnautc/coc3RV9
 auaeprX+iL/pWoCSK8Oro19YzYSymdU3Kl0+WZgpAi99EnnDvGaSr01CxS/oHXNIWYYLF9
 Y57SeYjGY1SgZxYxg6qGdGSeWqJWAQE=
Received: from mail-pj1-f72.google.com (mail-pj1-f72.google.com
 [209.85.216.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-452-y2o0l4UlNceEd_OJJyhVqw-1; Mon, 17 Mar 2025 05:36:22 -0400
X-MC-Unique: y2o0l4UlNceEd_OJJyhVqw-1
X-Mimecast-MFC-AGG-ID: y2o0l4UlNceEd_OJJyhVqw_1742204181
Received: by mail-pj1-f72.google.com with SMTP id
 98e67ed59e1d1-2ff69646218so5170780a91.3
 for <grub-devel@gnu.org>; Mon, 17 Mar 2025 02:36:22 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1742204181; x=1742808981;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=ISK5qYXsUvt0sp0Pk8p69uPjbnASYRJ07GrL90Z+uVY=;
 b=QL3g3ZHZiAUc3M+bwqiNJ+aJa0brOXhGzu9WH22t9kw0qFgNKZTlc06hrmohpprFNM
 7Tb3pRuqA6poIQorujH5qX4wOZxWkCK3XD5Uc+rpUdlQOuwxux87QEjI7SIRAFpmJHBG
 7H/wVhmCiitrkmsMXA/eBGhghNAnd3fHVKpKhhuYLvMRyBCxPFT4sYOKK60KC54+aBPi
 Zj/dm6y/qLSNGYrsRHF5rBJrnnfPjaW/4Qj/RKusBafeDn8Vkx32S/hfXjjjQhQ42RVW
 wbcJ/lgcbklrK7N0wnUzVLqm5W2nLrREE6yLj8TgOQPbSrbjEi640eQxoPxSnA8VC2IG
 trrg==
X-Gm-Message-State: AOJu0YzjLI06MufKZdcqvFkFi82GYlwsHZQM/pKSJviER9Dq6QF7j/tJ
 rP6dmp64X64uIGpSUEavlxJLApUPXjbYuRm1nbTf524po+//HJhyknxQy4ecLEh3VL/xQE0EL0S
 qWsJaETJK/PKay7a2EFaiK4JuHDieibSuHO0fl0TIxDTXV17ZBO8rp+yB83VliIN7qLPQnOoSRk
 zJvMEB0l5AlkWykSAgVnK4h1VKyh1uOK6H1w==
X-Gm-Gg: ASbGncssqgEQKDqAtj4fHv/TZb5n6T+zia8IH4r1/u/KwQYsNex53J4w2V8JbiYMCYA
 M6YY4I1Z9X3KFce9vO+Z+AAc//Kt5tV5NYCIXaE4fqAW5tx+6BdV1ZJcL+XEkOhl8zHDvtP8U
X-Received: by 2002:a17:90b:568c:b0:2ff:4f04:4261 with SMTP id
 98e67ed59e1d1-30151d65696mr11596861a91.34.1742204181023; 
 Mon, 17 Mar 2025 02:36:21 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFnm1xEduOSwRVmPtfDBHJrcsJOaT/NZVWqUcsOie/7MpfQhfUDFtgP5Z15QNMGx5K7rJYCABftvo9NddcXBQI=
X-Received: by 2002:a17:90b:568c:b0:2ff:4f04:4261 with SMTP id
 98e67ed59e1d1-30151d65696mr11596840a91.34.1742204180561; Mon, 17 Mar 2025
 02:36:20 -0700 (PDT)
MIME-Version: 1.0
References: <247bdb6cb82a1f0de055985984a60f29f47af6d4.camel@z-51.de>
 <892ee859-c01e-42c5-9404-5b1540203ad4@gmail.com>
In-Reply-To: <892ee859-c01e-42c5-9404-5b1540203ad4@gmail.com>
Date: Mon, 17 Mar 2025 10:36:09 +0100
X-Gm-Features: AQ5f1JofA4Xle2vrGHb3BDsVaF8rv4_37oh39B69oLKW_40Z5ZozXzvplC2NKAk
Message-ID: <CA+tGYp6hsed-aFYR+JK7kybCqPqQHaoB5gt2B9BF1rTPWizjbg@mail.gmail.com>
Subject: Re: Segfault with NTFS CVE fixes
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: 5qa-3r1M4SiG14k9s0w4rKesX-1RwWzpMzpIDVOGGc4_1742204181
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=mlewando@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -23
X-Spam_score: -2.4
X-Spam_bar: --
X-Spam_report: (-2.4 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.333,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H2=-0.01,
 RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001, RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001,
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
From: Marta Lewandowska via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Marta Lewandowska <mlewando@redhat.com>, Felix Zielcke <fzielcke@z-51.de>,
 1100470@bugs.debian.org, 1100470-forwarded@bugs.debian.org
Content-Type: multipart/mixed; boundary="===============3664959879085869460=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============3664959879085869460==
Content-Type: multipart/alternative; boundary="0000000000004f23f606308685fc"

--0000000000004f23f606308685fc
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

You're not the only ones who have bugs reported... we're got one and Arch
as well. I sent this email to the list a week ago; I don't know where it
got lost...

---
Hi,

This patch also fixes an issue introduced by the original patch involving
dual booting: grub-mount seg faults when trying to mount an ntfs volume,
e.g., when grub-mkconfig is run. There are bugs for this on fedora [1] and
arch [2], so further review of this patch is really appreciated!

thanks!
marta

[1] https://bugzilla.redhat.com/show_bug.cgi?id=3D2350327
[2]
https://gitlab.archlinux.org/archlinux/packaging/packages/grub/-/issues/11


On Sat, Mar 15, 2025 at 3:14=E2=80=AFPM Eric Valette <eric.valette@gmail.co=
m> wrote:

> On 15/03/2025 08:54, Felix Zielcke wrote:
> > Hi,
> >
> > on Debian we got a bug report with a segfault in grub-mount when we
> > added the CVE fixes to it:
> >
> > https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1100470
> >
> > It crashes on all 3 Windows NTFS Partitions with this:
> >
> > Program received signal SIGSEGV, Segmentation fault.
> > Download failed: Invalid argument.  Continuing without source file
> > ./obj/grub-pc/../../grub-core/fs/ntfs.c.
> > 0x000055555557de34 in find_attr (at=3Dat@entry=3D0x555555694ea0,
> >       attr=3Dattr@entry=3D128 '\200') at ../../grub-core/fs/ntfs.c:390
> > warning: 390    ../../grub-core/fs/ntfs.c: No such file or directory
> >
> > Line 390 is the same AFAICS on upstream grub.git and Debian packaging:
> >
> > while (at->attr_cur < mft_end && *at->attr_cur !=3D 0xFF)
> >
> > I don't know what is special on their NTFS partitions. I can't
> > reproduce this with my own dual-boot system.
> >
> Just for the record :
>
>      1) NTFS fs have been created using W10 or W11 tools,
>
>      2) I did run from windows cmd line  chkdsk /r /x /f on one of the
> three NTFS fs triggering the problem,
>
>      3) no error found
>
>      4) But it still segfault,
>
> --
> Eric Valette
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000004f23f606308685fc
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">You&#39;re not the only ones who have bug=
s reported... we&#39;re got one and Arch as well. I sent this email to the =
list a week ago; I don&#39;t know where it got lost...<div><br></div><div>-=
--</div><div>Hi,</div><div><br></div><div>This patch also fixes=20
an issue introduced by the original patch involving dual booting:=20
grub-mount seg faults when trying to mount an ntfs volume, e.g., when=20
grub-mkconfig is run. There are bugs for this on fedora [1] and arch=20
[2], so further review of this patch is really appreciated!</div><div><br><=
/div><div>thanks!</div><div>marta <br></div><div><br></div><div>[1] <a href=
=3D"https://bugzilla.redhat.com/show_bug.cgi?id=3D2350327" target=3D"_blank=
">https://bugzilla.redhat.com/show_bug.cgi?id=3D2350327</a></div><div>[2] <=
a href=3D"https://gitlab.archlinux.org/archlinux/packaging/packages/grub/-/=
issues/11" target=3D"_blank">https://gitlab.archlinux.org/archlinux/packagi=
ng/packages/grub/-/issues/11</a></div></div><br></div><br><div class=3D"gma=
il_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail_attr">On Sa=
t, Mar 15, 2025 at 3:14=E2=80=AFPM Eric Valette &lt;<a href=3D"mailto:eric.=
valette@gmail.com">eric.valette@gmail.com</a>&gt; wrote:<br></div><blockquo=
te class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-left:1px =
solid rgb(204,204,204);padding-left:1ex">On 15/03/2025 08:54, Felix Zielcke=
 wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; on Debian we got a bug report with a segfault in grub-mount when we<br=
>
&gt; added the CVE fixes to it:<br>
&gt;<br>
&gt; <a href=3D"https://bugs.debian.org/cgi-bin/bugreport.cgi?bug=3D1100470=
" rel=3D"noreferrer" target=3D"_blank">https://bugs.debian.org/cgi-bin/bugr=
eport.cgi?bug=3D1100470</a><br>
&gt;<br>
&gt; It crashes on all 3 Windows NTFS Partitions with this:<br>
&gt;<br>
&gt; Program received signal SIGSEGV, Segmentation fault.<br>
&gt; Download failed: Invalid argument.=C2=A0 Continuing without source fil=
e<br>
&gt; ./obj/grub-pc/../../grub-core/fs/ntfs.c.<br>
&gt; 0x000055555557de34 in find_attr (at=3Dat@entry=3D0x555555694ea0,<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0attr=3Dattr@entry=3D128 &#39;\200&#39;) at .=
./../grub-core/fs/ntfs.c:390<br>
&gt; warning: 390=C2=A0 =C2=A0 ../../grub-core/fs/ntfs.c: No such file or d=
irectory<br>
&gt;<br>
&gt; Line 390 is the same AFAICS on upstream grub.git and Debian packaging:=
<br>
&gt;<br>
&gt; while (at-&gt;attr_cur &lt; mft_end &amp;&amp; *at-&gt;attr_cur !=3D 0=
xFF)<br>
&gt;<br>
&gt; I don&#39;t know what is special on their NTFS partitions. I can&#39;t=
<br>
&gt; reproduce this with my own dual-boot system.<br>
&gt;<br>
Just for the record :<br>
<br>
=C2=A0=C2=A0=C2=A0=C2=A0 1) NTFS fs have been created using W10 or W11 tool=
s,<br>
<br>
=C2=A0=C2=A0=C2=A0=C2=A0 2) I did run from windows cmd line=C2=A0 chkdsk /r=
 /x /f on one of the <br>
three NTFS fs triggering the problem,<br>
<br>
=C2=A0=C2=A0=C2=A0=C2=A0 3) no error found<br>
<br>
=C2=A0=C2=A0=C2=A0=C2=A0 4) But it still segfault,<br>
<br>
-- <br>
Eric Valette<br>
<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div>

--0000000000004f23f606308685fc--



--===============3664959879085869460==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============3664959879085869460==--


