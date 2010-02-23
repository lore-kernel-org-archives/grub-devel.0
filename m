Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Njisr-0003l3-6p
	for mharc-grub-devel@gnu.org; Mon, 22 Feb 2010 19:44:17 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Njisp-0003kb-CB
	for grub-devel@gnu.org; Mon, 22 Feb 2010 19:44:15 -0500
Received: from [140.186.70.92] (port=40667 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Njisf-0003i7-PG
	for grub-devel@gnu.org; Mon, 22 Feb 2010 19:44:14 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NjisU-0007U1-If
	for grub-devel@gnu.org; Mon, 22 Feb 2010 19:44:05 -0500
Received: from mail-fx0-f222.google.com ([209.85.220.222]:51236)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <richardvoigt@gmail.com>) id 1NjisU-0007Te-7O
	for grub-devel@gnu.org; Mon, 22 Feb 2010 19:43:54 -0500
Received: by fxm22 with SMTP id 22so3210382fxm.26
	for <grub-devel@gnu.org>; Mon, 22 Feb 2010 16:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=4sH4CNJlZxnqSi3KGehlNDBYviFzNgstUyFw67/ZKSY=;
	b=QqAC/pRPRaLO9M/gWvxSw1rzEhDU9AVr3t+Cdo24cAt9vdseTI9AY/4Hnij2X+b+/p
	TCXe7x56VibkzS0xGj2etJ2LF12n5vmrAOA/+5/g9HPPar3+HEyFjgxDDHgcK7UNT2UL
	ojqGIugeT8n9ALUMcEpwK4pFHmJ+mWr/BenDs=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=gqrs9KAw7mpG0699SvzHWmciVayxpX8U/e8l1hVHY7UfUHALfyj9ry7cB9KQG7MjAb
	5/TBC4Phk4zBsaXuXgUN8pogKwTwaT1/UQEBg1GLHEpIt+ETELOXVpYFNIm0QjayMa+N
	OOqCxTIfj5ycqwR96WmnNFXXpWJB+B6r8gJxE=
MIME-Version: 1.0
Received: by 10.239.189.14 with SMTP id r14mr1682225hbh.121.1266885832113; 
	Mon, 22 Feb 2010 16:43:52 -0800 (PST)
In-Reply-To: <4B8305CF.8020009@isaac.cedarswampstudios.org>
References: <fecbf8581002210200pe0a4d81n4751042bfc1cf90d@mail.gmail.com>
	<2e59e6971002211238v48a08607rc4bec0c5b9ea88e5@mail.gmail.com>
	<4B8305CF.8020009@isaac.cedarswampstudios.org>
Date: Mon, 22 Feb 2010 18:43:51 -0600
Message-ID: <2e59e6971002221643v18f77fc4y82d9491a0451cfb3@mail.gmail.com>
From: "richardvoigt@gmail.com" <richardvoigt@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Licensing Re: Lead-up message 'Welcome to GRUB!' ...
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
X-List-Received-Date: Tue, 23 Feb 2010 00:44:15 -0000

On Mon, Feb 22, 2010 at 4:31 PM, Isaac Dupree
<ml@isaac.cedarswampstudios.org> wrote:
> On 02/21/10 15:38, richardvoigt@gmail.com wrote:
>>
>> On Sun, Feb 21, 2010 at 4:00 AM, Robo L<robo.om1ld@gmail.com> =C2=A0wrot=
e:
>>>
>>> Hi all,
>>>
>>> Firstly I would like to thank everyone for the reply and Your time.
>>>
>>> I would like to clarify the issue.
>>> First I need to hide the very first Welcom message because I need to hi=
de
>>> GRUB for other users of MS Windows on my PC. I need it only for myself.
>>
>> I'm not entirely certain, but:
>>
>> (1) I think GRUB is licensed under GPLv3 or higher only
>
> yes
>
>> (2) GPLv3 covers what were considered to be loopholes in GPLv2
>> (firmware enforced signature, software-as-a-service)
>> therefore
>
> well, GPLv3 is not identical to GPLv2, but I don't think the differences =
are
> important to this issue.
>
>> (3) Your use of GRUB (copying it into the boot record) requires you to
>> provide your users with notice of their GPL rights to your version of
>> GRUB.
>
> No, I think it probably does not. =C2=A0Firstly, because Robo L may not b=
e
> "conveying" the program (see definition in GPLv3), and if not, cannot
> possibly be violating GPLv3.

