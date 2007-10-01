Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IcRAy-0000Cr-OK
	for mharc-grub-devel@gnu.org; Mon, 01 Oct 2007 15:43:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IcRAw-0000Bq-Tb
	for grub-devel@gnu.org; Mon, 01 Oct 2007 15:43:30 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IcRAv-0000B7-Bo
	for grub-devel@gnu.org; Mon, 01 Oct 2007 15:43:30 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IcRAv-0000B2-9Y
	for grub-devel@gnu.org; Mon, 01 Oct 2007 15:43:29 -0400
Received: from an-out-0708.google.com ([209.85.132.242])
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <morgoth6@gmail.com>) id 1IcRAu-0005J7-UZ
	for grub-devel@gnu.org; Mon, 01 Oct 2007 15:43:29 -0400
Received: by an-out-0708.google.com with SMTP id c25so450658ana
	for <grub-devel@gnu.org>; Mon, 01 Oct 2007 12:43:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=beta;
	h=domainkey-signature:received:received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	bh=uz0QZMmzqWVNtmi0IadwcAzoZAAkkvjfupGp9rt1g4c=;
	b=loVXShV0yR4zLF6RLFggXdQCeJFgjsAORNt5jpek3RB1vUnISp+T4kydZhTOUgscNmqrqsF/JZ6e/e5GnaNaOwUTLAST1pYpAkofrp06ThDatKitB+2VgAUDbxsqllKV/9pqAfUYYNKtEGQrUJfjSgu0xmPQZdFGfoVdyZILeDA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=beta;
	h=received:message-id:date:from:to:subject:in-reply-to:mime-version:content-type:content-transfer-encoding:content-disposition:references;
	b=FdT5y5n6lL4L3tjg5+bVDAl57bvlTYoe/dRr33+K9DRQd4i2tFC0wlLJxlIfKZXhzOOphdJs5yH3lUvmNzXhWZSp7Hkp+fBuBTnkSFIeaAEvR0kOI7NqaAtyoq5eBmaGv5087LdL/jkSdH8EoiyrSFzqAHYSdLwOS5uIqYWy0oo=
Received: by 10.114.88.1 with SMTP id l1mr1280890wab.1191267807127;
	Mon, 01 Oct 2007 12:43:27 -0700 (PDT)
Received: by 10.114.126.17 with HTTP; Mon, 1 Oct 2007 12:43:27 -0700 (PDT)
Message-ID: <8a2a06bb0710011243m38ac71a0t463b6ea56ff19e78@mail.gmail.com>
Date: Mon, 1 Oct 2007 21:43:27 +0200
From: "Marcin Kurek" <morgoth6@gmail.com>
To: "The development of GRUB 2" <grub-devel@gnu.org>
In-Reply-To: <20071001183927.GA10233@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
References: <8a2a06bb0710010357u142f6ba4gb053afde829f0f39@mail.gmail.com>
	<20071001123345.GB20428@thorin>
	<8a2a06bb0710011114l5cc66483vc27b0b83eb3395e1@mail.gmail.com>
	<20071001183927.GA10233@thorin>
X-Detected-Kernel: Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Fixed ieee1275 console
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
X-List-Received-Date: Mon, 01 Oct 2007 19:43:31 -0000

Hell[o]

> Is this a bitmask?  In this case, looks like you aren't using the right
> numbers.  Now GRUB_TERM_SIMPLE_MENU == GRUB_TERM_DUMB | GRUB_TERM_NO_EDIT
> OTOH if that's what you intended, I think it's better to build one macro
> using the others.

Eeeek, why ? The flags are checked using 'flags & <flag>' as I can see
in kern/term.c, then how (1 << 3) can be evaluated as (1 << 1) and (1
<< 2) in this case ?

> This part doesn't look right.  vesa/vga is a whole different history.  At the
> least vesa *does* support unicode.

But both remaps border codes to cp437 and my code change only this
part, the unicode support is still there I does not touch it.

> Please try to avoid cosmetical changes.

Hmmm, I can not see this change in patch in files I have on my hd :/

> Have you verified that grub-emu still builds / works?

It does not build for ieee1275 on cvs because missing util/hostfs.c in
powerpc-ieee1275.rmk, but after adding it builds/runs fine.

> What is 127 normally?  For firmware bugs, we have a flag mechanism so that it
> only affects the buggy firmware.  Check my latest commit to
> kern/powerpc/ieee1275/cmain.c.

It's DEL key. I placed it here as I saw similar thing in
util/console.c and of coz I verified first that both keys (del &&
backspace) are working correctly on ODW && Efika.

-- 
--- Marcin 'Morgoth' Kurek ---


