Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1GTv7G-0000Cw-F0
	for mharc-grub-devel@gnu.org; Sun, 01 Oct 2006 02:47:58 -0400
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1GTv7E-0000CI-C3
	for grub-devel@gnu.org; Sun, 01 Oct 2006 02:47:56 -0400
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1GTv7C-0000Bz-Vb
	for grub-devel@gnu.org; Sun, 01 Oct 2006 02:47:56 -0400
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1GTv7C-0000Bw-Qu
	for grub-devel@gnu.org; Sun, 01 Oct 2006 02:47:54 -0400
Received: from [207.69.195.71] (helo=pop-siberian.atl.sa.earthlink.net)
	by monty-python.gnu.org with esmtp (Exim 4.52) id 1GTvCu-0000Nd-Ar
	for grub-devel@gnu.org; Sun, 01 Oct 2006 02:53:48 -0400
Received: from user-0vvdf2d.cable.mindspring.com ([63.246.188.77]
	helo=diesel.unsanctioned.org)
	by pop-siberian.atl.sa.earthlink.net with esmtp (Exim 3.36 #1)
	id 1GTv7C-0003d0-00
	for grub-devel@gnu.org; Sun, 01 Oct 2006 02:47:54 -0400
From: Hollis Blanchard <hollis@penguinppc.org>
To: grub-devel <grub-devel@gnu.org>
In-Reply-To: <E1GTv5F-0005LV-GP@savannah.gnu.org>
References: <E1GTv5F-0005LV-GP@savannah.gnu.org>
Content-Type: text/plain
Date: Sun, 01 Oct 2006 01:47:52 -0500
Message-Id: <1159685273.1946.7.camel@diesel>
Mime-Version: 1.0
X-Mailer: Evolution 2.6.3 (2.6.3-1.fc5.5) 
Content-Transfer-Encoding: 7bit
Subject: Re: grub2 ChangeLog kern/ieee1275/ieee1275.c kern/p...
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
X-List-Received-Date: Sun, 01 Oct 2006 06:47:56 -0000

On Sun, 2006-10-01 at 06:45 +0000, Hollis Blanchard wrote:
> 
>                 * term/ieee1275/ofconsole.c (grub_ofconsole_init): Call
>                 `grub_ieee1275_interpret'. 

FYI, this commit fixes the problem of video not being initialized on the
last generation of PowerMacs.

-Hollis



