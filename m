Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id 384D8CAC592
	for <grub-devel@archiver.kernel.org>; Fri, 19 Sep 2025 18:13:50 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1uzfbh-0004qa-JZ; Fri, 19 Sep 2025 14:13:17 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uzfbf-0004qI-Ux
 for grub-devel@gnu.org; Fri, 19 Sep 2025 14:13:15 -0400
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1uzfbd-0001ee-N1
 for grub-devel@gnu.org; Fri, 19 Sep 2025 14:13:15 -0400
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1758305590;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=EK8vBPbCxClZfq0IWudUz0kETqf5NE7I2g65hXmjQrQ=;
 b=fNQJNePeXDPeDi4206p3lC5aZc8A1WBGOJAPr2TM+Kht0vy/lUlGy7hkVIxR+ozkB4NADm
 2VdaB+TjXggGd91/00d3kKr3Kl/iXhoVXJ5EuR85By+vAw5CqufY0jTtSK/dps84vKFXdO
 kWgRkzttUXLwZEApw6SgX0rxQNU5w5g=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-687-PD_VqreAPu6W3CgkViydVQ-1; Fri, 19 Sep 2025 14:13:07 -0400
X-MC-Unique: PD_VqreAPu6W3CgkViydVQ-1
X-Mimecast-MFC-AGG-ID: PD_VqreAPu6W3CgkViydVQ_1758305587
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-79390b83c48so44584676d6.1
 for <grub-devel@gnu.org>; Fri, 19 Sep 2025 11:13:07 -0700 (PDT)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1758305587; x=1758910387;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-message-state:from:to:cc:subject:date:message-id
 :reply-to;
 bh=EK8vBPbCxClZfq0IWudUz0kETqf5NE7I2g65hXmjQrQ=;
 b=j0bYXqBiy+cagbgwgnOQXIsr4UqmLYAoEY1lAtD8cBiFJcSpqTCKyZ4lSECClJgHoq
 Mm1GuDfjLOwzCJU/eJ+xt+d7WRqx1l7urp+tqvIqf8peeoJF+zwtsJAqmuiZCIcftSay
 E5i5JBBn9tIavlPRxfaDbQhm+mPp1EJ5LPaDX5l08K+obwHUyC3qMep6ZjTWFmdHmVuH
 qOreYi8ct4GqCpf6kFH+YnF/CVKKY3sMrq4CFgEnULJ0mWJlk6vTdJsupuxihmcfyWlb
 9sHVLa6fjAZCo1E0ZzxRm2MxOm0LcKvhG+7zcGhTOxDGnKso1RF5B+N+vJcY+k+c6zqS
 O0eA==
X-Gm-Message-State: AOJu0YzW1qFYqWPNlrcGQlHKVBalkXY+Bgw/RTFuIIzceNC47+oQrJni
 meVHxFh03gTIfNFRn6hG3Ex5tzOelWGiT9zx3UkQwgUs3fJ8/y4JMcxjlUEqeQuJMEeRvUTRuSS
 Jp/3v7F8nKdOYDc/RYfNVrdeWEC2iPjLnvrSW2Tuq2Atgn4/CeG56c6/lTr+e689rmbnGgd4JiK
 pcIz3f9QOh/2IBues2j+PQ6zxUn60=
X-Gm-Gg: ASbGnctPeibufKA1ZAa2Vpn0A+HCQzN5hflhsSptNIn8YyXtisiRkrj9/6L6WcN6AvO
 H/NrMxCZ4GuiM5eV+8qcDJ/9kv5t3W/Bwbs4grCOTmN8+HLeRi/kkTgOBfk93PHZlgsAoEJwidv
 6Q2yyMWii8dUJ2gizL5uTnLBOtdC6x98gLHflUI9CCl20iK5ws8SQ=
X-Received: by 2002:a05:6214:aca:b0:740:f45c:5d49 with SMTP id
 6a1803df08f44-79910ca7108mr46538796d6.1.1758305587019; 
 Fri, 19 Sep 2025 11:13:07 -0700 (PDT)
