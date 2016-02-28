Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1aZtcy-0007JX-PB
	for mharc-grub-devel@gnu.org; Sun, 28 Feb 2016 00:10:44 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:46418)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZtcw-0007IY-4K
	for grub-devel@gnu.org; Sun, 28 Feb 2016 00:10:43 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZtcs-0005u9-3o
	for grub-devel@gnu.org; Sun, 28 Feb 2016 00:10:42 -0500
Received: from mail-lb0-x236.google.com ([2a00:1450:4010:c04::236]:33162)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1aZtcr-0005u3-Iv
	for grub-devel@gnu.org; Sun, 28 Feb 2016 00:10:37 -0500
Received: by mail-lb0-x236.google.com with SMTP id ep2so32652970lbb.0
	for <grub-devel@gnu.org>; Sat, 27 Feb 2016 21:10:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=subject:to:references:cc:from:message-id:date:user-agent
	:mime-version:in-reply-to:content-transfer-encoding;
	bh=hb92FS6nUvZ6BM9iP63jfgywBB3esKFlkpvJbMlBbNw=;
	b=Wh+kDNCPoNDEcnDEz14Wd3fhG2kQbsHPcQVDXwtL4XET8/FjQ8rkYnJxyBmCrVvMIa
	ZciZQpbP8i/XuUOk25iEC6fZWj9xQ1/dCeHuQjwI7o5aPoby/ATIbysFwtimb0AuyTHD
	GiMk2g7a2Ee4Iy2zeNZORLkYcuvt/FAS02cxR1Vl3ST/S4Xg2Bdq1nU2Rx34xU2oq+uq
	LjPMCuEGXmjYhYh4WBOKkEJTAclqtXOx8Sj8LbGxWR1IuX2aHa0m7lUr46s5JE5ZNQyr
	3V+oDvO5cQgEfFIpCB9nwcWaIRnvD/FCGXy9HBCxAVqHDSfYHZTM6f2BeL/C9eL9/gVJ
	3gLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:subject:to:references:cc:from:message-id:date
	:user-agent:mime-version:in-reply-to:content-transfer-encoding;
	bh=hb92FS6nUvZ6BM9iP63jfgywBB3esKFlkpvJbMlBbNw=;
	b=XEmwaz76Vh6zb9hWhworf7QKsZGDFnOV4bysPQLzvA7kjfmi3+JDG7DzIrd6D940lk
	T59GzfCevwu1MQQsUDryQCn0fcs2MeNpbfPBsN0/azGFUMfcO0eOivb/1663RCwaEYyA
	YMhYPE+Vs/i+ckoDF3mJhafXp+2yMPH5lWL2xAG5/6hVTA/MDGsTueIfb+SvcY7ETR5C
	v9T8l5fueq1vJJdhrC72KACOLAGjyXv71XgVX0dkyu+Csopfum5AxFED6CUZWhTtX4UQ
	1zJ0/2v59WQY5kE5gYUmCTY+fjvPDilXKLORB7cluQzEVcu2+vLX+mx7dE3DmHvN9zL+
	RCIA==
X-Gm-Message-State: AD7BkJJeXYm4EPR/ms1ukpzOZ7tIob07UGmeMZzI5bgQioJVZJxgzp01KLpjPzO/HYrMjg==
X-Received: by 10.112.205.69 with SMTP id le5mr3183616lbc.62.1456636236286;
	Sat, 27 Feb 2016 21:10:36 -0800 (PST)
Received: from [192.168.1.41] (ppp109-252-76-159.pppoe.spdop.ru.
	[109.252.76.159])
	by smtp.gmail.com with ESMTPSA id h75sm2943060lfi.2.2016.02.27.21.10.33
	(version=TLSv1/SSLv3 cipher=OTHER);
	Sat, 27 Feb 2016 21:10:35 -0800 (PST)
Subject: Re: [PATCH v2 4/4] arm64: update the introduction of xen boot
	commands in docs/grub.texi
To: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>,
	The development of GNU GRUB <grub-devel@gnu.org>
References: <1456382355-24614-2-git-send-email-fu.wei@linaro.org>
	<1456382355-24614-5-git-send-email-fu.wei@linaro.org>
	<56CF3B24.6030605@gmail.com>
	<CADyBb7vaTc5dLvEsHi9-iK7mFRnKg5HL4YvdUzPp-ozXeFSXYA@mail.gmail.com>
	<B746781A-CAF2-44EA-A4FC-6EA962AD3172@gmail.com>
	<CADyBb7sETqYE5xztcRHie_dpbQJGJHb95fRNvoM9DiZ214M6Ew@mail.gmail.com>
	<CAA91j0VgEP+gp53AUP9ypUArAbF4BogwUEBFHWPC6JpjG-y72w@mail.gmail.com>
	<CADyBb7tcxoPuS7oRo5KFYewQQ04pmV=cBkNPZs-9fqV3h8F7=w@mail.gmail.com>
	<20160227203341.GM31035@char.us.oracle.com>
