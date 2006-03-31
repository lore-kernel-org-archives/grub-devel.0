Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1FPA8o-0001PB-B9
	for mharc-grub-devel@gnu.org; Thu, 30 Mar 2006 22:17:38 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1FPA8m-0001P0-AV
	for grub-devel@gnu.org; Thu, 30 Mar 2006 22:17:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1FPA8i-0001Oo-Cz
	for grub-devel@gnu.org; Thu, 30 Mar 2006 22:17:35 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1FPA8i-0001Ok-5j
	for grub-devel@gnu.org; Thu, 30 Mar 2006 22:17:32 -0500
Received: from [212.85.152.101] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1FPAB1-00078q-7B
	for grub-devel@gnu.org; Thu, 30 Mar 2006 22:19:55 -0500
Received: from kotoba.oasis.nexedi.com (kotoba.oasis.nexedi.com
	[212.85.152.101])
	by kotoba.storever.com (Postfix) with ESMTP id 3A1053C00627C
	for <grub-devel@gnu.org>; Fri, 31 Mar 2006 06:25:16 +0200 (CEST)
Received: from [??1] (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id D81FA3C004AD1
	for <grub-devel@gnu.org>; Fri, 31 Mar 2006 06:25:15 +0200 (CEST)
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Fri, 31 Mar 2006 05:17:24 +0200
User-Agent: KMail/1.8.2
References: <442B0EA8.1040003@nic.fi>
In-Reply-To: <442B0EA8.1040003@nic.fi>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: quoted-printable
Content-Disposition: inline
Message-Id: <200603310517.24534.okuji@enbug.org>
X-Bogosity: No, tests=bogofilter, spamicity=0.499514, version=0.17.2
Subject: Re: [patch] Added support to optimize fills and blits.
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
X-List-Received-Date: Fri, 31 Mar 2006 03:17:36 -0000

On Thursday 30 March 2006 00:48, Vesa J=E4=E4skel=E4inen wrote:
> Here is patch attached that adds support to video subsystem so fills and
> blits could be optimized. It contains sample implementation for VBE
> driver (it is not fastest possible, but gives some performance
> improvement over previous one).

It looks good to me. Please go ahead. :)

Okuji


