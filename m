Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KrvsJ-0001sb-Sn
	for mharc-grub-devel@gnu.org; Mon, 20 Oct 2008 10:36:51 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KrvsH-0001rt-AM
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:36:49 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KrvsF-0001rG-EO
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:36:48 -0400
Received: from [199.232.76.173] (port=57109 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KrvsF-0001rB-9W
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:36:47 -0400
Received: from moutng.kundenserver.de ([212.227.126.171]:52899)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KrvsF-0004hj-2d
	for grub-devel@gnu.org; Mon, 20 Oct 2008 10:36:47 -0400
Received: from [85.180.48.255] (e180048255.adsl.alicedsl.de [85.180.48.255])
	by mrelayeu.kundenserver.de (node=mrelayeu5) with ESMTP (Nemesis)
	id 0ML25U-1Krvrw2k8U-0001GW; Mon, 20 Oct 2008 16:36:31 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <8753f9c00810200723g17a956ddk8256fdf633ad7872@mail.gmail.com>
References: <8753f9c00810200723g17a956ddk8256fdf633ad7872@mail.gmail.com>
Content-Type: text/plain
Date: Mon, 20 Oct 2008 16:36:27 +0200
Message-Id: <1224513387.3603.11.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX1/KAVJtvberMsHD70izNHlxZRKo/BsrrDOWiep
	WD6Ijz3S0KuZuBHRGRvucOFqzU7RvrdDtRiN0vBlf20XZFO6mg
	43+l3di81Byss9yNOCPgCnXYiPDVhiR
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6? (barebone, rare!)
Subject: Re: Fwd: Boot Problem in Grub 1.96 ?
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
X-List-Received-Date: Mon, 20 Oct 2008 14:36:50 -0000

Am Montag, den 20.10.2008, 19:53 +0530 schrieb Donn Khanna:
> I have Now Successfully installed grub version 1.96 and there's also
> the menu like in 0.97 to boot. I got this menu after running
> update-grub command. Now I updated the grub.cfg (similar to grub.conf
> in v 0.97) as per rules in the official documentation website:

You should use the SVN version which is much more recent and bugfree
then the 1.96 release version from february
To generate grub.cfg you can use `grub-mkconfig -o /boot/grub/grub.cfg'
with SVN version or if you want to keep 1.96 release then with
`update-grub' script.





