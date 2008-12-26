Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LGJa6-00088L-Px
	for mharc-grub-devel@gnu.org; Fri, 26 Dec 2008 15:46:50 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LGJa4-00087S-KG
	for grub-devel@gnu.org; Fri, 26 Dec 2008 15:46:48 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LGJa3-00086q-50
	for grub-devel@gnu.org; Fri, 26 Dec 2008 15:46:48 -0500
Received: from [199.232.76.173] (port=40874 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LGJa2-00086j-R3
	for grub-devel@gnu.org; Fri, 26 Dec 2008 15:46:46 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:49085
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1LGJa2-0000sj-8m
	for grub-devel@gnu.org; Fri, 26 Dec 2008 15:46:46 -0500
Received: from pinux (unknown [192.168.0.78])
	by mail.pina.cat (Postfix) with ESMTP id 6F52A288F30C3
	for <grub-devel@gnu.org>; Fri, 26 Dec 2008 21:46:45 +0100 (CET)
Received: by pinux (Postfix, from userid 1000)
	id 2EC30309; Fri, 26 Dec 2008 21:46:45 +0100 (CET)
Date: Fri, 26 Dec 2008 21:46:45 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20081226204645.GB16297@pina.cat>
References: <87bpxru9w3.fsf@jidanni.org> <87iqp6229u.fsf_-_@jidanni.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87iqp6229u.fsf_-_@jidanni.org>
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] menu.c clearer instructions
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
X-List-Received-Date: Fri, 26 Dec 2008 20:46:49 -0000


Hello,

Again: I'm not a Grub expert/mantainer, but I have been reading some
emails here and I will wear the police hat for this email:

On Dec/27/2008, jidanni@jidanni.org wrote:
> diff -C 1 menuO*.c menu.c

Could you send using diff unified format, with 3 lines of context?
(default one)

I think that people here is used to receive this diff's, not the
not-unifed format that you sent.

I suggest download from the SVN and use svn diff :-)

Also, and before somebody else will tell to you, could you write a
Changelog entry for your patches? (take a look on the current Changelog
to know the way that should be written), so you can attach the patch
(not in the mail inline) and copy in the email the Changelog entry.

Thanks,

-- 
Carles Pina i Estany		GPG id: 0x17756391
	http://pinux.info


