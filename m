Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KwrV7-0006Rk-GO
	for mharc-grub-devel@gnu.org; Sun, 02 Nov 2008 23:57:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KwrV5-0006RO-4O
	for grub-devel@gnu.org; Sun, 02 Nov 2008 23:57:15 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KwrV3-0006RC-NJ
	for grub-devel@gnu.org; Sun, 02 Nov 2008 23:57:13 -0500
Received: from [199.232.76.173] (port=42168 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KwrV3-0006R9-JG
	for grub-devel@gnu.org; Sun, 02 Nov 2008 23:57:13 -0500
Received: from fg-out-1718.google.com ([72.14.220.158]:35106)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <pxwpxw8@gmail.com>) id 1KwrV3-0007rY-68
	for grub-devel@gnu.org; Sun, 02 Nov 2008 23:57:13 -0500
Received: by fg-out-1718.google.com with SMTP id l26so2275388fgb.30
	for <grub-devel@gnu.org>; Sun, 02 Nov 2008 20:57:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to
	:subject:in-reply-to:mime-version:content-type
	:content-transfer-encoding:content-disposition:references;
	bh=XBEf6gtHLFumXT+JjmYAM/Zlv5/Ec1mA2MxRZ/A3U2A=;
	b=dxhwABn1Ku5rwV9bCIi8Tbfd+Qipy4hCnthH33Enxhg6WOkYM2JkslKybEVMkraCWz
	pdjVO2ixgAlA2pI752dPhTfotTJ/zcNdUKOF63XhXfpvVnNYyzK4+EkyP7bHtZbCr/1I
	y1Le7d+Y9jmFOqMtMN7PxP8RJ5L4bYX3uCxEo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version
	:content-type:content-transfer-encoding:content-disposition
	:references;
	b=MKR5O/mMA/P2kNk0E61oHts2D/1QwTzf6pNRCb4fsw8xFtog5qBVmb+rsmne9yqIZT
	ElesvJUNvbfLgnjQlwg6NHguGSUogOHj4qpzcPacUgcBbF2002KgfjQN3684G5Wj05vk
	ip471BZVMTHV+S+tnK1upy6ZdRTSLkUpEl1oM=
Received: by 10.181.227.9 with SMTP id e9mr1727221bkr.133.1225688231269;
	Sun, 02 Nov 2008 20:57:11 -0800 (PST)
Received: by 10.181.28.4 with HTTP; Sun, 2 Nov 2008 20:57:11 -0800 (PST)
Message-ID: <48f46e890811022057m659b1676jac4ce082d943fa76@mail.gmail.com>
Date: Mon, 3 Nov 2008 15:57:11 +1100
From: "peter cros" <pxwpxw8@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20081102184142.GA25637@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <87y711o7z5.fsf@jidanni.org> <20081101124610.GB14721@thorin>
	<20081102170730.GA20848@nubol.oskuro.net>
	<20081102184142.GA25637@thorin>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: pager=1 as default? (Re: too many commands,
	"help" output rolls of screen)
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
X-List-Received-Date: Mon, 03 Nov 2008 04:57:15 -0000

Not yet, its not perfect just yet.

For me on an apple efi macbook, pager=1 works very nicely on grub-efi
(I did not know about it before), and can be unset, and it is great.

But for grub ieee1275 on an apple ibookG4, it is useful, but has some
erratic behaviour (garbling screen) and does not turn off with 'unset
pager', so you don't want to be stuck with it.

I don't know about grub-pc.


On Mon, Nov 3, 2008 at 5:41 AM, Robert Millan <rmh@aybabtu.com> wrote:
> Since this was intentional, I'd like to know what others (specially the
> maintainers) think about this before proposing that it is changed...
>
> --
> Robert Millan
>
>  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
>  how) you may access your data; but nobody's threatening your freedom: we
>  still allow you to remove your data and not access it at all."
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>

peter cros


