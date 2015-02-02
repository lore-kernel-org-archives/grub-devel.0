Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1YIKVe-0001w3-0J
	for mharc-grub-devel@gnu.org; Mon, 02 Feb 2015 12:10:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:45280)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIKVa-0001q8-0z
	for grub-devel@gnu.org; Mon, 02 Feb 2015 12:09:59 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIKVZ-00030f-61
	for grub-devel@gnu.org; Mon, 02 Feb 2015 12:09:57 -0500
Received: from mail-pa0-x233.google.com ([2607:f8b0:400e:c03::233]:55349)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1YIKVY-00030W-Ud
	for grub-devel@gnu.org; Mon, 02 Feb 2015 12:09:57 -0500
Received: by mail-pa0-f51.google.com with SMTP id fb1so84812470pad.10
	for <grub-devel@gnu.org>; Mon, 02 Feb 2015 09:09:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=/iUWI6CdxK7j9A+crm2RfaXQ+mpM3R/s3AcRruj2Fe0=;
	b=hkUTkbfUjyzlIrcsg2kEEZxYIXskPrnbswI1XJKySjvlx1Luq+Oy1kIr1YQ3/tm013
	EG0s6CPtHs/WaK7RDjdYKpWn+AO2lfDrJE+3f5efq097t9fnktKj7zteJ9/rKl2VyoNx
	E2zYXvgvhutZjV0XkKXwjt98qlUF3mB9dbMz1YPJVclhLtokjZaSL/jvl31g1oc5vXFP
	nduLOsQG2PqbvVGJvVERBD+GL5N5hk8TQ795+CouY76mNA/M3s/kf8gdz4JXL97rRKGK
	BveqlNdA3vfMfblFJZbunsXBR9hGZH4s5QSv/MBtZ0Em22ux4F5TuvkahD8zUdwIvIAh
	WWfw==
MIME-Version: 1.0
X-Received: by 10.70.109.136 with SMTP id hs8mr30613354pdb.139.1422896996151; 
	Mon, 02 Feb 2015 09:09:56 -0800 (PST)
Received: by 10.70.88.35 with HTTP; Mon, 2 Feb 2015 09:09:56 -0800 (PST)
In-Reply-To: <54CF5D70.4020904@redhat.com>
References: <87r3u92hln.fsf@gmail.com>
	<54CF5D70.4020904@redhat.com>
Date: Mon, 2 Feb 2015 12:09:56 -0500
Message-ID: <CAEvUa7k6nBgSfXwo9LaWE=OF7dbEGD1FMA_JT4Bi_2nv+vnQBQ@mail.gmail.com>
Subject: Re: [PATCH] Add a module for retrieving SMBIOS information
From: David Michael <fedora.dm0@gmail.com>
To: Prarit Bhargava <prarit@redhat.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c03::233
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Raghuraman Thirumalairajan <rthirumal@juniper.net>,
	Andrei Borzenkov <arvidjaar@gmail.com>, Rajat Jain <rajatjain@juniper.net>,
	Sanjay Jain <sanjayj@juniper.net>, Stu Grossman <grossman@juniper.net>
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
X-List-Received-Date: Mon, 02 Feb 2015 17:09:59 -0000

On Mon, Feb 2, 2015 at 6:20 AM, Prarit Bhargava <prarit@redhat.com> wrote:
> On 02/01/2015 09:05 PM, David Michael wrote:
>> * grub-core/commands/i386/smbios.c: New file.
>> * grub-core/Makefile.core.def (smbios): New module.
>> * docs/grub.texi (smbios): New node.
>> (Command-line and menu entry commands): Add a menu entry for smbios.
>> ---
>>
>> Hi,
>>
>> There was some interest on help-grub about supporting SMBIOS access
>> upstream.
>
> OOC, why?  Why would you need to do this?  I'm certainly not against doing this
> but just wondering exactly why you want to do this.

The thread on grub-help asked about booting particular kernel versions
off a hot-pluggable drive based on the detected hardware, which this
would allow.

I originally wrote it to change what options are available based on
whether a disk is being booted physically or virtually.  Since QEMU
makes it easy to add SMBIOS entries on the command line, I've also
been using it for random tweaks like showing a vga_text boot menu
instead of gfxterm when running QEMU with "-display curses".

Thanks.

David

