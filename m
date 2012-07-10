Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1SoQsT-0006CZ-FL
	for mharc-grub-devel@gnu.org; Mon, 09 Jul 2012 23:12:41 -0400
Received: from eggs.gnu.org ([208.118.235.92]:54500)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1SoQsQ-0006Bu-0a
	for grub-devel@gnu.org; Mon, 09 Jul 2012 23:12:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1SoQsL-0002Wp-GF
	for grub-devel@gnu.org; Mon, 09 Jul 2012 23:12:37 -0400
Received: from mail-pb0-f41.google.com ([209.85.160.41]:44465)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <richardvoigt@gmail.com>) id 1SoQsL-0002WH-5e
	for grub-devel@gnu.org; Mon, 09 Jul 2012 23:12:33 -0400
Received: by pbbrp2 with SMTP id rp2so22951452pbb.0
	for <grub-devel@gnu.org>; Mon, 09 Jul 2012 20:12:31 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type; bh=5FYYg0qtmhOblOcioFJVnNmO5acoFPRBBgSrEt1hN04=;
	b=TQJTtW80x7aaPAf+UxIm6GdS9dVM7ZzAL1QAl/Z9ICo9spqym9noU3/TgHzrTMFHBP
	TduGct70zX3lrEResfEo/kuaEnPRqFXE5f1umTIEZTqfoCaJGiwW7MSIFhu/MwRQshNS
	0ZH7IxEwSQxPQmSPIT0KBL+NK+cNKsi/OqdTO4iN6ONFbKfjqYC7aRKXtM+c5x6q8Tul
	QKSLfW1gpUTZeMbjkTqCPTVQXLeoRmPDoidyx02LdQUYq7hqaWSbbjhXzZ6fdXx18hrd
	gYMAcJSym+5GKNvYMZKA1C5Mctxou3ziORa7tLNLJqzhOI8K/fbuh5cNz88A7QNsxAtM
	fEwA==
MIME-Version: 1.0
Received: by 10.68.227.195 with SMTP id sc3mr65283389pbc.104.1341889951297;
	Mon, 09 Jul 2012 20:12:31 -0700 (PDT)
Received: by 10.68.196.233 with HTTP; Mon, 9 Jul 2012 20:12:31 -0700 (PDT)
In-Reply-To: <4FFB8AB2.8040801@googlemail.com>
References: <1341873508.37363.YahooMailNeo@web171405.mail.ir2.yahoo.com>
	<CAO_2OxX2mP_Q9U+4TY8EmJSxeDwjg8f4=Xif5bna-SUdNzfO2Q@mail.gmail.com>
	<4FFB8AB2.8040801@googlemail.com>
Date: Mon, 9 Jul 2012 22:12:31 -0500
Message-ID: <CAO_2OxV5s20PHd836NGbESfDhgpKWBm3RnP4oG056F0JsZeT4w@mail.gmail.com>
Subject: Re: Secure Boot. Why don't you take the wind out of their sails?
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
X-Received-From: 209.85.160.41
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
X-List-Received-Date: Tue, 10 Jul 2012 03:12:39 -0000

>> However, your short easy-to-understand summary is incorrect.  The
>> bootloader password doesn't protect against malware, and it offers
>> only a little protection against "anybody taking over your computer".
>> In fact, if some malware rewrote the grub configuration file, it could
>> be quite annoying to recover.
>
> No, you're incorrect. The password is stored IN the grub configuration file.
> So if that person can rewrite the grub configuration file it can rewrite the
> password too (or fully disable it or ...). Thus that protection becomes
> fully INEFFECTIVE. Even if the password were stored in a separate file that
> file could be changed just as well.

You just made my point ;)  Malware can change the bootloader password,
since it's simply stored in a file, making you jump through quite a
number of hoops before being able to use your computer again.


[snip]

>> Finally, the secure boot initiative isn't a threat to open source
>> operating systems.  The computer administrator has to install a signed
>> OS and then enable signature verification in the firmware.  All
>> systems ship with verification disabled, and all the major motherboard
>> manufacturers have indicated that secure boot will always stay an
>> opt-in mechanism.  And even then, the firmware setup utility can be
>> used to once again disable verification, so it isn't even a hindrance
>> to resale of used equipment, as long as the sale is authorized and the
>> configuration is changed.  It might create some barrier to use of
>> stolen equipment, but even then it is likely that clearing the NVRAM
>> by removing the backup battery will gain access.
>
> Nobody's saying that the basic technology which is not exactly new either is
> a threat. But the implementation SecureBoot is. You're misinformed. While on
> x86 systems there's a switch required to disable SecureBoot that same switch
> is NOT ALLOWED for ARM systems
> (https://www.fsf.org/campaigns/secure-boot-vs-restricted-boot/restricted-boot-comic-contest-defend-user-freedom-on-tablets-and-smartphones).
> Please get your facts straight.
> Apart from that even if there is a switch the question remains how easily
> accessible it is going to be? How obvious the need to use it is going to be?
> You're the guy asking for stuff to be simple so that point should be clear
> to you.

Uh no, I'm not "that guy".  I was calling out "that guy" on his claim
that a bootloader password protects against malware, while trying to
be very clear that it isn't the idea of a simple explanation I object
to, but the fact that accuracy was sacrificed.  I was in a meeting
between reading the OP and the time my response went out, I didn't see
the other replies.

>
>> Full-disk encryption
>> is still the best safeguard in case physical security is compromised.
>
> There's still some code loaded and executed before opening the volume. That
> code is responsible for initially decrypting the volume and loading
> something else from within it. Now I say "decrypt" so that means that code
> needs to get credentials from somewhere and if that code were malicious it
> would be given the credentials (as it would appear no different to the user)
> and could use them for anything. No way getting around verification of the
> code unless you have a firmware that supports booting from that volume
> directly but then again the firmware needs to be verified by some means too.
> Imagine you're giving a party and want some sort of entry control. As long
> as you don't verify somebody (code) to be trusted to execute the entry
> control by checking everybody's invite (credentials), there's no way to have
> it invites-only. If you're lacking credentials it won't work and if the
> doorman are untrusted they could not be checking the invites/credentials
> properly. You can't get rid of either one of them completely.

Where did I say otherwise?

