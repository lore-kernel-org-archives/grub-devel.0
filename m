Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id AA949D1812A
	for <grub-devel@archiver.kernel.org>; Mon, 14 Oct 2024 16:04:45 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1t0NYX-0002AZ-Dj; Mon, 14 Oct 2024 12:04:25 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0NYR-0002AG-Nl
 for grub-devel@gnu.org; Mon, 14 Oct 2024 12:04:21 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1t0NYQ-0005e8-07
 for grub-devel@gnu.org; Mon, 14 Oct 2024 12:04:19 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1728921853;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=3fAJ1U5P1/oInVqaR2+71k4cb4JJYm/CZN9UuQ6cJMA=;
 b=RxT6juNuM9Ekr01yOC1sfQjeHsnR4NQ6aEoaFfaeKRq9IQcQ2YTrrmDSdDXTDDaB0GWw+K
 f5fw1m1Rq27GvDlXQuJ7ZUjZ7K/LLwMsGd5A+MJPPxwTeijC59EVlK8yV+bllII8B9dmxu
 a/pFBdC6KgrkSp3XGmrPb03yTfikxZ4=
Received: from mail-vk1-f197.google.com (mail-vk1-f197.google.com
 [209.85.221.197]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-290-dHcwsCZ3MrGXrvTKt6pg-w-1; Mon, 14 Oct 2024 12:04:11 -0400
X-MC-Unique: dHcwsCZ3MrGXrvTKt6pg-w-1
Received: by mail-vk1-f197.google.com with SMTP id
 71dfb90a1353d-50d30cc6cc4so576196e0c.3
 for <grub-devel@gnu.org>; Mon, 14 Oct 2024 09:04:11 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1728921848; x=1729526648;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=3fAJ1U5P1/oInVqaR2+71k4cb4JJYm/CZN9UuQ6cJMA=;
 b=hqOPLDmUhMJHdzrvcZaUED/408A3qZiQh9j+Wic+lxay2Cn8RnZLOKGmX2B+p4qDYa
 fTQZrl7ZFVZmP3yncHdbIa6eylECMUytfMHA5zf7RVzc73oaiO5mYAHS9LVWBu6ao/Md
 19Qdy3/ko48nwqVKYInBhJoc8kgT0Xq1hDHIVNL6lkC4kSzROkHpur68yfntAX8LQAjz
 jPHL+4fOUIXF1c8y8BheWjaj+6oPVB6Dm99M6AzXcuckLZYIURves4xjA9YlE1hotKDj
 UhADLWjtihQuFugHe0URAq+sdQ1TbPUQmwT4lh4lonkzzBxbZ3/s7E/wrKCwrHuaixzk
 JBzw==
X-Gm-Message-State: AOJu0Yy9JjJ7TPRR4JMrjhCAHZUgFCVf1O6l8t0xPgnSJkxOwJjJKf5/
 PN4GU8Ytg4/TlJiaPIl84ZAvcFABDePdTYs+BHdE/mOPrUILlr2gCJBjzC1Xb7LEZ7uViTxp6OP
 GP/lLD1Vwjfu/p98sUiomCHSuy8L2LHMN1f29lSTb0VYDDEeL8TA7Tf0cpJMS+TiSrVBbnhjeeN
 Dr8Z61zyYoJ5uteOf+XfsbM7S3CABDlb4=
X-Received: by 2002:a05:6122:209f:b0:50d:35d9:ad5a with SMTP id
 71dfb90a1353d-50d35d9b726mr5047837e0c.5.1728921847517; 
 Mon, 14 Oct 2024 09:04:07 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IGxcYJljqpf2t4Bw3vJ21eHVo3JgxNfeErlJYhdEvEpsRB6WP9Jla8JgkDaJC4lqnvML3D0k3LgGhISXPnenO0=
X-Received: by 2002:a05:6122:209f:b0:50d:35d9:ad5a with SMTP id
 71dfb90a1353d-50d35d9b726mr5047766e0c.5.1728921846876; Mon, 14 Oct 2024
 09:04:06 -0700 (PDT)
MIME-Version: 1.0
References: <20241011223836.368273-1-lsandova@redhat.com>
 <CAEg-Je8-v300_FX2=7t9FwbEPLt3=GRJwAaWzeAe7=3UvPnL5w@mail.gmail.com>
In-Reply-To: <CAEg-Je8-v300_FX2=7t9FwbEPLt3=GRJwAaWzeAe7=3UvPnL5w@mail.gmail.com>
From: Leo Sandoval <lsandova@redhat.com>
Date: Mon, 14 Oct 2024 10:03:55 -0600
Message-ID: <CACF7NTjmzFaWnMCFnG9Y9DWNUEtOD9SOCBEFEc_tvuJRc-+jAQ@mail.gmail.com>
Subject: Re: [PATCH v2 00/30] Second Distro-agnostic series taken from Fedora
 Rawhide
To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Neal Gompa <ngompa@fedoraproject.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.076,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_NONE=0.001,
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
Content-Type: multipart/mixed; boundary="===============1959851480851262383=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============1959851480851262383==
Content-Type: multipart/alternative; boundary="0000000000008720ca062471fcb5"

--0000000000008720ca062471fcb5
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Oct 12, 2024 at 8:55=E2=80=AFAM Neal Gompa <ngompa13@gmail.com> wro=
te:

> On Fri, Oct 11, 2024 at 6:39=E2=80=AFPM Leo Sandoval <lsandova@redhat.com=
> wrote:
> >
> > This is the second patch series, taken from Fedora Rawhide spec [1] tha=
t
> > is distro-agnostic. The goal is to merge most of them so all the
> community/distros
> > would benefit.
> >
> > Changes since v1:
> >     - delete 0024-efinet-and-bootp-add-support-for-dhcpv6.patch
> >       build issue, so for the moment discarting it
> >
> >     - delete 0025-bootp-New-net_bootp6-command.patch
> >       patch will be sent separately by mchang
> >
> >     - delete 0027-Make-grub_fatal-also-backtrace.patch
> >       not accepted
> >
> >     - delete 0028-Make-our-info-pages-say-grub2-where-appropriate.patch
> >       non-distro agnostic
> >
> >     - delete 0034-grub2-btrfs-04-grub2-install.patch
> >       patch will be revisited by author (mchang)
> >
> >     - delete 0036-grub2-btrfs-06-subvol-mount.patch
> >       not accepted
> >
> > Andrei Borzenkov (1):
> >   btrfs: Fallback to old subvol name scheme to support old snapshot
> >     config
> >
> > Jeff Mahoney (1):
> >   btrfs: Add ability to boot from subvolumes
> >
> > Josef Bacik (1):
> >   net/tcp: add window scaling support
> >
> > Michael Chang (4):
> >   btrfs: export btrfs_subvol and btrfs_subvolid
> >   btrfs: grub2-btrfs-03-follow_default
> >   btdfs: grub2-btrfs-05-grub2-mkconfig
> >   btrfs: Grub not working correctly with btrfs snapshots (bsc#1026511)
> >
> > Peter Jones (6):
> >   10_linux.in: Make grub2-mkconfig construct titles that look like the
> >     ones we want elsewhere.
> >   grub-get-kernel-settings.in: Add grub-get-kernel-settings and use it
> >     in 10_linux
> >   30_os-prober.in: just build chainloader entries, don't try any xnu
> >     xnu.
> >   btrfs: fix a bad null check
> >   efi: Add grub_efi_allocate_pool() and grub_efi_free_pool() wrappers.
> >   chainloader: Use grub_efi_...() memory helpers where reasonable.
> >
> > Robert Marshall (1):
> >   grub-set-password.in: Add friendly grub2 password config tool
> >     (#985962)
> >
>
> I appreciate that you're doing this, thank you! I've given some
> feedback on the btrfs patches, though alas I missed the v1 round where
> some of the patches were debated.
>

Thanks for the feedback Neal. I am about to bump the series version with
your comments and some descriptions provided by mchang.


>
>
>
> --
> =E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=
=EF=BC=81/ Always, there's only one truth!
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000008720ca062471fcb5
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr"><br></div><br><div class=3D"gmail_quote">=
<div dir=3D"ltr" class=3D"gmail_attr">On Sat, Oct 12, 2024 at 8:55=E2=80=AF=
AM Neal Gompa &lt;<a href=3D"mailto:ngompa13@gmail.com">ngompa13@gmail.com<=
/a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0=
px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">O=
n Fri, Oct 11, 2024 at 6:39=E2=80=AFPM Leo Sandoval &lt;<a href=3D"mailto:l=
sandova@redhat.com" target=3D"_blank">lsandova@redhat.com</a>&gt; wrote:<br=
>
&gt;<br>
&gt; This is the second patch series, taken from Fedora Rawhide spec [1] th=
at<br>
&gt; is distro-agnostic. The goal is to merge most of them so all the commu=
nity/distros<br>
&gt; would benefit.<br>
&gt;<br>
&gt; Changes since v1:<br>
&gt;=C2=A0 =C2=A0 =C2=A0- delete 0024-efinet-and-bootp-add-support-for-dhcp=
v6.patch<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0build issue, so for the moment discarting it=
<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- delete 0025-bootp-New-net_bootp6-command.patch<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0patch will be sent separately by mchang<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- delete 0027-Make-grub_fatal-also-backtrace.patch<=
br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0not accepted<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- delete 0028-Make-our-info-pages-say-grub2-where-a=
ppropriate.patch<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0non-distro agnostic<br>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- delete 0034-grub2-btrfs-04-grub2-install.patch<br=
>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0patch will be revisited by author (mchang)<b=
r>
&gt;<br>
&gt;=C2=A0 =C2=A0 =C2=A0- delete 0036-grub2-btrfs-06-subvol-mount.patch<br>
&gt;=C2=A0 =C2=A0 =C2=A0 =C2=A0not accepted<br>
&gt;<br>
&gt; Andrei Borzenkov (1):<br>
&gt;=C2=A0 =C2=A0btrfs: Fallback to old subvol name scheme to support old s=
napshot<br>
&gt;=C2=A0 =C2=A0 =C2=A0config<br>
&gt;<br>
&gt; Jeff Mahoney (1):<br>
&gt;=C2=A0 =C2=A0btrfs: Add ability to boot from subvolumes<br>
&gt;<br>
&gt; Josef Bacik (1):<br>
&gt;=C2=A0 =C2=A0net/tcp: add window scaling support<br>
&gt;<br>
&gt; Michael Chang (4):<br>
&gt;=C2=A0 =C2=A0btrfs: export btrfs_subvol and btrfs_subvolid<br>
&gt;=C2=A0 =C2=A0btrfs: grub2-btrfs-03-follow_default<br>
&gt;=C2=A0 =C2=A0btdfs: grub2-btrfs-05-grub2-mkconfig<br>
&gt;=C2=A0 =C2=A0btrfs: Grub not working correctly with btrfs snapshots (bs=
c#1026511)<br>
&gt;<br>
&gt; Peter Jones (6):<br>
&gt;=C2=A0 =C2=A0<a href=3D"http://10_linux.in" rel=3D"noreferrer" target=
=3D"_blank">10_linux.in</a>: Make grub2-mkconfig construct titles that look=
 like the<br>
&gt;=C2=A0 =C2=A0 =C2=A0ones we want elsewhere.<br>
&gt;=C2=A0 =C2=A0<a href=3D"http://grub-get-kernel-settings.in" rel=3D"nore=
ferrer" target=3D"_blank">grub-get-kernel-settings.in</a>: Add grub-get-ker=
nel-settings and use it<br>
&gt;=C2=A0 =C2=A0 =C2=A0in 10_linux<br>
&gt;=C2=A0 =C2=A0<a href=3D"http://30_os-prober.in" rel=3D"noreferrer" targ=
et=3D"_blank">30_os-prober.in</a>: just build chainloader entries, don&#39;=
t try any xnu<br>
&gt;=C2=A0 =C2=A0 =C2=A0xnu.<br>
&gt;=C2=A0 =C2=A0btrfs: fix a bad null check<br>
&gt;=C2=A0 =C2=A0efi: Add grub_efi_allocate_pool() and grub_efi_free_pool()=
 wrappers.<br>
&gt;=C2=A0 =C2=A0chainloader: Use grub_efi_...() memory helpers where reaso=
nable.<br>
&gt;<br>
&gt; Robert Marshall (1):<br>
&gt;=C2=A0 =C2=A0<a href=3D"http://grub-set-password.in" rel=3D"noreferrer"=
 target=3D"_blank">grub-set-password.in</a>: Add friendly grub2 password co=
nfig tool<br>
&gt;=C2=A0 =C2=A0 =C2=A0(#985962)<br>
&gt;<br>
<br>
I appreciate that you&#39;re doing this, thank you! I&#39;ve given some<br>
feedback on the btrfs patches, though alas I missed the v1 round where<br>
some of the patches were debated.<br></blockquote><div><br></div><div>Thank=
s for the feedback Neal. I am about to bump the series version with your co=
mments and some descriptions provided by mchang.</div><div>=C2=A0<br></div>=
<blockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-=
left:1px solid rgb(204,204,204);padding-left:1ex">
<br>
<br>
<br>
-- <br>
=E7=9C=9F=E5=AE=9F=E3=81=AF=E3=81=84=E3=81=A4=E3=82=82=E4=B8=80=E3=81=A4=EF=
=BC=81/ Always, there&#39;s only one truth!<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
</blockquote></div></div>

--0000000000008720ca062471fcb5--



--===============1959851480851262383==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============1959851480851262383==--


