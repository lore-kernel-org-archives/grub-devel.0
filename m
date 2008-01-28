Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JJXJx-000451-8C
	for mharc-grub-devel@gnu.org; Mon, 28 Jan 2008 11:58:57 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JJXJv-00044k-64
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:58:55 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JJXJt-00044W-K6
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:58:54 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JJXJt-00044T-Ht
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:58:53 -0500
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1JJXJt-0006du-4A
	for grub-devel@gnu.org; Mon, 28 Jan 2008 11:58:53 -0500
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1JJXJp-00082N-WB
	for grub-devel@gnu.org; Mon, 28 Jan 2008 17:58:51 +0100
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1JJXIF-0004JC-VO
	for grub-devel@gnu.org; Mon, 28 Jan 2008 17:57:11 +0100
Date: Mon, 28 Jan 2008 17:57:11 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080128165711.GA16431@thorin>
References: <1201490732.20392.15.camel@rd> <20080128090910.GC13368@thorin>
	<20080128093028.GA29689@thorin> <1201527891.15848.6.camel@dv>
	<20080128162900.GA9715@thorin> <1201538047.5810.0.camel@dv>
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <1201538047.5810.0.camel@dv>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: GRUB_MOD_GAP for non-ieee1275 ELF platforms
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
X-List-Received-Date: Mon, 28 Jan 2008 16:58:55 -0000

On Mon, Jan 28, 2008 at 11:34:07AM -0500, Pavel Roskin wrote:
> 
> On Mon, 2008-01-28 at 17:29 +0100, Robert Millan wrote:
> > On Mon, Jan 28, 2008 at 08:44:51AM -0500, Pavel Roskin wrote:
> > > > What do you suggest?
> > > 
> > > I would prefer to have GRUB_MOD_GAP is all headers.  Once it's not
> > > needed, it could be removed across the board.
> > 
> > Ok, does this seem fine?
> 
> Looks good to me.  Thanks!

Committed.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call… if you are unable to speak?
(as seen on /.)


