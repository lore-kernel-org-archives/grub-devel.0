Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1CuWRJ-0004vj-EJ
	for mharc-grub-devel@gnu.org; Fri, 28 Jan 2005 08:45:33 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1CuWRD-0004uW-6N
	for grub-devel@gnu.org; Fri, 28 Jan 2005 08:45:31 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1CuWR2-0004tq-GE
	for grub-devel@gnu.org; Fri, 28 Jan 2005 08:45:18 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1CuWPm-0004RA-VD
	for grub-devel@gnu.org; Fri, 28 Jan 2005 08:43:59 -0500
Received: from [157.24.2.30] (helo=smtp1.cc.lut.fi)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1CuVcA-0002AS-TK
	for grub-devel@gnu.org; Fri, 28 Jan 2005 07:52:43 -0500
Received: from localhost (smtp1 [127.0.0.1])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 279D170098
	for <grub-devel@gnu.org>; Fri, 28 Jan 2005 14:52:42 +0200 (EET)
Received: from smtp1.cc.lut.fi ([127.0.0.1])
	by localhost (smtp1.cc.lut.fi [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 07983-12 for <grub-devel@gnu.org>;
	Fri, 28 Jan 2005 14:52:41 +0200 (EET)
Received: from [157.24.102.107] (lk4-a-4-1.lnet.lut.fi [157.24.102.107])
	by smtp1.cc.lut.fi (Postfix) with ESMTP id 8EF8070016
	for <grub-devel@gnu.org>; Fri, 28 Jan 2005 14:52:41 +0200 (EET)
Message-ID: <41FA359D.5050507@nic.fi>
Date: Fri, 28 Jan 2005 14:52:45 +0200
From: chaac <chaac@nic.fi>
User-Agent: Mozilla Thunderbird 1.0 (Windows/20041206)
X-Accept-Language: en-us, en
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <87mzut3f3c.fsf@marco.marco-g.com>
In-Reply-To: <87mzut3f3c.fsf@marco.marco-g.com>
Content-Type: text/plain; charset=ISO-8859-1; format=flowed
X-Virus-Scanned: by lut.fi
Content-Transfer-Encoding: quoted-printable
Subject: Re: New commands (reboot, halt, help)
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
X-List-Received-Date: Fri, 28 Jan 2005 13:45:31 -0000

Marco Gerards wrote:
> Hi,
>=20
> Here is a patch to add the commands reboot, halt (i386/pc) and reboot
> (i386/pc).  The halt and reboot commands for the PPC will follow
> later.
>=20
> I will commit this patch on Monday, if there are no problems with it.

Just a suggestion, halt is quite unixish way for saying shutdown. So=20
would shutdown command be more intuitive to non unix users?

Thanks,
Vesa J=E4=E4skel=E4inen


