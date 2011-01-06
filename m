Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Patqv-0004l4-Ev
	for mharc-grub-devel@gnu.org; Thu, 06 Jan 2011 12:42:21 -0500
Received: from [140.186.70.92] (port=40977 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Patqt-0004ky-Kt
	for grub-devel@gnu.org; Thu, 06 Jan 2011 12:42:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Patqs-0002C9-Jl
	for grub-devel@gnu.org; Thu, 06 Jan 2011 12:42:19 -0500
Received: from mail-ww0-f49.google.com ([74.125.82.49]:40541)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <gregoire.sutre@gmail.com>) id 1Patqs-0002C2-EN
	for grub-devel@gnu.org; Thu, 06 Jan 2011 12:42:18 -0500
Received: by wwb17 with SMTP id 17so17141283wwb.30
	for <grub-devel@gnu.org>; Thu, 06 Jan 2011 09:42:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=DApPBcEucxltPeNfEoJvkd4bWR7A+l5/0KD4tz9HZ4k=;
	b=QYMPqa3d6ORDFFfUQj+cuCQI46fZubqa2sc5db4TBxiNsHEVx4LCDkJc12DP5Y9HJQ
	n15inN9dGy1tHPCYpEpSc+46Z7Q7OhxK+jHWE0hRTtNIcu2867YNiPzf3Rlice0Ml9z3
	gCBdpqjreyIUnTIFEfFW7AwBBsGJc6mimOUg0=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=FiPM2UUcpLFZhc4kH2NLzifTAzgCFMIIag0WJwlZ/m/yxZCckJotnno3zKGPQbEfa/
	takB/HdZTLOGeG6COH81cdDNre6vU1vlk0AGQqNc3NpN10ql5ypzumbc2ZKouH0esXLG
	aG90rJ8yVkh6HsZHU9bjwlz5aH/zGY6ZjPnH8=
Received: by 10.216.162.13 with SMTP id x13mr12795685wek.14.1294335690945;
	Thu, 06 Jan 2011 09:41:30 -0800 (PST)
Received: from [147.210.128.210] (laptop-147-210-128-210.labri.fr
	[147.210.128.210])
	by mx.google.com with ESMTPS id n1sm11921173weq.31.2011.01.06.09.41.29
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Thu, 06 Jan 2011 09:41:30 -0800 (PST)
Message-ID: <4D25FEC8.7020500@gmail.com>
Date: Thu, 06 Jan 2011 18:41:28 +0100
From: =?ISO-8859-1?Q?Gr=E9goire_Sutre?= <gregoire.sutre@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; NetBSD i386; en-US;
	rv:1.9.2.11) Gecko/20101130 Lightning/1.0b3pre Lanikai/3.1.5
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 8bit
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Build failure on NetBSD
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
X-List-Received-Date: Thu, 06 Jan 2011 17:42:20 -0000

Hi,

Trunk does not build on NetBSD (it's 5.99.41 in case that matters).

$ (./autogen.sh ; ./configure ; gmake) > /tmp/grub-build.log 2>&1

gives, at the end of the log:

grub-core/kern/emu/hostdisk.c:102:27: error: libdevmapper.h: No such file or 
directory
grub-core/kern/emu/misc.c:46:27: error: libdevmapper.h: No such file or 
directory
gmake: *** [libgrub.pp] Error 1

Grégoire

