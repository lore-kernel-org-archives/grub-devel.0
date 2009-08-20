Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MeEHQ-0004tR-Uq
	for mharc-grub-devel@gnu.org; Thu, 20 Aug 2009 16:30:40 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MeEHP-0004qf-26
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:30:39 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MeEHK-0004k8-GD
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:30:38 -0400
Received: from [199.232.76.173] (port=48177 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MeEHK-0004jN-7w
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:30:34 -0400
Received: from xvm-190-8.ghst.net ([217.70.190.8]:47539 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1MeEHI-0002Cz-T9
	for grub-devel@gnu.org; Thu, 20 Aug 2009 16:30:33 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MeEHG-0003RY-9v
	for grub-devel@gnu.org; Thu, 20 Aug 2009 22:30:30 +0200
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh@aybabtu.com>) id 1MeEHF-0007Mj-N5
	for grub-devel@gnu.org; Thu, 20 Aug 2009 22:30:29 +0200
Date: Thu, 20 Aug 2009 22:30:29 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20090820203029.GB28050@thorin>
References: <4A8BDB5B.5000407@labri.fr>
	<200908201008.01687.michael@gorven.za.net>
	<a5d587fb0908200120u631f3ae7o8819e12fad3aa042@mail.gmail.com>
	<200908201033.21202.michael@gorven.za.net>
	<a5d587fb0908200358j1a5a279as4175b322361b261b@mail.gmail.com>
	<4A8D7A47.90704@duboucher.eu> <20090820174705.GA18371@thorin>
	<4A8D9776.9030809@own-hero.net> <20090820200211.GA28050@thorin>
	<4A8DADF3.8040109@own-hero.net>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4A8DADF3.8040109@own-hero.net>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: about smartcards (Re: TPM support status ?)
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
X-List-Received-Date: Thu, 20 Aug 2009 20:30:39 -0000

On Thu, Aug 20, 2009 at 10:11:31PM +0200, decoder wrote:
> Robert Millan wrote:
>>> This is wrong. Smartcards of course have a an interface to interact 
>>> with  them.
>>>     
>>
>> Yes, but it's usually just a button or similar.  It doesn't behave like a
>> computer.
>>   
> What I meant is the software interface. There are crypto protocols to  
> interact with a smartcard and they are similar to the TPM protocols.

Ok, I guess we're losing the big picture.  Maybe I should explain what I
have in mind.

We provide free software.  Software which comes with the freedom to modify,
among others.  We want all users to be able to enjoy this freedom.

In order for free software to be usable by everyone, we need it to be a valid
replacement for proprietary software.  For example, if proprietary software
can read a book, we want free software to be able to read this book too.

HOWEVER, when this proprietary software is being authenticated by a TPM, it
can gain ability to open files that free software cannot.  This scheme can
also be used against other proprietary programs, but it can't be used to
favour free software, simply because it would render it unmodifiable (hence
not free anymore).

So, my concern is that TPM makes it possible for certain parties to ban free
browsers, free document viewers, free media players, etc, from accessing
certain files, websites, or resources in general.

My concern is NOT about people using authentication mechanisms.  Smartcards,
fingerprints, passwords, whatever.  I don't care what they're used for.  I
just care that users can use free software and retain the freedom to
modify it.

>> No, you can't.  What you can do is use the smartcard for authentication
>> in a computer that has been previously rigged against its user.  In this
>> case it is the computer which implements DRM, not the card.
>>   
> The TPM module itself does not implement DRM either... It provides the  
> necessary crypto routines, a smartcard does so too.

It's completely different.  A smartcard can't be used by a third party to
coerce you into installing a specific program.  A TPM can be.

>>   "Either you use this TPM to certify you're running Crippleware Reader
>>    2.0 or you can't read this book"
>>   
> You can use a smartcard as well for that purpose. Crippleware Reader 2.0  
> can cryptographically make sure that the smartcard is attached, and  
> refuse to work otherwise.

I don't care if Crippleware Reader refuses to work.  It's a non-free
application, so refusing to work is not to be unexpected.

However, if I use a free reader, this reader can do everything Crippleware
can do, and more.  We can have it send data to a smartcard, have it signed,
then send it to anyone else, etc.  The smartcard has no way to tell if it's
dealing with the non-free program or not.

> And you can make the Smartcard a requirement  
> to read the book.

Without a TPM, the smartcard can be a requirement to *decrypt* the book.  Once
it's decrypted, I can do anything I like with it, like printing, modifiing,
etc, as long as I'm allowed by law (see "fair use doctrine").

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


