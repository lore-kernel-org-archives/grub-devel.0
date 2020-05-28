Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1jeHPz-0007fv-Kn
	for mharc-grub-devel@gnu.org; Thu, 28 May 2020 08:13:51 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58530)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <charles@dyfis.net>) id 1jeHPy-0007cn-N2
 for grub-devel@gnu.org; Thu, 28 May 2020 08:13:50 -0400
Received: from mail-qv1-xf44.google.com ([2607:f8b0:4864:20::f44]:44498)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <charles@dyfis.net>) id 1jeHPx-0007R2-Im
 for grub-devel@gnu.org; Thu, 28 May 2020 08:13:50 -0400
Received: by mail-qv1-xf44.google.com with SMTP id g7so2237924qvx.11
 for <grub-devel@gnu.org>; Thu, 28 May 2020 05:13:49 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=dyfis.net; s=google;
 h=mime-version:references:in-reply-to:from:date:message-id:subject:to
 :cc; bh=unst7vxgFiONSBOsyszOymvVeUyUOmRyqGhQ3V+EZj8=;
 b=bcAJClVPxtsXCDH5CzXJcAgrgoccBgPzju7gNIk5M/K1I3O+yEx3yJe3ZH0S+wl+l0
 xl/akArw6+UAyMEO00Tg+HjxQYWuwqGRVER7QoKb8Kkbf+98qisQXsyGK5RZmuQJ3rPU
 VUuYamCFurXyNCVQwxMmRcBBfU30gMGMsZPu0=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20161025;
 h=x-gm-message-state:mime-version:references:in-reply-to:from:date
 :message-id:subject:to:cc;
 bh=unst7vxgFiONSBOsyszOymvVeUyUOmRyqGhQ3V+EZj8=;
 b=nJvgjFqkba3+FKht5N49F3D1e4jJrmOPZInhuHUEu5GE2dpW/oE6x4tkaHOWtHCT7z
 eLSUJw/h0fUQwXiIINpZG4VQ4DqA3vlvb53Ro7HDosZyvh+z7uvyryj2UAw55ZDE930b
 xV3E4RLB+5F7RH7vFjOrYM53jItFjbjqPblkF3uUjYk4KEK2zuYud6b9vAg0X7nLyYPe
 GXBrmVYiMsw3xmntEQtzBNfKE341GqDgkjt+xDTkGM7KlZj4yZ6k4y3TvGaqOXDWY7rN
 rnNHH+/uZy6rLKM5NZsWkeQJgKJB0JDqnr1sPPEfGMVItqGMwCT+FdELhAqITR81GXb5
 4zTg==
X-Gm-Message-State: AOAM533PwQf6nljPb+jDyzFqXa6T3IRNh1MxrnVYwMFOXDmqmQaBpRg7
 ZodsMGNTc/sV8GvZwGCTqPofGQD8lIfMSsSaxe4Lrw==
X-Google-Smtp-Source: ABdhPJxPvp7fSPUuZk+0W6LrJY+31gy4gZMkxfDScBPx7XcWmebhV2xVcm3DceBiGJmH8m1ZHBPNeR/diPOtHee6WvE=
X-Received: by 2002:a0c:b682:: with SMTP id u2mr2843640qvd.124.1590668028147; 
 Thu, 28 May 2020 05:13:48 -0700 (PDT)
MIME-Version: 1.0
References: <CAEHm_sjn_M8xkxPJyWkzAGP9qLZKS2_8s82i6GMNLctYTm5qpw@mail.gmail.com>
 <87d06o1xh4.fsf@dja-thinkpad.axtens.net>
In-Reply-To: <87d06o1xh4.fsf@dja-thinkpad.axtens.net>
From: Charles Duffy <charles@dyfis.net>
Date: Thu, 28 May 2020 07:13:36 -0500
Message-ID: <CAEHm_siMgKVUiu3rYTj17m-k_0ML3xjwPAApPa8ptXajcLaUcA@mail.gmail.com>
Subject: Re: Tools for testing Grub / Go OpenPGP compatibility
To: Daniel Axtens <dja@axtens.net>
Cc: grub-devel@gnu.org, ignat@cloudflare.com
Content-Type: multipart/alternative; boundary="000000000000c610f405a6b442de"
Received-SPF: pass client-ip=2607:f8b0:4864:20::f44;
 envelope-from=charles@dyfis.net; helo=mail-qv1-xf44.google.com
