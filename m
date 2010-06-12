Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1ONStu-0006OQ-Rz
	for mharc-grub-devel@gnu.org; Sat, 12 Jun 2010 11:45:38 -0400
Received: from [140.186.70.92] (port=52779 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1ONStr-0006NS-1j
	for grub-devel@gnu.org; Sat, 12 Jun 2010 11:45:37 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <bruce.dubbs@gmail.com>) id 1ONStm-00070f-Ap
	for grub-devel@gnu.org; Sat, 12 Jun 2010 11:45:31 -0400
Received: from mail-yw0-f187.google.com ([209.85.211.187]:52859)
	by eggs.gnu.org with esmtp (Exim 4.69)
	(envelope-from <bruce.dubbs@gmail.com>) id 1ONStm-00070M-8N
	for grub-devel@gnu.org; Sat, 12 Jun 2010 11:45:30 -0400
Received: by ywh17 with SMTP id 17so850097ywh.1
	for <grub-devel@gnu.org>; Sat, 12 Jun 2010 08:45:28 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=phvhqcOcDfw/0nc++0L6voaw7ONG9V6VFMbfX5d0OmM=;
	b=JPfj40NseudDQ1WdwDhTbRh8Fb5VT3eZlCBErdT+G9aUj192XRWKC5AaZBd+09pssW
	P1lpdaN9sW5+PEOidIIKTJRaJgJo3vP8yrZesZB9zb8oBmAm1BL7wSw4qmJUMGDu4CTR
	/FPjQmaxsvTDPwJ9paamCaRX939+EClR9tdtM=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=BrIDNJ5ouX1RdjsAUSRnto5icOdqvzcY0vgz/mu0m2X7BP0wr9Z5+P03UX4nPHXLMO
	/M8n1NSdmk11WQFFAGlUyzDIJlifb5Wr7FaH+unmYe1sxVzaKk1jwwOk0Hn6qXO+UJt1
	WOAhMnk2qxfeLF0KaJ2l0Imwew9GphMl3rXOE=
Received: by 10.150.7.9 with SMTP id 9mr4558868ybg.285.1276357528898;
	Sat, 12 Jun 2010 08:45:28 -0700 (PDT)
Received: from [192.168.0.75] (cpe-24-174-180-111.satx.res.rr.com
	[24.174.180.111])
	by mx.google.com with ESMTPS id q8sm18437437ybk.7.2010.06.12.08.45.28
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Sat, 12 Jun 2010 08:45:28 -0700 (PDT)
Message-ID: <4C13AB97.3050109@gmail.com>
Date: Sat, 12 Jun 2010 10:45:27 -0500
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <20100607210904.GM21862@riva.ucam.org> <4C1396E4.9060608@gmail.com>
In-Reply-To: <4C1396E4.9060608@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: Web site redesign
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Sat, 12 Jun 2010 15:45:37 -0000

Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> On 06/07/2010 11:09 PM, Colin Watson wrote:
>> Hi Bruce,
>>
>> I just committed a couple of typo fixes to the website, and suddenly the
>> redesign you committed back in February went live, rather to my surprise
>> when the page I was editing vanished.  I guess the GNU admins fixed the
>> commit trigger!
>>
>> Now people are reporting some dead links.  I fixed up
>> http://www.gnu.org/software/grub/grub-legacy.en.html by restoring
>> grub-legacy-support.en.html, but Jordan Uggla reported a link to
>> grub-2.en.html on the front page which is now dead.  I wasn't actually
>> intending to get involved in a web site redesign.  Now that changes
>> appear to be going live in a timely fashion, do you think you could fix
>> this up?
>>   
> Apparently Bruce is busy right now. Could you then revert the changes
> that broke website and send the patch of changes you reverted to ML?
> This way we keep a record of it but it doesn't stall you.

I fixed the links.  What errors are you seeing?

   -- Bruce

