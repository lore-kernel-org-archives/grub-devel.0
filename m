Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MaXiL-0008Fw-Qi
	for mharc-grub-devel@gnu.org; Mon, 10 Aug 2009 12:27:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MaXiK-0008Ff-8l
	for grub-devel@gnu.org; Mon, 10 Aug 2009 12:27:12 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MaXiE-0008EZ-Tr
	for grub-devel@gnu.org; Mon, 10 Aug 2009 12:27:11 -0400
Received: from [199.232.76.173] (port=59632 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MaXiE-0008EW-O2
	for grub-devel@gnu.org; Mon, 10 Aug 2009 12:27:06 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:36011)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MaXiE-0003bI-88
	for grub-devel@gnu.org; Mon, 10 Aug 2009 12:27:06 -0400
Received: by bwz22 with SMTP id 22so2941948bwz.42
	for <grub-devel@gnu.org>; Mon, 10 Aug 2009 09:27:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=zYSfnIHU67OQe3P4DdEnrRUAIz/EuH4rcE2GOe520B4=;
	b=UEOe0+KY/LLUCZ7EjbvxoLysY8xjSGHQTmDd26xxOEkyHrGMzluccKyx0wQiay2v8H
	GvhKIUcMYkkvdhWhal2QdKdX7jxRfjkgpPiyQ+lqcMYmhxxtBfukf4L0K8jPWOy+Wt1n
	x/KcJHmARs/iDdzwiUgySg14J/u1ho8CC1zpg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=Bf0DsDVzPfW2LoqRta0xzXbKAFZ8FXG5PaT3/XDOMOVRe4fQ1uw1syF1TATkagvxEl
	qK86Om7pCbU2Lcamlpli02Bc8IXo1WnYyDonEW+mxy2lld90I2OGAYVlsdOFC5vefKHs
	v51Zp1xCICXQSnFqnv1bxL4Nphkn/Eks++AZA=
MIME-Version: 1.0
Received: by 10.204.65.16 with SMTP id g16mr6184742bki.37.1249921624972; Mon, 
	10 Aug 2009 09:27:04 -0700 (PDT)
In-Reply-To: <20090810154933.GA11691@riva.ucam.org>
References: <20090810110102.GP11691@riva.ucam.org>
	<20090810114940.GI9344@thorin> <20090810115835.GU11691@riva.ucam.org>
	<20090810151541.GB11134@thorin> <20090810154933.GA11691@riva.ucam.org>
Date: Mon, 10 Aug 2009 18:27:04 +0200
Message-ID: <d7ead6de0908100927x3482ca60q8760ad005b248e04@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Improve handling of "keep" in gfxpayload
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
X-List-Received-Date: Mon, 10 Aug 2009 16:27:12 -0000

>
> I don't think it's relevant to Matthew's argument what GRUB happens to
> use to implement the graphical mode. The only way that Linux can write
> text to the screen in graphical mode is if it has a framebuffer driver
> to do so, which needs some kind of substrate (be that VESA or something
> smarter implemented by KMS); it doesn't matter what mode was previously
> programmed by GRUB.
Framebuffer console works just fine with no KMS if video mode is
already set and video parameters passed. At least technically. Just
that you won't be able to do fancy stuff like acceleration before you
load complete drivers. An example of OS which boots in such mode is
OSX - it continues in the mode set by booter and uses the video for
showing either scroll wheel or text.
>
> --
> Colin Watson =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =A0 =
=A0 =A0 =A0 =A0 [cjwatson@ubuntu.com]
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


