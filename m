Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4fe1-0001QH-Em
	for mharc-grub-devel@gnu.org; Fri, 06 Jun 2008 13:22:29 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4fdz-0001O0-SR
	for grub-devel@gnu.org; Fri, 06 Jun 2008 13:22:27 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4fdy-0001N8-Aw
	for grub-devel@gnu.org; Fri, 06 Jun 2008 13:22:27 -0400
Received: from [199.232.76.173] (port=40558 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4fdy-0001N4-6s
	for grub-devel@gnu.org; Fri, 06 Jun 2008 13:22:26 -0400
Received: from ti-out-0910.google.com ([209.85.142.189]:2549)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K4fdx-0006XT-Jc
	for grub-devel@gnu.org; Fri, 06 Jun 2008 13:22:26 -0400
Received: by ti-out-0910.google.com with SMTP id u5so366706tia.10
	for <grub-devel@gnu.org>; Fri, 06 Jun 2008 10:22:24 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=e8oTo+tld1N6Z4u+ty17MXWkJoEOqmFJmHVd780PYXg=;
	b=d9pHU5l4W0IQxSAwRa7F9xXIOYnJO79RlSRHa9Ira9IZ6raIvgvZPuLnxkgWVwiA0w
	BGfQM4bS2NYMQvLj3E8jkWp3Kn0nITqvLcLJ4V4LoqQTycnpaTgezsgY9FjB5NLVZ7RB
	aM8mMwRJSxVtHynqvV6Mb4sGg2wo8KLWODNC8=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=bBvpckVVnh9V4Kxh9PbQLJO/IgJpA7HpS/RH3xJyPMFK4sYECpTuOy9ipoyN5UmnRh
	RNrSJisPM3A8KnNDn2zKjb4TnEWe6KzRQShrhKzq2FMNog9g8uyutG4PfJA6JXSV8XHI
	l2MK6WJ6IVL5eavTbEJZd0/0P3lsBH69BdRFo=
Received: by 10.110.60.2 with SMTP id i2mr69289tia.0.1212772943964;
	Fri, 06 Jun 2008 10:22:23 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 6 Jun 2008 10:22:23 -0700 (PDT)
Message-ID: <ca0f59980806061022s336d0b90ie4a4643c3cb66dc0@mail.gmail.com>
Date: Sat, 7 Jun 2008 01:22:23 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080606164300.GA14910@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<20080531101042.GF6619@thorin>
	<ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
	<20080531113901.GA20946@thorin>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<ca0f59980805310809p45b3b99fy5d4b6bd585287c83@mail.gmail.com>
	<20080603210925.GA10712@thorin>
	<ca0f59980806032049i6ae386c0p33d82f793626d147@mail.gmail.com>
	<20080606164300.GA14910@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: UUID-based boot (Re: [PATCH] Environment block support for
	grub2)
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
X-List-Received-Date: Fri, 06 Jun 2008 17:22:28 -0000

On Sat, Jun 7, 2008 at 12:43 AM, Robert Millan <rmh@aybabtu.com> wrote:
> Sorry for the delay; it was quite a bit of work as I got hit by a number of
> bugs here and there :-)
>
> Considering that the problem was quite similar to the "boot from LVM" issue
> we already knew about, I thought it'd be a good idea to start with that.
>
> Although not directly related, the patch at in "boot from LVM / RAID" mail I
> just sent would allow to easily boot via UUID as well.
>
> If we add a UUID-based disk driver (see "disk/fs_uuid.c" mail), then it's just
> a matter of increasing the grub_prefix size so that an UUID can fit in it, and
> adjusting the install scripts to do it.
>
> Here's a sample (untested) patch to illustrate it.

I take a quick look at your patch, the method should work, but i
remember okuji oppose embedding device name in prefix, don't know how
he look at it now.

>
> Then for the Vista use case, I suppose the remaining questions are if NTFS
> supports UUIDs (or otherwise we have to ressort to labels?), and if we can
> extract filesystem metadata from Windows (if possible without requiring that
> a Cygwin installation is present).

ntfs has a 64-bit serial number, it's not quite the same as uuid, but
it can be used to identify the partition.

-- 
Bean


