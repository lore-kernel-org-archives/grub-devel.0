Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10589606A329
	for <grub-devel@archiver.kernel.org>; Thu, 10 Dec 2026 15:36:34 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=v7EsELEo;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=a0CIfsKz
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=lists1p-gnu-org; h=From:To:Subject:Date:In-Reply-To:References:MIME-Version
	; bh=EyGGL4bnezfAvxG8xPAqeckSlrnPPF/Vb9KLm4dYMPE=; b=v7EsELEookzoEAt3pqedq5WZ
	qupKQ5VOVbPjnERISIACszsZOHw0pZLbO2lcAcWXehkLzUbpQCkdef9/JvBok9xhIAX1Uu9CMeYUh
	kKpxonYXDVFt0rZ16f2+BFTpjtqHxzl8JsSZKjnKHUJ+dF9YnUhD7sxGsd7wJCqPNGcmgtxsTCDwb
	B8Pw/phd7y+zGxmb7VSHngnol24RhfCkZajDM7ORmKq7LOhFbfW7lNcplef0R6wYCjI19CMndLnt3
	pHuWIOPr8vZR4vBHhv6W4/LHixeMoTIUkFnFF/o4so3KQMUvMsQTYa9UMgEkODkoczLsRgQxpDLIV
	XF1pIsJnWg==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xbgBZ-0007eZ-DO; Thu, 10 Dec 2026 10:35:58 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1xbgBT-0007cy-KN
 for grub-devel@gnu.org; Thu, 10 Dec 2026 10:35:52 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1xbgBR-0000q1-Dq
 for grub-devel@gnu.org; Thu, 10 Dec 2026 10:35:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1796916945;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=MHN5119gf27cp/4ba75B8p5M96/ZDoKaj3novvsoTNE=;
 b=a0CIfsKzgupzRpMWAyIyPjmRMBFv7oVM3jT69qfmgkppXF9LmQgWPg7rKxiuPavc5d1ZGA
 y4SWcn0uS3KPCX1lryWDmVyD7cBaKDWm1tpqN3RwSAfc7QgEWjj/WSH6gB2we+kIji8U32
 SGOlnd5joweIh9pzMIHzLoIcgdtD78I=
