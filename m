Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JUh6D-0001ei-4o
	for mharc-grub-devel@gnu.org; Thu, 28 Feb 2008 06:38:53 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JUh6B-0001db-LN
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:38:51 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JUh6A-0001d8-9r
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:38:51 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JUh6A-0001d5-5V
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:38:50 -0500
Received: from ti-out-0910.google.com ([209.85.142.187])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1JUh69-0001cg-8w
	for grub-devel@gnu.org; Thu, 28 Feb 2008 06:38:50 -0500
Received: by ti-out-0910.google.com with SMTP id a20so2919913tia.10
	for <grub-devel@gnu.org>; Thu, 28 Feb 2008 03:38:46 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=S+TPr4xt75KGGk7eEM32bUc91O9iDetpTDpCgea/ecY=;
	b=r1WBF4RLtUksS1xQpEJtWmZyZQZY2D0w4wuM4SFqXatVmPF2kgPTRHvyWxGutD5Sq+0V+HFuTqvW1QfwZdVg3/JAciaT53ZdSXqfpuW9F6urVGsM6Ar/FFESCMki0L/+FtJIgo60w8c62H43jc7hrXFINTg7Rk0PralJ+qHVI/A=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=XYXz67qYLxklo+kq/GBuEe9Oxgdss/+FJifGKHy/nAhCd3PZiW/xEFKcBBNZqN4gGtm59UI6zRFN50MElFFsaMiG0GRfWA2TMSJSSlKbl6ZliSxjjc2KK48CrCjYyLyrJU0jRWa7Qk9Tr0jgLjBGoUUqWVlB2MP4ycchT+tfr9E=
Received: by 10.110.42.13 with SMTP id p13mr6883047tip.19.1204198726249;
	Thu, 28 Feb 2008 03:38:46 -0800 (PST)
Received: by 10.110.20.10 with HTTP; Thu, 28 Feb 2008 03:38:46 -0800 (PST)
Message-ID: <ca0f59980802280338k7d203ecfs64d395154a27eb1b@mail.gmail.com>
Date: Thu, 28 Feb 2008 19:38:46 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20080228101906.GC350@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <47B9545C.1010009@centrum.sk> <1203339130.11754.3.camel@dv>
	<47C28F57.9080101@centrum.sk>
	<ca0f59980802250338t7790e54cwe02cdc1fde30b924@mail.gmail.com>
	<20080228101906.GC350@thorin>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub 2 and booting xen dom0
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
X-List-Received-Date: Thu, 28 Feb 2008 11:38:52 -0000

On Thu, Feb 28, 2008 at 6:19 PM, Robert Millan <rmh@aybabtu.com> wrote:
> On Mon, Feb 25, 2008 at 07:38:35PM +0800, Bean wrote:
>  >
>  > The old multiboot loader doesn't set the boot device, perhaps you can
>  > try my patch and see if it works:
>
>  You forgot to attach it.

It's in the thread "Handling command line option for core.img and g2ldr".

-- 
Bean


