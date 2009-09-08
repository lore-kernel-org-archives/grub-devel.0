Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkrkJ-0000I3-DS
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2009 23:51:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkrkG-0000GL-Th
	for grub-devel@gnu.org; Mon, 07 Sep 2009 23:51:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkrkB-0000Dz-DN
	for grub-devel@gnu.org; Mon, 07 Sep 2009 23:51:51 -0400
Received: from [199.232.76.173] (port=37343 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkrkB-0000Dn-8C
	for grub-devel@gnu.org; Mon, 07 Sep 2009 23:51:47 -0400
Received: from mail-px0-f180.google.com ([209.85.216.180]:38283)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1MkrkA-0004q5-S1
	for grub-devel@gnu.org; Mon, 07 Sep 2009 23:51:47 -0400
Received: by pxi10 with SMTP id 10so2765816pxi.24
	for <grub-devel@gnu.org>; Mon, 07 Sep 2009 20:51:45 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=7jYikqSvpsw3GEq+BB+YbNGDURgYuRAqXeLoG63FtyY=;
	b=TxXrfJ/pAOR3gxXhNHFk2pBP5jkg5aj4b6byMRwtdEj/UT2dZPU7yDWWX0h2A7S5UD
	211RgpqZzHQh9drD7sFMH51POyRc0DvHa1qgefndt+ypuRGK9Ad+SqsB+32N3ksVeogQ
	3EDFhbdhCkbTDeIFZX9B3/ZPeoZaeP9brW610=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=CZBP9U22OE47c8EEVFn9xBGTIccWG9neuvY049qz8+dLI3PbMNwEsYDtXc7UAmUKQP
	d8of7y1RU/r50VQBHjXJCZzj3gsglFIBeGTuV8JvaH15cGomy+gvEDC7VM0DzMMSG+uy
	BjNFE+2e6il1PlPqmuaqieWq0UlQeJ3tqA9C8=
MIME-Version: 1.0
Received: by 10.141.12.11 with SMTP id p11mr3407448rvi.14.1252381905235; Mon, 
	07 Sep 2009 20:51:45 -0700 (PDT)
In-Reply-To: <a5d587fb0909071210pe9a147ck36719fe5a6a45c17@mail.gmail.com>
References: <20090907093030.GL13423@riva.ucam.org>
	<d7ead6de0909071049pb769bedva31e3a38219f07ae@mail.gmail.com>
	<a5d587fb0909071210pe9a147ck36719fe5a6a45c17@mail.gmail.com>
Date: Tue, 8 Sep 2009 11:51:45 +0800
Message-ID: <ca0f59980909072051v68def161teefe8e5aa5e07088@mail.gmail.com>
From: Bean <bean123ch@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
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
X-List-Received-Date: Tue, 08 Sep 2009 03:51:53 -0000

On Tue, Sep 8, 2009 at 3:10 AM, Michal Suchanek<hramrach@centrum.cz> wrote:
> 2009/9/7 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>> On Mon, Sep 7, 2009 at 11:30 AM, Colin Watson<cjwatson@ubuntu.com> wrote:
>>> os-prober mounts filesystems using Linux's filesystem drivers. This of
>>> course means that we have to go to special lengths to avoid replaying
>>> journals (we don't yet, but we should), we have to load huge piles of
>>> filesystem modules, etc.
>>>
>>> Today's crazy idea was to implement a FUSE wrapper for grub-fstest,
>>> thereby providing a read-only filesystem mount using GRUB's filesystem
>>> drivers. There would be lots of things you probably wouldn't be able to
>>> do this way, but it would be enough to support os-prober (which could of
>>> course only use this optionally, but even so).
>>>
>>> I can't decide whether or not this is a terrible idea, so I'm sending
>>> mail in case somebody thinks it's a good idea and wants to run with it.
>>> :-)
>>>
>> Actually I had this idea before but haven't had any time to implement
>> or think more about it. This would be useful for massive multi-OS
>> environment since fuse is available on many platforms but many of FS
>> drivers aren't. Implementing fuse wrapper for grub fs drivers is
>> useful. However I'm not sure if it should go to main repository - this
>> project isn't really about booting. I think that it's useful but
>> should be a separate "spin-off" project
>
> Since we want grub use this module and at this point in time the FUSE
> interface is more stable than grub interfaces I think it would be more
> natural to start developing this kind of module with GRUB unless there
> are some license issues. After all, grub includes other tools that are
> meant for running outside of GRUB. The question remains who (if
> anybody at all) writes the wrapper.

Hi,

I can check this out on my spare time, but for now, new menu interface
has higher priority on my todo list.

-- 
Bean

gitgrub home: http://github.com/grub/grub/
my fork page: http://github.com/bean123/grub/


