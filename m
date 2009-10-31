Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4JR2-0003tY-FB
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 15:16:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4JQy-0003qA-SV
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:16:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4JQx-0003oW-DK
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:16:20 -0400
Received: from [199.232.76.173] (port=45949 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4JQx-0003oI-84
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:16:19 -0400
Received: from ey-out-1920.google.com ([74.125.78.144]:32246)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N4JQw-0008HK-Or
	for grub-devel@gnu.org; Sat, 31 Oct 2009 15:16:18 -0400
Received: by ey-out-1920.google.com with SMTP id 4so78700eyg.2
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 12:16:18 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=Ceed4tS0kO5eoqV4bsRKxTgLT+w+ouuduoRqvy13p+g=;
	b=cz8D+Q/nzSk7H44diArFlULkh5U/7ToK7Dp0hYQlVeVPPKXIMV+jZd2su6QPBVMcFS
	ipyrDX6+8WkYWIEHqj1uEj7PVQmyDkZ3SdZKeX2cots51g0H+s9/04f9Pr3PPrWp5JjI
	ktpvskZxTIHYKK+NCD1ClM1faup9vNXwH0GUg=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=b4IIP1wWguBI842iGHkBpgBKqiSTsHKzhEgfz/gvAllLRgr2jljd6SUkdc+KDw8svD
	N114Oz64hRjx/yyesbNXQli+C9t8jgvYoQrzzkw9K5Z8SnD+cNa6FcgfK3fwBdBdeLm6
	PpQofqBeyv+jrZC2x2JOZEc8rJqZL8cQNoWG4=
Received: by 10.216.89.73 with SMTP id b51mr2047865wef.125.1257016577922;
	Sat, 31 Oct 2009 12:16:17 -0700 (PDT)
Received: from debian.bg45.phnet (65.Red-88-21-98.staticIP.rima-tde.net
	[88.21.98.65])
	by mx.google.com with ESMTPS id 10sm11760231eyz.11.2009.10.31.12.16.16
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 31 Oct 2009 12:16:17 -0700 (PDT)
Message-ID: <4AEC8CFE.5010702@gmail.com>
Date: Sat, 31 Oct 2009 20:16:14 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20091024130600.GA29752@thorin>	<1257000567.3186.19.camel@fz.local>
	<4AEC82E0.3010107@gmail.com> <1257014710.3186.35.camel@fz.local>
In-Reply-To: <1257014710.3186.35.camel@fz.local>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Experimental branch of GRUB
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
X-List-Received-Date: Sat, 31 Oct 2009 19:16:21 -0000

Felix Zielcke wrote:
> Am Samstag, den 31.10.2009, 19:33 +0100 schrieb Vladimir 'phcoder'
> Serbinenko:
>   
>> Felix Zielcke wrote:
>>     
>>> Am Samstag, den 24.10.2009, 15:06 +0200 schrieb Robert Millan:
>>>   
>>>       
>>>> An experimental branch of GNU GRUB is now available:
>>>>
>>>>     
>>>>         
>>> [...]
>>>   
>>>       
>>>> I'm appointing Vladimir Serbinenko as the developer in charge of this branch.
>>>> Patches may be merged in it at his discretion. 
>>>>     
>>>>         
>>> Vladimir whats your policy for merging trunk into experimental?
>>> Do you want to track it on your own to keep them in sync?
>>>
>>>
>>>   
>>>       
>> As nyu said everything which is ok for mainline is ok for experimental
>> and so the only issue are conflicts but in practice any sane way to
>> resolve them is ok. So I feel like no discussion should be necessary
>> about this
>>
>>     
>
> Well my question was mainly `Do you want to merge trunk into it or can
> anyone of us do it?'
> But seems like so :)
>
>   
In case of no conflicts or its trivial resolution you can do it. If it's
more problematic please contact me


-- 
Regards
Vladimir 'phcoder' Serbinenko
Personal git repository: http://repo.or.cz/w/grub2/phcoder.git 



