Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1acqR7-0000Vt-JD
	for mharc-grub-devel@gnu.org; Mon, 07 Mar 2016 03:22:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39966)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1acqR5-0000Vj-N3
	for grub-devel@gnu.org; Mon, 07 Mar 2016 03:22:40 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1acqR4-0003Bi-8G
	for grub-devel@gnu.org; Mon, 07 Mar 2016 03:22:39 -0500
Received: from mail-oi0-x234.google.com ([2607:f8b0:4003:c06::234]:35054)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1acqR3-0003AH-Ow
	for grub-devel@gnu.org; Mon, 07 Mar 2016 03:22:38 -0500
Received: by mail-oi0-x234.google.com with SMTP id c203so74697363oia.2
	for <grub-devel@gnu.org>; Mon, 07 Mar 2016 00:22:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-transfer-encoding;
	bh=U4W712UxzFfxoHeYF1OHKYieJZlewTT1kKMoNa5SHbI=;
	b=kd4Kd6Q/k8rKU1o+Wqm53alfnWy5LHaUKzbuNL9H6BefMgWWiHInHUZ5xkJ9XyvF3R
	zVSQ+TllkE1UG+s87GtRc+I7ps4oxleMuRr62g4RY+wDJSxM5g5ZdRw9aVrm9kNdsfgv
	yIzGb0ONlI+P7MnEii0L3rZ0bAB4Cqw08yTUg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-transfer-encoding;
	bh=U4W712UxzFfxoHeYF1OHKYieJZlewTT1kKMoNa5SHbI=;
	b=P6G/HMHBb+L8038CQtlqAiJVcAiP/xSEK6iTAQVk7MW1DxV6zuiVXePk7BI2b16dsO
	0l/d46/+A7G+mgNBWTwk6hqBw4/107CoxtIwKnXpINaWXbZQoYOq9vpMhsEZYZS7EKG8
	hJUI1MGkv4dTMBg+o2UUDcEMMOhCUwRLX5CmkxPkGsVD4gbPVqso+O8VvfglGrIBQKP4
	sXBLIaAvjOg2jGWoUuFSGsHUOtHH1BFSQFuq2WttjoKcxpqhNTGcz6ImM5CgOZmjW2jd
	R12AzUdRBtoBQgG02mfHbrqcIFB3ioRmpeCwsgreUqk4rV1B9pJVTyfAh074iqkD5Bqt
	8AkQ==
X-Gm-Message-State: AD7BkJLiyNf/+H1RQLWJb9UZCVZ4Ela9tdIAiAy0OSdDs6UYYmdus9Hu8HvhDE3BzlXRYByKmdDCl9oiFvY2A5Hu
MIME-Version: 1.0
X-Received: by 10.202.91.196 with SMTP id p187mr12740501oib.39.1457338957121; 
	Mon, 07 Mar 2016 00:22:37 -0800 (PST)
Received: by 10.202.172.77 with HTTP; Mon, 7 Mar 2016 00:22:37 -0800 (PST)
In-Reply-To: <CADyBb7twhey+DdauyMbZS8LieeB8WjdbU=G94zMi8Hc_yjuEUg@mail.gmail.com>
References: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
	<1456485211-32695-5-git-send-email-fu.wei@linaro.org>
	<56D1DC36.1020603@gmail.com>
	<CADyBb7twhey+DdauyMbZS8LieeB8WjdbU=G94zMi8Hc_yjuEUg@mail.gmail.com>
Date: Mon, 7 Mar 2016 15:22:37 +0700
Message-ID: <CADyBb7uRe=m_LcGpNQNRf9jZa=-yEGRu-kzeR3Apv+xR7soCeQ@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: update the introduction of xen boot
	commands in docs/grub.texi
From: Fu Wei <fu.wei@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::234
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	xen-devel@lists.xensource.com, Ian Campbell <Ian.Campbell@citrix.com>,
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
X-List-Received-Date: Mon, 07 Mar 2016 08:22:41 -0000

Hi Andrei,