You're right, the loophole I mentioned in #2 was plugged in AGPL in a
way that only covers over-the-network use and thus probably not Robo's
scenario.

>
> http://www.fsf.org/licensing/licenses/gpl-faq.html#GPLRequireSourcePosted=
Public
>
> Secondly, even if installing it to the hard disk of a computer that is
> shared between you and other people (or other corporations) is "conveying=
",
> GPLv3 Section 5 says, "d) If the work has interactive user interfaces, ea=
ch
> must display Appropriate Legal Notices; however, if the Program has
> interactive interfaces that do not display Appropriate Legal Notices, you=
r
> work need not make them do so."
>
> I didn't check whether mainstream GRUB interaction displays Appropriate
> Legal Notices. =C2=A0("Welcome to GRUB!" is most certainly NOT an Appropr=
iate
> Legal Notice.) =C2=A0If it doesn't, you're free. =C2=A0If it does, I thin=
k you still

I never meant to suggest that removing the message was forbidden, just
that if there is a requirement to offer source code to the users then
it's pointless to hide the message.

> do not need to display Appropriate Legal Notices until "interactive user
> interfaces" have been activated; say, by typing in the secret code that
> activates them. =C2=A0In section 0. Definitions, "An interactive user int=
erface

Anything that accepts a secret code and responds to it is an
interactive user interface.

> displays =E2=80=9CAppropriate Legal Notices=E2=80=9D to the extent that i=
t includes a
> convenient and prominently visible feature that [says it's GPLed, etc.]. =
=C2=A0If
> the interface presents a list of user commands or options, such as a menu=
, a
> prominent item in the list meets this criterion." =C2=A0I don't see "inte=
ractive
> user interfaces" defined anywhere in the GPL or mentioned in GPL-FAQ, so =
I
> am hardly sure whether a secret password-entry system that only interacts=
 by
> secretly reading a password (and then brings up the "real" interactive
> interface) would count as an interactive interface in its own right that
> must tell the user about itself even when they don't know the password...
> The Affero-GPL is written with further language about interaction, but as=
 I
> guess that the normal GPL wouldn't make a GPL'd SSH server program have t=
o
> break the SSH protocol in order to fulfill Legal Notices, there must be s=
ome
> limits on what is considered "interaction"...
>
> I doubt the GPL was written with surreptitious installation of software o=
n
> other people's computers in mind... well, maybe it was

It definitely covers putting a copy on someone else's computer.  But
Robo said he's installing it on his own computer.  And GPLv3 doesn't
seem to put restrictions on that like AGPLv3 does.

>
>>
>> So one can hardly say that "another user on my PC not venture a guess
>> that there is a GRUB" if you are required to tell them that GRUB is
>> there and offer them the source code.
>>
>>> Richard: redirection is not good idea for me, becouse II need classical
>>> console. I wrote a module with hidden password (secret process - no
>>> response
>>> on console - silent) If match then redirect to boot linux. The nature o=
f
>>> the
>>> process is that another user on my PC not venture a guess that there is=
 a
>>> GRUB and secound linux OS!
>>
>> Security through obscurity is never a good idea and especially not
>> when you have to give away the source code.
>
> You have to give the source code when requested, or distribute it on-disk
> along with the binary... neither of which compromise security here. =C2=
=A0It's

I doubt that putting a copy on a hidden partition satisfies the GPL.
Here, let me sell you some GPL software on a DVD, oh yeah there's an
advertisement video on a second track and the source code is embedded
via stenography.

> not a secret algorithm; it's a secret that GRUB is there at all. (GPLv3
> section 5.d , if obeyed strictly, might break this secret -- but that is
> all).

The secret password to activate GRUB may be in the source code, or
possibly the algorithm for locating it on the disk is.  Using a
one-way hash could fix that problem of course.

>
> Depending what Robo L's threat model is, this "no messages until secret c=
ode
> entered" may be sufficient security. =C2=A0Suppose it's to prevent other =
people
> from giving Robo a hard time about using Linux (they'd never suspect it i=
n
> the first place! Or, they wouldn't mind terribly much if they found out.)=
.
> =C2=A0Or suppose it's part of spying on these people (and getting caught =
means
> Robo runs away but has succeeded in doing some spying in the meantime).

That last one sounds at least as illegal as GPL violation.  In most
places if computer use is being monitored then the user has to be
informed of the possibility.


