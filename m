Received: from list by lists.gnu.org with archive (Exim 4.90_1)
	id 1oRb5L-000437-Ru
	for mharc-grub-devel@gnu.org; Fri, 26 Aug 2022 11:17:27 -0400
Received: from eggs.gnu.org ([2001:470:142:3::10]:58138)
 by lists.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_256_GCM_SHA384:256)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oRb5J-0003yj-VW
 for grub-devel@gnu.org; Fri, 26 Aug 2022 11:17:26 -0400
Received: from mail-ed1-x533.google.com ([2a00:1450:4864:20::533]:35695)
 by eggs.gnu.org with esmtps (TLS1.2:ECDHE_RSA_AES_128_GCM_SHA256:128)
 (Exim 4.90_1) (envelope-from <phcoder@gmail.com>) id 1oRb5H-0006An-FH
 for grub-devel@gnu.org; Fri, 26 Aug 2022 11:17:25 -0400
Received: by mail-ed1-x533.google.com with SMTP id 2so2517771edx.2
 for <grub-devel@gnu.org>; Fri, 26 Aug 2022 08:17:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :from:to:cc; bh=LvMMqsfQrfiYkz4bS6vNdfWyxofiph7fCKOCxeW0YYM=;
 b=kDlZ7iAmDjZYLkfiXTSC36G+yno6JA62QkTUdODLAU0T4JME9iw/EQPePTQWielPXD
 soWMEBjXQj3fhEOg+1aGF5zEZbRF4RpVmtx5wE72VF0+/XYDV7iGTHXFL6i5hr816xDU
 MHT+iXeAPosJEqtfh/N6hhE8rhYj1JW/0uKqXYrQdy8I66FHLd3OcdJm3qu+1HsLhFKv
 7uKPRDZidhubDpJHuaDI1FBiiC+CgAQLlH8aP+65JhNkMYQF/d1MJBlhjaycIPbjeBEX
 OTdqHjWJEmLUCKPyb4rr3+Gacsm1mX1wiUCEBheJb8oD47/a5/7ux74EKn1vSAkKvLrw
 4QIg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
 d=1e100.net; s=20210112;
 h=to:subject:message-id:date:from:in-reply-to:references:mime-version
 :x-gm-message-state:from:to:cc;
 bh=LvMMqsfQrfiYkz4bS6vNdfWyxofiph7fCKOCxeW0YYM=;
 b=AIvcgtxiJcRjvElbJKmwk8QDe1tiEIkoDy41HAP5t6HeGwi3cP50DnJ69Qe/VqfD6c
 awwBnjnL17H4uptD3TJ0JzRYPFJthdvkGsM1n7tBiDTh/KxQRr1Bm4rindb7E4vrOz5j
 Y+/3eTR/E0YyJt+JZeskkx6IY2ibUUBkGMncCO3saTRllPhg9cidU1+PBdQ0TEkWDDbH
 XpzmvT42KaQ14XBsgfcRdt4PnaW1KFf8ksobepEy8UxOF+lSNXgwN2ZQMnWqVBjB+4kn
 TmolQLIo8eQ4CynH0iipYbrL4iAPKdS4cD4skOd39eXofTT5+kJKctMzA1wB84YrkOvm
 xVFQ==
X-Gm-Message-State: ACgBeo1ehjBuxeDUQ8a9fM1ZYipcdIkmgNixph/6d2TSTNeJGQ1Y9Z35
 B+A0m8PgDgxJWWLkMf5vuQqmN1szN2n8EF9tW/ubv4ZU7WzyCQ==
X-Google-Smtp-Source: AA6agR5+OwFX4x29X+vdtgCF2lnOvr0m+GdHcUHCMn4kYCK/vIjk4DOIwXCA7gNd4XZuAEFM1NS+Qy+idAs0IND9BLc=
X-Received: by 2002:a05:6402:270c:b0:446:f754:371a with SMTP id
 y12-20020a056402270c00b00446f754371amr7216014edd.388.1661527040675; Fri, 26
 Aug 2022 08:17:20 -0700 (PDT)
MIME-Version: 1.0
References: <20220819135755.vpfkmfyvysmdbzov@tomti.i.net-space.pl>
 <0F68F479-0EC8-4BF8-B21D-81B5FC725226@physik.fu-berlin.de>
 <871qtbowcj.fsf@dja-thinkpad.axtens.net>
 <181a0e9e-cf1c-a11f-e30f-2b14093462ad@physik.fu-berlin.de>
 <871qt3uo53.fsf@dja-thinkpad.axtens.net>
