Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1fNf16-00083b-5w
	for mharc-grub-devel@gnu.org; Tue, 29 May 2018 09:50:24 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56372)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fNf13-00082u-PJ
	for grub-devel@gnu.org; Tue, 29 May 2018 09:50:22 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1fNf11-0005Gy-Rk
	for grub-devel@gnu.org; Tue, 29 May 2018 09:50:21 -0400
Received: from mail-wm0-x236.google.com ([2a00:1450:400c:c09::236]:54480)
	by eggs.gnu.org with esmtps (TLS1.0:RSA_AES_128_CBC_SHA1:16)
	(Exim 4.71) (envelope-from <phcoder@gmail.com>) id 1fNf11-0005Fx-Bq
	for grub-devel@gnu.org; Tue, 29 May 2018 09:50:19 -0400
Received: by mail-wm0-x236.google.com with SMTP id f6-v6so40802822wmc.4
	for <grub-devel@gnu.org>; Tue, 29 May 2018 06:50:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
	h=mime-version:references:in-reply-to:from:date:message-id:subject:to; 
	bh=aZZLUdLxtLJBJWW/2id84ATSWsCSzzOkkxzEbbvQCqw=;
	b=qaQCczQh1TGFFujKbGJN0PuhKfvkreIgwKr2mq9kPkcC5uU8b6ZuxxfDAhJCY4aNJx
	7LwU7c0td6dKWDye77t7rBVtlZCEidatGT2FslCoAC74JW/RvhnJUcaWy4N2TFKz5wqi
	tv3fdGQtVcWBoCFUCTGNEuMDSGhT6Bu8mM8pDjOCzaG2H9yOY7rGPEPeMI3Qmiy8UM9q
	fQd2IfBgKUVRRoO0PveMYsWxhXuil6hYCUF2qrlO+8MarIaqE5fZ72qxBnUFD2VVgAA4
	pGpY0roou3bzCRz92iQmFmrpB7GbXTRyEwlWwvhpzez8DNLDMYRblqFHeo0JyzhCaFPL
	B9Tg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20161025;
	h=x-gm-message-state:mime-version:references:in-reply-to:from:date
	:message-id:subject:to;
	bh=aZZLUdLxtLJBJWW/2id84ATSWsCSzzOkkxzEbbvQCqw=;
	b=jUBmhVLH1mZxlZ1OBKHrtfI2XJhlIoVd9RsOQXM2Yez8LPVpxKQSffSBNdIm1iEHrM
	uBbaTwux8oOrpu2Pf2FqPkvsl9qmxeKt8LFdzaOzrDbQSPI8Kk4DfBQ12/FDs8VUsmWx
	+5iwl+dmp9p9Akwo+MGK5eb1gCFcqmm/xBKxa42D6mA+hByFMxIGVcPjIlLujoEfm7Vh
	nBvFQ0QbXlV83vDvUnJroeXPgnI+pDjwwH3jUwJJ5tEAZJQhKXYn4BjdKAEDDNwVkaLq
	3FHK4aW9/y1uTyh2HreQp7Q3gfRUI/+qoBByZ4FVSr1Nuy+zpTZCg4BbMBLaMqV1XRjq
	UDjw==
X-Gm-Message-State: ALKqPwe3JVjDSFZTIKG24MUnQ2KUAOWr7LT8Ljgxue6HJ9IXmFQxu2YF
	zPIWHFGul+4ZFJlDRRVWHQUDXrn2nn9f9vFJSoYahQ==
X-Google-Smtp-Source: AB8JxZp6+8jhH6q1TCfufJ64aglcjFSZAbn4xRTZWjSKWaZ+nz0gcmDGlzaHZ8SsaSfOdM4vPcKYfk2wf+O8CJTWcEM=
X-Received: by 2002:aa7:c489:: with SMTP id
	m9-v6mr19870995edq.266.1527601817764; 
	Tue, 29 May 2018 06:50:17 -0700 (PDT)
MIME-Version: 1.0
References: <6ef0e108-9b3c-0bb8-bf28-7fa013f01963@basealt.ru>
	<20180510193551.GL25320@router-fw-old.local.net-space.pl>
	<37013391-18cb-f1f7-6b7a-c6960f77c84b@basealt.ru>
	<20180514171303.GA8760@router-fw-old.local.net-space.pl>
	<348aa32f-a9bc-fe4d-0df5-d4c9982de3ef@basealt.ru>
