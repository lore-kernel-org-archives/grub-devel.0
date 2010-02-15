Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Nh6mw-0001yC-TF
	for mharc-grub-devel@gnu.org; Mon, 15 Feb 2010 14:39:22 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Nh6mu-0001xZ-Ke
	for grub-devel@gnu.org; Mon, 15 Feb 2010 14:39:20 -0500
Received: from [140.186.70.92] (port=59106 helo=eggs.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1Nh6mu-0001xK-1H
	for grub-devel@gnu.org; Mon, 15 Feb 2010 14:39:20 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.69)
	(envelope-from <alexander.joelly@gmx.net>) id 1Nh6mt-00034B-CU
	for grub-devel@gnu.org; Mon, 15 Feb 2010 14:39:19 -0500
Received: from mail.gmx.net ([213.165.64.20]:39464)
	by eggs.gnu.org with smtp (Exim 4.69)
	(envelope-from <alexander.joelly@gmx.net>) id 1Nh6ms-00033w-Tn
	for grub-devel@gnu.org; Mon, 15 Feb 2010 14:39:19 -0500
Received: (qmail 29309 invoked by uid 0); 15 Feb 2010 19:39:13 -0000
Received: from 93.82.174.178 by www160.gmx.net with HTTP;
	Mon, 15 Feb 2010 20:39:11 +0100 (CET)
Content-Type: text/plain; charset="iso-8859-1"
Date: Mon, 15 Feb 2010 20:39:11 +0100
From: =?iso-8859-1?Q?=22Alexander_J=F6lly=22?= <alexander.joelly@gmx.net>
Message-ID: <20100215193911.299390@gmx.net>
MIME-Version: 1.0
To: grub-devel@gnu.org
X-Authenticated: #1056356
X-Flags: 0001
X-Mailer: WWW-Mail 6100 (Global Message Exchange)
X-Priority: 3
X-Provags-ID: V01U2FsdGVkX1+DYk8eihODXjH7n2kCnSzEoE45Bz+/6ac/HtAZAS
	BknXglS1Nk9XuM60KH7sTIhihDCmV0Z9c3pw== 
Content-Transfer-Encoding: 8bit
X-GMX-UID: vs4SI7ohTlI8Tgx7Z2hr43VOU2poZZkV
X-FuHaFi: 0.68000000000000005
X-detected-operating-system: by eggs.gnu.org: Genre and OS details not
	recognized.
Subject: (no subject)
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
X-List-Received-Date: Mon, 15 Feb 2010 19:39:21 -0000

hi,

i tried to install debian squeeze on an intel s3210 mainboard with an areca arc-1222 hardware raid-controller, but after install the system will not boot;
grub stops after:

GRUB loading..
Welcome to GRUB!

i have more of these servers, and upgrading from debian lenny to squeeze or a fresh install dont work on any of them;
what could be the problem here?
how can i troubleshoot this?

partitions:
/dev/sda1 /boot 100mb
/dev/sda2 /swap 8gb
/dev/sda3 /     300gb
/dev/sda4 /srv  4tb

thx,
alex
-- 
NEU: Mit GMX DSL über 1000,- ¿ sparen!
http://portal.gmx.net/de/go/dsl02


