Return-Path: <grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org>
X-Spam-Checker-Version: SpamAssassin 3.4.0 (2014-02-07) on
	aws-us-west-2-korg-lkml-1.web.codeaurora.org
Received: from lists.gnu.org (lists.gnu.org [209.51.188.17])
	(using TLSv1.2 with cipher ECDHE-RSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.lore.kernel.org (Postfix) with ESMTPS id B58CCCF8875
	for <grub-devel@archiver.kernel.org>; Thu, 20 Nov 2025 15:38:14 +0000 (UTC)
Received: from localhost ([::1] helo=lists1p.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.90_1)
	(envelope-from <grub-devel-bounces@gnu.org>)
	id 1vM6jD-0005YT-5K; Thu, 20 Nov 2025 10:37:47 -0500
Received: from eggs.gnu.org ([2001:470:142:3::10])
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1vM6jA-0005XC-Hm
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:37:44 -0500
Received: from us-smtp-delivery-124.mimecast.com ([170.10.129.124])
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <lsandova@redhat.com>)
 id 1vM6j8-0001ti-IT
 for grub-devel@gnu.org; Thu, 20 Nov 2025 10:37:44 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=redhat.com;
 s=mimecast20190719; t=1763653059;
 h=from:from:reply-to:subject:subject:date:date:message-id:message-id:
 to:to:cc:cc:mime-version:mime-version:content-type:content-type:
 in-reply-to:in-reply-to:references:references;
 bh=Www9rhd704mTkGGwB14UQy0jQvG1hb0VVE6gciNSLgU=;
 b=RLzwaHjQ0Gm2N32+dL013n4LJSs0NDGNNznPMrtt1RmchCcprwCLohu1qh1ph4tGJEiBZU
 5N90lCqQvBBVtBRtALIICSxJTBATeZcGIpxzSvHfNBHLXJDinovc2Tq2AX+es7OZm3kHsS
 cBFyJMimcaFuLHHtAs9xUDetOM7FMfk=
Received: from mail-qv1-f72.google.com (mail-qv1-f72.google.com
 [209.85.219.72]) by relay.mimecast.com with ESMTP with STARTTLS
 (version=TLSv1.3, cipher=TLS_AES_256_GCM_SHA384) id
 us-mta-515-ouqE3sKeMWS4KYqZcP7pyQ-1; Thu, 20 Nov 2025 10:37:37 -0500
X-MC-Unique: ouqE3sKeMWS4KYqZcP7pyQ-1
X-Mimecast-MFC-AGG-ID: ouqE3sKeMWS4KYqZcP7pyQ_1763653057
Received: by mail-qv1-f72.google.com with SMTP id
 6a1803df08f44-8823a371984so26988316d6.1
 for <grub-devel@gnu.org>; Thu, 20 Nov 2025 07:37:37 -0800 (PST)
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20230601; t=1763653056; x=1764257856;
 h=cc:to:subject:message-id:date:from:in-reply-to:references
 :mime-version:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
 :message-id:reply-to;
 bh=Www9rhd704mTkGGwB14UQy0jQvG1hb0VVE6gciNSLgU=;
 b=H7+L4wLwgXTynF/cMJqCoBnTKja/RHzWQaZocrtwH6UXoFF+jn7H2kzrsp1j1VOr1o
 nuDl0VcJGxsS1W93a6OmdV3zBa3zZWRCMngfhK3Z/5VmW/z//7IPGp0wK2z8okabXPqy
 l01t1vKrC8Z6Rl9TJ8g9SNXLokGY+WprpW3SsFTpESjJP0lfuybR5bPy1Qtj4fkv1PlP
 m8SCNvDgK+LLMwt5hy4nTm4CRAKKOoxfHPDAoXWYoRV+zbQmQfHLol/eOlYrOGm0boHE
 2AJ40D64ESwRoSA/I9V87fIQlEPFcCuwfi7OPE02HpZR7YW5yl/bg6ZS9dZwxCKH+Y5i
 J6Tw==
X-Forwarded-Encrypted: i=1;
 AJvYcCV1Tn7f2bXl2PjZRwt++LBLQO4rBfpV4wRnoZ166vJXAQkRJlqFAzVaGZKGfZOovnnH5baiO3JqjssL@gnu.org
X-Gm-Message-State: AOJu0Yz+bnZ52vHw12d4Z4H5jTue58/h7hZvbe5jWd4LeWSsOxT0dx82
 iVCyS68avuYi4v6Q/cjQ9fvJUMWUNRm09mZpAIeoj+rZKlgabVL51zV+xT8oByh1oRpPA2DI/a1
 2T5K7CXM0aBhNB4AKGnARPjrYtko0qg0Qg+NB0gQ1J0ZMIEAE0GF0LRzTZZfjs1NkyV404VoVu9
 k/hgy+MaPjEunwImXgMnyIZC9++1g=
