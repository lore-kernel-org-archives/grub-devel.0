Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lxji2-0008DB-V9
	for mharc-grub-devel@gnu.org; Sat, 25 Apr 2009 11:22:31 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lxji1-0008D5-OO
	for grub-devel@gnu.org; Sat, 25 Apr 2009 11:22:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lxji0-0008Ct-HM
	for grub-devel@gnu.org; Sat, 25 Apr 2009 11:22:29 -0400
Received: from [199.232.76.173] (port=39347 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lxji0-0008Cq-E9
	for grub-devel@gnu.org; Sat, 25 Apr 2009 11:22:28 -0400
Received: from fg-out-1718.google.com ([72.14.220.159]:17144)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <futur.andy@googlemail.com>) id 1Lxjhz-0002yK-Uy
	for grub-devel@gnu.org; Sat, 25 Apr 2009 11:22:28 -0400
Received: by fg-out-1718.google.com with SMTP id l27so312410fgb.7
	for <grub-devel@gnu.org>; Sat, 25 Apr 2009 08:22:25 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
	d=googlemail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=BlaGkE/X5UnWU1/Y9DBAEffHI3PCyBWPna4Y8X/AM1I=;
	b=qngeYgcPmIqyid0jpalec2KggS5U5R7GDiUgdTogwHP2E/D+va6Zw4/ziX7eeA4ThA
	XdiSr7G2XFFq+KFE37XcEl8sYFznCb544w/+xHnAOIHf0B6nTGxc14htLVlunEJ/BIDv
	3fypYXRpFR2J2E6h5XwNB1u5ywHIY7WdB7VR0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=googlemail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=Cf9veEf9aFtVoHquiN+qzo13zwDSMBYSsJUUihVRl2/hP7Qg/JpTcO6yp1ly+Bs/xo
	xDrOqnLJuyG5h6+iLQSWDYlUrdBp5smc4rPVgsKmnydaXvUWkV7bjAfM+IJGBHXqdALH
	RcsYcp8D22YBPguDjIe7veNhEb1q26yJD0fEs=
Received: by 10.86.26.11 with SMTP id 11mr1722067fgz.45.1240672945837;
	Sat, 25 Apr 2009 08:22:25 -0700 (PDT)
Received: from ?192.168.178.55? (p5B0CFA05.dip.t-dialin.net [91.12.250.5])
	by mx.google.com with ESMTPS id d6sm2807905fga.17.2009.04.25.08.22.25
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 25 Apr 2009 08:22:25 -0700 (PDT)
Message-ID: <49F32AAF.7020909@googlemail.com>
Date: Sat, 25 Apr 2009 17:22:23 +0200
From: Andreas <futur.andy@googlemail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090325)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <49F1B95C.2070706@earthlink.net>	<49F1FDC7.90104@earthlink.net>	<1240599155.26226.14.camel@mj>	<49F2312C.4060009@earthlink.net>	<20090424180304.7k2nsudb6s4cgcgc-cebfxv@webmail.spamcop.net>
	<49F31A78.1010507@earthlink.net>
In-Reply-To: <49F31A78.1010507@earthlink.net>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Warnings when building svn2137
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
X-List-Received-Date: Sat, 25 Apr 2009 15:22:30 -0000

BandiPat schrieb:
> Pavel Roskin wrote:
>> Quoting BandiPat <magicpage91@earthlink.net>:
>>
>>> Pavel Roskin wrote:
>>>
>>>> The manuals are generated from the output of the corresponding 
>>>> commands.
>>>> I believe your version of help2man is not working.  I'm going to 
>>>> fix the
>>>> makefile to prevent generation of empty manuals in that case.
>>>> -----------
>>> Thanks Pavel.  Turns out I didn't know about help2man, so did not have
>>> it installed.
>>
>> I didn't realize we would create empty manual pages in that case!  
>> Still, my patch will fix it.
>>
> ---------
> Yep, creates very nice empty manuals!  ;-)  Anyway, if someone hasn't 
> already, it might be a good idea to mention the help2man in your Wiki 
> and/or the Readme within the source.  Maybe something in the Wiki 
> about the programs needed to compile Grub2 the most efficiently?
>
> It works a treat though and now Zenwalk mirrors have it available!
>
> Thanks again.
>
> Oh, has anyone experienced any problems with grub-mkdevicemap when 
> installing Grub2 or updating?  I had one user complain about it 
> segfaulting on his machine, but I've not seen any problems.  This is 
> with svn2137.
I'm experiencing also problems using it, but it's not segfaulting. Using 
a svn2130 build grub-mkdevicemap --no-floppy create a device.map with 
proper content like this:
(hd0) /dev/sda
But a svn2137 build (exactly the same BandiPat uses) creates this 
content, which might not be wrong, but at least the most important part 
my HDD is missing:
(fd0) (null)

Probably this problem was introduced by revision 2133 and obviously 
wasn't fixed in rev 2134 - 2137 and in 2138 - 2140 I can see nothing 
which might fix this.
It would be great if somebody could have a look what could cause this 
problem. Maybe davem as the author of that revision.
If you need any additional information give me a yell and I'll try my 
best to provide it.

Andreas