In-Reply-To: <871qt3uo53.fsf@dja-thinkpad.axtens.net>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
Date: Fri, 26 Aug 2022 17:17:09 +0200
Message-ID: <CAEaD8JMPR9qrnVueUY=WQGpPP1Y_wOkYF4mTQ9+iQpPdMww-3A@mail.gmail.com>
Subject: Re: [PATCH] Remove HFS support
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary="0000000000000b521e05e72669d8"
Received-SPF: pass client-ip=2a00:1450:4864:20::533;
 envelope-from=phcoder@gmail.com; helo=mail-ed1-x533.google.com
X-Spam_score_int: -20
X-Spam_score: -2.1
X-Spam_bar: --
X-Spam_report: (-2.1 / 5.0 requ) BAYES_00=-1.9, DKIM_SIGNED=0.1,
 DKIM_VALID=-0.1, DKIM_VALID_AU=-0.1, DKIM_VALID_EF=-0.1, FREEMAIL_FROM=0.001,
 HTML_MESSAGE=0.001, RCVD_IN_DNSWL_NONE=-0.0001, SPF_HELO_NONE=0.001,
 SPF_PASS=-0.001, T_SCC_BODY_TEXT_LINE=-0.01 autolearn=ham autolearn_force=no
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
X-List-Received-Date: Fri, 26 Aug 2022 15:17:26 -0000

--0000000000000b521e05e72669d8
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Le ven. 26 ao=C3=BBt 2022, 15:47, Daniel Axtens <dja@axtens.net> a =C3=A9cr=
it :

> Let me answer this out of order.
>
> > I understand the need to sometimes get rid of old code, but since the H=
FS
> > module can be blacklisted as Vladimir explains, I don't really understa=
nd
> > the reasoning in this particular case.
>
> I want _all_ grub code to reach a minimum standard of not crashing or
> corrupting memory in the presence of malicious input. HFS does not reach
> that standard.
>
That is a very high standard. Products with a huge security team like
Chrome don't reach this standard. It's reasonable that you submit the
improvements. Also it's reasonable for you to blacklist code that gets in
the way of security. E.g. all compressors that are not used should be
blacklisted.

>
> Whether or not the HFS module could be omitted from a signed binary
> doesn't really bear on the fact that there are bugs in the code, the
> presence of bugs has been publicly known for over 18 months (see commit
> 1c15848838d9) and no-one has shown any intention of fixing the bugs.
>
That is besides the point of using GRUB on PowerMac or any other platform
with unsigned bootchain. And for signed bootchains it can be blacklisted in
the code like it already is. Which problem do you try to solve?

>
> If you or someone else (someone from Gentoo, perhaps?) want make it fuzz
> clean, then that'd be great. If no-one is able to bring it up to what is
> *not* an especially high standard, then it should be considered
> abandoned by developers and therefore removed.
>
Show me the fuzzes that create problems and I'll improve the code

>
> (And as I said in another email, HFS has in fact been built in to a
> signed binary recently. Module-based protection is great in theory but
> this example demonstrates that it falls down in practice.)
>
Then implement a better module-based security with security attributes
stored in a special section of the binary how we do with the license to
allow only EFISB-approved modules to load under lockdown

>
> >> Have you checked that you can't boot them with HFS+? Because HFS+
> >> came in 1998, which was (AFAICT) pretty early on in the G3 lifecycle. =
So
> >> I'd be really surprised if the firmware didn't support booting from
> >> HFS+. I'd be very keen to hear.
> >
> > I have not tested that due to lack of time. The problem is that some
> early
> > firmware versions might have issues with HFS+ that we haven't verified
> > yet.
>
> Any approach that says 'we must wait for test results for very old macs'
> puts the grub community in a bind. I'm not aware of anyone else stepping
> up to contribute test results on old macs, and I can't go across to an
> apple store and buy one.


Old PowerMacs are available in most countries for under $50 next day. Other
PowerPC machines often cost thousands and you need to wait weeks. So
PowerMacs are important for the entire PPC ecosystem as a whole as it's the
most available platform if you're not employed by someone with a stake in
PPC.
Maintenance is a collaborative effort and it's inevitable that some
platforms

> So in order to test this, the entire grub
> upstream stalls on (AFAICT) you personally.
>
It's fine to commit patches that improve for other PPC without waiting for
PowerMacs. In fact I have often seen benefits from such moves.

