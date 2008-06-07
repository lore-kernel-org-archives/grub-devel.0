Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K4q7l-0006pn-6L
	for mharc-grub-devel@gnu.org; Sat, 07 Jun 2008 00:33:53 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K4q7k-0006pi-7a
	for grub-devel@gnu.org; Sat, 07 Jun 2008 00:33:52 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K4q7i-0006pV-0S
	for grub-devel@gnu.org; Sat, 07 Jun 2008 00:33:51 -0400
Received: from [199.232.76.173] (port=44374 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K4q7h-0006pS-RA
	for grub-devel@gnu.org; Sat, 07 Jun 2008 00:33:49 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:24440)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K4q7h-0003XF-5d
	for grub-devel@gnu.org; Sat, 07 Jun 2008 00:33:49 -0400
Received: by ti-out-0910.google.com with SMTP id u5so398267tia.10
	for <grub-devel@gnu.org>; Fri, 06 Jun 2008 21:33:47 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=OMRIorFFbBzq/yT0/Dm2UreDHCOsnEUAe7CKKwLzN9I=;
	b=WDs4yjiqyLLvhFRo5XNuC8zUl1erXvWAjCak46oQ5f41GSQck/E2tjrVRQHvgTonnP
	SwEEW/qNKIIurmeQaj1wBFKrgrRAYjNgfyTDtwHRFtqE2lwquTRZc7AKSj1PqEU0kJgd
	chFMwUJFwWsXLxD9P1JZhfFFmcS5IX23wiK1M=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=bACn0Ieb+hT3K1CTSn9pg3J2WR4aUNCZfxtgo62qdm+/3gA9t8s/E73gZ2UTmiMPqD
	Eu+6PkZwlJE5yBcDnRfCf1IzZzCpDkGgL8uB9RUJDNs3MmvldI8rJjj8Q1GnXchuIcDp
	B8sAXwSP5XctgOvqI8O26RAAHfNs802y3UyOY=
Received: by 10.110.47.17 with SMTP id u17mr176383tiu.49.1212813227277;
	Fri, 06 Jun 2008 21:33:47 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Fri, 6 Jun 2008 21:33:47 -0700 (PDT)
Message-ID: <ca0f59980806062133g17fefa7atb8d4366547600871@mail.gmail.com>
Date: Sat, 7 Jun 2008 12:33:47 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080606220318.GA24039@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <ca0f59980805301327w7a5aa4c3n2b15777a15ef9032@mail.gmail.com>
	<ca0f59980805310354m4d40cd0rc0ea248cb13babb9@mail.gmail.com>
	<20080531113901.GA20946@thorin>
	<ca0f59980805310509r1c066583ra5c6e71c795e8f58@mail.gmail.com>
	<ca0f59980805310809p45b3b99fy5d4b6bd585287c83@mail.gmail.com>
	<20080603210925.GA10712@thorin>
	<ca0f59980806032049i6ae386c0p33d82f793626d147@mail.gmail.com>
	<20080606164300.GA14910@thorin>
	<ca0f59980806061022s336d0b90ie4a4643c3cb66dc0@mail.gmail.com>
	<20080606220318.GA24039@thorin>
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
X-List-Received-Date: Sat, 07 Jun 2008 04:33:52 -0000

On Sat, Jun 7, 2008 at 6:03 AM, Robert Millan <rmh@aybabtu.com> wrote:
> On Sat, Jun 07, 2008 at 01:22:23AM +0800, Bean wrote:
>> On Sat, Jun 7, 2008 at 12:43 AM, Robert Millan <rmh@aybabtu.com> wrote:
>> > Sorry for the delay; it was quite a bit of work as I got hit by a number of
>> > bugs here and there :-)
>> >
>> > Considering that the problem was quite similar to the "boot from LVM" issue
>> > we already knew about, I thought it'd be a good idea to start with that.
>> >
>> > Although not directly related, the patch at in "boot from LVM / RAID" mail I
>> > just sent would allow to easily boot via UUID as well.
>> >
>> > If we add a UUID-based disk driver (see "disk/fs_uuid.c" mail), then it's just
>> > a matter of increasing the grub_prefix size so that an UUID can fit in it, and
>> > adjusting the install scripts to do it.
>> >
>> > Here's a sample (untested) patch to illustrate it.
>>
>> I take a quick look at your patch, the method should work, but i
>> remember okuji oppose embedding device name in prefix, don't know how
>> he look at it now.
>
> Do you remember why?  (or where it was discussed)
>
> Anyway, CCing him.  Okuji, please say something! :-)

Hi,

I find the post:

http://lists.gnu.org/archive/html/grub-devel/2008-02/msg00542.html

-- 
Bean


