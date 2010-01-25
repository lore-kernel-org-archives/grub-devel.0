Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1NZJQJ-0002Sh-OI
	for mharc-grub-devel@gnu.org; Mon, 25 Jan 2010 02:31:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1NZJQG-0002RU-0I
	for grub-devel@gnu.org; Mon, 25 Jan 2010 02:31:44 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1NZJQA-0002OF-Dr
	for grub-devel@gnu.org; Mon, 25 Jan 2010 02:31:42 -0500
Received: from [199.232.76.173] (port=50104 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1NZJQA-0002O6-5g
	for grub-devel@gnu.org; Mon, 25 Jan 2010 02:31:38 -0500
Received: from xvm-190-8.ghst.net ([217.70.190.8]:44565 helo=aybabtu.com)
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh-ml@aybabtu.com>) id 1NZJQ9-0002DV-Px
	for grub-devel@gnu.org; Mon, 25 Jan 2010 02:31:37 -0500
Received: from [192.168.10.10] (helo=thorin)
	by aybabtu.com with esmtp (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZJQ8-0006p9-7j
	for grub-devel@gnu.org; Mon, 25 Jan 2010 08:31:36 +0100
Received: from rmh by thorin with local (Exim 4.69)
	(envelope-from <rmh-ml@aybabtu.com>) id 1NZJQ7-0003Y6-Nc
	for grub-devel@gnu.org; Mon, 25 Jan 2010 08:31:35 +0100
Date: Mon, 25 Jan 2010 08:31:35 +0100
From: Robert Millan <rmh@aybabtu.com>
To: The development of GNU GRUB <grub-devel@gnu.org>
Message-ID: <20100125073135.GB13584@thorin>
References: <20090817140657.GP32551@thorin>
	<d7ead6de0908170734w5d0bd66dqc01fd427bb76c4a@mail.gmail.com>
	<d7ead6de0908231557k4d41cd6dh3aecb6167d4747ba@mail.gmail.com>
	<d7ead6de0908240639we4c66eeuf6084153f53c7d94@mail.gmail.com>
	<alpine.GSO.2.00.0908251335390.399388@oretfbsg.Jrfg.Fha.PBZ>
	<d7ead6de0908251412we8e0d3fy7c7b79be2e8df90a@mail.gmail.com>
	<20100122165300.GA14428@thorin> <4B59E869.700@gmail.com>
	<20100124204118.GA10054@thorin> <4B5CE810.7060407@gmail.com>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <4B5CE810.7060407@gmail.com>
Organization: free as in freedom
X-Message-Flag: Worried about Outlook viruses? Switch to Thunderbird!
	www.mozilla.com/thunderbird
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.18 (2008-05-17)
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: [PATCH] nested partitions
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
X-List-Received-Date: Mon, 25 Jan 2010 07:31:44 -0000

On Sun, Jan 24, 2010 at 06:38:40PM -0600, Bruce Dubbs wrote:
> I like this idea, but wonder if it would be useful to have something  
> like (grub drive, partition type, filesystem type) for each partition to  
> consider.  For example:
>
> (hd0,gpt1,ext2)

Filesystems have essentially the same problem, but collision is much less
likely, and "nested filesystems" are already handled like an oddity (via
loop command) for which responsibility is left to the user.

>> With this approach, the burden is no longer in GRUB.  Then I don't care
>> how weird disk layouts can become, because GRUB doesn't have to probe
>> them.  We can even support things like this if it makes users happy:
>>
>>   (hd0,bsd2,msdos1,sun1,apple4,msdos1)
>
> Can you translate that.  I don't understand.

When you hide complexity from the user, the user doesn't generally care or
want to understand what this involves.  When we accept "(hd0,1)" from the
user, it implies we know what's the partition label in hd0, but reality is
that we're just guessing.  User, however, will expect things to "just work",
and if they fail will blame it on GRUB.  This is what I refer to when I
speak of burden.

-- 
Robert Millan

  "Be the change you want to see in the world" -- Gandhi


