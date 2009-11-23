Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NCVhw-0001x6-Br
	for mharc-grub-devel@gnu.org; Mon, 23 Nov 2009 04:59:44 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NCVht-0001v9-Ka
	for grub-devel@gnu.org; Mon, 23 Nov 2009 04:59:41 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NCVho-0001tZ-M2
	for grub-devel@gnu.org; Mon, 23 Nov 2009 04:59:40 -0500
Received: from [199.232.76.173] (port=39107 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NCVho-0001tW-EC
	for grub-devel@gnu.org; Mon, 23 Nov 2009 04:59:36 -0500
Received: from 197.red-80-32-81.staticip.rima-tde.net ([80.32.81.197]:60836
	helo=mail.pina.cat) by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <carles@pina.cat>) id 1NCVhn-00055S-PW
	for grub-devel@gnu.org; Mon, 23 Nov 2009 04:59:36 -0500
Received: by mail.pina.cat (Postfix, from userid 1000)
	id 8876A288FBA08; Mon, 23 Nov 2009 10:59:34 +0100 (CET)
Date: Mon, 23 Nov 2009 10:59:34 +0100
From: Carles Pina i Estany <carles@pina.cat>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20091123095934.GA21603@pinux.info>
References: <20091123004418.GA14340@pina.cat> <4B09E31C.7070207@gmail.com>
	<4B09E80C.7010605@gmail.com> <20091123093341.GB25694@thorin>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20091123093341.GB25694@thorin>
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [ISSUE SOLVED] Re: bazaar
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
X-List-Received-Date: Mon, 23 Nov 2009 09:59:41 -0000


Hi,

On Nov/23/2009, Robert Millan wrote:
> On Mon, Nov 23, 2009 at 02:40:28AM +0100, Vladimir '??-coder/phcoder' Serbinenko wrote:
> > I managed to unmerge our mainstream by using raw revid (visible with bzr
> > log -n0 --show-ids) by
> > bzr branch -r revid:<..revid..> mainline mainline-real
> > If you comitted recently please check if nothing is missing
> > Carles: check your locations in
> > .bzr/branch/branch.conf
> 
> Thanks Vladimir.  Btw, there's also "bzr uncommit".
> 
> Carles, can you explain the sequence of commands you used for this to happen?
> I think I told you yesterday not to use "bzr push", and I can't think of
> another way that would lead to this.

I'm not in home now, but I'm very sure that I did:

bzr checkout of trunk (fresh checkout)
1.- cd grub
2.- bzr merge sftp://..... people/carles/gettext (as I understood from you
in IRC)

After some other things, I worked in carles/gettext in other things and
I did:
3.- cd carles/gettext (I had this from before)
4.- bzr pull of trunk??? (I don't think so)
5.- bzr commit
6.- bzr push (without any URL)

I used push but only in my branch.

I'm thinking if in some point (so point 3) I didn't move to
carles/gettext or if I in point 6 I wrote the trunk URL. These are the
only possible mistakes that I can think (possible but I think that I did
correctly)

I have all branches in home, if I can verify something for you I would
do at the evening.

-- 
Carles Pina i Estany
	http://pinux.info