>
> This not the first time we find ourselves in this situation either.  For
> example, RH is carrying the 'powerpc-ieee1275: support larger core.elf
> images' series out of tree because they need it to boot on modern Power
> boxes. It broke on your machine in a way no-one else has reproduced, and
> I last emailled you asking for more information to debug the failure in
> May.
>
This can happen with EFI as well. And indeed have. Several times. Should we
drop EFI support?

>
> For me, this is not a desirable, sustainable, or acceptable
> situation. For the project to sustainably support 24 year old macs, we
> need more than the tests you do in your free time.
>
> Finally and in conclusion:
>
> > What's wrong with retrocomputing? Debian's popcon currently reports mor=
e
> > machines running the 32-bit big-endian Debian port than the 64-bit litt=
le
> > endian port, see [1].
>
> I have no complaint with running _old_ software on old hardware. That's
> a cool hobby and an important part of preserving the history of computing=
.
>
> My complaint about running _new_ grub on very old hardware is that the
> inaccessibility

The "inaccessible" part is just wrong. They were manufactured in hundreds
of millions and are still the cheapest and most available way to test
software on big-endian machine and for this having an entire stack with
modern software is extremely useful even though there are some limitations
like lack of some graphics APIs

> of said hardware and the lack of a well-resourced
> community or company to do the work are all getting in the way of people
> trying to make grub a modern bootloader, reaching modern security
> standards, for modern systems.
>
Nobody's preventing you from adding blockers from loading undesirable
modules. What is a problem is "I don't need this code, let's kill it"

>
> Kind regards,
> Daniel
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel
>

--0000000000000b521e05e72669d8
Content-Type: text/html; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

<div dir=3D"auto"><div><br><br><div class=3D"gmail_quote"><div dir=3D"ltr" =
class=3D"gmail_attr">Le ven. 26 ao=C3=BBt 2022, 15:47, Daniel Axtens &lt;<a=
 href=3D"mailto:dja@axtens.net">dja@axtens.net</a>&gt; a =C3=A9crit=C2=A0:<=
br></div><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;borde=
r-left:1px #ccc solid;padding-left:1ex">Let me answer this out of order.<br=
>
<br>
&gt; I understand the need to sometimes get rid of old code, but since the =
HFS<br>
&gt; module can be blacklisted as Vladimir explains, I don&#39;t really und=
erstand<br>
&gt; the reasoning in this particular case.<br>
<br>
I want _all_ grub code to reach a minimum standard of not crashing or<br>
corrupting memory in the presence of malicious input. HFS does not reach<br=
>
that standard.<br></blockquote></div></div><div dir=3D"auto">That is a very=
 high standard. Products with a huge security team like Chrome don&#39;t re=
ach this standard. It&#39;s reasonable that you submit the improvements. Al=
so it&#39;s reasonable for you to blacklist code that gets in the way of se=
curity. E.g. all compressors that are not used should be blacklisted.</div>=
<div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>
<br>
Whether or not the HFS module could be omitted from a signed binary<br>
doesn&#39;t really bear on the fact that there are bugs in the code, the<br=
>
presence of bugs has been publicly known for over 18 months (see commit<br>
1c15848838d9) and no-one has shown any intention of fixing the bugs.<br></b=
lockquote></div></div><div dir=3D"auto">That is besides the point of using =
GRUB on PowerMac or any other platform with unsigned bootchain. And for sig=
ned bootchains it can be blacklisted in the code like it already is. Which =
problem do you try to solve?</div><div dir=3D"auto"><div class=3D"gmail_quo=
te"><blockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-lef=
t:1px #ccc solid;padding-left:1ex">
<br>
If you or someone else (someone from Gentoo, perhaps?) want make it fuzz<br=
>
clean, then that&#39;d be great. If no-one is able to bring it up to what i=
s<br>
*not* an especially high standard, then it should be considered<br>
abandoned by developers and therefore removed.<br></blockquote></div></div>=
<div dir=3D"auto">Show me the fuzzes that create problems and I&#39;ll impr=
ove the code</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote =
class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid=
;padding-left:1ex">
<br>
(And as I said in another email, HFS has in fact been built in to a<br>
signed binary recently. Module-based protection is great in theory but<br>
this example demonstrates that it falls down in practice.)<br></blockquote>=
</div></div><div dir=3D"auto">Then implement a better module-based security=
 with security attributes stored in a special section of the binary how we =
