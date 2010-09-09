Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1OtW1O-0005a6-9X
	for mharc-grub-devel@gnu.org; Wed, 08 Sep 2010 21:33:50 -0400
Received: from [140.186.70.92] (port=48955 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1OtW1K-0005YI-HT
	for grub-devel@gnu.org; Wed, 08 Sep 2010 21:33:49 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OtW1I-0007f8-VL
	for grub-devel@gnu.org; Wed, 08 Sep 2010 21:33:46 -0400
Received: from mail-bw0-f41.google.com ([209.85.214.41]:41443)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <btrotter@gmail.com>) id 1OtW1I-0007ez-QJ
	for grub-devel@gnu.org; Wed, 08 Sep 2010 21:33:44 -0400
Received: by bwz6 with SMTP id 6so854032bwz.0
	for <grub-devel@gnu.org>; Wed, 08 Sep 2010 18:33:43 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:received:in-reply-to
	:references:date:message-id:subject:from:to:content-type;
	bh=tjItFm7TQdMrvIext2IsCXgQj8UMeOzRNWzi5I6lgmo=;
	b=ncEIbJuvIeAeegVuvKhStmiWTP+LYyDrt2/I1EREDk19qln6AEgX0+Owj/UG1WS5oa
	dwPErSHC9X78jo9C4EP8SfpWoqPuSL7mrsdqwEXEMURx37eOfXP94UeLNTiQLamPch7y
	ezmC80dUQG2/Jk+nGZws2X6DygU2sZyGdtWtw=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=LresO5+5bkj09VDoqVx0RhLiqCjKcInEbbuz3tVUrv+iQStl5nvsimUhhudG2SClN9
	GD81/CDiLoYqebFD3gIZZs5teEk0yBU/DwF8jrID1yyDRVXsneLe15RRSNZJKKBzraF1
	npmbMMqebY5X7jCbtPtrxCm/yWAxC+PZlyfvw=
MIME-Version: 1.0
Received: by 10.204.2.140 with SMTP id 12mr280025bkj.100.1283996023739; Wed,
	08 Sep 2010 18:33:43 -0700 (PDT)
Received: by 10.204.74.197 with HTTP; Wed, 8 Sep 2010 18:33:43 -0700 (PDT)
In-Reply-To: <20100908200020.676f739a@gmail.com>
References: <20100907234220.54cf8040@gmail.com>
	<AANLkTimQiGZarAOki_GNeipJLzkxd_dF3Gqu-=3c_Ypw@mail.gmail.com>
	<AANLkTikkOJAJftfOxj2U=UBJWuYjVri+gfLeU0v4NrxM@mail.gmail.com>
	<20100908194745.3960661e@gmail.com> <4C8813AB.4070206@gmail.com>
	<20100908200020.676f739a@gmail.com>
Date: Thu, 9 Sep 2010 11:03:43 +0930
Message-ID: <AANLkTi=uzvp9aTapNfG4O_3a-bY3Gx8ws6fzc2QjUch=@mail.gmail.com>
From: Brendan Trotter <btrotter@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: LiveCD bootloader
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
X-List-Received-Date: Thu, 09 Sep 2010 01:33:49 -0000

Hi,

On Thu, Sep 9, 2010 at 8:30 AM, Teresa e Junior <teresaejunior@gmail.com> wrote:
> What do you mean with that? Let us suppose, I set:
>
> GRUB_GFXMODE=1280x800,1024x768,640x480
>
> and if the hardware supports the first, it will use the first, and so
> forth?

Not all of my previous assumptions were obsolete (and this time I
checked the source code for GRUB2 to make sure).

If the video card and software supports the first video mode then GRUB
will use the first video mode; regardless of whether or not the
monitor itself supports the video mode.

This means that: for the monitors I have here; for the newest 3 (LCD)
monitors you'll get 1280x800 and it will work fine (although probably
a little blurry due to not using the native resolution of any of the
monitor's); for the largest CRT you'll probably get a squashed image
that might still be readable (within the monitors maximum frequency,
but unsupported aspect ratio); for the next CRT you'll get a black
screen with an error message from the on screen display; for the next
2 CRTs you'll get an unreadable (flickering/rolling) mess; and for the
last monitor (a very old CRT) you'll probably cause permanent damage.


Cheers,

Brendan

