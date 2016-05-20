Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1b3ZxN-00028L-37
	for mharc-grub-devel@gnu.org; Thu, 19 May 2016 22:14:29 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50447)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1b3ZxK-000277-LR
	for grub-devel@gnu.org; Thu, 19 May 2016 22:14:27 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1b3ZxI-0004gk-8T
	for grub-devel@gnu.org; Thu, 19 May 2016 22:14:25 -0400
Received: from mail-oi0-x22b.google.com ([2607:f8b0:4003:c06::22b]:35660)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1b3ZxH-0004gd-RJ
	for grub-devel@gnu.org; Thu, 19 May 2016 22:14:24 -0400
Received: by mail-oi0-x22b.google.com with SMTP id x19so158605111oix.2
	for <grub-devel@gnu.org>; Thu, 19 May 2016 19:14:22 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc; bh=IU+OLIjvUH0SF/L+U613gFg8pl+vB9M0FoQ1ir269aY=;
	b=UllcInlnHimbIL+/RYH/HYIxsPeRhE4ISvB3eYXAjVTX321zVErkRG3PNuBFQ3pAci
	YvNg6BMKny7RM3Abmzg4/QgkNvp5KLjL6x/QwDd06Vs2cqgXoBM07t2v7m9s2WroJXg7
	i+Hkw6JCfxMzsG+1JrJdu0Ktf6r9avS9tCvbc=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc;
	bh=IU+OLIjvUH0SF/L+U613gFg8pl+vB9M0FoQ1ir269aY=;
	b=B/pHmZY0Vm15CEkPxkiKTCt/crBK3bS/GQHDzTlK4sxdKD+f2P6htcnnYGWwWg2XfH
	7fDIBiRYrYyEWctmJvBk3XGDc/6ysik4gc6N6qjcennr7mKWKzZjVZizVHBoboGjCcu4
	4QAq469zaRFL0xqoJ1h/EB0DYMvz3XW80DL+XWEceYY0HJ+bW+qTJly5u7DZB++BQ89X
	g8exOtGrolLoqwyuPDiwnYeFqooLaT7ZcxbBwh+JOnCq9/eGWABNKbrauULGJ4qrycIT
	uRe+kCZt2Nr3kvIosI6CHE/OFL//1QLXPg9pCVCAcvSQvCH/lyASugwlqslP3uoLpkK4
	02Yw==
X-Gm-Message-State: AOPr4FVLjNoEvRG7yA12ZPWAwurd/2OaDTjtrlNkoCRdKVq1A7J9P7XW2dTOrmS/Ava9O7B/ZfLtmE6EYIkGUwge
MIME-Version: 1.0
X-Received: by 10.202.177.198 with SMTP id a189mr248221oif.37.1463710462454;
	Thu, 19 May 2016 19:14:22 -0700 (PDT)
Received: by 10.202.168.87 with HTTP; Thu, 19 May 2016 19:14:22 -0700 (PDT)
In-Reply-To: <5739AED1.1020004@arm.com>
References: <1462889006-23671-1-git-send-email-fu.wei@linaro.org>
	<1462889006-23671-5-git-send-email-fu.wei@linaro.org>
	<5739AED1.1020004@arm.com>
Date: Fri, 20 May 2016 10:14:22 +0800
Message-ID: <CADyBb7ugMfRfWEkn9oKK_n9cOHCrgnYD1sXu6Wmny6TuL1QYTQ@mail.gmail.com>
Subject: Re: [Xen-devel] [PATCH v4 4/4] arm64: update the introduction of xen
	boot commands in docs/grub.texi
From: Fu Wei <fu.wei@linaro.org>
To: Julien Grall <julien.grall@arm.com>
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Andrei Borzenkov <arvidjaar@gmail.com>, 
	Vladimir Serbinenko <phcoder@gmail.com>, xen-devel@lists.xensource.com, 
	Ian Campbell <Ian.Campbell@citrix.com>, Jon Masters <jcm@redhat.com>, 
	Julien Grall <julien.grall@linaro.org>,
	Leif Lindholm <leif.lindholm@linaro.org>, 
	Linaro UEFI Mailman List <linaro-uefi@lists.linaro.org>,
	Stefano Stabellini <sstabellini@kernel.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c06::22b
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Fri, 20 May 2016 02:14:27 -0000

