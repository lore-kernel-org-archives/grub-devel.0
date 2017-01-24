Received: from list by lists.gnu.org with archive (Exim 4.71)
	id 1cW68v-0001qI-IX
	for mharc-grub-devel@gnu.org; Tue, 24 Jan 2017 13:48:33 -0500
Received: from eggs.gnu.org ([2001:4830:134:3::10]:55608)
	by lists.gnu.org with esmtp (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1cW68r-0001oX-0t
	for grub-devel@gnu.org; Tue, 24 Jan 2017 13:48:32 -0500
Received: from Debian-exim by eggs.gnu.org with spam-scanned (Exim 4.71)
	(envelope-from <lsorense@csclub.uwaterloo.ca>) id 1cW68o-00075S-Dj
	for grub-devel@gnu.org; Tue, 24 Jan 2017 13:48:29 -0500
Received: from caffeine.csclub.uwaterloo.ca ([129.97.134.17]:54812)
	by eggs.gnu.org with esmtps (TLS1.0:DHE_RSA_AES_256_CBC_SHA1:32)
	(Exim 4.71) (envelope-from <lsorense@csclub.uwaterloo.ca>)
	id 1cW68o-00072m-8h
	for grub-devel@gnu.org; Tue, 24 Jan 2017 13:48:26 -0500
Received: by caffeine.csclub.uwaterloo.ca (Postfix, from userid 20367)
	id BBA95C40F4; Tue, 24 Jan 2017 13:48:23 -0500 (EST)
Date: Tue, 24 Jan 2017 13:48:23 -0500
To: The development of GNU GRUB <grub-devel@gnu.org>
Subject: Re: [PATCH] Add fwconfig command
Message-ID: <20170124184823.GX17365@csclub.uwaterloo.ca>
References: <20170124173626.GB973@riva.ucam.org>
	<968740471129481911@scdbackup.webframe.org>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <968740471129481911@scdbackup.webframe.org>
User-Agent: Mutt/1.5.23 (2014-03-12)
From: lsorense@csclub.uwaterloo.ca (Lennart Sorensen)
X-detected-operating-system: by eggs.gnu.org: GNU/Linux 2.2.x-3.x [generic]
	[fuzzy]
X-Received-From: 129.97.134.17
X-BeenThere: grub-devel@gnu.org
X-Mailman-Version: 2.1.21
Precedence: list
List-Id: The development of GNU GRUB <grub-devel.gnu.org>
List-Unsubscribe: <https://lists.gnu.org/mailman/options/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=unsubscribe>
List-Archive: <http://lists.gnu.org/archive/html/grub-devel/>
List-Post: <mailto:grub-devel@gnu.org>
List-Help: <mailto:grub-devel-request@gnu.org?subject=help>
List-Subscribe: <https://lists.gnu.org/mailman/listinfo/grub-devel>,
	<mailto:grub-devel-request@gnu.org?subject=subscribe>
X-List-Received-Date: Tue, 24 Jan 2017 18:48:32 -0000

On Tue, Jan 24, 2017 at 07:18:13PM +0100, Thomas Schmitt wrote:
> One should emphasize that the FSF when designing new license versions only
> considers compatibility to older FSF licenses if they bear the "or later"
> clause.
> 
> E.g. it is not possible to combine GPL version 2 software with LGPL version 3
> software if the GPL does not offer the opportunity to get upgraded to GPL
> version 3. That's because LGPL 3 forbids some patent evilness whereas GPL 2
> forbids to add forbiddances.
>   https://www.gnu.org/licenses/license-list.en.html#LGPLv3
> 
> According to Richard Stallman, the design flaw is not in LGPL 3 but in issueing
> GPL 2 without "or later" clause. (Company lawyers may well contradict.)

Yes the nice GPL feature where you can't add anything to it, unless you
are the FSF, then you can.

Some people don't like handing future control to someone else like that.

Most users of the GPL seem OK with it though.

-- 
Len Sorensen

