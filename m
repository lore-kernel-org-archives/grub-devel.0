Received: from lists1p.gnu.org (lists1p.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 115FD606A31D
	for <grub-devel@archiver.kernel.org>; Thu, 17 Dec 2026 22:45:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gnu.org header.i=@gnu.org header.a=rsa-sha256 header.s=lists1p-gnu-org header.b=fiuzR4+6;
	dkim=fail reason="signature verification failed" (1024-bit key) header.d=redhat.com header.i=@redhat.com header.a=rsa-sha256 header.s=mimecast20190719 header.b=CJTklo0I
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed; d=gnu.org;
	s=lists1p-gnu-org; h=From:To:Subject:Date:In-Reply-To:References:MIME-Version
	; bh=o4q14fEjtUKPWkdBoafvaFd5o51wuquxj4yhFwJDSs8=; b=fiuzR4+6iTco7SqKA7ApzqPB
	ptZIXwUDZahjxme5M+OtFu2fxN6alVWosUD+un8RQyKz2nHaEkBW7+Tqwd/nYCCeb6H3/hYH+igZL
	VQkIt1pOdS5vWkbT+oPmhb2Be1YRpd5Of/5p9y+N/S8eHGUhbPan/RyYlXl9c/wl7Q1yizZJ6whd9
	A+9ARzytQTCPaz0apcBfTpbCAEqDyB92PQt1DxUfHQfAk76MpjNpS0d3pY8tu/1CKp/rs/OqJSw69
	dXGORXmhbOt7SKfuRBGXV5gcbNco9UQbHLHE3g/HShzkfHPm9ECL09f0NK3wj68q2/PO4+mnVxpRh
	7L3GM1psTQ==;
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists1p.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1xeKE0-0006No-88; Thu, 17 Dec 2026 17:45:27 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists1p.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1xeH4u-0003mD-HL
 for grub-devel@gnu.org; Thu, 17 Dec 2026 14:23:55 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.133.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1xeH4m-0003dV-24
 for grub-devel@gnu.org; Thu, 17 Dec 2026 14:23:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1797535414;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=1ObHZ0pymjZFQ7rplKgp5QLEO2/DXmYCTcyTkwXjASs=;
 b=CJTklo0IDx7Wt23WZz2WqgIq3BRgoxEmf+Vb36rBOvpGsuNpgnXg6SxGTrAkKvMX9EsfnJ
 mYnkkq9+kRs0yw7xZLoFZFsYAU+oh4SAFMD+cJITyMctEhCbsUH7HrKCMiwOriD039giha
 FvOoiZ7y7LSeBdJbMjPGd+ys8SVBLBE=
Received: from mail-qv1-f71.google.com (mail-qv1-f71.google.com
 [209.85.219.71]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-458-0CU5ldK9MB6op55rh-FpNA-1; Thu, 17 Dec 2026 19:23:32 +0000
X-MC-Unique: 0CU5ldK9MB6op55rh-FpNA-1
X-Mimecast-MFC-AGG-ID: 0CU5ldK9MB6op55rh-FpNA_1797535412
Received: by mail-qv1-f71.google.com with SMTP id
 6a1803df08f44-923c0d7e5edso18559626d6.0
 for <grub-devel@gnu.org>; Thu, 17 Dec 2026 11:23:32 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20260707; t=1797535412; x=1798140212;
 h=content-type:cc:to:subject:message-id:date:from:in-reply-to
 :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
 :subject:date:message-id:reply-to:content-type;
 bh=1ObHZ0pymjZFQ7rplKgp5QLEO2/DXmYCTcyTkwXjASs=;
 b=NVL9vH610lBXzKwdmKE9X/ar3D2CJl62zm+LUUqlQEvI+0iDhT9sAEZqsSgbG2bH+B
 pUki4ba1i/Dxa/UuBelOvCu+/JUno8c1R5wGuVHrjcPzLqj3aVbbf+Lp9bW7/YaQgReZ
 x2MvdJg6ojYuqbAxmbtBKqtNERca8PZE3rAqdTIeB8ShKDgptccYUMMQsM6hq+qngjhn
 dAewjWFI9rpYPbKC3qhUD+j0n8a4AhEShQI8CessTA31x0hwkEOgwpQLtIlllSVKe7Nz
 ACdcNmPpVsd6HP8Mjrotumi9LTxwT+bdJ2De4bZbAn7lmuccR1j4t8UKD71ptLfRdZCz
 gGdg==
X-Gm-Message-State: AB4q+uGF6KZNcqaeJG8JTDJAnzDAdCNH63ORJ1dnWNQvKa+uSxjLw1OV
 DJWqgACUeFwpoz9P081AN9ae2EZjwm+GWmyNiIjm2hrHqEAJ8ST8cX9azhlMC2THi+ogI3lOSJJ
 R+RIw7Bp83no6xozCCjgdOGGxdSHU56hAFdcXjaEpAV+CL9vJSNHntgIxiK34uSRs+XEtvpmUAO
 EpX7uNb5Boz4FNWghq3xhBjCvnGHBkfni0D/9qpw==
X-Gm-Gg: AZFdTZeBx59dXVtacTQZem+Olwp4IBoMeyicd8dR3Bxc6Zz5sMhpJpwDuV4t1N11Si+
 E1D1dBRksm80/cVGt0+i8j9WRaimfNU6iQFYwbMioHU/gbU2luV3bYeB5gL4VHACEXrDVQSt/Vt
 soS7TgZY4r3MtK3oENsnKBloYRR4n0b37Userqguow14xk4avMuiH/bcFtkQGp2y99w1NuMWnt7
 PJnU0ZvvRX725BRu29OMIILNVX7Xjo+JFevnAtnnoyckxUH7bCOXMvqjajAr8CgOejY/V4=
X-Received: by 2002:a05:6214:212d:b0:924:2aaa:8014 with SMTP id
 6a1803df08f44-924532ed06amr57070856d6.7.1797535411493; 
 Thu, 17 Dec 2026 11:23:31 -0800 (PST)
X-Received: by 2002:a05:6214:212d:b0:924:2aaa:8014 with SMTP id
 6a1803df08f44-924532ed06amr57070166d6.7.1797535410749; Thu, 17 Dec 2026
 11:23:30 -0800 (PST)
X-Archived-By: <archiver.kernel.org>
MIME-Version: 1.0
References: <cd7a3980-7fc3-4eaa-8c51-14ac3c1f4a35@free.fr>
In-Reply-To: <cd7a3980-7fc3-4eaa-8c51-14ac3c1f4a35@free.fr>
Date: Thu, 17 Dec 2026 13:23:19 -0600
X-Gm-Features: Aa3M54pBuPxYSmQBH9kthkGGiXQT0QrKCJJG0ohkfBGYxb6CgLW1xjbAj7jbpK0
Message-ID: <CACF7NTjPO-HK+dU9iAxmTH7TJyeGOR=52Oo5GA--UHMRiRu1AQ@mail.gmail.com>
Subject: Re: RFC: GRUB 2.14 image reader improvements and additional formats
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: d4JiwSmfdnHK2GoooZAJZ7hnSrgqYLG9WaLlODzFWo0_1797535412
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.133.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -37
X-Spam_score: -3.8
X-Spam_bar: ---
X-Spam_report: (-3.8 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.98,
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
Cc: Leo Sandoval <lsandova@redhat.com>, nanotonne <nanotonne@free.fr>
Content-Type: multipart/mixed; boundary="===============6349246930250729144=="
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
X-Spam-Status: No, score=-4.4 required=3.0 tests=BAYES_00,DKIMWL_WL_HIGH,
	DKIM_SIGNED,DKIM_VALID,DKIM_VALID_AU,DKIM_VALID_EF,HTML_MESSAGE,
	MAILING_LIST_MULTI,SPF_HELO_PASS,SPF_PASS autolearn=no
	autolearn_force=no version=4.0.1
X-Spam-Checker-Version: SpamAssassin 4.0.1 (2024-03-26) on
	aws-us-west-2-korg-listserv-alma10-1

--===============6349246930250729144==
Content-Type: multipart/alternative; boundary="000000000000a118cb0662d953b7"

--000000000000a118cb0662d953b7
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi,

The project has migrated to another mailing list and contributions are now
handled via MR since it is a GitLab instance.

To contribute, follow the instructions here

https://gitlab.freedesktop.org/gnu-grub/grub/-/raw/master/CONTRIBUTING

Leo


On Thu, Dec 17, 2026 at 6:59=E2=80=AFAM nanotonne via Grub-devel <grub-deve=
l@gnu.org>
wrote:

> Hello GRUB developers,
>
> I am working on improvements to GRUB's image readers under the name
> nanotonne, with assistance from ChatGPT. I would like to discuss
> contributing the tested parts upstream.
>
> The work covers JPEG (separate R41 reader), PNG, BMP, static WebP, SVG,
> GIF (first frame), ICO and TGA. The current review candidate is based on
> the GRUB 2.14 release. Two independent full builds of the integrated and
> patched release trees produced 300 i386-pc and 299 x86_64-efi modules,
> with identical module hashes between the builds. The latest TGA runs in
> QEMU on SeaBIOS and OVMF passed 448 checks, including successful
> decoding and rejection of incomplete headers. Earlier individual
> qualification runs and graphical comparisons are documented separately.
> Physical hardware and current master have not yet been validated.
>
> A review package contains unified diffs, reproducible build instructions
> and test evidence. I would prefer to submit small, focused series in the
> order that is most useful to the maintainers, after checking them
> against current master. I would appreciate your advice on which readers
> to prioritize and the applicable contribution and copyright requirements.
>
> Best regards,
> nanotonne
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>
>

--000000000000a118cb0662d953b7
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Hi,<div><br><div>The project has migrated to another maili=
ng list and contributions are now handled via MR since it is a GitLab insta=
nce.</div><div><br></div><div>To contribute, follow the instructions here</=
div><div><br></div><div><a href=3D"https://gitlab.freedesktop.org/gnu-grub/=
grub/-/raw/master/CONTRIBUTING">https://gitlab.freedesktop.org/gnu-grub/gru=
b/-/raw/master/CONTRIBUTING</a></div><div><br></div><div>Leo</div><div><br>=
</div></div></div><br><div class=3D"gmail_quote gmail_quote_container"><div=
 dir=3D"ltr" class=3D"gmail_attr">On Thu, Dec 17, 2026 at 6:59=E2=80=AFAM n=
anotonne via Grub-devel &lt;<a href=3D"mailto:grub-devel@gnu.org">grub-deve=
l@gnu.org</a>&gt; wrote:<br></div><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">Hello GRUB developers,<br>
<br>
I am working on improvements to GRUB&#39;s image readers under the name <br=
>
nanotonne, with assistance from ChatGPT. I would like to discuss <br>
contributing the tested parts upstream.<br>
<br>
The work covers JPEG (separate R41 reader), PNG, BMP, static WebP, SVG, <br=
>
GIF (first frame), ICO and TGA. The current review candidate is based on <b=
r>
the GRUB 2.14 release. Two independent full builds of the integrated and <b=
r>
patched release trees produced 300 i386-pc and 299 x86_64-efi modules, <br>
with identical module hashes between the builds. The latest TGA runs in <br=
>
QEMU on SeaBIOS and OVMF passed 448 checks, including successful <br>
decoding and rejection of incomplete headers. Earlier individual <br>
qualification runs and graphical comparisons are documented separately. <br=
>
Physical hardware and current master have not yet been validated.<br>
<br>
A review package contains unified diffs, reproducible build instructions <b=
r>
and test evidence. I would prefer to submit small, focused series in the <b=
r>
order that is most useful to the maintainers, after checking them <br>
against current master. I would appreciate your advice on which readers <br=
>
to prioritize and the applicable contribution and copyright requirements.<b=
r>
<br>
Best regards,<br>
nanotonne<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank">Grub-devel@gnu.org<=
/a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/grub-devel</=
a><br>
<br>
</blockquote></div>

--000000000000a118cb0662d953b7--


--===============6349246930250729144==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============6349246930250729144==--

