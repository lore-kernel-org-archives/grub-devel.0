Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZiuY-0002Qu-HM
	for mharc-grub-devel@gnu.org; Sat, 27 Feb 2016 12:44:10 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45787)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZiuW-0002Nm-B2
	for grub-devel@gnu.org; Sat, 27 Feb 2016 12:44:09 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZiuV-0005Kk-6e
	for grub-devel@gnu.org; Sat, 27 Feb 2016 12:44:08 -0500
Received: from mail-ob0-x236.google.com ([2607:f8b0:4003:c01::236]:33819)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZiuV-0005Kg-0k
	for grub-devel@gnu.org; Sat, 27 Feb 2016 12:44:07 -0500
Received: by mail-ob0-x236.google.com with SMTP id ts10so103632420obc.1
	for <grub-devel@gnu.org>; Sat, 27 Feb 2016 09:44:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-transfer-encoding;
	bh=jv62YUduGWN+eC5JLyFq3cUSDydgqoZg2OaQQ84/LOM=;
	b=JvO1AVP4RkUZ2Day+FpiqkGFPOd/c/4i7VUdXfRq0YkNIkaRVdfLoPZFfeENCBFokS
	No1+5MLcInIQ1Lph7DkR5KPBG8zqqSdTZ01dvI3WaPF8IWl0td9ayfvqfwVahBRQYbAP
	mI5mu51V/tFun1pq2IoR2ytMiHfhwLc4Ktq2A=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-transfer-encoding;
	bh=jv62YUduGWN+eC5JLyFq3cUSDydgqoZg2OaQQ84/LOM=;
	b=ElhbeHz1vv99Ajg7Vae1ldmb8eF3RX6u5G60XWvQTgjacScDEcHXsqsGpKjcjt9mSe
	P2xHa5hRttdGXg7KcjIVl0dnUQwDOpoYkTzZD/cCjUMOZympRU09yRQJ43nNcHbcRAm6
	P5D/JlizQh/rQkYbFq6JpBvvqyOKGa6rqEnl2609pEPGpTN1J9Dm22WmrbV934a28Xef
	mkdYK5ZCQttCPnHd1o48Kdf9hhZgumMyHPigV3a3Ny4SFFmgz67aLX7mHuuTTQOdCxn+
	e80J3SGqlTS3mjheaSCERrC/T1Hgcz8P/D3dH01E6c1qNRsq+eNt5CKN4ElRgrPAu10r
	qMnA==
X-Gm-Message-State: AD7BkJIAtJhVTsL8XFOI+dxeAcWa1dAk57gV0qDk8WF4m9ghfiFyo23MZJUucOBHSp5DkyY4gm1XTmeYVA9tuRf6
MIME-Version: 1.0
X-Received: by 10.182.81.9 with SMTP id v9mr5699944obx.44.1456595046229; Sat,
	27 Feb 2016 09:44:06 -0800 (PST)
Received: by 10.202.71.3 with HTTP; Sat, 27 Feb 2016 09:44:06 -0800 (PST)
In-Reply-To: <56D1DC36.1020603@gmail.com>
References: <1456485211-32695-1-git-send-email-fu.wei@linaro.org>
	<1456485211-32695-5-git-send-email-fu.wei@linaro.org>
	<56D1DC36.1020603@gmail.com>
Date: Sun, 28 Feb 2016 01:44:06 +0800
Message-ID: <CADyBb7twhey+DdauyMbZS8LieeB8WjdbU=G94zMi8Hc_yjuEUg@mail.gmail.com>
Subject: Re: [PATCH v3 4/4] arm64: update the introduction of xen boot
	commands in docs/grub.texi
From: Fu Wei <fu.wei@linaro.org>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4003:c01::236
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
X-List-Received-Date: Sat, 27 Feb 2016 17:44:09 -0000

Hi Andrei

On 28 February 2016 at 01:26, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 26.02.2016 14:13, fu.wei@linaro.org =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
>> From: Fu Wei <fu.wei@linaro.org>
>>
>> delete: xen_linux, xen_initrd, xen_xsm
>> add: xen_module
>>
>> This update bases on
>>     commit 0edd750e50698854068358ea53528100a9192902
>>     Author: Vladimir Serbinenko <phcoder@gmail.com>
>>     Date:   Fri Jan 22 10:18:47 2016 +0100
>>
>>         xen_boot: Remove obsolete module type distinctions.
>>
>> Signed-off-by: Fu Wei <fu.wei@linaro.org>
>> ---
>>  docs/grub.texi | 33 ++++++++++-----------------------
>>  1 file changed, 10 insertions(+), 23 deletions(-)
>>
>> diff --git a/docs/grub.texi b/docs/grub.texi
>> index 82f6fa4..3fbdd99 100644
>> --- a/docs/grub.texi
>> +++ b/docs/grub.texi
>> @@ -3861,9 +3861,7 @@ you forget a command, you can run the command @com=
mand{help}
>>  * videoinfo::                   List available video modes
>>  @comment * xen_*::              Xen boot commands
>>  * xen_hypervisor::              Load xen hypervisor binary
>> -* xen_linux::                   Load dom0 kernel for xen hypervisor
>> -* xen_initrd::                  Load dom0 initrd for dom0 kernel
>> -* xen_xsm::                     Load xen security module for xen hyperv=
isor
>> +* xen_module::                  Load xen modules for xen hypervisor
>>  @end menu
>>
>>
>> @@ -5141,30 +5139,19 @@ verbatim as the @dfn{kernel command-line}. Any o=
ther binaries must be
>>  reloaded after using this command.
>>  @end deffn
>>
>> -@node xen_linux
>> -@subsection xen_linux
>> +@node xen_module
>> +@subsection xen_module
>>
>> -@deffn Command xen_linux file [arguments]
>> -Load a dom0 kernel image for xen hypervisor at the booting process of x=
en.
>> +@deffn Command xen_module [--nounzip] file [arguments]
>> +Load a module for xen hypervisor at the booting process of xen.
>>  The rest of the line is passed verbatim as the module command line.
>
> =3D=3D
>> +On i386,  the modules will be identified by Multiboot(2) protocol.
>> +On arm64, each module will be identified by the order in which the
>> +modules are added.
>
> I think it is better to skip it entirely. It is not really correct -
> neither multiboot protocol provides any module identification (Xen
> probes module types), nor is i386 using multiboot2, nor can all modules
> be probed, so order still matters. To avoid confusion I'd simply
> replaced the above three lines with
>
> Modules should be loaded in the following order:
>
>> +The 1st module: dom0 kernel image
>> +The 2nd module: dom0 ramdisk (optional)
>
> This covers both supported platforms without going into too deep
> details; if you and Vladimir are OK, I'll commit with this change.

Thank you very much!
Sorry I am not familiar with xen on i386, so maybe I misunderstand this.
So please commit with your change, Thanks for your correction :-)


>
>>  @end deffn
>>
>> -@node xen_initrd
>> -@subsection xen_initrd
>> -
>> -@deffn Command xen_initrd file
>> -Load a initrd image for dom0 kernel at the booting process of xen.
>> -@end deffn
>> -
>> -@node xen_xsm
>> -@subsection xen_xsm
>> -
>> -@deffn Command xen_xsm file
>> -Load a xen security module for xen hypervisor at the booting process of=
 xen.
>> -See @uref{http://wiki.xen.org/wiki/XSM} for more detail.
>> -@end deffn
>> -
>> -
>>  @node Networking commands
>>  @section The list of networking commands
>>
>>
>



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

