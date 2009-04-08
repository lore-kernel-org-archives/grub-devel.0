Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LrS1x-0001NE-Vf
	for mharc-grub-devel@gnu.org; Wed, 08 Apr 2009 03:17:06 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LrS1v-0001Mt-VJ
	for grub-devel@gnu.org; Wed, 08 Apr 2009 03:17:03 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LrS1r-0001MA-Au
	for grub-devel@gnu.org; Wed, 08 Apr 2009 03:17:03 -0400
Received: from [199.232.76.173] (port=59162 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LrS1r-0001M7-5d
	for grub-devel@gnu.org; Wed, 08 Apr 2009 03:16:59 -0400
Received: from mu-out-0910.google.com ([209.85.134.186]:15903)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1LrS1q-0002Si-QD
	for grub-devel@gnu.org; Wed, 08 Apr 2009 03:16:59 -0400
Received: by mu-out-0910.google.com with SMTP id i10so820402mue.6
	for <grub-devel@gnu.org>; Wed, 08 Apr 2009 00:16:56 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=hFJbWf+y8rEu9QRhmkH1P0wYkAaVDrFUymYgYTB6TB0=;
	b=ho/iJLizXYfeuQO7++uR92HmyRMU/tr/4Zd9zDGxP1Z7YtaPJhv2Elgwi23rr5QNiu
	AWbr9THIqxIlRbiql/dwZk7C5TRQ8UW8zzAXGCZamWhigPCxyRGu2HkOUq0SnpNKwnuj
	GzthwTwVBBFklN2QZITAO0LincaeUteK/doTU=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=alTyyfoDU1w5y4xg8T1MP7gqBMlvTwVhxYenuqLu//l7mJNc0il61Y+k9d+qmKzHag
	oaI5pZ/Z6Fo7zwcXu+S9BrBfo4dQaPqveuDClGBBmVqb1SnjCzRqXBkBhTxwWWKSRNHB
	xUm0xrm84Dazmmseiu9l5RyWYQh5sEVIsvOSM=
Received: by 10.103.222.1 with SMTP id z1mr382734muq.121.1239175016726;
	Wed, 08 Apr 2009 00:16:56 -0700 (PDT)
Received: from ?82.130.80.138? (hg-public-dock-138-dhcp.ethz.ch
	[82.130.80.138])
	by mx.google.com with ESMTPS id y2sm12376012mug.45.2009.04.08.00.16.55
	(version=SSLv3 cipher=RC4-MD5); Wed, 08 Apr 2009 00:16:56 -0700 (PDT)
Message-ID: <49DC4F6B.4080501@gmail.com>
Date: Wed, 08 Apr 2009 09:16:59 +0200
From: phcoder <phcoder@gmail.com>
User-Agent: Thunderbird 2.0.0.21 (X11/20090318)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <7abf96460904072108g4f682722xd441a8cffad4a8ad@mail.gmail.com>
In-Reply-To: <7abf96460904072108g4f682722xd441a8cffad4a8ad@mail.gmail.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: GRUB2 - Please add support for 64-bit FreeBSD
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
X-List-Received-Date: Wed, 08 Apr 2009 07:17:04 -0000

Hello, could you do a research and tell me which binary format does 
bsd64 use, the handoff CPU and the arguments on the stack?
Chip Panarchy wrote:
> Hello
> 
> I've been working out, with Djn (another member of the forum) how to
> install, then subsequently boot to Logical Partitions running FreeBSD.
> 
> http://forums.freebsd.org/showthread.php?t=3194&page=2
> 
> He has so far worked out that he can add FreeBSD 32-bit to the GRUB
> menu, but he can't seem to add 64-bit FreeBSD to GRUB.
> 
> Please add support for 64-bit FreeBSD.
> 
> Thanks in advance,
> 
> Panarchy
> 
> 
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel


-- 

Regards
Vladimir 'phcoder' Serbinenko


