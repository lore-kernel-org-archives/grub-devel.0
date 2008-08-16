Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KUKXI-00063y-MN
	for mharc-grub-devel@gnu.org; Sat, 16 Aug 2008 08:05:36 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KUKXG-00063p-Uf
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:05:34 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KUKXG-00063d-80
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:05:34 -0400
Received: from [199.232.76.173] (port=34777 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KUKXG-00063Z-4P
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:05:34 -0400
Received: from moutng.kundenserver.de ([212.227.126.186]:52642)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KUKXF-0005nn-Fg
	for grub-devel@gnu.org; Sat, 16 Aug 2008 08:05:33 -0400
Received: from [85.180.35.62] (e180035062.adsl.alicedsl.de [85.180.35.62])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1KUKX23hYR-00073m; Sat, 16 Aug 2008 14:05:21 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
Content-Type: text/plain
Date: Sat, 16 Aug 2008 14:05:25 +0200
Message-Id: <1218888325.4051.17.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19+eufpVYva3ATojgaFogCHCmRv5ooo3ZI7ebX
	HqvWKTAzyKZG6JZmAXvfDslXsjapsV16g+ugoc6hzlqrfmL8vi
	3azmZeMqJJR8Yv/g4OM4OT7rjUQdol3
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: [RFC] Is it okay to just use GNU extensions or should an
	alternative be provided too?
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
X-List-Received-Date: Sat, 16 Aug 2008 12:05:35 -0000

I just talked with Marco on IRC.

I have just used asprintf in one of my patches, but now I discovered:
http://grub.enbug.org/BuildingOnNonGnu

So I became a bit unsure now if it's okay to just use asprintf.

Is it okay to just use and don't care about enviroments which don't
use/have glibc?

Or should such GNU extentions just not be used if they can be avoided?

I doubt it would be good to use many `#ifdef _GNU_SOURCE' in the code.



