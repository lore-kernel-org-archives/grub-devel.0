Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MYz8k-00027d-EI
	for mharc-grub-devel@gnu.org; Thu, 06 Aug 2009 05:20:02 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MYz8i-00026p-V0
	for grub-devel@gnu.org; Thu, 06 Aug 2009 05:20:01 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MYz8e-00022C-2Q
	for grub-devel@gnu.org; Thu, 06 Aug 2009 05:20:00 -0400
Received: from [199.232.76.173] (port=58883 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MYz8d-000221-TD
	for grub-devel@gnu.org; Thu, 06 Aug 2009 05:19:55 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:56326)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MYz8d-0004dF-Jk
	for grub-devel@gnu.org; Thu, 06 Aug 2009 05:19:55 -0400
Received: by fxm1 with SMTP id 1so402179fxm.31
	for <grub-devel@gnu.org>; Thu, 06 Aug 2009 02:19:53 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=6ymVeXKe/V8C7djahXuRwE+z7dYPreQKbkJZJGm7OyU=;
	b=ox2fxPIvxc7M5n7CCsNvV2hIpzGN3F4LOWtFpWNfwCV6EJ+NWAuV54TQHZH8Yr82NH
	aWNzO7sePZ/xbi4yi/tBsxKsmXfDTSp1TBe44UVbahcZwQP1TGWa3fg6cYVTzIkbyIu3
	H0ATgOI3zj8PVwXKcVTjrwOqTx4536c66+aRM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=oxOEPx95h3ngo1kS0nD1OD9rtArfw+UaQa7Vq0+l6q7XVeTBNRsgeTbubgdX7NjD7I
	2mUjDiLo8joH3HsTGTBgH3fcThk7KAzPH+yVIHSpnbbhppZLs/JhPSy0Z+wQtSHM7dOO
	tnyWSAo00rRRUZ0yCWKJcWfXRaVYjnoLFz5f0=
MIME-Version: 1.0
Received: by 10.204.58.73 with SMTP id f9mr1825672bkh.164.1249550392302; Thu, 
	06 Aug 2009 02:19:52 -0700 (PDT)
In-Reply-To: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
References: <5277f7fa0908060142s7fc9fe7dmeff0307f18a6e26e@mail.gmail.com>
Date: Thu, 6 Aug 2009 11:19:52 +0200
Message-ID: <d7ead6de0908060219x306b85e2neb0503e97d46bda2@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: booting iso image having syslinux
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
X-List-Received-Date: Thu, 06 Aug 2009 09:20:01 -0000

On Thu, Aug 6, 2009 at 10:42 AM, J.Bakshi<bakshi12@gmail.com> wrote:
> Hello list,
>
> GRUB2 has a cool feature to boot .iso image. =A0It is really a cool
> option as we can simply put the .iso and test it without making a cd.
> Some of the .iso has syslinux inbuilt. Like live .iso of gparted and
> dban. How can we manage those .iso ? We need to call the syslinux.cfg
> in those distros to get the boot option ( ex- dban ). Could any one
> kindly focus on this issue ?
>
It's not an issue. Just bypass the syslinux and boot the kernel you
want with options you want and initrd you want using linux and initrd
commands
> Thanks
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>



--=20
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


