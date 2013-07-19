Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1V0DaR-0001Vz-Vx
	for mharc-grub-devel@gnu.org; Fri, 19 Jul 2013 12:31:19 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:51783)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1V0DaN-0001U9-4X
	for Grub-devel@gnu.org; Fri, 19 Jul 2013 12:31:18 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1V0DaI-0000IH-MV
	for Grub-devel@gnu.org; Fri, 19 Jul 2013 12:31:15 -0400
Received: from mail-pb0-x233.google.com ([2607:f8b0:400e:c01::233]:46753)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1V0DaI-0000I3-GH
	for Grub-devel@gnu.org; Fri, 19 Jul 2013 12:31:10 -0400
Received: by mail-pb0-f51.google.com with SMTP id um15so4582674pbc.38
	for <Grub-devel@gnu.org>; Fri, 19 Jul 2013 09:31:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=Js+o9hnIKt/ibiZGGQuycUunHDKkKIYMrQgmpMFkobg=;
	b=UlIldmTlhMlMw2UFmK9+MotHBAlytBFHhwCdeccRAwQ9yty5ZKVTzwkxUMDfQetbDY
	fHGfqS+503y/QxHxf5VH4fwKKziNb/lA/a+hiv8SG7Zf40/ED2q7je8ojx9Nf11wg3fq
	OMdAr7+5EgZacOScoTqvm733gUEKFGDjPmVALZ5p6mqz44Bx1fggwP0ku+9ZsERK0sbC
	n8+Uhq7GE2CV2gDYokUWHNC7SonemA7xGpPElmbRqJaJb3RZR1zIrbS8/qUngrzsYvXF
	KjxOc5CIhbYPE3tOI7k/jj7hl0FlUO3GfQ3n3yN5PoycoqZdkizsQfC8zsfewjKGdKC7
	eRfg==
MIME-Version: 1.0
X-Received: by 10.68.40.170 with SMTP id y10mr18100655pbk.155.1374251469257;
	Fri, 19 Jul 2013 09:31:09 -0700 (PDT)
Received: by 10.70.102.235 with HTTP; Fri, 19 Jul 2013 09:31:09 -0700 (PDT)
In-Reply-To: <51E94C37.4030300@hgsys.de>
References: <51E67DC2.1090609@hgsys.de>
	<CAA91j0XETaDEh16K0WJ3p5hNxxVXWk-PDBh2Gp-TYq6UjvRetw@mail.gmail.com>
	<51E7C5F0.5000308@hgsys.de> <20130718193501.629d9c69@opensuse.site>
	<51E94C37.4030300@hgsys.de>
Date: Fri, 19 Jul 2013 12:31:09 -0400
Message-ID: <CAEvUa7mkRNuRMTk3=eN63w1sxAm4K2BE3qFGT1Frmj233p3rWg@mail.gmail.com>
Subject: Re: Obtaining the UUID of the system for a PXE boot
From: David Michael <fedora.dm0@gmail.com>
To: Holger Goetz <holgerg@hgsys.de>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400e:c01::233
Cc: Andrey Borzenkov <arvidjaar@gmail.com>, Grub-devel@gnu.org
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
X-List-Received-Date: Fri, 19 Jul 2013 16:31:18 -0000

Hi,

On Fri, Jul 19, 2013 at 10:24 AM, Holger Goetz <holgerg@hgsys.de> wrote:
> Yes it's towards the right direction. But it is 32bit only if i understand
> correctly, and it basically is a memory access to fixed/hardcoded  MEMORY
> address (0x80000001). to pick the veondor id and machine info.

It's true that I've mostly been using the module on 32-bit virtual
machines, so it hasn't really been tested elsewhere.  However, I'm not
sure I understand what you mean by the hard-coded memory address.  The
first function grub_smbios_locate_eps searches for the SMBIOS entry
point structure as described in the spec.  The table entries are then
read at the table address found in the EPS, not a hard-coded location.

> I have only 64bit - UEFI here - therefore the approach w/ first searching
> the SMBIOS infoblock in memory is probably required. And then properly walk
> through the info-tables/blocks to get to the UUID entry. It doesn'T need to
> be a fixed info to be retrieved from the SMBIOS memory - maybe a generic
> function to query/search a specific entry and return that to be assigned to
> a variable would be more flexible.

The module's command-line interface does use a (dumb) query/search
method.  You can specify the desired entry's type and/or handle and
the data to retrieve from it.  For example the following command
prints the machine name (i.e. the string at offset 5 in an entry with
type 1).

        smbios -t 1 -s 5

I think you may have found the first patch I sent in that old thread,
which was for different functionality.  The SMBIOS module can be
downloaded from the list archive[1].

Unfortunately it doesn't have any convenient functions to output a
usable UUID.  It shouldn't take much to add one: the variable "entry"
in the "main" function is a pointer to the matched entry, so entry[8]
through entry[23] is the UUID in a call "smbios -t 1 ...".  I've
verified these bytes correspond to dmidecode output on my physical
hardware with the following.

        for i in 8 9 10 11 12 13 14 15 16 17 18 19 20 21 22 23
        do smbios -t 1 -b $i
        done

If the module isn't salvageable on UEFI, maybe I can send out an
updated version whenever I upgrade to such a system.

Thanks.

David

[1] https://lists.gnu.org/archive/html/grub-devel/2013-04/binx8am8MvVSh.bin

