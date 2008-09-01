Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KaHOl-0000dD-Lr
	for mharc-grub-devel@gnu.org; Mon, 01 Sep 2008 17:57:23 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KaHOk-0000d5-Nm
	for grub-devel@gnu.org; Mon, 01 Sep 2008 17:57:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KaHOi-0000ch-FF
	for grub-devel@gnu.org; Mon, 01 Sep 2008 17:57:21 -0400
Received: from [199.232.76.173] (port=54637 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KaHOi-0000ce-9R
	for grub-devel@gnu.org; Mon, 01 Sep 2008 17:57:20 -0400
Received: from aybabtu.com ([69.60.117.155]:56106)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1KaHOi-0003Hv-0J
	for grub-devel@gnu.org; Mon, 01 Sep 2008 17:57:20 -0400
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.69) (envelope-from <rmh@aybabtu.com>) id 1KaHEc-0003cK-HD
	for grub-devel@gnu.org; Mon, 01 Sep 2008 23:46:54 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1KaHNG-0002vH-U6
	for grub-devel@gnu.org; Mon, 01 Sep 2008 23:55:50 +0200
Date: Mon, 1 Sep 2008 23:55:50 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20080901215550.GB11081@thorin>
References: <1219943377.4598.56.camel@fz.local> <20080830120153.GG16775@thorin>
	<1220099792.21696.9.camel@fz.local> <20080830124245.GJ16775@thorin>
	<1220268256.4181.14.camel@fz.local>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <1220268256.4181.14.camel@fz.local>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] new static const char[] channel (was: modname)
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
X-List-Received-Date: Mon, 01 Sep 2008 21:57:22 -0000

On Mon, Sep 01, 2008 at 01:24:16PM +0200, Felix Zielcke wrote:
> Am Samstag, den 30.08.2008, 14:42 +0200 schrieb Robert Millan:
> 
> > 
> > grub_dprintf itself refers to that as "condition".  I'd personally prefer
> > "channel" though.  What do others think?
> 
> I used now just channel, if others have better suggestions a
> s/channel/whatever shouldn't be too difficult.
> The only grub_dprintf calls that I haven't touched now are in
> fs/reiserfs.c
> It uses "reiserfs" and "reiserfs_tree", I wasn't sure if I should merge
> them or make a channel2="reiserfs_tree"

Or perhaps debug_channel, to make it less ambigous?

Looks fine to me, but please wait a bit to see if others have any opinion
on this.

-- 
Robert Millan

  The DRM opt-in fallacy: "Your data belongs to us. We will decide when (and
  how) you may access your data; but nobody's threatening your freedom: we
  still allow you to remove your data and not access it at all."


