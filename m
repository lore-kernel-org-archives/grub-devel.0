Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MxHdt-00051k-3L
	for mharc-grub-devel@gnu.org; Mon, 12 Oct 2009 05:56:37 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MxHdp-00050S-FL
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:56:33 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MxHdk-0004xZ-QI
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:56:32 -0400
Received: from [199.232.76.173] (port=43082 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MxHdk-0004xO-5f
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:56:28 -0400
Received: from mail-fx0-f205.google.com ([209.85.220.205]:46994)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1MxHdj-0003oV-DR
	for grub-devel@gnu.org; Mon, 12 Oct 2009 05:56:27 -0400
Received: by fxm1 with SMTP id 1so7304526fxm.31
	for <grub-devel@gnu.org>; Mon, 12 Oct 2009 02:56:26 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:cc:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=MahPNskm7SSU+V3axrkNKw01vjAEa0tBATZLFZ95bOc=;
	b=IpnG2WWxNdsKETZnjRWWjPNDoDqe2bslfaDoh04yOqO8wTH8bJcSy+YjJbBm/xMstH
	Wu03pKJTsXQQlk5yI1De+YIjRoYaqlFtDt0K6rA9/Rj4HVUDI6E8CAN9iOD9Y8nLMqzz
	wPfHDnSPM7G34Cf7MD/J/2BWzWJ0b4xruIEbA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:cc:subject
	:references:in-reply-to:content-type:content-transfer-encoding;
	b=COKYx76FPzMIl9XXRTwapGLiwq8ZdeXNvxx8LFKj/7O17j/D2/YBRgKLZ+B8pGOjZf
	Jh3kEXH1ptauPX5vTIYVYhzdBS2pBj/pmkhnDmEzaa4vo46BgMrgy24frWhHWpM/vanh
	5UNTE+mr2kT9ve/m76YgJMQrxZhhHCwu0OSaA=
Received: by 10.86.225.32 with SMTP id x32mr1279266fgg.47.1255341386239;
	Mon, 12 Oct 2009 02:56:26 -0700 (PDT)
Received: from debian.bg45.phnet (hpx-public-dock-62-dhcp.ethz.ch
	[82.130.83.62])
	by mx.google.com with ESMTPS id l12sm5925505fgb.14.2009.10.12.02.56.24
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 12 Oct 2009 02:56:24 -0700 (PDT)
Message-ID: <4AD2FD47.3050801@gmail.com>
Date: Mon, 12 Oct 2009 11:56:23 +0200
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <1255337746.3204.23.camel@fz.local>
	<20091012.020508.00113728.davem@davemloft.net>
In-Reply-To: <20091012.020508.00113728.davem@davemloft.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Cc: fzielcke@z-51.de, David Miller <davem@davemloft.net>
Subject: Re: powerpc/sparc problems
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
X-List-Received-Date: Mon, 12 Oct 2009 09:56:33 -0000

David Miller wrote:
> From: Felix Zielcke <fzielcke@z-51.de>
> Date: Mon, 12 Oct 2009 10:55:46 +0200
>
>   
>> And David we still have this sparc bug open, which I forwared to
>> grub-devel:
>> http://bugs.debian.org/cgi-bin/bugreport.cgi?bug=538030
>>     
>
> I'm about to head to Tokyo for the Linux Kernel summit and
> the Japan Linux Symposium so I'll be out of commission for
> a few weeks again.
>
> Right when I'm about to get back to even trying out the latest
> GRUB I hit another conference or major trip.
>
> So please do not make me the critical link in the chain for Sparc
> things until later this year.  If these things are to be fixed sooner
> than that, someone else will need to look into them.
>
>   
How accurate is qemu-system-sparc64? We could have an automated
regression testing for it - this should keep grub-sparc reasonably
working and permit minor (and perhaps even major) developpement
> _______________________________________________
> Grub-devel mailing list
> Grub-devel@gnu.org
> http://lists.gnu.org/mailman/listinfo/grub-devel
>
>   


-- 
Regards
Vladimir 'phcoder' Serbinenko
Personal git repository: http://repo.or.cz/w/grub2/phcoder.git 



