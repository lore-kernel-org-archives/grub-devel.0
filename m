Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aeNar-0007wl-Qk
	for mharc-grub-devel@gnu.org; Fri, 11 Mar 2016 08:59:05 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:35814)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeMAI-0007Ed-GF
	for grub-devel@gnu.org; Fri, 11 Mar 2016 07:27:39 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeMAH-0006YY-Gr
	for grub-devel@gnu.org; Fri, 11 Mar 2016 07:27:34 -0500
Received: from mail-wm0-x242.google.com ([2a00:1450:400c:c09::242]:35777)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <phcoder@gmail.com>) id 1aeMAH-0006YS-6F
	for grub-devel@gnu.org; Fri, 11 Mar 2016 07:27:33 -0500
Received: by mail-wm0-x242.google.com with SMTP id n205so2140290wmf.2
	for <grub-devel@gnu.org>; Fri, 11 Mar 2016 04:27:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=qCVsl6RThOsyxkvWhzyPZiaf3Sv3LPsUHBR5/k2WvpY=;
	b=rOpKwDaWxThbWsYOzqtXr6bP1u7XusCdr7cgrIK6PYv4KgiMDPwZSv5DwdNEn3jO/L
	QSY1tHO7+kkTUEa7UtJHUZ/tCD/DlALsWdxtMxn48D8rqFZ08OWHeBN4p3s4uzgQZCEv
	tyZjsJmh7fUhBUn8OdYoD4AaXeZq3nTrlXDMLeUL6C6t/EhZqFNWkU+p7kF1uA4+YHmK
	+E3oMrk1am/tYTkZP35eStZQpt6uh5QPPZeunJmJlDOoXGYrAWgBz1lP6kXzmuA3K2SW
	MLBZYrAiT+Rnkzk65bBN7tGNHVH4xb30TWiQ+X2boDcS67xUjYEGoDbt6CZl1e2qrAT5
	PRdQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=qCVsl6RThOsyxkvWhzyPZiaf3Sv3LPsUHBR5/k2WvpY=;
	b=ZAI3RFiM1GmHv1uBUSJUnHG3sZqGfW0nl1yNI3Nbt5rd/hTzxjbfyMwTZK2fvYn9kB
	iO1hj0La2h1UgS6u2G+OwpOt455zU4mf8MinRwISJQqu+67y2Oio2fg2xu3QahCzdBtV
	v+5CT+7uYowYXMWs8fypeEjCrO3Y6BBisi9dg5a4RJ+2qc/jLawvlv3jQ/HzV3x6nYCF
	3e8bTGso6SCeAL5Qg6zgPTpqRg4mSH9vnxN+mygtIfAht3KDaBEm8qEcgK78FM3B7Squ
	k7eyW/EApA4fe2V4lQFp5+2f6ju5kgI7yIsD5+muWNVJ52sOQsfFIcaCQzGCrFwao9r1
	j64w==
X-Gm-Message-State: AD7BkJIvpy9TDf4Pr7SU8y9gKp4JZREtyLnpf04GQigLmwtEicg/JGr1/BgdvikE5PlVMqd9QAP+Ic02bpPYVg==
MIME-Version: 1.0
X-Received: by 10.194.60.20 with SMTP id d20mr10468773wjr.109.1457699252398;
	Fri, 11 Mar 2016 04:27:32 -0800 (PST)
Received: by 10.28.22.211 with HTTP; Fri, 11 Mar 2016 04:27:32 -0800 (PST)
In-Reply-To: <20160309104838.GK3500@olila.local.net-space.pl>
References: <1456937500-7855-1-git-send-email-daniel.kiper@oracle.com>
	<20160309104838.GK3500@olila.local.net-space.pl>
