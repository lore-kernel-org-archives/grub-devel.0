Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MkcML-0002yy-3L
	for mharc-grub-devel@gnu.org; Mon, 07 Sep 2009 07:26:09 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MkcMI-0002xu-SU
	for grub-devel@gnu.org; Mon, 07 Sep 2009 07:26:06 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MkcMH-0002xC-FS
	for grub-devel@gnu.org; Mon, 07 Sep 2009 07:26:06 -0400
Received: from [199.232.76.173] (port=41767 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MkcMH-0002x6-AN
	for grub-devel@gnu.org; Mon, 07 Sep 2009 07:26:05 -0400
Received: from fg-out-1718.google.com ([72.14.220.157]:59907)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1MkcMG-0004Se-Ty
	for grub-devel@gnu.org; Mon, 07 Sep 2009 07:26:05 -0400
Received: by fg-out-1718.google.com with SMTP id 22so1453240fge.12
	for <grub-devel@gnu.org>; Mon, 07 Sep 2009 04:26:02 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type; bh=bfpMuH3Sn3fhdLIQV9UWguzEmvP3jOk1em78kgQwAsU=;
	b=mZsMi2h4pfz5ELt/4boqY7fYR83Bozba2gJ7tAsY2Hs4EXSl/KS/qs04NelkHz5Mbf
	5/RqZXGB7cjTH8mLPL4ibz+c2VEXrBIqwpduGWiE4RedEiW+wqye9JYEcxge5tNKntCJ
	a9nZSEvNfbF91CPxpSRpmNX42yCnaEadNZMDw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type;
	b=Lc2kUlKP+hBJion6D41QQn8IY7DiaJKw7kC165bSYcDjJN0/SkQ+pLf2f5rZXliaMb
	y7xOxppOEICNeuN5QFAumklY1vz771RCGKby6uH7HSCTk64qg/fvC96Deph2lS0YWcva
	OlmXZwxQ2fs1vGPn8CHlS4s3oY293vPnhFhMM=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.173.4 with SMTP id v4mr7749167fge.78.1252322762565; Mon, 07 
	Sep 2009 04:26:02 -0700 (PDT)
In-Reply-To: <20090907105125.GN13423@riva.ucam.org>
References: <20090907093030.GL13423@riva.ucam.org>
	<ca0f59980909070307h43bcdeaapedb8fbeef663120b@mail.gmail.com>
	<20090907101850.GM13423@riva.ucam.org>
	<ca0f59980909070339i3f311d5y759c9eb740e58b8c@mail.gmail.com>
	<20090907105125.GN13423@riva.ucam.org>
Date: Mon, 7 Sep 2009 13:26:02 +0200
X-Google-Sender-Auth: dd0b625735b4f538
Message-ID: <a5d587fb0909070426s40d5e958lff1a9d63c520a5f8@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>,
	debian-boot@lists.debian.org
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: 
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
X-List-Received-Date: Mon, 07 Sep 2009 11:26:07 -0000

2009/9/7 Colin Watson <cjwatson@ubuntu.com>:
> On Mon, Sep 07, 2009 at 06:39:13PM +0800, Bean wrote:
>> On Mon, Sep 7, 2009 at 6:18 PM, Colin Watson<cjwatson@ubuntu.com> wrote:

>> > The level of functionality provided by the existing filesystem modules
>> > would be quite sufficient.
>>
>> Oh I see, you mean the other way around, using the grub fs code to
>> implement a FUSE driver. But I don't see why not just modify os-prober
>> to work with grub-fstest, this is much simpler than writing a FUSE
>> wrapper.
>
> The changes to do that in os-prober would be sufficiently intrusive that
> they simply aren't going to happen (remember that os-prober needs to
> work without GRUB too). A FUSE wrapper would make it possible to just
> replace the mount step, which is much easier from the client side. (Yes,
> I know it's some work in GRUB, which is why this thread is labelled "Mad
> idea".)
>

This is actually quite useful. The support for BSD filesystems on
Linux is quite poor, and it's the same the other way around but both
implement FUSE.

With FUSE grub can find kernels on any filesystems from which it can
load them regardless of the limitations of the system on which
os-prober runs.

Thanks

Michal


