Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1KTNiB-0003oP-Q2
	for mharc-grub-devel@gnu.org; Wed, 13 Aug 2008 17:16:55 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1KTNi9-0003n6-Jk
	for grub-devel@gnu.org; Wed, 13 Aug 2008 17:16:53 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1KTNi8-0003md-3R
	for grub-devel@gnu.org; Wed, 13 Aug 2008 17:16:53 -0400
Received: from [199.232.76.173] (port=60336 helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1KTNi7-0003mX-Lw
	for grub-devel@gnu.org; Wed, 13 Aug 2008 17:16:51 -0400
Received: from moutng.kundenserver.de ([212.227.126.183]:53435)
	by monty-python.gnu.org with esmtp (Exim 4.60)
	(envelope-from <fzielcke@z-51.de>) id 1KTNi6-0006Xt-H3
	for grub-devel@gnu.org; Wed, 13 Aug 2008 17:16:50 -0400
Received: from [85.180.58.91] (e180058091.adsl.alicedsl.de [85.180.58.91])
	by mrelayeu.kundenserver.de (node=mrelayeu2) with ESMTP (Nemesis)
	id 0MKwtQ-1KTNi50s3q-0005Ay; Wed, 13 Aug 2008 23:16:49 +0200
From: Felix Zielcke <fzielcke@z-51.de>
To: The development of GRUB 2 <grub-devel@gnu.org>
In-Reply-To: <1217518526.3641.33.camel@fz-deb.local>
References: <1217518526.3641.33.camel@fz-deb.local>
Content-Type: text/plain
Date: Wed, 13 Aug 2008 23:16:54 +0200
Message-Id: <1218662214.4063.0.camel@fz.local>
Mime-Version: 1.0
X-Mailer: Evolution 2.22.3.1 
Content-Transfer-Encoding: 7bit
X-Provags-ID: V01U2FsdGVkX195EoPZg+2Xx2AaaKY63RzueYu3tY0iwWvW74Q
	ITmvd38nBOVWt4R+ruxCUZ5RM+vXutMZH2BTBzP3qhloBvcYhY
	YZR1JICmqoMHRb2+mW//xlI8gCbH8FV
X-detected-kernel: by monty-python.gnu.org: Linux 2.6? (barebone, rare!)
Subject: Re: [PATCH] add support for GRUB_GFXMODE variable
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
X-List-Received-Date: Wed, 13 Aug 2008 21:16:54 -0000

Hello,

seems like nobody responded to this one :)

Am Donnerstag, den 31.07.2008, 17:35 +0200 schrieb Felix Zielcke:
> Here's a patch to add a GRUB_GFXMODE variable for update-grub
> to set the gfxmode. 
> 
> 
> 2008-07-31  Felix Zielcke  <fzielcke@z-51.de>
>         
> 	* util/update-grub.in (GRUB_GFXMODE): Export variable.
> 	* util/grub.d/00_header.in: Allow the administrator to change default 
> 	gfxmode via ${GRUB_GFXMODE}.




