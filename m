Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZAsz-0007Xq-DS
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 00:24:17 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:56141)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZAsx-0007XX-3u
	for grub-devel@gnu.org; Fri, 26 Feb 2016 00:24:16 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZAst-0004vC-Td
	for grub-devel@gnu.org; Fri, 26 Feb 2016 00:24:15 -0500
Received: from mail-lb0-x229.google.com ([2a00:1450:4010:c04::229]:33630)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZAst-0004v6-FH
	for grub-devel@gnu.org; Fri, 26 Feb 2016 00:24:11 -0500
Received: by mail-lb0-x229.google.com with SMTP id ep2so8852690lbb.0
	for <grub-devel@gnu.org>; Thu, 25 Feb 2016 21:24:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=content-type:mime-version:subject:from:in-reply-to:date:cc
	:content-transfer-encoding:message-id:references:to;
	bh=++aSCUKj+9qNGLgWHjvPyIh4C/Xq3Fcz4Z47JayoPsU=;
	b=QZZaoU9VOPkKTd8SrvabH4qpiQt63yAeKrdVB+tKDZ4qhbw5eWfrt1BpQtuui1MAaB
	4tm8niDQQAnnk0KwQOwVBEeiSWpg7awahh4gaDF9+OZ4Q9a2fd646e9DMPlltdOwEvd0
	2jUXPfkixG7lKLwt1EMMqi5x+du0A88PVBsQJpboYWZRdxitAejqK2rUx2Yet1efpfw6
	f5G7zG9NkjD/U/WxHiVqODrcmA1f4/LMb2o+qRxEvVbjK4Yu99yUKYl8uVVsqx//R03/
	cQw6y8v4XU9BWASACtULd8I/nrO6Cz+t5wK00zD56Lf3+Rog4R1u0sjUj1vZUTxCBtyW
	AlmA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:content-type:mime-version:subject:from
	:in-reply-to:date:cc:content-transfer-encoding:message-id:references
	:to; bh=++aSCUKj+9qNGLgWHjvPyIh4C/Xq3Fcz4Z47JayoPsU=;
	b=X+etTirlNX8yphyyTczZr6j8IrwpqAYuB+adDVY58O6msQczxGE9LvFZekAEjpGxHC
	gZs1cJ2LjKNmt2AD3qXH0idF2PhK1cSWXg4GclWDwuDc4B1P/Uqb6T3a6OVtAAhq+4Xl
	jUhoEz6O6K3MllqEHOiVkaHL5imtBr/+Twfg2sM72Jd8bKAh9KdXgJjMbbHabwAVwVyw
	gz/q0JOUI0/oCiio+Qpzq0HF3ARbmh6WJ1zyh4kp/SRNbGHF5tfZgIHUJYY8n6Vw/Ad3
	YO7Peb3vZ7YO5CjavX9fGBwEE9tauXkCCBCFnrl4VxYvLlZwFpjL72GkBNgBhwXUOYnG
	DMqQ==
X-Gm-Message-State: AD7BkJJ3FiaU5y+yFrs2hXwY6ut/vGAE2Yj+eKrizDwnatwjWnhB84xrT5/Xb9GascSduA==
X-Received: by 10.112.189.225 with SMTP id gl1mr408702lbc.86.1456464250477;
	Thu, 25 Feb 2016 21:24:10 -0800 (PST)
Received: from [10.141.112.176] ([213.87.146.204])
	by smtp.gmail.com with ESMTPSA id rd3sm1553431lbb.2.2016.02.25.21.24.08
	(version=TLSv1/SSLv3 cipher=OTHER);
	Thu, 25 Feb 2016 21:24:09 -0800 (PST)
Content-Type: text/plain;
	charset=koi8-r
Mime-Version: 1.0 (1.0)
Subject: Re: [PATCH v2 4/4] arm64: update the introduction of xen boot
	commands in docs/grub.texi
From: Andrei Borzenkov <arvidjaar@gmail.com>
X-Mailer: iPhone Mail (12H321)
In-Reply-To: <CADyBb7vaTc5dLvEsHi9-iK7mFRnKg5HL4YvdUzPp-ozXeFSXYA@mail.gmail.com>
Date: Fri, 26 Feb 2016 08:24:07 +0300
Content-Transfer-Encoding: quoted-printable
Message-Id: <B746781A-CAF2-44EA-A4FC-6EA962AD3172@gmail.com>
References: <1456382355-24614-2-git-send-email-fu.wei@linaro.org>
	<1456382355-24614-5-git-send-email-fu.wei@linaro.org>
	<56CF3B24.6030605@gmail.com>
	<CADyBb7vaTc5dLvEsHi9-iK7mFRnKg5HL4YvdUzPp-ozXeFSXYA@mail.gmail.com>
To: Fu Wei <fu.wei@linaro.org>
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::229
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	"xen-devel@lists.xensource.com" <xen-devel@lists.xensource.com>,
	Ian Campbell <Ian.Campbell@citrix.com>,
	Vladimir Serbinenko <phcoder@gmail.com>,
	Julien Grall <julien.grall@linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>,
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Jon Masters <jcm@redhat.com>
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
X-List-Received-Date: Fri, 26 Feb 2016 05:24:16 -0000



