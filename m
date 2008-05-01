Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JrbFX-0001zT-2j
	for mharc-grub-devel@gnu.org; Thu, 01 May 2008 12:03:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JrbFV-0001yi-D6
	for grub-devel@gnu.org; Thu, 01 May 2008 12:03:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JrbFT-0001y4-Iz
	for grub-devel@gnu.org; Thu, 01 May 2008 12:03:08 -0400
Received: from [199.232.76.173] (port=50599 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JrbFT-0001xy-ED
	for grub-devel@gnu.org; Thu, 01 May 2008 12:03:07 -0400
Received: from ti-out-0910.google.com ([209.85.142.186])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JrbFR-00014r-4U
	for grub-devel@gnu.org; Thu, 01 May 2008 12:03:07 -0400
Received: by ti-out-0910.google.com with SMTP id u5so198679tia.10
	for <grub-devel@gnu.org>; Thu, 01 May 2008 09:02:41 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=NEYwUQNBzueu1RYCJ7XZvTCr68aG/QBd0z3aIg31pVI=;
	b=AtvyJq6BITQvumzyjIRymjjhv+xYVijJmndRcqUAu5St5V19KdgdNifNDxAOBOG83eGvYrrSFZXg1jtgD2zOE3X/IQ+TaPNHeJdYFBy/f4NrtmHDZLPPKyFSTxutd6Qtc272R/idOwqNRqm1rY5WA73PAF2U6kSeRl0nQ8GO8IU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=jVImqNmrGz91mn2T3Be5RsUl65ac9G8rP8rdIf6ArXCNuF+jsgpOSn+y23ZFyPLRMOXrII7wMaMa6gW+uU2yHb2eX3ROU2QXlqauVQ3BFmn8XZ+6673upLVTsQXOOYa4mHz71qB5wlvt6Eqzk3PZipCu487e0DBhk9skonbsJbg=
Received: by 10.110.46.14 with SMTP id t14mr202596tit.16.1209654417019;
	Thu, 01 May 2008 08:06:57 -0700 (PDT)
Received: by 10.110.62.19 with HTTP; Thu, 1 May 2008 08:06:56 -0700 (PDT)
Message-ID: <ca0f59980805010806y35ad1ef7g3a1f48f76505af87@mail.gmail.com>
Date: Thu, 1 May 2008 23:06:56 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <fvck6o$6pa$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <fvck6o$6pa$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: Booting Linux from coreboot+grub2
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
X-List-Received-Date: Thu, 01 May 2008 16:03:09 -0000

On Thu, May 1, 2008 at 10:30 PM, Patrick Georgi <patrick@georgi-clan.de> wrote:
> Hi,
>
>  I just want to report that booting linux from grub2/i386-linuxbios
>  doesn't work in my tests.
>
>  To solve this, I'd propose to start from the i386-efi loader, which
>  (other than the i386-pc loader which is currently used by the linuxbios
>  platform) doesn't use the real mode code of linux (which relies on bios
>  calls)
>
>  In my tests, it mostly works (initrd has issues, but linux boots) when
>  stripping all the EFI bits, while replacing all memory allocations with
>  simple grub_malloc() calls (and not copy the real mode code at all).

I encounter similar problem when writing the linux loader for
i386-ieee1275. The fix is quite simple, besides setting ramdisk_image
and ramdisk_size, you also need to set type_of_loader to a non-zero
value:

lh->type_of_loader = 1;

>  That's probably nothing to rely on, given that the 32bit-boot
>  specification of linux gives some "hints" on where things should be
>  stored.
>
>  Some more capable memory management functions might help reconcile the
>  i386-{efi,ieee1275,linuxbios} loaders eventually, such as a generic way
>  to request "page aligned memory in the memory range (x,y) of size z", and
>  a generic way to get a memory map. Currently that seems to be done as-
>  needed in the various loaders.

That would be nice.

-- 
Bean


