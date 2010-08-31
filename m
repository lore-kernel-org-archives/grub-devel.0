Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OqXdj-00004q-Bd
	for mharc-grub-devel@gnu.org; Tue, 31 Aug 2010 16:41:07 -0400
Received: from [140.186.70.92] (port=56377 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OqXdg-0008UU-Dm
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:41:05 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <metatechbe@gmail.com>) id 1OqXdU-0003H8-VX
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:40:54 -0400
Received: from mail-iw0-f169.google.com ([209.85.214.169]:34117)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <metatechbe@gmail.com>) id 1OqXdU-0003H1-RH
	for grub-devel@gnu.org; Tue, 31 Aug 2010 16:40:52 -0400
Received: by iwn33 with SMTP id 33so9017464iwn.0
	for <grub-devel@gnu.org>; Tue, 31 Aug 2010 13:40:52 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:mime-version:received:in-reply-to
	:references:from:date:message-id:subject:to:content-type;
	bh=qwmWfJfvdxVyoEjYUJjHyhhUYBJTnfOH3HEN+z1tDGE=;
	b=pFF+OCvUNRXSWTMapdL/JK6FSbX4OlLlD24dOz/3cUCStvOfJ0DRi2tEInz8LrTYXq
	MAemTKSBr5MaTr8avqFdk6id4l8nlek76OOh6/OsBPIm2xiwmNsc9NWHmNhS8EYkT4Rx
	nBuUN99HNu+4Ftc3KPdtQdxtZPJN83hMxlzcE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:from:date:message-id:subject:to
	:content-type;
	b=D/3XTkcgPRdUQ8gIkstNA7LAjIPopkCcjlWcW6kM3yrAnCKRi8DBsXVzvyBumz+Vtr
	tRm933VjngOVDnUi5orQ+EqRdRj8qBqvxuYYkIjwL9/kZAKteVPGq4334kgLx7xqL/Eb
	5G1gHNZuHj1/Ius7UGfwnjq1EcvEg1dopboIQ=
Received: by 10.231.191.74 with SMTP id dl10mr7515578ibb.157.1283287252118;
	Tue, 31 Aug 2010 13:40:52 -0700 (PDT)
MIME-Version: 1.0
Received: by 10.231.170.83 with HTTP; Tue, 31 Aug 2010 13:40:22 -0700 (PDT)
In-Reply-To: <AANLkTik0DJpPZTQY7Z6ezVYhC4bzyveOmB2NhhNX5iVo@mail.gmail.com>
References: <AANLkTik0DJpPZTQY7Z6ezVYhC4bzyveOmB2NhhNX5iVo@mail.gmail.com>
From: meta tech <metatechbe@gmail.com>
Date: Tue, 31 Aug 2010 22:40:22 +0200
Message-ID: <AANLkTinte5ycaLh6XeFEdrDKjHyc3VSg-EwTXPLsxuLs@mail.gmail.com>
To: grub-devel@gnu.org
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: ../grub-mkimage: error: cannot stat ./sh.mod.
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 31 Aug 2010 20:41:05 -0000

Hello,

Sorry for the stupid question, "sh" was part of my command line...
I removed it and it works now.
I will update the HOW-TO on the URL where I found it :
http://grub.enbug.org/TestingOnMacbook

>../grub-mkimage: error: cannot stat ./sh.mod.
>../grub-mkimage -O x86_64-efi -d . -o grub.efi part_gpt hfsplus fat ext2
>normal sh chain boot configfile linux multiboot

Sorry also for the HTML, GMail sends it this way by default...
I will keep it in mind.

Regards,

metatech

