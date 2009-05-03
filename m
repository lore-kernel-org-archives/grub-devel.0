Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1M0QBf-0007Bn-9i
	for mharc-grub-devel@gnu.org; Sat, 02 May 2009 21:08:11 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1M0QBd-0007B8-B6
	for grub-devel@gnu.org; Sat, 02 May 2009 21:08:09 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1M0QBY-00076B-M8
	for grub-devel@gnu.org; Sat, 02 May 2009 21:08:08 -0400
Received: from [199.232.76.173] (port=43617 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1M0QBY-00075w-I0
	for grub-devel@gnu.org; Sat, 02 May 2009 21:08:04 -0400
Received: from mail-qy0-f116.google.com ([209.85.221.116]:59662)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <forumanarchy@gmail.com>) id 1M0QBY-0003PX-0S
	for grub-devel@gnu.org; Sat, 02 May 2009 21:08:04 -0400
Received: by qyk14 with SMTP id 14so5817616qyk.14
	for <grub-devel@gnu.org>; Sat, 02 May 2009 18:08:03 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=vywGTxOW/xOblVPDqyfb7Ai+qszX3tP9kTqQsXaOWC4=;
	b=h6AiodeusNdl43bAVMvKIIDiBP3UT9OlH15VAlc36VBmfOEscwEWu4CxjazE/uH+Z9
	0M4etAXdYF4onp1HwKaXNMldosdj344eSG1hIgumtMC32mEzcwi96LnacIw0HcLU/CNI
	71WLRbhyDSLIuSVoEOc4AZ/s/R746K+o8OlUs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=L689cy1O8pX94wkbUEq/LcIE6qtgHsyrvawCP3FvoB5MGG0l5bQjVuMtFE8Qeb668t
	1JEThRIszO3dXLOVeQRGazHoWDsD6tR7QvnJ/C9OGaQ3cKZuFbLMqpM12+Xgc9iCOKZa
	NCxJ/xzYMmyHnxoSvC9hzqJh2dlJaaKqs6xTA=
MIME-Version: 1.0
Received: by 10.220.97.213 with SMTP id m21mr7494082vcn.27.1241312883376; Sat, 
	02 May 2009 18:08:03 -0700 (PDT)
In-Reply-To: <7abf96460904220352x1d7fd307v5291a146597507d9@mail.gmail.com>
References: <ca0f59980904121219j4a883257l1394ee0762f076a5@mail.gmail.com>
	<d7ead6de0904211410l4bb03b56gfc95bcced6b4d8fd@mail.gmail.com>
	<7abf96460904220352x1d7fd307v5291a146597507d9@mail.gmail.com>
Date: Sun, 3 May 2009 11:08:03 +1000
Message-ID: <7abf96460905021808l6d135d51v20e69facc9a6b536@mail.gmail.com>
From: Chip Panarchy <forumanarchy@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] FreeBSD 64-bit kernel support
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
X-List-Received-Date: Sun, 03 May 2009 01:08:09 -0000

Hello

After 10-days, do you think it's read to be committed now?

Thanks

On Wed, Apr 22, 2009 at 8:52 PM, Chip Panarchy <forumanarchy@gmail.com> wrote:
>
> Hi
>
> Thanks
>
> Great, I'll be waiting till it's committed!
>
> WOOT
>
> Panarchy
>
> On Wed, Apr 22, 2009 at 7:10 AM, Vladimir Serbinenko <phcoder@gmail.com> wrote:
> > Hello, here is the version with changelog, fix for freebsd_module and
> > licencing corrections.
> > If nobody objects I'll commit it soon
> > Enjoy
> >
> >
> > On Sun, Apr 12, 2009 at 9:19 PM, Bean <bean123ch@gmail.com> wrote:
> >>
> >> Hi,
> >>
> >> This patch allows you to load amd64 freebsd kernel directly, here is an
> >> example:
> >>
> >> set root=(hd0,1,a)
> >> freebsd /boot/kernel/kernel
> >> freebsd_loadenv /boot/device.hints
> >> set FreeBSD.vfs.root.mountfrom=ufs:/dev/ad0s1a
> >> boot
> >>
> >> Test successfully on FreeBSD 7.1 amd64.
> >>
> >> --
> >> Bean
> >>
> >> _______________________________________________
> >> Grub-devel mailing list
> >> Grub-devel@gnu.org
> >> http://lists.gnu.org/mailman/listinfo/grub-devel
> >>
> >
> >
> > _______________________________________________
> > Grub-devel mailing list
> > Grub-devel@gnu.org
> > http://lists.gnu.org/mailman/listinfo/grub-devel
> >
> >


