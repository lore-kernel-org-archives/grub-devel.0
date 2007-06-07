Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1HwLjg-0005EL-M0
	for mharc-grub-devel@gnu.org; Thu, 07 Jun 2007 13:25:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1HwLje-0005BY-CB
	for grub-devel@gnu.org; Thu, 07 Jun 2007 13:25:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1HwLjd-00059v-BS
	for grub-devel@gnu.org; Thu, 07 Jun 2007 13:25:21 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1HwLjd-00059h-1V
	for grub-devel@gnu.org; Thu, 07 Jun 2007 13:25:21 -0400
Received: from aybabtu.com ([69.60.117.155])
	by monty-python.gnu.org with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.60) (envelope-from <rmh@aybabtu.com>) id 1HwLjc-0004HG-F5
	for grub-devel@gnu.org; Thu, 07 Jun 2007 13:25:20 -0400
Received: from [192.168.10.6] (helo=aragorn)
	by aybabtu.com with esmtps (TLS-1.0:RSA_AES_256_CBC_SHA1:32)
	(Exim 4.63) (envelope-from <rmh@aybabtu.com>) id 1HwLjV-0000Ou-42
	for grub-devel@gnu.org; Thu, 07 Jun 2007 19:25:13 +0200
Received: from rmh by aragorn with local (Exim 4.63)
	(envelope-from <rmh@aybabtu.com>) id 1HwLk5-0006Kt-5c
	for grub-devel@gnu.org; Thu, 07 Jun 2007 19:25:49 +0200
Date: Thu, 7 Jun 2007 19:25:49 +0200
From: Robert Millan <rmh@aybabtu.com>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20070607172549.GA24117@aragorn>
References: <466A581F.4060504@raulete.net> <87ps4a5kbo.fsf@xs4all.nl>
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <87ps4a5kbo.fsf@xs4all.nl>
Organization: free as in freedom
X-Message-Flag: Microsoft discourages use of Outlook.
X-Debbugs-No-Ack: true
User-Agent: Mutt/1.5.13 (2006-08-11)
X-detected-kernel: Genre and OS details not recognized.
Subject: pager (Re: grub2 miscelanea questions (1/2))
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
X-List-Received-Date: Thu, 07 Jun 2007 17:25:22 -0000

On Tue, Jun 05, 2007 at 08:26:35PM +0200, Marco Gerards wrote:
> > 5.1) pager
> > -------------
> >
> > When I want to do a big ls the output does not stop screen by screen...
> > Is there any hidden pager that I do not know?
> > Maybe is not implemented yet?
> 
> set pager=1
> 
> It just isn't documented :-/

How come it isn't default?  Is there any drawback to this?

-- 
Robert Millan

My spam trap is honeypot@aybabtu.com.  Note: this address is only intended
for spam harvesters.  Writing to it will get you added to my black list.


