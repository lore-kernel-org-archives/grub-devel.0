Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1Zk5DA-0002OC-Vs
	for mharc-grub-devel@gnu.org; Thu, 08 Oct 2015 03:01:56 -0400
Received: from eggs.gnu.org ([2001:4830:134:3::10]:39286)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZjaHm-00028X-Ax
	for grub-devel@gnu.org; Tue, 06 Oct 2015 18:00:39 -0400
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZjaHl-0007zU-F5
	for grub-devel@gnu.org; Tue, 06 Oct 2015 18:00:38 -0400
Received: from mail-vk0-x235.google.com ([2607:f8b0:400c:c05::235]:36529)
	by eggs.gnu.org with esmtp (Exim 4.71)
	(envelope-from <42656e@gmail.com>) id 1ZjaHk-0007yz-Ur
	for grub-devel@gnu.org; Tue, 06 Oct 2015 18:00:37 -0400
Received: by vkfp126 with SMTP id p126so126462508vkf.3
	for <grub-devel@gnu.org>; Tue, 06 Oct 2015 15:00:36 -0700 (PDT)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmail.com; s=20120113;
	h=mime-version:date:message-id:subject:from:to:content-type;
	bh=rfRBcjJyYacUigb/SIKVJMm743sT9RTpL7YSApX5+iU=;
	b=acHG/9uhZYs3fgO8vvdJzDcaSkb2NlYks/QRZt2rkO/8ti+wfHzdsSxmQ2MXH1Fci5
	Zf1W54CqpZd13OsN40tQh+i5nbCc9+sP9CaCeZRPWTH3NoRJVhQ8mAkj8x1k6QYZZNsC
	T2BTtuglcP4puoNaX301VW1BV5kBF3K/tj4o+/vpOl/Rf65/o6FXJskRTPvH0v8c2MEH
	8aLY/9kKY+9Wy9VQmLvGoZDEawhPQ3vCSqxiT3hnBSIvR1zGObAAOYeMgCi9IIUOYsal
	9wobRIPqYerzCTBQndvZEr+v8/Osi592eDQ6vbQhoYy33lc8teV2T0TTD6O5fxom4sNa
	crhg==
MIME-Version: 1.0
X-Received: by 10.31.2.205 with SMTP id 196mr26347986vkc.123.1444168835963;
	Tue, 06 Oct 2015 15:00:35 -0700 (PDT)
Received: by 10.31.56.16 with HTTP; Tue, 6 Oct 2015 15:00:35 -0700 (PDT)
Date: Tue, 6 Oct 2015 16:00:35 -0600
Message-ID: <CAKcyEGr2xpMndhZhZsDMmU6eJLW4BSE5z5=hu6F5MDqR6Y608g@mail.gmail.com>
Subject: cpuid -p
From: Ben Hildred <42656e@gmail.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Content-Type: multipart/alternative; boundary=001a11c0130076a8ce052176c2bf
X-detected-operating-system: by eggs.gnu.org: Error: Malformed IPv6 address
	(bad octet value).
X-Received-From: 2607:f8b0:400c:c05::235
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
X-List-Received-Date: Tue, 06 Oct 2015 22:00:39 -0000

--001a11c0130076a8ce052176c2bf
Content-Type: text/plain; charset=UTF-8

The most recent documentation on the cpuid call says that it only supports
the -l option. I have a use case for detecting pae. Has anyone else had
need for detecting pae? is the -p option the best option for pae detection
(new code needed)? Do we want to maintain the current behavior for no
options?

-- 
--
Ben Hildred
Automation Support Services
303 815 6721

--001a11c0130076a8ce052176c2bf
Content-Type: text/html; charset=UTF-8
Content-Transfer-Encoding: quoted-printable

<div dir=3D"ltr">The most recent documentation on the cpuid call says that =
it only supports the -l option. I have a use case for detecting pae. Has an=
yone else had need for detecting pae? is the -p option the best option for =
pae detection (new code needed)? Do we want to maintain the current behavio=
r for no options?<br clear=3D"all"><div><br></div>-- <br><div class=3D"gmai=
l_signature"><div>--</div><div><div>Ben Hildred</div><div>Automation Suppor=
t Services</div></div><div>303 815 6721</div></div>
</div>

--001a11c0130076a8ce052176c2bf--

