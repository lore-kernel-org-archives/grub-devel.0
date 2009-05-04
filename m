Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M14I3-0005Yj-46
	for mharc-grub-devel@gnu.org; Mon, 04 May 2009 15:57:27 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M14I1-0005WF-C1
	for grub-devel@gnu.org; Mon, 04 May 2009 15:57:25 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M14Hw-0005NY-Fs
	for grub-devel@gnu.org; Mon, 04 May 2009 15:57:24 -0400
Received: from [199.232.76.173] (port=60142 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M14Hw-0005NG-4r
	for grub-devel@gnu.org; Mon, 04 May 2009 15:57:20 -0400
Received: from ti-out-0910.google.com ([209.85.142.186]:33167)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1M14Hv-0006PX-G7
	for grub-devel@gnu.org; Mon, 04 May 2009 15:57:19 -0400
Received: by ti-out-0910.google.com with SMTP id b6so446329tic.10
	for <grub-devel@gnu.org>; Mon, 04 May 2009 12:57:17 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=wtVGkHgzL0lygtR2vnt5K+RO+v9b1vmv6TtsXkfG1AU=;
	b=CbSHToMdwVwjXUTiHV6b/Rm9RRB8Hjvkv3D6aop2pcyyyy9zb6a+Nyec/F4XfAT2Kl
	e4dDWsf/oFHDywaK3bMfqh0PyR0FPGrWAP4Oa4czPigZ2fYtVfGNrcrmFPtldRVGa4ga
	TEmaZL+ecTG/8lSbHipjJGo5B1cCZMF37cxx4=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=R/fPXE46FC5CQ79lHYt5F2OH0Vh3gLFieBlL4i33aDl4ynJ8TWiur8fqtRQ+1Zx8kN
	YyrwPKBXQutHwLMHi0KFGP08NH3aKSyVJ3h5cDRUaXQPm4ytOvQYNQdH4/kgDNb6vs2M
	rU4bOpQTiin9++nI4Ou9WDr5j07eC3+m+ksvk=
MIME-Version: 1.0
Received: by 10.110.16.9 with SMTP id 9mr465058tip.2.1241467037372; Mon, 04 
	May 2009 12:57:17 -0700 (PDT)
In-Reply-To: <20090504192725.GA19518@thorin>
References: <20090504192725.GA19518@thorin>
Date: Tue, 5 May 2009 03:57:17 +0800
Message-ID: <ca0f59980905041257g19b56822i594a87fddd94e1ad@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: grub-dumpbios
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GRUB 2 <grub-devel@gnu.org>
List-Id: The development of GRUB 2 <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 04 May 2009 19:57:25 -0000

Hi,

Perhaps we could incorporate them in grub-update/grub-install, I guess
there should be no harm adding two files in /boot/grub.

On Tue, May 5, 2009 at 3:27 AM, Robert Millan <rmh@aybabtu.com> wrote:
>
> Hi,
>
> Do we really need to ship a specific utility just to run two commands?
>
> =A0dd if=3D/dev/mem of=3D${output_dir}vbios.bin bs=3D65536 skip=3D12 coun=
t=3D1
> =A0dd if=3D/dev/mem of=3D${output_dir}int10.bin bs=3D4 skip=3D16 count=3D=
1
>
> Sounds like user will need to read some documentation in order to figure
> out what grub-dumpbios is good for, and what to do with those files, so
> why not just document the commands there instead? =A0(e.g. in the wiki or
> so)
>
> --
> Robert Millan
>
> =A0The DRM opt-in fallacy: "Your data belongs to us. We will decide when =
(and
> =A0how) you may access your data; but nobody's threatening your freedom: =
we
> =A0still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Bean


