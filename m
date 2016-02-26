Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZGNM-0002sc-M1
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 06:16:00 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:60305)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZGNG-0002qQ-4Y
	for grub-devel@gnu.org; Fri, 26 Feb 2016 06:15:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZGNF-0001rh-0Z
	for grub-devel@gnu.org; Fri, 26 Feb 2016 06:15:54 -0500
Received: from mail-ob0-x22a.google.com ([2607:f8b0:4003:c01::22a]:35040)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZGNE-0001rc-QD
	for grub-devel@gnu.org; Fri, 26 Feb 2016 06:15:52 -0500
Received: by mail-ob0-x22a.google.com with SMTP id dm2so74587877obb.2
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 03:15:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-transfer-encoding;
	bh=LhxEGRtQphyHp4otN64x+MWLJPTipgSUb+E4DUw/BdQ=;
	b=e3TezeAXWEhTG30QJKAr9icSouvM9XMzd3MJXCBehg0H+vw+iI1KA+Fs3pKuhq/sAV
	fEJ2YFnl+ibRaIb7odNS8189Vji5iP3WdlwdjWjkum9wMdZasuOxqR6jDWllWw2+lsQr
	SN39cVE/++WmzsQakqxtlRfVqOCI+E+emPP5Q=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-transfer-encoding;
	bh=LhxEGRtQphyHp4otN64x+MWLJPTipgSUb+E4DUw/BdQ=;
	b=fQFIUPmDyycT0zb/qEYNlOzq+rHdNSlHlJ5AIPw5DmH4i4X63osE5MnO0pvt8qnNPf
	osI19e+NCHly2pQi3Cy+Bu9GqLR0HF53OiOE/VGZR1pJMhbI+z1MP/4JghnbNVkWlPLb
	U1mA4e+rGt75xddmR9TQI5ZlFMAAc+L3gqYrMmm8MVQJ+rkmobnHJ2WDCP56VQZGA/B/
	FSC23GyAqBLkMY9maCRnPsjDMkk9KXkn8ShuM4cGwhdK1XdzKT/4f4S8DQQJg9YO2uAJ
	bIuYHFGmeyyGnTevpQNmoNZjp0TokhFryXSCfsAhTNhhK1zM8HtYSw0Mph53G1kd2ILv
	OLZQ==
X-Gm-Message-State: AD7BkJIzI1ryOUiqaS8QAHGolDlRybVqjHk9/3ZFTidT1kUI6XI7rdPFJvLEb69iRK9XVAayr684z/PRST9J6293
MIME-Version: 1.0
X-Received: by 10.60.155.97 with SMTP id vv1mr670438oeb.60.1456485352370; Fri,
	26 Feb 2016 03:15:52 -0800 (PST)
Received: by 10.202.71.3 with HTTP; Fri, 26 Feb 2016 03:15:52 -0800 (PST)
In-Reply-To: <CAA91j0VgEP+gp53AUP9ypUArAbF4BogwUEBFHWPC6JpjG-y72w@mail.gmail.com>
References: <1456382355-24614-2-git-send-email-fu.wei@linaro.org>
	<1456382355-24614-5-git-send-email-fu.wei@linaro.org>
	<56CF3B24.6030605@gmail.com>
	<CADyBb7vaTc5dLvEsHi9-iK7mFRnKg5HL4YvdUzPp-ozXeFSXYA@mail.gmail.com>
	<B746781A-CAF2-44EA-A4FC-6EA962AD3172@gmail.com>
	<CADyBb7sETqYE5xztcRHie_dpbQJGJHb95fRNvoM9DiZ214M6Ew@mail.gmail.com>
	<CAA91j0VgEP+gp53AUP9ypUArAbF4BogwUEBFHWPC6JpjG-y72w@mail.gmail.com>
Date: Fri, 26 Feb 2016 19:15:52 +0800
Message-ID: <CADyBb7tcxoPuS7oRo5KFYewQQ04pmV=cBkNPZs-9fqV3h8F7=w@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] arm64: update the introduction of xen boot
	commands in docs/grub.texi
From: Fu Wei <fu.wei@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::22a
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
X-List-Received-Date: Fri, 26 Feb 2016 11:15:59 -0000

Hi Andrei,

On 26 February 2016 at 18:50, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> On Fri, Feb 26, 2016 at 8:59 AM, Fu Wei <fu.wei@linaro.org> wrote:
>>>>>> +@subsection xen_module
>>>>>>
>>>>>> -@deffn Command xen_linux file [arguments]
>>>>>> -Load a dom0 kernel image for xen hypervisor at the booting process =
of xen.
>>>>>> +@deffn Command xen_module [--nounzip] file [arguments]
>>>>>> +Load a module for xen hypervisor at the booting process of xen.
>>>>>> The rest of the line is passed verbatim as the module command line.
>>>>>> +Each module will be identified by the order in which the modules ar=
e added.
>>>>>> +The 1st module: dom0 kernel image
>>>>>> +The 2nd module: dom0 ramdisk
>>>>>> +All subsequent modules: UNKNOW
>>>>>> @end deffn
>>>>>
>>>>> Hmm ... from previous discussion I gathered that Xen can detect modul=
e
>>>>> type. What if there is no initrd for dom0? How can subsequent modules=
 be
>>>>
>>>> Now , Xen detect module type by the order. (at least on ARM64).
>>>> I think i386 is using Multiboot(2) protocol, so maybe this order is
>>>> nothing to do with i386.
>>>>
>>>
>>> Then we have obvious problem with your XSM patch (http://savannah.gnu.o=
rg/bugs/?43420) - XSM may land as the first module. That's actually somethi=
ng to solve on Xen side I think. It's just that so far we had just kernel a=
nd initrd, so that was non issue.
>>
>> Oh, did you mean Wei Liu's patch?
>>
>> I guess XSM may land as the third module (or the module after linux
>> kernel, if you don't have initrd)
>>
>> Yes, agree. (That's actually something to solve on Xen side)
>>
>> I guess xen can get xsm from a special initrd. so for now there is not
>> big problem on xsm.
>>
>> Please correct me if I misunderstand something. :-)
>>
>> Thanks!
>>
>> Back to this patch, is that OK for you, or any suggestion?  Thanks !
>>
>
> Yes, as this is dedicated Xen loader we should document this mandatory
> order - first module must be kernel image, second module must be
> initrd. I do not think we need to mention possibility to load more
> than two modules until there is clear understanding how it can be done
> without initrd.

Great thanks for your review, I have updated and sent the v3 patchset,
Hope I understood your suggestion correctly, Please check.  :-)



--=20
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

