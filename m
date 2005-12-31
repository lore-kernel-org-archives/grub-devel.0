Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EskqV-0004YJ-Of
	for mharc-grub-devel@gnu.org; Sat, 31 Dec 2005 12:48:47 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EskqS-0004Wz-Pq
	for grub-devel@gnu.org; Sat, 31 Dec 2005 12:48:45 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EskqR-0004Vr-HH
	for grub-devel@gnu.org; Sat, 31 Dec 2005 12:48:43 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EskqR-0004VW-0q
	for grub-devel@gnu.org; Sat, 31 Dec 2005 12:48:43 -0500
Received: from [194.109.24.33] (helo=smtp-vbr13.xs4all.nl)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EskrA-00006t-D2
	for grub-devel@gnu.org; Sat, 31 Dec 2005 12:49:28 -0500
Received: from localhost.localdomain (mgerards.xs4all.nl [82.92.27.129])
	by smtp-vbr13.xs4all.nl (8.13.3/8.13.3) with ESMTP id jBVHlAde027042
	for <grub-devel@gnu.org>; Sat, 31 Dec 2005 18:47:10 +0100 (CET)
	(envelope-from mgerards@xs4all.nl)
Mail-Copies-To: mgerards@xs4all.nl
To: The development of GRUB 2 <grub-devel@gnu.org>
References: <43B6BA3C.1010909@gentoo.org>
From: Marco Gerards <mgerards@xs4all.nl>
Date: Sat, 31 Dec 2005 18:47:13 +0100
In-Reply-To: <43B6BA3C.1010909@gentoo.org> (Petteri =?iso-8859-1?Q?R=E4ty'?=
	=?iso-8859-1?Q?s?= message of "Sat, 31 Dec 2005 19:05:00 +0200")
Message-ID: <87u0cp9n1a.fsf@xs4all.nl>
User-Agent: Gnus/5.1007 (Gnus v5.10.7) Emacs/21.4 (gnu/linux)
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Transfer-Encoding: quoted-printable
X-Virus-Scanned: by XS4ALL Virus Scanner
Subject: Re: Executable stacks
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
X-List-Received-Date: Sat, 31 Dec 2005 17:48:45 -0000

Petteri R=E4ty <betelgeuse@gentoo.org> writes:

> Hello. GRUB2 contains executable stacks. Usually these are not needed
> and can be easily fixed.

It's funny that you mention this now. :-)

There have been a lot of reports about this already, see the
mailinglist archives.  Because of this I have added a page to the
wiki, which I just finished a few seconds ago:

http://grub.enbug.org/NestedFunctions

Please proofread it to make sure the facts are correct.  Although this
is a wiki, I hope people don't just change it so it reflects their
opinion instead of the facts I carefully added to this page.  I am
saying this because people for some reason are a bit fanatic about
this issue. ;-)

--
Marco



