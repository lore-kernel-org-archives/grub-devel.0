Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1D9UdA-0002NT-Ma
	for mharc-grub-devel@gnu.org; Thu, 10 Mar 2005 15:51:41 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1D9Ud6-0002Jb-GF
	for grub-devel@gnu.org; Thu, 10 Mar 2005 15:51:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1D9Ucy-0002GY-S4
	for grub-devel@gnu.org; Thu, 10 Mar 2005 15:51:31 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1D9Ucx-00027f-B6
	for grub-devel@gnu.org; Thu, 10 Mar 2005 15:51:27 -0500
Received: from [212.43.237.68] (helo=kotoba.storever.com)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1D9UB9-0003Bl-7M
	for grub-devel@gnu.org; Thu, 10 Mar 2005 15:22:43 -0500
Received: from ASSP-nospam (localhost [127.0.0.1])
	by kotoba.storever.com (Postfix) with ESMTP id 8C5AAFFC1FE0
	for <grub-devel@gnu.org>; Thu, 10 Mar 2005 21:22:42 +0100 (CET)
Received: from 127.0.0.1 ([127.0.0.1] helo=localhost) by ASSP-nospam ;
	10 Mar 05 20:22:42 -0000
From: "Yoshinori K. Okuji" <okuji@enbug.org>
Organization: enbug.org
To: The development of GRUB 2 <grub-devel@gnu.org>
Date: Thu, 10 Mar 2005 21:22:41 +0100
User-Agent: KMail/1.7.1
References: <4225D5CE.4050909@auto.ucl.ac.be> <87is41lu26.fsf@student.han.nl>
	<422EC152.2060106@auto.ucl.ac.be>
In-Reply-To: <422EC152.2060106@auto.ucl.ac.be>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200503102122.42050.okuji@enbug.org>
Subject: Re: compiling with 2.95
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
X-List-Received-Date: Thu, 10 Mar 2005 20:51:37 -0000

On Wednesday 09 March 2005 10:26 am, Vincent Guffens wrote:
> I had a look in google about unnamed unions and I have seen some
> references about them with 2.95 but I was not able to compile with them.
> Maybe there is a gcc switch for them ?

I have no idea.

> Also, when compiling with an "old" system, there is this sed error message:
>
> sed: -e expression #1, char 69: Extra characters after command
>
> the sed version is:
> $ sed -V
> GNU sed version 3.02
>
> so I have also replaced in gencmdlist.sh the following line:
>
> #grep -v "^#" | sed -ne "/grub_register_command *( *\"/{s/.*(
> *\"\([^\"]*\)\".*/\1: $module/;p}"
> grep -v "^#" | grep -e "grub_register_command *( *\"" | sed -ne
> "s/.*grub_register_command *( *\"\([^,\"]*\).*/\1: $module/;p"

Oh, really? This is a very standard sed expression, I think. Ummh... What 
should I do?

Okuji


