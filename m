Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1MUMK2-0002Jn-KG
	for mharc-grub-devel@gnu.org; Fri, 24 Jul 2009 11:04:34 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1MUMK0-0002Ji-P1
	for grub-devel@gnu.org; Fri, 24 Jul 2009 11:04:32 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1MUMJv-0002JV-Ni
	for grub-devel@gnu.org; Fri, 24 Jul 2009 11:04:31 -0400
Received: from [199.232.76.173] (port=60481 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1MUMJv-0002JS-JP
	for grub-devel@gnu.org; Fri, 24 Jul 2009 11:04:27 -0400
Received: from fmailhost01.isp.att.net ([207.115.11.51]:35997)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <hansolofalcon@worldnet.att.net>) id 1MUMJv-0003id-3z
	for grub-devel@gnu.org; Fri, 24 Jul 2009 11:04:27 -0400
Received: from who8
	(h-67-100-109-143.nycmny83.dynamic.covad.net[67.100.109.143])
	by worldnet.att.net (frfwmhc01) with SMTP
	id <20090724150423H01002f0k7e>; Fri, 24 Jul 2009 15:04:23 +0000
X-Originating-IP: [67.100.109.143]
From: "Gregg C Levine" <hansolofalcon@worldnet.att.net>
To: "'The development of GRUB 2'" <grub-devel@gnu.org>
Date: Fri, 24 Jul 2009 11:04:19 -0400
Message-ID: <17F180C743274A8BADF645CDF3C532E6@who8>
MIME-Version: 1.0
Content-Type: text/plain;
	charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
X-Priority: 3 (Normal)
X-MSMail-Priority: Normal
X-Mailer: Microsoft Outlook, Build 10.0.6838
Importance: Normal
Thread-Index: AcoLKUQ+6157zEtQTqy4pk1RSQAWUQBRbKUg
In-Reply-To: <1248307475.2369.5.camel@ct>
X-Message-Flag: This message is supported by Darth Vader.
X-MimeOLE: Produced By Microsoft MimeOLE V6.00.2900.5579
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: RE: [PATCH] Fix chainloding + Chainloading into logical partitions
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
X-List-Received-Date: Fri, 24 Jul 2009 15:04:32 -0000

Hello!
But I am. It is better that we fix these numerous bugs and probably does
reorganize the code at the same time; then allowing this to persist and
probably explode into a mess that causes undo upset to a user who's got =
no
idea as to how to fix it if he can.

Just like I am not comfortable with people persisting in posting their
messages to this list using a so called digital signature file, and =
causing
a nuisance amongst us who run primitive scanning tools who mistake it =
for a
binary thing behind the viruses. (Those same messages also arrive in =
ugly
UTF-7 or UTF-8 as well.)=20
--
Gregg C Levine hansolofalcon@worldnet.att.net
"The Force will be with you always." Obi-Wan Kenobi
=A0=20


> -----Original Message-----
> From: grub-devel-bounces+hansolofalcon=3Dworldnet.att.net@gnu.org
[mailto:grub-devel-
> bounces+hansolofalcon=3Dworldnet.att.net@gnu.org] On Behalf Of Pavel =
Roskin
> Sent: Wednesday, July 22, 2009 8:05 PM
> To: The development of GRUB 2
> Subject: Re: [PATCH] Fix chainloding + Chainloading into logical
partitions
>=20
> On Thu, 2009-07-23 at 00:18 +0200, Vladimir 'phcoder' Serbinenko =
wrote:
>=20
> > There is strictly no need to do this restructuration. The real bug =
is
> > different fix would be setting dev->disk->partition to 0 before
> > calling grub_disk_read and restoring it afterwards. This part of =
code
> > is changed anyway with my nested partition patch and I was hoping it
> > could be applied quickly. Could you test nestpart branch of my
> > repository?
>=20
> I'm not comfortable to approve a 60k long patch that reorganizes the
> code and fixed numerous bugs in the same time.  I'm sure bugs can be
> fixed separately.
>=20
> --
> Regards,
> Pavel Roskin



