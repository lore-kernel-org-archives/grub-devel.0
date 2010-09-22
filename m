Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OyVP3-0006O5-DR
	for mharc-grub-devel@gnu.org; Wed, 22 Sep 2010 15:54:53 -0400
Received: from [140.186.70.92] (port=47670 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OyVP0-0006Mi-Ku
	for grub-devel@gnu.org; Wed, 22 Sep 2010 15:54:51 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1OyVOz-0006ah-7Y
	for grub-devel@gnu.org; Wed, 22 Sep 2010 15:54:50 -0400
Received: from mail-ey0-f169.google.com ([209.85.215.169]:35353)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <thomas.frauendorfer@googlemail.com>)
	id 1OyVOz-0006aY-2A
	for grub-devel@gnu.org; Wed, 22 Sep 2010 15:54:49 -0400
Received: by eyh5 with SMTP id 5so341699eyh.0
	for <grub-devel@gnu.org>; Wed, 22 Sep 2010 12:54:48 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=XbKi8XQiWtOl+fhxEZoF7iUdi1nePjSZl0iEH0ETZ6c=;
	b=Hh3K18D2++WHNPIyog3wfDEOqZWqKTIqO2JmtAk6uiItcwdlKr1d+dCixeCVT1WWgt
	hANBqgvPeGGBDEuSPDbCyQlfv82cSFBLZ9GNLJPLNCRxsHEO/2ZIduStRJRxwrXCkPf0
	aMLhZ2AL9CjtYdmORoXPbplYnAgMsqE+Lf8wE=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=PE3WGZmPj8n8POJwuHdedYPdWG1Hbg1uhaMLGDZ8D43pr5FHiCgjS0wpFw6GaEyLBX
	n/0Ggv58zspfcgv1U9+mLEt17eJ7/+ZLxqj1y45cxIPB5sxy7ZraNc3dAHRyy3nNTETC
	Auy/DY8If0Q44w4CVG9+3HuN2GQgEzQ/JdjDM=
MIME-Version: 1.0
Received: by 10.213.34.148 with SMTP id l20mr1254964ebd.1.1285185287891; Wed,
	22 Sep 2010 12:54:47 -0700 (PDT)
Received: by 10.14.122.212 with HTTP; Wed, 22 Sep 2010 12:54:47 -0700 (PDT)
In-Reply-To: <20100922174532.GY8579@caffeine.csclub.uwaterloo.ca>
References: <4C9A249E.2060100@miray.de>
	<20100922161446.GU8579@caffeine.csclub.uwaterloo.ca>
	<AANLkTinrEhKnOnFNvcF84YJxWfPOYmRETQ5n9LsjxO5a@mail.gmail.com>
	<20100922174532.GY8579@caffeine.csclub.uwaterloo.ca>
Date: Wed, 22 Sep 2010 21:54:47 +0200
Message-ID: <AANLkTinP03yx32LnTZGqD1-bohcDvGgpWgKmhQZP8P-H@mail.gmail.com>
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
X-List-Received-Date: Wed, 22 Sep 2010 19:54:51 -0000

On Wed, Sep 22, 2010 at 7:45 PM, Lennart Sorensen
<lsorense@csclub.uwaterloo.ca> wrote:
> On Wed, Sep 22, 2010 at 06:52:46PM +0200, Thomas Frauendorfer wrote:
>> Well, I think I didn't state the problem clearly enough:
>> The bios doesn't write to the disk, it just changes the value on the
>> fly when the bootloader is reading the bpb through a bios method.
>> The workaroud also doesn't change the disk, it only reads the
>> necessary information from a region the bios doesn't mess up on the
>> fly...
>
> Still a bug. =A0It can NOT assume things about what is being booted.
> Don't assume FAT16 unless you checked explicitly that it is FAT16.

I know, that a bios must not assume anything about a file system it
hasn't checked. But it does and I can't change that and because of
that bug booting from an usb-stick fails on that mainboard (and most
likely a few others at well).

