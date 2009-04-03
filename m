Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1LppoI-00079l-TF
	for mharc-grub-devel@gnu.org; Fri, 03 Apr 2009 16:16:18 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1LppoH-00077k-Ic
	for grub-devel@gnu.org; Fri, 03 Apr 2009 16:16:17 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1LppoG-00076u-TE
	for grub-devel@gnu.org; Fri, 03 Apr 2009 16:16:17 -0400
Received: from [199.232.76.173] (port=46762 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1LppoG-00076a-Lk
	for grub-devel@gnu.org; Fri, 03 Apr 2009 16:16:16 -0400
Received: from mail.nexedi.com ([91.121.25.85]:35574 helo=nexedi.com)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <okuji@enbug.org>) id 1LppoG-0000vw-D6
	for grub-devel@gnu.org; Fri, 03 Apr 2009 16:16:16 -0400
Received: from [10.8.0.46] (unknown [10.8.0.46])
	by nexedi.com (Postfix) with ESMTP id CF16A3DE15
	for <grub-devel@gnu.org>; Fri,  3 Apr 2009 22:16:13 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Sat, 4 Apr 2009 05:16:10 +0900
User-Agent: KMail/1.9.10
References: <200904040443.50628.okuji@enbug.org>
	<ca0f59980904031256q5cb15912t5cf7ad49826a68f8@mail.gmail.com>
In-Reply-To: <ca0f59980904031256q5cb15912t5cf7ad49826a68f8@mail.gmail.com>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200904040516.10598.okuji@enbug.org>
X-detected-operating-system: by monty-python.gnu.org: GNU/Linux 2.6 (newer, 3)
Subject: Re: r2010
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
X-List-Received-Date: Fri, 03 Apr 2009 20:16:17 -0000

On Saturday 04 April 2009 04:56:14 Bean wrote:
> On Sat, Apr 4, 2009 at 3:43 AM, Yoshinori K. Okuji <okuji@enbug.org> wrote:
> > At r2010, Bean added fake_bios_data, and this function calls grub_printf.
> > Why not grub_dprintf? Was there any reason to print a message on the
> > screen?
>
> Hi,
>
> Well, I'm actually planning to move fake_bios_data to a separate
> module loadbios, so that linux loader would be cleaner.

I am afraid that you've got a disease of making more modules. This is a bad 
disease. I have seen some projects which failed in refactoring due to this 
disease (e.g. Zope3).

> The message is 
> for debug purpose, it could be replaced with grub_dprintf.

OK.

Regards,
Okuji


