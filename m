Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LbQes-0007xk-Sf
	for mharc-grub-devel@gnu.org; Sun, 22 Feb 2009 21:35:03 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LbQeq-0007w3-5l
	for grub-devel@gnu.org; Sun, 22 Feb 2009 21:35:00 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LbQep-0007v2-GE
	for grub-devel@gnu.org; Sun, 22 Feb 2009 21:34:59 -0500
Received: from [199.232.76.173] (port=49809 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LbQeo-0007uu-Mh
	for grub-devel@gnu.org; Sun, 22 Feb 2009 21:34:58 -0500
Received: from fg-out-1718.google.com ([72.14.220.155]:17218)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <florian.idelberger@gmail.com>) id 1LbQeo-0007tK-5U
	for grub-devel@gnu.org; Sun, 22 Feb 2009 21:34:58 -0500
Received: by fg-out-1718.google.com with SMTP id l27so1848724fgb.30
	for <grub-devel@gnu.org>; Sun, 22 Feb 2009 18:34:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:sender:received:in-reply-to
	:references:date:x-google-sender-auth:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	bh=iN8YUd5AEMWFGHVN76xq9Ie8c8KyUIOT4wigMFQMVdg=;
	b=edWgUVrEbVl0iS++hTpoM4i7ZA4gJo3+Eesm9pTUChbE/awcY78+CPpiXCzTdb1v4P
	N+9xepEjkUAaIJs4Iok0tZQJKOcRgwjpZ8y2cd0zTfrQgbYw2W73km0RBw+RwLBzHs+b
	mTVFaJ81dzi1BHiW8NBmkMxLhTmqF4wbiI4S0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:sender:in-reply-to:references:date
	:x-google-sender-auth:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	b=HMCp1V81ZsF2ZhP/2tq9xgvQm10wMRR9iL3IA92WN8MYupjLWKPbn4x0zdk+8RypI0
	lFD5DCbHxmc2rnhSmiDBV7BYb3bPA7VQdTBau4839d80rfsoOdvPgHIrG4rQogHfHobz
	9SY7L8CDUxQPWGyJ7P0fQfjpWStv1hZkhdInQ=
MIME-Version: 1.0
Sender: florian.idelberger@gmail.com
Received: by 10.86.3.12 with SMTP id 12mr1787383fgc.77.1235356496344; Sun, 22 
	Feb 2009 18:34:56 -0800 (PST)
In-Reply-To: <49A1705B.7030702@gmail.com>
References: <f9ca530f0902190943w37b6b6d1pb28d78748607a772@mail.gmail.com>
	<20090221134607.GJ16068@thorin> <49A00DB7.2080003@student.ethz.ch>
	<20090221143440.GA16682@thorin> <49A0170E.9040908@student.ethz.ch>
	<20090221200844.GC18492@thorin> <gnq9ai$1mq$1@ger.gmane.org>
	<49A11E82.2040909@gmail.com>
	<a5d587fb0902220649j68f5e3f0o532e8190d2fbb379@mail.gmail.com>
	<49A1705B.7030702@gmail.com>
Date: Mon, 23 Feb 2009 03:34:56 +0100
X-Google-Sender-Auth: 5c54173b0fd06c7b
Message-ID: <acc911d90902221834u2221526bhb41ca43918fd7b0c@mail.gmail.com>
From: step21 <flo@terrorpop.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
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
X-List-Received-Date: Mon, 23 Feb 2009 02:35:00 -0000

This whole debate made read up a little bit on TPM, for example I
checked http://www.osxbook.com/book/bonus/chapter10/tpm/
(osx book is a very nice resource for mac/os x system internals)
regarding tpms on apple hardware.
Now contrary to what some outdated resources/rumours say, at least all
newer intel mac don't include any tpm at all, the only thing that
definitely did contain one were the developer boxes that were shipped
to apple developer connection subscribers when the transition from ppc
to intel started. Also, I can confirm this for my macbook air, neither
the device tree inside os x or logic board photos from ifixit give any
indication of a tpm chip, also all sources that don't rely on rumours
confirm that apart from developer boxes intel macs don't contain one.
You might say, now, how is that important? Well, I don't know about
current i386/bios boards, for once because there are so many and
because I don't intend to buy one in the near future, but how
widespread is the use of tpm chips nowadays, especially considering
the thing hardly counts as a new development any more? I think this is
important to include in those ideologic discussions, especially cause
if  there is one company that I think would try to lock their hardware
down as much as possible using something like a tpm, it's apple, but
they don't. Also, all the annoying things like drm or this copy
protection thing for displays (don't know what it's called atm, where
all possible without a tpm.
So, how widespread are builtin tpms for normal pc boards?
As for osx86, they have a really old wiki page about tpm, but a
current comment I found said more or less to patch a current version
of os x to run on normal hardware you just have to "patch out efi with
1-2 nops and hardocde the fsb with another 1-2 nops"
http://www.insanelymac.com/forum/index.php?showtopic=3D65786
Just found this interesting ...

On Sun, Feb 22, 2009 at 4:33 PM, phcoder <phcoder@gmail.com> wrote:
>> For some reason he wants to store the data encrypted in multiple
>> locations rather than using a simple terminal to retreive the data
>> over network which makes things needlessly hard.
>
> He perhaps needs important amount of computing power. And in his case "al=
l
> in centre" may require too much bandwidth
>>
>> Now I am not sure how secure this solution is. You can usually remove
>> the battery to reset BIOS password, reflash the BIOS, etc.
>
> Many boards save the data in flash memory so removing power won't reset
> password. Second flash chip if it's dedicated can be covered with concret=
e
> too and resetting pins can be removed. Besides with coreboot everything t=
his
> can be well controlled - you can embed the config to flash.
>>
>> Since manufacturers claim (or used to) that you can pry the TPM chip
>> off your board and it will still work the board is bootstrapped by the
>> main CPU, not the TPM. This makes it possible to short some pins on
>> the TPM chip so that is cannot be accessed during boot, boot a virtual
>> machine, and have the BIOS initialize the chip inside that.
>>
> It would require some modifications to virtual machine to skip some
> initilisation but is entirely possible and needs to be done only once to
> cover 99% of motherboards
>>
>> There's also the possibility to remove the RAM from a running computer
>> given you find out what kind of RAM it uses and get a different
>> compatible computer.
>
> concrete :)
>>
>> Generally this shifts the attack from the realm of plain vandalism to
>> the realm of planned attack which is certainly a bonus.
>>
>> Still I would rather rely on a custom solution because I would know
>> exactly what it does. The manufacturers of PC mainboards tend to not
>> release exact specifications and there are often serious problems.
>>
>> Still finding the flaw in the particular mainboard would probably take
>> some non-trivial effort.
>
> There are only few kinds of tpm chips so it's enough that someone cracks
> =A0the corresponding ship to make the attack trivial. As a matter of fact=
 few
> year from now it may be easier to get a universal reader for all tpm chip=
s
> then a reader for a specific flash chip
>>
>> If the attacker just wants to break something there would likely be
>> easier targets. If you are specifically targeted you are doomed.
>
> Yes. Once an attacker has the device he is able to retrieve all the data =
in.
> Only putting physical obstacles may slow the attacker down. And I doubt t=
hat
> a cost of such operation can be over $10000 no matter what protection you
> use.
>>
>> Now to the TPM support in GRUB.
>>
>> This makes the TPM support debate seem quite pointless.
>>
> It isn't. Supporing tpm may help it becoming widespread, commonplace and
> acceptable, exactly what we try to avoid
>
> Regards
> Vladimir 'phcoder' Serbinenko
>
>
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>