X-detected-operating-system: by eggs.gnu.org: No matching host in p0f cache.
 That's all we know.
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, HTML_MESSAGE=0.001,
 RCVD_IN_DNSWL_NONE=-0.0001, SPF_PASS=-0.001,
 URIBL_BLOCKED=0.001 autolearn=_AUTOLEARN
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
X-List-Received-Date: Thu, 28 May 2020 12:13:50 -0000

--000000000000c610f405a6b442de
Content-Type: text/plain; charset="UTF-8"

On Wed, May 27, 2020 at 11:42 PM Daniel Axtens <dja@axtens.net> wrote:

> My team has been working on the verifier area to support appended
> signatures (used to sign Linux kernel modules, and on at least powerpc64
> also used to sign the kernel), so I have some familiarity with the
> area. Where would I find the original patch?
>

Thank you!

The most recent version I'm aware of is
https://lists.gnu.org/archive/html/grub-devel/2016-11/msg00073.html,
from November 18, 2016. An earlier version can also be found at
https://lists.gnu.org/archive/html/grub-devel/2016-03/msg00298.html (March
30, 2016). The version the test suite uses for its "grub_202_patched" build
is at
https://github.com/charles-dyfis-net/grub-openpgp-compat-test/blob/master/pkgs/grub_2.02/openpgp-hashed-keyid-subpacket.patch,
but since I did some repair to square it against the final grub 2.02
release it's not Ignat's original work.

Any guidance you're willing to offer would be welcome -- I'm hoping to find
a good chunk of time this weekend, but it's been ~20 years since I spent
the bulk of my time in C, so there's been a bit of skillset atrophy; I'm
trying to be slow and cautious. The next step I'm planning on taking is
amending the test framework to automate attaching gdb to its test cases;
with that done, I expect to be in a place to start walking through the
existing code and making notes on how existing behavior squares with the
RFC.

--000000000000c610f405a6b442de
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr"><div dir=3D"ltr">On Wed, May 27, 2020 at 11:42 PM Daniel A=
xtens &lt;<a href=3D"mailto:dja@axtens.net">dja@axtens.net</a>&gt; wrote:<b=
r></div><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" style=
=3D"margin:0px 0px 0px 0.8ex;border-left:1px solid rgb(204,204,204);padding=
-left:1ex">My team has been working on the verifier area to support appende=
d<br>
signatures (used to sign Linux kernel modules, and on at least powerpc64<br=
>
also used to sign the kernel), so I have some familiarity with the<br>
area. Where would I find the original patch?<br></blockquote><div><br></div=
><div>Thank you!=C2=A0</div><div><br></div><div>The most recent version I&#=
39;m aware of is=C2=A0<a href=3D"https://lists.gnu.org/archive/html/grub-de=
vel/2016-11/msg00073.html">https://lists.gnu.org/archive/html/grub-devel/20=
16-11/msg00073.html</a>, from=C2=A0November 18, 2016. An earlier version ca=
n also be found at=C2=A0<a href=3D"https://lists.gnu.org/archive/html/grub-=
devel/2016-03/msg00298.html">https://lists.gnu.org/archive/html/grub-devel/=
2016-03/msg00298.html</a>=C2=A0(March 30, 2016). The version the test suite=
 uses for its &quot;grub_202_patched&quot; build is at=C2=A0<a href=3D"http=
s://github.com/charles-dyfis-net/grub-openpgp-compat-test/blob/master/pkgs/=
grub_2.02/openpgp-hashed-keyid-subpacket.patch">https://github.com/charles-=
dyfis-net/grub-openpgp-compat-test/blob/master/pkgs/grub_2.02/openpgp-hashe=
d-keyid-subpacket.patch</a>, but since I did some repair to square it again=
st the final grub 2.02 release it&#39;s not Ignat&#39;s original work.</div=
><div><br></div><div>Any guidance you&#39;re willing to offer would be welc=
ome -- I&#39;m hoping to find a good chunk of time this weekend, but it&#39=
;s been ~20 years since I spent the bulk of my time in C, so there&#39;s be=
en a bit of skillset atrophy; I&#39;m trying to be slow and cautious. The n=
ext step I&#39;m planning on taking is amending the test framework to autom=
ate attaching gdb to its test cases; with that done, I expect to be in a pl=
ace to start walking through the existing code and making notes on how exis=
ting behavior squares with the RFC.</div></div></div>

--000000000000c610f405a6b442de--

