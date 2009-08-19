Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MdriW-0004lZ-Op
	for mharc-grub-devel@gnu.org; Wed, 19 Aug 2009 16:25:08 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MdriV-0004lR-DI
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:25:07 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MdriP-0004lD-VF
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:25:06 -0400
Received: from [199.232.76.173] (port=54506 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MdriP-0004l9-NB
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:25:01 -0400
Received: from mail-bw0-f222.google.com ([209.85.218.222]:57660)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MdriP-0000Lk-AC
	for grub-devel@gnu.org; Wed, 19 Aug 2009 16:25:01 -0400
Received: by bwz22 with SMTP id 22so4261398bwz.42
	for <grub-devel@gnu.org>; Wed, 19 Aug 2009 13:25:00 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type
	:content-transfer-encoding;
	bh=gZ7CD5rDi4BsY1TSmy/E44wSvedvxSNhIhunX3sRZRQ=;
	b=T2uXhzH2PBPqWXrjMykl92gWh7Hkbwzb8NU/zgvLUOrZtgP/v8Ccuw6j1afJDUXxtj
	wdjBW4mutuZ6b8tH/V86AkycG2yuVOZbY7fhEcXAgydNvKWx0uc0HVzSZTciNW9dY8gp
	2d+F9cxAu0nLwjAnJxAItnnYP2oCtquEd4ilI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type:content-transfer-encoding;
	b=v7pgvTpFwVHNelAwYFO3sVWZ+0dbQhAhTSGiFaBLixf5Lxf42gVVV2hYxncVDv2EYf
	H3UHiN2oB8Fwsk0FCT9ryAqKA/uQFmR3DRa/9lTflmfaDJyPuCLmpk8KcwlRx4fUZcme
	DsGG09IDpqO/axbMxKXDoTZWGIMGh65NYe/i4=
MIME-Version: 1.0
Received: by 10.204.10.135 with SMTP id p7mr5320729bkp.69.1250713500412; Wed, 
	19 Aug 2009 13:25:00 -0700 (PDT)
In-Reply-To: <20090819201340.GG3561@mammon.mene.za.net>
References: <4A8BDB5B.5000407@labri.fr>
	<200908191425.29202.michael@gorven.za.net>
	<d7ead6de0908190542n43cf75aas7f69a5863666ef6c@mail.gmail.com>
	<200908191524.42432.michael@gorven.za.net>
	<4A8C1DED.7030501@isaac.cedarswampstudios.org>
	<4A8C3577.2060104@duboucher.eu>
	<d7ead6de0908191101t2960f683lf960673228263378@mail.gmail.com>
	<4A8C4645.1040301@duboucher.eu>
	<d7ead6de0908191148vf8b02dese1fd323c8ff4add3@mail.gmail.com>
	<20090819201340.GG3561@mammon.mene.za.net>
Date: Wed, 19 Aug 2009 22:25:00 +0200
Message-ID: <d7ead6de0908191325j2c4bed9ela14332828d7cadab@mail.gmail.com>
From: "Vladimir 'phcoder' Serbinenko" <phcoder@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: TPM support status ?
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
X-List-Received-Date: Wed, 19 Aug 2009 20:25:07 -0000

>
> 99% of people with this use case are not going to put their BIOS chip in
> concrete. Configuring a TPM chip a lot easier.
>
98% of people in this case don't really care if they are secure or not.
>>> I keep trusting it because
>>> the TPM tells me it hasn't been altered on my computer by nasty people.
>>>
>> Suppose even that TPM or XYZ can ensure software isn't tampered at
>> all. Attacker can alter your hardware instead. It just changes the way
>> your computer is attacked, not the result. As a matter of fact
>> hardware attacks are now more widespread in these considerations.
>
> Yes -- the whole point is to make it more difficult and require more
> resources.
What ressources do you suppose your attacker have?
>> Then I wait that you enter you password and leave machine unattended
>> and execute my cold boot attack. If you never left machine unattended
>> you don't need a chip to ensure the integrity.
>
> That's a completely different issue which you don't have a solution to
> either.
>
And which makes all the hassle around TPM worth nothing


-- 
Regards
Vladimir 'phcoder' Serbinenko

Personal git repository: http://repo.or.cz/w/grub2/phcoder.git


