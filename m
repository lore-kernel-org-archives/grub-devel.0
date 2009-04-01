Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Lp35A-0003PN-Ad
	for mharc-grub-devel@gnu.org; Wed, 01 Apr 2009 12:14:28 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Lp358-0003N3-RM
	for grub-devel@gnu.org; Wed, 01 Apr 2009 12:14:26 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1Lp354-0003GU-1y
	for grub-devel@gnu.org; Wed, 01 Apr 2009 12:14:26 -0400
Received: from [199.232.76.173] (port=48652 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Lp353-0003GC-Rq
	for grub-devel@gnu.org; Wed, 01 Apr 2009 12:14:21 -0400
Received: from mail-fx0-f166.google.com ([209.85.220.166]:36317)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1Lp353-0000gi-NH
	for grub-devel@gnu.org; Wed, 01 Apr 2009 12:14:21 -0400
Received: by fxm10 with SMTP id 10so105539fxm.42
	for <grub-devel@gnu.org>; Wed, 01 Apr 2009 09:14:20 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=Ublnzj1vBandNmxP4OR2I0VYqop+wD9nX94LxN/ubXQ=;
	b=bCr4u9jTXoTkubjWYa8WpxhBNS7oVIcJRAG4Otv1zr6hJM4SQ1nf2m9UBlHONZsn9H
	qeCuRLdb5WCrJI//Ntkaew20RqrA3aSV9UkBEVM4aBfCr/0u7oDzQAGYTlmtJ88b+jCa
	KhMI3j8vzMsM7GMhEyKkTbPFcFKlwcevM+01Y=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=kN3gJGY0xm9zikTJrbYHg+RCVWU3voG6UkrfO5J2tk9hCPM01SaVaOijloaehMi3bJ
	H1Ng5ujQGaXCDcTfecz4c5CbPnBxnRz3mSPIF4rJA6mmZbbqX/vP3sZ2cauA/wLyNw/n
	uBM4tlaBhUJFi4uFX5YGTK35inJuTMCmnMgG8=
Received: by 10.223.110.144 with SMTP id n16mr6320291fap.63.1238602460724;
	Wed, 01 Apr 2009 09:14:20 -0700 (PDT)
Received: from ?82.130.80.14? (hg-public-dock-14-dhcp.ethz.ch [82.130.80.14])
	by mx.google.com with ESMTPS id b17sm44989fka.4.2009.04.01.09.14.20
	(version=SSLv3 cipher=RC4-MD5); Wed, 01 Apr 2009 09:14:20 -0700 (PDT)
Message-ID: <49D392DC.70305@gmail.com>
Date: Wed, 01 Apr 2009 18:14:20 +0200
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090318)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <200903310049.36102.okuji@enbug.org>	<20090401.010759.82733500.davem@davemloft.net>	<49D33266.5050100@gmail.com>
	<200904012310.37252.okuji@enbug.org>
In-Reply-To: <200904012310.37252.okuji@enbug.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [PATCH] Split of the normal mode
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
X-List-Received-Date: Wed, 01 Apr 2009 16:14:27 -0000

Yoshinori K. Okuji wrote:
> On Wednesday 01 April 2009 18:22:46 phcoder wrote:
>> ok, thanks. Now everything is in savannah task tracker. As for command
>> list I added important missing commands to task tracker and skipped
>> not-so-useful ones. As there is some subjectivity involved if you don't
>> agree with my choice just say it. Similar situation is with user's
>> feature requests. I moved the ones that are out of scope of grub2 or
>> already done to "Invalid requests" section. As for other I see none
>> which are priority right now. If you disagree again just say.
> 
> Thank you so much. It's now so easy to look. :)
You're welcome. Some pending patches are still not in the tracker. I 
added only the ones sent after 25.01.2009 but I'll add more as time 
permits. Also I omitted my own patches and I'll just ping to my threads 
on the list.
> 
> Personally, I think "Add more loaders" and "Add more filesystems" should be 
> removed, because they are not tasks but directions. They could be written at 
> somewhere, but I don't think it is appropriate to put them into the "task 
> manager". From my point of view, tasks must be possible to finish.
> 
I agree that these aren't appropriate for task manager. However I don't 
want to create a separate document for just two lines because this 
document will be either forgotten or misused. I always have this problem 
when making order on my computer or in my room. Some stuff is also left 
which passes to no box and then I have to choose which box to use
> Regards,
> Okuji
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 

Regards
Vladimir 'phcoder' Serbinenko


