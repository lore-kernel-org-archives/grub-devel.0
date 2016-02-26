Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZAKX-0000yv-2Y
	for mharc-grub-devel@gnu.org; Thu, 25 Feb 2016 23:48:41 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:50779)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZAKT-0000w7-Sm
	for grub-devel@gnu.org; Thu, 25 Feb 2016 23:48:38 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZAKS-0004n5-Qp
	for grub-devel@gnu.org; Thu, 25 Feb 2016 23:48:37 -0500
Received: from mail-ob0-x233.google.com ([2607:f8b0:4003:c01::233]:35351)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fu.wei@linaro.org>) id 1aZAKS-0004mp-J7
	for grub-devel@gnu.org; Thu, 25 Feb 2016 23:48:36 -0500
Received: by mail-ob0-x233.google.com with SMTP id dm2so68299366obb.2
	for <grub-devel@gnu.org>; Thu, 25 Feb 2016 20:48:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=linaro.org; s=google;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type:content-transfer-encoding;
	bh=QG7OIdb1wHUnsxA8HK3jUuFTWvxMEc5cWHmgWymJDsA=;
	b=R8TnrPFiOXkZ4NwTfhA5sAWOetCA62aNwbatXr4kO4TqV6QG1OrBMXvoaAp/h00A4p
	qpFp8SKJkTdpTEkwRcwZ2BOcY5raEWZag+ing3deW9wRzMIEnLa21Uy9etwZoPBPlf2b
	nqUIOXbXrdIHjsEMbISSxQA7BmLcpfC/k4q8o=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type
	:content-transfer-encoding;
	bh=QG7OIdb1wHUnsxA8HK3jUuFTWvxMEc5cWHmgWymJDsA=;
	b=WccaNQElKPhLwwWz4HXA7UObJlYrVZSmTfStMIjXudDoN7THlO78yRr9rJ9o42uj4l
	d2AkTjWpLGkchHQPltrBDf8aNjI4CKhYW/uLmXCLSmNTqLdanPd/qN9rrOEVh/z7nuaf
	f0e3JjmROvKV5P9MsiCgLtkp1XWbJ+9ic5n/BEh9K8wA26AwFn4ZKMVrHGhhOC+Mh8oC
	Ek06uZMHJsQJY3kdhaYMJ7OxEGejBT38/9awSzz7ndb8TZn8UQTES0g+9VoCeovKsHHw
	aXgyHL85XVmrI8rjW4KdgVQ2wFPMIgualigtI/elmgGXAUsnnKVITBAG9HcrzrI6/rL8
	UzjA==
X-Gm-Message-State: AG10YOT34ioE+GrxhI5BsMnvRJI6qdqbrSDT99u6HVRRCstkfaSmcm41bMRxbjJ6FH/UbQhzCJA7bf1xhyfD0M4B
MIME-Version: 1.0
X-Received: by 10.182.81.9 with SMTP id v9mr39565806obx.44.1456462115756; Thu,
	25 Feb 2016 20:48:35 -0800 (PST)
Received: by 10.202.71.3 with HTTP; Thu, 25 Feb 2016 20:48:35 -0800 (PST)
In-Reply-To: <56CF3B24.6030605@gmail.com>
References: <1456382355-24614-2-git-send-email-fu.wei@linaro.org>
	<1456382355-24614-5-git-send-email-fu.wei@linaro.org>
	<56CF3B24.6030605@gmail.com>
Date: Fri, 26 Feb 2016 12:48:35 +0800
Message-ID: <CADyBb7vaTc5dLvEsHi9-iK7mFRnKg5HL4YvdUzPp-ozXeFSXYA@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] arm64: update the introduction of xen boot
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
X-List-Received-Date: Fri, 26 Feb 2016 04:48:38 -0000

Hi Andrei

On 26 February 2016 at 01:34, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> 25.02.2016 09:39, fu.wei@linaro.org =D0=BF=D0=B8=D1=88=D0=B5=D1=82:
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
>>  docs/grub.texi | 32 +++++++++-----------------------
>>  1 file changed, 9 insertions(+), 23 deletions(-)
>>
>> diff --git a/docs/grub.texi b/docs/grub.texi
>> index 82f6fa4..0f99c50 100644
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
>> @@ -5141,30 +5139,18 @@ verbatim as the @dfn{kernel command-line}. Any o=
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
>> +Each module will be identified by the order in which the modules are ad=
ded.
>> +The 1st module: dom0 kernel image
>> +The 2nd module: dom0 ramdisk
>> +All subsequent modules: UNKNOW
>>  @end deffn
>>
>
> Hmm ... from previous discussion I gathered that Xen can detect module
> type. What if there is no initrd for dom0? How can subsequent modules be

Now , Xen detect module type by the order. (at least on ARM64).
I think i386 is using Multiboot(2) protocol, so maybe this order is
nothing to do with i386.

so maybe we can say:
-----------------------------
On ARM64, each module will be identified by the order in which the
modules are added.
The 1st module: dom0 kernel image
The 2nd module: dom0 ramdisk (optional)
All subsequent modules: UNKNOWN

On i386,  the modules will be identified by Multiboot(2) protocol.
-----------------------------

Is that better?  please correct me if I miss something.

> loaded then?
>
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

