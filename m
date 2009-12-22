Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NN90n-0006Fz-Px
	for mharc-grub-devel@gnu.org; Tue, 22 Dec 2009 12:59:09 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NN90l-0006F1-Ft
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:59:07 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NN90h-0006Cq-Qh
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:59:07 -0500
Received: from [199.232.76.173] (port=47742 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NN90h-0006Ce-E6
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:59:03 -0500
Received: from mail.gmx.net ([213.165.64.20]:39077)
	by monty-python.gnu.org with smtp (Exim 4.60)
	(envelope-from <ahpublic@gmx.net>) id 1NN90f-0003PP-Py
	for grub-devel@gnu.org; Tue, 22 Dec 2009 12:59:02 -0500
Received: (qmail 5299 invoked by uid 0); 22 Dec 2009 17:58:58 -0000
Received: from 84.137.112.134 by www077.gmx.net with HTTP;
	Tue, 22 Dec 2009 18:58:56 +0100 (CET)
Content-Type: text/plain; charset="iso-8859-1"
Date: Tue, 22 Dec 2009 18:58:56 +0100
From: =?iso-8859-1?Q?=22Andr=E9_Heynatz=22?= <ahpublic@gmx.net>
In-Reply-To: <1261502660.3138.12.camel@fz.local>
Message-ID: <20091222175856.114800@gmx.net>
MIME-Version: 1.0
References: <20091222170208.19290@gmx.net> <1261502660.3138.12.camel@fz.local>
To: The development of GNU GRUB <grub-devel@gnu.org>
X-Authenticated: #10011330
X-Flags: 0001
X-Mailer: WWW-Mail 6100 (Global Message Exchange)
X-Priority: 3
X-Provags-ID: V01U2FsdGVkX1+TPFAdP+6TKPIi2tkYEUrptT7mpe7hrpdlp6a8xt
	l+JGvlRYVD/Vf7f3Y00FoH6cjTwPlj0NYPhw== 
Content-Transfer-Encoding: 8bit
X-GMX-UID: t21Da7xNeSEqZKOh83QhtiN+IGRvb4D9
X-FuHaFi: 0.52
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: How to install grub on fakeraid (raid 0) which spans 2 TB?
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
X-List-Received-Date: Tue, 22 Dec 2009 17:59:07 -0000


-------- Original-Nachricht --------
> Datum: Tue, 22 Dec 2009 18:24:20 +0100
> Von: Felix Zielcke <fzielcke@z-51.de>
> An: The development of GNU GRUB <grub-devel@gnu.org>
> Betreff: Re: How to install grub on fakeraid (raid 0) which spans 2 TB?

> Am Dienstag, den 22.12.2009, 18:02 +0100 schrieb "André Heynatz":
> > I have bought two 1 TB harddisks and one 2 TB harddisk (backup).
> > I want to use the 1 TB harddisks in a RAID 0 array (Intel ICH8R
> > Fakeraid).
> > 
> 
> > I wanted to install Linux, then create the data partition with
> > Win XP SP3 Disk Management Tool. The Linux install failed
> > because Ubuntu wanted to install GRUB1 which is not part of
> > the install CD. 
> 
> There was a bug that GRUB Legacy wasn't included on the karmic DVD but
> that should have been fixed already. So make sure you use a fresh image
> file.
> 
> > I wonder that Ubuntu uses GRUB2 at all at the
> > moment because the FakeRaid support is still lacking which was
> > known before release (a severe regression).
> 
> That's why grub-installer uses still GRUB Legacy in case /boot is on a
> dmraid.
> 
> 
> GRUB Legacy is complete dead for us, so if you want to have help for
> that you have to ask at some Ubuntu place or somewhere else.
> With GRUB 2 you could try the lucid (10.04) package out.
> At least grub-probe should work there.
> But I never tested if grub-setup works and so not if it actually boots
> correctly from a dmraid.
> 
> -- 
> Felix Zielcke
> Proud Debian Maintainer and GNU GRUB developer

I know my initial mail is very long. Please read it completely. At first I have tried GRUB1, then I have tried GRUB2 with the Lucid package - no success yet. The autodetection of operating systems is better in GRUB2, so I would prefer to use the new version. But it does not work even though dmraid is recognized. The configuration seems to be ok, but I cannot boot.
With GRUB1 I had more success, but not with the partition order I chose because of a bug in the Windows XP SP3 Disk Management Tool. All details are in my post.

Thanks for your help,

André

-- 
GRATIS für alle GMX-Mitglieder: Die maxdome Movie-FLAT!
Jetzt freischalten unter http://portal.gmx.net/de/go/maxdome01


