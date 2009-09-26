Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Mrg3A-0003jO-Q0
	for mharc-grub-devel@gnu.org; Sat, 26 Sep 2009 18:47:32 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Mrg39-0003jD-47
	for grub-devel@gnu.org; Sat, 26 Sep 2009 18:47:31 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Mrg38-0003j0-LC
	for grub-devel@gnu.org; Sat, 26 Sep 2009 18:47:30 -0400
Received: from [199.232.76.173] (port=38213 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Mrg38-0003ix-HA
	for grub-devel@gnu.org; Sat, 26 Sep 2009 18:47:30 -0400
Received: from fg-out-1718.google.com ([72.14.220.158]:35747)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <james.dutton@gmail.com>) id 1Mrg38-0002lM-3B
	for grub-devel@gnu.org; Sat, 26 Sep 2009 18:47:30 -0400
Received: by fg-out-1718.google.com with SMTP id e21so397758fga.12
	for <grub-devel@gnu.org>; Sat, 26 Sep 2009 15:47:29 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:mime-version:received:in-reply-to:references
	:date:message-id:subject:from:to:content-type;
	bh=aznnIcjJRYm0Z7Hpea0u0mpK9H/v+XcVOXzVzo8ND3M=;
	b=FoN1PEmX9bWTRfcyVrzT9w6tuNOi3OmPWXBY6U4E1inhBYiEAdSAJCJNhFzRLNg7Qx
	2hyF+SPy/WOx839sxf851kBUoUFwsGlnS4mXS25W9glC0P9bGfhtiH1UB0ALILA2d+bh
	y/A13tlf3aDkMBhqrR2EF1g/4Jsb2eIgYKJnY=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=mime-version:in-reply-to:references:date:message-id:subject:from:to
	:content-type;
	b=tvd8F1PF19YQR1j/PimKeTkVZH51PCWHrSShply4s6Or7OIdiY+WfNA+ZbjyT9rxaz
	+zcgjyUgXZSQ4uRofv8tyd/oSWbe1CwH1+zOmkhvVJLvJdi7Qcyvub546bs9fyO/ACRN
	ajnT2+rrI+UFFqiqpun9p4ZNaSp6DpPPed5Os=
MIME-Version: 1.0
Received: by 10.86.214.34 with SMTP id m34mr2171177fgg.6.1254005249162; Sat, 
	26 Sep 2009 15:47:29 -0700 (PDT)
In-Reply-To: <4ABE90AA.2010000@gmail.com>
References: <ad2655cb0909260128y1fe1902bm11dcdafebbba8906@mail.gmail.com>
	<20090926085720.GV13423@riva.ucam.org>
	<ad2655cb0909260207h8fc6da3tb23695d1ba39cad9@mail.gmail.com>
	<4ABE2A10.2010302@gmail.com>
	<ad2655cb0909261457p1830bd0cq45b0ce1a62dd5730@mail.gmail.com>
	<4ABE90AA.2010000@gmail.com>
Date: Sat, 26 Sep 2009 23:47:29 +0100
Message-ID: <ad2655cb0909261547k231c672bu31656dae8dcae33e@mail.gmail.com>
From: James Courtier-Dutton <james.dutton@gmail.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Protection of boot sector and embedded area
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
X-List-Received-Date: Sat, 26 Sep 2009 22:47:31 -0000

2009/9/26 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
> James Courtier-Dutton wrote:
>> 2009/9/26 Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>:
>>
>>> It's generally a bad idea to chase grub out of MBR+embed area. It often
>>> results in unreliable configurations. Could you detail your usecase so
>>> we can seek for a bettere solution?
>>>
>>
>> The other thing sitting in the embedded area is a whole disc encryption product.
>> It takes up about 60 sectors of the 64 sectors of the embedded area.
>>
> I guess you speak about truecrypt. In this case the solution I would
> recommend is to make grub load truecrypt's embedding area from a file on
> the disk (it probably can be extracted from truecrypt w/o installing
> booter). It's not a difficult task, just nobody did it yet (volunteers
> are welcome).
> Beware that truecrypt is distributed under a license which has legal
> danger to the end user.
> https://fedoraproject.org/wiki/ForbiddenItems#TrueCrypt
> Of course it's your choice to use it or not but I would suggest to avoid
> such software especially for the data you need to protect

It is not truecrypt.
I would argue that a "full disk encryption" product should be in the
boot sector/embedded area and everything else, even grub should load
after it.


