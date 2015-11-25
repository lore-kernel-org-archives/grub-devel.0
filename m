Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1a1elh-0004S9-Mn
	for mharc-grub-devel@gnu.org; Wed, 25 Nov 2015 13:26:13 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36023)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dan.j.williams@intel.com>) id 1a1dHt-0004OJ-PH
	for grub-devel@gnu.org; Wed, 25 Nov 2015 11:51:22 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <dan.j.williams@intel.com>) id 1a1dHs-0007Vk-RF
	for grub-devel@gnu.org; Wed, 25 Nov 2015 11:51:21 -0500
Received: from mail-wm0-x22e.google.com ([2a00:1450:400c:c09::22e]:33196)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <dan.j.williams@intel.com>) id 1a1dHs-0007VT-Jw
	for grub-devel@gnu.org; Wed, 25 Nov 2015 11:51:20 -0500
Received: by wmec201 with SMTP id c201so265314001wme.0
	for <grub-devel@gnu.org>; Wed, 25 Nov 2015 08:51:19 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=intel-com.20150623.gappssmtp.com; s=20150623;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=EBe2GhC+xnXs7prGee+3CQMMSNPQ2WPG3REiLb3UQmo=;
	b=a7SmL1GreEZk8kELbFrl7cCMPsHQ9PwacTfdn+D4cN8ncM9OikGxEhSHVobtUWjqV7
	3Z+9CW1hqd+IXV9LqUptkv95nDwIDwBdWrDHx5m0Mvg/pmHmZRvCRunnW2PgvdgSnqWj
	NWp5YMseqFoS3lNZrpA/XY1Vh5RuHRw9QEtN44LtNcHbGH+cqDDOFWnSxYhyZkjtwYnu
	yxZwSL6cgMekgQO8FafW8Bhj4HPL6fuvvBc5+/nNqt1UTA//zwcQnyAzdnlaA8RzhXFj
	mw0Bllr++s+WWIPCDQxPjwALKOh3nO9AHLTxKs4jPFffTAU8OlxXXrQdt4KG4dsH7NZR
	limg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=1e100.net; s=20130820;
	h=x-gm-message-state:mime-version:in-reply-to:references:date
	:message-id:subject:from:to:cc:content-type;
	bh=EBe2GhC+xnXs7prGee+3CQMMSNPQ2WPG3REiLb3UQmo=;
	b=kO3k4pGleqDPRFjWeFW6j7+r6OaCeysjIiJM0yz0kdzTOAMWI782TwpieqMGrxPwN6
	8LAM58syz2QyASL7aDhzRZtk6gPZFNNN31qMrqV5zCqEqbXE/3/d/93U6Afir01BSY+0
	Te2hqtQDkVzwzL9Y8gl3zBvv4LNv7GubZ2JFJtyZR5W8js5NqRmGtU8RbSasLOBhF5Lg
	PVKKAFrzsHBZl5+6CiDzqtsLNzU73yJOyCz77IIGGxdF9h//fFvZZ26JiYISrHsTgOWG
	LUC7t2KQlPfUJkBolEMuj5fi8uSmvQT4Rvyu9iVt1KRh4MHuDujIRJdcv68/J3tIid1H
	fftQ==
X-Gm-Message-State: ALoCoQn5z6VOZCjHZ67xghFhB28NlmdLXbx8XKyQESi32YTUGLpVldYe23tt5vPci3Os8xtyIb/T
MIME-Version: 1.0
X-Received: by 10.28.177.10 with SMTP id a10mr5625601wmf.4.1448470279278; Wed,
	25 Nov 2015 08:51:19 -0800 (PST)
Received: by 10.27.88.130 with HTTP; Wed, 25 Nov 2015 08:51:19 -0800 (PST)
In-Reply-To: <CAA91j0XnOA4AyEcFeGrJ+t7T8QFJtMsBVj6v28sNwah41mtyeg@mail.gmail.com>
References: <94D0CD8314A33A4D9D801C0FE68B40295BE539AF@G9W0745.americas.hpqcorp.net>
	<CAA91j0XnOA4AyEcFeGrJ+t7T8QFJtMsBVj6v28sNwah41mtyeg@mail.gmail.com>
Date: Wed, 25 Nov 2015 08:51:19 -0800
Message-ID: <CAPcyv4hieimfCqPFUq2A4Joz_Nz+toZsr26Z0CSESVnVKABtiA@mail.gmail.com>
Subject: Re: grub causing NVDIMMs to be treated as normal memory
From: Dan Williams <dan.j.williams@intel.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c09::22e
X-Mailman-Approved-At: Wed, 25 Nov 2015 13:26:12 -0500
Cc: "Knippers, Linda" <linda.knippers@hpe.com>,
	The development of GNU GRUB <grub-devel@gnu.org>, "Kani,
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
X-List-Received-Date: Wed, 25 Nov 2015 16:51:22 -0000

On Wed, Nov 25, 2015 at 6:08 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> On Wed, Nov 25, 2015 at 2:52 AM, Elliott, Robert (Persistent Memory)
> <elliott@hpe.com> wrote:
>> We've noticed that some combinations of grub and old linux kernels
>>
>> end up interpreting the UEFI memory map EfiPersistentMemory type 14
>>
>> (formerly a reserved value) as regular memory in the linux e820
>>
>> table, causing silent data corruption on the NVDIMMs.  That occurs
>>
>> even though grub prints this message suggesting everything is safe:
>>
>>     Unknown memory type 14, considering reserved
>>
>>
>>
>> In broken versions of grub, the code parsing the UEFI memory map
>>
>> has a "default" case that falls through to the
>>
>> GRUB_EFI_BOOT_SERVICES_DATA case,
>
> This is fallout of 9be4c45dbe3c877d1f4856e99ee15133c6cd2261; thank you
> for report!
>
>> which marks the memory range
>>
>> as GRUB_MEMORY_AVAILABLE and ends up in e820 as regular memory.
>>
>
> According to EFI spec, EfiPersistentMemory is "A memory region that
> operates as EfiConventionalMemory". Why it should be treated
> differently?

Because it needs to be reserved from the OS and attached via a driver.
See the ACPI 6 definition for "AddressRangePersistentMemory":

"OSPM must comprehend this memory as having non-volatile attributes
and handle distinct from conventional volatile memory. The memory
region supports byte-addressable nonvolatility"

