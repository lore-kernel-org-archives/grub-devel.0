Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OySZQ-0001O2-PZ
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2010 12:53:24 -0400
Received: from [140.186.70.92] (port=35904 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OySZH-0001Lv-MD
	for grub-devel@gnu.org; Wed, 22 Sep 2010 12:53:23 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1OySYq-0004kH-Ds
	for grub-devel@gnu.org; Wed, 22 Sep 2010 12:52:49 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:34243)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1OySYq-0004jt-9c
	for grub-devel@gnu.org; Wed, 22 Sep 2010 12:52:48 -0400
Received: by eyh5 with SMTP id 5so272691eyh.0
	for <grub-devel@gnu.org>; Wed, 22 Sep 2010 09:52:46 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=Ij/PjFP8gtiJtMQRGe5RkdZuQEK/7pC80o17NpBPI3g=;
	b=neHrVqsMfu9+w6QM299Fl1XPjsNlcefuEgh7LE0TI7Bp8hnzSKZpAqmNCvLrxts7My
	GcCbELdv2HhwEuTS1rpLSxtOFBBTg/cMQknmGBk98qpr3JvQkdPxj9I+IfaQ4CXHpRwj
	tEmjrkbpdnmA6ewTPvxK/fyaGGSFzQdm/R+nA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=IJKC2qUWBzDjRgokVoyD7nYJ018GCkb50IrQ+nZjluWHLnflqB4hDCm98cLpJkcSVw
	XBx6aTiDeTyQq/iQ84++wg+n5F+uF9VR6m5V7x+9vFjLk6ylOgQLvoq5AX/hPznHAsS8
	BCVFdHWOTOGsCZBUEMcTkA9V0OXefft6Y3e7g=
MIME-Version: 1.0
Received: by 10.213.21.148 with SMTP id j20mr5635902ebb.77.1285174366521; Wed,
	22 Sep 2010 09:52:46 -0700 (PDT)
Received: by 10.14.122.212 with HTTP; Wed, 22 Sep 2010 09:52:46 -0700 (PDT)
In-Reply-To: <20100922161446.GU8579@caffeine.csclub.uwaterloo.ca>
References: <4C9A249E.2060100@miray.de>
	<20100922161446.GU8579@caffeine.csclub.uwaterloo.ca>
Date: Wed, 22 Sep 2010 18:52:46 +0200
Message-ID: <AANLkTinrEhKnOnFNvcF84YJxWfPOYmRETQ5n9LsjxO5a@mail.gmail.com>
From: Thomas Frauendorfer <thomas.frauendorfer@googlemail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Workaround for usb boot failure on some mainboards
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
X-List-Received-Date: Wed, 22 Sep 2010 16:53:23 -0000

On Wed, Sep 22, 2010 at 6:14 PM, Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:

> Wouldn't that be a bug in the BIOS? =A0Don't go writing to a drive you
> don't know what contains. =A0It could be something other tahn fat16 after
> all (what if it was a linux kernel with a bootheader on it and not a
> filesystem at all?)
>
> Sounds like the BIOS needs fixing badly. =A0Nothing wrong with making
> grub more robust against corrupt filesystems, but it doesn't actually
> fix the bug in the BIOS.

Well, I think I didn't state the problem clearly enough:
The bios doesn't write to the disk, it just changes the value on the
fly when the bootloader is reading the bpb through a bios method.
The workaroud also doesn't change the disk, it only reads the
necessary information from a region the bios doesn't mess up on the
fly...

