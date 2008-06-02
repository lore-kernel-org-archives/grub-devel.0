Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1K3Avu-0000oC-Rr
	for mharc-grub-devel@gnu.org; Mon, 02 Jun 2008 10:22:46 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1K3Avt-0000lY-Al
	for grub-devel@gnu.org; Mon, 02 Jun 2008 10:22:45 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1K3Avr-0000je-GG
	for grub-devel@gnu.org; Mon, 02 Jun 2008 10:22:44 -0400
Received: from [199.232.76.173] (port=40358 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1K3Avr-0000jZ-Ab
	for grub-devel@gnu.org; Mon, 02 Jun 2008 10:22:43 -0400
Received: from ti-out-0910.google.com ([209.85.142.185]:61841)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bean123ch@gmail.com>) id 1K3Avr-0004f5-4V
	for grub-devel@gnu.org; Mon, 02 Jun 2008 10:22:43 -0400
Received: by ti-out-0910.google.com with SMTP id u5so354881tia.10
	for <grub-devel@gnu.org>; Mon, 02 Jun 2008 07:22:40 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=GMPHIpPyjcaD7KfV4IRsG7PcvCtJR29R5yS9AFoXUxc=;
	b=CBdUlp8RVAGOPNSI7OiYz5oGkB3ABPYXMlEIERa+d2+FRw0viQxVGeo69AQdNBseTXSsIRtE8LlMYACKmd4R1pAWnZI/XyopUCSllOmcws87Vay1n2zyXNJEa2x+P7KjmPTHae20X9UyTk57d8PLKnjid8upXzhTz3naGtk9qPQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=M3ZdhKwyah6dMCszjI0mPVAovxAmnfBGpOIX0woN6YtqsoQjmwlfwk0Y/vD5YJEhpW3kHg0B2Oe4wL4Z/XhqR9yu0Xz/rlKWGnF2gZINEGBVOWlLp11ckxKvyUYYnkQRq4MJLVlyqGqRqBiZ2XpgN/Mg+Oah6WUZPvSGFOa6Tn4=
Received: by 10.110.14.12 with SMTP id 12mr1408018tin.31.1212416559984;
	Mon, 02 Jun 2008 07:22:39 -0700 (PDT)
Received: by 10.110.16.5 with HTTP; Mon, 2 Jun 2008 07:22:39 -0700 (PDT)
Message-ID: <ca0f59980806020722o69c5d6abk805cffb2d2b6ab28@mail.gmail.com>
Date: Mon, 2 Jun 2008 22:22:39 +0800
From: Bean <bean123ch@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <g20uqh$djc$1@ger.gmane.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <g20uqh$djc$1@ger.gmane.org>
X-detected-kernel: by monty-python.gnu.org: Linux 2.6 (newer, 2)
Subject: Re: grub_term.checkkey behaviour in GRUB2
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
X-List-Received-Date: Mon, 02 Jun 2008 14:22:45 -0000

On Mon, Jun 2, 2008 at 10:07 PM, Patrick Georgi <patrick@georgi-clan.de> wrote:
> Hi,
>
> I'm working on a multiplexer terminal device (which sends requests to
> several terminals in the backend, eg. console and serial in parallel) and
> ran into different behaviour in checkkey on console and serial.
>
> console's checkkey consumes the keypress it returns (if there is one),
> serial's doesn't. What's the intended behaviour?

I think the checkkey shouldn't consume key, as the name suggest.
getkey is the one that actually reads the key. But anyway, I could
have some major work on the console interface recently, so you may
want to wait a while before making changes.

BTW, are you working on coreboot ? I remember something wrong about
the elf program header or whatever, is that fixed now ?

-- 
Bean


