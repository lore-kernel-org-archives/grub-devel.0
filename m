Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K1lKx-00022J-RT
	for mharc-grub-devel@gnu.org; Thu, 29 May 2008 12:50:47 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K1lKw-000222-6r
	for grub-devel@gnu.org; Thu, 29 May 2008 12:50:46 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K1lKu-00021i-VU
	for grub-devel@gnu.org; Thu, 29 May 2008 12:50:45 -0400
Received: from [199.232.76.173] (port=60647 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K1lKu-00021f-Pd
	for grub-devel@gnu.org; Thu, 29 May 2008 12:50:44 -0400
Received: from ti-out-0910.google.com ([209.85.142.187]:43325)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K1lKu-0003Ei-Gx
	for grub-devel@gnu.org; Thu, 29 May 2008 12:50:44 -0400
Received: by ti-out-0910.google.com with SMTP id u5so3474664tia.10
	for <grub-devel@gnu.org>; Thu, 29 May 2008 09:50:42 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=aVISzLE59sZpWk+FvMYVDuBuNvfmYmLpjArTCi8lSZs=;
	b=cAuISDkyNmm15H8tLTXzDnhkJG83E8l0vCp9TOqcEAhLfDONP/o+MVDa1d8orgd2lIZW/1V2f8uenUjNmhkCKEPo6Y6TxcPB83nvpVylH003M8EcB1kCc28eaMFjb9M7NpdNiIlzjgkFKOr68n0MQU81YlFVEVReX3dgs9ilB+k=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=WVCBLS2kYvLAk/bMF8dsrc/NothkwMxaikCGT+er8qXjAhd1vPnxYpkweGphpDxs7KaVcEsyCNFLEMH58MdSd2do4pWyBQ+BEqIE+hP7gy0ucz6M9uBwLSMTP7kASx5+ByHRhJYbwMm7pBF8ZgBnfoTUngw3sq+0K/tNiKkcB8Y=
Received: by 10.110.15.19 with SMTP id 19mr572463tio.59.1212079842228;
	Thu, 29 May 2008 09:50:42 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Thu, 29 May 2008 09:50:42 -0700 (PDT)
Message-ID: <ca0f59980805290950y3a44c921y3aadb9d2e2fd9c6d@mail.gmail.com>
Date: Fri, 30 May 2008 00:50:42 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080529151336.GA6158@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <20080529151336.GA6158@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] UUID support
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
X-List-Received-Date: Thu, 29 May 2008 16:50:46 -0000

On Thu, May 29, 2008 at 11:13 PM, Robert Millan <rmh@aybabtu.com> wrote:
>
> This patch implements UUID support in ext2, then in grub-probe and search
> command, and finally in update-grub scripts.
>
> The result is that when UUID can be used (i.e. our /boot is ext2), update-grub
> puts the number in grub.cfg as a parameter to search command, and no longer
> relies on hardcoded values for the `root' variable.
>
> This is very helpful specially when device.map only maps to broken drive
> names (which happens always on OFW and sometimes on BIOS).

Nice, this is a much needed feature in grub2.

BTW, I think we can embed the UUID of the root device in
core.img/grub.elf, so that when the traditional root device fails to
locate normal.mod, it uses the UUID to scan for root device.

-- 
Bean


