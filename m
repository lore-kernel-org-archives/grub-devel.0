Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Ys6JW-0004RG-1u
	for mharc-grub-devel@gnu.org; Tue, 12 May 2015 05:17:22 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:36641)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sebastian@pipping.org>) id 1Ys6JT-0004RA-RW
	for grub-devel@gnu.org; Tue, 12 May 2015 05:17:21 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <sebastian@pipping.org>) id 1Ys6JQ-0003f1-M7
	for grub-devel@gnu.org; Tue, 12 May 2015 05:17:19 -0400
Received: from smtprelay01.ispgateway.de ([80.67.31.35]:49880)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <sebastian@pipping.org>) id 1Ys6JQ-0003cn-Eq
	for grub-devel@gnu.org; Tue, 12 May 2015 05:17:16 -0400
Received: from [217.92.161.189] (helo=[192.168.42.63])
	by smtprelay01.ispgateway.de with esmtpsa
	(TLSv1.2:DHE-RSA-AES128-SHA:128) (Exim 4.84)
	(envelope-from <sebastian@pipping.org>) id 1Ys6JN-0001FV-Bv
	for grub-devel@gnu.org; Tue, 12 May 2015 11:17:13 +0200
Message-ID: <5551C4FE.4080708@pipping.org>
Date: Tue, 12 May 2015 11:16:46 +0200
From: Sebastian Pipping <sebastian@pipping.org>
User-Agent: Mozilla/5.0 (X11; Linux x86_64;
	rv:31.0) Gecko/20100101 Icedove/31.6.0
MIME-Version: 1.0
To: grub-devel@gnu.org
Subject: Re: Future of installing GRUB to LVM volumes (and loop devices)
References: <5548F5AB.4080305@pipping.org>	<20150505203836.30e66cbc@opensuse.site>	<554A0948.9050301@pipping.org>
	<554B31DD.1060807@gmail.com>
In-Reply-To: <554B31DD.1060807@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit
X-Df-Sender: aGFydHdvcmtAYmluZXJhLmRl
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.6.x
X-Received-From: 80.67.31.35
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.14
Precedence: list
Reply-To: The development of GNU GRUB <grub-devel@gnu.org>
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 12 May 2015 09:17:21 -0000

On 05/07/2015 11:35 AM, Vladimir 'φ-coder/phcoder' Serbinenko wrote:
>> # grub-install --boot-directory=/mnt/loop-root/boot '(hd0)' ; echo $?
>> /usr/sbin/grub-probe: error: cannot find a GRUB drive for
>> /dev/mapper/loop0p1.  Check your device.map.
> Does this wotk with HEAD?

With HEAD: Yes.

Best,



Sebastian


