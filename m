Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lsx5l-00007i-Su
	for mharc-grub-devel@gnu.org; Sun, 12 Apr 2009 06:39:13 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lsx5j-00007F-Oa
	for grub-devel@gnu.org; Sun, 12 Apr 2009 06:39:11 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lsx5f-0008UH-Ep
	for grub-devel@gnu.org; Sun, 12 Apr 2009 06:39:11 -0400
Received: from [199.232.76.173] (port=57177 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lsx5f-0008U7-8s
	for grub-devel@gnu.org; Sun, 12 Apr 2009 06:39:07 -0400
Received: from fg-out-1718.google.com ([72.14.220.156]:64888)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Lsx5e-00058i-Oi
	for grub-devel@gnu.org; Sun, 12 Apr 2009 06:39:07 -0400
Received: by fg-out-1718.google.com with SMTP id 19so501420fgg.7
	for <grub-devel@gnu.org>; Sun, 12 Apr 2009 03:39:05 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=n/Qv49sSeiI1RJ67FNyeWClHkSXDzcsRO1yplj+sHBI=;
	b=bA4QIup0Z2iniCNysbl/zcQTO2S1tou3Q+8NlPk9AZI0kAGOdntqYz/ak+3aKOSX7X
	6rMMxYwH7tIblh4LWleKZMcnpeAr1jemeAiU7M4hI2Mkk/wwFf0TzchxmHuHDYQpdaBh
	z9v2jOKKO2bdaiZfWjC0+TYhv54rQiN5WIPFc=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=oHylkGXo67xn0ZBBZ/PLQ26r4S0pjZ7YTNCK60gIOmrKiD0Kn0ozNDc0s/ppKAclGo
	qjCSZuMBki+7gklc3JHxBGLeYhe0/NLY7hopQeH07MvSPjurUgNR9nwUeBa4Zyd2g+lB
	OsmuB5A7DSjuQ4ip0HYHKxWB7s8a2Eo0jTJaI=
Received: by 10.86.65.9 with SMTP id n9mr100232fga.47.1239532745277;
	Sun, 12 Apr 2009 03:39:05 -0700 (PDT)
Received: from ?192.168.1.25? (116-145.62-81.cust.bluewin.ch [81.62.145.116])
	by mx.google.com with ESMTPS id 3sm4607813fge.9.2009.04.12.03.39.04
	(version=SSLv3 cipher=RC4-MD5); Sun, 12 Apr 2009 03:39:04 -0700 (PDT)
Message-ID: <49E1C4CD.7050406@gmail.com>
Date: Sun, 12 Apr 2009 12:39:09 +0200
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090318)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1239486733.3685.3.camel@fz.local>	<7abf96460904111645l6580df86g6de72eb71f291258@mail.gmail.com>	<1239520116.3724.0.camel@fz.local>
	<7abf96460904120012j6b28e053h506cca451fe7f50@mail.gmail.com>
In-Reply-To: <7abf96460904120012j6b28e053h506cca451fe7f50@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] remove BSD partition number from
 install_drive/grub_drive in grub-install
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
X-List-Received-Date: Sun, 12 Apr 2009 10:39:12 -0000

Please, don't bother developers with same request in multiple threads. 
Not only it doesn't help to promote your suggestion but is also 
annoying. I feel it is actually unnice how you push your suggestions 
hardly without offering any help in developement
Chip Panarchy wrote:
> Hi
> 
> Ah, interesting.
> 
> I've been trying to get a feature added to GRUB2 to do with
> FreeBSD-amd64. That is to give GRUB2 the feature which allows for
> direct 'calling' of the 64-bit FreeBSD kernel. GRUB2 currently
> supports only the 32-bit version.
> 
> If you have the skill, and the time, can you please give a go
> implementing the above feature(s)?
> 
> Thanks in advance,
> 
> Panarchy
> 
> On Sun, Apr 12, 2009 at 5:08 PM, Felix Zielcke <fzielcke@z-51.de> wrote:
>> Am Sonntag, den 12.04.2009, 09:45 +1000 schrieb Chip Panarchy:
>>> Which BSD?
>>>
>> Debian GNU/kFreeBSD-amd64
>> --
>> Felix Zielcke
>>
>>
>>
>> _______________________________________________
>> Grub-devel mailing list
>> Grub-devel@gnu.org
>> http://lists.gnu.org/mailman/listinfo/grub-devel
>>
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 

Regards
Vladimir 'phcoder' Serbinenko


