Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Pb9ck-0000QV-Kz
	for mharc-grub-devel@gnu.org; Fri, 07 Jan 2011 05:32:46 -0500
Received: from [140.186.70.92] (port=59504 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Pb9ch-0000Q6-6P
	for grub-devel@gnu.org; Fri, 07 Jan 2011 05:32:45 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Pb9cf-0000qn-7W
	for grub-devel@gnu.org; Fri, 07 Jan 2011 05:32:43 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:41138)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Pb9cf-0000nv-2s
	for grub-devel@gnu.org; Fri, 07 Jan 2011 05:32:41 -0500
Received: by wwb17 with SMTP id 17so17808985wwb.30
	for <grub-devel@gnu.org>; Fri, 07 Jan 2011 02:32:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:references:in-reply-to
	:content-type:content-transfer-encoding;
	bh=x5TpaAz2xVT9SnVl4EyvWtbV9C7N2XMO59a57F1i3Mk=;
	b=GcvZAZEHv23mbaIZs7Wiwnf2H0dr9DPuEHS9eAaR7hYnAIe+DftkSFntZRdXphGpEi
	O+G2jXaCVPX7hkKJRhSqlHsX+Ig8gArTlxKmy+ZLXP7F9Q9ptmYofDbNsJceLMTdqIlJ
	AsDjCuYL+FhmWDnTbBnPdedR+/UgVR0lYr/bA=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject:references
	:in-reply-to:content-type:content-transfer-encoding;
	b=M0e+VQiBV9dfgRh5UAjWJms8eueWgxuMRPxaqimha+uszd9cPQNEoRmiL3bkQPjO64
	KWbj+C8Of83Poh4tBH6FDMLSWspQWgQJ5N/A2G914xbq0//ZyM/tr4rqY1zAlfKmRP1W
	eyQbB5VFSWmem6BeKirRF6ojeXWQ554i9SOxI=
Received: by 10.216.141.16 with SMTP id f16mr24198842wej.80.1294396360222;
	Fri, 07 Jan 2011 02:32:40 -0800 (PST)
Received: from [147.210.129.183] (laptop-147-210-129-183.labri.fr
	[147.210.129.183])
	by mx.google.com with ESMTPS id t11sm11729287wes.17.2011.01.07.02.32.38
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 07 Jan 2011 02:32:38 -0800 (PST)
Message-ID: <4D26EBC5.5020106@gmail.com>
Date: Fri, 07 Jan 2011 11:32:37 +0100
From: =?UTF-8?B?R3LDqWdvaXJlIFN1dHJl?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; NetBSD i386; en-US;
	rv:1.9.2.11) Gecko/20101130 Lightning/1.0b3pre Lanikai/3.1.5
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
References: <4C818DBC.10002@gmail.com>	<4CCF5BFC.1020907@gmail.com>	<4CCFD919.7080205@gmail.com>	<4CD03517.9000500@gmail.com>
	<4D244D13.4060106@gmail.com>
In-Reply-To: <4D244D13.4060106@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Re: [RFT] NetBSD embedding regression fix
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
X-List-Received-Date: Fri, 07 Jan 2011 10:32:45 -0000

On 01/05/2011 11:50, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
> Please test the attached patch

I did a few tests, it works fine.  Thanks,

Grégoire

