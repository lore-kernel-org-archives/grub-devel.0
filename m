Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZFz4-0000Do-6Q
	for mharc-grub-devel@gnu.org; Fri, 26 Feb 2016 05:50:54 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:53185)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZFz2-00008r-0b
	for grub-devel@gnu.org; Fri, 26 Feb 2016 05:50:53 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZFz0-0001wS-T6
	for grub-devel@gnu.org; Fri, 26 Feb 2016 05:50:51 -0500
Received: from mail-io0-x233.google.com ([2607:f8b0:4001:c06::233]:34882)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZFz0-0001wM-Oz
	for grub-devel@gnu.org; Fri, 26 Feb 2016 05:50:50 -0500
Received: by mail-io0-x233.google.com with SMTP id g203so118253198iof.2
	for <grub-devel@gnu.org>; Fri, 26 Feb 2016 02:50:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-transfer-encoding;
	bh=Kz17h4+knQInNHDN2CeqYFFpYtZsWs4ybB6pv9SlgEI=;
	b=yy0Ojvpuf94PcBDgVA3dBHh8I+y4RT0yaNSGidbRNJQlMkW5zPUuZMvNGdul3XyG+l
	yD2B6sLoqzPUmFeZB+Vq34r7xu4/eMvLoKarriT7g2uIcO/Wp3Xag8jZTYL0SMDtZwlF
	AVH9vuttvJTReGcYmXZL8evDUZk8I42jLqsplzkGcLBb/4McrGq9LCWEidsPl3N86k7N
	PcIoPKPlT8NV/tBG5iTxM/eHNyjv3uq8+5Wp6lrlhEJwA+wyZDZgTb12say5q2FDLbnC
	+J1PAixg3MCKxvY2cRBNrcdGgMypfiKKpKMxzD0Pz1fqztYRXR53/AhmydkrkG5RIcZE
	kXrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-transfer-encoding;
	bh=Kz17h4+knQInNHDN2CeqYFFpYtZsWs4ybB6pv9SlgEI=;
	b=BZeGq7wKDm3NholgB5VK0KnIJxwJTp85g+4owAkI9d71KbGyuugJ4gns+F0kYm+jC4
	MK/t9xMYzupl8qwy+IUWqVQpcAMGfYaUBG4nntsxDkBtPkwpCOFo1gvyNCSw0Wdnn7xu
	T3ST/g6F0z5cZoKKW+gR+wvLxrE6aWqnMHlNEzxEcc55DsgPJGOGc+GHsMYx9jgbxi4s
	mzhGIX2YmuKdtoD8EEpJFHqlTILvJ5iAweQ5vvgwp7cl7BUR8wctjX2l94o1S8Mfh1BW
	CX4n4kTl9Vtkm/gMJ6GpI9jcemfaBB+z3SlIQEVoMpfLNWPk6IdJ4MqOV7shJn6E3vYc
	FDMg==
X-Gm-Message-State: AG10YOSTe1F2q0Tu9kiFnYlGZ7peSA+pUKtqZ5g3VIX8LlolYf+k3ZMtvPvWO787Id2wHfnShndCQLpaeCARFg==
MIME-Version: 1.0
X-Received: by 10.107.157.70 with SMTP id g67mr6991016ioe.38.1456483850205;
	Fri, 26 Feb 2016 02:50:50 -0800 (PST)
Received: by 10.107.141.71 with HTTP; Fri, 26 Feb 2016 02:50:50 -0800 (PST)
In-Reply-To: <CADyBb7sETqYE5xztcRHie_dpbQJGJHb95fRNvoM9DiZ214M6Ew@mail.gmail.com>
References: <1456382355-24614-2-git-send-email-fu.wei@linaro.org>
	<1456382355-24614-5-git-send-email-fu.wei@linaro.org>
	<56CF3B24.6030605@gmail.com>
	<CADyBb7vaTc5dLvEsHi9-iK7mFRnKg5HL4YvdUzPp-ozXeFSXYA@mail.gmail.com>
	<B746781A-CAF2-44EA-A4FC-6EA962AD3172@gmail.com>
	<CADyBb7sETqYE5xztcRHie_dpbQJGJHb95fRNvoM9DiZ214M6Ew@mail.gmail.com>
Date: Fri, 26 Feb 2016 13:50:50 +0300
Message-ID: <CAA91j0VgEP+gp53AUP9ypUArAbF4BogwUEBFHWPC6JpjG-y72w@mail.gmail.com>
Subject: Re: [PATCH v2 4/4] arm64: update the introduction of xen boot
	commands in docs/grub.texi
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: Fu Wei <fu.wei@linaro.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2607:f8b0:4001:c06::233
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
X-List-Received-Date: Fri, 26 Feb 2016 10:50:53 -0000

On Fri, Feb 26, 2016 at 8:59 AM, Fu Wei <fu.wei@linaro.org> wrote:
>>>>> +@subsection xen_module
>>>>>
>>>>> -@deffn Command xen_linux file [arguments]
>>>>> -Load a dom0 kernel image for xen hypervisor at the booting process o=
f xen.
>>>>> +@deffn Command xen_module [--nounzip] file [arguments]
>>>>> +Load a module for xen hypervisor at the booting process of xen.
>>>>> The rest of the line is passed verbatim as the module command line.
>>>>> +Each module will be identified by the order in which the modules are=
 added.
>>>>> +The 1st module: dom0 kernel image
>>>>> +The 2nd module: dom0 ramdisk
>>>>> +All subsequent modules: UNKNOW
>>>>> @end deffn
>>>>
>>>> Hmm ... from previous discussion I gathered that Xen can detect module
>>>> type. What if there is no initrd for dom0? How can subsequent modules =
be
>>>
>>> Now , Xen detect module type by the order. (at least on ARM64).
>>> I think i386 is using Multiboot(2) protocol, so maybe this order is
>>> nothing to do with i386.
>>>
>>
>> Then we have obvious problem with your XSM patch (http://savannah.gnu.or=
g/bugs/?43420) - XSM may land as the first module. That's actually somethin=
g to solve on Xen side I think. It's just that so far we had just kernel an=
d initrd, so that was non issue.
>
> Oh, did you mean Wei Liu's patch?
>
> I guess XSM may land as the third module (or the module after linux
> kernel, if you don't have initrd)
>
> Yes, agree. (That's actually something to solve on Xen side)
>
> I guess xen can get xsm from a special initrd. so for now there is not
> big problem on xsm.
>
> Please correct me if I misunderstand something. :-)
>
> Thanks!
>
> Back to this patch, is that OK for you, or any suggestion?  Thanks !
>

Yes, as this is dedicated Xen loader we should document this mandatory
order - first module must be kernel image, second module must be
initrd. I do not think we need to mention possibility to load more
than two modules until there is clear understanding how it can be done
without initrd.

