Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1k1NpC-0007P0-SU
	for mharc-grub-devel@gnu.org; Fri, 31 Jul 2020 01:43:22 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:55810)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <flavioalsoares@gmail.com>)
 id 1k1NpB-0007OJ-9f
 for grub-devel@gnu.org; Fri, 31 Jul 2020 01:43:21 -0400
Received: from mail-lj1-x234.google.com ([2a00:1450:4864:20::234]:38760)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <flavioalsoares@gmail.com>)
 id 1k1Np9-0001pO-Hq
 for grub-devel@gnu.org; Fri, 31 Jul 2020 01:43:21 -0400
Received: by mail-lj1-x234.google.com with SMTP id x9so31272677ljc.5
 for <grub-devel@gnu.org>; Thu, 30 Jul 2020 22:43:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20161025;
 h=mime-version:from:date:message-id:subject:to;
 bh=7LOvf6xIvjegdDJhKu79dWS8kXfWIfrIeFCe6ep8O7I=;
 b=NqZimpiLqFumhkIZgWsFo5XzKoYf+xaOKOsk1lRFwb+9bfO4MfHAOGKGDIhodADnX6
 JD9rKrU+two6IP8MU+gLpw7jXurvLs7ySiZD50AE8sxEuneVPdUVSkliNI+90E8lUSiN
 dGIkaJh5GRt9TxjLoicjo7PQefeHnMUoyxFSLdapo35m111lJIUBKxhqmxiyZiWgBQWe
 2g0R3Gx/Aab1xn6H09lv95KJQoU8mRHBL5nKXtKlftCSHHnASNNwB+2HOhL6NUfoIEx8
 Cyxs2TNdB3YhAJnokHtkOTHYigf/cTV4FdbMhQbgCWXfJX5I+M6qg5ogZh9Cfur3MGkR
 pJ3A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:from:date:message-id:subject:to;
 bh=7LOvf6xIvjegdDJhKu79dWS8kXfWIfrIeFCe6ep8O7I=;
 b=pEZyya7EZNEsINDRKw1XeFuVNRLmdwlzGXFt1X8b/o7sbNlJnwbUEhSVlpuf+gL+3I
 afeRxHLTlodYsbL+yIbjssuUooU/saCDt7oQeGPFe+ZbxZL4Gvth2YFygYk76xV/eYxu
 NwV6M+M+O68DAkFHCr+hGLYkUw9XECqo2+X6ntbK7DiFTJY/u0PrXdhsBHqlQMp1JwXR
 6mLasLwt+/nzm0oSXpsB8AYJV8i9pS5Znk3ovs13AuOzUZ9TDs8frFbXE4LJAYC82p8Z
 BZGb3GgmMzIxbqX2tTdOR9pN8U39Y5TYWmu4cUF2wz2krKcAV0QlartACM3FwzYSPTGi
 oZQg==
X-Gm-Message-State: AOAM531mM4Vow61YtOdbBE3i/iEqACftKcsefFabKD1GIB3L4h9LWLio
 5ynbZNcqhIYDuRgQfOih2mfbFfuG1fmiQ2+Lu9qqcdouMTc=
X-Google-Smtp-Source: ABdhPJzs/Iiw4ONeyAvU7SUTeuE98Jxxo+ACvMEKBzBE1LFNIzg2Y9a3/h8XYlhfF1gIP6CtwR/4ndrs8Dq8iFiD59s=
X-Received: by 2002:a2e:1548:: with SMTP id 8mr964771ljv.279.1596174195423;
 Thu, 30 Jul 2020 22:43:15 -0700 (PDT)
MIME-Version: 1.0
From: =?UTF-8?Q?Fl=C3=A1vio_Alberto?= <flavioalsoares@gmail.com>
Date: Fri, 31 Jul 2020 02:43:04 -0300
Message-ID: <CAHztHmR+pc3ZyPTtxM07TRewMayKSAFuk5TxaoBGaVOud0Xzaw@mail.gmail.com>
Subject: Newbie doubts about GRUB memory allocation
To: grub-devel@gnu.org
Content-Type: multipart/alternative; boundary="000000000000eaff5905abb6436d"
Received-SPF: pass client-ip=2a00:1450:4864:20::234;
 envelope-from=flavioalsoares@gmail.com; helo=mail-lj1-x234.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.23
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 31 Jul 2020 05:43:21 -0000