Hi Julien,

On 16 May 2016 at 19:28, Julien Grall <julien.grall@arm.com> wrote:
> Hi Fu Wei,
>
> (CC Stefano)
>
>
> On 10/05/16 15:03, fu.wei@linaro.org wrote:
>>
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> delete: xen_linux, xen_initrd, xen_xsm
>> add: xen_module
>>
>> This update bases on
>>      commit 0edd750e50698854068358ea53528100a9192902
>>      Author: Vladimir Serbinenko <phcoder@gmail.com>
>>      Date:   Fri Jan 22 10:18:47 2016 +0100
>>
>>          xen_boot: Remove obsolete module type distinctions.
>>
>> Also bases on the module loading mechanism of Xen code:
>> 488c2a8 docs/arm64: clarify the documention for loading XSM support
>> 67831c4 docs/arm64: update the documentation for loading XSM support
>> ca32012 xen/arm64: check XSM Magic from the second unknown module.
>>
>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> ---
>>   docs/grub.texi | 33 ++++++++++-----------------------
>>   1 file changed, 10 insertions(+), 23 deletions(-)
>>
>> diff --git a/docs/grub.texi b/docs/grub.texi
>> index 82f6fa4..df6018a 100644
>> --- a/docs/grub.texi
>> +++ b/docs/grub.texi
>> @@ -3861,9 +3861,7 @@ you forget a command, you can run the command
>> @command{help}
>>   * videoinfo::                   List available video modes
>>   @comment * xen_*::              Xen boot commands
>>   * xen_hypervisor::              Load xen hypervisor binary
>> -* xen_linux::                   Load dom0 kernel for xen hypervisor
>> -* xen_initrd::                  Load dom0 initrd for dom0 kernel
>> -* xen_xsm::                     Load xen security module for xen
>> hypervisor
>> +* xen_module::                  Load xen modules for xen hypervisor
>>   @end menu
>>
>>
>> @@ -5141,30 +5139,19 @@ verbatim as the @dfn{kernel command-line}. Any
>> other binaries must be
>>   reloaded after using this command.
>>   @end deffn
>>
>> -@node xen_linux
>> -@subsection xen_linux
>> +@node xen_module
>> +@subsection xen_module
>>
>> -@deffn Command xen_linux file [arguments]
>> -Load a dom0 kernel image for xen hypervisor at the booting process of
>> xen.
>> +@deffn Command xen_module [--nounzip] file [arguments]
>> +Load a module for xen hypervisor at the booting process of xen.
>>   The rest of the line is passed verbatim as the module command line.
>> +Modules should be loaded in the following order:
>> +The 1st module: dom0 kernel image
>> +The 2nd module: dom0 ramdisk (optional, if the ramdisk is present, it
>> must
>> +always be the second module)
>> +If the XSM is present, it can be loaded at any time after the 1st module.
>
>
> I find the instruction confusing. You wrote that XSM can be loaded any time
> after the 1st module, but just before you wrote that ramdisk should always
> be the first one.
>
> What about:
> "Modules should be loaded in the following order:
>  - dom0 kernel image
>  - dom0 ramdisk if present
>  - XSM policy if present"

yes, Thanks for your suggestion, it's simpler and less confused.

will do.

>
> Regards,
>
> --
> Julien Grall



-- 
Best regards,

Fu Wei
Software Engineer
Red Hat Software (Beijing) Co.,Ltd.Shanghai Branch
Ph: +86 21 61221326(direct)
Ph: +86 186 2020 4684 (mobile)
Room 1512, Regus One Corporate Avenue,Level 15,
One Corporate Avenue,222 Hubin Road,Huangpu District,
Shanghai,China 200021