Date: Fri, 11 Mar 2016 13:27:32 +0100
Message-ID: <CAEaD8JP3A=-f_kZtSaWxoKeFTcAYNrprkwRPviMEyXan+Ne81g@mail.gmail.com>
Subject: Re: [GRUB2 PATCH v3 0/4] multiboot2: Add two extensions
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: Daniel Kiper <daniel.kiper@oracle.com>
Content-Type: multipart/alternative; boundary=047d7b86c8da20f122052dc50eca
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:400c:c09::242
X-Mailman-Approved-At: Fri, 11 Mar 2016 08:59:01 -0500
Cc: "jgross@suse.com" <jgross@suse.com>,
	"grub-devel@gnu.org" <grub-devel@gnu.org>,
	"eric.snowberg@oracle.com" <eric.snowberg@oracle.com>,
	"arvidjaar@gmail.com" <arvidjaar@gmail.com>,
	"andrew.cooper3@citrix.com" <andrew.cooper3@citrix.com>,
	"cardoe@cardoe.com" <cardoe@cardoe.com>,
	"pgnet.dev@gmail.com" <pgnet.dev@gmail.com>,
	"roy.franz@linaro.org" <roy.franz@linaro.org>,
	"ning.sun@intel.com" <ning.sun@intel.com>,
	"david.vrabel@citrix.com" <david.vrabel@citrix.com>,
	"jbeulich@suse.com" <jbeulich@suse.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	"xen-devel@lists.xenproject.org" <xen-devel@lists.xenproject.org>,
	"qiaowei.ren@intel.com" <qiaowei.ren@intel.com>,
	"richard.l.maliszewski@intel.com" <richard.l.maliszewski@intel.com>,
	"gang.wei@intel.com" <gang.wei@intel.com>,
	"fu.wei@linaro.org" <fu.wei@linaro.org>,
	"seth.goldberg@oracle.com" <seth.goldberg@oracle.com>
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 11 Mar 2016 12:27:39 -0000

--047d7b86c8da20f122052dc50eca
Content-Type: text/plain; charset=UTF-8

On Wednesday, March 9, 2016, Daniel Kiper <daniel.kiper@oracle.com> wrote:

> On Wed, Mar 02, 2016 at 05:51:36PM +0100, Daniel Kiper wrote:
> > Hi,
> >
> > This patch series:
> >   - enables EFI boot services usage in loaded images
> >     by multiboot2 protocol,
> >   - add support for multiboot2 protocol compatible
> >     relocatable images.
> >
> > Earlier versions of this patch series are extensively tested
> > and used internally at least in Oracle. It should be mentioned
> > that this release does not change any functionality introduced
> > by earlier releases. It just takes into account comments posted
> > by various people.
> >
> > Hmmm... Ugh... Cough... Is it possible to get this stuff
> > into 2.02 train?
>
> Andrei, Vladimir, ping?
>
They look reasonable for 2.02. Strictly speaking they're features but code
is well isolated and the alternative is painful. I answered the individual
mails with review. Is there a followup with updating multiboot2 docs?

>
> Daniel
>


-- 
Regards
Vladimir 'phcoder' Serbinenko

--047d7b86c8da20f122052dc50eca
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<br><br>On Wednesday, March 9, 2016, Daniel Kiper &lt;<a href=3D"mailto:dan=
iel.kiper@oracle.com">daniel.kiper@oracle.com</a>&gt; wrote:<br><blockquote=
 class=3D"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc soli=
d;padding-left:1ex">On Wed, Mar 02, 2016 at 05:51:36PM +0100, Daniel Kiper =
wrote:<br>
&gt; Hi,<br>
&gt;<br>
&gt; This patch series:<br>
&gt;=C2=A0 =C2=A0- enables EFI boot services usage in loaded images<br>
&gt;=C2=A0 =C2=A0 =C2=A0by multiboot2 protocol,<br>
&gt;=C2=A0 =C2=A0- add support for multiboot2 protocol compatible<br>
&gt;=C2=A0 =C2=A0 =C2=A0relocatable images.<br>
&gt;<br>
&gt; Earlier versions of this patch series are extensively tested<br>
&gt; and used internally at least in Oracle. It should be mentioned<br>
&gt; that this release does not change any functionality introduced<br>
&gt; by earlier releases. It just takes into account comments posted<br>
&gt; by various people.<br>
&gt;<br>
&gt; Hmmm... Ugh... Cough... Is it possible to get this stuff<br>
&gt; into 2.02 train?<br>
<br>
Andrei, Vladimir, ping?<br></blockquote><div>They look reasonable for 2.02.=
 Strictly speaking they&#39;re features but code is well isolated and the a=
lternative is painful. I answered the individual mails with review. Is ther=
e a followup with updating multiboot2 docs?=C2=A0</div><blockquote class=3D=
"gmail_quote" style=3D"margin:0 0 0 .8ex;border-left:1px #ccc solid;padding=
-left:1ex">
<br>
Daniel<br>
</blockquote><br><br>-- <br>Regards<br>Vladimir &#39;phcoder&#39; Serbinenk=
o<br><br>

--047d7b86c8da20f122052dc50eca--

