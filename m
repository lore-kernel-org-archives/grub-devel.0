Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a1akK-0000Ah-H2
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2015 09:08:32 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42872)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a1akH-0000A3-FI
	for grub-devel@gnu.org; Wed, 25 Nov 2015 09:08:30 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a1akB-0002fr-NR
	for grub-devel@gnu.org; Wed, 25 Nov 2015 09:08:29 -0500
Received: from mail-oi0-x22a.google.com ([2607:f8b0:4003:c06::22a]:35819)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1a1akB-0002eo-J4
	for grub-devel@gnu.org; Wed, 25 Nov 2015 09:08:23 -0500
Received: by oige206 with SMTP id e206so29401186oig.2
	for <grub-devel@gnu.org>; Wed, 25 Nov 2015 06:08:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=jYr9DJmSBgT+1BWyk/ouLm3548NZSUUGxaTxzaNNZZY=;
	b=1CMhP7RcBbQY2/fbgecL/imF1ESj4TXoIvW0+Apxo/ZCyKHqfQXS+CPo1i6iob5pmA
	dr7YWByfHIiEsScGw74IwJnhpNI5xGEeMwuQmUqZQcWOuCNE8ZkD77Y3Al7mELivn4Qe
	473d8AGFDa0mOACGudXdRqrEJvhB58w2/Bv4K3/wtaa7HiFbkFaFua1j1+V9Mf91fzFl
	vnq8MBWwvorx9Uhjd7Qq8xbwnJXDtkvedTV1IgjmglCzgC6y1z9CH5cI37qa6tUc5VRc
	eI2o4JExf6lgS0sshezdREEUydVPYYJSrVSRAsEDwSrslAj7yGaTW1JCx59JNRDhW1EA
	N0PA==
MIME-Version: 1.0
X-Received: by 10.202.207.12 with SMTP id f12mr23498285oig.101.1448460503018; 
	Wed, 25 Nov 2015 06:08:23 -0800 (PST)
Received: by 10.202.102.151 with HTTP; Wed, 25 Nov 2015 06:08:22 -0800 (PST)
In-Reply-To: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
Date: Wed, 25 Nov 2015 17:08:22 +0300
Message-ID: <CAA91j0XnOA4AyEcFeGrJ+t7T8QFJtMsBVj6v28sNwah41mtyeg@mail.gmail.com>
Subject: Re: grub causing NVDIMMs to be treated as normal memory
From: Andrei Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4003:c06::22a
Cc: "Knippers, Linda" <linda.knippers@hpe.com>,
	"dan.j.williams@intel.com" <dan.j.williams@intel.com>, "Kani,
	Toshimitsu" <toshi.kani@hpe.com>,
	"linux-nvdimm@lists.01.org" <linux-nvdimm@lists.01.org>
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
X-List-Received-Date: Wed, 25 Nov 2015 14:08:30 -0000

On Wed, Nov 25, 2015 at 2:52 AM, Elliott, Robert (Persistent Memory)
<elliott@hpe.com> wrote:
> We've noticed that some combinations of grub and old linux kernels
>
> end up interpreting the UEFI memory map EfiPersistentMemory type 14
>
> (formerly a reserved value) as regular memory in the linux e820
>
> table, causing silent data corruption on the NVDIMMs.  That occurs
>
> even though grub prints this message suggesting everything is safe:
>
>     Unknown memory type 14, considering reserved
>
>
>
> In broken versions of grub, the code parsing the UEFI memory map
>
> has a "default" case that falls through to the
>
> GRUB_EFI_BOOT_SERVICES_DATA case,

This is fallout of 9be4c45dbe3c877d1f4856e99ee15133c6cd2261; thank you
for report!

> which marks the memory range
>
> as GRUB_MEMORY_AVAILABLE and ends up in e820 as regular memory.
>

According to EFI spec, EfiPersistentMemory is "A memory region that
operates as EfiConventionalMemory". Why it should be treated
differently?