X-Google-Smtp-Source: AGHT+IFYGJzk9fOh2yT/c08sWkMS56skqthcPcLL16rAwoUyJFE45Pe/LNh/Nan9ToQZksN9IptYV/UroBi57xCx7qQ=
X-Received: by 2002:a05:6214:aca:b0:740:f45c:5d49 with SMTP id
 6a1803df08f44-79910ca7108mr46538486d6.1.1758305586560; Fri, 19 Sep 2025
 11:13:06 -0700 (PDT)
MIME-Version: 1.0
References: <CACF7NTjPq90Uh=rH2HruU2-Q9yrT6fukPPLa6yH=Jj_qnXPBEw@mail.gmail.com>
 <CA+04=DaXfiySbRYbfXA5BOLdP+e07=+ERt+MHuJ8bmzS+JA2=A@mail.gmail.com>
In-Reply-To: <CA+04=DaXfiySbRYbfXA5BOLdP+e07=+ERt+MHuJ8bmzS+JA2=A@mail.gmail.com>
Date: Fri, 19 Sep 2025 12:12:55 -0600
X-Gm-Features: AS18NWDpFW2Xm4TTomgT5JC6aLmNrtMj8dth1awKntjhkGPDJswKFdpeAQ4g76w
Message-ID: <CACF7NThbpsUMeL9rMzqWg4WhuC2GSaQSY=NVUnxM2QB=qL4Vaw@mail.gmail.com>
Subject: Re: make check: error on erofs_test
To: Andrew Hamilton <adhamilt@gmail.com>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: ivDcv6z4UJbRx81C5QxPTN6J9eIeDiWOPpXQzYITtI4_1758305587
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -21
X-Spam_score: -2.2
X-Spam_bar: --
X-Spam_report: (-2.2 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.105,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H4=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_PASS=-0.001,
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
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>,
 The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/mixed; boundary="===============8033921584412280280=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8033921584412280280==
Content-Type: multipart/alternative; boundary="000000000000e4e265063f2b6b9e"

--000000000000e4e265063f2b6b9e
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Andrew. Let me rebase my branch on top of yours and re-test. I do
have other fixes/improvements that I am planning to send.

Leo

On Fri, Sep 19, 2025 at 11:58=E2=80=AFAM Andrew Hamilton <adhamilt@gmail.co=
m> wrote:

> Hello,
>
> I sent a patch for this particular failure in this thread last month:
> https://lists.nongnu.org/archive/html/grub-devel/2025-08/msg00251.html
>
> In the parent thread, I have a couple other fixes for test failures
> (one to ext234_test and a partial fix for a zfs_test failure without
> zstd support in the test utility):
> https://lists.nongnu.org/archive/html/grub-devel/2025-08/msg00249.html
>
> It looks like it has not been merged to master yet, I'm not sure if
> it's on the radar still.
>
>
> Thank you,
> Andrew
>
> On Fri, Sep 19, 2025 at 12:12=E2=80=AFPM Leo Sandoval via Grub-devel
> <grub-devel@gnu.org> wrote:
> >
> > I trying to pass all (make) checks on a Fedora f42 VM but I observing
> this error (and several more that I will send separately) which is log on
> the erofs_test.log after running 'make check'
> >
> > + ./grub-fs-tester erofs_compact
> > 1024+0 records in
> > 1024+0 records out
> > 1048576 bytes (1.0 MB, 1.0 MiB) copied, 0.000699316 s, 1.5 GB/s
> > mkfs.erofs -L "g;/=C3=A9=D1=82 =F0=AF=A6=9B=F0=9F=98=81" -Eforce-inode-=
compact
> /tmp/grub-fs-tester.20250919185302726457590.erofs_compact.CG4/erofs_compa=
ct_512_4096_1_0.img
> /tmp/grub-fs-tester.20250919185302726457590.erofs_compact.CG4/master
> > <E> erofs: invalid volume label
> > Try 'mkfs.erofs --help' for more information.
> > mkfs.erofs 1.8.10
> > FAIL erofs_test (exit status: 1)
> >
> >
> >
> > which as error indicates, there is something wrong with the label. Labe=
l
> is not ASCII which is perhaps intended.
> >
> > Is this a known issue?
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--000000000000e4e265063f2b6b9e
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks Andrew. Let me rebase my branch on top of yours and=
 re-test. I do have other fixes/improvements that I am planning to send.<di=
v><br></div><div>Leo</div></div><br><div class=3D"gmail_quote gmail_quote_c=
ontainer"><div dir=3D"ltr" class=3D"gmail_attr">On Fri, Sep 19, 2025 at 11:=
58=E2=80=AFAM Andrew Hamilton &lt;<a href=3D"mailto:adhamilt@gmail.com">adh=
amilt@gmail.com</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" s=
tyle=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);pad=
ding-left:1ex">Hello,<br>
<br>
I sent a patch for this particular failure in this thread last month:<br>
<a href=3D"https://lists.nongnu.org/archive/html/grub-devel/2025-08/msg0025=
1.html" rel=3D"noreferrer" target=3D"_blank">https://lists.nongnu.org/archi=
ve/html/grub-devel/2025-08/msg00251.html</a><br>
<br>
In the parent thread, I have a couple other fixes for test failures<br>
(one to ext234_test and a partial fix for a zfs_test failure without<br>
zstd support in the test utility):<br>
<a href=3D"https://lists.nongnu.org/archive/html/grub-devel/2025-08/msg0024=
9.html" rel=3D"noreferrer" target=3D"_blank">https://lists.nongnu.org/archi=
ve/html/grub-devel/2025-08/msg00249.html</a><br>
<br>
It looks like it has not been merged to master yet, I&#39;m not sure if<br>
it&#39;s on the radar still.<br>
<br>
<br>
Thank you,<br>
Andrew<br>
<br>
On Fri, Sep 19, 2025 at 12:12=E2=80=AFPM Leo Sandoval via Grub-devel<br>
&lt;<a href=3D"mailto:grub-devel@gnu.org" target=3D"_blank">grub-devel@gnu.=
org</a>&gt; wrote:<br>
&gt;<br>
&gt; I trying to pass all (make) checks on a Fedora f42 VM but I observing =
this error (and several more that I will send separately) which is log on t=
he erofs_test.log after running &#39;make check&#39;<br>
&gt;<br>
&gt; + ./grub-fs-tester erofs_compact<br>
&gt; 1024+0 records in<br>
&gt; 1024+0 records out<br>
&gt; 1048576 bytes (1.0 MB, 1.0 MiB) copied, 0.000699316 s, 1.5 GB/s<br>
&gt; mkfs.erofs -L &quot;g;/=C3=A9=D1=82 =F0=AF=A6=9B=F0=9F=98=81&quot; -Ef=
orce-inode-compact /tmp/grub-fs-tester.20250919185302726457590.erofs_compac=
t.CG4/erofs_compact_512_4096_1_0.img /tmp/grub-fs-tester.202509191853027264=
57590.erofs_compact.CG4/master<br>
&gt; &lt;E&gt; erofs: invalid volume label<br>
&gt; Try &#39;mkfs.erofs --help&#39; for more information.<br>
&gt; mkfs.erofs 1.8.10<br>
&gt; FAIL erofs_test (exit status: 1)<br>
&gt;<br>
&gt;<br>
&gt;<br>
&gt; which as error indicates, there is something wrong with the label. Lab=
el is not ASCII which is perhaps intended.<br>
&gt;<br>
&gt; Is this a known issue?<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
<br>
</blockquote></div>

--000000000000e4e265063f2b6b9e--



--===============8033921584412280280==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8033921584412280280==--