From: Andrei Borzenkov <arvidjaar@gmail.com>
Message-ID: <56D28149.30907@gmail.com>
Date: Sun, 28 Feb 2016 08:10:33 +0300
User-Agent: Mozilla/5.0 (X11; Linux x86_64; rv:38.0) Gecko/20100101
	Thunderbird/38.5.1
MIME-Version: 1.0
In-Reply-To: <20160227203341.GM31035@char.us.oracle.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
X-Received-From: 2a00:1450:4010:c04::236
Cc: "xen-devel@lists.xensource.com" <xen-devel@lists.xensource.com>,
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
X-List-Received-Date: Sun, 28 Feb 2016 05:10:43 -0000

27.02.2016 23:33, Konrad Rzeszutek Wilk пишет:
> On Fri, Feb 26, 2016 at 07:15:52PM +0800, Fu Wei wrote:
>> Hi Andrei,
>>
>> On 26 February 2016 at 18:50, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
>>> On Fri, Feb 26, 2016 at 8:59 AM, Fu Wei <fu.wei@linaro.org> wrote:
>>>>>>>> +@subsection xen_module
>>>>>>>>
>>>>>>>> -@deffn Command xen_linux file [arguments]
>>>>>>>> -Load a dom0 kernel image for xen hypervisor at the booting process of xen.
>>>>>>>> +@deffn Command xen_module [--nounzip] file [arguments]
>>>>>>>> +Load a module for xen hypervisor at the booting process of xen.
>>>>>>>> The rest of the line is passed verbatim as the module command line.
>>>>>>>> +Each module will be identified by the order in which the modules are added.
>>>>>>>> +The 1st module: dom0 kernel image
>>>>>>>> +The 2nd module: dom0 ramdisk
>>>>>>>> +All subsequent modules: UNKNOW
>>>>>>>> @end deffn
>>>>>>>
>>>>>>> Hmm ... from previous discussion I gathered that Xen can detect module
>>>>>>> type. What if there is no initrd for dom0? How can subsequent modules be
>>>>>>
>>>>>> Now , Xen detect module type by the order. (at least on ARM64).
>>>>>> I think i386 is using Multiboot(2) protocol, so maybe this order is
>>>>>> nothing to do with i386.
>>>>>>
>>>>>
>>>>> Then we have obvious problem with your XSM patch (http://savannah.gnu.org/bugs/?43420) - XSM may land as the first module. That's actually something to solve on Xen side I think. It's just that so far we had just kernel and initrd, so that was non issue.
>>>>
>>>> Oh, did you mean Wei Liu's patch?
>>>>
>>>> I guess XSM may land as the third module (or the module after linux
>>>> kernel, if you don't have initrd)
>>>>
>>>> Yes, agree. (That's actually something to solve on Xen side)
>>>>
>>>> I guess xen can get xsm from a special initrd. so for now there is not
>>>> big problem on xsm.
>>>>
>>>> Please correct me if I misunderstand something. :-)
>>>>
>>>> Thanks!
>>>>
>>>> Back to this patch, is that OK for you, or any suggestion?  Thanks !
>>>>
>>>
>>> Yes, as this is dedicated Xen loader we should document this mandatory
>>> order - first module must be kernel image, second module must be
>>> initrd. I do not think we need to mention possibility to load more
>>> than two modules until there is clear understanding how it can be done
>>> without initrd.
>>
>> Great thanks for your review, I have updated and sent the v3 patchset,
>> Hope I understood your suggestion correctly, Please check.  :-)
> 
> What if the initrd is catted to the kernel image (which you can
> do on x86)? And then the 1st module is your XSM?
> 

On x86 Xen can detect microcode and xsm modules; the first unknown
module after that is assumed to be initrd (dom0 kernel always must be
the very first module provided).

On arm there is no detection - module type is taken from FDT; if no
module type is provided, the first unknown module is assumed to be
kernel, the second - initrd.

See also http://lists.gnu.org/archive/html/grub-devel/2016-02/msg00333.html

> Is this .. order dependency written somewhere in a document? In the
> Xen code-base that is?
> 


