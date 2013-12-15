Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1VsJZa-0004ss-S9
	for mharc-grub-devel@gnu.org; Sun, 15 Dec 2013 16:50:02 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:42751)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VsJZY-0004sf-9q
	for grub-devel@gnu.org; Sun, 15 Dec 2013 16:50:01 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VsJZX-0002A1-GD
	for grub-devel@gnu.org; Sun, 15 Dec 2013 16:50:00 -0500
Received: from mail-ve0-x233.google.com ([2607:f8b0:400c:c01::233]:60838)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <j.e.vasquez.v@gmail.com>) id 1VsJZX-00029x-BA
	for grub-devel@gnu.org; Sun, 15 Dec 2013 16:49:59 -0500
Received: by mail-ve0-f179.google.com with SMTP id jw12so2776487veb.38
	for <grub-devel@gnu.org>; Sun, 15 Dec 2013 13:49:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=DSgkVLl4a67++4EX3XjW3rKU3tztJPv/rlZX5YOQd/U=;
	b=wC0UwAJ4XASmYPwY+h/1D0cZdXAl480O0moe8RtMcTgYIXMhUHTs/LcLbrzbu5OdSM
	8nMyOHH0UDB9IFBEi4XklXlQ64WxHzjRY0Fji2NU4It/P9rzKopmQG7l3rQFn16CAInD
	To3N0TjHNfslq5QaRDiZ65V6o7Crn2lnU96k1DVlwWc1kfMVOs6flNktybfLxQdXoXcJ
	km1WYSXub2rvREZ9YYM+XGVXXv2UXpUES5wWKc861DeTFbOmVy06Soqxe9jHQfw/sJfp
	7YgR2hJ3Yf/roECeMrmFNxgS0sRVRXSe5lXCCPImZZE+bg4Z8hM96gpnxUYvpleOMg/z
	heog==
MIME-Version: 1.0
X-Received: by 10.58.156.106 with SMTP id wd10mr6827813veb.7.1387144198878;
	Sun, 15 Dec 2013 13:49:58 -0800 (PST)
Received: by 10.220.104.202 with HTTP; Sun, 15 Dec 2013 13:49:58 -0800 (PST)
In-Reply-To: <CALUrRGcSvwThPsg3Vr=of-qetPmx_69=AoY0+YGteJbk6fC8Ag@mail.gmail.com>
References: <CALUrRGcSvwThPsg3Vr=of-qetPmx_69=AoY0+YGteJbk6fC8Ag@mail.gmail.com>
Date: Sun, 15 Dec 2013 15:49:58 -0600
Message-ID: <CALUrRGeGzyyC-K-xL5fJhoMjCS+1fWieunVZsL8sN8ErTS9kKw@mail.gmail.com>
Subject: Re: [grub-devel] fatal error message on grub-install for i386-pc
	(x86-64) with latest repo
From: Javier Vasquez <j.e.vasquez.v@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c01::233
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
X-List-Received-Date: Sun, 15 Dec 2013 21:50:01 -0000

On Sun, Dec 15, 2013 at 1:24 PM, Javier Vasquez <j.e.vasquez.v@gmail.com> wrote:
> Hi,
>
> With latest git repo, after compiling/installing:
>
> % sudo grub-install --boot-directory=/boot --recheck /dev/sdb
> FATAL: Error inserting efivars
> (/lib/modules/3.12.5/kernel/drivers/firmware/efi/efivars.ko): No such
> device
> Installation finished. No error reported.
>
> The installation seems to have succeeded, however that fatal error
> message sounds scary.
>
> Notice the efivars.ko does exist:
>
> % ls /lib/modules/3.12.5/kernel/drivers/firmware/efi/efivars.ko
> /lib/modules/3.12.5/kernel/drivers/firmware/efi/efivars.ko
>
> Is that OK?


BTW, grub still works as it did before.  A bit weird that a fatal
error message shows up when things still work out well, :-)

-- 
Javier.

