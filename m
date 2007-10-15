Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1IhNhS-0008Oq-QB
	for mharc-grub-devel@gnu.org; Mon, 15 Oct 2007 07:01:30 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1IhNhR-0008Oe-7Q
	for grub-devel@gnu.org; Mon, 15 Oct 2007 07:01:29 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1IhNhP-0008ON-Ow
	for grub-devel@gnu.org; Mon, 15 Oct 2007 07:01:28 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1IhNhP-0008OK-KF
	for grub-devel@gnu.org; Mon, 15 Oct 2007 07:01:27 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1IhNhP-0004po-4I
	for grub-devel@gnu.org; Mon, 15 Oct 2007 07:01:27 -0400
Received: from [192.168.10.6] (helo=thorin)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1IhNhM-0001qy-Pa
	for grub-devel@gnu.org; Mon, 15 Oct 2007 13:01:26 +0200
Received: from rmh by thorin with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1IhNgt-0000xF-QV
	for grub-devel@gnu.org; Mon, 15 Oct 2007 13:00:55 +0200
Date: Mon, 15 Oct 2007 13:00:55 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20071015110055.GA3483@thorin>
References: <20071005095948.GA27825@thorin> <20071005123008.GA3916@thorin>
	<20071006201644.GA8454@thorin> <20071014154911.GA23357@thorin>
	<878x64u7u0.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <878x64u7u0.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: by monty-python.gnu.org: Genre and OS details not
	recognized.
Subject: Re: [PATCH] do not require that device is a partition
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
X-List-Received-Date: Mon, 15 Oct 2007 11:01:29 -0000

On Mon, Oct 15, 2007 at 09:59:19AM +0200, Marco Gerards wrote:
> 
> "Do not probe for filesystem when dev->disk is unset."
> 
> This was already the case, right?  So perhaps this line should be removed?

No, that was another bug:

17:05 < nyu> we're probing for filesystems on NICs currently
17:06 < nyu> it's one of the entry conditions
17:06 < marco_g> That's wrong :)

> Feel free to commit it.

Done.

-- 
Robert Millan

<GPLv2> I know my rights; I want my phone call!
<DRM> What use is a phone call, if you are unable to speak?
(as seen on /.)