In-Reply-To: <348aa32f-a9bc-fe4d-0df5-d4c9982de3ef@basealt.ru>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Tue, 29 May 2018 15:50:04 +0200
Message-ID: <CAEaD8JN+8JyRwTP+Qgcqbx_8quqTB-Fn4P__CNsq8voFg5h7xw@mail.gmail.com>
Subject: Re: [PATCH] Enable /dev/mapper/dm-[0-9]-* scanning
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="000000000000b4c8a3056d588345"
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 2a00:1450:400c:c09::236
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 29 May 2018 13:50:23 -0000

--000000000000b4c8a3056d588345
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 29 May 2018, 13:58 Oleg Solovyov, <mcpain@basealt.ru> wrote:

> Anybody?
>
Why do you need this? Normally the same devices should be under
/dev/mapper. Using dm-X will mess up some other code most likely

>
>
> 14.05.2018 20:13, Daniel Kiper =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
> > On Fri, May 11, 2018 at 02:32:48PM +0300, Oleg Solovyov wrote:
> >> Thanks for review
> >> New version is attached
> >>
> >> From 19e3f13632a20a0b1be12b6d6ff4c52ba4f3b4d6 Mon Sep 17 00:00:00 2001
> >> From: Oleg Solovyov <mcpain@altlinux.org>
> >> Date: Fri, 11 May 2018 13:55:46 +0300
> >> Subject: [PATCH] Don't skip /dev/mapper/dm-* devices
> >>
> >> This patch ensures that grub-probe will find the root device placed in
> >> /dev/mapper/dm-[0-9]+-.*
> >> e.g. device named /dev/mapper/dm-0-luks will be found and grub.cfg wil=
l
> >> be updated properly, enabling the system to boot.
> >>
> >> Signed-off-by: Oleg Solovyov <mcpain@altlinux.org>
> > Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>
> >
> > If there are no objections I will apply this patch in a week or so.
> >
> > Next time please use "git send-email" to send the patches.
> >
> > Daniel
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > https://lists.gnu.org/mailman/listinfo/grub-devel
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--000000000000b4c8a3056d588345
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<br><br><div class=3D"gmail_quote"><div dir=3D"ltr">On Tue, 29 May 2018, 13=
:58 Oleg Solovyov, &lt;<a href=3D"mailto:mcpain@basealt.ru">mcpain@basealt.=
ru</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margi=
n:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">Anybody?<br></blo=
ckquote></div><div>Why do you need this? Normally the same devices should b=
e under /dev/mapper. Using dm-X will mess up some other code most likely</d=
iv><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=3D"ma=
rgin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex">
<br>
<br>
14.05.2018 20:13, Daniel Kiper =D0=BF=D0=B8=D1=88=D0=B5=D1=82:<br>
&gt; On Fri, May 11, 2018 at 02:32:48PM +0300, Oleg Solovyov wrote:<br>
&gt;&gt; Thanks for review<br>
&gt;&gt; New version is attached<br>
&gt;&gt;<br>
&gt;&gt; From 19e3f13632a20a0b1be12b6d6ff4c52ba4f3b4d6 Mon Sep 17 00:00:00 =
2001<br>
&gt;&gt; From: Oleg Solovyov &lt;<a href=3D"mailto:mcpain@altlinux.org" tar=
get=3D"_blank">mcpain@altlinux.org</a>&gt;<br>
&gt;&gt; Date: Fri, 11 May 2018 13:55:46 +0300<br>
&gt;&gt; Subject: [PATCH] Don&#39;t skip /dev/mapper/dm-* devices<br>
&gt;&gt;<br>
&gt;&gt; This patch ensures that grub-probe will find the root device place=
d in<br>
&gt;&gt; /dev/mapper/dm-[0-9]+-.*<br>
&gt;&gt; e.g. device named /dev/mapper/dm-0-luks will be found and grub.cfg=
 will<br>
&gt;&gt; be updated properly, enabling the system to boot.<br>
&gt;&gt;<br>
&gt;&gt; Signed-off-by: Oleg Solovyov &lt;<a href=3D"mailto:mcpain@altlinux=
.org" target=3D"_blank">mcpain@altlinux.org</a>&gt;<br>
&gt; Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.co=
m" target=3D"_blank">daniel.kiper@oracle.com</a>&gt;<br>
&gt;<br>
&gt; If there are no objections I will apply this patch in a week or so.<br=
>
&gt;<br>
&gt; Next time please use &quot;git send-email&quot; to send the patches.<b=
r>
&gt;<br>
&gt; Daniel<br>
&gt;<br>
&gt; _______________________________________________<br>
&gt; Grub-devel mailing list<br>
&gt; <a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu=
.org</a><br>
&gt; <a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"n=
oreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-de=
vel</a><br>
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

--000000000000b4c8a3056d588345--

