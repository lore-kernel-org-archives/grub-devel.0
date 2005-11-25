Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1Efjwh-0002H5-5O
	for mharc-grub-devel@gnu.org; Fri, 25 Nov 2005 15:13:23 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1Efjwe-0002FH-Kl
	for grub-devel@gnu.org; Fri, 25 Nov 2005 15:13:20 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EfjwT-000295-6l
	for grub-devel@gnu.org; Fri, 25 Nov 2005 15:13:20 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EfjwS-00028v-UN
	for grub-devel@gnu.org; Fri, 25 Nov 2005 15:13:09 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EfjwS-0006Vn-5r
	for grub-devel@gnu.org; Fri, 25 Nov 2005 15:13:08 -0500
Received: from kotoba.storever.com (kotoba.oasis.nexedi.com [212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id DF0733C000E3A
	for <grub-devel@gnu.org>; Fri, 25 Nov 2005 21:26:21 +0100 (CET)
Received: from ip6-localhost (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id C30823C000E77
	for <grub-devel@gnu.org>; Fri, 25 Nov 2005 21:26:21 +0100 (CET)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 25 Nov 2005 21:12:55 +0100
User-Agent: KMail/1.7.2
References: <200511182237.33441.T.E.Baldwin99@members.leeds.ac.uk>
	<2142c555064066b0c3d477dd0bd79ed7@penguinppc.org>
	<200511201515.16914.T.E.Baldwin99@members.leeds.ac.uk>
In-Reply-To: <200511201515.16914.T.E.Baldwin99@members.leeds.ac.uk>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-2022-jp"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200511252112.55756.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.500660, version=0.17.2
Subject: Re: RISC OS rescue mode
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
X-List-Received-Date: Fri, 25 Nov 2005 20:13:21 -0000

On Sunday 20 November 2005 04:15 pm, Timothy Baldwin wrote:
> In the source any name is possible if build system is changed to allow
> renaming files before/during installation.

One way is to use configure; At the end, you can produce a file with AC_OUTPUT 
from a template file, and you can name it arbitrarily.

Okuji



