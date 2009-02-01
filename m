Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LTex8-0004db-Su
	for mharc-grub-devel@gnu.org; Sun, 01 Feb 2009 11:13:46 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LTex6-0004dV-QM
	for grub-devel@gnu.org; Sun, 01 Feb 2009 11:13:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LTex4-0004dJ-Ej
	for grub-devel@gnu.org; Sun, 01 Feb 2009 11:13:43 -0500
Received: from [199.232.76.173] (port=39795 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LTex4-0004dG-9F
	for grub-devel@gnu.org; Sun, 01 Feb 2009 11:13:42 -0500
Received: from moutng.kundenserver.de ([212.227.126.177]:50109)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1LTex3-0006Dl-SO
	for grub-devel@gnu.org; Sun, 01 Feb 2009 11:13:42 -0500
Received: from [85.180.18.72] (e180018072.adsl.alicedsl.de [85.180.18.72])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1LTex02hdG-0004hW; Sun, 01 Feb 2009 17:13:40 +0100
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <4985C9B9.3040100@earthlink.net>
References: <498525F5.7060609@earthlink.net> <498561A1.4090407@nic.fi>
	<4985BA25.4080506@earthlink.net> <1233501790.3440.1.camel@fz.local>
	<4985C9B9.3040100@earthlink.net>
Content-Type: text/plain
Date: Sun, 01 Feb 2009 17:13:40 +0100
Message-Id: <1233504820.3440.4.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX18Ndhy9gb4Slust0bTz3sjllrG3UD8qNoNXHzk
	FafIa/BCiioGlYvW+FWjQ6VrB1UYxjTNzFmFOfvBHpiL1KRhrB
	UFNpbTFKmVmKNWDbtDJ1Ekn4psMyeSh
X-detected-operating-system: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: Help with Grub2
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
X-List-Received-Date: Sun, 01 Feb 2009 16:13:45 -0000

Am Sonntag, den 01.02.2009, 11:11 -0500 schrieb BandiPat:

> Using the 1.96 stable release presently which is suppose to support xfs 
> now, isn't it?  If there is another version available, please send it to 
> me or point me to it.

The 1.96 release is pretty old, almost a year.
Better get the SVN trunk:
svn co svn://svn.sv.gnu.org/grub/trunk/grub2

That should hopefully work for you.

-- 
Felix Zielcke



