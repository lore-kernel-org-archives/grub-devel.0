Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1N7PTL-0000rE-JY
	for mharc-grub-devel@gnu.org; Mon, 09 Nov 2009 03:19:35 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1N7PTJ-0000qp-MR
	for grub-devel@gnu.org; Mon, 09 Nov 2009 03:19:33 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1N7PTE-0000mT-Qy
	for grub-devel@gnu.org; Mon, 09 Nov 2009 03:19:32 -0500
Received: from [199.232.76.173] (port=55476 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1N7PTE-0000mG-Gl
	for grub-devel@gnu.org; Mon, 09 Nov 2009 03:19:28 -0500
Received: from fg-out-1718.google.com ([72.14.220.156]:40213)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <phcoder@gmail.com>) id 1N7PTE-0008V2-66
	for grub-devel@gnu.org; Mon, 09 Nov 2009 03:19:28 -0500
Received: by fg-out-1718.google.com with SMTP id l26so1236576fgb.12
	for <grub-devel@gnu.org>; Mon, 09 Nov 2009 00:19:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:x-enigmail-version:content-type:content-transfer-encoding;
	bh=EWcWP8QLNaeJxbOX/37mj5PSt1Bv3YlJ93O10b9YvsU=;
	b=PhLLDK9Q4AAsEimAGbYKswv32SC/IpwoXxe71nBSSx40rwmLt3Mx3iwQso0dD3U7kM
	5MYVfaINn+mQMFCwnNmwkPKVr7LlkHIXqvimT3b7ohXzLgOFtc1EhJeGLQwmyUCLuXIV
	6DTBU0g6vx7bI/DT99neJT0cZnEjjgHj4IoyQ=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:x-enigmail-version:content-type
	:content-transfer-encoding;
	b=Fp6TNHdVrD4BGvSi5NQjSFk2WmCjb5xpvuXeSFdp5iojauDEtXoklXV6C5dXeaUwVD
	8YW2GEcRXJS0teXihNungPURf/L6XzexHlSf/k5uRvYFeo12c1PCvjgMXPgDdMQefwbd
	5thBrmmlxU8Nx/ldkMmh8mU32ICgMfRMQrL4s=
Received: by 10.86.201.10 with SMTP id y10mr4522200fgf.78.1257754766039;
	Mon, 09 Nov 2009 00:19:26 -0800 (PST)
Received: from debian.bg45.phnet (hg-public-dock-104-dhcp.ethz.ch
	[82.130.80.104])
	by mx.google.com with ESMTPS id e20sm6450633fga.15.2009.11.09.00.19.24
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Mon, 09 Nov 2009 00:19:25 -0800 (PST)
Message-ID: <4AF7D08C.5090606@gmail.com>
Date: Mon, 09 Nov 2009 09:19:24 +0100
From: Vladimir 'phcoder' Serbinenko <phcoder@gmail.com>
User-Agent: Mozilla-Thunderbird 2.0.0.22 (X11/20090701)
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <COL111-W7CC5180D56A9E9C93E6DCB0AC0@phx.gbl>
In-Reply-To: <COL111-W7CC5180D56A9E9C93E6DCB0AC0@phx.gbl>
X-Enigmail-Version: 0.95.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: hdparm and prefix invalidation
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.5
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/pipermail/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <http://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Mon, 09 Nov 2009 08:19:34 -0000

Pedro A ARANDA wrote:
> Thanks Christian :-) that works now. I now understand that the last module
> I have to load is ata_pthru That's great. So currently I can turn off APM
> and got rid of the clunking. Next step is to make OSX load.
>   
Booting OSX on non-Apple computer constitutes an EULA violation.
Depending on the law in action this may be either enforceable or not.
But even if it isn't it constitutes an attempt on freedom to run
software which is essential to every software freedom. Imagine that
someone tries to tie you to a chair but you're able to get loose only
because a cord was of bad quality, would you give him second chance? We
encourage you to boycott OSX altogether. On a side note I tested OSX and
haven't found anything out of ordinary in it. There are a lot of free OS
for any taste, my personal choice would be GNU/Linux or FreeBSD. You may
also consider GNUStep which is reimplementation of NextStep/Cocoa API.
There is also an effort to create a Darwin (core parts of OSX)
distribution with only free software which can be found at
http://www.puredarwin.org/ . It uses the same kernel as OSX which can be
booted directly from GRUB2 as described here:
http://grub.enbug.org/XNUSupport

-- 
Regards
Vladimir 'phcoder' Serbinenko



