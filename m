Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VYsHj-0002uy-98
	for mharc-grub-devel@gnu.org; Wed, 23 Oct 2013 02:51:15 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:48958)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VYsHg-0002uc-KE
	for grub-devel@gnu.org; Wed, 23 Oct 2013 02:51:13 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VYsHf-0004dc-Fn
	for grub-devel@gnu.org; Wed, 23 Oct 2013 02:51:12 -0400
Received: from mail-ie0-x229.google.com ([2607:f8b0:4001:c03::229]:37226)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <mchang.novell@gmail.com>) id 1VYsHf-0004dX-9O
	for grub-devel@gnu.org; Wed, 23 Oct 2013 02:51:11 -0400
Received: by mail-ie0-f169.google.com with SMTP id ar20so616319iec.14
	for <grub-devel@gnu.org>; Tue, 22 Oct 2013 23:51:10 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:sender:in-reply-to:references:date:message-id:subject
	:from:to:cc:content-type;
	bh=IUAQKCA03bY+ZJlnRCN7BzPs4W5LQEeNsPeAWf4eokg=;
	b=HyJa7ZerMiPlBjzZy2V7sPs8H5UM0AFsq34B5ZqcjgE8VIUc9GaODc/2Uyvy0muN+R
	Rp7/BubrHQi+GxoM6MwZiKi+/qXPyixJiR3WmR0i57zQNY1Knl26wmydSgH8OoJ7a2q5
	KWPcS5+aLqw4GIsZPMrkxbBjjH6njQV/TH4aUAg4cAVDoCcIpxiEiqauxajQmIzfT9cw
	uFVuv7l2LWouSihYWkk5PAjZaon/puSIWXgbBVEz/sHRKtqRQApQOhS0QADEkRg/YBxb
	iO4DJYpSHmwwLs8M7fF6wS8Db2Y5o4e2iwVQro6iOn6LymkC2XILv/80Xunr71CAQlA7
	I8AQ==
MIME-Version: 1.0
X-Received: by 10.50.114.168 with SMTP id jh8mr46537igb.6.1382511070481; Tue,
	22 Oct 2013 23:51:10 -0700 (PDT)
Sender: mchang.novell@gmail.com
Received: by 10.64.57.202 with HTTP; Tue, 22 Oct 2013 23:51:10 -0700 (PDT)
In-Reply-To: <CAOx4COX4M0nk5RPO6EHoot7VzUcuK8MLo4dSb2Ld3mdKTv5qzQ@mail.gmail.com>
References: <20131021125756.GA3626@debian70-amd64.local.net-space.pl>
	<20131021135437.GD1283@fenchurch.internal.datastacks.com>
	<20131021185758.GD3626@debian70-amd64.local.net-space.pl>
	<1382433990.1657.66.camel@hastur.hellion.org.uk>
	<5266620602000078000FCA48@nat28.tlf.novell.com>
	<1382435127.1657.70.camel@hastur.hellion.org.uk>
	<526668A502000078000FCA7B@nat28.tlf.novell.com>
	<20131022134252.GA27302@phenom.dumpdata.com>
	<20131022144309.GA18547@phenom.dumpdata.com>
	<1382455537.8512.11.camel@shinybook.infradead.org>
	<20131022163502.GD19189@phenom.dumpdata.com>
	<CAOx4COX4M0nk5RPO6EHoot7VzUcuK8MLo4dSb2Ld3mdKTv5qzQ@mail.gmail.com>
