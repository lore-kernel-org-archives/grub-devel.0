Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NjIZR-0004pl-NJ
	for mharc-grub-devel@gnu.org; Sun, 21 Feb 2010 15:38:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NjIZP-0004nu-MD
	for grub-devel@gnu.org; Sun, 21 Feb 2010 15:38:27 -0500
Received: from [140.186.70.92] (port=51110 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NjIZP-0004nM-1E
	for grub-devel@gnu.org; Sun, 21 Feb 2010 15:38:27 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NjIZO-0007WD-JF
	for grub-devel@gnu.org; Sun, 21 Feb 2010 15:38:26 -0500
Received: from mail-fx0-f213.google.com ([209.85.220.213]:64522)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NjIZO-0007W3-Ec
	for grub-devel@gnu.org; Sun, 21 Feb 2010 15:38:26 -0500
Received: by fxm5 with SMTP id 5so1858102fxm.9
	for <grub-devel@gnu.org>; Sun, 21 Feb 2010 12:38:25 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=qXIxMsig7cYFreboLBlPA02+YLIm8WU8bZrM4xl+GZg=;
	b=Tkr7zwjgd4gsRdWNLq3KttqN9elgTt92wJi/wWC/5WaE+SFltofv02goI15Ek0nAo8
	2qgMoK7q1boFquu1sy7sGJRSFgVvEUsnyKkT7J8BLpUlqkTtnu2FQjU9GHrA9YUdaQcN
	qhpBsL+PMfMkdzxyNNh8b/zDzj/QBg68k5bOo=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=JoTYjf6Zut0MnbKZjr3XNs8PT57rUYWPSRmfdnnpNVhkvnsGC0ywZY/Pm1fmPcqw75
	otzv8Y4BkvTyiRuwc+Jg4xauCBYU72UJSiyxF1vFmSAsa/X+/OL8HFBVWNlo84jSYLY0
	Gk55ChNP0MHghuGzFUfl+vwYzRfCWB9e5zR30=
MIME-Version: 1.0
Received: by 10.239.177.197 with SMTP id w5mr1460016hbf.79.1266784705112; Sun, 
	21 Feb 2010 12:38:25 -0800 (PST)
In-Reply-To: <fecbf8581002210200pe0a4d81n4751042bfc1cf90d@mail.gmail.com>
References: <fecbf8581002210200pe0a4d81n4751042bfc1cf90d@mail.gmail.com>
Date: Sun, 21 Feb 2010 14:38:25 -0600
Message-ID: <2e59e6971002211238v48a08607rc4bec0c5b9ea88e5@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Lead-up message 'Welcome to GRUB!' inverted text printed
	lowlevel via BIOS ?!?
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sun, 21 Feb 2010 20:38:27 -0000

On Sun, Feb 21, 2010 at 4:00 AM, Robo L <robo.om1ld@gmail.com> wrote:
>
> Hi all,
>
> Firstly I would like to thank everyone for the reply and Your time.
>
> I would like to clarify the issue.
> First I need to hide the very first Welcom message because I need to hide
> GRUB for other users of MS Windows on my PC. I need it only for myself.

I'm not entirely certain, but:

(1) I think GRUB is licensed under GPLv3 or higher only
(2) GPLv3 covers what were considered to be loopholes in GPLv2
(firmware enforced signature, software-as-a-service)
therefore
(3) Your use of GRUB (copying it into the boot record) requires you to
provide your users with notice of their GPL rights to your version of
GRUB.

So one can hardly say that "another user on my PC not venture a guess
that there is a GRUB" if you are required to tell them that GRUB is
there and offer them the source code.

> Richard: redirection is not good idea for me, becouse II need classical
> console. I wrote a module with hidden password (secret process - no response
> on console - silent) If match then redirect to boot linux. The nature of the
> process is that another user on my PC not venture a guess that there is a
> GRUB and secound linux OS!

Security through obscurity is never a good idea and especially not
when you have to give away the source code.


