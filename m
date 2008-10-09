Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KnsDN-00015N-Lh
	for mharc-grub-devel@gnu.org; Thu, 09 Oct 2008 05:53:49 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KnsDM-000141-7e
	for grub-devel@gnu.org; Thu, 09 Oct 2008 05:53:48 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KnsDJ-00012g-FL
	for grub-devel@gnu.org; Thu, 09 Oct 2008 05:53:46 -0400
Received: from [199.232.76.173] (port=42990 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KnsDI-00012Z-U7
	for grub-devel@gnu.org; Thu, 09 Oct 2008 05:53:45 -0400
Received: from moutng.kundenserver.de ([212.227.126.188]:53191)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KnsDH-0003RQ-Qv
	for grub-devel@gnu.org; Thu, 09 Oct 2008 05:53:44 -0400
Received: from [85.180.55.81] (e180055081.adsl.alicedsl.de [85.180.55.81])
	by mrelayeu.kundenserver.de (node=mrelayeu3) with ESMTP (Nemesis)
	id 0MKxQS-1KnsDF40Rc-0000Pj; Thu, 09 Oct 2008 11:53:42 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <200810072124.47987.okuji@enbug.org>
References: <20080801144818.GA17609@thorin> <20080801153934.GA20000@thorin>
	<CA8D6422F1E0436399F3A76CD929DE91@fz>
	<200810072124.47987.okuji@enbug.org>
Content-Type: text/plain
Date: Thu, 09 Oct 2008 11:53:40 +0200
Message-Id: <1223546020.4143.1.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX19viSdlqBps5MEoxPp0NM1RonFtUzE+eD2HdSg
	mno/YMXmD7+mCdnlwm7Q9zJOrwmfqHUc7eDWWeysKYWH8ohyKn
	3SR5pLU5OqMhN4khCS1By9XXU3uTiqi
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6? (barebone, rare!)
Subject: Re: rename grub to grub-legacy ?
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
X-List-Received-Date: Thu, 09 Oct 2008 09:53:48 -0000

Am Dienstag, den 07.10.2008, 21:24 +0200 schrieb Yoshinori K. Okuji:
> 
> I have no objection. Sorry for a slow response.

So if I understand it right then
`svn mv svn+ssh://svn.sv.gnu.org/grub/trunk/grub svn+ssh://svn.sv.gnu.org/grub/trunk/grub-legacy'
should do it, inclusive saving the history?
I just better ask before trying it out :)