Date: Wed, 23 Oct 2013 14:51:10 +0800
X-Google-Sender-Auth: 7B7go2LxVVC27VMBMmK6Kiab4oE
Message-ID: <CAOx4COWkJzQNhUZCT2QxKEVUxNw8BwjqBJRd8_7T+6V3ukTiUg@mail.gmail.com>
Subject: Re: EFI and multiboot2 devlopment work for Xen
From: Michael Chang <mchang@suse.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c03::229
Cc: "keir@xen.org" <keir@xen.org>, "Woodhouse,
	David" <david.woodhouse@intel.com>,
	"stefano.stabellini@eu.citrix.com" <stefano.stabellini@eu.citrix.com>,
	Daniel Kiper <daniel.kiper@oracle.com>,
	"linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>,
	"xen-devel@lists.xen.org" <xen-devel@lists.xen.org>,
	Jan Beulich <JBeulich@suse.com>,
	"ross.philipson@citrix.com" <ross.philipson@citrix.com>,
	"boris.ostrovsky@oracle.com" <boris.ostrovsky@oracle.com>,
	"Maliszewski, Richard L" <richard.l.maliszewski@intel.com>,
	Ian Campbell <ian.campbell@citrix.com>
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
X-List-Received-Date: Wed, 23 Oct 2013 06:51:13 -0000

2013/10/23 Michael Chang <mchang@suse.com>:
> 2013/10/23 Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>:
>> On Tue, Oct 22, 2013 at 03:25:39PM +0000, Woodhouse, David wrote:
>>> On Tue, 2013-10-22 at 10:43 -0400, Konrad Rzeszutek Wilk wrote:
>>> >
>>> > And looking at bit deeper in the x86/linux boot spec:
>>> >
>>> > **** EFI HANDOVER PROTOCOL
>>> >
>>> > This protocol allows boot loaders to defer initialisation to the EFI
>>> > boot stub. The boot loader is required to load the kernel/initrd(s)
>>> > from the boot media and jump to the EFI handover protocol entry point
>>> > which is hdr->handover_offset bytes from the beginning of
>>> > startup_{32,64}.
>>>
>>> Oh, ignore that. You want the *actual* PE executable entry point, as it
>>> would get invoked by a real UEFI firmware.
>>
>> Right. The Xen hypervisor can be built in two images: a standard PE/COFF
>> that can be executed from the EFI shell, and an multiboot blob that can
>> be loaded by multiboot compatible boot loaders (like GRUB).
>>
>>>
>>> I thought that's what Grub invoked, for 'linuxefi'. Perhaps I mean a
>>> chainloader method of some kind instead. Either way, make Grub (or
>>> whatever bootloader you choose) load it as an EFI executable.
>>
>> Looks like chainloader was it from Peter's answer. But then you can't
>> do SecureBoot <sigh>.
>
> In SUSE/openSUSE we had a patch[1] in chainloader for supporting
> shim's protocol to verify loaded EFI images. The efi image can be
> loaded and verified by db or MOK keyrings.
>
> [1] https://build.opensuse.org/package/view_file/openSUSE:Factory/grub2/grub2-secureboot-chainloader.patch?expand=1
>
> With the linux foundation's PreLoader, that patch can be eliminated
> totally as the verification is done via installed hook, where
> verification result from MOK keyring is added, to authenticate file
> protocol. The verification is thus transparent to UEFI applications so
> any other loader, like shim, can be benefited from it.

Sorry, other loaders should be gummiboot, refind and so on ..

>
> The PreLoader has it's own controversy as that protocol is not part of
> UEFI spec, instead it's part of PI spec for UEFI firmware
> implementation thus shouldn't be used by an application (loader). It
> could have compatibility problem ...
>
> Regards,
> Michael
>>
>>>
>>> Seriously, forget Grub for now. Grub is mostly just an exercise in
>>> gratuitously doing things the difficult way and wondering why it's
>>> fragile.
>>>
>>> Make your code work as an EFI executable when loaded directly from the
>>> UEFI firmware. Worry about the insanity of grub later.
>>
>> That has been done by Jan. Now we are at the 'have a shim that launches
>> GRUB2, now what?'
>>
>>>
>>>
>>> --
>>>                    Sent with MeeGo's ActiveSync support.
>>>
>>> David Woodhouse                            Open Source Technology Centre
>>> David.Woodhouse@intel.com                              Intel Corporation
>>>
>>>
>>>
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> https://lists.gnu.org/mailman/listinfo/grub-devel
>>

