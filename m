Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1adKe4-00075m-Kn
	for mharc-grub-devel@gnu.org; Tue, 08 Mar 2016 11:38:04 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:49548)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1adKe1-00070k-SJ
	for grub-devel@gnu.org; Tue, 08 Mar 2016 11:38:03 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1adKe0-0003gP-Hb
	for grub-devel@gnu.org; Tue, 08 Mar 2016 11:38:01 -0500
Received: from mail-ob0-x233.google.com ([2607:f8b0:4003:c01::233]:34494)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1adKe0-0003fx-7W
	for grub-devel@gnu.org; Tue, 08 Mar 2016 11:38:00 -0500
Received: by mail-ob0-x233.google.com with SMTP id ts10so19202486obc.1
	for <grub-devel@gnu.org>; Tue, 08 Mar 2016 08:37:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-transfer-encoding;
	bh=R24hVWBsl5LkuAhcSNsi6jup+Ncnx0ehFFwVYnqHUSI=;
	b=L5wuYEz6HMXustw0RTS+w2cyAN25qGPVKt3W1oKnSXeZg38w9xe6z+6YVwC/ZOmv0S
	0uMkjaZ09SQCEXQhSgQM9w4GuGLL3JSbRhN1z8KGyM0/6wrFmwjQByvzgABnG8PQmnX/
	lPbuhvTLEnHqDgolt+Ff55HhxUEGZe0eucCXg=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-transfer-encoding;
	bh=R24hVWBsl5LkuAhcSNsi6jup+Ncnx0ehFFwVYnqHUSI=;
	b=dYURM6RTbvT+VQ0FWoyf6DPvFIfXFTr3IyK+KV1q1EdZ6q5n8XC7TocC07sRd0eUrV
	feRibH0w5KRx/YlOtIhwxsdjO8uXO7ND51fSUb68wGd7Aroawl9AQFewytQNYk4D5E1U
	HM2zYvr26ffLoIHBgnGI+1+UAgzZJp0pqc7ALGj7pLZ0kausER+/3wcEMbDSMHq4RPYN
	m6wPjraBYe9BTqOU7ZXfPLlPvb35R4V8tGqGP1rtJ2IZ5crrWuf5cZLQPxFxVeZ6HNAZ
	fxJjj8GDMRscV/gxrjNetZjl8JADmm4m8alrk/P/uc7MQTJZFSr9b0o59SjSK7lCOSPm
	NqIA==
X-Gm-Message-State: AD7BkJJV1stjqpOWbSMPsBED9OxDWPdAfFbTduKif38b0H81+L+lOAtx+ch2pyljYrCdsZ/jSN4CacG6ZbJSFy/9
MIME-Version: 1.0
X-Received: by 10.182.20.207 with SMTP id p15mr17935458obe.13.1457455078862;
	Tue, 08 Mar 2016 08:37:58 -0800 (PST)
Received: by 10.202.172.77 with HTTP; Tue, 8 Mar 2016 08:37:58 -0800 (PST)
In-Reply-To: <56DE854C.9010506@gmail.com>
References: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
	<1456485211-32695-5-git-send-email-fu.wei@linaro.org>
	<56D1DC36.1020603@gmail.com>
	<CADyBb7twhey+DdauyMbZS8LieeB8WjdbU=G94zMi8Hc_yjuEUg@mail.gmail.com>
	<CADyBb7uRe=m_LcGpNQNRf9jZa=-yEGRu-kzeR3Apv+xR7soCeQ@mail.gmail.com>
	<56DE854C.9010506@gmail.com>
Date: Tue, 8 Mar 2016 23:37:58 +0700
Message-ID: <CADyBb7uK9aGuBDCvG_Yv9BJwTx9uvbzxajkv-Hy8BibR3W=J+A@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: update the introduction of xen boot
	commands in docs/grub.texi
From: Fu Wei <fu.wei@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::233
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
X-List-Received-Date: Tue, 08 Mar 2016 16:38:03 -0000

Hi Andrei,

