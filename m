Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NGjjG-00007X-8M
	for mharc-grub-devel@gnu.org; Fri, 04 Dec 2009 20:46:34 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NGjjE-0008V9-2z
	for grub-devel@gnu.org; Fri, 04 Dec 2009 20:46:32 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NGjj9-0008Lo-Db
	for grub-devel@gnu.org; Fri, 04 Dec 2009 20:46:31 -0500
Received: from [199.232.76.173] (port=45233 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NGjj9-0008LZ-51
	for grub-devel@gnu.org; Fri, 04 Dec 2009 20:46:27 -0500
Received: from mail-yx0-f191.google.com ([209.85.210.191]:43035)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <bruce.dubbs@gmail.com>) id 1NGjj8-0001vw-VI
	for grub-devel@gnu.org; Fri, 04 Dec 2009 20:46:27 -0500
Received: by yxe29 with SMTP id 29so7662478yxe.14
	for <grub-devel@gnu.org>; Fri, 04 Dec 2009 17:46:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=gamma;
	h=domainkey-signature:received:received:message-id:date:from
	:user-agent:mime-version:to:subject:content-type
	:content-transfer-encoding;
	bh=ICRur02Bn9XT20iZL2rHiEVdSnt3Dkdj90a5BcBweHo=;
	b=mWJrTeRWKWR3C6ulYj7fiq3r4iCsdJV59dk6zMOtwBvBQA6YMAhKamGQyOfjV3mUIe
	iqgMJKAHSvKGyWgNW3WR3uDv1oc+bibyFwWqecgzqddhPhTb+hoh118ozA9nZYfugMyv
	4yEgnJCajLJ46bnjP33OnsCgbKTrLUeeJNujI=
DomainKey-Signature: a=rsa-sha1; c=nofws; d=gmail.com; s=gamma;
	h=message-id:date:from:user-agent:mime-version:to:subject
	:content-type:content-transfer-encoding;
	b=uvQGNs9/qMUHk8Fu7UV/nYPYiuabWob9qstnk3VJE4cLOgQHfkg0DCFwxLq/V7uC4H
	KG+vo+/NdLe5BIg0LKjNPQ1p8ptHdxHMx2sn0vGaQNU2b9cwCVyPE8YG5xfkdts1IxYT
	+eCq0QE6AgKVzb3/cIcGprHMbHEpBK9kyrzI8=
Received: by 10.91.50.28 with SMTP id c28mr6092764agk.67.1259977585861;
	Fri, 04 Dec 2009 17:46:25 -0800 (PST)
Received: from ?192.168.0.75? (cpe-66-69-97-231.satx.res.rr.com [66.69.97.231])
	by mx.google.com with ESMTPS id 8sm1789515yxg.60.2009.12.04.17.46.25
	(version=TLSv1/SSLv3 cipher=RC4-MD5);
	Fri, 04 Dec 2009 17:46:25 -0800 (PST)
Message-ID: <4B19BB70.8010509@gmail.com>
Date: Fri, 04 Dec 2009 19:46:24 -0600
From: Bruce Dubbs <bruce.dubbs@gmail.com>
User-Agent: Mozilla/5.0 (X11; U; Linux i686; en-US;
	rv:1.8.1.16) Gecko/20080722 SeaMonkey/1.1.11
MIME-Version: 1.0
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
Content-Transfer-Encoding: 7bit
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 2)
Subject: Documenting the GRUB configure (during build)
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
X-List-Received-Date: Sat, 05 Dec 2009 01:46:32 -0000

I want to submit an update to the INSTALL file.  In looking at 
./configure, it does some guessing.  We have:

`--enable-efiemu'
      Build and install the efiemu runtimes (default=guessed)

`--enable-grub-emu'
      Build and install the `grub-emu' debugging utility (default=guessed)

`--enable-grub-emu-usb'
      Build and install the `grub-emu' debugging utility with USB support
      (default=guessed)

`--enable-grub-fstest'
      Build and install the `grub-fstest' debugging utility 
(default=guessed)

`--enable-grub-mkfont'
      Build and install the `grub-mkfont' utility (default=guessed)
------
I am trying to see how configure guesses.  It looks like:

enable-efiemu depends on gcc supporting
    -m64 -mcmodel=large -mno-red-zone -nostdlib

enable-grub-emu depends on ncurses

enable-grub-emu-usb depends on enable-grub-emu and libusb

enable-grub-fstest really has a default of yes

enable-grub-mkfont depends on fontconfig
-------

Is this analysis right?

Should the description of enable-grub-fstest be changed to yes in 
configure.ac?

Actually, I would think the four testing/debug programs above should 
default to no with perhaps a global --enable-testing-programs to turn 
them all on.

Of course grub-mkfont should be on by default if fontconfig is 
available, as it is
now.

   --- Bruce


