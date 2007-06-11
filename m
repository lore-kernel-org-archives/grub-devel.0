Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HxoNK-0007Bf-Re
	for mharc-grub-devel@gnu.org; Mon, 11 Jun 2007 14:12:22 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HxoNI-0007Au-Ph
	for grub-devel@gnu.org; Mon, 11 Jun 2007 14:12:20 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HxoNH-0007A8-Cw
	for grub-devel@gnu.org; Mon, 11 Jun 2007 14:12:20 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HxoNH-0007A4-5i
	for grub-devel@gnu.org; Mon, 11 Jun 2007 14:12:19 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HxoNG-0001GR-Oz
	for grub-devel@gnu.org; Mon, 11 Jun 2007 14:12:18 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>)
	id 1HxoND-0005zD-Tq; Mon, 11 Jun 2007 20:12:16 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>)
	id 1HxoO3-0008KN-VN; Mon, 11 Jun 2007 20:13:07 +0200
Date: Mon, 11 Jun 2007 20:13:07 +0200
From: Robert Millan <rmh@aybabtu.com>
To: grub-devel@gnu.org
Message-ID: <20070611181307.GA31726@aragorn>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <511f47f50706101009j577262b5t68fe13a747c29722@mail.gmail.com>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Cc: shirishag75@gmail.com
Subject: Re: Some comments on grub2 on gutsy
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
X-List-Received-Date: Mon, 11 Jun 2007 18:12:21 -0000

> On the GRUB menu apart from the regular entries there is also a
> chainload to GRUB 2. When I enter that I get a menu similar to GRUB
> menu but without any entries. Dunno why it is there, can anybody
> explain ?
> 
> This is just a comment on how it looks on gutsy, nothing else, sorry
> if its out of line of context of the mailing list.

If you mean to use the Debian package, please get the official one from
debian sid (rebuilding if necessary).  This looks like an update-grub issue,
but I can't really tell since I don't know if the package has been modified
(or how).

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