On 28 February 2016 at 00:44, Fu Wei <fu.wei@linaro.org> wrote:
> Hi Andrei
>
> On 28 February 2016 at 01:26, Andrei Borzenkov <arvidjaar@gmail.com> wrot=
e:
>> 26.02.2016 14:13, fu.wei@linaro.org =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>> From: Fu Wei <fu.wei@linaro.org>
>>>
>>> delete: xen_linux, xen_initrd, xen_xsm
>>> add: xen_module
>>>
>>> This update bases on
>>>     commit 0edd750e50698854068358ea53528100a9192902
>>>     Author: Vladimir Serbinenko <phcoder@gmail.com>
>>>     Date:   Fri Jan 22 10:18:47 2016 +0100
>>>
>>>         xen_boot: Remove obsolete module type distinctions.
>>>
>>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>>> ---
>>>  docs/grub.texi | 33 ++++++++++-----------------------
>>>  1 file changed, 10 insertions(+), 23 deletions(-)
>>>
>>> diff --git a/docs/grub.texi b/docs/grub.texi
>>> index 82f6fa4..3fbdd99 100644
>>> --- a/docs/grub.texi
>>> +++ b/docs/grub.texi
>>> @@ -3861,9 +3861,7 @@ you forget a command, you can run the command @co=
mmand{help}
>>>  * videoinfo::                   List available video modes
>>>  @comment * xen_*::              Xen boot commands
>>>  * xen_hypervisor::              Load xen hypervisor binary
>>> -* xen_linux::                   Load dom0 kernel for xen hypervisor
>>> -* xen_initrd::                  Load dom0 initrd for dom0 kernel
>>> -* xen_xsm::                     Load xen security module for xen hyper=
visor
>>> +* xen_module::                  Load xen modules for xen hypervisor
>>>  @end menu
>>>
>>>
>>> @@ -5141,30 +5139,19 @@ verbatim as the @dfn{kernel command-line}. Any =
other binaries must be
>>>  reloaded after using this command.
>>>  @end deffn
>>>
>>> -@node xen_linux
>>> -@subsection xen_linux
>>> +@node xen_module
>>> +@subsection xen_module
>>>
>>> -@deffn Command xen_linux file [arguments]
>>> -Load a dom0 kernel image for xen hypervisor at the booting process of =
xen.
>>> +@deffn Command xen_module [--nounzip] file [arguments]
>>> +Load a module for xen hypervisor at the booting process of xen.
>>>  The rest of the line is passed verbatim as the module command line.
>>
>> =3D=3D
>>> +On i386,  the modules will be identified by Multiboot(2) protocol.
>>> +On arm64, each module will be identified by the order in which the
>>> +modules are added.
>>
>> I think it is better to skip it entirely. It is not really correct -
>> neither multiboot protocol provides any module identification (Xen
>> probes module types), nor is i386 using multiboot2, nor can all modules
>> be probed, so order still matters. To avoid confusion I'd simply
>> replaced the above three lines with
>>
>> Modules should be loaded in the following order:
>>
>>> +The 1st module: dom0 kernel image
>>> +The 2nd module: dom0 ramdisk (optional)
>>
>> This covers both supported platforms without going into too deep
>> details; if you and Vladimir are OK, I'll commit with this change.
>
> Thank you very much!
> Sorry I am not familiar with xen on i386, so maybe I misunderstand this.
> So please commit with your change, Thanks for your correction :-)

I just fetched the mainline GRUB, i would like to know why this
patchset haven't been applied?
Anything I need to do(improve it or post a new patchset according to
your suggestion) for this patchset?

Great thanks :-)

>
>
>>
>>>  @end deffn
>>>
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
>>> -Load a xen security module for xen hypervisor at the booting process o=
f xen.
>>> -See @uref{http://wiki.xen.org/wiki/XSM} for more detail.
>>> -@end deffn
>>> -
>>> -
>>>  @node Networking commands
>>>  @section The list of networking commands
>>>
>>>
>>
>
>
>
> --
> Best regards,
>
> Fu Wei
> Software Engineer
> Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
> Ph: +86 21 61221326(direct)
> Ph: +86 186 2020 4684 (mobile)
> Room 1512, Regus One Corporate Avenue,Level 15,
> One Corporate Avenue,222 Hubin Road,Huangpu District,
> Shanghai,China 200021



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