On 8 March 2016 at 14:54, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 07.03.2016 11:22, Fu Wei =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> Hi Andrei,
>>
>> On 28 February 2016 at 00:44, Fu Wei <fu.wei@linaro.org> wrote:
>>> Hi Andrei
>>>
>>> On 28 February 2016 at 01:26, Andrei Borzenkov <arvidjaar@gmail.com> wr=
ote:
>>>> 26.02.2016 14:13, fu.wei@linaro.org =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>>>>> From: Fu Wei <fu.wei@linaro.org>
>>>>>
>>>>> delete: xen_linux, xen_initrd, xen_xsm
>>>>> add: xen_module
>>>>>
>>>>> This update bases on
>>>>>     commit 0edd750e50698854068358ea53528100a9192902
>>>>>     Author: Vladimir Serbinenko <phcoder@gmail.com>
>>>>>     Date:   Fri Jan 22 10:18:47 2016 +0100
>>>>>
>>>>>         xen_boot: Remove obsolete module type distinctions.
>>>>>
>>>>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>>>>> ---
>>>>>  docs/grub.texi | 33 ++++++++++-----------------------
>>>>>  1 file changed, 10 insertions(+), 23 deletions(-)
>>>>>
>>>>> diff --git a/docs/grub.texi b/docs/grub.texi
>>>>> index 82f6fa4..3fbdd99 100644
>>>>> --- a/docs/grub.texi
>>>>> +++ b/docs/grub.texi
>>>>> @@ -3861,9 +3861,7 @@ you forget a command, you can run the command @=
command{help}
>>>>>  * videoinfo::                   List available video modes
>>>>>  @comment * xen_*::              Xen boot commands
>>>>>  * xen_hypervisor::              Load xen hypervisor binary
>>>>> -* xen_linux::                   Load dom0 kernel for xen hypervisor
>>>>> -* xen_initrd::                  Load dom0 initrd for dom0 kernel
>>>>> -* xen_xsm::                     Load xen security module for xen hyp=
ervisor
>>>>> +* xen_module::                  Load xen modules for xen hypervisor
>>>>>  @end menu
>>>>>
>>>>>
>>>>> @@ -5141,30 +5139,19 @@ verbatim as the @dfn{kernel command-line}. An=
y other binaries must be
>>>>>  reloaded after using this command.
>>>>>  @end deffn
>>>>>
>>>>> -@node xen_linux
>>>>> -@subsection xen_linux
>>>>> +@node xen_module
>>>>> +@subsection xen_module
>>>>>
>>>>> -@deffn Command xen_linux file [arguments]
>>>>> -Load a dom0 kernel image for xen hypervisor at the booting process o=
f xen.
>>>>> +@deffn Command xen_module [--nounzip] file [arguments]
>>>>> +Load a module for xen hypervisor at the booting process of xen.
>>>>>  The rest of the line is passed verbatim as the module command line.
>>>>
>>>> =3D=3D
>>>>> +On i386,  the modules will be identified by Multiboot(2) protocol.
>>>>> +On arm64, each module will be identified by the order in which the
>>>>> +modules are added.
>>>>
>>>> I think it is better to skip it entirely. It is not really correct -
>>>> neither multiboot protocol provides any module identification (Xen
>>>> probes module types), nor is i386 using multiboot2, nor can all module=
s
>>>> be probed, so order still matters. To avoid confusion I'd simply
>>>> replaced the above three lines with
>>>>
>>>> Modules should be loaded in the following order:
>>>>
>>>>> +The 1st module: dom0 kernel image
>>>>> +The 2nd module: dom0 ramdisk (optional)
>>>>
>>>> This covers both supported platforms without going into too deep
>>>> details; if you and Vladimir are OK, I'll commit with this change.
>>>
>>> Thank you very much!
>>> Sorry I am not familiar with xen on i386, so maybe I misunderstand this=
.
>>> So please commit with your change, Thanks for your correction :-)
>>
>> I just fetched the mainline GRUB, i would like to know why this
>> patchset haven't been applied?
>> Anything I need to do(improve it or post a new patchset according to
>> your suggestion) for this patchset?
>>
>
> Sorry for delay. It is not really about your patchset, but we need some
> decision about loading additional modules/lack of initrd on ARM. Until
> then I'd rather avoid committing to any high-level configuration support
> that will require even more backward compatible hacks later.
>
> As it stands now either Xen needs to support autodetection or we need to
> revert to providing module type explicitly.

So speaking of loading additional modules/lack of initrd on ARM, I thinks t=
hat
will (only) affect loading XSM.
For this, I have discussed of that with Julien, I think :
(1) the first module must be kernel
(2) the second module must be initrd, if we have initrd
(3) Start from the 2nd module, XEN will detect that if the module is a XSM =
by
the XSM binary signature. if we get XSM as the second module, that
means we have not initrd.

please correct me if I misunderstand it

:-)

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

