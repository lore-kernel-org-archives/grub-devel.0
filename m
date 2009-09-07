Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mkjbj-0007o9-Ou
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2009 15:10:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mkjbh-0007mJ-DZ
	for grub-devel@gnu.org; Mon, 07 Sep 2009 15:10:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mkjbf-0007lf-Ra
	for grub-devel@gnu.org; Mon, 07 Sep 2009 15:10:29 -0400
Received: from [199.232.76.173] (port=38901 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mkjbf-0007lZ-HY
	for grub-devel@gnu.org; Mon, 07 Sep 2009 15:10:27 -0400
Received: from fg-out-1718.google.com ([72.14.220.155]:9606)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1Mkjbf-00037d-5q
	for grub-devel@gnu.org; Mon, 07 Sep 2009 15:10:27 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1546252fge.12
	for <grub-devel@gnu.org>; Mon, 07 Sep 2009 12:10:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to:cc
	:content-type; bh=/wOvsZAWrF9Ro3c+Jb7I4vzxE5E1F7s6ydNGPxQahY4=;
	b=DGS7bGEvTEHRGVbfbtHUVMB/OkPhZa4sRM0t5McBmEFmQZg07iA7L9iPyptKXBG7BH
	sUDgQ9nBPLNUrtgfjaKNJ6mAXDYH2UGN39pskc9CDlYwCGC3E1MOLL+TAIwfj7cpoAPp
	KaH7Jle5SpK+/a8wDsgGit0Ggofs6luj0CMPY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:cc:content-type;
	b=cBI+HyA6FwjYyedvzEx17R5Ofq2h2VkiEH52cYH0OgqnBtn/TgOoQuBQkBzFNejlv3
	ZLaoVvL5tqQJ5nqGMQ9iwiDU43Z8GGz4Ja8WoJ11A60WW69j3P/M5hzjjoCQltWh2Opc
	dwQaBPq99K8MEhpusO1D1gFWZtlOKHgLGRx3M=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.247.18 with SMTP id u18mr7823112fgh.43.1252350626326; Mon, 
	07 Sep 2009 12:10:26 -0700 (PDT)
In-Reply-To: <d7ead6de0909071049pb769bedva31e3a38219f07ae@mail.gmail.com>
References: <20090907093030.GL13423@riva.ucam.org>
	<d7ead6de0909071049pb769bedva31e3a38219f07ae@mail.gmail.com>
Date: Mon, 7 Sep 2009 21:10:26 +0200
X-Google-Sender-Auth: ca47c698450c0000
Message-ID: <a5d587fb0909071210pe9a147ck36719fe5a6a45c17@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: debian-boot@lists.debian.org
Subject: Re: Mad idea: grub-fuse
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
X-List-Received-Date: Mon, 07 Sep 2009 19:10:30 -0000

2009/9/7 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> On Mon, Sep 7, 2009 at 11:30 AM, Colin Watson<cjwatson@ubuntu.com> wrote:
>> os-prober mounts filesystems using Linux's filesystem drivers. This of
>> course means that we have to go to special lengths to avoid replaying
>> journals (we don't yet, but we should), we have to load huge piles of
>> filesystem modules, etc.
>>
>> Today's crazy idea was to implement a FUSE wrapper for grub-fstest,
>> thereby providing a read-only filesystem mount using GRUB's filesystem
>> drivers. There would be lots of things you probably wouldn't be able to
>> do this way, but it would be enough to support os-prober (which could of
>> course only use this optionally, but even so).
>>
>> I can't decide whether or not this is a terrible idea, so I'm sending
>> mail in case somebody thinks it's a good idea and wants to run with it.
>> :-)
>>
> Actually I had this idea before but haven't had any time to implement
> or think more about it. This would be useful for massive multi-OS
> environment since fuse is available on many platforms but many of FS
> drivers aren't. Implementing fuse wrapper for grub fs drivers is
> useful. However I'm not sure if it should go to main repository - this
> project isn't really about booting. I think that it's useful but
> should be a separate "spin-off" project

Since we want grub use this module and at this point in time the FUSE
interface is more stable than grub interfaces I think it would be more
natural to start developing this kind of module with GRUB unless there
are some license issues. After all, grub includes other tools that are
meant for running outside of GRUB. The question remains who (if
anybody at all) writes the wrapper.

Thanks

Michal


