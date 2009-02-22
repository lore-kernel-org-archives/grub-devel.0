Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LbFe5-0007oZ-B8
	for mharc-grub-devel@gnu.org; Sun, 22 Feb 2009 09:49:29 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LbFe3-0007o9-7w
	for grub-devel@gnu.org; Sun, 22 Feb 2009 09:49:27 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LbFe1-0007nx-P0
	for grub-devel@gnu.org; Sun, 22 Feb 2009 09:49:25 -0500
Received: from [199.232.76.173] (port=36674 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LbFe1-0007nu-KF
	for grub-devel@gnu.org; Sun, 22 Feb 2009 09:49:25 -0500
Received: from fg-out-1718.google.com ([72.14.220.152]:9831)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hramrach@gmail.com>) id 1LbFe1-0002fI-1g
	for grub-devel@gnu.org; Sun, 22 Feb 2009 09:49:25 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1796128fgb.30
	for <grub-devel@gnu.org>; Sun, 22 Feb 2009 06:49:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=C5cpMQZozSCafKTocgIJmr79Jc1xWQFtIAadDGabZ+U=;
	b=FOpv/38PPgqqLcsoNUJXuwF4iIj698g1xlcER4mOL+29idvQeJ3u4iWfigaBI81IoB
	pEWkZvLHOJJwPfI+3Fi+Ol8WZSNDti8MCASOTj9MVgJEbOhZ8oZ5qS8znZwrGc3wrb0q
	QLnqVMbgEnIoN7bcKJfAgWST8eCU09Dcq3hs0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=ZSE+FU5Q8csV8Fgjlx+8Y/bQhHHgrakEFzD/j/yIMcTXm2jEhdO5DJKUgiqS+pAlg+
	7oXbpCPXOk1HWoSsOwjG4uwHvKXlWEZjUVW+LnoQxV+HB57CYYpfFsJjZTuOypsPqlfy
	HiDJajmPlFUU7Ogjhudj473g2YVc0IztcPwNw=
MIME-Version: 1.0
Sender: hramrach@gmail.com
Received: by 10.86.70.3 with SMTP id s3mr2296550fga.56.1235314162531; Sun, 22 
	Feb 2009 06:49:22 -0800 (PST)
In-Reply-To: <49A11E82.2040909@gmail.com>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<499DF97E.1080800@student.ethz.ch>
	<f9ca530f0902191703r48015c32h7d54cfac9b32cae3@mail.gmail.com>
	<20090221134607.GJ16068@thorin> <49A00DB7.2080003@student.ethz.ch>
	<20090221143440.GA16682@thorin> <49A0170E.9040908@student.ethz.ch>
	<20090221200844.GC18492@thorin> <gnq9ai$1mq$1@ger.gmane.org>
	<49A11E82.2040909@gmail.com>
Date: Sun, 22 Feb 2009 15:49:22 +0100
X-Google-Sender-Auth: 961431dfbfc3b343
Message-ID: <a5d587fb0902220649j68f5e3f0o532e8190d2fbb379@mail.gmail.com>
From: Michal Suchanek <hramrach@centrum.cz>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: A _good_ and valid use for TPM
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
X-List-Received-Date: Sun, 22 Feb 2009 14:49:27 -0000

On 22/02/2009, phcoder <phcoder@gmail.com> wrote:
> >
> > > In any case, if your attacker is that much determined to archieve their
> goal,
> > > reverse engineering a small chip isn't going to stop them.
> > >
> > Reverse engineering the TPM chip is very costly. And I'm not going to try
> to protect data from NSA or CIA or another three-letter agency.
> >
>  On this you have to trust the manufacturer. Actually you can't know how
> difficult reverse-engineering is before you do. And it's only a matter of
> time before some crypto-hardware geek reverse-engineers it because he was
> bored or a crypto-student does it because it gives him an excellent diploma.
> This is quite possible because universities often have the necessary
> equipment and diploma works are supposed to be long and difficult. At this
> point reading a publication and using its results is trivial. And look at
> reverse-engineered opensource drivers. It's just a matter of obfuscation and
> we already know that it brings no security. If you want to protect your keys
> the only ways is to physically protect them like putting concrete around the
> flash chip

Hmm, so let me collect the data from this discussion:

There is somebody who wants to lock his own computer in software so
that his data is not easily accessible.

For some reason he wants to store the data encrypted in multiple
locations rather than using a simple terminal to retreive the data
over network which makes things needlessly hard.

He can have a custom solution developed for the purpose (like take an
ALIX board and have the BIOS on it customized and have the flash chip
covered with concrete ;-)

He can also use a ready made solution - a board with a TPM chip.

Now I am not sure how secure this solution is. You can usually remove
the battery to reset BIOS password, reflash the BIOS, etc.

Since manufacturers claim (or used to) that you can pry the TPM chip
off your board and it will still work the board is bootstrapped by the
main CPU, not the TPM. This makes it possible to short some pins on
the TPM chip so that is cannot be accessed during boot, boot a virtual
machine, and have the BIOS initialize the chip inside that.

There's also the possibility to remove the RAM from a running computer
given you find out what kind of RAM it uses and get a different
compatible computer.

Generally this shifts the attack from the realm of plain vandalism to
the realm of planned attack which is certainly a bonus.

Still I would rather rely on a custom solution because I would know
exactly what it does. The manufacturers of PC mainboards tend to not
release exact specifications and there are often serious problems.

Still finding the flaw in the particular mainboard would probably take
some non-trivial effort.
If the attacker just wants to break something there would likely be
easier targets. If you are specifically targeted you are doomed. Hire
a security agency to guard your computers so that you can blame them
when the data is stolen.

Now to the TPM support in GRUB.

It appears that if grub supports *any* integrity check of the loaded
software, and the BIOS can make the TPM check GRUB you are set, the
GRUB itself needs not talk to the TPM diractly, it's just a nice
bonus.

And if somebody wanted to lock your computer from you they would ship
it with software that does it, they would not have to rely on GRUB.
Most likely GRUB would not be able to load their system anyway.

This makes the TPM support debate seem quite pointless.

Well, enjoy the flames ;-)

MS