do with the license to allow only EFISB-approved modules to load under lock=
down</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">
<br>
&gt;&gt; Have you checked that you can&#39;t boot them with HFS+? Because H=
FS+<br>
&gt;&gt; came in 1998, which was (AFAICT) pretty early on in the G3 lifecyc=
le. So<br>
&gt;&gt; I&#39;d be really surprised if the firmware didn&#39;t support boo=
ting from<br>
&gt;&gt; HFS+. I&#39;d be very keen to hear.<br>
&gt;<br>
&gt; I have not tested that due to lack of time. The problem is that some e=
arly<br>
&gt; firmware versions might have issues with HFS+ that we haven&#39;t veri=
fied<br>
&gt; yet.<br>
<br>
Any approach that says &#39;we must wait for test results for very old macs=
&#39;<br>
puts the grub community in a bind. I&#39;m not aware of anyone else steppin=
g<br>
up to contribute test results on old macs, and I can&#39;t go across to an<=
br>
apple store and buy one.</blockquote></div></div><div dir=3D"auto"><br></di=
v><div dir=3D"auto">Old PowerMacs are available in most countries for under=
 $50 next day. Other PowerPC machines often cost thousands and you need to =
wait weeks. So PowerMacs are important for the entire PPC ecosystem as a wh=
ole as it&#39;s the most available platform if you&#39;re not employed by s=
omeone with a stake in PPC.</div><div dir=3D"auto">Maintenance is a collabo=
rative effort and it&#39;s inevitable that some platforms=C2=A0</div><div d=
ir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quote" st=
yle=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"> So i=
n order to test this, the entire grub<br>
upstream stalls on (AFAICT) you personally.<br></blockquote></div></div><di=
v dir=3D"auto">It&#39;s fine to commit patches that improve for other PPC w=
ithout waiting for PowerMacs. In fact I have often seen benefits from such =
moves.</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=
=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padd=
ing-left:1ex">
<br>
This not the first time we find ourselves in this situation either.=C2=A0 F=
or<br>
example, RH is carrying the &#39;powerpc-ieee1275: support larger core.elf<=
br>
images&#39; series out of tree because they need it to boot on modern Power=
<br>
boxes. It broke on your machine in a way no-one else has reproduced, and<br=
>
I last emailled you asking for more information to debug the failure in<br>
May.<br></blockquote></div></div><div dir=3D"auto">This can happen with EFI=
 as well. And indeed have. Several times. Should we drop EFI support?</div>=
<div dir=3D"auto"><div class=3D"gmail_quote"><blockquote class=3D"gmail_quo=
te" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding-left:1ex"=
>
<br>
For me, this is not a desirable, sustainable, or acceptable<br>
situation. For the project to sustainably support 24 year old macs, we<br>
need more than the tests you do in your free time.<br>
<br>
Finally and in conclusion:<br>
<br>
&gt; What&#39;s wrong with retrocomputing? Debian&#39;s popcon currently re=
ports more<br>
&gt; machines running the 32-bit big-endian Debian port than the 64-bit lit=
tle<br>
&gt; endian port, see [1].<br>
<br>
I have no complaint with running _old_ software on old hardware. That&#39;s=
<br>
a cool hobby and an important part of preserving the history of computing.<=
br>
<br>
My complaint about running _new_ grub on very old hardware is that the<br>
inaccessibility </blockquote></div></div><div dir=3D"auto">The &quot;inacce=
ssible&quot; part is just wrong. They were manufactured in hundreds of mill=
ions and are still the cheapest and most available way to test software on =
big-endian machine and for this having an entire stack with modern software=
 is extremely useful even though there are some limitations like lack of so=
me graphics APIs=C2=A0</div><div dir=3D"auto"><div class=3D"gmail_quote"><b=
lockquote class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px =
#ccc solid;padding-left:1ex">of said hardware and the lack of a well-resour=
ced<br>
community or company to do the work are all getting in the way of people<br=
>
trying to make grub a modern bootloader, reaching modern security<br>
standards, for modern systems.<br></blockquote></div></div><div dir=3D"auto=
">Nobody&#39;s preventing you from adding blockers from loading undesirable=
 modules. What is a problem is &quot;I don&#39;t need this code, let&#39;s =
kill it&quot;</div><div dir=3D"auto"><div class=3D"gmail_quote"><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">
<br>
Kind regards,<br>
Daniel<br>
<br>
_______________________________________________<br>
Grub-devel mailing list<br>
<a href=3D"mailto:Grub-devel@gnu.org" target=3D"_blank" rel=3D"noreferrer">=
Grub-devel@gnu.org</a><br>
<a href=3D"https://lists.gnu.org/mailman/listinfo/grub-devel" rel=3D"norefe=
rrer noreferrer" target=3D"_blank">https://lists.gnu.org/mailman/listinfo/g=
rub-devel</a><br>
</blockquote></div></div></div>

--0000000000000b521e05e72669d8--