=EF=D4=D0=D2=C1=D7=CC=C5=CE=CF =D3 iPhone

> 26 =C6=C5=D7=D2. 2016 =C7., =D7 7:48, Fu Wei <fu.wei@linaro.org> =CE=C1=D0=
=C9=D3=C1=CC(=C1):
>=20
> Hi Andrei
>=20
>> On 26 February 2016 at 01:34, Andrei Borzenkov <arvidjaar@gmail.com> wrot=
e:
>> 25.02.2016 09:39, fu.wei@linaro.org =D0=C9=DB=C5=D4:
>>> From: Fu Wei <fu.wei@linaro.org>
>>>=20
>>> delete: xen_linux, xen_initrd, xen_xsm
>>> add: xen_module
>>>=20
>>> This update bases on
>>>    commit 0edd750e50698854068358ea53528100a9192902
>>>    Author: Vladimir Serbinenko <phcoder@gmail.com>
>>>    Date:   Fri Jan 22 10:18:47 2016 +0100
>>>=20
>>>        xen_boot: Remove obsolete module type distinctions.
>>>=20
>>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>>> ---
>>> docs/grub.texi | 32 +++++++++-----------------------
>>> 1 file changed, 9 insertions(+), 23 deletions(-)
>>>=20
>>> diff --git a/docs/grub.texi b/docs/grub.texi
>>> index 82f6fa4..0f99c50 100644
>>> --- a/docs/grub.texi
>>> +++ b/docs/grub.texi
>>> @@ -3861,9 +3861,7 @@ you forget a command, you can run the command @com=
mand{help}
>>> * videoinfo::                   List available video modes
>>> @comment * xen_*::              Xen boot commands
>>> * xen_hypervisor::              Load xen hypervisor binary
>>> -* xen_linux::                   Load dom0 kernel for xen hypervisor
>>> -* xen_initrd::                  Load dom0 initrd for dom0 kernel
>>> -* xen_xsm::                     Load xen security module for xen hyperv=
isor
>>> +* xen_module::                  Load xen modules for xen hypervisor
>>> @end menu
>>>=20
>>>=20
>>> @@ -5141,30 +5139,18 @@ verbatim as the @dfn{kernel command-line}. Any o=
ther binaries must be
>>> reloaded after using this command.
>>> @end deffn
>>>=20
>>> -@node xen_linux
>>> -@subsection xen_linux
>>> +@node xen_module
>>> +@subsection xen_module
>>>=20
>>> -@deffn Command xen_linux file [arguments]
>>> -Load a dom0 kernel image for xen hypervisor at the booting process of x=
en.
>>> +@deffn Command xen_module [--nounzip] file [arguments]
>>> +Load a module for xen hypervisor at the booting process of xen.
>>> The rest of the line is passed verbatim as the module command line.
>>> +Each module will be identified by the order in which the modules are ad=
ded.
>>> +The 1st module: dom0 kernel image
>>> +The 2nd module: dom0 ramdisk
>>> +All subsequent modules: UNKNOW
>>> @end deffn
>>=20
>> Hmm ... from previous discussion I gathered that Xen can detect module
>> type. What if there is no initrd for dom0? How can subsequent modules be
>=20
> Now , Xen detect module type by the order. (at least on ARM64).
> I think i386 is using Multiboot(2) protocol, so maybe this order is
> nothing to do with i386.
>=20

Then we have obvious problem with your XSM patch (http://savannah.gnu.org/bu=
gs/?43420) - XSM may land as the first module. That's actually something to s=
olve on Xen side I think. It's just that so far we had just kernel and initr=
d, so that was non issue.


> so maybe we can say:
> -----------------------------
> On ARM64, each module will be identified by the order in which the
> modules are added.
> The 1st module: dom0 kernel image
> The 2nd module: dom0 ramdisk (optional)
> All subsequent modules: UNKNOWN
>=20
> On i386,  the modules will be identified by Multiboot(2) protocol.
> -----------------------------
>=20
> Is that better?  please correct me if I miss something.
>=20
>> loaded then?
>>=20
>>> -@node xen_initrd
>>> -@subsection xen_initrd
>>> -
>>> -@deffn Command xen_initrd file
>>> -Load a initrd image for dom0 kernel at the booting process of xen.
>>> -@end deffn
>>> -
>>> -@node xen_xsm
>>> -@subsection xen_xsm
>>> -
>>> -@deffn Command xen_xsm file
>>> -Load a xen security module for xen hypervisor at the booting process of=
 xen.
>>> -See @uref{http://wiki.xen.org/wiki/XSM} for more detail.
>>> -@end deffn
>>> -
>>> -
>>> @node Networking commands
>>> @section The list of networking commands
>=20
>=20
>=20
> --=20
> Best regards,
>=20
> Fu Wei
> Software Engineer
> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> Ph: +86 21 61221326(direct)
> Ph: +86 186 2020 4684 (mobile)
> Room 1512, Regus One Corporate Avenue,Level 15,
> One Corporate Avenue,222 Hubin Road,Huangpu District,
> Shanghai,China 200021

