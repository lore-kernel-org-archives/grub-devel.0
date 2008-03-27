Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1JeuNw-0000Uh-Jx
	for mharc-grub-devel@gnu.org; Thu, 27 Mar 2008 11:51:24 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1JeuNu-0000UG-I7
	for grub-devel@gnu.org; Thu, 27 Mar 2008 11:51:22 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1JeuNs-0000TT-W7
	for grub-devel@gnu.org; Thu, 27 Mar 2008 11:51:22 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1JeuNs-0000TO-Li
	for grub-devel@gnu.org; Thu, 27 Mar 2008 11:51:20 -0400
Received: from server1.secure-linux-server.com ([207.44.172.97])
	by monty-python.gnu.org with esmtps
	(TLS-1.0:DHE_RSA_3DES_EDE_CBC_SHA1:24) (Exim 4.60)
	(envelope-from <azez@ufomechanic.net>) id 1JeuNs-0001Km-9J
	for grub-devel@gnu.org; Thu, 27 Mar 2008 11:51:20 -0400
Received: from [192.168.0.180] ([82.153.158.114]) (authenticated (0 bits))
	by server1.secure-linux-server.com (8.11.6/8.11.6) with ESMTP id
	m2RH6EU14129 for <grub-devel@gnu.org>; Thu, 27 Mar 2008 17:06:21 GMT
Message-ID: <47EBC26C.4070702@ufomechanic.net>
Date: Thu, 27 Mar 2008 15:51:08 +0000
From: Amin Azez <azez@ufomechanic.net>
User-Agent: Thunderbird 2.0.0.12 (X11/20080227)
MIME-Version: 1.0
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <64fb0d6c0803251612x1018451h3af62fa796dec69b@mail.gmail.com>
	<47EAAE07.10506@nic.fi>
In-Reply-To: <47EAAE07.10506@nic.fi>
Content-Type: text/plain; charset=ISO-8859-1
Content-Transfer-Encoding: quoted-printable
X-detected-kernel: by monty-python.gnu.org: Linux 2.4-2.6
Subject: Re: GSoC Idea - Fancy Menu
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
X-List-Received-Date: Thu, 27 Mar 2008 15:51:23 -0000

* Vesa J=E4=E4skel=E4inen wrote, On 26/03/08 20:11:
> gopi wrote:
>> Hi!
>>
>> I'm GSoC student keen on taking up the "GRUB - Fancy Menu Inter face".=

> Hi Gopi,
>
> If project is listed on that page then it means that feature is not
> yet completed and it would be good to have. Previous years we have
> only had opportunity to have only one student (I think) per year so
> far for GRUB project so to pick only one, compromises has to be made.
>
> You are free to address any questions on this mailing list about any
> GRUB related GSoC questions. If you want to know something about any
> of those entries, please address it with specific question.
>
> About Fancy Menu, there has been several emails in this mailing list
> and then there is also some info about it in our wiki:
>
> http://grub.enbug.org/Subprojects/GraphicalMenu
> http://grub.enbug.org/FancyMenu

As well as supporting fancy enhancements, the menu definitions ought
also to support simple menus.
I've worked with an serial port based LCD interface supplier to have the
standard LCD produced be suitable for grub menus.

Its a 4 key 2 line 16 character interface, with 8 programable characters
(like most LCD controllers).
It can be controlled via a standard serial interface.

So grub menus ought to support short labels as well as long titles and
graphical items; and so forth.

I merely mention this here so as to influence the data structures and
config items so that the fancy menus can be based on a widely usable
structure.

Sam



