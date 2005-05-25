Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1DasV9-00052e-A8
	for mharc-grub-devel@gnu.org; Wed, 25 May 2005 05:48:35 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1DasV1-0004zo-A8
	for grub-devel@gnu.org; Wed, 25 May 2005 05:48:28 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1DasUx-0004xA-Hx
	for grub-devel@gnu.org; Wed, 25 May 2005 05:48:24 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1DasUw-0004ou-WE
	for grub-devel@gnu.org; Wed, 25 May 2005 05:48:23 -0400
Received: from [193.96.115.65] (helo=relay.materna.de)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1DasFH-00016S-Mh
	for grub-devel@gnu.org; Wed, 25 May 2005 05:32:11 -0400
Received: from ganymed.materna.de (ganymed.materna.de [139.2.34.141])
	by relay.materna.de (Postfix) with ESMTP id 1B0A6680C;
	Wed, 25 May 2005 11:31:47 +0200 (MEST)
Received: from ganymed.materna.de (localhost [127.0.0.1])
	by mail.materna.de (Postfix) with ESMTP id E641B245E7;
	Wed, 25 May 2005 11:31:46 +0200 (MEST)
Received: from seven.materna.de (seven.materna.de [139.2.152.163])
	by mail.materna.de (Postfix) with ESMTP id CE4E924453;
	Wed, 25 May 2005 11:31:46 +0200 (MEST)
From: Tobias Wollgam <tobias.wollgam@materna.de>
Organization: Materna GmbH
To: Vincent Guffens <guffens@inma.ucl.ac.be>
Date: Wed, 25 May 2005 11:31:46 +0200
User-Agent: KMail/1.7.2
References: <4293032C.3090404@inma.ucl.ac.be>
In-Reply-To: <4293032C.3090404@inma.ucl.ac.be>
MIME-Version: 1.0
Content-Type: text/plain;
  charset="iso-8859-1"
Content-Transfer-Encoding: 7bit
Content-Disposition: inline
Message-Id: <200505251131.46485.tobias.wollgam@materna.de>
Cc: The development of GRUB 2 <grub-devel@gnu.org>
Subject: Re: network support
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
X-List-Received-Date: Wed, 25 May 2005 09:48:29 -0000


> Tobias Wollgam wrote:
> > Hi!
> >
> > Is there a patch available? There is still nothing in cvs relative
> > to networking.
> >
> > TIA,
> >
> > 	Tobias
>
> There is no patch, I've been working on it on my own but I have
> nothing ready as I had other things to do meanwhile. I have grub
> sending bootp request and configuring its network interface with the
> reply. The link between the file system and tftp is being done. I can
> send you the code if you want to.

Yes, I would like to test the code or have a look at it. If it is not 
too big (around 5MB is ok) you could mail it.



