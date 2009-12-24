Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NNuqJ-0000zt-JJ
	for mharc-grub-devel@gnu.org; Thu, 24 Dec 2009 16:03:31 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NNuqI-0000zl-8X
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:03:30 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NNuqD-0000t3-O1
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:03:29 -0500
Received: from [199.232.76.173] (port=47801 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NNuqD-0000sy-M5
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:03:25 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44992 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NNuqD-0000kA-3V
	for grub-devel@gnu.org; Thu, 24 Dec 2009 16:03:25 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNuqB-0008S8-Q4
	for grub-devel@gnu.org; Thu, 24 Dec 2009 22:03:24 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NNuqB-0003AA-7h
	for grub-devel@gnu.org; Thu, 24 Dec 2009 22:03:23 +0100
Date: Thu, 24 Dec 2009 22:03:23 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091224210323.GB12122@thorin>
References: <20091206182228.GA15091@pina.cat> <4B1D8E54.5010702@gmail.com>
	<20091221002140.GA8691@pina.cat> <4B2F6704.50107@gmail.com>
	<20091221123734.GE5847@riva.ucam.org> <4B2F9F92.2020203@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <4B2F9F92.2020203@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: gettext: commands/*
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
X-List-Received-Date: Thu, 24 Dec 2009 21:03:30 -0000

On Mon, Dec 21, 2009 at 10:17:22AM -0600, Bruce Dubbs wrote:
> Colin Watson wrote:
>> On Mon, Dec 21, 2009 at 01:16:04PM +0100, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
>>> === modified file 'commands/halt.c'
>>> --- commands/halt.c	2009-12-03 23:07:29 +0000
>>> +++ commands/halt.c	2009-12-21 00:10:33 +0000
>>> @@ -35,7 +35,7 @@ static grub_command_t cmd;
>>>  GRUB_MOD_INIT(halt)
>>>  {
>>>    cmd = grub_register_command ("halt", grub_cmd_halt,
>>> -			       0, "halts the computer.  This command does not"
>>> +			       0, "Halts the computer.  This command does not"
>>>  			       " work on all firmware.");
>>> I would rather say "On *every* firmware."
>>
>> That doesn't sound grammatical to this native speaker, because you use
>> "every" with singular count nouns and "firmware" isn't pluralisable -
>> I'm not sure of its exact grammatical category but it feels like a mass
>> noun to me. Besides, "does not work on all" feels more idiomatically
>> correct than "does not work on every".
>>
>> "All firmware" is definitely better, but you could use "all firmware
>> implementations" if you wanted to be crystal-clear.
>
> I believe it would be also correct to say
>
>  This command does not work on some firmware implementations.

Or maybe we could speak a language a bit closer to the user and say that
this command doesn't work on all computers? :-)

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