X-Gm-Gg: ASbGncuoUciqoxJutrumedgk1op2uYvTZfrYowkebl58+xG4YQBNR4FuzRO1EvqEoBD
 TOoY6FoMP2m3X+i5xL3UT21a0TrQjo276pOEx2Kx/Im74svLi0UBRmAneu7QUU8cw6cVSG/31e4
 U985uwFq+n0uGGJ4J1ivXmqSw9y9DGIqQqb1aqx7r0/M1kkhatSP3tSQ3xpox/ha8jxYM=
X-Received: by 2002:a05:6214:20c7:b0:87c:2c76:62a2 with SMTP id
 6a1803df08f44-8846eeba624mr43340396d6.64.1763653056672; 
 Thu, 20 Nov 2025 07:37:36 -0800 (PST)
X-Google-Smtp-Source: AGHT+IEVN73SbzPD3G6tFm0DrLnxoqW+nRnchtduCArfVWqPereDbbxp6pk5B8FrCirbZzhKuQIhKnqbCYXK4OovPFQ=
X-Received: by 2002:a05:6214:20c7:b0:87c:2c76:62a2 with SMTP id
 6a1803df08f44-8846eeba624mr43339926d6.64.1763653056332; Thu, 20 Nov 2025
 07:37:36 -0800 (PST)
MIME-Version: 1.0
References: <cover.1763574369.git.development@efficientek.com>
 <20251119204407.ny5yyy4x4osmnu4s@tomti.i.net-space.pl>
In-Reply-To: <20251119204407.ny5yyy4x4osmnu4s@tomti.i.net-space.pl>
Date: Thu, 20 Nov 2025 09:37:25 -0600
X-Gm-Features: AWmQ_bkttwmJkP-9j1fyW3WY1p1d2kDyz_dw-mx8S1Poz2iaKl2yoQslQOxGnZw
Message-ID: <CACF7NTgR_Vv6WaVUhBQiFkefMHMWTHw=fZrCu_Tmfd1xtM0kMg@mail.gmail.com>
Subject: Re: [PATCH 0/2] Revert imprudent test changes
To: Daniel Kiper <dkiper@net-space.pl>
X-Mimecast-Spam-Score: 0
X-Mimecast-MFC-PROC-ID: d3h8dzOBUOaybpiq9ODX7W9BE4ek83UvlV-gySWzZSA_1763653057
X-Mimecast-Originator: redhat.com
Received-SPF: pass client-ip=170.10.129.124; envelope-from=lsandova@redhat.com;
 helo=us-smtp-delivery-124.mimecast.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIMWL_WL_HIGH=-0.001,
 DKIM_SIGNED=0.1, DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, RCVD_IN_MSPIKE_H3=0.001,
 RCVD_IN_MSPIKE_WL=0.001, RCVD_IN_VALIDITY_CERTIFIED_BLOCKED=0.001,
 RCVD_IN_VALIDITY_RPBL_BLOCKED=0.001, SPF_HELO_PASS=-0.001, SPF_PASS=-0.001,
 TVD_PH_BODY_ACCOUNTS_PRE=0.001 autolearn=ham autolearn_force=no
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
 Glenn Washburn <development@efficientek.com>, grub-devel@gnu.org
Content-Type: multipart/mixed; boundary="===============8237293962257604932=="
Errors-To: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org
Sender: grub-devel-bounces+grub-devel=archiver.kernel.org@gnu.org

--===============8237293962257604932==
Content-Type: multipart/alternative; boundary="000000000000ee12710644087960"

--000000000000ee12710644087960
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thanks Daniel & Glenn.

Sorry for introducing more workload on your hands and impacting the QA
negatively, of course not intended.

Leo

On Wed, Nov 19, 2025 at 2:44=E2=80=AFPM Daniel Kiper <dkiper@net-space.pl> =
wrote:

> On Wed, Nov 19, 2025 at 01:11:33PM -0600, Glenn Washburn wrote:
> > The two commit reverted in this series degrade the GRUB tests and must =
be
> > reverted. The goal of any testing system for a project should be to fin=
d
> > bugs. That goal is not served by reducing test coverage, which is what
> > both of those commits did. Just because some (influential) users have a
> > different objective, such as making the test harness not error so they
> > can check the "GRUB tests pass" box after building, does not mean that
> > GRUB should override the testing goal of the project. It should be fair=
ly
> > obvious when reading the results of the tests that there were issues in
> > running some tests and why the issue occurred. The solution to this is
> > not to pretend there was no issue, and the testing system should not he=
lp
> > the user in pretending there was no issue (no matter how much the user
> > would like it). These two reverted commits do just that, among other
> issues.
> > Of course, if the test requirements are so onerous that no one runs the
> > tests, that's also an issue, and patches are welcome to improve this.
> > However, due to the nature of the GRUB project and thus the kind of
> testing
> > it needs, GRUB will always require a complex testing environment. And
> > test coverage should not be sacrificed to simplify this environment.
> >
> > I would also like to add that there is a history of certain large distr=
os
> > submitting patches that are in the (percieved) interests of those distr=
os
> > and not in the interests of the GRUB project or community as a whole.
> > In my estimation, mostly this has been due to ignorance as opposed to
> intent.
> > Regardless, I hope in the future, people working for these distros can
> take
> > off their distro hat and put on a GRUB hat before sending patches.
> Distros
> > contribute a lot of valueable work to GRUB and I would like to continue
> to
> > see high-quality patches that are in the interest of the project as a
> whole.
> >
> > Glenn
> >
> > Glenn Washburn (2):
> >   Revert "tests: Skip tests if required tools are not available"
> >   Revert "tests: Remove -w param from mkfs.hfsplus command"
>
> Taking into account the cover letter and updated GRUB Developers Manual
> I think these two patches have to be reverted.
>
> So, Reviewed-by: Daniel Kiper <daniel.kiper@oracle.com>...
>
> Daniel
>
>

