Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N4IlK-0002ga-UV
	for mharc-grub-devel@gnu.org; Sat, 31 Oct 2009 14:33:19 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N4IlI-0002ea-7g
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:33:16 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N4IlD-0002bZ-Au
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:33:15 -0400
Received: from [199.232.76.173] (port=39312 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N4IlD-0002bS-0D
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:33:11 -0400
Received: from mail-bw0-f215.google.com ([209.85.218.215]:60538)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N4IlC-0000sv-Mt
	for grub-devel@gnu.org; Sat, 31 Oct 2009 14:33:10 -0400
Received: by bwz7 with SMTP id 7so4840082bwz.26
	for <grub-devel@gnu.org>; Sat, 31 Oct 2009 11:33:09 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=GRb6j1XJlyqOvLVJDwz0pvtrdq221ib1JVB28jPVbDA=;
	b=fFx9sWOnSNxkIE20XFQ+fWL9lFPZl93Kq0ewkxc4xdNK8G2icrlsSEZxzCJe7XFSO9
	BLUXKY+JGddKnziONT1Q5JQs0oM4DxDDZ279BLuNgxU5mOX7k72C0vd7DVYG/AmH+JG5
	XZerTI0iD/KTc3Ytg6MDtLxQr4vCyml8RNPdA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=c2zFmzQFJkzLRh0qItZSPY3rhldffTN7990srssotIqtCHrBzeAWicOlG9DatJ58hM
	MKR2otsR01Xipj/6gukcMT2MzKkns9cViIHVDwt1QvS26B6aJNWmaMgOkFVvqijHRr9k
	5efWpGbsHSiz8fe0pwuoE8EagQCdBNj0bce5I=
Received: by 10.204.163.65 with SMTP id z1mr2268371bkx.145.1257013988868;
	Sat, 31 Oct 2009 11:33:08 -0700 (PDT)
Received: from debian.bg45.phnet (vpn-global-dhcp1-71.ethz.ch [129.132.208.71])
	by mx.google.com with ESMTPS id 21sm4114834fkx.57.2009.10.31.11.33.07
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 31 Oct 2009 11:33:08 -0700 (PDT)
Message-ID: <4AEC82E0.3010107@gmail.com>
Date: Sat, 31 Oct 2009 19:33:04 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <20091024130600.GA29752@thorin> <1257000567.3186.19.camel@fz.local>
In-Reply-To: <1257000567.3186.19.camel@fz.local>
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
X-List-Received-Date: Sat, 31 Oct 2009 18:33:16 -0000

Felix Zielcke wrote:
> Am Samstag, den 24.10.2009, 15:06 +0200 schrieb Robert Millan:
>   
>> An experimental branch of GNU GRUB is now available:
>>
>>     
> [...]
>   
>> I'm appointing Vladimir Serbinenko as the developer in charge of this branch.
>> Patches may be merged in it at his discretion. 
>>     
>
> Vladimir whats your policy for merging trunk into experimental?
> Do you want to track it on your own to keep them in sync?
>
>
>   
As nyu said everything which is ok for mainline is ok for experimental
and so the only issue are conflicts but in practice any sane way to
resolve them is ok. So I feel like no discussion should be necessary
about this


-- 
Regards
Vladimir 'phcoder' Serbinenko
Personal git repository: http://repo.or.cz/w/grub2/phcoder.git 



