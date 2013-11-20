Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Vj9dG-0003sN-70
	for mharc-grub-devel@gnu.org; Wed, 20 Nov 2013 10:23:58 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55899)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vj9dD-0003pV-EL
	for grub-devel@gnu.org; Wed, 20 Nov 2013 10:23:56 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vj9dC-0008MQ-3v
	for grub-devel@gnu.org; Wed, 20 Nov 2013 10:23:55 -0500
Received: from mail-we0-x233.google.com ([2a00:1450:400c:c03::233]:45014)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <arvidjaar@gmail.com>) id 1Vj9YQ-0006vt-Du
	for grub-devel@gnu.org; Wed, 20 Nov 2013 10:19:02 -0500
Received: by mail-we0-f179.google.com with SMTP id q59so7379753wes.10
	for <grub-devel@gnu.org>; Wed, 20 Nov 2013 07:18:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=qunZwxC8pd5FyIud2CRVqYVvgDoMdU6rroeEsWHy1lw=;
	b=aBFwIs+F0imf1br+QZZI2d69ZfMTyVxlkFYn/fQTjJuEmAX+r9KvuayKSSKH86Tt1e
	+rRWD49jXKjjKqrSunDb+gb/WMdYDbl+5pXXLGa7qDvJyDuPDHbhiFEGKIp29JlNVBl/
	01aBeOG28+yEul7Z8Gf23sw5pgddGT8BIkm3QB2Y0RxUSn1xe3QvVWqsrgZUY2vrokH0
	J5aIEx0RrnU3VKESNsgTfazPVtFRtLC8iLE4mHj2ARbqeHJHO/KhJCvjMu6p8wscz7PG
	SV2rqHgWaHtXTa5odQe2EqaywurKu1vOQnimjmM0vpUeItXLEfF2qcOgj62wH0GlJRjt
	zHDQ==
MIME-Version: 1.0
X-Received: by 10.180.185.201 with SMTP id fe9mr1659749wic.63.1384960737463;
	Wed, 20 Nov 2013 07:18:57 -0800 (PST)
Received: by 10.216.219.133 with HTTP; Wed, 20 Nov 2013 07:18:57 -0800 (PST)
In-Reply-To: <5289D0C5.9080108@hgsys.de>
References: <5289D0C5.9080108@hgsys.de>
Date: Wed, 20 Nov 2013 19:18:57 +0400
Message-ID: <CAA91j0Xj5OncAXvV+8+_VXkGHLboBCyfdxcVx1bT0o7-E8pRpg@mail.gmail.com>
Subject: Re: Booting to local disk from UEFI_PXE booted grub
From: Andrey Borzenkov <arvidjaar@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2a00:1450:400c:c03::233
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
X-List-Received-Date: Wed, 20 Nov 2013 15:23:57 -0000

On Mon, Nov 18, 2013 at 12:33 PM, Holger Goetz <holgerg@hgsys.de> wrote:
> Hi all,
>
> I'm looking for the equivalent of "Local boot / boot from HD" for BIOS mode
> when running in grub stared in UEFI-PXE.
>
> With (U)EFI it's no longer easy to say, "boot from HD" as there could be
> multiple bootloaders present on the EFI  System Partition (ESP).  Basically
> only the UEFI boot system knows which one to boot from the "Bootorder" or
> "Bootnext" EFI Variable(s).

If you exit grub EFI firmware should continue with next boot menu
entry. Would it be OK for you?

> Any approach ? Or is there a way to access these EFI variables from the grub
> config file?
>
> Thanks,
> Holger
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> https://lists.gnu.org/mailman/listinfo/grub-devel