--000000000000ee12710644087960
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">Thanks Daniel &amp; Glenn.<div><br></div><div>Sorry for in=
troducing more workload on your hands and impacting the QA negatively, of c=
ourse not intended.=C2=A0</div><div><br></div><div>Leo</div></div><br><div =
class=3D"gmail_quote gmail_quote_container"><div dir=3D"ltr" class=3D"gmail=
_attr">On Wed, Nov 19, 2025 at 2:44=E2=80=AFPM Daniel Kiper &lt;<a href=3D"=
mailto:dkiper@net-space.pl">dkiper@net-space.pl</a>&gt; wrote:<br></div><bl=
ockquote class=3D"gmail_quote" style=3D"margin:0px 0px 0px 0.8ex;border-lef=
t:1px solid rgb(204,204,204);padding-left:1ex">On Wed, Nov 19, 2025 at 01:1=
1:33PM -0600, Glenn Washburn wrote:<br>
&gt; The two commit reverted in this series degrade the GRUB tests and must=
 be<br>
&gt; reverted. The goal of any testing system for a project should be to fi=
nd<br>
&gt; bugs. That goal is not served by reducing test coverage, which is what=
<br>
&gt; both of those commits did. Just because some (influential) users have =
a<br>
&gt; different objective, such as making the test harness not error so they=
<br>
&gt; can check the &quot;GRUB tests pass&quot; box after building, does not=
 mean that<br>
&gt; GRUB should override the testing goal of the project. It should be fai=
rly<br>
&gt; obvious when reading the results of the tests that there were issues i=
n<br>
&gt; running some tests and why the issue occurred. The solution to this is=
<br>
&gt; not to pretend there was no issue, and the testing system should not h=
elp<br>
&gt; the user in pretending there was no issue (no matter how much the user=
<br>
&gt; would like it). These two reverted commits do just that, among other i=
ssues.<br>
&gt; Of course, if the test requirements are so onerous that no one runs th=
e<br>
&gt; tests, that&#39;s also an issue, and patches are welcome to improve th=
is.<br>
&gt; However, due to the nature of the GRUB project and thus the kind of te=
sting<br>
&gt; it needs, GRUB will always require a complex testing environment. And<=
br>
&gt; test coverage should not be sacrificed to simplify this environment.<b=
r>
&gt;<br>
&gt; I would also like to add that there is a history of certain large dist=
ros<br>
&gt; submitting patches that are in the (percieved) interests of those dist=
ros<br>
&gt; and not in the interests of the GRUB project or community as a whole.<=
br>
&gt; In my estimation, mostly this has been due to ignorance as opposed to =
intent.<br>
&gt; Regardless, I hope in the future, people working for these distros can=
 take<br>
&gt; off their distro hat and put on a GRUB hat before sending patches. Dis=
tros<br>
&gt; contribute a lot of valueable work to GRUB and I would like to continu=
e to<br>
&gt; see high-quality patches that are in the interest of the project as a =
whole.<br>
&gt;<br>
&gt; Glenn<br>
&gt;<br>
&gt; Glenn Washburn (2):<br>
&gt;=C2=A0 =C2=A0Revert &quot;tests: Skip tests if required tools are not a=
vailable&quot;<br>
&gt;=C2=A0 =C2=A0Revert &quot;tests: Remove -w param from mkfs.hfsplus comm=
and&quot;<br>
<br>
Taking into account the cover letter and updated GRUB Developers Manual<br>
I think these two patches have to be reverted.<br>
<br>
So, Reviewed-by: Daniel Kiper &lt;<a href=3D"mailto:daniel.kiper@oracle.com=
" target=3D"_blank">daniel.kiper@oracle.com</a>&gt;...<br>
<br>
Daniel<br>
<br>
</blockquote></div>

--000000000000ee12710644087960--



--===============8237293962257604932==
Content-Type: text/plain; charset="utf-8"
MIME-Version: 1.0
Content-Transfer-Encoding: base64
Content-Disposition: inline

X19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX19fX18KR3J1Yi1kZXZl
bCBtYWlsaW5nIGxpc3QKR3J1Yi1kZXZlbEBnbnUub3JnCmh0dHBzOi8vbGlzdHMuZ251Lm9yZy9t
YWlsbWFuL2xpc3RpbmZvL2dydWItZGV2ZWwK

--===============8237293962257604932==--