--000000000000eaff5905abb6436d
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hello all,
I`m a newbie in grub code (reasonably experienced as user) and excuse-me if
this isn=C2=B4t the correct list to ask this question.
I=C2=B4m studying the GRUB allocation code because I want to write a module=
 that
finds the greatest (or a list of) free memory chunk on machine memory to
write data on this/these found memory areas. During this proceeding I=C2=B4=
m not
allocating any memory to avoid change and corrupt GRUB memory management
structures.

To do this I'm write a module using grub_machine_mmap_iterate() function to
send to my callback the memory region and looking at the start of this
region for a existence of a  grub_mm_region_t structure and iterating in
first pointer structure field to find these free memory until find the next
that points to first element.

My doubts are if the "first" pointer field points to a list of free areas
or used areas, and if this area is free space can I write on these spaces
respecting the sizes without destroying any GRUB data ?

For example, doing a manual analysis using gdb + X86 guest QEMU with 768MB
of RAM I noticed that in 0x100010 there's an area with  0x2fbaceb bytes,
can I write on this space ?
If I follow the next pointer of  grub_mm_header_t I'll find the others
machine free memory area ?

(gdb) p/x *(grub_mm_region_t)0x100000
$14 =3D {first =3D 0x2fcbcf90, next =3D 0x0, pre_size =3D 0x0, size =3D 0x2=
fedfff0}
(gdb) p/x *(grub_mm_header_t)0x2fcbcf90
$15 =3D {next =3D 0x2fcb4ed0, size =3D 0x4, magic =3D 0x2d3c2808, padding =
=3D {0x0,
0x0, 0x0, 0x0}}
(gdb) p/x *(grub_mm_header_t)0x2fcb4ed0
$16 =3D {next =3D 0x100010, size =3D 0x801, magic =3D 0x2d3c2808, padding =
=3D {0x0,
0x0, 0x0, 0x0}}
(gdb) p/x *(grub_mm_header_t)0x100010
$17 =3D {next =3D 0x2ffda8d0, size =3D 0x2fbaceb, magic =3D 0x2d3c2808, pad=
ding =3D
{0xf3, 0xa4, 0xbe, 0x25}}
(gdb) p/x *(grub_mm_header_t)0x2ffda8d0
$18 =3D {next =3D 0x2ffda750, size =3D 0x1b, magic =3D 0x2d3c2808, padding =
=3D {0x0,
0x0, 0x0, 0x0}}
(gdb)

Thanks in advance
Flavio Soares

--000000000000eaff5905abb6436d
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div>Hello all,</div><div>I`m a newbie in grub code (reaso=
nably experienced as user) and excuse-me if this isn=C2=B4t the correct lis=
t to ask this=C2=A0question.=C2=A0</div><div>I=C2=B4m studying=C2=A0the GRU=
B allocation code because I want to write a module that finds the greatest =
(or a list of) free memory chunk on machine memory to write data on this/th=
ese found memory areas. During this proceeding I=C2=B4m not allocating any =
memory to avoid change and corrupt GRUB memory management structures.</div>=
<div><br></div><div>To do this I&#39;m write a module using grub_machine_mm=
ap_iterate() function to send to my callback the memory region and looking =
at the start of this region for a=C2=A0existence=C2=A0of a=C2=A0

grub_mm_region_t structure and iterating in first pointer structure field t=
o find these free memory until find the next that points to first element.<=
/div><div><br></div><div>My doubts are if the &quot;first&quot; pointer fie=
ld points to a list of free areas or used areas, and if this area is free s=
pace=C2=A0can I write on these spaces respecting the sizes without destroyi=
ng any GRUB data ?=C2=A0</div><div><br></div><div>For example, doing a manu=
al analysis=20

using gdb + X86 guest QEMU with 768MB of RAM I noticed that in 0x100010 the=
re&#39;s an area with=C2=A0

0x2fbaceb bytes, can I write on this space ?=C2=A0</div><div>If I follow th=
e next pointer of=C2=A0

grub_mm_header_t I&#39;ll find the others machine free memory area ?</div><=
div><br></div><div>(gdb) p/x *(grub_mm_region_t)0x100000<br>$14 =3D {first =
=3D 0x2fcbcf90, next =3D 0x0, pre_size =3D 0x0, size =3D 0x2fedfff0}<br>(gd=
b) p/x *(grub_mm_header_t)0x2fcbcf90<br>$15 =3D {next =3D 0x2fcb4ed0, size =
=3D 0x4, magic =3D 0x2d3c2808, padding =3D {0x0, 0x0, 0x0, 0x0}}<br>(gdb) p=
/x *(grub_mm_header_t)0x2fcb4ed0<br>$16 =3D {next =3D 0x100010, size =3D 0x=
801, magic =3D 0x2d3c2808, padding =3D {0x0, 0x0, 0x0, 0x0}}<br>(gdb) p/x *=
(grub_mm_header_t)0x100010<br>$17 =3D {next =3D 0x2ffda8d0, size =3D 0x2fba=
ceb, magic =3D 0x2d3c2808, padding =3D {0xf3, 0xa4, 0xbe, 0x25}}<br>(gdb) p=
/x *(grub_mm_header_t)0x2ffda8d0<br>$18 =3D {next =3D 0x2ffda750, size =3D =
0x1b, magic =3D 0x2d3c2808, padding =3D {0x0, 0x0, 0x0, 0x0}}<br>(gdb)=C2=
=A0<br></div><div><br></div><div>Thanks in advance</div><div>Flavio Soares<=
/div></div>

--000000000000eaff5905abb6436d--

