Received: from mailman by lists.gnu.org with archive (Exim 4.43)
	id 1EYWRn-00085S-17
	for mharc-grub-devel@gnu.org; Sat, 05 Nov 2005 17:23:39 -0500
Received: from mailman by lists.gnu.org with tmda-scanned (Exim 4.43)
	id 1EYWRk-00083y-MJ
	for grub-devel@gnu.org; Sat, 05 Nov 2005 17:23:36 -0500
Received: from exim by lists.gnu.org with spam-scanned (Exim 4.43)
	id 1EYWRi-00083a-Tu
	for grub-devel@gnu.org; Sat, 05 Nov 2005 17:23:36 -0500
Received: from [199.232.76.173] (helo=monty-python.gnu.org)
	by lists.gnu.org with esmtp (Exim 4.43) id 1EYWRi-00083X-RO
	for grub-devel@gnu.org; Sat, 05 Nov 2005 17:23:34 -0500
Received: from [212.247.154.140] (helo=swip.net)
	by monty-python.gnu.org with esmtp (Exim 4.34) id 1EYWRi-0007QK-Oy
	for grub-devel@gnu.org; Sat, 05 Nov 2005 17:23:34 -0500
X-T2-Posting-ID: dCnToGxhL58ot4EWY8b+QGwMembwLoz1X2yB7MdtIiA=
Received: from [83.179.190.136] (HELO bouh.famille.thibault.fr)
	by mailfe05.swip.net (CommuniGate Pro SMTP 4.3.8)
	with ESMTPS id 3540149 for grub-devel@gnu.org;
	Sat, 05 Nov 2005 23:23:29 +0100
Received: from samy by bouh.famille.thibault.fr with local (Exim 4.54)
	id 1EYWRa-0001ct-Ro
	for grub-devel@gnu.org; Sat, 05 Nov 2005 23:23:27 +0100
Date: Sat, 5 Nov 2005 23:23:25 +0100
From: Samuel Thibault <samuel.thibault@ens-lyon.org>
To: The development of GRUB 2 <grub-devel@gnu.org>
Message-ID: <20051105222325.GP7383@bouh.residence.ens-lyon.fr>
References: <436CBF00.1060304@yahoo.fr>
	<f882b9bf75de880bc6e8e6c7897205c1@penguinppc.org>
Mime-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <f882b9bf75de880bc6e8e6c7897205c1@penguinppc.org>
User-Agent: Mutt/1.5.9i-nntp
Subject: Re: play.c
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
X-List-Received-Date: Sat, 05 Nov 2005 22:23:37 -0000

Hollis Blanchard, le Sat 05 Nov 2005 16:17:33 -0600, a écrit :
> On Nov 5, 2005, at 8:17 AM, Vincent Pelletier wrote:
> >Here is the play command, along with some songs.
> 
> Can you describe how the PIT is related to the speaker?

That's the way one can make the speaker beep without having to keep cpu
busy with typically-440-Hz outs. One just asks the PIT to do it for us
in the background.

> I'm wondering if this code could mostly work on PPC platforms that
> have PC-like peripherals.

It depends on whether the PIT is linked to the speaker like on PC.

Regards,
Samuel


