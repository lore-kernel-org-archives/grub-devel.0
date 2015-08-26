Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1ZUe4h-0003pP-Rz
	for mharc-grub-devel@gnu.org; Wed, 26 Aug 2015 13:01:23 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:58517)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1ZUe4f-0003nh-4B
	for grub-devel@gnu.org; Wed, 26 Aug 2015 13:01:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1ZUe4e-0001Bo-80
	for grub-devel@gnu.org; Wed, 26 Aug 2015 13:01:21 -0400
Received: from mail-ig0-x233.google.com ([2607:f8b0:4001:c05::233]:35812)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <fedora.dm0@gmail.com>) id 1ZUe4e-0001Bi-2e
	for grub-devel@gnu.org; Wed, 26 Aug 2015 13:01:20 -0400
Received: by igbjg10 with SMTP id jg10so45536880igb.0
	for <grub-devel@gnu.org>; Wed, 26 Aug 2015 10:01:19 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:cc:content-type;
	bh=njpb3omNkeoAb9Jcz9D6dMyhFQrEUP7AcjCgb/JNKLw=;
	b=OQSt/9csnhf7BAUC6omVCGmwwUsAzFa1WGhb5EmclMb+YLrqSFwC1fVv1uFlhvu0nA
	+6jovBHLYUT2BgHZndCyAaSpcyGpLV83esIlReKdWnP5PNEfpsh26DWOb0iGI2rNsgS6
	YyVv2Y8ERTbQCQCgjhBOCWneo878WhtOipZ32jyzJVUjXmTe/M8cv4L4tBuc3Aw2n2qW
	kefHsmAj0oco5Cnr9NixCX2GuX9EI9ecboJQSrGGV2oY011CK8OvmzApW+4aZEtdh06E
	bhhT0QefXFB5LbFI9wkBTV0DgPGsab7YSfGSztEE6DtpdkfEfc+LPKLmQ/ueIs+3nSAh
	08mg==
MIME-Version: 1.0
X-Received: by 10.50.47.70 with SMTP id b6mr11987415ign.59.1440608479384; Wed,
	26 Aug 2015 10:01:19 -0700 (PDT)
Received: by 10.107.10.167 with HTTP; Wed, 26 Aug 2015 10:01:19 -0700 (PDT)
In-Reply-To: <CAA91j0Wa-jt6SnjT64Z7nP5D_yHRyai1ydrFK7NxBNsTzJw=Kw@mail.gmail.com>
References: <87a8tsnf2n.fsf@gmail.com>
	<CAA91j0Wa-jt6SnjT64Z7nP5D_yHRyai1ydrFK7NxBNsTzJw=Kw@mail.gmail.com>
Date: Wed, 26 Aug 2015 13:01:19 -0400
Message-ID: <CAEvUa7mC9p+Osvkdke5htAUu_+zqYLuxka3ddWOcuUCMy=tawA@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] Add support for SMBIOS3 entry point structures
From: David Michael <fedora.dm0@gmail.com>
To: Andrei Borzenkov <arvidjaar@gmail.com>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:4001:c05::233
Cc: The development of GNU GRUB <grub-devel@gnu.org>,
	Vladimir Serbinenko <phcoder@gmail.com>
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
X-List-Received-Date: Wed, 26 Aug 2015 17:01:22 -0000

On Fri, Aug 21, 2015 at 8:12 AM, Andrei Borzenkov <arvidjaar@gmail.com> wrote:
> On Sun, Aug 16, 2015 at 5:26 AM, David Michael <fedora.dm0@gmail.com> wrote:
>>  grub-core/commands/efi/loadbios.c    | 18 ++++++++++++++---
>
> I am not sure we want to touch it. From what I could gather it had
> been used as workaround for lack of proper EFI support in Linux kernel
> long ago and it is unlikely any system that required it would have
> SMBIOS v3.
>
>>  grub-core/commands/efi/lsefisystab.c |  1 +
>>  grub-core/efiemu/i386/pc/cfgtables.c | 38 ++++++++++++++++++++++++++----------
>
> More or less the same. efiemu is used for (assuming it is still used
> by anyone) for Apple systems only, so unless Apple actually supports
> SMBIOS v3 it is probably better to leave it.

I haven't tried any recent Apple systems, but in my quest to find v3
hardware, I looked at a MacBook Air from a generation or two ago.  It
only supported v2.4.

Do you want an updated patch, or is this usable with those files'
changes deleted?

Thanks.

David