X-MC-Rep: binary re
Received: from mail-qv1-f70.google.com (mail-qv1-f70.google.com
 [209.85.219.70]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-92-dAMCjVHsPYue2A7-JnQOiA-1; Thu, 10 Dec 2026 15:35:43 +0000
X-MC-Unique: dAMCjVHsPYue2A7-JnQOiA-1
X-Mimecast-MFC-AGG-ID: dAMCjVHsPYue2A7-JnQOiA_1796916943
Received: by mail-qv1-f70.google.com with SMTP id
 6a1803df08f44-923b512be02so30420506d6.3
 for <grub-devel@gnu.org>; Thu, 10 Dec 2026 07:35:43 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1796916942; x=1797521742;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=MHN5119gf27cp/4ba75B8p5M96/ZDoKaj3novvsoTNE=;
 b=xlNz9cQxsNr89MoH8orAo8/cvrK7Vvf0flQJxjpaJxeA1fHsCh2uhk94j/bb06Vscp
 lmmxgEflXw6yFSikvE6Xs+uc7UgrhoOazzb1SpiZB5INTmoaso2ppLo+mIoHM7TZFBwd
 pOOwRZkR2eQ5qvsdisW2PCSAm/4IqNgkCUEGGLQ7slVDGHMLt6LR21dlq/fJySCmv04K
 FcHi39SNsY5q9gj1vWow7V+JNU8kMS4Lh15saUzt6Sqkt+ueSyFXkqaR6Ci6PeMNZ/ID
 SYKNl2pKquHF0UF5ItfPZva/dtEhkKBGvGMgcN70aNhbd6aiMIvgw4hJlDjOHWohxhA9
 aZgA==
X-Gm-Message-State: AB4q+uGDqOlgD3fWPZ0GphetI8mdEiRUM9fqXm/t2hVXPYkpHfpDywY8
 rsnHsd2v2XM8A3RscUF0bUdmY+9QjoiOKFISiBvyjV1dAeA7skI0IkBtinjoSM+zKcmLVFuTiLg
 7tB1A/79aDAlrgEENdokEI0aV1o1DSCJZWNl+j9oHy6IBubALL/q0OprevxEXkX/3XdkLFC8juK
 PG1zdAEumHEsygPHzmt7Bt92fsbpfny772BB3VEw==
X-Gm-Gg: AZFdTZe9Pi+Dbl8S48xaU9maSoHrtq6szFp+h3HqVUlYoJgXhkV8Ct42MV6ktqMK39j
 G92LEmBYx9hCtYbaN8rnxpGoTeSz2EDObzUmdUOOk2whcFu13BLDYsCWVMnKoepsb3VAxYZ0Gug
 NkJkF//uxy37nQ+dvMBWU6o6hszOGYDCYtsu7ZWEj/9oL4SL6YdPwmmHCTp8jeek0+26EOVujWE
 IeuPHJ/DhXOc/PYmoQfSSxrW78XmTfdr9UxRrpJTvzA2GVoDqN0rEIDJv8yDA==
X-Received: by 2002:a05:6214:318b:b0:921:fbb9:9290 with SMTP id
 6a1803df08f44-923c372a517mr89096016d6.57.1796916942413; 
 Thu, 10 Dec 2026 07:35:42 -0800 (PST)
X-Received: by 2002:a05:6214:318b:b0:921:fbb9:9290 with SMTP id
 6a1803df08f44-923c372a517mr89095576d6.57.1796916941868; Thu, 10 Dec 2026
 07:35:41 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <CAPbPpgOx673Wtb403THc4E2nZwx5-boG8QOMcXx8=qm=puyk=w@mail.gmail.com>
In-Reply-To: <CAPbPpgOx673Wtb403THc4E2nZwx5-boG8QOMcXx8=qm=puyk=w@mail.gmail.com>
Date: Thu, 10 Dec 2026 09:35:30 -0600
X-Gm-Features: Aa3M54rdSmH7Gw2xswwh5H95sbFCLe86Ga_esM_-pFvge6R1gx7n5Rm8MdQJNyg
Message-ID: <CACF7NTicF6cJTx5UtEyCPExgQO9FPe1tfKnRfFMd3X-F2Cadtw@mail.gmail.com>
Subject: Re: [PATCH 0/7] fs/bfs, fs/affs, fs/f2fs: hardening fixes for
 crafted-filesystem handling
To: anyashprasad.work@gmail.com
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: DBXfW9FYauRUmBcMOe37Pd1p7Scr214C6d7YxB6EX0I_1796916943
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -35
X-Spam_score: -3.6
X-Spam_bar: ---
X-Spam_report: (-3.6 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.839,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_LOW=-0.7, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, SPF_HELO_PASS=-0.001,
 SPF_PASS=-0.001 autolearn=ham autolearn_force=no
X-Spam_action: no action
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.29
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Archive: <https://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
 <mailto:grub-devel-request@gnu.org?subject=subscribe>
From: Leo Sandoval via Grub-devel <grub-devel@gnu.org>
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
Cc: Leo Sandoval <lsandova@redhat.com>, grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="===============8977385125596000970=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-3.9 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============8977385125596000970==
Content-Type: multipart/alternative;
	boundary="00000000000002ed180662495443"

--00000000000002ed180662495443
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Anyash,

The project transitioned 'recently' to GitLab, so all contributions need to
be as merge-requests. Sorry if I was not clear on that.

Follow the contribution guide

https://gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING

Regards,

Leo


On Thu, Dec 10, 2026 at 2:45=E2=80=AFAM <anyashprasad.work@gmail.com> wrote=
:

> Hi,
>
> This series fixes seven memory-safety issues in the BFS, AFFS and F2FS
> filesystem drivers, found by fuzzing crafted filesystem images under
> AddressSanitizer (grub-emu). Six were disclosed privately to the GRUB
> security team on 2026-11-23, and the team confirmed on 2026-12-10 that
> they are hardenings, not CVEs (BFS/AFFS are under Secure Boot lockdown;
> the F2FS issues were found internally with a CVSS below HIGH), and
> invited these fixes as upstream patches. A seventh issue, in the AFFS
> directory iterator, was found while reviewing the fixes and is
> included here.
>
> The series, in order:
>
>  1/7  fs/bfs: Fix heap overflow in long-symlink read
>       read_symlink() allocates symsize + 1 with symsize from the
>       inode; 0xFFFFFFFFFFFFFFFF wraps the addition to 0.
>  2/7  fs/bfs: Fix buffer overflow and OOB read in read_bfs_attr ()
>       The copy length took the larger of the buffer and value
>       lengths, overflowing an 8-byte stack variable; small_data
>       entries were also read without bounds checks.
>  3/7  fs/bfs: Fix off-by-one in double-indirect extent bounds
>       l1n/l2n were allowed to equal the entry count, reading one
>       extent past the allocated arrays.
>  4/7  fs/bfs: Clamp btree key start offsets and enforce start <=3D end
>       Unclamped key start offset and non-monotonic key lengths read
>       past the allocated node buffers.
>  5/7  fs/affs: Fix double-free and UAF of orig_node in iterate_dir ()
>       One shared node was passed to the hook for both "." and "..".
>  6/7  fs/affs: Avoid dangling dir->parent pointer in iterate_dir ()
>       The borrowed parent pointer was freed by free_stack() on
>       directories two levels deep.
>  7/7  fs/f2fs: Bound directory-entry name copies to the dentry block
>       No check that a dentry name fits the filename array.
>
> Each fix was tested with the PoC image that triggered the original
> ASan report plus valid-filesystem controls: all triggers now exit
> clean with no ASan report, and valid BFS/AFFS/F2FS images still mount
> and list correctly (18-case battery, no regressions). The series is
> based on master at 3f18b9a (grub-2.18-rc1) and applies cleanly.
>
> One note: a seventh disclosed issue, the F2FS zero-length directory
> entry infinite loop, is already fixed upstream (commit 6fbc6055,
> MR !205) and is not included here.
>
> Thanks to Leonardo Sandoval Gonzalez and the GRUB security team for
> triaging the original reports.
>
> Anyash Prasad
>
>

--00000000000002ed180662495443
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi Anyash,<div><br></div><div>The project transitioned=C2=
=A0&#39;recently&#39; to GitLab, so all contributions need to be as merge-r=
equests. Sorry if I was not clear on that.=C2=A0</div><div><br></div><div>F=
ollow=C2=A0the contribution guide=C2=A0</div><div><br></div><div><a href=3D=
"https://gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING">h=
ttps://gitlab.freedesktop.org/gnu-grub/grub/-/blob/master/CONTRIBUTING</a><=
/div><div><br></div><div>Regards,</div><div><br></div><div>Leo</div><div><b=
r></div></div><br><div class=3D"gmail_quote gmail_quote_container"><div dir=
=3D"ltr" class=3D"gmail_attr">On Thu, Dec 10, 2026 at 2:45=E2=80=AFAM &lt;<=
a href=3D"mailto:anyashprasad.work@gmail.com">anyashprasad.work@gmail.com</=
a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=3D"margin:0p=
x 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding-left:1ex">Hi=
,<br>
<br>
This series fixes seven memory-safety issues in the BFS, AFFS and F2FS<br>
filesystem drivers, found by fuzzing crafted filesystem images under<br>
AddressSanitizer (grub-emu). Six were disclosed privately to the GRUB<br>
security team on 2026-11-23, and the team confirmed on 2026-12-10 that<br>
they are hardenings, not CVEs (BFS/AFFS are under Secure Boot lockdown;<br>
the F2FS issues were found internally with a CVSS below HIGH), and<br>
invited these fixes as upstream patches. A seventh issue, in the AFFS<br>
directory iterator, was found while reviewing the fixes and is<br>
included here.<br>
<br>
The series, in order:<br>
<br>
=C2=A01/7=C2=A0 fs/bfs: Fix heap overflow in long-symlink read<br>
=C2=A0 =C2=A0 =C2=A0 read_symlink() allocates symsize + 1 with symsize from=
 the<br>
=C2=A0 =C2=A0 =C2=A0 inode; 0xFFFFFFFFFFFFFFFF wraps the addition to 0.<br>
=C2=A02/7=C2=A0 fs/bfs: Fix buffer overflow and OOB read in read_bfs_attr (=
)<br>
=C2=A0 =C2=A0 =C2=A0 The copy length took the larger of the buffer and valu=
e<br>
=C2=A0 =C2=A0 =C2=A0 lengths, overflowing an 8-byte stack variable; small_d=
ata<br>
=C2=A0 =C2=A0 =C2=A0 entries were also read without bounds checks.<br>
=C2=A03/7=C2=A0 fs/bfs: Fix off-by-one in double-indirect extent bounds<br>
=C2=A0 =C2=A0 =C2=A0 l1n/l2n were allowed to equal the entry count, reading=
 one<br>
=C2=A0 =C2=A0 =C2=A0 extent past the allocated arrays.<br>
=C2=A04/7=C2=A0 fs/bfs: Clamp btree key start offsets and enforce start &lt=
;=3D end<br>
=C2=A0 =C2=A0 =C2=A0 Unclamped key start offset and non-monotonic key lengt=
hs read<br>
=C2=A0 =C2=A0 =C2=A0 past the allocated node buffers.<br>
=C2=A05/7=C2=A0 fs/affs: Fix double-free and UAF of orig_node in iterate_di=
r ()<br>
=C2=A0 =C2=A0 =C2=A0 One shared node was passed to the hook for both &quot;=
.&quot; and &quot;..&quot;.<br>
=C2=A06/7=C2=A0 fs/affs: Avoid dangling dir-&gt;parent pointer in iterate_d=
ir ()<br>
=C2=A0 =C2=A0 =C2=A0 The borrowed parent pointer was freed by free_stack() =
on<br>
=C2=A0 =C2=A0 =C2=A0 directories two levels deep.<br>
=C2=A07/7=C2=A0 fs/f2fs: Bound directory-entry name copies to the dentry bl=
ock<br>
=C2=A0 =C2=A0 =C2=A0 No check that a dentry name fits the filename array.<b=
r>
<br>
Each fix was tested with the PoC image that triggered the original<br>
ASan report plus valid-filesystem controls: all triggers now exit<br>
clean with no ASan report, and valid BFS/AFFS/F2FS images still mount<br>
and list correctly (18-case battery, no regressions). The series is<br>
based on master at 3f18b9a (grub-2.18-rc1) and applies cleanly.<br>
<br>
One note: a seventh disclosed issue, the F2FS zero-length directory<br>
entry infinite loop, is already fixed upstream (commit 6fbc6055,<br>
MR !205) and is not included here.<br>
<br>
Thanks to Leonardo Sandoval Gonzalez and the GRUB security team for<br>
triaging the original reports.<br>
<br>
Anyash Prasad<br>
<br>
</blockquote></div>

--00000000000002ed180662495443--


--===============8977385125596000970==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8977385125596000970==--

